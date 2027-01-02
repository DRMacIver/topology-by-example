/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Basic
public import TopologyByExample.Forcing.Names.Valuation

/-!
# The truth lemma

A formula holds in the generic extension `M[G]` if and only if some condition in `G` forces it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The generalization to a class of names was written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-! ### Atomic Truth Lemmas (`=` and `∈`) -/

/-- Truth Lemma for atomic equality: `σ^G = τ^G ↔ ∃ p ∈ G, p ⊩* σ = τ`. -/
theorem truth_eq {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {σ τ : ZFSet.{u}} (hσM : σ ∈ M) (hτM : τ ∈ M)
    (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    val G σ = val G τ ↔ ∃ p ∈ G, ForcesEq poset p σ τ := by
  have hTrans := TransitiveModel.trans (M := M)
  induction hr : σ.rank using WellFoundedLT.induction generalizing σ τ with
  | ind α ih =>
    constructor
    · -- Backward: `val G σ = val G τ → ∃ p ∈ G, p ⊩* σ = τ`
      intro heq
      -- Consider `Q p := ForcesEq poset p σ τ ∨ (witness of failure of half 1) ∨ (half 2)`.
      let Fail1 : ZFSet.{u} → Prop := fun p =>
        ∃ π ∈ dom σ, ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧ poset.Le p s ∧
          ∀ r ∈ poset.P, poset.Le r p →
            ∀ ρ ∈ dom τ, ∀ t ∈ poset.P, ZFSet.pair ρ t ∈ τ → poset.Le r t →
              ¬ ForcesEq poset r π ρ
      let Fail2 : ZFSet.{u} → Prop := fun p =>
        ∃ ρ ∈ dom τ, ∃ t ∈ poset.P, ZFSet.pair ρ t ∈ τ ∧ poset.Le p t ∧
          ∀ r ∈ poset.P, poset.Le r p →
            ∀ π ∈ dom σ, ∀ s ∈ poset.P, ZFSet.pair π s ∈ σ → poset.Le r s →
              ¬ ForcesEq poset r π ρ
      let Q : ZFSet.{u} → Prop := fun p => ForcesEq poset p σ τ ∨ Fail1 p ∨ Fail2 p
      have hQDef : Definable1 M Q := by
        have hEqDef := definable3_forcesEq poset
        have hF0 : Definable1 M (fun p => ForcesEq poset p σ τ) := by
          have h := (hEqDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hσM
          exact h.spec hτM
        have hFail1Def : Definable1 M Fail1 := by
          have hNe := TransitiveModel.nonempty (M := M)
          have hNo : DefinablePred M (fun ρ =>
              ZFSet.pair (ρ 1) (ρ 0) ∈ τ → poset.Le (ρ 2) (ρ 0) →
                ¬ ForcesEq poset (ρ 2) (ρ 4) (ρ 1)) :=
            (Delta0Pred.pair_mem_const hTrans hNe hτM 1 0).toDefinable.imp
              ((poset.delta0_le 2 0).toDefinable.imp
                (hEqDef.reindex (fun | 0 => 2 | 1 => 4 | 2 => 1 | n => n)).not)
          have hAllR : DefinablePred M (fun ρ =>
              poset.Le (ρ 0) (ρ 3) →
                ∀ η ∈ dom τ, ∀ t ∈ poset.P,
                  ZFSet.pair η t ∈ τ → poset.Le (ρ 0) t → ¬ ForcesEq poset (ρ 0) (ρ 2) η) :=
            (poset.delta0_le 0 3).toDefinable.imp
              (DefinablePred.ball_const hTrans (dom_mem hτM)
                (DefinablePred.ball_const hTrans poset.P_mem hNo))
          exact DefinablePred.bex_const hTrans (dom_mem hσM)
            (DefinablePred.bex_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hσM 1 0).toDefinable.and
                ((poset.delta0_le 2 0).toDefinable.and
                  (DefinablePred.ball_const hTrans poset.P_mem hAllR))))
        have hFail2Def : Definable1 M Fail2 := by
          have hNe := TransitiveModel.nonempty (M := M)
          have hNo : DefinablePred M (fun ρ =>
              ZFSet.pair (ρ 1) (ρ 0) ∈ σ → poset.Le (ρ 2) (ρ 0) →
                ¬ ForcesEq poset (ρ 2) (ρ 1) (ρ 4)) :=
            (Delta0Pred.pair_mem_const hTrans hNe hσM 1 0).toDefinable.imp
              ((poset.delta0_le 2 0).toDefinable.imp
                (hEqDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 4 | n => n)).not)
          have hAllR : DefinablePred M (fun ρ =>
              poset.Le (ρ 0) (ρ 3) →
                ∀ π ∈ dom σ, ∀ s ∈ poset.P,
                  ZFSet.pair π s ∈ σ → poset.Le (ρ 0) s → ¬ ForcesEq poset (ρ 0) π (ρ 2)) :=
            (poset.delta0_le 0 3).toDefinable.imp
              (DefinablePred.ball_const hTrans (dom_mem hσM)
                (DefinablePred.ball_const hTrans poset.P_mem hNo))
          exact DefinablePred.bex_const hTrans (dom_mem hτM)
            (DefinablePred.bex_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hτM 1 0).toDefinable.and
                ((poset.delta0_le 2 0).toDefinable.and
                  (DefinablePred.ball_const hTrans poset.P_mem hAllR))))
        exact hF0.or (hFail1Def.or hFail2Def)
      have hQdense : ∀ q ∈ poset.P, poset.Le q poset.one →
          ∃ r ∈ poset.P, poset.Le r q ∧ Q r := by
        intro q hq _
        by_cases hfeq : ForcesEq poset q σ τ
        · exact ⟨q, hq, poset.le_refl q hq, Or.inl hfeq⟩
        · rw [forcesEq_iff] at hfeq
          have hnot : ¬ ((∀ π s, ZFSet.pair π s ∈ σ → s ∈ poset.P →
              ∀ u ∈ poset.P, poset.Le u q → poset.Le u s →
                ∃ r ∈ poset.P, poset.Le r u ∧ ∃ ρ t, ZFSet.pair ρ t ∈ τ ∧ t ∈ poset.P ∧
                  poset.Le r t ∧ ForcesEq poset r π ρ) ∧
              (∀ ρ t, ZFSet.pair ρ t ∈ τ → t ∈ poset.P →
                ∀ u ∈ poset.P, poset.Le u q → poset.Le u t →
                  ∃ r ∈ poset.P, poset.Le r u ∧ ∃ π s, ZFSet.pair π s ∈ σ ∧ s ∈ poset.P ∧
                    poset.Le r s ∧ ForcesEq poset r π ρ)) :=
            fun h => hfeq ⟨hq, h⟩
          rcases not_and_or.mp hnot with h1 | h2
          · push Not at h1
            obtain ⟨π, s, hπs, hsP, u, huP, huq, hus, hno⟩ := h1
            refine ⟨u, huP, huq, Or.inr (Or.inl ⟨π, mem_dom.mpr ⟨s, hπs⟩, s, hsP, hπs, hus, ?_⟩)⟩
            intro r hrP hru ρ _ t htP hρt hrt
            exact hno r hrP hru ρ t hρt htP hrt
          · push Not at h2
            obtain ⟨ρ, t, hρt, htP, u, huP, huq, hut, hno⟩ := h2
            refine ⟨u, huP, huq, Or.inr (Or.inr ⟨ρ, mem_dom.mpr ⟨t, hρt⟩, t, htP, hρt, hut, ?_⟩)⟩
            intro r hrP hru π _ s hsP hπs hrs
            exact hno r hrP hru π s hπs hsP hrs
      obtain ⟨p, hpG, hpQ, _⟩ := hG.meets_definable_denseBelow hG.one_mem hQDef hQdense
      rcases hpQ with hfeq | hfail1 | hfail2
      · exact ⟨p, hpG, hfeq⟩
      · obtain ⟨π, hπdom, s, hsP, hπs, hps, hno⟩ := hfail1
        have hsG : s ∈ G := hG.upward hpG hsP hps
        have hmem : val G π ∈ val G τ := heq ▸ mem_val.mpr ⟨π, s, hπs, hsG, rfl⟩
        obtain ⟨ρ, t, hρt, htG, hvaleq⟩ := mem_val.mp hmem
        have hπM : π ∈ M := hTrans (dom_mem hσM) hπdom
        have hρdom : ρ ∈ dom τ := mem_dom.mpr ⟨t, hρt⟩
        have hρM : ρ ∈ M := hTrans (dom_mem hτM) hρdom
        obtain ⟨u, huG, huF⟩ :=
          (ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) hπM hρM
            (hσ.of_pair_mem hπs).1 (hτ.of_pair_mem hρt).1 rfl).mp hvaleq.symm
        obtain ⟨r₁, hr₁G, hr₁p, hr₁t⟩ := hG.directed hpG htG
        obtain ⟨r, hrG, hrr₁, hru⟩ := hG.directed hr₁G huG
        exact (hno r (hG.subset hrG) (hrr₁.trans hr₁p) ρ hρdom t (hG.subset htG) hρt
          (hrr₁.trans hr₁t) (huF.mono hru)).elim
      · obtain ⟨ρ, hρdom, t, htP, hρt, hpt, hno⟩ := hfail2
        have htG : t ∈ G := hG.upward hpG htP hpt
        have hmem : val G ρ ∈ val G σ := heq.symm ▸ mem_val.mpr ⟨ρ, t, hρt, htG, rfl⟩
        obtain ⟨π, s, hπs, hsG, hvaleq⟩ := mem_val.mp hmem
        have hπdom : π ∈ dom σ := mem_dom.mpr ⟨s, hπs⟩
        have hπM : π ∈ M := hTrans (dom_mem hσM) hπdom
        have hρM : ρ ∈ M := hTrans (dom_mem hτM) hρdom
        obtain ⟨u, huG, huF⟩ :=
          (ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) hπM hρM
            (hσ.of_pair_mem hπs).1 (hτ.of_pair_mem hρt).1 rfl).mp hvaleq
        obtain ⟨r₁, hr₁G, hr₁p, hr₁s⟩ := hG.directed hpG hsG
        obtain ⟨r, hrG, hrr₁, hru⟩ := hG.directed hr₁G huG
        exact (hno r (hG.subset hrG) (hrr₁.trans hr₁p) π hπdom s (hG.subset hsG) hπs
          (hrr₁.trans hr₁s) (huF.mono hru)).elim
    · -- Forward: `∃ p ∈ G, p ⊩* σ = τ → val G σ = val G τ`
      rintro ⟨p, hpG, hpF⟩
      ext x
      rw [mem_val, mem_val]
      constructor
      · rintro ⟨π, s, hπs, hsG, rfl⟩
        obtain ⟨q, hqG, hqp, hqs⟩ := hG.directed hpG hsG
        have hπdom : π ∈ dom σ := mem_dom.mpr ⟨s, hπs⟩
        have hπM : π ∈ M := hTrans (dom_mem hσM) hπdom
        let Q : ZFSet.{u} → Prop := fun r =>
          ∃ ρ ∈ dom τ, ∃ t ∈ poset.P, ZFSet.pair ρ t ∈ τ ∧ poset.Le r t ∧ ForcesEq poset r π ρ
        have hQDef : Definable1 M Q := by
          have hNe := TransitiveModel.nonempty (M := M)
          have hEqDef := definable3_forcesEq poset
          have hEqπ : DefinablePred M (fun ρ => ForcesEq poset (ρ 2) π (ρ 1)) :=
            (hEqDef.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n)).spec hπM
          exact DefinablePred.bex_const hTrans (dom_mem hτM)
            (DefinablePred.bex_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hτM 1 0).toDefinable.and
                ((poset.delta0_le 2 0).toDefinable.and hEqπ)))
        have hQdense : ∀ u ∈ poset.P, poset.Le u q → ∃ r ∈ poset.P, poset.Le r u ∧ Q r := by
          intro u hu huq
          obtain ⟨r, hrP, hru, ρ, t, hρt, htP, hrt, hrF⟩ :=
            ((forcesEq_iff poset).mp hpF).2.1 π s hπs (hG.subset hsG) u hu
              (huq.trans hqp) (huq.trans hqs)
          exact ⟨r, hrP, hru, ρ, mem_dom.mpr ⟨t, hρt⟩, t, htP, hρt, hrt, hrF⟩
        obtain ⟨r, hrG, ⟨ρ, hρdom, t, htP, hρt, hrt, hrF⟩, _⟩ :=
          hG.meets_definable_denseBelow hqG hQDef hQdense
        have hρM : ρ ∈ M := hTrans (dom_mem hτM) hρdom
        have hvaleq : val G π = val G ρ :=
          (ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) hπM hρM
            (hσ.of_pair_mem hπs).1 (hτ.of_pair_mem hρt).1 rfl).mpr ⟨r, hrG, hrF⟩
        exact ⟨ρ, t, hρt, hG.upward hrG htP hrt, hvaleq.symm⟩
      · rintro ⟨ρ, t, hρt, htG, rfl⟩
        obtain ⟨q, hqG, hqp, hqt⟩ := hG.directed hpG htG
        have hρdom : ρ ∈ dom τ := mem_dom.mpr ⟨t, hρt⟩
        have hρM : ρ ∈ M := hTrans (dom_mem hτM) hρdom
        let Q : ZFSet.{u} → Prop := fun r =>
          ∃ π ∈ dom σ, ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧ poset.Le r s ∧ ForcesEq poset r π ρ
        have hQDef : Definable1 M Q := by
          have hNe := TransitiveModel.nonempty (M := M)
          have hEqDef := definable3_forcesEq poset
          have hEqρ : DefinablePred M (fun η => ForcesEq poset (η 2) (η 1) ρ) :=
            (hEqDef.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).spec hρM
          exact DefinablePred.bex_const hTrans (dom_mem hσM)
            (DefinablePred.bex_const hTrans poset.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hσM 1 0).toDefinable.and
                ((poset.delta0_le 2 0).toDefinable.and hEqρ)))
        have hQdense : ∀ u ∈ poset.P, poset.Le u q → ∃ r ∈ poset.P, poset.Le r u ∧ Q r := by
          intro u hu huq
          obtain ⟨r, hrP, hru, π, s, hπs, hsP, hrs, hrF⟩ :=
            ((forcesEq_iff poset).mp hpF).2.2 ρ t hρt (hG.subset htG) u hu
              (huq.trans hqp) (huq.trans hqt)
          exact ⟨r, hrP, hru, π, mem_dom.mpr ⟨s, hπs⟩, s, hsP, hπs, hrs, hrF⟩
        obtain ⟨r, hrG, ⟨π, hπdom, s, hsP, hπs, hrs, hrF⟩, _⟩ :=
          hG.meets_definable_denseBelow hqG hQDef hQdense
        have hπM : π ∈ M := hTrans (dom_mem hσM) hπdom
        have hvaleq : val G π = val G ρ :=
          (ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) hπM hρM
            (hσ.of_pair_mem hπs).1 (hτ.of_pair_mem hρt).1 rfl).mpr ⟨r, hrG, hrF⟩
        exact ⟨π, s, hπs, hG.upward hrG hsP hrs, hvaleq⟩

/-- Truth Lemma for atomic membership: `σ^G ∈ τ^G ↔ ∃ p ∈ G, p ⊩* σ ∈ τ`. -/
theorem truth_mem {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {σ τ : ZFSet.{u}} (hσM : σ ∈ M) (hτM : τ ∈ M)
    (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    val G σ ∈ val G τ ↔ ∃ p ∈ G, ForcesMem poset p σ τ := by
  have hTrans := TransitiveModel.trans (M := M)
  constructor
  · intro hmem
    obtain ⟨ρ, t, hρt, htG, hvaleq⟩ := mem_val.mp hmem
    have hρM : ρ ∈ M := hTrans (dom_mem hτM) (mem_dom.mpr ⟨t, hρt⟩)
    obtain ⟨u, huG, huF⟩ :=
      (truth_eq hG hσM hρM hσ (hτ.of_pair_mem hρt).1).mp hvaleq.symm
    obtain ⟨p, hpG, hpt, hpu⟩ := hG.directed htG huG
    refine ⟨p, hpG, hG.subset hpG, fun q hq hqp =>
      ⟨q, hq, poset.le_refl q hq, ρ, t, hρt, hG.subset htG, hqp.trans hpt,
        huF.mono (hqp.trans hpu)⟩⟩
  · rintro ⟨p, hpG, hpF⟩
    let Q : ZFSet.{u} → Prop := fun r =>
      ∃ ρ ∈ dom τ, ∃ t ∈ poset.P, ZFSet.pair ρ t ∈ τ ∧ poset.Le r t ∧ ForcesEq poset r σ ρ
    have hQDef : Definable1 M Q := by
      have hNe := TransitiveModel.nonempty (M := M)
      have hEqDef := definable3_forcesEq poset
      have hEqσ : DefinablePred M (fun η => ForcesEq poset (η 2) σ (η 1)) :=
        (hEqDef.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n)).spec hσM
      exact DefinablePred.bex_const hTrans (dom_mem hτM)
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hτM 1 0).toDefinable.and
            ((poset.delta0_le 2 0).toDefinable.and hEqσ)))
    have hQdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Q r := by
      intro q hq hqp
      obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hrF⟩ := hpF.2 q hq hqp
      exact ⟨r, hrP, hrq, ρ, mem_dom.mpr ⟨t, hρt⟩, t, htP, hρt, hrt, hrF⟩
    obtain ⟨r, hrG, ⟨ρ, hρdom, t, htP, hρt, hrt, hrF⟩, _⟩ :=
      hG.meets_definable_denseBelow hpG hQDef hQdense
    have hρM : ρ ∈ M := hTrans (dom_mem hτM) hρdom
    have hvaleq : val G σ = val G ρ :=
      (truth_eq hG hσM hρM hσ (hτ.of_pair_mem hρt).1).mpr ⟨r, hrG, hrF⟩
    exact mem_val.mpr ⟨ρ, t, hρt, hG.upward hrG htP hrt, hvaleq.symm⟩

/-! ### Full Truth Lemma -/

/-- The extension obtained by interpreting the names satisfying `H` in `M`. -/
def nameExtension (M : Set ZFSet.{u}) (H : ZFSet.{u} → Prop) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  { x | ∃ τ ∈ M, H τ ∧ val G τ = x }

/-- The truth lemma for any definable class of names. The only change in the
forcing relation is the domain of the existential quantifier. -/
theorem truth_over {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {H : ZFSet.{u} → Prop} (hd : Definable1 M H) (hn : ∀ τ ∈ M, H τ → IsName poset.P τ)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, H (ρ i)) :
    Realize (nameExtension M H G) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, ForcesOver poset H φ p ρ := by
  induction φ generalizing ρ with
  | mem i j =>
    exact truth_mem hG (hρM i) (hρM j)
      (hn _ (hρM i) (hρName i)) (hn _ (hρM j) (hρName j))
  | eq i j =>
    exact truth_eq hG (hρM i) (hρM j)
      (hn _ (hρM i) (hρName i)) (hn _ (hρM j) (hρName j))
  | and φ ψ ih₁ ih₂ =>
    rw [realize_and, ih₁ hρM hρName, ih₂ hρM hρName]
    constructor
    · rintro ⟨⟨p₁, hp₁G, hp₁⟩, ⟨p₂, hp₂G, hp₂⟩⟩
      obtain ⟨r, hrG, hr₁, hr₂⟩ := hG.directed hp₁G hp₂G
      exact ⟨r, hrG, hp₁.mono hr₁, hp₂.mono hr₂⟩
    · rintro ⟨p, hpG, h₁, h₂⟩
      exact ⟨⟨p, hpG, h₁⟩, ⟨p, hpG, h₂⟩⟩
  | not φ ih =>
    rw [realize_not, ih hρM hρName]
    constructor
    · intro hnot
      let Q : ZFSet.{u} → Prop := fun p =>
        ForcesOver poset H φ p ρ ∨ ForcesOver poset H (.not φ) p ρ
      have hQDef : Definable1 M Q :=
        (definable1_forcesOver poset hd φ hρM).or
          (definable1_forcesOver poset hd (.not φ) hρM)
      have hQdense : ∀ q ∈ poset.P, poset.Le q poset.one → ∃ r ∈ poset.P, poset.Le r q ∧ Q r := by
        intro q hq _
        by_cases hqnot : ForcesOver poset H (.not φ) q ρ
        · exact ⟨q, hq, poset.le_refl q hq, Or.inr hqnot⟩
        · unfold ForcesOver at hqnot
          push Not at hqnot
          obtain ⟨r, hrP, hrq, hrφ⟩ := hqnot hq
          exact ⟨r, hrP, hrq, Or.inl hrφ⟩
      obtain ⟨p, hpG, hpφ | hpnφ, _⟩ := hG.meets_definable_denseBelow hG.one_mem hQDef hQdense
      · exact (hnot ⟨p, hpG, hpφ⟩).elim
      · exact ⟨p, hpG, hpnφ⟩
    · rintro ⟨p, hpG, hpnot⟩ ⟨q, hqG, hqφ⟩
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      exact hpnot.2 r (hG.subset hrG) hrp (hqφ.mono hrq)
  | ex φ ih =>
    rw [realize_ex]
    constructor
    · rintro ⟨x, ⟨τ, hτM, hτName, rfl⟩, hx⟩
      have hcomp : envCons (val G τ) (val G ∘ ρ) = val G ∘ envCons τ ρ := by
        funext i; cases i <;> rfl
      rw [hcomp] at hx
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun i => by
        cases i with | zero => exact hτM | succ i => exact hρM i
      have hN' : ∀ i, H (envCons τ ρ i) := fun i => by
        cases i with | zero => exact hτName | succ i => exact hρName i
      obtain ⟨p, hpG, hpφ⟩ := (ih hM' hN').mp hx
      refine ⟨p, hpG, hG.subset hpG, fun q hq hqp =>
        ⟨q, hq, poset.le_refl q hq, τ, hτM, hτName, hpφ.mono hqp⟩⟩
    · rintro ⟨p, hpG, hpEx⟩
      let Q : ZFSet.{u} → Prop := fun r =>
        ∃ τ ∈ M, H τ ∧ ForcesOver poset H φ r (envCons τ ρ)
      have hQDef : Definable1 M Q := by
        have hr : Definable2 M (fun τ r => ForcesOver poset H φ r (envCons τ ρ)) :=
          definable_forcesOver_apply poset hd φ (.var 1) (.cons (.var 0) (.params hρM))
        exact DefinablePred.ex (hd.and hr)
      have hQdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Q r :=
        hpEx.2
      obtain ⟨r, hrG, ⟨τ, hτM, hτName, hrφ⟩, _⟩ :=
        hG.meets_definable_denseBelow hpG hQDef hQdense
      refine ⟨val G τ, ⟨τ, hτM, hτName, rfl⟩, ?_⟩
      have hcomp : envCons (val G τ) (val G ∘ ρ) = val G ∘ envCons τ ρ := by
        funext i; cases i <;> rfl
      rw [hcomp]
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun i => by
        cases i with | zero => exact hτM | succ i => exact hρM i
      have hN' : ∀ i, H (envCons τ ρ i) := fun i => by
        cases i with | zero => exact hτName | succ i => exact hρName i
      exact (ih hM' hN').mpr ⟨r, hrG, hrφ⟩

/-- **The Forcing Theorem (Truth Lemma):** for every formula `φ : ZFFormula`, `M`-generic `G`,
and assignment `ρ` of `P`-names in `M`, `M[G] ⊨ φ(ρ^G)` iff some `p ∈ G` forces `φ(ρ)`. -/
theorem truth_lemma {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, IsName poset.P (ρ i)) :
    Realize (genericExtension M poset.P G) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, Forces poset φ p ρ :=
  truth_over hG (definable1_isName poset.P_mem) (fun _ _ h => h) φ hρM hρName

end TopologyByExample.Forcing
