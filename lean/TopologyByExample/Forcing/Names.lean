/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Generic

/-!
# `P`-Names, Valuation, and Generic Extensions `M[G]`

This file defines the core name machinery for classic `M[G]` forcing:

* `IsName P τ`: `τ` is a `P`-name (hereditarily a set of pairs `⟨σ, p⟩` with `p ∈ P`), together
  with its definability inside `M` (`definable1_isName`).
* `check one x` (`x̌`): canonical check name for `x ∈ M`, proved `∈ M` and definable via `wfRec`.
* `gDot poset` (`Ġ`): canonical name for the generic filter `G`, proved `∈ M`.
* `val G τ` (`τ^G`): valuation of a `P`-name by `G`, and `genericExtension M P G` (`M[G]`).
* Basic structural theorems on `M[G]`: transitivity, countability, `M ⊆ M[G]`, `G ∈ M[G]`,
  and rank bound `(val G τ).rank ≤ τ.rank`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-! ### Check Names `x̌` and Canonical Generic Name `Ġ` -/

/-- The step function for check names: given `r = { (y, y̌) | y ∈ x }`, return
`{ ⟨y̌, one⟩ | y ∈ x }`. -/
def checkStep (one : ZFSet.{u}) (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ran r) {one}

/-- Canonical check name `x̌` for a ground-model set `x`, using top condition `one`. -/
def check (one : ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (checkStep one) x

theorem mem_check {one x z : ZFSet.{u}} :
    z ∈ check one x ↔ ∃ y ∈ x, z = ZFSet.pair (check one y) one := by
  rw [check, wfRec_eq, checkStep, ZFSet.mem_prod]
  constructor
  · rintro ⟨a, ha, b, hb, rfl⟩
    rw [ZFSet.mem_singleton] at hb
    obtain ⟨y, hy⟩ := mem_ran.mp ha
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hb ▸ rfl⟩
  · rintro ⟨y, hyx, rfl⟩
    exact ⟨check one y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩,
      one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem isName_check {P one : ZFSet.{u}} (hone : one ∈ P) (x : ZFSet.{u}) :
    IsName P (check one x) := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨y, hyx, rfl⟩ := mem_check.mp hz
    exact ⟨check one y, one, rfl, hone, ih y hyx⟩

private theorem definable3_checkStep {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun x r y => y = checkStep one x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
        p = ZFSet.pair a b ∧ z = ZFSet.pair b one) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.isPair hTrans hNe 1 0 6).spec hone)))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
        p = ZFSet.pair a b → ZFSet.pair b one ∈ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.pair_mem hTrans hNe 1 0 8).spec hone))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold checkStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_prod]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl⟩ := hfwd z hzy
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · rintro ⟨b, hbr, c, hc, rfl⟩
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact hc ▸ hbwd (ZFSet.pair a b) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
        (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ b _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_prod] at hzy
      obtain ⟨b, hbr, c, hc, rfl⟩ := hzy
      rw [ZFSet.mem_singleton] at hc
      obtain ⟨a, ha⟩ := mem_ran.mp hbr
      exact ⟨ZFSet.pair a b, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
        ZFSet.mem_singleton.mpr rfl, {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hc ▸ rfl⟩
    · rw [heq, ZFSet.mem_prod]
      exact ⟨b, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, one, ZFSet.mem_singleton.mpr rfl, rfl⟩

theorem check_mem {M : Set ZFSet.{u}} [TransitiveModel M] {one x : ZFSet.{u}}
    (hone : one ∈ M) (hx : x ∈ M) : check one x ∈ M :=
  wfRec_mem
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone) hx

theorem definable2_check {M : Set ZFSet.{u}} [TransitiveModel M] {one : ZFSet.{u}}
    (hone : one ∈ M) : Definable2 M (fun x y => y = check one x) :=
  wfRec_definable
    (fun _ _ _ hr => TransitiveModel.prod_mem (ran_mem hr) (TransitiveModel.singleton_mem hone))
    (definable3_checkStep hone)

/-- Canonical name `Ġ = { ⟨p̌, p⟩ | p ∈ P }` for the generic filter `G`. -/
def gDot (P one : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun p : P => ZFSet.pair (check one p.val) p.val)

theorem mem_gDot {P one z : ZFSet.{u}} :
    z ∈ gDot P one ↔ ∃ p ∈ P, z = ZFSet.pair (check one p) p := by
  unfold gDot
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨p, hp⟩, h⟩ => ⟨p, hp, h.symm⟩, fun ⟨p, hp, h⟩ => ⟨⟨p, hp⟩, h.symm⟩⟩

theorem isName_gDot {P one : ZFSet.{u}} (hone : one ∈ P) : IsName P (gDot P one) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨p, hpP, rfl⟩ := mem_gDot.mp hz
  exact ⟨check one p, p, rfl, hpP, isName_check hone p⟩

theorem gDot_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    gDot poset.P poset.one ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun p z => z = ZFSet.pair (check poset.one p) p) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 0) ∧ ρ 1 = ZFSet.pair c (ρ 0)) :=
      DefinablePred.ex
        (((definable2_check poset.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (Delta0Pred.isPair hTrans hNe 0 1 2).toDefinable)
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨c, _, rfl, hz⟩
      exact hz
    · intro hz
      exact ⟨check poset.one (ρ 0), check_mem poset.one_mem (hρ 0), rfl, hz⟩
  have hfun : ∀ p ∈ poset.P, ∃! z, z ∈ M ∧ z = ZFSet.pair (check poset.one p) p := by
    intro p hp
    have hpM := hTrans poset.P_mem hp
    exact ⟨ZFSet.pair (check poset.one p) p,
      ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, rfl⟩,
      fun z ⟨_, hz⟩ => hz⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.replacement_of_definable hDef poset.P_mem hfun
  have heq : gDot poset.P poset.one = b := by
    ext z
    rw [mem_gDot, hb]
    constructor
    · rintro ⟨p, hpP, rfl⟩
      have hpM := hTrans poset.P_mem hpP
      exact ⟨TransitiveModel.pair_mem (check_mem poset.one_mem hpM) hpM, p, hpP, rfl⟩
    · rintro ⟨_, p, hpP, rfl⟩
      exact ⟨p, hpP, rfl⟩
  exact heq ▸ hbM

/-! ### Valuation `val G τ` and Generic Extension `M[G]` -/

/-- Auxiliary `Small` instance for the filtered set of pairs active under `G`. -/
instance small_val_sub (G : Set ZFSet.{u}) (τ : ZFSet.{u}) :
    Small.{u} { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } :=
  small_of_injective
    (f := fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
      (⟨z.val, z.property.1⟩ : τ))
    (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- Valuation `τ^G` of a `P`-name `τ` under a filter `G`. -/
def val (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
    val G (Classical.choose z.property.2))
termination_by τ.rank
decreasing_by
  obtain ⟨p, hpair, _⟩ := Classical.choose_spec z.property.2
  exact rank_lt_of_pair_mem_left (hpair ▸ z.property.1)

theorem mem_val {G : Set ZFSet.{u}} {τ x : ZFSet.{u}} :
    x ∈ val G τ ↔ ∃ σ p, ZFSet.pair σ p ∈ τ ∧ p ∈ G ∧ val G σ = x := by
  rw [val, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨z, hzτ, hex⟩, rfl⟩
    obtain ⟨p, hpair, hpG⟩ := Classical.choose_spec hex
    exact ⟨Classical.choose hex, p, hpair ▸ hzτ, hpG, rfl⟩
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    have hex : ∃ σ' p', ZFSet.pair σ p = ZFSet.pair σ' p' ∧ p' ∈ G := ⟨σ, p, rfl, hpG⟩
    refine ⟨⟨ZFSet.pair σ p, hmem, hex⟩, ?_⟩
    obtain ⟨p', hpair, _⟩ := Classical.choose_spec hex
    obtain ⟨hσeq, _⟩ := ZFSet.pair_inj.mp hpair
    exact congrArg (val G) hσeq.symm

theorem val_empty (G : Set ZFSet.{u}) : val G ∅ = ∅ := by
  ext x
  simp [mem_val]

theorem val_check {G : Set ZFSet.{u}} {one : ZFSet.{u}} (hone : one ∈ G) (x : ZFSet.{u}) :
    val G (check one x) = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [mem_val]
    constructor
    · rintro ⟨σ, p, hmem, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hmem
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
      rwa [ih y hyx]
    · intro hzx
      exact ⟨check one z, one, mem_check.mpr ⟨z, hzx, rfl⟩, hone, ih z hzx⟩

theorem val_gDot {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    val G (gDot poset.P poset.one) = genericSet poset G := by
  ext x
  rw [mem_val, mem_genericSet hG.subset]
  constructor
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    obtain ⟨p', _, hpair⟩ := mem_gDot.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rwa [val_check hG.one_mem]
  · intro hxG
    exact ⟨check poset.one x, x, mem_gDot.mpr ⟨x, hG.subset hxG, rfl⟩, hxG,
      val_check hG.one_mem x⟩

/-- Rank never increases under valuation: `(val G τ).rank ≤ τ.rank`. -/
theorem rank_val_le (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : (val G τ).rank ≤ τ.rank := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [ZFSet.rank_le_iff]
    intro x hx
    obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hx
    have hlt : σ.rank < τ.rank := rank_lt_of_pair_mem_left hmem
    exact (ih σ.rank (hr ▸ hlt) σ rfl).trans_lt (hr ▸ hlt)

/-- The generic extension `M[G] = { τ^G | τ ∈ M, IsName P τ }`. -/
def genericExtension (M : Set ZFSet.{u}) (P : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x : ZFSet.{u} | ∃ τ ∈ M, IsName P τ ∧ val G τ = x }

/-- `M[G]` is a transitive class whenever `M` is transitive. -/
theorem isTransitiveClass_genericExtension {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    IsTransitiveClass (genericExtension M P G) := by
  rintro x y ⟨τ, hτM, hτName, rfl⟩ hyx
  obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hyx
  have hσM : σ ∈ M :=
    hM (hM (hM hτM hmem) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  exact ⟨σ, hσM, (hτName.of_pair_mem hmem).1, rfl⟩

/-- The ground model `M` is a subset of `M[G]`. -/
theorem subset_genericExtension {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {G : Set ZFSet.{u}} (hone : poset.one ∈ G) :
    M ⊆ genericExtension M poset.P G :=
  fun x hxM => ⟨check poset.one x, check_mem poset.one_mem hxM,
    isName_check poset.one_mem_P x, val_check hone x⟩

/-- The generic filter (as a `ZFSet`) belongs to `M[G]`. -/
theorem genericSet_mem_genericExtension {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    genericSet poset G ∈ genericExtension M poset.P G :=
  ⟨gDot poset.P poset.one, gDot_mem poset, isName_gDot poset.one_mem_P, val_gDot hG⟩

/-- If `M` is countable, then `M[G]` is countable. -/
theorem countable_genericExtension {M : Set ZFSet.{u}} (hM : M.Countable)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    (genericExtension M P G).Countable := by
  have hsub : genericExtension M P G ⊆ val G '' M := by
    rintro x ⟨τ, hτM, _, rfl⟩
    exact ⟨τ, hτM, rfl⟩
  exact (hM.image (val G)).mono hsub

/-- Simple name constructors used for Pairing and Union in `M[G]`. -/
def upairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair σ one, ZFSet.pair τ one}

theorem isName_upairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (upairName one σ τ) := by
  rw [isName_iff]
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ⟨σ, one, rfl, hone, hσ⟩
  · exact ⟨τ, one, rfl, hone, hτ⟩

theorem val_upairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (upairName one σ τ) = {val G σ, val G τ} := by
  ext x
  rw [mem_val, ZFSet.mem_pair]
  constructor
  · rintro ⟨η, p, hmem, _, rfl⟩
    rcases ZFSet.mem_pair.mp hmem with h | h <;>
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h
      simp
  · rintro (rfl | rfl)
    · exact ⟨σ, one, ZFSet.mem_pair.mpr (Or.inl rfl), hone, rfl⟩
    · exact ⟨τ, one, ZFSet.mem_pair.mpr (Or.inr rfl), hone, rfl⟩

/-- Union name `⋃̃ τ = { ⟨π, r⟩ | ∃ σ p q, ⟨σ, p⟩ ∈ τ ∧ ⟨π, q⟩ ∈ σ ∧ r ≤ p ∧ r ≤ q }`. -/
def unionName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun π r => ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
      ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q)
    (tc τ) poset.P

theorem unionName_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτM : τ ∈ M) : unionName poset τ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun π r =>
      ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
        ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q) :=
    (Delta0Pred.bex_const hTrans (dom_mem hτM)
      (Delta0Pred.bex_const hTrans poset.P_mem
        (Delta0Pred.bex_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hτM 2 1).and
            ((Delta0Pred.pair_mem hTrans hNe 3 0 2).and
              ((poset.delta0_le 4 1).and (poset.delta0_le 4 0))))))).toDefinable
  exact TransitiveModel.pairSep_mem hDef (tc_mem hτM) poset.P_mem

theorem isName_unionName {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτ : IsName poset.P τ) : IsName poset.P (unionName poset τ) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨π, _, r, hrP, rfl, σ, _, p, _, q, _, hστ, hπσ, _, _⟩ := ZFSet.mem_pairSep.mp hz
  have hσ := (hτ.of_pair_mem hστ).1
  exact ⟨π, r, rfl, hrP, (hσ.of_pair_mem hπσ).1⟩

theorem val_unionName {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) {τ : ZFSet.{u}} :
    val G (unionName poset τ) = ZFSet.sUnion (val G τ) := by
  ext x
  rw [mem_val, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨π, r, hmem, hrG, rfl⟩
    obtain ⟨π', _, r', _, hpair, σ, _, p, hpP, q, hqP, hστ, hπσ, hrp, hrq⟩ :=
      ZFSet.mem_pairSep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    refine ⟨val G σ, mem_val.mpr ⟨σ, p, hστ, hG.upward hrG hpP hrp, rfl⟩,
      mem_val.mpr ⟨π, q, hπσ, hG.upward hrG hqP hrq, rfl⟩⟩
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨σ, p, hστ, hpG, rfl⟩ := mem_val.mp hy
    obtain ⟨π, q, hπσ, hqG, rfl⟩ := mem_val.mp hxy
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    have hπU : π ∈ tc τ := by
      have htc := isTransitive_tc τ
      have h1 : ZFSet.pair σ p ∈ tc τ := subset_tc τ hστ
      have h2 : ({σ} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h1
      have h3 : σ ∈ tc τ := htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h2
      have h4 : ZFSet.pair π q ∈ tc τ := htc.mem_trans hπσ h3
      have h5 : ({π} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h4
      exact htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h5
    refine ⟨π, r, ZFSet.mem_pairSep.mpr ⟨π, hπU, r, hG.subset hrG, rfl, σ, mem_dom.mpr ⟨p, hστ⟩,
      p, hG.subset hpG, q, hG.subset hqG, hστ, hπσ, hrp, hrq⟩, hrG, rfl⟩

end TopologyByExample.Forcing
