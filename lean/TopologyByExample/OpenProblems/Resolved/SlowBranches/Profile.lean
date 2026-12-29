/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Labels
public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Result
public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Quotient

/-!
# A small connected completely normal compactum of uncountable tightness

The adjacent blocks persist in the splitting extension. Glue the restricted
resolution along the connected remainder of the slowly varying labels.
The bound by one height and one label survives restriction and gluing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.SlowBranches

open Cardinal _root_.OnePoint CompactHausdorff EfimovResolution ConnectedEfimov
open IntervalSplitting IntervalSplitting.Slow

private theorem card_lab (d : Slow.System) : #(Lab d) ≤ 𝔠 := by
  let f : ℕ ⊕ Branch → OnePoint ℕ × Cube := Sum.elim (pts d) fun x ↦ (∞, d.D.read x)
  have hs : LSet d ⊆ range f := by
    intro y hy
    let z : Lab d := ⟨y, hy⟩
    rcases mem_rem_or_eq_lab d z with hz | ⟨n, hn⟩
    · obtain ⟨x, hx⟩ := snd_mem_KSet d hz
      exact ⟨Sum.inr x, Prod.ext (show z.val.1 = ∞ from hz).symm hx⟩
    · exact ⟨Sum.inl n, congrArg Subtype.val hn.symm⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  rw [mk_sum, lift_id, lift_id, mk_nat, card_branch, d.power]
  exact (add_le_add_left aleph0_lt_continuum.le 𝔠).trans
    (add_eq_self aleph0_lt_continuum.le).le

/-- The small connected profile without nontrivial convergent sequences. -/
theorem op5857 (h : ClubLabels.Hypothesis) :
    CompactProfiles.CompactProfile0011000000000000010000000001 := by
  obtain ⟨hc, S, hs⟩ := Forcing.SmallSplitting.realHypothesis h.1
  obtain ⟨d⟩ := system_of_rows S hs hc
  obtain ⟨G, hadj⟩ := LabelledEfimov.scheme_of_clubs (ClubLabels.traces h.2)
  obtain ⟨l, hl, r, hr, hlr⟩ := exists_two_rem d
  obtain ⟨x, hx, hxl, hxr⟩ := exists_rem_ne d hl hr hlr
  have D : GlueData G (lab d) (rem d) l r :=
    { iso := isOpen_singleton_lab d
      cov := mem_rem_or_eq_lab d
      out := lab_not_mem_rem d
      den := fun _ hy U hU k ↦
        frequently_atTop.1 (mapClusterPt_iff_frequently.1 (mapClusterPt_of_mem_rem d hy) U hU) k
      slow := fun hm hx ↦ lab_slow d hm hx
      adj := hadj
      conn := isPreconnected_rem d
      hl := hl
      hr := hr
      lr := hlr
      third := ⟨x, hx, hxl, hxr⟩ }
  have hR := compactSpace_R D
  have : SequentiallyDiscreteSpace (R G (lab d) (rem d)) :=
    sequentiallyDiscrete_R G (lab d) (rem d)
      sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  have := sequentiallyDiscrete_glue D
  have hsize : #(Glue D) ≤ 𝔠 := (mk_le_of_surjective (surjective_glue D)).trans
    ((mk_subtype_le _).trans (LabelledEfimov.resolution_card G (lab d) (card_lab d)))
  exact ⟨Glue D, inferInstance, compactSpace_glue D, t2Space_glue D, hsize, not_ccc_glue D,
    not_countablyTight_glue D, sequentiallyDiscrete_not_hasNontrivialConvergentSequence,
    completelyNormal_glue D, preconnectedSpace_glue D⟩

end TopologyByExample.OpenProblems.Resolved.SlowBranches
