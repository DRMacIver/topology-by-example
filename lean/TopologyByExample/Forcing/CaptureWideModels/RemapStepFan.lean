/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapPredense
public import TopologyByExample.Forcing.CaptureWideModels.RemapFibers
public import TopologyByExample.Forcing.CaptureWideModels.RemapFanBuild
public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelTowerBuild
public import TopologyByExample.Forcing.CaptureWideModels.WideStageFan
public import TopologyByExample.Forcing.CaptureWideModels.WideStageFanCompat
public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelUltra
public import TopologyByExample.Forcing.CaptureWideModels.WideStageReflect

/-!
# Laver-fan (`L`) successor step on `RemapStageData`

Packages the complete Laver-fan (`L`) successor transition
`RemapStageData s c P_tag δ → RemapStageData s c P_tag (insert δ δ)`
(with `kd := .fan`, so `remapEntryAt` uses projection level `n + 1`!):

1. `normConjEmbed`: conjugates any `CompleteEmbedding Q P` through `normPoset`,
   preserving `apply`, `preimage`, and composition.
2. `PairIter.pushFanOfTable`: pushes a caller-supplied
   `CaptureIteration.Table (normPoset I.poset) m U X true` onto `I : PairIter`,
   yielding the exact `PairTest ↔ row` equivalence.
3. `build_fan_level_seq`: builds a coherent sequence
   `L n : FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1)`
   via `build_fan_table_base` and `build_fan_table_step`.
4. `RemapStageData.fan_mono_remap`, `RemapStageData.fan_compat_meet_remap`,
   and `RemapStageData.push_fan_remap`: full Laver-fan successor transition
   using `fan_eval_remap_eq`, `fan_max_antichain_stays_max`,
   `predense_push_remap_of_fiber`, and `exists_disjoint_fiber_force`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan CaptureWide
open TagPartition

/-! ### 1. Conjugating a `CompleteEmbedding` through `normPoset` -/

/-- Helper: definability of `x = normElem one p` inside `M.carrier`. -/
private theorem def_normElem_rsf {M : CTM.{u}} (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p :=
  def_normElem_eq_rf one hone

/-- Underlying graph of `normConjEmbed e`. -/
def normConjFn {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ p ∈ Q.P, x = normElem Q.one p ∧ y = normElem P.one (apply e.fn p))
    (normPoset Q).P (normPoset P).P

/-- Functionality of `normConjFn e`. -/
theorem normConjFn_isFunc {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) :
    ZFSet.IsFunc (normPoset Q).P (normPoset P).P (normConjFn e) := by
  refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
  obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
  refine ⟨normElem P.one (apply e.fn p),
    Filling.pair_mem_pairSep.mpr ⟨hx, mem_normDom.mpr ⟨_, e.apply_mem_P hp, rfl⟩, p, hp, rfl, rfl⟩,
    fun y hy ↦ ?_⟩
  obtain ⟨p', _, heq, hy'⟩ := (Filling.pair_mem_pairSep.mp hy).2.2
  rw [normElem_inj heq.symm] at hy'; exact hy'

private theorem apply_normConjFn {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    apply (normConjFn e) (normElem Q.one p) = normElem P.one (apply e.fn p) :=
  apply_eq_of_mem (isFunction_of_isFunc (normConjFn_isFunc e))
    (Filling.pair_mem_pairSep.mpr
      ⟨mem_normDom.mpr ⟨p, hp, rfl⟩, mem_normDom.mpr ⟨_, e.apply_mem_P hp, rfl⟩, p, hp, rfl, rfl⟩)

/-- Conjugate a `CompleteEmbedding Q P` into a
`CompleteEmbedding (normPoset Q) (normPoset P)`. -/
def normConjEmbed {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) : CompleteEmbedding (normPoset Q) (normPoset P) where
  fn := normConjFn e
  fn_mem := by
    have _ := Q.P_mem; have _ := P.P_mem; have _ := e.fn_mem
    have h1 := def_normElem_rsf Q.one Q.one_mem
    have h2 := def_normElem_rsf P.one P.one_mem
    exact pairSep_mem (by zfdef [h1, h2, def_app, app_mem])
      (normPoset Q).P_mem (normPoset P).P_mem
  isFunc := normConjFn_isFunc e
  map_one := by
    have h := apply_normConjFn e Q.one_mem_P
    rw [e.map_one] at h
    simpa [normElem, normPoset_one] using h
  mono := fun x hx y hy hle ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    rw [apply_normConjFn e hp, apply_normConjFn e hq]
    exact (normPoset_le (e.apply_mem_P hp) (e.apply_mem_P hq)).mpr
      (e.mono p hp q hq ((normPoset_le hp hq).mp hle))
  incompat := fun x hx y hy hinc ⟨z, hz, hzx, hzy⟩ ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hz
    rw [apply_normConjFn e hp] at hzx; rw [apply_normConjFn e hq] at hzy
    have hnc : ¬ Q.Compat p q := fun ⟨w, hw, hwp, hwq⟩ ↦
      hinc ⟨normElem Q.one w, mem_normDom.mpr ⟨w, hw, rfl⟩,
        (normPoset_le hw hp).mpr hwp, (normPoset_le hw hq).mpr hwq⟩
    exact e.incompat p hp q hq hnc
      ⟨r, hr, (normPoset_le hr (e.apply_mem_P hp)).mp hzx,
        (normPoset_le hr (e.apply_mem_P hq)).mp hzy⟩
  reduction := fun y hy ↦ by
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    obtain ⟨p, hp, hred⟩ := e.reduction q hq
    refine ⟨normElem Q.one p, mem_normDom.mpr ⟨p, hp, rfl⟩, fun z hz hle ↦ ?_⟩
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hz
    obtain ⟨w, hw, hwr, hwq⟩ := hred r hr ((normPoset_le hr hp).mp hle)
    rw [apply_normConjFn e hr]
    exact ⟨normElem P.one w, mem_normDom.mpr ⟨w, hw, rfl⟩,
      (normPoset_le hw (e.apply_mem_P hr)).mpr hwr, (normPoset_le hw hq).mpr hwq⟩

/-- Pointwise evaluation of `normConjEmbed e`. -/
theorem apply_normConjEmbed {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) {p : ZFSet.{u}} (hp : p ∈ Q.P) :
    apply (normConjEmbed e).fn (normElem Q.one p) = normElem P.one (apply e.fn p) :=
  apply_normConjFn e hp

/-- Preimage along `normConjEmbed e` commutes with `normFilter`. -/
theorem preimage_normConjEmbed {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (_hG : IsGeneric P G) :
    (normConjEmbed e).preimage (normFilter P G) = normFilter Q (e.preimage G) := by
  ext x; constructor
  · rintro ⟨hx, hmem⟩
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    rw [apply_normConjEmbed e hp] at hmem
    obtain ⟨q, hqG, hqe⟩ := hmem
    exact ⟨p, ⟨hp, normElem_inj hqe ▸ hqG⟩, rfl⟩
  · rintro ⟨p, ⟨hp, heG⟩, rfl⟩
    exact ⟨mem_normDom.mpr ⟨p, hp, rfl⟩,
      by rw [apply_normConjEmbed e hp]; exact ⟨apply e.fn p, heG, rfl⟩⟩

/-! ### 2. Pushing a caller-supplied `CaptureIteration.Table` onto `PairIter` -/

/-- Extend `I : PairIter C B f j` by a Laver-fan (`L`) row built from a
caller-supplied `CaptureIteration.Table (normPoset I.poset) m U X true`. -/
theorem PairIter.pushFanOfTable {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {j f m U X : ZFSet.{u}}
    (I : PairIter C B f j) (hj : j ∈ C.κ)
    (L : CaptureIteration.Table (normPoset I.poset) m U X true) :
    ∃ y ∈ M.carrier,
      PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      (∀ {a u e e'},
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' →
        u ∈ C.pool j ∧ e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true) ∧
      ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
        ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true := by
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true
  have _ : R ∈ M.carrier :=
    row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem L.mem true
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := entries_mem (V := M.carrier) true
    have hne := def_normElem_rsf I.poset.one I.poset.one_mem
    have hd : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair p (ZFSet.pair e e') ∧
          ∃ x ∈ (normPoset I.poset).P, x = normElem I.poset.one p ∧
            ZFSet.pair x (ZFSet.pair e e') ∈ R := by
      have _ := (normPoset I.poset).P_mem
      zfdef [hne]
    exact sep_mem_of_definable
      (hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun hp ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
           fun hr ↦ ⟨_, mem_normDom.mpr ⟨_, hp, rfl⟩, rfl, hr⟩⟩)
      (prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true)))
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈ R) := by
    intro a u e e' ha hu he he'
    simp only [y, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, hr⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      exact hr
    · intro hr
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl, hr⟩
  have hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (L.row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      refine (L.row_iff hp he he'').mpr fun G hG hGm x hx ↦ ?_
      exact (L.row_iff hp he' he'').mp h2 G hG hGm ((L.row_iff hp he he').mp h1 G hG hGm hx)
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l ∈ j, apply f l = apply (insert (ZFSet.pair j y) (restrict f j)) l :=
        fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      have hp₁ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩
      have hp₂ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_right, mem_pool.mpr hv⟩
      refine (L.row_iff (mem_normDom.mpr ⟨_, hp₁, rfl⟩) he he').mpr fun G hG hGm ↦
        (L.row_iff (mem_normDom.mpr ⟨_, hp₂, rfl⟩) he he').mp h1 G hG
          (hG.upward hGm (mem_normDom.mpr ⟨_, hp₂, rfl⟩) ((normPoset_le hp₁ hp₂).mpr hle))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := L.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨(L.row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).1,
        (L.row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).2⟩
  refine ⟨y, hy_mem, I.pushLaw hj hy_mem hlaw, ?_, fun a ha u hu e he e' he' ↦ ?_⟩
  · intro a u e e' hpt
    rw [PairTest, apply_insert_restrict_self_pp I] at hpt
    obtain ⟨hmem, -⟩ := ZFSet.mem_sep.mp hpt
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp hmem
    exact ⟨(ZFSet.pair_mem_prod.mp h1).2, (ZFSet.pair_mem_prod.mp h2).1,
      (ZFSet.pair_mem_prod.mp h2).2⟩
  · rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

/-! ### 3. Laver-fan (`L`) successor step on `RemapStageData` -/

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

namespace RemapStageData

/-- Helper: `S.emb n (k + 1)` sends `(a, u)` to `(pad a, remapCondAt P_tag S.kinds (n + 1) u)`. -/
private theorem apply_emb_succ_pair_fan (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n (k + 1)).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u) := by
  rw [S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)]
  exact apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
    (padRightEmbedLift s c n (k + 1)) ha hu

/-- Forward monotonicity of `CaptureIteration.Table` rows along `S.emb n (k + 1)`. -/
theorem fan_mono_remap (S : RemapStageData s c P_tag δ) (hkind_fn : IsFunction S.kinds)
    (m : ZFSet.{u}) (U X : ℕ → ZFSet.{u})
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (X (n + (k + 1)))
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
              (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)))
        (ZFSet.pair
          (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
            (n + 1) δ e)
          (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
            (n + 1) δ e')) ∈
        row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
          (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true := by
  intro a ha u hu e he e' he' hr
  have _ := hkind_fn
  let kinds' := insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ)
  have hp : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hpp := ZFSet.pair_mem_prod.mpr
    ⟨apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha,
      mem_pool.mpr (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)⟩
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
  have hnpp : normElem (S.iters (n + (k + 1))).poset.one
      (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)) ∈
      (normPoset (S.iters (n + (k + 1))).poset).P := mem_normDom.mpr ⟨_, hpp, rfl⟩
  have hre := remapEntryAt_mem P_tag kinds' (n + 1) δ he
  have hre' := remapEntryAt_mem P_tag kinds' (n + 1) δ he'
  refine ((L (n + (k + 1))).row_iff hnpp hre hre').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + (k + 1))).poset G'
  have hG := unnormFilter_generic hG'
  have hG'_eq := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n (k + 1)).fn (ZFSet.pair a u) ∈ G := by
    rw [S.apply_emb_succ_pair_fan n k ha hu]; exact ⟨hpp, hmem⟩
  have hG₀' := normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG)
  have hsub := ((L n).row_iff hnp he he').mp hr _ hG₀' ⟨ZFSet.pair a u, ⟨hp, hemb_in⟩, rfl⟩
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Inter-guide compatibility absoluteness for `CaptureIteration.Table` along
`S.emb n (k + 1)` with `remapEntryAt` at level `n + 1`. -/
theorem fan_compat_meet_remap (S : RemapStageData s c P_tag δ) (m : ZFSet.{u}) (U X : ℕ → ZFSet.{u})
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (X (n + (k + 1)))
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
              (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
              (n + 1) δ e₁)) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w
            (remapEntryAt P_tag (insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ))
              (n + 1) δ e₂)) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₁) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₂) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true := by
  intro a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2 hr1 hr2
  let kinds' := insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ)
  have hp_a := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hp_b := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
  have hp_c := ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩
  have hew : e_w ∈ entries s.middle.carrier true :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  have hre₁ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₁
  have hre₂ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₂
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + (k + 1))).poset hp_c
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n (k + 1)).preimage G₁
  have hG₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
  have hG₀' := normFilter_generic hG₀
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [S.apply_emb_succ_pair_fan n k ha hu]; exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [S.apply_emb_succ_pair_fan n k hb hv]; exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hnc : normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁) ∈
      (normPoset (S.iters (n + (k + 1))).poset).P := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((L (n + (k + 1))).row_iff hnc hew hre₁).mp hr1 _ hG₁' ⟨_, hc₁G, rfl⟩
  have hsub₂ := ((L (n + (k + 1))).row_iff hnc hew hre₂).mp hr2 _ hG₁' ⟨_, hc₁G, rfl⟩
  rw [hval n k G₁ hG₁ e₁ he₁] at hsub₁
  rw [hval n k G₁ hG₁ e₂ he₂] at hsub₂
  obtain ⟨T₃, hT₃, hT₃1, hT₃2⟩ := PairStageData.fan_stem_sub
    ((L n).fan.system hG₀') ((L (n + (k + 1))).fan.system hG₁')
    ((L n).condition hG₀' he₁) ((L n).condition hG₀' he₂)
    ((L (n + (k + 1))).condition hG₁' hew) hsub₁ hsub₂
  obtain ⟨e₃, he₃, he₃_eq⟩ := (L n).entry hG₀' hT₃
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((L n).row_truth hG₀' he₃ he₁).mp (he₃_eq ▸ hT₃1)
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((L n).row_truth hG₀' he₃ he₂).mp (he₃_eq ▸ hT₃2)
  obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
  obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
  obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₀.directed ha_G₀ hb_G₀
  obtain ⟨q₂, hq₂G, hq₂1, hq₂2⟩ := hG₀.directed hp₁ hp₂
  obtain ⟨q₀, hq₀G, hq₀a, hq₀b⟩ := hG₀.directed hq₁G hq₂G
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG₀.subset hq₀G)
  have hq₀_norm := mem_normDom.mpr ⟨ZFSet.pair c₀ w₀, hG₀.subset hq₀G, rfl⟩
  have hmono_row : ∀ {p e_a e_b}, p ∈ (S.iters n).poset.P →
      (S.iters n).poset.Le (ZFSet.pair c₀ w₀) p →
      e_a ∈ entries s.middle.carrier true → e_b ∈ entries s.middle.carrier true →
      ZFSet.pair (normElem (S.iters n).poset.one p) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀)) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true := by
    intro p e_a e_b hp hle hea heb hrow
    have hnp := mem_normDom.mpr ⟨p, hp, rfl⟩
    exact ((L n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((L n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

set_option linter.longDeclaration false in
/-- Complete Laver-fan (`L`) successor transition on `RemapStageData`,
extending `S` to `insert δ δ` with `kd := .fan` (zero `GuideFixed`!). -/
theorem push_fan_remap (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (m : ZFSet.{u}) (hm : Numbering s.middle.carrier m)
    (U : ℕ → ZFSet.{u})
    (H : ∀ n, FanName (normPoset (S.iters n).poset) (U n))
    (hCH : CHIn s.middle.carrier)
    (hs_size : ∀ n, HasInjectionIn s.middle.carrier (S.iters n).poset.P
      (aleph1In s.middle.carrier))
    (hext_step : ∀ n, ∀ G, ∀ hG : IsGeneric (S.iters (n + 1)).poset G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        ((H n).system (normFilter_generic ((S.emb n 1).preimage_isGeneric hG))).fan t ⊆
        ((H (n + 1)).system (normFilter_generic hG)).fan t)
    (hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + (k + 1))).poset) (normFilter_generic hG)).carrier)
    (hanswers_top : ∀ n, ∀ m', ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m',
      m' ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hcccs' : ∀ n, ∀ y X_n,
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le X_n true) →
      ∀ (I' : PairIter s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) (insert δ δ)),
      HasCCC s.middle.carrier I'.poset) :
    ∃ (S' : RemapStageData s c P_tag (insert δ δ)),
      S'.kinds = insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ) ∧
      ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ := by
  classical
  -- Step 1: build the coherent `FanTableLevel` sequence across all `n : ℕ`.
  let embN : ∀ n k, CompleteEmbedding (normPoset (S.iters n).poset)
      (normPoset (S.iters (n + k)).poset) := fun n k ↦ normConjEmbed (S.emb n k)
  have hseq : ∃ (L : ∀ n, FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1)),
      ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
        P_tag.InSliceUpTo (n + 1) ξ →
        ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
          val G (apply (L (n + 1)).X (ZFSet.pair r ξ)) =
            val ((embN n 1).preimage G) (apply (L n).X (ZFSet.pair r ξ)) := by
    have hstep_ex : ∀ n (prev : FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1)),
        ∃ L' : FanTableLevel P_tag (normPoset (S.iters (n + 1)).poset) m (U (n + 1)) (n + 2),
          ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
            P_tag.InSliceUpTo (n + 1) ξ →
            ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
              val G (apply L'.X (ZFSet.pair r ξ)) =
                val ((embN n 1).preimage G) (apply prev.X (ZFSet.pair r ξ)) := fun n prev ↦
      build_fan_table_step P_tag (embN n 1)
        (normPoset_one (S.iters n).poset) (normPoset_one (S.iters (n + 1)).poset)
        prev hm (H (n + 1))
        (fun G hG t ht ↦ by
          have hGu := unnormFilter_generic hG
          have hEq := normFilter_unnormFilter hG
          have hpre : (embN n 1).preimage G =
              normFilter (S.iters n).poset
                ((S.emb n 1).preimage (unnormFilter (S.iters (n + 1)).poset G)) := by
            have h := preimage_normConjEmbed (S.emb n 1) hGu
            rwa [hEq] at h
          have hstep := hext_step n (unnormFilter (S.iters (n + 1)).poset G) hGu t ht
          have hfan_eq : ∀ {Q : ForcingPoset s.middle.carrier} {U₀ : ZFSet.{u}}
              (F : FanName Q U₀) {H₁ H₂ : Set ZFSet.{u}}
              (h₁ : IsGeneric Q H₁) (h₂ : IsGeneric Q H₂),
              H₁ = H₂ → (F.system h₁).fan t = (F.system h₂).fan t := by
            rintro _ _ _ _ _ _ _ rfl; rfl
          have hfan_l := hfan_eq (H n) (normFilter_generic ((S.emb n 1).preimage_isGeneric hGu))
            ((embN n 1).preimage_isGeneric hG) hpre.symm
          have hfan_r := hfan_eq (H (n + 1)) (normFilter_generic hGu) hG hEq
          exact fun x hx ↦ hfan_r ▸ hstep (hfan_l.symm ▸ hx))
        hCH (normPoset_ccc (S.cccs (n + 1))) (normPoset_size (hs_size (n + 1)))
    let L : ∀ n, FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1) :=
      Nat.rec
        (build_fan_table_base P_tag (normPoset_one _) hm (H 0) hCH
          (normPoset_ccc (S.cccs 0)) (normPoset_size (hs_size 0))).some
        fun n prev ↦ (hstep_ex n prev).choose
    exact ⟨L, fun n ↦ (hstep_ex n (L n)).choose_spec⟩
  obtain ⟨L, hstep⟩ := hseq
  let kinds' := insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ)
  have hfan_self : apply kinds' δ = CoordKind.fan.toZF := apply_insert_kind_self hkind_fn .fan
  have hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (L (n + (k + 1))).X (remapEntryAt P_tag kinds' (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G))
          (apply (L n).X e) := by
    intro n k G hG e he
    have hemb0 : ∀ a, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a 0).fn p = p := fun a p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a 0) hq, S.apply_emb_zero a hq]
    have hcomm : ∀ a b r, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a (b + r)).fn p =
          apply (embN (a + b) r).fn (apply (embN a b).fn p) := fun a b r p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a (b + r)) hq,
          apply_normConjEmbed (S.emb a b) hq,
          apply_normConjEmbed (S.emb (a + b) r) ((S.emb a b).apply_mem_P hq)]
      have hcomm_one : ∀ x y, x = y → (S.iters x).poset.one = (S.iters y).poset.one := by
        rintro x _ rfl; rfl
      rw [hcomm_one (a + (b + r)) (a + b + r) (Nat.add_assoc a b r).symm]
      exact congrArg (normElem _) (S.emb_comm a b r hq)
    have h := fan_eval_remap_eq P_tag hfan_self embN hemb0 hcomm L hstep n (k + 1) he
      (normFilter (S.iters (n + (k + 1))).poset G) (normFilter_generic hG)
    rwa [preimage_normConjEmbed (S.emb n (k + 1)) hG] at h
  -- Step 2: push each `L n` onto `S.iters n`.
  have hmk : ∀ n, _ := fun n ↦ (S.iters n).pushFanOfTable hδ (L n).tbl
  let y : ℕ → ZFSet.{u} := fun n ↦ (hmk n).choose
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hmk n).choose_spec.2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hmk n).choose_spec.2.2.1
  have htest_iff := fun n ↦ (hmk n).choose_spec.2.2.2
  have hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ := fun n ↦
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
        rcases ZFSet.mem_insert_iff.mp hz1 with h | h
        · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
        · exact h,
      fun hz ↦ by
        obtain ⟨_, l, hl, v, heq⟩ := mem_restrict.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l, hl, v, heq⟩⟩
  have hlt_eq : ∀ n, ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun n l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
  have hpos_eq : ∀ n, ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
    intro n
    have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
        (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_
      change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
      unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
      refine exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          pairExtends_congr_lt (hlt_eq n) (mem_pool.mp hv)
    have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
    have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one := rfl
    cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset
    cases b : (S.iters n).poset
    rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
  have hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)) := fun n ↦ by
    have hpe : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := hpos_eq n
    have h : ∀ (Q : ForcingPoset s.middle.carrier) (hQ : Q = (S.iters n).poset),
        (∀ idx ∈ s.base.indices, ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
          Definable3 s.middle.carrier A →
          (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ e ∈ entries s.middle.carrier true, A a u e →
              ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair idx ξ) →
          (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
            Q.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
            ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
            A a u e → A b v e' → e = e') →
          ∃ ξ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ e ∈ entries s.middle.carrier true, A a u e →
            PairTest (books' n) δ a u (ZFSet.pair idx ξ) e ∧
            PairTest (books' n) δ a u e (ZFSet.pair idx ξ)) := by
      rintro Q rfl idx hidx A hA hnum huniq
      let R (x e : ZFSet.{u}) : Prop :=
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
          x = normElem (S.iters n).poset.one (ZFSet.pair a u) ∧ A a u e
      have hR : Definable2 s.middle.carrier R := by
        have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
        have hne := def_normElem_rsf (S.iters n).poset.one (S.iters n).poset.one_mem
        unfold R; zfdef [hne, hA]
      obtain ⟨ξ, hξ, hmix⟩ := (L n).tbl.mix hidx hR
        (by rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h)
        (by rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
              ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
            obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
            have hp₁ := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
            have hp₂ := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
            exact huniq a ha u hu b hb v hv
              ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
              e he e' he' h1 h2)
      have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
      have hx : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
          (normPoset (S.iters n).poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      have hRx : R (normElem (S.iters n).poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
      rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
          htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
      exact ⟨((L n).tbl.row_iff hx hξe he).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm],
        ((L n).tbl.row_iff hx he hξe).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm]⟩
    exact h _ hpe
  have hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + (k + 1))) δ
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)
        (remapEntryAt P_tag kinds' (n + 1) δ e)
        (remapEntryAt P_tag kinds' (n + 1) δ e') := by
    intro n k a ha u hu e he e' he' hpt
    have hpa := apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha
    have hru := mem_pool.mpr
      (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)
    have hre := remapEntryAt_mem P_tag kinds' (n + 1) δ he
    have hre' := remapEntryAt_mem P_tag kinds' (n + 1) δ he'
    exact (htest_iff (n + (k + 1)) _ hpa _ hru _ hre _ hre').mpr
      (S.fan_mono_remap hkind_fn m U (fun i ↦ (L i).X) (fun i ↦ (L i).tbl) hval n k
        a ha u hu e he e' he' ((htest_iff n a ha u hu e he e' he').mp hpt))
  have hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₁) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₂) →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂ := by
    intro n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2
    have hew := (htest_sub (n + (k + 1)) ht1).2.1
    have hre₁ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₁
    have hre₂ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₂
    obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb, hr1, hr2⟩ :=
      S.fan_compat_meet_remap m U (fun i ↦ (L i).X) (fun i ↦ (L i).tbl) hval n k
        a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₁).mp ht1)
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₂).mp ht2)
    exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₁ he₁).mpr hr1,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₂ he₂).mpr hr2⟩
  have hpred_new : ∀ n k, ∀ 𝒜 ∈ s.middle.carrier, (iters' n).poset.IsAntichain 𝒜 →
      (∀ x ∈ (iters' n).poset.P, ∃ d ∈ 𝒜, (iters' n).poset.Compat x d) →
      ∀ y ∈ (iters' (n + (k + 1))).poset.P, ∃ d ∈ 𝒜,
        (iters' (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag kinds' (n + 1) (iters' n) (iters' (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)).fn) d) y := by
    intro n k
    refine predense_push_remap_of_fiber P_tag S.kinds_mem (n + 1)
      (padRightEmbedLift s c n (k + 1)) (S.iters n) (S.iters (n + (k + 1)))
      (iters' n) (iters' (n + (k + 1))) hkind_fn .fan (hres n) (hres (n + (k + 1)))
      (S.reduction_pres n k) (S.emb n (k + 1)) rfl
      (hmono_new n k) (fun a ha u hu e e' hpt ↦ (htest_sub n hpt).2) ?_
    intro 𝒜 h𝒜m h𝒜ac h𝒜max G₁ hG₁ _G₀ hnoδ e_tgt he_tgt
    let G₀ := (S.emb n (k + 1)).preimage G₁
    have hG₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
    let G₀' := normFilter (S.iters n).poset G₀
    let G₁' := normFilter (S.iters (n + (k + 1))).poset G₁
    have hG₀' := normFilter_generic hG₀
    have hG₁' := normFilter_generic hG₁
    let W₀ := (s.middle.extend _ hG₀').carrier
    let W₁ := (s.middle.extend _ hG₁').carrier
    have hsubW := hW₀W₁ n k G₁ hG₁
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    let F₀ := (L n).tbl.fan.system hG₀'
    let F₁ := (L (n + (k + 1))).tbl.fan.system hG₁'
    have hext_k : ∀ t ∈ finSeqs ZFSet.omega.{u}, F₀.fan t ⊆ F₁.fan t := by
      have hrec : ∀ r, ∀ G, ∀ hG : IsGeneric (S.iters (n + r)).poset G,
          ∀ t ∈ finSeqs ZFSet.omega.{u},
            ((H n).system (normFilter_generic ((S.emb n r).preimage_isGeneric hG))).fan t ⊆
            ((H (n + r)).system (normFilter_generic hG)).fan t := by
        intro r
        induction r with
        | zero =>
          intro G hG t _ x hx
          have hpre : (S.emb n 0).preimage G = G := by
            ext p; constructor
            · rintro ⟨hp, h⟩; rwa [S.apply_emb_zero n hp] at h
            · intro hp; exact ⟨hG.subset hp, by rwa [S.apply_emb_zero n (hG.subset hp)]⟩
          have hfan_eq : ∀ {Q : ForcingPoset s.middle.carrier} {U₀ : ZFSet.{u}}
              (F : FanName Q U₀) {H₁ H₂ : Set ZFSet.{u}}
              (h₁ : IsGeneric Q H₁) (h₂ : IsGeneric Q H₂),
              H₁ = H₂ → (F.system h₁).fan t = (F.system h₂).fan t := by
            rintro _ _ _ _ _ _ _ rfl; rfl
          have h_eq := hfan_eq (H n) (normFilter_generic ((S.emb n 0).preimage_isGeneric hG))
            (normFilter_generic hG) (by rw [hpre])
          exact h_eq ▸ hx
        | succ r ih =>
          intro G hG t ht
          have h1 := hext_step (n + r) G hG t ht
          have h2 := ih ((S.emb (n + r) 1).preimage G)
            ((S.emb (n + r) 1).preimage_isGeneric hG) t ht
          have hpre : (S.emb n r).preimage ((S.emb (n + r) 1).preimage G) =
              (S.emb n (r + 1)).preimage G := by
            ext p; constructor
            · rintro ⟨hp, _, h⟩; exact ⟨hp, by rwa [S.emb_comm n r 1 hp]⟩
            · rintro ⟨hp, h⟩; exact ⟨hp, (S.emb n r).apply_mem_P hp, by rwa [← S.emb_comm n r 1 hp]⟩
          have hfan_eq : ∀ {Q : ForcingPoset s.middle.carrier} {U₀ : ZFSet.{u}}
              (F : FanName Q U₀) {H₁ H₂ : Set ZFSet.{u}}
              (h₁ : IsGeneric Q H₁) (h₂ : IsGeneric Q H₂),
              H₁ = H₂ → (F.system h₁).fan t = (F.system h₂).fan t := by
            rintro _ _ _ _ _ _ _ rfl; rfl
          have h_eq := hfan_eq (H n) (normFilter_generic ((S.emb n (r + 1)).preimage_isGeneric hG))
            (normFilter_generic ((S.emb n r).preimage_isGeneric
              ((S.emb (n + r) 1).preimage_isGeneric hG))) (by rw [hpre])
          exact fun x hx ↦ h1 (h2 (h_eq ▸ hx))
      exact hrec (k + 1) G₁ hG₁
    let D_fib : ZFSet.{u} := ZFSet.sep (fun r ↦
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧ ZFSet.pair a (restrict u δ) ∈ G₀ ∧
        r = val G₀' (apply (L n).X (apply u δ))) F₀.poset.P
    have hD_m : D_fib ∈ W₀ := by
      have hG₀_in : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ :=
        generic_sub_mem_ext (S.iters n).poset hG₀
      obtain ⟨ev, hev_m, hev_fn, hev_pair⟩ := exists_val_map_in_ext (S.iters n).poset hG₀
        (entries_mem true) (L n).tbl.mem (fun _ he ↦ (L n).tbl.name he)
      have _ := subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ := subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ := subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have hdom_d : Definable2 W₀ fun x y ↦ x ∈ dom y := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have h : Definable2 W₀ fun x y ↦ ∃ z ∈ W₀, ZFSet.pair x z ∈ y := by zfdef
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨z, _, hz⟩ ↦ mem_dom.mpr ⟨z, hz⟩,
           fun h ↦ by
             obtain ⟨z, hz⟩ := mem_dom.mp h
             exact ⟨z, (s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
               (mem_ran.mpr ⟨ρ 0, hz⟩), hz⟩⟩
      have hres_d : Definable2 W₀ fun ur u ↦ ur = restrict u δ := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
        have h : Definable2 W₀ fun ur u ↦ ∀ z ∈ W₀,
            z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W₀, z = ZFSet.pair l y := by zfdef
        refine h.of_iff fun ρ hρ ↦ ?_
        have hrm := restrict_mem (hρ 1) (subset_genericExtension _ hG₀'.one_mem hδM)
        dsimp only
        rw [internal_ext (hρ 0) hrm]
        exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
          rw [mem_restrict]
          exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
              ⟨(s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
                (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
      have _ : s.base.pool δ ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (S.iters n).mem)
      have _ : (extraZeroLift s c n).P ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ : s.base.pool (insert δ δ) ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ : 𝒜 ∈ W₀ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ : entries s.middle.carrier true ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have hd_raw : Definable1 W₀ fun r ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧
            (∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              ZFSet.pair a ur ∈ ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P) ∧
            ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ZFSet.pair e r ∈ ev := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        zfdef [hdom_d, hres_d]
      refine sep_mem_of_definable (hd_raw.of_iff fun ρ _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦
        and_congr_right fun _ ↦ and_congr_right fun hδu ↦ by
          have huv := mem_pool.mp hu
          have hur_p : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut (S.iters n).mem)
          have hpair_u := pair_apply_mem huv.fn hδu
          have heu_m : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp (huv.sub hpair_u)).2
          exact and_congr
            ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ (ZFSet.mem_sep.mp hm).2,
             fun hm ↦ ⟨restrict u δ, hur_p, rfl,
               ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hur_p⟩, hm⟩⟩⟩
            ⟨fun ⟨e, he, hpe, hrev⟩ ↦ by
                have hee : e = apply u δ := (apply_eq_of_mem huv.fn hpe).symm
                have huniq := hev_fn.2 e (val G₀' (apply (L n).X e)) (ρ 0)
                  (hev_pair e he) hrev
                rw [hee] at huniq; exact huniq.symm,
             fun hr ↦ ⟨apply u δ, heu_m, hpair_u, hr ▸ hev_pair _ heu_m⟩⟩)
        F₀.poset.P_mem
    have hD_pred : ∀ q ∈ F₀.poset.P, ∃ r ∈ D_fib, F₀.poset.Compat q r := by
      intro q hq
      obtain ⟨hql, s₀, hqs₀⟩ := F₀.mem_poset.mp hq
      obtain ⟨idx, hidx, hmidx⟩ := (L n).tbl.numbering.onto s₀ (hql.2.1 hqs₀.1)
      have hidx_l : idx ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx
      obtain ⟨τ, hτ, hτg, hτeq⟩ :=
        (L n).tbl.fan.represent (normPoset_one _) hG₀' hq (hmidx.symm ▸ hqs₀)
      obtain ⟨ξ_q, hξ_q, hξeq⟩ := (L n).tbl.indexes.2.2 idx hidx_l τ hτ hτg
      let e_q := ZFSet.pair idx ξ_q
      have he_q : e_q ∈ entries s.middle.carrier true :=
        (mem_entries (wide := true)).mpr ⟨hidx_l, hξ_q⟩
      have he_q_val : val G₀' (apply (L n).X e_q) = q := by rw [hξeq, hτeq]
      by_contra hno; push Not at hno
      have hcontra := exists_disjoint_fiber_force (S.iters n) (iters' n) (hres n) hG₀
        h𝒜m h𝒜ac.1 he_q hnoδ fun a ha u hu hdu𝒜 hδu hauG
          ⟨e₃, he₃, a', ha', u', hu', hpG, ht1, ht2⟩ ↦ by
          have he_u : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hnp : normElem (S.iters n).poset.one (ZFSet.pair a' u') ∈
              (normPoset (S.iters n).poset).P :=
            mem_normDom.mpr ⟨ZFSet.pair a' u', ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩, rfl⟩
          have hr1 := (htest_iff n a' ha' u' hu' e₃ he₃ _ he_u).mp ht1
          have hr2 := (htest_iff n a' ha' u' hu' e₃ he₃ e_q he_q).mp ht2
          have hs1 := ((L n).tbl.row_iff hnp he₃ he_u).mp hr1 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hs2 := ((L n).tbl.row_iff hnp he₃ he_q).mp hr2 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hq_u := (L n).tbl.condition hG₀' he_u
          have hq_3 := (L n).tbl.condition hG₀' he₃
          refine hno _ (ZFSet.mem_sep.mpr ⟨hq_u, a, ha, u, hu, hdu𝒜, hδu, hauG, rfl⟩)
            ⟨val G₀' (apply (L n).X e₃), hq_3,
              F₀.le_iff.mpr ⟨hq_3, hq, he_q_val ▸ hs2⟩,
              F₀.le_iff.mpr ⟨hq_3, hq_u, hs1⟩⟩
      obtain ⟨a, ha, u, hu, _, hinc⟩ := hcontra
      have hwf := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he_q
      obtain ⟨d, hd𝒜, hcomp⟩ := h𝒜max _ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hwf⟩)
      exact hinc d hd𝒜 hcomp
    have hsub_P : ∀ T, T ∈ F₀.poset.P → T ∈ F₁.poset.P := fun T hT ↦ by
      obtain ⟨hTl, sT, hsT⟩ := F₀.mem_poset.mp hT
      exact F₁.mem_poset.mpr ⟨⟨hsubW hTl.1, hTl.2.1, hTl.2.2⟩, sT,
        ⟨hsT.1, hsT.2.1, fun t ht hst ↦ hext_k t (hTl.2.1 ht) (hsT.2.2 t ht hst)⟩⟩
    have hstay := predense_stays_predense_of_max_antichain (Q₀ := F₀.poset) (Q₁ := F₁.poset)
      hsub_P
      (fun T₁ hT₁ T₂ hT₂ hle ↦
        F₁.le_iff.mpr ⟨hsub_P T₁ hT₁, hsub_P T₂ hT₂, (F₀.le_iff.mp hle).2.2⟩)
      (fun 𝒜' h𝒜'm h𝒜'ac h𝒜'max p hp ↦
        let ⟨T', hT', w, hw, h1, h2⟩ :=
          fan_max_antichain_stays_max hsubW F₀ F₁ hext_k h𝒜'm h𝒜'ac h𝒜'max p hp
        ⟨T', hT', w, hw, h2, h1⟩)
      hD_m hD_pred
    have ht_P := (L (n + (k + 1))).tbl.condition hG₁' he_tgt
    obtain ⟨r_d, hr_d, Tw, hTw, hwd, hwt⟩ := hstay _ ht_P
    obtain ⟨_, a, ha, u, hu, hdu𝒜, hδu, hauG, hr_eq'⟩ := ZFSet.mem_sep.mp hr_d
    have he_u : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have hre_u := remapEntryAt_mem P_tag kinds' (n + 1) δ he_u
    obtain ⟨hTwl, sw, hsw⟩ := F₁.mem_poset.mp hTw
    obtain ⟨idx₃, hidx₃, hm₃⟩ := (L (n + (k + 1))).tbl.numbering.onto sw (hTwl.2.1 hsw.1)
    have hidx₃_l : idx₃ ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx₃
    obtain ⟨τ₃, hτ₃, hτ₃g, hτ₃eq⟩ :=
      (L (n + (k + 1))).tbl.fan.represent (normPoset_one _) hG₁' hTw (hm₃.symm ▸ hsw)
    obtain ⟨ξ₃, hξ₃, hξ₃eq⟩ := (L (n + (k + 1))).tbl.indexes.2.2 idx₃ hidx₃_l τ₃ hτ₃ hτ₃g
    let e₃ := ZFSet.pair idx₃ ξ₃
    have he₃ : e₃ ∈ entries s.middle.carrier true :=
      (mem_entries (wide := true)).mpr ⟨hidx₃_l, hξ₃⟩
    have he₃_eq : val G₁' (apply (L (n + (k + 1))).X e₃) = Tw := by rw [hξ₃eq, hτ₃eq]
    have hw_sub_u : val G₁' (apply (L (n + (k + 1))).X e₃) ⊆
        val G₁' (apply (L (n + (k + 1))).X (remapEntryAt P_tag kinds' (n + 1) δ (apply u δ))) := by
      rw [he₃_eq, hval n k G₁ hG₁ _ he_u, ← hr_eq']
      exact (F₁.le_iff.mp hwd).2.2
    have hw_sub_t : val G₁' (apply (L (n + (k + 1))).X e₃) ⊆
        val G₁' (apply (L (n + (k + 1))).X e_tgt) := by
      rw [he₃_eq]; exact (F₁.le_iff.mp hwt).2.2
    obtain ⟨x₁, hx₁G, hxr₁⟩ := ((L (n + (k + 1))).tbl.row_truth hG₁' he₃ hre_u).mp hw_sub_u
    obtain ⟨x₂, hx₂G, hxr₂⟩ := ((L (n + (k + 1))).tbl.row_truth hG₁' he₃ he_tgt).mp hw_sub_t
    obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
    obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
    obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hp₁ hp₂
    obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
    have hq_norm := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hG₁.subset hqG, rfl⟩
    have hmono_r : ∀ {p e_b}, p ∈ (S.iters (n + (k + 1))).poset.P →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁) p →
        e_b ∈ entries s.middle.carrier true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one p) (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (L (n + (k + 1))).X true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (L (n + (k + 1))).X true := by
      intro p e_b hp hle heb hr
      have hnp := mem_normDom.mpr ⟨p, hp, rfl⟩
      exact ((L (n + (k + 1))).tbl.row_iff hq_norm he₃ heb).mpr fun G' hG' hm ↦
        ((L (n + (k + 1))).tbl.row_iff hnp he₃ heb).mp hr G' hG'
          (hG'.upward hm hnp ((normPoset_le (hG₁.subset hqG) hp).mpr hle))
    exact ⟨a, ha, u, hu, hdu𝒜, hδu, hauG, c₁, hc₁, w₁, hw₁, hqG, e₃, he₃,
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ hre_u).mpr
        (hmono_r (hG₁.subset hp₁) hq1 hre_u hxr₁),
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ he_tgt).mpr
        (hmono_r (hG₁.subset hp₂) hq2 he_tgt hxr₂)⟩
  have hanswers_top' : ∀ n, ∀ m', ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m',
      m' ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n m' J hmj
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m' :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l hl ↦ (S.iters n).domain (hmj hl), fun l hl ↦ (S.iters n).laws l (hmj hl)⟩
    have hJ_eq : J.poset = J₀.poset := by
      have hle_eq : J.poset.le = J₀.poset.le := by
        refine ZFSet.ext fun z ↦ ?_
        change z ∈ J.rel ↔ z ∈ J₀.rel
        unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
        refine exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            pairExtends_congr_lt (fun l hl ↦ hlt_eq n l (hmj hl)) (mem_pool.mp hv)
      have hP : J.poset.P = J₀.poset.P := rfl
      have h1 : J.poset.one = J₀.poset.one := rfl
      cases a : J.poset; cases b : J₀.poset
      rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
    have haug_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).augmented =
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq n]
    intro s' hs' G hG T E t hT ht hE
    have h := hanswers_top n m' J₀ hmj hs' (hJ_eq ▸ hG) hT ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) m' G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) m' G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  exact ⟨S.push_row_remap hδ hδ0 hkind_fn .fan books' iters' hres hbook_δ
    (fun n ↦ hcccs' n (y n) (L n).X (htest_iff n) (iters' n))
    hmix_new (fun n a ha u hu e e' hpt ↦ (htest_sub n hpt).2)
    hmono_new hcompat_new hpred_new hanswers_top', rfl, hres⟩

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
