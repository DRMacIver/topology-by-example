/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Subpath

/-!
# The path-class covering

A neighbourhood of a path class contains its continuations along all
paths in some neighbourhood of its endpoint. Over a path-connected open
set whose paths are homotopic in the ambient space whenever they have
the same endpoints, extending paths in this way gives local sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Any two paths in this set with the same endpoints are homotopic in the ambient space. -/
def TrivialPaths (U : Set X) : Prop :=
  ∀ ⦃a b : X⦄ (p q : Path a b), (∀ t, p t ∈ U) → (∀ t, q t ∈ U) →
    Path.Homotopic.Quotient.mk p = .mk q

/-- Every point has a neighbourhood in which paths are determined up to ambient
homotopy by their endpoints. -/
def Semilocal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ y : X, ∃ U ∈ 𝓝 y, TrivialPaths U

/-- A path class from a fixed base point, with variable endpoint. -/
structure PathCover (x : X) where
  /-- Endpoint of the path. -/
  proj : X
  /-- Path up to homotopy relative to the endpoints. -/
  route : Path.Homotopic.Quotient x proj

namespace PathCover

variable {x : X}

/-- Continue a path class along a path. -/
def follow (e : PathCover x) {z : X} (p : Path e.proj z) : PathCover x :=
  ⟨z, e.route.trans (.mk p)⟩

instance : TopologicalSpace (PathCover x) where
  IsOpen S := ∀ e ∈ S, ∃ V ∈ 𝓝 e.proj,
    ∀ ⦃z : X⦄ (p : Path e.proj z), (∀ t, p t ∈ V) → e.follow p ∈ S
  isOpen_univ e _ := ⟨univ, univ_mem, fun _ _ _ ↦ trivial⟩
  isOpen_inter S T hS hT e he := by
    obtain ⟨V, hV, f⟩ := hS e he.1
    obtain ⟨W, hW, g⟩ := hT e he.2
    exact ⟨V ∩ W, inter_mem hV hW, fun _ p h ↦
      ⟨f p (fun t ↦ (h t).1), g p (fun t ↦ (h t).2)⟩⟩
  isOpen_sUnion S hS e he := by
    obtain ⟨T, hT, heT⟩ := he
    obtain ⟨V, hV, f⟩ := hS T hT e heT
    exact ⟨V, hV, fun _ p h ↦ mem_sUnion_of_mem (f p h) hT⟩

/-- The endpoint varies continuously in the path-class covering. -/
theorem continuous_proj : Continuous (proj (x := x)) := by
  refine continuous_def.mpr fun S hS e he ↦ ⟨S, hS.mem_nhds he, ?_⟩
  intro z p h
  exact (show JoinedIn S e.proj z from ⟨p, h⟩).target_mem

private structure Label (x y : X) where
  val : Path.Homotopic.Quotient x y

private instance (y : X) : TopologicalSpace (Label x y) := ⊥
private instance (y : X) : DiscreteTopology (Label x y) := ⟨rfl⟩

section Chart

variable {U : Set X} {y : X} (r : ∀ z : U, JoinedIn U y z.val)

private def sectionAt (a : Label x y) (z : U) : PathCover x :=
  ⟨z.val, a.val.trans (.mk (r z).somePath)⟩

private def sheet (e : (proj (x := x)) ⁻¹' U) : Label x y :=
  ⟨e.val.route.trans
    (Path.Homotopic.Quotient.mk (r ⟨e.val.proj, e.property⟩).somePath).symm⟩

private theorem sectionAt_sheet (e : (proj (x := x)) ⁻¹' U) :
    sectionAt r (sheet r e) ⟨e.val.proj, e.property⟩ = e.val := by
  simp [sectionAt, sheet]

private theorem sheet_sectionAt (a : Label x y) (z : U) :
    sheet r ⟨sectionAt r a z, z.property⟩ = a := by
  simp [sectionAt, sheet]

private theorem sectionAt_follow (hT : TrivialPaths U) (a : Label x y) (z w : U)
    (p : Path z.val w.val) (hp : ∀ t, p t ∈ U) :
    (sectionAt r a z).follow p = sectionAt r a w := by
  have hr : ∀ t, ((r z).somePath.trans p) t ∈ U := by
    have h := (show range ((r z).somePath.trans p) ⊆ U by
      rw [Path.trans_range]
      exact union_subset (range_subset_iff.mpr (r z).somePath_mem) (range_subset_iff.mpr hp))
    exact fun t ↦ h (mem_range_self t)
  simp only [sectionAt, follow, Path.Homotopic.Quotient.trans_assoc,
    ← Path.Homotopic.Quotient.mk_trans, hT _ _ hr (r w).somePath_mem]

private theorem continuous_sheet (hU : IsOpen U) (hT : TrivialPaths U) :
    Continuous (sheet (x := x) r) := by
  refine continuous_def.mpr fun S _ ↦ ?_
  let T : Set (PathCover x) := {e | ∃ h : e.proj ∈ U, sheet r ⟨e, h⟩ ∈ S}
  have ht : IsOpen T := by
    rintro e ⟨he, hs⟩
    refine ⟨U, hU.mem_nhds he, ?_⟩
    intro z p hp
    have hz := (show JoinedIn U e.proj z from ⟨p, hp⟩).target_mem
    refine ⟨hz, ?_⟩
    have hfollow : e.follow p = sectionAt r (sheet r ⟨e, he⟩) ⟨z, hz⟩ := by
      have h := sectionAt_follow r hT (sheet r ⟨e, he⟩) ⟨e.proj, he⟩ ⟨z, hz⟩ p hp
      exact (congrArg (fun q : Path.Homotopic.Quotient x e.proj ↦
        (⟨z, q.trans (.mk p)⟩ : PathCover x))
        (show e.route = (sectionAt r (sheet r ⟨e, he⟩) ⟨e.proj, he⟩).route by
          simp [sectionAt, sheet])).trans h
    rw [show (⟨e.follow p, hz⟩ : (proj (x := x)) ⁻¹' U) =
        ⟨sectionAt r (sheet r ⟨e, he⟩) ⟨z, hz⟩, hz⟩ from Subtype.ext hfollow,
      sheet_sectionAt]
    exact hs
  have hpre : sheet (x := x) r ⁻¹' S =
      (Subtype.val : ((proj (x := x)) ⁻¹' U) → PathCover x) ⁻¹' T := by
    ext e
    exact ⟨fun h ↦ ⟨e.property, h⟩, fun ⟨_, h⟩ ↦ h⟩
  rw [hpre]
  exact ht.preimage continuous_subtypeVal

private theorem continuous_sectionAt [LocallyPathConnectedSpace X]
    (hU : IsOpen U) (hT : TrivialPaths U) (a : Label x y) :
    Continuous (sectionAt r a) := by
  refine continuous_def.mpr fun S hS ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨V, hV, he⟩ := hS (sectionAt r a z) hz
  have h := pathComponentIn_mem_nhds (inter_mem (hU.mem_nhds z.property) hV)
  filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds h] with w hw
  obtain ⟨p, hp⟩ : JoinedIn (U ∩ V) z.val w.val := hw
  rw [mem_preimage, ← sectionAt_follow r hT a z w p (fun t ↦ (hp t).1)]
  exact he p (fun t ↦ (hp t).2)

end Chart

/-- The local sheets trivialize the path-class space over the base. -/
theorem covering [LocallyPathConnectedSpace X] (h : Semilocal X) (x : X) :
    IsCoveringMap (proj (x := x)) := by
  intro y
  obtain ⟨V, hV, hT⟩ := h y
  obtain ⟨U, ⟨hU, hy, hc⟩, huv⟩ := (isOpen_isPathConnected_basis y).mem_iff.mp hV
  let r : ∀ z : U, JoinedIn U y z.val := fun z ↦ hc.joinedIn _ hy _ z.property
  have ht : TrivialPaths U :=
    fun _ _ p q hp hq ↦ hT p q (fun t ↦ huv (hp t)) (fun t ↦ huv (hq t))
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage
    (show IsEvenlyCovered (proj (x := x)) y (Label x y) from ?_)
  refine ⟨inferInstance, U, hy, hU, hU.preimage continuous_proj, ?_⟩
  refine ⟨{ toFun := fun e ↦ (⟨e.val.proj, e.property⟩, sheet r e)
            invFun := fun z ↦ ⟨sectionAt r z.2 z.1, z.1.property⟩
            left_inv := fun e ↦ Subtype.ext (sectionAt_sheet r e)
            right_inv := fun z ↦ Prod.ext rfl (sheet_sectionAt r z.2 z.1)
            continuous_toFun := ((continuous_proj.comp continuous_subtypeVal).subtype_mk _).prodMk
              (continuous_sheet r hU ht)
            continuous_invFun := continuous_prod_of_discrete_right.mpr fun a ↦
              (continuous_sectionAt r hU ht a).subtype_mk _ }, fun e ↦ rfl⟩

end PathCover
end TopologyByExample.AsphericalCW
