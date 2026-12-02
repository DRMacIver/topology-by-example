/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosPieces

/-!
# Simultaneous preservation of the Nyikos separation sets

The earlier separation sets have bounded first-coordinate support. They are
open and are closed either globally or below a specified finite height. The
successor pieces can be chosen simultaneously so that every such set retains
its appropriate closedness after adjoining the whole next countable block.
The construction uses the closures of the earlier sets in its finite avoidance
conditions; it does not assume that sets with only relatively closed traces
are closed in the whole earlier space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- An earlier separation set and the exact part of the space where it is closed. -/
structure SeparationSet (a : OmegaOne) [TopologicalSpace (InitialStrip a)] where
  /-- The actual earlier set, retained unchanged at subsequent stages. -/
  carrier : Set (InitialStrip a)
  /-- A strict bound for its first-coordinate support. -/
  bound : OmegaOne
  below : bound < a
  support : ∀ x ∈ carrier, x.val.1 < bound
  /-- `none` means global closedness; `some k` means closedness below height `k`. -/
  cut : Option ℕ
  isOpen : IsOpen carrier
  closed : match cut with
    | none => IsClosed carrier
    | some k => IsOpen {x | x.val.2 < k ∧ x ∉ carrier}

namespace SeparationSet

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)] (R : SeparationSet a)

/-- A height is relevant to the closedness condition exactly below the specified cut. -/
def relevant (q : ℕ) : Prop := ∀ k, R.cut = some k → q < k

/-- Beyond the bounded support, a point of relevant height is outside the closure. -/
theorem notMem_closure_of_bound {x : InitialStrip a}
    (hx : R.bound ≤ x.val.1) (hq : R.relevant x.val.2) : x ∉ closure R.carrier := by
  have hxR : x ∉ R.carrier := fun h ↦ (not_lt_of_ge hx) (R.support x h)
  cases hc : R.cut with
  | none =>
    have hclosed : IsClosed R.carrier := by simpa only [hc] using R.closed
    simpa only [hclosed.closure_eq] using hxR
  | some k =>
    have hopen : IsOpen {y : InitialStrip a | y.val.2 < k ∧ y ∉ R.carrier} := by
      simpa only [hc] using R.closed
    have hsub : R.carrier ⊆ {y : InitialStrip a | y.val.2 < k ∧ y ∉ R.carrier}ᶜ := by
      intro y hy h
      exact h.2 hy
    exact fun h ↦ (closure_minimal hsub hopen.isClosed_compl h) ⟨hq k hc, hxR⟩

/-- Relevance passes to every lower height. -/
theorem relevant_mono {p q : ℕ} (hpq : p ≤ q) (hq : R.relevant q) : R.relevant p :=
  fun k hk ↦ hpq.trans_lt (hq k hk)

end SeparationSet

/-- A successor extension satisfying the common height and separation invariants. -/
structure SuccessorPieces {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (L : Ladder a) (R : ℕ → SeparationSet a) where
  /-- The compact clopen pieces used in the new sequence neighbourhoods. -/
  data : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex)
  centres : ∀ t i, centre L ⟨t, i⟩ ∈ data.piece t
  height : ∀ j n x, x ∈ data.piece (j, n) → x.val.2 ≤ j.2
  avoids : ∀ m j, (R m).relevant j.2 →
    ∃ N, ∀ n, N ≤ n → Disjoint (R m).carrier (data.piece (j, n))

/-- All earlier separation sets can be preserved by one actual family of successor pieces. -/
theorem exists_preserving_successor_pieces {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    [CollectionwiseNormalSpace (InitialStrip a)] [ZeroDimensionalSpace (InitialStrip a)]
    [WeaklyLocallyCompactSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (R : ℕ → SeparationSet a) : Nonempty (SuccessorPieces L R) := by
  let O (s : PointIndex) : Set (InitialStrip a) := {x | x.val.2 < s.2.val + 1}
  have hOo : ∀ s, IsOpen (O s) := by
    intro s
    convert hrect a (s.2.val + 1) using 1
    ext x
    exact (and_iff_right x.property).symm
  have hcO : ∀ s, centre L s ∈ O s := fun s ↦ Nat.lt_succ_self s.2.val
  obtain ⟨D, hcD, hDO, hDa⟩ := exists_successor_pieces L hrect O hOo hcO
    (fun m ↦ closure (R m).carrier) (fun _ ↦ isClosed_closure)
  refine ⟨⟨D, hcD, ?_, ?_⟩⟩
  · intro j n x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hDO (j, n) hx)
    exact (Nat.le_of_lt_succ hi).trans (Nat.le_of_lt_succ i.isLt)
  · intro m j hj
    obtain ⟨N, hN⟩ := partition_eventually_above L j (R m).below
    refine ⟨max m N, fun n hn ↦ ?_⟩
    have havoid : Disjoint (D.piece (j, n)) (closure (R m).carrier) := by
      apply hDa (j, n) m
      · exact (le_max_left m N).trans hn |>.trans (Nat.le_add_left n _)
      · intro i
        apply (R m).notMem_closure_of_bound
        · exact (hN n ((le_max_right m N).trans hn)).le
        · exact (R m).relevant_mono (Nat.le_of_lt_succ i.isLt) hj
    exact havoid.symm.mono_left subset_closure

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
variable {L : Ladder a} {R : ℕ → SeparationSet a} (P : SuccessorPieces L R)

/-- A globally closed bookkeeping set stays clopen after adjoining the next block. -/
theorem isClopen_old_image {m : ℕ} (hm : (R m).cut = none) :
    IsClopen (P.data.old '' (R m).carrier) := by
  apply P.data.isClopen_image_old_of_eventually_disjoint
  · exact ⟨by simpa only [hm] using (R m).closed, (R m).isOpen⟩
  · intro j
    exact P.avoids m j (by simp [SeparationSet.relevant, hm])

/-- A relatively closed bookkeeping set stays clopen below its specified height. -/
theorem isClopen_old_trace {m k : ℕ} (hm : (R m).cut = some k) :
    IsClopen {z : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k} |
      z.val ∈ P.data.old '' (R m).carrier} := by
  apply P.data.isClopen_old_trace_of_eventually_disjoint
    (fun x ↦ x.val.2) Prod.snd (R m).isOpen
  · simpa only [hm] using (R m).closed
  · exact P.height
  · intro j hj
    exact P.avoids m j (by simpa [SeparationSet.relevant, hm] using hj)

end SuccessorPieces

end TopologyByExample.NyikosDowker
