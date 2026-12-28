/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Quotient
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Limit stages, and no new branches

Let `V_α` be the stages of a finite support iteration and let `α < ω₂` be a limit.

* If the covering property for `h` holds at all late stages below `α`, then it holds at `α`.
* If all initial segments of a set `x` of countable ordinals belong to an earlier stage `V_ζ`, and
  `x` belongs to `V_α`, then `x` belongs to a stage before `α`. If all iterands are `σ`-centred,
  then it follows by induction that `x` belongs to `V_ζ`.

For stationarily many `γ` some condition `p_γ` of the filter has a certain property for `γ`. Press
down the finite part below `γ` of the support of `p_γ`, transported to `ω₁`. At a stage above this
finite set the conditions with the property for `γ` whose supports begin after `γ` still exist for
stationarily many `γ`. Then the results on finite supports apply.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α β ζ ζ₀ p q r x E S e h : ZFSet.{u}}

/-- An ordinal which contains the successors of its elements. -/
def IsLim (α : ZFSet.{u}) : Prop := ∀ β ∈ α, insert β β ∈ α

theorem exists_bound_lim (hα : B.Index α) (hl : IsLim α) (hζ : ζ ∈ α) {A : Set ZFSet.{u}}
    (hA : A.Finite) (h : ∀ β ∈ A, β ∈ α) : ∃ γ ∈ α, ζ ∈ γ ∧ ∀ β ∈ A, β ∈ γ := by
  have ho := B.index_ordinal hα
  have hmax {γ δ : ZFSet.{u}} (hγ : γ ∈ α) (hδ : δ ∈ α) : ∃ ε ∈ α, γ ⊆ ε ∧ δ ∈ ε := by
    rcases (ho.mem hγ).mem_trichotomous (ho.mem (hl δ hδ)) with h | h | h
    · exact ⟨_, hl δ hδ, (ho.mem (hl δ hδ)).isTransitive _ h, ZFSet.mem_insert _ _⟩
    · exact ⟨_, hl δ hδ, h ▸ fun _ h ↦ h, ZFSet.mem_insert _ _⟩
    · exact ⟨γ, hγ, fun _ h ↦ h, (ho.mem hγ).isTransitive _ h (ZFSet.mem_insert _ _)⟩
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨_, hl ζ hζ, ZFSet.mem_insert _ _, fun _ h ↦ h.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨γ, hγ, h1, h2⟩ := ih fun β hβ ↦ h β (.inr hβ)
    obtain ⟨ε, hε, h3, h4⟩ := hmax hγ (h a (.inl rfl))
    exact ⟨ε, hε, h3 h1, fun β hβ ↦ hβ.elim (fun h ↦ h ▸ h4) fun h ↦ h3 (h2 β h)⟩

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- A set of countable ordinals has one table in the ground model for all earlier stages. -/
theorem exists_ground_table (hα : B.Index α) {C : ZFSet.{u}} (hC : C ∈ St hG hα) :
    ∃ E ∈ M.carrier, ∀ P : ZFSet.{u}, IsTable P (fsIterLe M.carrier B.f α) (B.res G α)
      (aleph1In M.carrier) C E := by
  obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ (res_gen hG hα) hC
    (aleph1In_mem (M := M.carrier))
  exact ⟨E, hE, fun P ↦ ⟨fun p _ q _ i h h' ↦ hmono p q i h h', hEm⟩⟩

/-- Reflection of a stationary set of a limit stage to an earlier stage. -/
theorem exists_reflect (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α) {i : ZFSet.{u}}
    (hi : i ∈ M.carrier) (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 (St hG (B.index_lt hα)) Φ)
    (hS : S ∈ St hG (B.index_lt hα)) (hSs : IsStationaryIn (St hG (B.index_lt hα)) S)
    (h : ∀ γ ∈ S, ∃ p ∈ B.res G α, Φ p γ) :
    ∃ ξ, ∃ hξ : ξ ∈ α, ζ ∈ ξ ∧
      IsStationaryIn (St hG (B.index_of_mem (B.index_lt hα) hξ)) (ZFSet.sep (fun γ ↦
        ∃ p ∈ quot G (B.index_of_mem (B.index_lt hα) hξ) α, Φ p γ ∧ ∀ η ∈ γ, ZFSet.pair p η ∉
          quotSupp (quot G (B.index_of_mem (B.index_lt hα) hξ) α) ξ i (aleph1In M.carrier))
            (aleph1In M.carrier)) := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have hi' := hN hi
  have hαN := hN (B.index_mem hα')
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hg := gs_mem hG hα'
  have h1 := aleph1_st hG hα'
  have hiF := isFunction_of_isFunc hif
  obtain ⟨K, hK, hs⟩ := hSs.press_finite hS (R := fun K γ ↦ ∃ p ∈ gs (G := G) hα', Φ p γ ∧
    ∀ β ∈ α, ∀ η ∈ γ, ZFSet.pair β η ∈ i → (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ p) →
      η ∈ K) (by tvdef [hΦ]) fun γ hγ ↦ by
    obtain ⟨p, hp, h2⟩ := h γ hγ
    have hpd := hp.2
    obtain ⟨K, hK, hKm⟩ := exists_mem_finSubsetsIn (M := St hG hα') aleph1In_mem
      (S := {η | η ∈ γ ∧ ∃ β ∈ dom p, ZFSet.pair β η ∈ i})
      (((dom_finite hα' hpd).image (apply i)).subset fun η ⟨_, β, hβ, h⟩ ↦
        ⟨β, hβ, apply_eq_of_mem hiF h⟩) fun η hη ↦ mem_aleph1_trans hη.1 (hSs.1 hγ)
    refine ⟨K, hK, fun η hη ↦ ((hKm η).mp hη).1, p, (mem_gs hG hα').mpr hp, h2,
      fun β _ η hη h3 ⟨ξ, _, h4⟩ ↦ (hKm η).mpr ⟨hη, β, mem_dom.mpr ⟨ξ, h4⟩, h3⟩⟩
  obtain ⟨ξ, hξ, hζξ, hb⟩ := exists_bound_lim hα' hl hζ
    (A := {β | β ∈ α ∧ ∃ η ∈ K, ZFSet.pair β η ∈ i}) (by
      refine Set.Finite.of_finite_image (f := apply i)
        ((finite_of_mem_finSubsetsIn aleph1In_mem hK).subset ?_) fun β ⟨hβ, _⟩ γ ⟨hγ, _⟩ he ↦ ?_
      · rintro _ ⟨β, ⟨-, η, hη, h⟩, rfl⟩
        exact (apply_eq_of_mem hiF h).symm ▸ hη
      · have h2 {β : ZFSet.{u}} (hβ : β ∈ α) := pair_apply_mem hiF
          ((dom_eq_of_isFunc hif).symm ▸ hβ)
        exact hii _ _ _ (h2 hβ) (he.symm ▸ h2 hγ)) fun β h ↦ h.1
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  refine ⟨ξ, hξ, hζξ, isStationaryIn_down (st_mono hG hα' hξ' hsub)
    (h1.trans (aleph1_st hG hξ').symm) hs (fun γ hγ ↦ ?_) ?_⟩
  · obtain ⟨hγS, p, hp, h2, h3⟩ := ZFSet.mem_sep.mp hγ
    have hγO := h1 ▸ hSs.1 hγS
    obtain ⟨hpG, hpd⟩ := (mem_gs hG hα').mp hp
    refine ZFSet.mem_sep.mpr ⟨hγO, p, (mem_quot hG hξ' hα' hsub).mpr ⟨hpd,
      (restrict_mem_res hα' hξ' hsub (res_gen hG hα') ⟨hpG, hpd⟩).1.1⟩, h2, fun η hη hsup ↦ ?_⟩
    obtain ⟨-, -, β, hβ, h4, h5⟩ := pair_mem_pairSep.mp hsup
    have hβα := dom_subset hα' hpd h5
    have h6 := dom_apply hα' hpd h5
    exact hβ (hb β ⟨hβα, η, h3 β hβα η hη h4 ⟨_, h6.1, h6.2⟩, h4⟩)
  · rw [aleph1_st hG hξ']
    exact ZFSet.sep_subset

/-- An injection of a proper stage into `ω₁`. -/
theorem exists_stage_injection (hα : α ∈ aleph2In M.carrier) : ∃ i ∈ M.carrier,
    ZFSet.IsFunc α (aleph1In M.carrier) i ∧
      ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ := by
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_of_mem_cardSuccIn (aleph1In_mem (M := M.carrier)) hα
  refine ⟨i, hi, hif, fun β γ η h1 h2 ↦ ?_⟩
  have h3 := ZFSet.pair_mem_prod.mp (hif.1 h1)
  exact hii β h3.1 γ (ZFSet.pair_mem_prod.mp (hif.1 h2)).1 η h3.2 h1 h2

/-- The covering property at all late stages below a limit gives the covering property at the
limit. -/
theorem limit_stationaryCoveringIn (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier)
    (hh : h ∈ St hG (B.index_of_mem (B.index_lt hα) hζ))
    (hc : ∀ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ζ ∈ ξ →
      StationaryCoveringIn (St hG (B.index_of_mem (B.index_lt hα) hξ)) e h) :
    StationaryCoveringIn (St hG (B.index_lt hα)) e h := by
  intro S hS hSs
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  obtain ⟨E, hE, hT⟩ := exists_ground_table hG hα' hS
  have hE' := hN hE
  have h1 := aleph1_st hG hα'
  obtain ⟨ξ, hξ, hζξ, hs⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (Φ := fun p γ ↦ ZFSet.pair p γ ∈ E) (by tvdef) hS hSs fun γ hγ ↦
      ((hT ∅).mem_iff γ (h1 ▸ hSs.1 hγ)).mp hγ
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have h2 := aleph1_st hG hξ'
  have ho := B.index_ordinal hξ'
  have hT' := hT (quot G hξ' α)
  rw [← h2] at hT' hs hi hif
  obtain ⟨F, hF, hw⟩ := (isGenExt_quot hG hξ' hα' hsub).exists_works_of_supports
    (hasSupports_quot hG hξ' hα' hsub hiM (h2 ▸ hif)) (hc ξ hξ hζξ) hi
      (ground_subset hG hξ' he) (st_mono hG hξ' _ (ho.isTransitive _ hζξ) hh)
        (ground_subset hG hξ' hE) hT' (h2 ▸ hs)
  exact ⟨F, h1.symm ▸ h2 ▸ fin_up (st_mono hG hα' hξ' hsub) aleph1In_mem hF,
    (works_iff ((h1.trans h2.symm).symm ▸ hi)).mp hw⟩

include hG in
theorem quot_anti (hα : B.Index α) (hζ : B.Index ζ) (hζ₀ : B.Index ζ₀) (hs : ζ ⊆ α)
    (hs₀ : ζ₀ ⊆ ζ) (hp : p ∈ quot G hζ α) : p ∈ quot G hζ₀ α := by
  obtain ⟨hpd, hpG⟩ := (mem_quot hG hζ hα hs).mp hp
  refine (mem_quot hG hζ₀ hα fun _ h ↦ hs (hs₀ h)).mpr ⟨hpd, restrict_restrict_of_subset hs₀ ▸ ?_⟩
  exact (restrict_mem_res hζ hζ₀ hs₀ (res_gen hG hζ)
    ⟨hpG, restrict_mem_domain hα hζ hs hpd⟩).1.1

include hG in
/-- A decision over an earlier stage is a decision over a later stage. -/
theorem puts_mono (hα : B.Index α) (hζ : B.Index ζ) (hζ₀ : B.Index ζ₀) (hs : ζ ⊆ α)
    (hs₀ : ζ₀ ⊆ ζ) (hE : E ∈ M.carrier) {η : ZFSet.{u}} (hη : η ∈ M.carrier)
    (h : Puts (quot G hζ₀ α) (fsIterLe M.carrier B.f α) E p η) :
    Puts (quot G hζ α) (fsIterLe M.carrier B.f α) E p η := by
  intro q hq hqp
  obtain ⟨hqd, hqG⟩ := (mem_quot hG hζ hα hs).mp hq
  have hs₁ : ζ₀ ⊆ α := fun _ h ↦ hs (hs₀ h)
  have hX := isGenExt_quot hG hζ₀ hζ hs₀
  have hN := ground_subset hG hζ₀
  have hDα := hN (fsDomain_mem (M := M.carrier) (B.index_mem hα))
  have hDζ := hN (fsDomain_mem (M := M.carrier) (B.index_mem hζ))
  have hle : fsIterLe M.carrier B.f α ∈ St hG hζ₀ := hN (B.poset hα).le_mem
  have hηM := hN hη
  have hE' := hN hE
  have hqM := trans hDα hqd
  have hζM := hN (B.index_mem hζ)
  have h1M := hN (aleph1In_mem (M := M.carrier))
  obtain ⟨s, hsG, -, r, hr, hsr, h2, h3, h4⟩ := hX.meets_below
    (Φ := fun s ↦ ∃ r ∈ fsDomain M.carrier α, s ⊆ r ∧ (∀ β ∈ ζ, ∀ ξ ∈ aleph1In M.carrier,
      ZFSet.pair β ξ ∈ r → ZFSet.pair β ξ ∈ s) ∧ ZFSet.pair r q ∈ fsIterLe M.carrier B.f α ∧
        ZFSet.pair r η ∈ E) (by tvdef) (p := restrict q ζ)
          ⟨hqG, restrict_mem_domain hα hζ hs hqd⟩ fun s hsP hsq ↦ by
    obtain ⟨hsd, hsG⟩ := (mem_quot hG hζ₀ hζ hs₀).mp hsP
    obtain ⟨h1, h2, h3, h4⟩ := fsIter_compat_of_le_restrict (book := B.f) hα hζ hs hqd hsd hsq
    obtain ⟨r, hr, h5, h6⟩ := h _ ((mem_quot hG hζ₀ hα hs₁).mpr ⟨h1, by
      rw [← restrict_restrict_of_subset hs₀, h2]; exact hsG⟩) ((B.poset hα).le_trans h4 hqp)
    obtain ⟨hrd, hrG⟩ := (mem_quot hG hζ₀ hα hs₁).mp hr
    refine ⟨restrict r ζ, (mem_quot hG hζ₀ hζ hs₀).mpr ⟨restrict_mem_domain hα hζ hs hrd,
      (restrict_restrict_of_subset hs₀).symm ▸ hrG⟩, ?_, r, hrd, fun z hz ↦ (mem_restrict.mp hz).1,
        fun β hβ ξ _ h ↦ mem_restrict.mpr ⟨h, β, hβ, ξ, rfl⟩, (B.poset hα).le_trans h5 h4, h6⟩
    have := fsIter_le_restrict (book := B.f) hα hζ hs h5
    rwa [h2] at this
  exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, s, (mem_gs hG hζ).mpr hsG, hsr, h2⟩, h3, h4⟩

/-- The relation used at `β` is `σ`-centred at the stage `β`. -/
def CentredAt (hβ : β ∈ aleph2In M.carrier) : Prop := ∃ c ∈ St hG (B.index_lt hβ),
  (∀ p ∈ aleph1In M.carrier, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c) ∧
    ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ aleph1In M.carrier, ∀ q ∈ aleph1In M.carrier,
      ZFSet.pair n p ∈ c → ZFSet.pair n q ∈ c → ∃ r ∈ aleph1In M.carrier,
        ZFSet.pair r p ∈ B.rel hβ (B.res G β) ∧ ZFSet.pair r q ∈ B.rel hβ (B.res G β)

/-- This step adds no subset of `ω₁` all of whose initial segments are old. -/
def NoBranchAt (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ x ⊆ aleph1In M.carrier, x ∈ St hG (B.index_succ hβ) →
    (∀ δ ∈ aleph1In M.carrier, ∃ w ∈ St hG (B.index_lt hβ), ∀ η ∈ δ, η ∈ w ↔ η ∈ x) →
    x ∈ St hG (B.index_lt hβ)

/-- A `σ`-centred step adds no such branch. -/
theorem CentredAt.noBranchAt (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hc : CentredAt hG hβ) : NoBranchAt hG hβ := by
  intro x hx hxα hγ
  obtain ⟨c, hcβ, hcP, hcc⟩ := hc
  have h2 := aleph1_st hG (B.index_lt hβ)
  exact (isGenExt_succ hG hβ hg).mem_of_centred hcβ hcP hcc (exists_filter_succ hG hβ) hxα
    (h2 ▸ hx) fun γ h3 ↦ hγ γ (h2 ▸ h3)

/-- If no iterand adds such a branch, then a set of countable ordinals whose initial segments belong
to one stage belongs to this stage. -/
theorem mem_of_initial_of_noBranch (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hc : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), β ∈ α → NoBranchAt hG hβ)
    (hx : x ⊆ aleph1In M.carrier) (hxα : x ∈ St hG (B.index_lt hα))
    (hγ : ∀ γ ∈ aleph1In M.carrier, ∃ w ∈ St hG hζ, ∀ η ∈ γ, η ∈ w ↔ η ∈ x) : x ∈ St hG hζ := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hα' := B.index_lt hα
  have ho := B.index_ordinal hα'
  have hoζ := B.index_ordinal hζ
  by_cases hl : IsLim α
  · by_cases hne : ζ = α
    · subst hne; exact hxα
    have hζα : ζ ∈ α := by
      rcases hoζ.mem_trichotomous ho with h | h | h
      · exact h
      · exact (hne h).elim
      · exact (ZFSet.mem_irrefl _ (hs h)).elim
    obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
    obtain ⟨E, hE, hT⟩ := exists_ground_table hG hα' hxα
    have hN := ground_subset hG hα'
    have h1 := aleph1_st hG hα'
    have h1ζ := aleph1_st hG hζ
    have hle : fsIterLe M.carrier B.f α ∈ M.carrier := (B.poset hα').le_mem
    obtain ⟨ξ, hξ, hζξ, hst⟩ := exists_reflect hG hα hl hζα hiM hif hii
      (definable_decidesBelow (st_mono hG hα' hζ hs (quot_mem hG hζ hα')) (hN hle) (hN hE))
        aleph1In_mem isStationaryIn_aleph1 fun γ h2 ↦ by
      have h2 : γ ∈ aleph1In M.carrier := h1 ▸ h2
      obtain ⟨w, hw, hwx⟩ := hγ γ h2
      exact (isGenExt_quot hG hζ hα' hs).exists_decidesBelow (ground_subset hG hζ hE)
        (hT _) (fun η hη ↦ mem_aleph1_trans hη h2) hw
          (ground_subset hG hζ (trans aleph1In_mem h2)) hwx
    have hξ' := B.index_of_mem hα' hξ
    have hsub := B.subset_of_mem hα' hξ
    have hζs : ζ ⊆ ξ := (B.index_ordinal hξ').isTransitive _ hζξ
    have h2 := aleph1_st hG hξ'
    have hT' := hT (quot G hξ' α)
    rw [← h2] at hT' hst hif hx
    have hxξ := (isGenExt_quot hG hξ' hα' hsub).mem_of_supports
      (hasSupports_quot hG hξ' hα' hsub hiM (h2 ▸ hif)) (ground_subset hG hξ' hE) hT' hx
        (hst.mono (fun γ h3 ↦ ?_) ZFSet.sep_subset)
    · exact ih ξ hξ (B.index_subset hα' hξ) hζs (fun β hβ h ↦ hc β hβ (hsub h)) hxξ
    · obtain ⟨h3, p, hp, h4, h5⟩ := ZFSet.mem_sep.mp h3
      refine ZFSet.mem_sep.mpr ⟨h3, p, hp, fun η hη ↦ (h4 η hη).imp (puts_mono hG hα' hξ' hζ hsub
        hζs hE (trans aleph1In_mem (mem_aleph1_trans hη (h2 ▸ h3)))) fun h q hq ↦
          h q (quot_anti hG hα' hξ' hζ hsub hζs hq), h2 ▸ h5⟩
  · unfold IsLim at hl
    push Not at hl
    obtain ⟨β, hβ, h⟩ := hl
    have hβ' := B.index_of_mem hα' hβ
    have hβ2 := B.index_subset hα' hβ
    have he : insert β β = α := by
      rcases (B.index_ordinal (B.index_succ hβ2)).mem_trichotomous ho with h1 | h1 | h1
      · exact (h h1).elim
      · exact h1
      · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
        · exact (ZFSet.mem_irrefl _ (h1 ▸ hβ)).elim
        · exact (ZFSet.mem_asymm h1 hβ).elim
    subst he
    by_cases hne : ζ = insert β β
    · subst hne; exact hxα
    have hζβ : ζ ⊆ β := by
      rcases hoζ.mem_trichotomous (B.index_ordinal hβ') with h1 | h1 | h1
      · exact (B.index_ordinal hβ').isTransitive _ h1
      · exact h1 ▸ fun _ h ↦ h
      · refine (hne ?_).elim
        ext z
        refine ⟨fun h ↦ hs h, fun h ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h with rfl | h
        exacts [h1, hoζ.isTransitive _ h1 h]
    have hxβ := hc β hβ2 hβ x hx hxα
      fun γ h3 ↦ let ⟨w, hw, h4⟩ := hγ γ h3; ⟨w, st_mono hG hβ' hζ hζβ hw, h4⟩
    exact ih β hβ hβ2 hζβ (fun β' h h' ↦ hc β' h (ZFSet.mem_insert_of_mem _ h')) hxβ

/-- If all iterands are `σ`-centred, then a set of countable ordinals whose initial segments belong
to one stage belongs to this stage. -/
theorem mem_of_initial (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hc : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), β ∈ α → B.Good β ∧ CentredAt hG hβ)
    (hx : x ⊆ aleph1In M.carrier) (hxα : x ∈ St hG (B.index_lt hα))
    (hγ : ∀ γ ∈ aleph1In M.carrier, ∃ w ∈ St hG hζ, ∀ η ∈ γ, η ∈ w ↔ η ∈ x) : x ∈ St hG hζ :=
  mem_of_initial_of_noBranch hG hα hζ hs
    (fun β hβ h ↦ (hc β hβ h).2.noBranchAt hG hβ (hc β hβ h).1) hx hxα hγ

end TopologyByExample.IndependentSplitting
