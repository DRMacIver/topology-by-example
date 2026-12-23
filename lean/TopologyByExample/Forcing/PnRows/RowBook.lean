/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.NextStage
public import TopologyByExample.Forcing.PnRows.CentredStep
public import TopologyByExample.Forcing.CoveredNodes.Limit
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.PnRows.CentredOrder

/-!
# Listed iterations with all σ-centred orders

Let `S` be a set of nodes in a model of the generalised continuum hypothesis. We construct finite
support iterations of length `ω₂` which use each listed relation that is a σ-centred order. The
other listed relations are treated by companions with a first-order property `Θ`. All stages have
the property of centred families in extensions which keep the nodes. It is a hypothesis that below
each condition the iteration can be continued by companions with the property `Θ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}}

/-- The condition on the iterand `R` for the listed relation `S`. A σ-centred order is used itself,
and all other relations are treated according to `Θ`. -/
structure IsTask (O : ZFSet.{u}) (Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (c : ZFSet.{u})
    (N : Set ZFSet.{u}) [TransitiveModel N] (R S : ZFSet.{u}) : Prop where
  /-- The iterand is a relation on `O`. -/
  subset : R ⊆ ZFSet.prod O O
  /-- The iterand satisfies the countable chain condition. -/
  ccc : Book.IsCccOrder N O R
  /-- A σ-centred order is used itself. -/
  centred : IsCentredOrder N O S → R = S
  /-- Other relations are treated according to `Θ`. -/
  other : ¬ IsCentredOrder N O S → Θ N (Avoid.env R S O c)

/-- The first-order form of `IsCccOrder`. -/
private def CccForm (T : Set ZFSet.{u}) (O R w : ZFSet.{u}) : Prop :=
  ((∀ z ∈ R, ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧ (∀ x ∈ O, ZFSet.pair x x ∈ R) ∧
    (∃ z ∈ O, (∀ y ∈ z, y ∉ z) ∧ ∀ x ∈ O, ZFSet.pair x z ∈ R) ∧
      ∀ x ∈ O, ∀ y ∈ O, ∀ z ∈ O, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R) ∧
    ∀ A ∈ T, A ⊆ O → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ O, ZFSet.pair z x ∈ R ∧
      ZFSet.pair z y ∈ R) → HasInjectionIn T A w

private theorem cccForm_def (o r w : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    CccForm T (ρ o) (ρ r) (ρ w) :=
  ((PureDelta0.ball r (.bex (o + 1) (.bex (o + 2) (.isPair 1 0 2)))).and
    ((PureDelta0.ball o (.pair_mem 0 0 (r + 1))).and
      ((PureDelta0.bex o ((PureDelta0.ball 0 (PureDelta0.mem 0 1).not).and
        (.ball (o + 1) (.pair_mem 0 1 (r + 2))))).and
          (.ball o (.ball (o + 1) (.ball (o + 2) ((PureDelta0.pair_mem 2 1 (r + 3)).imp
            ((PureDelta0.pair_mem 1 0 (r + 3)).imp (.pair_mem 2 0 (r + 3)))))))))).toPureFormula.and
    (.all ((PureDelta0.subset 0 (o + 1)).toPureFormula.imp
      ((PureDelta0.ball 0 (.ball 1 ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex (o + 3)
        ((PureDelta0.pair_mem 0 2 (r + 4)).and (.pair_mem 0 1 (r + 4)))).not))).toPureFormula.imp
          (.hasInjectionIn 0 (w + 1)))))

private theorem cccForm_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R : ZFSet.{u}} :
    CccForm T (aleph1In M.carrier) R ZFSet.omega ↔
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Book.IsCccOrder T (aleph1In M.carrier) R := by
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  constructor
  · rintro ⟨⟨h1, h2, ⟨z, -, hz, h3⟩, h4⟩, h5⟩
    obtain rfl : z = ∅ := (ZFSet.eq_empty z).mpr fun y hy ↦ hz y hy hy
    have hs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
      fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz)
    refine ⟨hs, h2, h3, fun ξ η ζ h h' ↦ ?_, h5⟩
    obtain ⟨m1, m2⟩ := ZFSet.pair_mem_prod.mp (hs h)
    exact h4 ξ m1 η m2 ζ (ZFSet.pair_mem_prod.mp (hs h')).2 h h'
  · rintro ⟨hs, h⟩
    exact ⟨⟨fun z hz ↦ ZFSet.mem_prod.mp (hs hz), h.refl, ⟨∅, h0,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, h.top⟩, fun x _ y _ z _ ↦ h.trans x y z⟩, h.ccc⟩

/-- The condition on the iterand is first-order. -/
private theorem exists_task_formula (M : CTM.{u}) {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΘ : PureFormula Θ) (c : ZFSet.{u}) : ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
      PureFormula Ψ ∧ ∀ (T : Set ZFSet.{u}) [TransitiveModel T], ∀ R S,
        Ψ T (Avoid.env R S (aleph1In M.carrier) (params M c)) ↔
          IsTask (aleph1In M.carrier) Θ c T R S := by
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ c q, ρ 3 = ZFSet.pair c q ∧
    ∃ w f, q = ZFSet.pair w f ∧ CccForm T (ρ 2) (ρ 0) w ∧
      (OrderForm T (ρ 2) (ρ 1) w f → ρ 0 = ρ 1) ∧
        (¬ OrderForm T (ρ 2) (ρ 1) w f → Θ T (Avoid.env (ρ 0) (ρ 1) (ρ 2) c))
  have hr (ρ : ℕ → ZFSet.{u}) : (ρ ∘ fun | 0 => 4 | 1 => 5 | 2 => 6 | _ => 3 : ℕ → ZFSet.{u}) =
      Avoid.env (ρ 4) (ρ 5) (ρ 6) (ρ 3) := by
    funext i
    match i with
    | 0 | 1 | 2 | _ + 3 => rfl
  have hΘr : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Θ T (Avoid.env (ρ 4) (ρ 5) (ρ 6) (ρ 3)) := by
    have h := hΘ.reindex fun | 0 => 4 | 1 => 5 | 2 => 6 | _ => 3
    simpa only [hr] using h
  refine ⟨Ψ, .bex_pair 3 (.bex_pair 0 ((cccForm_def 6 4 1).and
    (((orderForm_def 6 5 1 0).imp (PureDelta0.eq 4 5).toPureFormula).and
      ((orderForm_def 6 5 1 0).not.imp hΘr)))), fun T _ R S ↦ ?_⟩
  constructor
  · rintro ⟨c', q, h1, w, f, h2, h3, h4, h5⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show params M c = _ from h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨h3, h3'⟩ := cccForm_iff.mp h3
    exact ⟨h3, h3', fun h ↦ h4 (orderForm_iff.mpr h), fun h ↦ h5 (mt orderForm_iff.mp h)⟩
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, cccForm_iff.mpr ⟨h.subset, h.ccc⟩,
      fun h' ↦ h.centred (orderForm_iff.mp h'), fun h' ↦ h.other (mt orderForm_iff.mpr h')⟩

/-- Each condition has an extension which decides whether a named relation is a σ-centred order. -/
private theorem exists_decides (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {F₀ p : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hp : p ∈ (B.poset (B.index_lt hα)).P) :
    ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
      ((∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, p' ∈ K →
          IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
            (B.listed (B.index_lt hα) F₀ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, p' ∈ K →
          ¬ IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
            (B.listed (B.index_lt hα) F₀ K)) := by
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ c q, ρ 3 = ZFSet.pair c q ∧
    ∃ w f, q = ZFSet.pair w f ∧ OrderForm T (ρ 2) (ρ 1) w f
  have hΨ : PureFormula Ψ := .bex_pair 3 (.bex_pair 0 (orderForm_def 6 5 1 0))
  have he (T : Set ZFSet.{u}) (R S : ZFSet.{u}) :
      Ψ T (Avoid.env R S (aleph1In M.carrier) (params M ∅)) ↔
        IsCentredOrder T (aleph1In M.carrier) S := by
    rw [← orderForm_iff]
    constructor
    · rintro ⟨c, q, h1, w, f, h2, h⟩
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (show params M ∅ = _ from h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h
    · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩
  have hc := params_mem (empty_mem M.carrier)
  obtain ⟨Y, -, -, hY⟩ := B.exists_forcingSet hα hΨ hF₀ hF₀ hc
  obtain ⟨Z, -, -, hZ⟩ := B.exists_forcingSet hα hΨ.not hF₀ hF₀ hc
  simp only [he] at hY hZ
  obtain ⟨K, hK, hpK⟩ := exists_generic M _ hp
  by_cases h : IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
      (B.listed (B.index_lt hα) F₀ K)
  · obtain ⟨q, hq, hqY⟩ := (hY K hK).mp h
    obtain ⟨r, -, hrp, hrq⟩ := hK.directed hpK hq
    exact ⟨r, hrp, .inl fun K' hK' hr ↦ (hY K' hK').mpr ⟨q, hK'.upward hr hrq.mem_right hrq, hqY⟩⟩
  · obtain ⟨q, hq, hqZ⟩ := (hZ K hK).mp h
    obtain ⟨r, -, hrp, hrq⟩ := hK.directed hpK hq
    exact ⟨r, hrp, .inr fun K' hK' hr ↦ (hZ K' hK').mpr ⟨q, hK'.upward hr hrq.mem_right hrq, hqZ⟩⟩

/-- **Listed iterations with all σ-centred orders.** Suppose that for each iteration, below each
condition of a stage which has the property of centred families, the iteration can be continued by a
companion with the property `Θ` of a given listed relation such that the next stage has the
property. Then there is an iteration all of whose stages have the property. Each name for a relation
is listed at arbitrarily late stages, where the iteration uses the relation itself if it is a
σ-centred order, and a companion with the property `Θ` otherwise. -/
theorem exists_row_book {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      HasCentred M (NodeClass M S) (B.poset (B.index_lt hα)) → ∀ F₀ ∈ fsNicePreorders M.carrier,
        ∀ p ∈ (B.poset (B.index_lt hα)).P, ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
          ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
            (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, p' ∈ K →
              Θ (M.extend _ hK).carrier (Avoid.env (B'.rel hα K)
                (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
            HasCentred M (NodeClass M S) (B'.poset (B'.index_succ hα))) :
    ∃ B : Book M,
      (∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα)) ∧
      (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
            IsTask (aleph1In M.carrier) Θ c (M.extend _ hK).carrier (B.rel hα K)
              (B.listed (B.index_lt hα) F K) := by
  obtain ⟨Ψ, hΨ, he⟩ := exists_task_formula M hΘ c
  obtain ⟨Ch, hCh, hChP⟩ := exists_definable_nodes hS
  have hcp := params_mem hc
  obtain ⟨B, h1, h2, h3⟩ := exists_centred_companions_of_succ hS hGCH hΨ hcp
    fun B α hα hb F₀ hF₀ ↦ by
      have hP : HasCentred M (NodeClass M S) (B.poset (B.index_lt hα)) :=
        hb α (ZFSet.mem_insert _ _)
      obtain ⟨B', h1, -, h2, h3⟩ := exists_next_of_dense hCh hChP B hα hΨ hcp hF₀ fun p hp ↦ by
        obtain ⟨p', hp', h | h⟩ := exists_decides B hα hF₀ hp
        · refine ⟨p', hp', exists_next_centred B hα hP hΨ hF₀ hcp fun K hK hpK ↦ ?_⟩
          have h := h K hK hpK
          exact ⟨_, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
            (subset_genericExtension _ hK.one_mem) hF₀
              (genericSet_mem_genericExtension _ hK.toIsFilter), h, (he _ _ _).mpr
                ⟨h.subset, h.isCccOrder, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩⟩
        · obtain ⟨r, hr, B', h1, hg, h2, h3⟩ := hex B α hα hP F₀ hF₀ p' hp'.mem_left
          refine ⟨r, (B.poset (B.index_lt hα)).le_trans hr hp', B', h1, hg, fun K hK hrK ↦ ?_, h3⟩
          have hPe : B'.poset (B'.index_lt hα) = B.poset (B.index_lt hα) :=
            Book.poset_congr (B.index_lt hα) h1
          have hK' : IsGeneric (B.poset (B.index_lt hα)) K := hPe ▸ hK
          have hn := h K hK' (hK'.upward hrK hr.mem_right hr)
          have hn : ¬ IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
              (B'.listed (B'.index_lt hα) F₀ K) := by
            unfold Book.listed at hn ⊢
            simp only [hPe]
            exact hn
          have hs : B'.rel hα K ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
            unfold Book.rel fsEvalRel
            exact ZFSet.sep_subset
          exact (he _ _ _).mpr ⟨hs, (B'.good_iff hα).mp hg K hK,
            fun h ↦ (hn h).elim, fun _ ↦ h2 K hK hrK⟩
      exact ⟨B', h1, h2, h3⟩
  refine ⟨B, h1, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨F, -, h⟩ := h2 α hα
    exact (B.good_iff hα).mpr fun K hK ↦ ((he _ _ _).mp (h K hK)).ccc
  · obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (he _ _ _).mp (h K hK)⟩

assert_standard_axioms exists_row_book

end TopologyByExample.Forcing.PnRows
