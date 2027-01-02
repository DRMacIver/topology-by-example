/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Wins
public import TopologyByExample.Theorems.ScottGames.WAnchors.Viable
public import TopologyByExample.Theorems.ScottGames.SequentialScott.Anchors
public import TopologyByExample.Theorems.FirstCountableScottTrees

/-!
# A valid two-node tree with no refinement, even without precision

We retain the original validity predicate. Every viable piece can be
given a fresh child. Nevertheless the two-node tree below has no
refinement even after dropping both the neighbourhood restriction
and the requirement to keep the original children.

The seed construction and the comparison of refinement rules adapt
TopologyByExample.Theorems.FirstCountableScottTrees from PR 3098.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

open PacketScott FirstCountableScott CoherentScott

/-- The marked tree of PR 3098. -/
abbrev FCTree := FirstCountableScott.Tree

variable {X I : Type} [TopologicalSpace X]

theorem Add.dense {Q : I → Set X} (hne : ∀ i, (Q i).Nonempty)
    {A : Set X} (ha : Dense A) : Dense ((Add.old : X → Add Q) '' A) := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  have hn' : (Add.old ⁻¹' U).Nonempty := by
    obtain ⟨z, hz⟩ := hn
    cases z with
    | old x => exact ⟨x, hz⟩
    | atom i => exact (hne i).mono (ho.2 i hz)
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp ha _ ho.1 hn'
  exact ⟨Add.old x, hx, mem_image_of_mem _ hx'⟩

/-- Drop every precision constraint, the pair condition, and the
retention of old children. Still demand a child and, for each old
child, some refinement among the new children. -/
inductive Step : FCTree X → FCTree X → Prop where
  | mk {W : Window X} {p q : Piece W} {a b : X} {F L : List (FCTree X)}
      (refines : q.Refines p) (child : ∃ t, t ∈ L)
      (g : ∀ f ∈ F, FCTree X) (mem : ∀ f hf, g f hf ∈ L)
      (next : ∀ f hf, Step f (g f hf)) :
      Step (.node p a F) (.node q b L)

theorem step_of_next {B : Bases X} {R : X → X → Prop} {n : ℕ} {s t : FCTree X}
    (h : Tree.Next R B n s t) : Step s t := by
  induction h with
  | mk hr _ hpair _ g hm _ ih =>
    obtain ⟨f, hf, _⟩ := hpair
    exact .mk hr ⟨f false, hf false⟩ g hm ih

/-- The initial supply of children needs no countability. -/
theorem seeds [LocallyCompactSpace X] [ScottTopologySpace X] {J : Set (Set X)}
    {G : ℕ → Set X} (hj : Maximal (Avoidable univ) J) (ho : ∀ i, IsOpen (G i))
    (hd : ∀ i, Dense (G i)) : Tree.Seeds J G (fun _ _ ↦ True) := by
  intro i W q hq
  obtain ⟨V, r, hr, hs, h⟩ := hq.next hj (ho (i + 1)) (hd _)
  obtain ⟨a, ha⟩ := r.strong_without_tests W
  obtain ⟨b, hb, hle, hba⟩ := h a ha.1.1
  let f := FirstCountableScott.Tree.node r a []
  have hf : Tree.Valid J G (i + 1) W f :=
    .mk hr hs ha (fun _ h ↦ (List.not_mem_nil h).elim) (fun _ h ↦ (List.not_mem_nil h).elim)
  refine ⟨b, hb, hle, [f], ⟨fun _ ↦ f, fun _ ↦ List.mem_singleton.mpr rfl,
    fun _ _ _ _ ↦ trivial⟩, ?_, ?_⟩
  · exact fun g hg ↦ (List.mem_singleton.mp hg).symm ▸ hf
  · intro g hg
    rw [List.mem_singleton.mp hg]
    exact hba

namespace Prep

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

theorem dense_high (t : ℚ) : Dense (high t) := by
  have hx : Dense {x : Space | t < x.ht} := by
    obtain ⟨s, hs⟩ := exists_gt t
    exact (open_height _).dense ⟨peak grid s, hs⟩
  have hy : Dense (up '' {x : Space | t < x.ht}) :=
    Add.dense (fun _ ↦ range_nonempty _) hx
  have hf : Dense (liftY '' (up '' {x : Space | t < x.ht})) :=
    Add.dense (fun _ ↦ core_nonempty) hy
  simp only [high, ι, j, image_comp]
  exact Add.dense (fun _ ↦ insert_nonempty _ _) hf

/-- Two unrestricted levels followed by the open height condition. -/
def G (n : ℕ) := if n < 2 then (univ : Set Z) else high topPoint.ht

theorem G_open (n : ℕ) : IsOpen (G n) := by
  unfold G
  split
  · exact isOpen_univ
  exact open_high _

theorem G_dense (n : ℕ) : Dense (G n) := by
  unfold G
  split
  · exact dense_univ
  exact dense_high _

theorem no_upper {x : Z} (hx : x ∈ G 2) : ¬SpecLE a x := by
  change x ∈ high topPoint.ht at hx
  obtain ⟨y, hy, rfl⟩ := hx
  intro h
  obtain ⟨u, hu, h'⟩ := aj.mp h
  exact (show topPoint.ht < y.ht from hy).not_ge (core_low hu h')

/-- The child marked by the starting anchor. -/
def leaf := FirstCountableScott.Tree.node P a []
/-- The valid two-node tree that cannot be refined. -/
def root := FirstCountableScott.Tree.node parent d [leaf]

variable {J : Set (Set Z)}

theorem valid_leaf (hj : Avoidable univ J) : Tree.Valid J G 1 VV leaf :=
  .mk (viable hj) (subset_univ _) strong (fun _ h ↦ (List.not_mem_nil h).elim)
    (fun _ h ↦ (List.not_mem_nil h).elim)

theorem valid_root (hj : Avoidable univ J) : Tree.Valid J G 0 VV root := by
  refine .mk (viable_parent hj) (subset_univ _) strong_parent ?_ ?_
  · intro f hf
    obtain rfl := List.mem_singleton.mp hf
    exact da
  intro f hf
  obtain rfl := List.mem_singleton.mp hf
  exact valid_leaf hj

/-- Even the one-node version with the specified request fails. -/
theorem no_leaf_step {t : FCTree Z} (hv : Tree.Valid J G 1 VV t) (ht : Step leaf t) :
    ¬SpecLE d t.point := by
  intro hd
  cases ht with
  | mk hr hc _ _ _ =>
    cases hv with
    | mk _ _ hmark hu hf =>
      obtain ⟨f, h⟩ := hc
      have hfa := (hf f h).root
      apply no_upper (hfa.2.2.1 hfa.2.1)
      rw [← unique_mark hr hd hmark]
      exact (Piece.below _ _ hmark.1.1).trans (hu f h)

/-- At the parent there is no request. The bound cannot be lowered
past d, so a refined copy of its child has to keep a mark above d. -/
theorem no_step : ¬∃ t : FCTree Z, Tree.Valid J G 0 VV t ∧ Step root t := by
  rintro ⟨t, hv, ht⟩
  cases ht with
  | mk hr _ g hm hn =>
    cases hv with
    | mk _ _ _ hu hf =>
      have h : leaf ∈ [leaf] := List.mem_singleton.mpr rfl
      apply no_leaf_step (hf _ (hm _ h)) (hn _ h)
      have e := hu _ (hm _ h)
      rwa [Add.minimal hr.le] at e

/-- There are fresh children everywhere, but no refinement of this tree. -/
theorem tree_failure :
    DSpace Z ∧ ScottTopologySpace Z ∧ LocallyCompactSpace Z ∧ WSpace Z ∧
      FrechetUrysohnSpace Z ∧ SequentialSpace Z ∧
      (∀ i, IsOpen (G i) ∧ Dense (G i)) ∧
      ∃ J, Maximal (Avoidable univ) J ∧ Tree.Seeds J G (fun _ _ ↦ True) ∧
        Tree.Valid J G 0 VV root ∧ ¬∃ t, Tree.Valid J G 0 VV t ∧ Step root t := by
  have : LocallyCompactSpace Z := lc
  obtain ⟨J, hj⟩ := exists_maximal_avoidable (univ : Set Z)
  exact ⟨inferInstance, inferInstance, lc, win_Z, inferInstance, inferInstance,
    fun i ↦ ⟨G_open i, G_dense i⟩, J, hj, seeds hj G_open G_dense, valid_root hj.prop, no_step⟩

end Prep

end TopologyByExample.WAnchors
