/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Structural obstructions for completely metrizable biconnected spaces

This file proves ZFC structural obstructions constraining any potential counterexample to
Conjecture 5 (a nontrivial completely metrizable biconnected space without a dispersion point),
with particular focus on the non-separable regime and local/gluing structure.

## Main results

* `dispersion_point_unique_of_t1_nontrivial_preconnected`:
  every nontrivial T₁ preconnected space has at most one dispersion point.
* `polish_or_nonseparablyConnected_of_completelyMetrizable_biconnected_not_dispersion`:
  every nontrivial completely metrizable biconnected space without a dispersion point either
  contains a closed Polish nontrivial biconnected subspace without a dispersion point, or yields
  (after deleting at most one point) a nontrivial completely metrizable dispersion-free
  biconnected space that is nonseparably connected (every separable connected subset is a
  singleton).
* `subsingleton_setOf_not_exists_totallyDisconnected_nhds`:
  in any Hausdorff biconnected space, at most one point fails to have a totally disconnected
  open neighbourhood.
* `exists_compl_atMostOne_locallyTotallyDisconnected`:
  removing at most one point from a nontrivial completely metrizable dispersion-free biconnected
  space leaves a space with the same properties in which every point has a totally disconnected
  open neighbourhood.
* `exists_cutLevel_totallyDisconnected_of_real`:
  for any real-valued function on a biconnected space, there is a cut level separating
  totally disconnected sublevel sets from totally disconnected superlevel sets.
* `subsingleton_of_union_totallyDisconnected_closed_finite_inter`:
  a T₁ preconnected space covered by two closed totally disconnected sets with finite
  intersection has at most one point.
* `not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion`:
  in a nontrivial T₁ biconnected space without a dispersion point, no finite subset has a
  totally disconnected complement.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

section DispersionUniqueness

variable {X : Type*} [TopologicalSpace X]

/-- Every nontrivial T₁ preconnected space has at most one dispersion point. -/
theorem dispersion_point_unique_of_t1_nontrivial_preconnected [T1Space X] [Nontrivial X]
    [PreconnectedSpace X] {p q : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hq : IsTotallyDisconnected ({q}ᶜ : Set X)) : p = q := by
  by_contra hpq
  have hinf : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hcomp_eq : connectedComponentIn ({p}ᶜ : Set X) q = {q} := by
    apply Subset.antisymm
    · intro z hz
      exact hp _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn
        hz (mem_connectedComponentIn (show q ∈ ({p}ᶜ : Set X) from Ne.symm hpq))
    · exact singleton_subset_iff.mpr
        (mem_connectedComponentIn (show q ∈ ({p}ᶜ : Set X) from Ne.symm hpq))
  have hq_conn : IsPreconnected ({q}ᶜ : Set X) := by
    rw [← hcomp_eq]
    exact isPreconnected_compl_connectedComponentIn_compl isPreconnected_singleton
      (show q ∉ ({p} : Set X) from Ne.symm hpq)
  obtain ⟨a, ha, b, hb, hab⟩ := (Set.finite_singleton q).infinite_compl.nontrivial
  exact hab (hq _ subset_rfl hq_conn ha hb)

/-- In a nontrivial T₁ biconnected space without a dispersion point, no finite subset has
a totally disconnected complement. -/
theorem not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X)
    {F : Set X} (hF : F.Finite) : ¬IsTotallyDisconnected Fᶜ := by
  intro htd
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hconn : IsPreconnected Fᶜ :=
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd hF
  obtain ⟨a, ha, b, hb, hab⟩ := hF.infinite_compl.nontrivial
  exact hab (htd _ subset_rfl hconn ha hb)

end DispersionUniqueness

section PolishOrNonseparablyConnected

variable {X : Type*} [TopologicalSpace X]

/-- A topological space is nonseparably connected if every separable preconnected subset
has at most one point. -/
def IsNonseparablyConnected (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ s : Set Y, IsSeparable s → IsPreconnected s → s.Subsingleton

/-- A closed separable subspace of a completely metrizable space is Polish. -/
private theorem polishSpace_of_isClosed_isSeparable [IsCompletelyMetrizableSpace X]
    {Z : Set X} (hZc : IsClosed Z) (hZs : IsSeparable Z) : PolishSpace Z := by
  let : IsCompletelyMetrizableSpace Z := hZc.isCompletelyMetrizableSpace
  let : MetricSpace Z := TopologicalSpace.metrizableSpaceMetric Z
  have : SeparableSpace Z := hZs.separableSpace
  have : SecondCountableTopology Z := UniformSpace.secondCountable_of_separable Z
  exact {}

/-- Every nontrivial completely metrizable biconnected space without a dispersion point either
contains a closed Polish nontrivial biconnected subspace without a dispersion point, or yields
(after removing at most one point) an open subspace that is nontrivial, completely metrizable,
biconnected, dispersion-free, and nonseparably connected. -/
theorem polish_or_nonseparablyConnected_of_completelyMetrizable_biconnected_not_dispersion
    [IsCompletelyMetrizableSpace X] [Nontrivial X] [BiconnectedSpace X]
    (hnd : ¬HasDispersionPoint X) :
    (∃ Z : Set X, IsClosed Z ∧ PolishSpace Z ∧ Nontrivial Z ∧ BiconnectedSpace Z ∧
      ¬HasDispersionPoint Z) ∨
    (∃ F : Set X, F.Subsingleton ∧ IsOpen Fᶜ ∧ IsCompletelyMetrizableSpace (Fᶜ : Set X) ∧
      Nontrivial (Fᶜ : Set X) ∧ BiconnectedSpace (Fᶜ : Set X) ∧
      ¬HasDispersionPoint (Fᶜ : Set X) ∧ IsNonseparablyConnected (Fᶜ : Set X)) := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  by_cases hPolish : ∃ Z : Set X, IsClosed Z ∧ PolishSpace Z ∧ Nontrivial Z ∧
      BiconnectedSpace Z ∧ ¬HasDispersionPoint Z
  · exact Or.inl hPolish
  right
  by_cases hns : IsNonseparablyConnected X
  · refine ⟨∅, subsingleton_empty, by simp, ?_, ?_, ?_, ?_, ?_⟩
    · exact isOpen_compl_iff.mpr isClosed_empty |>.isGδ.isCompletelyMetrizableSpace
    · exact (Set.finite_empty.infinite_compl.nontrivial).coe_sort
    · exact biconnectedSpace_of_isPreconnected (by simpa using isPreconnected_univ)
    · intro hd
      exact hnd (hasDispersionPoint_of_homeomorph
        ((Homeomorph.setCongr (by simp : (∅ : Set X)ᶜ = Set.univ)).trans
          (Homeomorph.Set.univ X)) hd)
    · intro s hs hsc x hx y hy
      have himg_sep : IsSeparable (Subtype.val '' s : Set X) :=
        hs.image continuous_subtypeVal
      have himg_conn : IsPreconnected (Subtype.val '' s : Set X) :=
        hsc.image Subtype.val continuous_subtypeVal.continuousOn
      exact Subtype.ext (hns _ himg_sep himg_conn (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  -- Otherwise `X` has a nondegenerate separable preconnected subset `Y₀`.
  rw [IsNonseparablyConnected] at hns
  push Not at hns
  obtain ⟨Y₀, hY₀_sep, hY₀_conn, hY₀_ns⟩ := hns
  let C₀ : Set X := closure Y₀
  have hC₀_closed : IsClosed C₀ := isClosed_closure
  have hC₀_sep : IsSeparable C₀ := hY₀_sep.closure
  have hC₀_conn : IsPreconnected C₀ := hY₀_conn.closure
  have hC₀_ns : ¬C₀.Subsingleton := fun hs ↦ hY₀_ns.not_subsingleton (hs.anti subset_closure)
  have hC₀_polish : PolishSpace C₀ := polishSpace_of_isClosed_isSeparable hC₀_closed hC₀_sep
  have hC₀_nontriv : Nontrivial C₀ := (Set.not_subsingleton_iff.mp hC₀_ns).coe_sort
  have hC₀_biconn : BiconnectedSpace C₀ := biconnectedSpace_of_isPreconnected hC₀_conn
  have hC₀_disp : HasDispersionPoint C₀ := by
    by_contra hC₀_nd
    exact hPolish ⟨C₀, hC₀_closed, hC₀_polish, hC₀_nontriv, hC₀_biconn, hC₀_nd⟩
  obtain ⟨p₀, hp₀⟩ := hC₀_disp.exists_point
  let p : X := p₀.val
  have hcompl_open : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hcompl_cm : IsCompletelyMetrizableSpace ({p}ᶜ : Set X) :=
    hcompl_open.isGδ.isCompletelyMetrizableSpace
  have hcompl_conn : IsPreconnected ({p}ᶜ : Set X) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p
  have hcompl_biconn : BiconnectedSpace ({p}ᶜ : Set X) :=
    biconnectedSpace_of_isPreconnected hcompl_conn
  have hcompl_nd : ¬HasDispersionPoint ({p}ᶜ : Set X) :=
    not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hnd p
  have hcompl_nontriv : Nontrivial ({p}ᶜ : Set X) :=
    (Set.finite_singleton p).infinite_compl.nontrivial.coe_sort
  refine ⟨{p}, subsingleton_singleton, hcompl_open, hcompl_cm, hcompl_nontriv,
    hcompl_biconn, hcompl_nd, ?_⟩
  intro s hs hsc
  by_contra hsns
  let Y₁ : Set X := Subtype.val '' s
  have hY₁_sep : IsSeparable Y₁ := hs.image continuous_subtypeVal
  have hY₁_conn : IsPreconnected Y₁ := hsc.image Subtype.val continuous_subtypeVal.continuousOn
  have hY₁_ns : ¬Y₁.Subsingleton := fun hsub ↦
    hsns fun x hx y hy ↦ Subtype.ext (hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have hp_notMem_Y₁ : p ∉ Y₁ := by
    rintro ⟨⟨z, hz⟩, -, rfl⟩
    exact hz rfl
  -- By biconnectedness of `X`, `C₀` and `Y₁` must intersect.
  have hinter : (C₀ ∩ Y₁).Nonempty := by
    rw [← Set.ne_empty_iff_nonempty]
    intro hemp
    have hdisj : Disjoint C₀ Y₁ := Set.disjoint_iff_inter_eq_empty.mpr hemp
    exact (BiconnectedSpace.subsingleton_or_subsingleton hC₀_conn hY₁_conn hdisj).elim
      hC₀_ns hY₁_ns
  let Z : Set X := closure (C₀ ∪ Y₁)
  have hZ_closed : IsClosed Z := isClosed_closure
  have hZ_sep : IsSeparable Z := (hC₀_sep.union hY₁_sep).closure
  have hZ_conn : IsPreconnected Z := (hC₀_conn.union' hinter hY₁_conn).closure
  have hZ_ns : ¬Z.Subsingleton := fun hsub ↦
    hC₀_ns (hsub.anti (subset_union_left.trans subset_closure))
  have hZ_polish : PolishSpace Z := polishSpace_of_isClosed_isSeparable hZ_closed hZ_sep
  have hZ_nontriv : Nontrivial Z := (Set.not_subsingleton_iff.mp hZ_ns).coe_sort
  have hZ_biconn : BiconnectedSpace Z := biconnectedSpace_of_isPreconnected hZ_conn
  have hZ_disp : HasDispersionPoint Z := by
    by_contra hZ_nd
    exact hPolish ⟨Z, hZ_closed, hZ_polish, hZ_nontriv, hZ_biconn, hZ_nd⟩
  obtain ⟨q, hq⟩ := hZ_disp.exists_point
  have hC₀Z : C₀ ⊆ Z := subset_union_left.trans subset_closure
  have hY₁Z : Y₁ ⊆ Z := subset_union_right.trans subset_closure
  -- Since `C₀ ⊆ Z` is nondegenerate and preconnected, `q.val ∈ C₀` and `q.val` is a dispersion
  -- point of `C₀`.
  have hqC₀ : q.val ∈ C₀ := by
    by_contra hqC₀
    let C₀' : Set Z := Subtype.val ⁻¹' C₀
    have hC₀'_img : Subtype.val '' C₀' = C₀ :=
      image_preimage_eq_of_subset (by simpa [Subtype.range_coe] using hC₀Z)
    have hC₀'_conn : IsPreconnected C₀' := by
      rw [← IsInducing.subtypeVal.isPreconnected_image, hC₀'_img]
      exact hC₀_conn
    have hC₀'_sub : C₀' ⊆ ({q}ᶜ : Set Z) := by
      intro z hz hzq
      exact hqC₀ (congrArg Subtype.val hzq ▸ hz)
    have hC₀'_ss : C₀'.Subsingleton := hq C₀' hC₀'_sub hC₀'_conn
    exact hC₀_ns (hC₀'_img ▸ hC₀'_ss.image Subtype.val)
  have hq_disp_C₀ : IsTotallyDisconnected (({⟨q.val, hqC₀⟩}ᶜ : Set C₀)) := by
    intro t ht htc x hx y hy
    let f : C₀ → Z := fun z ↦ ⟨z.val, hC₀Z z.property⟩
    have hf_cont : Continuous f := continuous_subtypeVal.subtype_mk _
    have hf_sub : f '' t ⊆ ({q}ᶜ : Set Z) := by
      rintro _ ⟨z, hzt, rfl⟩ hzq
      exact ht hzt (Subtype.ext (congrArg (Subtype.val : Z → X) (mem_singleton_iff.mp hzq)))
    have hss := hq (f '' t) hf_sub (htc.image f hf_cont.continuousOn)
      (mem_image_of_mem f hx) (mem_image_of_mem f hy)
    exact Subtype.ext (congrArg (Subtype.val : Z → X) hss)
  have hqp : p₀ = ⟨q.val, hqC₀⟩ := by
    let : PreconnectedSpace C₀ := isPreconnected_iff_preconnectedSpace.mp hC₀_conn
    exact dispersion_point_unique_of_t1_nontrivial_preconnected hp₀ hq_disp_C₀
  have hqp_val : q.val = p := (congrArg Subtype.val hqp).symm
  -- Now `Y₁ ⊆ Z` avoids `p = q.val`, contradicting that `q` is a dispersion point of `Z`.
  let Y₁' : Set Z := Subtype.val ⁻¹' Y₁
  have hY₁'_img : Subtype.val '' Y₁' = Y₁ :=
    image_preimage_eq_of_subset (by simpa [Subtype.range_coe] using hY₁Z)
  have hY₁'_conn : IsPreconnected Y₁' := by
    rw [← IsInducing.subtypeVal.isPreconnected_image, hY₁'_img]
    exact hY₁_conn
  have hY₁'_sub : Y₁' ⊆ ({q}ᶜ : Set Z) := by
    intro z hz hzq
    have hzp : z.val = p := (congrArg Subtype.val hzq).trans hqp_val
    exact hp_notMem_Y₁ (hzp ▸ hz)
  exact hY₁_ns (hY₁'_img ▸ (hq Y₁' hY₁'_sub hY₁'_conn).image Subtype.val)

end PolishOrNonseparablyConnected

section LocalTotalDisconnectednessAndCutLevels

variable {X : Type*} [TopologicalSpace X]

/-- In a Hausdorff biconnected space, at most one point fails to have a totally disconnected
open neighbourhood. -/
theorem subsingleton_setOf_not_exists_totallyDisconnected_nhds [T2Space X] [BiconnectedSpace X] :
    {x : X | ¬∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected U}.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  have hUx : ¬IsTotallyDisconnected U := fun h ↦ hx ⟨U, hU, hxU, h⟩
  have hVy : ¬IsTotallyDisconnected V := fun h ↦ hy ⟨V, hV, hyV, h⟩
  rw [IsTotallyDisconnected] at hUx hVy
  push Not at hUx hVy
  obtain ⟨A, hAU, hAc, hAn⟩ := hUx
  obtain ⟨B, hBV, hBc, hBn⟩ := hVy
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc (hUV.mono hAU hBV)).elim
    hAn.not_subsingleton hBn.not_subsingleton

/-- Removing at most one point from a nontrivial completely metrizable biconnected space without
a dispersion point yields an open subspace with the same properties in which every point has a
totally disconnected open neighbourhood. -/
theorem exists_compl_atMostOne_locallyTotallyDisconnected [IsCompletelyMetrizableSpace X]
    [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) :
    ∃ F : Set X, F.Subsingleton ∧ IsOpen Fᶜ ∧ IsCompletelyMetrizableSpace (Fᶜ : Set X) ∧
      Nontrivial (Fᶜ : Set X) ∧ BiconnectedSpace (Fᶜ : Set X) ∧
      ¬HasDispersionPoint (Fᶜ : Set X) ∧
      ∀ x : (Fᶜ : Set X), ∃ U : Set (Fᶜ : Set X), IsOpen U ∧ x ∈ U ∧
        IsTotallyDisconnected U := by
  let S : Set X := {x : X | ¬∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected U}
  have hS_sub : S.Subsingleton := subsingleton_setOf_not_exists_totallyDisconnected_nhds
  have hS_fin : S.Finite := hS_sub.finite
  have hS_closed : IsClosed S := hS_fin.isClosed
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  obtain ⟨hconn, hnd'⟩ := isPreconnected_and_not_hasDispersionPoint_compl_finite hnd hS_fin
  refine ⟨S, hS_sub, hS_closed.isOpen_compl,
    hS_closed.isOpen_compl.isGδ.isCompletelyMetrizableSpace,
    hS_fin.infinite_compl.nontrivial.coe_sort, biconnectedSpace_of_isPreconnected hconn, hnd', ?_⟩
  intro x
  have hxS : ¬¬∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ IsTotallyDisconnected U := x.property
  obtain ⟨U, hU_open, hxU, hU_td⟩ := not_not.mp hxS
  refine ⟨Subtype.val ⁻¹' U, hU_open.preimage continuous_subtypeVal, hxU, ?_⟩
  intro t ht htc a ha b hb
  exact Subtype.ext (hU_td (Subtype.val '' t) (image_subset_iff.mpr ht)
    (htc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- For any real-valued function on a biconnected space, at every real threshold
either the strict sublevel set or the strict superlevel set is totally disconnected. -/
theorem isTotallyDisconnected_preimage_Iio_or_Ioi [BiconnectedSpace X] (f : X → ℝ) (t : ℝ) :
    IsTotallyDisconnected (f ⁻¹' Iio t) ∨ IsTotallyDisconnected (f ⁻¹' Ioi t) := by
  by_contra h
  push Not at h
  obtain ⟨hL, hR⟩ := h
  rw [IsTotallyDisconnected] at hL hR
  push Not at hL hR
  obtain ⟨A, hAL, hAc, hAn⟩ := hL
  obtain ⟨B, hBR, hBc, hBn⟩ := hR
  have hdisj : Disjoint A B := by
    refine Set.disjoint_left.mpr fun x hxA hxB ↦ ?_
    exact lt_asymm (hAL hxA) (hBR hxB)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim
    hAn.not_subsingleton hBn.not_subsingleton

/-- For any real-valued function on a biconnected space, there is a cut level
separating totally disconnected sublevel sets from totally disconnected superlevel sets. -/
theorem exists_cutLevel_totallyDisconnected_of_real [BiconnectedSpace X] (f : X → ℝ) :
    (∀ t : ℝ, IsTotallyDisconnected (f ⁻¹' Iio t)) ∨
    (∀ t : ℝ, IsTotallyDisconnected (f ⁻¹' Ioi t)) ∨
    (∃ t₀ : ℝ, (∀ t < t₀, IsTotallyDisconnected (f ⁻¹' Iio t)) ∧
      (∀ t > t₀, IsTotallyDisconnected (f ⁻¹' Ioi t))) := by
  let L : Set ℝ := {t : ℝ | IsTotallyDisconnected (f ⁻¹' Iio t)}
  by_cases hLall : ∀ t : ℝ, t ∈ L
  · exact Or.inl hLall
  by_cases hLemp : L = ∅
  · right; left
    intro t
    have htL : t ∉ L := by simp [hLemp]
    exact (isTotallyDisconnected_preimage_Iio_or_Ioi f t).resolve_left htL
  right; right
  have hLne : L.Nonempty := Set.ne_empty_iff_nonempty.mp hLemp
  push Not at hLall
  obtain ⟨u, huL⟩ := hLall
  have hLbdd : BddAbove L := by
    refine ⟨u, fun t ht ↦ ?_⟩
    by_contra htu
    have hut : u < t := lt_of_not_ge htu
    exact huL fun s hs hsc ↦ ht s (hs.trans (preimage_mono (Iio_subset_Iio hut.le))) hsc
  refine ⟨sSup L, ?_, ?_⟩
  · intro t ht
    obtain ⟨s, hsL, hts⟩ := exists_lt_of_lt_csSup hLne ht
    exact fun a ha hac ↦ hsL a (ha.trans (preimage_mono (Iio_subset_Iio hts.le))) hac
  · intro t ht
    have htL : t ∉ L := fun hmem ↦ ht.not_ge (le_csSup hLbdd hmem)
    exact (isTotallyDisconnected_preimage_Iio_or_Ioi f t).resolve_left htL

end LocalTotalDisconnectednessAndCutLevels

section FiniteIntersectionSum

variable {X : Type*} [TopologicalSpace X]

/-- If `W ⊆ A` is relatively clopen in a closed set `A`, and `W` is disjoint from a closed set `B`
with `A ∪ B = univ`, then `W` is clopen in `X`. -/
private theorem isClopen_of_rel_isClopen_disjoint {A B W : Set X}
    (hAc : IsClosed A) (hBc : IsClosed B) (hcov : A ∪ B = univ)
    (hWA : W ⊆ A) (hWclopen : IsClopen (Subtype.val ⁻¹' W : Set A))
    (hWB : Disjoint W B) : IsClopen W := by
  refine ⟨?_, ?_⟩
  · have hclosed : IsClosed (Subtype.val '' (Subtype.val ⁻¹' W : Set A)) :=
      hAc.isClosedEmbedding_subtypeVal.isClosedMap _ hWclopen.isClosed
    rwa [image_preimage_eq_of_subset (by simpa [Subtype.range_coe] using hWA)] at hclosed
  · obtain ⟨O, hOopen, hOW⟩ := isOpen_induced_iff.mp hWclopen.isOpen
    have hWeq : W = O ∩ Bᶜ := by
      ext x
      simp only [mem_inter_iff, mem_compl_iff]
      constructor
      · intro hxW
        have hxA : x ∈ A := hWA hxW
        have hxO : x ∈ O := by
          have : (⟨x, hxA⟩ : A) ∈ Subtype.val ⁻¹' O := hOW.symm ▸ hxW
          exact this
        exact ⟨hxO, Set.disjoint_left.mp hWB hxW⟩
      · rintro ⟨hxO, hxB⟩
        have hxA : x ∈ A := by
          have : x ∈ A ∪ B := hcov.symm ▸ mem_univ x
          exact this.resolve_right hxB
        have : (⟨x, hxA⟩ : A) ∈ Subtype.val ⁻¹' W := hOW ▸ hxO
        exact this
    rw [hWeq]
    exact hOopen.inter hBc.isOpen_compl

/-- Auxiliary induction on a finite set `S` containing `A ∩ B`. -/
private theorem subsingleton_of_union_totallyDisconnected_closed_subset_finset
    [PreconnectedSpace X] :
    ∀ (n : ℕ) (S : Finset X) (_ : S.card = n) (A B : Set X),
      IsClosed A → IsClosed B → IsTotallyDisconnected A → IsTotallyDisconnected B →
      A ∪ B = univ → A ∩ B ⊆ (S : Set X) → Subsingleton X := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro S hScard A B hAc hBc hAtd hBtd hcov hAB
    by_cases hABe : (A ∩ B).Nonempty
    · -- Consider nonempty intersections `U ∩ S` for `U ⊆ A` relatively clopen in `A`.
      let Good : Set (Finset X) :=
        {E | E ⊆ S ∧ E.Nonempty ∧
          ∃ U : Set X, U ⊆ A ∧ IsClopen (Subtype.val ⁻¹' U : Set A) ∧
            U ∩ (S : Set X) = (E : Set X)}
      have hGood_ne : Good.Nonempty := by
        obtain ⟨x, hxA, hxB⟩ := hABe
        refine ⟨S.filter (· ∈ A), Finset.filter_subset _ _,
          ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_coe.mp (hAB ⟨hxA, hxB⟩), hxA⟩⟩,
          A, subset_rfl, ?_, ?_⟩
        · have : (Subtype.val ⁻¹' A : Set A) = univ := by ext z; exact iff_true_intro z.property
          rw [this]
          exact isClopen_univ
        · ext z
          simp [and_comm]
      -- Pick a member of `Good` of minimal cardinality.
      let m := Nat.find (show ∃ k, ∃ E ∈ Good, E.card = k from
        let ⟨E, hE⟩ := hGood_ne; ⟨E.card, E, hE, rfl⟩)
      obtain ⟨E₀, ⟨hE₀S, hE₀ne, U₀, hU₀A, hU₀cl, hU₀E⟩, hE₀card⟩ :=
        Nat.find_spec (show ∃ k, ∃ E ∈ Good, E.card = k from
          let ⟨E, hE⟩ := hGood_ne; ⟨E.card, E, hE, rfl⟩)
      have hmin : ∀ E ∈ Good, E₀.card ≤ E.card := fun E hE ↦
        hE₀card.symm ▸ Nat.find_min' _ ⟨E, hE, rfl⟩
      -- Either `X` is already subsingleton, or `U₀` is preconnected.
      by_cases hU₀conn : IsPreconnected U₀
      · have hU₀ss : U₀.Subsingleton := hAtd U₀ hU₀A hU₀conn
        obtain ⟨p, hpE₀⟩ := hE₀ne
        have hpU₀S : p ∈ U₀ ∩ (S : Set X) := hU₀E.symm ▸ Finset.mem_coe.mpr hpE₀
        have hU₀eq : U₀ = {p} := by
          ext z
          exact ⟨fun hz ↦ hU₀ss hz hpU₀S.1, fun hz ↦ hz ▸ hpU₀S.1⟩
        by_cases hpB : p ∈ B
        · -- Remove `p` from `A`; `A \ {p}` stays closed in `X` since `{p} = U₀` is open in `A`.
          let A' : Set X := A \ {p}
          have hA'_closed : IsClosed A' := by
            have hA'sub : Subtype.val '' ((Subtype.val ⁻¹' U₀ : Set A)ᶜ) = A' := by
              ext z
              simp only [mem_image, mem_compl_iff, mem_preimage, hU₀eq, mem_singleton_iff,
                mem_sdiff, A']
              constructor
              · rintro ⟨⟨w, hwA⟩, hwp, rfl⟩
                exact ⟨hwA, hwp⟩
              · rintro ⟨hzA, hzp⟩
                exact ⟨⟨z, hzA⟩, hzp, rfl⟩
            rw [← hA'sub]
            exact hAc.isClosedEmbedding_subtypeVal.isClosedMap _ hU₀cl.isOpen.isClosed_compl
          have hA'td : IsTotallyDisconnected A' := fun s hs hsc ↦
            hAtd s (hs.trans sdiff_subset) hsc
          have hcov' : A' ∪ B = univ := by
            ext z
            simp only [mem_union, mem_sdiff, mem_singleton_iff, mem_univ, iff_true, A']
            by_cases hzp : z = p
            · exact Or.inr (hzp ▸ hpB)
            · have hzAB : z ∈ A ∪ B := hcov.symm ▸ mem_univ z
              exact hzAB.imp (fun hzA ↦ ⟨hzA, hzp⟩) id
          have hAB' : A' ∩ B ⊆ ((S.erase p : Finset X) : Set X) := by
            intro z ⟨⟨hzA, hzp⟩, hzB⟩
            exact Finset.mem_coe.mpr
              (Finset.mem_erase.mpr ⟨hzp, Finset.mem_coe.mp (hAB ⟨hzA, hzB⟩)⟩)
          have hcard_lt : (S.erase p).card < n := by
            rw [← hScard]
            exact Finset.card_erase_lt_of_mem (hE₀S hpE₀)
          exact ih (S.erase p).card hcard_lt (S.erase p) rfl A' B hA'_closed hBc hA'td hBtd
            hcov' hAB'
        · -- If `p ∉ B`, then `U₀ = {p}` is disjoint from `B`, hence clopen in `X`.
          have hU₀disj : Disjoint U₀ B := by
            rw [hU₀eq]
            exact disjoint_singleton_left.mpr hpB
          have hU₀clX : IsClopen U₀ :=
            isClopen_of_rel_isClopen_disjoint hAc hBc hcov hU₀A hU₀cl hU₀disj
          have hU₀univ : U₀ = univ := hU₀clX.eq_univ ⟨p, hpU₀S.1⟩
          refine ⟨fun x y ↦ hU₀ss (hU₀univ ▸ mem_univ x) (hU₀univ ▸ mem_univ y)⟩
      · -- If `U₀` is not preconnected, split it into two disjoint nonempty relatively clopen sets.
        rw [isPreconnected_iff_subset_of_disjoint_closed] at hU₀conn
        push Not at hU₀conn
        obtain ⟨F₁, F₂, hF₁c, hF₂c, hFcov, hFdisj, hF₁n, hF₂n⟩ := hU₀conn
        let W₁ : Set X := U₀ ∩ F₁
        let W₂ : Set X := U₀ ∩ F₂
        have hW₁ne : W₁.Nonempty := by
          obtain ⟨x, hxU₀, hxF₂⟩ := Set.not_subset.mp hF₂n
          exact ⟨x, hxU₀, (hFcov hxU₀).resolve_right hxF₂⟩
        have hW₂ne : W₂.Nonempty := by
          obtain ⟨x, hxU₀, hxF₁⟩ := Set.not_subset.mp hF₁n
          exact ⟨x, hxU₀, (hFcov hxU₀).resolve_left hxF₁⟩
        have hWdisj : Disjoint W₁ W₂ := by
          refine Set.disjoint_left.mpr fun x ⟨hxU₀, hxF₁⟩ ⟨_, hxF₂⟩ ↦ ?_
          have : x ∈ U₀ ∩ (F₁ ∩ F₂) := ⟨hxU₀, hxF₁, hxF₂⟩
          rwa [hFdisj] at this
        have hWunion : W₁ ∪ W₂ = U₀ := by
          ext x
          simp only [mem_union, mem_inter_iff, W₁, W₂]
          exact ⟨fun h ↦ h.elim And.left And.left,
            fun hx ↦ (hFcov hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)⟩
        have hW₁cl : IsClopen (Subtype.val ⁻¹' W₁ : Set A) := by
          have hclosed₁ : IsClosed (Subtype.val ⁻¹' W₁ : Set A) :=
            hU₀cl.isClosed.inter (hF₁c.preimage continuous_subtypeVal)
          have hclosed₂ : IsClosed (Subtype.val ⁻¹' W₂ : Set A) :=
            hU₀cl.isClosed.inter (hF₂c.preimage continuous_subtypeVal)
          have hopen₁ : IsOpen (Subtype.val ⁻¹' W₁ : Set A) := by
            have heq : (Subtype.val ⁻¹' W₁ : Set A) =
                (Subtype.val ⁻¹' U₀ : Set A) \ (Subtype.val ⁻¹' W₂ : Set A) := by
              ext z
              simp only [mem_preimage, mem_sdiff]
              constructor
              · intro hz
                exact ⟨hz.1, fun hz₂ ↦ Set.disjoint_left.mp hWdisj hz hz₂⟩
              · rintro ⟨hzU₀, hzW₂⟩
                have : z.val ∈ W₁ ∪ W₂ := hWunion.symm ▸ hzU₀
                exact this.resolve_right hzW₂
            rw [heq]
            exact hU₀cl.isOpen.sdiff hclosed₂
          exact ⟨hclosed₁, hopen₁⟩
        have hW₂cl : IsClopen (Subtype.val ⁻¹' W₂ : Set A) := by
          have hclosed₁ : IsClosed (Subtype.val ⁻¹' W₁ : Set A) :=
            hU₀cl.isClosed.inter (hF₁c.preimage continuous_subtypeVal)
          have hclosed₂ : IsClosed (Subtype.val ⁻¹' W₂ : Set A) :=
            hU₀cl.isClosed.inter (hF₂c.preimage continuous_subtypeVal)
          have hopen₂ : IsOpen (Subtype.val ⁻¹' W₂ : Set A) := by
            have heq : (Subtype.val ⁻¹' W₂ : Set A) =
                (Subtype.val ⁻¹' U₀ : Set A) \ (Subtype.val ⁻¹' W₁ : Set A) := by
              ext z
              simp only [mem_preimage, mem_sdiff]
              constructor
              · intro hz
                exact ⟨hz.1, fun hz₁ ↦ Set.disjoint_left.mp hWdisj hz₁ hz⟩
              · rintro ⟨hzU₀, hzW₁⟩
                have : z.val ∈ W₁ ∪ W₂ := hWunion.symm ▸ hzU₀
                exact this.resolve_left hzW₁
            rw [heq]
            exact hU₀cl.isOpen.sdiff hclosed₁
          exact ⟨hclosed₂, hopen₂⟩
        by_cases hW₁S : (W₁ ∩ (S : Set X)).Nonempty
        · by_cases hW₂S : (W₂ ∩ (S : Set X)).Nonempty
          · let E₁ : Finset X := S.filter (· ∈ W₁)
            have hE₁Good : E₁ ∈ Good := by
              refine ⟨Finset.filter_subset _ _, ?_, W₁, inter_subset_left.trans hU₀A, hW₁cl, ?_⟩
              · obtain ⟨x, hxW₁, hxS⟩ := hW₁S
                exact ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_coe.mp hxS, hxW₁⟩⟩
              · ext z; simp [E₁, and_comm]
            have hE₁sub : E₁ ⊂ E₀ := by
              rw [Finset.ssubset_iff_of_subset]
              · obtain ⟨x, hxW₂, hxS⟩ := hW₂S
                have hxE₀ : x ∈ E₀ := by
                  have : x ∈ U₀ ∩ (S : Set X) := ⟨hxW₂.1, hxS⟩
                  exact Finset.mem_coe.mp (hU₀E ▸ this)
                refine ⟨x, hxE₀, fun hxE₁ ↦
                  Set.disjoint_left.mp hWdisj (Finset.mem_filter.mp hxE₁).2 hxW₂⟩
              · intro x hxE₁
                have ⟨hxS, hxW₁⟩ := Finset.mem_filter.mp hxE₁
                have : x ∈ U₀ ∩ (S : Set X) := ⟨hxW₁.1, Finset.mem_coe.mpr hxS⟩
                exact Finset.mem_coe.mp (hU₀E ▸ this)
            exact ((Finset.card_lt_card hE₁sub).not_ge (hmin E₁ hE₁Good)).elim
          · -- `W₂` misses `S`, hence misses `B`, so `W₂` is clopen in `X`.
            have hW₂B : Disjoint W₂ B := by
              refine Set.disjoint_left.mpr fun x hxW₂ hxB ↦ hW₂S ⟨x, hxW₂, hAB ⟨hU₀A hxW₂.1, hxB⟩⟩
            have hW₂clX : IsClopen W₂ :=
              isClopen_of_rel_isClopen_disjoint hAc hBc hcov (inter_subset_left.trans hU₀A)
                hW₂cl hW₂B
            have hW₂univ : W₂ = univ := hW₂clX.eq_univ hW₂ne
            have hAuniv : A = univ := univ_subset_iff.mp (hW₂univ ▸ inter_subset_left.trans hU₀A)
            refine ⟨fun x y ↦ hAtd univ (hAuniv ▸ subset_rfl) isPreconnected_univ
              (mem_univ x) (mem_univ y)⟩
        · -- `W₁` misses `S`, hence misses `B`, so `W₁` is clopen in `X`.
          have hW₁B : Disjoint W₁ B := by
            refine Set.disjoint_left.mpr fun x hxW₁ hxB ↦ hW₁S ⟨x, hxW₁, hAB ⟨hU₀A hxW₁.1, hxB⟩⟩
          have hW₁clX : IsClopen W₁ :=
            isClopen_of_rel_isClopen_disjoint hAc hBc hcov (inter_subset_left.trans hU₀A) hW₁cl hW₁B
          have hW₁univ : W₁ = univ := hW₁clX.eq_univ hW₁ne
          have hAuniv : A = univ := univ_subset_iff.mp (hW₁univ ▸ inter_subset_left.trans hU₀A)
          refine ⟨fun x y ↦ hAtd univ (hAuniv ▸ subset_rfl) isPreconnected_univ
            (mem_univ x) (mem_univ y)⟩
    · -- Base case: `A` and `B` are disjoint closed sets covering `univ`.
      rw [Set.not_nonempty_iff_eq_empty] at hABe
      rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_univ A B hAc hBc
          (by rw [hcov]) (by rw [univ_inter, hABe]) with hA | hB
      · exact ⟨fun x y ↦ hAtd univ hA isPreconnected_univ (mem_univ x) (mem_univ y)⟩
      · exact ⟨fun x y ↦ hBtd univ hB isPreconnected_univ (mem_univ x) (mem_univ y)⟩

/-- A preconnected space covered by two closed totally disconnected sets with finite
intersection has at most one point. -/
theorem subsingleton_of_union_totallyDisconnected_closed_finite_inter [PreconnectedSpace X]
    {A B : Set X} (hAc : IsClosed A) (hBc : IsClosed B)
    (hAtd : IsTotallyDisconnected A) (hBtd : IsTotallyDisconnected B)
    (hcov : A ∪ B = univ) (hfin : (A ∩ B).Finite) : Subsingleton X :=
  subsingleton_of_union_totallyDisconnected_closed_subset_finset hfin.toFinset.card hfin.toFinset
    rfl A B hAc hBc hAtd hBtd hcov (by simp)

end FiniteIntersectionSum

end TopologyByExample
