/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions

/-!
# Names

Names for a forcing poset, that is, sets of pairs of a name and a condition, and the definability of
the class of names in a transitive model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Rank Inequalities for Kuratowski Pairs -/

theorem rank_lt_of_pair_mem_left {σ p τ : ZFSet.{u}} (h : ZFSet.pair σ p ∈ τ) :
    σ.rank < τ.rank := by
  have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := ZFSet.mem_pair.mpr (Or.inl rfl)
  exact ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans (ZFSet.rank_lt_of_mem h)

theorem rank_lt_of_pair_mem_right {σ p τ : ZFSet.{u}} (h : ZFSet.pair σ p ∈ τ) :
    p.rank < τ.rank := by
  have h1 : p ∈ ({σ, p} : ZFSet.{u}) := ZFSet.mem_pair.mpr (Or.inr rfl)
  have h2 : ({σ, p} : ZFSet.{u}) ∈ ZFSet.pair σ p := ZFSet.mem_pair.mpr (Or.inr rfl)
  exact ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans (ZFSet.rank_lt_of_mem h)

theorem rank_lt_of_mem_dom {σ τ : ZFSet.{u}} (h : σ ∈ dom τ) : σ.rank < τ.rank :=
  let ⟨_, hp⟩ := mem_dom.mp h
  rank_lt_of_pair_mem_left hp

/-! ### `P`-Names and Their Definability inside `M` -/

/-- `IsName P τ` means `τ` is a `P`-name: every element of `τ` is a pair `⟨σ, p⟩` with `p ∈ P`
and `σ` a `P`-name. -/
def IsName (P : ZFSet.{u}) (τ : ZFSet.{u}) : Prop :=
  ∀ z ∈ τ, ∃ σ : dom τ, ∃ p ∈ P, z = ZFSet.pair σ.val p ∧ IsName P σ.val
termination_by τ.rank
decreasing_by exact rank_lt_of_mem_dom σ.property

theorem isName_iff {P τ : ZFSet.{u}} :
    IsName P τ ↔ ∀ z ∈ τ, ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ P ∧ IsName P σ := by
  rw [IsName]
  refine forall_congr' fun z => imp_congr_right fun hz => ?_
  constructor
  · rintro ⟨⟨σ, _⟩, p, hpP, rfl, hσ⟩
    exact ⟨σ, p, rfl, hpP, hσ⟩
  · rintro ⟨σ, p, rfl, hpP, hσ⟩
    exact ⟨⟨σ, mem_dom.mpr ⟨p, hz⟩⟩, p, hpP, rfl, hσ⟩

theorem IsName.of_pair_mem {P τ σ p : ZFSet.{u}} (hτ : IsName P τ) (h : ZFSet.pair σ p ∈ τ) :
    IsName P σ ∧ p ∈ P := by
  obtain ⟨σ', p', heq, hp', hσ'⟩ := isName_iff.mp hτ _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨hσ', hp'⟩

theorem isName_empty (P : ZFSet.{u}) : IsName P ∅ :=
  isName_iff.mpr fun _ h => (ZFSet.notMem_empty _ h).elim

/-- A `Δ₀` witness predicate for `IsName P`: a set `S` closed under passing from any `x ∈ S`
to the first coordinates of pairs in `x` (with second coordinates in `P`). -/
def IsNameSet (P S : ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ z ∈ x, ∃ σ ∈ S, ∃ p ∈ P, z = ZFSet.pair σ p

theorem IsNameSet.isName {P S : ZFSet.{u}} (hS : IsNameSet P S) {x : ZFSet.{u}} (hx : x ∈ S) :
    IsName P x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    rw [isName_iff]
    intro z hzx
    obtain ⟨σ, hσS, p, hpP, rfl⟩ := hS x hx z hzx
    exact ⟨σ, p, rfl, hpP, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hzx) hσS rfl⟩

theorem delta0_isNameSet {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hPM : P ∈ M) :
    Delta0Pred M (fun ρ => IsNameSet P (ρ 0)) :=
  Delta0Pred.ball TransitiveModel.trans 0
    (Delta0Pred.ball TransitiveModel.trans 0
      (Delta0Pred.bex TransitiveModel.trans 2
        (Delta0Pred.bex_const TransitiveModel.trans hPM
          (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))))

/-- Every `P`-name in `M` belongs to some `IsNameSet P S` with `S ∈ M`. -/
theorem IsName.exists_nameSet_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : ZFSet.{u}} (hPM : P ∈ M) {τ : ZFSet.{u}} (hτM : τ ∈ M) (hτ : IsName P τ) :
    ∃ S ∈ M, τ ∈ S ∧ IsNameSet P S := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNS : Definable1 M (IsNameSet P) := (delta0_isNameSet hPM).toDefinable
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    -- Collect name-sets for all pairs `z = ⟨σ, p⟩ ∈ τ`.
    let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
      fun z S => IsNameSet P S ∧ ∃ σ ∈ S, ∃ p ∈ P, z = ZFSet.pair σ p
    have hQDef : Definable2 M Q := by
      have h1 : DefinablePred M (fun ρ => IsNameSet P (ρ 1)) :=
        hNS.reindex (fun | 0 => 1 | n => n)
      have h2 : DefinablePred M (fun ρ =>
          ∃ σ ∈ ρ 1, ∃ p ∈ P, ρ 0 = ZFSet.pair σ p) :=
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex_const hTrans hPM
            (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2))).toDefinable
      exact h1.and h2
    have hex : ∀ z ∈ τ, ∃ S ∈ M, Q z S := by
      intro z hzt
      obtain ⟨σ, p, rfl, hpP, hσ⟩ := isName_iff.mp hτ z hzt
      have hσM : σ ∈ M :=
        hTrans (hTrans hτM hzt) (ZFSet.mem_pair.mpr (Or.inl rfl)) |>
          fun h => hTrans h (ZFSet.mem_singleton.mpr rfl)
      obtain ⟨S, hSM, hσS, hSns⟩ := ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hzt) hσM hσ rfl
      exact ⟨S, hSM, hSns, σ, hσS, p, hpP, rfl⟩
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hQDef hτM hex
    let B' := ZFSet.sep (IsNameSet P) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hNS hBM
    let S := insert τ (ZFSet.sUnion B')
    have hSM : S ∈ M := TransitiveModel.insert_mem hτM (TransitiveModel.sUnion_mem hB'M)
    refine ⟨S, hSM, ZFSet.mem_insert _ _, fun x hx z hzx => ?_⟩
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxU
    · obtain ⟨Si, hSiB, hSiNS, σ, hσSi, p, hpP, rfl⟩ := hB z hzx
      refine ⟨σ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr
        ⟨Si, ZFSet.mem_sep.mpr ⟨hSiB, hSiNS⟩, hσSi⟩), p, hpP, rfl⟩
    · obtain ⟨Si, hSiB', hxSi⟩ := ZFSet.mem_sUnion.mp hxU
      obtain ⟨σ, hσSi, p, hpP, rfl⟩ := (ZFSet.mem_sep.mp hSiB').2 x hxSi z hzx
      exact ⟨σ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr ⟨Si, hSiB', hσSi⟩), p, hpP, rfl⟩

/-- `IsName P` is definable (`Σ₁`) inside `M`. -/
theorem definable1_isName {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hPM : P ∈ M) :
    Definable1 M (IsName P) := by
  have hNS := (delta0_isNameSet hPM).toDefinable
  have hEx : DefinablePred M (fun ρ => ∃ S ∈ M, ρ 0 ∈ S ∧ IsNameSet P S) :=
    DefinablePred.ex ((DefinablePred.mem TransitiveModel.nonempty 1 0).and hNS)
  refine hEx.of_iff fun ρ hρ => ?_
  exact ⟨fun ⟨S, _, h0S, hS⟩ => hS.isName h0S, fun h => h.exists_nameSet_mem hPM (hρ 0)⟩

/-- Names for a smaller set of conditions are names. -/
theorem isName_of_subset {P Q τ : ZFSet.{u}} (h : P ⊆ Q) (hτ : IsName P τ) : IsName Q τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with | _ o ih
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hτ z hz
  exact ⟨σ, p, rfl, h hp, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hz) hσ rfl⟩

end TopologyByExample.Forcing
