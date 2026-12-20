/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.CornerLink
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local rigidity of the corner cubes

As long as the origin stays low in the third coordinate, horizontal lines
through a high open box have thin swept preimages. Transverse rigidity in two
directions fixes the high box. Since every modified neighbourhood of the
origin meets that box, the origin also remains fixed. This propagates for
the entire time interval and rules out contraction of any neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotCorner

variable {r : Rule} {U : Set (Space r)} {B : Set Cube}

/-- A modified neighbourhood of the origin contains the complement of a closed
thin set. This also applies to relative neighbourhoods. -/
private theorem thin_outside {o : U} (ho : o.val = up r 0) (hu : U ∈ 𝓝 (up r 0))
    {W : Set U} (hw : W ∈ 𝓝 o) :
    ∃ S : Set Cube, IsClosed S ∧ Thin S ∧ ∀ x : U, x ∉ W → down x.val ∈ S := by
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype U o W).mp hw
  rw [ho] at hv
  obtain ⟨A, ha, hopen, hm⟩ := mem_nhds_iff.mp (inter_mem hu hv)
  exact ⟨_, (hopen.preimage continuous_up).isClosed_compl,
    (small_of_mem_nhds (Or.inl rfl) (hopen.mem_nhds hm)).1,
    fun x hx h ↦ hx (hs (ha h).2)⟩

/-- If the origin avoids a closed axis, then every point that maps onto the
axis at some time lies in one closed thin set. -/
theorem thin_sweep {o : U} (ho : o.val = up r 0) (hu : U ∈ 𝓝 (up r 0))
    {H : I × U → Space r} (hc : Continuous H) {y : Cube} {i : Fin 3}
    (hd : 1 ∉ axis i y) (havoid : ∀ t, down (H (t, o)) ∉ axis i y) :
    ∃ S : Set Cube, IsClosed S ∧ Thin S ∧
      ∀ t, ∀ x : U, down (H (t, x)) ∈ axis i y → down x.val ∈ S := by
  obtain ⟨A, W, _, hw, ha, hm, hs⟩ := generalized_tube_lemma
    (isCompact_univ (X := I)) (isCompact_singleton (x := o))
    ((closed_axis (r := r) hd).isOpen_compl.preimage hc)
    (by rintro ⟨t, x⟩ ⟨_, hx : x = o⟩; subst x; exact havoid t)
  obtain ⟨S, hsc, hthin, hsub⟩ := thin_outside ho hu (hw.mem_nhds (hm rfl))
  exact ⟨S, hsc, hthin, fun t x h ↦ hsub x fun hx ↦ hs
    (show (t, x) ∈ A ×ˢ W from ⟨ha trivial, hx⟩) h⟩

/-- Transfer the ordinary obstruction to a homotopy in the modified topology. -/
theorem stay_on_axis {o : U} (ho : o.val = up r 0) (hu : U ∈ 𝓝 (up r 0))
    (hB : IsOpen B) (hsub : B ⊆ up r ⁻¹' U)
    (hint : ∀ x ∈ B, ∀ j, 0 < x j ∧ x j < 1)
    {H : I × U → Space r} (hc : Continuous H)
    (h₀ : ∀ x : U, down x.val ∈ B → H (0, x) = x.val)
    {y : U} (hy : down y.val ∈ B) (i : Fin 3) (hd : 1 ∉ axis i (down y.val))
    (havoid : ∀ t, down (H (t, o)) ∉ axis i (down y.val)) :
    down (H (1, y)) ∈ axis i (down y.val) := by
  classical
  obtain ⟨S, hsc, hthin, hs⟩ := thin_sweep ho hu hc hd havoid
  let G (p : I × Cube) := if h : up r p.2 ∈ U then H (p.1, ⟨_, h⟩) else up r p.2
  have he (t : I) (x : Cube) (hx : up r x ∈ U) :
      G (t, x) = H (t, ⟨_, hx⟩) := by simp only [G, dite_eq_left hx]
  have hg : ContinuousOn (down ∘ G) (univ ×ˢ B) := by
    rw [continuousOn_iff_continuous_domRestrict]
    let f (p : (univ : Set I) ×ˢ B) : U := ⟨up r p.val.2, hsub p.property.2⟩
    have hf : Continuous f :=
      (continuous_up.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
    have hg' : Continuous (fun p : (univ : Set I) ×ˢ B ↦ G p.val) := by
      refine (hc.comp ((continuous_fst.comp continuous_subtypeVal).prodMk hf)).congr ?_
      intro p
      exact (he _ _ (hsub p.property.2)).symm
    exact continuous_of_sequential hg'
  have h₀' (x : Cube) (hx : x ∈ B) : (down ∘ G) (0, x) = x := by
    rw [Function.comp_apply, he _ _ (hsub hx), h₀ _ hx]
  have h := preserve_axis hB hint hy i hg h₀' hsc hthin (by
    intro t x hx
    rw [Function.comp_apply, he _ _ (hsub hx)]
    exact hs t ⟨up r x, hsub hx⟩)
  rw [Function.comp_apply, he _ _ y.property] at h
  exact h

variable {m : I}

/-- While the origin remains below a high open set, that set and the
origin stay fixed. -/
theorem stay_fixed {o : U} (ho : o.val = up r 0) (hu : U ∈ 𝓝 (up r 0))
    (hB : IsOpen B) (hne : B.Nonempty) (hsub : B ⊆ up r ⁻¹' U)
    (hint : ∀ x ∈ B, ∀ j, 0 < x j ∧ x j < 1)
    (hhigh : ∀ x ∈ B, m < x 2) (hm : m < 1)
    {H : I × U → Space r} (hc : Continuous H)
    (h₀ : ∀ x : U, down x.val ∈ B → H (0, x) = x.val)
    (hlow : ∀ t, down (H (t, o)) 2 < m) :
    ∀ x : U, x = o ∨ down x.val ∈ B → H (1, x) = x.val := by
  have hfixed (x : U) (hx : down x.val ∈ B) : H (1, x) = x.val := by
    have haxis (i : Fin 3) (hi : 2 ≠ i) :=
      stay_on_axis ho hu hB hsub hint hc h₀ hx i
        (fun h ↦ (hint _ hx 2).2.ne' (h 2 hi))
        (fun t h ↦ ((hlow t).trans (hhigh _ hx)).ne (h 2 hi))
    apply WithTopology.ofTopology_injective (topology r)
    funext j
    rcases eq_or_ne j 0 with rfl | h
    · exact haxis 1 (by decide) 0 (by decide)
    exact haxis 0 (by decide) j h
  rintro x (rfl | hx)
  · by_contra hn
    let V := {x : Cube | x 2 < m} \ {0, 1}
    have hv : IsOpen (down (r := r) ⁻¹' V) := by
      refine ⟨(isOpen_lt (continuous_apply 2) continuous_const).sdiff
        ((finite_singleton _ |>.insert _).isClosed), ?_⟩
      rintro y (h | ⟨_, h⟩) hy
      · exact (hy.2 (Or.inl h)).elim
      · exact (hy.2 (Or.inr h)).elim
    have hmem : down (H (1, x)) ∈ V := by
      refine ⟨hlow 1, ?_⟩
      rintro (h | h)
      · exact hn (ho.symm ▸ congrArg (up r) h)
      · have hh := hlow 1
        rw [show down (H (1, x)) = 1 from h] at hh
        exact hm.not_ge hh.le
    have hc' : Continuous (fun z : U ↦ H (1, z)) :=
      hc.comp (continuous_const.prodMk continuous_id)
    obtain ⟨S, _, hs, h⟩ := thin_outside ho hu ((hv.preimage hc').mem_nhds hmem)
    obtain ⟨y, hy, hys⟩ := hs.nonempty_diff hB hne
    apply hys
    apply h ⟨up r y, hsub hy⟩
    intro hmem'
    change down (H (1, ⟨up r y, hsub hy⟩)) ∈ V at hmem'
    rw [hfixed _ hy] at hmem'
    exact (hhigh y hy).not_ge hmem'.1.le
  exact hfixed x hx

/-- Reparametrize time so that the interval between two given instants stays
inside a prescribed order interval. -/
private theorem time_path {s t a b : I} (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) :
    ∃ p : Path s t, ∀ u, p u ∈ Icc a b := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  let q := PathConnectedSpace.somePath s t
  have hab := hs.1.trans hs.2
  let p (u : I) : Icc a b := projIcc a b hab (q u)
  have hc : Continuous p := continuous_projIcc.comp q.continuous
  refine ⟨⟨⟨fun u ↦ p u, hc.subtypeVal⟩, ?_, ?_⟩, fun u ↦ (p u).property⟩
  · change (projIcc a b hab (q 0)).val = s
    rw [q.source, projIcc_of_mem hab hs]
  · change (projIcc a b hab (q 1)).val = t
    rw [q.target, projIcc_of_mem hab ht]

/-- A homotopy starting at the inclusion fixes an open set high above the origin
and fixes the origin for its whole duration. -/
theorem rigid_high {o : U} (ho : o.val = up r 0) (hu : U ∈ 𝓝 (up r 0))
    (hB : IsOpen B) (hne : B.Nonempty) (hsub : B ⊆ up r ⁻¹' U)
    (hint : ∀ x ∈ B, ∀ j, 0 < x j ∧ x j < 1)
    (hhigh : ∀ x ∈ B, m < x 2) (hm₀ : 0 < m) (hm : m < 1)
    {H : I × U → Space r} (hc : Continuous H)
    (h₀ : ∀ x : U, H (0, x) = x.val) :
    ∀ t, ∀ x : U, x = o ∨ down x.val ∈ B → H (t, x) = x.val := by
  let T := {t : I | ∀ x : U, x = o ∨ down x.val ∈ B → H (t, x) = x.val}
  have htc : IsClosed T := by
    simp only [T, ofPred_forall]
    refine isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦ ?_
    exact isClosed_singleton.preimage (hc.comp (continuous_id.prodMk continuous_const))
  have hto : IsOpen T := by
    apply isOpen_iff_mem_nhds.mpr
    intro s hs
    let f (t : I) := down (H (t, o))
    have hf : Continuous f :=
      continuous_of_sequential (hc.comp (continuous_id.prodMk continuous_const))
    have hlow : {t : I | f t 2 < m} ∈ 𝓝 s := by
      refine (isOpen_lt ((continuous_apply 2).comp hf) continuous_const).mem_nhds ?_
      change down (H (s, o)) 2 < m
      rw [hs o (Or.inl rfl), ho]
      exact hm₀
    obtain ⟨a, b, hsa, hab, hsubl⟩ := exists_Icc_mem_subset_of_mem_nhds hlow
    refine mem_of_superset hab ?_
    intro t ht
    obtain ⟨p, hp⟩ := time_path hsa ht
    have hpc : Continuous (fun z : I × U ↦ H (p z.1, z.2)) :=
      hc.comp ((p.continuous.comp continuous_fst).prodMk continuous_snd)
    intro x hx
    have h := stay_fixed ho hu hB hne hsub hint hhigh hm hpc
      (fun z hz ↦ by rw [p.source]; exact hs z (Or.inr hz))
      (fun u ↦ hsubl (hp u)) x hx
    rwa [p.target] at h
  have he := IsClopen.eq_univ (s := T) ⟨htc, hto⟩ ⟨0, fun x _ ↦ h₀ x⟩
  exact fun t ↦ show t ∈ T from he.symm ▸ mem_univ _

/-- Every neighbourhood of the origin has non-nullhomotopic inclusion. -/
theorem not_nullhomotopic {U : Set (Space r)} (hu : U ∈ 𝓝 (up r 0)) :
    ¬(⟨Subtype.val, continuous_subtypeVal⟩ : C(U, Space r)).Nullhomotopic := by
  rintro ⟨c, ⟨H⟩⟩
  obtain ⟨m, hm₀, hm⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  obtain ⟨a, ham, ha⟩ := exists_between hm
  let D : Set Cube := univ.pi (fun _ ↦ Ioo m 1)
  have hd : IsOpen D := isOpen_set_pi finite_univ fun _ _ ↦ isOpen_Ioo
  have hne : D.Nonempty := ⟨fun _ ↦ a, fun _ _ ↦ ⟨ham, ha⟩⟩
  obtain ⟨V, hv, hvo, ho⟩ := mem_nhds_iff.mp hu
  let B := D ∩ up r ⁻¹' V
  have hb : IsOpen B := hd.inter (hvo.preimage continuous_up)
  obtain ⟨x, hx, hx'⟩ :=
    (small_of_mem_nhds (Or.inl rfl) (hvo.mem_nhds ho)).1.nonempty_diff hd hne
  have hxb : x ∈ B := ⟨hx, not_not.mp hx'⟩
  have hsub : B ⊆ up r ⁻¹' U := fun _ h ↦ hv h.2
  let o : U := ⟨up r 0, mem_of_mem_nhds hu⟩
  let y : U := ⟨up r x, hsub hxb⟩
  have h := rigid_high (o := o) rfl hu hb ⟨x, hxb⟩ hsub
    (fun _ h j ↦ ⟨hm₀.trans (h.1 j trivial).1, (h.1 j trivial).2⟩)
    (fun _ h ↦ (h.1 2 trivial).1) hm₀ hm H.continuous H.map_zero_left 1
  have hco : c = o.val := (H.map_one_left o).symm.trans (h o (Or.inl rfl))
  have hcy : c = y.val := (H.map_one_left y).symm.trans (h y (Or.inr hxb))
  exact (hm₀.trans (hx 2 trivial).1).ne (congrArg (fun z ↦ down z 2) (hco.symm.trans hcy))

/-- None of the three corner rules is semilocally contractible. -/
theorem not_semiContractible (r : Rule) : ¬LocalHomotopy.SemiContractible (Space r) := by
  intro h
  obtain ⟨U, hu, hc⟩ := h (up r 0)
  exact not_nullhomotopic hu hc

end TopologyByExample.PilotCorner
