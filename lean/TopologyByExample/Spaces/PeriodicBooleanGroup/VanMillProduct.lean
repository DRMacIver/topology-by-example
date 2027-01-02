/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Spaces.PeriodicBooleanGroup.Group

/-!
# Products of van Mill's group and a totally separated space

Multiply van Mill's connected Boolean group, whose homeomorphisms are translations, by a totally
separated space with periodic homeomorphisms. A homeomorphism of the product permutes the connected
fibres by a homeomorphism of the second factor and acts on each fibre as a translation, so it is
periodic. It cannot move two points of one fibre to two different fibres.

The connected factor is due to J. van Mill, *A topological group having no homeomorphisms other
than translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.VanMillProduct

private abbrev V := VanMill.Carrier

section Product

variable {Z : Type} [TopologicalSpace Z] [TotallySeparatedSpace Z]

/-- The second coordinate of the image depends only on the second coordinate. -/
private theorem snd_eq (h : V × Z ≃ₜ V × Z) (v v' : V) (z : Z) : (h (v, z)).2 = (h (v', z)).2 := by
  have hc : Continuous fun v : V ↦ (h (v, z)).2 := by fun_prop
  exact (isPreconnected_univ.image _ hc.continuousOn).subsingleton
    ⟨v, trivial, rfl⟩ ⟨v', trivial, rfl⟩

/-- The action on the second factor. -/
private noncomputable def base (h : V × Z ≃ₜ V × Z) : Z ≃ₜ Z where
  toFun z := (h (0, z)).2
  invFun z := (h.symm (0, z)).2
  left_inv z := by
    have h1 : h (0, z) = ((h (0, z)).1, (h (0, z)).2) := rfl
    change (h.symm (0, (h (0, z)).2)).2 = z
    rw [snd_eq h.symm 0 (h (0, z)).1, ← h1, h.symm_apply_apply]
  right_inv z := by
    have h1 : h.symm (0, z) = ((h.symm (0, z)).1, (h.symm (0, z)).2) := rfl
    change (h (0, (h.symm (0, z)).2)).2 = z
    rw [snd_eq h 0 (h.symm (0, z)).1, ← h1, h.apply_symm_apply]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem exists_shift (h : V × Z ≃ₜ V × Z) (z : Z) :
    ∃ a : V, ∀ v, h (v, z) = (v + a, base h z) := by
  have h2 : ∀ v, (h (v, z)).2 = base h z := fun v ↦ snd_eq h v 0 z
  have h3 : ∀ v, (h.symm (v, base h z)).2 = z := fun v ↦
    (snd_eq h.symm v 0 _).trans ((base h).symm_apply_apply z)
  let e : V ≃ₜ V :=
    { toFun := fun v ↦ (h (v, z)).1
      invFun := fun v ↦ (h.symm (v, base h z)).1
      left_inv := fun v ↦ by
        change (h.symm ((h (v, z)).1, base h z)).1 = v
        rw [← h2 v, Prod.mk.eta, h.symm_apply_apply]
      right_inv := fun v ↦ by
        change (h ((h.symm (v, base h z)).1, z)).1 = v
        have h4 : ((h.symm (v, base h z)).1, z) = h.symm (v, base h z) :=
          Prod.ext rfl (h3 v).symm
        rw [h4, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  obtain ⟨a, ha⟩ := VanMill.translations e
  exact ⟨a, fun v ↦ Prod.ext (ha v) (h2 v)⟩

/-- Every homeomorphism of the product acts on the second factor, which has a power equal to the
identity, and by translations on the connected fibres. -/
public theorem torsionHomeomorphismGroup_prod [TorsionHomeomorphismGroup Z] :
    TorsionHomeomorphismGroup (VanMill.Carrier × Z) := by
  refine ⟨fun h ↦ ?_⟩
  choose a ha using exists_shift h
  obtain ⟨n, hn, hper⟩ := TorsionHomeomorphismGroup.out (base h)
  have hiter : ∀ (m : ℕ) (z : Z), ∃ b : V, ∀ v,
      (h : V × Z → V × Z)^[m] (v, z) = (v + b, (base h : Z → Z)^[m] z) := by
    intro m
    induction m with
    | zero => exact fun z ↦ ⟨0, fun v ↦ by simp⟩
    | succ m ih =>
      intro z
      obtain ⟨b, hb⟩ := ih z
      refine ⟨b + a ((base h : Z → Z)^[m] z), fun v ↦ ?_⟩
      rw [iterate_succ_apply', hb, ha, iterate_succ_apply', add_assoc]
  refine ⟨n + n, by omega, funext fun ⟨v, z⟩ ↦ ?_⟩
  obtain ⟨b, hb⟩ := hiter n z
  rw [iterate_add_apply, hb, hper, id, hb, hper, id, add_assoc, VanMill.boolean b, add_zero]
  rfl

/-- Two points of one connected fibre cannot be mapped to different fibres. -/
public theorem not_stronglyTwoHomogeneousSpace_prod [Nontrivial Z] :
    ¬ StronglyTwoHomogeneousSpace (VanMill.Carrier × Z) := by
  intro hs
  obtain ⟨v, v', hv⟩ := exists_pair_ne V
  obtain ⟨z, z', hz⟩ := exists_pair_ne Z
  obtain ⟨h, h1, h2⟩ := hs.out (v, z) (v', z) (v, z) (v, z')
    (fun he ↦ hv (congrArg Prod.fst he)) (fun he ↦ hz (congrArg Prod.snd he))
  have h3 := snd_eq h v v' z
  rw [h1, h2] at h3
  exact hz h3

end Product

/-- All homeomorphisms of the product with the nonseparable Boolean group have finite order. -/
public instance torsionHomeomorphismGroup :
    TorsionHomeomorphismGroup (VanMill.Carrier × PeriodicBooleanGroup.Space) :=
  torsionHomeomorphismGroup_prod

/-- The product with the nonseparable Boolean group is not strongly 2-homogeneous. -/
public theorem not_stronglyTwoHomogeneousSpace :
    ¬StronglyTwoHomogeneousSpace (VanMill.Carrier × PeriodicBooleanGroup.Space) :=
  not_stronglyTwoHomogeneousSpace_prod

/-- The product with the nonseparable Boolean group is not separable. -/
public theorem not_separableSpace :
    ¬SeparableSpace (VanMill.Carrier × PeriodicBooleanGroup.Space) := fun _ ↦
  PeriodicBooleanGroup.Space.not_separableSpace
    ((Prod.snd_surjective (α := VanMill.Carrier)).denseRange.separableSpace continuous_snd)

end TopologyByExample.VanMillProduct
