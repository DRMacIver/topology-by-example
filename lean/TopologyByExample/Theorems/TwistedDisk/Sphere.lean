/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilippovDisk
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Collapsing the boundary of the twisted disk

The one-point compactification of the part of the twisted disk over the open disk
maps to the one-point compactification of the plane. Its path components are
the fibres of that map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.TwistedDisk

open FilippovDiskConstructions

variable {X Y : Type}

private def collapse (U : Set X) (x : X) : OnePoint U := by
  classical
  exact if h : x ∈ U then ↑(⟨x, h⟩ : U) else ∞

private theorem collapse_mem {U : Set X} {x : X} (h : x ∈ U) :
    collapse U x = ↑(⟨x, h⟩ : U) := by
  classical
  exact dite_eq_left h

private theorem collapse_notMem {U : Set X} {x : X} (h : x ∉ U) :
    collapse U x = ∞ := by
  classical
  exact dite_eq_right h

private theorem collapse_surjective {U : Set X} (h : Uᶜ.Nonempty) :
    Function.Surjective (collapse U) := by
  intro y
  cases y with
  | infty => obtain ⟨x, hx⟩ := h; exact ⟨x, collapse_notMem hx⟩
  | coe x => exact ⟨x.val, collapse_mem x.property⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

private theorem continuous_collapse [T2Space X] {U : Set X} (hU : IsOpen U) :
    Continuous (collapse U) := by
  apply continuous_def.mpr
  intro V hV
  let S : Set U := ((↑) : U → OnePoint U) ⁻¹' V
  by_cases h : ∞ ∈ V
  · have he : (collapse U ⁻¹' V)ᶜ = Subtype.val '' Sᶜ := by
      ext x
      constructor
      · intro hx
        by_cases h' : x ∈ U
        · exact ⟨⟨x, h'⟩, fun hmem => hx (show collapse U x ∈ V by
            rw [collapse_mem h']; exact hmem), rfl⟩
        · exact (hx (show collapse U x ∈ V by rw [collapse_notMem h']; exact h)).elim
      · rintro ⟨x, hx, rfl⟩
        rw [mem_compl_iff, mem_preimage, collapse_mem x.property]; exact hx
    rw [← isClosed_compl_iff, he]
    exact (((OnePoint.isOpen_def.mp hV).1 h).image continuous_subtypeVal).isClosed
  · have he : collapse U ⁻¹' V = Subtype.val '' S := by
      ext x
      constructor
      · intro hx
        change collapse U x ∈ V at hx
        by_cases h' : x ∈ U
        · rw [collapse_mem h'] at hx
          exact ⟨⟨x, h'⟩, hx, rfl⟩
        · rw [collapse_notMem h'] at hx
          contradiction
      · rintro ⟨x, hx, rfl⟩
        rw [mem_preimage, collapse_mem x.property]; exact hx
    rw [he]
    exact hU.isOpenMap_subtypeVal S (OnePoint.isOpen_def.mp hV).2

private theorem local_image [LocallyConnectedSpace X] {f : X → Y} (hf : IsQuotientMap f) :
    LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro V hV y _
  apply hf.isOpen_preimage.mp
  rw [isOpen_iff_mem_nhds]
  intro x hx
  change f x ∈ connectedComponentIn V y at hx
  rw [connectedComponentIn_eq hx]
  have hm := connectedComponentIn_subset V y hx
  obtain ⟨W, hsub, hw, hxw, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp (by infer_instance) x _
      ((hV.preimage hf.continuous).mem_nhds hm)
  exact Filter.mem_of_superset (hw.mem_nhds hxw) (image_subset_iff.mp
    ((hc.image f hf.continuous.continuousOn).isPreconnected.subset_connectedComponentIn
      (mem_image_of_mem f hxw) (image_subset_iff.mpr hsub)))

private theorem pn_image [CompactSpace X] [PerfectlyNormalSpace X] [T2Space Y]
    [CompactSpace Y] {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) :
    PerfectlyNormalSpace Y where
  closed_gdelta := by
    intro B hB
    obtain ⟨S, hO, hS, he⟩ := (hB.preimage hf).isGδ
    let V : Set X → Set Y := fun U => (f '' Uᶜ)ᶜ
    refine ⟨V '' S, ?_, hS.image V, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hf.isClosedMap _ (hO U hU).isClosed_compl).isOpen_compl
    · ext y
      constructor
      · intro hy
        apply mem_sInter.mpr
        rintro _ ⟨U, hU, rfl⟩ ⟨x, hx, rfl⟩
        exact hx (sInter_subset_of_mem hU (he ▸ (show x ∈ f ⁻¹' B from hy)))
      · intro hy
        obtain ⟨x, rfl⟩ := hs y
        change x ∈ f ⁻¹' B
        rw [he]
        exact mem_sInter.mpr fun U hU => by
          by_contra h
          exact (mem_sInter.mp hy _ (mem_image_of_mem V hU)) ⟨x, h, rfl⟩

/- A path with one finite value has a clopen set of times at which its
   projection agrees with the projection there. -/
private theorem constant_from_finite [T2Space Y] {g : X → Y}
    (hc : Continuous (OnePoint.map g)) (hg : ∀ x y, Joined x y → g x = g y)
    (x : X) {z : OnePoint X} (hj : Joined ↑x z) : OnePoint.map g x = OnePoint.map g z := by
  obtain ⟨γ⟩ := hj
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let F := (OnePoint.map g ∘ γ) ⁻¹' {(g x : OnePoint Y)}
  have hF : IsClopen F := by
    refine ⟨isClosed_singleton.preimage (hc.comp γ.continuous), ?_⟩
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    change OnePoint.map g (γ t) = ↑(g x) at ht
    have finite : ∀ u, OnePoint.map g u = ↑(g x) → u ∈ range ((↑) : X → OnePoint X) := by
      intro u huid
      cases u with
      | infty => exact (OnePoint.infty_ne_coe _ huid).elim
      | coe a => exact mem_range_self _
    let V := γ ⁻¹' range ((↑) : X → OnePoint X)
    have htV : t ∈ V := finite _ ht
    apply Filter.mem_of_superset (pathComponentIn_mem_nhds
      (show V ∈ 𝓝 t from (OnePoint.isOpen_range_coe.preimage γ.continuous).mem_nhds htV))
    intro s hs
    have hts : JoinedIn V t s := hs
    obtain ⟨a, ha⟩ := finite _ ht
    obtain ⟨b, hb⟩ := show γ s ∈ range ((↑) : X → OnePoint X) from hts.target_mem
    have hji : JoinedIn (((↑) : X → OnePoint X) '' univ) ↑a ↑b := by
      rw [ha, hb, image_univ]
      exact (hts.map γ.continuous.continuousOn).mono (image_preimage_subset _ _)
    have hab := (OnePoint.isOpenEmbedding_coe.isInducing.joinedIn_image
      (mem_univ a) (mem_univ b)).mp hji
    change OnePoint.map g (γ s) = ↑(g x)
    rw [← hb, OnePoint.map_some, ← hg a b hab.joined, ← OnePoint.map_some g a, ha]
    exact ht
  have h₀ : (0 : unitInterval) ∈ F := by
    change OnePoint.map g (γ 0) = ↑(g x)
    rw [γ.source]
    rfl
  have h₁ : (1 : unitInterval) ∈ F := (hF.eq_univ ⟨0, h₀⟩).symm ▸ mem_univ _
  change OnePoint.map g (γ 1) = ↑(g x) at h₁
  rw [γ.target] at h₁
  exact h₁.symm

private theorem constant_projection [T2Space Y] {g : X → Y}
    (hc : Continuous (OnePoint.map g)) (hg : ∀ x y, Joined x y → g x = g y)
    (x y : OnePoint X) (hj : Joined x y) : OnePoint.map g x = OnePoint.map g y := by
  cases x with
  | coe x => exact constant_from_finite hc hg x hj
  | infty =>
    cases y with
    | infty => rfl
    | coe y => exact (constant_from_finite hc hg y hj.symm).symm

private def innerDisk : Set ClosedDisk := {z | ‖z.val‖ < 1}

private theorem open_innerDisk : IsOpen innerDisk :=
  isOpen_lt continuous_subtypeVal.norm continuous_const

private def plane : innerDisk ≃ₜ ℂ := by
  let e : innerDisk ≃ₜ OpenDisk :=
    { toFun := fun z => ⟨z.val.val, by
        simpa only [Metric.mem_ball, dist_zero_right] using (show ‖z.val.val‖ < 1 from z.property)⟩
      invFun := fun z => ⟨⟨z.val, Metric.ball_subset_closedBall z.property⟩,
        by simpa only [innerDisk, mem_ofPred_eq, Metric.mem_ball, dist_zero_right] using z.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact e.trans Homeomorph.unitBall.symm

private def over (f : X → ClosedDisk) := f ⁻¹' innerDisk

private def innerProj (f : X → ClosedDisk) (x : over f) : ℂ :=
  plane ⟨f x, x.property⟩

omit [TopologicalSpace X] in
private theorem boundary_nonempty {f : X → ClosedDisk} (hs : Function.Surjective f) :
    (over f)ᶜ.Nonempty := by
  obtain ⟨x, hx⟩ := hs oneDisk
  refine ⟨x, ?_⟩
  change ¬ ‖(f x).val‖ < 1
  simp [hx, oneDisk]

private theorem proj_continuous [CompactSpace X] [T2Space X]
    {f : X → ClosedDisk} (hf : Continuous f) (hs : Function.Surjective f) :
    Continuous (OnePoint.map (innerProj f)) := by
  have ho : IsOpen (over f) := open_innerDisk.preimage hf
  let := ho.locallyCompactSpace
  have hcc := continuous_collapse ho
  have hq := hcc.isClosedMap.isQuotientMap hcc (collapse_surjective (boundary_nonempty hs))
  apply hq.continuous_iff.mpr
  have he : OnePoint.map (innerProj f) ∘ collapse (over f) =
      plane.onePointCongr ∘ collapse innerDisk ∘ f := by
    funext x
    simp only [Function.comp_apply]
    by_cases h : x ∈ over f
    · rw [collapse_mem h, collapse_mem (show f x ∈ innerDisk from h)]
      rfl
    · rw [collapse_notMem h, collapse_notMem (show f x ∉ innerDisk from h)]
      rfl
  rw [he]
  exact plane.onePointCongr.continuous.comp ((continuous_collapse open_innerDisk).comp hf)

omit [TopologicalSpace X] in
private theorem proj_surjective {f : X → ClosedDisk} (hs : Function.Surjective f) :
    Function.Surjective (OnePoint.map (innerProj f)) := by
  intro y
  cases y with
  | infty => exact ⟨∞, rfl⟩
  | coe y =>
    obtain ⟨d, rfl⟩ := plane.surjective y
    obtain ⟨x, hx⟩ := hs d.val
    have h : x ∈ over f := show f x ∈ innerDisk from hx ▸ d.property
    refine ⟨↑(⟨x, h⟩ : over f), ?_⟩
    exact congrArg ((↑) : ℂ → OnePoint ℂ) (congrArg plane (Subtype.ext hx))

private theorem proj_path {f : X → ClosedDisk}
    (paths : ∀ g : unitInterval → X, Continuous g → ∀ t s,
      ‖(f (g t)).val‖ < 1 → f (g t) = f (g s)) (x y : over f) (h : Joined x y) :
    innerProj f x = innerProj f y := by
  obtain ⟨γ⟩ := h
  apply congrArg plane
  apply Subtype.ext
  have hm : ‖(f (γ 0)).val‖ < 1 := by rw [γ.source]; exact x.property
  simpa only [Function.comp_apply, γ.source, γ.target] using
    paths (Subtype.val ∘ γ) (continuous_subtypeVal.comp γ.continuous) 0 1 hm

private def fibre_equiv (f : X → ClosedDisk) (d : innerDisk) :
    ↥(OnePoint.map (innerProj f) ⁻¹' {↑(plane d)}) ≃ₜ ↥(f ⁻¹' {d.val}) := by
  let A := OnePoint.map (innerProj f) ⁻¹' {↑(plane d)}
  let B := f ⁻¹' {d.val}
  have HA : A ⊆ range ((↑) : over f → OnePoint (over f)) := by
    intro x hx
    cases x with
    | infty => exact (OnePoint.infty_ne_coe _ hx).elim
    | coe x => exact mem_range_self _
  have HB : B ⊆ range ((↑) : over f → X) := by
    intro x hx
    change f x = d.val at hx
    exact ⟨⟨x, show f x ∈ innerDisk from hx ▸ d.property⟩, rfl⟩
  have HE : ((↑) : over f → OnePoint (over f)) ⁻¹' A = ((↑) : over f → X) ⁻¹' B := by
    ext x
    change ((innerProj f x : OnePoint ℂ) = ↑(plane d)) ↔ f x.val = d.val
    rw [OnePoint.coe_eq_coe, innerProj, plane.injective.eq_iff, Subtype.ext_iff]
  exact (OnePoint.isOpenEmbedding_coe.toIsEmbedding.homeomorphOfSubsetRange HA).symm.trans
    ((Homeomorph.setCongr HE).trans (IsEmbedding.subtypeVal.homeomorphOfSubsetRange HB))

omit [TopologicalSpace X] in
private theorem fibre_infty (f : X → ClosedDisk) :
    Subsingleton ↥(OnePoint.map (innerProj f) ⁻¹' {∞}) := by
  have he : ∀ x : OnePoint (over f), OnePoint.map (innerProj f) x = ∞ → x = ∞ := by
    intro x hx
    cases x with
    | infty => rfl
    | coe x => exact (OnePoint.coe_ne_infty _ hx).elim
  exact ⟨fun x y => Subtype.ext ((he x.val x.property).trans (he y.val y.property).symm)⟩

private theorem fibre_classification (f : X → ClosedDisk)
    (fib : ∀ d : ClosedDisk, ‖d.val‖ < 1 →
      Subsingleton ↥(f ⁻¹' {d}) ∨ Nonempty (↥(f ⁻¹' {d}) ≃ₜ Circle))
    (d : OnePoint ℂ) :
    Subsingleton ↥(OnePoint.map (innerProj f) ⁻¹' {d}) ∨
    Nonempty (↥(OnePoint.map (innerProj f) ⁻¹' {d}) ≃ₜ Circle) := by
  cases d with
  | infty => exact Or.inl (fibre_infty f)
  | coe z =>
    obtain ⟨a, rfl⟩ := plane.surjective z
    rcases fib a.val a.property with h | h
    · exact Or.inl ⟨fun x y => (fibre_equiv f a).injective (h.elim _ _)⟩
    · exact Or.inr ⟨(fibre_equiv f a).trans h.some⟩

omit [TopologicalSpace Y] in
private theorem joined_of_eq {p : X → Y}
    (fib : ∀ d, Subsingleton ↥(p ⁻¹' {d}) ∨ Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle))
    (x y : X) (he : p x = p y) : Joined x y := by
  let a : p ⁻¹' {p y} := ⟨x, he⟩
  let b : p ⁻¹' {p y} := ⟨y, rfl⟩
  rcases fib (p y) with h | h
  · have : x = y := congrArg Subtype.val (h.elim a b)
    rw [this]
  · let := h.some.symm.pathConnectedSpace
    exact (PathConnectedSpace.joined a b).map continuous_subtypeVal

/-- Collapsing the boundary of a disk resolution yields a compactum over the sphere,
represented as the one-point compactification of the complex plane. No path can
cross between fibres. Both circles and singleton path components occur. -/
theorem exists_sphere [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    [ConnectedSpace X] [LocallyConnectedSpace X] (f : X → ClosedDisk)
    (hf : Continuous f) (hs : Function.Surjective f)
    (fib : ∀ d : ClosedDisk, ‖d.val‖ < 1 →
      Subsingleton ↥(f ⁻¹' {d}) ∨ Nonempty (↥(f ⁻¹' {d}) ≃ₜ Circle))
    (circ : ∃ d : ClosedDisk, ‖d.val‖ < 1 ∧ Nonempty (↥(f ⁻¹' {d}) ≃ₜ Circle))
    (paths : ∀ g : unitInterval → X, Continuous g → ∀ t s,
      ‖(f (g t)).val‖ < 1 → f (g t) = f (g s)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : Y → OnePoint ℂ),
      CompactSpace Y ∧ T2Space Y ∧ PerfectlyNormalSpace Y ∧ ConnectedSpace Y ∧
      LocallyConnectedSpace Y ∧ Continuous p ∧ Function.Surjective p ∧
      (∀ y z, Joined y z ↔ p y = p z) ∧
      (∀ d, Subsingleton ↥(p ⁻¹' {d}) ∨ Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) ∧
      (∃ d, Subsingleton ↥(p ⁻¹' {d})) ∧ (∃ d, Nonempty (↥(p ⁻¹' {d}) ≃ₜ Circle)) := by
  have ho : IsOpen (over f) := open_innerDisk.preimage hf
  let := ho.locallyCompactSpace
  have hcc := continuous_collapse ho
  have hcs := collapse_surjective (boundary_nonempty hs)
  have hp := proj_continuous hf hs
  have hclass := fibre_classification f fib
  refine ⟨OnePoint (over f), inferInstance, OnePoint.map (innerProj f), inferInstance,
    inferInstance, pn_image hcc hcs, hcs.connectedSpace hcc,
    local_image (hcc.isClosedMap.isQuotientMap hcc hcs), hp, proj_surjective hs, ?_,
    hclass, ⟨∞, fibre_infty f⟩, ?_⟩
  · exact fun y z => ⟨constant_projection hp (proj_path paths) y z, joined_of_eq hclass y z⟩
  · obtain ⟨d, hd, e⟩ := circ
    let a : innerDisk := ⟨d, hd⟩
    exact ⟨↑(plane a), ⟨(fibre_equiv f a).trans e.some⟩⟩

end TopologyByExample.TwistedDisk
