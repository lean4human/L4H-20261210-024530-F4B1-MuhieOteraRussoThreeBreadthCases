import Mathlib

/- Definitions adapted from TrureTuring's MuhieOteraRussoBreadth module (Apache-2.0). -/

universe u

noncomputable def MuhieOteraRussoPartitionBreadth.rootCount (G : Type u) [Group G]
    (d : ℕ) : ℕ :=
  Nat.card {x : G // x ^ d = 1}

noncomputable def MuhieOteraRussoPartitionBreadth.localBreadth (G : Type u) [Group G]
    (d : ℕ) : ℕ :=
  MuhieOteraRussoPartitionBreadth.rootCount G d / d

noncomputable def MuhieOteraRussoPartitionBreadth.globalBreadth (G : Type u) [Group G]
    [Finite G] : ℕ :=
  (Nat.card G).divisors.sup (MuhieOteraRussoPartitionBreadth.localBreadth G)

structure MuhieOteraRussoPartitionBreadth.NontrivialSubgroupPartition
    (G : Type u) [Group G] where
  members : Set (Subgroup G)
  member_ne_bot : ∀ P ∈ members, P ≠ ⊥
  exists_distinct : ∃ P ∈ members, ∃ Q ∈ members, P ≠ Q
  unique_member : ∀ x : G, x ≠ 1 → ∃! P, P ∈ members ∧ x ∈ P

def MuhieOteraRussoPartitionBreadth.hughesSubgroup (G : Type u) [Group G]
    (p : ℕ) : Subgroup G :=
  Subgroup.closure {x : G | x ^ p ≠ 1}

def MuhieOteraRussoPartitionBreadth.IsFrobeniusWithComplement (G : Type u) [Group G]
    (H : Subgroup G) : Prop :=
  H ≠ ⊥ ∧ H ≠ ⊤ ∧ ∀ g : G, g ∉ H → H ⊓ H.map (MulAut.conj g) = ⊥

open MuhieOteraRussoPartitionBreadth

/-- Conjecture 4.3 in cases (ii), (iii), and (iv) of Theorem 2.1. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Group G] [Finite G],
    ((Nonempty (NontrivialSubgroupPartition G) ∧ ∃ p : ℕ, p.Prime ∧ IsPGroup p G) ∨
      (∃ p : ℕ, p.Prime ∧ ¬ IsPGroup p G ∧ hughesSubgroup G p ≠ ⊤) ∨
      (∃ H : Subgroup G, IsFrobeniusWithComplement G H)) →
    Nat.card G ≤ globalBreadth G * (globalBreadth G + 1)
