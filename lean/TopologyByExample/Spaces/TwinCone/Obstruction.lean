/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Radial
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# The obstruction at the meeting point

A contraction must take nearby points through each of the two tips.
At the first time the central track hits one tip, a neighbourhood has
so far avoided the other. Points in the opposite cone then cannot
have followed the central track into the first cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.TwinCone

private theorem away {U : Set Space} (hu : U ∈ 𝓝 centre)
    {i : Arm → Space} (hi : Continuous i) (he : i foot = centre)
    {p : Space → Arm} (hp : ∀ y, p (i y) = y)
    {V : Set U} (hv : V ∈ 𝓝 (⟨centre, mem_of_mem_nhds hu⟩ : U)) :
    ∃ x ∈ V, p x.val ∉ range axis := by
  have h : (Subtype.val '' V : Set Space) ∈ 𝓝 centre := by
    rw [← nhdsWithin_eq_nhds.mpr hu]
    exact mem_nhds_subtype_iff_nhdsWithin.mp hv
  let j := fun x ↦ i (q (x, 1))
  have hj : Continuous j := hi.comp (continuous_q.comp (continuous_id.prodMk continuous_const))
  have ho : j origin = centre := he
  obtain ⟨x, hx, hn⟩ := mem_closure_iff_nhds.mp origin_accum _
    (hj.continuousAt.preimage_mem_nhds (show Subtype.val '' V ∈ 𝓝 (j origin) by rwa [ho]))
  obtain ⟨v, hv, heq⟩ := hx
  refine ⟨v, hv, ?_⟩
  rw [heq, show j x = i (q (x, 1)) from rfl, hp, on_axis]
  exact hn

private theorem no_collapse {U : Set Space} (hu : U ∈ 𝓝 centre)
    {i : Arm → Space} (hi : Continuous i) (he : i foot = centre)
    {p : Space → Arm} (hp : ∀ y, p (i y) = y)
    {F : I × U → Arm} (hf : Continuous F) (h0 : ∀ x, F (0, x) = p x.val)
    (b : I) (hsafe : ∀ t ≤ b, F (t, ⟨centre, mem_of_mem_nhds hu⟩) ≠ tip)
    (hend : ∀ᶠ x in 𝓝 (⟨centre, mem_of_mem_nhds hu⟩ : U), F (b, x) = foot) : False := by
  let c : U := ⟨centre, mem_of_mem_nhds hu⟩
  have hs : Iic b ×ˢ {c} ⊆ {z | F z ≠ tip} := by
    rintro ⟨t, x⟩ ⟨ht, hx⟩
    rw [show x = c from hx]
    exact hsafe t ht
  obtain ⟨_, V, _, hv, hb, hc, h⟩ := generalized_tube_lemma isClosed_Iic.isCompact
    isCompact_singleton (isOpen_ne_fun hf continuous_const) hs
  obtain ⟨x, ⟨hx, hx'⟩, hn⟩ := away hu hi he hp
    (inter_mem (hv.mem_nhds (hc (mem_singleton c))) hend)
  let g : Iic b → Arm := fun t ↦ F (t.val, x)
  have hg : Continuous g := hf.comp (continuous_subtypeVal.prodMk continuous_const)
  have hne (t : Iic b) : g t ≠ tip := h ⟨hb t.property, hx⟩
  have : PreconnectedSpace (Iic b) := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Iic
  have hax : g ⟨b, le_rfl⟩ ∈ range axis := by
    change F (b, x) ∈ range axis
    rw [show F (b, x) = foot from hx']
    exact foot_axis
  apply hn
  rw [← h0 x]
  exact stays_on_axis hg hne hax ⟨0, unitInterval.nonneg'⟩

private theorem other {Z : Type} [TopologicalSpace Z] {g : Z → Space} (hg : Continuous g)
    {p r : Space → Arm} (hp : Continuous p) (hr : ∀ x, p x = foot ∨ r x = foot)
    {c : Z} (h : p (g c) = tip) : ∀ᶠ z in 𝓝 c, r (g z) = foot := by
  have hne : p (g c) ≠ foot := fun he ↦ foot_ne_tip (he.symm.trans h)
  exact Filter.mem_of_superset ((isOpen_ne_fun (hp.comp hg) continuous_const).mem_nhds hne)
    fun z hz ↦ (hr (g z)).resolve_left hz

/-- No neighbourhood of the common base centre contracts in the two cones. -/
theorem not_semi : ¬LocalHomotopy.SemiContractible Space := by
  intro h
  obtain ⟨U, hu, y, ⟨H⟩⟩ := h centre
  let c : U := ⟨centre, mem_of_mem_nhds hu⟩
  let p : Space → Arm := fun x ↦ x.val.1
  let r : Space → Arm := fun x ↦ x.val.2
  have hp : Continuous p := continuous_subtypeVal.fst
  have hr : Continuous r := continuous_subtypeVal.snd
  have a := no_collapse hu continuous_left rfl (p := p) (fun _ ↦ rfl)
    (hp.comp H.continuous) (fun x ↦ congrArg p (H.map_zero_left x))
  have d := no_collapse hu continuous_right rfl (p := r) (fun _ ↦ rfl)
    (hr.comp H.continuous) (fun x ↦ congrArg r (H.map_zero_left x))
  let T : Set I := {t | p (H (t, c)) = tip ∨ r (H (t, c)) = tip}
  have hc : Continuous (fun t ↦ H (t, c)) :=
    H.continuous.comp (continuous_id.prodMk continuous_const)
  have ht : IsClosed T := (isClosed_eq (hp.comp hc) continuous_const).union
    (isClosed_eq (hr.comp hc) continuous_const)
  by_cases hT : T.Nonempty
  · obtain ⟨b, hb, hmin⟩ := ht.isCompact.exists_isLeast hT
    have hg : Continuous (fun x ↦ H (b, x)) :=
      H.continuous.comp (continuous_const.prodMk continuous_id)
    rcases hb with hb | hb
    · apply d b _ (other hg hp (fun x ↦ x.property) hb)
      intro t ht he
      have eq : t = b := le_antisymm ht (hmin (show t ∈ T from Or.inr he))
      subst t
      exact (H (b, c)).property.elim (fun e ↦ foot_ne_tip (e.symm.trans hb))
        fun e ↦ foot_ne_tip (e.symm.trans he)
    · apply a b _ (other hg hr (fun x ↦ x.property.symm) hb)
      intro t ht he
      have eq : t = b := le_antisymm ht (hmin (show t ∈ T from Or.inl he))
      subst t
      exact (H (b, c)).property.elim (fun e ↦ foot_ne_tip (e.symm.trans he))
        fun e ↦ foot_ne_tip (e.symm.trans hb)
  · rcases y.property with hy | hy
    · exact a 1 (fun t _ e ↦ hT ⟨t, Or.inl e⟩) (Eventually.of_forall fun x ↦
        (congrArg p (H.map_one_left x)).trans hy)
    · exact d 1 (fun t _ e ↦ hT ⟨t, Or.inr e⟩) (Eventually.of_forall fun x ↦
        (congrArg r (H.map_one_left x)).trans hy)

end TopologyByExample.TwinCone
