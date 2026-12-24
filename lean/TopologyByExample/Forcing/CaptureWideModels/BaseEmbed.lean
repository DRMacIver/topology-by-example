/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerIso
public import TopologyByExample.Forcing.CaptureWideModels.RemapStageData
public import TopologyByExample.Forcing.CaptureWideModels.BaseTowerLift

/-!
# Base-to-stage embeddings and coherent generic Cantor tuples

For every `S : RemapStageData s c P_tag δ` and every arity `n : ℕ`:

1. `baseEmbedIter`: complete embedding `(extraZeroLift s c n) ↪ (S.iters n).poset`
   sending `a ↦ ZFSet.pair a ∅`.
2. `baseEmbedIter_comm`: commutes strictly with `S.emb n k` and
   `padRightEmbedLift s c n k` (since `remapCondAt P_tag S.kinds (n + 1) ∅ = ∅`).
3. `iterZName`: canonical `(roPoset (S.iters n).poset)`-name for the generic
   `n`-tuple of Sacks reals from cut `0`, defined via `roEmbedName` and
   `(baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)`.
4. `iterZName_isName`, `iterZName_mem_tuples`, and `iterZName_dropLast`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-- Helper: `remapCondAt P_tag kinds m ∅ = ∅`. -/
theorem remapCondAt_empty_be {M : CTM.{u}} (P : TagPartition M) (kinds : ZFSet.{u})
    (m : ℕ) : remapCondAt P kinds m ∅ = ∅ :=
  have he : IsFunction (∅ : ZFSet.{u}) :=
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  ZFSet.ext fun z ↦
    ⟨fun hz ↦ by
        obtain ⟨_, _, h0, _⟩ := (mem_remapCondAt he).mp hz
        exact (ZFSet.notMem_empty _ h0).elim,
     fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩

/-- Complete embedding `(extraZeroLift s c n) ↪ (S.iters n).poset` sending
`a ↦ ZFSet.pair a ∅`. -/
def baseEmbedIter (S : RemapStageData s c P_tag δ) (n : ℕ) :
    CompleteEmbedding (extraZeroLift s c n) (S.iters n).poset :=
  let B₀ := extraZeroLift s c n
  let I := S.iters n
  let fn := ZFSet.pairSep (fun a q ↦ q = ZFSet.pair a ∅) B₀.P I.poset.P
  have hfn_m : fn ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    exact pairSep_mem (by zfdef) B₀.P_mem I.poset.P_mem
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
  have hfn_f : ZFSet.IsFunc B₀.P I.poset.P fn :=
    ⟨Filling.pairSep_subset, fun a ha ↦
      ⟨ZFSet.pair a ∅, Filling.pair_mem_pairSep.mpr
        ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩,
       fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hfn_app : ∀ a ∈ B₀.P, apply fn a = ZFSet.pair a ∅ := fun a ha ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := hfn_app _ B₀.one_mem_P
    mono := fun a ha b hb hle ↦ by
      rw [hfn_app a ha, hfn_app b hb]
      exact I.le_iff.mpr ⟨ha, h0_pool, hb, h0_pool, hle, fun _ h ↦ h,
        fun l hl ↦ by obtain ⟨_, hy⟩ := mem_dom.mp hl; exact (ZFSet.notMem_empty _ hy).elim⟩
    incompat := fun a ha b hb hinc ⟨w, hw, hwa, hwb⟩ ↦ by
      obtain ⟨d, hd, u, hu, rfl⟩ := ZFSet.mem_prod.mp hw
      rw [hfn_app a ha] at hwa; rw [hfn_app b hb] at hwb
      exact hinc ⟨d, hd, (I.le_iff.mp hwa).2.2.2.2.1, (I.le_iff.mp hwb).2.2.2.2.1⟩
    reduction := fun q hq ↦ by
      obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp hq
      refine ⟨b, hb, fun a ha hab ↦ ?_⟩
      rw [hfn_app a ha]
      refine ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ?_, ?_⟩
      · exact I.le_iff.mpr ⟨ha, hu, ha, h0_pool, B₀.le_refl a ha,
          fun _ h ↦ by obtain ⟨_, hy⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ hy).elim,
          fun _ hl ↦ by obtain ⟨_, hy⟩ := mem_dom.mp hl; exact (ZFSet.notMem_empty _ hy).elim⟩
      · have hrefl := (I.le_iff.mp (I.poset.le_refl (ZFSet.pair a u)
          (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩))).2.2.2.2.2.2
        exact I.le_iff.mpr ⟨ha, hu, hb, hu, hab, fun _ h ↦ h, hrefl⟩ }

/-- Evaluation of `baseEmbedIter S n` on `a ∈ (extraZeroLift s c n).P`. -/
theorem apply_baseEmbedIter (S : RemapStageData s c P_tag δ) (n : ℕ)
    {a : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) :
    apply (baseEmbedIter S n).fn a = ZFSet.pair a ∅ := by
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
  exact apply_eq_of_mem (isFunction_of_isFunc (baseEmbedIter S n).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩, rfl⟩)

/-- `baseEmbedIter` commutes strictly with `S.emb n k` and `padRightEmbedLift`. -/
theorem baseEmbedIter_comm (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {a : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) :
    apply (S.emb n k).fn (apply (baseEmbedIter S n).fn a) =
      apply (baseEmbedIter S (n + k)).fn (apply (padRightEmbedLift s c n k).fn a) := by
  have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
  have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
  rw [apply_baseEmbedIter S n ha, apply_baseEmbedIter S (n + k) hpa]
  cases k with
  | zero =>
    rw [S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)]
    have hfn : (padRightEmbedLift s c n 0).fn = padZeroGraph c n 0 := rfl
    rw [hfn, apply_padZeroGraph c ha]
    have hf := c.forest.mem_power.mp ha
    have heq : a = padRight n 0 a :=
      CaptureTraces.func_ext hf (padRight_func c hf) fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        change _ = apply (zfFinSeq (n + 0) fun r : Fin (n + 0) ↦
          if r.val < n then apply a (zfNat r.val) else rndBinSeqs) (zfNat j.val)
        rw [tuple_apply, ite_eq_left (by have := j.isLt; omega)]
    rw [← heq]
  | succ m =>
    rw [S.apply_emb_succ n m (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩),
      apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (m + 1)))
        (padRightEmbedLift s c n (m + 1)) ha h0_pool,
      remapCondAt_empty_be]

/-- Canonical `(roPoset (S.iters n).poset)`-name for the generic `n`-tuple
of Sacks reals from cut `0`. -/
def iterZName (S : RemapStageData s c P_tag δ) (n : ℕ) : ZFSet.{u} :=
  ForcingOrderIso.roEmbedName (S.iters n).poset
    ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n))

/-- `iterZName S n` is a valid `(roPoset (S.iters n).poset)`-name. -/
theorem iterZName_isName (S : RemapStageData s c P_tag δ) (n : ℕ) :
    Name (roPoset (S.iters n).poset) (iterZName S n) :=
  ⟨ForcingOrderIso.roEmbedName_mem (S.iters n).poset
      ((baseEmbedIter S n).mapName_mem ((baseTowerLift s c).z_isName n).mem),
   ForcingOrderIso.roEmbedName_isName (S.iters n).poset
      ((baseEmbedIter S n).isName_mapName ((baseTowerLift s c).z_isName n).isName)⟩

/-- Generic evaluation of `iterZName S n` equals the cut-`0` tuple evaluated
on the pulled-back base generic. -/
theorem val_iterZName (S : RemapStageData s c P_tag δ) (n : ℕ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G) :
    val (roFilter (S.iters n).poset G) (iterZName S n) =
      val ((baseEmbedIter S n).preimage G) ((baseTowerLift s c).z_name n) := by
  unfold iterZName
  rw [ForcingOrderIso.val_roEmbedName (S.iters n).poset hG
      ((baseEmbedIter S n).isName_mapName ((baseTowerLift s c).z_isName n).isName),
    (baseEmbedIter S n).val_mapName ((baseTowerLift s c).z_isName n).isName]

/-- `iterZName S n` evaluates to a tuple in `(2^ω)^n` in every
`roPoset (S.iters n).poset`-generic extension. -/
theorem iterZName_mem_tuples (S : RemapStageData s c P_tag δ) (n : ℕ)
    {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (S.iters n).poset) H) :
    val H (iterZName S n) ∈
      tuples (s.middle.extend (roPoset (S.iters n).poset) hH).carrier
        (cantorRealsIn (s.middle.extend (roPoset (S.iters n).poset) hH).carrier) (zfNat n) := by
  let G := roPreFilter (S.iters n).poset H
  obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH
  have hG₀ : IsGeneric (extraZeroLift s c n) ((baseEmbedIter S n).preimage G) :=
    (baseEmbedIter S n).preimage_isGeneric hG
  have hz₀ := (baseTowerLift s c).z_mem_tuples n _ hG₀
  have hsub : (s.middle.extend (extraZeroLift s c n) hG₀).carrier ⊆
      (s.middle.extend (roPoset (S.iters n).poset) hH).carrier := by
    intro x hx
    obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    refine ⟨ForcingOrderIso.roEmbedName (S.iters n).poset ((baseEmbedIter S n).mapName τ),
      ForcingOrderIso.roEmbedName_mem (S.iters n).poset ((baseEmbedIter S n).mapName_mem hτm),
      ForcingOrderIso.roEmbedName_isName (S.iters n).poset
        ((baseEmbedIter S n).isName_mapName hτn), ?_⟩
    have hv : val (roFilter (S.iters n).poset G)
        (ForcingOrderIso.roEmbedName (S.iters n).poset ((baseEmbedIter S n).mapName τ)) =
        val ((baseEmbedIter S n).preimage G) τ := by
      rw [ForcingOrderIso.val_roEmbedName (S.iters n).poset hG
          ((baseEmbedIter S n).isName_mapName hτn),
        (baseEmbedIter S n).val_mapName hτn]
    exact (congrArg (fun F ↦ val F _) hHF.symm).trans hv
  have hveq : val H (iterZName S n) =
      val ((baseEmbedIter S n).preimage G) ((baseTowerLift s c).z_name n) :=
    (congrArg (fun F ↦ val F (iterZName S n)) hHF.symm).trans (val_iterZName S n hG)
  rw [hveq]
  exact cantor_tuples_sub hsub n hz₀

/-- Coherence of `iterZName` under `roProjGraph (S.emb n k)`. -/
theorem iterZName_dropLast (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (S.iters (n + k)).poset) H) :
    dropLast n (val H (iterZName S (n + k))) =
      val (projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) H)
        (iterZName S n) := by
  let G := roPreFilter (S.iters (n + k)).poset H
  obtain ⟨hG, hHF, -⟩ := roPreFilter_generic hH
  have hG_n : IsGeneric (S.iters n).poset ((S.emb n k).preimage G) :=
    (S.emb n k).preimage_isGeneric hG
  have hproj_ro : projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) H =
      roFilter (S.iters n).poset ((S.emb n k).preimage G) :=
    roProjImage_eq_roFilter_preimage (S.emb n k) hH
  rw [hproj_ro, ← hHF, val_iterZName S (n + k) hG, val_iterZName S n hG_n]
  have hG₀_nk : IsGeneric (extraZeroLift s c (n + k)) ((baseEmbedIter S (n + k)).preimage G) :=
    (baseEmbedIter S (n + k)).preimage_isGeneric hG
  have hdrop : dropLast n
      (val ((baseEmbedIter S (n + k)).preimage G) ((baseTowerLift s c).z_name (n + k))) =
      val (projImage (extraZeroLift s c n) (forgetZero c n k)
        ((baseEmbedIter S (n + k)).preimage G))
        ((baseTowerLift s c).z_name n) :=
    (baseTowerLift s c).z_dropLast n k _ hG₀_nk
  have hpre_eq : projImage (extraZeroLift s c n) (forgetZero c n k)
      ((baseEmbedIter S (n + k)).preimage G) =
      (baseEmbedIter S n).preimage ((S.emb n k).preimage G) := by
    ext a; constructor
    · rintro ⟨ha, b, ⟨hb, hbG⟩, hle⟩
      refine ⟨ha, (baseEmbedIter S n).apply_mem_P ha, ?_⟩
      have hemb_b : (S.iters (n + k)).poset.Le (apply (baseEmbedIter S (n + k)).fn b)
          (apply (S.emb n k).fn (apply (baseEmbedIter S n).fn a)) := by
        have hpull : (extraZeroLift s c (n + k)).Le b
            (apply (padRightEmbedLift s c n k).fn a) := by
          have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
          rw [hfn, apply_padZeroGraph c ha]
          exact (baseTowerLift s c).pull_cone n k b a hb ha hle
        have hmono := (baseEmbedIter S (n + k)).mono b hb _
          (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha) hpull
        rwa [← baseEmbedIter_comm S n k ha] at hmono
      exact hG.upward hbG ((S.emb n k).apply_mem_P ((baseEmbedIter S n).apply_mem_P ha)) hemb_b
    · rintro ⟨ha, _, haG⟩
      refine ⟨ha, apply (padRightEmbedLift s c n k).fn a,
        ⟨apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha,
          by rwa [← baseEmbedIter_comm S n k ha]⟩,
        by
          have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
          have hfe : apply (forgetZero c n k) (padRight n k a) = a :=
            (baseTowerLift s c).forget_embed n k a ha
          rw [hfn, apply_padZeroGraph c ha, hfe]
          exact (extraZeroLift s c n).le_refl a ha⟩
  rwa [hpre_eq] at hdrop

end TopologyByExample.Forcing.CaptureWideModels
