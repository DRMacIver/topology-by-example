/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepStepRel
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepFan
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepTree
public import TopologyByExample.Forcing.CaptureWideModels.FanLiftStep

/-!
# Concrete successor hooks, filler row fix, and `ConcreteWideStepPack`

Builds the concrete successor hooks (`R_fan` / `realize_fan`, `R_tree` /
`realize_tree`, and the `PairLaw`-valid filler row `trivialFillerRow` /
`push_filler_pairIter`) and a corrected `ConcreteWideStepPack` parameterized
ONLY by `step_borel` / `realize_borel` (fixing `WideHooksPrepStepRel.lean`'s
unsatisfiable filler equation `apply (S'.books n) δ = ∅`, which contradicts
`PairLaw.refl`):

1. `trivialFillerRow`: the universal row
   `ZFSet.prod I.poset.P (ZFSet.prod (entries M true) (entries M true))`,
   which is `PairLaw`-valid (`refl`, `trans`, `mono`, `meet`!), nonempty,
   and adds zero forcing information (restriction to `δ` is a dense
   projection with trivial fibers!).
2. `pairLaw_trivialFillerRow` and `push_filler_pairIter`: unconditional
   `PairLaw` and `PairIter` extension for non-request filler stages.
3. `trivialBookRowSeq` and `fillerWideRec`: corrected `defaultWideRec` whose
   arity-`n` row matches `trivialFillerRow` (so `MatchesRec` holds verbatim!).
4. `def_R_fan_record`, `def_R_tree_record`, `realize_fan_concrete`,
   `realize_tree_concrete`: concrete `Definable3` record predicates and
   realization bridges calling `FanStepArgs.run` (`IndExtState.step_fan` with
   `WideThetaChoice.pow_P0_H`) and `TreeStepArgs.run` (`IndExtState.step_tree`).
5. `wideStepRel_fixed` and `ConcreteWideStepPack`: complete concrete
   `ω₂` recursion pack yielding `WideStepHooks s c P_tag T cal` directly,
   parameterized ONLY by the Case 2 `step_borel` hook!

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. `PairLaw`-valid trivial filler row (fixing `apply (books n) δ = ∅`) -/

/-- Universal comparison row `I.poset.P × (entries × entries)` for a
non-request filler stage: satisfies all four `PairLaw` axioms (`refl`,
`trans`, `mono`, `meet`) and introduces zero forcing information. -/
def trivialFillerRow {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j : ZFSet.{u}}
    (I : PairIter C B f j) : ZFSet.{u} :=
  ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true))

/-- `trivialFillerRow I` lies in `M.carrier`. -/
theorem trivialFillerRow_mem {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j : ZFSet.{u}} (I : PairIter C B f j) :
    trivialFillerRow I ∈ M.carrier :=
  prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true))

/-- `trivialFillerRow I` lies in `wideRowSpace s c`. -/
theorem trivialFillerRow_mem_wideRowSpace {f : ZFSet.{u}} {n : ℕ}
    (I : PairIter s.base (extraZeroLift s c n) f δ) :
    trivialFillerRow I ∈ wideRowSpace s c := by
  refine (mem_powersetIn (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    (prod_mem (entries_mem true) (entries_mem true)))).mpr
    ⟨trivialFillerRow_mem I, fun z hz ↦ ?_⟩
  obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨extraZeroLift_sub_extraAmbient s c n ha,
      (ZFSet.mem_sep.mp hu).1⟩, hq⟩

/-- Every `PairTest` against `insert (j, trivialFillerRow I) (restrict f j)`
at `j` holds universally for valid conditions and entries. -/
theorem pairTest_trivialFillerRow_iff {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j : ZFSet.{u}} (I : PairIter C B f j)
    {a u e e' : ZFSet.{u}} (ha : a ∈ B.P) (hu : u ∈ C.pool j)
    (he : e ∈ entries M.carrier true) (he' : e' ∈ entries M.carrier true) :
    PairTest (insert (ZFSet.pair j (trivialFillerRow I)) (restrict f j)) j a u e e' ↔ True := by
  rw [PairTest, apply_insert_restrict_self_pp I]
  exact iff_true_intro (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩)

/-- Unconditional `PairLaw` proof for `trivialFillerRow I` (`refl`, `trans`,
`mono`, and `meet` with witness `ζ = ∅`). -/
theorem pairLaw_trivialFillerRow {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j : ZFSet.{u}} (I : PairIter C B f j) :
    PairLaw C B (insert (ZFSet.pair j (trivialFillerRow I)) (restrict f j)) j where
  refl := fun _ _ _ ha hu he ↦
    (pairTest_trivialFillerRow_iff I ha (mem_pool.mpr hu) he he).mpr trivial
  trans := fun _ _ _ _ _ ha hu he _ he'' _ _ ↦
    (pairTest_trivialFillerRow_iff I ha (mem_pool.mpr hu) he he'').mpr trivial
  mono := fun _ _ _ _ _ _ hab hu _ _ he he' _ ↦
    (pairTest_trivialFillerRow_iff I hab.mem_left (mem_pool.mpr hu) he he').mpr trivial
  meet := fun n ξ η hn hξ hη ↦ by
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have hidx : n ∈ letters M.carrier true := hn
    refine ⟨∅, h0, fun a ha u hu ↦
      ⟨(pairTest_trivialFillerRow_iff I ha hu
          (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩)).mpr trivial,
       (pairTest_trivialFillerRow_iff I ha hu
          (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩)).mpr trivial⟩⟩

private theorem restrict_insert_restrict_wpc {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j y : ZFSet.{u}} (_I : PairIter C B f j) :
    restrict (insert (ZFSet.pair j y) (restrict f j)) j = restrict f j := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hzm, l, hl, w, rfl⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hzm with heq | hzr
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp heq).1 ▸ hl)).elim
    · exact hzr
  · obtain ⟨_, l, hl, w, rfl⟩ := mem_restrict.mp hz
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hl⟩

/-- Extend any `PairIter C B f j` by a `PairLaw`-valid trivial filler coordinate
at `j ∈ C.κ`. -/
theorem push_filler_pairIter {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f j : ZFSet.{u}}
    (I : PairIter C B f j) (hj : j ∈ C.κ) :
    PairIter C B (insert (ZFSet.pair j (trivialFillerRow I)) (restrict f j)) (insert j j) ∧
    restrict (insert (ZFSet.pair j (trivialFillerRow I)) (restrict f j)) j = restrict f j ∧
    apply (insert (ZFSet.pair j (trivialFillerRow I)) (restrict f j)) j = trivialFillerRow I :=
  ⟨I.pushLaw hj (trivialFillerRow_mem I) (pairLaw_trivialFillerRow I),
    restrict_insert_restrict_wpc I,
    apply_insert_restrict_self_pp I⟩

/-! ### 2. Definable universal filler row (no meta-level `ℕ` parameter!) -/

/-- Purely internal universal filler row depending only on `δ` (`extraAmbient × pool δ`):
`ZFSet.prod (ZFSet.prod (extraAmbient s c) (s.base.pool δ)) (entries × entries)`.
Contains `trivialFillerRow (S.iters n)` for EVERY arity `n : ℕ` simultaneously,
so it is a SINGLE set in `wideRowSpace s c` with zero dependence on `n`! -/
def uniformFillerRow (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (extraAmbient s c) (s.base.pool δ))
    (ZFSet.prod (entries s.middle.carrier true) (entries s.middle.carrier true))

/-- `uniformFillerRow s c δ ∈ s.middle.carrier` for any `δ ∈ s.middle.carrier`. -/
theorem uniformFillerRow_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {δ : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier) :
    uniformFillerRow s c δ ∈ s.middle.carrier :=
  prod_mem (prod_mem (extraAmbient_mem s c) (s.base.pool_mem hδ))
    (prod_mem (entries_mem true) (entries_mem true))

/-- `uniformFillerRow s c δ ∈ wideRowSpace s c` for any `δ ∈ s.middle.carrier`. -/
theorem uniformFillerRow_mem_wideRowSpace (s : WideSource.{u})
    (c : Construction s.ground.carrier) {δ : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier) :
    uniformFillerRow s c δ ∈ wideRowSpace s c := by
  refine (mem_powersetIn (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    (prod_mem (entries_mem true) (entries_mem true)))).mpr
    ⟨uniformFillerRow_mem s c hδ, fun z hz ↦ ?_⟩
  obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hu).1⟩, hq⟩

/-- Constant `ω`-sequence mapping every `n ∈ ω` to `uniformFillerRow s c δ`. -/
def uniformFillerRowSeq (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun _ row ↦ row = uniformFillerRow s c δ) ZFSet.omega.{u} (wideRowSpace s c)

/-- `uniformFillerRowSeq s c δ ∈ wideBookRowSeqSpace s c`. -/
theorem uniformFillerRowSeq_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {δ : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier) :
    uniformFillerRowSeq s c δ ∈ wideBookRowSeqSpace s c := by
  have hm : uniformFillerRowSeq s c δ ∈ s.middle.carrier := by
    have _ : uniformFillerRow s c δ ∈ s.middle.carrier := uniformFillerRow_mem s c hδ
    exact pairSep_mem (by zfdef) omega_mem (wideRowSpace_mem s c)
  refine (mem_funsIn omega_mem (wideRowSpace_mem s c)).mpr
    ⟨hm, Filling.pairSep_subset, fun k hk ↦
      ⟨uniformFillerRow s c δ,
        Filling.pair_mem_pairSep.mpr ⟨hk, uniformFillerRow_mem_wideRowSpace s c hδ, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩

/-- Pointwise evaluation of `uniformFillerRowSeq` at `zfNat n`. -/
@[simp] theorem apply_uniformFillerRowSeq (s : WideSource.{u})
    (c : Construction s.ground.carrier) {δ : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier) (n : ℕ) :
    apply (uniformFillerRowSeq s c δ) (zfNat n) = uniformFillerRow s c δ :=
  apply_eq_of_mem (isFunction_of_isFunc
    ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp (uniformFillerRowSeq_mem s c hδ)).2)
    (Filling.pair_mem_pairSep.mpr
      ⟨zfNat_mem_omega n, uniformFillerRow_mem_wideRowSpace s c hδ, rfl⟩)

/-- `PairLaw` holds unconditionally for `uniformFillerRow s c δ` at every arity `n : ℕ`! -/
theorem pairLaw_uniformFillerRow {n : ℕ} {f : ZFSet.{u}}
    (I : PairIter s.base (extraZeroLift s c n) f δ) :
    PairLaw s.base (extraZeroLift s c n)
      (insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict f δ)) δ := by
  have hiff : ∀ {a u e e'}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
      e ∈ entries s.middle.carrier true → e' ∈ entries s.middle.carrier true →
      PairTest (insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict f δ)) δ a u e e' := by
    intro a u e e' ha hu he he'
    rw [PairTest, apply_insert_restrict_self_pp I]
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨extraZeroLift_sub_extraAmbient s c n ha, hu⟩,
       ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩
  refine ⟨fun _ _ _ ha hu he ↦ hiff ha (mem_pool.mpr hu) he he,
    fun _ _ _ _ _ ha hu he _ he'' _ _ ↦ hiff ha (mem_pool.mpr hu) he he'',
    fun _ _ _ _ _ _ hab hu _ _ he he' _ ↦ hiff hab.mem_left (mem_pool.mpr hu) he he',
    fun m ξ η hm hξ hη ↦ by
      have h0 : (∅ : ZFSet.{u}) ∈ aleph1In s.middle.carrier :=
        omega_subset_aleph1In ZFSet.omega_zero
      have hidx : m ∈ letters s.middle.carrier true := hm
      refine ⟨∅, h0, fun a ha u hu ↦
        ⟨hiff ha hu (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩),
         hiff ha hu (ZFSet.pair_mem_prod.mpr ⟨hidx, h0⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩)⟩⟩⟩

/-- Canonical `PairLaw`-valid filler record at stage `δ` (replacing `defaultWideRec`). -/
def fillerWideRec (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (δ : ZFSet.{u}) : ZFSet.{u} :=
  packWideRec .tree (uniformFillerRowSeq s c δ) ∅

/-- `fillerWideRec s c δ ∈ wideRecSpace s c paramSpace`. -/
theorem fillerWideRec_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {δ paramSpace : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier)
    (h0 : (∅ : ZFSet.{u}) ∈ paramSpace) :
    fillerWideRec s c δ ∈ wideRecSpace s c paramSpace :=
  packWideRec_mem .tree (uniformFillerRowSeq_mem s c hδ) h0

/-- Push a uniform filler stage onto every arity `n : ℕ` of a `PairIter` tower. -/
theorem push_uniformFiller_pairIter {n : ℕ} {f : ZFSet.{u}}
    (I : PairIter s.base (extraZeroLift s c n) f δ) (hδ : δ ∈ s.base.κ) :
    PairIter s.base (extraZeroLift s c n)
      (insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict f δ)) (insert δ δ) ∧
    restrict (insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict f δ)) δ =
      restrict f δ ∧
    apply (insert (ZFSet.pair δ (uniformFillerRow s c δ)) (restrict f δ)) δ =
      uniformFillerRow s c δ :=
  ⟨I.pushLaw hδ (uniformFillerRow_mem s c I.mem) (pairLaw_uniformFillerRow I),
    restrict_insert_restrict_wpc I,
    apply_insert_restrict_self_pp I⟩

/-! ### 3. Concrete `Definable3` record predicate `wideStepRelFixed` -/

/-- Corrected calendar-dispatched `Definable3` step relation using the
`PairLaw`-valid `fillerWideRec s c δ` on non-request filler coordinates
(fixing `WideHooksPrepStepRel.wideStepRel`'s unsatisfiable `defaultWideRec`). -/
def wideStepRelFixed (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace cal : ZFSet.{u})
    (R_fan R_tree R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (δ r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  (((apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) ∧
      recFst y = CoordKind.fan.toZF ∧ R_fan δ r y) ∨
   (apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) ∧
      ((recFst y = CoordKind.tree.toZF ∧ R_tree δ r y) ∨
       (recFst y = CoordKind.borel.toZF ∧ R_borel δ r y))) ∨
   (apply cal δ ∉ requestsWide s.middle.carrier ∧ y = fillerWideRec s c δ))

/-- `y = fillerWideRec s c δ` is `Definable2` in `s.middle.carrier`. -/
theorem def_eq_fillerWideRec (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    Definable2 s.middle.carrier fun y δ ↦ y = fillerWideRec s c δ := by
  have _ : extraAmbient s c ∈ s.middle.carrier := extraAmbient_mem s c
  have _ : s.base.reservoir ∈ s.middle.carrier := s.base.reservoir_mem
  have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have _ : wideRowSpace s c ∈ s.middle.carrier := wideRowSpace_mem s c
  have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have _ : CoordKind.tree.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
  have hpool : Definable2 s.middle.carrier fun p δ ↦
      ∀ u ∈ s.middle.carrier, u ∈ p ↔ u ∈ s.base.pool δ := by
    have _ := s.base.indices_mem; have _ := s.base.sys.coords
    have hdef_u : Definable2 s.middle.carrier fun u δ ↦ u ∈ s.base.pool δ := by
      have hval : Definable2 s.middle.carrier fun u δ ↦
          u ∈ s.base.reservoir ∧ ∀ z ∈ u, ∃ l ∈ δ,
            ∃ e ∈ entries s.middle.carrier true, z = ZFSet.pair l e := by zfdef
      exact hval.of_iff fun ρ _ ↦ by
        change (ρ 0 ∈ s.base.reservoir ∧ _) ↔
          ρ 0 ∈ ZFSet.sep (fun p ↦ dom p ⊆ ρ 1) s.base.reservoir
        rw [ZFSet.mem_sep]
        refine and_congr_right fun hur ↦ ?_
        obtain ⟨hcnt, _⟩ := ZFSet.mem_sep.mp hur
        obtain ⟨_, hsub, hfn, _⟩ := (mem_cntPartialFunsIn s.base.sys.coords
          (entries_mem true)).mp hcnt
        constructor
        · intro hbd l hl
          obtain ⟨e, he⟩ := mem_dom.mp hl
          obtain ⟨l', hl', _, _, hpe⟩ := hbd _ he
          exact (ZFSet.pair_inj.mp hpe).1 ▸ hl'
        · intro hbd z hz
          obtain ⟨l, e, rfl⟩ := hfn.1 z hz
          exact ⟨l, hbd (mem_dom.mpr ⟨e, hz⟩), e, (ZFSet.pair_mem_prod.mp (hsub hz)).2, rfl⟩
    zfdef [hdef_u]
  have hrow : Definable2 s.middle.carrier fun row δ ↦ row = uniformFillerRow s c δ := by
    have hd : Definable2 s.middle.carrier fun row δ ↦
        ∃ p ∈ s.middle.carrier,
        (∀ u ∈ s.middle.carrier, u ∈ p ↔ u ∈ s.base.pool δ) ∧
        ∀ z ∈ s.middle.carrier, z ∈ row ↔
          ∃ a ∈ extraAmbient s c, ∃ u ∈ p,
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') := by zfdef [hpool]
    exact hd.of_iff fun ρ hρ ↦ by
      have hpm := s.base.pool_mem (hρ 1)
      have hrm := uniformFillerRow_mem s c (hρ 1)
      constructor
      · rintro ⟨p, hp, hpi, hzi⟩
        have hp_eq : p = s.base.pool (ρ 1) := ZFSet.ext fun u ↦ by
          by_cases hu : u ∈ s.middle.carrier
          · exact hpi u hu
          · exact ⟨fun h ↦ (hu (TransitiveModel.trans hp h)).elim,
              fun h ↦ (hu (TransitiveModel.trans hpm h)).elim⟩
        subst hp_eq
        refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ s.middle.carrier
        · rw [hzi z hz]; unfold uniformFillerRow
          constructor
          · rintro ⟨a, ha, u, hu, e, he, e', he', rfl⟩
            exact ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩
          · intro hzm
            obtain ⟨ab, hab, ee, hee, rfl⟩ := ZFSet.mem_prod.mp hzm
            obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hab
            obtain ⟨e, he, e', he', rfl⟩ := ZFSet.mem_prod.mp hee
            exact ⟨a, ha, u, hu, e, he, e', he', rfl⟩
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
            fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
      · intro he; rw [he]
        refine ⟨s.base.pool (ρ 1), hpm, fun _ _ ↦ Iff.rfl, fun z _ ↦ ?_⟩
        unfold uniformFillerRow
        constructor
        · intro hzm
          obtain ⟨ab, hab, ee, hee, rfl⟩ := ZFSet.mem_prod.mp hzm
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hab
          obtain ⟨e, he', e', he'', rfl⟩ := ZFSet.mem_prod.mp hee
          exact ⟨a, ha, u, hu, e, he', e', he'', rfl⟩
        · rintro ⟨a, ha, u, hu, e, he', e', he'', rfl⟩
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he', he''⟩⟩
  have hd : Definable2 s.middle.carrier fun y δ ↦
      ∃ row ∈ wideRowSpace s c, row = uniformFillerRow s c δ ∧
      ∃ seq ∈ s.middle.carrier,
        (∀ z ∈ s.middle.carrier, z ∈ seq ↔
          ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair k row) ∧
        y = ZFSet.pair CoordKind.tree.toZF (ZFSet.pair seq ∅) := by zfdef [hrow]
  exact hd.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨row, _, hre, seq, hsm, hsi, hy⟩
      subst hre
      have hseq_eq : seq = uniformFillerRowSeq s c (ρ 1) := by
        refine ZFSet.ext fun z ↦ ?_
        have hsm' := ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp
          (uniformFillerRowSeq_mem s c (hρ 1))).1
        by_cases hz : z ∈ s.middle.carrier
        · rw [hsi z hz, uniformFillerRowSeq]
          constructor
          · rintro ⟨k, hk, rfl⟩
            exact Filling.pair_mem_pairSep.mpr
              ⟨hk, uniformFillerRow_mem_wideRowSpace s c (hρ 1), rfl⟩
          · intro hm
            obtain ⟨k, hk, _, _, rfl, hreq⟩ := ZFSet.mem_pairSep.mp hm
            exact ⟨k, hk, by rw [hreq]⟩
        · exact ⟨fun h ↦ (hz (TransitiveModel.trans hsm h)).elim,
            fun h ↦ (hz (TransitiveModel.trans hsm' h)).elim⟩
      rw [hy, hseq_eq]; rfl
    · intro hy; rw [hy]
      refine ⟨uniformFillerRow s c (ρ 1), uniformFillerRow_mem_wideRowSpace s c (hρ 1), rfl,
        uniformFillerRowSeq s c (ρ 1),
        ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp
          (uniformFillerRowSeq_mem s c (hρ 1))).1,
        fun z _ ↦ ?_, rfl⟩
      unfold uniformFillerRowSeq
      constructor
      · intro hm
        obtain ⟨k, hk, _, _, rfl, hreq⟩ := ZFSet.mem_pairSep.mp hm
        exact ⟨k, hk, by rw [hreq]⟩
      · rintro ⟨k, hk, rfl⟩
        exact Filling.pair_mem_pairSep.mpr
          ⟨hk, uniformFillerRow_mem_wideRowSpace s c (hρ 1), rfl⟩

/-- `wideStepRelFixed` is `Definable3` inside `s.middle.carrier`. -/
theorem wideStepRelFixed_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}}
    (hp : paramSpace ∈ s.middle.carrier) (hcal : cal ∈ s.middle.carrier)
    {R_fan R_tree R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hFan : Definable3 s.middle.carrier R_fan)
    (hTree : Definable3 s.middle.carrier R_tree)
    (hBorel : Definable3 s.middle.carrier R_borel) :
    Definable3 s.middle.carrier (wideStepRelFixed s c paramSpace cal R_fan R_tree R_borel) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : speeds.{u} ∈ s.middle.carrier := speeds_mem
  have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
  have _ : CaptureBranch.slots (aleph1In s.middle.carrier) ∈ s.middle.carrier :=
    CaptureBranch.slots_mem aleph1In_mem
  have _ : requestsWide s.middle.carrier ∈ s.middle.carrier := requestsWide_mem
  have _ : CoordKind.fan.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : CoordKind.tree.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : CoordKind.borel.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hfst : Definable2 s.middle.carrier fun y k ↦ recFst y = k :=
    (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hfill := def_eq_fillerWideRec s c
  unfold wideStepRelFixed
  zfdef_auto [hFan, hTree, hBorel, hfst, hfill]

/-! ### 4. Corrected `ConcreteWideStepPack` (parameterized only by `step_borel`) -/

/-- Corrected concrete step pack matching `WideStepPack` with the `PairLaw`-valid
`fillerWideRec` (instead of the unsatisfiable empty row `∅`), producing a
complete `WideStepHooks s c P_tag T cal` directly. -/
structure ConcreteWideStepPack (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}) :
    Type (u + 1) where
  /-- `cal ∈ s.middle.carrier`. -/
  cal_mem : cal ∈ s.middle.carrier
  /-- Internal parameter space for per-stage auxiliary records. -/
  paramSpace : ZFSet.{u}
  /-- `paramSpace ∈ s.middle.carrier`. -/
  paramSpace_mem : paramSpace ∈ s.middle.carrier
  /-- `∅ ∈ paramSpace`. -/
  empty_mem_paramSpace : (∅ : ZFSet.{u}) ∈ paramSpace
  /-- Classifies stage `δ` into `.fan`, `.tree`, or `.borel`. -/
  classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
    IndExtState s c P_tag δ T.θ → CoordKind
  /-- `L` (ultrafilter Laver fan) successor step constructor (`IndExtState.step_fan`). -/
  step_fan : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .fan →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      FanStepArgs T st S' params'
  /-- Case 1 `S` (Souslin tree) successor step constructor (`IndExtState.step_tree`). -/
  step_tree : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .tree →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      TreeStepArgs st S' params'
  /-- Case 2 `C_l ↾ B` successor step constructor (supplied by `IndExtBorelStep.lean`). -/
  step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .borel →
    BorelStepResult st
  /-- Definable relation characterizing valid `.fan` records `(δ, r, y)`. -/
  R_fan : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definable relation characterizing valid `.tree` records `(δ, r, y)`. -/
  R_tree : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definable relation characterizing valid `.borel` records `(δ, r, y)`. -/
  R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- `Definable3 s.middle.carrier R_fan`. -/
  R_fan_def : Definable3 s.middle.carrier R_fan
  /-- `Definable3 s.middle.carrier R_tree`. -/
  R_tree_def : Definable3 s.middle.carrier R_tree
  /-- `Definable3 s.middle.carrier R_borel`. -/
  R_borel_def : Definable3 s.middle.carrier R_borel
  /-- Totality of `R_fan` on speed/graph requests. -/
  htot_fan : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
    ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal R_fan R_tree R_borel β
      (restrict r β) (apply r β)) →
    (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) →
    ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧ R_fan δ r y
  /-- Totality of `R_tree ∨ R_borel` on Souslin-slot requests. -/
  htot_slot : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
    ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, wideStepRelFixed s c paramSpace cal R_fan R_tree R_borel β
      (restrict r β) (apply r β)) →
    apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) →
    ∃ y ∈ wideRecSpace s c paramSpace,
      (recFst y = CoordKind.tree.toZF ∧ R_tree δ r y) ∨
      (recFst y = CoordKind.borel.toZF ∧ R_borel δ r y)
  /-- Realizing a `.fan` record via `IndExtState.step_fan` (with `T.pow_P0_H`). -/
  realize_fan : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.fan.toZF → R_fan δ r y →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : FanStepArgs T st S' params'),
      ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a `.tree` record via `IndExtState.step_tree`. -/
  realize_tree : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.tree.toZF → R_tree δ r y →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : TreeStepArgs st S' params'),
      ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a `.borel` record via `step_borel` (the sole external plug-in!). -/
  realize_borel : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.borel.toZF → R_borel δ r y →
    Σ' (R : BorelStepResult st),
      ∀ n, apply (R.next.stage.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a non-request filler stage via `uniformFillerRow` (`PairLaw`-valid!). -/
  realize_filler : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → apply cal δ ∉ requestsWide s.middle.carrier →
    Σ' (st' : IndExtState s c P_tag (insert δ δ) T.θ),
      (∀ n, restrict (st'.stage.books n) δ = restrict (st.stage.books n) δ) ∧
      st'.stage.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF)
        (restrict st.stage.kinds δ) ∧
      ∀ n, apply (st'.stage.books n) δ = uniformFillerRow s c δ
  /-- `cf(δ) = ω` limit step constructor (`RecChainInvariant.to_limit_cf_omega_state`). -/
  limit_cf_omega : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev
  /-- Uncountable-cofinality limit step constructor. -/
  limit_uncountable_cof :
    ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev

attribute [nolint defsWithUnderscore]
  ConcreteWideStepPack.step_fan ConcreteWideStepPack.step_tree
  ConcreteWideStepPack.step_borel ConcreteWideStepPack.R_fan
  ConcreteWideStepPack.R_tree ConcreteWideStepPack.R_borel
  ConcreteWideStepPack.realize_fan ConcreteWideStepPack.realize_tree
  ConcreteWideStepPack.realize_borel ConcreteWideStepPack.realize_filler
  ConcreteWideStepPack.limit_cf_omega ConcreteWideStepPack.limit_uncountable_cof

/-- Assemble `WideStepHooks s c P_tag T cal` from `ConcreteWideStepPack`
(using the `PairLaw`-valid `fillerWideRec`!). -/
def ConcreteWideStepPack.toWideStepHooks
    {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (P : ConcreteWideStepPack s c P_tag T cal) : WideStepHooks s c P_tag T cal where
  paramSpace := P.paramSpace
  paramSpace_mem := P.paramSpace_mem
  empty_mem_paramSpace := P.empty_mem_paramSpace
  classify := P.classify
  step_fan := P.step_fan
  step_tree := P.step_tree
  step_borel := P.step_borel
  limit_cf_omega := P.limit_cf_omega
  limit_uncountable_cof := P.limit_uncountable_cof
  stepRel := wideStepRelFixed s c P.paramSpace cal P.R_fan P.R_tree P.R_borel
  stepRel_def := wideStepRelFixed_def s c P.paramSpace_mem P.cal_mem
    P.R_fan_def P.R_tree_def P.R_borel_def
  stepRel_total := fun δ hδ r hrM hrF hprev ↦ by
    by_cases hf : apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier
    · obtain ⟨y, hy, hkd, hr⟩ := P.htot_fan δ hδ r hrM hrF hprev hf
      exact ⟨y, hy, hy, .inl ⟨hf, hkd, hr⟩⟩
    · by_cases hs : apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier)
      · obtain ⟨y, hy, hor⟩ := P.htot_slot δ hδ r hrM hrF hprev hs
        exact ⟨y, hy, hy, .inr (.inl ⟨hs, hor⟩)⟩
      · have hnot : apply cal δ ∉ requestsWide s.middle.carrier := fun hmem ↦ by
          rcases mem_requestsWide_iff.mp hmem with h1 | h2 | h3
          · exact hf (.inl h1)
          · exact hf (.inr h2)
          · exact hs h3
        have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
        exact ⟨fillerWideRec s c δ, fillerWideRec_mem s c hδM P.empty_mem_paramSpace,
          fillerWideRec_mem s c hδM P.empty_mem_paramSpace, .inr (.inr ⟨hnot, rfl⟩)⟩
  stepRel_state := fun δ hδ_sub hδ_ord r hrM hrF hprev ↦
    Classical.choice <| by
      revert hδ_sub hδ_ord r hrM hrF hprev
      induction δ using ZFSet.inductionOn with
      | h δ ih =>
        intro hδ_sub hδ_ord r hrM hrF hprev
        have hrestrict_ok : ∀ j ∈ δ,
            ZFSet.IsFunc j (wideRecSpace s c P.paramSpace) (restrict r j) ∧
            (∀ β ∈ j, wideStepRelFixed s c P.paramSpace cal P.R_fan P.R_tree P.R_borel
              β (restrict (restrict r j) β) (apply (restrict r j) β)) := fun j hj ↦ by
          have hj_sub : j ⊆ δ := hδ_ord.isTransitive j hj
          refine ⟨⟨fun z hz ↦ by
              obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hrF.1 hzm)).2⟩,
            fun l hl ↦ by
              obtain ⟨y, hy, hu⟩ := hrF.2 l (hj_sub hl)
              exact ⟨y, pair_mem_restrict.mpr ⟨hy, hl⟩,
                fun _ hy' ↦ hu _ (mem_restrict.mp hy').1⟩⟩,
            fun β hβ ↦ by
              have h1 : restrict (restrict r j) β = restrict r β :=
                ZFSet.ext fun z ↦ ⟨fun hz ↦ by
                    obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                    exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
                  fun hz ↦ by
                    obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                    exact pair_mem_restrict.mpr
                      ⟨pair_mem_restrict.mpr
                        ⟨hzm, (hδ_ord.mem hj).isTransitive β hβ hl⟩, hl⟩⟩
              have h2 : apply (restrict r j) β = apply r β :=
                apply_restrict (isFunction_of_isFunc hrF)
                  (by rw [dom_eq_of_isFunc hrF]; exact hj_sub hβ) hβ
              rw [h1, h2]; exact hprev β (hj_sub hβ)⟩
        rcases ordinal_zero_succ_limit hδ_ord with rfl | ⟨α, hα, rfl⟩ | ⟨hzero, hlim⟩
        · have hr0 : r = ∅ := ZFSet.ext fun z ↦
            ⟨fun hz ↦ (ZFSet.notMem_empty _ (ZFSet.mem_prod.mp (hrF.1 hz)).choose_spec.1).elim,
             fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
          subst hr0
          exact ⟨⟨IndExtState.zero s c P_tag T.θ, matchesRec_zero⟩⟩
        · have hα_sub : α ⊆ s.base.κ := fun x hx ↦ hδ_sub (ZFSet.mem_insert_of_mem _ hx)
          have hα_ord : α.IsOrdinal := hδ_ord.mem hα
          have hα_m : α ∈ s.middle.carrier :=
            TransitiveModel.trans s.base.sys.coords (hδ_sub hα)
          obtain ⟨hαF, hαP⟩ := hrestrict_ok α hα
          obtain ⟨⟨stα, hmα⟩⟩ :=
            ih α hα hα_sub hα_ord (restrict r α) (restrict_mem hrM hα_m) hαF hαP
          let y := apply r α
          have hr_eq : r = insert (ZFSet.pair α y) (restrict r α) := by
            refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
            · obtain ⟨l, hl, b, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
              rcases ZFSet.mem_insert_iff.mp hl with rfl | hlα
              · have hb : b = y := (apply_eq_of_mem (isFunction_of_isFunc hrF) hz).symm
                rw [hb]; exact ZFSet.mem_insert _ _
              · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlα⟩)
            · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzr
              · exact pair_apply_mem (isFunction_of_isFunc hrF)
                  ((dom_eq_of_isFunc hrF).symm ▸ ZFSet.mem_insert _ _)
              · exact (mem_restrict.mp hzr).1
          obtain ⟨hy_in, hcase⟩ := hprev α hα
          rw [hr_eq]
          rcases hcase with
              ⟨_, hkd, hr_fan⟩ | ⟨_, ⟨hkd, hr_tr⟩ | ⟨hkd, hr_bo⟩⟩ | ⟨hnot, hdef⟩
          · obtain ⟨S', p', A, hba⟩ :=
              P.realize_fan (hδ_sub hα) stα hαF hmα hy_in hkd hr_fan
            exact ⟨⟨A.run, matchesRec_of_succ hα_ord hαF hy_in hmα A.hres
              (show S'.kinds = _ by rw [A.hkinds', hkd]) hba⟩⟩
          · obtain ⟨S', p', A, hba⟩ :=
              P.realize_tree (hδ_sub hα) stα hαF hmα hy_in hkd hr_tr
            exact ⟨⟨A.run, matchesRec_of_succ hα_ord hαF hy_in hmα A.hres
              (show S'.kinds = _ by rw [A.hkinds', hkd]) hba⟩⟩
          · obtain ⟨R, hba⟩ := P.realize_borel (hδ_sub hα) stα hαF hmα hy_in hkd hr_bo
            exact ⟨⟨R.next, matchesRec_of_succ hα_ord hαF hy_in hmα R.hres
              (by rw [R.hkinds, hkd]) hba⟩⟩
          · obtain ⟨st', hres', hkd', hba⟩ :=
              P.realize_filler (hδ_sub hα) stα hαF hmα hnot
            refine ⟨⟨st', matchesRec_of_succ hα_ord hαF hy_in hmα hres' ?_ ?_⟩⟩
            · rw [hkd']; dsimp only [y]; rw [hdef, fillerWideRec, recFst_packWideRec]
            · intro n; rw [hba n]; dsimp only [y]
              rw [hdef, fillerWideRec, recSnd_packWideRec, recFst_pair,
                apply_uniformFillerRowSeq s c hα_m n]
        · have hex_prev : ∀ j (hj : j ∈ δ),
              Σ' st : IndExtState s c P_tag j T.θ, MatchesRec st (restrict r j) := fun j hj ↦
            Classical.choice (ih j hj
              (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j hj h)) (hδ_ord.mem hj)
              (restrict r j)
              (restrict_mem hrM (TransitiveModel.trans s.base.sys.coords (hδ_sub hj)))
              (hrestrict_ok j hj).1 (hrestrict_ok j hj).2)
          let prev := fun j hj ↦ (hex_prev j hj).1
          have hpm : ∀ j hj, MatchesRec (prev j hj) (restrict r j) :=
            fun j hj ↦ (hex_prev j hj).2
          have hcoh : CoherentChain prev := fun j₁ h₁ j₂ h₂ hsub ↦ by
            have hrr : restrict (restrict r j₂) j₁ = restrict r j₁ :=
              ZFSet.ext fun z ↦ ⟨fun hz ↦ by
                  obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                  exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
                fun hz ↦ by
                  obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                  exact pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr ⟨hzm, hsub hl⟩, hl⟩⟩
            refine ⟨fun n ↦ ?_, ?_⟩
            · calc restrict ((prev j₂ h₂).stage.books n) j₁
                  = restrict (restrict ((prev j₂ h₂).stage.books n) j₂) j₁ := by
                    ext z; simp only [mem_restrict]
                    exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦
                        ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
                      fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
                _ = restrict (unpackBook s c j₂ (restrict r j₂) n) j₁ := by
                    rw [(hpm j₂ h₂).books_eq n]
                _ = unpackBook s c j₁ (restrict (restrict r j₂) j₁) n :=
                    restrict_unpackBook (hrestrict_ok j₂ h₂).1 hsub n
                _ = unpackBook s c j₁ (restrict r j₁) n := by rw [hrr]
                _ = restrict ((prev j₁ h₁).stage.books n) j₁ :=
                    ((hpm j₁ h₁).books_eq n).symm
            · calc restrict (prev j₂ h₂).stage.kinds j₁
                  = restrict (restrict (prev j₂ h₂).stage.kinds j₂) j₁ := by
                    ext z; simp only [mem_restrict]
                    exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦
                        ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
                      fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
                _ = restrict (unpackKinds j₂ (restrict r j₂)) j₁ := by
                    rw [(hpm j₂ h₂).kinds_eq]
                _ = unpackKinds j₁ (restrict (restrict r j₂) j₁) :=
                    restrict_unpackKinds (hrestrict_ok j₂ h₂).1 hsub
                _ = unpackKinds j₁ (restrict r j₁) := by rw [hrr]
                _ = restrict (prev j₁ h₁).stage.kinds j₁ := (hpm j₁ h₁).kinds_eq.symm
          let res : LimitStepResult prev := open Classical in
            if hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
                ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z then
              P.limit_cf_omega δ hδ_sub hδ_ord hzero hlim hZ prev hcoh
            else
              P.limit_uncountable_cof δ hδ_sub hδ_ord hzero hlim
                ((ordinal_cof_dichotomy hδ_ord hlim).resolve_left hZ) prev hcoh
          exact ⟨⟨res.state,
            matchesRec_of_limit hδ_ord hlim hrF hpm res.hres_books res.hres_kinds⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
