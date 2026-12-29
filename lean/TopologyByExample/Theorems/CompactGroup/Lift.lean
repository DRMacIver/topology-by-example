/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homotopy.Lifting
import TopologyByExample.Theorems.SparseTwin031

/-!
# Lifting a topological group structure along a simply connected cover

Choose a point over the identity. Multiplication and inversion lift uniquely
with this choice of basepoint. The group laws follow by comparing lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology

namespace TopologyByExample

/-- A simply connected, locally path-connected covering space of a space
admitting a compatible topological group structure also admits one. -/
public theorem admitsTopologicalGroupStructure_of_covering
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X]
    {p : X → Y} (hp : IsCoveringMap p) (hs : Surjective p)
    (hG : AdmitsTopologicalGroupStructure Y) : AdmitsTopologicalGroupStructure X := by
  obtain ⟨_, _⟩ := hG.out
  obtain ⟨e, he⟩ := hs 1
  have : SimplyConnectedSpace (X × X) :=
    CWComplexes.prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩
  let m : C(X × X, Y) := ⟨fun z ↦ p z.1 * p z.2, (hp.continuous.comp continuous_fst).mul
    (hp.continuous.comp continuous_snd)⟩
  let i : C(X, Y) := ⟨fun x ↦ (p x)⁻¹, hp.continuous.inv⟩
  obtain ⟨M, ⟨hMe, hM⟩, -⟩ :=
    hp.existsUnique_continuousMap_lifts m (e, e) e (by simp [m, he])
  obtain ⟨I, ⟨hIe, hI⟩, -⟩ :=
    hp.existsUnique_continuousMap_lifts i e e (by simp [i, he])
  have hm (x y : X) : p (M (x, y)) = p x * p y := congrFun hM (x, y)
  have hi (x : X) : p (I x) = (p x)⁻¹ := congrFun hI x
  have hleft : (fun x ↦ M (e, x)) = id := by
    refine hp.eq_of_comp_eq (M.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_id (funext fun x ↦ ?_) e hMe
    simp only [comp_apply, hm, he, one_mul, id_eq]
  have hright : (fun x ↦ M (x, e)) = id := by
    refine hp.eq_of_comp_eq (M.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_id (funext fun x ↦ ?_) e hMe
    simp only [comp_apply, hm, he, mul_one, id_eq]
  have hinv : (fun x ↦ M (I x, x)) = fun _ ↦ e := by
    refine hp.eq_of_comp_eq (M.continuous.comp (I.continuous.prodMk continuous_id))
      continuous_const (funext fun x ↦ ?_) e ?_
    · simp only [comp_apply, hm, hi, inv_mul_cancel, he]
    · rw [hIe, hMe]
  have hassoc : (fun z : X × X × X ↦ M (M (z.1, z.2.1), z.2.2)) =
      fun z ↦ M (z.1, M (z.2.1, z.2.2)) := by
    refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun z ↦ ?_) (e, e, e) ?_
    · simp only [comp_apply, hm, mul_assoc]
    · change M (M (e, e), e) = M (e, M (e, e))
      rw [hMe]
  let _ : Group X :=
    { one := e
      mul := fun x y ↦ M (x, y)
      inv := I
      one_mul := congrFun hleft
      mul_one := congrFun hright
      mul_assoc := fun x y z ↦ congrFun hassoc (x, y, z)
      inv_mul_cancel := congrFun hinv }
  exact ⟨inferInstance, { continuous_mul := M.continuous, continuous_inv := I.continuous }⟩

end TopologyByExample
