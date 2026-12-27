/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import Mathlib.Topology.Homotopy.LocallyContractible

/-!
# Countability of images in singular homology

An open cover by two sets with countable images in the homology of the ambient
space gives a countable image for their union, provided the preceding homology of the
intersection is countable. Using images allows neighbourhoods to contract in a larger
space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function CategoryTheory

namespace TopologyByExample

/-- Local contractibility in the sense of neighbourhood contractions passes to
an open subspace. -/
theorem locallyContractibleSpace_of_isOpen {X : Type*} [TopologicalSpace X]
    (h : LocallyContractibleSpace X) {U : Set X} (ho : IsOpen U) : LocallyContractibleSpace U := by
  intro x V hv
  have hw : Subtype.val '' V ∈ 𝓝 x.val := by
    rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq]
    exact Filter.image_mem_map hv
  obtain ⟨W, hs, hx, hh⟩ := h x.val _ hw
  let T : Set U := Subtype.val ⁻¹' W
  have ht : T ⊆ V := by
    intro y hy
    obtain ⟨z, hz, he⟩ := hs hy
    exact (Subtype.val_injective he : z = y) ▸ hz
  refine ⟨T, ht, continuous_subtypeVal.continuousAt.preimage_mem_nhds hx, ?_⟩
  let i : C(T, W) := ⟨fun y ↦ ⟨y.val.val, y.property⟩, by fun_prop⟩
  let e := IsEmbedding.subtypeVal.homeomorphImage V
  have he : e.symm.toContinuousMap.comp ((ContinuousMap.inclusion hs).comp i) =
      ContinuousMap.inclusion ht := ContinuousMap.ext fun y ↦
        e.symm_apply_apply (ContinuousMap.inclusion ht y)
  rw [← he]
  exact (hh.comp_left i).comp_right _

namespace CountableHomology

/-- Countably many values on the kernel and a countable quotient suffice. -/
theorem countable_range_of_exact {D G H K : Type*} [AddCommGroup G] [AddCommGroup H]
    [AddCommGroup K] [Countable H] (f : D → G) (g : G →+ H) (q : G →+ K)
    (he : Function.Exact f g) (hq : (range (q ∘ f)).Countable) : (range q).Countable := by
  choose s hs using (fun y : range g ↦ y.property)
  refine (countable_iUnion fun y : range g ↦ hq.image (fun z ↦ z + q (s y))).mono ?_
  rintro _ ⟨x, rfl⟩
  let y : range g := ⟨g x, mem_range_self _⟩
  have hz : g (x - s y) = 0 := by rw [map_sub, hs]; exact sub_self _
  obtain ⟨a, ha⟩ := (he _).mp hz
  exact mem_iUnion.mpr ⟨y, (q ∘ f) a, mem_range_self _, by
    simp only [comp_apply, ha, map_sub, sub_add_cancel]⟩

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- An image in the homology of the ambient space. -/
def ImageCountable (n : ℕ) (U : Set X) : Prop :=
  (range (singularHomologyMap R (mvInclUToX U) n)).Countable

/-- A map into a set with countable image has countable image itself. -/
theorem ImageCountable.map {n : ℕ} {U : Set X} (h : ImageCountable R n U)
    (f : C(Y, X)) (hf : ∀ y, f y ∈ U) : (range (singularHomologyMap R f n)).Countable := by
  let g : C(Y, U) := ⟨fun y ↦ ⟨f y, hf y⟩, f.continuous.subtype_mk _⟩
  apply Set.Countable.mono _ h
  rintro _ ⟨a, rfl⟩
  refine ⟨singularHomologyMap R g n a, ?_⟩
  change (singularHomologyMap R g n ≫ singularHomologyMap R (mvInclUToX U) n) a = _
  rw [← singularHomologyMap_comp]
  rfl

/-- Mayer–Vietoris for countability of the image of a map. -/
theorem countable_of_cover (n : ℕ) {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (huv : U ∪ V = univ) (p : C(X, Y))
    (ha : (range (singularHomologyMap R (p.comp (mvInclUToX U)) n)).Countable)
    (hb : (range (singularHomologyMap R (p.comp (mvInclVToX V)) n)).Countable)
    (hi : ∀ m, m + 1 = n → Countable (SingularHomology R (U ∩ V : Set X) m)) :
    (range (singularHomologyMap R p n)).Countable := by
  have h : (range ((singularHomologyMap R p n) ∘ (mayerVietorisOut R U V n))).Countable := by
    refine ((ha.prod hb).image (fun x ↦ x.1 + x.2)).mono ?_
    rintro _ ⟨⟨x, y⟩, rfl⟩
    refine ⟨(_, _), ⟨mem_range_self x, mem_range_self y⟩, ?_⟩
    simp only [comp_apply, mayerVietorisOut_apply, map_add, singularHomologyMap_comp]
    rfl
  cases n with
  | zero =>
    refine h.mono ?_
    rintro _ ⟨a, rfl⟩
    obtain ⟨z, rfl⟩ := mayerVietoris_surjective_zero R hu hv huv a
    exact ⟨z, rfl⟩
  | succ n =>
    have := hi n rfl
    exact countable_range_of_exact _ (mayerVietorisBoundary R hu hv huv n).toAddMonoidHom
      (singularHomologyMap R p (n + 1)).hom.toAddMonoidHom
      (mayerVietoris_exact_right R hu hv huv n) h

/-- Nullhomotopic inclusions give countable images also in degree zero. -/
theorem imageCountable_of_nullhomotopic [Countable R] (n : ℕ) {U : Set X}
    (h : (mvInclUToX U).Nullhomotopic) : ImageCountable R n U := by
  obtain ⟨x, hx⟩ := h
  let p := ContinuousMap.const PUnit.{u+1} x
  let q := ContinuousMap.const U (PUnit.unit : PUnit.{u+1})
  have : Countable (SingularHomology R PUnit.{u+1} n) := by
    cases n with
    | zero => exact (pathConnectedSingularHomologyZeroEquiv R).injective.countable
    | succ n =>
      have := contractible_singularHomology_subsingleton R (X := PUnit.{u+1})
        (show 1 ≤ n + 1 by omega)
      infer_instance
  unfold ImageCountable
  rw [singularHomologyMap_congr_homotopic R hx, show ContinuousMap.const U x = p.comp q from rfl,
    singularHomologyMap_comp]
  apply (countable_range (singularHomologyMap R p n)).mono
  rintro _ ⟨a, ha⟩
  exact ⟨singularHomologyMap R q n a, ha⟩

end CountableHomology

end TopologyByExample
