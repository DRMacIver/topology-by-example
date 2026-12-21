/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Suspending a map along a zigzag

Omitting one type of pole throughout the chain gives an open set homotopy
equivalent to the spine. The two such sets overlap in the original zigzag.
When the spine is contractible, van Kampen and Mayer–Vietoris apply to this
cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Zigzag

open TwoPoleExtension

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, X))

private def onCopies (g : C(Y, Y)) (a : X → Y) : Zigzag f → Zigzag g
  | v i x => v i (a x)
  | e i x => e i (a x)

private theorem continuous_onCopies (g : C(Y, Y)) {a : X → Y} (ha : Continuous a)
    (h : ∀ x, a (f x) = g (a x)) : Continuous (onCopies f g a) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun i ↦ (hu.1 i).preimage ha,
    fun i ↦ (hu.2.1 i).preimage ha, fun i x ↦ hu.2.2.1 i (a x), ?_⟩
  intro i x hx
  change v (i + 1) (a (f x)) ∈ U at hx
  rw [h] at hx
  exact hu.2.2.2 i (a x) hx

private def inclusion := onCopies f (susp f) base

private theorem open_inclusion : IsOpenEmbedding (inclusion f) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_onCopies f (susp f) openEmbedding.continuous (fun _ ↦ rfl)) ?_ ?_
  · rintro (⟨i, x⟩ | ⟨i, x⟩) (⟨j, y⟩ | ⟨j, y⟩) h <;> cases h <;> rfl
  intro U hu
  have hv (i : ℤ) : v i ⁻¹' (inclusion f '' U) = base '' (v i ⁻¹' U) := by
    ext x
    constructor
    · rintro ⟨(⟨j, y⟩ | ⟨j, y⟩), hy, h⟩ <;> cases h
      exact ⟨_, hy, rfl⟩
    rintro ⟨y, hy, rfl⟩
    exact ⟨v i y, hy, rfl⟩
  have he (i : ℤ) : e i ⁻¹' (inclusion f '' U) = base '' (e i ⁻¹' U) := by
    ext x
    constructor
    · rintro ⟨(⟨j, y⟩ | ⟨j, y⟩), hy, h⟩ <;> cases h
      exact ⟨_, hy, rfl⟩
    rintro ⟨y, hy, rfl⟩
    exact ⟨e i y, hy, rfl⟩
  refine ⟨fun i ↦ ?_, fun i ↦ ?_, ?_, ?_⟩
  · rw [hv]
    exact openEmbedding.isOpenMap _ (hu.1 i)
  · rw [he]
    exact openEmbedding.isOpenMap _ (hu.2.1 i)
  · rintro i x ⟨(⟨j, y⟩ | ⟨j, y⟩), hy, h⟩ <;> cases h
    exact ⟨e i y, hu.2.2.1 i y hy, rfl⟩
  · rintro i (x | b) hx
    · change base (f x) ∈ v (i + 1) ⁻¹' (inclusion f '' U) at hx
      rw [hv, openEmbedding.injective.mem_set_image] at hx
      exact ⟨e i x, hu.2.2.2 i x hx, rfl⟩
    · change pole b ∈ v (i + 1) ⁻¹' (inclusion f '' U) at hx
      rw [hv] at hx
      obtain ⟨_, _, h⟩ := hx
      cases h

private def allowed (b : Bool) : TwoPoleExtension X → Prop
  | base _ => True
  | pole c => c = b

private def patch (b : Bool) : Set (Zigzag (susp f)) := {z | match z with
  | v _ x | e _ x => allowed b x}

private theorem open_patch (b : Bool) : IsOpen (patch f b) := by
  refine ⟨fun _ ↦ ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩, fun _ _ h ↦ h, ?_⟩
  rintro i (x | c) h <;> exact h

private theorem cover : patch f false ∪ patch f true = univ := by
  apply eq_univ_of_forall
  rintro (⟨i, x | b⟩ | ⟨i, x | b⟩)
  · exact Or.inl trivial
  · cases b <;> simp [patch, allowed]
  · exact Or.inl trivial
  · cases b <;> simp [patch, allowed]

private theorem overlap : patch f false ∩ patch f true = range (inclusion f) := by
  apply Subset.antisymm
  · rintro (⟨i, x | b⟩ | ⟨i, x | b⟩) h
    · exact ⟨v i x, rfl⟩
    · exact Bool.false_ne_true ((show b = false from h.1).symm.trans h.2) |>.elim
    · exact ⟨e i x, rfl⟩
    · exact Bool.false_ne_true ((show b = false from h.1).symm.trans h.2) |>.elim
  rintro _ ⟨(⟨i, x⟩ | ⟨i, x⟩), rfl⟩ <;> exact ⟨trivial, trivial⟩

private theorem overlap_connected [PathConnectedSpace (Zigzag f)] :
    PathConnectedSpace (patch f false ∩ patch f true : Set _) := by
  rw [overlap]
  exact isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_range (open_inclusion f).continuous)

private theorem specializes_pole (b : Bool) {x : TwoPoleExtension X}
    (hx : allowed b x) : x ⤳ pole b := by
  cases x with
  | base y => exact specializes_iff_forall_open.mpr fun U hu hb ↦ hu.2 b hb y
  | pole c =>
    change c = b at hx
    rw [hx]

variable (hc : ContractibleSpace Spine)
include hc

private theorem contractible_patch (b : Bool) : ContractibleSpace (patch f b) := by
  let r : C(patch f b, Spine) :=
    ⟨fun x ↦ onCopies (susp f) (ContinuousMap.id Unit) (fun _ ↦ ()) x.val,
      (continuous_onCopies _ _ continuous_const (fun _ ↦ rfl)).comp continuous_subtypeVal⟩
  let s : C(Spine, patch f b) :=
    ⟨_, (continuous_onCopies (ContinuousMap.id Unit) (susp f) (a := fun _ ↦ pole b)
      continuous_const (fun _ ↦ rfl)).subtype_mk (by intro x; cases x <;> exact rfl)⟩
  have hr : r.comp s = ContinuousMap.id Spine := by
    ext z
    cases z <;> rfl
  have he : ContinuousMap.HomotopyEquiv (patch f b) Spine := by
    refine ⟨r, s, ?_, by rw [hr]⟩
    apply ContinuousMap.Homotopic.symm
    apply SpecializationContractions.homotopic_of_specializes
    rintro ⟨(⟨i, x⟩ | ⟨i, x⟩), hx⟩
    · exact (subtype_specializes_iff _ _).mpr
        ((specializes_pole b (x := x) hx).map (continuous_v (susp f) i))
    · exact (subtype_specializes_iff _ _).mpr
        ((specializes_pole b (x := x) hx).map (continuous_e (susp f) i))
  exact he.contractibleSpace_iff.mpr hc

/-- The zigzag of the suspended map is simply connected if the original
zigzag is path connected and the spine is contractible. -/
theorem simply_susp [PathConnectedSpace (Zigzag f)] :
    SimplyConnectedSpace (Zigzag (susp f)) := by
  have := overlap_connected f
  have := contractible_patch f hc false
  have := contractible_patch f hc true
  have : SimplyConnectedSpace (patch f false) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (patch f true) := SimplyConnectedSpace.ofContractible _
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_patch f false) (open_patch f true) (cover f)

/-- Path connectedness of the overlap gives vanishing first homology
over any commutative coefficient ring. -/
theorem first [PathConnectedSpace (Zigzag f)] (R : Type) [CommRing R] :
    Subsingleton (SingularHomology R (Zigzag (susp f)) 1) := by
  have := overlap_connected f
  have := contractible_patch f hc false
  have := contractible_patch f hc true
  exact mayerVietoris_trivial_H1_of_pathConnected_inter R
    (open_patch f false) (open_patch f true) (cover f)

/-- Suspending the map shifts the positive homology of the zigzag up by
one degree when the spine is contractible. -/
theorem shift (R : Type) [CommRing R] (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology R (Zigzag (susp f)) (n + 1) ≃ₗ[R]
      SingularHomology R (Zigzag f) n) := by
  have := contractible_patch f hc false
  have := contractible_patch f hc true
  let e := mayerVietorisIsoOfContractibleCover R (open_patch f false) (open_patch f true)
    (cover f) hn
  have he : Nonempty ((patch f false ∩ patch f true : Set _) ≃ₜ Zigzag f) := by
    rw [overlap]
    exact ⟨(open_inclusion f).isEmbedding.toHomeomorph.symm⟩
  exact ⟨e.trans (homotopyEquivSingularHomologyEquiv R he.some.toHomotopyEquiv n)⟩

end TopologyByExample.Zigzag
