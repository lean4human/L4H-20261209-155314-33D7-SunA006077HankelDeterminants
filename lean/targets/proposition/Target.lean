import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- The integer sequence in Sun's Conjecture 3.16 (arXiv:1308.2900v5). -/
def sunA006077Moment (n : ℕ) : ℤ :=
  Finset.sum (Finset.range (n / 3 + 1)) fun k =>
    (-1 : ℤ) ^ k * 3 ^ (n - 3 * k) * (Nat.choose n (3 * k) : ℤ) *
      (Nat.choose (2 * k) k : ℤ) * (Nat.choose (3 * k) k : ℤ)

/-- The Hankel determinant with row and column indices from zero to n. -/
noncomputable def sunA006077Hankel (n : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin (n + 1) => sunA006077Moment (i.val + j.val)).det

/-- Equation (3.27) and the positive odd quotient assertion that follows it. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (n % 3 = 1 → sunA006077Hankel n = 0) ∧
    (n % 3 ≠ 1 → ∃ z : ℤ, 0 < z ∧ Odd z ∧
      (-1 : ℤ) ^ ((n + 1) / 3) * sunA006077Hankel n = 6 ^ n * z)
