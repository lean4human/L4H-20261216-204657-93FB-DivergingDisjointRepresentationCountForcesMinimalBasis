import Mathlib

/-- An exact representation, with repetition, in nondecreasing order. -/
def e870IsRepresentation (h : ℕ) (A : Set ℤ) (n : ℤ) (a : Fin h → ℤ) : Prop :=
  Monotone a ∧ Set.range a ⊆ A ∧ Finset.sum Finset.univ a = n

/-- The ranges contain the participating values, regardless of multiplicity. -/
def e870HasDisjointRepresentations (h : ℕ) (A : Set ℤ) (n : ℤ) (k : ℕ) : Prop :=
  ∃ a : Fin k → Fin h → ℤ,
    (∀ i, e870IsRepresentation h A n (a i)) ∧
    (∀ i j, i ≠ j → Disjoint (Set.range (a i)) (Set.range (a j)))

def e870IsAsymptoticBasis (h : ℕ) (A : Set ℤ) : Prop :=
  ∃ N : ℤ, ∀ n : ℤ, N ≤ n → ∃ a : Fin h → ℤ, e870IsRepresentation h A n a

def e870ContainsMinimalAsymptoticBasis (h : ℕ) (A : Set ℤ) : Prop :=
  ∃ B : Set ℤ, B ⊆ A ∧ e870IsAsymptoticBasis h B ∧
    ∀ C : Set ℤ, C ⊆ B → C ≠ B → ¬ e870IsAsymptoticBasis h C

def wishpool_target_prop : Prop :=
  ∀ h : ℕ, 2 ≤ h →
    ∀ A : Set ℤ, e870IsAsymptoticBasis h A →
      (∀ k : ℕ, ∃ N : ℤ, ∀ n : ℤ, N ≤ n →
        e870HasDisjointRepresentations h A n k) →
      e870ContainsMinimalAsymptoticBasis h A
