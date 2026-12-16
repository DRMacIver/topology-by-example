/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Order.DirSupClosed
public import Mathlib.Order.Interval.Set.InitialSeg
public import Mathlib.Order.SuccPred.InitialSeg
public import TopologyByExample.Forcing.Layer011

/-!
# `TopologyByExample.Forcing.Layer013`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Bridge.Order
section _Consolidated_001

/-!
# Order-theoretic transfer between ordinal types and von Neumann ordinals

Further pieces of the transfer kit of `TopologyByExample.Forcing.Bridge.Universe`, for comparing
the forcing library's combinatorial notions on a von Neumann ordinal `o.toZFSet` with Lean-level
notions on `o.ToType`.

## Main results

* `mem_toZFSetOrderIso_iff`: the elements of the von Neumann ordinal of `a` are those of the
  earlier elements.
* `isLimitOrdinal_toZFSetOrderIso_iff`: the library's limit ordinals correspond to successor
  limits of `o.ToType`.
* `sep_toZFSet_eq_setEquivSubset`: a separation subset of `o.toZFSet` is the image of a `Set`.
* `card_setEquivSubset_le_aleph0_iff`: the corresponding `ZFSet` is countable iff the set is.
* `dirSupClosed_iff_forall_isCofinal_Iio`: in a linear order, closure under directed suprema is
  closure under limits of cofinal subsets of initial segments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### Closure under directed suprema in a linear order -/

/-- In a linear order, a set is closed under suprema of nonempty directed subsets iff it contains
every `a` that has something below it and below which the set is cofinal. -/
theorem dirSupClosed_iff_forall_isCofinal_Iio {α : Type*} [LinearOrder α] {s : Set α} :
    DirSupClosed s ↔ ∀ a, (∃ b, b < a) → (∀ b < a, ∃ c ∈ s, b < c ∧ c < a) → a ∈ s := by
  constructor
  · intro hs a ⟨b₀, hb₀⟩ hcof
    obtain ⟨c₀, hc₀, -, hc₀a⟩ := hcof b₀ hb₀
    refine hs (d := s ∩ Set.Iio a) Set.inter_subset_left ⟨c₀, hc₀, hc₀a⟩
      (.of_linearOrder _) ⟨fun c hc => hc.2.le, fun u hu => ?_⟩
    by_contra! hua
    obtain ⟨c, hc, huc, hca⟩ := hcof u hua
    exact (hu ⟨hc, hca⟩).not_gt huc
  · intro hs d hds ⟨c₀, hc₀⟩ _ a ha
    by_cases had : a ∈ d
    · exact hds had
    · have hlt : ∀ c ∈ d, c < a := fun c hc =>
        (ha.1 hc).lt_of_ne fun h => had (h ▸ hc)
      refine hs a ⟨c₀, hlt c₀ hc₀⟩ fun b hb => ?_
      by_contra! hno
      exact hb.not_ge (ha.2 fun c hc => not_lt.mp fun hbc => (hno c (hds hc) hbc).not_gt
        (hlt c hc))

/-! ### Elements of von Neumann ordinals -/

variable {o : Ordinal.{u}}

/-- The von Neumann ordinal corresponding to an element of `o.ToType` is a subset of
`o.toZFSet`. -/
theorem toZFSetOrderIso_subset (a : o.ToType) :
    (toZFSetOrderIso o a : ZFSet.{u}) ⊆ o.toZFSet :=
  (ZFSet.isOrdinal_toZFSet o).isTransitive.subset_of_mem (toZFSetOrderIso o a).property

/-- The elements of the von Neumann ordinal corresponding to `a` are those corresponding to the
elements below `a`. -/
theorem mem_toZFSetOrderIso_iff {a : o.ToType} {x : ZFSet.{u}} :
    x ∈ (toZFSetOrderIso o a : ZFSet.{u}) ↔ ∃ b < a, (toZFSetOrderIso o b : ZFSet.{u}) = x := by
  constructor
  · intro hx
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq (toZFSetOrderIso_subset a hx)
    exact ⟨b, toZFSetOrderIso_mem_iff.1 hx, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    exact toZFSetOrderIso_mem_iff.2 hb

/-- The von Neumann ordinal corresponding to `a` is empty iff `a` is minimal. -/
theorem toZFSetOrderIso_eq_empty_iff {a : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) = ∅ ↔ IsMin a := by
  rw [ZFSet.eq_empty, isMin_iff_forall_not_lt]
  simp only [mem_toZFSetOrderIso_iff, not_exists, not_and]
  exact ⟨fun h b hb => h _ b hb rfl, fun h _ b hb _ => h b hb⟩

/-- Going to `o.ToType` and back gives the original von Neumann ordinal. -/
theorem coe_toZFSetOrderIso_symm (x : {x : ZFSet.{u} // x ∈ o.toZFSet}) :
    (toZFSetOrderIso o ((toZFSetOrderIso o).symm x) : ZFSet.{u}) = x.val := by
  rw [OrderIso.apply_symm_apply]

/-- The library's limit ordinals among the elements of `o.toZFSet` correspond to the successor
limits of `o.ToType`. -/
theorem isLimitOrdinal_toZFSetOrderIso_iff {a : o.ToType} :
    IsLimitOrdinal (toZFSetOrderIso o a : ZFSet.{u}) ↔ Order.IsSuccLimit a := by
  rw [coe_toZFSetOrderIso, isLimitOrdinal_toZFSet_iff,
    ← Set.principalSegIio_apply (j := o) (Ordinal.ToType.mk.symm a),
    PrincipalSeg.isSuccLimit_apply_iff]
  exact Ordinal.ToType.mk.symm.toInitialSeg.isSuccLimit_apply_iff

/-! ### Subsets -/

/-- Going from a `ZFSet` subset of `o.toZFSet` to a `Set` and back gives the original subset. -/
theorem coe_setEquivSubset_symm (B : {A : ZFSet.{u} // A ⊆ o.toZFSet}) :
    (setEquivSubset o ((setEquivSubset o).symm B) : ZFSet.{u}) = B.val := by
  rw [Equiv.apply_symm_apply]

/-- Distinct sets correspond to distinct `ZFSet`s. -/
theorem coe_setEquivSubset_inj {A B : Set o.ToType} :
    (setEquivSubset o A : ZFSet.{u}) = setEquivSubset o B ↔ A = B :=
  ⟨fun h => (setEquivSubset o).injective (Subtype.ext h), fun h => h ▸ rfl⟩

/-- A separation subset of `o.toZFSet` corresponds to the set of elements of `o.ToType` whose
von Neumann ordinals satisfy the predicate. -/
theorem sep_toZFSet_eq_setEquivSubset (P : ZFSet.{u} → Prop) :
    ZFSet.sep P o.toZFSet = setEquivSubset o {a | P (toZFSetOrderIso o a)} := by
  ext x
  rw [ZFSet.mem_sep, mem_setEquivSubset]
  constructor
  · rintro ⟨hx, hP⟩
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hx
    exact ⟨a, hP, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨(toZFSetOrderIso o a).property, ha⟩

/-- The `ZFSet` corresponding to `A` is countable iff `A` is. -/
theorem card_setEquivSubset_le_aleph0_iff {A : Set o.ToType} :
    ZFSet.card (setEquivSubset o A : ZFSet.{u}) ≤ ℵ₀ ↔ A.Countable := by
  rw [card_setEquivSubset, Cardinal.le_aleph0_iff_set_countable]

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Theorem
section _Consolidated_002

/-!
# The Forcing Theorem (Truth Lemma)

This file proves the **Truth Lemma** for classic `M[G]` forcing: for any `M`-generic filter `G`
on `poset`, any formula `φ : ZFFormula`, and any assignment `ρ` of `P`-names in `M`,

```
Realize (genericExtension M poset.P G) φ (val G ∘ ρ) ↔ ∃ p ∈ G, Forces poset φ p ρ.
```

Combined with the Definability Lemma (`Relation.lean`), this forms the full Forcing Theorem.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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

/-- **The Forcing Theorem (Truth Lemma):** for every formula `φ : ZFFormula`, `M`-generic `G`,
and assignment `ρ` of `P`-names in `M`, `M[G] ⊨ φ(ρ^G)` iff some `p ∈ G` forces `φ(ρ)`. -/
theorem truth_lemma {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, IsName poset.P (ρ i)) :
    Realize (genericExtension M poset.P G) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, Forces poset φ p ρ := by
  induction φ generalizing ρ with
  | mem i j =>
    exact truth_mem hG (hρM i) (hρM j) (hρName i) (hρName j)
  | eq i j =>
    exact truth_eq hG (hρM i) (hρM j) (hρName i) (hρName j)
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
      let Q : ZFSet.{u} → Prop := fun p => Forces poset φ p ρ ∨ Forces poset (.not φ) p ρ
      have hQDef : Definable1 M Q :=
        (definable1_forces poset φ hρM).or (definable1_forces poset (.not φ) hρM)
      have hQdense : ∀ q ∈ poset.P, poset.Le q poset.one → ∃ r ∈ poset.P, poset.Le r q ∧ Q r := by
        intro q hq _
        by_cases hqnot : Forces poset (.not φ) q ρ
        · exact ⟨q, hq, poset.le_refl q hq, Or.inr hqnot⟩
        · unfold Forces at hqnot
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
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun i => by
        cases i with | zero => exact hτName | succ i => exact hρName i
      obtain ⟨p, hpG, hpφ⟩ := (ih hM' hN').mp hx
      refine ⟨p, hpG, hG.subset hpG, fun q hq hqp =>
        ⟨q, hq, poset.le_refl q hq, τ, hτM, hτName, hpφ.mono hqp⟩⟩
    · rintro ⟨p, hpG, hpEx⟩
      let Q : ZFSet.{u} → Prop := fun r =>
        ∃ τ ∈ M, IsName poset.P τ ∧ Forces poset φ r (envCons τ ρ)
      have hQDef : Definable1 M Q := by
        -- Specialize `definable_forces poset φ` at parameters `ρ`.
        have hF := definable_forces poset φ
        have hPair : Definable2 M (fun τ r =>
            IsName poset.P τ ∧ Forces poset φ r (envCons τ ρ)) := by
          obtain ⟨ψ, σ, hσ, hψ⟩ := hF
          have hFor : Definable2 M (fun τ r => Forces poset φ r (envCons τ ρ)) := by
            refine ⟨ψ.reindex (fun n =>
              if n = 0 then 2
              else if n = 2 then 0
              else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
              else 2 * (2 * (n / 2) + 1) + 1), interleave ρ σ, interleave_mem hρM hσ,
              fun η hη => ?_⟩
            rw [realize_reindex]
            have hcomp : interleave η (interleave ρ σ) ∘
                (fun n =>
                  if n = 0 then 2
                  else if n = 2 then 0
                  else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
                  else 2 * (2 * (n / 2) + 1) + 1) =
                interleave (envCons (η 1) (envCons (η 0) ρ)) σ := by
              funext n
              rcases n with _ | _ | _ | m
              · simp [interleave]
              · simp [interleave]
              · simp [interleave]
              · simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false,
                  ↓reduceIte, show m + 3 ≠ 2 by omega]
                by_cases hpar : (m + 3) % 2 = 0
                · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
                  simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
                  unfold interleave
                  simp only [hpar, ↓reduceIte]
                  conv_rhs => rw [hk]
                  rfl
                · simp only [hpar, ↓reduceIte, interleave_odd]
                  unfold interleave
                  simp [hpar]
            rw [hcomp]
            have harg : ∀ i, envCons (η 1) (envCons (η 0) ρ) i ∈ M := fun i => by
              rcases i with _ | _ | i
              · exact hη 1
              · exact hη 0
              · exact hρM i
            simpa using hψ (envCons (η 1) (envCons (η 0) ρ)) harg
          exact (definable1_isName poset.P_mem).and hFor
        exact DefinablePred.ex hPair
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
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun i => by
        cases i with | zero => exact hτName | succ i => exact hρName i
      exact (ih hM' hN').mpr ⟨r, hrG, hrφ⟩

end TopologyByExample.Forcing

end
end _Consolidated_002
