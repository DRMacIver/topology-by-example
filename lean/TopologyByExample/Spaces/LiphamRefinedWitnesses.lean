/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamDoubledWitnesses
public import TopologyByExample.Theorems.SparseTwin001

/-!
# Refining the topology at one point of a Lipham space

Let `X` be a `T₁` space, `p` a point and `S` a set avoiding `p` such that every point `y ≠ p` has
a neighbourhood meeting `S` in at most `y` itself. Given a filter `G` all of whose members contain
`Sᶜ`, the space `Refined X p G` is `X` with the neighbourhoods of `p` cut down to `𝓝 p ⊓ G`; the
other neighbourhood filters are unchanged. The identity `Refined X p G → X` is continuous, and a
set is preconnected in the refinement exactly when it is preconnected in `X`. So the refinement
of a biconnected space without a dispersion point is again one, and countable dispersion sets
transfer.

When some subset `A` of `S` with `Aᶜ ∈ G` accumulates at `p` and `X` has no isolated points, the
refinement is not regular at `p`, while it is regular at every other point when `X` is. This
rules out homogeneity, and also countable dense homogeneity: a countable dense set avoiding `p`
and `S` stays dense, and adding `p` to it gives a second one.

We take `X` to be the planar Cantor tree biconnected set, `p` a point outside its countable core
and `S` the points of a sequence converging to `p`. With `G = 𝓟 Sᶜ` (the sequence is removed
from the neighbourhoods of `p`) the refinement is second countable; with `G = 𝓟 Sᶜ ⊔ 𝒰` for a
free ultrafilter `𝒰` concentrating on `S` it is Lindelöf but not first countable.

## Main declarations

* `TopologyByExample.LiphamRefined.Refined`: the refined space.
* `TopologyByExample.LiphamRefined.isPreconnected_image_ofX`: preconnected sets transfer.
* `TopologyByExample.LiphamRefined.not_isCountablyGenerated_of_le_cofinite`: a free ultrafilter is
  not countably generated (generalising
  `TopologyByExample.not_isCountablyGenerated_hyperfilter_nat`).
* The witnesses `SequentialRefinement` and `UltrafilterRefinement`, each with one declaration per
  property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamRefined

open BaireMiller

/-! ### Two general facts -/

section General

variable {Y : Type*} [TopologicalSpace Y]

/-- The closed neighbourhoods of `x` form a neighbourhood basis. -/
def ClosedNhdsBasisAt (x : Y) : Prop := ∀ u ∈ 𝓝 x, ∃ v ∈ 𝓝 x, IsClosed v ∧ v ⊆ u

theorem ClosedNhdsBasisAt.homeomorph {x : Y} (hx : ClosedNhdsBasisAt x) (e : Y ≃ₜ Y) :
    ClosedNhdsBasisAt (e x) := by
  intro u hu
  obtain ⟨v, hv, hvc, hvu⟩ := hx _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨e '' v, e.isOpenMap.image_mem_nhds hv, e.isClosedMap _ hvc,
    (image_mono hvu).trans (image_preimage_subset _ _)⟩

omit [TopologicalSpace Y] in
/-- A free ultrafilter is not countably generated. The case of `hyperfilter ℕ` is
`TopologyByExample.not_isCountablyGenerated_hyperfilter_nat`. -/
theorem not_isCountablyGenerated_of_le_cofinite (𝒰 : Ultrafilter Y)
    (h : (𝒰 : Filter Y) ≤ cofinite) : ¬(𝒰 : Filter Y).IsCountablyGenerated := by
  intro _
  obtain ⟨x, hx⟩ := exists_seq_tendsto (𝒰 : Filter Y)
  have hmem : ∀ A ⊆ range x, A.Infinite → A ∈ 𝒰 := by
    intro A hA hAi
    by_contra hA𝒰
    obtain ⟨N, hN⟩ :=
      eventually_atTop.1 (hx.eventually_mem (Ultrafilter.compl_mem_iff_notMem.2 hA𝒰))
    refine hAi (((finite_lt_nat N).image x).subset fun a ha ↦ ?_)
    obtain ⟨n, rfl⟩ := hA ha
    exact ⟨n, not_le.1 fun hn ↦ hN n hn ha, rfl⟩
  have hinf : (range x).Infinite := fun hfin ↦ by
    obtain ⟨n, hn⟩ := (hx.eventually_mem (h hfin.compl_mem_cofinite)).exists
    exact hn (mem_range_self n)
  obtain ⟨A, hA, B, hB, hAi, hBi, hAB⟩ := InfiniteThinning.exists_disjoint_infinite_subsets hinf
  obtain ⟨z, hzA, hzB⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hmem A hA hAi) (hmem B hB hBi))
  exact disjoint_left.1 hAB hzA hzB

end General

/-! ### The refined topology -/

section Refined

variable {X : Type*} [TopologicalSpace X] [T1Space X] {p : X} {S : Set X} {G : Filter X}

/-- The data for refining the topology of `X` at `p`: the set `S` avoids `p`, every other point
has a neighbourhood meeting `S` in at most itself, and every member of `G` contains `Sᶜ`. -/
structure IsRefiner (p : X) (S : Set X) (G : Filter X) : Prop where
  notMem : p ∉ S
  isolated : ∀ y, y ≠ p → ∃ W ∈ 𝓝 y, W ∩ S ⊆ {y}
  le : 𝓟 Sᶜ ≤ G

omit [T1Space X] in
theorem IsRefiner.subset (h : IsRefiner p S G) {g : Set X} (hg : g ∈ G) : Sᶜ ⊆ g :=
  mem_principal.1 (h.le hg)

omit [T1Space X] in
theorem IsRefiner.mem (h : IsRefiner p S G) {g : Set X} (hg : g ∈ G) : p ∈ g :=
  h.subset hg h.notMem

omit [T1Space X] in
theorem IsRefiner.mem_nhds (h : IsRefiner p S G) {g : Set X} (hg : g ∈ G) {y : X} (hy : y ∈ g)
    (hyp : y ≠ p) : g ∈ 𝓝 y := by
  obtain ⟨W, hW, hWS⟩ := h.isolated y hyp
  refine mem_of_superset hW fun z hz ↦ ?_
  by_cases hzS : z ∈ S
  · rw [hWS ⟨hz, hzS⟩]
    exact hy
  · exact h.subset hg hzS

omit [T1Space X] in
/-- In a Hausdorff space, a set avoiding `p` that is finite outside every neighbourhood of `p`
gives refinement data. -/
theorem isRefiner_of_finite [T2Space X] (hpS : p ∉ S) (hS : ∀ U ∈ 𝓝 p, (S \ U).Finite)
    (hG : 𝓟 Sᶜ ≤ G) : IsRefiner p S G := by
  refine ⟨hpS, fun y hy ↦ ?_, hG⟩
  obtain ⟨V, hV, W₀, hW₀, hVW⟩ := Filter.disjoint_iff.1 (disjoint_nhds_nhds.2 hy.symm)
  have hF : ((S \ V) \ {y}).Finite := (hS V hV).subset sdiff_subset
  refine ⟨W₀ ∩ ((S \ V) \ {y})ᶜ,
    inter_mem hW₀ (hF.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl), ?_⟩
  rintro z ⟨⟨hzW, hzF⟩, hzS⟩
  by_contra hzy
  exact hzF ⟨⟨hzS, fun hzV ↦ disjoint_left.1 hVW hzV hzW⟩, hzy⟩

open scoped Classical in
/-- The neighbourhood filters of the refinement, read in `X`. -/
def refinedNhds (p : X) (G : Filter X) : X → Filter X := Function.update 𝓝 p (𝓝 p ⊓ G)

omit [T1Space X] in
theorem refinedNhds_self : refinedNhds p G p = 𝓝 p ⊓ G := by
  simp [refinedNhds]

omit [T1Space X] in
theorem refinedNhds_of_ne {x : X} (hx : x ≠ p) : refinedNhds p G x = 𝓝 x := by
  simp [refinedNhds, hx]

omit [T1Space X] in
theorem refinedNhds_le (x : X) : refinedNhds p G x ≤ 𝓝 x := by
  by_cases hx : x = p
  · subst hx
    rw [refinedNhds_self]
    exact inf_le_left
  · rw [refinedNhds_of_ne hx]

omit [T1Space X] in
theorem pure_le_refinedNhds (h : IsRefiner p S G) (x : X) : pure x ≤ refinedNhds p G x := by
  by_cases hx : x = p
  · subst hx
    rw [refinedNhds_self]
    exact le_inf (pure_le_nhds _) fun g hg ↦ h.mem hg
  · rw [refinedNhds_of_ne hx]
    exact pure_le_nhds _

theorem eventually_mem_refinedNhds (h : IsRefiner p S G) (x : X) {s : Set X}
    (hs : s ∈ refinedNhds p G x) : ∀ᶠ y in refinedNhds p G x, s ∈ refinedNhds p G y := by
  by_cases hx : x = p
  · subst hx
    rw [refinedNhds_self] at hs ⊢
    obtain ⟨U, hU, g, hg, hUg⟩ := mem_inf_iff_superset.1 hs
    obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.1 hU
    filter_upwards [inter_mem_inf (hVo.mem_nhds hpV) hg] with y hy
    by_cases hyp : y = x
    · subst hyp
      rw [refinedNhds_self]
      exact hs
    · rw [refinedNhds_of_ne hyp]
      exact mem_of_superset (inter_mem (hVo.mem_nhds hy.1) (h.mem_nhds hg hy.2 hyp))
        fun z hz ↦ hUg ⟨hVU hz.1, hz.2⟩
  · rw [refinedNhds_of_ne hx] at hs ⊢
    filter_upwards [eventually_eventually_nhds.2 hs, isOpen_compl_singleton.mem_nhds hx]
      with y hy hyp
    rw [refinedNhds_of_ne hyp]
    exact hy

/-- The space `X` with the neighbourhood filter of `p` cut down to `𝓝 p ⊓ G`. -/
structure Refined (X : Type*) (p : X) (G : Filter X) where
  /-- A point of `X`, seen in the refinement. -/
  ofX ::
  /-- The underlying point of `X`. -/
  toX : X

open Refined

instance : TopologicalSpace (Refined X p G) :=
  TopologicalSpace.mkOfNhds fun a ↦ map ofX (refinedNhds p G a.toX)

omit [TopologicalSpace X] [T1Space X] in
theorem ofX_injective : Function.Injective (ofX : X → Refined X p G) :=
  fun _ _ e ↦ congrArg toX e

omit [TopologicalSpace X] [T1Space X] in
theorem surjective_ofX : Function.Surjective (ofX : X → Refined X p G) :=
  fun z ↦ ⟨z.toX, rfl⟩

omit [TopologicalSpace X] [T1Space X] in
theorem injective_toX : Function.Injective (toX : Refined X p G → X) :=
  fun a b e ↦ by cases a; cases b; cases e; rfl

omit [TopologicalSpace X] [T1Space X] in
theorem surjective_toX : Function.Surjective (toX : Refined X p G → X) :=
  fun x ↦ ⟨ofX x, rfl⟩

theorem nhds_ofX (h : IsRefiner p S G) (x : X) :
    𝓝 (ofX x : Refined X p G) = map ofX (refinedNhds p G x) :=
  nhds_mkOfNhds _ _
    (fun a ↦ by
      cases a with
      | ofX y =>
        rw [← map_pure]
        exact map_mono (pure_le_refinedNhds h y))
    (fun a _ hs ↦ eventually_mem_refinedNhds h a.toX hs)

theorem nhds_ofX_self (h : IsRefiner p S G) :
    𝓝 (ofX p : Refined X p G) = map ofX (𝓝 p ⊓ G) := by
  rw [nhds_ofX h, refinedNhds_self]

theorem nhds_ofX_of_ne (h : IsRefiner p S G) {x : X} (hx : x ≠ p) :
    𝓝 (ofX x : Refined X p G) = map ofX (𝓝 x) := by
  rw [nhds_ofX h, refinedNhds_of_ne hx]

theorem continuous_toX (h : IsRefiner p S G) : Continuous (toX : Refined X p G → X) := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  cases z with
  | ofX x =>
    rw [ContinuousAt, nhds_ofX h]
    exact tendsto_map'_iff.2 (tendsto_id'.2 (refinedNhds_le x))

theorem continuousAt_ofX (h : IsRefiner p S G) {x : X} (hx : x ≠ p) :
    ContinuousAt (ofX : X → Refined X p G) x := by
  rw [ContinuousAt, nhds_ofX_of_ne h hx]
  exact tendsto_map

theorem isOpen_preimage_diff (h : IsRefiner p S G) {u : Set (Refined X p G)} (hu : IsOpen u) :
    IsOpen (ofX ⁻¹' u \ {p}) := by
  refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
  have hxu := hu.mem_nhds hx.1
  rw [nhds_ofX_of_ne h hx.2] at hxu
  exact mem_of_superset (inter_mem hxu (isOpen_compl_singleton.mem_nhds hx.2))
    fun z hz ↦ ⟨hz.1, hz.2⟩

theorem isOpen_image_ofX (h : IsRefiner p S G) {g : Set X} (hg : g ∈ G) :
    IsOpen (ofX '' g : Set (Refined X p G)) := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨y, hy, rfl⟩
  rw [nhds_ofX h, mem_map, ofX_injective.preimage_image]
  by_cases hyp : y = p
  · subst hyp
    rw [refinedNhds_self]
    exact mem_inf_of_right hg
  · rw [refinedNhds_of_ne hyp]
    exact h.mem_nhds hg hy hyp

omit [TopologicalSpace X] [T1Space X] in
theorem nontrivial [Nontrivial X] : Nontrivial (Refined X p G) :=
  surjective_toX.nontrivial

theorem t2Space (h : IsRefiner p S G) [T2Space X] : T2Space (Refined X p G) := by
  refine t2Space_iff_disjoint_nhds.2 fun a b hab ↦ ?_
  have hc := continuous_toX h
  exact (disjoint_comap (disjoint_nhds_nhds.2 fun e ↦ hab (injective_toX e))).mono
    (hc.tendsto a).le_comap (hc.tendsto b).le_comap

/-! #### Preconnected sets -/

theorem isPreconnected_image_ofX_aux (h : IsRefiner p S G) {C : Set X} (hC : IsPreconnected C)
    (hpC : p ∈ C) {u v : Set (Refined X p G)} (hu : IsOpen u) (hv : IsOpen v)
    (hCuv : ofX '' C ⊆ u ∪ v) (hpu : ofX p ∈ u) (hCv : (ofX '' C ∩ v).Nonempty) :
    (ofX '' C ∩ (u ∩ v)).Nonempty := by
  by_contra hne
  have key : ∀ x ∈ C, ofX x ∈ u → ofX x ∉ v := fun x hx hxu hxv ↦
    hne ⟨ofX x, ⟨x, hx, rfl⟩, hxu, hxv⟩
  have hpu' : u ∈ 𝓝 (ofX p) := hu.mem_nhds hpu
  rw [nhds_ofX_self h] at hpu'
  obtain ⟨U₀, hU₀, g, hg, hUg⟩ := mem_inf_iff_superset.1 hpu'
  obtain ⟨U, hUU₀, hUo, hpU⟩ := mem_nhds_iff.1 hU₀
  have hu' := isOpen_preimage_diff h hu
  have hv' := isOpen_preimage_diff h hv
  have claim : ∀ x ∈ C, x ∈ U → ofX x ∉ v := by
    intro x hxC hxU hxv
    have hxg : x ∉ g := fun hxg ↦ key x hxC (hUg ⟨hUU₀ hxU, hxg⟩) hxv
    have hxS : x ∈ S := by_contra fun hxS ↦ hxg (h.subset hg hxS)
    have hxp : x ≠ p := fun e ↦ h.notMem (e ▸ hxS)
    obtain ⟨W, hW, hWS⟩ := h.isolated x hxp
    obtain ⟨O, hOsub, hOo, hxO⟩ := mem_nhds_iff.1
      (inter_mem (inter_mem (hUo.mem_nhds hxU) (hv'.mem_nhds ⟨hxv, hxp⟩)) hW)
    have hCO : ∀ z ∈ C, z ∈ O → z = x := by
      intro z hzC hzO
      obtain ⟨⟨hzU, hzv, -⟩, hzW⟩ := hOsub hzO
      have hzg : z ∉ g := fun hzg ↦ key z hzC (hUg ⟨hUU₀ hzU, hzg⟩) hzv
      exact hWS ⟨hzW, by_contra fun hzS ↦ hzg (h.subset hg hzS)⟩
    obtain ⟨z, hzC, hzO, hzx⟩ := hC O {x}ᶜ hOo isOpen_compl_singleton
      (fun z _ ↦ (em (z = x)).elim (fun e ↦ Or.inl (e ▸ hxO)) Or.inr) ⟨x, hxC, hxO⟩
      ⟨p, hpC, hxp.symm⟩
    exact hzx (hCO z hzC hzO)
  obtain ⟨_, ⟨y, hyC, rfl⟩, hyv⟩ := hCv
  have hyp : y ≠ p := fun e ↦ key y hyC (by rw [e]; exact hpu) hyv
  have hcover : C ⊆ (ofX ⁻¹' u \ {p} ∪ U) ∪ ofX ⁻¹' v \ {p} := by
    intro x hx
    by_cases hxp : x = p
    · exact Or.inl (Or.inr (hxp ▸ hpU))
    · rcases hCuv ⟨x, hx, rfl⟩ with hxu | hxv
      · exact Or.inl (Or.inl ⟨hxu, hxp⟩)
      · exact Or.inr ⟨hxv, hxp⟩
  obtain ⟨z, hzC, hzu, hzv, -⟩ := hC _ _ (hu'.union hUo) hv' hcover ⟨p, hpC, Or.inr hpU⟩
    ⟨y, hyC, hyv, hyp⟩
  rcases hzu with ⟨hzu, -⟩ | hzU
  · exact key z hzC hzu hzv
  · exact claim z hzC hzU hzv

/-- A set preconnected in `X` stays preconnected in the refinement. -/
theorem isPreconnected_image_ofX (h : IsRefiner p S G) {C : Set X} (hC : IsPreconnected C) :
    IsPreconnected (ofX '' C : Set (Refined X p G)) := by
  intro u v hu hv hCuv hCu hCv
  by_cases hpC : p ∈ C
  · rcases hCuv ⟨p, hpC, rfl⟩ with hpu | hpv
    · exact isPreconnected_image_ofX_aux h hC hpC hu hv hCuv hpu hCv
    · have := isPreconnected_image_ofX_aux h hC hpC hv hu
        (hCuv.trans (union_comm u v).subset) hpv hCu
      rwa [inter_comm v u] at this
  · have hne : ∀ x ∈ C, x ≠ p := fun x hx e ↦ hpC (e ▸ hx)
    obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hCu
    obtain ⟨_, ⟨y, hy, rfl⟩, hyv⟩ := hCv
    obtain ⟨z, hzC, hzu, hzv⟩ := hC _ _ (isOpen_preimage_diff h hu) (isOpen_preimage_diff h hv)
      (fun x hx ↦ (hCuv ⟨x, hx, rfl⟩).imp (fun h' ↦ ⟨h', hne x hx⟩) (fun h' ↦ ⟨h', hne x hx⟩))
      ⟨x, hx, hxu, hne x hx⟩ ⟨y, hy, hyv, hne y hy⟩
    exact ⟨ofX z, ⟨z, hzC, rfl⟩, hzu.1, hzv.1⟩

theorem preconnectedSpace (h : IsRefiner p S G) [PreconnectedSpace X] :
    PreconnectedSpace (Refined X p G) := by
  have := isPreconnected_image_ofX h (isPreconnected_univ : IsPreconnected (univ : Set X))
  rw [image_univ_of_surjective surjective_ofX] at this
  exact ⟨this⟩

theorem biconnectedSpace (h : IsRefiner p S G) [BiconnectedSpace X] :
    BiconnectedSpace (Refined X p G) where
  toPreconnectedSpace := preconnectedSpace h
  partition_subsingleton s t hs ht hst hun := by
    have hc := continuous_toX h
    refine (BiconnectedSpace.partition_subsingleton (toX '' s) (toX '' t)
      (hs.image _ hc.continuousOn) (ht.image _ hc.continuousOn)
      ((disjoint_image_iff injective_toX).2 hst)
      (by rw [← image_union, hun, image_univ_of_surjective surjective_toX])).imp
      injective_toX.subsingleton_image_iff.1 injective_toX.subsingleton_image_iff.1

theorem not_hasDispersionPoint (h : IsRefiner p S G) [PreconnectedSpace X]
    (hX : ¬HasDispersionPoint X) : ¬HasDispersionPoint (Refined X p G) := by
  rintro ⟨q, hq⟩
  refine hX { toPreconnectedSpace := ‹_›, exists_point := ⟨q.toX, fun t hts ht ↦ ?_⟩ }
  refine ofX_injective.subsingleton_image_iff.1 (hq (ofX '' t) ?_ (isPreconnected_image_ofX h ht))
  rintro _ ⟨x, hx, rfl⟩ e
  exact hts hx (congrArg toX e)

theorem hasCountableDispersionSet (h : IsRefiner p S G) (hX : HasCountableDispersionSet X) :
    HasCountableDispersionSet (Refined X p G) := by
  obtain ⟨D, hDc, hD⟩ := hX.exists_set
  refine ⟨ofX '' D, hDc.image _, fun t hts ht ↦ ?_⟩
  refine injective_toX.subsingleton_image_iff.1
    (hD _ ?_ (ht.image _ (continuous_toX h).continuousOn))
  rintro _ ⟨z, hz, rfl⟩ hzD
  exact hts hz ⟨z.toX, hzD, rfl⟩

/-! #### Regularity at a point -/

theorem closedNhdsBasisAt_ofX (h : IsRefiner p S G) [RegularSpace X] {x : X} (hx : x ≠ p) :
    ClosedNhdsBasisAt (ofX x : Refined X p G) := by
  intro u hu
  rw [nhds_ofX_of_ne h hx] at hu
  obtain ⟨w, hw, hwc, hwu⟩ := exists_mem_nhds_isClosed_subset hu
  refine ⟨toX ⁻¹' w, ?_, hwc.preimage (continuous_toX h), fun z hz ↦ hwu hz⟩
  rw [nhds_ofX_of_ne h hx]
  exact hw

/-- If a subset `A` of `S` with `Aᶜ ∈ G` accumulates at `p`, and `X` has no isolated points, the
refinement is not regular at `p`. -/
theorem not_closedNhdsBasisAt_self (h : IsRefiner p S G) [∀ x : X, (𝓝[≠] x).NeBot] {A : Set X}
    (hAS : A ⊆ S) (hAG : Aᶜ ∈ G) (hpA : ∀ U ∈ 𝓝 p, (A ∩ U).Nonempty) :
    ¬ClosedNhdsBasisAt (ofX p : Refined X p G) := by
  intro H
  obtain ⟨t, ht, htc, htu⟩ := H (ofX '' Aᶜ) (by
    rw [nhds_ofX_self h, mem_map, ofX_injective.preimage_image]
    exact mem_inf_of_right hAG)
  rw [nhds_ofX_self h] at ht
  obtain ⟨U, hU, g, hg, hUg⟩ := mem_inf_iff_superset.1 ht
  obtain ⟨a, haA, haU⟩ := hpA _ (interior_mem_nhds.2 hU)
  have hap : a ≠ p := fun e ↦ h.notMem (e ▸ hAS haA)
  have hat : ofX a ∉ t := fun hat ↦ by
    obtain ⟨b, hb, hba⟩ := htu hat
    exact hb (by rwa [ofX_injective hba])
  have hN : ofX ⁻¹' tᶜ ∈ 𝓝 a := by
    have := htc.isOpen_compl.mem_nhds hat
    rwa [nhds_ofX_of_ne h hap] at this
  obtain ⟨W, hW, hWS⟩ := h.isolated a hap
  obtain ⟨z, ⟨⟨hzt, hzU⟩, hzW⟩, hza⟩ := Filter.nonempty_of_mem (inter_mem
    (mem_nhdsWithin_of_mem_nhds (inter_mem (inter_mem hN (isOpen_interior.mem_nhds haU)) hW))
    (self_mem_nhdsWithin : {a}ᶜ ∈ 𝓝[≠] a))
  have hzS : z ∉ S := fun hzS ↦ hza (hWS ⟨hzW, hzS⟩)
  exact hzt (hUg ⟨interior_subset hzU, h.subset hg hzS⟩)

omit [T1Space X] in
theorem not_regularSpace_of (hbad : ¬ClosedNhdsBasisAt (ofX p : Refined X p G)) :
    ¬RegularSpace (Refined X p G) :=
  fun _ ↦ hbad fun _ hu ↦ exists_mem_nhds_isClosed_subset hu

theorem not_homogeneousSpace_of (h : IsRefiner p S G) [RegularSpace X] {x : X} (hx : x ≠ p)
    (hbad : ¬ClosedNhdsBasisAt (ofX p : Refined X p G)) : ¬HomogeneousSpace (Refined X p G) := by
  intro H
  obtain ⟨e, he⟩ := H.out (ofX x) (ofX p)
  have := (closedNhdsBasisAt_ofX h hx).homeomorph e
  rw [he] at this
  exact hbad this

/-- A homeomorphism carrying a countable dense set avoiding `p` onto the same set with `p` added
would move a point at which the refinement is regular to `p`. -/
theorem not_countableDenseHomogeneousSpace_of (h : IsRefiner p S G) [RegularSpace X]
    {D : Set X} (hDc : D.Countable) (hDd : Dense (ofX '' D : Set (Refined X p G))) (hpD : p ∉ D)
    (hbad : ¬ClosedNhdsBasisAt (ofX p : Refined X p G)) :
    ¬CountableDenseHomogeneousSpace (Refined X p G) := by
  intro H
  obtain ⟨e, he⟩ := H.out (ofX '' D) (ofX '' insert p D) (hDc.image _) hDd
    ((hDc.insert p).image _) (Dense.mono (image_mono (subset_insert _ _)) hDd)
  have : ofX p ∈ e '' (ofX '' D) := he ▸ mem_image_of_mem _ (mem_insert _ _)
  obtain ⟨_, ⟨d, hd, rfl⟩, hed⟩ := this
  have hdp : d ≠ p := fun e' ↦ hpD (e' ▸ hd)
  have := (closedNhdsBasisAt_ofX h hdp).homeomorph e
  rw [hed] at this
  exact hbad this

/-! #### Dense sets -/

theorem isClosed_insert (h : IsRefiner p S G) : IsClosed (insert p S) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
  have hyp : y ≠ p := by
    rintro rfl
    exact hy (mem_insert _ _)
  obtain ⟨W, hW, hWS⟩ := h.isolated y hyp
  filter_upwards [hW, isOpen_compl_singleton.mem_nhds hyp] with z hzW hzp
  rintro (rfl | hzS)
  · exact hzp rfl
  · have hzy : z = y := hWS ⟨hzW, hzS⟩
    exact hy (Or.inr (hzy ▸ hzS))

theorem exists_mem_notMem (h : IsRefiner p S G) [∀ x : X, (𝓝[≠] x).NeBot] {U : Set X}
    (hU : IsOpen U) (hne : U.Nonempty) : ∃ z ∈ U, z ∉ insert p S := by
  have step : ∀ y ∈ U, y ≠ p → ∃ z ∈ U, z ∉ insert p S := by
    intro y hyU hyp
    obtain ⟨W, hW, hWS⟩ := h.isolated y hyp
    obtain ⟨z, ⟨⟨hzU, hzW⟩, hzp⟩, hzy⟩ := Filter.nonempty_of_mem (inter_mem
      (mem_nhdsWithin_of_mem_nhds (inter_mem (inter_mem (hU.mem_nhds hyU) hW)
        (isOpen_compl_singleton.mem_nhds hyp)))
      (self_mem_nhdsWithin : {y}ᶜ ∈ 𝓝[≠] y))
    refine ⟨z, hzU, ?_⟩
    rintro (rfl | hzS)
    · exact hzp rfl
    · exact hzy (hWS ⟨hzW, hzS⟩)
  obtain ⟨x, hx⟩ := hne
  by_cases hxp : x = p
  · subst hxp
    obtain ⟨y, hyU, hyx⟩ := Filter.nonempty_of_mem (inter_mem
      (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx)) (self_mem_nhdsWithin : {x}ᶜ ∈ 𝓝[≠] x))
    exact step y hyU hyx
  · exact step x hx hxp

theorem dense_diff (h : IsRefiner p S G) [∀ x : X, (𝓝[≠] x).NeBot] {D : Set X} (hD : Dense D) :
    Dense (D \ insert p S) := by
  refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
  obtain ⟨z, hzU, hz⟩ := exists_mem_notMem h hU hne
  obtain ⟨w, ⟨hwU, hw⟩, hwD⟩ :=
    hD.inter_open_nonempty _ (hU.sdiff (isClosed_insert h)) ⟨z, hzU, hz⟩
  exact ⟨w, hwU, hwD, hw⟩

theorem dense_image_ofX (h : IsRefiner p S G) {D : Set X} (hD : Dense D) (hDS : Disjoint D S) :
    Dense (ofX '' D : Set (Refined X p G)) := by
  intro z
  rw [mem_closure_iff_nhds]
  intro t ht
  cases z with
  | ofX x =>
    by_cases hx : x = p
    · subst hx
      rw [nhds_ofX_self h] at ht
      obtain ⟨U, hU, g, hg, hUg⟩ := mem_inf_iff_superset.1 ht
      obtain ⟨d, hdU, hdD⟩ := mem_closure_iff_nhds.1 (hD x) U hU
      exact ⟨ofX d, hUg ⟨hdU, h.subset hg (disjoint_left.1 hDS hdD)⟩, d, hdD, rfl⟩
    · rw [nhds_ofX_of_ne h hx] at ht
      obtain ⟨d, hdt, hdD⟩ := mem_closure_iff_nhds.1 (hD x) _ ht
      exact ⟨ofX d, hdt, d, hdD, rfl⟩

/-- A countable dense subset of the refinement avoiding `p`. -/
theorem exists_countable_dense_notMem (h : IsRefiner p S G) [SeparableSpace X]
    [∀ x : X, (𝓝[≠] x).NeBot] :
    ∃ D : Set X, D.Countable ∧ Dense (ofX '' D : Set (Refined X p G)) ∧ p ∉ D := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense X
  refine ⟨D \ insert p S, hDc.mono sdiff_subset, dense_image_ofX h (dense_diff h hD)
    (disjoint_left.2 fun _ hz hzS ↦ hz.2 (Or.inr hzS)), fun hp ↦ hp.2 (mem_insert _ _)⟩

theorem separableSpace (h : IsRefiner p S G) [SeparableSpace X] [∀ x : X, (𝓝[≠] x).NeBot] :
    SeparableSpace (Refined X p G) := by
  obtain ⟨D, hDc, hD, -⟩ := exists_countable_dense_notMem h
  exact ⟨⟨_, hDc.image _, hD⟩⟩

/-! #### Countability -/

/-- The refinement of a Lindelöf space along a countable set is Lindelöf. -/
theorem lindelofSpace (h : IsRefiner p S G) [LindelofSpace X] (hSc : S.Countable) :
    LindelofSpace (Refined X p G) := by
  refine ⟨fun f _ _ hf ↦ ?_⟩
  by_cases hp : ClusterPt (ofX p) f
  · exact ⟨_, mem_univ _, hp⟩
  rw [ClusterPt, not_neBot] at hp
  obtain ⟨u, hu, t, ht, hut⟩ := inf_eq_bot_iff.1 hp
  rw [nhds_ofX_self h] at hu
  obtain ⟨U, hU, g, hg, hUg⟩ := mem_inf_iff_superset.1 hu
  obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.1 hU
  have hgc : (gᶜ : Set X).Countable :=
    hSc.mono fun z hz ↦ by_contra fun hzS ↦ hz (h.subset hg hzS)
  have hcont : ContinuousOn (ofX : X → Refined X p G) Vᶜ := fun x hx ↦
    (continuousAt_ofX h fun e ↦ hx (by rw [e]; exact hpV)).continuousWithinAt
  have hK : IsLindelof (ofX '' Vᶜ ∪ ofX '' gᶜ : Set (Refined X p G)) :=
    (hVo.isClosed_compl.isLindelof.image_of_continuousOn hcont).union (hgc.image ofX).isLindelof
  have hsub : t ⊆ ofX '' Vᶜ ∪ ofX '' gᶜ := by
    rintro ⟨y⟩ hz
    by_contra hzK
    simp only [mem_union, not_or] at hzK
    have hyV : y ∈ V := by_contra fun hyV ↦ hzK.1 ⟨y, hyV, rfl⟩
    have hyg : y ∈ g := by_contra fun hyg ↦ hzK.2 ⟨y, hyg, rfl⟩
    have : ofX y ∈ u ∩ t := ⟨hUg ⟨hVU hyV, hyg⟩, hz⟩
    rw [hut] at this
    exact this
  obtain ⟨x, -, hx⟩ := hK (le_principal_iff.2 (mem_of_superset ht hsub))
  exact ⟨x, mem_univ _, hx⟩

/-- When `G = 𝓟 Sᶜ`, the refinement induces the original topology on any open piece that
avoids `S` when it contains `p`. -/
theorem isInducing_toX_val (h : IsRefiner p S (𝓟 Sᶜ)) {O : Set (Refined X p (𝓟 Sᶜ))}
    (hO : ofX p ∈ O → ∀ z ∈ O, z.toX ∉ S) :
    IsInducing (fun z : O ↦ (z : Refined X p (𝓟 Sᶜ)).toX) := by
  rw [isInducing_iff_nhds]
  rintro ⟨⟨y⟩, hz⟩
  rw [nhds_subtype, nhds_ofX h, map_eq_comap_of_inverse (m := ofX) (n := toX) rfl rfl,
    comap_comap]
  by_cases hy : y = p
  · subst hy
    rw [refinedNhds_self, comap_inf, comap_principal]
    have : (toX ∘ Subtype.val : O → X) ⁻¹' Sᶜ = univ :=
      eq_univ_of_forall fun w ↦ hO hz w.val w.property
    rw [this, principal_univ, inf_top_eq]
    rfl
  · rw [refinedNhds_of_ne hy]
    rfl

/-- When `G = 𝓟 Sᶜ`, the refinement of a second countable space is second countable. -/
theorem secondCountableTopology (h : IsRefiner p S (𝓟 Sᶜ)) [T2Space X]
    [SecondCountableTopology X] : SecondCountableTopology (Refined X p (𝓟 Sᶜ)) := by
  have := t2Space h
  let U : Bool → Set (Refined X p (𝓟 Sᶜ)) := fun b ↦ cond b {ofX p}ᶜ (ofX '' Sᶜ)
  have hU : ∀ b, SecondCountableTopology (U b) := by
    intro b
    cases b with
    | true =>
      exact (isInducing_toX_val h (O := {ofX p}ᶜ) fun hp ↦ absurd rfl hp).secondCountableTopology
    | false =>
      refine (isInducing_toX_val h (O := ofX '' Sᶜ) fun _ ↦ ?_).secondCountableTopology
      rintro _ ⟨y, hy, rfl⟩
      exact hy
  refine secondCountableTopology_of_countable_cover (U := U) (fun b ↦ ?_)
    (eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_)
  · cases b with
    | true => exact isOpen_compl_singleton
    | false => exact isOpen_image_ofX h (mem_principal_self _)
  · cases z with
    | ofX y =>
      by_cases hy : y = p
      · subst hy
        exact ⟨false, y, h.notMem, rfl⟩
      · exact ⟨true, fun e ↦ hy (ofX_injective e)⟩

/-- When `G = 𝓟 Sᶜ ⊔ 𝒰` for a free ultrafilter `𝒰` on the convergent set `S`, the refinement is
not first countable at `p`. -/
theorem not_firstCountableTopology {𝒰 : Ultrafilter X} (h : IsRefiner p S (𝓟 Sᶜ ⊔ ↑𝒰))
    (h𝒰 : (𝒰 : Filter X) ≤ cofinite ⊓ 𝓟 S) (hS : ∀ U ∈ 𝓝 p, (S \ U).Finite) :
    ¬FirstCountableTopology (Refined X p (𝓟 Sᶜ ⊔ ↑𝒰)) := by
  intro _
  have hS𝒰 : S ∈ 𝒰 := le_principal_iff.1 (h𝒰.trans inf_le_right)
  have h𝒰p : (𝒰 : Filter X) ≤ 𝓝 p := fun U hU ↦ h𝒰 (mem_inf_of_inter
    (hS U hU).compl_mem_cofinite (mem_principal_self S)
    fun z hz ↦ by_contra fun hzU ↦ hz.1 ⟨hz.2, hzU⟩)
  have heq : 𝓝 p ⊓ (𝓟 Sᶜ ⊔ ↑𝒰) ⊓ 𝓟 S = 𝒰 := by
    refine le_antisymm (fun a ha ↦ ?_) (le_inf (le_inf h𝒰p le_sup_right)
      (le_principal_iff.2 hS𝒰))
    refine mem_inf_of_inter (mem_inf_of_right (mem_sup.2 ⟨mem_principal.2 subset_union_right,
      mem_of_superset ha subset_union_left⟩)) (mem_principal_self S) ?_
    rintro z ⟨hz | hz, hzS⟩
    · exact hz
    · exact absurd hzS hz
  have hcg : (comap ofX (𝓝 (ofX p : Refined X p (𝓟 Sᶜ ⊔ ↑𝒰)))).IsCountablyGenerated :=
    inferInstance
  rw [nhds_ofX_self h, comap_map ofX_injective] at hcg
  have hcg' : (𝓝 p ⊓ (𝓟 Sᶜ ⊔ ↑𝒰) ⊓ 𝓟 S).IsCountablyGenerated := inferInstance
  rw [heq] at hcg'
  exact not_isCountablyGenerated_of_le_cofinite 𝒰 (h𝒰.trans inf_le_left) hcg'

/-- The refinement of a metric biconnected space is not σ-compact. -/
theorem not_sigmaCompactSpace {Y : Type*} [MetricSpace Y] [BiconnectedSpace Y] [Nontrivial Y]
    {q : Y} {T : Set Y} {H : Filter Y} (h : IsRefiner q T H) :
    ¬SigmaCompactSpace (Refined Y q H) := by
  intro _
  have hsc : IsSigmaCompact (univ : Set Y) := by
    rw [← surjective_toX.range_eq]
    exact isSigmaCompact_range (continuous_toX h)
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hsc univ Subset.rfl
    isPreconnected_univ trivial trivial)

end Refined

/-! ### The planar witnesses -/

section Planar

open MetricZFC LiphamDoubled Refined

theorem planar_neBot (x : Planar) : (𝓝[≠] x).NeBot :=
  haveI : ConnectedSpace Planar :=
    { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  inferInstance

attribute [local instance] planar_neBot

/-- A sequence converging to `planarPoint` from outside. -/
def planarSeq : ℕ → Planar := (exists_seq_tendsto (𝓝[≠] planarPoint)).choose

theorem tendsto_planarSeq : Tendsto planarSeq atTop (𝓝[≠] planarPoint) :=
  (exists_seq_tendsto (𝓝[≠] planarPoint)).choose_spec

/-- The points of the sequence other than `planarPoint`. -/
def seqSet : Set Planar := range planarSeq \ {planarPoint}

theorem planarPoint_notMem_seqSet : planarPoint ∉ seqSet := fun h ↦ h.2 rfl

theorem seqSet_diff_finite : ∀ U ∈ 𝓝 planarPoint, (seqSet \ U).Finite := by
  intro U hU
  have hev : ∀ᶠ n in cofinite, planarSeq n ∈ U := by
    rw [Nat.cofinite_eq_atTop]
    exact (tendsto_planarSeq.mono_right nhdsWithin_le_nhds) hU
  refine (hev.image planarSeq).subset ?_
  rintro _ ⟨⟨⟨n, rfl⟩, -⟩, hn⟩
  exact ⟨n, hn, rfl⟩

theorem seqSet_countable : seqSet.Countable := (countable_range _).mono sdiff_subset

theorem seqSet_infinite : seqSet.Infinite := by
  intro hfin
  have hmem : seqSetᶜ ∩ {planarPoint}ᶜ ∈ 𝓝[≠] planarPoint :=
    inter_mem (mem_nhdsWithin_of_mem_nhds
      (hfin.isClosed.isOpen_compl.mem_nhds planarPoint_notMem_seqSet)) self_mem_nhdsWithin
  obtain ⟨n, hnS, hnp⟩ := (tendsto_planarSeq.eventually_mem hmem).exists
  exact hnS ⟨mem_range_self n, hnp⟩

theorem inter_nonempty {A : Set Planar} (hA : A.Infinite) (hAS : A ⊆ seqSet) {U : Set Planar}
    (hU : U ∈ 𝓝 planarPoint) : (A ∩ U).Nonempty := by
  obtain ⟨z, hzA, hz⟩ := (hA.sdiff ((seqSet_diff_finite U hU).subset
    (sdiff_subset_sdiff_left hAS))).nonempty
  exact ⟨z, hzA, by_contra fun hzU ↦ hz ⟨hzA, hzU⟩⟩

theorem isRefiner {G : Filter Planar} (hG : 𝓟 seqSetᶜ ≤ G) : IsRefiner planarPoint seqSet G :=
  isRefiner_of_finite planarPoint_notMem_seqSet seqSet_diff_finite hG

/-! #### The sequential refinement -/

/-- The planar Cantor tree set with a sequence converging to `planarPoint` removed from the
neighbourhoods of `planarPoint`. -/
abbrev SequentialRefinement := Refined Planar planarPoint (𝓟 seqSetᶜ)

namespace SequentialRefinement

theorem isRefiner : IsRefiner planarPoint seqSet (𝓟 seqSetᶜ) := LiphamRefined.isRefiner le_rfl

/-- The refinement is not regular at `planarPoint`. -/
theorem not_closedNhdsBasisAt : ¬ClosedNhdsBasisAt (ofX planarPoint : SequentialRefinement) :=
  not_closedNhdsBasisAt_self isRefiner Subset.rfl (mem_principal_self _)
    fun _ hU ↦ inter_nonempty seqSet_infinite Subset.rfl hU

theorem nontrivial : Nontrivial SequentialRefinement := LiphamRefined.nontrivial

theorem t2Space : T2Space SequentialRefinement := LiphamRefined.t2Space isRefiner

theorem t1Space : T1Space SequentialRefinement := have := t2Space; inferInstance

theorem biconnectedSpace : BiconnectedSpace SequentialRefinement :=
  LiphamRefined.biconnectedSpace isRefiner

theorem not_hasDispersionPoint : ¬HasDispersionPoint SequentialRefinement :=
  LiphamRefined.not_hasDispersionPoint isRefiner planar_no_dispersion

theorem not_regularSpace : ¬RegularSpace SequentialRefinement :=
  not_regularSpace_of not_closedNhdsBasisAt

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace SequentialRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace SequentialRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SequentialRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace SequentialRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace SequentialRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace SequentialRefinement :=
  have := t2Space
  fun _ ↦ not_regularSpace inferInstance

theorem secondCountableTopology : SecondCountableTopology SequentialRefinement :=
  LiphamRefined.secondCountableTopology isRefiner

theorem firstCountableTopology : FirstCountableTopology SequentialRefinement :=
  have := secondCountableTopology
  inferInstance

theorem separableSpace : SeparableSpace SequentialRefinement :=
  LiphamRefined.separableSpace isRefiner

theorem lindelofSpace : LindelofSpace SequentialRefinement :=
  LiphamRefined.lindelofSpace isRefiner seqSet_countable

theorem hasCountableDispersionSet : HasCountableDispersionSet SequentialRefinement :=
  LiphamRefined.hasCountableDispersionSet isRefiner planar_hasCountableDispersionSet

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace SequentialRefinement :=
  LiphamRefined.not_sigmaCompactSpace isRefiner

theorem not_compactSpace : ¬CompactSpace SequentialRefinement :=
  fun _ ↦ not_sigmaCompactSpace inferInstance

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SequentialRefinement :=
  have := t2Space
  have := nontrivial
  have := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace SequentialRefinement :=
  not_homogeneousSpace_of isRefiner (exists_ne planarPoint).choose_spec not_closedNhdsBasisAt

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace SequentialRefinement := by
  obtain ⟨D, hDc, hD, hpD⟩ := exists_countable_dense_notMem (G := 𝓟 seqSetᶜ) isRefiner
  exact not_countableDenseHomogeneousSpace_of isRefiner hDc hD hpD not_closedNhdsBasisAt

end SequentialRefinement

/-! #### The ultrafilter refinement -/

/-- A free ultrafilter concentrating on `seqSet`. -/
def seqUltrafilter : Ultrafilter Planar :=
  @Ultrafilter.of _ (cofinite ⊓ 𝓟 seqSet) (cofinite_inf_principal_neBot_iff.2 seqSet_infinite)

theorem seqUltrafilter_le : (seqUltrafilter : Filter Planar) ≤ cofinite ⊓ 𝓟 seqSet :=
  @Ultrafilter.of_le _ _ (cofinite_inf_principal_neBot_iff.2 seqSet_infinite)

/-- The planar Cantor tree set in which the neighbourhoods of `planarPoint` keep exactly the
members of a free ultrafilter on a sequence converging to it. -/
abbrev UltrafilterRefinement := Refined Planar planarPoint (𝓟 seqSetᶜ ⊔ ↑seqUltrafilter)

namespace UltrafilterRefinement

theorem isRefiner : IsRefiner planarPoint seqSet (𝓟 seqSetᶜ ⊔ ↑seqUltrafilter) :=
  LiphamRefined.isRefiner le_sup_left

/-- The refinement is not regular at `planarPoint`. -/
theorem not_closedNhdsBasisAt : ¬ClosedNhdsBasisAt (ofX planarPoint : UltrafilterRefinement) := by
  obtain ⟨A, hA, B, hB, hAi, hBi, hAB⟩ :=
    InfiniteThinning.exists_disjoint_infinite_subsets seqSet_infinite
  have key : ∀ C ⊆ seqSet, C.Infinite → Cᶜ ∈ seqUltrafilter →
      ¬ClosedNhdsBasisAt (ofX planarPoint : UltrafilterRefinement) := fun C hC hCi hC𝒰 ↦
    not_closedNhdsBasisAt_self isRefiner hC
      (mem_sup.2 ⟨mem_principal.2 (compl_subset_compl.2 hC), hC𝒰⟩)
      fun _ hU ↦ inter_nonempty hCi hC hU
  by_cases hA𝒰 : Aᶜ ∈ seqUltrafilter
  · exact key A hA hAi hA𝒰
  · have hA' : A ∈ seqUltrafilter := (seqUltrafilter.mem_or_compl_mem A).resolve_right hA𝒰
    exact key B hB hBi (mem_of_superset hA' fun z hzA hzB ↦ disjoint_left.1 hAB hzA hzB)

theorem nontrivial : Nontrivial UltrafilterRefinement := LiphamRefined.nontrivial

theorem t2Space : T2Space UltrafilterRefinement := LiphamRefined.t2Space isRefiner

theorem t1Space : T1Space UltrafilterRefinement := have := t2Space; inferInstance

theorem biconnectedSpace : BiconnectedSpace UltrafilterRefinement :=
  LiphamRefined.biconnectedSpace isRefiner

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterRefinement :=
  LiphamRefined.not_hasDispersionPoint isRefiner planar_no_dispersion

theorem not_regularSpace : ¬RegularSpace UltrafilterRefinement :=
  not_regularSpace_of not_closedNhdsBasisAt

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UltrafilterRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace UltrafilterRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UltrafilterRefinement :=
  have := t1Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UltrafilterRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UltrafilterRefinement :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UltrafilterRefinement :=
  have := t2Space
  fun _ ↦ not_regularSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterRefinement :=
  LiphamRefined.not_firstCountableTopology isRefiner seqUltrafilter_le seqSet_diff_finite

theorem not_secondCountableTopology : ¬SecondCountableTopology UltrafilterRefinement :=
  fun _ ↦ not_firstCountableTopology inferInstance

theorem separableSpace : SeparableSpace UltrafilterRefinement :=
  LiphamRefined.separableSpace isRefiner

theorem lindelofSpace : LindelofSpace UltrafilterRefinement :=
  LiphamRefined.lindelofSpace isRefiner seqSet_countable

theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterRefinement :=
  LiphamRefined.hasCountableDispersionSet isRefiner planar_hasCountableDispersionSet

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UltrafilterRefinement :=
  LiphamRefined.not_sigmaCompactSpace isRefiner

theorem not_compactSpace : ¬CompactSpace UltrafilterRefinement :=
  fun _ ↦ not_sigmaCompactSpace inferInstance

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UltrafilterRefinement :=
  have := t2Space
  have := nontrivial
  have := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterRefinement :=
  not_homogeneousSpace_of isRefiner (exists_ne planarPoint).choose_spec not_closedNhdsBasisAt

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterRefinement := by
  obtain ⟨D, hDc, hD, hpD⟩ :=
    exists_countable_dense_notMem (G := 𝓟 seqSetᶜ ⊔ ↑seqUltrafilter) isRefiner
  exact not_countableDenseHomogeneousSpace_of isRefiner hDc hD hpD not_closedNhdsBasisAt

end UltrafilterRefinement

end Planar

end TopologyByExample.LiphamRefined
