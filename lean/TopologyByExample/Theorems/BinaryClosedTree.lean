/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GdeltaSplitting

/-!
# Transfinite binary splitting histories and their branches

Splitting histories record global closed G-delta cuts. A node is the
intersection of the cuts selected by its prefix. Finite subsets of a branch
have a last index; the splitting property at that index and compactness give
all branch intersections. Well-founded induction proves branch separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CardinalFunctions.BinaryClosedTree

universe u
variable {I X : Type u} [LinearOrder I] [TopologicalSpace X]

/-- The binary choices strictly before a stage. -/
abbrev Prefix (a : I) := Iio a → Bool

/-- Restrict a prefix to an earlier stage. -/
def restrict {a : I} (s : Prefix a) (b : Iio a) : Prefix b.val :=
  fun c => s ⟨c.val, c.property.trans b.property⟩

/-- The cuts prescribed for all nodes before the current stage. -/
abbrev History (X : Type u) [TopologicalSpace X] (a : I) :=
  ∀ b : Iio a, Prefix b.val → GdeltaSplitting.Cuts X

/-- Restrict a history to an earlier stage. -/
def before {a : I} (old : History X a) (b : Iio a) : History X b.val :=
  fun c => old ⟨c.val, c.property.trans b.property⟩

/-- The closed set determined by all choices in a prefix. -/
def piece {a : I} (old : History X a) (s : Prefix a) : Set X :=
  ⋂ b : Iio a, (old b (restrict s b)).carrier (s b)

/-- Every earlier cut meets the node to which it belongs on both sides. -/
def Good {a : I} (old : History X a) : Prop :=
  ∀ b : Iio a, ∀ s : Prefix b.val, ∀ v : Bool,
    (piece (before old b) s ∩ (old b s).carrier v).Nonempty

/-- Every node is closed because all its defining cuts are closed. -/
theorem isClosed_piece {a : I} (old : History X a) (s : Prefix a) :
    IsClosed (piece old s) :=
  isClosed_iInter fun b => (old b (restrict s b)).isClosed (s b)

variable [CompactSpace X] [Nonempty X]

/-- A valid history gives a nonempty node at every prefix, including limit stages. -/
theorem piece_nonempty {a : I} (old : History X a) (hg : Good old) (s : Prefix a) :
    (piece old s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro b
    exact (old b (restrict s b)).isClosed (s b)
  · intro E
    by_cases he : E.Nonempty
    · let b : Iio a := E.max' he
      obtain ⟨x, hx, hxb⟩ := hg b (restrict s b) (s b)
      refine ⟨x, mem_iInter₂.mpr fun c hc => ?_⟩
      have hcb : c ≤ b := Finset.le_max' E c hc
      rcases lt_or_eq_of_le hcb with hlt | rfl
      · exact mem_iInter.mp hx ⟨c.val, hlt⟩
      · exact hxb
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- A full binary cut system on the given well-order. -/
abbrev Tree (I X : Type u) [LinearOrder I] [TopologicalSpace X] :=
  ∀ a : I, Prefix a → GdeltaSplitting.Cuts X

/-- The full tree restricted to all predecessors of one stage. -/
def history (T : Tree I X) (a : I) : History X a := fun b => T b.val

/-- At every node each successor side meets that node. -/
def Valid (T : Tree I X) : Prop :=
  ∀ a : I, ∀ s : Prefix a, ∀ v : Bool,
    (piece (history T a) s ∩ (T a s).carrier v).Nonempty

omit [CompactSpace X] [Nonempty X] in
/-- A valid full tree has a good history at every stage. -/
theorem Valid.good_history {T : Tree I X} (hT : Valid T) (a : I) : Good (history T a) :=
  fun b s v => hT b.val s v

/-- The intersection selected by a complete binary branch. -/
def branch (T : Tree I X) (s : I → Bool) : Set X :=
  ⋂ a, (T a (fun b => s b.val)).carrier (s a)

/-- Every complete branch of a valid tree has a nonempty compact intersection. -/
theorem branch_nonempty {T : Tree I X} (hT : Valid T) (s : I → Bool) :
    (branch T s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro a
    exact (T a (fun b => s b.val)).isClosed (s a)
  · intro E
    by_cases he : E.Nonempty
    · let a : I := E.max' he
      obtain ⟨x, hx, hxa⟩ := hT a (fun b => s b.val) (s a)
      refine ⟨x, mem_iInter₂.mpr fun b hb => ?_⟩
      have hba : b ≤ a := Finset.le_max' E b hb
      rcases lt_or_eq_of_le hba with hlt | rfl
      · exact mem_iInter.mp hx ⟨b, hlt⟩
      · exact hxa
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- Select a point from each full branch intersection. -/
def point {T : Tree I X} (hT : Valid T) (s : I → Bool) : X :=
  (branch_nonempty hT s).choose

/-- The selected branch point belongs to every one of its cuts. -/
theorem point_mem {T : Tree I X} (hT : Valid T) (s : I → Bool) (a : I) :
    point hT s ∈ (T a (fun b => s b.val)).carrier (s a) :=
  mem_iInter.mp (branch_nonempty hT s).choose_spec a

omit [CompactSpace X] [Nonempty X] in
/-- A point cannot belong to two different sides of one cut. -/
theorem eq_of_mem_cuts (C : GdeltaSplitting.Cuts X) {b c : Bool} {x : X}
    (hb : x ∈ C.carrier b) (hc : x ∈ C.carrier c) : b = c := by
  cases b <;> cases c
  · rfl
  · exact (Set.disjoint_left.mp C.disjoint hb hc).elim
  · exact (Set.disjoint_left.mp C.disjoint hc hb).elim
  · rfl

/-- Distinct binary branches give distinct points in a well-ordered valid tree. -/
theorem point_injective [WellFoundedLT I] {T : Tree I X} (hT : Valid T) :
    Injective (point hT) := by
  intro s t hst
  funext a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : I → I → Prop)).induction with
  | h a ih =>
    have hp : (fun b : Iio a => s b.val) = (fun b : Iio a => t b.val) :=
      funext fun b => ih b.val b.property
    apply eq_of_mem_cuts (T a (fun b => s b.val)) (point_mem hT s a)
    rw [hp, hst]
    exact point_mem hT t a

end TopologyByExample.CardinalFunctions.BinaryClosedTree
