/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Width
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.RandomTreeIteration.Narrow

/-!
# A poset which adds an antichain to a tree

Let `S` be a tree order on `ω₁` without uncountable chains. A condition is a pair `(a, U)` where `a`
is a finite set and `U` is a set of finite width which contains all predecessors of elements of `a`
and is disjoint from `a`. So `a` consists of incomparable elements. A stronger condition has a
larger finite set and a larger set of finite width.

Two conditions are compatible if the finite set of each is disjoint from the set of finite width of
the other. A limit of a sequence of conditions along an ultrafilter is a condition. This shows that
the poset is ccc and that it is tame.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration Hechler Narrow

/-- The pair `(a, U)` is a condition. -/
@[expose] def TreeCond (w W E Φ S a U : ZFSet.{u}) : Prop :=
  U ⊆ W ∧ (∃ k ∈ w, Width E Φ S k U) ∧ (∀ t ∈ a, ∀ x ∈ W, ZFSet.pair x t ∈ S → x ∈ U) ∧
    ∀ x ∈ a, x ∉ U

/-- The relation `R` on `W` is a copy of the poset in the model `N`. The set `e` pairs each element
of `W` with a condition. -/
structure IsTreeCopy (N : Set ZFSet.{u}) (w W E Φ S R e : ZFSet.{u}) : Prop where
  /-- Every element is paired with a condition. -/
  total : ∀ ξ ∈ W, ∃ a ∈ Φ, ∃ U ∈ N, TreeCond w W E Φ S a U ∧ ZFSet.pair ξ (ZFSet.pair a U) ∈ e
  /-- Every condition is paired with an element. -/
  surj : ∀ a ∈ Φ, ∀ U ∈ N, TreeCond w W E Φ S a U → ∃ ξ ∈ W, ZFSet.pair ξ (ZFSet.pair a U) ∈ e
  /-- The empty set is paired with the weakest condition. -/
  zero : ∀ z ∈ w, z = ∅ → ZFSet.pair z (ZFSet.pair z z) ∈ e
  /-- The relation is the order of the conditions. -/
  le_iff : ∀ ξ ∈ W, ∀ η ∈ W, ∀ a ∈ Φ, ∀ b ∈ Φ, ∀ U ∈ N, ∀ V ∈ N, TreeCond w W E Φ S a U →
    TreeCond w W E Φ S b V → ZFSet.pair ξ (ZFSet.pair a U) ∈ e →
      ZFSet.pair η (ZFSet.pair b V) ∈ e → (ZFSet.pair ξ η ∈ R ↔ b ⊆ a ∧ V ⊆ U)

/-! ### The property is first-order -/

/-- In the model `T` the relation `ρ 1` is a tree order with bounded chains, and `ρ 0` is a copy of
its poset. -/
private def TreeProperty (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, ∃ Φ ∈ T, ∃ E ∈ T, ∃ q ∈ T, ∃ e ∈ T, q = ZFSet.pair Φ E ∧ ρ 3 = ZFSet.pair w q ∧
    IsTreeCopy T w (ρ 2) E Φ (ρ 1) (ρ 0) e

private theorem pure_isTree (W S : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ IsTree T (ρ W) (ρ S)) := by
  have h : PureFormula.{u} (fun T ρ ↦ (∀ η ∈ ρ W, ∃ β ∈ ρ W, ∀ ξ ∈ ρ W, ZFSet.pair ξ η ∈ ρ S →
        ξ ∈ β) ∧ (∀ ξ ∈ ρ W, ∀ ξ' ∈ ρ W, ∀ η ∈ ρ W, ZFSet.pair ξ η ∈ ρ S →
          ZFSet.pair ξ' η ∈ ρ S → Comp (ρ S) ξ ξ') ∧
      ∀ C ∈ T, C ⊆ ρ W → (∀ x ∈ C, ∀ y ∈ C, Comp (ρ S) x y) → ∃ β ∈ ρ W, C ⊆ β) := by
    unfold Comp
    pure_terms <;> exact (PureDelta0.eq _ _).toPureFormula
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.bdd, h.conn, h.chain⟩⟩

private theorem pure_property : PureFormula (TreeProperty.{u}) := by
  have h0 (w W E Φ S a U : ℕ) : PureFormula.{u} (fun _ ρ ↦
      TreeCond (ρ w) (ρ W) (ρ E) (ρ Φ) (ρ S) (ρ a) (ρ U)) := by
    unfold TreeCond Width Fits Comp
    pure_terms <;> exact (PureDelta0.eq _ _).toPureFormula
  have h1 : PureFormula.{u} (fun T ρ ↦ ∀ ξ ∈ ρ 7, ∃ a ∈ ρ 3, ∃ U ∈ T,
      TreeCond (ρ 4) (ρ 7) (ρ 2) (ρ 3) (ρ 6) a U ∧ ZFSet.pair ξ (ZFSet.pair a U) ∈ ρ 0) :=
    pure_ball 7 (pure_bex 4 (pure_ex ((h0 7 10 5 6 9 1 0).and (pure_triple 2 1 0 3))))
  have h2 : PureFormula.{u} (fun T ρ ↦ ∀ a ∈ ρ 3, ∀ U ∈ T,
      TreeCond (ρ 4) (ρ 7) (ρ 2) (ρ 3) (ρ 6) a U →
        ∃ ξ ∈ ρ 7, ZFSet.pair ξ (ZFSet.pair a U) ∈ ρ 0) :=
    pure_ball 3 (pure_all ((h0 6 9 4 5 8 1 0).imp (pure_bex 9 (pure_triple 0 2 1 3))))
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∀ z ∈ ρ 4, z = ∅ →
      ZFSet.pair z (ZFSet.pair z z) ∈ ρ 0) := by
    pure_terms
  have h4 : PureFormula.{u} (fun T ρ ↦ ∀ ξ ∈ ρ 7, ∀ η ∈ ρ 7, ∀ a ∈ ρ 3, ∀ b ∈ ρ 3, ∀ U ∈ T,
      ∀ V ∈ T, TreeCond (ρ 4) (ρ 7) (ρ 2) (ρ 3) (ρ 6) a U →
        TreeCond (ρ 4) (ρ 7) (ρ 2) (ρ 3) (ρ 6) b V → ZFSet.pair ξ (ZFSet.pair a U) ∈ ρ 0 →
          ZFSet.pair η (ZFSet.pair b V) ∈ ρ 0 → (ZFSet.pair ξ η ∈ ρ 5 → b ⊆ a ∧ V ⊆ U) ∧
            (b ⊆ a ∧ V ⊆ U → ZFSet.pair ξ η ∈ ρ 5)) := by
    refine pure_ball 7 (pure_ball 8 (pure_ball 5 (pure_ball 6 (pure_all (pure_all
      ((h0 10 13 8 9 12 3 1).imp ((h0 10 13 8 9 12 2 0).imp ?_)))))))
    pure_terms
  unfold TreeProperty
  refine pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (PureFormula.and ?_ (PureFormula.and ?_
    ((h1.and (h2.and (h3.and h4))).of_iff ?_)))))))
  · exact (PureDelta0.isPair 3 2 1).toPureFormula
  · exact (PureDelta0.isPair 4 1 8).toPureFormula
  · refine fun T _ ρ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, ?_⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, ?_⟩⟩
    · exact fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10 ↦
        iff_def.mpr (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10)
    · exact fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10 ↦
        iff_def.mp (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h7 h8 h9 h10)

/-- The first-order property that defines the copies of the posets of trees, and the first-order
property that a relation is a tree order. -/
theorem exists_treeProperty : ∃ Φt Φc : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φt ∧ PureFormula Φc ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N]
      (ρ : ℕ → ZFSet.{u}), (Φt N ρ ↔ IsTree N (ρ 2) (ρ 1)) ∧
        ∀ E ∈ N, ∀ Φ ∈ N, ρ 3 = ZFSet.pair ZFSet.omega (ZFSet.pair Φ E) →
          (Φc N ρ ↔ ∃ e ∈ N, IsTreeCopy N ZFSet.omega (ρ 2) E Φ (ρ 1) (ρ 0) e) := by
  refine ⟨_, _, pure_isTree 2 1, pure_property, fun N _ ρ ↦ ⟨Iff.rfl, fun E hE Φ hΦ hρ ↦ ⟨?_, ?_⟩⟩⟩
  · rintro ⟨w, _, Φ', _, E', _, q, _, e, he, hq, hp, h⟩
    subst hq
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hρ.symm.trans hp)
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    subst h₁ h₂ h₃
    exact ⟨e, he, h⟩
  · exact fun ⟨e, he, h⟩ ↦ ⟨_, omega_mem, Φ, hΦ, E, hE, _, pair_mem hΦ hE, e, he, rfl, hρ, h⟩

/-! ### Conditions -/

variable {N : Set ZFSet.{u}} [TransitiveModel N] {E Φ S R e a b U V : ZFSet.{u}}

/-- The empty condition. -/
private theorem treeCond_empty {W : ZFSet.{u}} (hE : IsFins (ZFSet.prod ZFSet.omega W) E)
    (hΦ : IsFins W Φ) : TreeCond ZFSet.omega W E Φ S ∅ ∅ :=
  ⟨ZFSet.empty_subset _, ⟨_, zfNat_mem_omega 0, .empty hE hΦ⟩,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The union of two compatible conditions. -/
theorem TreeCond.union {W : ZFSet.{u}} (hE : IsFins (ZFSet.prod ZFSet.omega W) E)
    (hΦ : IsFins W Φ) (h : TreeCond ZFSet.omega W E Φ S a U)
    (h' : TreeCond ZFSet.omega W E Φ S b V) (hab : ∀ x ∈ a, x ∉ V) (hba : ∀ x ∈ b, x ∉ U) :
    TreeCond ZFSet.omega W E Φ S (a ∪ b) (U ∪ V) := by
  obtain ⟨h₁, ⟨k, hk, h₂⟩, h₃, h₄⟩ := h
  obtain ⟨h₁', ⟨l, hl, h₂'⟩, h₃', h₄'⟩ := h'
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  refine ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h₁ ·) (h₁' ·),
    ⟨_, zfNat_mem_omega _, h₂.union hE hΦ h₁ h₁' h₂'⟩, fun t ht x hx hxt ↦ ?_, fun x hx hx' ↦ ?_⟩
  · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp ht).imp (h₃ t · x hx hxt) (h₃' t · x hx hxt))
  · rcases ZFSet.mem_union.mp hx with hx | hx <;> rcases ZFSet.mem_union.mp hx' with hx' | hx'
    exacts [h₄ x hx hx', hab x hx hx', hba x hx hx', h₄' x hx hx']

theorem union_mem_fins {W : ZFSet.{u}} (hΦ : IsFins W Φ) (ha : a ∈ Φ) (hb : b ∈ Φ) :
    a ∪ b ∈ Φ := by
  obtain ⟨h₁, h₂⟩ := (hΦ a).mp ha
  obtain ⟨h₃, h₄⟩ := (hΦ b).mp hb
  exact (hΦ _).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h₁ ·) (h₃ ·),
    (h₂.union h₄).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩

/-- Under the continuum hypothesis the poset of a tree has a copy on `ω₁`. -/
theorem exists_isTreeCopy (hCH : CHIn N) (hS : S ∈ N) (hT : IsTree N (aleph1In N) S)
    (hEN : E ∈ N) (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E)
    (hΦN : Φ ∈ N) (hΦ : IsFins (aleph1In N) Φ) (hΦc : HasInjectionIn N Φ (aleph1In N)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      ∃ e ∈ N, IsTreeCopy N ZFSet.omega (aleph1In N) E Φ S R e := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have h0Φ : ∅ ∈ Φ := (hΦ ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩
  have hC := cntSubsetsIn_mem hW
  have hUC {a U : ZFSet.{u}} (hU : U ∈ N) (h : TreeCond ZFSet.omega (aleph1In N) E Φ S a U) :
      U ∈ cntSubsetsIn N (aleph1In N) := by
    obtain ⟨h₁, ⟨k, hk, h₂⟩, -, -⟩ := h
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨β, hβ, h⟩ := hT.exists_bound hS hE hΦ k U hU h₁ h₂
    exact (mem_cntSubsetsIn hW).mpr ⟨hU, h₁, isCountableIn_of_subset hU (trans hW hβ) h
      (isCountableIn_of_mem_aleph1In hβ)⟩
  let D := ZFSet.sep (fun p ↦ ∃ a ∈ Φ, ∃ U ∈ cntSubsetsIn N (aleph1In N), p = ZFSet.pair a U ∧
    TreeCond ZFSet.omega (aleph1In N) E Φ S a U) (ZFSet.prod Φ (cntSubsetsIn N (aleph1In N)))
  have hD : D ∈ N := by
    refine sep_mem' (prod_mem hΦN hC) ?_
    unfold TreeCond Width Fits Comp
    definable_terms
  have hDm {a U : ZFSet.{u}} : ZFSet.pair a U ∈ D ↔ a ∈ Φ ∧ U ∈ N ∧
      TreeCond ZFSet.omega (aleph1In N) E Φ S a U := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨ha, hU, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hUC hU h⟩, a, ha, U, hUC hU h, rfl, h⟩⟩
    rintro ⟨-, a', ha, U', hU, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, trans hC hU, h⟩
  have h0 : ZFSet.pair ∅ ∅ ∈ D := hDm.mpr ⟨h0Φ, empty_mem N, treeCond_empty hE hΦ⟩
  have hDi : HasInjectionIn N D (aleph1In N) :=
    hasInjectionIn_trans hD (prod_mem hΦN hC) hW (hasInjectionIn_of_subset hD ZFSet.sep_subset)
      (hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hΦN hC hΦc
        (oca_ch_cntSubsets_aleph1_inj hCH))
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed hW hD (omega_subset_aleph1In ZFSet.omega_zero)
    h0 (hasSurjectionIn_of_hasInjectionIn hD hW h0 hDi)
  have hei := isFunction_of_isFunc hef
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ a ∈ Φ, ∃ b ∈ Φ, ∃ U ∈ cntSubsetsIn N (aleph1In N), ∃ V ∈ cntSubsetsIn N (aleph1In N),
      ZFSet.pair ξ (ZFSet.pair a U) ∈ e ∧ ZFSet.pair η (ZFSet.pair b V) ∈ e ∧ b ⊆ a ∧ V ⊆ U)
        (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    refine sep_mem' (prod_mem hW hW) ?_
    definable_terms
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun a ha U hU h ↦ ?_, ?_, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    have hcD := (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    obtain ⟨-, a, ha, U, hU, rfl, h⟩ := ZFSet.mem_sep.mp hcD
    exact ⟨a, ha, U, trans hC hU, h, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (hDm.mpr ⟨ha, hU, h⟩)
    exact ⟨ξ, hξ, h⟩
  · rintro _ - rfl
    exact he0
  · intro ξ hξ η hη a ha b hb U hU V hV hU' hV' h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, a', -, b', -, U', -, V', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hei.2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hei.2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        a, ha, b, hb, U, hUC hU hU', V, hUC hV hV', h, h', hle⟩

namespace IsTreeCopy

variable {W : ZFSet.{u}} (h : IsTreeCopy N ZFSet.omega W E Φ S R e)
include h

omit [TransitiveModel N] in
/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨a, ha, U, hU, hU', hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ a ha a ha U hU U hU hU' hU' hc hc).mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩

/-- The element `∅` is the weakest condition. -/
theorem le_zero (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ) (h0 : ∅ ∈ W)
    {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨a, ha, U, hU, hU', hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ∅ h0 a ha ∅ ((hΦ ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩) U hU ∅
    (empty_mem N) hU' (treeCond_empty hE hΦ) hc (h.zero ∅ ZFSet.omega_zero rfl)).mpr
      ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩

omit [TransitiveModel N] in
/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ W) (hη : η ∈ W) (hζ : ζ ∈ W)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨a, ha, U, hU, hU', hc⟩ := h.total ξ hξ
  obtain ⟨b, hb, V, hV, hV', hc'⟩ := h.total η hη
  obtain ⟨c, hc₀, X, hX, hX', hc''⟩ := h.total ζ hζ
  have h1 := (h.le_iff ξ hξ η hη a ha b hb U hU V hV hU' hV' hc hc').mp h1
  have h2 := (h.le_iff η hη ζ hζ b hb c hc₀ V hV X hX hV' hX' hc' hc'').mp h2
  exact (h.le_iff ξ hξ ζ hζ a ha c hc₀ U hU X hX hU' hX' hc hc'').mpr
    ⟨h2.1.trans h1.1, h2.2.trans h1.2⟩

omit [TransitiveModel N] in
/-- An element of `W` codes only one condition. -/
theorem unique {ξ : ZFSet.{u}} (hξ : ξ ∈ W) (ha : a ∈ Φ) (hb : b ∈ Φ) (hU : U ∈ N) (hV : V ∈ N)
    (hU' : TreeCond ZFSet.omega W E Φ S a U) (hV' : TreeCond ZFSet.omega W E Φ S b V)
    (h1 : ZFSet.pair ξ (ZFSet.pair a U) ∈ e) (h2 : ZFSet.pair ξ (ZFSet.pair b V) ∈ e) :
    a = b ∧ U = V := by
  have h3 := (h.le_iff ξ hξ ξ hξ a ha b hb U hU V hV hU' hV' h1 h2).mp (h.refl hξ)
  have h4 := (h.le_iff ξ hξ ξ hξ b hb a ha V hV U hU hV' hU' h2 h1).mp (h.refl hξ)
  exact ⟨h4.1.antisymm h3.1, h4.2.antisymm h3.2⟩

/-- Two conditions are compatible if the finite set of each of them is disjoint from the second
coordinate of the other. -/
theorem meet_iff (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ) {ξ η : ZFSet.{u}}
    (hξ : ξ ∈ W) (hη : η ∈ W) (ha : a ∈ Φ) (hb : b ∈ Φ) (hU : U ∈ N) (hV : V ∈ N)
    (hU' : TreeCond ZFSet.omega W E Φ S a U) (hV' : TreeCond ZFSet.omega W E Φ S b V)
    (h1 : ZFSet.pair ξ (ZFSet.pair a U) ∈ e) (h2 : ZFSet.pair η (ZFSet.pair b V) ∈ e) :
    Meet W R ξ η ↔ (∀ x ∈ a, x ∉ V) ∧ ∀ x ∈ b, x ∉ U := by
  constructor
  · rintro ⟨ζ, hζ, h3, h4⟩
    obtain ⟨c, hc, X, hX, hX', h5⟩ := h.total ζ hζ
    have h3 := (h.le_iff ζ hζ ξ hξ c hc a ha X hX U hU hX' hU' h5 h1).mp h3
    have h4 := (h.le_iff ζ hζ η hη c hc b hb X hX V hV hX' hV' h5 h2).mp h4
    exact ⟨fun x hx hxV ↦ hX'.2.2.2 x (h3.1 hx) (h4.2 hxV),
      fun x hx hxU ↦ hX'.2.2.2 x (h4.1 hx) (h3.2 hxU)⟩
  · rintro ⟨h3, h4⟩
    have hc := hU'.union hE hΦ hV' h3 h4
    have hU₁ := union_mem hU hV
    have ha₁ := union_mem_fins hΦ ha hb
    obtain ⟨ζ, hζ, h5⟩ := h.surj _ ha₁ _ hU₁ hc
    exact ⟨ζ, hζ, (h.le_iff ζ hζ ξ hξ _ ha₁ a ha _ hU₁ U hU hc hU' h5 h1).mpr
      ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      (h.le_iff ζ hζ η hη _ ha₁ b hb _ hU₁ V hV hc hV' h5 h2).mpr
      ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end IsTreeCopy

end TopologyByExample.Forcing.Runs
