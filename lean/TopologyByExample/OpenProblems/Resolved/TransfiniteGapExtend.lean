/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapVolume
import Mathlib.Tactic

/-!
# Iterated signed products and their restrictions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type} {n : ℕ}

/-- Add the cuts belonging to a finite list of interval coordinates. -/
def sweep : {m : ℕ} → (Fin m → X → F) → Raw X → Raw X
  | 0, _, a => a
  | _+1, u, a => cut (u 0) (sweep (fun i ↦ u i.succ) a)

/-- Pullback of the whole product. -/
theorem back_sweep (f : Y → X) (u : Fin n → X → F) (a : Raw X) :
    back f (sweep u a) = sweep (fun i ↦ u i ∘ f) (back f a) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sweep,sweep,back_cut,ih]

/-- Vanishing persists after adding factors. -/
theorem Vanish.sweep {U : Set X} {a : Raw X} (h : Vanish a U) (u : Fin n → X → F) :
    Vanish (GapProduct.sweep u a) U := by
  induction n with
  | zero => exact h
  | succ n ih => exact (ih _).cut _

/-- The product is reduced. -/
theorem sweep_nil (u : Fin n → X → F) {a : Raw X} (h : a [] = 0) : sweep u a [] = 0 := by
  cases n
  · exact h
  · rfl

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The added factors preserve closedness. -/
theorem sweep_closed (u : Fin n → X → F) {a : Raw X} (h : a [] = 0) (hd : D (germ a) = 0) :
    D (germ (sweep u a)) = 0 := by
  induction n with
  | zero => exact hd
  | succ n ih => rw [sweep]; exact cut_closed (sweep_nil _ h) (ih _) _

/-- Any locally constant factor kills the signed product locally. -/
theorem quiet_sweep {u : Fin n → X → F} {i : Fin n} {x : X} (h : Quiet (u i) x) (a : Raw X) :
    ∀ᶠ U in (𝓝 x).smallSets, Vanish (sweep u a) U := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    rw [sweep]
    cases i using Fin.cases with
    | zero =>
      obtain ⟨r,hr⟩ := h
      exact hr.smallSets.mono fun _ e ↦ cut_const e _
    | succ i =>
      exact (ih (u := fun j ↦ u j.succ) (i := i) h).mono fun _ e ↦ e.cut _

/-- Prescribed endpoint values locally on the free interval factors. -/
def Adapt (v : Fin n → X → I) (u : Fin n → X → F) :=
  ∀ i b x, v i x = endAt b → ∀ᶠ y in 𝓝 x, u i y = value b

/-- Boundary in the time and free interval coordinates. -/
def rim (g : X → Z × I) (v : Fin n → X → I) : Set X :=
  {x | (∃ b, (g x).2 = endAt b) ∨ ∃ i b, v i x = endAt b}

/-- The boundary is closed. -/
theorem rim_closed {g : X → Z × I} {v : Fin n → X → I} (hg : Continuous g)
    (hv : ∀ i, Continuous (v i)) : IsClosed (rim g v) := by
  simp only [rim,ofPred_or,ofPred_exists]
  exact (isClosed_iUnion_of_finite fun _ ↦ isClosed_eq hg.snd continuous_const).union
    (isClosed_iUnion_of_finite fun i ↦
      isClosed_iUnion_of_finite fun _ ↦ isClosed_eq (hv i) continuous_const)

/-- The total product vanishes on any space mapping to the boundary. -/
theorem rim_zero {g : X → Z × I} {v : Fin n → X → I} {u : Fin n → X → F}
    (hg : Continuous g) (hu : Adapt v u) (q : Fin 3 → X → F)
    {f : Y → X} (hf : Continuous f) (hm : ∀ y, f y ∈ rim g v) :
    P hf (germ (sweep u (pulse g q))) = 0 := by
  rw [P_germ,back_sweep,back_pulse]
  apply germ_zero.mpr
  intro y
  rcases hm y with ⟨b,hb⟩ | ⟨i,b,hb⟩
  · have he : (g ∘ f) y ∉ disk := by
      have hd := disk_end b (g (f y)).1
      rw [← hb] at hd
      exact hd
    filter_upwards [eventually_smallSets_subset.mpr
      ((hg.comp hf).continuousAt (disk_closed.isOpen_compl.mem_nhds he))] with U hU
    apply Vanish.sweep
    intro l hl
    cases l with
    | nil => rfl
    | cons x l =>
      have hn : g (f x) ∉ disk := hU (inside_cons.mp hl).1
      simp [pulse,mul,mask,hn]
  · exact quiet_sweep (i := i) (u := fun j ↦ u j ∘ f)
      ⟨_,hf.continuousAt.eventually (hu i b (f y) hb)⟩ _

/-- Nontriviality for all assignments of bits near the given faces. -/
def Test (g : X → Z × I) (v : Fin n → X → I) :=
  ∀ q u, Fits g q → Adapt v u → ¬ Relative (germ (sweep u (pulse g q))) (rim g v)

/-- There must be a simultaneous discontinuity. -/
theorem Test.misses {g : X → Z × I} {v : Fin n → X → I} (h : Test g v)
    {q : Fin 3 → X → F} {u : Fin n → X → F} (hq : Fits g q) (hu : Adapt v u) :
    ∃ x, (∀ i, ¬ Quiet (q i) x) ∧ ∀ i, ¬ Quiet (u i) x := by
  by_contra! hn
  refine h q u hq hu ⟨0,?_,map_zero _⟩
  rw [map_zero,eq_comm]
  apply germ_zero.mpr
  intro x
  by_cases he : ∀ i, ¬ Quiet (q i) x
  · obtain ⟨i,hi⟩ := hn x he
    exact quiet_sweep hi _
  push Not at he
  obtain ⟨i,hi⟩ := he
  exact (cube_zero hi).mono fun _ hU ↦ (hU.mul _).sweep _

end TopologyByExample.OpenProblems.Resolved.GapProduct
