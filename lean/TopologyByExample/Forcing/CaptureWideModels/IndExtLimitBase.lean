/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadAssembly
public import TopologyByExample.Forcing.CaptureWideModels.PosExtCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitSections
public import TopologyByExample.Forcing.CaptureWideModels.LimitStat2
public import TopologyByExample.Forcing.CaptureWideModels.TowerStepAdapters
public import TopologyByExample.Forcing.CaptureTheta.FanStepCodePos
public import TopologyByExample.Forcing.CaptureTheta.CodeReading
public import TopologyByExample.Forcing.Layer015
public import TopologyByExample.Forcing.Layer018

/-!
# Shared helpers for limit steps on `IndExtState`

Provides reusable stage-prefix, ccc-positivity, countable stabilization, and
regular-open cut-bounding lemmas shared by `IndExtLimitUncountable.lean`
(`cf(δ) > ω`) and `IndExtLimitCfOmega.lean` (`cf(δ) = ω`):

1. Stage-prefix poset equality and generic projection:
   - `pair_stage_poset_eq_of_res`
   - `pair_limit_proj_generic`
   - `val_iterZName_stage_eq`
   - `remapCondAt_congr_dom`
   - `apply_emb_stage_eq`
   - `stage_preimage_eq`
2. CCC positivity invariance and Cantor-code upward persistence:
   - `positive_iff_submodel_of_ccc`
   - `evalCodeOn_iff_of_sub_cantor`
   - `evalCodeOn_stage_iff`
3. Countable stabilization under `HasCCC` and uncountable cofinality:
   - `stabilize_subset_of_countable`
   - `stabilize_borel_code`
   - `hasEval_of_code_and_rank`
   - `exists_ro_cut_of_ccc_hcof`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ j : ZFSet.{u}}

/-! ### 1. Stage-prefix poset equality, generic projection, and embedding agreement -/

/-- If `I : PairIter C B f δ` and `J : PairIter C B f' j` with `j ⊆ δ` agree on
all coordinates `< j`, then `(I.stage j hj).poset = J.poset`. -/
theorem pair_stage_poset_eq_of_res {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f f' : ZFSet.{u}}
    (I : PairIter C B f δ) (J : PairIter C B f' j) (hj : j ∈ δ)
    (hres : restrict f j = restrict f' j) :
    (I.stage j hj).poset = J.poset := by
  have hlt : ∀ l ∈ j, apply f l = apply f' l := fun l hl ↦ by
    have hm := pair_apply_mem J.fn (J.domain hl)
    have h2 : ZFSet.pair l (apply f' l) ∈ restrict f j := by
      rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem I.fn (mem_restrict.mp h2).1
  refine forcingPoset_ext_ies rfl ?_ rfl
  refine ZFSet.ext fun z ↦ ?_
  change z ∈ (I.stage j hj).rel ↔ z ∈ J.rel
  unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
      pairExtends_congr_lt (fun l hl ↦ hlt l hl) (mem_pool.mp hv)

/-- Restricting a generic filter `G` of `I.poset` (at cut `δ`) to `J.poset.P`
(at an earlier cut `j ∈ δ` with matching book restriction) yields a generic
filter `G_j` of `J.poset` with `M[G_j] ⊆ M[G]`. -/
theorem pair_limit_proj_generic {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f f' : ZFSet.{u}}
    (I : PairIter C B f δ) (J : PairIter C B f' j) (hj : j ∈ δ)
    (hres : restrict f j = restrict f' j)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) :
    ∃ hGj : IsGeneric J.poset { p | p ∈ J.poset.P ∧ p ∈ G },
      (M.extend J.poset hGj).carrier ⊆ (M.extend I.poset hG).carrier := by
  have heq := pair_stage_poset_eq_of_res I J hj hres
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  let K := I.stage j hj
  have hgK : IsGeneric K.poset (I.projFilter K G) := I.projFilter_generic K hsub hG
  have hfeq : { p | p ∈ J.poset.P ∧ p ∈ G } = I.projFilter K G := by
    ext p; constructor
    · rintro ⟨hpP, hpG⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have hup : u ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono hsub)
      refine ⟨hpP, ZFSet.pair a u, hpG, ?_⟩
      rw [PairIter.apply_cutGraph I K hsub ha hup, (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      exact K.poset.le_refl _ hpP
    · rintro ⟨hpP, q, hqG, hqle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      rw [PairIter.apply_cutGraph I K hsub hb hv] at hqle
      have hrv : C.Valid δ (restrict v j) :=
        ((mem_pool.mp hv).cut K.mem).mono hsub
      have hqr : I.poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v j)) :=
        I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B.le_refl b hb,
          I.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩
      have hrG : ZFSet.pair b (restrict v j) ∈ G :=
        hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩) hqr
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have h1 := K.le_iff.mp hqle
      have hIle : I.poset.Le (ZFSet.pair b (restrict v j)) (ZFSet.pair a u) :=
        I.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha,
          mem_pool.mpr ((mem_pool.mp hu).mono hsub), h1.2.2.2.2.1, h1.2.2.2.2.2⟩
      exact ⟨hpP, hG.upward hrG
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩) hIle⟩
  have haux : ∀ {Q₁ Q₂ : ForcingPoset M.carrier} {H₁ H₂ : Set ZFSet.{u}},
      Q₁ = Q₂ → H₁ = H₂ → IsGeneric Q₂ H₂ → IsGeneric Q₁ H₁ := by
    rintro _ _ _ _ rfl rfl; exact id
  have hGj : IsGeneric J.poset { p | p ∈ J.poset.P ∧ p ∈ G } := haux heq.symm hfeq hgK
  refine ⟨hGj, ?_⟩
  have hsubK : (M.extend K.poset hgK).carrier ⊆ (M.extend I.poset hG).carrier :=
    projImage_ext_sub (I.hasProjection_cut K hsub) hG
  have hceq : (M.extend J.poset hGj).carrier = (M.extend K.poset hgK).carrier := by
    have aux : ∀ {Q₁ Q₂ : ForcingPoset M.carrier} {H₁ H₂ : Set ZFSet.{u}}
        (hQ : Q₁ = Q₂) (hH : H₁ = H₂) (h1 : IsGeneric Q₁ H₁) (h2 : IsGeneric Q₂ H₂),
        (M.extend Q₁ h1).carrier = (M.extend Q₂ h2).carrier := by
      rintro _ _ _ _ rfl rfl _ _; rfl
    exact aux heq.symm hfeq hGj hgK
  rw [hceq]; exact hsubK

/-- `iterZName` evaluates to the exact same tuple of Cantor reals at `S` and
at any earlier stage `Sj` with matching book restriction. -/
theorem val_iterZName_stage_eq {S : RemapStageData s c P_tag δ}
    {Sj : RemapStageData s c P_tag j} (_hj : j ∈ δ) (n : ℕ)
    (hres : restrict (S.books n) j = restrict (Sj.books n) j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G)
    (hGj : IsGeneric (Sj.iters n).poset { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ G }) :
    val (roFilter (S.iters n).poset G) (iterZName S n) =
      val (roFilter (Sj.iters n).poset { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ G })
        (iterZName Sj n) := by
  have _ := hres
  rw [val_iterZName S n hG, val_iterZName Sj n hGj]
  have h0j : (∅ : ZFSet.{u}) ∈ s.base.pool j := mem_pool.mpr (s.base.empty_valid j)
  have hpre : (baseEmbedIter S n).preimage G =
      (baseEmbedIter Sj n).preimage { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ G } := by
    ext a; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
    refine and_congr_right fun ha ↦ ?_
    rw [apply_baseEmbedIter S n ha, apply_baseEmbedIter Sj n ha]
    have hp : ZFSet.pair a ∅ ∈ (Sj.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, h0j⟩
    exact ⟨fun h ↦ ⟨hp, h⟩, fun h ↦ h.2⟩
  rw [hpre]

/-- `remapCondAt` depends only on the values of `kinds` on `dom u`. -/
theorem remapCondAt_congr_dom {M : CTM.{u}} (P : TagPartition M)
    {k₁ k₂ : ZFSet.{u}} {m : ℕ} {u : ZFSet.{u}} (hu : IsFunction u)
    (hagree : ∀ l ∈ dom u, apply k₁ l = apply k₂ l) :
    remapCondAt P k₁ m u = remapCondAt P k₂ m u := by
  ext z; rw [mem_remapCondAt hu, mem_remapCondAt hu]
  refine exists_congr fun l ↦ exists_congr fun e ↦ and_congr_right fun hl ↦ ?_
  rw [show remapEntryAt P k₁ m l e = remapEntryAt P k₂ m l e from by
    unfold remapEntryAt; rw [hagree l (mem_dom.mpr ⟨e, hl⟩)]]

/-- When `restrict S.kinds j = restrict Sj.kinds j` and `restrict (S.books _) j`
agrees with `Sj`, `S.emb n k` agrees with `Sj.emb n k` on `(Sj.iters n).poset.P`. -/
theorem apply_emb_stage_eq {S : RemapStageData s c P_tag δ}
    {Sj : RemapStageData s c P_tag j} (hj : j ∈ δ)
    (hkinds : restrict S.kinds j = restrict Sj.kinds j)
    (hres : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    (n k : ℕ) {p : ZFSet.{u}} (hp : p ∈ (Sj.iters n).poset.P) :
    apply (S.emb n k).fn p = apply (Sj.emb n k).fn p := by
  cases k with
  | zero =>
    have hsub : j ⊆ δ := (S.iters n).ord.isTransitive j hj
    have hpS : p ∈ (S.iters n).poset.P := by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩
    rw [S.apply_emb_zero n hpS, Sj.apply_emb_zero n hp]
  | succ k =>
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have hsub : j ⊆ δ := (S.iters n).ord.isTransitive j hj
    have huS : u ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono hsub)
    -- Use `apply_remapGraph` directly on both sides.
    have h1 := apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha huS
    have h2 := apply_remapGraph P_tag Sj.kinds_mem (n + 1) (Sj.iters n) (Sj.iters (n + (k + 1)))
      (padRightEmbedLift s c n (k + 1)) ha hu
    have _ := hres
    change apply (remapGraph P_tag S.kinds (n + 1) (S.iters n) (S.iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)).fn) (ZFSet.pair a u) =
      apply (remapGraph P_tag Sj.kinds (n + 1) (Sj.iters n) (Sj.iters (n + (k + 1)))
        (padRightEmbedLift s c n (k + 1)).fn) (ZFSet.pair a u)
    rw [h1, h2]
    refine congrArg (ZFSet.pair _) (remapCondAt_congr_dom P_tag (mem_pool.mp hu).fn fun l hl ↦ ?_)
    have hlj : l ∈ j := (mem_pool.mp hu).bound hl
    have heq_l : ∀ {x : ZFSet.{u}},
        ZFSet.pair l x ∈ S.kinds ↔ ZFSet.pair l x ∈ Sj.kinds := fun {x} ↦ by
      constructor
      · intro h
        have h' : ZFSet.pair l x ∈ restrict Sj.kinds j :=
          hkinds ▸ pair_mem_restrict.mpr ⟨h, hlj⟩
        exact (mem_restrict.mp h').1
      · intro h
        have h' : ZFSet.pair l x ∈ restrict S.kinds j :=
          hkinds.symm ▸ pair_mem_restrict.mpr ⟨h, hlj⟩
        exact (mem_restrict.mp h').1
    change ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ S.kinds) (ran S.kinds)) =
      ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair l y ∈ Sj.kinds) (ran Sj.kinds))
    congr 1; ext y; simp only [ZFSet.mem_sep, mem_ran]
    exact ⟨fun ⟨_, h⟩ ↦ ⟨⟨l, heq_l.mp h⟩, heq_l.mp h⟩,
      fun ⟨_, h⟩ ↦ ⟨⟨l, heq_l.mpr h⟩, heq_l.mpr h⟩⟩

/-- Restricting `(S.emb n k).preimage G` to stage `j` equals
`(Sj.emb n k).preimage (G ↾ j)`. -/
theorem stage_preimage_eq {S : RemapStageData s c P_tag δ}
    {Sj : RemapStageData s c P_tag j} (hj : j ∈ δ)
    (hkinds : restrict S.kinds j = restrict Sj.kinds j)
    (hres : ∀ m, restrict (S.books m) j = restrict (Sj.books m) j)
    (n k : ℕ) {G : Set ZFSet.{u}} :
    (Sj.emb n k).preimage { p | p ∈ (Sj.iters (n + k)).poset.P ∧ p ∈ G } =
      { p | p ∈ (Sj.iters n).poset.P ∧ p ∈ (S.emb n k).preimage G } := by
  ext p; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
  have hsub : j ⊆ δ := (S.iters n).ord.isTransitive j hj
  constructor
  · rintro ⟨hp, hmp, hG⟩
    have hpS : p ∈ (S.iters n).poset.P := by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩
    refine ⟨hp, hpS, ?_⟩
    rwa [apply_emb_stage_eq hj hkinds hres n k hp]
  · rintro ⟨hp, _, hG⟩
    have hmp : apply (Sj.emb n k).fn p ∈ (Sj.iters (n + k)).poset.P :=
      (Sj.emb n k).apply_mem_P hp
    refine ⟨hp, hmp, ?_⟩
    rwa [← apply_emb_stage_eq hj hkinds hres n k hp]

/-! ### 2. CCC positivity invariance and Cantor-code persistence -/

/-- Under a ccc forcing `P` over `M`, positivity of a ground-or-intermediate
set `B ∈ W₁` (with `M ⊆ W₁ ⊆ M[G]`) with respect to a ground set `X ∈ M`
is absolute between `W₁` and `M[G]`. -/
theorem positive_iff_submodel_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    (hMW₁ : M.carrier ⊆ W₁) (hW₁W₂ : W₁ ⊆ (M.extend P hG).carrier)
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier) (k : ℕ) :
    Positive (M.extend P hG).carrier X (zfNat k) B ↔ Positive W₁ X (zfNat k) B := by
  have hteq : tuples (M.extend P hG).carrier X (zfNat k) = tuples W₁ X (zfNat k) :=
    CaptureEvents.tuples_ext hW₁W₂ (hMW₁ hXM) (zfNat_mem_omega k)
  constructor
  · intro hpos E₀ hE₀m hE₀X hE₀c
    have hE₀c₂ : IsCountableIn (M.extend P hG).carrier E₀ := by
      obtain ⟨f, hfm, hf⟩ := hE₀c; exact ⟨f, hW₁W₂ hfm, hf⟩
    obtain ⟨t, ht, hd, ha, htB⟩ := hpos E₀ (hW₁W₂ hE₀m) hE₀X hE₀c₂
    exact ⟨t, hteq ▸ ht, hd, ha, htB⟩
  · intro hpos E₀ hE₀m hE₀X hE₀c
    obtain ⟨E₁, hE₁M, hE₀E₁, hE₁X, hE₁c⟩ :=
      hasCCC_cover_countable_subset hccc hG hXM hE₀m hE₀X hE₀c
    have hE₁c₁ : IsCountableIn W₁ E₁ := by
      obtain ⟨f, hfm, hf⟩ := hE₁c; exact ⟨f, hMW₁ hfm, hf⟩
    obtain ⟨t, ht, hd, ha, htB⟩ := hpos E₁ (hMW₁ hE₁M) hE₁X hE₁c₁
    exact ⟨t, hteq.symm ▸ ht, hd, fun i hi hmem ↦ ha i hi (hE₀E₁ hmem), htB⟩

/-- Upward-and-downward absoluteness of `evalCodeOn` for Cantor codes evaluated
in `V ⊆ W` on tuples belonging to `V`. -/
theorem evalCodeOn_iff_of_sub_cantor {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W)
    {k : ℕ} {C A y : ZFSet.{u}} (hCm : C ∈ V)
    (hEv : HasEval V (cantorRealsIn V) (zfNat k) C A)
    (hy : y ∈ tuples V (cantorRealsIn V) (zfNat k)) :
    evalCodeOn W k C y ↔ evalCodeOn V k C y := by
  have hEvW := hasEval_lift hVW cantorRealsIn_mem (zfNat_mem_omega k) hCm hEv
  obtain ⟨AW, hAWm, hEvW', hiff⟩ := hEvW
  -- Note `hasEval_cantor_lift` ensures evaluation over `cantorRealsIn W`.
  obtain ⟨BW, hBWm, hEBW⟩ := hasEval_cantor_lift hVW hCm hEv
  rw [evalCodeOn_iff_of_hasEval hEBW, evalCodeOn_iff_of_hasEval hEv]
  have hEv_sub : HasEval W (cantorRealsIn V) (zfNat k) C
      (BW ∩ tuples W (cantorRealsIn V) (zfNat k)) :=
    hasEval_trace (hVW cantorRealsIn_mem) (fun z hz ↦ by
      obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp hz
      exact mem_cantorRealsIn.mpr ⟨hVW hzm, hzf⟩) hEBW
  have heqA : AW = BW ∩ tuples W (cantorRealsIn V) (zfNat k) := HasEval.unique hEvW' hEv_sub
  rw [hiff y hy, heqA, ZFSet.mem_inter]
  have hyW : y ∈ tuples W (cantorRealsIn V) (zfNat k) := by
    have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mp hy
    exact (mem_tuples (hVW cantorRealsIn_mem) (zfNat_mem_omega k)).mpr htf
  exact (and_iff_left hyW).symm

/-- Convenience wrapper: for a code `C` evaluated in `W_j` (a stage extension
contained in `W`), `evalCodeOn` on `dropFirst n k (val (roFilter G) (iterZName S (n+k)))`
agrees between `W_j` and `W` whenever the tuple already lies in `W_j`. -/
theorem evalCodeOn_stage_iff {S : RemapStageData s c P_tag δ}
    {Sj : RemapStageData s c P_tag j} (hj : j ∈ δ)
    (n k : ℕ) (hres : restrict (S.books (n + k)) j = restrict (Sj.books (n + k)) j)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters (n + k)).poset G)
    (hGj : IsGeneric (Sj.iters (n + k)).poset { p | p ∈ (Sj.iters (n + k)).poset.P ∧ p ∈ G })
    (hsub : (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier ⊆
      (s.middle.extend (S.iters (n + k)).poset hG).carrier)
    {C A : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier)
    (hEv : HasEval (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier
      (cantorRealsIn (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier) (zfNat k) C A) :
    evalCodeOn (s.middle.extend (S.iters (n + k)).poset hG).carrier k C
        (dropFirst n k (val (roFilter (S.iters (n + k)).poset G) (iterZName S (n + k)))) ↔
      evalCodeOn (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier k C
        (dropFirst n k (val (roFilter (Sj.iters (n + k)).poset
          { p | p ∈ (Sj.iters (n + k)).poset.P ∧ p ∈ G }) (iterZName Sj (n + k)))) := by
  rw [val_iterZName_stage_eq hj (n + k) hres hG hGj]
  have hz_mem := iterZName_mem_tuples Sj (n + k) (ro_generic_of hGj).1
  have hce : (s.middle.extend (roPoset (Sj.iters (n + k)).poset) (ro_generic_of hGj).1).carrier =
      (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier := (ro_generic_of hGj).2
  have hz_raw : val (roFilter (Sj.iters (n + k)).poset
      { p | p ∈ (Sj.iters (n + k)).poset.P ∧ p ∈ G }) (iterZName Sj (n + k)) ∈
      tuples (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier
        (cantorRealsIn (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier) (zfNat (n + k)) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (n + k)) →
          z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (n + k)) := by
      rintro _ _ _ _ rfl _ h; exact h
    exact aux hce hz_mem
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz_raw
  have hd_mem : dropFirst n k (val (roFilter (Sj.iters (n + k)).poset
      { p | p ∈ (Sj.iters (n + k)).poset.P ∧ p ∈ G }) (iterZName Sj (n + k))) ∈
      tuples (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier
        (cantorRealsIn (s.middle.extend (Sj.iters (n + k)).poset hGj).carrier) (zfNat k) :=
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)).mpr
      (tuple_func fun i ↦ apply_mem_codomain hzf (zfNat_mem_iff.mpr (by omega)))
  exact evalCodeOn_iff_of_sub_cantor hsub hCm hEv hd_mem

/-! ### 3. Countable stabilization under `HasCCC` and uncountable cofinality -/

/-- Helper: `dom u` is countable in `M.carrier` for every `u ∈ C.pool δ`. -/
theorem isCountableIn_dom_of_mem_pool {M : CTM.{u}} {C : Plan M.carrier true}
    {u : ZFSet.{u}} (hu : u ∈ C.pool δ) :
    IsCountableIn M.carrier (dom u) := by
  have hvv := mem_pool.mp hu
  obtain ⟨_, _, _, hc⟩ := (mem_assignments C.sys.coords).mp
    (ZFSet.mem_sep.mp hvv.pattern).1
  have hgd : dom (guide u C.indices) = dom u := by
    ext l; simp only [mem_dom, pair_mem_guide]
    constructor
    · rintro ⟨m, hm, ξ, hξ⟩; exact ⟨ZFSet.pair m ξ, hξ⟩
    · rintro ⟨e, he⟩
      obtain ⟨_, he_ent⟩ := ZFSet.pair_mem_prod.mp (hvv.sub he)
      obtain ⟨m, hm, ξ, _, rfl⟩ := ZFSet.mem_prod.mp he_ent
      exact ⟨m, hm, ξ, he⟩
  rwa [← hgd]

set_option linter.longDeclaration false in
/-- Under `HasCCC M.carrier I.poset` and uncountable cofinality of `δ`, every
subset `B ∈ M[G]` of a countable ground set `A ∈ M.carrier` already belongs to
`M[G ↾ j]` for some proper cut `j ∈ δ`. -/
theorem stabilize_subset_of_countable {M : CTM.{u}} {C : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B_base f δ)
    (hccc : HasCCC M.carrier I.poset)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {A B : ZFSet.{u}} (hAM : A ∈ M.carrier) (hAc : IsCountableIn M.carrier A)
    (hBM : B ∈ (M.extend I.poset hG).carrier) (hBA : B ⊆ A) :
    ∃ j, ∃ hj : j ∈ δ,
      B ∈ (M.extend (I.stage j hj).poset
        (I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG)).carrier := by
  obtain ⟨τ₀, hτ₀M, hτ₀N, hτ₀val⟩ := hBM
  have hPm : I.poset.P ∈ M.carrier := I.poset.P_mem
  have hLm : I.poset.le ∈ M.carrier := I.poset.le_mem
  have h1m : I.poset.one ∈ M.carrier := I.poset.one_mem
  have hle_d : Definable2 M.carrier I.poset.Le := CapturePatterns.le_def I.poset
  have hcp_d : Definable2 M.carrier I.poset.Compat := compat_def I.poset
  have hfm_d : Definable2 M.carrier fun p a ↦
      ForcesMem I.poset p (check I.poset.one a) τ₀ := by
    have _ := hτ₀M; have _ := h1m
    exact forces_check_def I.poset hτ₀M
  let Dec (a p : ZFSet.{u}) : Prop :=
    ForcesMem I.poset p (check I.poset.one a) τ₀ ∨
    ∀ q ∈ I.poset.P, I.poset.Le q p → ¬ ForcesMem I.poset q (check I.poset.one a) τ₀
  have hDec_d : Definable2 M.carrier Dec := by unfold Dec; zfdef [hfm_d, hle_d]
  let IsMaxDec (a U : ZFSet.{u}) : Prop :=
    (∀ p ∈ U, Dec a p) ∧ I.poset.IsAntichain U ∧
    ∀ q ∈ I.poset.P, ∃ p ∈ U, I.poset.Compat q p
  have hMax_d : Definable2 M.carrier IsMaxDec := by
    have hin_d : Definable2 M.carrier I.poset.Incompat := by
      unfold ForcingPoset.Incompat; zfdef [hcp_d]
    unfold IsMaxDec ForcingPoset.IsAntichain; zfdef [hDec_d, hcp_d, hin_d]
  obtain ⟨sel, hselM, hselF, hselS⟩ := exists_selector_of_definable hAM (powersetIn_mem hPm)
    hMax_d fun a ha ↦ by
      have _ : a ∈ M.carrier := TransitiveModel.trans hAM ha
      let D_a := ZFSet.sep (fun p ↦ Dec a p) I.poset.P
      have hDa_m : D_a ∈ M.carrier := sep_mem_of_definable (by zfdef [hDec_d]) hPm
      have hDa_dense : I.poset.IsDense D_a := fun p hp ↦ by
        by_cases h : ∃ q ∈ I.poset.P, I.poset.Le q p ∧
            ForcesMem I.poset q (check I.poset.one a) τ₀
        · obtain ⟨q, hqP, hqp, hfq⟩ := h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, .inl hfq⟩, hqp⟩
        · push Not at h
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, I.poset.le_refl p hp⟩
      obtain ⟨U, hUM, hUD, hUmax⟩ :=
        exists_max_antichain_in_subset I.poset hDa_m ZFSet.sep_subset
      have hUM' : U ∈ M.carrier := (mem_antichainsIn I.poset).mp hUM |>.1
      have hUanti : I.poset.IsAntichain U := (mem_antichainsIn I.poset).mp hUM |>.2
      have hUsub : U ⊆ I.poset.P := fun p hp ↦ ZFSet.sep_subset (hUD hp)
      refine ⟨U, (mem_powersetIn hPm).mpr ⟨hUM', hUsub⟩,
        fun p hp ↦ (ZFSet.mem_sep.mp (hUD hp)).2, hUanti, fun q hq ↦ ?_⟩
      by_cases hno : ∃ p ∈ U, I.poset.Compat q p
      · exact hno
      · push Not at hno
        obtain ⟨d, hdD, hdq⟩ := hDa_dense q hq
        have hd_no : ∀ p ∈ U, ¬ I.poset.Compat d p := fun p hp ⟨w, hw, hwd, hwp⟩ ↦
          hno p hp ⟨w, hw, hwd.trans hdq, hwp⟩
        obtain ⟨p, hpU, hdp⟩ := hUmax d hdD
        exact (hd_no p hpU hdp).elim
  let U_all := ZFSet.sUnion (ran sel)
  have hUm : U_all ∈ M.carrier := sUnion_mem (ran_mem hselM)
  have hUsubP : U_all ⊆ I.poset.P := fun p hp ↦ by
    obtain ⟨U, hU, hpU⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨a, haU⟩ := mem_ran.mp hU
    have haA := (ZFSet.pair_mem_prod.mp (hselF.1 haU)).1
    have hUe : U = apply sel a := (apply_eq_of_mem (isFunction_of_isFunc hselF) haU).symm
    exact (hselS a haA).2.1.1 (hUe ▸ hpU)
  have hUc : IsCountableIn M.carrier U_all :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hselM)
      (countable_range hAM hAc hselM hselF) fun U hU ↦ by
        obtain ⟨a, haU⟩ := mem_ran.mp hU
        have haA := (ZFSet.pair_mem_prod.mp (hselF.1 haU)).1
        have hUe : U = apply sel a := (apply_eq_of_mem (isFunction_of_isFunc hselF) haU).symm
        rw [hUe]
        have hUm' : apply sel a ∈ M.carrier :=
          apply_mem hselM (TransitiveModel.trans hAM haA)
        exact hccc (apply sel a) hUm' (hselS a haA).2.1
  let Z := ZFSet.sep (fun l ↦ ∃ a' ∈ B_base.P, ∃ u ∈ C.pool δ,
      ZFSet.pair a' u ∈ U_all ∧ l ∈ dom u) δ
  have hZm : Z ∈ M.carrier := by
    have _ := B_base.P_mem; have _ := C.pool_mem I.mem; have _ := hUm
    exact sep_mem_of_definable (by zfdef) I.mem
  have hZsub : Z ⊆ δ := ZFSet.sep_subset
  have hZc : IsCountableIn M.carrier Z := by
    have hdef_d : Definable2 M.carrier fun p d ↦
        ∃ a' ∈ B_base.P, ∃ u ∈ C.pool δ, p = ZFSet.pair a' u ∧
          ∀ x ∈ M.carrier, x ∈ d ↔ ∃ y ∈ M.carrier, ZFSet.pair x y ∈ u := by
      have _ := B_base.P_mem; have _ := C.pool_mem I.mem; zfdef
    obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable hUm (powersetIn_mem I.mem) hdef_d
      fun p hp ↦ by
        obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp (hUsubP hp)
        have hum := (mem_pool.mp hu).mem
        refine ⟨dom u, (mem_powersetIn I.mem).mpr ⟨dom_mem hum, (mem_pool.mp hu).bound⟩,
          a', ha', u, hu, rfl, fun x _ ↦ ?_⟩
        rw [mem_dom]
        exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans (ran_mem hum) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
          fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
    have hZeq' : Z = ZFSet.sUnion (ran g) := by
      ext l; simp only [Z, ZFSet.mem_sep, ZFSet.mem_sUnion, mem_ran]
      constructor
      · rintro ⟨_, a', ha', u, hu, hpU, hld⟩
        obtain ⟨a'', _, u'', _, heq, hde⟩ := hgs _ hpU
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        have hum := (mem_pool.mp hu).mem
        have hlm := TransitiveModel.trans I.mem ((mem_pool.mp hu).bound hld)
        refine ⟨apply g (ZFSet.pair a' u), ⟨ZFSet.pair a' u,
          pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hpU)⟩, ?_⟩
        rw [hde l hlm]
        obtain ⟨y, hy⟩ := mem_dom.mp hld
        exact ⟨y, TransitiveModel.trans (ran_mem hum) (mem_ran.mpr ⟨l, hy⟩), hy⟩
      · rintro ⟨d, ⟨p, hpd⟩, hld⟩
        have hpU := (ZFSet.pair_mem_prod.mp (hgf.1 hpd)).1
        obtain ⟨a', ha', u, hu, rfl, hde⟩ := hgs p hpU
        have hdeq : d = apply g (ZFSet.pair a' u) :=
          (apply_eq_of_mem (isFunction_of_isFunc hgf) hpd).symm
        have hlm := TransitiveModel.trans (apply_mem hgm (TransitiveModel.trans hUm hpU))
          (hdeq ▸ hld)
        obtain ⟨y, _, hy⟩ := (hde l hlm).mp (hdeq ▸ hld)
        exact ⟨(mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hy⟩), a', ha', u, hu, hpU,
          mem_dom.mpr ⟨y, hy⟩⟩
    rw [hZeq']
    exact isCountableIn_sUnion_of_isCountableIn (ran_mem hgm)
      (countable_range hUm hUc hgm hgf) fun d hd ↦ by
        obtain ⟨p, hpd⟩ := mem_ran.mp hd
        have hpU := (ZFSet.pair_mem_prod.mp (hgf.1 hpd)).1
        obtain ⟨a', _, u, hu, rfl, hde⟩ := hgs p hpU
        have hdm := apply_mem hgm (TransitiveModel.trans hUm hpU)
        have hdeq : d = dom u := by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hpd]
          ext l; by_cases hl : l ∈ M.carrier
          · rw [hde l hl, mem_dom]
            exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦
              ⟨y, TransitiveModel.trans (ran_mem (mem_pool.mp hu).mem) (mem_ran.mpr ⟨l, hy⟩), hy⟩⟩
          · exact ⟨fun h ↦ (hl (TransitiveModel.trans hdm h)).elim,
              fun h ↦ (hl (TransitiveModel.trans (dom_mem (mem_pool.mp hu).mem) h)).elim⟩
        rw [hdeq]; exact isCountableIn_dom_of_mem_pool hu
  obtain ⟨j, hj, hbound⟩ := hcof Z hZm hZsub hZc
  let J := I.stage j hj
  have hU_sub_J : U_all ⊆ J.poset.P := fun p hp ↦ by
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp (hUsubP hp)
    have hvv := mem_pool.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr
      ⟨hvv.mem, hvv.sub, hvv.fn, fun l hl ↦ hbound l (ZFSet.mem_sep.mpr
        ⟨hvv.bound hl, a', ha', u, hu, hp, hl⟩), hvv.pattern⟩⟩
  -- Build `τ` directly as `sUnion` of `a ↦ { (check 1 a, p) | p ∈ sel a, forces }`.
  have hchk_d : Definable2 M.carrier fun a y ↦ y = check I.poset.one a :=
    definable2_check h1m
  let F_chk (a : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pairSep (fun σ p ↦ σ = check I.poset.one a ∧
      ForcesMem I.poset p (check I.poset.one a) τ₀)
      {check I.poset.one a} (apply sel a)
  have hsub_J_G : ∀ p ∈ J.poset.P, p ∈ G → p ∈ I.projFilter J G := fun p hp hpG ↦ by
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have huδ : u ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive j hj))
    refine ⟨hp, ZFSet.pair a' u, hpG, ?_⟩
    rw [PairIter.apply_cutGraph I J (I.ord.isTransitive j hj) ha' huδ,
      (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
    exact J.poset.le_refl _ hp
  have hsub_G_J : ∀ p ∈ I.projFilter J G, p ∈ G := fun p ⟨hp, q, hqG, hqle⟩ ↦ by
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
    rw [PairIter.apply_cutGraph I J (I.ord.isTransitive j hj) hb hv] at hqle
    have hrv : C.Valid δ (restrict v j) :=
      ((mem_pool.mp hv).cut J.mem).mono (I.ord.isTransitive j hj)
    have hqr : I.poset.Le (ZFSet.pair b v) (ZFSet.pair b (restrict v j)) :=
      I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B_base.le_refl b hb,
        I.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩
    have hrG := hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩) hqr
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    have h1 := J.le_iff.mp hqle
    exact hG.upward hrG
      (ZFSet.pair_mem_prod.mpr
        ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive j hj))⟩)
      (I.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha',
        mem_pool.mpr ((mem_pool.mp hu).mono (I.ord.isTransitive j hj)),
        h1.2.2.2.2.1, h1.2.2.2.2.2⟩)
  have hFc_m : ∀ a ∈ A, F_chk a ∈ M.carrier := fun a ha ↦ by
    have ham := TransitiveModel.trans hAM ha
    have hcm : check I.poset.one a ∈ M.carrier := check_mem h1m ham
    have hsm : apply sel a ∈ M.carrier := apply_mem hselM ham
    exact pairSep_mem (by zfdef [hfm_d, hchk_d]) (singleton_mem hcm) hsm
  have hFc_def : Definable2 M.carrier fun a y ↦ y = F_chk a := by
    have _ := h1m; have _ := hselM
    have hd1 : Definable2 M.carrier fun a y ↦
        ∀ z ∈ M.carrier, z ∈ y ↔ ∃ σ ∈ M.carrier, σ = check I.poset.one a ∧
          ∃ p ∈ apply sel a, z = ZFSet.pair σ p ∧
          ForcesMem I.poset p σ τ₀ := by
      have hfm2 : Definable2 M.carrier fun p σ ↦ ForcesMem I.poset p σ τ₀ := by
        have hfm3 := definable3_forcesMem I.poset
        have _ := hτ₀M
        zfdef [hfm3]
      zfdef [hfm2, hchk_d, def_app, app_mem]
    refine hd1.of_iff fun ρ hρ ↦ ?_
    have hcm : check I.poset.one (ρ 0) ∈ M.carrier := check_mem h1m (hρ 0)
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · rw [hall z hz]; simp only [F_chk, ZFSet.mem_pairSep]
        exact ⟨fun ⟨σ, _, heσ, p, hp, he, hf⟩ ↦
            ⟨σ, ZFSet.mem_singleton.mpr heσ, p, hp, he, heσ, heσ ▸ hf⟩,
          fun ⟨σ, hσ, p, hp, he, _, hf⟩ ↦
            ⟨σ, ZFSet.mem_singleton.mp hσ ▸ hcm, ZFSet.mem_singleton.mp hσ, p, hp, he,
              ZFSet.mem_singleton.mp hσ ▸ hf⟩⟩
      · constructor
        · intro h; exact (hz (TransitiveModel.trans (hρ 1) h)).elim
        · intro h; obtain ⟨σ, hσ, p, hp, rfl, _, _⟩ := ZFSet.mem_pairSep.mp h
          have hpm : p ∈ M.carrier := TransitiveModel.trans (apply_mem hselM (hρ 0)) hp
          exact (hz (pair_mem (ZFSet.mem_singleton.mp hσ ▸ hcm) hpm)).elim
    · intro he z _; rw [he]; simp only [F_chk, ZFSet.mem_pairSep]
      exact ⟨fun ⟨σ, hσ, p, hp, he', _, hf⟩ ↦
          ⟨σ, ZFSet.mem_singleton.mp hσ ▸ hcm, ZFSet.mem_singleton.mp hσ, p, hp, he',
            ZFSet.mem_singleton.mp hσ ▸ hf⟩,
        fun ⟨σ, _, heσ, p, hp, he', hf⟩ ↦
          ⟨σ, ZFSet.mem_singleton.mpr heσ, p, hp, he', heσ, heσ ▸ hf⟩⟩
  obtain ⟨τ_set, hτs_m, hτs_iff⟩ := replacement_of_definable hFc_def hAM
    fun a ha ↦ ⟨F_chk a, ⟨hFc_m a ha, rfl⟩, fun y ⟨_, he⟩ ↦ he⟩
  let τ := ZFSet.sUnion τ_set
  have hτM : τ ∈ M.carrier := sUnion_mem hτs_m
  have hτ_mem : ∀ z, z ∈ τ ↔ ∃ a ∈ A, ∃ p ∈ apply sel a,
      z = ZFSet.pair (check I.poset.one a) p ∧
      ForcesMem I.poset p (check I.poset.one a) τ₀ := fun z ↦ by
    simp only [τ, ZFSet.mem_sUnion, hτs_iff]
    constructor
    · rintro ⟨y, ⟨_, a, haA, rfl⟩, hzy⟩
      obtain ⟨_, hσ, p, hp, rfl, _, hf⟩ := ZFSet.mem_pairSep.mp hzy
      exact ⟨a, haA, p, hp, by rw [ZFSet.mem_singleton.mp hσ], hf⟩
    · rintro ⟨a, haA, p, hp, rfl, hf⟩
      exact ⟨F_chk a, ⟨hFc_m a haA, a, haA, rfl⟩,
        ZFSet.mem_pairSep.mpr ⟨_, ZFSet.mem_singleton.mpr rfl, p, hp, rfl, rfl, hf⟩⟩
  have hτN : IsName J.poset.P τ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨a, haA, p, hp, rfl, _⟩ := (hτ_mem z).mp hz
    have hpU : p ∈ U_all := ZFSet.mem_sUnion.mpr ⟨apply sel a,
      mem_ran.mpr ⟨a, pair_apply_mem (isFunction_of_isFunc hselF)
        ((dom_eq_of_isFunc hselF).symm ▸ haA)⟩, hp⟩
    exact ⟨check I.poset.one a, p, rfl, hU_sub_J hpU, isName_check J.poset.one_mem_P a⟩
  have hval : val (I.projFilter J G) τ = B := by
    have hGj : IsGeneric J.poset (I.projFilter J G) :=
      I.projFilter_generic J (I.ord.isTransitive j hj) hG
    have h1_eq : I.poset.one = J.poset.one := rfl
    ext a; constructor
    · intro ha
      obtain ⟨σ, p, hσp, hpGj, rfl⟩ := mem_val.mp ha
      obtain ⟨a', ha'A, p', _, heq, hf⟩ := (hτ_mem _).mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [h1_eq, val_check hGj.one_mem a', ← val_check hG.one_mem a', ← hτ₀val]
      exact (truth_mem hG (check_mem h1m (TransitiveModel.trans hAM ha'A)) hτ₀M
        (isName_check I.poset.one_mem_P a') hτ₀N).mpr ⟨p, hsub_G_J p hpGj, hf⟩
    · intro haB
      have haA := hBA haB
      have ham := TransitiveModel.trans hAM haA
      have hsel_a := hselS a haA
      have hDa_m : ZFSet.sep (fun r ↦ ∃ p ∈ apply sel a, I.poset.Le r p) I.poset.P ∈ M.carrier := by
        have _ := apply_mem hselM ham
        exact sep_mem_of_definable (by zfdef [hle_d]) hPm
      obtain ⟨r, hrG, hrD⟩ := hG.meets_dense _ hDa_m fun q hq ↦ by
        obtain ⟨p, hp, w, hw, hwq, hwp⟩ := hsel_a.2.2 q hq
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, p, hp, hwp⟩, hwq⟩
      obtain ⟨_, p, hp, hrp⟩ := ZFSet.mem_sep.mp hrD
      have hpU : p ∈ U_all := ZFSet.mem_sUnion.mpr ⟨apply sel a,
        mem_ran.mpr ⟨a, pair_apply_mem (isFunction_of_isFunc hselF)
          ((dom_eq_of_isFunc hselF).symm ▸ haA)⟩, hp⟩
      have hpP := hUsubP hpU
      have hpG : p ∈ G := hG.upward hrG hpP hrp
      have hpGj : p ∈ I.projFilter J G := hsub_J_G p (hU_sub_J hpU) hpG
      have hfp : ForcesMem I.poset p (check I.poset.one a) τ₀ := by
        rcases hsel_a.1 p hp with hf | hno
        · exact hf
        · exfalso
          have hmem_v : val G (check I.poset.one a) ∈ val G τ₀ := by
            rw [val_check hG.one_mem a, hτ₀val]; exact haB
          obtain ⟨q, hqG, hfq⟩ := (truth_mem hG (check_mem h1m ham) hτ₀M
            (isName_check I.poset.one_mem_P a) hτ₀N).mp hmem_v
          obtain ⟨w, hwG, hwp, hwq⟩ := hG.directed hpG hqG
          exact hno w (hG.subset hwG) hwp (ForcesMem.mono hfq hwq)
      exact mem_val.mpr ⟨check I.poset.one a, p, (hτ_mem _).mpr ⟨a, haA, p, hp, rfl, hfp⟩,
        hpGj, by rw [h1_eq]; exact val_check hGj.one_mem a⟩
  exact ⟨j, hj, τ, hτM, hτN, hval⟩

/-- Specialization of `stabilize_subset_of_countable` to Cantor Borel codes
`C ⊆ codeBase (zfNat k)`. -/
theorem stabilize_borel_code {M : CTM.{u}} {C_plan : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C_plan B_base f δ)
    (hccc : HasCCC M.carrier I.poset)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    {k : ℕ} {C : ZFSet.{u}}
    (hCm : C ∈ (M.extend I.poset hG).carrier) (hCsub : C ⊆ codeBase (zfNat k)) :
    ∃ j, ∃ hj : j ∈ δ,
      C ∈ (M.extend (I.stage j hj).poset
        (I.projFilter_generic (I.stage j hj) (I.ord.isTransitive j hj) hG)).carrier :=
  stabilize_subset_of_countable I hccc hcof hG
    (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
    (codeBase_countable (zfNat_mem_omega k)) hCm hCsub

/-- Given a regular open set `A ∈ (roPoset I.poset).P`, under `HasCCC` and
uncountable cofinality `hcof`, there is a cut `j ∈ δ` and a maximal antichain
`𝒜 ⊆ A` inside `(I.stage j hj).poset.P` such that `A` is decided at stage `j`
for every generic `G`. -/
theorem exists_ro_cut_of_ccc_hcof {M : CTM.{u}} {C : Plan M.carrier true}
    {B_base : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B_base f δ)
    (hccc : HasCCC M.carrier I.poset)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {A : ZFSet.{u}} (hA : A ∈ (roPoset I.poset).P) :
    ∃ j, ∃ hj : j ∈ δ,
      ∃ A_j ∈ (roPoset (I.stage j hj).poset).P,
        ∀ G, ∀ _hG : IsGeneric I.poset G,
          A ∈ roFilter I.poset G ↔
            A_j ∈ roFilter (I.stage j hj).poset (I.projFilter (I.stage j hj) G) := by
  have hAM : A ∈ M.carrier := (mem_roCarrier.mp hA).1
  have hAsub : A ⊆ I.poset.P := (mem_roCarrier.mp hA).2.1
  obtain ⟨𝒜, h𝒜in, h𝒜A, h𝒜max⟩ := exists_max_antichain_in_subset I.poset hAM hAsub
  obtain ⟨h𝒜M, h𝒜anti⟩ := (mem_antichainsIn I.poset).mp h𝒜in
  have h𝒜c : IsCountableIn M.carrier 𝒜 := hccc 𝒜 h𝒜M h𝒜anti
  have h𝒜subP : 𝒜 ⊆ I.poset.P := fun p hp ↦ hAsub (h𝒜A hp)
  let Z := ZFSet.sep (fun l ↦ ∃ a' ∈ B_base.P, ∃ u ∈ C.pool δ,
      ZFSet.pair a' u ∈ 𝒜 ∧ l ∈ dom u) δ
  have hZm : Z ∈ M.carrier := by
    have _ := B_base.P_mem; have _ := C.pool_mem I.mem
    exact sep_mem_of_definable (by zfdef) I.mem
  have hZc : IsCountableIn M.carrier Z := by
    have hdef_d : Definable2 M.carrier fun p d ↦
        ∃ a' ∈ B_base.P, ∃ u ∈ C.pool δ, p = ZFSet.pair a' u ∧
          ∀ x ∈ M.carrier, x ∈ d ↔ ∃ y ∈ M.carrier, ZFSet.pair x y ∈ u := by
      have _ := B_base.P_mem; have _ := C.pool_mem I.mem; zfdef
    obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable h𝒜M (powersetIn_mem I.mem) hdef_d
      fun p hp ↦ by
        obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜subP hp)
        have hum := (mem_pool.mp hu).mem
        refine ⟨dom u, (mem_powersetIn I.mem).mpr ⟨dom_mem hum, (mem_pool.mp hu).bound⟩,
          a', ha', u, hu, rfl, fun x _ ↦ ?_⟩
        rw [mem_dom]
        exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans (ran_mem hum) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
          fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
    have hZeq : Z = ZFSet.sUnion (ran g) := by
      ext l; simp only [Z, ZFSet.mem_sep, ZFSet.mem_sUnion, mem_ran]
      constructor
      · rintro ⟨_, a', ha', u, hu, hp𝒜, hld⟩
        obtain ⟨a'', _, u'', _, heq, hde⟩ := hgs _ hp𝒜
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        have hum := (mem_pool.mp hu).mem
        have hlm := TransitiveModel.trans I.mem ((mem_pool.mp hu).bound hld)
        refine ⟨apply g (ZFSet.pair a' u), ⟨ZFSet.pair a' u,
          pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hp𝒜)⟩, ?_⟩
        rw [hde l hlm]
        obtain ⟨y, hy⟩ := mem_dom.mp hld
        exact ⟨y, TransitiveModel.trans (ran_mem hum) (mem_ran.mpr ⟨l, hy⟩), hy⟩
      · rintro ⟨d, ⟨p, hpd⟩, hld⟩
        have hp𝒜 := (ZFSet.pair_mem_prod.mp (hgf.1 hpd)).1
        obtain ⟨a', ha', u, hu, rfl, hde⟩ := hgs p hp𝒜
        have hdeq : d = apply g (ZFSet.pair a' u) :=
          (apply_eq_of_mem (isFunction_of_isFunc hgf) hpd).symm
        have hlm := TransitiveModel.trans (apply_mem hgm (TransitiveModel.trans h𝒜M hp𝒜))
          (hdeq ▸ hld)
        obtain ⟨y, _, hy⟩ := (hde l hlm).mp (hdeq ▸ hld)
        exact ⟨(mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hy⟩), a', ha', u, hu, hp𝒜,
          mem_dom.mpr ⟨y, hy⟩⟩
    rw [hZeq]
    exact isCountableIn_sUnion_of_isCountableIn (ran_mem hgm)
      (countable_range h𝒜M h𝒜c hgm hgf) fun d hd ↦ by
        obtain ⟨p, hpd⟩ := mem_ran.mp hd
        have hp𝒜 := (ZFSet.pair_mem_prod.mp (hgf.1 hpd)).1
        obtain ⟨a', _, u, hu, rfl, hde⟩ := hgs p hp𝒜
        have hdm := apply_mem hgm (TransitiveModel.trans h𝒜M hp𝒜)
        have hdeq : d = dom u := by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hpd]
          ext l; by_cases hl : l ∈ M.carrier
          · rw [hde l hl, mem_dom]
            exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦
              ⟨y, TransitiveModel.trans (ran_mem (mem_pool.mp hu).mem) (mem_ran.mpr ⟨l, hy⟩), hy⟩⟩
          · exact ⟨fun h ↦ (hl (TransitiveModel.trans hdm h)).elim,
              fun h ↦ (hl (TransitiveModel.trans (dom_mem (mem_pool.mp hu).mem) h)).elim⟩
        rw [hdeq]; exact isCountableIn_dom_of_mem_pool hu
  obtain ⟨j, hj, hbound⟩ := hcof Z hZm ZFSet.sep_subset hZc
  let J := I.stage j hj
  have h𝒜_sub_J : 𝒜 ⊆ J.poset.P := fun p hp ↦ by
    obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜subP hp)
    have hvv := mem_pool.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr
      ⟨hvv.mem, hvv.sub, hvv.fn, fun l hl ↦ hbound l (ZFSet.mem_sep.mpr
        ⟨hvv.bound hl, a', ha', u, hu, hp, hl⟩), hvv.pattern⟩⟩
  have h𝒜_ne : ∃ p ∈ J.poset.P, p ∈ 𝒜 := by
    obtain ⟨p, hpA⟩ := ro_nonempty hA
    obtain ⟨a, ha𝒜, _⟩ := h𝒜max p hpA
    exact ⟨a, h𝒜_sub_J ha𝒜, ha𝒜⟩
  let A_j := roClose J.poset 𝒜
  have hAj_ro : A_j ∈ (roPoset J.poset).P := roClose_mem_ro h𝒜M h𝒜_ne
  have hsub_jδ : j ⊆ δ := I.ord.isTransitive j hj
  have hproj_iff : ∀ G (hG : IsGeneric I.poset G) p, p ∈ J.poset.P →
      (p ∈ I.projFilter J G ↔ p ∈ G) := fun G hG p hp ↦ by
    constructor
    · rintro ⟨_, q, hqG, hqle⟩
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      rw [PairIter.apply_cutGraph I J hsub_jδ hb hv] at hqle
      have hrv : C.Valid δ (restrict v j) := ((mem_pool.mp hv).cut J.mem).mono hsub_jδ
      have hrG := hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hrv⟩)
        (I.le_iff.mpr ⟨hb, hv, hb, mem_pool.mpr hrv, B_base.le_refl b hb,
          I.extends_of_subset hb (mem_pool.mp hv) hrv (fun _ h ↦ (mem_restrict.mp h).1)⟩)
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have h1 := J.le_iff.mp hqle
      exact hG.upward hrG (ZFSet.pair_mem_prod.mpr
          ⟨ha', mem_pool.mpr ((mem_pool.mp hu).mono hsub_jδ)⟩)
        (I.le_iff.mpr ⟨hb, mem_pool.mpr hrv, ha',
          mem_pool.mpr ((mem_pool.mp hu).mono hsub_jδ), h1.2.2.2.2.1, h1.2.2.2.2.2⟩)
    · intro hpG
      obtain ⟨a', ha', u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have huδ : u ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hu).mono hsub_jδ)
      refine ⟨hp, ZFSet.pair a' u, hpG, ?_⟩
      rw [PairIter.apply_cutGraph I J hsub_jδ ha' huδ, (mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      exact J.poset.le_refl _ hp
  refine ⟨j, hj, A_j, hAj_ro, fun G hG ↦ ?_⟩
  let hGj := I.projFilter_generic J hsub_jδ hG
  constructor
  · rintro ⟨_, p, hpG, hpA⟩
    let D := ZFSet.sep (fun r ↦ (∃ a ∈ 𝒜, I.poset.Le r a) ∨ ¬ I.poset.Compat r p) I.poset.P
    have hDm : D ∈ M.carrier := by
      have _ : p ∈ M.carrier := TransitiveModel.trans I.poset.P_mem (hG.subset hpG)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset])
        I.poset.P_mem
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm fun q hq ↦ by
      by_cases hc : I.poset.Compat q p
      · obtain ⟨w, hw, hwq, hwp⟩ := hc
        have hwA : w ∈ A := (mem_roCarrier.mp hA).2.2.2 w hw fun w' hw' hw'w ↦
          ⟨p, hpA, w', hw', I.poset.le_refl w' hw', hw'w.trans hwp⟩
        by_cases hhit : ∃ a ∈ 𝒜, I.poset.Compat w a
        · obtain ⟨a, ha𝒜, z, hz, hzw, hza⟩ := hhit
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨a, ha𝒜, hza⟩⟩, hzw.trans hwq⟩
        · push Not at hhit
          obtain ⟨a, ha𝒜, haw⟩ := h𝒜max w hwA
          exact (hhit a ha𝒜 haw).elim
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, I.poset.le_refl q hq⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a, ha𝒜, hra⟩ | hnc
    · have haG : a ∈ G := hG.upward hrG (h𝒜subP ha𝒜) hra
      have haGj : a ∈ I.projFilter J G := (hproj_iff G hG a (h𝒜_sub_J ha𝒜)).mpr haG
      exact ⟨hAj_ro, a, haGj, mem_roClose.mpr ⟨h𝒜_sub_J ha𝒜, fun q' hq' hq'a ↦
        ⟨a, ha𝒜, q', hq', J.poset.le_refl q' hq', hq'a⟩⟩⟩
    · obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrG hpG
      exact (hnc ⟨w, hG.subset hwG, hwr, hwp⟩).elim
  · rintro ⟨_, p, hpGj, hpAj⟩
    let D := ZFSet.sep (fun r ↦ (∃ a ∈ 𝒜, J.poset.Le r a) ∨ ¬ J.poset.Compat r p) J.poset.P
    have hDm : D ∈ M.carrier := by
      have _ : p ∈ M.carrier := TransitiveModel.trans J.poset.P_mem (hGj.subset hpGj)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def J.poset, compat_def J.poset])
        J.poset.P_mem
    obtain ⟨r, hrGj, hrD⟩ := hGj.meets_dense D hDm fun q hq ↦ by
      by_cases hc : J.poset.Compat q p
      · obtain ⟨w, hw, hwq, hwp⟩ := hc
        obtain ⟨a, ha𝒜, z, hz, hzw, hza⟩ := (mem_roClose.mp hpAj).2 w hw hwp
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨a, ha𝒜, hza⟩⟩, hzw.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, J.poset.le_refl q hq⟩
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨a, ha𝒜, hra⟩ | hnc
    · have haGj : a ∈ I.projFilter J G := hGj.upward hrGj (h𝒜_sub_J ha𝒜) hra
      have haG : a ∈ G := (hproj_iff G hG a (h𝒜_sub_J ha𝒜)).mp haGj
      exact ⟨hA, a, haG, h𝒜A ha𝒜⟩
    · obtain ⟨w, hwGj, hwr, hwp⟩ := hGj.directed hrGj hpGj
      exact (hnc ⟨w, hGj.subset hwGj, hwr, hwp⟩).elim

end TopologyByExample.Forcing.CaptureWideModels
