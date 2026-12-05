import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.sequence-is-net. The index set of the net `Net.ofSeq s` (the natural
numbers with their usual order) is directed by `≤`: any two indices have a common upper bound. -/
theorem sequence_net_directed {X : Type u} (s : ℕ → X) :
    ∀ a b : (Net.ofSeq s).Idx, ∃ c : (Net.ofSeq s).Idx, a ≤ c ∧ b ≤ c := by
  intro a b
  -- the index set is `ℕ`, so take the larger of the two indices
  let m : ℕ := max (a : ℕ) (b : ℕ)
  exact ⟨m, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Engelking 1.6.D.sequence-is-net. The net associated with a sequence `s` has the sequence
itself as its assignment of points. -/
theorem sequence_net_pt {X : Type u} (s : ℕ → X) : (Net.ofSeq s).pt = s := by
  rfl

/-- Engelking 1.6.D.sequence-is-net. A point `x` is a limit of the sequence `s` (viewed as a net)
exactly when every neighbourhood of `x` contains all `s n` for `n` beyond some index. -/
theorem isSeqLimit_iff_forall_isNbhd {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    IsSeqLimit s x ↔ ∀ U : Set X, IsNbhd x U → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → s n ∈ U := by
  -- the net's neighbourhood condition is literally the book's definition
  exact Iff.rfl

/-- Engelking 1.6.D.sequence-is-net. A point `x` is a cluster point of the sequence `s`
(viewed as a net) exactly when every neighbourhood of `x` contains `s n` for arbitrarily large `n`. -/
theorem isSeqCluster_iff_forall_isNbhd {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    IsSeqCluster s x ↔ ∀ U : Set X, IsNbhd x U → ∀ n₀ : ℕ, ∃ n : ℕ, n₀ ≤ n ∧ s n ∈ U := by
  exact Iff.rfl

/-- Engelking 1.6.D.sequence-is-net. The set `lim x_i` of all limits of a sequence is the set of
points that are limits of the sequence. -/
theorem seqLim_eq_setOf_isSeqLimit {X : Type u} [TopologicalSpace X] (s : ℕ → X) :
    seqLim s = {x : X | IsSeqLimit s x} := by
  rfl

/-- Engelking 1.6.D.sequence-is-net. The sequence `s` has exactly one limit `x`
(the situation in which the book writes `x = lim x_i`) if and only if `lim x_i = {x}`,
that is, `x` is a limit and every limit of `s` equals `x`. -/
theorem seqLim_eq_singleton_iff {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    seqLim s = {x} ↔ IsSeqLimit s x ∧ ∀ y : X, IsSeqLimit s y → y = x := by
  constructor
  · intro h
    -- `x` is a limit: it lies in the one-point set `lim x_i`
    have hx : x ∈ seqLim s := by rw [h]; exact mem_singleton x
    refine ⟨hx, fun y hy => ?_⟩
    -- every limit `y` lies in `lim x_i = {x}`
    have hy' : y ∈ seqLim s := by
      rw [seqLim_eq_setOf_isSeqLimit]; exact hy
    rw [h] at hy'
    exact hy'
  · rintro ⟨hx, huniq⟩
    ext y
    rw [seqLim_eq_setOf_isSeqLimit, mem_singleton_iff]
    constructor
    · intro hy
      exact huniq y hy
    · rintro rfl
      exact hx

end Engelking
