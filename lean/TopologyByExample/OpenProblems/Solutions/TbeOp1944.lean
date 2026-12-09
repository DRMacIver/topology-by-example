/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1944.CountableDecomposition
public import TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

/-!
# TBE-OP-1944: every abelian group has a precompact sequential Hausdorff group topology

We prove `ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology`
(Arhangel'skii–Tkachenko, *Topological groups and related structures*, Open Problem 9.12.13):
every infinite abelian group admits a precompact, sequential, Hausdorff topological group
topology. The answer is affirmative, and the hypothesis that the group is infinite is not needed.

The result is Theorem 3.6 of M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019): every
abelian group admits a precompact Fréchet–Urysohn Hausdorff group topology. Tkachenko embeds the
group in its divisible hull, which by the structure theorem for divisible groups is a direct sum
of copies of `ℚ` and of Prüfer groups; each summand is a subgroup of the circle, so the hull is
identified with the σ-product (the finitely supported elements) of a product of circles. The
σ-product is precompact and, by Arhangel'skii–Tkachenko, Corollary 1.6.33, Fréchet–Urysohn, and
the group inherits both properties.

Our proof follows the same plan with two departures.

* Instead of the structure theorem we use only that every abelian group embeds in a direct sum
  of countable abelian groups (proved in `TbeOp1944.CountableDecomposition` from a maximal
  independent family of countable divisible subgroups of a divisible group). Each countable abelian
  group `C` embeds in the compact metrizable group `C → AddCircle (1 : ℝ)`, through countably many
  characters that separate its points. The group thus embeds in the σ-product of a product of
  compact metrizable groups.
* Instead of quoting Corollary 1.6.33 we prove directly that a topology induced by a map into a
  σ-product of first-countable spaces is Fréchet–Urysohn (`TbeOp1944.SigmaProduct`).

The topology on the group is the one induced by this embedding; precompactness comes from the
compactness of the product.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944

open TopologyByExample.OpenProblems

/-- The inclusion `ℚ ⧸ ℤ → ℝ ⧸ ℤ`. -/
noncomputable def ratCircleToRealCircle : AddCircle (1 : ℚ) →+ AddCircle (1 : ℝ) :=
  QuotientAddGroup.lift _ ((QuotientAddGroup.mk' _).comp (Rat.castHom ℝ).toAddMonoidHom)
    (by
      rintro _ ⟨n, rfl⟩
      exact (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨n, by simp⟩)

/-- The inclusion `ℚ ⧸ ℤ → ℝ ⧸ ℤ` is injective. -/
theorem ratCircleToRealCircle_injective : Function.Injective ratCircleToRealCircle := by
  rw [injective_iff_map_eq_zero]
  intro q hq
  induction q using QuotientAddGroup.induction_on with
  | H r =>
    have h : ((r : ℝ) : AddCircle (1 : ℝ)) = 0 := hq
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).1 h
    refine (AddCircle.coe_eq_zero_iff (p := (1 : ℚ))).2 ⟨n, ?_⟩
    have hn' : ((n : ℚ) : ℝ) = (r : ℝ) := by simpa using hn
    simpa using (Rat.cast_injective hn' : (n : ℚ) = r)

/-- A character of `C` nonzero at `c` when `c ≠ 0`. -/
noncomputable def separatingCharacter {C : Type*} [AddCommGroup C] (c : C) :
    CharacterModule C :=
  open scoped Classical in
  if h : c = 0 then 0 else (CharacterModule.exists_character_apply_ne_zero_of_ne_zero h).choose

/-- The separating character of a nonzero element does not vanish at it. -/
theorem separatingCharacter_apply_self {C : Type*} [AddCommGroup C] {c : C} (h : c ≠ 0) :
    separatingCharacter c c ≠ 0 := by
  classical
  simp only [separatingCharacter, h, ↓reduceDIte]
  exact (CharacterModule.exists_character_apply_ne_zero_of_ne_zero h).choose_spec

/-- An abelian group `C` maps to `C → ℝ ⧸ ℤ` by evaluating the separating characters. -/
noncomputable def toCirclePower (C : Type*) [AddCommGroup C] : C →+ (C → AddCircle (1 : ℝ)) where
  toFun x c := ratCircleToRealCircle (separatingCharacter c x)
  map_zero' := funext fun c => by simp
  map_add' x y := funext fun c => by simp

/-- The map `toCirclePower` is injective. -/
theorem toCirclePower_injective (C : Type*) [AddCommGroup C] :
    Function.Injective (toCirclePower C) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  by_contra h
  have h1 : ratCircleToRealCircle (separatingCharacter x x) = 0 := congr_fun hx x
  rw [map_eq_zero_iff _ ratCircleToRealCircle_injective] at h1
  exact separatingCharacter_apply_self h h1

/-- **Tkachenko's Theorem 3.6.** Every abelian group admits a precompact Hausdorff
Fréchet–Urysohn group topology. -/
theorem exists_precompact_t2_frechetUrysohn (G : Type*) [CommGroup G] :
    ∃ t : TopologicalSpace G,
      @IsPrecompactGroup G _ t ∧ @T2Space G t ∧ @FrechetUrysohnSpace G t := by
  have : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  obtain ⟨I, C, _, _, f, hf⟩ :=
    CountableDecomposition.exists_injective_directSum (Additive G)
  let E : Additive G →+ ∀ i, (C i → AddCircle (1 : ℝ)) :=
    { toFun := fun a i => toCirclePower (C i) (f a i)
      map_zero' := funext fun i => by simp
      map_add' := fun a b => funext fun i => by simp }
  have hE : Function.Injective E := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    apply hf
    rw [map_zero]
    ext i
    have h1 : toCirclePower (C i) (f a i) = 0 := congr_fun ha i
    rw [map_eq_zero_iff _ (toCirclePower_injective (C i))] at h1
    simp [h1]
  have hsupp : ∀ g : G, {i | E (Additive.ofMul g) i ≠ 0}.Finite := by
    intro g
    refine (DFinsupp.finite_support (show Π₀ i, C i from f (Additive.ofMul g))).subset ?_
    intro i hi h0
    apply hi
    change toCirclePower (C i) (f (Additive.ofMul g) i) = 0
    rw [show f (Additive.ofMul g) i = 0 from h0, map_zero]
  let t : TopologicalSpace G :=
    TopologicalSpace.induced (fun g => E (Additive.ofMul g)) inferInstance
  refine ⟨t, SigmaProduct.isPrecompactGroup_induced E, ?_,
    SigmaProduct.frechetUrysohnSpace_induced _ hsupp⟩
  exact @T2Space.of_injective_continuous G _ t _ _ _ (hE.comp Additive.ofMul.injective)
    continuous_induced_dom

/-- **TBE-OP-1944** holds: every infinite abelian group admits a precompact sequential Hausdorff
topological group topology. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology := by
  intro G _ _
  obtain ⟨t, h1, h2, h3⟩ := exists_precompact_t2_frechetUrysohn G
  exact ⟨t, h1, h2, @FrechetUrysohnSpace.to_sequentialSpace G t h3⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1944
