/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.Haar
import TopologyByExample.Theorems.CompactGroup.Section

/-!
# Splitting off a circle from the topology of a compact group

A circle projection with a section gives a character with a section. Its
kernel is a retract of the group and a complementary topological factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.CompactGroup

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

private theorem prod_of_section {χ : G →* Circle} (hc : Continuous χ)
    (s : C(Circle, G)) (h₁ : s 1 = 1) (hs : ∀ z, χ (s z) = z) :
    ∃ E : G ≃ₜ Circle × χ.ker, (∀ g, (E g).1 = χ g) ∧ ∀ k : χ.ker, E k.val = (1, k) := by
  let r : G → χ.ker := fun g ↦ ⟨g / s (χ g), by
    rw [MonoidHom.mem_ker, map_div, hs, div_self']⟩
  have hr : Continuous r := (continuous_id.div' (s.continuous.comp hc)).subtype_mk _
  let E : G ≃ₜ Circle × χ.ker :=
    { toFun := fun g ↦ (χ g, r g)
      invFun := fun p ↦ p.2.val * s p.1
      left_inv := fun g ↦ div_mul_cancel _ _
      right_inv := by
        rintro ⟨z, k⟩
        have h : χ (k.val * s z) = z := by
          rw [map_mul, MonoidHom.mem_ker.mp k.property, hs, one_mul]
        refine Prod.ext h (Subtype.ext ?_)
        change k.val * s z / s (χ (k.val * s z)) = k.val
        rw [h, mul_div_cancel_right]
      continuous_toFun := hc.prodMk hr
      continuous_invFun := by fun_prop }
  refine ⟨E, fun _ ↦ rfl, fun k ↦ Prod.ext (MonoidHom.mem_ker.mp k.property) (Subtype.ext ?_)⟩
  change k.val / s (χ k.val) = k.val
  rw [MonoidHom.mem_ker.mp k.property, h₁, div_one]

/-- If a compact connected group has the topology of a circle product, then
the second factor may be replaced by a character kernel. The first factor
changes by a translation and an exponential with a continuous logarithm. -/
public theorem circle_split_of_prod [T2Space G] [CompactSpace G] [ConnectedSpace G]
    {X : Type} [TopologicalSpace X] (e : G ≃ₜ Circle × X) :
    ∃ (χ : G →* Circle) (b : C(G, ℝ)) (E : G ≃ₜ Circle × χ.ker),
      (∀ g, χ g = (e g).1 / (e 1).1 * Circle.exp (b g)) ∧
      (∀ g, (E g).1 = χ g) ∧ ∀ k : χ.ker, E k.val = (1, k) := by
  let f : C(G, Circle) := ⟨fun g ↦ (e g).1 / (e 1).1,
    e.continuous.fst.div' continuous_const⟩
  let σ : C(Circle, G) := ⟨fun z ↦ e.symm (z * (e 1).1, (e 1).2), by fun_prop⟩
  have hf : f 1 = 1 := div_self' _
  have hσ : σ 1 = 1 := by simp [σ]
  have hs (z) : f (σ z) = z := by simp [f, σ]
  obtain ⟨χ, b, hc, hb, h⟩ := exists_circle_character f hf
  obtain ⟨s, h₁, hs⟩ := section_of_exp_correction hc σ hσ b hb (fun z ↦ by rw [h, hs])
  obtain ⟨E, hE⟩ := prod_of_section hc s h₁ hs
  exact ⟨χ, b, E, h, hE⟩

end TopologyByExample.CompactGroup
