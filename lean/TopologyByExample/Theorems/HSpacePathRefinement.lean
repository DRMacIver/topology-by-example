/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathRefinement
import TopologyByExample.Theorems.SimplexMaps
import Mathlib.Topology.Homotopy.HSpaces

/-!
# H-space operations and homology on refined path components

Refine the topology of a path connected space by the path components
of open sets. Maps out of locally path connected spaces lift. Thus
multiplication and the two unit homotopies lift, and vanishing of
singular homology is preserved because all singular simplices lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory Topology
open scoped unitInterval HSpaces

namespace TopologyByExample.LocalOrderCover

variable {X : Type*} [TopologicalSpace X]

/-- Local homotopy of parallel paths passes to the refined path components. -/
theorem layer_paths (hs : CWComplexes.SemilocallySimple X) (x : X) :
    CWComplexes.SemilocallySimple (Layer x) := by
  intro y
  obtain ⟨U, ho, hy, hu⟩ := hs (down x y)
  refine ⟨_, ho.preimage (down x).continuous, hy, ?_⟩
  intro a b p q hp hq
  exact layer_homotopic (hu _ _ hp hq)

variable [PathConnectedSpace X] (x : X)

/-- On a path connected space the identity to the finer topology is continuous
on each singular simplex. -/
theorem layer_homology {n : ℕ} (h : Subsingleton (SingularHomology ℤ X n)) :
    Subsingleton (SingularHomology ℤ (Layer x) n) := by
  let f : X → Layer x := fun y ↦ ⟨y, PathConnectedSpace.joined x y⟩
  have hf : ContinuousGeneratedBy SimplexMaps.Simplex f := by
    intro m c
    have := SimplexMaps.locallyPathConnected m
    exact continuous_iff.mpr c.continuous
  have hd : ContinuousGeneratedBy SimplexMaps.Simplex (down x) :=
    (down x).continuous.continuousGeneratedBy
  have he := (SimplexMaps.homologyMap_comp ℤ hf hd n).symm
  have hh : SimplexMaps.homologyMap ℤ hd n ≫ SimplexMaps.homologyMap ℤ hf n = 𝟙 _ := by
    rw [he]
    exact SimplexMaps.homologyMap_id ℤ n
  refine ⟨fun a b ↦ ?_⟩
  have eq := congrArg (SimplexMaps.homologyMap ℤ hf n)
    (Subsingleton.elim (SimplexMaps.homologyMap ℤ hd n a)
      (SimplexMaps.homologyMap ℤ hd n b))
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, hh,
    ConcreteCategory.id_apply, ConcreteCategory.id_apply] at eq
  exact eq

/-- The multiplication of an H-space and its unit homotopies lift to the
locally path connected refinement. -/
@[instance_reducible] noncomputable def layerHSpace [HSpace X] : HSpace (Layer x) where
  e := ⟨HSpace.e, PathConnectedSpace.joined _ _⟩
  hmul := ⟨fun p ↦ ⟨p.1.val ⋀ p.2.val, PathConnectedSpace.joined _ _⟩,
    continuous_iff.mpr (HSpace.hmul.continuous.comp
      (((down x).continuous.comp continuous_fst).prodMk
        ((down x).continuous.comp continuous_snd)))⟩
  hmul_e_e := down_injective x HSpace.hmul_e_e
  eHmul := by
    have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    exact {
      toFun p := ⟨HSpace.eHmul (p.1, p.2.val), PathConnectedSpace.joined _ _⟩
      continuous_toFun := continuous_iff.mpr (HSpace.eHmul.continuous.comp
        (continuous_fst.prodMk ((down x).continuous.comp continuous_snd)))
      map_zero_left y := down_injective x (HSpace.eHmul.apply_zero y.val)
      map_one_left y := down_injective x (HSpace.eHmul.apply_one y.val)
      prop' t y h := down_injective x (HSpace.eHmul.prop' t y.val (congrArg (down x) h))
    }
  hmulE := by
    have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    exact {
      toFun p := ⟨HSpace.hmulE (p.1, p.2.val), PathConnectedSpace.joined _ _⟩
      continuous_toFun := continuous_iff.mpr (HSpace.hmulE.continuous.comp
        (continuous_fst.prodMk ((down x).continuous.comp continuous_snd)))
      map_zero_left y := down_injective x (HSpace.hmulE.apply_zero y.val)
      map_one_left y := down_injective x (HSpace.hmulE.apply_one y.val)
      prop' t y h := down_injective x (HSpace.hmulE.prop' t y.val (congrArg (down x) h))
    }

end TopologyByExample.LocalOrderCover
