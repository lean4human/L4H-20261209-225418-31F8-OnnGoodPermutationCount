import Mathlib

/-- One-based rank at a zero-based coordinate. Out-of-range coordinates return zero. -/
def onnGoodEntry {m n : ℕ} (σ : ((Fin m × Fin n) ≃ Fin (m * n))) (i j : ℕ) : ℕ :=
  if hi : i < m then
    if hj : j < n then (σ (⟨i, hi⟩, ⟨j, hj⟩)).val + 1 else 0
  else 0

/-- The largest rank lies on the main diagonal and the smallest lies on the opposite diagonal. -/
def onnGoodSquare (a b c d : ℕ) : Prop :=
  (max (max a b) (max c d) = a ∨ max (max a b) (max c d) = d) ∧
  (min (min a b) (min c d) = b ∨ min (min a b) (min c d) = c)

/-- Goodness at the adjacent square with upper-left coordinate (i, j). -/
def onnGoodAt {m n : ℕ} (σ : ((Fin m × Fin n) ≃ Fin (m * n))) (i j : ℕ) : Prop :=
  i + 1 < m ∧ j + 1 < n ∧
  onnGoodSquare (onnGoodEntry σ i j) (onnGoodEntry σ i (j + 1))
    (onnGoodEntry σ (i + 1) j) (onnGoodEntry σ (i + 1) (j + 1))

/-- Goodness at every adjacent square. -/
def onnGood {m n : ℕ} (σ : ((Fin m × Fin n) ≃ Fin (m * n))) : Prop :=
  ∀ i j : ℕ, i + 1 < m → j + 1 < n → onnGoodAt σ i j

/-- The two increasing lists associated to splitting two rows after k columns. -/
def onnGoodTwoChains (n : ℕ) (T B : ℕ → ℕ) (k : ℕ) : Prop :=
  k ≤ n ∧
  List.Pairwise (· < ·)
    (List.ofFn (fun j : Fin k => B j.val) ++
      (List.ofFn (fun j : Fin k => T j.val)).reverse) ∧
  List.Pairwise (· < ·)
    ((List.ofFn (fun j : Fin (n - k) => T (k + j.val))).reverse ++
      List.ofFn (fun j : Fin (n - k) => B (k + j.val)))

/-- The first pair of increasing chains for a three-by-three rank array. -/
def onnGoodTypeA (A : ℕ → ℕ → ℕ) : Prop :=
  List.Pairwise (· < ·) [A 2 0, A 1 0, A 1 1, A 0 1, A 0 0] ∧
  List.Pairwise (· < ·) [A 0 2, A 1 2, A 1 1, A 2 1, A 2 2]

/-- The second pair of increasing chains for a three-by-three rank array. -/
def onnGoodTypeB (A : ℕ → ℕ → ℕ) : Prop :=
  List.Pairwise (· < ·) [A 0 2, A 0 1, A 1 1, A 1 0, A 0 0] ∧
  List.Pairwise (· < ·) [A 2 0, A 2 1, A 1 1, A 1 2, A 2 2]

/-- The proposed classification in both orientations. -/
def onnGoodStructure {m n : ℕ} (σ : ((Fin m × Fin n) ≃ Fin (m * n))) : Prop :=
  m = 1 ∨ n = 1 ∨
  (m = 2 ∧ ∃! k : ℕ, onnGoodTwoChains n (onnGoodEntry σ 0) (onnGoodEntry σ 1) k) ∨
  (n = 2 ∧ ∃! k : ℕ, onnGoodTwoChains m (fun j => onnGoodEntry σ j 0) (fun j => onnGoodEntry σ j 1) k) ∨
  (m = 3 ∧ n = 3 ∧ (onnGoodTypeA (onnGoodEntry σ) ∨ onnGoodTypeB (onnGoodEntry σ)))

/-- The number of good rank arrays. -/
noncomputable def onnGoodCount (m n : ℕ) : ℕ :=
  Nat.card {σ : ((Fin m × Fin n) ≃ Fin (m * n)) // onnGood σ}

/-- The proposed count for positive dimensions. -/
def onnGoodCountFormula (m n : ℕ) : ℕ :=
  if min m n = 1 then (max m n).factorial
  else if min m n = 2 then 2 ^ (2 * max m n - 1)
  else if m = 3 ∧ n = 3 then 72
  else 0

/-- The count and classification asked for before Lemma 2.2 of Onn (2023). -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n →
    onnGoodCount m n = onnGoodCountFormula m n ∧
    ∀ σ : ((Fin m × Fin n) ≃ Fin (m * n)), onnGood σ ↔ onnGoodStructure σ
