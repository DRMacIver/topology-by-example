/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Algebra.Group.Action.Pi

/-!
# Finite powers of regular coverings

For a finite index set the product of small sheets is a neighbourhood.
It separates translates by the product group coordinate by coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.FlatBundle

variable {Γ U X : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] {p : U → X}

/-- A finite Cartesian power of a regular covering is a regular covering. -/
theorem powerCover (ι : Type) [Finite ι] (hp : IsQuotientCoveringMap p Γ) :
    IsQuotientCoveringMap (Pi.map (fun _ : ι ↦ p)) (ι → Γ) where
  toIsQuotientMap :=
    (IsOpenMap.piMap (fun _ ↦ hp.isCoveringMap.isOpenMap)
      (.of_forall fun _ ↦ hp.surjective)).isQuotientMap
      (.piMap fun _ ↦ hp.continuous) (.piMap fun _ ↦ hp.surjective)
  continuous_const_smul a :=
    continuous_pi fun i ↦ (hp.continuous_const_smul (a i)).comp (continuous_apply i)
  apply_eq_iff_mem_orbit := by
    intro x y
    constructor
    · intro h
      have he (i : ι) : ∃ g : Γ, g • y i = x i :=
        hp.apply_eq_iff_mem_orbit.mp (congrFun h i)
      choose g hg using he
      exact ⟨g, funext hg⟩
    rintro ⟨g, rfl⟩
    exact funext fun i ↦ hp.map_smul (g i)
  disjoint x := by
    choose S hs hS using fun i ↦ hp.disjoint (x i)
    refine ⟨univ.pi S, set_pi_mem_nhds (finite_univ) (fun i _ ↦ hs i), ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, h⟩
    exact funext fun i ↦ hS i (g i) ⟨_, ⟨y i, hy i trivial, rfl⟩, h i trivial⟩

end TopologyByExample.FlatBundle
