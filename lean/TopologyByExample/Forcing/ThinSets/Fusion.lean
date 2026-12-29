/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Images
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Fusion for the ideal forcing

In a countable elementary submodel we construct a descending sequence meeting
all its dense sets. Each step has an associated member of the ideal almost
containing all its members in the submodel. We require new points to come
from this set, and may delete finitely many of its elements at each step.
Such a deletion suffices to keep any single active promise at the limit.
The list of promises to attend to can be any countable set in the ambient model.
For isomorphic submodels we take the union of the points of a condition and
their images. This lets us keep the promises from both sides even when the
isomorphism moves points. The ordinary case uses the identity isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel PPointLimit ProperIteration
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a c p q K L h θ W : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

private def stages (V : Set ZFSet.{u}) [TransitiveModel V] (X I K W : ZFSet.{u}) :=
  ZFSet.pairSep (fun _ c ↦ Bounds I (finSubsetsIn V X) W c) (conds V X I ∩ K) I

private theorem stage_mem (hp : p ∈ conds V X I) (hpK : p ∈ K) (hc : c ∈ I)
    (h : Bounds I 𝒯 W c) : ZFSet.pair p c ∈ stages V X I K W :=
  pair_mem_pairSep.mpr ⟨ZFSet.mem_inter.mpr ⟨hp, hpK⟩, hc, h⟩

private def Step (Q : ForcingPoset V) (K I T h z x y : ZFSet.{u}) : Prop :=
  Q.Le (fst y) (fst x) ∧ snd y ⊆ snd x ∧
    (∀ i ∈ joined h (fst y), i ∉ joined h (fst x) → i ∈ snd x) ∧
    (z ∈ K → Q.IsDense z → fst y ∈ z) ∧
    (Keeps I T z (joined h (fst y)) ∅ → Keeps I T z (joined h (fst y)) (snd y))

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

private theorem stages_mem (hK : K ∈ V) (hW : W ∈ V) : stages V X I K W ∈ V := by
  have hi := S.mem
  have ht := finSubsetsIn_mem S.space
  refine pairSep_mem ?_ (inter_mem S.conds_mem hK) hi
  unfold Bounds Almost
  zfdef

private theorem step_def (hK : K ∈ V) (hh : h ∈ V) : Definable3 V (Step S.poset K I 𝒯 h) := by
  have hP := S.poset.P_mem
  have hl := S.poset.le_mem
  have hi := S.mem
  have ht := finSubsetsIn_mem S.space
  have he := empty_mem V
  unfold Step ForcingPoset.IsDense ForcingPoset.Le Keeps Almost joined
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem exists_step (H : IsoPair V θ K L h) (hi : apply h I = I) (hl : S.poset.le ∈ K)
    (hw : K ⊆ W) (hw' : L ⊆ W) {z x : ZFSet.{u}} (hz : z ∈ V) (hx : x ∈ stages V X I K W) :
    ∃ y ∈ stages V X I K W, Step S.poset K I 𝒯 h z x y := by
  obtain ⟨p, hp, c, hc, rfl, hc'⟩ := ZFSet.mem_pairSep.mp hx
  obtain ⟨hp, hpK⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨q, hqK, hqp, hnew, hd⟩ :
      ∃ q ∈ K, S.poset.Le q p ∧ (∀ i ∈ joined h q, i ∉ joined h p → i ∈ c) ∧
        (z ∈ K → S.poset.IsDense z → q ∈ z) := by
    by_cases hz' : z ∈ K ∧ S.poset.IsDense z
    · obtain ⟨q, hzq, hq, hqp, h⟩ := S.exists_joint_dense_step H hi hl hp hpK hz'.1 hz'.2 hw hw' hc'
      exact ⟨q, hq, hqp, h, fun _ _ ↦ hzq⟩
    · exact ⟨p, hpK, .refl hp, fun _ h hn ↦ (hn h).elim, fun h h' ↦ (hz' ⟨h, h'⟩).elim⟩
  have hq := (S.le_iff.mp hqp).1
  obtain ⟨d, hdI, hd', hdc, hkeep⟩ : ∃ d ∈ I, Bounds I 𝒯 W d ∧ d ⊆ c ∧
      (Keeps I 𝒯 z (joined h q) ∅ → Keeps I 𝒯 z (joined h q) d) := by
    by_cases hk : Keeps I 𝒯 z (joined h q) ∅
    · obtain ⟨f, hf, hk⟩ := S.tail hz (trans S.mem (S.joined_mem H hi hq hqK)) hk hc
      have hs : c \ f ⊆ c := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
      exact ⟨_, S.mono (sdiff_mem (trans S.mem hc) (mem_of_mem_finSubsetsIn S.space hf))
        hs hc, hc'.tail S.space hf, hs, fun _ ↦ hk⟩
    · exact ⟨c, hc, hc', fun _ h ↦ h, fun h' ↦ (hk h').elim⟩
  refine ⟨_, stage_mem hq hqK hdI hd', ?_⟩
  simp only [Step, fst_pair, snd_pair]
  exact ⟨hqp, hdc, hnew, hd, hkeep⟩

/-- **Fusion with extra requirements.** Before the usual step, one may refine
the condition and shrink the bound to attain a specified requirement. At the
limit we retain, for each requirement, the condition and the bound at which
it was attained, and all subsequent new points are in that bound. -/
theorem pairedFusionWith (H : IsoPair V θ K L h) (hi : apply h I = I)
    (hl : S.poset.le ∈ K) (hp : p ∈ conds V X I) (hpK : p ∈ K)
    (hW : W ∈ V) (hw : K ⊆ W) (hw' : L ⊆ W) (hcnt : IsCountableIn V W)
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hg : Definable3 V G)
    (hnext : ∀ z ∈ W, ∀ p ∈ conds V X I, p ∈ K → ∀ c ∈ I, Bounds I 𝒯 W c →
      ∃ q ∈ K, ∃ d ∈ I, S.poset.Le q p ∧ Bounds I 𝒯 W d ∧ d ⊆ c ∧
        (∀ i ∈ joined h q, i ∉ joined h p → i ∈ c) ∧ G z q d) :
    ∃ a ∈ I, ∃ P : ℕ → ZFSet.{u}, (∀ n, P n ∈ conds V X I ∧ P n ∈ K) ∧ P 0 = p ∧
      (∀ n m, n ≤ m → S.poset.Le (P m) (P n)) ∧
      (∀ D ∈ K, S.poset.IsDense D → ∃ n, P n ∈ D) ∧ (∀ n, joined h (P n) ⊆ a) ∧
      (∀ z ∈ W, (∃ n, ∀ m ≥ n, Keeps I 𝒯 z (joined h (P m)) ∅) → Keeps I 𝒯 z a ∅) ∧
      ∀ z ∈ W, ∃ n, ∃ q ∈ K, ∃ d ∈ I, S.poset.Le (P n) q ∧
        (∀ i ∈ a, i ∉ joined h q → i ∈ d) ∧ G z q d := by
  have hIW := inter_mem S.mem hW
  obtain ⟨c, hc, hb⟩ := S.upper hIW zfInter_subset_left
    (isCountableIn_of_subset hIW hW zfInter_subset_right hcnt)
  have hb' : Bounds I 𝒯 W c := fun _ h h' ↦ hb _ (ZFSet.mem_inter.mpr ⟨h, h'⟩)
  let R (z x y : ZFSet.{u}) := Step S.poset K I 𝒯 h z x y ∧
    ∃ q ∈ K, ∃ d ∈ I, S.poset.Le (fst y) q ∧ snd y ⊆ d ∧
      (∀ i ∈ joined h (fst y), i ∉ joined h q → i ∈ d) ∧ G z q d
  have hr : Definable3 V R := by
    have hst := S.step_def H.left.1 H.map_mem
    have hk := H.left.1
    have hh := H.map_mem
    have hl := S.poset.le_mem
    have hi := S.mem
    unfold R ForcingPoset.Le joined
    zfdef [hst, hg, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  have hR (z) (hz : z ∈ W) (x) (hx : x ∈ stages V X I K W) :
      ∃ y ∈ stages V X I K W, R z x y := by
    obtain ⟨p, hp, c, hc, rfl, hb⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨hp, hpk⟩ := ZFSet.mem_inter.mp hp
    obtain ⟨q, hqk, d, hd, hqp, hd', hdc, hnew, hqg⟩ := hnext z hz p hp hpk c hc hb
    obtain ⟨y, hy, hstep⟩ := S.exists_step H hi hl hw hw' (trans hW hz)
      (stage_mem (S.le_iff.mp hqp).1 hqk hd hd')
    simp only [Step, fst_pair, snd_pair] at hstep
    obtain ⟨hyq, hys, hym, hdy, hky⟩ := hstep
    refine ⟨y, hy, ?_, q, hqk, d, hd, hyq, hys, hym, hqg⟩
    simp only [Step, fst_pair, snd_pair]
    refine ⟨hyq.trans hqp, fun _ h ↦ hdc (hys h), fun i hiy hip ↦ ?_, hdy, hky⟩
    by_cases hq : i ∈ joined h q
    exacts [hnew i hq hip, hdc (hym i hiy hq)]
  obtain ⟨f, hf, -, s, v, hran, hs, hs0, hrun, hv⟩ :=
    TreePoset.exists_run (S.stages_mem H.left.1 hW) (stage_mem hp hpK hc hb') hW hcnt (hw hpK)
      hr hR
  have hstep := fun n ↦ (hrun n).1
  have hparts (n) : ∃ q d, s n = ZFSet.pair q d ∧ q ∈ conds V X I ∧ q ∈ K := by
    obtain ⟨q, hq, d, -, he, -⟩ := ZFSet.mem_pairSep.mp (hs n)
    exact ⟨q, d, he, ZFSet.mem_inter.mp hq⟩
  choose P C he hP using hparts
  simp only [Step, he, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, hC0⟩ := ZFSet.pair_inj.mp ((he 0).symm.trans hs0)
  have hle (m n : ℕ) (hmn : m ≤ n) :
      S.poset.Le (P n) (P m) ∧ C n ⊆ C m ∧
        ∀ i ∈ joined h (P n), i ∉ joined h (P m) → i ∈ C m := by
    induction n, hmn using Nat.le_induction with
    | base => exact ⟨.refl (hP _).1, fun _ h ↦ h, fun _ h hn ↦ (hn h).elim⟩
    | succ n _ ih =>
      obtain ⟨hp, hc, hnew, -⟩ := hstep n
      refine ⟨hp.trans ih.1, fun _ h ↦ ih.2.1 (hc h), fun i hi hn ↦ ?_⟩
      by_cases hm : i ∈ joined h (P n)
      exacts [ih.2.2 i hm hn, ih.2.1 (hnew i hi hm)]
  let a := ZFSet.sep (fun i ↦ ∃ x ∈ ran f, i ∈ joined h (fst x)) X
  have haV : a ∈ V := by
    have hf' := ran_mem hf
    have hh := H.map_mem
    refine sep_mem_of_definable ?_ S.space
    unfold joined
    zfdef [definable_fst] <;> exact fun _ ↦ fst_mem
  have ha (i) : i ∈ a ↔ ∃ n, i ∈ joined h (P n) := by
    constructor
    · intro hi
      obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨n, rfl⟩ := (hran _).mp hx
      rw [he, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, hn⟩
      refine ZFSet.mem_sep.mpr ⟨S.sub (S.joined_mem H hi (hP n).1 (hP n).2) hn,
        s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [he, fst_pair]
  have hnew (n) : ∀ i ∈ a, i ∉ joined h (P n) → i ∈ C n := by
    intro i hi hn
    obtain ⟨m, hm⟩ := (ha i).mp hi
    have hm' := S.joined_mono H (hP m).2 (hP _).2 (hle m _ (le_max_left m n)).1 hm
    exact (hle n _ (le_max_right m n)).2.2 i hm' hn
  refine ⟨a, S.mono haV ?_ (S.add (S.joined_mem H hi (hP 0).1 (hP 0).2) hc), P, hP, hP0,
    fun n m h ↦ (hle n m h).1, ?_, fun n i hi ↦ (ha i).mpr ⟨n, hi⟩, ?_, ?_⟩
  · intro i hi
    by_cases hm : i ∈ joined h (P 0)
    exacts [ZFSet.mem_union.mpr (.inl hm), ZFSet.mem_union.mpr (.inr (hC0 ▸ hnew 0 i hi hm))]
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
  · intro z hz
    obtain ⟨n, -, hn⟩ := hv z hz 0
    have hrun' := (hrun n).2
    simp only [he, fst_pair, snd_pair, hn] at hrun'
    obtain ⟨q, hq, d, hd, hle, hs, ht, hg⟩ := hrun'
    refine ⟨_, q, hq, d, hd, hle, fun i hi hq ↦ ?_, hg⟩
    by_cases hy : i ∈ joined h (P (n + 1))
    exacts [ht i hy hq, hs (hnew _ i hi hy)]

/-- **Fusion over isomorphic submodels.** The limit contains the points of
all stages and their images, and keeps every promise in `W` which is kept
on the union of the two sets of points at all sufficiently late stages. -/
theorem pairedFusion (H : IsoPair V θ K L h) (hi : apply h I = I)
    (hl : S.poset.le ∈ K) (hp : p ∈ conds V X I) (hpK : p ∈ K)
    (hW : W ∈ V) (hw : K ⊆ W) (hw' : L ⊆ W) (hcnt : IsCountableIn V W) :
    ∃ a ∈ I, ∃ P : ℕ → ZFSet.{u}, (∀ n, P n ∈ conds V X I ∧ P n ∈ K) ∧ P 0 = p ∧
      (∀ n m, n ≤ m → S.poset.Le (P m) (P n)) ∧
      (∀ D ∈ K, S.poset.IsDense D → ∃ n, P n ∈ D) ∧ (∀ n, joined h (P n) ⊆ a) ∧
      ∀ z ∈ W, (∃ n, ∀ m ≥ n, Keeps I 𝒯 z (joined h (P m)) ∅) → Keeps I 𝒯 z a ∅ := by
  obtain ⟨a, ha, P, hP, h0, hle, hd, hs, hk, -⟩ := S.pairedFusionWith H hi hl hp hpK hW
    hw hw' hcnt (G := fun _ _ _ ↦ True) (by zfdef) fun _ _ p hp hpk c hc hb ↦
      ⟨p, hpk, c, hc, .refl hp, hb, subset_rfl, fun _ h hn ↦ (hn h).elim, trivial⟩
  exact ⟨a, ha, P, hP, h0, hle, hd, hs, hk⟩

/-- **Fusion.** The limit support can keep all promises in a countable
set `W` which are kept at all sufficiently late stages. -/
theorem fusion (hK : Model V θ K) (hl : S.poset.le ∈ K) (hp : p ∈ conds V X I) (hpK : p ∈ K)
    (hW : W ∈ V) (hw : K ⊆ W) (hcnt : IsCountableIn V W) :
    ∃ a ∈ I, ∃ P : ℕ → ZFSet.{u}, (∀ n, P n ∈ conds V X I ∧ P n ∈ K) ∧ P 0 = p ∧
      (∀ n m, n ≤ m → S.poset.Le (P m) (P n)) ∧
      (∀ D ∈ K, S.poset.IsDense D → ∃ n, P n ∈ D) ∧ (∀ n, fst (P n) ⊆ a) ∧
      ∀ z ∈ W, (∃ n, ∀ m ≥ n, Keeps I 𝒯 z (fst (P m)) ∅) → Keeps I 𝒯 z a ∅ := by
  obtain ⟨h, H, hh⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  obtain ⟨a, ha, P, hP, h0, hle, hd, hs, hk⟩ :=
    S.pairedFusion H (hh _ (components hK hp hpK).2.2.1) hl hp hpK hW hw hw hcnt
  refine ⟨a, ha, P, hP, h0, hle, hd, fun n _ hx ↦ hs n (ZFSet.mem_union.mpr (.inl hx)), ?_⟩
  rintro z hz ⟨n, hn⟩
  refine hk z hz ⟨n, fun m hm ↦ ?_⟩
  rw [joined, hh _ (components hK (hP m).1 (hP m).2).1]
  exact (hn _ hm).mono (fun _ hx h ↦ (h ((ZFSet.mem_union.mp hx).elim id id)).elim)
    (ZFSet.empty_subset _)

end IsPIdeal

end TopologyByExample.Forcing.ThinSets
