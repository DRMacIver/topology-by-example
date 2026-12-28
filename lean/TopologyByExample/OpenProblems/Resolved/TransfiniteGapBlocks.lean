/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSuspend
import Mathlib.Tactic

/-!
# Compact stages with arbitrarily many additional interval factors

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Gap (Eucl)

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- An obstruction on a compact space mapping to the time cylinder. -/
def Block (f : X → Z) (v : Fin n → X → I) :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧
    ∃ e : Y → X × I, Continuous e ∧ Test (cyl f ∘ e) (fun i y ↦ v i (e y).1)

/-- Move the extra free interval past the time coordinate. -/
theorem Block.next {f : X → Z} {v : Fin n → X → I} (h : Block f v)
    (hf : Continuous f) (hv : ∀ i, Continuous (v i)) :
    Block (f ∘ Prod.fst) (front v) := by
  obtain ⟨Y,t,hc,e,he,ht⟩ := h
  let d : Y × I → (X × I) × I := fun y ↦ (((e y.1).1,y.2),(e y.1).2)
  refine ⟨Y × I,inferInstance,inferInstance,d,?_,?_⟩
  · unfold d
    fun_prop
  have hw : (fun i y ↦ front v i (d y).1) = front (fun i y ↦ v i (e y).1) := by
    funext i y
    cases i using Fin.cases with
    | zero => rfl
    | succ i => simp [d,front]
  rw [hw]
  exact ht.longer ((cc hf).comp he) (fun i ↦ (hv i).comp he.fst)

/-- Install the finite tests before adjoining the free factors. -/
theorem cylinders (n k : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Z) (v : Fin k → X → I),
      CompactSpace X ∧ Eucl X ∧ Continuous f ∧ (∀ i, Continuous (v i)) ∧
      (∀ i < n, Split f n i) ∧ Block f v := by
  induction k with
  | zero =>
    obtain ⟨X,t,f,hc,he,hf,hk,hs⟩ := install n n
    refine ⟨X,t,f,Fin.elim0,hc,he,hf.cont,fun i ↦ Fin.elim0 i,hs,
      X × I,inferInstance,inferInstance,id,continuous_id,?_⟩
    have e : (fun (i : Fin 0) (x : X × I) ↦ (Fin.elim0 i : X → I) x.1) = Fin.elim0 :=
      funext fun i ↦ Fin.elim0 i
    rw [show (fun (i : Fin 0) (x : X × I) ↦ (Fin.elim0 i : X → I) (id x).1) = Fin.elim0 from e]
    exact test_zero hf.cont hk
  | succ k ih =>
    obtain ⟨X,t,f,v,hc,he,hf,hv,hs,ht⟩ := ih
    exact ⟨X × I,inferInstance,f ∘ Prod.fst,front v,inferInstance,he.prod (Eucl.real.sub _),
      hf.comp continuous_fst,front_cont hv,fun i hi ↦ (hs i hi).comp continuous_fst,
      ht.next hf hv⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
