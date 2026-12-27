/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeHomotopy

/-!
# Detecting fundamental group classes by coordinate projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y) {x : X}

/-- Project the fundamental group at the origin to all its factors. -/
def projection (hx : M.f x = 0) : FundamentalGroup X x →* (D → FundamentalGroup Y 0) :=
  MonoidHom.pi fun i ↦ FundamentalGroup.mapOfEq (M.coord i) (congrFun hx i)

/-- Project a representative path. -/
def projectLoop (hx : M.f x = 0) (p : Path x x) (i : D) : Path (0 : Y) 0 :=
  (p.map (M.eval i)).cast (congrFun hx i).symm (congrFun hx i).symm

theorem projectLoop_apply (hx : M.f x = 0) (p : Path x x) (i : D) (t : I) :
    M.projectLoop hx p i t = M.f (p t) i := rfl

theorem projection_path (hx : M.f x = 0) (p : Path x x) (i : D) :
    M.projection hx (FundamentalGroup.fromPath ⟦p⟧) i =
    FundamentalGroup.fromPath ⟦M.projectLoop hx p i⟧ :=
  FundamentalGroup.mapOfEq_apply (M.coord i) (congrFun hx i) _

theorem projection_injective [T1Space Y] (hx : M.f x = 0) :
    Injective (M.projection hx) := by
  apply (injective_iff_map_eq_one _).mpr
  rintro ⟨a⟩
  refine Quotient.inductionOn a fun p hp ↦ ?_
  have he (i) : (M.projectLoop hx p i).Homotopic (Path.refl 0) := by
    have h := congrFun hp i
    change M.projection hx (FundamentalGroup.fromPath ⟦p⟧) i = 1 at h
    rw [projection_path] at h
    exact Quotient.exact (congrArg FundamentalGroup.toPath h)
  have h : p.Homotopic (Path.refl x) := M.contract hx (p := p.toContinuousMap)
    (A := {0, 1}) he
  exact congrArg FundamentalGroup.fromPath (Quotient.sound h)

theorem projection_small [T1Space Y] (hx : M.f x = 0) (a : FundamentalGroup X x) :
    (mulSupport (M.projection hx a)).Countable := by
  rcases a with ⟨a⟩
  refine Quotient.inductionOn a fun p ↦ ?_
  obtain ⟨S, hs, hu⟩ := M.support_of_map p.toContinuousMap
  refine hs.mono fun i hi ↦ by_contra fun hn ↦ hi ?_
  rw [show M.projection hx _ i = _ from M.projection_path hx p i]
  have h : M.projectLoop hx p i = Path.refl 0 :=
    Path.ext (funext fun t ↦ notMem_support.mp (mt (@hu t i) hn))
  rw [h]
  rfl

include M in
/-- A torsion-free fundamental group in the factor gives the same
conclusion in every homogeneous intermediate space. -/
theorem torsion_free [T1Space Y] [TorsionFreeFundamentalGroupSpace Y]
    [HomogeneousSpace X] : TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨z, hz⟩ := M.origin
  refine ⟨fun x a n hn ha ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  let h : M.f (e x) = 0 := he.symm ▸ hz
  let f := Homeomorph.fundamentalGroupMulEquiv e x
  apply f.injective
  rw [map_one]
  apply M.projection_injective h
  rw [map_one]
  funext i
  apply TorsionFreeFundamentalGroupSpace.out 0 _ n hn
  have hp : (M.projection h (f a)) ^ n = 1 := by rw [← map_pow, ← map_pow, ha, map_one, map_one]
  exact congrFun hp i

end Model

end TopologyByExample.SparseCube
