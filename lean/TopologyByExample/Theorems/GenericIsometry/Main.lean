/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Actions
public import TopologyByExample.Theorems.GenericIsometry.Density
public import TopologyByExample.Theorems.GenericIsometry.Residual

/-!
# Extreme amenability of generic monothetic groups

The case of the integers in Theorem 6.3 of Melleray and Tsankov, *Generic representations
of abelian groups and extreme amenability*. We use simultaneous rotations of finitely
many orbit segments to give a direct proof of density for the colouring tests. As a
consequence the generic closed cyclic subgroup admits no nontrivial continuous
homomorphism to a compact Hausdorff group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

/-- Every jointly continuous action on a nonempty compact Hausdorff space has a fixed
point. -/
def ExtremelyAmenable (H : Type) [Group H] [TopologicalSpace H] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (a : H → X → X),
    CompactSpace X → T2Space X → Nonempty X →
      (Continuous (fun p : H × X ↦ a p.1 p.2) ∧ (∀ x, a 1 x = x) ∧
        (∀ g h x, a (g * h) x = a g (a h x))) → ∃ x, ∀ g : H, a g x = x

/-- Continuous homomorphisms to compact Hausdorff groups are trivial, by considering
the action by left translation. -/
theorem ExtremelyAmenable.map_eq_one (hG : ExtremelyAmenable G) {L : Type} [Group L]
    [TopologicalSpace L] [CompactSpace L] [T2Space L] [ContinuousMul L]
    (χ : G →* L) (hc : Continuous χ) (g : G) : χ g = 1 := by
  obtain ⟨x, hx⟩ := hG L (fun g x ↦ χ g * x) inferInstance inferInstance inferInstance
    ⟨(hc.comp continuous_fst).mul continuous_snd, fun x ↦ by rw [map_one, one_mul],
      fun g h x ↦ by rw [map_mul, mul_assoc]⟩
  exact mul_right_cancel ((hx g).trans (one_mul x).symm)

namespace Model

variable (P : Model U G) [IsTopologicalGroup G] [SeparableSpace U]

include P

/-- For a generic isometry, the closure of the cyclic subgroup it generates is extremely
amenable. -/
theorem generic_extremelyAmenable :
    IsMeagre {g : G | ∃ H : Subgroup G,
      (H : Set G) = closure {f : G | ∃ k : ℤ, f = g ^ k} ∧ ¬ ExtremelyAmenable H} := by
  apply (P.isMeagre_not_full P.dense_good).mono
  rintro g ⟨H, hH, hn⟩ (hg : P.Full g)
  apply hn
  rintro X _ a _ _ _ ⟨hc, ho, hm⟩
  exact hg.fixed hH X a hc ho hm

/-- For each compact Hausdorff target group, the isometries whose closed cyclic group
admits a nontrivial continuous homomorphism to the target form a meagre set. -/
theorem generic_trivial_hom (L : Type) [Group L] [TopologicalSpace L] [CompactSpace L]
    [T2Space L] [ContinuousMul L] :
    IsMeagre {g : G | ∃ H : Subgroup G,
      (H : Set G) = closure {f : G | ∃ k : ℤ, f = g ^ k} ∧
      ∃ χ : H →* L, Continuous χ ∧ ∃ h : H, χ h ≠ 1} := by
  apply P.generic_extremelyAmenable.mono
  rintro g ⟨H, hH, χ, hc, h, hn⟩
  exact ⟨H, hH, fun hgood ↦ hn (hgood.map_eq_one χ hc h)⟩

end Model

end TopologyByExample.GenericIsometry
