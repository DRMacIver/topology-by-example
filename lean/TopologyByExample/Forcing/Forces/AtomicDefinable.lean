/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Atomic

/-!
# Definability of the forcing relation for atomic formulas

For a forcing poset in a transitive model `M`, forcing of equality and of membership is definable in
`M`. The proof describes the recursion by approximating tables which are elements of `M`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One step of the `ForcesEq` recurrence evaluated using an approximation table `F`. -/
def ForcesEqStep (poset : ForcingPoset M) (F a b p : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  (∀ π ∈ dom a, ∀ s ∈ poset.P, ZFSet.pair π s ∈ a →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ ∈ dom b, ∃ t ∈ poset.P,
        ZFSet.pair ρ t ∈ b ∧ poset.Le r t ∧ r ∈ apply F (ZFSet.pair π ρ)) ∧
  (∀ ρ ∈ dom b, ∀ t ∈ poset.P, ZFSet.pair ρ t ∈ b →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ dom a, ∃ s ∈ poset.P,
        ZFSet.pair π s ∈ a ∧ poset.Le r s ∧ r ∈ apply F (ZFSet.pair π ρ))

/-- An approximation table `F` for `ForcesEq`: a function on a `dom × dom`-closed set of pairs
`⟨a, b⟩` assigning to each `⟨a, b⟩` the set of conditions `p ∈ P` satisfying `ForcesEqStep`. -/
def IsForcesEqApprox (poset : ForcingPoset M) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
  (∀ a b, ZFSet.pair a b ∈ dom F →
    (∀ π ∈ dom a, ∀ ρ ∈ dom b, ZFSet.pair π ρ ∈ dom F) ∧
    ∀ p, p ∈ apply F (ZFSet.pair a b) ↔ ForcesEqStep poset F a b p)

/-- Uniqueness of `ForcesEq` approximation tables: for every `⟨a, b⟩ ∈ dom F`,
`p ∈ apply F ⟨a, b⟩ ↔ ForcesEq poset p a b`. -/
theorem IsForcesEqApprox.mem_apply_iff {poset : ForcingPoset M} {F : ZFSet.{u}}
    (hF : IsForcesEqApprox poset F) {a b p : ZFSet.{u}} (hab : ZFSet.pair a b ∈ dom F) :
    p ∈ apply F (ZFSet.pair a b) ↔ ForcesEq poset p a b := by
  induction hr : a.rank using WellFoundedLT.induction generalizing a b p with
  | ind α ih =>
    obtain ⟨hclosed, hstep⟩ := hF.2.2 a b hab
    rw [hstep p, forcesEq_iff]
    unfold ForcesEqStep
    refine and_congr_right fun _ => and_congr ?_ ?_
    · constructor
      · intro h π s hπs hs q hq hqp hqs
        have hπdom : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
        obtain ⟨r, hrP, hrq, ρ, hρdom, t, htP, hρt, hrt, hrF⟩ :=
          h π hπdom s hs hπs q hq hqp hqs
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hih.mp hrF⟩
      · intro h π hπdom s hs hπs q hq hqp hqs
        obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hfeq⟩ := h π s hπs hs q hq hqp hqs
        have hρdom : ρ ∈ dom b := mem_dom.mpr ⟨t, hρt⟩
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, ρ, hρdom, t, htP, hρt, hrt, hih.mpr hfeq⟩
    · constructor
      · intro h ρ t hρt ht q hq hqp hqt
        have hρdom : ρ ∈ dom b := mem_dom.mpr ⟨t, hρt⟩
        obtain ⟨r, hrP, hrq, π, hπdom, s, hsP, hπs, hrs, hrF⟩ :=
          h ρ hρdom t ht hρt q hq hqp hqt
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, π, s, hπs, hsP, hrs, hih.mp hrF⟩
      · intro h ρ hρdom t ht hρt q hq hqp hqt
        obtain ⟨r, hrP, hrq, π, s, hπs, hsP, hrs, hfeq⟩ := h ρ t hρt ht q hq hqp hqt
        have hπdom : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, π, hπdom, s, hsP, hπs, hrs, hih.mpr hfeq⟩

theorem IsForcesEqApprox.agree {poset : ForcingPoset M} {F₁ F₂ : ZFSet.{u}}
    (h₁ : IsForcesEqApprox poset F₁) (h₂ : IsForcesEqApprox poset F₂) {z : ZFSet.{u}}
    (hz₁ : z ∈ dom F₁) (hz₂ : z ∈ dom F₂) : apply F₁ z = apply F₂ z := by
  obtain ⟨a, b, rfl⟩ := h₁.2.1 z hz₁
  ext p
  rw [h₁.mem_apply_iff hz₁, h₂.mem_apply_iff hz₂]

/-- `ForcesEqStep poset F a b p` is definable in `M` (as a 4-ary predicate on `(F, a, b, p)`). -/
theorem definable_forcesEqStep (poset : ForcingPoset M) :
    DefinablePred M (fun ρ => ForcesEqStep poset (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Helper: `r ∈ apply F (pair π η)` for any `F ∈ M`.
  -- By definition of `apply = ⋃₀ sep`, `r ∈ apply F (pair π η)` is equivalent to
  -- `∃ c ∈ M, c = pair π η ∧ ∃ w ∈ M, pair c w ∈ F ∧ r ∈ w`.
  have hMemApply : DefinablePred M (fun ρ =>
      ρ 0 ∈ apply (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = ZFSet.pair (ρ 2) (ρ 3) ∧
          ∃ w ∈ M, ZFSet.pair c w ∈ ρ 1 ∧ ρ 0 ∈ w) :=
      DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 3 4 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and
              (DefinablePred.mem hNe 2 0))))
    refine h1.of_iff fun ρ hρ => ?_
    unfold apply
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨c, _, rfl, w, _, hwF, hrw⟩
      exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hwF⟩, hwF⟩, hrw⟩
    · rintro ⟨w, hwsep, hrw⟩
      obtain ⟨_, hwF⟩ := ZFSet.mem_sep.mp hwsep
      have hFM : ρ 1 ∈ M := hρ 1
      have hwM : w ∈ M := hTrans (ran_mem hFM) (mem_ran.mpr ⟨_, hwF⟩)
      exact ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, w, hwM, hwF, hrw⟩
  -- Build Half 1 on `(F, a, b, p)`:
  -- `∀ z ∈ a, ∀ π ∈ M, ∀ s ∈ P, z = pair π s → ∀ q ∈ P, q ≤ p → q ≤ s →
  --   ∃ r ∈ P, r ≤ q ∧ ∃ w ∈ b, ∃ η ∈ M, ∃ t ∈ P, w = pair η t ∧ r ≤ t ∧ r ∈ apply F (pair π η)`
  -- Even simpler: quantify `π ∈ dom a` via `∃ da ∈ M, da = dom a ∧ ∀ π ∈ da, ...`!
  have hHalf : DefinablePred M (fun ρ =>
      ∀ π ∈ dom (ρ 1), ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 1 →
        ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ dom (ρ 2), ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) := by
    -- Under `∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧ ...`:
    -- At level (db=0, da=1, F=2, a=3, b=4, p=5):
    --   `∀ π ∈ 1` (π=0, db=1, da=2, F=3, a=4, b=5, p=6):
    --   `∀ s ∈ P` (s=0, π=1, db=2, da=3, F=4, a=5, b=6, p=7):
    --   `pair π s ∈ a →`
    --   `∀ q ∈ P` (q=0, s=1, π=2, db=3, da=4, F=5, a=6, b=7, p=8):
    --   `q ≤ p → q ≤ s →`
    --   `∃ r ∈ P` (r=0, q=1, s=2, π=3, db=4, da=5, F=6, a=7, b=8, p=9):
    --   `r ≤ q ∧`
    --   `∃ η ∈ 4` (η=0, r=1, q=2, s=3, π=4, db=5, da=6, F=7, a=8, b=9, p=10):
    --   `∃ t ∈ P` (t=0, η=1, r=2, q=3, s=4, π=5, db=6, da=7, F=8, a=9, b=10, p=11):
    --   `pair η t ∈ b ∧ r ≤ t ∧ r ∈ apply F (pair π η)`
    have hCore : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 10 ∧ poset.Le (ρ 2) (ρ 0) ∧
          ρ 2 ∈ apply (ρ 8) (ZFSet.pair (ρ 5) (ρ 1))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 10).toDefinable.and
        ((poset.delta0_le 2 0).toDefinable.and
          (hMemApply.reindex (fun | 0 => 2 | 1 => 8 | 2 => 5 | 3 => 1 | n => n)))
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ η ∈ ρ 4, ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 8 ∧ poset.Le (ρ 0) t ∧ ρ 0 ∈ apply (ρ 6) (ZFSet.pair (ρ 3) η)) :=
      (poset.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hTrans 4 (DefinablePred.bex_const hTrans poset.P_mem hCore))
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 8) → poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ η ∈ ρ 3, ∃ t ∈ poset.P,
              ZFSet.pair η t ∈ ρ 7 ∧ poset.Le r t ∧ r ∈ apply (ρ 5) (ZFSet.pair (ρ 2) η)) :=
      (poset.delta0_le 0 8).toDefinable.imp
        ((poset.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans poset.P_mem hR))
    have hS : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 5 →
          ∀ q ∈ poset.P, poset.Le q (ρ 7) → poset.Le q (ρ 0) →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η ∈ ρ 2, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 6 ∧ poset.Le r t ∧ r ∈ apply (ρ 4) (ZFSet.pair (ρ 1) η)) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 5).toDefinable.imp
        (DefinablePred.ball_const hTrans poset.P_mem hQ)
    have hBody : DefinablePred M (fun ρ =>
        ∀ π ∈ ρ 1, ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 3 →
          ∀ q ∈ poset.P, poset.Le q (ρ 5) → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η ∈ ρ 0, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 4 ∧ poset.Le r t ∧ r ∈ apply (ρ 2) (ZFSet.pair π η)) :=
      DefinablePred.ball hTrans 1 (DefinablePred.ball_const hTrans poset.P_mem hS)
    have hWrapped : DefinablePred M (fun ρ =>
        ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧
          ∀ π ∈ da, ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 1 →
            ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q s →
              ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ db, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) :=
      DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isDom hTrans hNe 4 0).toDefinable.and hBody)))
    refine hWrapped.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨da, _, rfl, db, _, rfl, h⟩
      exact h
    · intro h
      exact ⟨dom (ρ 1), dom_mem (hρ 1), rfl, dom (ρ 2), dom_mem (hρ 2), rfl, h⟩
  -- Half 2 is obtained symmetrically!
  have hHalf2 : DefinablePred M (fun ρ =>
      ∀ η ∈ dom (ρ 2), ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 2 →
        ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q t →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ dom (ρ 1), ∃ s ∈ poset.P,
            ZFSet.pair π s ∈ ρ 1 ∧ poset.Le r s ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) := by
    have hCore : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 9 ∧ poset.Le (ρ 2) (ρ 0) ∧
          ρ 2 ∈ apply (ρ 8) (ZFSet.pair (ρ 1) (ρ 5))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 9).toDefinable.and
        ((poset.delta0_le 2 0).toDefinable.and
          (hMemApply.reindex (fun | 0 => 2 | 1 => 8 | 2 => 1 | 3 => 5 | n => n)))
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ π ∈ ρ 5, ∃ s ∈ poset.P,
            ZFSet.pair π s ∈ ρ 7 ∧ poset.Le (ρ 0) s ∧ ρ 0 ∈ apply (ρ 6) (ZFSet.pair π (ρ 3))) :=
      (poset.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hTrans 5 (DefinablePred.bex_const hTrans poset.P_mem hCore))
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 8) → poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ π ∈ ρ 4, ∃ s ∈ poset.P,
              ZFSet.pair π s ∈ ρ 6 ∧ poset.Le r s ∧ r ∈ apply (ρ 5) (ZFSet.pair π (ρ 2))) :=
      (poset.delta0_le 0 8).toDefinable.imp
        ((poset.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans poset.P_mem hR))
    have hT : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 6 →
          ∀ q ∈ poset.P, poset.Le q (ρ 7) → poset.Le q (ρ 0) →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π ∈ ρ 3, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 5 ∧ poset.Le r s ∧ r ∈ apply (ρ 4) (ZFSet.pair π (ρ 1))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 6).toDefinable.imp
        (DefinablePred.ball_const hTrans poset.P_mem hQ)
    have hBody : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 4 →
          ∀ q ∈ poset.P, poset.Le q (ρ 5) → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π ∈ ρ 1, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 3 ∧ poset.Le r s ∧ r ∈ apply (ρ 2) (ZFSet.pair π η)) :=
      DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans poset.P_mem hT)
    have hWrapped : DefinablePred M (fun ρ =>
        ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧
          ∀ η ∈ db, ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 2 →
            ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q t →
              ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ da, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 1 ∧ poset.Le r s ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) :=
      DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isDom hTrans hNe 4 0).toDefinable.and hBody)))
    refine hWrapped.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨da, _, rfl, db, _, rfl, h⟩
      exact h
    · intro h
      exact ⟨dom (ρ 1), dom_mem (hρ 1), rfl, dom (ρ 2), dom_mem (hρ 2), rfl, h⟩
  exact (DefinablePred.mem_const poset.P_mem 3).and (hHalf.and hHalf2)

theorem definable1_isForcesEqApprox (poset : ForcingPoset M) :
    Definable1 M (IsForcesEqApprox poset) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hStepDef := definable_forcesEqStep poset
  -- Express `IsForcesEqApprox poset F` for `F ∈ M`:
  -- `IsFunction F ∧ ∃ d ∈ M, d = dom F ∧
  --   ∀ z ∈ d, ∃ a ∈ M, ∃ b ∈ M, z = pair a b ∧
  --     (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧ ∀ π ∈ da, ∀ ρ ∈ db, pair π ρ ∈ d) ∧
  --     ∃ w ∈ M, pair z w ∈ F ∧ ∀ p ∈ M, (p ∈ w ↔ ForcesEqStep poset F a b p)`
  have hClosure : DefinablePred M (fun ρ =>
      ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 0) ∧
        ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ ρ 3) :=
    DefinablePred.ex
      ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
        (DefinablePred.ex
          ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
            (DefinablePred.ball hTrans 1
              (DefinablePred.ball hTrans 1
                (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable)))))
  have hValIff : DefinablePred M (fun ρ =>
      ∃ w ∈ M, ZFSet.pair (ρ 2) w ∈ ρ 4 ∧
        ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 4) (ρ 1) (ρ 0) p) :=
    DefinablePred.ex
      ((Delta0Pred.pair_mem hTrans hNe 3 0 5).toDefinable.and
        (DefinablePred.all
          ((DefinablePred.mem hNe 0 1).iff
            (hStepDef.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 0 | n => n)))))
  have hPairSpec : DefinablePred M (fun ρ =>
      ∃ a ∈ M, ∃ b ∈ M, ρ 0 = ZFSet.pair a b ∧
        (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧
          ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ ρ 1) ∧
        ∃ w ∈ M, ZFSet.pair (ρ 0) w ∈ ρ 2 ∧
          ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 2) a b p) :=
    DefinablePred.ex
      (DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and (hClosure.and hValIff)))
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧
      ∃ d ∈ M, d = dom (ρ 0) ∧ ∀ z ∈ d,
        ∃ a ∈ M, ∃ b ∈ M, z = ZFSet.pair a b ∧
          (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧
            ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ d) ∧
          ∃ w ∈ M, ZFSet.pair z w ∈ ρ 0 ∧
            ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 0) a b p) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
          (DefinablePred.ball hTrans 0 hPairSpec)))
  refine hFull.of_iff fun ρ hρ => ?_
  have hFM : ρ 0 ∈ M := hρ 0
  unfold IsForcesEqApprox
  refine and_congr_right fun hfunc => ?_
  constructor
  · rintro ⟨d, _, rfl, hall⟩
    refine ⟨fun z hz => ?_, fun a b hab => ?_⟩
    · obtain ⟨a, _, b, _, rfl, _, _⟩ := hall z hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨a', _, b', _, hpair, ⟨da, _, rfl, db, _, rfl, hcl⟩, w, _, hwF, hwiff⟩ :=
        hall (ZFSet.pair a b) hab
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hweq : apply (ρ 0) (ZFSet.pair a b) = w := apply_eq_of_mem hfunc hwF
      refine ⟨hcl, fun p => ?_⟩
      rw [hweq]
      constructor
      · intro hpw
        exact (hwiff p (hTrans (hTrans (ran_mem hFM) (mem_ran.mpr ⟨_, hwF⟩)) hpw)).mp hpw
      · intro hst
        exact (hwiff p (hTrans poset.P_mem hst.1)).mpr hst
  · rintro ⟨hpairs, hdom⟩
    refine ⟨dom (ρ 0), dom_mem hFM, rfl, fun z hz => ?_⟩
    obtain ⟨a, b, rfl⟩ := hpairs z hz
    have habM : ZFSet.pair a b ∈ M := hTrans (dom_mem hFM) hz
    have haM : a ∈ M := hTrans (hTrans habM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hbM : b ∈ M := hTrans (hTrans habM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    obtain ⟨hcl, hiff⟩ := hdom a b hz
    refine ⟨a, haM, b, hbM, rfl, ⟨dom a, dom_mem haM, rfl, dom b, dom_mem hbM, rfl, hcl⟩,
      apply (ρ 0) (ZFSet.pair a b), apply_mem hFM habM, pair_apply_mem hfunc hz,
      fun p _ => hiff p⟩

/-- For every `a, b ∈ M`, there exists a `ForcesEq` approximation table `F ∈ M` containing
`⟨a, b⟩` in its domain. -/
theorem exists_forcesEqApprox_mem (poset : ForcingPoset M) {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) :
    ∃ F ∈ M, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef := definable1_isForcesEqApprox poset
  induction hr : a.rank using WellFoundedLT.induction generalizing a b with
  | ind α ih =>
    let D := ZFSet.prod (dom a) (dom b)
    have hDM : D ∈ M := TransitiveModel.prod_mem (dom_mem ha) (dom_mem hb)
    have hPDef : Definable2 M (fun z F => IsForcesEqApprox poset F ∧ z ∈ dom F) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ z ∈ D, ∃ F ∈ M, IsForcesEqApprox poset F ∧ z ∈ dom F := by
      intro z hz
      obtain ⟨π, hπ, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom hπ) (hTrans (dom_mem ha) hπ)
        (hTrans (dom_mem hb) hρ) rfl
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef hDM hex
    let B' := ZFSet.sep (IsForcesEqApprox poset) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hF₀_func : IsFunction F₀ := by
      refine ⟨fun p hp => ?_, fun z w₁ w₂ h₁ h₂ => ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁B', hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂B', hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hF₁B').2
        have ha₂ := (ZFSet.mem_sep.mp hF₂B').2
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂]
        exact ha₁.agree ha₂ (mem_dom.mpr ⟨w₁, hp₁⟩) (mem_dom.mpr ⟨w₂, hp₂⟩)
    have hdom_F₀ : ∀ z, z ∈ dom F₀ ↔ ∃ F ∈ B', z ∈ dom F := by
      intro z
      simp only [mem_dom, F₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨w, F, hFB', hwF⟩ => ⟨F, hFB', w, hwF⟩,
        fun ⟨F, hFB', w, hwF⟩ => ⟨w, F, hFB', hwF⟩⟩
    have hF₀_approx : IsForcesEqApprox poset F₀ := by
      refine ⟨hF₀_func, fun z hz => ?_, fun x y hxy => ?_⟩
      · obtain ⟨F, hFB', hzF⟩ := (hdom_F₀ z).mp hz
        exact (ZFSet.mem_sep.mp hFB').2.2.1 z hzF
      · obtain ⟨F, hFB', hxyF⟩ := (hdom_F₀ _).mp hxy
        have haF := (ZFSet.mem_sep.mp hFB').2
        have hFsub : F ⊆ F₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨F, hFB', hp⟩
        obtain ⟨hcl, hiff⟩ := haF.2.2 x y hxyF
        have happ : ∀ z ∈ dom F, apply F₀ z = apply F z := fun z hz =>
          apply_eq_of_mem hF₀_func (hFsub (pair_apply_mem haF.1 hz))
        refine ⟨fun π hπ ρ hρ => (hdom_F₀ _).mpr ⟨F, hFB', hcl π hπ ρ hρ⟩, fun p => ?_⟩
        rw [happ _ hxyF, hiff p]
        unfold ForcesEqStep
        refine and_congr_right fun _ => and_congr ?_ ?_
        · refine forall_congr' fun π => imp_congr_right fun hπ =>
            forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
            and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
            exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
            and_congr_right fun _ => ?_
          rw [happ _ (hcl π hπ ρ hρ)]
        · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
            forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
            and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
            exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
            and_congr_right fun _ => ?_
          rw [happ _ (hcl π hπ ρ hρ)]
    have hD_sub : D ⊆ dom F₀ := by
      intro z hz
      obtain ⟨F, hFB, haF, hzF⟩ := hB z hz
      exact (hdom_F₀ z).mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFB, haF⟩, hzF⟩
    by_cases habdom : ZFSet.pair a b ∈ dom F₀
    · exact ⟨F₀, hF₀M, hF₀_approx, habdom⟩
    · have hStepDef1 : Definable1 M (fun p => ForcesEqStep poset F₀ a b p) := by
        have h0 := definable_forcesEqStep poset
        exact ((h0.spec hF₀M).spec ha).spec hb
      let val_ab := ZFSet.sep (fun p => ForcesEqStep poset F₀ a b p) poset.P
      have hvalM : val_ab ∈ M := TransitiveModel.sep_mem_of_definable hStepDef1 poset.P_mem
      let F₁ := insert (ZFSet.pair (ZFSet.pair a b) val_ab) F₀
      have hF₁M : F₁ ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (TransitiveModel.pair_mem ha hb) hvalM) hF₀M
      have hF₁_func : IsFunction F₁ := by
        refine ⟨fun p hp => ?_, fun z w₁ w₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp₀
          · exact ⟨ZFSet.pair a b, val_ab, rfl⟩
          · exact hF₀_func.1 p hp₀
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
            exact (habdom (mem_dom.mpr ⟨w₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (habdom (mem_dom.mpr ⟨w₁, h1⟩)).elim
          · exact hF₀_func.2 z w₁ w₂ h1 h2
      have hdom_F₁ : dom F₁ = insert (ZFSet.pair a b) (dom F₀) := by
        ext z
        simp only [mem_dom, F₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨w, ⟨rfl, _⟩ | hw⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨w, hw⟩
        · rintro (rfl | ⟨w, hw⟩)
          · exact ⟨val_ab, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨w, Or.inr hw⟩
      have happ_old : ∀ z ∈ dom F₀, apply F₁ z = apply F₀ z := fun z hz =>
        apply_eq_of_mem hF₁_func (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀_func hz))
      have hF₁_approx : IsForcesEqApprox poset F₁ := by
        refine ⟨hF₁_func, fun z hz => ?_, fun x y hxy => ?_⟩
        · rw [hdom_F₁] at hz
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz₀
          · exact ⟨a, b, rfl⟩
          · exact hF₀_approx.2.1 z hz₀
        · rw [hdom_F₁] at hxy
          rcases ZFSet.mem_insert_iff.mp hxy with heq | hxy₀
          · obtain ⟨hxa, hyb⟩ := ZFSet.pair_inj.mp heq
            rw [hxa, hyb]
            have hcl : ∀ π ∈ dom a, ∀ ρ ∈ dom b, ZFSet.pair π ρ ∈ dom F₁ := fun π hπ ρ hρ =>
              hdom_F₁ ▸ ZFSet.mem_insert_of_mem _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))
            refine ⟨hcl, fun p => ?_⟩
            rw [apply_eq_of_mem hF₁_func (ZFSet.mem_insert _ _), ZFSet.mem_sep]
            have hstep_eq : ForcesEqStep poset F₀ a b p ↔ ForcesEqStep poset F₁ a b p := by
              unfold ForcesEqStep
              refine and_congr_right fun _ => and_congr ?_ ?_
              · refine forall_congr' fun π => imp_congr_right fun hπ =>
                  forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
                  forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                  imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                  and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
                  exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr_right fun _ => ?_
                rw [happ_old _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))]
              · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
                  forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
                  forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                  imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                  and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
                  exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr_right fun _ => ?_
                rw [happ_old _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))]
            rw [← hstep_eq]
            exact ⟨And.right, fun h => ⟨h.1, h⟩⟩
          · obtain ⟨hcl, hiff⟩ := hF₀_approx.2.2 x y hxy₀
            refine ⟨fun π hπ ρ hρ => hdom_F₁ ▸ ZFSet.mem_insert_of_mem _ (hcl π hπ ρ hρ),
              fun p => ?_⟩
            rw [happ_old _ hxy₀, hiff p]
            unfold ForcesEqStep
            refine and_congr_right fun _ => and_congr ?_ ?_
            · refine forall_congr' fun π => imp_congr_right fun hπ =>
                forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
                exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
                and_congr_right fun _ => ?_
              rw [happ_old _ (hcl π hπ ρ hρ)]
            · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
                forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
                exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
                and_congr_right fun _ => ?_
              rw [happ_old _ (hcl π hπ ρ hρ)]
      exact ⟨F₁, hF₁M, hF₁_approx, hdom_F₁ ▸ ZFSet.mem_insert _ _⟩

/-- **Definability of atomic equality forcing:** `ForcesEq poset p σ τ` is `Definable3 M`. -/
theorem definable3_forcesEq (poset : ForcingPoset M) :
    Definable3 M (fun p σ τ => ForcesEq poset p σ τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef := definable1_isForcesEqApprox poset
  -- `ForcesEq poset p σ τ ↔ ∃ F ∈ M, IsForcesEqApprox poset F ∧
  --   ∃ c ∈ M, c = pair σ τ ∧ ∃ w ∈ M, pair c w ∈ F ∧ p ∈ w`
  have hEx : DefinablePred M (fun ρ =>
      ∃ F ∈ M, IsForcesEqApprox poset F ∧
        ∃ c ∈ M, c = ZFSet.pair (ρ 1) (ρ 2) ∧
          ∃ w ∈ M, ZFSet.pair c w ∈ F ∧ ρ 0 ∈ w) :=
    DefinablePred.ex
      (hApproxDef.and
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 3 4 0).toDefinable.and
            (DefinablePred.ex
              ((Delta0Pred.pair_mem hTrans hNe 1 0 2).toDefinable.and
                (DefinablePred.mem hNe 3 0))))))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨F, _, hF, c, _, rfl, w, _, hwF, hpw⟩
    have hdom : ZFSet.pair (ρ 1) (ρ 2) ∈ dom F := mem_dom.mpr ⟨w, hwF⟩
    rw [← apply_eq_of_mem hF.1 hwF] at hpw
    exact (hF.mem_apply_iff hdom).mp hpw
  · intro hfeq
    obtain ⟨F, hFM, hF, hdom⟩ := exists_forcesEqApprox_mem poset (hρ 1) (hρ 2)
    have hcM : ZFSet.pair (ρ 1) (ρ 2) ∈ M := TransitiveModel.pair_mem (hρ 1) (hρ 2)
    refine ⟨F, hFM, hF, ZFSet.pair (ρ 1) (ρ 2), hcM, rfl,
      apply F (ZFSet.pair (ρ 1) (ρ 2)), apply_mem hFM hcM, pair_apply_mem hF.1 hdom,
      (hF.mem_apply_iff hdom).mpr hfeq⟩

/-- **Definability of atomic membership forcing:** `ForcesMem poset p σ τ` is `Definable3 M`. -/
theorem definable3_forcesMem (poset : ForcingPoset M) :
    Definable3 M (fun p σ τ => ForcesMem poset p σ τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hEqDef := definable3_forcesEq poset
  -- Express `∃ ρ t, pair ρ t ∈ τ ∧ t ∈ P ∧ r ≤ t ∧ ForcesEq poset r σ ρ`
  -- using `∃ dτ ∈ M, dτ = dom τ ∧ ...`
  have hInner : DefinablePred M (fun ρ =>
      ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 7 ∧ poset.Le (ρ 2) (ρ 0) ∧
        ForcesEq poset (ρ 2) (ρ 6) (ρ 1)) :=
    (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable.and
      ((poset.delta0_le 2 0).toDefinable.and
        (hEqDef.reindex (fun | 0 => 2 | 1 => 6 | 2 => 1 | n => n)))
  have hR : DefinablePred M (fun ρ =>
      poset.Le (ρ 0) (ρ 1) ∧
        ∃ η ∈ ρ 2, ∃ t ∈ poset.P,
          ZFSet.pair η t ∈ ρ 5 ∧ poset.Le (ρ 0) t ∧ ForcesEq poset (ρ 0) (ρ 4) η) :=
    (poset.delta0_le 0 1).toDefinable.and
      (DefinablePred.bex hTrans 2 (DefinablePred.bex_const hTrans poset.P_mem hInner))
  have hQ : DefinablePred M (fun ρ =>
      poset.Le (ρ 0) (ρ 2) →
        ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
          ∃ η ∈ ρ 1, ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 4 ∧ poset.Le r t ∧ ForcesEq poset r (ρ 3) η) :=
    (poset.delta0_le 0 2).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
  have hWrapped : DefinablePred M (fun ρ =>
      ρ 0 ∈ poset.P ∧
      ∃ dτ ∈ M, dτ = dom (ρ 2) ∧
        ∀ q ∈ poset.P, poset.Le q (ρ 0) →
          ∃ r ∈ poset.P, poset.Le r q ∧
            ∃ η ∈ dτ, ∃ t ∈ poset.P,
              ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ ForcesEq poset r (ρ 1) η) :=
    (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 3 0).toDefinable.and
          (DefinablePred.ball_const hTrans poset.P_mem hQ)))
  refine hWrapped.of_iff fun ρ hρ => ?_
  unfold ForcesMem
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨dτ, _, rfl, hall⟩ q hq hqp
    obtain ⟨r, hrP, hrq, η, _, t, htP, hηt, hrt, hfeq⟩ := hall q hq hqp
    exact ⟨r, hrP, hrq, η, t, hηt, htP, hrt, hfeq⟩
  · intro hall
    refine ⟨dom (ρ 2), dom_mem (hρ 2), rfl, fun q hq hqp => ?_⟩
    obtain ⟨r, hrP, hrq, η, t, hηt, htP, hrt, hfeq⟩ := hall q hq hqp
    exact ⟨r, hrP, hrq, η, mem_dom.mpr ⟨t, hηt⟩, t, htP, hηt, hrt, hfeq⟩

end TopologyByExample.Forcing
