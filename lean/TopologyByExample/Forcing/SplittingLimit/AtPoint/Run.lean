/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Descent
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Move
public import TopologyByExample.Forcing.SplittingLimit.Frame.Descend
public import TopologyByExample.Forcing.SplittingLimit.Transfer

/-!
# Traces of runs at a point-family step

Schedule all the tasks in the descent and read each page from the upward closure
of the successive values of the visited names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PointProduct PointProduct.Single FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J θ K N T σ b C E p e z f a : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A vertex records the name of a condition and a list of commitments. -/
def value (E x : ZFSet.{u}) := apply E (fst x)

variable (h : AtPoint A H J θ K N T σ b C E) (he : Schedule V K e)
  (hz : Schedule V (ZFSet.prod K (ZFSet.prod N N)) z) (hp : p ∈ Diagram.active Q C E)
include h

theorem states_count : IsCountableIn V (Diagram.states Q C E T) := by
  have hC := Diagram.active_mem (Q := Q) h.names
  have hT := isCountableIn_of_subset h.candidates h.aux h.sub h.countAux
  have hL := prod_mem h.candidates omega_mem
  exact isCountableIn_prod hC (finSubsetsIn_mem hL)
    (isCountableIn_of_subset hC h.names.names ZFSet.sep_subset h.count)
    (isCountableIn_finSubsetsIn hL
      (isCountableIn_prod h.candidates omega_mem hT isCountableIn_omega))

include he hz hp

/-- Interleave the tasks from the two models at each transition. -/
def search : Search V where
  states := Diagram.states Q C E T
  mem := Diagram.states_mem h.names h.candidates
  count := h.states_count
  start := ZFSet.pair p ∅
  first := ZFSet.pair_mem_prod.mpr ⟨hp, empty_mem_finSubsetsIn (prod_mem h.candidates omega_mem)⟩
  next := fun i ↦ A.Task K C E N T (apply z i)
  step := (A.definable_task h.names h.model.elem.1 h.aux h.candidates).app
    (.apply (.const hz.mem) (.var 0)) (.var 1) (.var 2)
  mark := Search.publish Q K e (value E)
  bits := Search.publish_definable h.model.elem.1 he.mem
    (.apply (.const h.names.eval) (defTerm_fst (.var 0)))

theorem total : (h.search he hz hp).Total :=
  fun _ hi _ hx ↦ A.next_task h.model h.conditions h.names h.sample h.infinite h.candidates
    h.limit (apply_mem_codomain hz.func hi) hx

variable {h he hz hp} (hr : (h.search he hz hp).Run f)
include hr

theorem descends : Search.Descends Q K (value E) f := by
  constructor
  · intro i hi
    obtain ⟨q, hq, L, -, hqL⟩ := ZFSet.mem_prod.mp (hr.state hi)
    rw [value, hqL, fst_pair]
    exact h.names.sub _ (ZFSet.mem_sep.mp hq).1
  intro i hi
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hx, hy, ha⟩ := hr.step i hi
  rw [value, value, hx, hy, fst_pair, fst_pair]
  exact ha.2.2.1

theorem range_iff (x) : x ∈ ran f ↔ ∃ n : ℕ, x = apply f (zfNat n) := by
  rw [mem_ran]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨n, hn⟩ := (hr.graph _).mp hi
    exact ⟨n, (ZFSet.pair_inj.mp hn).2⟩
  rintro ⟨n, rfl⟩
  exact ⟨_, (hr.graph _).mpr ⟨n, rfl⟩⟩

variable (hv : ∀ c ∈ C, apply E c = val G c)
include hv

theorem descent (ha : a ∈ N) :
    let W := Diagram.visited C f
    W ∈ V ∧ W ⊆ C ∧ p ∈ W ∧ (∀ x ∈ W, val G x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, val G x ∈ D) ∧
      ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ Descent A N T (val G) r :=
  A.descend_of_run h.conditions h.names hv ha h.sub hr.mem
    (fun n ↦ apply f (zfNat n)) (fun n ↦ apply z (zfNat n)) (range_iff hr)
    (fun n ↦ hr.state (zfNat_mem_omega n)) hr.first
    (fun n ↦ hr.step _ (zfNat_mem_omega n)) hz.late

theorem generates :
    Search.Generates Q K (value E) f (generatedTrace Q K G (Diagram.visited C f)) := by
  intro t
  rw [generatedTrace, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨u, hu, hl⟩
    obtain ⟨hu, x, hx, rfl⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨n, rfl⟩ := (range_iff hr x).mp hx
    exact ⟨_, zfNat_mem_omega n, by rw [value, hv _ hu]; exact hl⟩
  rintro ⟨i, hi, hl⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  have hm : fst (apply f (zfNat n)) ∈ C := by
    obtain ⟨u, hu, L, -, he⟩ := ZFSet.mem_prod.mp (hr.state hi)
    rw [he, fst_pair]
    exact (ZFSet.mem_sep.mp hu).1
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hm, _, (range_iff hr _).mpr ⟨n, rfl⟩, rfl⟩, hv _ hm ▸ hl⟩

theorem trace (ha : a ∈ N) : Frame.Trace Q K (generatedTrace Q K G (Diagram.visited C f)) := by
  have hg := generates hr hv
  refine (descends hr).trace hg ?_ ?_
  · have he : generatedTrace Q K G (Diagram.visited C f) =
        ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, Q.Le (value E (apply f n)) t) K := by
      ext t
      rw [ZFSet.mem_sep]
      exact hg t
    rw [he]
    have hE := h.names.eval
    have hf := hr.mem
    have hl := Q.le_mem
    exact sep_mem_of_definable (by
      unfold ForcingPoset.Le value
      zfdef [definable_fst]
      exact fun _ ↦ fst_mem) h.model.elem.1
  intro D hD hs hd
  obtain ⟨-, -, -, -, hm, -⟩ := descent hr hv ha
  obtain ⟨x, hx, hxd⟩ := hm D hD hs hd
  have hxK := hv _ (ZFSet.sep_subset hx) ▸ h.names.sub x (ZFSet.sep_subset hx)
  exact ⟨_, hxd, ZFSet.mem_sep.mpr ⟨hxK, x, hx, .refl (hs hxd)⟩⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
