/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
public import TopologyByExample.Theorems.ArtinianStem


/-!
# Controlling isolated and closed points of a product

A point with the same first coordinate can distinguish an endpoint
in a product. For the second coordinate we use a point strictly
above the generic point and below all closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

private theorem sections (x : X × Y) :
    (IsOpen ({x} : Set (X × Y)) → IsOpen ({x.1} : Set X) ∧ IsOpen ({x.2} : Set Y)) ∧
    (IsClosed ({x} : Set (X × Y)) → IsClosed ({x.1} : Set X) ∧ IsClosed ({x.2} : Set Y)) := by
  obtain ⟨x, y⟩ := x
  have h₁ : Continuous (fun a : X ↦ (a, y)) := continuous_id.prodMk continuous_const
  have h₂ : Continuous (fun b : Y ↦ (x, b)) := continuous_const.prodMk continuous_id
  have he : (fun a : X ↦ (a, y)) ⁻¹' {(x, y)} = {x} := by ext; simp
  have hf : (fun b : Y ↦ (x, b)) ⁻¹' {(x, y)} = {y} := by ext; simp
  exact ⟨fun h ↦ ⟨he ▸ h.preimage h₁, hf ▸ h.preimage h₂⟩,
    fun h ↦ ⟨he ▸ h.preimage h₁, hf ▸ h.preimage h₂⟩⟩

private theorem middle_prod (x : X) {z : Y} (h : Middle z) : Middle (x, z) :=
  ⟨fun ho ↦ h.1 ((sections _).1 ho).2, fun hc ↦ h.2 ((sections _).2 hc).2⟩

/-- Isolated points in the product are controlled when the second
factor has a generic point and a middle point. -/
theorem controlled_isolated_prod [HasGenericPoint Y] [Infinite Y] [ArtinianSpace Y] :
    Controlled {x : X × Y | IsOpen ({x} : Set (X × Y))} := by
  obtain ⟨z, _, ho, hc, -⟩ := two_middle (X := Y)
  obtain ⟨g, hg⟩ := HasGenericPoint.out (X := Y)
  have he (x : X × Y) (h : IsOpen ({x} : Set (X × Y))) : x.2 = g :=
    (show g = x.2 from (hg _).mem_open ((sections x).1 h).2 (mem_singleton _)).symm
  intro x hx
  refine ⟨(x.1, z), middle_prod _ ⟨ho, hc⟩, fun f hf ↦ ?_⟩
  have hxz : x ⤳ (x.1, z) := specializes_prod.mpr ⟨specializes_rfl, (he x hx).symm ▸ hg _⟩
  have hh := hxz.map f.continuous
  rw [hf] at hh
  exact Prod.ext ((specializes_prod.mp hh).1.mem_open ((sections x).1 hx).1 (mem_singleton _))
    ((he _ ((endpoint_image f x).1.mpr hx)).trans (he x hx).symm)

/-- A middle point below all closed points in a collectionwise
Hausdorff second factor controls closed points of the product. -/
theorem controlled_closed_prod [ArtinianSpace Y] [T0Space Y]
    [CollectionwiseHausdorffSpace Y] {z : Y} (hm : Middle z)
    (hl : ∀ y : Y, IsClosed ({y} : Set Y) → z ⤳ y) :
    Controlled {x : X × Y | IsClosed ({x} : Set (X × Y))} := by
  have h : IndiscreteFibres (fun _ ↦ 1) (id : Y → Y) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  have hc := h.collectionwiseHausdorff_iff.mp inferInstance
  intro x hx
  refine ⟨(x.1, z), middle_prod _ hm, fun f hf ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := (sections x).2 hx
  have hxz : (x.1, z) ⤳ x := specializes_prod.mpr ⟨specializes_rfl, hl _ h₂⟩
  have hh := hxz.map f.continuous
  rw [hf] at hh
  have h' := ((sections _).2 ((endpoint_image f x).2.mpr hx)).2
  exact Prod.ext ((specializes_prod.mp hh).1.mem_closed h₁ (mem_singleton _))
    (hc z _ _ (specializes_prod.mp hh).2 (hl _ h₂) h' rfl h₂ rfl)

/-- The second point of an initial chain of length at least three
lies below all closed points and is itself neither isolated nor closed. -/
theorem middle_initial {k : ℕ} (hk : 0 < k) (hi : InitialChain Y k) :
    ∃ z : Y, Middle z ∧ ∀ y : Y, IsClosed ({y} : Set Y) → z ⤳ y := by
  obtain ⟨f, hf, hall⟩ := hi
  let a : Fin (k + 2) := ⟨0, by omega⟩
  let b : Fin (k + 2) := ⟨1, by omega⟩
  let c : Fin (k + 2) := ⟨2, by omega⟩
  have hab : a < b := by change 0 < 1; exact Nat.zero_lt_one
  have hbc : b < c := by change 1 < 2; exact Nat.one_lt_two
  refine ⟨f b, ⟨?_, ?_⟩, ?_⟩
  · intro h
    have he : f a = f b := ((hf _ _).mpr hab.le).mem_open h (mem_singleton _)
    exact hab.not_ge ((hf _ _).mp (he ▸ specializes_rfl))
  · intro h
    have he : f c = f b := ((hf _ _).mpr hbc.le).mem_closed h (mem_singleton _)
    exact hbc.not_ge ((hf _ _).mp (he ▸ specializes_rfl))
  intro y hy
  rcases hall y with ⟨i, rfl⟩ | h
  · rcases le_total b i with h | h
    · exact (hf _ _).mpr h
    have he : f b = f i := ((hf _ _).mpr h).mem_closed hy (mem_singleton _)
    rw [he]
  exact h _

/-- For an infinite ultraconnected Artinian second factor every
middle point lies below every closed point. -/
theorem controlled_closed_ultra [ArtinianSpace Y] [T0Space Y] [Infinite Y]
    [CollectionwiseHausdorffSpace Y] [UltraconnectedSpace Y] :
    Controlled {x : X × Y | IsClosed ({x} : Set (X × Y))} := by
  obtain ⟨z, _, ho, hc, -⟩ := two_middle (X := Y)
  apply controlled_closed_prod (z := z) ⟨ho, hc⟩
  intro y hy
  obtain ⟨t, hzt, hyt⟩ := UltraconnectedSpace.exists_specializes z y
  have he : t = y := hyt.mem_closed hy (mem_singleton _)
  exact he ▸ hzt

/-- For a long enough initial chain its second member suffices. -/
theorem controlled_closed_initial [ArtinianSpace Y] [T0Space Y]
    [CollectionwiseHausdorffSpace Y] {k : ℕ} (hk : 0 < k) (hi : InitialChain Y k) :
    Controlled {x : X × Y | IsClosed ({x} : Set (X × Y))} := by
  obtain ⟨_, hm, hl⟩ := middle_initial hk hi
  exact controlled_closed_prod hm hl

/-- The only possible isolated point is generic and is fixed by
every homeomorphism. -/
theorem controlled_generic [HasGenericPoint X] [Infinite X] [ArtinianSpace X] :
    Controlled {x : X | IsOpen ({x} : Set X)} := by
  obtain ⟨z, _, ho, hc, -⟩ := two_middle (X := X)
  obtain ⟨g, hg⟩ := HasGenericPoint.out (X := X)
  have he (x : X) (h : IsOpen ({x} : Set X)) : g = x :=
    (hg x).mem_open h (mem_singleton _)
  intro x hx
  exact ⟨z, ⟨ho, hc⟩, fun f _ ↦
    (he _ ((endpoint_image f x).1.mpr hx)).symm.trans (he x hx)⟩

/-- The only possible closed point is focal and is fixed by every
homeomorphism. -/
theorem controlled_focal [HasFocalPoint X] [Infinite X] [ArtinianSpace X] :
    Controlled {x : X | IsClosed ({x} : Set X)} := by
  obtain ⟨z, _, ho, hc, -⟩ := two_middle (X := X)
  obtain ⟨g, hg⟩ := HasFocalPoint.out (X := X)
  have he (x : X) (h : IsClosed ({x} : Set X)) : g = x :=
    (hg x).mem_closed h (mem_singleton _)
  intro x hx
  exact ⟨z, ⟨ho, hc⟩, fun f _ ↦
    (he _ ((endpoint_image f x).2.mpr hx)).symm.trans (he x hx)⟩

end TopologyByExample.MarkedFibres.InfiniteBase
