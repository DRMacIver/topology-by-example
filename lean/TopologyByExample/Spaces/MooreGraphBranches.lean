/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphNormalExamples
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Recording the tips of a branch space

For a set of binary sequences record the intersections of the
neighbourhoods at its tips. Normality of this graph is exactly the
relative Fσ condition on all subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Branches

open Set Cardinal TopologicalSpace MrowkaQSetConstruction MrowkaQSet

variable (T : Set (ℕ → Bool))

/-- The closed discrete set of tips. -/
def tips := range (tip : T → MrowkaQSet T)

theorem tips_closed : IsClosed (tips T) := isClosed_range_tip

theorem tips_discrete : IsDiscrete (tips T) :=
  isDiscrete_iff_discreteTopology.mpr discreteTopology_range_tip

theorem mk_tips : #(tips T) = #T := mk_range_eq _ fun _ _ he ↦ tip.inj he

/-- A family of decreasing bases at the tips. -/
def bases : LocalBases (tips T) :=
  (LocalBases.exists_of_regular (tips_closed T) (tips_discrete T)).some

/-- The graph of intersections of the chosen bases. -/
def graph : Data (tips T) := (bases T).record

theorem unseparated (h : ¬T.Countable) : ¬(graph T).Separated univ := by
  apply (bases T).unseparated
  rintro ⟨U, hu, hd⟩
  have hc := Pairwise.countable_of_isOpen_disjoint (s := U) hd
    (fun i ↦ (hu i).1) (fun i ↦ ⟨i.val, (hu i).2⟩)
  exact h (le_aleph0_iff_set_countable.mp
    ((mk_tips T).symm.le.trans (mk_le_aleph0_iff.mpr hc)))

private theorem closed_layer (U : Set (MrowkaQSet T)) (n : ℕ) :
    IsClosed {q | node (branchPrefix q n) ∈ U} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro q hq
  refine ⟨_, ?_, isOpen_cyl _, self_mem_cyl_branchPrefix q n⟩
  intro r hr h
  have he : branchPrefix r n = branchPrefix q n :=
    (branchPrefix_eq_iff _ _ _ _).mpr ⟨rfl, (mem_cyl_branchPrefix_iff _ _ _).mp hr⟩
  exact hq (show node (branchPrefix q n) ∈ U from he ▸ (show node (branchPrefix r n) ∈ U from h))

theorem normal_iff : NormalSpace (graph T).Space ↔ IsQSubset T := by
  constructor
  · intro h S hs
    let a (q : T) : tips T := ⟨tip q, mem_range_self q⟩
    let P := a '' {q | q.val ∈ S}
    let Q := a '' {q | q.val ∉ S}
    have hd : Disjoint P Q := by
      apply disjoint_left.mpr
      rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
      have he' : y = x := tip.inj (congrArg Subtype.val he)
      exact hy (he'.symm ▸ hx)
    obtain ⟨U, W, hu, hw, hp, hq, he⟩ := ((bases T).across_iff hd).mp
      (((graph T).normal_iff.mp h) _ _ hd)
    let F (n : ℕ) := ⋂ m ≥ n, {q | node (branchPrefix q m) ∈ U}
    refine ⟨F, fun n ↦ isClosed_iInter fun m ↦
      isClosed_iInter fun _ ↦ closed_layer T U m, ?_⟩
    ext q
    constructor
    · intro hq'
      let t : T := ⟨q, hs hq'⟩
      obtain ⟨n, hn⟩ := isOpen_iff_forall_tip.mp hu t (hp ⟨a t, ⟨t, hq', rfl⟩, rfl⟩)
      exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦
        hn (.inr ⟨m, hm, rfl⟩), hs hq'⟩
    intro hf
    obtain ⟨n, hm, hq'⟩ := mem_iUnion.mp hf
    let t : T := ⟨q, hq'⟩
    by_contra hn
    obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hw t (hq ⟨a t, ⟨t, hn, rfl⟩, rfl⟩)
    exact disjoint_left.mp he (mem_iInter₂.mp hm (max n k) (le_max_left _ _))
      (hk (.inr ⟨_, le_max_right _ _, rfl⟩))
  intro h
  have : CompletelyNormalSpace (MrowkaQSet T) := completelyNormalSpace_of_relative_fSigma h
  exact (bases T).normal (tips_closed T) (tips_discrete T)

end TopologyByExample.MooreGraphs.Branches
