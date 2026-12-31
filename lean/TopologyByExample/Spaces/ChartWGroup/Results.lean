/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartWGroup.Contact
public import TopologyByExample.Spaces.ChartGood.Results

/-!
# Good’s manifold has no continuous injection into a Hausdorff W-group

Every separable family of maps into a Hausdorff subspace of a
W-group collapses the same pair at each of a club of cuts. The
geometric argument works independently of the guessing hypothesis
used for normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open ChartGood GoodManifold OrdinalCombinatorics TopologicalSpace Order

variable {D : StageData} (H : Model D)

include H in
/-- A separable family of maps into a Hausdorff space embeddable in
a W-group collapses a common pair over each cut in a club. -/
theorem collapsed_club {S Y : Type*} [TopologicalSpace S] [SeparableSpace S]
    [TopologicalSpace Y] [T2Space Y] [EmbedsInWGroup Y]
    {f : S × D.Space → Y} (hf : Continuous f) :
    ∃ C : Set Index, IsClub C ∧ ∀ a : PositiveIndex, a.val ∈ C →
      ∃ p : D.Space, proj p = positiveCut a ∧ alt p = 1 ∧ p ≠ edge D a icoZero ∧
        ∀ s : S, f (s,p) = f (s,edge D a icoZero) := by
  let g (z : OpenLongRay × (Ioo (0 : ℝ) 1 × S)) :=
    f (z.2.2, inside D (z.1, z.2.1))
  have hg : Continuous g :=
    hf.comp ((continuous_snd.comp continuous_snd).prodMk
      (H.strip.continuous.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))))
  obtain ⟨A, ha, hu, he⟩ := long_paired_unique hg
  let B := closure ((Subtype.val : OpenLongRay → LongRay) '' A)
  have hb : ¬ BddAbove B := by
    rintro ⟨z,hz⟩
    obtain ⟨w, hw⟩ := exists_gt z
    obtain ⟨x, hx, h⟩ := hu ⟨w, bot_le.trans_lt hw⟩
    exact hw.not_ge ((show w ≤ x.val from h).trans (hz (subset_closure (mem_image_of_mem _ hx))))
  refine ⟨_, isClub_cut_preimage isClosed_closure hb, fun a h ↦ ?_⟩
  have hc : positiveCut a ∈ closure A := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact h
  obtain ⟨p, hp, ht, hn, hpair⟩ := paired_origins H a
  refine ⟨p, hp, ht, hn, fun s ↦ he _ (ha.closure_subset hc) _ _ ?_⟩
  have hcont : Continuous (fun x ↦ f (s,x)) := hf.comp (continuous_const.prodMk continuous_id)
  intro b hb U hU V hV
  obtain ⟨x,hx,z,hz,t,hx',hz'⟩ := hpair b hb _
    (hcont.continuousAt.preimage_mem_nhds hU) _ (hcont.continuousAt.preimage_mem_nhds hV)
  exact ⟨x,hx,z,hz,(t,s),hx',hz'⟩

include H in
/-- The obstruction applies even to a continuous injection, without
requiring continuity of its inverse. -/
theorem no_injection {Y : Type*} [TopologicalSpace Y] [T2Space Y] [EmbedsInWGroup Y]
    {f : D.Space → Y} (hf : Continuous f) : ¬ Injective f := by
  obtain ⟨C, hc, h⟩ := collapsed_club H
    (hf.comp (continuous_snd (X := Unit)))
  obtain ⟨a,ha,ha'⟩ := hc.isCofinal (next zero)
  obtain ⟨_, -, -, hn, he⟩ := h ⟨a, (lt_next _).trans_le ha'⟩ ha
  exact fun hi ↦ hn (hi (he ()))

/-- No continuous injection into a Hausdorff subspace of a W-group
exists for the selected surface. -/
theorem good_no_injection (h : ClubGuessingStar)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [EmbedsInWGroup Y]
    {f : Space h → Y} (hf : Continuous f) : ¬ Injective f :=
  no_injection (model h) hf

/-- Good's Dowker manifold does not embed into any W-group. -/
theorem good_no_embedding (h : ClubGuessingStar) : ¬ EmbedsInWGroup (Space h) := by
  intro _
  exact good_no_injection h continuous_id injective_id

end TopologyByExample.ChartWGroup
