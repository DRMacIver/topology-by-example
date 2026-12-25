/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcrete
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeIso
public import TopologyByExample.Forcing.CaptureWideModels.IndExtSuccShared
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelMix

/-!
# Concrete filler successor step (`uniformFillerRow`) for `2 Q S` and `6 Q S`

Proves that extending any `IndExtState s c P_tag δ θ` by the `PairLaw`-valid
universal filler row `uniformFillerRow s c δ` preserves both `RemapStageData`
and `IndExtState` unconditionally (given `hkind_fn` and `hbook_δ`):

1. `fillerKinds`, `fillerBooks`, `fillerIter`: the single-step extension at
   cut `δ ∈ s.base.κ` using `CoordKind.tree.toZF` (identity remapping) and
   `uniformFillerRow s c δ`.
2. `filler_le_iff_res` and `filler_compat_iff_res`: exact characterization of
   `Le` and `Compat` on `fillerIter` via restriction to `δ` (since
   `uniformFillerRow` accepts every valid entry pair).
3. `filler_ccc` and `filler_answers_step`: ccc and `GuideFixed`-free `Answers`
   preservation via the exact compatibility equivalence.
4. `push_filler_remap`: full `RemapStageData s c P_tag (insert δ δ)` extension.
5. `filler_generic_eq`: for every `G'` generic on `fillerIter`,
   `G := { p ∈ (S.iters n).poset.P | p ∈ G' }` is generic on `S.iters n` and
   `s.middle[G'] = s.middle[G]` (because `G'` is definable from `G` via
   `filler_compat_iff_res`).
6. `towerRO_filler_step`: direct `TowerRO` transport using
   `roIso_of_dense_roMap`, `roIso_hforget_comm`, and
   `ForcingOrderIso.readTableTower_of_iso` (zero double-`roPoset` wrap!).
7. `hasPosExt_filler_step`, `sections_filler_step`, `localizes_filler_step`,
   and `hasIndExt_filler_step`: immediate preservation of all `IndExtState`
   fields via `filler_generic_eq` (with the same countable `V₀' = V₀`).
8. `IndExtState.step_filler`: complete filler successor step on `IndExtState`,
   reusable directly by both `2 Q S` and `6 Q S`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition CreatureQSet

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Filler books, kinds, and exact order / compatibility lemmas -/

/-- Updated `kinds` map adding `(δ, CoordKind.tree.toZF)` so remapping at `δ`
is the identity. -/
def fillerKinds (S : RemapStageData s c P_tag δ) : ZFSet.{u} :=
  insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ)

/-- Updated arity-`n` book adding the `PairLaw`-valid `uniformFillerRow s c δ`
at coordinate `δ`. -/
def fillerBooks (S : RemapStageData s c P_tag δ) (n : ℕ) : ZFSet.{u} :=
  insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict (S.books n) δ)

/-- The `PairIter` for `fillerBooks S n` at cut `insert δ δ`. -/
theorem fillerIter (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ) :
    PairIter s.base (extraZeroLift s c n) (fillerBooks S n) (insert δ δ) :=
  (push_uniformFiller_pairIter (S.iters n) hδ).1

/-- `restrict (fillerBooks S n) δ = restrict (S.books n) δ`. -/
theorem restrict_fillerBooks (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ) :
    restrict (fillerBooks S n) δ = restrict (S.books n) δ :=
  (push_uniformFiller_pairIter (S.iters n) hδ).2.1

/-- `apply (fillerBooks S n) δ = uniformFillerRow s c δ`. -/
theorem apply_fillerBooks_self (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ) :
    apply (fillerBooks S n) δ = uniformFillerRow s c δ :=
  (push_uniformFiller_pairIter (S.iters n) hδ).2.2

/-- Below `δ`, `fillerBooks S n` agrees with `S.books n`. -/
theorem apply_fillerBooks_lt (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ)
    (n : ℕ) {l : ZFSet.{u}} (hl : l ∈ δ) :
    apply (fillerBooks S n) l = apply (S.books n) l := by
  have h1 := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
  have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (fillerBooks S n) δ := by
    rw [restrict_fillerBooks S hδ n]; exact pair_mem_restrict.mpr ⟨h1, hl⟩
  exact apply_eq_of_mem (fillerIter S hδ n).fn (mem_restrict.mp h2).1

/-- `PairTest (fillerBooks S n) δ a u e e'` holds unconditionally for all
valid conditions and entries. -/
theorem pairTest_fillerBooks_self (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ)
    {n : ℕ} {a u e e' : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true) :
    PairTest (fillerBooks S n) δ a u e e' := by
  rw [PairTest, apply_fillerBooks_self S hδ n]
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨extraZeroLift_sub_extraAmbient s c n ha, hu⟩,
     ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩

/-- Canonical dummy entry `⟨0, ∅⟩ ∈ entries s.middle.carrier true`. -/
def dummyEntry : ZFSet.{u} := ZFSet.pair (zfNat 0) ∅

/-- Membership of `dummyEntry` in `entries s.middle.carrier true`. -/
theorem dummyEntry_mem : dummyEntry.{u} ∈ entries s.middle.carrier true :=
  ZFSet.pair_mem_prod.mpr
    ⟨omega_subset_aleph1In (zfNat_mem_omega 0), omega_subset_aleph1In ZFSet.omega_zero⟩

/-- Helper: `insert (δ, e) u ∈ pool (insert δ δ)` for `u ∈ pool δ`. -/
theorem insert_pool_succ (hδ : δ ∈ s.base.κ) {u e : ZFSet.{u}}
    (hu : u ∈ s.base.pool δ) (he : e ∈ entries s.middle.carrier true) :
    insert (ZFSet.pair δ e) u ∈ s.base.pool (insert δ δ) :=
  mem_pool.mpr (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he)

/-- Helper: `restrict (insert (δ, e) u) δ = u` for `u ∈ pool δ`. -/
theorem restrict_insert_pool {u e : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict (insert (ZFSet.pair δ e) u) δ = u :=
  restrict_insert_eq_rs (mem_pool.mp hu)

/-- Exact characterization of `Le` on `fillerIter`: it is just `Le` on the
restrictions to `δ` plus domain monotonicity at `δ`. -/
theorem filler_le_iff_res (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ)
    {a u b v : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool (insert δ δ))
    (hb : b ∈ (extraZeroLift s c n).P) (hv : v ∈ s.base.pool (insert δ δ)) :
    (fillerIter S hδ n).poset.Le (ZFSet.pair a u) (ZFSet.pair b v) ↔
      (S.iters n).poset.Le (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) ∧
      (δ ∈ dom v → δ ∈ dom u) := by
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  have huδ : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut hδM)
  have hvδ : restrict v δ ∈ s.base.pool δ := mem_pool.mpr (hvv.cut hδM)
  have hlt : ∀ l ∈ δ, apply (fillerBooks S n) l = apply (S.books n) l :=
    fun l hl ↦ apply_fillerBooks_lt S hδ n hl
  have hordδ : δ.IsOrdinal := (S.iters n).ord
  constructor
  · intro hle
    obtain ⟨_, _, _, _, hba, hdom, hpt⟩ := (fillerIter S hδ n).le_iff.mp hle
    refine ⟨(S.iters n).le_iff.mpr ⟨ha, huδ, hb, hvδ, hba, fun l hl ↦ ?_, fun l hl ↦ ?_⟩,
      fun hδv ↦ hdom hδv⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hl
      obtain ⟨hyv, j, hj, v', heq⟩ := mem_restrict.mp hy
      have hlδ : l ∈ δ := (ZFSet.pair_inj.mp heq).1 ▸ hj
      obtain ⟨y', hy'⟩ := mem_dom.mp (hdom (mem_dom.mpr ⟨y, hyv⟩))
      exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', hlδ⟩⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hl
      obtain ⟨hyv, j, hj, v', heq⟩ := mem_restrict.mp hy
      have hlδ : l ∈ δ := (ZFSet.pair_inj.mp heq).1 ▸ hj
      have hlv : l ∈ dom v := mem_dom.mpr ⟨y, hyv⟩
      have hlu : l ∈ dom u := hdom hlv
      have hres_u : restrict (restrict u δ) l = restrict u l := by
        ext z; simp only [mem_restrict]
        exact ⟨fun ⟨⟨hz, _⟩, w, hw, y', he⟩ ↦ ⟨hz, w, hw, y', he⟩,
          fun ⟨hz, w, hw, y', he⟩ ↦ ⟨⟨hz, w, hordδ.isTransitive l hlδ hw, y', he⟩, w, hw, y', he⟩⟩
      have hau : apply (restrict u δ) l = apply u l :=
        apply_restrict huv.fn hlu hlδ
      have hav : apply (restrict v δ) l = apply v l :=
        apply_restrict hvv.fn hlv hlδ
      rw [hres_u, hau, hav, PairTest, ← hlt l hlδ]
      exact hpt l hlv
  · rintro ⟨hle, hδdom⟩
    obtain ⟨_, _, _, _, hba, hdom, hpt⟩ := (S.iters n).le_iff.mp hle
    refine (fillerIter S hδ n).le_iff.mpr ⟨ha, hu, hb, hv, hba, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp (hvv.bound hl) with rfl | hlδ
      · exact hδdom hl
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨y', hy'⟩ := mem_dom.mp (hdom (mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hlδ⟩⟩))
        exact mem_dom.mpr ⟨y', (mem_restrict.mp hy').1⟩
    · rcases ZFSet.mem_insert_iff.mp (hvv.bound hl) with rfl | hlδ
      · exact pairTest_fillerBooks_self S hδ ha huδ (huv.entry (hδdom hl)) (hvv.entry hl)
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        have hlrv : l ∈ dom (restrict v δ) := mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hlδ⟩⟩
        have hlu : l ∈ dom u := by
          obtain ⟨y', hy'⟩ := mem_dom.mp (hdom hlrv)
          exact mem_dom.mpr ⟨y', (mem_restrict.mp hy').1⟩
        have hres_u : restrict (restrict u δ) l = restrict u l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨hz, _⟩, w, hw, y', he⟩ ↦ ⟨hz, w, hw, y', he⟩,
            fun ⟨hz, w, hw, y', he⟩ ↦
              ⟨⟨hz, w, hordδ.isTransitive l hlδ hw, y', he⟩, w, hw, y', he⟩⟩
        have h1 := hpt l hlrv
        rw [hres_u, apply_restrict huv.fn hlu hlδ, apply_restrict hvv.fn hl hlδ,
            PairTest, ← hlt l hlδ] at h1
        exact h1

/-- Exact compatibility equivalence on `fillerIter`: two conditions are
compatible in `fillerIter` iff their restrictions to `δ` are compatible in
`S.iters n`. -/
theorem filler_compat_iff_res (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ)
    {a u b v : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool (insert δ δ))
    (hb : b ∈ (extraZeroLift s c n).P) (hv : v ∈ s.base.pool (insert δ δ)) :
    (fillerIter S hδ n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) ↔
      (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) := by
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  constructor
  · rintro ⟨z, hz, hzx, hzy⟩
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    have hwδ : restrict w δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw).cut hδM)
    exact ⟨ZFSet.pair d (restrict w δ), ZFSet.pair_mem_prod.mpr ⟨hd, hwδ⟩,
      ((filler_le_iff_res S hδ n hd hw ha hu).mp hzx).1,
      ((filler_le_iff_res S hδ n hd hw hb hv).mp hzy).1⟩
  · rintro ⟨z, hz, hzx, hzy⟩
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    let w' := insert (ZFSet.pair δ dummyEntry.{u}) w
    have hw' : w' ∈ s.base.pool (insert δ δ) := insert_pool_succ hδ hw dummyEntry_mem
    have hres_w : restrict w' δ = w := restrict_insert_pool hw
    have hδw' : δ ∈ dom w' := mem_dom.mpr ⟨dummyEntry.{u}, ZFSet.mem_insert _ _⟩
    exact ⟨ZFSet.pair d w', ZFSet.pair_mem_prod.mpr ⟨hd, hw'⟩,
      (filler_le_iff_res S hδ n hd hw' ha hu).mpr ⟨hres_w.symm ▸ hzx, fun _ ↦ hδw'⟩,
      (filler_le_iff_res S hδ n hd hw' hb hv).mpr ⟨hres_w.symm ▸ hzy, fun _ ↦ hδw'⟩⟩

/-- Helper: every condition `(a, u)` in `(S.iters n).poset.P` also lies in
`(fillerIter S hδ n).poset.P`, with `restrict u δ = u`. -/
theorem mem_filler_of_mem_base (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ)
    (n : ℕ) {a u : ZFSet.{u}}
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    ZFSet.pair a u ∈ (fillerIter S hδ n).poset.P ∧ restrict u δ = u :=
  ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))⟩,
   (mem_pool.mp hu).cut_eq (fun _ z ↦ z)⟩

/-- `HasCCC` is preserved unconditionally by `fillerIter`. -/
theorem filler_ccc (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ) :
    HasCCC s.middle.carrier (fillerIter S hδ n).poset := by
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  intro A hAm hanti
  let f := ZFSet.pairSep (fun p q ↦ ∃ a ∈ (extraZeroLift s c n).P,
    ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ q = ZFSet.pair a (restrict u δ))
    A (S.iters n).poset.P
  have hfm : f ∈ s.middle.carrier := by
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem (insert_mem hδM hδM)
    have hres_d : Definable2 s.middle.carrier fun r u ↦ r = restrict u δ := by
      have hd : Definable2 s.middle.carrier fun r u ↦
          ∀ z ∈ s.middle.carrier, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ s.middle.carrier,
            z = ZFSet.pair l y := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hrm := restrict_mem (hρ 1) hδM
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ s.middle.carrier
          · exact (hall z hz).trans (by
              rw [mem_restrict]
              exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
                  fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                    (mem_ran.mpr ⟨l, he ▸ hu⟩), he⟩⟩)
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
        · intro he z _; rw [he, mem_restrict]
          exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
              (mem_ran.mpr ⟨l, he' ▸ hu⟩), he'⟩, And.right⟩
    have hres_int : ∀ x ∈ s.middle.carrier, restrict x δ ∈ s.middle.carrier :=
      fun _ hx ↦ restrict_mem hx hδM
    exact pairSep_mem (by zfdef [hres_d, hres_int]) hAm (S.iters n).poset.P_mem
  have hff : ZFSet.IsFunc A (S.iters n).poset.P f := ⟨Filling.pairSep_subset, fun p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hp)
    have hqP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
    exact ⟨ZFSet.pair a (restrict u δ),
      Filling.pair_mem_pairSep.mpr ⟨hp, hqP, a, ha, u, hu, rfl, rfl⟩,
      fun q hq ↦ by
        obtain ⟨a', _, u', _, he₁, he₂⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        exact he₂⟩⟩
  have hB_anti : (S.iters n).poset.IsAntichain (ran f) :=
    ⟨fun q hq ↦ by
        obtain ⟨p, hp⟩ := mem_ran.mp hq
        exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2,
     fun q₁ hq₁ q₂ hq₂ hne hcomp ↦ by
        obtain ⟨p₁, hp₁⟩ := mem_ran.mp hq₁
        obtain ⟨p₂, hp₂⟩ := mem_ran.mp hq₂
        obtain ⟨hp₁A, _, a₁, ha₁, u₁, hu₁, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp hp₁
        obtain ⟨hp₂A, _, a₂, ha₂, u₂, hu₂, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp hp₂
        have hpne : ZFSet.pair a₁ u₁ ≠ ZFSet.pair a₂ u₂ := fun he ↦ hne (by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl)
        exact hanti.2 _ hp₁A _ hp₂A hpne
          ((filler_compat_iff_res S hδ n ha₁ hu₁ ha₂ hu₂).mpr hcomp)⟩
  have hB_cnt : IsCountableIn s.middle.carrier (ran f) := S.cccs n (ran f) (ran_mem hfm) hB_anti
  have hf_inj : IsInjection A (ran f) f :=
    ⟨⟨fun z hz ↦ by
        obtain ⟨p, q, rfl⟩ := (isFunction_of_isFunc hff).1 z hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp (hff.1 hz)).1, mem_ran.mpr ⟨p, hz⟩⟩, hff.2⟩,
     fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ by
        by_contra hne
        obtain ⟨_, _, a₁, ha₁, u₁, hu₁, rfl, rfl⟩ := Filling.pair_mem_pairSep.mp h1
        obtain ⟨_, _, a₂, ha₂, u₂, hu₂, rfl, hq₂⟩ := Filling.pair_mem_pairSep.mp h2
        exact hanti.2 _ hp₁ _ hp₂ hne
          ((filler_compat_iff_res S hδ n ha₁ hu₁ ha₂ hu₂).mpr
            ⟨ZFSet.pair a₁ (restrict u₁ δ), (ZFSet.pair_mem_prod.mp (hff.1 h1)).2,
             (S.iters n).poset.le_refl _ (ZFSet.pair_mem_prod.mp (hff.1 h1)).2,
             hq₂ ▸ (S.iters n).poset.le_refl _ (ZFSet.pair_mem_prod.mp (hff.1 h1)).2⟩)⟩
  exact isCountableIn_of_hasInjectionIn hAm (ran_mem hfm) ⟨f, hfm, hf_inj⟩ hB_cnt

/-- `PairIter.Answers` step across `fillerIter` (via `answers_step_of_decide`). -/
theorem filler_answers_step (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ)
    (hSafeK : (fillerIter S hδ n).Safe) :
    PairIter.Answers
      ((fillerIter S hδ n).stage δ (ZFSet.mem_insert _ _)) (fillerIter S hδ n) := by
  let I := S.iters n
  let I' := fillerIter S hδ n
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hpeq := pair_stage_poset_eq I I' (restrict_fillerBooks S hδ n)
  refine PairIter.answers_step_of_decide I' (ZFSet.mem_insert _ _) hSafeK ?_
  intro idx hidx G hG T E t hTm ht hE
  have hGI : IsGeneric I.poset G := hpeq ▸ hG
  let D := ZFSet.sep (fun p ↦
    (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧
      CaptureEvents.Forces I'.poset E p t) ∨
    (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧
      CaptureEvents.Forces I'.poset (CaptureEvents.opposite I'.poset T E) p t)) I.poset.P
  have hDm : D ∈ s.middle.carrier := by
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem hδM
    have _ := I'.poset.P_mem; have _ := I'.poset.le_mem
    have _ := hTm; have _ := TransitiveModel.trans hTm ht; have _ := hE.mem
    have hfm1 : Definable1 s.middle.carrier fun p ↦ CaptureEvents.Forces I'.poset E p t := by
      unfold CaptureEvents.Forces CaptureEvents.At; zfdef [CapturePatterns.le_def I'.poset]
    have hfm2 : Definable1 s.middle.carrier fun p ↦
        CaptureEvents.Forces I'.poset (CaptureEvents.opposite I'.poset T E) p t := by
      have hopp_m : CaptureEvents.opposite I'.poset T E ∈ s.middle.carrier :=
        (CaptureEvents.opposite_code I'.poset hTm hE.mem).mem
      unfold CaptureEvents.Forces CaptureEvents.At; zfdef [CapturePatterns.le_def I'.poset]
    exact sep_mem_of_definable (by zfdef [hfm1, hfm2]) I.poset.P_mem
  have hDd : I.poset.IsDense D := fun p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hp', hru⟩ := mem_filler_of_mem_base S hδ n ha hu
    by_cases hno : ∃ q ∈ I'.poset.P, I'.poset.Le q (ZFSet.pair a u) ∧
        CaptureEvents.At E q t
    · obtain ⟨q, hq, hqp, hqt⟩ := hno
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
      have hrv : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut hδM)
      have hle_b := ((filler_le_iff_res S hδ n hb hv ha
        (mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mp hqp).1
      rw [hru] at hle_b
      refine ⟨ZFSet.pair b (restrict v δ),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hrv⟩, .inl ⟨b, hb, restrict v δ, hrv, rfl,
          fun r hr hrle ↦ ?_⟩⟩, hle_b⟩
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hr
      have hrc : I'.poset.Compat (ZFSet.pair c₀ w₀) (ZFSet.pair b v) :=
        (filler_compat_iff_res S hδ n hc₀ hw₀ hb hv).mpr
          ⟨ZFSet.pair c₀ (restrict w₀ δ),
            ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)⟩,
            I.poset.le_refl _ (ZFSet.pair_mem_prod.mpr
              ⟨hc₀, mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)⟩),
            ((filler_le_iff_res S hδ n hc₀ hw₀ hb
              (mem_pool.mpr ((mem_pool.mp hrv).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mp
              hrle).1 |> fun h ↦ by rwa [(mem_pool.mp hrv).cut_eq (fun _ z ↦ z)] at h⟩
      obtain ⟨w, hw, hwr, hwq⟩ := hrc
      exact ⟨w, hw, hwr, hE.down hwq hqt⟩
    · refine ⟨ZFSet.pair a u, ZFSet.mem_sep.mpr ⟨hp, .inr ⟨a, ha, u, hu, rfl, fun r hr hrle ↦
        ⟨r, hr, I'.poset.le_refl r hr,
          CaptureEvents.at_opposite.mpr ⟨hr, ht, fun q hq hqr hqt ↦
            hno ⟨q, hq, hqr.trans hrle, hqt⟩⟩⟩⟩⟩, I.poset.le_refl _ hp⟩
  obtain ⟨p, hpG, hpD⟩ := hGI.meets_dense D hDm hDd
  have hlift_force : ∀ {E' : ZFSet.{u}} (_ : CaptureEvents.Code I'.poset T E')
      {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ),
      CaptureEvents.Forces I'.poset E' (ZFSet.pair a u) t →
      CaptureEvents.Forces I'.poset E'
        (ZFSet.pair a (insert (ZFSet.pair δ (ZFSet.pair idx ∅)) u)) t := by
    intro E' _ a u ha hu hf r hr hrle
    obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hr
    have hu' := insert_pool_succ hδ hu
      (ZFSet.pair_mem_prod.mpr ⟨hidx, omega_subset_aleph1In ZFSet.omega_zero⟩)
    have hle_b : I'.poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) := by
      refine (filler_le_iff_res S hδ n hc₀ hw₀ ha
        (mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mpr ⟨?_, ?_⟩
      · have h := ((filler_le_iff_res S hδ n hc₀ hw₀ ha hu').mp hrle).1
        rw [restrict_insert_pool hu] at h
        rwa [(mem_pool.mp hu).cut_eq (fun _ z ↦ z)]
      · intro hδu; exact (ZFSet.mem_irrefl δ ((mem_pool.mp hu).bound hδu)).elim
    exact hf (ZFSet.pair c₀ w₀) hr hle_b
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨a, ha, u, hu, rfl, hf⟩ | ⟨a, ha, u, hu, rfl, hf⟩
  · exact .inl ⟨a, ha, u, hu, hpG, ∅, omega_subset_aleph1In ZFSet.omega_zero,
      hlift_force hE ha hu hf⟩
  · exact .inr ⟨a, ha, u, hu, hpG, ∅, omega_subset_aleph1In ZFSet.omega_zero,
      hlift_force (CaptureEvents.opposite_code I'.poset hTm hE.mem) ha hu hf⟩

/-! ### 2. `push_filler_remap` on `RemapStageData` -/

set_option linter.longDeclaration false in
/-- `PairIter.Prepared` holds for `fillerIter S hδ n` directly from
`restrict (S.books n) δ ∈ (Division.cut δ |>.earlier s.generic).carrier`,
because `(fillerIter S hδ n).poset` depends only on `restrict (S.books n) δ`,
`s.base.pool (insert δ δ)`, and the universal domain condition `δ ∈ dom v → δ ∈ dom u`
(never referencing `extraAmbient`). -/
theorem filler_prepared (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (n : ℕ)
    (hbook_δ : restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier) :
    (fillerIter S hδ n).Prepared := by
  have hsub_δ : δ ⊆ aleph2In s.ground.carrier := (S.iters n).sub
  have hsub_s : insert δ δ ⊆ aleph2In s.ground.carrier := (fillerIter S hδ n).sub
  have hδs0 : insert δ δ ∈ s.ground.carrier := insert_mem hδ0 hδ0
  let d₀ := Division.cut (hD := aleph2In_mem) hδ0 hsub_δ
  let d₁ := Division.cut (hD := aleph2In_mem) hδs0 hsub_s
  let N := d₁.earlier s.generic
  have hover : ClosedOver N s.middle := d₁.over s.generic
  have hfix : CaptureStart.FixedCounts N.carrier s.middle.carrier := hover.fixed
  have hM₀N : s.ground.carrier ⊆ N.carrier := (d₁.earlier_fixed s.generic).sub
  have hδN : δ ∈ N.carrier := hM₀N hδ0
  have hδsN : insert δ δ ∈ N.carrier := hM₀N hδs0
  have hsub_01 : (d₀.earlier s.generic).carrier ⊆ N.carrier := by
    let d_sub := Division.cut (hD := hδs0) hδ0 (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    have h1 : (d_sub.earlier (d₁.first s.generic)).carrier ⊆ N.carrier := by
      have heq_m := d_sub.extension (d₁.first s.generic)
      have hsub := subset_genericExtension _ (d_sub.quotient (d₁.first s.generic)).one_mem
      exact (congrArg CTM.carrier heq_m).symm ▸ hsub
    have heq_f : prep_project d_sub.left (prep_project d₁.left s.G true) true =
        prep_project d₀.left s.G true := by
      ext p; simp only [prep_project, Set.mem_ofPred_eq]
      exact ⟨fun ⟨hp, _, hpG⟩ ↦ ⟨hp, hpG⟩, fun ⟨hp, hpG⟩ ↦
        ⟨hp, by
          obtain ⟨hpm, hps, hpc, hpc'⟩ := mem_prep.mp hp
          exact mem_prep.mpr ⟨hpm, fun s₀ hs₀ ↦ by
            obtain ⟨hs₀m, hs₀s, hs₀f, hs₀c⟩ := (mem_assignments hδ0).mp (hps hs₀)
            exact (mem_assignments hδs0).mpr ⟨hs₀m, fun z hz ↦ by
              obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hs₀s hz)
              exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hk, he⟩, hs₀f, hs₀c⟩,
            hpc, hpc'⟩, hpG⟩⟩
    have hc : (d_sub.earlier (d₁.first s.generic)).carrier =
        (d₀.earlier s.generic).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (h1' : IsGeneric (prep d₀.left true) H₁) (h2' : IsGeneric (prep d₀.left true) H₂),
          (s.ground.extend (prep d₀.left true) h1').carrier =
          (s.ground.extend (prep d₀.left true) h2').carrier := by rintro _ _ rfl _ _; rfl
      exact aux heq_f (d_sub.first (d₁.first s.generic)) (d₀.first s.generic)
    exact hc.symm.subset.trans h1
  -- Wait: simpler — use `pair_prepared_of_book_in_earlier` with a tiny `N`-internal row!
  have hpool_eq_N : ∀ (i : ZFSet.{u}) (hi₀ : i ∈ s.ground.carrier)
      (hsub : i ⊆ aleph2In s.ground.carrier),
      s.base.pool i ∈
        (Division.cut (hD := aleph2In_mem) hi₀ hsub |>.earlier s.generic).carrier := by
    intro i hi₀ hsub
    let di := Division.cut (hD := aleph2In_mem) hi₀ hsub
    let Ni := di.earlier s.generic
    have hfix_i : CaptureStart.FixedCounts Ni.carrier s.middle.carrier :=
      (di.over s.generic).fixed
    have hhi_N : i ∈ Ni.carrier := (di.earlier_fixed s.generic).sub hi₀
    have hanc_N : anchors (di.first s.generic) ∈ Ni.carrier :=
      (generic_system (di.first s.generic)).mem
    have hE_N : entries Ni.carrier true ∈ Ni.carrier := entries_mem true
    have h_entries : entries Ni.carrier true = entries s.middle.carrier true := by
      change ZFSet.prod (aleph1In Ni.carrier) (aleph1In Ni.carrier) =
        ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier)
      rw [hfix_i.aleph1]
    have h_guide : ∀ p, guide p (letters Ni.carrier true) =
        guide p (letters s.middle.carrier true) := fun p ↦ by
      change guide p (aleph1In Ni.carrier) = guide p (aleph1In s.middle.carrier)
      rw [hfix_i.aleph1]
    have hpool_eq : s.base.pool i = ZFSet.sep
        (fun p ↦ guide p (letters Ni.carrier true) ∈ anchors (di.first s.generic))
        (cntPartialFunsIn Ni.carrier i (entries Ni.carrier true)) := by
      ext p; rw [mem_pool, ZFSet.mem_sep, mem_cntPartialFunsIn hhi_N hE_N]
      constructor
      · intro hv
        have hp_sub : p ⊆ ZFSet.prod i (entries Ni.carrier true) := fun z hz ↦ by
          obtain ⟨k, e, rfl⟩ := hv.fn.1 z hz
          exact ZFSet.pair_mem_prod.mpr ⟨hv.bound (mem_dom.mpr ⟨e, hz⟩),
            h_entries.symm ▸ (ZFSet.pair_mem_prod.mp (hv.sub hz)).2⟩
        have hp_cnt : IsCountableIn s.middle.carrier p := by
          obtain ⟨e, heM, he_inj⟩ := hv.countable
          let g := ZFSet.pairSep (fun z w ↦ ∃ k ∈ dom p, ∃ v ∈ ran p, z = ZFSet.pair k v ∧
            ZFSet.pair k w ∈ e) p ZFSet.omega.{u}
          have _ := hv.mem; have _ := dom_mem hv.mem; have _ := ran_mem hv.mem
          have hgM : g ∈ s.middle.carrier := pairSep_mem (by zfdef) hv.mem omega_mem
          refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, ?_⟩
          · obtain ⟨k, v, rfl⟩ := hv.fn.1 z hz
            have hk : k ∈ dom p := mem_dom.mpr ⟨v, hz⟩
            have hvr : v ∈ ran p := mem_ran.mpr ⟨k, hz⟩
            obtain ⟨w, hw, hu⟩ := he_inj.1.2 k hk
            exact ⟨w, Filling.pair_mem_pairSep.mpr ⟨hz,
              (ZFSet.pair_mem_prod.mp (he_inj.1.1 hw)).2, k, hk, v, hvr, rfl, hw⟩,
              fun w' hw' ↦ by
                obtain ⟨k', _, v', _, heq, hkw⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
                exact hu w' hkw⟩
          · intro z₁ hz₁ z₂ hz₂ w hw h₁ h₂
            obtain ⟨k₁, hk₁, v₁, _, rfl, hkw₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
            obtain ⟨k₂, hk₂, v₂, _, rfl, hkw₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
            have hkeq := he_inj.2 k₁ hk₁ k₂ hk₂ w hw hkw₁ hkw₂
            subst hkeq; rw [hv.fn.2 k₁ v₁ v₂ hz₁ hz₂]
        have hp_N : p ∈ Ni.carrier :=
          hfix_i.old _ (prod_mem hhi_N hE_N) p hv.mem hp_sub hp_cnt
        have hpat := (patterns_left_eq s.generic (hi := hi₀) hsub).mp
          ⟨hv.pattern, by rw [hv.dom_eq]; exact hv.bound⟩
        exact ⟨⟨hp_N, hp_sub, hv.fn, hfix_i.down (dom_mem hp_N) hv.countable⟩,
          h_guide p ▸ hpat⟩
      · rintro ⟨⟨hp_N, hp_sub, hp_fn, _⟩, hpat⟩
        have hpat_M := (patterns_left_eq s.generic (hi := hi₀) hsub).mpr (h_guide p ▸ hpat)
        refine ⟨hfix_i.sub hp_N, fun z hz ↦ ?_, hp_fn, ?_, hpat_M.1⟩
        · obtain ⟨k, e, rfl⟩ := hp_fn.1 z hz
          obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hp_sub hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hsub hk, h_entries ▸ he⟩
        · intro k hk; obtain ⟨e, he⟩ := mem_dom.mp hk
          exact (ZFSet.pair_mem_prod.mp (hp_sub he)).1
    rw [hpool_eq]
    have hI := letters_mem (V := Ni.carrier) (wide := true)
    exact sep_mem_of_definable (by zfdef [guideOn_def hI, guideOn_internal hI])
      (cntPartialFunsIn_mem hhi_N hE_N)
  -- `d₀.earlier ⊆ d₁.earlier` since `δ ⊆ insert δ δ`.
  have hpool_δ_in_N : s.base.pool δ ∈ N.carrier := by
    have hanc_N : anchors (d₁.first s.generic) ∈ N.carrier :=
      (generic_system (d₁.first s.generic)).mem
    have hE_N : entries N.carrier true ∈ N.carrier := entries_mem true
    have h_entries : entries N.carrier true = entries s.middle.carrier true := by
      change ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) =
        ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier)
      rw [hfix.aleph1]
    have h_guide : ∀ p, guide p (letters N.carrier true) =
        guide p (letters s.middle.carrier true) := fun p ↦ by
      change guide p (aleph1In N.carrier) = guide p (aleph1In s.middle.carrier)
      rw [hfix.aleph1]
    have hpool_eq : s.base.pool δ = ZFSet.sep
        (fun p ↦ p ⊆ ZFSet.prod δ (entries N.carrier true) ∧
          guide p (letters N.carrier true) ∈ anchors (d₁.first s.generic))
        (cntPartialFunsIn N.carrier (insert δ δ) (entries N.carrier true)) := by
      have hp1 := hpool_eq_N (insert δ δ) hδs0 hsub_s
      ext p; rw [mem_pool, ZFSet.mem_sep, mem_cntPartialFunsIn hδsN hE_N]
      constructor
      · intro hv
        have hp_sub : p ⊆ ZFSet.prod δ (entries N.carrier true) := fun z hz ↦ by
          obtain ⟨k, e, rfl⟩ := hv.fn.1 z hz
          exact ZFSet.pair_mem_prod.mpr ⟨hv.bound (mem_dom.mpr ⟨e, hz⟩),
            h_entries.symm ▸ (ZFSet.pair_mem_prod.mp (hv.sub hz)).2⟩
        have hp_sub1 : p ⊆ ZFSet.prod (insert δ δ) (entries N.carrier true) := fun z hz ↦ by
          obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hp_sub hz)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hk, he⟩
        have hp_cnt : IsCountableIn s.middle.carrier p := by
          obtain ⟨e, heM, he_inj⟩ := hv.countable
          let g := ZFSet.pairSep (fun z w ↦ ∃ k ∈ dom p, ∃ v ∈ ran p, z = ZFSet.pair k v ∧
            ZFSet.pair k w ∈ e) p ZFSet.omega.{u}
          have _ := hv.mem; have _ := dom_mem hv.mem; have _ := ran_mem hv.mem
          have hgM : g ∈ s.middle.carrier := pairSep_mem (by zfdef) hv.mem omega_mem
          refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, ?_⟩
          · obtain ⟨k, v, rfl⟩ := hv.fn.1 z hz
            have hk : k ∈ dom p := mem_dom.mpr ⟨v, hz⟩
            have hvr : v ∈ ran p := mem_ran.mpr ⟨k, hz⟩
            obtain ⟨w, hw, hu⟩ := he_inj.1.2 k hk
            exact ⟨w, Filling.pair_mem_pairSep.mpr ⟨hz,
              (ZFSet.pair_mem_prod.mp (he_inj.1.1 hw)).2, k, hk, v, hvr, rfl, hw⟩,
              fun w' hw' ↦ by
                obtain ⟨k', _, v', _, heq, hkw⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
                exact hu w' hkw⟩
          · intro z₁ hz₁ z₂ hz₂ w hw h₁ h₂
            obtain ⟨k₁, hk₁, v₁, _, rfl, hkw₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
            obtain ⟨k₂, hk₂, v₂, _, rfl, hkw₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
            have hkeq := he_inj.2 k₁ hk₁ k₂ hk₂ w hw hkw₁ hkw₂
            subst hkeq; rw [hv.fn.2 k₁ v₁ v₂ hz₁ hz₂]
        have hp_N : p ∈ N.carrier :=
          hfix.old _ (prod_mem hδN hE_N) p hv.mem hp_sub hp_cnt
        have hpat := (patterns_left_eq s.generic (hi := hδs0) hsub_s).mp
          ⟨hv.pattern, by
            rw [hv.dom_eq]; exact fun k hk ↦ ZFSet.mem_insert_of_mem _ (hv.bound hk)⟩
        exact ⟨⟨hp_N, hp_sub1, hv.fn, hfix.down (dom_mem hp_N) hv.countable⟩,
          hp_sub, h_guide p ▸ hpat⟩
      · rintro ⟨⟨hp_N, _, hp_fn, _⟩, hp_sub, hpat⟩
        have hpat_M := (patterns_left_eq s.generic (hi := hδs0) hsub_s).mpr (h_guide p ▸ hpat)
        refine ⟨hfix.sub hp_N, fun z hz ↦ ?_, hp_fn, ?_, hpat_M.1⟩
        · obtain ⟨k, e, rfl⟩ := hp_fn.1 z hz
          obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hp_sub hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hsub_δ hk, h_entries ▸ he⟩
        · intro k hk; obtain ⟨e, he⟩ := mem_dom.mp hk
          exact (ZFSet.pair_mem_prod.mp (hp_sub he)).1
    rw [hpool_eq]
    have hI := letters_mem (V := N.carrier) (wide := true)
    have h1 := guideOn_def (V := N.carrier) hI
    have h2 := guideOn_internal (V := N.carrier) hI
    have hdef : Definable1 N.carrier (fun p ↦ p ⊆ ZFSet.prod δ (entries N.carrier true) ∧
        guide p (letters N.carrier true) ∈ anchors (d₁.first s.generic)) := by
      have hprod_m : ZFSet.prod δ (entries N.carrier true) ∈ N.carrier := prod_mem hδN hE_N
      have _ := hprod_m; have _ := hanc_N
      zfdef [h1, h2]
    exact sep_mem_of_definable (M := N.carrier) hdef (cntPartialFunsIn_mem hδsN hE_N)
  -- `restrict (S.books n) δ ∈ N`: since `S.books n ↾ δ ∈ d₀.earlier`, it lies in `N` too!
  have hbook_δ_N : restrict (S.books n) δ ∈ N.carrier := hsub_01 hbook_δ
  let row_N : ZFSet.{u} :=
    ZFSet.prod (ZFSet.prod (extraZeroLift s c n).P (s.base.pool δ))
      (ZFSet.prod (entries N.carrier true) (entries N.carrier true))
  have hrow_N_mem : row_N ∈ N.carrier :=
    prod_mem (prod_mem (hM₀N (extraZero c n).P_mem) hpool_δ_in_N)
      (prod_mem (entries_mem true) (entries_mem true))
  let f_N := insert (ZFSet.pair δ row_N) (restrict (S.books n) δ)
  have hf_N_mem : f_N ∈ N.carrier :=
    insert_mem (pair_mem hδN hrow_N_mem) hbook_δ_N
  have h_entries : entries N.carrier true = entries s.middle.carrier true := by
    change ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) =
      ZFSet.prod (aleph1In s.middle.carrier) (aleph1In s.middle.carrier)
    rw [hfix.aleph1]
  have hres_fN : restrict f_N (insert δ δ) = f_N := by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzr
    · exact pair_mem_restrict.mpr ⟨hz, ZFSet.mem_insert _ _⟩
    · obtain ⟨_, l, hl, v, rfl⟩ := mem_restrict.mp hzr
      exact pair_mem_restrict.mpr ⟨hz, ZFSet.mem_insert_of_mem _ hl⟩
  -- Build `PairIter` for `f_N` over `s.middle` whose poset equals `(fillerIter S hδ n).poset`.
  have hfN_fn : IsFunction f_N := by
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨δ, row_N, h⟩)
        (fun h ↦ (S.iters n).fn.1 z (mem_restrict.mp h).1), fun l y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h1).1 ▸ (pair_mem_restrict.mp h2).2)).elim
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h2).1 ▸ (pair_mem_restrict.mp h1).2)).elim
    · exact (S.iters n).fn.2 l y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1
  have hfN_app_δ : apply f_N δ = row_N := apply_eq_of_mem hfN_fn (ZFSet.mem_insert _ _)
  have hfN_app_lt : ∀ l ∈ δ, apply f_N l = apply (fillerBooks S n) l := fun l hl ↦ by
    rw [apply_fillerBooks_lt S hδ n hl]
    have h1 := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    exact apply_eq_of_mem hfN_fn (ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨h1, hl⟩))
  have hfN_pt_δ : ∀ {a u e e'}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
      e ∈ entries s.middle.carrier true → e' ∈ entries s.middle.carrier true →
      PairTest f_N δ a u e e' := fun ha hu he he' ↦ by
    rw [PairTest, hfN_app_δ]
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr
        ⟨h_entries.symm ▸ he, h_entries.symm ▸ he'⟩⟩
  let I_fN : PairIter s.base (extraZeroLift s c n) f_N (insert δ δ) :=
    { mem := (fillerIter S hδ n).mem
      ord := (fillerIter S hδ n).ord
      sub := hsub_s
      book := hfix.sub hf_N_mem
      fn := hfN_fn
      domain := fun l hl ↦ by
        rcases ZFSet.mem_insert_iff.mp hl with rfl | hlδ
        · exact mem_dom.mpr ⟨row_N, ZFSet.mem_insert _ _⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp ((S.iters n).domain hlδ)
          exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hy, hlδ⟩)⟩
      laws := fun l hl ↦ by
        rcases ZFSet.mem_insert_iff.mp hl with rfl | hlδ
        · refine ⟨fun _ _ _ ha hu he ↦ hfN_pt_δ ha (mem_pool.mpr hu) he he,
            fun _ _ _ _ _ ha hu he _ he'' _ _ ↦ hfN_pt_δ ha (mem_pool.mpr hu) he he'',
            fun _ _ _ _ _ _ hab hu _ _ he he' _ ↦ hfN_pt_δ hab.mem_left (mem_pool.mpr hu) he he',
            fun m ξ η hm hξ hη ↦ by
              have h0 : (∅ : ZFSet.{u}) ∈ aleph1In s.middle.carrier :=
                omega_subset_aleph1In ZFSet.omega_zero
              have hidx : m ∈ letters s.middle.carrier true := hm
              exact ⟨∅, h0, fun a ha u hu ↦
                ⟨hfN_pt_δ ha hu (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
                    (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩),
                 hfN_pt_δ ha hu (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
                    (ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩)⟩⟩⟩
        · have h0 := (S.iters n).laws l hlδ
          have heq_l : ∀ a u e e', PairTest f_N l a u e e' ↔
              PairTest (S.books n) l a u e e' := fun a u e e' ↦ by
            rw [PairTest, PairTest, hfN_app_lt l hlδ, apply_fillerBooks_lt S hδ n hlδ]
          exact ⟨fun _ _ _ ha hu he ↦ (heq_l _ _ _ _).mpr (h0.refl ha hu he),
            fun _ _ _ _ _ ha hu he he' he'' h1 h2 ↦
              (heq_l _ _ _ _).mpr (h0.trans ha hu he he' he''
                ((heq_l _ _ _ _).mp h1) ((heq_l _ _ _ _).mp h2)),
            fun _ _ _ _ _ _ hab hu hv huv he he' h1 ↦
              (heq_l _ _ _ _).mpr (h0.mono hab hu hv
                ((pairExtends_congr_lt (fun j hj ↦
                  (hfN_app_lt j ((S.iters n).ord.isTransitive l hlδ hj)).trans
                    (apply_fillerBooks_lt S hδ n ((S.iters n).ord.isTransitive l hlδ hj)))
                  hv).mp huv) he he' ((heq_l _ _ _ _).mp h1)),
            fun _ _ _ hm hξ hη ↦ let ⟨ζ, hζ, hm'⟩ := h0.meet hm hξ hη
              ⟨ζ, hζ, fun a ha u hu ↦
                ⟨(heq_l _ _ _ _).mpr (hm' a ha u hu).1,
                 (heq_l _ _ _ _).mpr (hm' a ha u hu).2⟩⟩⟩ }
  have hpos_eq : (fillerIter S hδ n).poset = I_fN.poset := by
    refine forcingPoset_ext_ies rfl ?_ rfl
    refine ZFSet.ext fun z ↦ ?_
    change z ∈ (fillerIter S hδ n).rel ↔ z ∈ I_fN.rel
    unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
    refine exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun u ↦ and_congr_right fun hu ↦
      exists_congr fun b ↦ and_congr_right fun hb ↦
      exists_congr fun v ↦ and_congr_right fun hv ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    refine and_congr_right fun hdom ↦ forall₂_congr fun l hl ↦ ?_
    rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hv).bound hl) with rfl | hlδ
    · exact iff_of_true
        (pairTest_fillerBooks_self S hδ ha (mem_pool.mpr ((mem_pool.mp hu).cut
          (TransitiveModel.trans s.base.sys.coords hδ)))
          ((mem_pool.mp hu).entry (hdom hl)) ((mem_pool.mp hv).entry hl))
        (hfN_pt_δ ha (mem_pool.mpr ((mem_pool.mp hu).cut
          (TransitiveModel.trans s.base.sys.coords hδ)))
          ((mem_pool.mp hu).entry (hdom hl)) ((mem_pool.mp hv).entry hl))
    · rw [PairTest, PairTest, hfN_app_lt l hlδ]
  have hprep_fN := pair_prepared_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
    (hi := hδs0) hsub_s I_fN (hres_fN.symm ▸ hf_N_mem)
  obtain ⟨N', hcl, P', hlift, htail⟩ := hprep_fN
  exact ⟨N', hcl, P', hpos_eq.trans hlift, htail⟩

/-- `PairMixing` is preserved unconditionally by `fillerIter`. -/
theorem filler_mixing (S : RemapStageData s c P_tag δ) (hδ : δ ∈ s.base.κ) (n : ℕ) :
    PairMixing (fillerIter S hδ n) := by
  intro j hj idx hidx A hA hnum huniq
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
  · refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun a ha u hu e he _ ↦ ?_⟩
    have h0e : ZFSet.pair idx ∅ ∈ entries s.middle.carrier true :=
      ZFSet.pair_mem_prod.mpr ⟨hidx, omega_subset_aleph1In ZFSet.omega_zero⟩
    exact ⟨pairTest_fillerBooks_self S hδ ha hu h0e he,
      pairTest_fillerBooks_self S hδ ha hu he h0e⟩
  · have hpeq := pair_stage_poset_eq_of_res (fillerIter S hδ n) ((S.iters n).stage j hjδ)
      (ZFSet.mem_insert_of_mem _ hjδ) (by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hz, l, hl, v, he⟩ ↦ ?_, fun ⟨hz, l, hl, v, he⟩ ↦ ?_⟩
        · have hlδ : l ∈ δ := (S.iters n).ord.isTransitive j hjδ hl
          have h1 : z ∈ restrict (fillerBooks S n) δ :=
            (mem_restrict.mpr ⟨hz, l, hlδ, v, he⟩)
          rw [restrict_fillerBooks S hδ n] at h1
          exact ⟨(mem_restrict.mp h1).1, l, hl, v, he⟩
        · have hlδ : l ∈ δ := (S.iters n).ord.isTransitive j hjδ hl
          have h1 : z ∈ restrict (S.books n) δ :=
            (mem_restrict.mpr ⟨hz, l, hlδ, v, he⟩)
          rw [← restrict_fillerBooks S hδ n] at h1
          exact ⟨(mem_restrict.mp h1).1, l, hl, v, he⟩)
    obtain ⟨ξ, hξ, h⟩ := S.mix n j hjδ idx hidx A hA hnum fun a ha u hu b hb v hv hcomp ↦
      huniq a ha u hu b hb v hv (by rwa [hpeq])
    exact ⟨ξ, hξ, fun a ha u hu e he hAU ↦ by
      rw [PairTest, PairTest, apply_fillerBooks_lt S hδ n hjδ]
      exact h a ha u hu e he hAU⟩

set_option linter.longDeclaration false in
/-- Complete filler successor transition `RemapStageData s c P_tag δ →
RemapStageData s c P_tag (insert δ δ)` using `uniformFillerRow s c δ`. -/
def push_filler_remap (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier) :
    RemapStageData s c P_tag (insert δ δ) :=
  S.push_row_remap hδ hδ0 hkind_fn .tree (fillerBooks S) (fillerIter S hδ)
    (restrict_fillerBooks S hδ) hbook_δ (filler_ccc S hδ)
    (fun n idx hidx A _ hnum _ ↦ by
      refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun a ha u hu e he _ ↦ ?_⟩
      have h0e : ZFSet.pair idx ∅ ∈ entries s.middle.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hidx, omega_subset_aleph1In ZFSet.omega_zero⟩
      exact ⟨pairTest_fillerBooks_self S hδ ha hu h0e he,
        pairTest_fillerBooks_self S hδ ha hu he h0e⟩)
    (fun n a ha u hu e e' hpt ↦ by
      rw [PairTest, apply_fillerBooks_self S hδ n] at hpt
      exact ⟨(ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hpt).2).1,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hpt).2).2⟩)
    (fun n k a ha u hu e he e' he' _ ↦
      pairTest_fillerBooks_self S hδ
        (apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha)
        (mem_pool.mpr (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu)
          (S.iters n).mem))
        (remapEntryAt_mem P_tag (fillerKinds S) (n + 1) _ he)
        (remapEntryAt_mem P_tag (fillerKinds S) (n + 1) _ he'))
    (fun n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ _ hle1 hle2 _ _ ↦ by
      have hcomp_base : (S.iters n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) := by
        by_contra hnc
        have hc := S.incompat_pres n k (ZFSet.pair a u) (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)
          (ZFSet.pair b v) (ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩) hnc
        rw [apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ ha hu,
            apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ hb hv] at hc
        exact hc ⟨ZFSet.pair c₁ w₁, ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩, hle1, hle2⟩
      obtain ⟨z₀, hz₀, hza, hzb⟩ := hcomp_base
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
      exact ⟨c₀, hc₀, w₀, hw₀, e₁, he₁, hza, hzb,
        pairTest_fillerBooks_self S hδ hc₀ hw₀ he₁ he₁,
        pairTest_fillerBooks_self S hδ hc₀ hw₀ he₁ he₂⟩)
    (fun n k 𝒜 h𝒜m h𝒜a h𝒜d y hy ↦ by
      have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
      have hvδ : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut hδM)
      obtain ⟨x, hx, hred⟩ := S.reduction_pres n k (ZFSet.pair b (restrict v δ))
        (ZFSet.pair_mem_prod.mpr ⟨hb, hvδ⟩)
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨hx', hru⟩ := mem_filler_of_mem_base S hδ n ha hu
      obtain ⟨d, hd𝒜, hdx⟩ := h𝒜d (ZFSet.pair a u) hx'
      obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp (h𝒜a.1 hd𝒜)
      obtain ⟨z, hz, hzx, hzd⟩ := hdx
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz
      have hw₀δ : restrict w₀ δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)
      have hle_base : (S.iters n).poset.Le (ZFSet.pair c₀ (restrict w₀ δ)) (ZFSet.pair a u) := by
        have h := ((filler_le_iff_res S hδ n hc₀ hw₀ ha
          (mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mp hzx).1
        rwa [hru] at h
      have hcomp_nk := hred (ZFSet.pair c₀ (restrict w₀ δ))
        (ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₀δ⟩) hle_base
      have hk'm := RemapStageData.insert_kind_mem S.kinds_mem hδM .tree
      have hrem_d : apply (remapGraph P_tag (fillerKinds S) (n + 1)
          (fillerIter S hδ n) (fillerIter S hδ (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)).fn) (ZFSet.pair a' u') =
        ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a')
          (remapCondAt P_tag (fillerKinds S) (n + 1) u') :=
        apply_remapGraph P_tag hk'm (n + 1) _ _ _ ha' hu'
      have hrem_z : apply (remapGraph P_tag S.kinds (n + 1)
          (S.iters n) (S.iters (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)).fn) (ZFSet.pair c₀ (restrict w₀ δ)) =
        ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn c₀)
          (remapCondAt P_tag S.kinds (n + 1) (restrict w₀ δ)) :=
        apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ hc₀ hw₀δ
      have hrem_le : (S.iters (n + (k + 1))).poset.Le
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn c₀)
            (remapCondAt P_tag S.kinds (n + 1) (restrict w₀ δ)))
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a')
            (restrict (remapCondAt P_tag (fillerKinds S) (n + 1) u') δ)) := by
        rw [restrict_remapCondAt P_tag (fillerKinds S) (n + 1) (mem_pool.mp hu').fn,
            fillerKinds,
            RemapStageData.remapCondAt_insert_lt P_tag hkind_fn ((mem_pool.mp hu').cut hδM) .tree
              (n + 1)]
        have h := (S.emb n (k + 1)).mono _ (ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₀δ⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut hδM)⟩)
          ((filler_le_iff_res S hδ n hc₀ hw₀ ha' hu').mp hzd).1
        rw [S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₀δ⟩),
            S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr
              ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut hδM)⟩),
            apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ hc₀ hw₀δ,
            apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ ha'
              (mem_pool.mpr ((mem_pool.mp hu').cut hδM))] at h
        exact h
      rw [hrem_z] at hcomp_nk
      obtain ⟨q, hq, hqz, hqy⟩ := hcomp_nk
      refine ⟨ZFSet.pair a' u', hd𝒜, ?_⟩
      change (fillerIter S hδ (n + (k + 1))).poset.Compat
        (apply (remapGraph P_tag (fillerKinds S) (n + 1)
          (fillerIter S hδ n) (fillerIter S hδ (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)).fn) (ZFSet.pair a' u')) (ZFSet.pair b v)
      rw [hrem_d]
      exact (filler_compat_iff_res S hδ (n + (k + 1))
        (apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha')
        (mem_pool.mpr (valid_remapCondAt P_tag hk'm (n + 1) (mem_pool.mp hu')
          (fillerIter S hδ n).mem)) hb hv).mpr ⟨q, hq, hqz.trans hrem_le, hqy⟩)
    (fun n m J hmj ↦ by
      have hres := restrict_fillerBooks S hδ
      have hSafeK : (fillerIter S hδ n).Safe :=
        ⟨filler_prepared S hδ hδ0 n (hbook_δ n), filler_ccc S hδ n⟩
      have hpeq_K : (S.iters n).poset =
          ((fillerIter S hδ n).stage δ (ZFSet.mem_insert _ _)).poset :=
        (pair_stage_poset_eq (S.iters n) (fillerIter S hδ n) (hres n)).symm
      have haug_K : (S.iters n).augmented =
          ((fillerIter S hδ n).stage δ (ZFSet.mem_insert _ _)).augmented := by
        change prodPoset (S.iters n).poset _ = prodPoset _ _
        rw [hpeq_K]
      have hsub : ∀ l ∈ m, apply (fillerBooks S n) l = apply (S.books n) l :=
        fun l hl ↦ apply_fillerBooks_lt S hδ n (hmj hl)
      let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m :=
        ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
          fun l hl ↦ (S.iters n).domain (hmj hl),
          fun l hl ↦ (S.iters n).laws l (hmj hl)⟩
      have hpeq_I : J₀.poset = J.poset := forcingPoset_ext_ies rfl
        (ZFSet.ext fun z ↦ by
          change z ∈ J₀.rel ↔ z ∈ J.rel
          unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
          refine exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              pairExtends_congr_lt
                (fun l hl ↦ (hsub l hl).symm) (mem_pool.mp hv)) rfl
      have h0 : PairIter.Answers J₀ (S.iters n) := hanswers_top n m J₀ hmj
      have h0' : PairIter.Answers J ((fillerIter S hδ n).stage δ (ZFSet.mem_insert _ _)) := by
        intro pat hpat G hG T E t hTm ht hE
        have hG₀ : IsGeneric J₀.poset G := hpeq_I.symm ▸ hG
        have hE₀ : CaptureEvents.Code (S.iters n).augmented T E := haug_K ▸ hE
        rcases h0 hpat hG₀ hTm ht hE₀ with ⟨a, ha, u, hu, hresG, hmt, hsup⟩ |
            ⟨a, ha, u, hu, hresG, hmt, hsup⟩
        · left
          refine ⟨a, ha, u, hu, hresG, hmt, ?_⟩
          obtain ⟨w, hw, hwp, hwf⟩ := hsup
          exact ⟨w, hw, hwp, by rwa [← haug_K]⟩
        · right
          refine ⟨a, ha, u, hu, hresG, hmt, ?_⟩
          obtain ⟨w, hw, hwp, hwf⟩ := hsup
          exact ⟨w, hw, hwp, by rwa [← haug_K]⟩
      exact h0')

/-- `push_filler_remap` keeps `books = fillerBooks S`. -/
@[simp]
theorem push_filler_remap_books (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier) :
    (push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ).books = fillerBooks S := rfl

/-- `push_filler_remap` keeps `kinds = fillerKinds S`. -/
@[simp]
theorem push_filler_remap_kinds (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier) :
    (push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ).kinds = fillerKinds S := rfl

/-! ### 3. Generic-extension equality and `TowerRO` transport -/

/-- Exact generic-filter correspondence across a filler step:
for every `G'` generic on `(S'.iters n).poset`, its restriction
`G := { p ∈ (S.iters n).poset.P | p ∈ G' }` is generic on `(S.iters n).poset`,
`G'` is definable from `G` via `restrict · δ`, and therefore
`s.middle[G'] = s.middle[G]`! -/
theorem filler_generic_eq (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (n : ℕ) {G' : Set ZFSet.{u}}
    (hG' : IsGeneric (push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ |>.iters n).poset
      G') :
    let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
    let G := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }
    ∃ hG : IsGeneric (S.iters n).poset G,
      (∀ p, p ∈ G' ↔ ∃ a u, p = ZFSet.pair a u ∧
        p ∈ (S'.iters n).poset.P ∧ ZFSet.pair a (restrict u δ) ∈ G) ∧
      (s.middle.extend (S'.iters n).poset hG').carrier =
        (s.middle.extend (S.iters n).poset hG).carrier := by
  intro S' G
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hres := restrict_fillerBooks S hδ n
  obtain ⟨hG, hsub⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) hres hG'
  have hiff : ∀ p, p ∈ G' ↔ ∃ a u, p = ZFSet.pair a u ∧
      p ∈ (S'.iters n).poset.P ∧ ZFSet.pair a (restrict u δ) ∈ G := by
    intro p; constructor
    · intro hpG
      have hpP := hG'.subset hpG
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
      have hru : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut hδM)
      have hresP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, hru⟩
      have hle_res : (S'.iters n).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) :=
        (filler_le_iff_res S hδ n ha hu ha
          (mem_pool.mpr ((mem_pool.mp hru).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mpr
          ⟨by rw [(mem_pool.mp hru).cut_eq (fun _ z ↦ z)]
              exact (S.iters n).poset.le_refl _ hresP,
           fun hδr ↦ (ZFSet.mem_irrefl δ ((mem_pool.mp hru).bound hδr)).elim⟩
      exact ⟨a, u, rfl, hpP, hresP, hG'.upward hpG
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hru).mono
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩) hle_res⟩
    · rintro ⟨a, u, rfl, hpP, hresP, hresG⟩
      obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
      let D := ZFSet.sep (fun q ↦ (S'.iters n).poset.Le q (ZFSet.pair a u) ∨
        ¬ (S'.iters n).poset.Compat q (ZFSet.pair a u)) (S'.iters n).poset.P
      have hDm : D ∈ s.middle.carrier := by
        have _ : ZFSet.pair a u ∈ s.middle.carrier :=
          TransitiveModel.trans (S'.iters n).poset.P_mem hpP
        exact sep_mem_of_definable
          (by zfdef [CapturePatterns.le_def (S'.iters n).poset,
            compat_def (S'.iters n).poset]) (S'.iters n).poset.P_mem
      have hDd : (S'.iters n).poset.IsDense D := fun q hq ↦ by
        by_cases hc : (S'.iters n).poset.Compat q (ZFSet.pair a u)
        · obtain ⟨w, hw, hwq, hwp⟩ := hc
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwq⟩
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, (S'.iters n).poset.le_refl q hq⟩
      obtain ⟨q, hqG, hqD⟩ := hG'.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hqD).2 with hqp | hnc
      · exact hG'.upward hqG hpP hqp
      · exfalso
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hqG)
        obtain ⟨z, hzG, hzq, hzr⟩ := hG'.directed hqG hresG
        have hcomp_b : (S.iters n).poset.Compat
            (ZFSet.pair b (restrict v δ)) (ZFSet.pair a (restrict u δ)) :=
          (filler_compat_iff_res S hδ n hb hv ha
            (mem_pool.mpr (((mem_pool.mp hu).cut hδM).mono
              fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mp
            ⟨z, hG'.subset hzG, hzq, hzr⟩ |> fun h ↦ by
              rwa [((mem_pool.mp hu).cut hδM).cut_eq (fun _ z ↦ z)] at h
        exact hnc ((filler_compat_iff_res S hδ n hb hv ha hu).mpr hcomp_b)
  refine ⟨hG, hiff, Set.Subset.antisymm ?_ hsub⟩
  intro x hx
  let W := (s.middle.extend (S.iters n).poset hG).carrier
  have hsubW : s.middle.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hG_W : genericSet (S.iters n).poset G ∈ W :=
    genericSet_mem_genericExtension (S.iters n).poset hG.toIsFilter
  have hG'_in_W : genericSet (S'.iters n).poset G' ∈ W := by
    have hEq : genericSet (S'.iters n).poset G' = ZFSet.sep (fun p ↦
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
          p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ genericSet (S.iters n).poset G)
        (S'.iters n).poset.P := by
      ext p; rw [mem_genericSet hG'.subset, ZFSet.mem_sep, hiff p]
      constructor
      · rintro ⟨a, u, rfl, hpP, hresG⟩
        obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
        exact ⟨hpP, a, ha, u, hu, rfl, (mem_genericSet hG.subset).mpr hresG⟩
      · rintro ⟨hpP, a, _, u, _, rfl, hresG⟩
        exact ⟨a, u, rfl, hpP, (mem_genericSet hG.subset).mp hresG⟩
    rw [hEq]
    have _ := hsubW (extraZeroLift s c n).P_mem
    have _ := hsubW (s.base.pool_mem (insert_mem hδM hδM))
    have _ := hsubW hδM
    have hres_d : Definable2 W fun r u ↦ r = restrict u δ := by
      have hd : Definable2 W fun r u ↦
          ∀ z ∈ W, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W, z = ZFSet.pair l y := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hrm := restrict_mem (hρ 1) (hsubW hδM)
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ W
          · exact (hall z hz).trans (by
              rw [mem_restrict]
              exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
                  fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                    (mem_ran.mpr ⟨l, he ▸ hu⟩), he⟩⟩)
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
        · intro he z _; rw [he, mem_restrict]
          exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
              (mem_ran.mpr ⟨l, he' ▸ hu⟩), he'⟩, And.right⟩
    have hres_int : ∀ x ∈ W, restrict x δ ∈ W := fun _ hx ↦ restrict_mem hx (hsubW hδM)
    exact sep_mem_of_definable (by zfdef [hres_d, hres_int]) (hsubW (S'.iters n).poset.P_mem)
  exact genericExtension_subset_of_mem (S'.iters n).poset hG'.subset hsubW hG'_in_W hx

/-- `HasPosExt` preservation across `push_filler_remap` (zero extra hypotheses!). -/
theorem hasPosExt_filler_step (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hpe : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X) :
    let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
    ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      HasPosExt (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X := by
  intro S' G₀' hG₀'
  obtain ⟨hG₀, -, hCE⟩ := filler_generic_eq S hδ hδ0 hkind_fn hanswers_top hbook_δ 0 hG₀'
  exact cast_hasPosExt_ies hCE.symm (hpe _ hG₀)

/-- `Sections` preservation across `push_filler_remap` (zero extra hypotheses!). -/
theorem sections_filler_step (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hsec : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X) :
    let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
    ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X := by
  intro S' G₀' hG₀'
  obtain ⟨hG₀, -, hCE⟩ := filler_generic_eq S hδ hδ0 hkind_fn hanswers_top hbook_δ 0 hG₀'
  exact cast_sections_ies hCE.symm (hsec _ hG₀)

/-- `LocalizesIn` preservation across `push_filler_remap` (zero extra hypotheses!). -/
theorem localizes_filler_step (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hloc : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier) :
    let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
    ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S'.iters 0).poset hG₀').carrier := by
  intro S' G₀' hG₀'
  obtain ⟨hG₀, -, hCE⟩ := filler_generic_eq S hδ hδ0 hkind_fn hanswers_top hbook_δ 0 hG₀'
  exact cast_localizesIn_ies hCE.symm (hloc _ hG₀)

set_option linter.longDeclaration false in
/-- `TowerRO` transport across `push_filler_remap` via `roIso_of_dense_roMap`,
`roIso_hforget_comm`, and `ForcingOrderIso.readTableTower_of_iso`
(zero double-`roPoset` wrap!). -/
@[nolint defsWithUnderscore]
def towerRO_filler_step (S : RemapStageData s c P_tag δ)
    (R : TowerRO S)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier) :
    TowerRO (push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ) := by
  let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hk'm : fillerKinds S ∈ s.middle.carrier :=
    RemapStageData.insert_kind_mem S.kinds_mem hδM .tree
  let f (n : ℕ) : ZFSet.{u} :=
    ZFSet.pairSep (fun p B ↦ ∃ a ∈ (extraZeroLift s c n).P,
      ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
        ∃ q ∈ (S.iters n).poset.P, q = ZFSet.pair a (restrict u δ) ∧
          ∀ x ∈ s.middle.carrier, x ∈ B ↔ x ∈ (S.iters n).poset.P ∧
            ∀ x' ∈ (S.iters n).poset.P, (S.iters n).poset.Le x' x →
              (S.iters n).poset.Compat x' q)
      (S'.iters n).poset.P (roPoset (S.iters n).poset).P
  have hf_m : ∀ n, f n ∈ s.middle.carrier := fun n ↦ by
    have _ := (extraZeroLift s c n).P_mem
    have _ := s.base.pool_mem (insert_mem hδM hδM)
    have _ := hδM
    have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
    have hres_d : Definable2 s.middle.carrier fun r u ↦ r = restrict u δ := by
      have hd : Definable2 s.middle.carrier fun r u ↦
          ∀ z ∈ s.middle.carrier, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ s.middle.carrier,
            z = ZFSet.pair l y := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hrm := restrict_mem (hρ 1) hδM
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ s.middle.carrier
          · exact (hall z hz).trans (by
              rw [mem_restrict]
              exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
                  fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                    (mem_ran.mpr ⟨l, he ▸ hu⟩), he⟩⟩)
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
        · intro he z _; rw [he, mem_restrict]
          exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
              (mem_ran.mpr ⟨l, he' ▸ hu⟩), he'⟩, And.right⟩
    have hres_int : ∀ x ∈ s.middle.carrier, restrict x δ ∈ s.middle.carrier :=
      fun _ hx ↦ restrict_mem hx hδM
    exact pairSep_mem
      (by zfdef [hres_d, hres_int, CapturePatterns.le_def (S.iters n).poset,
        compat_def (S.iters n).poset])
      (S'.iters n).poset.P_mem (roPoset (S.iters n).poset).P_mem
  have hro_iff : ∀ n {q B}, q ∈ (S.iters n).poset.P → B ∈ s.middle.carrier →
      ((∀ x ∈ s.middle.carrier, x ∈ B ↔ x ∈ (S.iters n).poset.P ∧
          ∀ x' ∈ (S.iters n).poset.P, (S.iters n).poset.Le x' x →
            (S.iters n).poset.Compat x' q) ↔
        B = roElem (S.iters n).poset q) := fun n {q B} hq hBm ↦ by
    have hrm := TransitiveModel.trans (M := s.middle.carrier) (roPoset (S.iters n).poset).P_mem
      (roElem_mem_ro (S.iters n).poset hq)
    constructor
    · intro hall; refine ZFSet.ext fun x ↦ ?_
      by_cases hx : x ∈ s.middle.carrier
      · exact (hall x hx).trans (mem_roElem (P := (S.iters n).poset)).symm
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (M := s.middle.carrier) hBm h)).elim,
          fun h ↦ (hx (TransitiveModel.trans (M := s.middle.carrier) hrm h)).elim⟩
    · intro he x _; rw [he]; exact mem_roElem (P := (S.iters n).poset)
  have hf_f : ∀ n, ZFSet.IsFunc (S'.iters n).poset.P (roPoset (S.iters n).poset).P (f n) :=
    fun n ↦ ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have hqP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
      have hB := roElem_mem_ro (S.iters n).poset hqP
      exact ⟨roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)),
        Filling.pair_mem_pairSep.mpr ⟨hp, hB, a, ha, u, hu, rfl,
          ZFSet.pair a (restrict u δ), hqP, rfl,
          (hro_iff n hqP (TransitiveModel.trans (M := s.middle.carrier)
            (roPoset (S.iters n).poset).P_mem hB)).mpr rfl⟩,
        fun B hB' ↦ by
          obtain ⟨hp', hBR, a', _, u', _, he, q', hq'P, hqe, hBiff⟩ :=
            Filling.pair_mem_pairSep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [hqe] at hBiff
          exact (hro_iff n hqP (TransitiveModel.trans (M := s.middle.carrier)
            (roPoset (S.iters n).poset).P_mem hBR)).mp hBiff⟩⟩
  have hfa : ∀ n (a u : ZFSet.{u}), a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool (insert δ δ) →
      apply (f n) (ZFSet.pair a u) = roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)) :=
    fun n a u ha hu ↦ by
      have hqP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
      have hB := roElem_mem_ro (S.iters n).poset hqP
      exact apply_eq_of_mem (isFunction_of_isFunc (hf_f n))
        (Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, hB,
           a, ha, u, hu, rfl, ZFSet.pair a (restrict u δ), hqP, rfl,
           (hro_iff n hqP (TransitiveModel.trans (M := s.middle.carrier)
             (roPoset (S.iters n).poset).P_mem hB)).mpr rfl⟩)
  have hmono : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (S'.iters n).poset.Le p p' →
        (roPoset (S.iters n).poset).Le (apply (f n) p) (apply (f n) p') := by
    intro n p hp p' hp' hle
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp'
    rw [hfa n a u ha hu, hfa n b v hb hv]
    have hq1 := ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
    have hq2 := ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut hδM)⟩
    refine roPoset_le.mpr ⟨roElem_mem_ro _ hq1, roElem_mem_ro _ hq2, fun x hx ↦ ?_⟩
    exact mem_roElem.mpr ⟨(mem_roElem.mp hx).1, fun x' hx' hx'x ↦ by
      obtain ⟨w, hw, hwx', hw1⟩ := (mem_roElem.mp hx).2 x' hx' hx'x
      exact ⟨w, hw, hwx', hw1.trans ((filler_le_iff_res S hδ n ha hu hb hv).mp hle).1⟩⟩
  have hinc : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (roPoset (S.iters n).poset).Compat (apply (f n) p) (apply (f n) p') →
        (S'.iters n).poset.Compat p p' := by
    intro n p hp p' hp' ⟨B, hB, hB1, hB2⟩
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp'
    rw [hfa n a u ha hu] at hB1; rw [hfa n b v hb hv] at hB2
    obtain ⟨x, hx⟩ := ro_nonempty hB
    have hxP := (mem_roCarrier.mp hB).2.1 hx
    obtain ⟨w₁, hw₁, hw₁x, hw₁a⟩ := (mem_roElem.mp ((roPoset_le.mp hB1).2.2 hx)).2 x hxP
      ((S.iters n).poset.le_refl x hxP)
    obtain ⟨w₂, hw₂, hw₂w₁, hw₂b⟩ := (mem_roElem.mp ((roPoset_le.mp hB2).2.2 hx)).2 w₁ hw₁ hw₁x
    exact (filler_compat_iff_res S hδ n ha hu hb hv).mpr
      ⟨w₂, hw₂, hw₂w₁.trans hw₁a, hw₂b⟩
  have hden : ∀ n, ∀ B ∈ (roPoset (S.iters n).poset).P,
      ∃ p ∈ (S'.iters n).poset.P, (roPoset (S.iters n).poset).Le (apply (f n) p) B := by
    intro n B hB
    obtain ⟨q, hqB⟩ := ro_nonempty hB
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp ((mem_roCarrier.mp hB).2.1 hqB)
    obtain ⟨hq', hru⟩ := mem_filler_of_mem_base S hδ n ha hu
    refine ⟨ZFSet.pair a u, hq', ?_⟩
    rw [hfa n a u ha (ZFSet.pair_mem_prod.mp hq').2, hru]
    exact (roElem_le_iff_mem ((mem_roCarrier.mp hB).2.1 hqB) hB).mpr hqB
  have hcompat : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
      (∃ x ∈ apply (f n) p, ∃ y ∈ apply (f (n + k)) q,
        (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn x) y) ↔
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q := by
    intro n k p hp q hq
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
    rw [hfa n a u ha hu, hfa (n + k) b v hb hv]
    have hrem_res : ∀ {a' u'}, a' ∈ (extraZeroLift s c n).P → u' ∈ s.base.pool (insert δ δ) →
        ∃ a'' u'',
          apply (S'.emb n k).fn (ZFSet.pair a' u') = ZFSet.pair a'' u'' ∧
          a'' ∈ (extraZeroLift s c (n + k)).P ∧ u'' ∈ s.base.pool (insert δ δ) ∧
          ZFSet.pair a'' (restrict u'' δ) =
            apply (S.emb n k).fn (ZFSet.pair a' (restrict u' δ)) := by
      intro a' u' ha' hu'
      cases k with
      | zero =>
        refine ⟨a', u', S'.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩),
          ha', hu', (S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr
            ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut hδM)⟩)).symm⟩
      | succ k' =>
        refine ⟨apply (padRightEmbedLift s c n (k' + 1)).fn a',
          remapCondAt P_tag (fillerKinds S) (n + 1) u',
          (S'.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩)).trans
            (apply_remapGraph P_tag hk'm (n + 1) _ _ _ ha' hu'),
          apply_mem_codomain (padRightEmbedLift s c n (k' + 1)).isFunc ha',
          mem_pool.mpr (valid_remapCondAt P_tag hk'm (n + 1) (mem_pool.mp hu')
            (S'.iters n).mem), ?_⟩
        rw [restrict_remapCondAt P_tag (fillerKinds S) (n + 1) (mem_pool.mp hu').fn,
            fillerKinds,
            RemapStageData.remapCondAt_insert_lt P_tag hkind_fn ((mem_pool.mp hu').cut hδM) .tree
              (n + 1),
            S.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr
              ⟨ha', mem_pool.mpr ((mem_pool.mp hu').cut hδM)⟩),
            apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ ha'
              (mem_pool.mpr ((mem_pool.mp hu').cut hδM))]
    obtain ⟨a'', u'', happ, ha'', hu'', hres_eq⟩ := hrem_res ha hu
    have hpa := ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
    have hpb := ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut hδM)⟩
    have hcomp_iff : (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn (ZFSet.pair a u))
        (ZFSet.pair b v) ↔
      (S.iters (n + k)).poset.Compat
        (apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)))
        (ZFSet.pair b (restrict v δ)) := by
      rw [happ, ← hres_eq]
      exact filler_compat_iff_res S hδ (n + k) ha'' hu'' hb hv
    rw [hcomp_iff]
    constructor
    · rintro ⟨x, hx, y, hy, w, hw, hwx, hwy⟩
      have hxP := (mem_roElem.mp hx).1
      obtain ⟨w₁, hw₁, hw₁w, hw₁y⟩ := (mem_roElem.mp hy).2 w hw hwy
      have hw₁x : (S.iters (n + k)).poset.Le w₁ (apply (S.emb n k).fn x) := hw₁w.trans hwx
      obtain ⟨r₀, hr₀, hred⟩ := (S.emb n k).reduction w₁ hw₁
      have hrx : (S.iters n).poset.Compat r₀ x := by
        by_contra hnc
        obtain ⟨u₀, hu₀, hu₀r, hu₀w⟩ := hred r₀ hr₀ ((S.iters n).poset.le_refl _ hr₀)
        exact (S.emb n k).incompat r₀ hr₀ x hxP hnc ⟨u₀, hu₀, hu₀r, hu₀w.trans hw₁x⟩
      obtain ⟨x', hx', hx'r, hx'x⟩ := hrx
      obtain ⟨x'', hx'', hx''x', hx''p⟩ := (mem_roElem.mp hx).2 x' hx' hx'x
      obtain ⟨u₁, hu₁, hu₁x, hu₁w⟩ := hred x'' hx'' (hx''x'.trans hx'r)
      exact ⟨u₁, hu₁, hu₁x.trans ((S.emb n k).mono x'' hx'' _ hpa hx''p), hu₁w.trans hw₁y⟩
    · intro hcomp
      exact ⟨ZFSet.pair a (restrict u δ), mem_roElem_self (S.iters n).poset hpa,
        ZFSet.pair b (restrict v δ), mem_roElem_self (S.iters (n + k)).poset hpb, hcomp⟩
  let e (n : ℕ) : ForcingOrderIso (roPoset (S.iters n).poset) (roPoset (S'.iters n).poset) :=
    (roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)).symm
  let T_out := ForcingOrderIso.readTableTower_of_iso R.toReadTableTower
    (fun n ↦ roPoset (S'.iters n).poset)
    (fun n k ↦ roProjGraph (S'.emb n k))
    (fun n k ↦ hasProjection_roProj (S'.emb n k))
    e
    (fun n k A hA ↦ roIso_hforget_comm (S'.emb n k) (S.emb n k)
      (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)
      (hf_m (n + k)) (hf_f (n + k)) (hmono (n + k)) (hinc (n + k)) (hden (n + k))
      (hcompat n k) A hA)
  have hzv : ∀ n (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (S'.iters n).poset) H),
      val H (T_out.z_name n) = val H (iterZName S' n) := by
    intro n H hH
    change val H ((e n).toEmb.mapName (iterZName S n)) = val H (iterZName S' n)
    rw [(e n).toEmb.val_mapName (iterZName_isName S n).isName]
    let G' := roPreFilter (S'.iters n).poset H
    obtain ⟨hG', hH_eq, -⟩ := roPreFilter_generic hH
    obtain ⟨hG, -, -⟩ := filler_generic_eq S hδ hδ0 hkind_fn hanswers_top hbook_δ n hG'
    rw [← hH_eq, val_iterZName S' n hG']
    have hcone_eq : ∀ {a u}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
        roElem (S'.iters n).poset (ZFSet.pair a u) =
          apply (e n).toEmb.fn (roElem (S.iters n).poset (ZFSet.pair a u)) := by
      intro a u ha hu
      have hpP := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
      obtain ⟨hp', hru⟩ := mem_filler_of_mem_base S hδ n ha hu
      have he_app : apply (e n).toEmb.fn (roElem (S.iters n).poset (ZFSet.pair a u)) =
          ZFSet.sep (fun q ↦ (roPoset (S.iters n).poset).Le (apply (f n) q)
            (roElem (S.iters n).poset (ZFSet.pair a u))) (S'.iters n).poset.P := by
        let B := roElem (S.iters n).poset (ZFSet.pair a u)
        have hB := roElem_mem_ro (S.iters n).poset hpP
        have hsep_ro : ZFSet.sep (fun q ↦ (roPoset (S.iters n).poset).Le (apply (f n) q) B)
            (S'.iters n).poset.P ∈ (roPoset (S'.iters n).poset).P := by
          obtain ⟨q₀, hq₀P, hf₀B⟩ := hden n B hB
          have _ : B ∈ s.middle.carrier :=
            TransitiveModel.trans (roPoset (S.iters n).poset).P_mem hB
          have _ := (S'.iters n).poset.P_mem; have _ := (roPoset (S.iters n).poset).P_mem
          have _ := (roPoset (S.iters n).poset).le_mem
          have _ := hf_m n
          refine mem_roCarrier.mpr ⟨sep_mem_of_definable
            (by zfdef [CapturePatterns.le_def (roPoset (S.iters n).poset), def_app, app_mem])
            (S'.iters n).poset.P_mem,
            ZFSet.sep_subset, fun he ↦ ZFSet.notMem_empty q₀ (he ▸ ZFSet.mem_sep.mpr ⟨hq₀P, hf₀B⟩),
            fun q hq hd ↦ ZFSet.mem_sep.mpr ⟨hq, roPoset_le.mpr ⟨apply_mem_codomain (hf_f n) hq, hB,
              fun r hr ↦ by
                have hrP := (mem_roCarrier.mp (apply_mem_codomain (hf_f n) hq)).2.1 hr
                refine (mem_roCarrier.mp hB).2.2.2 r hrP fun r' hr' hr'r ↦ ?_
                have hC := roElem_mem_ro _ hr'
                have hCsub := (roPoset_le.mp ((roElem_le_iff_mem hr'
                  (apply_mem_codomain (hf_f n) hq)).mpr
                  (ro_down (apply_mem_codomain (hf_f n) hq) hr hr'r))).2.2
                obtain ⟨q₁, hq₁, hfq₁⟩ := hden n (roElem _ r') hC
                obtain ⟨q₂, hq₂, hq₂q, hq₂q₁⟩ := hinc n q hq q₁ hq₁
                  ⟨apply (f n) q₁, apply_mem_codomain (hf_f n) hq₁,
                    roPoset_le.mpr ⟨apply_mem_codomain (hf_f n) hq₁,
                      apply_mem_codomain (hf_f n) hq,
                      fun _ hz ↦ hCsub ((roPoset_le.mp hfq₁).2.2 hz)⟩,
                    (roPoset _).le_refl _ (apply_mem_codomain (hf_f n) hq₁)⟩
                obtain ⟨q₃, hq₃, w, hw, hwq₂, hwq₃⟩ := hd q₂ hq₂ hq₂q
                have hfwB := (hmono n w hw q₃ (ZFSet.mem_sep.mp hq₃).1 hwq₃).trans
                  (ZFSet.mem_sep.mp hq₃).2
                have hfwC := (hmono n w hw q₁ hq₁ (hwq₂.trans hq₂q₁)).trans hfq₁
                obtain ⟨t, ht⟩ := ro_nonempty (apply_mem_codomain (hf_f n) hw)
                have htP := (mem_roCarrier.mp (apply_mem_codomain (hf_f n) hw)).2.1 ht
                obtain ⟨s₀, hs₀, hs₀t, hs₀r'⟩ :=
                  (mem_roElem.mp ((roPoset_le.mp hfwC).2.2 ht)).2 t htP
                    ((S.iters n).poset.le_refl t htP)
                exact ⟨t, (roPoset_le.mp hfwB).2.2 ht, s₀, hs₀, hs₀r', hs₀t⟩⟩⟩⟩
        exact apply_eq_of_mem (isFunction_of_isFunc (e n).toEmb.isFunc)
          (Filling.pair_mem_pairSep.mpr ⟨hB, hsep_ro, rfl⟩)
      rw [he_app]; ext q; rw [mem_roElem, ZFSet.mem_sep]
      refine and_congr_right fun hq ↦ ?_
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
      rw [hfa n b v hb hv]
      have hqr := ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut hδM)⟩
      constructor
      · intro hd
        refine roPoset_le.mpr ⟨roElem_mem_ro _ hqr, roElem_mem_ro _ hpP, fun x hx ↦
          mem_roElem.mpr ⟨(mem_roElem.mp hx).1, fun x' hx' hx'x ↦ ?_⟩⟩
        obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hx'
        obtain ⟨r, hr, hrx', hrb⟩ := (mem_roElem.mp hx).2 (ZFSet.pair c₀ w₀) hx' hx'x
        obtain ⟨d₀, hd₀, t₀, ht₀, rfl⟩ := ZFSet.mem_prod.mp hr
        let t₁ := insert (ZFSet.pair δ dummyEntry.{u}) t₀
        have ht₁ := insert_pool_succ hδ ht₀ dummyEntry_mem
        have hres_t₁ : restrict t₁ δ = t₀ := restrict_insert_pool ht₀
        have hδt₁ : δ ∈ dom t₁ := mem_dom.mpr ⟨dummyEntry.{u}, ZFSet.mem_insert _ _⟩
        have hle_b : (S'.iters n).poset.Le (ZFSet.pair d₀ t₁) (ZFSet.pair b v) :=
          (filler_le_iff_res S hδ n hd₀ ht₁ hb hv).mpr ⟨hres_t₁.symm ▸ hrb, fun _ ↦ hδt₁⟩
        obtain ⟨z, hz, hzt, hza⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hd₀, ht₁⟩) hle_b
        have hcomp_s := (filler_compat_iff_res S hδ n hd₀ ht₁ ha
          (ZFSet.pair_mem_prod.mp hp').2).mp ⟨z, hz, hzt, hza⟩
        rw [hres_t₁, hru] at hcomp_s
        obtain ⟨z₀, hz₀, hz₀t, hz₀a⟩ := hcomp_s
        exact ⟨z₀, hz₀, hz₀t.trans hrx', hz₀a⟩
      · intro hle q' hq' hq'q
        obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hq'
        have hq'r := ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)⟩
        have hmem_e := (roPoset_le.mp hle).2.2
          (mem_roElem.mpr ⟨hq'r, fun x hx hxq' ↦
            ⟨x, hx, (S.iters n).poset.le_refl _ hx, hxq'.trans
              ((filler_le_iff_res S hδ n hc₀ hw₀ hb hv).mp hq'q).1⟩⟩)
        obtain ⟨r, hr, hrr, hra⟩ := (mem_roElem.mp hmem_e).2 _ hq'r
          ((S.iters n).poset.le_refl _ hq'r)
        exact (filler_compat_iff_res S hδ n hc₀ hw₀ ha (ZFSet.pair_mem_prod.mp hp').2).mpr
          ⟨r, hr, hrr, hru.symm ▸ hra⟩
    let G : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }
    have hpre_eq : roPreFilter (S.iters n).poset ((e n).toEmb.preimage H) = G := by
      ext p; constructor
      · rintro ⟨hpP, _, hcone_in⟩
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
        obtain ⟨hp', _⟩ := mem_filler_of_mem_base S hδ n ha hu
        refine ⟨hpP, hp', ?_⟩
        change roElem (S'.iters n).poset (ZFSet.pair a u) ∈ H
        rw [hcone_eq ha hu]
        exact hcone_in
      · rintro ⟨hpP, _, hpG⟩
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
        refine ⟨hpP, roElem_mem_ro _ hpP, ?_⟩
        change roElem (S'.iters n).poset (ZFSet.pair a u) ∈ H at hpG
        change apply (e n).toEmb.fn (roElem (S.iters n).poset (ZFSet.pair a u)) ∈ H
        rw [← hcone_eq ha hu]
        exact hpG
    have hpre_base : (baseEmbedIter S n).preimage G = (baseEmbedIter S' n).preimage G' := by
      ext a; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
      refine and_congr_right fun ha ↦ ?_
      rw [apply_baseEmbedIter S n ha, apply_baseEmbedIter S' n ha]
      have h0p : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
      exact ⟨And.right, fun hg ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0p⟩, hg⟩⟩
    have hpre_ro := roPreFilter_generic ((e n).toEmb.preimage_isGeneric hH)
    rw [hH_eq, ← hpre_ro.2.1, val_iterZName S n hpre_ro.1, hpre_eq, hpre_base]
  exact
    { quotient := T_out.quotient
      code_nonpos_false := fun n k G₀ hG₀ C B hCm hCB hnp G₁ hG₁ hproj ↦ by
        have h := T_out.code_nonpos_false n k G₀ hG₀ C B hCm hCB hnp G₁ hG₁ hproj
        rwa [hzv (n + k) G₁ hG₁] at h
      code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hCB hpos ↦ by
        obtain ⟨r, hrQ, hhit⟩ := T_out.code_pos_mem_quotient n k G₀ hG₀ C B hCm hCB hpos
        exact ⟨r, hrQ, fun G₁ hG₁ hrG hproj ↦ by
          have h := hhit G₁ hG₁ hrG hproj
          rwa [hzv (n + k) G₁ hG₁] at h⟩
      read_cond := fun n hn q hq G₀ hG₀ ↦ by
        obtain ⟨C, hCm, hCs, hEv, hiff⟩ := T_out.read_cond n hn q hq G₀ hG₀
        exact ⟨C, hCm, hCs, hEv, fun G hG hproj ↦ by
          have h := hiff G hG hproj
          rwa [hzv n G hG] at h⟩
      read_tab := fun n hn G₀ hG₀ ↦ by
        obtain ⟨fr, hfm, hff, hEv, hiff⟩ := T_out.read_tab n hn G₀ hG₀
        exact ⟨fr, hfm, hff, hEv, fun G hG hproj q hq ↦ by
          have h := hiff G hG hproj q hq
          rwa [hzv n G hG] at h⟩ }

/-! ### 4. `HasIndExt` preservation and `IndExtState.step_filler` -/

/-- Lifted elementary generic filter on `(S'.iters n).poset` induced by an
elementary generic filter `G_x` on `(S.iters n).poset`. -/
def liftFillerFilter (_S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ)) (n : ℕ) (N : ZFSet.{u})
    (G_x : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (S'.iters n).poset.P ∧ p ∈ N ∧
    ∃ a u, p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ G_x }

/-- Helper: `elemSubmodel_restrict_mem` in `N ≺ H(θ)^{s.middle}`. -/
private theorem restrict_mem_elem_wff {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {u d : ZFSet.{u}} (huN : u ∈ gm.middleSubmodel) (hdN : d ∈ gm.middleSubmodel) :
    restrict u d ∈ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have huM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 huN)).1
  have hdM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hdN)).1
  have hrm := restrict_mem huM hdM
  have hrH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hrm (hEl.1 huN)
    fun _ hz ↦ (mem_restrict.mp hz).1
  have hfm : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
      ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 0 ↔
        z ∈ ρ 1 ∧ ∃ l ∈ ρ 2, ∃ y ∈ heredCardLtIn s.middle.carrier θ,
          z = ZFSet.pair l y :=
    Tools.HThetaFormula.all (Tools.HThetaFormula.iff
      (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
      ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
        (Tools.HThetaFormula.bex hθM hθReg.1 3
          (Tools.HThetaFormula.ex
            (Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
              (Tools.HThetaTerm.pair hθM hθReg hωθ
                (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0)))))))
  obtain ⟨r', hr'N, hr'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [u, d]) (by simp [huN, hdN]) ⟨u, huN⟩
    ⟨restrict u d, hrH, fun z _ ↦ by
      dsimp only [envCons, envOfList]; rw [mem_restrict]
      exact and_congr_right fun hz ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨fun he ↦ ⟨by
          have hpairH := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 huN) (he ▸ hz)
          have hsyH : ({l, y} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ :=
            heredCardLtIn_isTransitive hθM hθReg.1 _ hpairH (by
              rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl))
          exact heredCardLtIn_isTransitive hθM hθReg.1 _ hsyH (ZFSet.mem_pair.mpr (.inr rfl)), he⟩,
          And.right⟩⟩
  have heq : r' = restrict u d := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
    · have h := hr'R z hz; dsimp only [envCons, envOfList] at h
      rw [h, mem_restrict]
      exact and_congr_right fun hz' ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦ ⟨by
          have hpairH := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 huN) (he ▸ hz')
          have hsyH : ({l, y} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ :=
            heredCardLtIn_isTransitive hθM hθReg.1 _ hpairH (by
              rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl))
          exact heredCardLtIn_isTransitive hθM hθReg.1 _ hsyH (ZFSet.mem_pair.mpr (.inr rfl)), he⟩⟩
    · exact ⟨fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hr'N) h)).elim,
        fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ hrH h)).elim⟩
  exact heq ▸ hr'N

set_option linter.longDeclaration false in
/-- `liftFillerFilter` preserves `IsElemGeneric` across `push_filler_remap`. -/
theorem liftFillerFilter_isElemGeneric (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    {params params' : ZFSet.{u}} {gm : GoodCutModel s θ}
    (mp : ModelParams S params gm)
    (mp' : ModelParams (push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ) params' gm)
    (n : ℕ) {G_x : Set ZFSet.{u}}
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x) :
    let S' := push_filler_remap S hδ hδ0 hkind_fn hanswers_top hbook_δ
    IsElemGeneric (S'.iters n).poset gm.middleSubmodel
      (liftFillerFilter S S' n gm.middleSubmodel G_x) := by
  intro S'
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hδN : δ ∈ N := delta_mem_N' mp
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hdummyN : dummyEntry.{u} ∈ N :=
    elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωsub (zfNat_mem_omega 0)) h0N
  refine ⟨fun p hp ↦ ⟨hp.1, hp.2.1⟩, ?_, ?_, ?_, ?_⟩
  · -- `one_mem`
    have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := by ext z; simp [mem_restrict]
    exact ⟨(S'.iters n).poset.one_mem_P, iter_one_mem_elem mp n,
      (extraZeroLift s c n).one, ∅, rfl, hre.symm ▸ hGx.one_mem⟩
  · -- `upward`
    rintro p q ⟨hpP, -, a, u, rfl, haG⟩ hqP hqN hle
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hqP
    obtain ⟨hbN, hvN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hqN
    have hvrN := restrict_mem_elem_wff mp hvN hδN
    have hbrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hvrN
    have hbrP := ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv).cut hδM)⟩
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
    exact ⟨hqP, hqN, b, v, rfl,
      hGx.upward haG hbrP hbrN ((filler_le_iff_res S hδ n ha hu hb hv).mp hle).1⟩
  · -- `directed`
    rintro p q ⟨hpP, -, a, u, rfl, haG⟩ ⟨hqP, -, b, v, rfl, hbG⟩
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
    obtain ⟨hb, hv⟩ := ZFSet.pair_mem_prod.mp hqP
    obtain ⟨r, hrG, hra, hrb⟩ := hGx.directed haG hbG
    obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r hrG).1
    have hdwN : ZFSet.pair d w ∈ gm.middleSubmodel := (hGx.subset _ hrG).2
    obtain ⟨hdN, hwN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hdwN
    let w' := insert (ZFSet.pair δ dummyEntry.{u}) w
    have hw' := insert_pool_succ hδ hw dummyEntry_mem
    have hres_w : restrict w' δ = w := restrict_insert_pool hw
    have hδw' : δ ∈ dom w' := mem_dom.mpr ⟨dummyEntry.{u}, ZFSet.mem_insert _ _⟩
    have hw'N := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN hdummyN) hwN
    have hr'N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hdN hw'N
    have hr'P := ZFSet.pair_mem_prod.mpr ⟨hd, hw'⟩
    refine ⟨ZFSet.pair d w', ⟨hr'P, hr'N, d, w', rfl, hres_w.symm ▸ hrG⟩,
      (filler_le_iff_res S hδ n hd hw' ha hu).mpr ⟨hres_w.symm ▸ hra, fun _ ↦ hδw'⟩,
      (filler_le_iff_res S hδ n hd hw' hb hv).mpr ⟨hres_w.symm ▸ hrb, fun _ ↦ hδw'⟩⟩
  · -- `meets_dense`
    intro D hDN hDd
    let D₀ := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      p = ZFSet.pair a u ∧ ∃ p' ∈ D, ∃ v ∈ s.base.pool (insert δ δ),
        p' = ZFSet.pair a v ∧ restrict v δ = u) (S.iters n).poset.P
    have hD₀m : D₀ ∈ s.middle.carrier := by
      have _ := (extraZeroLift s c n).P_mem
      have _ := s.base.pool_mem hδM
      have _ := s.base.pool_mem (insert_mem hδM hδM)
      have _ : D ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
      have hres_d : Definable2 s.middle.carrier fun r u ↦ r = restrict u δ := by
        have hd : Definable2 s.middle.carrier fun r u ↦
            ∀ z ∈ s.middle.carrier, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ s.middle.carrier,
              z = ZFSet.pair l y := by zfdef
        exact hd.of_iff fun ρ hρ ↦ by
          have hrm := restrict_mem (hρ 1) hδM
          constructor
          · intro hall; refine ZFSet.ext fun z ↦ ?_
            by_cases hz : z ∈ s.middle.carrier
            · exact (hall z hz).trans (by
                rw [mem_restrict]
                exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                  exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
                    fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                      (mem_ran.mpr ⟨l, he ▸ hu⟩), he⟩⟩)
            · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
          · intro he z _; rw [he, mem_restrict]
            exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
              exists_congr fun y ↦ ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                (mem_ran.mpr ⟨l, he' ▸ hu⟩), he'⟩, And.right⟩
      have hres_int : ∀ x ∈ s.middle.carrier, restrict x δ ∈ s.middle.carrier :=
        fun _ hx ↦ restrict_mem hx hδM
      exact sep_mem_of_definable (by zfdef [hres_d, hres_int]) (S.iters n).poset.P_mem
    have hD₀d : (S.iters n).poset.IsDense D₀ := fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hp', hru⟩ := mem_filler_of_mem_base S hδ n ha hu
      obtain ⟨q, hqD, hqp⟩ := hDd (ZFSet.pair a u) hp'
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqD |> fun _ ↦ hqp.mem_left)
      have hrv : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut hδM)
      have hle_b := ((filler_le_iff_res S hδ n hb hv ha (ZFSet.pair_mem_prod.mp hp').2).mp hqp).1
      rw [hru] at hle_b
      exact ⟨ZFSet.pair b (restrict v δ),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hrv⟩,
          b, hb, restrict v δ, hrv, rfl, ZFSet.pair b v, hqD, v, hv, rfl, rfl⟩, hle_b⟩
    have hD₀H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hD₀m (hEl.1 (mp.iterP_mem n))
      ZFSet.sep_subset
    have hD₀N : D₀ ∈ N := by
      have hpool1N : s.base.pool (insert δ δ) ∈ N := by
        have hfm : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
            ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 0 ↔
              ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, z = ZFSet.pair p q := by
          exact Tools.HThetaFormula.all (Tools.HThetaFormula.iff
            (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
            (Tools.HThetaFormula.bex hθM hθReg.1 2
              (Tools.HThetaFormula.bex hθM hθReg.1 4
                (Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
                  (Tools.HThetaTerm.pair hθM hθReg hωθ
                    (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0))))))
        have hP'N := mp'.iterP_mem n
        have hbPN := mp.baseP_mem n
        have hpool_m : s.base.pool (insert δ δ) ∈ s.middle.carrier :=
          s.base.pool_mem (insert_mem hδM hδM)
        have hpool_H : s.base.pool (insert δ δ) ∈ heredCardLtIn s.middle.carrier θ := by
          have h1 := (S'.iters n).poset.one_mem_P
          have h1a : (extraZeroLift s c n).one ∈ (extraZeroLift s c n).P :=
            (extraZeroLift s c n).one_mem_P
          have hsub_p : s.base.pool (insert δ δ) ⊆ heredCardLtIn s.middle.carrier θ := fun u hu ↦
            heredCardLtIn_isTransitive hθM hθReg.1 _
              (heredCardLtIn_isTransitive hθM hθReg.1 _
                (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hP'N)
                  (ZFSet.pair_mem_prod.mpr ⟨h1a, hu⟩))
                (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_pair.mpr (.inr rfl))
          obtain ⟨_, α, hαθ, hP'inj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hP'N)
          have hpinj : HasInjectionIn s.middle.carrier (s.base.pool (insert δ δ))
              (S'.iters n).poset.P := by
            let g := ZFSet.pairSep (fun u p ↦ p = ZFSet.pair (extraZeroLift s c n).one u)
              (s.base.pool (insert δ δ)) (S'.iters n).poset.P
            have _ := (extraZeroLift s c n).one_mem
            have hgm : g ∈ s.middle.carrier :=
              pairSep_mem (by zfdef) hpool_m (S'.iters n).poset.P_mem
            exact ⟨g, hgm, ⟨Filling.pairSep_subset, fun u hu ↦
              ⟨ZFSet.pair (extraZeroLift s c n).one u,
                Filling.pair_mem_pairSep.mpr ⟨hu, ZFSet.pair_mem_prod.mpr ⟨h1a, hu⟩, rfl⟩,
                fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
              fun _ _ _ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
                ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
                  (Filling.pair_mem_pairSep.mp h2).2.2)).2⟩
          exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hpool_m hsub_p
            ⟨α, hαθ, hasInjectionIn_trans hpool_m (tc_mem (S'.iters n).poset.P_mem)
              (TransitiveModel.trans hθM hαθ)
              (hasInjectionIn_trans hpool_m (S'.iters n).poset.P_mem
                (tc_mem (S'.iters n).poset.P_mem) hpinj
                (hasInjectionIn_of_subset (S'.iters n).poset.P_mem fun _ h ↦ subset_tc _ h)) hP'inj⟩
        have hfm_p : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
            ∀ u ∈ heredCardLtIn s.middle.carrier θ, u ∈ ρ 0 ↔
              ZFSet.pair (ρ 1) u ∈ ρ 2 :=
          Tools.HThetaFormula.all (Tools.HThetaFormula.iff
            (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
            (Tools.HThetaFormula.mem
            (Tools.HThetaTerm.pair hθM hθReg hωθ
              (Tools.HThetaTerm.var 2) (Tools.HThetaTerm.var 0))
              (Tools.HThetaTerm.var 3)))
        have h1aN := (show (extraZeroLift s c n).one ∈ N from by
          have h1eq : (S.iters n).poset.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
          exact (elemSubmodel_pair_proj_mem hθM hθReg hEl
            (h1eq ▸ iter_one_mem_elem mp n)).1)
        obtain ⟨pl, hplN, hplR⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_p
          (l := [(extraZeroLift s c n).one, (S'.iters n).poset.P])
          (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
              rcases hx with rfl | rfl <;> assumption) ⟨∅, h0N⟩
          ⟨s.base.pool (insert δ δ), hpool_H, fun u _ ↦ by
            dsimp only [envCons, envOfList]
            exact ⟨fun hu ↦ ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c n).one_mem_P, hu⟩,
              fun hp ↦ (ZFSet.pair_mem_prod.mp hp).2⟩⟩
        have heq : pl = s.base.pool (insert δ δ) := ZFSet.ext fun u ↦ by
          by_cases hu : u ∈ heredCardLtIn s.middle.carrier θ
          · have h := hplR u hu; dsimp only [envCons, envOfList] at h
            rw [h]; exact ⟨fun hp ↦ (ZFSet.pair_mem_prod.mp hp).2,
              fun hu' ↦ ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c n).one_mem_P, hu'⟩⟩
          · exact ⟨fun h ↦ (hu (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hplN) h)).elim,
              fun h ↦ (hu (heredCardLtIn_isTransitive hθM hθReg.1 _ hpool_H h)).elim⟩
        exact heq ▸ hplN
      have hfm_d : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
          ∀ p ∈ heredCardLtIn s.middle.carrier θ, p ∈ ρ 0 ↔
            p ∈ ρ 1 ∧ ∃ a ∈ ρ 2, ∃ u ∈ heredCardLtIn s.middle.carrier θ,
              p = ZFSet.pair a u ∧ ∃ p' ∈ ρ 3, ∃ v ∈ ρ 4,
                p' = ZFSet.pair a v ∧
                ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ u ↔
                  z ∈ v ∧ ∃ l ∈ ρ 5, ∃ y ∈ heredCardLtIn s.middle.carrier θ,
                    z = ZFSet.pair l y := by
        have hres_h : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
            ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 0 ↔
              z ∈ ρ 1 ∧ ∃ l ∈ ρ 2, ∃ y ∈ heredCardLtIn s.middle.carrier θ,
                z = ZFSet.pair l y :=
          Tools.HThetaFormula.all (Tools.HThetaFormula.iff
            (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
            ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
              (Tools.HThetaFormula.bex hθM hθReg.1 3
                (Tools.HThetaFormula.ex
                  (Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
                    (Tools.HThetaTerm.pair hθM hθReg hωθ
                      (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0)))))))
        exact Tools.HThetaFormula.all (Tools.HThetaFormula.iff
          (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
          ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
            (Tools.HThetaFormula.bex hθM hθReg.1 3
              (Tools.HThetaFormula.ex
                ((Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
                    (Tools.HThetaTerm.pair hθM hθReg hωθ
                      (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0))).and
                  (Tools.HThetaFormula.bex hθM hθReg.1 6
                    (Tools.HThetaFormula.bex hθM hθReg.1 8
                      ((Tools.HThetaFormula.eq (Tools.HThetaTerm.var 1)
                          (Tools.HThetaTerm.pair hθM hθReg hωθ
                            (Tools.HThetaTerm.var 3) (Tools.HThetaTerm.var 0))).and
                        (hres_h.reindex fun | 0 => 2 | 1 => 0 | _ => 10)))))))))
      obtain ⟨D', hD'N, hD'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_d
        (l := [(S.iters n).poset.P, (extraZeroLift s c n).P, D, s.base.pool (insert δ δ), δ])
        (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
            rcases hx with rfl | rfl | rfl | rfl | rfl
            · exact mp.iterP_mem n
            · exact mp.baseP_mem n
            · exact hDN
            · exact hpool1N
            · exact hδN)
        ⟨(S.iters n).poset.P, mp.iterP_mem n⟩
        ⟨D₀, hD₀H, fun p _ ↦ by
          dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
          refine and_congr_right fun hpP ↦ ?_
          constructor
          · rintro ⟨a, ha, u, hu, rfl, p', hp'D, v, hv, hp'e, hr⟩
            have huH := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 (mp.iterP_mem n)) hpP
            refine ⟨a, ha, u,
              heredCardLtIn_isTransitive hθM hθReg.1 _
                (heredCardLtIn_isTransitive hθM hθReg.1 _ huH (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_pair.mpr (.inr rfl)), rfl, p', hp'D, v, hv, hp'e, fun z _ ↦ ?_⟩
            rw [← hr, mem_restrict]
            exact and_congr_right fun hz ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun y ↦ ⟨fun he ↦ ⟨by
                have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv
                exact heredCardLtIn_isTransitive hθM hθReg.1 _
                  (heredCardLtIn_isTransitive hθM hθReg.1 _
                    (heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz))
                    (ZFSet.mem_pair.mpr (.inr rfl)))
                  (ZFSet.mem_pair.mpr (.inr rfl)), he⟩, And.right⟩
          · rintro ⟨a, ha, u, huH, rfl, p', hp'D, v, hv, hp'e, hr⟩
            have hreq : u = restrict v δ := ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
              · rw [hr z hz, mem_restrict]
                exact and_congr_right fun hz' ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
                  exists_congr fun y ↦ ⟨And.right, fun he ↦ ⟨by
                    have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv
                    exact heredCardLtIn_isTransitive hθM hθReg.1 _
                      (heredCardLtIn_isTransitive hθM hθReg.1 _
                        (heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz'))
                        (ZFSet.mem_pair.mpr (.inr rfl)))
                      (ZFSet.mem_pair.mpr (.inr rfl)), he⟩⟩
              · have hrm := restrict_mem (mem_pool.mp hv).mem hδM
                have hrH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hrm
                  (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv)
                  fun _ h ↦ (mem_restrict.mp h).1
                exact ⟨fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ huH h)).elim,
                  fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ hrH h)).elim⟩
            exact ⟨a, ha, u, hreq ▸ mem_pool.mpr ((mem_pool.mp hv).cut hδM), rfl,
              p', hp'D, v, hv, hp'e, hreq.symm⟩⟩
      have hEq : D' = D₀ := ZFSet.ext fun p ↦ by
        by_cases hpH : p ∈ heredCardLtIn s.middle.carrier θ
        · have h := hD'R p hpH; dsimp only [envCons, envOfList] at h
          rw [h, ZFSet.mem_sep]
          refine and_congr_right fun hpP ↦ ?_
          constructor
          · rintro ⟨a, ha, u, huH, rfl, p', hp'D, v, hv, hp'e, hr⟩
            have hreq : u = restrict v δ := ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
              · rw [hr z hz, mem_restrict]
                exact and_congr_right fun hz' ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
                  exists_congr fun y ↦ ⟨And.right, fun he ↦ ⟨by
                    have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv
                    exact heredCardLtIn_isTransitive hθM hθReg.1 _
                      (heredCardLtIn_isTransitive hθM hθReg.1 _
                        (heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz'))
                        (ZFSet.mem_pair.mpr (.inr rfl)))
                      (ZFSet.mem_pair.mpr (.inr rfl)), he⟩⟩
              · have hrm := restrict_mem (mem_pool.mp hv).mem hδM
                have hrH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hrm
                  (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv)
                  fun _ h ↦ (mem_restrict.mp h).1
                exact ⟨fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ huH h)).elim,
                  fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ hrH h)).elim⟩
            exact ⟨a, ha, u, hreq ▸ mem_pool.mpr ((mem_pool.mp hv).cut hδM), rfl,
              p', hp'D, v, hv, hp'e, hreq.symm⟩
          · rintro ⟨a, ha, u, hu, rfl, p', hp'D, v, hv, hp'e, hr⟩
            have huH := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 (mp.iterP_mem n)) hpP
            refine ⟨a, ha, u,
              heredCardLtIn_isTransitive hθM hθReg.1 _
                (heredCardLtIn_isTransitive hθM hθReg.1 _ huH (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_pair.mpr (.inr rfl)), rfl, p', hp'D, v, hv, hp'e, fun z _ ↦ ?_⟩
            rw [← hr, mem_restrict]
            exact and_congr_right fun hz ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun y ↦ ⟨fun he ↦ ⟨by
                have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv
                exact heredCardLtIn_isTransitive hθM hθReg.1 _
                  (heredCardLtIn_isTransitive hθM hθReg.1 _
                    (heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz))
                    (ZFSet.mem_pair.mpr (.inr rfl)))
                  (ZFSet.mem_pair.mpr (.inr rfl)), he⟩, And.right⟩
        · exact ⟨fun h ↦ (hpH (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hD'N) h)).elim,
            fun h ↦ (hpH (heredCardLtIn_isTransitive hθM hθReg.1 _ hD₀H h)).elim⟩
      exact hEq ▸ hD'N
    obtain ⟨p, hpG, hpD₀⟩ := hGx.meets_dense D₀ hD₀N hD₀d
    obtain ⟨_, a, ha, u, hu, rfl, p', hp'D, v, hv, rfl, hr⟩ := ZFSet.mem_sep.mp hpD₀
    obtain ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ hpG).2
    have hpool1N : s.base.pool (insert δ δ) ∈ N := by
      have hP'N := mp'.iterP_mem n
      have h1a : (extraZeroLift s c n).one ∈ (extraZeroLift s c n).P :=
        (extraZeroLift s c n).one_mem_P
      have h1aN := (elemSubmodel_pair_proj_mem hθM hθReg hEl
        (show ZFSet.pair (extraZeroLift s c n).one ∅ ∈ N from iter_one_mem_elem mp n)).1
      have hpool_m : s.base.pool (insert δ δ) ∈ s.middle.carrier :=
        s.base.pool_mem (insert_mem hδM hδM)
      have hpool_H : s.base.pool (insert δ δ) ∈ heredCardLtIn s.middle.carrier θ := by
        have hsub_p : s.base.pool (insert δ δ) ⊆ heredCardLtIn s.middle.carrier θ := fun w hw ↦
          heredCardLtIn_isTransitive hθM hθReg.1 _
            (heredCardLtIn_isTransitive hθM hθReg.1 _
              (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hP'N)
                (ZFSet.pair_mem_prod.mpr ⟨h1a, hw⟩))
              (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_pair.mpr (.inr rfl))
        obtain ⟨_, α, hαθ, hP'inj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hP'N)
        have hpinj : HasInjectionIn s.middle.carrier (s.base.pool (insert δ δ))
            (S'.iters n).poset.P := by
          let g := ZFSet.pairSep (fun w q ↦ q = ZFSet.pair (extraZeroLift s c n).one w)
            (s.base.pool (insert δ δ)) (S'.iters n).poset.P
          have _ := (extraZeroLift s c n).one_mem
          have hgm : g ∈ s.middle.carrier :=
            pairSep_mem (by zfdef) hpool_m (S'.iters n).poset.P_mem
          exact ⟨g, hgm, ⟨Filling.pairSep_subset, fun w hw ↦
            ⟨ZFSet.pair (extraZeroLift s c n).one w,
              Filling.pair_mem_pairSep.mpr ⟨hw, ZFSet.pair_mem_prod.mpr ⟨h1a, hw⟩, rfl⟩,
              fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
            fun _ _ _ _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
              ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
                (Filling.pair_mem_pairSep.mp h2).2.2)).2⟩
        exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hpool_m hsub_p
          ⟨α, hαθ, hasInjectionIn_trans hpool_m (tc_mem (S'.iters n).poset.P_mem)
            (TransitiveModel.trans hθM hαθ)
            (hasInjectionIn_trans hpool_m (S'.iters n).poset.P_mem
              (tc_mem (S'.iters n).poset.P_mem) hpinj
              (hasInjectionIn_of_subset (S'.iters n).poset.P_mem fun _ h ↦ subset_tc _ h)) hP'inj⟩
      have hfm_p : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
          ∀ w ∈ heredCardLtIn s.middle.carrier θ, w ∈ ρ 0 ↔
            ZFSet.pair (ρ 1) w ∈ ρ 2 :=
        Tools.HThetaFormula.all (Tools.HThetaFormula.iff
          (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
          (Tools.HThetaFormula.mem
            (Tools.HThetaTerm.pair hθM hθReg hωθ (Tools.HThetaTerm.var 2) (Tools.HThetaTerm.var 0))
            (Tools.HThetaTerm.var 3)))
      obtain ⟨pl, hplN, hplR⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_p
        (l := [(extraZeroLift s c n).one, (S'.iters n).poset.P])
        (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
            rcases hx with rfl | rfl <;> assumption) ⟨∅, h0N⟩
        ⟨s.base.pool (insert δ δ), hpool_H, fun w _ ↦ by
          dsimp only [envCons, envOfList]
          exact ⟨fun hw ↦ ZFSet.pair_mem_prod.mpr ⟨h1a, hw⟩,
            fun hq ↦ (ZFSet.pair_mem_prod.mp hq).2⟩⟩
      have heq : pl = s.base.pool (insert δ δ) := ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ heredCardLtIn s.middle.carrier θ
        · have h := hplR w hw; dsimp only [envCons, envOfList] at h
          rw [h]; exact ⟨fun hq ↦ (ZFSet.pair_mem_prod.mp hq).2,
            fun hw' ↦ ZFSet.pair_mem_prod.mpr ⟨h1a, hw'⟩⟩
        · exact ⟨fun h ↦ (hw (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hplN) h)).elim,
            fun h ↦ (hw (heredCardLtIn_isTransitive hθM hθReg.1 _ hpool_H h)).elim⟩
      exact heq ▸ hplN
    have hfm_w : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
        ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 ∧
        ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 4 ↔
          z ∈ ρ 0 ∧ ∃ l ∈ ρ 5, ∃ y ∈ heredCardLtIn s.middle.carrier θ,
            z = ZFSet.pair l y := by
      have hres_h : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
          ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 0 ↔
            z ∈ ρ 1 ∧ ∃ l ∈ ρ 2, ∃ y ∈ heredCardLtIn s.middle.carrier θ,
              z = ZFSet.pair l y :=
        Tools.HThetaFormula.all (Tools.HThetaFormula.iff
          (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
          ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
            (Tools.HThetaFormula.bex hθM hθReg.1 3
              (Tools.HThetaFormula.ex
                (Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
                  (Tools.HThetaTerm.pair hθM hθReg hωθ
                    (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0)))))))
      exact (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1)).and
        ((Tools.HThetaFormula.mem
            (Tools.HThetaTerm.pair hθM hθReg hωθ (Tools.HThetaTerm.var 2) (Tools.HThetaTerm.var 0))
            (Tools.HThetaTerm.var 3)).and
          (hres_h.reindex fun | 0 => 4 | 1 => 0 | _ => 5))
    obtain ⟨v', hv'N, hv'p, hv'D, hv'r⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_w
      (l := [s.base.pool (insert δ δ), a, D, u, δ])
      (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption) ⟨∅, h0N⟩
      ⟨v, heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv, hv, hp'D, fun z _ ↦ by
        dsimp only [envCons, envOfList]
        simp only [List.getD_cons_succ, List.getD_cons_zero]
        rw [← hr, mem_restrict]
        exact and_congr_right fun hz ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun he ↦ ⟨by
            have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv
            have hpairH := heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz)
            have hsyH : ({_, y} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ :=
              heredCardLtIn_isTransitive hθM hθReg.1 _ hpairH (by
                rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl))
            exact heredCardLtIn_isTransitive hθM hθReg.1 _ hsyH (ZFSet.mem_pair.mpr (.inr rfl)),
            he⟩, And.right⟩⟩
    have hv'res : restrict v' δ = u := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
      · have h := hv'r z hz; dsimp only [envCons, envOfList] at h
        simp only [List.getD_cons_succ, List.getD_cons_zero] at h
        rw [mem_restrict, h]
        refine and_congr_right fun hz' ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun he ↦ ⟨?_, he⟩, fun ⟨_, he⟩ ↦ he⟩
        have hvp := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv'p
        have hpairH := heredCardLtIn_isTransitive hθM hθReg.1 _ hvp (he ▸ hz')
        have hsyH : ({l, y} : ZFSet.{u}) ∈ heredCardLtIn s.middle.carrier θ :=
          heredCardLtIn_isTransitive hθM hθReg.1 _ hpairH (by
            rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl))
        exact heredCardLtIn_isTransitive hθM hθReg.1 _ hsyH (ZFSet.mem_pair.mpr (.inr rfl))
      · exact ⟨fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _
            (subset_mem_heredCardLtIn_of_mem hθM hθReg.1
              (restrict_mem (mem_pool.mp hv'p).mem hδM)
              (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hpool1N) hv'p)
              fun _ hm ↦ (mem_restrict.mp hm).1) h)).elim,
          fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 huN) h)).elim⟩
    have hav'N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN hv'N
    exact ⟨ZFSet.pair a v', ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hv'p⟩, hav'N, a, v', rfl,
      hv'res.symm ▸ hpG⟩, hv'D⟩

set_option linter.longDeclaration false in
/-- Complete filler successor step on `IndExtState`, preserving all fields
(`towerRO`, `hasPosExt`, `sections`, `localizes`, and `ind_ext`) with the
exact same countable forbidden set `V₀' = V₀`. -/
@[nolint defsWithUnderscore]
def IndExtState.step_filler (st : IndExtState s c P_tag δ θ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction st.stage.kinds)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m,
      m ⊆ δ → PairIter.Answers J (st.stage.iters n))
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub |>.earlier s.generic).carrier)
    (hmp_prev : ∀ (gm : GoodCutModel s θ),
      ModelParams (push_filler_remap st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ)
        st.params gm →
      ModelParams st.stage st.params gm) :
    IndExtState s c P_tag (insert δ δ) θ :=
  let S' := push_filler_remap st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ
  { stage := S'
    params := st.params
    params_mem := st.params_mem
    towerRO := towerRO_filler_step st.stage st.towerRO hδ hδ0 hkind_fn hanswers_top hbook_δ
    hasPosExt := hasPosExt_filler_step st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ st.hasPosExt
    sections := sections_filler_step st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ st.sections
    localizes := localizes_filler_step st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ st.localizes
    ind_ext := fun gm mp' G₀' hG₀' ↦ by
      have mp := hmp_prev gm mp'
      have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
      have hδN : δ ∈ gm.middleSubmodel := delta_mem_N' mp
      have hk'm : fillerKinds st.stage ∈ s.middle.carrier :=
        RemapStageData.insert_kind_mem st.stage.kinds_mem hδM .tree
      obtain ⟨hG₀, hG₀_iff, hCE₀⟩ :=
        filler_generic_eq st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ 0 hG₀'
      obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE⟩ := st.ind_ext gm mp _ hG₀
      have hlift_in_W₀ : ∀ {n : ℕ} {G_x : Set ZFSet.{u}},
          (∃ g ∈ (s.middle.extend (st.stage.iters 0).poset hG₀).carrier,
            ∀ p, p ∈ G_x ↔ p ∈ g) →
          ∃ g' ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier,
            ∀ p, p ∈ liftFillerFilter st.stage S' n gm.middleSubmodel G_x ↔ p ∈ g' := by
        intro n G_x ⟨g, hgW, hgx⟩
        let W := (s.middle.extend (st.stage.iters 0).poset hG₀).carrier
        have hsubW : s.middle.carrier ⊆ W := subset_genericExtension _ hG₀.one_mem
        have hNM : gm.middleSubmodel ∈ s.middle.carrier := mp.elem.1
        let g' := ZFSet.sep (fun p ↦ p ∈ gm.middleSubmodel ∧
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ g) (S'.iters n).poset.P
        have hg'W : g' ∈ W := by
          have _ := hsubW (extraZeroLift s c n).P_mem
          have _ := hsubW (s.base.pool_mem (insert_mem hδM hδM))
          have _ := hsubW hδM
          have _ := hsubW hNM
          have hres_d : Definable2 W fun r u ↦ r = restrict u δ := by
            have hd : Definable2 W fun r u ↦
                ∀ z ∈ W, z ∈ r ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W, z = ZFSet.pair l y := by zfdef
            exact hd.of_iff fun ρ hρ ↦ by
              have hrm := restrict_mem (hρ 1) (hsubW hδM)
              constructor
              · intro hall; refine ZFSet.ext fun z ↦ ?_
                by_cases hz : z ∈ W
                · exact (hall z hz).trans (by
                    rw [mem_restrict]
                    exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                      exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
                        fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                          (mem_ran.mpr ⟨l, he ▸ hu⟩), he⟩⟩)
                · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                    fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
              · intro he z _; rw [he, mem_restrict]
                exact and_congr_right fun hu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
                  exists_congr fun y ↦ ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1))
                    (mem_ran.mpr ⟨l, he' ▸ hu⟩), he'⟩, And.right⟩
          have hres_int : ∀ x ∈ W, restrict x δ ∈ W := fun _ hx ↦ restrict_mem hx (hsubW hδM)
          exact sep_mem_of_definable (by zfdef [hres_d, hres_int]) (hsubW (S'.iters n).poset.P_mem)
        refine ⟨g', hCE₀.symm ▸ hg'W, fun p ↦ ?_⟩
        simp only [liftFillerFilter, g', ZFSet.mem_sep, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨hpP, hpN, a, u, rfl, hmem⟩
          exact ⟨hpP, hpN, a, (ZFSet.pair_mem_prod.mp hpP).1, u, (ZFSet.pair_mem_prod.mp hpP).2,
            rfl, (hgx _).mp hmem⟩
        · rintro ⟨hpP, hpN, a, _, u, _, rfl, hmem⟩
          exact ⟨hpP, hpN, a, u, rfl, (hgx _).mpr hmem⟩
      have hemb_res : ∀ n k {a u}, a ∈ (extraZeroLift s c n).P →
          u ∈ s.base.pool (insert δ δ) →
          ∃ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
            a' ∈ (extraZeroLift s c (n + k)).P ∧ u' ∈ s.base.pool (insert δ δ) ∧
            ZFSet.pair a' (restrict u' δ) =
              apply (st.stage.emb n k).fn (ZFSet.pair a (restrict u δ)) := by
        intro n k a u ha hu
        cases k with
        | zero =>
          refine ⟨a, u, S'.apply_emb_zero n (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩),
            ha, hu, (st.stage.apply_emb_zero n (ZFSet.pair_mem_prod.mpr
              ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩)).symm⟩
        | succ k' =>
          refine ⟨apply (padRightEmbedLift s c n (k' + 1)).fn a,
            remapCondAt P_tag (fillerKinds st.stage) (n + 1) u,
            (S'.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)).trans
              (by
                change apply (remapGraph P_tag (fillerKinds st.stage) (n + 1)
                  (S'.iters n) (S'.iters (n + (k' + 1)))
                  (padRightEmbedLift s c n (k' + 1)).fn) (ZFSet.pair a u) = _
                exact apply_remapGraph P_tag hk'm (n + 1) _ _ _ ha hu),
            apply_mem_codomain (padRightEmbedLift s c n (k' + 1)).isFunc ha,
            mem_pool.mpr (valid_remapCondAt P_tag hk'm (n + 1) (mem_pool.mp hu)
              (S'.iters n).mem), ?_⟩
          rw [restrict_remapCondAt P_tag (fillerKinds st.stage) (n + 1) (mem_pool.mp hu).fn,
              fillerKinds,
              RemapStageData.remapCondAt_insert_lt P_tag hkind_fn ((mem_pool.mp hu).cut hδM) .tree
                (n + 1),
              st.stage.apply_emb_succ n k' (ZFSet.pair_mem_prod.mpr
                ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩),
              apply_remapGraph P_tag st.stage.kinds_mem (n + 1) _ _ _ ha
                (mem_pool.mpr ((mem_pool.mp hu).cut hδM))]
      have hlift_ext : ∀ {n : ℕ} {G_x : Set ZFSet.{u}},
          IsElemGeneric (st.stage.iters n).poset gm.middleSubmodel G_x →
          (∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            (p ∈ { q | q ∈ (st.stage.iters 0).poset.P ∧ q ∈ G₀' } ↔
              ∃ q ∈ G_x, (st.stage.iters n).poset.Le q (apply (st.stage.emb 0 n).fn p))) →
          ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
            (p ∈ G₀' ↔
              ∃ q ∈ liftFillerFilter st.stage S' n gm.middleSubmodel G_x,
                (S'.iters n).poset.Le q (apply (S'.emb 0 n).fn p)) := by
        intro n G_x hGxel hExt p hpP hpN
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
        have hθM := s.ground_sub gm.theta_mem
        have hθReg := mp.theta_reg_M
        have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
        have hEl := mp.elem.2.2
        obtain ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
        have hruN := restrict_mem_elem_wff mp huN hδN
        have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN hruN
        have hprP := ZFSet.pair_mem_prod.mpr ⟨ha,
          mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
        obtain ⟨a', u', happ', ha', hu', hres_eq⟩ := hemb_res 0 n ha hu
        have h0_iff : ZFSet.pair a u ∈ G₀' ↔
            ZFSet.pair a (restrict u δ) ∈ { q | q ∈ (st.stage.iters 0).poset.P ∧ q ∈ G₀' } := by
          rw [hG₀_iff]; exact ⟨fun ⟨_, _, he, _, hm⟩ ↦ by
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hm,
            fun hm ↦ ⟨a, u, rfl, hpP, hm⟩⟩
        rw [h0_iff, hExt _ hprP hprN]
        constructor
        · rintro ⟨q, hqG, hql⟩
          obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hGxel.subset q hqG).1
          obtain ⟨hc₀N, hw₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGxel.subset _ hqG).2
          let w₁ := insert (ZFSet.pair δ dummyEntry.{u}) w₀
          have hw₁ := insert_pool_succ hδ hw₀ dummyEntry_mem
          have hres_w₁ : restrict w₁ δ = w₀ := restrict_insert_pool hw₀
          have hδw₁ : δ ∈ dom w₁ := mem_dom.mpr ⟨dummyEntry.{u}, ZFSet.mem_insert _ _⟩
          have hw₁N := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
            (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN
              (elemSubmodel_pair_mem hθM hθReg hωθ hEl
                (elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, empty_mem_N' mp⟩
                  (zfNat_mem_omega 0)) (empty_mem_N' mp)))
            hw₀N
          have hql' : (S'.iters n).poset.Le (ZFSet.pair c₀ w₁) (apply (S'.emb 0 n).fn
              (ZFSet.pair a u)) := by
            rw [happ']
            exact (filler_le_iff_res st.stage hδ n hc₀ hw₁
              (by simpa [Nat.zero_add] using ha') (by simpa [Nat.zero_add] using hu')).mpr
              ⟨by
                rw [hres_w₁]
                have hql_r : (st.stage.iters n).poset.Le (ZFSet.pair c₀ w₀)
                    (apply (st.stage.emb 0 n).fn (ZFSet.pair a (restrict u δ))) := by
                  simpa only [Nat.zero_add] using hql
                rwa [hres_eq],
               fun _ ↦ hδw₁⟩
          exact ⟨ZFSet.pair c₀ w₁,
            ⟨ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₁⟩,
              elemSubmodel_pair_mem hθM hθReg hωθ hEl hc₀N hw₁N,
              c₀, w₁, rfl, by rw [hres_w₁]; exact hqG⟩, hql'⟩
        · rintro ⟨q, ⟨hqP, -, c₀, w₀, rfl, hqG⟩, hql⟩
          have hle_b := ((filler_le_iff_res st.stage hδ n
            (ZFSet.pair_mem_prod.mp hqP).1 (ZFSet.pair_mem_prod.mp hqP).2
            (by simpa [Nat.zero_add] using ha') (by simpa [Nat.zero_add] using hu')).mp
            (by rw [happ'] at hql; exact hql)).1
          rw [hres_eq] at hle_b
          exact ⟨ZFSet.pair c₀ (restrict w₀ δ), hqG, hle_b⟩
      refine ⟨V₀, hV₀m, hV₀X, hV₀c, ?_, ?_⟩
      · intro n x hx hxd hxN hxV
        obtain ⟨G_x, hGxm, hGxel, hGxmb, hGxext⟩ := hIG n x hx hxd hxN hxV
        refine ⟨liftFillerFilter st.stage S' n gm.middleSubmodel G_x,
          hlift_in_W₀ hGxm,
          liftFillerFilter_isElemGeneric st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ
            mp mp' n hGxel,
          fun a ha haN ↦ by
            have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := by ext z; simp [mem_restrict]
            have h0p : (∅ : ZFSet.{u}) ∈ s.base.pool (insert δ δ) :=
              mem_pool.mpr (s.base.empty_valid _)
            have hpN := elemSubmodel_pair_mem (s.ground_sub gm.theta_mem) mp.theta_reg_M
              (omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta) mp.elem.2.2
              haN (empty_mem_N' mp)
            exact ⟨fun ⟨_, _, a', u', he, hmem⟩ ↦ by
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                exact (hGxmb a ha haN).mp (by rwa [hre] at hmem),
              fun hon ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0p⟩, hpN, a, ∅, rfl,
                hre.symm ▸ (hGxmb a ha haN).mpr hon⟩⟩,
          hlift_ext hGxel (by simpa only [Nat.zero_add] using hGxext)⟩
      · intro n k q hqP hqN x hx hxd hxN hxV G_x' hGx'm hGx'el hGx'mb hGx'ext hcomp
          E₀ hE₀m hE₀X hE₀c
        obtain ⟨a_q, ha_q, u_q, hu_q, rfl⟩ := ZFSet.mem_prod.mp hqP
        have hθM := s.ground_sub gm.theta_mem
        have hθReg := mp.theta_reg_M
        have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
        have hEl := mp.elem.2.2
        obtain ⟨ha_qN, hu_qN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hqN
        have hq₀N := elemSubmodel_pair_mem hθM hθReg hωθ hEl ha_qN
          (restrict_mem_elem_wff mp hu_qN hδN)
        have hq₀P := ZFSet.pair_mem_prod.mpr ⟨ha_q, mem_pool.mpr ((mem_pool.mp hu_q).cut hδM)⟩
        let G_x : Set ZFSet.{u} := { p | p ∈ (st.stage.iters n).poset.P ∧ p ∈ G_x' }
        have hGx_el : IsElemGeneric (st.stage.iters n).poset gm.middleSubmodel G_x := by
          have h := restrict_elemGeneric_top (S'.iters n) (S'.cccs n) (ZFSet.mem_insert _ _)
            hθM hθReg mp.aleph1_lt_theta hEl
            (pair_stage_poset_eq (st.stage.iters n) (S'.iters n) (restrict_fillerBooks _ hδ n) ▸
              mp.iterP_mem n)
            (pair_stage_poset_eq (st.stage.iters n) (S'.iters n) (restrict_fillerBooks _ hδ n) ▸
              mp.iterLe_mem n)
            (mp'.iterP_mem n) (mp'.iterLe_mem n) hδN hGx'el
          have hset : { p | p ∈ G_x' ∧ p ∈ (st.stage.iters n).poset.P } = G_x := by
            ext p; simp [G_x, and_comm]
          rw [pair_stage_poset_eq (st.stage.iters n) (S'.iters n)
            (restrict_fillerBooks _ hδ n)] at h
          exact hset ▸ h
        have hGx_m : ∃ g ∈ (s.middle.extend (st.stage.iters 0).poset hG₀).carrier,
            ∀ p, p ∈ G_x ↔ p ∈ g := by
          obtain ⟨g', hg'W, hgx'⟩ := hGx'm
          have hW_eq : (s.middle.extend (st.stage.iters 0).poset hG₀).carrier =
              (s.middle.extend (S'.iters 0).poset hG₀').carrier := hCE₀.symm
          have hPm : (st.stage.iters n).poset.P ∈
              (s.middle.extend (st.stage.iters 0).poset hG₀).carrier :=
            subset_genericExtension _ hG₀.one_mem (st.stage.iters n).poset.P_mem
          exact ⟨g' ∩ (st.stage.iters n).poset.P,
            inter_mem (hW_eq ▸ hg'W) hPm,
            fun p ↦ by rw [ZFSet.mem_inter, ← hgx', and_comm]; rfl⟩
        have hGx_mb : MatchesBase st.stage n gm.middleSubmodel x G_x := fun a ha haN ↦
          (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)).trans
            (hGx'mb a ha haN)
        have hGx_ext : ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            (p ∈ { q | q ∈ (st.stage.iters 0).poset.P ∧ q ∈ G₀' } ↔
              ∃ q ∈ G_x, (st.stage.iters n).poset.Le q (apply (st.stage.emb 0 n).fn p)) := by
          intro p hpP hpN
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
          obtain ⟨hp', hru⟩ := mem_filler_of_mem_base st.stage hδ 0 ha hu
          have h0_iff : ZFSet.pair a u ∈
              { q | q ∈ (st.stage.iters 0).poset.P ∧ q ∈ G₀' } ↔ ZFSet.pair a u ∈ G₀' :=
            and_iff_right hpP
          rw [h0_iff, hGx'ext _ hp' hpN]
          obtain ⟨a', u', happ', ha', hu', hres_eq⟩ :=
            hemb_res 0 n ha (ZFSet.pair_mem_prod.mp hp').2
          rw [hru] at hres_eq
          constructor
          · rintro ⟨r, hrG, hrl⟩
            obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hGx'el.subset r hrG).1
            have hrl_n : (S'.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a' u') := by
              rw [← happ']
              simpa only [Nat.zero_add] using hrl
            have hle_b := ((filler_le_iff_res st.stage hδ n hc₀ hw₀
              (by simpa [Nat.zero_add] using ha') (by simpa [Nat.zero_add] using hu')).mp hrl_n).1
            rw [hres_eq] at hle_b
            exact ⟨ZFSet.pair c₀ (restrict w₀ δ),
              ⟨ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)⟩,
                hGx'el.upward hrG (ZFSet.pair_mem_prod.mpr ⟨hc₀,
                  mem_pool.mpr (((mem_pool.mp hw₀).cut hδM).mono
                    fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩)
                  (restrict_mem_elem_wff mp (elemSubmodel_pair_proj_mem hθM hθReg hEl
                    (hGx'el.subset _ hrG).2).2 hδN |> fun hrwN ↦
                    elemSubmodel_pair_mem hθM hθReg hωθ hEl
                      (elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx'el.subset _ hrG).2).1 hrwN)
                  ((filler_le_iff_res st.stage hδ n hc₀ hw₀ hc₀
                    (mem_pool.mpr (((mem_pool.mp hw₀).cut hδM).mono
                      fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mpr
                    ⟨by rw [((mem_pool.mp hw₀).cut hδM).cut_eq (fun _ z ↦ z)]
                        exact (st.stage.iters n).poset.le_refl _
                          (ZFSet.pair_mem_prod.mpr ⟨hc₀,
                            mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)⟩),
                     fun hδr ↦ (ZFSet.mem_irrefl δ
                       (((mem_pool.mp hw₀).cut hδM).bound hδr)).elim⟩)⟩,
              by simpa only [Nat.zero_add] using hle_b⟩
          · rintro ⟨r, hrG, hrl⟩
            obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hrG.1
            obtain ⟨hr', hwr⟩ := mem_filler_of_mem_base st.stage hδ n hc₀ hw₀
            let D_δ := ZFSet.sep (fun z ↦ ∃ d ∈ (extraZeroLift s c n).P,
              ∃ v ∈ s.base.pool (insert δ δ), z = ZFSet.pair d v ∧
                ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ v) (S'.iters n).poset.P
            have hDδm : D_δ ∈ s.middle.carrier := by
              have _ := (extraZeroLift s c n).P_mem
              have _ := s.base.pool_mem (insert_mem hδM hδM)
              have _ := entries_mem (V := s.middle.carrier) true
              exact sep_mem_of_definable (by zfdef) (S'.iters n).poset.P_mem
            have hDδd : (S'.iters n).poset.IsDense D_δ := fun z hz ↦ by
              obtain ⟨d, hd, v, hv, rfl⟩ := ZFSet.mem_prod.mp hz
              by_cases hdv : δ ∈ dom v
              · obtain ⟨e, he⟩ := mem_dom.mp hdv
                exact ⟨ZFSet.pair d v, ZFSet.mem_sep.mpr ⟨hz, d, hd, v, hv, rfl,
                  e, apply_eq_of_mem (mem_pool.mp hv).fn he ▸ (mem_pool.mp hv).entry hdv, he⟩,
                  (S'.iters n).poset.le_refl _ hz⟩
              · have hvδ : v ∈ s.base.pool δ := mem_pool.mpr ⟨(mem_pool.mp hv).mem,
                  fun w hw ↦ by
                    obtain ⟨k, e, rfl⟩ := (mem_pool.mp hv).fn.1 w hw
                    have hkm := (mem_pool.mp hv).bound (mem_dom.mpr ⟨e, hw⟩)
                    rcases ZFSet.mem_insert_iff.mp hkm with rfl | hkδ
                    · exact (hdv (mem_dom.mpr ⟨e, hw⟩)).elim
                    · exact ZFSet.pair_mem_prod.mpr
                        ⟨(st.stage.iters n).sub hkδ,
                         (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub hw)).2⟩,
                  (mem_pool.mp hv).fn,
                  fun k hk ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hv).bound hk)).elim
                    (fun h ↦ (hdv (h ▸ hk)).elim) id,
                  (mem_pool.mp hv).pattern⟩
                let v₁ := insert (ZFSet.pair δ dummyEntry.{u}) v
                have hv₁ := insert_pool_succ hδ hvδ dummyEntry_mem
                have hres₁ : restrict v₁ δ = v := restrict_insert_pool hvδ
                refine ⟨ZFSet.pair d v₁,
                  ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hv₁⟩,
                    d, hd, v₁, hv₁, rfl, dummyEntry.{u}, dummyEntry_mem, ZFSet.mem_insert _ _⟩,
                  (filler_le_iff_res st.stage hδ n hd hv₁ hd hv).mpr
                    ⟨by rw [hres₁, (mem_pool.mp hvδ).cut_eq (fun _ z ↦ z)]
                        exact (st.stage.iters n).poset.le_refl _
                          (ZFSet.pair_mem_prod.mpr ⟨hd, hvδ⟩),
                     fun h ↦ (hdv h).elim⟩⟩
            have hDδH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDδm
              (hEl.1 (mp'.iterP_mem n)) ZFSet.sep_subset
            have hDδN : D_δ ∈ gm.middleSubmodel := by
              have hfm : Tools.HThetaFormula s.middle.carrier θ fun ρ ↦
                  ∀ z ∈ heredCardLtIn s.middle.carrier θ, z ∈ ρ 0 ↔
                    z ∈ ρ 1 ∧ ∃ d ∈ ρ 2, ∃ v ∈ heredCardLtIn s.middle.carrier θ,
                      z = ZFSet.pair d v ∧
                      ∃ y ∈ heredCardLtIn s.middle.carrier θ, ZFSet.pair (ρ 3) y ∈ v :=
                Tools.HThetaFormula.all (Tools.HThetaFormula.iff
                  (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
                  ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
                    (Tools.HThetaFormula.bex hθM hθReg.1 3
                      (Tools.HThetaFormula.ex
                        ((Tools.HThetaFormula.eq (Tools.HThetaTerm.var 2)
                            (Tools.HThetaTerm.pair hθM hθReg hωθ
                              (Tools.HThetaTerm.var 1) (Tools.HThetaTerm.var 0))).and
                          (Tools.HThetaFormula.ex
                            (Tools.HThetaFormula.mem
                              (Tools.HThetaTerm.pair hθM hθReg hωθ
                                (Tools.HThetaTerm.var 7) (Tools.HThetaTerm.var 0))
                              (Tools.HThetaTerm.var 1))))))))
              obtain ⟨D', hD'N, hD'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
                (l := [(S'.iters n).poset.P, (extraZeroLift s c n).P, δ])
                (by simp [mp'.iterP_mem n, mp.baseP_mem n, hδN])
                ⟨(S'.iters n).poset.P, mp'.iterP_mem n⟩
                ⟨D_δ, hDδH, fun z _ ↦ by
                  dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
                  refine and_congr_right fun hzP ↦ ?_
                  obtain ⟨d₀, hd₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp hzP
                  have hzH := heredCardLtIn_isTransitive hθM hθReg.1 _
                    (hEl.1 (mp'.iterP_mem n)) hzP
                  have hv₀H := heredCardLtIn_isTransitive hθM hθReg.1 _
                    (heredCardLtIn_isTransitive hθM hθReg.1 _ hzH
                      (ZFSet.mem_pair.mpr (.inr rfl)))
                    (ZFSet.mem_pair.mpr (.inr rfl))
                  constructor
                  · rintro ⟨d, hd, v, _, he, e, _, hδe⟩
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                    have heH := heredCardLtIn_isTransitive hθM hθReg.1 _
                      (heredCardLtIn_isTransitive hθM hθReg.1 _
                        (heredCardLtIn_isTransitive hθM hθReg.1 _ hv₀H hδe)
                        (ZFSet.mem_pair.mpr (.inr rfl)))
                      (ZFSet.mem_pair.mpr (.inr rfl))
                    exact ⟨d₀, hd₀, v₀, hv₀H, rfl, e, heH, hδe⟩
                  · rintro ⟨d, hd, v, _, he, e, _, hδe⟩
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                    exact ⟨d₀, hd₀, v₀, hv₀, rfl, e,
                      apply_eq_of_mem (mem_pool.mp hv₀).fn hδe ▸
                        (mem_pool.mp hv₀).entry (mem_dom.mpr ⟨e, hδe⟩), hδe⟩⟩
              have hEq : D' = D_δ := ZFSet.ext fun z ↦ by
                by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
                · have h := hD'R z hz; dsimp only [envCons, envOfList] at h
                  rw [h, ZFSet.mem_sep]
                  refine and_congr_right fun hzP ↦ ?_
                  obtain ⟨d₀, hd₀, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp hzP
                  have hzH := heredCardLtIn_isTransitive hθM hθReg.1 _
                    (hEl.1 (mp'.iterP_mem n)) hzP
                  have hv₀H := heredCardLtIn_isTransitive hθM hθReg.1 _
                    (heredCardLtIn_isTransitive hθM hθReg.1 _ hzH
                      (ZFSet.mem_pair.mpr (.inr rfl)))
                    (ZFSet.mem_pair.mpr (.inr rfl))
                  constructor
                  · rintro ⟨d, hd, v, _, he, e, _, hδe⟩
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                    exact ⟨d₀, hd₀, v₀, hv₀, rfl, e,
                      apply_eq_of_mem (mem_pool.mp hv₀).fn hδe ▸
                        (mem_pool.mp hv₀).entry (mem_dom.mpr ⟨e, hδe⟩), hδe⟩
                  · rintro ⟨d, hd, v, _, he, e, _, hδe⟩
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                    have heH := heredCardLtIn_isTransitive hθM hθReg.1 _
                      (heredCardLtIn_isTransitive hθM hθReg.1 _
                        (heredCardLtIn_isTransitive hθM hθReg.1 _ hv₀H hδe)
                        (ZFSet.mem_pair.mpr (.inr rfl)))
                      (ZFSet.mem_pair.mpr (.inr rfl))
                    exact ⟨d₀, hd₀, v₀, hv₀H, rfl, e, heH, hδe⟩
                · exact ⟨fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _
                      (hEl.1 hD'N) h)).elim,
                    fun h ↦ (hz (heredCardLtIn_isTransitive hθM hθReg.1 _ hDδH h)).elim⟩
              exact hEq ▸ hD'N
            obtain ⟨z₀, hz₀G, hz₀D⟩ := hGx'el.meets_dense D_δ hDδN hDδd
            obtain ⟨-, d₀, hd₀, v₀, hv₀, rfl, e₀, -, hδe₀⟩ := ZFSet.mem_sep.mp hz₀D
            obtain ⟨z₁, hz₁G, hz₁z₀, hz₁r⟩ := hGx'el.directed hz₀G hrG.2
            obtain ⟨d₁, hd₁, v₁, hv₁, rfl⟩ := ZFSet.mem_prod.mp (hGx'el.subset _ hz₁G).1
            have hδv₁ : δ ∈ dom v₁ :=
              ((filler_le_iff_res st.stage hδ n hd₁ hv₁ hd₀ hv₀).mp hz₁z₀).2
                (mem_dom.mpr ⟨e₀, hδe₀⟩)
            have hle_c := ((filler_le_iff_res st.stage hδ n hd₁ hv₁ hc₀
              (ZFSet.pair_mem_prod.mp hr').2).mp hz₁r).1
            rw [hwr] at hle_c
            exact ⟨ZFSet.pair d₁ v₁, hz₁G, by
              have hle_n : (S'.iters n).poset.Le (ZFSet.pair d₁ v₁)
                  (apply (S'.emb 0 n).fn (ZFSet.pair a u)) := by
                rw [happ']
                exact (filler_le_iff_res st.stage hδ n hd₁ hv₁
                  (by simpa [Nat.zero_add] using ha') (by simpa [Nat.zero_add] using hu')).mpr
                  ⟨hle_c.trans (by rw [hres_eq]; simpa only [Nat.zero_add] using hrl),
                   fun _ ↦ hδv₁⟩
              simpa only [Nat.zero_add] using hle_n⟩
        have hcomp_b : ∀ r ∈ G_x,
            (st.stage.iters (n + k)).poset.Compat (apply (st.stage.emb n k).fn r)
              (ZFSet.pair a_q (restrict u_q δ)) := by
          intro r hrG
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hrG.1
          obtain ⟨hr', hru⟩ := mem_filler_of_mem_base st.stage hδ n ha hu
          obtain ⟨a', u', happ', ha', hu', hres_eq⟩ :=
            hemb_res n k ha (ZFSet.pair_mem_prod.mp hr').2
          have hc := hcomp _ hrG.2
          rw [happ'] at hc
          have h := (filler_compat_iff_res st.stage hδ (n + k) ha' hu' ha_q hu_q).mp hc
          rwa [hres_eq, hru] at h
        obtain ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, G_xy, hGxym, hGxyel, hGxymb, hGxyext, hqxy,
          hnk⟩ := hEE n k (ZFSet.pair a_q (restrict u_q δ)) hq₀P hq₀N x hx hxd hxN hxV
            G_x hGx_m hGx_el hGx_mb
              (fun p hp hpN ↦ by simpa only [Nat.zero_add] using hGx_ext p hp hpN)
              hcomp_b E₀ hE₀m hE₀X hE₀c
        refine ⟨y, hy, hyd, hyE, hyN, hyV, hdisj,
          liftFillerFilter st.stage S' (n + k) gm.middleSubmodel G_xy,
          hlift_in_W₀ hGxym,
          liftFillerFilter_isElemGeneric st.stage hδ hδ0 hkind_fn hanswers_top hbook_δ
            mp mp' (n + k) hGxyel,
          fun a ha haN ↦ by
            have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := by ext z; simp [mem_restrict]
            have h0p : (∅ : ZFSet.{u}) ∈ s.base.pool (insert δ δ) :=
              mem_pool.mpr (s.base.empty_valid _)
            have hpN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN (empty_mem_N' mp)
            exact ⟨fun ⟨_, _, a', u', he, hmem⟩ ↦ by
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                exact (hGxymb a ha haN).mp (by rwa [hre] at hmem),
              fun hon ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0p⟩, hpN, a, ∅, rfl,
                hre.symm ▸ (hGxymb a ha haN).mpr hon⟩⟩,
          (fun p hp hpN ↦ by
            simpa only [Nat.zero_add] using
              hlift_ext hGxyel
                (fun p' hp' hp'N ↦ by simpa only [Nat.zero_add] using hGxyext p' hp' hp'N)
                p hp hpN),
          ⟨hqP, hqN, a_q, u_q, rfl, hqxy⟩,
          ?_⟩
        intro p hpP hpN
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
        obtain ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
        have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
          (restrict_mem_elem_wff mp huN hδN)
        have hprP := ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut hδM)⟩
        obtain ⟨a', u', happ', ha', hu', hres_eq⟩ := hemb_res n k ha hu
        constructor
        · intro hpG
          have hrg : ZFSet.pair a (restrict u δ) ∈ G_x :=
            ⟨hprP, hGx'el.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha,
              mem_pool.mpr (((mem_pool.mp hu).cut hδM).mono
                fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩) hprN
              ((filler_le_iff_res st.stage hδ n ha hu ha
                (mem_pool.mpr (((mem_pool.mp hu).cut hδM).mono
                  fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mpr
                ⟨by rw [((mem_pool.mp hu).cut hδM).cut_eq (fun _ z ↦ z)]
                    exact (st.stage.iters n).poset.le_refl _ hprP,
                 fun hδr ↦ (ZFSet.mem_irrefl δ (((mem_pool.mp hu).cut hδM).bound hδr)).elim⟩)⟩
          obtain ⟨r, hrG, hrl⟩ := (hnk _ hprP hprN).mp hrg
          obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hGxyel.subset _ hrG).1
          let w₁ := insert (ZFSet.pair δ dummyEntry.{u}) w₀
          have hw₁ := insert_pool_succ hδ hw₀ dummyEntry_mem
          have hres_w₁ : restrict w₁ δ = w₀ := restrict_insert_pool hw₀
          have hδw₁ : δ ∈ dom w₁ := mem_dom.mpr ⟨dummyEntry.{u}, ZFSet.mem_insert _ _⟩
          have hw₁N := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
            (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN
              (elemSubmodel_pair_mem hθM hθReg hωθ hEl
                (elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, empty_mem_N' mp⟩
                  (zfNat_mem_omega 0)) (empty_mem_N' mp)))
            (elemSubmodel_pair_proj_mem hθM hθReg hEl (hGxyel.subset _ hrG).2).2
          have hc₀N := (elemSubmodel_pair_proj_mem hθM hθReg hEl (hGxyel.subset _ hrG).2).1
          exact ⟨ZFSet.pair c₀ w₁,
            ⟨ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₁⟩,
              elemSubmodel_pair_mem hθM hθReg hωθ hEl hc₀N hw₁N,
              c₀, w₁, rfl, hres_w₁.symm ▸ hrG⟩,
            by rw [happ']
               exact (filler_le_iff_res st.stage hδ (n + k) hc₀ hw₁ ha' hu').mpr
                 ⟨by rw [hres_w₁, hres_eq]; exact hrl, fun _ ↦ hδw₁⟩⟩
        · rintro ⟨q', ⟨hq'P, -, c₀, w₀, rfl, hq'G⟩, hq'l⟩
          have hle_b := ((filler_le_iff_res st.stage hδ (n + k)
            (ZFSet.pair_mem_prod.mp hq'P).1 (ZFSet.pair_mem_prod.mp hq'P).2 ha' hu').mp
            (happ' ▸ hq'l)).1
          rw [hres_eq] at hle_b
          have hrg := (hnk _ hprP hprN).mpr ⟨ZFSet.pair c₀ (restrict w₀ δ), hq'G, hle_b⟩
          -- Lift `hrg : (a, restrict u δ) ∈ G_x` back to `(a, u) ∈ G_x'`!
          let D := ZFSet.sep (fun r ↦ (S'.iters n).poset.Le r (ZFSet.pair a u) ∨
            ¬ (S'.iters n).poset.Compat r (ZFSet.pair a u)) (S'.iters n).poset.P
          have hDm : D ∈ s.middle.carrier := by
            have _ : ZFSet.pair a u ∈ s.middle.carrier :=
              TransitiveModel.trans (S'.iters n).poset.P_mem hpP
            exact sep_mem_of_definable
              (by zfdef [CapturePatterns.le_def (S'.iters n).poset,
                compat_def (S'.iters n).poset]) (S'.iters n).poset.P_mem
          have hDd : (S'.iters n).poset.IsDense D := fun r hr ↦ by
            by_cases hc : (S'.iters n).poset.Compat r (ZFSet.pair a u)
            · obtain ⟨w, hw, hwr, hwp⟩ := hc
              exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, (S'.iters n).poset.le_refl r hr⟩
          have hDH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDm (hEl.1 (mp'.iterP_mem n))
            ZFSet.sep_subset
          have hDN : D ∈ gm.middleSubmodel := by
            have hfm := Tools.HThetaFormula.all (Tools.HThetaFormula.iff
              (Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
              ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 2)).and
                ((Tools.HThetaFormula.mem
                    (Tools.HThetaTerm.pair hθM hθReg hωθ
                      (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 4))
                    (Tools.HThetaTerm.var 3)).or
                  (Tools.HThetaFormula.not (Tools.HThetaFormula.ex
                    ((Tools.HThetaFormula.mem (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 3)).and
                      ((Tools.HThetaFormula.mem
                          (Tools.HThetaTerm.pair hθM hθReg hωθ
                            (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 1))
                          (Tools.HThetaTerm.var 4)).and
                        (Tools.HThetaFormula.mem
                          (Tools.HThetaTerm.pair hθM hθReg hωθ
                            (Tools.HThetaTerm.var 0) (Tools.HThetaTerm.var 5))
                          (Tools.HThetaTerm.var 4)))))))))
            obtain ⟨D', hD'N, hD'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
              (l := [(S'.iters n).poset.P, (S'.iters n).poset.le, ZFSet.pair a u])
              (by simp [mp'.iterP_mem n, mp'.iterLe_mem n, hpN])
              ⟨(S'.iters n).poset.P, mp'.iterP_mem n⟩
              ⟨D, hDH, fun r _ ↦ by
                dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
                refine and_congr_right fun _ ↦ or_congr_right (not_congr ?_)
                exact ⟨fun ⟨w, hw, h1, h2⟩ ↦ ⟨w,
                    heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 (mp'.iterP_mem n)) hw,
                    hw, h1, h2⟩,
                  fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩⟩⟩
            have hEq : D' = D := ZFSet.ext fun r ↦ by
              by_cases hr : r ∈ heredCardLtIn s.middle.carrier θ
              · have h := hD'R r hr; dsimp only [envCons, envOfList] at h
                rw [h, ZFSet.mem_sep]
                refine and_congr_right fun _ ↦ or_congr_right (not_congr ?_)
                exact ⟨fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩,
                  fun ⟨w, hw, h1, h2⟩ ↦ ⟨w,
                    heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 (mp'.iterP_mem n)) hw,
                    hw, h1, h2⟩⟩
              · exact ⟨fun h ↦ (hr (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hD'N) h)).elim,
                  fun h ↦ (hr (heredCardLtIn_isTransitive hθM hθReg.1 _ hDH h)).elim⟩
            exact hEq ▸ hD'N
          obtain ⟨r, hrG, hrD⟩ := hGx'el.meets_dense D hDN hDd
          rcases (ZFSet.mem_sep.mp hrD).2 with hrl | hnc
          · exact hGx'el.upward hrG hpP hpN hrl
          · exfalso
            obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'el.subset _ hrG).1
            obtain ⟨z, hzG, hzr, hzp⟩ := hGx'el.directed hrG hrg.2
            have hcb := (filler_compat_iff_res st.stage hδ n hb hv ha
              (mem_pool.mpr (((mem_pool.mp hu).cut hδM).mono
                fun _ h ↦ ZFSet.mem_insert_of_mem _ h))).mp
              ⟨z, (hGx'el.subset _ hzG).1, hzr, hzp⟩
            rw [((mem_pool.mp hu).cut hδM).cut_eq (fun _ z ↦ z)] at hcb
            exact hnc ((filler_compat_iff_res st.stage hδ n hb hv ha hu).mpr hcb) }

end TopologyByExample.Forcing.CaptureWideModels
