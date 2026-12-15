/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Closure

/-!
# The canonical bound of a descending chain of conditions

A descending sequence `c : ζ → P` of conditions of `sqPoset M` indexed by a nonzero limit ordinal
`ζ ∈ ω₂^M`, with tops `t η`, has a lower bound provided that

* (H1) the tops have no largest element,
* (H2) at every nonzero limit `η ∈ ζ` the condition `c η` has value `{t η' | η' ∈ η}` at the
  supremum of those tops, and
* (H3) every set `{t η' | η' ∈ η}` is countable in `M`.

The bound is the union of the chain together with the new value `{t η | η ∈ ζ}` at the supremum of
all the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Bound

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of the values of `t` below `η`. -/
def tImg (t η : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ x ∈ η, ZFSet.pair x y ∈ t) (ran t)

theorem mem_tImg {t η y : ZFSet.{u}} : y ∈ tImg t η ↔ ∃ x ∈ η, ZFSet.pair x y ∈ t := by
  unfold tImg
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨x, hx, h⟩ => ⟨mem_ran.mpr ⟨x, h⟩, x, hx, h⟩⟩

theorem tImg_mem {t η : ZFSet.{u}} (htM : t ∈ M) (hηM : η ∈ M) : tImg t η ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
    PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
  have hD1 := hRaw.toDefinable1 (M := M) [η, t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hηM
    · exact htM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (ran_mem htM)

/-- A nonzero ordinal that is not a limit is a successor. -/
theorem exists_succ_of_not_limit {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) (h0 : η ≠ ∅)
    (hl : ¬ IsLimitOrdinal η) : ∃ η₀, η = zfSucc η₀ := by
  have : ∃ β ∈ η, zfSucc β ∉ η := by
    by_contra hcon
    push Not at hcon
    exact hl ⟨ho, h0, hcon⟩
  obtain ⟨β, hβ, hsβ⟩ := this
  refine ⟨β, ?_⟩
  have hβo : ZFSet.IsOrdinal β := ho.mem hβ
  have hsub : zfSucc β ⊆ η := fun z hz =>
    (mem_zfSucc.mp hz).elim (fun e => e ▸ hβ) fun hz => ho.isTransitive _ hβ hz
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_zfSucc hβo) with h1 | h1 | h1
  · rcases mem_zfSucc.mp h1 with e | e
    · rw [e] at hβ; exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_asymm e hβ).elim
  · exact h1
  · exact (hsβ h1).elim

theorem ordinal_cases {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) :
    η = ∅ ∨ (∃ η₀, η = zfSucc η₀) ∨ IsLimitOrdinal η := by
  by_cases h0 : η = ∅
  · exact Or.inl h0
  by_cases hl : IsLimitOrdinal η
  · exact Or.inr (Or.inr hl)
  exact Or.inr (Or.inl (exists_succ_of_not_limit ho h0 hl))

/-- The data of a descending chain of conditions with the hypotheses (H1)-(H3) of the canonical
bound. -/
structure BoundData (M : Set ZFSet.{u}) [TransitiveModel M] (ζ c t : ZFSet.{u}) : Prop where
  zeta_mem : ζ ∈ aleph2In M
  zeta_limit : IsLimitOrdinal ζ
  c_mem : c ∈ M
  t_mem : t ∈ M
  c_func : ZFSet.IsFunc ζ (sqCondSet M) c
  t_func : ZFSet.IsFunc ζ (aleph2In M) t
  t_eq : ∀ η ∈ ζ, apply t η = sqTop (apply c η)
  desc : ∀ η ∈ ζ, ∀ η' ∈ ζ, η ⊆ η' → apply c η ⊆ apply c η'
  h1 : ∀ η ∈ ζ, ∃ η' ∈ ζ, apply t η ∈ apply t η'
  h2 : ∀ η ∈ ζ, IsLimitOrdinal η →
    ZFSet.sUnion (tImg t η) ∈ dom (apply c η) ∧
      apply (apply c η) (ZFSet.sUnion (tImg t η)) = tImg t η
  h3 : ∀ η ∈ ζ, IsCountableIn M (tImg t η)

namespace BoundData

variable {ζ c t : ZFSet.{u}} (D : BoundData M ζ c t)

include D

theorem ordinal_of_mem {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal η :=
  D.zeta_limit.1.mem hη

theorem cond {η : ZFSet.{u}} (hη : η ∈ ζ) : IsSqCond M (apply c η) :=
  (mem_sqCondSet_iff.mp (apply_mem_codomain D.c_func hη)).2

theorem t_mem_aleph2 {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ aleph2In M :=
  apply_mem_codomain D.t_func hη

theorem t_ordinal {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal (apply t η) :=
  (isOrdinal_aleph2In (M := M)).mem (D.t_mem_aleph2 hη)

theorem dom_c {η : ZFSet.{u}} (hη : η ∈ ζ) : dom (apply c η) = zfSucc (apply t η) := by
  rw [(D.cond hη).dom_eq, D.t_eq η hη]

theorem t_mono {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ⊆ η') :
    apply t η ⊆ apply t η' := by
  rw [D.t_eq η hη, D.t_eq η' hη']
  exact (D.cond hη).top_subset_of_subset (D.cond hη') (D.desc η hη η' hη' h)

/-- `y ∈ ran t` iff `y` is a value of `t`. -/
theorem mem_ran_t {y : ZFSet.{u}} : y ∈ ran t ↔ ∃ η ∈ ζ, y = apply t η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    have hηζ : η ∈ ζ := by
      have := (ZFSet.pair_mem_prod.mp (D.t_func.1 hη)).1
      exact this
    exact ⟨η, hηζ, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact hη)⟩

theorem mem_tImg_iff {η y : ZFSet.{u}} (hη : η ∈ ζ) :
    y ∈ tImg t η ↔ ∃ η' ∈ η, y = apply t η' := by
  rw [mem_tImg]
  constructor
  · rintro ⟨x, hx, h⟩
    exact ⟨x, hx, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) h).symm⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact D.zeta_limit.1.isTransitive _ hη hx)⟩

theorem mem_ran_c {y : ZFSet.{u}} : y ∈ ran c ↔ ∃ η ∈ ζ, y = apply c η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    exact ⟨η, (ZFSet.pair_mem_prod.mp (D.c_func.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc D.c_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.c_func)
      (by rw [dom_eq_of_isFunc D.c_func]; exact hη)⟩

theorem mem_sup {x : ZFSet.{u}} : x ∈ ZFSet.sUnion (ran t) ↔ ∃ η ∈ ζ, x ∈ apply t η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, hx⟩

theorem mem_union {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (ran c) ↔ ∃ η ∈ ζ, z ∈ apply c η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_c.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_c.mpr ⟨η, hη, rfl⟩, hx⟩

theorem sup_ordinal : ZFSet.IsOrdinal (ZFSet.sUnion (ran t)) :=
  isOrdinal_sUnion fun y hy => by
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact D.t_ordinal hη

theorem sup_mem_aleph2 : ZFSet.sUnion (ran t) ∈ aleph2In M := by
  have hreg := (isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In).1
  obtain ⟨β, hβ, hall⟩ := hreg.2.2 ζ D.zeta_mem t D.t_mem D.t_func
  have hβo : ZFSet.IsOrdinal β := (isOrdinal_aleph2In (M := M)).mem hβ
  have hsub : ZFSet.sUnion (ran t) ⊆ β := by
    intro x hx
    obtain ⟨η, hη, hxη⟩ := D.mem_sup.mp hx
    exact hβo.isTransitive _ (hall η hη) hxη
  have : ZFSet.sUnion (ran t) ∈ zfSucc β := by
    rw [mem_zfSucc]
    rcases ZFSet.IsOrdinal.mem_trichotomous D.sup_ordinal hβo with h | h | h
    · exact Or.inr h
    · exact Or.inl h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  exact (isOrdinal_aleph2In (M := M)).isTransitive _ (zfSucc_mem_aleph2In hβ) this

theorem subset_or_supset {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) :
    apply c η ⊆ apply c η' ∨ apply c η' ⊆ apply c η := by
  rcases ord_subset_or_subset (D.ordinal_of_mem hη) (D.ordinal_of_mem hη') with h | h
  · exact Or.inl (D.desc η hη η' hη' h)
  · exact Or.inr (D.desc η' hη' η hη h)

theorem top_subset_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ⊆ ZFSet.sUnion (ran t) :=
  fun _ hx => D.mem_sup.mpr ⟨η, hη, hx⟩

theorem t_mem_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ ZFSet.sUnion (ran t) := by
  obtain ⟨η', hη', h⟩ := D.h1 η hη
  exact D.mem_sup.mpr ⟨η', hη', h⟩

theorem union_isFunction : IsFunction (ZFSet.sUnion (ran c)) := by
  refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
  · obtain ⟨η, hη, hz⟩ := D.mem_union.mp hz
    exact (D.cond hη).1.1 z hz
  · obtain ⟨η₁, hη₁, h₁⟩ := D.mem_union.mp h₁
    obtain ⟨η₂, hη₂, h₂⟩ := D.mem_union.mp h₂
    rcases D.subset_or_supset hη₁ hη₂ with h | h
    · exact (D.cond hη₂).1.2 a b₁ b₂ (h h₁) h₂
    · exact (D.cond hη₁).1.2 a b₁ b₂ h₁ (h h₂)

theorem mem_dom_union {a : ZFSet.{u}} :
    a ∈ dom (ZFSet.sUnion (ran c)) ↔ a ∈ ZFSet.sUnion (ran t) := by
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨η, hη, hb⟩ := D.mem_union.mp hb
    have ha : a ∈ dom (apply c η) := mem_dom.mpr ⟨b, hb⟩
    rcases (D.cond hη).mem_dom_iff.mp ha with e | e
    · rw [e, ← D.t_eq η hη]; exact D.t_mem_sup hη
    · rw [← D.t_eq η hη] at e
      exact D.mem_sup.mpr ⟨η, hη, e⟩
  · intro ha
    obtain ⟨η, hη, ha⟩ := D.mem_sup.mp ha
    have hdom : a ∈ dom (apply c η) := by
      rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr ha)
    exact ⟨apply (apply c η) a, D.mem_union.mpr ⟨η, hη, pair_apply_mem (D.cond hη).1 hdom⟩⟩

/-- The candidate lower bound. -/
def boundCond (c t : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (ZFSet.sUnion (ran t)) (ran t)) (ZFSet.sUnion (ran c))

theorem dom_union_eq : dom (ZFSet.sUnion (ran c)) = ZFSet.sUnion (ran t) :=
  ZFSet.ext fun _ => D.mem_dom_union

theorem sup_notMem_dom : ZFSet.sUnion (ran t) ∉ dom (ZFSet.sUnion (ran c)) := by
  rw [D.dom_union_eq]; exact ZFSet.mem_irrefl _

theorem bound_isFunction : IsFunction (boundCond c t) :=
  isFunction_insert_pair D.union_isFunction D.sup_notMem_dom

theorem dom_bound : dom (boundCond c t) = zfSucc (ZFSet.sUnion (ran t)) := by
  unfold boundCond
  rw [dom_insert_pair, D.dom_union_eq]; rfl

theorem apply_bound_sup : apply (boundCond c t) (ZFSet.sUnion (ran t)) = ran t :=
  apply_insert_pair_self D.union_isFunction D.sup_notMem_dom

theorem cond_subset_bound {η : ZFSet.{u}} (hη : η ∈ ζ) : apply c η ⊆ boundCond c t := fun _ hz =>
  ZFSet.mem_insert_of_mem _ (D.mem_union.mpr ⟨η, hη, hz⟩)

theorem bound_mem : boundCond c t ∈ M := by
  unfold boundCond
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem (TransitiveModel.sUnion_mem (ran_mem D.t_mem)) (ran_mem D.t_mem))
    (TransitiveModel.sUnion_mem (ran_mem D.c_mem))

theorem bound_top : sqTop (boundCond c t) = ZFSet.sUnion (ran t) :=
  sqTop_eq D.sup_ordinal D.dom_bound

/-- The clauses of the bound at the points below the supremum of the tops. -/
theorem bound_clause_lt {β : ZFSet.{u}} (hβ : β ∈ ZFSet.sUnion (ran t)) :
    SqClause M (boundCond c t) β := by
  obtain ⟨η, hη, hβη⟩ := D.mem_sup.mp hβ
  have hdom : β ∈ dom (apply c η) := by
    rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr hβη)
  exact (D.cond hη).sqClause_of_subset D.bound_isFunction (D.cond_subset_bound hη) hdom

theorem zeta_mem_M : ζ ∈ M := TransitiveModel.trans aleph2In_mem D.zeta_mem

theorem t_mem_M {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ M :=
  apply_mem D.t_mem (TransitiveModel.trans D.zeta_mem_M hη)

theorem clause_a : ran t ⊆ ZFSet.sUnion (ran t) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  exact D.t_mem_sup hη

theorem clause_b : ∀ ξ ∈ ZFSet.sUnion (ran t), ∃ c' ∈ ran t, ξ ⊆ c' := fun ξ hξ => by
  obtain ⟨η, hη, hξη⟩ := D.mem_sup.mp hξ
  exact ⟨apply t η, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, (D.t_ordinal hη).subset_of_mem hξη⟩

/-- Earlier tops: a top below `t η` is the top of an earlier index. -/
theorem index_mem_of_mem {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ)
    (h : apply t η' ∈ apply t η) : η' ∈ η := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη') (D.ordinal_of_mem hη) with
    h1 | h1 | h1
  · exact h1
  · subst h1; exact (ZFSet.mem_irrefl _ h).elim
  · have := D.t_mono hη hη' ((D.ordinal_of_mem hη').subset_of_mem h1)
    exact (ZFSet.mem_irrefl _ (this h)).elim

theorem clause_c : ∀ y ∈ ran t, IsCountableIn M (ran t ∩ y) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  have hηM : η ∈ M := TransitiveModel.trans D.zeta_mem_M hη
  refine isCountableIn_of_subset (TransitiveModel.inter_mem (ran_mem D.t_mem) (D.t_mem_M hη))
    (tImg_mem D.t_mem hηM) (fun z hz => ?_) (D.h3 η hη)
  obtain ⟨hz1, hz2⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨η', hη', rfl⟩ := D.mem_ran_t.mp hz1
  exact (D.mem_tImg_iff hη).mpr ⟨η', D.index_mem_of_mem hη hη' hz2, rfl⟩

theorem clause_d {μ : ZFSet.{u}} (hμ : μ ∈ ZFSet.sUnion (ran t)) (hacc : IsAccIn (ran t) μ) :
    apply (boundCond c t) μ = ran t ∩ μ := by
  obtain ⟨η₀, hη₀, hμη₀⟩ := D.mem_sup.mp hμ
  have hμo : ZFSet.IsOrdinal μ := (D.t_ordinal hη₀).mem hμη₀
  obtain ⟨ηs, ⟨hηsζ, hsub⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {η | η ∈ ζ ∧ μ ⊆ apply t η} ⟨η₀, hη₀, (D.t_ordinal hη₀).subset_of_mem hμη₀⟩
  have hηso : ZFSet.IsOrdinal ηs := D.ordinal_of_mem hηsζ
  have hinter : ran t ∩ μ = tImg t ηs := by
    ext y
    rw [ZFSet.mem_inter, D.mem_tImg_iff hηsζ, D.mem_ran_t]
    constructor
    · rintro ⟨⟨η, hη, rfl⟩, hy⟩
      refine ⟨η, ?_, rfl⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη) hηso with h | rfl | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (hsub hy)).elim
      · exact (ZFSet.mem_irrefl _ (D.t_mono hηsζ hη ((D.ordinal_of_mem hη).subset_of_mem h)
          (hsub hy))).elim
    · rintro ⟨η', hη', rfl⟩
      have hη'ζ : η' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη'
      refine ⟨⟨η', hη'ζ, rfl⟩, ?_⟩
      have hns : ¬ μ ⊆ apply t η' := fun hs => hmin η' ⟨hη'ζ, hs⟩ hη'
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.t_ordinal hη'ζ) hμo with h | h | h
      · exact h
      · exact (hns (h ▸ fun _ h => h)).elim
      · exact (hns ((D.t_ordinal hη'ζ).subset_of_mem h)).elim
  rcases ordinal_cases hηso with h0 | ⟨η₀', h1⟩ | hl
  · have hT : ran t ∩ μ = ∅ := by
      rw [hinter, h0]
      ext z
      rw [mem_tImg]
      simp
    have hμ0 : μ = ∅ := by
      rw [ZFSet.eq_empty]
      intro ν hν
      obtain ⟨c', hc', _, hcμ⟩ := hacc ν hν
      have : c' ∈ ran t ∩ μ := ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      rw [hT] at this
      exact ZFSet.notMem_empty _ this
    rw [hT, hμ0]
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ)
      (D.cond hηsζ).empty_mem_dom, (D.cond hηsζ).apply_empty]
  · exfalso
    have hmem0 : η₀' ∈ ηs := by rw [h1]; exact mem_zfSucc_self _
    have hη₀'ζ : η₀' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hmem0
    have hmemT : apply t η₀' ∈ ran t ∩ μ := by
      rw [hinter, D.mem_tImg_iff hηsζ]
      exact ⟨η₀', hmem0, rfl⟩
    obtain ⟨c', hc', hνc, hcμ⟩ := hacc _ (ZFSet.mem_inter.mp hmemT).2
    have hc'T : c' ∈ tImg t ηs := by
      rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
    obtain ⟨η, hη, rfl⟩ := (D.mem_tImg_iff hηsζ).mp hc'T
    have hη' : η ∈ zfSucc η₀' := h1 ▸ hη
    have hηζ : η ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη
    have hsubη : η ⊆ η₀' := by
      rcases mem_zfSucc.mp hη' with rfl | h
      · exact fun _ h => h
      · exact (D.ordinal_of_mem hη₀'ζ).subset_of_mem h
    exact ZFSet.mem_irrefl _ (D.t_mono hηζ hη₀'ζ hsubη hνc)
  · have hμeq : μ = ZFSet.sUnion (tImg t ηs) := by
      ext ν
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hν
        obtain ⟨c', hc', hνc, hcμ⟩ := hacc ν hν
        refine ⟨c', ?_, hνc⟩
        rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      · rintro ⟨c', hc', hνc⟩
        have : c' ∈ ran t ∩ μ := by rw [hinter]; exact hc'
        exact hμo.isTransitive _ (ZFSet.mem_inter.mp this).2 hνc
    obtain ⟨hmd, hma⟩ := D.h2 ηs hηsζ hl
    rw [← hμeq] at hmd hma
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ) hmd,
      hma, hinter]

theorem bound_isSqCond : IsSqCond M (boundCond c t) := by
  refine ⟨D.bound_isFunction, ⟨_, D.sup_mem_aleph2, D.dom_bound⟩, fun β hβ => ?_⟩
  rw [D.dom_bound, mem_zfSucc] at hβ
  rcases hβ with rfl | hβ
  · rw [SqClause, D.apply_bound_sup]
    exact ⟨D.clause_a, D.clause_b, D.clause_c, fun μ hμ hacc => D.clause_d hμ hacc⟩
  · exact D.bound_clause_lt hβ

/-- **Canonical bound.** The conditions of a chain satisfying (H1)-(H3) have a common extension,
whose top is the supremum of the tops. -/
theorem exists_bound :
    ∃ q ∈ sqCondSet M, (∀ η ∈ ζ, apply c η ⊆ q) ∧ sqTop q = ZFSet.sUnion (ran t) :=
  ⟨boundCond c t, mem_sqCondSet_iff.mpr ⟨D.bound_mem, D.bound_isSqCond⟩,
    fun _ hη => D.cond_subset_bound hη, D.bound_top⟩

end BoundData

end Bound

end TopologyByExample.Forcing
