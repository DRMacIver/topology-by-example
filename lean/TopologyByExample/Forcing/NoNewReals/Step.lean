/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.PairTower
public import TopologyByExample.Forcing.NoNewReals.Single

/-!
# Uniform extension of filters

A tower of submodels above a countable submodel `K` is fixed. A filter on `K` for a stage `b` of
the iteration has a uniform extension to a stage `a` if there is a filter for the stage `a` such
that each lower bound which is generic for the tower in `[b, a)` extends to a lower bound of the
new filter. We show that generic lower bounds can be restored, and that uniform extensions can be
composed.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ θ₀ K N X n a b c d f g g' o p q r s t v w x y ξ : ZFSet.{u}}

/-- A uniform extension may use two auxiliary models at limits and their successors. -/
def ExtendsAt (S : CSIterSpec M κ) (o θ K : ZFSet.{u}) {c : ZFSet.{u}} (hc : c ∈ κ) :
    Prop :=
  ExtendsFilters S o θ K hc ∨
    PairStage c ∧ ExtendsFiltersWith S o θ K hc (· ∈ ·)

/-- Chain properness handles the auxiliary models in a tower. The stronger
filter extension property is needed only at the first model `K`. -/
structure FusionIter (S : CSIterSpec M κ) (o : ZFSet.{u}) : Prop extends ChainIter S o where
  setup : ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
    ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ l, x ∈ K) ∧ ∀ c (hc : c ∈ κ), ExtendsAt S o θ K hc

/-- Data of a tower for an iteration. The set `X` contains the parameters. -/
structure Ctx (S : CSIterSpec M κ) (o θ₀ θ K X n : ZFSet.{u}) : Prop where
  iter : ChainIter S o
  filters : ∀ c (hc : c ∈ κ), ExtendsAt S o θ₀ K hc
  base : Params S o θ₀ K
  tower : PairTower M.carrier θ κ X K n
  P_mem : (full S).P ∈ X
  le_mem : (full S).le ∈ X
  pow_mem : powersetIn M.carrier (full S).P ∈ X
  top_mem : o ∈ X
  K_mem : K ∈ X
  pairs_mem : binPairs M.carrier ∈ X
  powK_mem : powersetIn M.carrier K ∈ X
  codes_mem : powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
    (binPairs M.carrier)))) ∈ X

/-- The condition is generic for the members of the tower with index in `[b, a)`. -/
def Gens (S : CSIterSpec M κ) (n b a q : ZFSet.{u}) : Prop :=
  ∀ ξ N, ZFSet.pair ξ N ∈ n → b ⊆ ξ → ξ ∈ a → GenAt S b N q

/-- The condition of the stage `b` is a lower bound of `g`, generic for the tower in `[b, a)`. -/
def Suit (S : CSIterSpec M κ) (n b a g q : ZFSet.{u}) : Prop :=
  q ∈ (full S).P ∧ dom q ⊆ b ∧ LB S q g ∧ Gens S n b a q

/-- Suitable lower bounds of `g` extend to lower bounds of `g'`. -/
def Unif (S : CSIterSpec M κ) (n b a g g' : ZFSet.{u}) : Prop :=
  ∀ q ∈ (full S).P, Suit S n b a g q →
    ∃ r ∈ (full S).P, dom r ⊆ a ∧ restrict r b = q ∧ LB S r g'

/-- The filter `g` belongs to every member of the tower with index `b`. -/
def InTower (n b g : ZFSet.{u}) : Prop := ∀ N, ZFSet.pair b N ∈ n → g ∈ N

/-- Filters for the stage `b` have uniform extensions to the stage `a`. -/
def Step (S : CSIterSpec M κ) (K n b a : ZFSet.{u}) : Prop :=
  ∀ g, Filt S K b g → InTower n b g → ∀ p ∈ K, p ∈ (full S).P → dom p ⊆ a → restrict p b ∈ g →
    (∃ q, Suit S n b a g q) → ∃ g' ∈ M.carrier, Filt S K a g' ∧ p ∈ g' ∧ Unif S n b a g g'

/-- The set of allowed filters belongs to the model shared by the auxiliary tower.
The set can encode a property required of the trace of the generic filter. -/
structure CtxWith (S : CSIterSpec M κ) (o θ₀ θ K X n T : ZFSet.{u}) : Prop
    extends Ctx S o θ₀ θ K X n where
  /-- The table is available at each subsequent choice. -/
  allowed : T ∈ X

/-- Uniform extension within a specified family of filters. -/
def StepWith (S : CSIterSpec M κ) (K n b a T : ZFSet.{u}) : Prop :=
  ∀ g, Filt S K b g → InTower n b g → g ∈ T → ∀ p ∈ K, p ∈ (full S).P → dom p ⊆ a →
    restrict p b ∈ g → (∃ q, Suit S n b a g q) →
      ∃ g' ∈ M.carrier, g' ∈ T ∧ Filt S K a g' ∧ p ∈ g' ∧ Unif S n b a g g'

/-! ### Bounded formulas -/

/-- Genericity is bounded. -/
theorem pureDelta0_genAt (P l b N q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ q ∈ ρ P ∧ dom (ρ q) ⊆ ρ b ∧ ∀ D ∈ ρ N, (∀ x ∈ D, x ∈ ρ P ∧ dom x ⊆ ρ b) →
      (∀ x ∈ ρ P, dom x ⊆ ρ b → ∃ d ∈ D, ZFSet.pair d x ∈ ρ l) →
        ∀ v ∈ ρ P, dom v ⊆ ρ b → ZFSet.pair v (ρ q) ∈ ρ l →
          ∃ d ∈ D, d ∈ ρ N ∧ ∃ w ∈ ρ P, dom w ⊆ ρ b ∧ ZFSet.pair w v ∈ ρ l ∧
            ZFSet.pair w d ∈ ρ l) :=
  (PureDelta0.mem q P).and ((pureDelta0_dom_subset q b).and (.ball N
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 (P + 2)).and (pureDelta0_dom_subset 0 (b + 2)))).imp
      ((PureDelta0.ball (P + 1) ((pureDelta0_dom_subset 0 (b + 2)).imp
        (.bex 1 (PureDelta0.pair_mem 0 1 (l + 3))))).imp
      (.ball (P + 1) ((pureDelta0_dom_subset 0 (b + 2)).imp
        ((PureDelta0.pair_mem 0 (q + 2) (l + 2)).imp
          (.bex 1 ((PureDelta0.mem 0 (N + 3)).and (.bex (P + 3)
            ((pureDelta0_dom_subset 0 (b + 4)).and ((PureDelta0.pair_mem 0 2 (l + 4)).and
              (PureDelta0.pair_mem 0 1 (l + 4))))))))))))))

/-- Being a filter is bounded. -/
theorem pureDelta0_filt (P l K a g : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ t ∈ ρ g, t ∈ ρ K ∧ t ∈ ρ P ∧ dom t ⊆ ρ a) ∧
    (∀ t ∈ ρ g, ∀ t' ∈ ρ K, dom t' ⊆ ρ a → ZFSet.pair t t' ∈ ρ l → t' ∈ ρ g) ∧
    ∀ D ∈ ρ K, (∀ x ∈ D, x ∈ ρ P ∧ dom x ⊆ ρ a) →
      (∀ x ∈ ρ P, dom x ⊆ ρ a → ∃ d ∈ D, ZFSet.pair d x ∈ ρ l) → ∃ u ∈ D, u ∈ ρ g) :=
  (PureDelta0.ball g ((PureDelta0.mem 0 (K + 1)).and ((PureDelta0.mem 0 (P + 1)).and
    (pureDelta0_dom_subset 0 (a + 1))))).and
  ((PureDelta0.ball g (.ball (K + 1) ((pureDelta0_dom_subset 0 (a + 2)).imp
    ((PureDelta0.pair_mem 1 0 (l + 2)).imp (PureDelta0.mem 0 (g + 2)))))).and
  (.ball K ((PureDelta0.ball 0 ((PureDelta0.mem 0 (P + 2)).and
    (pureDelta0_dom_subset 0 (a + 2)))).imp ((PureDelta0.ball (P + 1)
      ((pureDelta0_dom_subset 0 (a + 2)).imp (.bex 1 (PureDelta0.pair_mem 0 1 (l + 3))))).imp
        (.bex 0 (PureDelta0.mem 0 (g + 2)))))))

/-- Filters in terms of the bounded formula. -/
theorem filt_iff : Filt S K a g ↔ (∀ t ∈ g, t ∈ K ∧ t ∈ (full S).P ∧ dom t ⊆ a) ∧
    (∀ t ∈ g, ∀ t' ∈ K, dom t' ⊆ a → (full S).Le t t' → t' ∈ g) ∧
    ∀ D ∈ K, (∀ x ∈ D, x ∈ (full S).P ∧ dom x ⊆ a) →
      (∀ x ∈ (full S).P, dom x ⊆ a → ∃ d ∈ D, (full S).Le d x) → ∃ u ∈ D, u ∈ g :=
  ⟨fun h ↦ ⟨h.sub, h.up, h.meets⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩

/-- The bounded formula for suitable conditions. -/
def SuitR (P l n b a g q : ℕ) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ q ∈ ρ P ∧ dom (ρ q) ⊆ ρ b ∧ (∀ t ∈ ρ g, ZFSet.pair (ρ q) t ∈ ρ l) ∧
    ∀ ξ N, ZFSet.pair ξ N ∈ ρ n → ρ b ⊆ ξ → ξ ∈ ρ a → ρ q ∈ ρ P ∧ dom (ρ q) ⊆ ρ b ∧
      ∀ D ∈ N, (∀ x ∈ D, x ∈ ρ P ∧ dom x ⊆ ρ b) →
        (∀ x ∈ ρ P, dom x ⊆ ρ b → ∃ d ∈ D, ZFSet.pair d x ∈ ρ l) →
          ∀ v ∈ ρ P, dom v ⊆ ρ b → ZFSet.pair v (ρ q) ∈ ρ l →
            ∃ d ∈ D, d ∈ N ∧ ∃ w ∈ ρ P, dom w ⊆ ρ b ∧ ZFSet.pair w v ∈ ρ l ∧
              ZFSet.pair w d ∈ ρ l

/-- Being suitable is bounded. -/
theorem pureDelta0_suit (P l n b a g q : ℕ) : PureDelta0 (SuitR.{u} P l n b a g q) :=
  (PureDelta0.mem q P).and ((pureDelta0_dom_subset q b).and ((PureDelta0.ball g
    (PureDelta0.pair_mem (q + 1) 0 (l + 1))).and (.ball_pair_mem n
    ((PureDelta0.subset (b + 2) 1).imp
      ((PureDelta0.mem 1 (a + 2)).imp
        (pureDelta0_genAt (P + 2) (l + 2) (b + 2) 0 (q + 2)))))))

/-- The bounded formula for uniform extensions. -/
def UnifR (P l n b a g g' : ℕ) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ q ∈ ρ P, SuitR (P + 1) (l + 1) (n + 1) (b + 1) (a + 1) (g + 1) 0 (envCons q ρ) →
    ∃ r ∈ ρ P, dom r ⊆ ρ a ∧ q = restrict r (ρ b) ∧ ∀ t ∈ ρ g', ZFSet.pair r t ∈ ρ l

/-- Being a uniform extension is bounded. -/
theorem pureDelta0_unif (P l n b a g g' : ℕ) : PureDelta0 (UnifR.{u} P l n b a g g') :=
  .ball P ((pureDelta0_suit _ _ _ _ _ _ _).imp (.bex (P + 1)
    ((pureDelta0_dom_subset 0 (a + 2)).and ((pureDelta0_isRestrict 1 0 (b + 2)).and
      (.ball (g' + 2) (PureDelta0.pair_mem 1 0 (l + 3)))))))

/-- The bounded formula describes uniform extensions. -/
theorem unifR_iff {ρ : ℕ → ZFSet.{u}} {P l n b a g g' : ℕ} (hP : ρ P = (full S).P)
    (hl : ρ l = (full S).le) : UnifR P l n b a g g' ρ ↔
      Unif S (ρ n) (ρ b) (ρ a) (ρ g) (ρ g') := by
  unfold UnifR
  rw [hP]
  refine forall₂_congr fun q _ ↦ imp_congr ?_ ?_
  · simp only [SuitR, envCons_succ, envCons_zero, hP, hl]
    exact Iff.rfl
  · rw [hl]
    exact exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_left' eq_comm

/-! ### Facts on towers -/

/-- Genericity depends on the tower below `a` only. -/
theorem gens_restrict : Gens S (restrict n a) b a q ↔ Gens S n b a q :=
  ⟨fun h ξ N hξ hb ha ↦ h ξ N (pair_mem_restrict.mpr ⟨hξ, ha⟩) hb ha,
    fun h ξ N hξ hb ha ↦ h ξ N (pair_mem_restrict.mp hξ).1 hb ha⟩

/-- Uniform extensions depend on the tower below `a` only. -/
theorem unif_restrict : Unif S (restrict n a) b a g g' ↔ Unif S n b a g g' := by
  simp only [Unif, Suit, gens_restrict]

/-- Suitable conditions are suitable for shorter segments of the tower. -/
theorem Suit.mono (h : Suit S n b a g q) (hc : c ⊆ a) : Suit S n b c g q :=
  ⟨h.1, h.2.1, h.2.2.1, fun ξ N hξ hb ha ↦ h.2.2.2 ξ N hξ hb (hc ha)⟩

/-- Extensions of suitable conditions are suitable. -/
theorem Suit.of_le (h : Suit S n b a g q) (hp : (full S).Le p q) (hd : dom p ⊆ b) :
    Suit S n b a g p :=
  ⟨hp.mem_left, hd, fun t ht ↦ hp.trans (h.2.2.1 t ht),
    fun ξ N hξ hb ha ↦ (h.2.2.2 ξ N hξ hb ha).mono hp hd⟩

/-- Lower bounds are suitable for the empty segment. -/
theorem suit_self (hq : q ∈ (full S).P) (hd : dom q ⊆ a) (hl : LB S q g) : Suit S n a a g q :=
  ⟨hq, hd, hl, fun _ _ _ hb ha ↦ (ZFSet.mem_irrefl _ (hb ha)).elim⟩

section Context

variable (h : Ctx S o θ₀ θ K X n)

include h

/-- The members of the tower contain the parameters. -/
theorem Ctx.params (hξ : ZFSet.pair ξ N ∈ n) : Params S o θ N := by
  have hs := h.tower.sub _ _ hξ
  have hm := h.tower.model _ _ hξ
  exact ⟨hm, hs h.P_mem, hs h.le_mem, hm.hered (hs h.pow_mem), hs h.top_mem, hs h.pairs_mem⟩

/-- The members of the tower contain `K`. -/
theorem Ctx.K_sub (hξ : ZFSet.pair ξ N ∈ n) : K ⊆ N :=
  h.tower.subset_model h.base.model.elem.2.1 h.K_mem hξ

/-- Elements of members of the tower belong to the later members. -/
theorem Ctx.inTower_mono (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (hba : b ⊆ a) (hg : InTower n b g) :
    InTower n a g := fun N hN ↦ by
  obtain ⟨N', hN', -, hfirst⟩ := h.tower.first hb hbκ
  exact hfirst a N hN hba (hg N' hN')

/-- All filters are allowed in the ordinary context. -/
theorem Ctx.allowAll : CtxWith S o θ₀ θ K X n (powersetIn M.carrier K) :=
  ⟨h, h.powK_mem⟩

theorem Ctx.filter_mem (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (hg : Filt S K b g)
    (hgt : InTower n b g) : g ∈ powersetIn M.carrier K := by
  obtain ⟨N, hN⟩ := h.tower.exists_model hb hbκ
  exact (mem_powersetIn h.base.model.elem.1).mpr
    ⟨(h.params hN).model.trans (hgt N hN), fun t ht ↦ (hg.sub t ht).1⟩

theorem Ctx.allow_step (hs : Step S K n b a) :
    StepWith S K n b a (powersetIn M.carrier K) := by
  intro g hg hgt _ p hpK hp hpa hpg hq
  obtain ⟨g', hm, hf, hu⟩ := hs g hg hgt p hpK hp hpa hpg hq
  exact ⟨g', hm, (mem_powersetIn h.base.model.elem.1).mpr
    ⟨hm, fun t ht ↦ (hf.sub t ht).1⟩, hf, hu⟩

theorem Ctx.step_of_all (hb : b ∈ K) (hbκ : b ∈ insert κ κ)
    (hs : StepWith S K n b a (powersetIn M.carrier K)) : Step S K n b a := by
  intro g hg hgt p hpK hp hpa hpg hq
  obtain ⟨g', hm, -, hu⟩ := hs g hg hgt (h.filter_mem hb hbκ hg hgt) p hpK hp hpa hpg hq
  exact ⟨g', hm, hu⟩

end Context

variable {T : ZFSet.{u}}

/-- **Elementarity.** Uniform extensions can be found in the tower. -/
theorem CtxWith.pick (h : CtxWith S o θ₀ θ K X n T) (hs : StepWith S K n b a T)
    (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (ha : a ∈ K)
    (haκ : a ∈ insert κ κ) (hba : b ⊆ a) (hg : Filt S K b g) (hgt : InTower n b g)
    (hgT : g ∈ T) (hpK : p ∈ K) (hp : p ∈ (full S).P) (hpa : dom p ⊆ a)
    (hpg : restrict p b ∈ g) (hq : ∃ q, Suit S n b a g q) :
    ∃ g', InTower n a g' ∧ g' ∈ T ∧ Filt S K a g' ∧ p ∈ g' ∧ Unif S n b a g g' := by
  obtain ⟨g', -, hg'T, hg', hpg', hu⟩ := hs g hg hgt hgT p hpK hp hpa hpg hq
  obtain ⟨N, hN, hpart, hfirst⟩ := h.tower.first ha haκ
  have hNp := h.params hN
  have hKN := h.K_sub hN
  have hgN := h.inTower_mono hb hbκ hba hgt N hN
  have hsN := h.tower.sub _ _ hN
  -- `g' = 0`, `P = 1`, `le = 2`, `K = 3`, `a = 4`, `p = 5`, `n = 6`, `b = 7`, `g = 8`
  obtain ⟨g₁, hg₁N, hg₁T, h₁, h₂, h₃⟩ := hNp.model.witness
    (P := fun x ↦ Filt S K a x ∧ p ∈ x ∧ Unif S (restrict n a) b a g x) (hsN h.allowed)
    ((pureDelta0_filt 1 2 3 4 0).and ((PureDelta0.mem 5 0).and (pureDelta0_unif 1 2 6 7 4 8 0)))
    [(full S).P, (full S).le, K, a, p, restrict n a, b, g]
    (by simp [hNp.P_mem, hNp.le_mem, hsN h.K_mem, hKN ha, hKN hpK, hpart, hKN hb,
      hgN]) (fun x _ ↦ and_congr filt_iff.symm (and_congr Iff.rfl (unifR_iff rfl rfl)))
      ⟨g', hg'T, hg', hpg', unif_restrict.mpr hu⟩
  refine ⟨g₁, fun N' hN' ↦ ?_, hg₁T, h₁, h₂, unif_restrict.mp h₃⟩
  exact hfirst _ _ hN' (fun _ h ↦ h) hg₁N

section Context

variable (h : Ctx S o θ₀ θ K X n)

include h

/-- **Elementarity.** Uniform extensions can be found in the tower. -/
theorem Ctx.pick (hs : Step S K n b a) (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (ha : a ∈ K)
    (haκ : a ∈ insert κ κ) (hba : b ⊆ a) (hg : Filt S K b g) (hgt : InTower n b g) (hpK : p ∈ K)
    (hp : p ∈ (full S).P) (hpa : dom p ⊆ a) (hpg : restrict p b ∈ g)
    (hq : ∃ q, Suit S n b a g q) :
    ∃ g', InTower n a g' ∧ Filt S K a g' ∧ p ∈ g' ∧ Unif S n b a g g' := by
  obtain ⟨g', ht, -, hu⟩ := h.allowAll.pick (h.allow_step hs) hb hbκ ha haκ hba hg hgt
    (h.filter_mem hb hbκ hg hgt) hpK hp hpa hpg hq
  exact ⟨g', ht, hu⟩

/-- **Restoring genericity.** A suitable condition extends to a lower bound of the uniform extension
which is generic for the rest of the tower. -/
theorem Ctx.restore (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (hc : c ∈ K) (hcκ : c ∈ insert κ κ)
    (hbc : b ⊆ c) (haκ : a ∈ insert κ κ) (hca : c ⊆ a) (hg' : Filt S K c g')
    (hgt : InTower n c g') (hu : Unif S n b c g g') (hq : Suit S n b a g q) :
    ∃ r, Suit S n c a g' r ∧ restrict r b = q := by
  have hq' := hq.mono hca
  obtain ⟨hqP, hqb, hql, hqn⟩ := id hq
  have hqr : restrict q b = q := restrict_self (spec_of hqP).2.1 hqb
  obtain ⟨r₀, hr₀, hr₀c, hr₀b, hr₀l⟩ := hu q hqP hq'
  by_cases hca' : c = a
  · subst hca'
    exact ⟨r₀, suit_self hr₀ hr₀c hr₀l, hr₀b⟩
  have hcaM : c ∈ a := (((csIter_isOrdinal S hcκ).subset_iff_eq_or_mem
    (csIter_isOrdinal S haκ)).mp hca).resolve_left hca'
  obtain ⟨N, hN, -, hfirst⟩ := h.tower.first hc hcκ
  have hNp := h.params hN
  have hKN := h.K_sub hN
  have hg'N := hgt N hN
  have hNM := hNp.model.elem.1
  let E := ZFSet.sep (fun x ↦ dom x ⊆ c ∧ LB S x g') (full S).P
  have hE : E ∈ N := hNp.model.sep hNp.P_mem ((pureDelta0_dom_subset 0 1).and (PureDelta0.ball 2
    (PureDelta0.pair_mem 1 0 4))) [c, g', (full S).le] (by simp [hKN hc, hg'N, hNp.le_mem])
      fun _ _ ↦ Iff.rfl
  have hone : (∅ : ZFSet.{u}) ∈ (full S).P := (full S).one_mem_P
  have h0 (w) (hw : w ∈ (full S).P) : (full S).Le w ∅ := (full S).le_one w hw
  have hd0 (y : ZFSet.{u}) : dom ∅ ⊆ y := fun x hx ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ h).elim
  have hr0 : restrict (∅ : ZFSet.{u}) b = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
    ZFSet.notMem_empty _ (mem_restrict.mp hx).1
  have hL : Loc S c q N b := by
    refine ⟨hqP, fun x hx ↦ hbc (hqb hx), fun x hx ↦ ZFSet.mem_union.mpr (.inl (hqb hx)),
      fun t ht htb ↦ ⟨t, .refl ht.mem_left, htb, ∅, elemSubmodel_empty_mem hNp.model.mem
        hNp.model.regular hNp.model.omega hNp.model.elem.2.2 ⟨_, hE⟩, hone, hd0 _, ?_,
          fun w hw _ ↦ h0 w hw.mem_left, fun w hw hwt _ ↦ ?_⟩⟩
    · rw [hr0]
      exact h0 t ht.mem_left
    · rw [hqr] at ht
      exact (le_restrict hbκ hw.mem_left).trans (hwt.trans ht)
  have hgen : GenAt S b N (restrict q b) := by
    rw [hqr]
    exact hqn c N hN hbc hcaM
  obtain ⟨q', hq'q, hq'b, hq'L, hq'z, -⟩ := reflect_below h.iter.top hcκ hbκ hNp.model hNp.P_mem
    hNp.le_mem (hKN hb) hNM (fun _ h ↦ h) hL hgen hE
      (fun e he ↦ ⟨(ZFSet.mem_sep.mp he).1, (ZFSet.mem_sep.mp he).2.1⟩)
        fun t p ht htb _ _ _ _ hn ↦ by
          rw [hqr] at ht
          obtain ⟨r, hr, hrc, hrb, hrl⟩ := hu t ht.mem_left (hq'.of_le ht htb)
          have hrt : (full S).Le (restrict r b) t := by
            rw [hrb]
            exact .refl ht.mem_left
          exact ⟨t, .refl ht.mem_left, htb, r, ZFSet.mem_sep.mpr ⟨hr, hrc, hrl⟩,
            hn.1 r ((le_restrict hbκ hr).trans (hrt.trans ht)) hrt, by
              rw [hrb]
              exact .refl ht.mem_left⟩
  have hq'l : LB S q' g' := fun z hz ↦ by
    obtain ⟨hzK, hzP, hzc⟩ := hg'.sub z hz
    refine hq'z z (hKN hzK) hzP hzc (fun e he ↦ (ZFSet.mem_sep.mp he).2.2 z hz) ?_
    rw [hqr, ← hr₀b]
    exact restrict_le hbκ (hr₀l z hz)
  have hch := h.tower.isChain hc hcκ haκ
  have hbc' : b ∈ insert c c := ZFSet.mem_insert_iff.mpr
    (((csIter_isOrdinal S hbκ).subset_iff_eq_or_mem (csIter_isOrdinal S hcκ)).mp hbc)
  obtain ⟨r, hrq, hrb, hrc, hrg⟩ := h.iter.extends h.P_mem h.le_mem h.pow_mem h.top_mem hcκ hbc'
    hch (fun L hL ↦ by
      obtain ⟨ξ, -, -, hξ⟩ := Tower.mem_seg.mp hL
      exact ⟨h.tower.sub _ _ hξ, h.K_sub hξ hc, h.K_sub hξ hb⟩) q' (fun L hL ↦ by
        obtain ⟨ξ, -, hcξ, hξ⟩ := Tower.mem_seg.mp hL
        exact hq'L.mono (hfirst _ _ hξ hcξ)) hq'q.mem_left hq'L.2.1 fun L hL ↦ by
          obtain ⟨ξ, hξa, hcξ, hξ⟩ := Tower.mem_seg.mp hL
          rw [hq'b, hqr]
          exact hqn ξ L hξ (fun x hx ↦ hcξ (hbc hx)) hξa
  refine ⟨r, ⟨hrq.mem_left, hrc, fun t ht ↦ hrq.trans (hq'l t ht), fun ξ L hξ hcξ hξa ↦
    hrg L (Tower.mem_seg.mpr ⟨ξ, hξa, hcξ, hξ⟩)⟩, ?_⟩
  rw [hrb, hq'b, hqr]

end Context

/-- **Composition.** -/
theorem CtxWith.comp (h : CtxWith S o θ₀ θ K X n T) (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (hc : c ∈ K)
    (hcκ : c ∈ insert κ κ)
    (hbc : b ⊆ c) (haκ : a ∈ insert κ κ) (hca : c ⊆ a) (h₁ : StepWith S K n b c T)
    (h₂ : StepWith S K n c a T) : StepWith S K n b a T := by
  intro g hg hgt hgT p hpK hp hpa hpg ⟨q, hq⟩
  have hpc : restrict (restrict p c) b = restrict p b := restrict_restrict_of_subset hbc
  obtain ⟨g₁, hg₁t, hg₁T, hg₁, hpg₁, hu₁⟩ := h.pick h₁ hb hbκ hc hcκ hbc hg hgt hgT
    (h.base.model.restrict_mem hpK hc) (restrict_mem_P hcκ hp) dom_restrict_subset (by rwa [hpc])
      ⟨q, hq.mono hca⟩
  obtain ⟨r, hr, -⟩ := h.restore hb hbκ hc hcκ hbc haκ hca hg₁ hg₁t hu₁ hq
  obtain ⟨g₂, hg₂M, hg₂T, hg₂, hpg₂, hu₂⟩ := h₂ g₁ hg₁ hg₁t hg₁T
    p hpK hp hpa hpg₁ ⟨r, hr⟩
  refine ⟨g₂, hg₂M, hg₂T, hg₂, hpg₂, fun q _ hq ↦ ?_⟩
  obtain ⟨r, hr, hrb⟩ := h.restore hb hbκ hc hcκ hbc haκ hca hg₁ hg₁t hu₁ hq
  obtain ⟨s, hs, hsa, hsr, hsl⟩ := hu₂ r hr.1 hr
  exact ⟨s, hs, hsa, by rw [← hrb, ← hsr, restrict_restrict_of_subset hbc], hsl⟩

section Context

variable (h : Ctx S o θ₀ θ K X n)

include h

/-- **Composition.** -/
theorem Ctx.comp (hb : b ∈ K) (hbκ : b ∈ insert κ κ) (hc : c ∈ K) (hcκ : c ∈ insert κ κ)
    (hbc : b ⊆ c) (haκ : a ∈ insert κ κ) (hca : c ⊆ a) (h₁ : Step S K n b c)
    (h₂ : Step S K n c a) : Step S K n b a := by
  exact h.step_of_all hb hbκ (h.allowAll.comp hb hbκ hc hcκ hbc haκ hca
    (h.allow_step h₁) (h.allow_step h₂))

/-- The empty extension. -/
theorem Ctx.step_self (ha : a ∈ K) (haκ : a ∈ insert κ κ) : Step S K n a a := by
  intro g hg hgt p _ hp hpa hpg _
  obtain ⟨N, hN⟩ := h.tower.exists_model ha haκ
  rw [restrict_self (spec_of hp).2.1 hpa] at hpg
  exact ⟨g, (h.params hN).model.trans (hgt N hN), hg, hpg, fun q hq hs ↦
    ⟨q, hq, hs.2.1, restrict_self (spec_of hq).2.1 hs.2.1, hs.2.2.1⟩⟩

/-- Extension by one coordinate. -/
theorem Ctx.step_succ (hc : c ∈ κ) (hcK : c ∈ K) (hnn : NoNew (before S hc)) :
    Step S K n c (insert c c) := by
  intro g hg hgt p hpK hp hpa hpg ⟨q, hq⟩
  have hgen {N q} (hN : ZFSet.pair c N ∈ n) (hq : Suit S n c (insert c c) g q) :
      GenAt S c N q :=
    hq.2.2.2 c N hN (fun _ h ↦ h) (ZFSet.mem_insert _ _)
  rcases h.filters c hc with hf | ⟨hl, hf⟩
  · obtain ⟨N, hN⟩ := h.tower.exists_model hcK (ZFSet.mem_insert_of_mem κ hc)
    have hs := h.tower.sub _ _ hN
    obtain ⟨g', h₁, h₂, h₃, h₄⟩ := hf hnn h.base (h.params hN) (hs h.K_mem)
      hcK (hs h.codes_mem) ((h.params hN).model.trans (hgt N hN)) hg hp hpK hpa hpg
        ⟨q, hq.1, hq.2.1, hq.2.2.1, hgen hN hq⟩
    exact ⟨g', h₁, h₂, h₃, fun q hqP hq ↦ h₄ q hqP hq.2.1 hq.2.2.1 (hgen hN hq)⟩
  · obtain ⟨N, J, hN, hJ, hNJ⟩ := h.tower.pair hcK hc hl
    have hs := h.tower.sub _ _ hN
    obtain ⟨g', h₁, h₂, h₃, h₄⟩ := hf hnn h.base (h.params hN) (h.params hJ) (hs h.K_mem)
      (h.tower.sub _ _ hJ h.K_mem) hNJ hcK (hs h.codes_mem)
      ((h.params hN).model.trans (hgt N hN)) hg hp hpK hpa hpg
        ⟨q, hq.1, hq.2.1, hq.2.2.1, hgen hN hq, hgen hJ hq⟩
    exact ⟨g', h₁, h₂, h₃, fun q hqP hq ↦ h₄ q hqP hq.2.1 hq.2.2.1 (hgen hN hq) (hgen hJ hq)⟩

end Context

end TopologyByExample.Forcing.NoNewReals
