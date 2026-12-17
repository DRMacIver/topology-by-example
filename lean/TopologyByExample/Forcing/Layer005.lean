/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer004

/-!
# `TopologyByExample.Forcing.Layer005`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Bridge.Transfer
section _Consolidated_001

/-!
# Transfer from countable transitive models to the universe

If a sentence of the language of set theory holds in every countable transitive model of ZFC
(`CTM.{u}`), then it holds in the universe `Set.univ : Set ZFSet.{u}`. This is the classical
argument: a countable elementary substructure `S ⪯ ZFSet.{u}` (downward Löwenheim–Skolem) has a
Mostowski collapse that is a countable transitive model, and the collapse preserves satisfaction of
every formula (`realize_mostowskiCollapse_image`), so the sentence holds in the collapse if and only
if it holds in `S`, if and only if it holds in the universe.

## Main results

* `satisfies_univ_of_forall_ctm`: if every `CTM.{u}` satisfies `φ`, so does `Set.univ`.
* `satisfies_univ_imp_of_forall_ctm`: if every `CTM.{u}` satisfies `φ → ψ`, then `Set.univ`
  satisfying `φ` gives `Set.univ` satisfying `ψ`.

The only assumption on the universe is the one in the definition of `CTM`: the models are the
`TransitiveModel`s of the framework. Nothing is assumed about `Set.univ` beyond its being
`ZFSet.{u}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

private theorem natToZF_injective' : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- Downward Löwenheim–Skolem for `ZFSet.{u}` in the language `setLang`: there is a countable
elementary substructure. -/
theorem exists_countable_elementarySubstructure :
    ∃ S : setLang.ElementarySubstructure ZFSet.{u}, (S : Set ZFSet.{u}).Countable := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective'
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  refine ⟨S, ?_⟩
  have hmk : #S = Cardinal.aleph0 := by
    simpa using hcard
  exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le

/-- For a sentence `φ`, the Mostowski collapse of an elementary substructure `S ⪯ ZFSet.{u}`
satisfies `φ` if and only if the universe does. -/
theorem satisfies_mostowskiCollapse_image_iff
    (S : setLang.ElementarySubstructure ZFSet.{u}) {φ : ZFFormula} (hφ : φ.IsSentence) :
    Satisfies (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ↔
      Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨e, heS⟩ : (S : Set ZFSet.{u}).Nonempty :=
    ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hρS : ∀ _ : ℕ, e ∈ (S : Set ZFSet.{u}) := fun _ => heS
  have hext := isExtensionalIn_elementarySubstructure S
  set π := mostowskiCollapse (S : Set ZFSet.{u}) with hπ
  have h1 := realize_mostowskiCollapse_image hext φ (fun _ => e) hρS
  have h2 := realize_elementarySubstructure_iff S φ (fun _ => e) hρS
  have h3 := realize_of_isSentence (M := (Set.univ : Set ZFSet.{u})) hφ (fun _ : ℕ => e)
  have h4 := realize_of_isSentence
    (M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) hφ (π ∘ fun _ : ℕ => e)
  exact h4.symm.trans (h1.trans (h2.trans h3))

/-- **Transfer.** A sentence satisfied by every countable transitive model of ZFC in `ZFSet.{u}`
is satisfied by the universe `Set.univ : Set ZFSet.{u}`. -/
theorem satisfies_univ_of_forall_ctm {φ : ZFFormula} (hφ : φ.IsSentence)
    (h : ∀ M : CTM.{u}, Satisfies M.carrier φ) : Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hφ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩)

/-- Consequence for implications: if every countable transitive model satisfies `φ → ψ`, then
`ψ` holds in the universe whenever `φ` does. -/
theorem satisfies_univ_imp_of_forall_ctm {φ ψ : ZFFormula} (hφ : φ.IsSentence)
    (hψ : ψ.IsSentence) (h : ∀ M : CTM.{u}, Satisfies M.carrier φ → Satisfies M.carrier ψ)
    (hu : Satisfies (Set.univ : Set ZFSet.{u}) φ) : Satisfies (Set.univ : Set ZFSet.{u}) ψ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hψ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩
      ((satisfies_mostowskiCollapse_image_iff S hφ).mpr hu))

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.Ordinals
section _Consolidated_002

/-!
# Ordinals, Well-Founded `∈`-Recursion, and Rank inside Transitive Models

This file develops the core recursion infrastructure over any `[TransitiveModel M]`:

* Basic ordinal closure properties inside `M` (`IsLimitOrdinal`, suprema `sUnion` of ordinals).
* The **Well-Founded `∈`-Recursion Theorem** inside `M`: for any definable class operation
  `G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}` preserving `M`, the recursive function `wfRec G`
  preserves `M` (`wfRec_mem`) and has a `Definable2 M` graph (`wfRec_definable`).
* Immediate applications: **transitive closure** `tc x ∈ M` and **ordinal rank**
  `x.rank.toZFSet ∈ M` (both proved definable inside `M`).

This theorem is the main engine behind Milestone 2: `IsName`, check names `check x`, and the
mutual rank recursion for atomic weak forcing (`p ⊩* σ = τ`, `p ⊩* σ ∈ τ`) all instantiate
`wfRec` directly.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Ordinals in `TransitiveModel M` -/

/-- A von Neumann ordinal `α` is a limit ordinal if it is nonempty and closed under successor. -/
def IsLimitOrdinal (α : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal α ∧ α ≠ ∅ ∧ ∀ β ∈ α, insert β β ∈ α

/-- The union (supremum) of a set of von Neumann ordinals is a von Neumann ordinal. -/
theorem isOrdinal_sUnion {a : ZFSet.{u}} (ha : ∀ x ∈ a, ZFSet.IsOrdinal x) :
    ZFSet.IsOrdinal (ZFSet.sUnion a) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨ZFSet.IsTransitive.sUnion' fun x hx => (ha x hx).isTransitive, fun y hy => ?_⟩
  obtain ⟨x, hxa, hyx⟩ := ZFSet.mem_sUnion.mp hy
  exact (ha x hxa).mem hyx

/-- Every ordinal of a transitive model `M` has its successor in `M`, and every set of ordinals
in `M` has its supremum in `M`. -/
theorem succ_ordinal_mem {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}} (hα : α ∈ M) :
    insert α α ∈ M :=
  TransitiveModel.insert_mem hα hα

/-! ### Well-Founded `∈`-Recursion inside `TransitiveModel M` -/

/-- External well-founded `∈`-recursion on `ZFSet.{u}`:
`wfRec G x = G x { (y, wfRec G y) | y ∈ x }`. -/
def wfRec (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  G x (ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val)))
termination_by x
decreasing_by exact y.property

/-- The graph of `wfRec G` restricted to `x`. -/
def wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val))

theorem wfRec_eq (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    wfRec G x = G x (wfRecGraph G x) := by
  rw [wfRec, wfRecGraph]

theorem mem_wfRecGraph {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {x p : ZFSet.{u}} :
    p ∈ wfRecGraph G x ↔ ∃ y ∈ x, p = ZFSet.pair y (wfRec G y) := by
  unfold wfRecGraph
  rw [ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hy⟩, rfl⟩
    exact ⟨y, hy, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨⟨y, hy⟩, rfl⟩

/-- `IsWfRecApprox G f` means `f` is a function on a transitive domain satisfying the recursive
equation `f(z) = G z (f ↾ z)` at every `z ∈ dom f`. -/
def IsWfRecApprox (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (f : ZFSet.{u}) : Prop :=
  IsFunction f ∧ (dom f).IsTransitive ∧ ∀ z ∈ dom f, apply f z = G z (restrict f z)

/-- Uniqueness of well-founded recursion approximations: any `IsWfRecApprox G f` agrees with
`wfRec G` everywhere on its domain. -/
theorem IsWfRecApprox.apply_eq {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f : ZFSet.{u}}
    (hf : IsWfRecApprox G f) {z : ZFSet.{u}} (hz : z ∈ dom f) :
    apply f z = wfRec G z := by
  induction z using ZFSet.inductionOn with
  | h z ih =>
    rw [hf.2.2 z hz, wfRec_eq]
    congr 1
    ext p
    rw [mem_restrict, mem_wfRecGraph]
    constructor
    · rintro ⟨hpf, y, hyz, w, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hw : w = apply f y := (apply_eq_of_mem hf.1 hpf).symm
      rw [hw, ih y hyz hy_dom]
      exact ⟨y, hyz, rfl⟩
    · rintro ⟨y, hyz, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hpair : ZFSet.pair y (wfRec G y) ∈ f := by
        rw [← ih y hyz hy_dom]
        exact pair_apply_mem hf.1 hy_dom
      exact ⟨hpair, y, hyz, wfRec G y, rfl⟩

/-- Two `IsWfRecApprox G` functions agree on every element of the intersection of their domains. -/
theorem IsWfRecApprox.agree {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f₁ f₂ : ZFSet.{u}}
    (hf₁ : IsWfRecApprox G f₁) (hf₂ : IsWfRecApprox G f₂) {z : ZFSet.{u}}
    (h₁ : z ∈ dom f₁) (h₂ : z ∈ dom f₂) : apply f₁ z = apply f₂ z :=
  (hf₁.apply_eq h₁).trans (hf₂.apply_eq h₂).symm

/-- Definability of `IsWfRecApprox G` inside `M` whenever `G` is definable. -/
theorem definable1_isWfRecApprox {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable1 M (IsWfRecApprox G) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- For `f ∈ M`, `IsWfRecApprox G f` is equivalent to:
  -- `IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ d.IsTransitive ∧
  --   ∀ z ∈ d, ∃ r ∈ M, r = restrict f z ∧ ∃ y ∈ M, pair z y ∈ f ∧ y = G z r`
  have hInner : DefinablePred M (fun ρ =>
      ρ 0 = restrict (ρ 3) (ρ 1) ∧
      ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 3 ∧ y = G (ρ 1) (ρ 0)) := by
    have hR : DefinablePred M (fun ρ => ρ 0 = restrict (ρ 3) (ρ 1)) :=
      (Delta0Pred.isRestrict hTrans hNe 3 1 0).toDefinable
    have hY : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 4 ∧ ρ 0 = G (ρ 2) (ρ 1)) :=
      (Delta0Pred.pair_mem hTrans hNe 2 0 4).toDefinable.and
        (hGDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))
    exact hR.and (DefinablePred.ex hY)
  have hStep : DefinablePred M (fun ρ =>
      ρ 0 = dom (ρ 1) ∧ (ρ 0).IsTransitive ∧
      ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 1) z ∧
        ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = G z r) :=
    (Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
      ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
        (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧
      ∃ d ∈ M, d = dom (ρ 0) ∧ d.IsTransitive ∧
        ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 0) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 0 ∧ y = G z r) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and (DefinablePred.ex hStep)
  refine hFull.of_iff fun ρ hρ => ?_
  have hfM : ρ 0 ∈ M := hρ 0
  unfold IsWfRecApprox
  refine and_congr_right fun hfunc => ?_
  constructor
  · rintro ⟨d, _, rfl, hdTrans, hball⟩
    refine ⟨hdTrans, fun z hz => ?_⟩
    obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hball z hz
    rw [apply_eq_of_mem hfunc hyf, hyG]
  · rintro ⟨hdTrans, hball⟩
    refine ⟨dom (ρ 0), dom_mem hfM, rfl, hdTrans, fun z hz => ?_⟩
    have hzM : z ∈ M := hTrans (dom_mem hfM) hz
    have hrM : restrict (ρ 0) z ∈ M := restrict_mem hfM hzM
    refine ⟨restrict (ρ 0) z, hrM, rfl, apply (ρ 0) z, apply_mem hfM hzM,
      pair_apply_mem hfunc hz, hball z hz⟩

/-- Every `x ∈ M` lies in the domain of an `IsWfRecApprox G` function in `M`. -/
theorem exists_wfRecApprox_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) :
    ∃ f ∈ M, IsWfRecApprox G f ∧ x ∈ dom f := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hPDef : Definable2 M (fun y f => IsWfRecApprox G f ∧ y ∈ dom f) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ y ∈ x, ∃ f ∈ M, IsWfRecApprox G f ∧ y ∈ dom f :=
      fun y hy => ih y hy (hTrans hx hy)
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef hx hex
    let B' := ZFSet.sep (IsWfRecApprox G) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let f₀ := ZFSet.sUnion B'
    have hf₀M : f₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hf₀_func : IsFunction f₀ := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨f, hfB', hpf⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hfB').2.1.1 p hpf
      · obtain ⟨f₁, hf₁B', hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨f₂, hf₂B', hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hf₁B').2
        have ha₂ := (ZFSet.mem_sep.mp hf₂B').2
        have hdom₁ : a ∈ dom f₁ := mem_dom.mpr ⟨b₁, hp₁⟩
        have hdom₂ : a ∈ dom f₂ := mem_dom.mpr ⟨b₂, hp₂⟩
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂]
        exact ha₁.agree ha₂ hdom₁ hdom₂
    have hdom_f₀ : ∀ z, z ∈ dom f₀ ↔ ∃ f ∈ B', z ∈ dom f := by
      intro z
      simp only [mem_dom, f₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, f, hfB', hbf⟩ => ⟨f, hfB', b, hbf⟩,
        fun ⟨f, hfB', b, hbf⟩ => ⟨b, f, hfB', hbf⟩⟩
    have hf₀_approx : IsWfRecApprox G f₀ := by
      refine ⟨hf₀_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        exact (hdom_f₀ w).mpr ⟨f, hfB', (ZFSet.mem_sep.mp hfB').2.2.1.mem_trans hwz hzf⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        have haf : IsWfRecApprox G f := (ZFSet.mem_sep.mp hfB').2
        have hf_sub : f ⊆ f₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨f, hfB', hp⟩
        have happ : apply f₀ z = apply f z :=
          apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hzf))
        have hrest : restrict f₀ z = restrict f z := by
          ext p
          rw [mem_restrict, mem_restrict]
          constructor
          · rintro ⟨hpf₀, y, hyz, w, rfl⟩
            have hyf : y ∈ dom f := haf.2.1.mem_trans hyz hzf
            have hw : w = apply f₀ y := (apply_eq_of_mem hf₀_func hpf₀).symm
            have hwy : apply f₀ y = apply f y :=
              apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hyf))
            rw [hw, hwy]
            exact ⟨pair_apply_mem haf.1 hyf, y, hyz, apply f y, rfl⟩
          · rintro ⟨hpf, h⟩
            exact ⟨hf_sub hpf, h⟩
        rw [happ, hrest, haf.2.2 z hzf]
    have hx_sub : x ⊆ dom f₀ := by
      intro y hyx
      obtain ⟨f, hfB, haf, hyf⟩ := hB y hyx
      exact (hdom_f₀ y).mpr ⟨f, ZFSet.mem_sep.mpr ⟨hfB, haf⟩, hyf⟩
    by_cases hxdom : x ∈ dom f₀
    · exact ⟨f₀, hf₀M, hf₀_approx, hxdom⟩
    · let valx := G x (restrict f₀ x)
      have hvalxM : valx ∈ M := hGM x hx (restrict f₀ x) (restrict_mem hf₀M hx)
      let f₁ := insert (ZFSet.pair x valx) f₀
      have hf₁M : f₁ ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hx hvalxM) hf₀M
      have hf₁_func : IsFunction f₁ := by
        refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp₀
          · exact ⟨x, valx, rfl⟩
          · exact hf₀_func.1 p hp₀
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
            exact (hxdom (mem_dom.mpr ⟨b₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hxdom (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · exact hf₀_func.2 a b₁ b₂ h1 h2
      have hdom_f₁ : dom f₁ = insert x (dom f₀) := by
        ext z
        simp only [mem_dom, f₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨b, ⟨rfl, _⟩ | hb⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨b, hb⟩
        · rintro (rfl | ⟨b, hb⟩)
          · exact ⟨valx, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨b, Or.inr hb⟩
      have hf₁_approx : IsWfRecApprox G f₁ := by
        refine ⟨hf₁_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
        · rw [hdom_f₁] at hz ⊢
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz₀
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hx_sub hwz))
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hf₀_approx.2.1.mem_trans hwz hz₀))
        · rw [hdom_f₁] at hz
          rcases ZFSet.mem_insert_iff.mp hz with hzx | hz₀
          · rw [hzx]
            have happ : apply f₁ x = valx :=
              apply_eq_of_mem hf₁_func (ZFSet.mem_insert _ _)
            have hrest : restrict f₁ x = restrict f₀ x := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyx, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (ZFSet.mem_irrefl y hyx).elim
                · exact ⟨hp₀, y, hyx, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest]
          · have happ : apply f₁ z = apply f₀ z :=
              apply_eq_of_mem hf₁_func
                (ZFSet.mem_insert_of_mem _ (pair_apply_mem hf₀_func hz₀))
            have hrest : restrict f₁ z = restrict f₀ z := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyz, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (hxdom (hf₀_approx.2.1.mem_trans hyz hz₀)).elim
                · exact ⟨hp₀, y, hyz, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest, hf₀_approx.2.2 z hz₀]
      exact ⟨f₁, hf₁M, hf₁_approx, hdom_f₁ ▸ ZFSet.mem_insert x (dom f₀)⟩

/-- **Well-Founded `∈`-Recursion Closure:** `wfRec G` maps `M` into `M`. -/
theorem wfRec_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) : wfRec G x ∈ M := by
  obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef hx
  rw [← haf.apply_eq hxd]
  exact apply_mem hfM hx

/-- **Well-Founded `∈`-Recursion Definability:** the graph of `wfRec G` is `Definable2 M`. -/
theorem wfRec_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable2 M (fun x y => y = wfRec G x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  have hEx : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox G f ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ f) :=
    DefinablePred.ex (hApproxDef.and (Delta0Pred.pair_mem hTrans hNe 1 2 0).toDefinable)
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨f, _, haf, hpf⟩
    have hdom : ρ 0 ∈ dom f := mem_dom.mpr ⟨ρ 1, hpf⟩
    rw [← haf.apply_eq hdom, apply_eq_of_mem haf.1 hpf]
  · intro heq
    obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef (hρ 0)
    refine ⟨f, hfM, haf, ?_⟩
    rw [heq, ← haf.apply_eq hxd]
    exact pair_apply_mem haf.1 hxd

/-! ### Transitive Closure `tc x` and Rank `x.rank.toZFSet` inside `M` -/

/-- Transitive closure of `x`: `tc x = x ∪ ⋃_{y ∈ x} tc y` (defined via `wfRec`). -/
def tc (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (fun x r => x ∪ ZFSet.sUnion (ran r)) x

theorem tc_eq (x : ZFSet.{u}) :
    tc x = x ∪ ZFSet.sUnion (ran (wfRecGraph (fun x r => x ∪ ZFSet.sUnion (ran r)) x)) :=
  wfRec_eq _ x

theorem mem_tc_iff {x z : ZFSet.{u}} : z ∈ tc x ↔ z ∈ x ∨ ∃ y ∈ x, z ∈ tc y := by
  rw [tc_eq, ZFSet.mem_union, ZFSet.mem_sUnion]
  refine or_congr_right ?_
  constructor
  · rintro ⟨t, ht, hzt⟩
    obtain ⟨y, hy⟩ := mem_ran.mp ht
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hzt⟩
  · rintro ⟨y, hyx, hzy⟩
    refine ⟨tc y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, hzy⟩

theorem subset_tc (x : ZFSet.{u}) : x ⊆ tc x :=
  fun _ hz => mem_tc_iff.mpr (Or.inl hz)

theorem isTransitive_tc (x : ZFSet.{u}) : (tc x).IsTransitive := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz w hwz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact mem_tc_iff.mpr (Or.inr ⟨z, hzx, subset_tc z hwz⟩)
    · exact mem_tc_iff.mpr (Or.inr ⟨y, hyx, (ih y hyx).mem_trans hwz hzy⟩)

theorem tc_subset_of_isTransitive {x t : ZFSet.{u}} (hxt : x ⊆ t) (ht : t.IsTransitive) :
    tc x ⊆ t := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact hxt hzx
    · exact ih y hyx (ht.subset_of_mem (hxt hyx)) hzy

private theorem definable3_tcStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = x ∪ ZFSet.sUnion (ran r)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = x ∪ ⋃₀ (ran r)` ↔
  --   `(∀ z ∈ y, z ∈ x ∨ ∃ p ∈ r, ∃ v ∈ p, ∃ t ∈ v, (∃ u ∈ p, ∃ a ∈ u, p = pair a t) ∧ z ∈ t)`
  --   `∧ x ⊆ y ∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → t ⊆ y`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = ZFSet.pair a t ∧ z ∈ t) :=
    (Delta0Pred.ball hTrans 2
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 2
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    (Delta0Pred.mem hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ => ρ 0 ⊆ ρ 2) :=
    (Delta0Pred.subset hTrans hNe 0 2).toDefinable
  have h3 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = ZFSet.pair a t → t ⊆ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                (Delta0Pred.subset hTrans hNe 0 7))))))).toDefinable
  refine (h1.and (h2.and h3)).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hfwd, hsubx, hsubr⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hzx | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt⟩
      · exact Or.inl hzx
      · exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
    · rintro (hzx | ⟨t, htr, hzt⟩)
      · exact hsubx hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact hsubr (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl hzt
  · intro heq
    refine ⟨fun z hzy => ?_, fun z hzx => heq ▸ ZFSet.mem_union.mpr (Or.inl hzx),
      fun p hpr _ _ a _ _ _ t _ hpeq z hzt => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with hzx | ⟨t, htr, hzt⟩
      · exact Or.inl hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzt⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion]
      exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩

/-- The transitive closure of any `x ∈ M` belongs to `M`. -/
theorem tc_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    tc x ∈ M :=
  wfRec_mem (fun _ ha _ hr =>
    TransitiveModel.union_mem ha (TransitiveModel.sUnion_mem (ran_mem hr)))
    definable3_tcStep hx

/-- The rank step operation: `⋃_{t ∈ ran r} insert t t`. -/
private def rankStep (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ran r) ∪ ran r

private theorem wfRec_rankStep_eq (x : ZFSet.{u}) :
    wfRec rankStep x = x.rank.toZFSet := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [wfRec_eq, rankStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨y, hy⟩ := mem_ran.mp htr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [ih y hy'x] at hzt
        obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hzt
        exact ⟨a, ha.trans (ZFSet.rank_lt_of_mem hy'x), rfl⟩
      · obtain ⟨y, hy⟩ := mem_ran.mp hzr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨y.rank, ZFSet.rank_lt_of_mem hy'x, (ih y hy'x).symm⟩
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨y, hyx, hay⟩ := ZFSet.lt_rank_iff.mp ha
      rcases hay.eq_or_lt with rfl | hlt
      · right
        rw [← ih y hyx]
        exact mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩
      · left
        refine ⟨wfRec rankStep y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, ?_⟩
        rw [ih y hyx]
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt

private theorem definable3_rankStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = rankStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = ⋃₀ (ran r) ∪ ran r` ↔
  --   `(∀ z ∈ y, ∃ p ∈ r, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = pair a t ∧ (z ∈ t ∨ z = t))`
  --   `∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → (t ⊆ y ∧ t ∈ y)`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
        p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
        p = ZFSet.pair a t → (t ⊆ ρ 2 ∧ t ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.subset hTrans hNe 0 7).and (Delta0Pred.mem hNe 0 7)))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold rankStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩ := hfwd z hzy
      · exact Or.inl ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with ⟨t, htr, hzt⟩ | hzr
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 1) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

/-- The von Neumann ordinal rank `x.rank.toZFSet` of any `x ∈ M` belongs to `M`. -/
theorem rank_toZFSet_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    x.rank.toZFSet ∈ M := by
  rw [← wfRec_rankStep_eq]
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr)) definable3_rankStep hx

/-- The rank relation `α = x.rank.toZFSet` is definable in `M`. -/
theorem definable2_rank {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M (fun x α => α = x.rank.toZFSet) := by
  have h := wfRec_definable (M := M) (G := rankStep)
    (fun _ _ _ hr => TransitiveModel.union_mem
      (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr))
    definable3_rankStep
  exact h.of_iff fun ρ _ => by dsimp only; rw [wfRec_rankStep_eq]

end TopologyByExample.Forcing

end
end _Consolidated_002
