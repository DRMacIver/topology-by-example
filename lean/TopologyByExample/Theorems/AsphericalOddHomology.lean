/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSingularChains
import TopologyByExample.Theorems.PathComponentTorsion
import all TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.CyclicRetractHomology
import Mathlib.GroupTheory.FiniteAbelian.Basic

/-!
# Odd homology of aspherical spaces with abelian fundamental groups

If a finitely generated abelian group has torsion, a nontrivial finite
cyclic group splits off. Detect the resulting odd homology in the
corresponding path component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains HighLeverage

universe u

private theorem of_no_cyclic_retract {G : Type u} [CommGroup G] [Group.FG G]
    (h : ∀ (C : Type u) [CommGroup C] [Finite C] [Nontrivial C] (i : C →* G) (r : G →* C),
      (∀ c, r (i c) = c) → ∀ g : C, (∀ t : C, t ∈ Submonoid.powers g) → False)
    (a : G) (m : ℕ) (hm : m ≠ 0) (ha : a ^ m = 1) : a = 1 := by
  classical
  obtain ⟨ι, J, _, _, p, hp, e, ⟨E⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  apply E.injective
  rw [map_one]
  apply Prod.ext
  · funext j
    have he := congrArg (fun w ↦ (E w).1 j) ha
    simp only [map_pow, map_one, Prod.fst_one, Pi.one_apply] at he
    change ((E a).1 j).toAdd = (0 : ℤ)
    change m • ((E a).1 j).toAdd = 0 at he
    exact nsmul_right_injective hm (he.trans (smul_zero m).symm)
  funext k
  let B (j : ι) := Multiplicative (ZMod (p j ^ e j))
  have : NeZero (p k ^ e k) := ⟨pow_ne_zero _ (hp k).ne_zero⟩
  change (E a).2 k = 1
  by_contra hk
  have : Nontrivial (B k) := ⟨(E a).2 k, 1, hk⟩
  let C := ULift.{u} (B k)
  let i : C →* G :=
    { toFun := fun b ↦ E.symm (1, MonoidHom.mulSingle B k b.down)
      map_one' := by simp
      map_mul' := fun b c ↦ by
        rw [← map_mul, Prod.mk_mul_mk, one_mul]
        exact congrArg (fun a ↦ E.symm (1, a)) ((MonoidHom.mulSingle B k).map_mul b.down c.down) }
  let r : G →* C :=
    { toFun := fun w ↦ ULift.up ((E w).2 k)
      map_one' := by simp; rfl
      map_mul' := fun a b ↦ by simp; rfl }
  have hr (b : C) : r (i b) = b := by simp [r, i]; rfl
  refine h C i r hr (ULift.up (Multiplicative.ofAdd 1)) fun t ↦ ?_
  refine ⟨t.down.toAdd.val, ?_⟩
  apply ULift.ext
  change t.down.toAdd.val • (1 : ZMod (p k ^ e k)) = t.down.toAdd
  rw [nsmul_eq_mul, mul_one, ZMod.natCast_zmod_val]

variable {X : Type u} [TopologicalSpace X]

private theorem component_vanishing (x : X) {m : ℕ}
    [Subsingleton (SingularHomology ℤ X (m + 1))] :
    Subsingleton (SingularHomology ℤ (pathComponent x) (m + 1)) := by
  suffices Subsingleton (ConcreteHSucc ℤ (pathComponent x) m) from
    (singularHomologySuccEquivConcrete ℤ (pathComponent x) m).injective.subsingleton
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ b
  rw [concreteHSucc_mk_eq_iff]
  have hz : concreteBoundary ℤ X m (chainIncl x (m + 1) (a.val - b.val)) = 0 := by
    rw [chainIncl, ← LinearMap.comp_apply, concreteBoundary_comp_mapChain,
      LinearMap.comp_apply, map_sub, LinearMap.mem_ker.mp a.property,
      LinearMap.mem_ker.mp b.property, sub_self, map_zero]
  obtain ⟨w, hw⟩ := CWComplexes.concrete_boundary_exists _ hz
  refine ⟨chainProj x (m + 2) w, ?_⟩
  rw [← LinearMap.comp_apply, concreteBoundary_comp_chainProj, LinearMap.comp_apply, hw,
    ← LinearMap.comp_apply, chainProj_comp_chainIncl, LinearMap.id_apply]

/-- If one odd integral homology group vanishes, every finitely generated
abelian fundamental group of an aspherical space is torsion-free. -/
theorem torsionFree_of_odd_vanishing [AsphericalSpace X] (m : ℕ) (hm : Even m)
    (hv : Subsingleton (SingularHomology ℤ X (m + 1)))
    (x : X) [Group.FG (FundamentalGroup X x)]
    (hc : ∀ a b : FundamentalGroup X x, a * b = b * a)
    (a : FundamentalGroup X x) (n : ℕ) (hn : n ≠ 0) (ha : a ^ n = 1) : a = 1 := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hc }
  refine of_no_cyclic_retract ?_ a n hn ha
  intro C _ _ _ i r hr g hg
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  apply of_marked_chains (Y := pathComponent x) ⟨x, mem_pathComponent_self x⟩
    (fundamentalGroupPathComponentEquiv x).symm
  intro A _ _ d dd de h0 hp π onto orb proj
  exact odd_homology_of_cyclic_retract i r hr g hg A d dd de h0 hp π onto orb proj m hm
    (component_vanishing x)

/-- An aspherical space with abelian fundamental groups and finitely generated
total integral homology has torsion-free fundamental groups. -/
theorem torsionFree_of_fg_homology [AsphericalSpace X] [h : AbelianFundamentalGroupSpace X]
    [hf : FinitelyGeneratedHomologySpace X] : TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨N, hN⟩ := hf.bounded
  constructor
  intro x
  have hfg : FinitelyGeneratedFundamentalGroupSpace X :=
    abelianFundamentalGroup_finitelyGeneratedHomology_implies_finitelyGeneratedFundamentalGroup
  have := hfg.out x
  exact torsionFree_of_odd_vanishing (N + N) ⟨N, rfl⟩ (hN _ (by omega)) x (h.out x)

end TopologyByExample.AveragedCones
