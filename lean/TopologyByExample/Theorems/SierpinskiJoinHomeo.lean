/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SierpinskiJoin
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphism groups of Sierpiński joins

This file establishes homeomorphism-group transfers and obstructions for the Sierpiński
join `X ◁ Y` (`TopologyByExample.SierpinskiJoin`).

## Main results

* **Unconditional obstructions (nonempty `X` and `Y`):** `X ◁ Y` is never bihomogeneous,
  never strongly 2-homogeneous, and never admits a topological group structure.
* **Unconditional embeddings:** `joinCongr`, `joinMapLeft`, and `joinMapRight` embed
  `Homeo(X) × Homeo(Y)` into `Homeo(X ◁ Y)`, reflecting `RigidSpace`,
  `FiniteHomeomorphismGroup`, `CountableHomeomorphismGroup`, `AbelianHomeomorphismGroup`,
  `TorsionHomeomorphismGroup`, and `CompactOpenHomeoGroup` to both factors, and
  propagating `FinitelyManyOrbitsSpace` when both factors have finitely many orbits and
  `¬HomeomorphismFixedPointProperty` when both factors fail it.
* **Layer invariance (`hinv`):** If either `R0Space X` or `R0Space Y` holds, every
  autohomeomorphism of `X ◁ Y` preserves `range inl` (`sierpinskiJoin_preserves_inl_of_r0_left`
  and `sierpinskiJoin_preserves_inl_of_r0_right`), giving `Homeo(X ◁ Y) ≃ Homeo(X) × Homeo(Y)`.
* **Exact group transfers under `hinv`:**
  `RigidSpace`, `FiniteHomeomorphismGroup`, `CountableHomeomorphismGroup`,
  `AbelianHomeomorphismGroup`, `TorsionHomeomorphismGroup`, and `CompactOpenHomeoGroup`
  pass to `X ◁ Y`; `HomeomorphismFixedPointProperty` holds iff it holds on `X` or `Y`;
  `FinitelyManyOrbitsSpace` reflects to `X` and `Y`. When both factors are nonempty,
  `HomogeneousSpace`, `UniquelyHomogeneousSpace`, `OpenOrbitsSpace`, and
  `StronglyLocallyHomogeneousSpace` fail, and `CountableDenseHomogeneousSpace` fails when
  `Y` is separable (while holding vacuously if `Y` is not separable).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

open SierpinskiJoin

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Layer invariance certificates -/

private theorem maps_inl_to_inl_of_r0_left [R0Space X] (h : (X ◁ Y) ≃ₜ (X ◁ Y)) (x : X) :
    h (inl x) ∈ range (inl : X → X ◁ Y) := by
  by_contra hmem
  cases hz : h (inl x) with
  | hl x' => exact hmem ⟨x', hz.symm⟩
  | hr y =>
    have hsp1 : (inl x : X ◁ Y) ⤳ h.symm (inl x) := by
      have := (inr_specializes_inl x y).map h.symm.continuous
      rw [← hz, h.symm_apply_apply] at this
      exact this
    cases hw : h.symm (inl x) with
    | hr y' =>
      rw [hw] at hsp1
      exact not_inl_specializes_inr x y' hsp1
    | hl x₁ =>
      rw [hw] at hsp1
      have hspX : x ⤳ x₁ := inl_specializes_inl_iff.1 hsp1
      have hsp_rev : (inl x₁ : X ◁ Y) ⤳ inl x :=
        hspX.symm.map SierpinskiJoin.continuous_inl
      have hsp2 := hsp_rev.map h.continuous
      rw [← hw, h.apply_symm_apply, hz] at hsp2
      exact not_inl_specializes_inr x y hsp2

private theorem maps_inr_to_inr_of_r0_right [R0Space Y] (h : (X ◁ Y) ≃ₜ (X ◁ Y)) (y : Y) :
    h (inr y) ∈ range (inr : Y → X ◁ Y) := by
  by_contra hmem
  cases hz : h (inr y) with
  | hr y' => exact hmem ⟨y', hz.symm⟩
  | hl x =>
    have hsp1 : h.symm (inr y) ⤳ inr y := by
      have := (inr_specializes_inl x y).map h.symm.continuous
      rw [← hz, h.symm_apply_apply] at this
      exact this
    cases hw : h.symm (inr y) with
    | hl x' =>
      rw [hw] at hsp1
      exact not_inl_specializes_inr x' y hsp1
    | hr y₁ =>
      rw [hw] at hsp1
      have hspY : y₁ ⤳ y := inr_specializes_inr_iff.1 hsp1
      have hsp_rev : (inr y : X ◁ Y) ⤳ inr y₁ :=
        hspY.symm.map SierpinskiJoin.continuous_inr
      have hsp2 := hsp_rev.map h.continuous
      rw [← hw, h.apply_symm_apply, hz] at hsp2
      exact not_inl_specializes_inr x y hsp2

/-- If `X` is `R₀`, every autohomeomorphism of `X ◁ Y` preserves `range inl`. -/
theorem sierpinskiJoin_preserves_inl_of_r0_left [R0Space X] (h : (X ◁ Y) ≃ₜ (X ◁ Y)) :
    h '' range (inl : X → X ◁ Y) = range inl := by
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact maps_inl_to_inl_of_r0_left h x
  · rintro _ ⟨x, rfl⟩
    obtain ⟨x₀, hx₀⟩ := maps_inl_to_inl_of_r0_left h.symm x
    exact ⟨inl x₀, ⟨x₀, rfl⟩, by rw [hx₀, h.apply_symm_apply]⟩

/-- If `Y` is `R₀`, every autohomeomorphism of `X ◁ Y` preserves `range inl`. -/
theorem sierpinskiJoin_preserves_inl_of_r0_right [R0Space Y] (h : (X ◁ Y) ≃ₜ (X ◁ Y)) :
    h '' range (inl : X → X ◁ Y) = range inl := by
  have hinr (k : (X ◁ Y) ≃ₜ (X ◁ Y)) : k '' range (inr : Y → X ◁ Y) ⊆ range inr := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    exact maps_inr_to_inr_of_r0_right k y
  have heq : h '' range (inr : Y → X ◁ Y) = range inr :=
    (hinr h).antisymm fun z hz ↦ ⟨h.symm z, hinr h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩
  have hcomp : h '' (range (inr : Y → X ◁ Y))ᶜ = (h '' range (inr : Y → X ◁ Y))ᶜ :=
    image_compl_eq h.bijective
  rwa [SierpinskiJoin.compl_range_inr, heq, SierpinskiJoin.compl_range_inr] at hcomp

/-! ### Homeomorphism embeddings `Homeo(X) × Homeo(Y) ↪ Homeo(X ◁ Y)` -/

/-- Combine autohomeomorphisms of `X` and `Y` into an autohomeomorphism of `X ◁ Y`. -/
def joinCongr (f : X ≃ₜ X) (g : Y ≃ₜ Y) : (X ◁ Y) ≃ₜ (X ◁ Y) where
  toEquiv :=
    { toFun
        | .inl x => inl (f x)
        | .inr y => inr (g y)
      invFun
        | .inl x => inl (f.symm x)
        | .inr y => inr (g.symm y)
      left_inv := by rintro (x | y) <;> simp [inl, inr] <;> rfl
      right_inv := by rintro (x | y) <;> simp [inl, inr] <;> rfl }
  continuous_toFun := by
    refine continuous_def.2 fun W hW ↦ ⟨?_, ?_, fun ⟨x, hx⟩ ↦ ?_⟩
    · have hpre : inl ⁻¹' ((fun z : X ◁ Y ↦
            match z with | .inl x => inl (f x) | .inr y => inr (g y)) ⁻¹' W) =
          f ⁻¹' (inl ⁻¹' W) := by
        ext x; rfl
      rw [hpre]
      exact hW.1.preimage f.continuous
    · have hpre : inr ⁻¹' ((fun z : X ◁ Y ↦
            match z with | .inl x => inl (f x) | .inr y => inr (g y)) ⁻¹' W) =
          g ⁻¹' (inr ⁻¹' W) := by
        ext y; rfl
      rw [hpre]
      exact hW.2.1.preimage g.continuous
    · refine eq_univ_iff_forall.2 fun y ↦ ?_
      change inr (g y) ∈ W
      exact range_inr_subset_of_isOpen hW ⟨f x, hx⟩ (mem_range_self (g y))
  continuous_invFun := by
    refine continuous_def.2 fun W hW ↦ ⟨?_, ?_, fun ⟨x, hx⟩ ↦ ?_⟩
    · have hpre : inl ⁻¹' ((fun z : X ◁ Y ↦
            match z with | .inl x => inl (f.symm x) | .inr y => inr (g.symm y)) ⁻¹' W) =
          f.symm ⁻¹' (inl ⁻¹' W) := by
        ext x; rfl
      rw [hpre]
      exact hW.1.preimage f.symm.continuous
    · have hpre : inr ⁻¹' ((fun z : X ◁ Y ↦
            match z with | .inl x => inl (f.symm x) | .inr y => inr (g.symm y)) ⁻¹' W) =
          g.symm ⁻¹' (inr ⁻¹' W) := by
        ext y; rfl
      rw [hpre]
      exact hW.2.1.preimage g.symm.continuous
    · refine eq_univ_iff_forall.2 fun y ↦ ?_
      change inr (g.symm y) ∈ W
      exact range_inr_subset_of_isOpen hW ⟨f.symm x, hx⟩ (mem_range_self (g.symm y))

@[simp]
theorem joinCongr_inl (f : X ≃ₜ X) (g : Y ≃ₜ Y) (x : X) :
    joinCongr f g (inl x) = inl (f x) := rfl

@[simp]
theorem joinCongr_inr (f : X ≃ₜ X) (g : Y ≃ₜ Y) (y : Y) :
    joinCongr f g (inr y) = inr (g y) := rfl

@[simp]
theorem joinCongr_trans (f₁ f₂ : X ≃ₜ X) (g₁ g₂ : Y ≃ₜ Y) :
    joinCongr (f₁.trans f₂) (g₁.trans g₂) = (joinCongr f₁ g₁).trans (joinCongr f₂ g₂) := by
  ext z
  cases z with
  | hl x => rfl
  | hr y => rfl

@[simp]
theorem joinCongr_refl :
    joinCongr (Homeomorph.refl X) (Homeomorph.refl Y) = Homeomorph.refl (X ◁ Y) := by
  ext z
  cases z with
  | hl x => rfl
  | hr y => rfl

/-- Extend `f : X ≃ₜ X` by the identity on `Y`. -/
def joinMapLeft (f : X ≃ₜ X) : (X ◁ Y) ≃ₜ (X ◁ Y) :=
  joinCongr f (Homeomorph.refl Y)

/-- Extend `g : Y ≃ₜ Y` by the identity on `X`. -/
def joinMapRight (g : Y ≃ₜ Y) : (X ◁ Y) ≃ₜ (X ◁ Y) :=
  joinCongr (Homeomorph.refl X) g

theorem joinMapLeft_trans (f₁ f₂ : X ≃ₜ X) :
    joinMapLeft (Y := Y) (f₁.trans f₂) = (joinMapLeft f₁).trans (joinMapLeft f₂) := by
  ext z; cases z <;> rfl

theorem joinMapLeft_symm (f : X ≃ₜ X) :
    joinMapLeft (Y := Y) f.symm = (joinMapLeft f).symm := by
  ext z; cases z <;> rfl

theorem joinMapRight_trans (g₁ g₂ : Y ≃ₜ Y) :
    joinMapRight (X := X) (g₁.trans g₂) = (joinMapRight g₁).trans (joinMapRight g₂) := by
  ext z; cases z <;> rfl

theorem joinMapRight_symm (g : Y ≃ₜ Y) :
    joinMapRight (X := X) g.symm = (joinMapRight g).symm := by
  ext z; cases z <;> rfl

theorem joinMapLeft_injective : Injective (joinMapLeft (X := X) (Y := Y)) := by
  intro f₁ f₂ h
  ext x
  exact inl_injective (congrArg (fun k : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ k (inl x)) h)

theorem joinMapRight_injective : Injective (joinMapRight (X := X) (Y := Y)) := by
  intro g₁ g₂ h
  ext y
  exact inr_injective (congrArg (fun k : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ k (inr y)) h)

/-! ### Unconditional negations, propagation and reflections -/

/-- `X ◁ Y` is never bihomogeneous when both factors are nonempty. -/
theorem sierpinskiJoin_not_bihomogeneous [Nonempty X] [Nonempty Y] :
    ¬BihomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hx, hy⟩ := BihomogeneousSpace.out (inl x : X ◁ Y) (inr y)
  have hsp := (inr_specializes_inl x y).map h.continuous
  rw [hx, hy] at hsp
  exact not_inl_specializes_inr x y hsp

/-- `X ◁ Y` is never strongly 2-homogeneous when both factors are nonempty. -/
theorem sierpinskiJoin_not_stronglyTwoHomogeneous [Nonempty X] [Nonempty Y] :
    ¬StronglyTwoHomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hx, hy⟩ := StronglyTwoHomogeneousSpace.out (inl x : X ◁ Y) (inr y) (inr y) (inl x)
    (inl_ne_inr x y) (inr_ne_inl y x)
  have hsp := (inr_specializes_inl x y).map h.continuous
  rw [hx, hy] at hsp
  exact not_inl_specializes_inr x y hsp

/-- `X ◁ Y` admits no topological group structure when both factors are nonempty. -/
theorem sierpinskiJoin_not_admitsTopologicalGroupStructure [Nonempty X] [Nonempty Y] :
    ¬AdmitsTopologicalGroupStructure (X ◁ Y) := fun ⟨⟨_, hG⟩⟩ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  let a : X ◁ Y := inr y
  let b : X ◁ Y := inl x
  let f : (X ◁ Y) ≃ₜ (X ◁ Y) :=
    (Homeomorph.inv (X ◁ Y)).trans ((Homeomorph.mulRight a).trans (Homeomorph.mulLeft b))
  have hfa : f a = b := by simp [f, Homeomorph.inv]
  have hfb : f b = a := by simp [f, Homeomorph.inv]
  have hsp := (inr_specializes_inl x y).map f.continuous
  rw [show inr y = a from rfl, show inl x = b from rfl, hfa, hfb] at hsp
  exact not_inl_specializes_inr x y hsp

theorem sierpinskiJoin_rigid_reflects [RigidSpace (X ◁ Y)] :
    RigidSpace X ∧ RigidSpace Y := by
  refine ⟨⟨fun f ↦ ?_⟩, ⟨fun g ↦ ?_⟩⟩
  · ext x
    exact inl_injective (congrArg (fun k : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ k (inl x))
      (RigidSpace.out (joinMapLeft f)))
  · ext y
    exact inr_injective (congrArg (fun k : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ k (inr y))
      (RigidSpace.out (joinMapRight g)))

theorem sierpinskiJoin_finiteHomeo_reflects [FiniteHomeomorphismGroup (X ◁ Y)] :
    FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  have := FiniteHomeomorphismGroup.out (X := X ◁ Y)
  exact ⟨⟨Finite.of_injective (joinMapLeft (X := X) (Y := Y)) joinMapLeft_injective⟩,
    ⟨Finite.of_injective (joinMapRight (X := X) (Y := Y)) joinMapRight_injective⟩⟩

theorem sierpinskiJoin_countableHomeo_reflects [CountableHomeomorphismGroup (X ◁ Y)] :
    CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  have := CountableHomeomorphismGroup.out (X := X ◁ Y)
  exact ⟨⟨(joinMapLeft_injective (X := X) (Y := Y)).countable⟩,
    ⟨(joinMapRight_injective (X := X) (Y := Y)).countable⟩⟩

theorem sierpinskiJoin_abelian_reflects [AbelianHomeomorphismGroup (X ◁ Y)] :
    AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y := by
  refine ⟨⟨fun f₁ f₂ ↦ joinMapLeft_injective (X := X) (Y := Y) ?_⟩,
    ⟨fun g₁ g₂ ↦ joinMapRight_injective (X := X) (Y := Y) ?_⟩⟩
  · convert AbelianHomeomorphismGroup.out (joinMapLeft (Y := Y) f₁) (joinMapLeft f₂) using 1 <;>
      ext z <;> cases z <;> rfl
  · convert AbelianHomeomorphismGroup.out (joinMapRight (X := X) g₁) (joinMapRight g₂) using 1 <;>
      ext z <;> cases z <;> rfl

theorem sierpinskiJoin_torsion_reflects [TorsionHomeomorphismGroup (X ◁ Y)] :
    TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  constructor
  · refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (joinMapLeft (Y := Y) f)
    refine ⟨n, hn, funext fun x ↦ inl_injective (X := X) (Y := Y) ?_⟩
    have hsemi : Semiconj (inl : X → X ◁ Y) (f : X → X) (joinMapLeft f) := fun _ ↦ rfl
    calc
      inl ((f : X → X)^[n] x) = (joinMapLeft (Y := Y) f : (X ◁ Y) → (X ◁ Y))^[n] (inl x) :=
        hsemi.iterate_right n x
      _ = inl x := congrFun hiter (inl x)
  · refine ⟨fun g ↦ ?_⟩
    obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (joinMapRight (X := X) g)
    refine ⟨n, hn, funext fun y ↦ inr_injective (X := X) (Y := Y) ?_⟩
    have hsemi : Semiconj (inr : Y → X ◁ Y) (g : Y → Y) (joinMapRight g) := fun _ ↦ rfl
    calc
      inr ((g : Y → Y)^[n] y) = (joinMapRight (X := X) g : (X ◁ Y) → (X ◁ Y))^[n] (inr y) :=
        hsemi.iterate_right n y
      _ = inr y := congrFun hiter (inr y)

theorem sierpinskiJoin_finitelyManyOrbits [FinitelyManyOrbitsSpace X] [FinitelyManyOrbitsSpace Y] :
    FinitelyManyOrbitsSpace (X ◁ Y) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at *
  obtain ⟨S₁, hS₁fin, hS₁cov⟩ := ‹∃ S : Set X, _›
  obtain ⟨S₂, hS₂fin, hS₂cov⟩ := ‹∃ S : Set Y, _›
  refine ⟨inl '' S₁ ∪ inr '' S₂, (hS₁fin.image _).union (hS₂fin.image _), fun z ↦ ?_⟩
  cases z with
  | hl x =>
    obtain ⟨s, hs, h, hh⟩ := hS₁cov x
    exact ⟨inl s, Or.inl ⟨s, hs, rfl⟩, joinMapLeft h, by simp [joinMapLeft, hh]⟩
  | hr y =>
    obtain ⟨s, hs, h, hh⟩ := hS₂cov y
    exact ⟨inr s, Or.inr ⟨s, hs, rfl⟩, joinMapRight h, by simp [joinMapRight, hh]⟩

theorem sierpinskiJoin_not_hfpp_of_both (hX : ¬HomeomorphismFixedPointProperty X)
    (hY : ¬HomeomorphismFixedPointProperty Y) : ¬HomeomorphismFixedPointProperty (X ◁ Y) := by
  have hx : ∃ f : X ≃ₜ X, ∀ x : X, f x ≠ x := by
    by_contra h; push Not at h; exact hX ⟨h⟩
  have hy : ∃ g : Y ≃ₜ Y, ∀ y : Y, g y ≠ y := by
    by_contra h; push Not at h; exact hY ⟨h⟩
  obtain ⟨f, hf⟩ := hx
  obtain ⟨g, hg⟩ := hy
  intro _
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (joinCongr f g)
  cases z with
  | hl x => exact hf x (inl_injective hz)
  | hr y => exact hg y (inr_injective hz)

/-- When `Y` is not separable, `X ◁ Y` is not separable and therefore vacuously countable dense
homogeneous. -/
theorem sierpinskiJoin_cdh_of_not_separable_right (hY : ¬SeparableSpace Y) :
    CountableDenseHomogeneousSpace (X ◁ Y) := by
  refine ⟨fun D₁ _ hD₁c hD₁d _ _ ↦ ?_⟩
  exfalso
  exact hY (@separableSpace_right X Y _ _ ⟨⟨D₁, hD₁c, hD₁d⟩⟩)

/-! ### Continuity of `joinCongr` and reflection of `CompactOpenHomeoGroup` -/

private theorem continuous_joinCongr :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace ((X ◁ Y) ≃ₜ (X ◁ Y)) := compactOpenHomeoTopology (X ◁ Y)
    Continuous (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ joinCongr p.1 p.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace ((X ◁ Y) ≃ₜ (X ◁ Y)) := compactOpenHomeoTopology (X ◁ Y)
  rw [continuous_induced_rng]
  change Continuous (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (joinCongr p.1 p.2).toContinuousMap)
  rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
  rintro _ ⟨K, hK, U, hUo, rfl⟩
  by_cases hKl : (inl ⁻¹' K).Nonempty
  · by_cases hUl : (inl ⁻¹' U).Nonempty
    · have hK1 : IsCompact (inl ⁻¹' K) :=
        (isClosedEmbedding_inl (X := X) (Y := Y)).isCompact_preimage hK
      have hU1 : IsOpen (inl ⁻¹' U) := hUo.preimage SierpinskiJoin.continuous_inl
      have hrU : range (inr : Y → X ◁ Y) ⊆ U := range_inr_subset_of_isOpen hUo hUl
      have heq : (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (joinCongr p.1 p.2).toContinuousMap) ⁻¹'
            {k : C(X ◁ Y, X ◁ Y) | MapsTo k K U} =
          (Homeomorph.toContinuousMap ⁻¹'
            {f : C(X, X) | MapsTo f (inl ⁻¹' K) (inl ⁻¹' U)}) ×ˢ univ := by
        ext ⟨f, g⟩
        simp only [mem_preimage, mem_ofPred_eq, mem_prod, mem_univ, and_true, MapsTo,
          Homeomorph.coe_toContinuousMap]
        refine ⟨fun h x hx ↦ h hx, fun hf z hz ↦ ?_⟩
        cases z with
        | hl x => exact hf hz
        | hr y => exact hrU (mem_range_self (g y))
      rw [heq]
      exact ((ContinuousMap.isOpen_setOfPred_mapsTo hK1 hU1).preimage
        continuous_induced_dom).prod isOpen_univ
    · have heq : (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (joinCongr p.1 p.2).toContinuousMap) ⁻¹'
            {k : C(X ◁ Y, X ◁ Y) | MapsTo k K U} = ∅ := by
        refine eq_empty_iff_forall_notMem.2 fun ⟨f, g⟩ h ↦ ?_
        obtain ⟨x, hxK⟩ := hKl
        exact hUl ⟨f x, h hxK⟩
      rw [heq]
      exact isOpen_empty
  · have hKsub : K ⊆ range (inr : Y → X ◁ Y) := fun z hz ↦ by
      cases z with
      | hl x => exact (hKl ⟨x, hz⟩).elim
      | hr y => exact ⟨y, rfl⟩
    have hK2 : IsCompact (inr ⁻¹' K) := by
      refine (isEmbedding_inr (X := X) (Y := Y)).isCompact_iff.2 ?_
      have himg : inr '' (inr ⁻¹' K) = K :=
        (image_preimage_subset _ _).antisymm fun z hz ↦ by
          obtain ⟨y, rfl⟩ := hKsub hz
          exact ⟨y, hz, rfl⟩
      rwa [himg]
    have hU2 : IsOpen (inr ⁻¹' U) := hUo.preimage SierpinskiJoin.continuous_inr
    have heq : (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ (joinCongr p.1 p.2).toContinuousMap) ⁻¹'
          {k : C(X ◁ Y, X ◁ Y) | MapsTo k K U} =
        univ ×ˢ (Homeomorph.toContinuousMap ⁻¹'
          {g : C(Y, Y) | MapsTo g (inr ⁻¹' K) (inr ⁻¹' U)}) := by
      ext ⟨f, g⟩
      simp only [mem_preimage, mem_ofPred_eq, mem_prod, mem_univ, true_and, MapsTo,
        Homeomorph.coe_toContinuousMap]
      refine ⟨fun h y hy ↦ h hy, fun hg z hz ↦ ?_⟩
      cases z with
      | hl x => exact (hKl ⟨x, hz⟩).elim
      | hr y => exact hg hz
    rw [heq]
    exact isOpen_univ.prod
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK2 hU2).preimage continuous_induced_dom)

theorem sierpinskiJoin_compactOpenHomeoGroup_reflects [CompactOpenHomeoGroup (X ◁ Y)] :
    CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  let tX : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let tY : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let tJoin : TopologicalSpace ((X ◁ Y) ≃ₜ (X ◁ Y)) := compactOpenHomeoTopology (X ◁ Y)
  have hcontL : @Continuous _ _ tX tJoin (joinMapLeft (X := X) (Y := Y)) :=
    continuous_joinCongr.comp (continuous_id.prodMk continuous_const)
  have hcontR : @Continuous _ _ tY tJoin (joinMapRight (X := X) (Y := Y)) :=
    continuous_joinCongr.comp (continuous_const.prodMk continuous_id)
  have hindL : @IsInducing _ _ tX tJoin (joinMapLeft (X := X) (Y := Y)) := by
    refine ⟨le_antisymm (continuous_iff_le_induced.1 hcontL) ?_⟩
    rw [← induced_id (t := tX)]
    refine continuous_iff_le_induced.1 ?_
    rw [continuous_induced_rng]
    change @Continuous _ C(X, X) (induced (joinMapLeft (X := X) (Y := Y)) tJoin) _
      Homeomorph.toContinuousMap
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K U} =
        joinMapLeft (X := X) (Y := Y) ⁻¹' (Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ◁ Y, X ◁ Y) | MapsTo k (inl '' K) (inl '' U ∪ range inr)}) := by
      ext f
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hf _ ⟨x, hxK, rfl⟩
        exact Or.inl ⟨f x, hf hxK, rfl⟩
      · intro hf x hxK
        rcases hf ⟨x, hxK, rfl⟩ with ⟨x', hx'U, heq⟩ | ⟨y', heq⟩
        · exact inl_injective heq ▸ hx'U
        · exact absurd heq (inr_ne_inl y' (f x))
    rw [heq]
    refine isOpen_induced ?_
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image SierpinskiJoin.continuous_inl)
      (isOpen_union_range_inr hUo)).preimage continuous_induced_dom
  have hindR : @IsInducing _ _ tY tJoin (joinMapRight (X := X) (Y := Y)) := by
    refine ⟨le_antisymm (continuous_iff_le_induced.1 hcontR) ?_⟩
    rw [← induced_id (t := tY)]
    refine continuous_iff_le_induced.1 ?_
    rw [continuous_induced_rng]
    change @Continuous _ C(Y, Y) (induced (joinMapRight (X := X) (Y := Y)) tJoin) _
      Homeomorph.toContinuousMap
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : Homeomorph.toContinuousMap ⁻¹' {g : C(Y, Y) | MapsTo g K U} =
        joinMapRight (X := X) (Y := Y) ⁻¹' (Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ◁ Y, X ◁ Y) | MapsTo k (inr '' K) (inr '' U)}) := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hg _ ⟨y, hyK, rfl⟩
        exact ⟨g y, hg hyK, rfl⟩
      · intro hg y hyK
        obtain ⟨y', hy'U, heq⟩ := hg ⟨y, hyK, rfl⟩
        exact inr_injective heq ▸ hy'U
    rw [heq]
    refine isOpen_induced ?_
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image SierpinskiJoin.continuous_inr)
      (isOpen_image_inr hUo)).preimage continuous_induced_dom
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rw [@IsInducing.continuous_iff _ _ _ _ _ _ _ _ hindL]
    convert (CompactOpenHomeoGroup.continuous_comp (X := X ◁ Y)).comp
      ((hcontL.comp continuous_fst).prodMk (hcontL.comp continuous_snd)) using 1
    ext ⟨f₁, f₂⟩ z; cases z <;> rfl
  · rw [@IsInducing.continuous_iff _ _ _ _ _ _ _ _ hindL]
    convert (CompactOpenHomeoGroup.continuous_symm (X := X ◁ Y)).comp hcontL using 1
    ext f z; cases z <;> rfl
  · rw [@IsInducing.continuous_iff _ _ _ _ _ _ _ _ hindR]
    convert (CompactOpenHomeoGroup.continuous_comp (X := X ◁ Y)).comp
      ((hcontR.comp continuous_fst).prodMk (hcontR.comp continuous_snd)) using 1
    ext ⟨g₁, g₂⟩ z; cases z <;> rfl
  · rw [@IsInducing.continuous_iff _ _ _ _ _ _ _ _ hindR]
    convert (CompactOpenHomeoGroup.continuous_symm (X := X ◁ Y)).comp hcontR using 1
    ext g z; cases z <;> rfl

/-! ### Invariant-layer decomposition `Homeo(X ◁ Y) ≃ Homeo(X) × Homeo(Y)` -/

/-- When every autohomeomorphism of `X ◁ Y` preserves `range inl`, `Homeo(X ◁ Y)` splits as
`Homeo(X) × Homeo(Y)`. -/
noncomputable def joinHomeoEquivProd
    (hinv : ∀ h : (X ◁ Y) ≃ₜ (X ◁ Y), h '' range (inl : X → X ◁ Y) = range inl) :
    ((X ◁ Y) ≃ₜ (X ◁ Y)) ≃ (X ≃ₜ X) × (Y ≃ₜ Y) :=
  let hL : ∀ (h : (X ◁ Y) ≃ₜ (X ◁ Y)) (x : X), ∃ x' : X, h (inl x) = inl x' :=
    fun h x ↦ by
      have : h (inl x) ∈ range (inl : X → X ◁ Y) := (hinv h) ▸ ⟨inl x, ⟨x, rfl⟩, rfl⟩
      obtain ⟨x', hx'⟩ := this
      exact ⟨x', hx'.symm⟩
  let hR : ∀ (h : (X ◁ Y) ≃ₜ (X ◁ Y)) (y : Y), ∃ y' : Y, h (inr y) = inr y' :=
    fun h y ↦ by
      cases hval : h (inr y) with
      | hl x' =>
        have hmem : (inl x' : X ◁ Y) ∈ h '' range inl := (hinv h).symm ▸ ⟨x', rfl⟩
        obtain ⟨z, ⟨x, rfl⟩, hzx⟩ := hmem
        exact absurd (h.injective (hzx.trans hval.symm)) (inl_ne_inr x y)
      | hr y' => exact ⟨y', rfl⟩
  let restrictL (h : (X ◁ Y) ≃ₜ (X ◁ Y)) : X ≃ₜ X :=
    { toEquiv :=
        { toFun := fun x ↦ (hL h x).choose
          invFun := fun x ↦ (hL h.symm x).choose
          left_inv := fun x ↦ inl_injective (X := X) (Y := Y) (by
            have h1 := (hL h x).choose_spec
            have h2 := (hL h.symm (hL h x).choose).choose_spec
            rw [← h2, ← h1, h.symm_apply_apply])
          right_inv := fun x ↦ inl_injective (X := X) (Y := Y) (by
            have h1 := (hL h.symm x).choose_spec
            have h2 := (hL h (hL h.symm x).choose).choose_spec
            rw [← h2, ← h1, h.apply_symm_apply]) }
      continuous_toFun := (isEmbedding_inl (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.continuous.comp continuous_inl using 1
        funext x
        exact ((hL h x).choose_spec).symm)
      continuous_invFun := (isEmbedding_inl (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.symm.continuous.comp continuous_inl using 1
        funext x
        exact ((hL h.symm x).choose_spec).symm) }
  let restrictR (h : (X ◁ Y) ≃ₜ (X ◁ Y)) : Y ≃ₜ Y :=
    { toEquiv :=
        { toFun := fun y ↦ (hR h y).choose
          invFun := fun y ↦ (hR h.symm y).choose
          left_inv := fun y ↦ inr_injective (X := X) (Y := Y) (by
            have h1 := (hR h y).choose_spec
            have h2 := (hR h.symm (hR h y).choose).choose_spec
            rw [← h2, ← h1, h.symm_apply_apply])
          right_inv := fun y ↦ inr_injective (X := X) (Y := Y) (by
            have h1 := (hR h.symm y).choose_spec
            have h2 := (hR h (hR h.symm y).choose).choose_spec
            rw [← h2, ← h1, h.apply_symm_apply]) }
      continuous_toFun := (isEmbedding_inr (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.continuous.comp continuous_inr using 1
        funext y
        exact ((hR h y).choose_spec).symm)
      continuous_invFun := (isEmbedding_inr (X := X) (Y := Y)).continuous_iff.2 (by
        convert h.symm.continuous.comp continuous_inr using 1
        funext y
        exact ((hR h.symm y).choose_spec).symm) }
  { toFun := fun h ↦ (restrictL h, restrictR h)
    invFun := fun p ↦ joinCongr p.1 p.2
    left_inv := fun h ↦ by
      ext z
      cases z with
      | hl x => exact ((hL h x).choose_spec).symm
      | hr y => exact ((hR h y).choose_spec).symm
    right_inv := fun ⟨f, g⟩ ↦ by
      apply Prod.ext
      · ext x
        exact inl_injective ((hL (joinCongr f g) x).choose_spec).symm
      · ext y
        exact inr_injective ((hR (joinCongr f g) y).choose_spec).symm }

theorem joinHomeoEquivProd_symm_apply
    (hinv : ∀ h : (X ◁ Y) ≃ₜ (X ◁ Y), h '' range (inl : X → X ◁ Y) = range inl)
    (p : (X ≃ₜ X) × (Y ≃ₜ Y)) :
    (joinHomeoEquivProd hinv).symm p = joinCongr p.1 p.2 := rfl

theorem joinHomeoEquivProd_joinCongr
    (hinv : ∀ h : (X ◁ Y) ≃ₜ (X ◁ Y), h '' range (inl : X → X ◁ Y) = range inl)
    (f : X ≃ₜ X) (g : Y ≃ₜ Y) :
    joinHomeoEquivProd hinv (joinCongr f g) = (f, g) := by
  rw [← joinHomeoEquivProd_symm_apply hinv (f, g)]
  exact (joinHomeoEquivProd hinv).apply_symm_apply (f, g)

theorem exists_joinCongr_of_inv
    (hinv : ∀ h : (X ◁ Y) ≃ₜ (X ◁ Y), h '' range (inl : X → X ◁ Y) = range inl)
    (h : (X ◁ Y) ≃ₜ (X ◁ Y)) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), h = joinCongr f g :=
  ⟨(joinHomeoEquivProd hinv h).1, (joinHomeoEquivProd hinv h).2, by
    rw [← joinHomeoEquivProd_symm_apply hinv, Equiv.symm_apply_apply]⟩

section InvariantTransfers

variable (hinv : ∀ h : (X ◁ Y) ≃ₜ (X ◁ Y), h '' range (inl : X → X ◁ Y) = range inl)

include hinv in
theorem sierpinskiJoin_apply_inl_ne_inr_of_inv (h : (X ◁ Y) ≃ₜ (X ◁ Y)) (x : X) (y : Y) :
    h (inl x) ≠ inr y := by
  intro hxy
  have hmem : h (inl x) ∈ range (inl : X → X ◁ Y) := hinv h ▸ ⟨inl x, ⟨x, rfl⟩, rfl⟩
  obtain ⟨x', hx'⟩ := hmem
  exact inl_ne_inr x' y (hx'.trans hxy)

include hinv in
theorem sierpinskiJoin_rigid_of_inv [RigidSpace X] [RigidSpace Y] : RigidSpace (X ◁ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
  rw [RigidSpace.out f, RigidSpace.out g]
  exact joinCongr_refl

include hinv in
theorem sierpinskiJoin_finiteHomeo_of_inv [FiniteHomeomorphismGroup X]
    [FiniteHomeomorphismGroup Y] : FiniteHomeomorphismGroup (X ◁ Y) := by
  have := FiniteHomeomorphismGroup.out (X := X)
  have := FiniteHomeomorphismGroup.out (X := Y)
  exact ⟨Finite.of_equiv _ (joinHomeoEquivProd hinv).symm⟩

include hinv in
theorem sierpinskiJoin_countableHomeo_of_inv [CountableHomeomorphismGroup X]
    [CountableHomeomorphismGroup Y] : CountableHomeomorphismGroup (X ◁ Y) := by
  have := CountableHomeomorphismGroup.out (X := X)
  have := CountableHomeomorphismGroup.out (X := Y)
  exact ⟨Countable.of_equiv _ (joinHomeoEquivProd hinv).symm⟩

include hinv in
theorem sierpinskiJoin_abelian_of_inv [AbelianHomeomorphismGroup X]
    [AbelianHomeomorphismGroup Y] : AbelianHomeomorphismGroup (X ◁ Y) := by
  refine ⟨fun h₁ h₂ ↦ ?_⟩
  obtain ⟨f₁, g₁, rfl⟩ := exists_joinCongr_of_inv hinv h₁
  obtain ⟨f₂, g₂, rfl⟩ := exists_joinCongr_of_inv hinv h₂
  rw [← joinCongr_trans, ← joinCongr_trans, AbelianHomeomorphismGroup.out f₁ f₂,
    AbelianHomeomorphismGroup.out g₁ g₂]

include hinv in
theorem sierpinskiJoin_torsion_of_inv [TorsionHomeomorphismGroup X]
    [TorsionHomeomorphismGroup Y] : TorsionHomeomorphismGroup (X ◁ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
  obtain ⟨m, hm, hfm⟩ := TorsionHomeomorphismGroup.out f
  obtain ⟨n, hn, hgn⟩ := TorsionHomeomorphismGroup.out g
  refine ⟨m * n, Nat.mul_pos hm hn, funext fun z ↦ ?_⟩
  cases z with
  | hl x =>
    have hsemi : Semiconj (inl : X → X ◁ Y) (f : X → X) (joinCongr f g) := fun _ ↦ rfl
    rw [← hsemi.iterate_right (m * n) x]
    have h1 : (f : X → X)^[m * n] x = x := by
      rw [Function.iterate_mul, hfm, Function.iterate_id]
      rfl
    exact congrArg inl h1
  | hr y =>
    have hsemi : Semiconj (inr : Y → X ◁ Y) (g : Y → Y) (joinCongr f g) := fun _ ↦ rfl
    rw [← hsemi.iterate_right (m * n) y]
    have h1 : (g : Y → Y)^[m * n] y = y := by
      rw [mul_comm, Function.iterate_mul, hgn, Function.iterate_id]
      rfl
    exact congrArg inr h1

include hinv in
theorem sierpinskiJoin_compactOpenHomeoGroup_of_inv [CompactOpenHomeoGroup X]
    [CompactOpenHomeoGroup Y] : CompactOpenHomeoGroup (X ◁ Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace ((X ◁ Y) ≃ₜ (X ◁ Y)) := compactOpenHomeoTopology (X ◁ Y)
  have hprojL : Continuous (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ (joinHomeoEquivProd hinv h).1) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦
      (joinHomeoEquivProd hinv h).1.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ (joinHomeoEquivProd hinv h).1.toContinuousMap) ⁻¹'
          {f : C(X, X) | MapsTo f K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ◁ Y, X ◁ Y) | MapsTo k (inl '' K) (inl '' U ∪ range inr)} := by
      ext h
      obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
      simp only [mem_preimage, mem_ofPred_eq, joinHomeoEquivProd_joinCongr, MapsTo,
        Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hf _ ⟨x, hxK, rfl⟩
        exact Or.inl ⟨f x, hf hxK, rfl⟩
      · intro hf x hxK
        rcases hf ⟨x, hxK, rfl⟩ with ⟨x', hx'U, heq⟩ | ⟨y', heq⟩
        · exact inl_injective heq ▸ hx'U
        · exact absurd heq (inr_ne_inl y' (f x))
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image SierpinskiJoin.continuous_inl)
      (isOpen_union_range_inr hUo)).preimage continuous_induced_dom
  have hprojR : Continuous (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ (joinHomeoEquivProd hinv h).2) := by
    rw [continuous_induced_rng]
    change Continuous (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦
      (joinHomeoEquivProd hinv h).2.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    have heq : (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦ (joinHomeoEquivProd hinv h).2.toContinuousMap) ⁻¹'
          {g : C(Y, Y) | MapsTo g K U} =
        Homeomorph.toContinuousMap ⁻¹'
          {k : C(X ◁ Y, X ◁ Y) | MapsTo k (inr '' K) (inr '' U)} := by
      ext h
      obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
      simp only [mem_preimage, mem_ofPred_eq, joinHomeoEquivProd_joinCongr, MapsTo,
        Homeomorph.coe_toContinuousMap]
      constructor
      · rintro hg _ ⟨y, hyK, rfl⟩
        exact ⟨g y, hg hyK, rfl⟩
      · intro hg y hyK
        obtain ⟨y', hy'U, heq⟩ := hg ⟨y, hyK, rfl⟩
        exact inr_injective heq ▸ hy'U
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image SierpinskiJoin.continuous_inr)
      (isOpen_image_inr hUo)).preimage continuous_induced_dom
  refine ⟨?_, ?_⟩
  · have hcomp : Continuous (fun q : ((X ◁ Y) ≃ₜ (X ◁ Y)) × ((X ◁ Y) ≃ₜ (X ◁ Y)) ↦
        joinCongr ((joinHomeoEquivProd hinv q.1).1.trans (joinHomeoEquivProd hinv q.2).1)
          ((joinHomeoEquivProd hinv q.1).2.trans (joinHomeoEquivProd hinv q.2).2)) :=
      continuous_joinCongr.comp <|
        (CompactOpenHomeoGroup.continuous_comp.comp
          ((hprojL.comp continuous_fst).prodMk (hprojL.comp continuous_snd))).prodMk
        (CompactOpenHomeoGroup.continuous_comp.comp
          ((hprojR.comp continuous_fst).prodMk (hprojR.comp continuous_snd)))
    convert hcomp using 1
    funext ⟨h₁, h₂⟩
    obtain ⟨f₁, g₁, rfl⟩ := exists_joinCongr_of_inv hinv h₁
    obtain ⟨f₂, g₂, rfl⟩ := exists_joinCongr_of_inv hinv h₂
    rw [joinHomeoEquivProd_joinCongr, joinHomeoEquivProd_joinCongr]
    ext z; cases z <;> rfl
  · have hsymm : Continuous (fun h : (X ◁ Y) ≃ₜ (X ◁ Y) ↦
        joinCongr (joinHomeoEquivProd hinv h).1.symm (joinHomeoEquivProd hinv h).2.symm) :=
      continuous_joinCongr.comp <|
        (CompactOpenHomeoGroup.continuous_symm.comp hprojL).prodMk
        (CompactOpenHomeoGroup.continuous_symm.comp hprojR)
    convert hsymm using 1
    funext h
    obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
    rw [joinHomeoEquivProd_joinCongr]
    ext z; cases z <;> rfl

include hinv in
theorem sierpinskiJoin_hfpp_of_left_of_inv [HomeomorphismFixedPointProperty X] :
    HomeomorphismFixedPointProperty (X ◁ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out f
  exact ⟨inl x, congrArg inl hx⟩

include hinv in
theorem sierpinskiJoin_hfpp_of_right_of_inv [HomeomorphismFixedPointProperty Y] :
    HomeomorphismFixedPointProperty (X ◁ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
  obtain ⟨y, hy⟩ := HomeomorphismFixedPointProperty.out g
  exact ⟨inr y, congrArg inr hy⟩

include hinv in
theorem sierpinskiJoin_hfpp_iff_of_inv :
    HomeomorphismFixedPointProperty (X ◁ Y) ↔
      HomeomorphismFixedPointProperty X ∨ HomeomorphismFixedPointProperty Y := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.elim (fun _ ↦ sierpinskiJoin_hfpp_of_left_of_inv hinv)
    fun _ ↦ sierpinskiJoin_hfpp_of_right_of_inv hinv⟩
  by_contra hXY
  push Not at hXY
  exact sierpinskiJoin_not_hfpp_of_both hXY.1 hXY.2 h

include hinv in
theorem sierpinskiJoin_finitelyManyOrbits_reflects_of_inv
    [FinitelyManyOrbitsSpace (X ◁ Y)] :
    FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set, finitelyManyOrbitsSpace_iff_exists_finite_set]
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set] at ‹FinitelyManyOrbitsSpace (X ◁ Y)›
  obtain ⟨S, hSfin, hScov⟩ := ‹∃ S : Set (X ◁ Y), _›
  constructor
  · refine ⟨inl ⁻¹' S, hSfin.preimage inl_injective.injOn, fun x ↦ ?_⟩
    obtain ⟨s, hs, h, hh⟩ := hScov (inl x)
    obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
    cases s with
    | hl x₀ => exact ⟨x₀, hs, f, inl_injective hh⟩
    | hr y₀ => exact absurd hh (inr_ne_inl y₀ (f x) |>.symm |> fun hne ↦ by simp_all)
  · refine ⟨inr ⁻¹' S, hSfin.preimage inr_injective.injOn, fun y ↦ ?_⟩
    obtain ⟨s, hs, h, hh⟩ := hScov (inr y)
    obtain ⟨f, g, rfl⟩ := exists_joinCongr_of_inv hinv h
    cases s with
    | hl x₀ => exact absurd hh (inl_ne_inr x₀ (g y) |>.symm |> fun hne ↦ by simp_all)
    | hr y₀ => exact ⟨y₀, hs, g, inr_injective hh⟩

include hinv in
theorem sierpinskiJoin_not_homogeneous_of_inv [Nonempty X] [Nonempty Y] :
    ¬HomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (inl x : X ◁ Y) (inr y)
  exact sierpinskiJoin_apply_inl_ne_inr_of_inv hinv h x y hh

include hinv in
theorem sierpinskiJoin_not_uniquelyHomogeneous_of_inv [Nonempty X] [Nonempty Y] :
    ¬UniquelyHomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨h, hh, -⟩ := UniquelyHomogeneousSpace.out (inl x : X ◁ Y) (inr y)
  exact sierpinskiJoin_apply_inl_ne_inr_of_inv hinv h x y hh

include hinv in
theorem sierpinskiJoin_not_openOrbits_of_inv [Nonempty X] [Nonempty Y] :
    ¬OpenOrbitsSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have ho : IsOpen {z : X ◁ Y | ∃ h : (X ◁ Y) ≃ₜ (X ◁ Y), h (inl x) = z} :=
    OpenOrbitsSpace.out (inl x : X ◁ Y)
  have hmem : inr y ∈ {z : X ◁ Y | ∃ h : (X ◁ Y) ≃ₜ (X ◁ Y), h (inl x) = z} :=
    range_inr_subset_of_isOpen ho ⟨x, Homeomorph.refl _, rfl⟩ (mem_range_self y)
  obtain ⟨h, hh⟩ := hmem
  exact sierpinskiJoin_apply_inl_ne_inr_of_inv hinv h x y hh

include hinv in
theorem sierpinskiJoin_not_slh_of_inv [Nonempty X] [Nonempty Y] :
    ¬StronglyLocallyHomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨U, hUo, hxU, -, hU⟩ :=
    StronglyLocallyHomogeneousSpace.out (inl x : X ◁ Y) univ isOpen_univ (mem_univ _)
  have hyU : inr y ∈ U := range_inr_subset_of_isOpen hUo ⟨x, hxU⟩ (mem_range_self y)
  obtain ⟨h, hh, -⟩ := hU (inl x) hxU (inr y) hyU
  exact sierpinskiJoin_apply_inl_ne_inr_of_inv hinv h x y hh

include hinv in
theorem sierpinskiJoin_not_cdh_of_inv [Nonempty X] [Nonempty Y] [SeparableSpace Y] :
    ¬CountableDenseHomogeneousSpace (X ◁ Y) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense Y
  have hD₀ne : D₀.Nonempty := by
    obtain ⟨y', -, hy'⟩ := hD₀d.inter_open_nonempty univ isOpen_univ ⟨y, mem_univ _⟩
    exact ⟨y', hy'⟩
  let D₁ : Set (X ◁ Y) := inr '' D₀
  let D₂ : Set (X ◁ Y) := insert (inl x) D₁
  have hD₁d : Dense D₁ := by
    refine dense_iff_inter_open.2 fun W hW hWne ↦ ?_
    obtain ⟨z, hzW⟩ := hWne
    cases z with
    | hl x' =>
      obtain ⟨y', hy'⟩ := hD₀ne
      exact ⟨inr y', range_inr_subset_of_isOpen hW ⟨x', hzW⟩ ⟨y', rfl⟩, ⟨y', hy', rfl⟩⟩
    | hr y' =>
      obtain ⟨y'', hy''W, hy''⟩ := hD₀d.inter_open_nonempty (inr ⁻¹' W) hW.2.1 ⟨y', hzW⟩
      exact ⟨inr y'', hy''W, ⟨y'', hy'', rfl⟩⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ D₂
    (hD₀c.image inr) hD₁d ((hD₀c.image inr).insert _) (hD₁d.mono (subset_insert _ _))
  have hinl : inl x ∈ h '' D₁ := hh.symm ▸ mem_insert _ _
  obtain ⟨_, ⟨y', _, rfl⟩, hxy⟩ := hinl
  have := (Homeomorph.symm_apply_eq h).2 hxy.symm
  exact sierpinskiJoin_apply_inl_ne_inr_of_inv hinv h.symm x y' this

end InvariantTransfers

/-! ### Specializations for `R0Space X` and `R0Space Y` -/

theorem sierpinskiJoin_rigid_of_r0_left [R0Space X] [RigidSpace X] [RigidSpace Y] :
    RigidSpace (X ◁ Y) :=
  sierpinskiJoin_rigid_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_rigid_of_r0_right [R0Space Y] [RigidSpace X] [RigidSpace Y] :
    RigidSpace (X ◁ Y) :=
  sierpinskiJoin_rigid_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_finiteHomeo_of_r0_left [R0Space X] [FiniteHomeomorphismGroup X]
    [FiniteHomeomorphismGroup Y] : FiniteHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_finiteHomeo_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_finiteHomeo_of_r0_right [R0Space Y] [FiniteHomeomorphismGroup X]
    [FiniteHomeomorphismGroup Y] : FiniteHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_finiteHomeo_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_countableHomeo_of_r0_left [R0Space X] [CountableHomeomorphismGroup X]
    [CountableHomeomorphismGroup Y] : CountableHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_countableHomeo_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_countableHomeo_of_r0_right [R0Space Y] [CountableHomeomorphismGroup X]
    [CountableHomeomorphismGroup Y] : CountableHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_countableHomeo_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_abelian_of_r0_left [R0Space X] [AbelianHomeomorphismGroup X]
    [AbelianHomeomorphismGroup Y] : AbelianHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_abelian_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_abelian_of_r0_right [R0Space Y] [AbelianHomeomorphismGroup X]
    [AbelianHomeomorphismGroup Y] : AbelianHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_abelian_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_torsion_of_r0_left [R0Space X] [TorsionHomeomorphismGroup X]
    [TorsionHomeomorphismGroup Y] : TorsionHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_torsion_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_torsion_of_r0_right [R0Space Y] [TorsionHomeomorphismGroup X]
    [TorsionHomeomorphismGroup Y] : TorsionHomeomorphismGroup (X ◁ Y) :=
  sierpinskiJoin_torsion_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_compactOpenHomeoGroup_of_r0_left [R0Space X] [CompactOpenHomeoGroup X]
    [CompactOpenHomeoGroup Y] : CompactOpenHomeoGroup (X ◁ Y) :=
  sierpinskiJoin_compactOpenHomeoGroup_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_compactOpenHomeoGroup_of_r0_right [R0Space Y] [CompactOpenHomeoGroup X]
    [CompactOpenHomeoGroup Y] : CompactOpenHomeoGroup (X ◁ Y) :=
  sierpinskiJoin_compactOpenHomeoGroup_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_hfpp_of_left_of_r0_left [R0Space X]
    [HomeomorphismFixedPointProperty X] : HomeomorphismFixedPointProperty (X ◁ Y) :=
  sierpinskiJoin_hfpp_of_left_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_hfpp_of_right_of_r0_left [R0Space X]
    [HomeomorphismFixedPointProperty Y] : HomeomorphismFixedPointProperty (X ◁ Y) :=
  sierpinskiJoin_hfpp_of_right_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_hfpp_of_left_of_r0_right [R0Space Y]
    [HomeomorphismFixedPointProperty X] : HomeomorphismFixedPointProperty (X ◁ Y) :=
  sierpinskiJoin_hfpp_of_left_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_hfpp_of_right_of_r0_right [R0Space Y]
    [HomeomorphismFixedPointProperty Y] : HomeomorphismFixedPointProperty (X ◁ Y) :=
  sierpinskiJoin_hfpp_of_right_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_left [R0Space X]
    [FinitelyManyOrbitsSpace (X ◁ Y)] :
    FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y :=
  sierpinskiJoin_finitelyManyOrbits_reflects_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_finitelyManyOrbits_reflects_of_r0_right [R0Space Y]
    [FinitelyManyOrbitsSpace (X ◁ Y)] :
    FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y :=
  sierpinskiJoin_finitelyManyOrbits_reflects_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_not_homogeneous_of_r0_left [R0Space X] [Nonempty X] [Nonempty Y] :
    ¬HomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_homogeneous_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_not_homogeneous_of_r0_right [R0Space Y] [Nonempty X] [Nonempty Y] :
    ¬HomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_homogeneous_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_not_uniquelyHomogeneous_of_r0_left [R0Space X] [Nonempty X] [Nonempty Y] :
    ¬UniquelyHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_uniquelyHomogeneous_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_not_uniquelyHomogeneous_of_r0_right [R0Space Y] [Nonempty X] [Nonempty Y] :
    ¬UniquelyHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_uniquelyHomogeneous_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_not_openOrbits_of_r0_left [R0Space X] [Nonempty X] [Nonempty Y] :
    ¬OpenOrbitsSpace (X ◁ Y) :=
  sierpinskiJoin_not_openOrbits_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_not_openOrbits_of_r0_right [R0Space Y] [Nonempty X] [Nonempty Y] :
    ¬OpenOrbitsSpace (X ◁ Y) :=
  sierpinskiJoin_not_openOrbits_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_not_slh_of_r0_left [R0Space X] [Nonempty X] [Nonempty Y] :
    ¬StronglyLocallyHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_slh_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_not_slh_of_r0_right [R0Space Y] [Nonempty X] [Nonempty Y] :
    ¬StronglyLocallyHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_slh_of_inv sierpinskiJoin_preserves_inl_of_r0_right

theorem sierpinskiJoin_not_cdh_of_r0_left [R0Space X] [Nonempty X] [Nonempty Y]
    [SeparableSpace Y] : ¬CountableDenseHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_cdh_of_inv sierpinskiJoin_preserves_inl_of_r0_left

theorem sierpinskiJoin_not_cdh_of_r0_right [R0Space Y] [Nonempty X] [Nonempty Y]
    [SeparableSpace Y] : ¬CountableDenseHomogeneousSpace (X ◁ Y) :=
  sierpinskiJoin_not_cdh_of_inv sierpinskiJoin_preserves_inl_of_r0_right

end TopologyByExample.HomeoGroups
