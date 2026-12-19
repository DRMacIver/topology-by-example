/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
import Mathlib.Tactic.TypeStar

/-!
# Finite removal in biconnected spaces without a dispersion point

See the source notes in `notes/connectedness-separation-study/conjecture-5-formalization.md`.

This file was written by Gemini (Google's AI model) and reorganised by Codex (OpenAI's AI model)
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Ordinal Filter

namespace TopologyByExample

section FiniteRemoval

variable {X : Type*} [TopologicalSpace X]

/-- Neither set meets the closure of the other. -/
def SeparatedPair (a b : Set X) : Prop :=
  Disjoint a (closure b) ∧ Disjoint b (closure a)

/-- A disconnected set splits into two nonempty separated pieces. -/
theorem exists_separatedPair {s : Set X} (hs : ¬IsPreconnected s) :
    ∃ a b, a.Nonempty ∧ b.Nonempty ∧ a ∪ b = s ∧ SeparatedPair a b := by
  rw [isPreconnected_iff_subset_of_disjoint_closed] at hs
  push Not at hs
  obtain ⟨u, v, hu, hv, hcov, hd, hnu, hnv⟩ := hs
  obtain ⟨x, hxs, hxv⟩ := Set.not_subset.mp hnv
  obtain ⟨y, hys, hyu⟩ := Set.not_subset.mp hnu
  have hdis {z : X} (hz : z ∈ s) (hzu : z ∈ u) (hzv : z ∈ v) : False := by
    have h : z ∈ s ∩ (u ∩ v) := ⟨hz, hzu, hzv⟩
    rwa [hd] at h
  refine ⟨s ∩ u, s ∩ v, ⟨x, hxs, (hcov hxs).resolve_right hxv⟩,
    ⟨y, hys, (hcov hys).resolve_left hyu⟩, by grind, ?_, ?_⟩
  · exact Set.disjoint_left.mpr fun _ ha hb ↦
      hdis ha.1 ha.2 (closure_minimal inter_subset_right hv hb)
  · exact Set.disjoint_left.mpr fun _ hb ha ↦
      hdis hb.1 (closure_minimal inter_subset_right hu ha) hb.2

private theorem subset_left_or_right_of_separatedPair {s a b : Set X} (hs : IsPreconnected s)
    (hcov : s ⊆ a ∪ b) (hd : SeparatedPair a b) : s ⊆ a ∨ s ⊆ b := by
  have ha := Set.disjoint_left.mp hd.1
  have hb := Set.disjoint_left.mp hd.2
  have hc : s ⊆ closure a ∪ closure b :=
    hcov.trans (union_subset_union subset_closure subset_closure)
  have hi : s ∩ (closure a ∩ closure b) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x ⟨hx, hxa, hxb⟩
    exact (hcov hx).elim (fun h ↦ ha h hxb) (fun h ↦ hb h hxa)
  exact (isPreconnected_iff_subset_of_disjoint_closed.mp hs _ _ isClosed_closure
    isClosed_closure hc hi).imp
    (fun h _ hx ↦ (hcov hx).resolve_right (fun hs' ↦ hb hs' (h hx)))
    (fun h _ hx ↦ (hcov hx).resolve_left (fun hs' ↦ ha hs' (h hx)))

/-- Adjoining the deleted point to either side of a separation gives a preconnected set. -/
theorem isPreconnected_insert_of_separatedPair [PreconnectedSpace X] {p : X} {a b : Set X}
    (hc : a ∪ b = {p}ᶜ) (hd : SeparatedPair a b) : IsPreconnected (insert p b) := by
  by_contra hn
  obtain ⟨c, d, hcn, hdn, hcd, hsep⟩ := exists_separatedPair hn
  have contra {c d : Set X} (hcn : c.Nonempty) (hdn : d.Nonempty) (hcd : c ∪ d = insert p b)
      (hsep : SeparatedPair c d) (hpc : p ∈ c) : False := by
    have hdb : d ⊆ b := by
      intro x hx
      have hxb : x ∈ insert p b := hcd ▸ Or.inr hx
      exact hxb.resolve_left fun hxp ↦
        Set.disjoint_left.mp hsep.1 (hxp ▸ hpc) (subset_closure hx)
    have hse : SeparatedPair (a ∪ c) d := by
      constructor
      · exact disjoint_union_left.mpr ⟨hd.1.mono_right (closure_mono hdb), hsep.1⟩
      · rw [closure_union]
        exact disjoint_union_right.mpr ⟨hd.2.mono_left hdb, hsep.2⟩
    have hall : (univ : Set X) ⊆ (a ∪ c) ∪ d := by
      intro x _
      by_cases hxp : x = p
      · exact Or.inl (Or.inr (hxp ▸ hpc))
      have hab : x ∈ a ∪ b := hc.symm ▸ hxp
      rcases hab with ha | hb
      · exact Or.inl (Or.inl ha)
      · have hcd' : x ∈ c ∪ d := hcd.symm ▸ Or.inr hb
        exact hcd'.imp_left Or.inr
    rcases subset_left_or_right_of_separatedPair isPreconnected_univ hall hse with hl | hr
    · obtain ⟨x, hx⟩ := hdn
      exact Set.disjoint_left.mp hse.1 (hl trivial) (subset_closure hx)
    · obtain ⟨x, hx⟩ := hcn
      exact Set.disjoint_left.mp hse.1 (Or.inr hx) (subset_closure (hr trivial))
  have hpcd : p ∈ c ∪ d := hcd.symm ▸ mem_insert p b
  rcases hpcd with hpc | hpd
  · exact contra hcn hdn hcd hsep hpc
  · exact contra hdn hcn ((union_comm d c).trans hcd) ⟨hsep.2, hsep.1⟩ hpd

/-- A biconnected space without a dispersion point has no cut points. -/
theorem isPreconnected_compl_singleton_of_biconnected_not_dispersion [BiconnectedSpace X]
    (hnd : ¬HasDispersionPoint X) (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  by_contra hn
  obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_separatedPair hn
  have hnot_td : ¬IsTotallyDisconnected ({p}ᶜ : Set X) := fun htd ↦
    hnd ⟨p, htd⟩
  rw [IsTotallyDisconnected] at hnot_td
  push Not at hnot_td
  obtain ⟨C, hCp, hCc, hCn⟩ := hnot_td
  have hpa : p ∉ a := fun h ↦ by
    have : p ∈ ({p}ᶜ : Set X) := hab ▸ Or.inl h
    exact this rfl
  have hpb : p ∉ b := fun h ↦ by
    have : p ∈ ({p}ᶜ : Set X) := hab ▸ Or.inr h
    exact this rfl
  have hdis_ab : Disjoint a b := hsep.1.mono_right subset_closure
  rcases subset_left_or_right_of_separatedPair hCc (hab.symm ▸ hCp) hsep with hCa | hCb
  · have hpc : IsPreconnected (insert p b) := isPreconnected_insert_of_separatedPair hab hsep
    have hdisj : Disjoint C (insert p b) := by
      refine disjoint_insert_right.mpr ⟨fun h ↦ hCp h rfl, hdis_ab.mono_left hCa⟩
    obtain ⟨y, hyb⟩ := hbn
    have hpn : ¬(insert p b).Subsingleton := fun hs ↦
      hpb (hs (mem_insert p b) (mem_insert_of_mem p hyb) ▸ hyb)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hCc hpc hdisj).elim
      hCn.not_subsingleton hpn
  · have hpc : IsPreconnected (insert p a) :=
      isPreconnected_insert_of_separatedPair ((union_comm b a).trans hab) ⟨hsep.2, hsep.1⟩
    have hdisj : Disjoint C (insert p a) := by
      refine disjoint_insert_right.mpr ⟨fun h ↦ hCp h rfl, hdis_ab.symm.mono_left hCb⟩
    obtain ⟨x, hxa⟩ := han
    have hpn : ¬(insert p a).Subsingleton := fun hs ↦
      hpa (hs (mem_insert p a) (mem_insert_of_mem p hxa) ▸ hxa)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hCc hpc hdisj).elim
      hCn.not_subsingleton hpn

/-- Removing a single point from an infinite biconnected space without a dispersion point
still leaves a space with no dispersion point. -/
theorem not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion [BiconnectedSpace X]
    [Infinite X] (hnd : ¬HasDispersionPoint X) (p : X) :
    ¬HasDispersionPoint ({p}ᶜ : Set X) := by
  intro hd
  obtain ⟨⟨q, hqp⟩, hqtd⟩ := hd.exists_point
  have hD_td : IsTotallyDisconnected ({p, q}ᶜ : Set X) := by
    intro s hs hsc x hx y hy
    let t : Set ({p}ᶜ : Set X) := Subtype.val ⁻¹' s
    have hts : t ⊆ ({⟨q, hqp⟩}ᶜ : Set ({p}ᶜ : Set X)) := by
      intro z hz hzq
      have hze : z.val = q := congrArg Subtype.val hzq
      exact hs hz (Or.inr hze)
    have htc : IsPreconnected t := by
      rw [← IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' t = s := by
        apply image_preimage_eq_of_subset
        intro z hz
        exact ⟨⟨z, fun hzp ↦ hs hz (Or.inl hzp)⟩, rfl⟩
      rwa [himg]
    have hxp : x ∈ ({p}ᶜ : Set X) := fun h ↦ hs hx (Or.inl h)
    have hyp : y ∈ ({p}ᶜ : Set X) := fun h ↦ hs hy (Or.inl h)
    exact congrArg Subtype.val (hqtd t hts htc (x := ⟨x, hxp⟩) hx (y := ⟨y, hyp⟩) hy)
  have hD_inf : ({p, q}ᶜ : Set X).Infinite := ((Set.finite_singleton q).insert p).infinite_compl
  have hD_nontriv : ({p, q}ᶜ : Set X).Nontrivial := hD_inf.nontrivial
  have hD_not_conn : ¬IsPreconnected ({p, q}ᶜ : Set X) := fun hconn ↦
    let ⟨a, ha, b, hb, hab⟩ := hD_nontriv
    hab (hD_td _ subset_rfl hconn ha hb)
  obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_separatedPair hD_not_conn
  have hdis_ab : Disjoint a b := hsep.1.mono_right subset_closure
  have ha_sub : a ⊆ {p, q}ᶜ := hab ▸ subset_union_left
  have hb_sub : b ⊆ {p, q}ᶜ := hab ▸ subset_union_right
  -- `insert p a` is preconnected inside the connected space `{q}ᶜ`.
  have hq_conn : IsPreconnected ({q}ᶜ : Set X) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd q
  have hp_conn : IsPreconnected ({p}ᶜ : Set X) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p
  have hpa_conn : IsPreconnected (insert p a) := by
    let : PreconnectedSpace ({q}ᶜ : Set X) := isPreconnected_iff_preconnectedSpace.mp hq_conn
    have hpq : p ∈ ({q}ᶜ : Set X) := fun h ↦ hqp h.symm
    let a' : Set ({q}ᶜ : Set X) := Subtype.val ⁻¹' a
    let b' : Set ({q}ᶜ : Set X) := Subtype.val ⁻¹' b
    have hcov' : b' ∪ a' = ({⟨p, hpq⟩}ᶜ : Set ({q}ᶜ : Set X)) := by
      ext ⟨z, hzq⟩
      simp only [mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff, Subtype.mk.injEq,
        a', b']
      constructor
      · rintro (hzb | hza) hzp
        · exact hb_sub hzb (Or.inl hzp)
        · exact ha_sub hza (Or.inl hzp)
      · intro hzp
        have hzD : z ∈ ({p, q}ᶜ : Set X) := by
          rintro (rfl | rfl)
          · exact hzp rfl
          · exact hzq rfl
        exact (hab.symm ▸ hzD).symm
    have hsep' : SeparatedPair b' a' := by
      constructor
      · refine Set.disjoint_left.mpr fun z hzb hza ↦
          Set.disjoint_left.mp hsep.2 hzb ?_
        have := IsInducing.subtypeVal.closure_eq_preimage_closure_image a'
        rw [this] at hza
        exact closure_mono (image_preimage_subset _ _) hza
      · refine Set.disjoint_left.mpr fun z hza hzb ↦
          Set.disjoint_left.mp hsep.1 hza ?_
        have := IsInducing.subtypeVal.closure_eq_preimage_closure_image b'
        rw [this] at hzb
        exact closure_mono (image_preimage_subset _ _) hzb
    have hconn' := isPreconnected_insert_of_separatedPair hcov' hsep'
    have himg : Subtype.val '' insert (⟨p, hpq⟩ : ({q}ᶜ : Set X)) a' = insert p a := by
      ext z
      simp only [mem_image, mem_insert_iff, mem_preimage, a']
      constructor
      · rintro ⟨w, hw | hwa, rfl⟩
        · exact Or.inl (congrArg Subtype.val hw)
        · exact Or.inr hwa
      · rintro (hzp | hza)
        · exact ⟨⟨p, hpq⟩, Or.inl rfl, hzp.symm⟩
        · exact ⟨⟨z, fun h ↦ ha_sub hza (Or.inr h)⟩, Or.inr hza, rfl⟩
    rw [← himg]
    exact hconn'.image Subtype.val continuous_subtypeVal.continuousOn
  -- Symmetrically, `insert q b` is preconnected inside `{p}ᶜ`.
  have hqb_conn : IsPreconnected (insert q b) := by
    let : PreconnectedSpace ({p}ᶜ : Set X) := isPreconnected_iff_preconnectedSpace.mp hp_conn
    let a' : Set ({p}ᶜ : Set X) := Subtype.val ⁻¹' a
    let b' : Set ({p}ᶜ : Set X) := Subtype.val ⁻¹' b
    have hcov' : a' ∪ b' = ({⟨q, hqp⟩}ᶜ : Set ({p}ᶜ : Set X)) := by
      ext ⟨z, hzp⟩
      simp only [mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff, Subtype.mk.injEq,
        a', b']
      constructor
      · rintro (hza | hzb) hzq
        · exact ha_sub hza (Or.inr hzq)
        · exact hb_sub hzb (Or.inr hzq)
      · intro hzq
        have hzD : z ∈ ({p, q}ᶜ : Set X) := by
          rintro (rfl | rfl)
          · exact hzp rfl
          · exact hzq rfl
        have hzab : z ∈ a ∪ b := hab.symm ▸ hzD
        exact hzab
    have hsep' : SeparatedPair a' b' := by
      constructor
      · refine Set.disjoint_left.mpr fun z hza hzb ↦
          Set.disjoint_left.mp hsep.1 hza ?_
        have := IsInducing.subtypeVal.closure_eq_preimage_closure_image b'
        rw [this] at hzb
        exact closure_mono (image_preimage_subset _ _) hzb
      · refine Set.disjoint_left.mpr fun z hzb hza ↦
          Set.disjoint_left.mp hsep.2 hzb ?_
        have := IsInducing.subtypeVal.closure_eq_preimage_closure_image a'
        rw [this] at hza
        exact closure_mono (image_preimage_subset _ _) hza
    have hconn' := isPreconnected_insert_of_separatedPair hcov' hsep'
    have himg : Subtype.val '' insert (⟨q, hqp⟩ : ({p}ᶜ : Set X)) b' = insert q b := by
      ext z
      simp only [mem_image, mem_insert_iff, mem_preimage, b']
      constructor
      · rintro ⟨w, hw | hwb, rfl⟩
        · exact Or.inl (congrArg Subtype.val hw)
        · exact Or.inr hwb
      · rintro (hzq | hzb)
        · exact ⟨⟨q, hqp⟩, Or.inl rfl, hzq.symm⟩
        · exact ⟨⟨z, fun h ↦ hb_sub hzb (Or.inl h)⟩, Or.inr hzb, rfl⟩
    rw [← himg]
    exact hconn'.image Subtype.val continuous_subtypeVal.continuousOn
  have hdisj : Disjoint (insert p a) (insert q b) := by
    rw [disjoint_insert_left, disjoint_insert_right]
    refine ⟨?_, ?_, hdis_ab⟩
    · rintro (hpq | hpb)
      · exact hqp hpq.symm
      · exact hb_sub hpb (Or.inl rfl)
    · exact fun hqa ↦ ha_sub hqa (Or.inr rfl)
  obtain ⟨x, hxa⟩ := han
  obtain ⟨y, hyb⟩ := hbn
  have hpa_n : ¬(insert p a).Subsingleton := fun hs ↦
    ha_sub hxa (Or.inl (hs (mem_insert_of_mem p hxa) (mem_insert p a)))
  have hqb_n : ¬(insert q b).Subsingleton := fun hs ↦
    hb_sub hyb (Or.inr (hs (mem_insert_of_mem q hyb) (mem_insert q b)))
  exact (BiconnectedSpace.subsingleton_or_subsingleton hpa_conn hqb_conn hdisj).elim hpa_n hqb_n

/-- **Miller's theorem.** Removing any finite subset from an infinite biconnected
space without a dispersion point leaves a connected space without a dispersion point. -/
theorem isPreconnected_and_not_hasDispersionPoint_compl_finite [BiconnectedSpace X] [Infinite X]
    (hnd : ¬HasDispersionPoint X) {F : Set X} (hF : F.Finite) :
    IsPreconnected Fᶜ ∧ ¬HasDispersionPoint (Fᶜ : Set X) := by
  refine Set.Finite.induction_on F hF ?_ ?_
  · have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
    refine ⟨by simpa using isPreconnected_univ, fun hd ↦ hnd ?_⟩
    exact hasDispersionPoint_of_homeomorph
      ((Homeomorph.setCongr (by simp : (∅ : Set X)ᶜ = Set.univ)).trans
        (Homeomorph.Set.univ X)) hd
  · intro p s hps hs ih
    obtain ⟨hs_conn, hs_nd⟩ := ih
    let : BiconnectedSpace (sᶜ : Set X) := biconnectedSpace_of_isPreconnected hs_conn
    let : Infinite (sᶜ : Set X) := hs.infinite_compl.to_subtype
    have hsub_conn : IsPreconnected (({⟨p, hps⟩}ᶜ : Set (sᶜ : Set X))) :=
      isPreconnected_compl_singleton_of_biconnected_not_dispersion hs_nd ⟨p, hps⟩
    have hsub_nd : ¬HasDispersionPoint (({⟨p, hps⟩}ᶜ : Set (sᶜ : Set X))) :=
      not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hs_nd ⟨p, hps⟩
    have himg : Subtype.val '' ({⟨p, hps⟩}ᶜ : Set (sᶜ : Set X)) = (insert p s)ᶜ := by
      ext x
      simp only [mem_image, mem_compl_iff, mem_singleton_iff, mem_insert_iff, not_or]
      constructor
      · rintro ⟨⟨y, hys⟩, hyp, rfl⟩
        exact ⟨fun h ↦ hyp (Subtype.ext h), hys⟩
      · rintro ⟨hxp, hxs⟩
        exact ⟨⟨x, hxs⟩, fun h ↦ hxp (congrArg Subtype.val h), rfl⟩
    refine ⟨?_, ?_⟩
    · rw [← himg]
      exact hsub_conn.image Subtype.val continuous_subtypeVal.continuousOn
    · intro hd
      let e : ({⟨p, hps⟩}ᶜ : Set (sᶜ : Set X)) ≃ₜ ((insert p s)ᶜ : Set X) :=
        { toFun := fun z ↦ ⟨z.val.val, by
            rintro (hzp | h)
            · exact z.property (Subtype.ext hzp)
            · exact z.val.property h⟩
          invFun := fun z ↦ ⟨⟨z.val, fun h ↦ z.property (Or.inr h)⟩,
            fun h ↦ z.property (Or.inl (congrArg Subtype.val h))⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl
          continuous_toFun := by fun_prop
          continuous_invFun := by fun_prop }
      exact hsub_nd (hasDispersionPoint_of_homeomorph e.symm hd)

/-- Every nontrivial connected T₁ space is infinite. -/
theorem infinite_of_t1_nontrivial_preconnected [T1Space X] [Nontrivial X]
    [PreconnectedSpace X] : Infinite X := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have : DiscreteTopology X := Finite.instDiscreteTopology
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hall : ({x} : Set X) = Set.univ := (isClopen_discrete {x}).eq_univ ⟨x, rfl⟩
  have hyx : y ∈ ({x} : Set X) := hall ▸ mem_univ y
  exact hxy hyx.symm

/-- Every homeomorphism fixes the dispersion point of a T₁ space. -/
theorem fixes_dispersion_point [T1Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (e : X ≃ₜ X) : e p = p := by
  by_contra h
  have hn : Nontrivial X := ⟨e p, p, h⟩
  have hi : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hs := hp _ (connectedComponentIn_subset ({p}ᶜ : Set X) (e p))
    isPreconnected_connectedComponentIn
  have hc := isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
    (show e p ∉ ({p} : Set X) from h)
  rw [hs.eq_singleton_of_mem (mem_connectedComponentIn h)] at hc
  have he : e '' ({p}ᶜ : Set X) = {e p}ᶜ := by
    rw [Set.image_compl_eq e.bijective, image_singleton]
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hp
  rw [he] at ht
  exact (finite_singleton (e p)).infinite_compl.not_finite (ht _ subset_rfl hc).finite

/-- In a nontrivial T₁ biconnected space without a dispersion point, the complement of
every finite set is connected. -/
theorem isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X)
    {F : Set X} (hF : F.Finite) : IsPreconnected Fᶜ := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  exact (isPreconnected_and_not_hasDispersionPoint_compl_finite hnd hF).1

end FiniteRemoval

end TopologyByExample
