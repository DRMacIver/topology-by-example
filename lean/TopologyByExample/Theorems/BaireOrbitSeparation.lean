/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A Baire argument on an open orbit

If no disjoint neighbourhoods separate x and g(x), commutativity gives
the same obstruction at every point of their orbit. Every open set in
the square containing the diagonal then meets the graph of g densely
over that orbit. A Gδ diagonal and the Baire property give a fixed point
of g there, forcing g(x) = x.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenOrbitSeparation

variable {X : Type*} [TopologicalSpace X]

/-- A Baire space with open orbits, commuting homeomorphisms and a Gδ
diagonal is Hausdorff. -/
theorem hausdorff_of_baire_diagonal [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]
    [BaireSpace X] (hd : IsGδ (diagonal X)) : T2Space X := by
  obtain ⟨E, ho, he⟩ := hd.eq_iInter_nat
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  by_contra h
  have meet {A B : Set X} (ha : A ∈ 𝓝 x) (hb : B ∈ 𝓝 y) : ∃ z, z ∈ A ∧ z ∈ B :=
    Set.not_disjoint_iff.mp fun hdis ↦ h (Filter.disjoint_iff.mpr ⟨A, ha, B, hb, hdis⟩)
  have horb (a : X) := (OpenOrbitsSpace.out a).mem_nhds
    (show a ∈ {z : X | ∃ f : X ≃ₜ X, f a = z} from ⟨Homeomorph.refl X, rfl⟩)
  obtain ⟨_, ⟨e, rfl⟩, f, hf⟩ := meet (horb x) (horb y)
  let g := e.trans f.symm
  have hg : g x = y := by
    change f.symm (e x) = y
    rw [← hf, f.symm_apply_apply]
  have commute (t : X ≃ₜ X) : t y = g (t x) := by
    rw [← hg]
    exact congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out g t)
  let O := {z : X | ∃ t : X ≃ₜ X, t x = z}
  let D (n : ℕ) := (fun z ↦ (z, g z)) ⁻¹' E n ∪ (closure O)ᶜ
  have hop (n) : IsOpen (D n) :=
    ((ho n).preimage (continuous_id.prodMk g.continuous)).union isClosed_closure.isOpen_compl
  have hden (n) : Dense (D n) := by
    apply dense_iff_inter_open.mpr
    intro T hT hne
    by_cases hhit : (T ∩ O).Nonempty
    · obtain ⟨_, ht, t, rfl⟩ := hhit
      have hdiag : (t x, t x) ∈ E n :=
        mem_iInter.mp (show (t x, t x) ∈ ⋂ j, E j by rw [← he]; rfl) n
      obtain ⟨U, V, hU, hV, hu, hv, hbox⟩ := isOpen_prod_iff.mp (ho n) _ _ hdiag
      have hty : t y ∈ g '' (U ∩ T) := ⟨t x, ⟨hu, ht⟩, (commute t).symm⟩
      obtain ⟨w, hw, hw'⟩ := meet ((hV.preimage t.continuous).mem_nhds hv)
        (((g.isOpenMap _ (hU.inter hT)).preimage t.continuous).mem_nhds hty)
      obtain ⟨z, ⟨hz, hzt⟩, heq⟩ : t w ∈ g '' (U ∩ T) := hw'
      refine ⟨z, hzt, Or.inl (show (z, g z) ∈ E n from hbox ⟨hz, ?_⟩)⟩
      change g z ∈ V
      rw [heq]
      exact hw
    obtain ⟨a, ha⟩ := hne
    exact ⟨a, ha, Or.inr fun hc ↦ hhit (mem_closure_iff.mp hc T hT ha)⟩
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := (dense_iInter_of_isOpen hop hden).inter_open_nonempty O
    (OpenOrbitsSpace.out x) ⟨x, Homeomorph.refl X, rfl⟩
  have hfix : (t x, g (t x)) ∈ diagonal X := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ (mem_iInter.mp ht n).resolve_right
      (fun hc ↦ hc (subset_closure ⟨t, rfl⟩))
  exact hxy (t.injective ((show t x = g (t x) from hfix).trans (commute t).symm))

end TopologyByExample.OpenOrbitSeparation
