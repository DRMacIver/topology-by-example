/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Dense
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Fusion for the ideal forcing

In a countable elementary submodel we construct a descending sequence meeting
all its dense sets. Each step has an associated member of the ideal almost
containing all its members in the submodel. We require new points to come
from this set, and may delete finitely many of its elements at each step.
Such a deletion suffices to keep any single active promise at the limit.
The list of promises to attend to can be any countable set in the ambient model.
It may in particular include the promises from a second submodel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel PPointLimit
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a c p q K θ W : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

private def stages (V : Set ZFSet.{u}) [TransitiveModel V] (X I K : ZFSet.{u}) :=
  ZFSet.pairSep (fun _ c ↦ Bounds I (finSubsetsIn V X) K c) (conds V X I ∩ K) I

private theorem stage_mem (hp : p ∈ conds V X I) (hpK : p ∈ K) (hc : c ∈ I)
    (h : Bounds I 𝒯 K c) : ZFSet.pair p c ∈ stages V X I K :=
  pair_mem_pairSep.mpr ⟨ZFSet.mem_inter.mpr ⟨hp, hpK⟩, hc, h⟩

private def Step (Q : ForcingPoset V) (K I T z x y : ZFSet.{u}) : Prop :=
  Q.Le (fst y) (fst x) ∧ snd y ⊆ snd x ∧
    (∀ i ∈ fst (fst y), i ∉ fst (fst x) → i ∈ snd x) ∧
    (z ∈ K → Q.IsDense z → fst y ∈ z) ∧
    (Keeps I T z (fst (fst y)) ∅ → Keeps I T z (fst (fst y)) (snd y))

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

private theorem stages_mem (hK : K ∈ V) : stages V X I K ∈ V := by
  have hi := S.mem
  have ht := finSubsetsIn_mem S.space
  refine pairSep_mem ?_ (inter_mem S.conds_mem hK) hi
  unfold Bounds Almost
  zfdef

private theorem step_def (hK : K ∈ V) : Definable3 V (Step S.poset K I 𝒯) := by
  have hP := S.poset.P_mem
  have hl := S.poset.le_mem
  have hi := S.mem
  have ht := finSubsetsIn_mem S.space
  have he := empty_mem V
  unfold Step ForcingPoset.IsDense ForcingPoset.Le Keeps Almost
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem exists_step (hK : Model V θ K) (hl : S.poset.le ∈ K)
    {z x : ZFSet.{u}} (hz : z ∈ V) (hx : x ∈ stages V X I K) :
    ∃ y ∈ stages V X I K, Step S.poset K I 𝒯 z x y := by
  obtain ⟨p, hp, c, hc, rfl, hc'⟩ := ZFSet.mem_pairSep.mp hx
  obtain ⟨hp, hpK⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨q, hqK, hqp, hnew, hd⟩ :
      ∃ q ∈ K, S.poset.Le q p ∧ (∀ i ∈ fst q, i ∉ fst p → i ∈ c) ∧
        (z ∈ K → S.poset.IsDense z → q ∈ z) := by
    by_cases hz' : z ∈ K ∧ S.poset.IsDense z
    · obtain ⟨q, hzq, hq, hqp, h⟩ := S.exists_dense_step hK hl hp hpK hz'.1 hz'.2 hc'
      exact ⟨q, hq, hqp, h, fun _ _ ↦ hzq⟩
    · exact ⟨p, hpK, .refl hp, fun _ h hn ↦ (hn h).elim, fun h h' ↦ (hz' ⟨h, h'⟩).elim⟩
  have hq := (S.le_iff.mp hqp).1
  obtain ⟨d, hdI, hd', hdc, hkeep⟩ : ∃ d ∈ I, Bounds I 𝒯 K d ∧ d ⊆ c ∧
      (Keeps I 𝒯 z (fst q) ∅ → Keeps I 𝒯 z (fst q) d) := by
    by_cases h : Keeps I 𝒯 z (fst q) ∅
    · obtain ⟨f, hf, hk⟩ := S.tail hz (fst_mem (trans S.conds_mem hq)) h hc
      have hs : c \ f ⊆ c := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
      exact ⟨_, S.mono (sdiff_mem (trans S.mem hc) (mem_of_mem_finSubsetsIn S.space hf))
        hs hc, hc'.tail S.space hf, hs, fun _ ↦ hk⟩
    · exact ⟨c, hc, hc', fun _ h ↦ h, fun h' ↦ (h h').elim⟩
  refine ⟨_, stage_mem hq hqK hdI hd', ?_⟩
  simp only [Step, fst_pair, snd_pair]
  exact ⟨hqp, hdc, hnew, hd, hkeep⟩

/-- **Fusion.** The limit support can keep all promises in a countable
set `W` which are kept at all sufficiently late stages. -/
theorem fusion (hK : Model V θ K) (hl : S.poset.le ∈ K) (hp : p ∈ conds V X I) (hpK : p ∈ K)
    (hW : W ∈ V) (hw : K ⊆ W) (hcnt : IsCountableIn V W) :
    ∃ a ∈ I, ∃ P : ℕ → ZFSet.{u}, (∀ n, P n ∈ conds V X I ∧ P n ∈ K) ∧ P 0 = p ∧
      (∀ n m, n ≤ m → S.poset.Le (P m) (P n)) ∧
      (∀ D ∈ K, S.poset.IsDense D → ∃ n, P n ∈ D) ∧ (∀ n, fst (P n) ⊆ a) ∧
      ∀ z ∈ W, (∃ n, ∀ m ≥ n, Keeps I 𝒯 z (fst (P m)) ∅) → Keeps I 𝒯 z a ∅ := by
  obtain ⟨c, hc, hb⟩ := S.exists_bounds hK
  obtain ⟨f, hf, -, s, v, hran, hs, hs0, hstep, hv⟩ :=
    TreePoset.exists_run (S.stages_mem hK.elem.1) (stage_mem hp hpK hc hb) hW hcnt (hw hpK)
      (S.step_def hK.elem.1) fun z hz _ hx ↦ S.exists_step hK hl (trans hW hz) hx
  have hparts (n) : ∃ q d, s n = ZFSet.pair q d ∧ q ∈ conds V X I ∧ q ∈ K := by
    obtain ⟨q, hq, d, -, he, -⟩ := ZFSet.mem_pairSep.mp (hs n)
    exact ⟨q, d, he, ZFSet.mem_inter.mp hq⟩
  choose P C he hP using hparts
  simp only [Step, he, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, hC0⟩ := ZFSet.pair_inj.mp ((he 0).symm.trans hs0)
  have hle (m n : ℕ) (h : m ≤ n) :
      S.poset.Le (P n) (P m) ∧ C n ⊆ C m ∧ ∀ i ∈ fst (P n), i ∉ fst (P m) → i ∈ C m := by
    induction n, h using Nat.le_induction with
    | base => exact ⟨.refl (hP _).1, fun _ h ↦ h, fun _ h hn ↦ (hn h).elim⟩
    | succ n _ ih =>
      obtain ⟨hp, hc, hnew, -⟩ := hstep n
      refine ⟨hp.trans ih.1, fun _ h ↦ ih.2.1 (hc h), fun i hi hn ↦ ?_⟩
      by_cases h : i ∈ fst (P n)
      exacts [ih.2.2 i h hn, ih.2.1 (hnew i hi h)]
  let a := ZFSet.sep (fun i ↦ ∃ x ∈ ran f, i ∈ fst (fst x)) X
  have haV : a ∈ V := by
    have hf' := ran_mem hf
    exact sep_mem_of_definable (by zfdef [definable_fst] <;> exact fun _ ↦ fst_mem) S.space
  have ha (i) : i ∈ a ↔ ∃ n, i ∈ fst (P n) := by
    constructor
    · intro hi
      obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨n, rfl⟩ := (hran _).mp hx
      rw [he, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, hi⟩
      refine ZFSet.mem_sep.mpr ⟨S.sub (mem_conds (hP n).1).1 hi,
        s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [he, fst_pair]
  have hnew (n) : ∀ i ∈ a, i ∉ fst (P n) → i ∈ C n := by
    intro i hi hn
    obtain ⟨m, hm⟩ := (ha i).mp hi
    have hm' := (S.le_iff.mp (hle m _ (le_max_left m n)).1).2.2.1 hm
    exact (hle n _ (le_max_right m n)).2.2 i hm' hn
  refine ⟨a, S.mono haV ?_ (S.add (mem_conds (hP 0).1).1 hc), P, hP, hP0,
    fun n m h ↦ (hle n m h).1, ?_, fun n i hi ↦ (ha i).mpr ⟨n, hi⟩, ?_⟩
  · intro i hi
    by_cases h : i ∈ fst (P 0)
    exacts [ZFSet.mem_union.mpr (.inl h), ZFSet.mem_union.mpr (.inr (hC0 ▸ hnew 0 i hi h))]
  · intro D hD hd
    obtain ⟨n, -, hn⟩ := hv D (hw hD) 0
    have h := (hstep n).2.2.2.1
    rw [hn] at h
    exact ⟨_, h hD hd⟩
  · rintro z hz ⟨n, hn⟩
    obtain ⟨m, hm, he⟩ := hv z hz n
    have h := (hstep m).2.2.2.2
    rw [he] at h
    exact (h (hn _ (by omega))).mono (hnew _) (ZFSet.empty_subset _)

end IsPIdeal

end TopologyByExample.Forcing.ThinSets
