/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Heavy
public import TopologyByExample.Forcing.MeasuredTrees.Rates.OneStep
public import TopologyByExample.Forcing.PointKept.Stage
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.PointKept.OneStep
import TopologyByExample.Forcing.RandomGuess.MergeTests

/-!
# Measured trees preserve covering by narrow lists

At place q combine the lists of strings with large probability for the
first q + 1 readers. This is an arithmetic slalom of narrow width in the
submodel. The given point eventually misses it, so the probability of any
failure along the tail is bounded by a geometric sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.PointKept Forcing.MeasuredModel Encodable Filter
open Forcing.MeasuredQSet (narrow_succ)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ : ZFSet.{u}}
  {M W : CTM.{u}} {hV : M.carrier ⊆ V} {l : ℕ → ℕ} {x : ℕ → Bool} {e : ℕ}

private theorem point_light (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hr : rates.{u} l ∈ N) (hg : GoodR (pointSystem x) (rates l) N)
    (K : Rows N (measured hV) (fun m a ↦ ZFSet.pair (zfNat m) (zfNat a) ∈ rate.{u} l e)) :
    K.LightTail (nums (pointSystem.{u} x).bad) := by
  intro f hf _ ε hε
  have ha := h.arithClosed
  have hl := ar_isTest_of ha (ar_of_rates h hr)
  let T (p : ℕ × ℕ × ℕ × Str × Str) :=
    p.1 = p.2.2.1 ∧ p.2.2.2.2 ∈ listSet p.2.1
  let L (q) := {v | ∃ i ≤ q, v ∈ K.heavy T (f i) q []}
  have hT : Ar (reals N) T := by simp only [T, listSet, Set.mem_ofPred_eq]; arith ha
  have hL : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ L p.1 := by
    obtain ⟨Z, hZ, eZ⟩ : ∃ Z, Ar (reals N) Z ∧ ∀ i q w v,
        v ∈ K.heavy T (f i) q w ↔ Z (i,q,w,v) :=
      ⟨_, K.ar_heavy T h hp hf hT, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [L, Set.mem_ofPred_eq, eZ]
    arith ha [hZ]
  have hlen (m a) (hs : ZFSet.pair (zfNat m) (zfNat a) ∈ rate.{u} l e) :
      (∀ v ∈ listSet a, v.length = l m) ∧ (listSet a).encard ≤ maxWidth e m := by
    obtain ⟨t, rfl, hn, he, hw⟩ := mem_rate.mp hs
    rw [listSet_encode, show {s | s ∈ t} = ↑t.toFinset by ext; simp,
      Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup hn]
    exact ⟨fun v h ↦ he v (List.mem_toFinset.mp h), Nat.cast_le.mpr (le_maxWidth hw)⟩
  have hc := (goodR_iff_covers h hl).mp hg
  have hav := hc.avoid ha hl hL
    (narrow_succ.mul ((narrow_succ.mul (narrow_maxWidth e)).mul narrow_exp))
    (fun q v hv ↦ by
      obtain ⟨i, -, hv⟩ := hv
      obtain ⟨m, a, hs, hq, h'⟩ := K.heavy_occurs T ((mem_measured hV).mp (hf.1 i)).2 hv
      change m = q at hq
      exact hq ▸ (hlen m a hs).1 v h')
    (.of_forall fun q ↦ encard_until (A := fun i ↦ K.heavy T (f i) q []) fun i _ ↦
      K.heavy_width T (hf.1 i) fun m a hs ↦ by
        by_cases h' : m = q
        · subst m
          refine (Set.encard_le_encard ?_).trans (hlen q a hs).2
          exact fun _ h ↦ h.2
        simp [T, h'])
  obtain ⟨k, hk⟩ := eventually_atTop.mp hav
  filter_upwards [eventually_ge_atTop k, eventually_small ε hε] with i hi hε
  have hp' := ((mem_measured hV).mp (hf.1 i)).2
  let C q := K.predicts T (f i) q [] (seg x (l q))
  refine (low_geometric (C := C) hp' (fun _ _ h _ ↦ K.predicts_mono T h)
    (i := i) (fun q hq ↦ not_not.mp fun h ↦ hk q (hi.trans hq) ⟨i, hq, h⟩)).reduce hp' ?_ hε
  rintro t _ ⟨m, hm, a, ha, hb⟩
  obtain ⟨_, _, h, _⟩ := id ha
  have hv := (hlen _ _ (K.small h)).1
  obtain ⟨s, hs, he⟩ := PointKept.mem_bad.mp hb
  rw [hv s hs] at he
  exact ⟨m, hm, m, le_rfl, a, ha, rfl, he ▸ hs⟩

/-- All point systems, for every sequence of lengths. -/
theorem stageSteps_measured (hw : M.carrier ⊆ W.carrier) :
    RandomPoint.StageSteps W (measured hw) := by
  intro l _ _ _ _ y hy
  refine oneStepR_of_light (isIn_pointSystem hy) (natSet_subset _) rfl
    ⟨fun _ _ ↦ notMem_bad_of_inclusion, mergesR_pointSystem⟩ ?_ ?_
  · intro θ N hm hz
    obtain ⟨h₁, _⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz
    obtain ⟨h₂, ho⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h₁
    obtain ⟨hj, hprim⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h₂
    exact ⟨hprim, ho, hj⟩
  intro θ N h hp hr hg ρ hρ K
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  exact point_light h hp hr hg K

end TopologyByExample.MeasuredTrees
