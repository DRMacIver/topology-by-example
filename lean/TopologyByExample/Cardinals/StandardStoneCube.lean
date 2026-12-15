/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Cardinals.Subspaces
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Quotients of a Stone–Čech compactification and Cantor cube lower bounds

A dense map into a compact Hausdorff space extends to a surjection.
In the Cantor cube, finite supports witness the lower bound for tightness
and singleton supports give a discrete subspace of full weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Spread does not increase under a continuous surjection. -/
theorem spread_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : spread Y ≤ spread X := by
  choose g hg using hs
  have hinj : Function.Injective g := Function.RightInverse.injective hg
  rw [spread_le_iff (aleph0_le_spread X)]
  intro D hd
  rw [← mk_image_eq (s := D) hinj]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  refine ⟨f ⁻¹' U, ho.preimage hf, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨?_, mem_image_of_mem _ hx⟩)⟩
  · rintro _ ⟨hy, y, hyD, rfl⟩
    apply congrArg g
    apply mem_singleton_iff.mp
    rw [← hu]
    exact ⟨by simpa [hg] using hy, hyD⟩
  · have h : x ∈ U ∩ D := hu.symm ▸ mem_singleton x
    simpa [hg] using h.1

/-- Tightness does not increase under a closed continuous surjection. -/
theorem tightness_le_of_closed_surjection {f : X → Y} (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Function.Surjective f) : tightness Y ≤ tightness X := by
  rw [tightness_le_iff (aleph0_le_tightness X)]
  intro A y hy
  have hsub : closure A ⊆ f '' closure (f ⁻¹' A) := by
    refine closure_minimal ?_ (hc _ isClosed_closure)
    intro a ha
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨x, subset_closure ha, rfl⟩
  obtain ⟨x, hx, rfl⟩ := hsub hy
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := X) (aleph0_le_tightness X)).mp le_rfl _ _ hx
  exact ⟨f '' B, image_subset_iff.mpr hB, mk_image_le.trans hb,
    image_closure_subset_closure_image hf (mem_image_of_mem _ hxB)⟩

omit [TopologicalSpace X] in
/-- The Stone–Čech compactification maps onto every nonempty compact Hausdorff
space with a dense set of size at most that of the discrete space. -/
theorem exists_surjection_ultrafilter [Nonempty Y] [CompactSpace Y] [T2Space Y]
    (h : density Y ≤ #X) :
    ∃ f : Ultrafilter X → Y, Continuous f ∧ Function.Surjective f := by
  obtain ⟨D, hd, hb⟩ := exists_dense_mk_le_density Y
  have : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr (hb.trans h))
  let g := Subtype.val ∘ Function.invFun e
  refine ⟨Ultrafilter.extend g, continuous_ultrafilter_extend _, fun y ↦ ?_⟩
  change y ∈ range (Ultrafilter.extend g)
  refine closure_minimal ?_ (isCompact_range (continuous_ultrafilter_extend g)).isClosed (hd y)
  intro d hdD
  obtain ⟨x, hx⟩ := Function.invFun_surjective e.injective (⟨d, hdD⟩ : D)
  refine ⟨pure x, (congrFun (ultrafilter_extend_extends g) x).trans ?_⟩
  exact congrArg Subtype.val hx

/-- All the unit vectors in a Cantor cube form a discrete subspace. -/
theorem le_spread_cube (I : Type u) : #I ≤ spread (I → Bool) := by
  classical
  let g : I → I → Bool := fun i j ↦ decide (i = j)
  have hg : Function.Injective g := by
    intro i j h
    simpa [g] using (congrFun h j)
  rw [← mk_range_eq _ hg]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨i, rfl⟩
  refine ⟨{x | x i = true},
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : I ↦ Bool) i),
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨by simp [g], mem_range_self i⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact congrArg g (by simpa [g] using h)

/-- Approximating the all-ones point requires enough finite supports to
cover the index set. -/
theorem le_tightness_cube (I : Type u) : #I ≤ tightness (I → Bool) := by
  classical
  let A : Set (I → Bool) := {x | {i | x i = true}.Finite}
  have hx : (fun _ ↦ true) ∈ closure A := by
    rw [mem_closure_iff]
    intro U ho hm
    obtain ⟨F, t, ht, hs⟩ := isOpen_pi_iff.mp ho _ hm
    refine ⟨fun i ↦ decide (i ∈ F), hs fun i hi ↦ ?_, F.finite_toSet.subset ?_⟩
    · rw [show decide (i ∈ F) = true from decide_eq_true hi]
      exact (ht i hi).2
    · intro i hi
      simpa using hi
  have hk := aleph0_le_tightness (I → Bool)
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := I → Bool) hk).mp le_rfl _ _ hx
  have hcov : Set.univ ⊆ ⋃ b : B, {i | b.val i = true} := by
    intro i _
    obtain ⟨b, ht, hm⟩ := mem_closure_iff.mp hxB _
      ((isOpen_discrete ({true} : Set Bool)).preimage
        (continuous_apply (A := fun _ : I ↦ Bool) i)) rfl
    exact mem_iUnion.mpr ⟨⟨b, hm⟩, ht⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans ((mul_le_mul' hb
    (ciSup_le' fun b ↦ (le_aleph0_iff_set_countable.mpr
      (Set.Finite.countable (hB b.property))).trans hk)).trans_eq (mul_eq_self hk)))

assert_standard_axioms le_tightness_cube
assert_standard_axioms le_spread_cube
assert_standard_axioms exists_surjection_ultrafilter
assert_standard_axioms tightness_le_of_closed_surjection
assert_standard_axioms spread_le_of_continuous_surjective

end TopologyByExample.Cardinals.Standard
