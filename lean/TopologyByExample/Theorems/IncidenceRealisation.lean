/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Theorems.TinyBundle063
public import TopologyByExample.Theorems.UltrafilterIncidenceActions

/-!
# Shared facts for realising profiles with incidence spaces

Products reflect failures of the Hausdorff property and of compactness to
their factors. A uniquely homogeneous product with an uncountable factor has
uncountably many homeomorphisms. A nondiscrete separable uniquely homogeneous
space is not countable dense homogeneous, while a space with a nonseparable
factor is countable dense homogeneous vacuously.

For incidence spaces we record the presentation of the homeomorphisms of the
cofinite block topology with no extra points, the torsion of the Boolean
model, an element of the cyclic model different from its inverse, and
cardinality instances for the spaces involved.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product with a nonempty second factor is not Hausdorff when its first factor is not. -/
theorem not_t2Space_prod_of_left [Nonempty Y] (h : ¬ T2Space X) : ¬ T2Space (X × Y) := by
  intro ht
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact h (isEmbedding_prodMkLeft y).t2Space

/-- A product with a nonempty first factor is not Hausdorff when its second factor is not. -/
theorem not_t2Space_prod_of_right [Nonempty X] (h : ¬ T2Space Y) : ¬ T2Space (X × Y) := by
  intro ht
  obtain ⟨x⟩ := ‹Nonempty X›
  exact h (isEmbedding_prodMkRight x).t2Space

/-- A product with a nonempty second factor is not compact when its first factor is not. -/
theorem not_compactSpace_prod_of_left [Nonempty Y] (h : ¬ CompactSpace X) :
    ¬ CompactSpace (X × Y) := by
  intro hc
  obtain ⟨y⟩ := ‹Nonempty Y›
  have he : Prod.fst '' (univ : Set (X × Y)) = univ :=
    eq_univ_of_forall fun x ↦ ⟨(x, y), trivial, rfl⟩
  exact h ⟨he ▸ isCompact_univ.image continuous_fst⟩

/-- A product with a nonempty first factor is not compact when its second factor is not. -/
theorem not_compactSpace_prod_of_right [Nonempty X] (h : ¬ CompactSpace Y) :
    ¬ CompactSpace (X × Y) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  have he : Prod.snd '' (univ : Set (X × Y)) = univ :=
    eq_univ_of_forall fun y ↦ ⟨(x, y), trivial, rfl⟩
  exact h ⟨he ▸ isCompact_univ.image continuous_snd⟩

/-- A uniquely homogeneous product with an uncountable first factor has uncountably many
homeomorphisms. -/
theorem not_countableHomeomorphismGroup_prod [Uncountable X] [Nonempty Y]
    [UniquelyHomogeneousSpace (X × Y)] : ¬ CountableHomeomorphismGroup (X × Y) := by
  intro hc
  have := hc.out
  obtain ⟨p⟩ := (inferInstance : Nonempty (X × Y))
  have hs : Function.Surjective (fun f : X × Y ≃ₜ X × Y ↦ (f p).1) := by
    intro x
    obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out p (x, p.2)
    exact ⟨f, congrArg Prod.fst hf⟩
  exact not_countable hs.countable

/-- A separable uniquely homogeneous space that is not Hausdorff is not countable dense
homogeneous. -/
theorem not_cdh_of_separable_of_not_t2 {Z : Type} [TopologicalSpace Z]
    [UniquelyHomogeneousSpace Z] (ht : ¬ T2Space Z) [SeparableSpace Z] :
    ¬ CountableDenseHomogeneousSpace Z := by
  intro _
  have : DiscreteTopology Z := separable_cdh_uniquelyHomogeneous_discrete
  exact ht inferInstance

/-- A product whose first factor is not separable has no countable dense subset, so it is
countable dense homogeneous vacuously. -/
theorem cdh_prod_of_not_separable_left [Nonempty Y] (hs : ¬ SeparableSpace X) :
    CountableDenseHomogeneousSpace (X × Y) := by
  constructor
  intro D _ hc hd _ _
  have : SeparableSpace (X × Y) := ⟨D, hc, hd⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hf : Function.Surjective (Prod.fst : X × Y → X) := fun x ↦ ⟨(x, y), rfl⟩
  exact (hs (hf.denseRange.separableSpace continuous_fst)).elim

end TopologyByExample.HomeoGroups

namespace TopologyByExample.Spaces.Incidence

/-- Every element of the Boolean model has order dividing two. -/
theorem boolean_torsion (g : boolean.G) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
  ⟨2, by decide, by rw [sq]; simpa only [boolean_inv g] using inv_mul_cancel g⟩

/-- The cyclic model has an element different from its inverse. -/
theorem cyclic_exists_inv_ne : ∃ a : cyclic.G, a⁻¹ ≠ a := by
  obtain ⟨g, hg⟩ := cyclic_order
  exact ⟨g, fun he ↦ hg 2 (by decide) (by rw [sq]; simpa only [he] using inv_mul_cancel g)⟩

namespace Model

/-- The homeomorphisms of the cofinite block topology, presented as translations with no
extra points. -/
def coreAction (M : Model) : M.TranslationAction (Fin 0) M.Y where
  core := id
  extra := Fin.elim0
  core_inj := Function.injective_id
  extra_inj := fun i ↦ Fin.elim0 i
  cases y := .inl ⟨y, rfl⟩
  lift f _ := f
  lift_core _ _ _ := rfl
  lift_extra _ _ i := Fin.elim0 i
  exists_lift e := ⟨e, 1, rfl⟩

/-- The cofinite block space of a model is infinite. -/
instance infinite_Y (M : Model) : Infinite M.Y := inferInstanceAs (Infinite M.X)

/-- The ultrafilter block space with no extra points is countable. -/
instance countable_W_zero (M : Model) : Countable (M.W (Fin 0)) := by
  have h : Function.Surjective (M.coreW (Fin 0)) := by
    intro z
    rcases M.casesW (Fin 0) z with ⟨y, rfl⟩ | ⟨i, _⟩
    · exact ⟨y, rfl⟩
    exact Fin.elim0 i
  exact h.countable

/-- Every homeomorphism of the cofinite block space is a left translation. -/
theorem leftY_surjective (M : Model) : Function.Surjective M.leftY := by
  intro f
  obtain ⟨a, ha⟩ := M.shiftY f
  exact ⟨a, Homeomorph.ext fun x ↦ (ha x).symm⟩

/-- The cofinite block space has countably many homeomorphisms. -/
theorem countableHomeomorphismGroup_Y (M : Model) : CountableHomeomorphismGroup M.Y :=
  ⟨M.leftY_surjective.countable⟩

/-- The cofinite block space is not countable dense homogeneous. -/
theorem not_cdh_Y (M : Model) : ¬ CountableDenseHomogeneousSpace M.Y := by
  have := M.sharpY
  exact HomeoGroups.not_cdh_of_separable_of_not_t2 M.notT2Y

/-- The homeomorphism group of the cofinite block space is torsion when the group is. -/
theorem torsion_Y (M : Model) (h : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup M.Y := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := M.leftY_surjective f
  exact (torsion M.sharp h).out (left M.S a)

/-- The homeomorphism group of the cofinite block space is abelian when the group is. -/
theorem abelian_Y (M : Model) (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup M.Y := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := M.leftY_surjective f
  obtain ⟨b, rfl⟩ := M.leftY_surjective g
  exact Homeomorph.ext fun x ↦ DFunLike.congr_fun ((M.comm h).out (left M.S a) (left M.S b)) x

/-- The ultrafilter block space with no extra points is not countable dense homogeneous. -/
theorem not_cdh_W_zero (M : Model) : ¬ CountableDenseHomogeneousSpace (M.W (Fin 0)) := by
  have := (M.actionW (Fin 0)).sharp
  exact HomeoGroups.not_cdh_of_separable_of_not_t2 (M.notT2W (Fin 0))

end Model

end TopologyByExample.Spaces.Incidence
