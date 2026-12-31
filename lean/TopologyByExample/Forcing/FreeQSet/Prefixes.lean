/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Nodes
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.FreeQSet.PathOrder
import TopologyByExample.Forcing.FreeQSet.Paths
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# External witnesses give a common path

Inside an external finite tuple of witnessing reals one can always prolong all
the current prefixes. The injection of the exceptional set into the naturals
leaves just finitely many reals to avoid in each row of each move.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Filter

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I l a D Z e E b s y : ZFSet.{u}} {x : ZFSet.{u} → ZFSet.{u}}

/-- Write an external tuple as an ordinary graph. -/
theorem vector {A : ZFSet.{u}} (h : ∀ i ∈ I, x i ∈ A) :
    ∃ b, ZFSet.IsFunc I A b ∧ ∀ i ∈ I, apply b i = x i := by
  let b := ZFSet.pairSep (fun i z ↦ z = x i) I A
  have hp (i) (hi : i ∈ I) : ZFSet.pair i (x i) ∈ b :=
    pair_mem_pairSep.mpr ⟨hi, h i hi, rfl⟩
  have hf : ZFSet.IsFunc I A b := by
    refine ⟨fun p hp ↦ ?_, fun i hi ↦ ⟨x i, hp i hi,
      fun _ hz ↦ (pair_mem_pairSep.mp hz).2.2⟩⟩
    obtain ⟨i, hi, z, hz, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hz⟩
  exact ⟨b, hf, fun i hi ↦ apply_eq_of_mem (isFunction_of_isFunc hf) (hp i hi)⟩

private theorem longer (he : IsInjection Z ZFSet.omega e) (hs : s ∈ rndBinSeqs)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) (hn : y ∉ Z) (h : s ⊆ y) :
    ∃ t ∈ rndBinSeqs, t ⊆ y ∧ Longer Z e s t := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hd := dom_eq_of_isFunc hf
  have hfin : Set.Finite {z | z ∈ Z ∧ apply e z ∈ zfNat m} :=
    Set.Finite.of_injOn (f := apply e) (fun _ hz ↦ hz.2)
      (fun _ hz _ hw ↦ he.apply_inj hz.1 hw.1) (finite_of_mem_omega (zfNat_mem_omega m))
  have hav (z) (hz : z ∈ Z ∧ apply e z ∈ zfNat m) :
      ∀ᶠ k in atTop, ZFSet.IsFunc ZFSet.omega (zfNat 2) z → ¬ restrict y (zfNat k) ⊆ z := by
    by_cases hfz : ZFSet.IsFunc ZFSet.omega (zfNat 2) z
    · obtain ⟨i, hi⟩ : ∃ i : ℕ, apply y (zfNat i) ≠ apply z (zfNat i) := by
        by_contra! hall
        exact hn ((isFunc_ext hy hfz (forall_mem_omega.mpr hall)).symm ▸ hz.1)
      refine (eventually_gt_atTop i).mono fun k hk _ hsub ↦ hi ?_
      exact (apply_eq_of_mem (isFunction_of_isFunc hfz) (hsub (pair_mem_restrict.mpr
        ⟨pair_apply_mem_of_isFunc hy (zfNat_mem_omega i), zfNat_mem_iff.mpr hk⟩))).symm
    exact .of_forall fun _ h ↦ (hfz h).elim
  obtain ⟨k, hk, hu⟩ := ((eventually_gt_atTop m).and (hfin.eventually_all.mpr hav)).exists
  have hr : restrict y (zfNat k) ⊆ y := fun _ hp ↦ (mem_restrict.mp hp).1
  have hd' := dom_eq_of_isFunc (isFunc_restrict_of_subset hy
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)))
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor hy k, hr,
    subset_of_dom_subset (isFunction_of_isFunc hy) h hr ?_, ?_, fun z hz hfz hzi ↦ ?_⟩
  · rw [hd, hd']
    exact zfNat_subset_iff.mpr hk.le
  · rw [hd, hd']
    exact zfNat_mem_iff.mpr hk
  · exact hu z ⟨hz, hd ▸ hzi⟩ hfz

private def Under (I : ZFSet.{u}) (x : ZFSet.{u} → ZFSet.{u}) (b : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc I rndBinSeqs b ∧ ∀ i ∈ I, apply b i ⊆ x i

private theorem fits (hl : ZFSet.IsFunc I ZFSet.omega l)
    (hx : ∀ i ∈ I, ZFSet.IsFunc ZFSet.omega (zfNat 2) (x i) ∧ x i ∉ Z)
    (hp : ∀ p, p ∈ E ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (x i))
    (ha : NoConflict a E) (hd : ∀ d ∈ D, ¬ NoConflict d E)
    (hb : Under I x b) : Fits I l a D b := by
  refine ⟨hb.1, fun i hi s hs h hsub ↦ ha _ (apply_mem_codomain hl hi) s hs h _
    ((hp _).mpr ⟨i, hi, rfl⟩) (fun _ h' ↦ hb.2 i hi (hsub h')), fun d hd' ↦ ?_⟩
  have h := hd d hd'
  unfold NoConflict at h
  push Not at h
  obtain ⟨n, -, s, hs, hds, y, hy, hsub⟩ := h
  obtain ⟨i, hi, he⟩ := (hp _).mp hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨i, hi, s, hs, hds, subset_of_dom_subset
    (isFunction_of_isFunc (hx i hi).1) hsub (hb.2 i hi)⟩

private theorem can_extend (hi : I ∈ ZFSet.omega) (he : IsInjection Z ZFSet.omega e)
    (hl : ZFSet.IsFunc I ZFSet.omega l)
    (hx : ∀ i ∈ I, ZFSet.IsFunc ZFSet.omega (zfNat 2) (x i) ∧ x i ∉ Z)
    (hp : ∀ p, p ∈ E ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (x i))
    (ha : NoConflict a E) (hd : ∀ d ∈ D, ¬ NoConflict d E)
    (hb : Under I x b) :
    ∃ c ∈ finSeqs rndBinSeqs, Move I l a D Z e b c ∧ Under I x c := by
  have hn (i) (hi : i ∈ I) := longer he (apply_mem_codomain hb.1 hi)
    (hx i hi).1 (hx i hi).2 (hb.2 i hi)
  choose! t ht hs hm using hn
  obtain ⟨c, hc, hv⟩ := vector ht
  have hu : Under I x c := ⟨hc, fun i hi ↦ (hv i hi).symm ▸ hs i hi⟩
  refine ⟨c, mem_finSeqs.mpr ⟨I, hi, hc⟩, ⟨fits hl hx hp ha hd hb, fits hl hx hp ha hd hu,
    fun i hi ↦ ?_⟩, hu⟩
  rw [hv i hi]
  exact hm i hi

/-- Common prefixes can be prolonged along an infinite path in both models. -/
theorem exists_path (hd : D ∈ V) (hd' : D ∈ W) (ha : a ∈ sepA V)
    (hz : Z ∈ V) (hz' : Z ∈ W) (he : e ∈ V) (he' : e ∈ W)
    (hinj : IsInjection Z ZFSet.omega e) (hi : I ∈ ZFSet.omega)
    (hl : ZFSet.IsFunc I ZFSet.omega l)
    (hx : ∀ i ∈ I, ZFSet.IsFunc ZFSet.omega (zfNat 2) (x i) ∧ x i ∉ Z)
    (hp : ∀ p, p ∈ E ↔ ∃ i ∈ I, p = ZFSet.pair (apply l i) (x i))
    (haE : NoConflict a E) (hDE : ∀ d ∈ D, ¬ NoConflict d E) :
    ∃ f ∈ V, f ∈ W ∧ ∀ k ∈ ZFSet.omega, Move I l a D Z e (apply f k)
      (apply f (insert k k)) := by
  have ha' : a ∈ sepA W := (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mpr
    ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp ha)
  have hl' : l ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨I, hi, hl⟩
  have hv := definable_move (trans omega_mem hi)
    (trans (finSeqs_mem_of_mem omega_mem) hl') (trans sepA_mem ha) hd hz he
  have hw := definable_move (trans omega_mem hi)
    (trans (finSeqs_mem_of_mem omega_mem) hl') (trans sepA_mem ha') hd' hz' he'
  obtain ⟨L, hL, hL', ho⟩ := tuple_order V W
  obtain ⟨b, hb, hq⟩ := vector (I := I)
    (x := fun i ↦ restrict (x i) (zfNat 0))
    (fun i hi ↦ restrict_mem_rndBinSeqs_of_cantor (hx i hi).1 0)
  have hu : Under I x b := by
    refine ⟨hb, fun i hi ↦ ?_⟩
    rw [hq i hi]
    exact fun _ hp ↦ (mem_restrict.mp hp).1
  obtain ⟨f, hf, hf', -, hm⟩ := common_path (finSeqs_mem_of_mem rndBinSeqs_mem)
    (finSeqs_mem_of_mem rndBinSeqs_mem) hL hL' ho hv hw (P := Under I x)
    (mem_finSeqs.mpr ⟨I, hi, hb⟩) hu (fun _ _ ↦ can_extend hi hinj hl hx hp haE hDE)
  exact ⟨f, hf, hf', hm⟩

end TopologyByExample.Forcing.FreeQSet
