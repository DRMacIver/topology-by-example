/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Separating points by translating inside an open orbit

Suppose a regular open set contains x but omits g(x). Somewhere on
the open orbit of x this set contains a point whose image under g is
outside its closure. Translate that pair back to x and g(x).
Commutativity ensures that the translation carries both points correctly.

The regular open test is related to the counting arguments of David R.
MacIver and Deklan Webster in OrbitRestrictions and SemiHausdorffOrbits.
This argument needs no restrictions on density, π-character or orbit count.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenOrbitSeparation

universe u

variable {X : Type u} [TopologicalSpace X] [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- Two points without disjoint neighbourhoods agree on regular open sets. -/
theorem mem_of_not_disjoint {x y : X} (h : ¬Disjoint (𝓝 x) (𝓝 y))
    {V : Set X} (hv : IsRegularOpen V) (hx : x ∈ V) : y ∈ V := by
  have meet {A B : Set X} (ha : A ∈ 𝓝 x) (hb : B ∈ 𝓝 y) : ∃ z, z ∈ A ∧ z ∈ B :=
    Set.not_disjoint_iff.mp fun hd ↦ h (Filter.disjoint_iff.mpr ⟨A, ha, B, hb, hd⟩)
  have horb (a : X) := (OpenOrbitsSpace.out a).mem_nhds
    (show a ∈ {z : X | ∃ f : X ≃ₜ X, f a = z} from ⟨Homeomorph.refl X, rfl⟩)
  obtain ⟨_, ⟨e, rfl⟩, f, hf⟩ := meet (horb x) (horb y)
  let g := e.trans f.symm
  have hg : g x = y := by
    change f.symm (e x) = y
    rw [← hf, f.symm_apply_apply]
  let O := {z : X | ∃ t : X ≃ₜ X, t x = z}
  have hsub : g '' (O ∩ V) ⊆ closure V := by
    rintro _ ⟨_, ⟨⟨t, rfl⟩, ht⟩, rfl⟩
    apply mem_closure_iff.mpr
    intro W hw hwg
    have hty : t y ∈ W := by
      rw [← hg]
      have heq : t (g x) = g (t x) :=
        congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out g t)
      rwa [heq]
    obtain ⟨z, hz, hz'⟩ := meet ((hv.isOpen.preimage t.continuous).mem_nhds ht)
      ((hw.preimage t.continuous).mem_nhds hty)
    exact ⟨t z, hz', hz⟩
  rw [← isRegularOpen_iff.mp hv]
  exact interior_maximal hsub (g.isOpenMap _ ((OpenOrbitsSpace.out x).inter hv.isOpen))
    ⟨x, ⟨⟨Homeomorph.refl X, rfl⟩, hx⟩, hg⟩

/-- A semi-Hausdorff space with open orbits and abelian homeomorphism group is Hausdorff. -/
theorem hausdorff [SemiHausdorffSpace X] : T2Space X := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  obtain ⟨V, hv, hx, hy⟩ := SemiHausdorffSpace.out hxy
  by_contra h
  exact hy (mem_of_not_disjoint h hv hx)

/-- A semiregular space with open orbits and abelian homeomorphism group is preregular. -/
theorem preregular [SemiregularSpace X] : R1Space X := by
  apply r1Space_iff_inseparable_or_disjoint_nhds.mpr
  intro x y
  refine or_iff_not_imp_right.mpr fun h ↦ ?_
  refine SemiregularSpace.isTopologicalBasis.inseparable_iff.mpr fun V hv ↦ ?_
  exact ⟨mem_of_not_disjoint h hv, mem_of_not_disjoint (fun hd ↦ h hd.symm) hv⟩

end TopologyByExample.OpenOrbitSeparation
