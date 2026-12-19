/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsSplit
import all TopologyByExample.Theorems.CountableActionsSplit

/-!
# Products with a connected Noetherian factor

A continuously varying family of homeomorphisms of a Noetherian space acts
locally constantly on each open set. This forces product homeomorphisms to
act separately on the two factors when the first is T₀ and Noetherian, the
second Hausdorff, and both connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups.SplitProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The coordinatewise product of homeomorphisms is continuous for the
compact-open topologies when one factor is locally compact. -/
theorem continuous_product (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
    Continuous (fun u : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ u.1.prodCongr u.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  have he : Continuous (fun g : Y ≃ₜ Y ↦ ((Homeomorph.refl X).prodCongr g).toContinuousMap) :=
    continuous_induced_dom.comp (ProductAction.continuous_extend X Y)
  have hf : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  let a : C((X ≃ₜ X) × (X × Y), X × Y) :=
    ⟨fun p ↦ (p.1 p.2.1, p.2.2),
      (continuous_eval.comp ((hf.comp continuous_fst).prodMk
        (continuous_fst.comp continuous_snd))).prodMk (continuous_snd.comp continuous_snd)⟩
  apply continuous_induced_rng.mpr
  exact (ContinuousMap.continuous_postcomp a).comp
    (ContinuousMap.continuous_prodMk_const.comp (continuous_id.prodMap he))

private theorem preimages [NoetherianSpace X] (f : Y → X ≃ₜ X)
    (hf : Continuous fun p : Y × X ↦ f p.1 p.2)
    (hi : Continuous fun p : Y × X ↦ (f p.1).symm p.2) {U : Set X} (hu : IsOpen U) :
    IsLocallyConstant (fun y ↦ f y ⁻¹' U) := by
  have hc : Continuous (fun y ↦ (f y).toContinuousMap) :=
    ContinuousMap.continuous_of_continuous_uncurry _ hf
  have hd : Continuous (fun y ↦ (f y).symm.toContinuousMap) :=
    ContinuousMap.continuous_of_continuous_uncurry _ hi
  apply (IsLocallyConstant.iff_eventually_eq _).mpr
  intro b
  let W := f b ⁻¹' U
  have hw : IsOpen W := hu.preimage (f b).continuous
  have h₁ : IsOpen {y | MapsTo (f y) W U} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo (NoetherianSpace.isCompact W) hu).preimage hc
  have h₂ : IsOpen {y | MapsTo (f y).symm U W} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo (NoetherianSpace.isCompact U) hw).preimage hd
  have h₃ : MapsTo (f b).symm U W := by
    intro x hx
    change f b ((f b).symm x) ∈ U
    rwa [Homeomorph.apply_symm_apply]
  filter_upwards [h₁.mem_nhds (show MapsTo (f b) W U from fun _ h ↦ h),
    h₂.mem_nhds h₃] with y h k
  exact Subset.antisymm (fun x hx ↦ by simpa [W] using k (show f y x ∈ U from hx)) h

private theorem constant_of_noetherian [PreconnectedSpace X] [NoetherianSpace X]
    [T2Space Y] {f : X → Y} (hf : Continuous f) (a b : X) : f a = f b := by
  let := NoetherianSpace.range f hf
  let := NoetherianSpace.discrete (α := Set.range f)
  have he := (hf.subtype_mk (fun x ↦ mem_range_self x)).isConst_of_preconnectedSpace a b
  exact congrArg Subtype.val he

variable [Nonempty X] [Nonempty Y]

private theorem noetherian_splits [PreconnectedSpace X] [T0Space X] [NoetherianSpace X]
    [T2Space Y] [PreconnectedSpace Y] : Splits X Y := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  have hs (h : X × Y ≃ₜ X × Y) (x z : X) (y : Y) : (h (x, y)).2 = (h (z, y)).2 :=
    constant_of_noetherian
      (continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))) x z
  intro e
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ (e (a, y)).2
      invFun := fun y ↦ (e.symm (a, y)).2
      left_inv := fun y ↦ by
        dsimp only
        rw [hs e.symm a (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun y ↦ by
        dsimp only
        rw [hs e a (e.symm (a, y)).1, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  let f (y : Y) : X ≃ₜ X :=
    { toFun := fun z ↦ (e (z, y)).1
      invFun := fun z ↦ (e.symm (z, g y)).1
      left_inv := fun z ↦ by
        change (e.symm ((e (z, y)).1, (e (a, y)).2)).1 = z
        rw [hs e a z, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun z ↦ by
        have h : (e.symm (z, g y)).2 = y :=
          (hs e.symm z a _).trans (g.symm_apply_apply y)
        dsimp only
        nth_rw 2 [← h]
        rw [Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  have hf {U : Set X} (hu : IsOpen U) := preimages f
    (continuous_fst.comp (e.continuous.comp continuous_swap))
    (continuous_fst.comp (e.symm.continuous.comp
      (continuous_snd.prodMk (g.continuous.comp continuous_fst)))) hu
  refine ⟨f b, g, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  refine Prod.ext (Inseparable.eq ?_) (hs e x a y)
  exact inseparable_iff_forall_isOpen.mpr fun U hu ↦
    Set.ext_iff.mp ((hf hu).apply_eq_of_preconnectedSpace y b) x

private theorem compactOpen_of_splits [LocallyCompactSpace X] (h : Splits X Y)
    (hx : CompactOpenHomeoGroup X) (hy : CompactOpenHomeoGroup Y) :
    CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  let H := X × Y ≃ₜ X × Y
  choose f g he using h
  have hf : Continuous f := by
    let i : C(X, X × Y) := ⟨fun x ↦ (x, b), continuous_id.prodMk continuous_const⟩
    let p : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun x ↦ ?_)
    exact congrArg (fun u : H ↦ (u (x, b)).1) (he e)
  have hg : Continuous g := by
    let i : C(Y, X × Y) := ⟨Prod.mk a, continuous_const.prodMk continuous_id⟩
    let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun y ↦ ?_)
    exact congrArg (fun u : H ↦ (u (a, y)).2) (he e)
  have ha := continuous_product X Y
  constructor
  · refine (ha.comp ((hx.continuous_comp.comp (hf.prodMap hf)).prodMk
      (hy.continuous_comp.comp (hg.prodMap hg)))).congr ?_
    rintro ⟨u, v⟩
    exact congrArg₂ Homeomorph.trans (he u).symm (he v).symm
  · exact (ha.comp ((hx.continuous_symm.comp hf).prodMk (hy.continuous_symm.comp hg))).congr
      fun e ↦ congrArg Homeomorph.symm (he e).symm

/-- Connected Noetherian T₀ factor against a connected Hausdorff factor. -/
abbrev NoetherianCase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  PreconnectedSpace X → T0Space X → NoetherianSpace X → T2Space Y → PreconnectedSpace Y → P

/-- Group, orbit and homogeneity properties when homeomorphisms split over a
connected Noetherian first factor. -/
theorem noetherian :
    NoetherianCase X Y (UniquelyHomogeneousSpace X → UniquelyHomogeneousSpace Y →
      UniquelyHomogeneousSpace (X × Y)) ∧
    NoetherianCase X Y (CompactOpenHomeoGroup Y → CompactOpenHomeoGroup (X × Y)) ∧
    NoetherianCase X Y (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    Laws X Y (NoetherianCase X Y) := by
  refine ⟨fun _ _ _ _ _ ↦ unique noetherian_splits, ?_,
    fun _ _ _ _ _ ↦ cdh_first noetherian_splits,
    laws _ fun _ h _ _ _ _ _ ↦ h inferInstance inferInstance noetherian_splits⟩
  intro _ _ _ _ _ hy
  let : LocallyCompactSpace X :=
    ⟨fun _ U hu ↦ ⟨U, hu, Subset.rfl, NoetherianSpace.isCompact U⟩⟩
  exact compactOpen_of_splits noetherian_splits compactOpen_of_noetherian hy

/-- For an Alexandrov first factor the compact-open product conclusion
does not require unique homogeneity. -/
theorem alexandrov_compactOpen :
    AlexandrovCase X Y (CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      CompactOpenHomeoGroup (X × Y)) :=
  fun _ _ _ _ _ ↦ compactOpen_of_splits alexandrov_splits

end TopologyByExample.HomeoGroups.SplitProduct
