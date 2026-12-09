import Mathlib

open Filter
open scoped BigOperators Topology

/-- The BKM Chentsov–Morotzova kernel for distinct positive arguments. -/
noncomputable def petzBkmKernel (x y : ℝ) : ℝ :=
  (Real.log x - Real.log y) / (x - y)

/-- Equation (5.1) for pairwise distinct positive arguments. -/
noncomputable def petzBkmHOffDiagonal (x y z : ℝ) : ℝ :=
  let cxy := petzBkmKernel x y
  let cxz := petzBkmKernel x z
  let cyz := petzBkmKernel y z
  let logDerivativeX := deriv (fun t => Real.log (petzBkmKernel t x)) z
  let logDerivativeY := deriv (fun t => Real.log (petzBkmKernel t y)) z
  let h1 := (cxy - z * cxz * cyz) / ((x - z) * (y - z) * cxz * cyz)
  let h2 := (cxz - cyz) ^ 2 / ((x - y) ^ 2 * cxy * cxz * cyz)
  let h3 := z * (logDerivativeX - logDerivativeY) / (x - y)
  let h4 := z * logDerivativeX * logDerivativeY
  h1 - h2 / 2 + 2 * h3 - h4

/-- The continuous extension of (5.1), including coincident arguments. -/
noncomputable def petzBkmH (x y z : ℝ) : ℝ :=
  limUnder
    (nhdsWithin (x, y, z) {q : ℝ × ℝ × ℝ |
      0 < q.1 ∧ 0 < q.2.1 ∧ 0 < q.2.2 ∧
        q.1 ≠ q.2.1 ∧ q.1 ≠ q.2.2 ∧ q.2.1 ≠ q.2.2})
    (fun q => petzBkmHOffDiagonal q.1 q.2.1 q.2.2)

/-- Theorem 5.3 on trace-one states, with all spectral multiplicities counted. -/
noncomputable def petzBkmScalarCurvature {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  (∑ i : Fin n, ∑ j : Fin n, ∑ k : Fin n, petzBkmH (x i) (x j) (x k)) -
    (∑ i : Fin n, petzBkmH (x i) (x i) (x i)) +
    (((n : ℝ) ^ 2 - 1) * ((n : ℝ) ^ 2 - 2)) / 4

/-- The eigenvalues of a strictly positive density matrix. -/
def petzBkmDensitySpectrum {n : ℕ} (x : Fin n → ℝ) : Prop :=
  (∀ i, 0 < x i) ∧ (∑ i : Fin n, x i) = 1

/-- Theorem 2.1 characterizes the paper's mixing order by x = T y. -/
def petzBkmMoreMixed {n : ℕ} (x y : Fin n → ℝ) : Prop :=
  ∃ T : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, 0 ≤ T i j) ∧
    (∀ i, (∑ j : Fin n, T i j) = 1) ∧
    (∀ j, (∑ i : Fin n, T i j) = 1) ∧
    ∀ i, x i = ∑ j : Fin n, T i j * y j

/-- Gibilisco and Isola, arXiv:math-ph/0407007v2, Conjecture 8.2. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (x y : Fin n → ℝ), 0 < n →
    petzBkmDensitySpectrum x → petzBkmDensitySpectrum y →
    petzBkmMoreMixed x y → petzBkmScalarCurvature y ≤ petzBkmScalarCurvature x
