/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Level
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Stages which add new reals, and the level along a branch

Let `V_α` be the stages of a finite support iteration which uses at some stages a copy of the poset
of finite partial functions from `ω₁` to `2`. One coordinate of a condition can be strengthened at
such a stage without changing the others.

Let `(s, r)` be a pair of subsets of `ω₁` in `V_α`, where `α < ω₂` is a limit, and suppose that the
levels of the pairs `(s ∩ δ, r ∩ δ)` are smaller than `α` and unbounded in `α`. Fix an injection
`i` of `α` into `ω₁`. Then for all `δ` in a closed unbounded set the level of `(s ∩ δ, r ∩ δ)` is
the supremum of the set of all `ξ < α` with `i(ξ) < δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α β a b p q x y s r d c e h i δ n w w' : ZFSet.{u}}

/-! ### Copies of the poset of finite partial functions -/

/-- The relation `c` in the ground model codes the finite partial functions from `ω₁` to `2` by
countable ordinals. -/
structure IsCohenCode (M : CTM.{u}) (c : ZFSet.{u}) : Prop where
  mem : c ∈ M.carrier
  total : ∀ ξ ∈ aleph1In M.carrier, ∃ q ∈ cohen M.carrier, ZFSet.pair ξ q ∈ c
  surj : ∀ q ∈ cohen M.carrier, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ q ∈ c

/-- The relation used at the stage `β` is always the order of the coded functions. -/
def CohenAt (B : Book M) (c : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∀ K : Set ZFSet.{u}, IsGeneric (B.poset (B.index_lt hβ)) K → ∀ ξ ∈ aleph1In M.carrier,
    ∀ η ∈ aleph1In M.carrier, ∀ p ∈ cohen M.carrier, ∀ q ∈ cohen M.carrier, ZFSet.pair ξ p ∈ c →
      ZFSet.pair η q ∈ c → (ZFSet.pair ξ η ∈ B.rel hβ K ↔ q ⊆ p)

/-- Codes of larger functions are forced to be stronger. -/
theorem CohenAt.nameMem {hβ : β ∈ aleph2In M.carrier} (hc : CohenAt B c hβ)
    (hr : r ∈ fsDomain M.carrier β) (hw : w ∈ aleph1In M.carrier) (hw' : w' ∈ aleph1In M.carrier)
    (hp : p ∈ cohen M.carrier) (hq : q ∈ cohen M.carrier) (h1 : ZFSet.pair w p ∈ c)
    (h2 : ZFSet.pair w' q ∈ c) (h : q ⊆ p) :
    FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) r w w' :=
  (fsNameMem_iff_forall_generic M B.mem B.func (B.index_lt hβ) (name_mem hβ) hr hw hw').mpr
    fun K hK _ ↦ (hc K hK w hw w' hw' p hp q hq h1 h2).mpr h

/-- One coordinate of a condition can be strengthened. -/
theorem exists_change (hα : B.Index α) (ha : a ∈ α) (hp : p ∈ fsDomain M.carrier α)
    (hpw : ZFSet.pair a w ∈ p) (hw' : w' ∈ aleph1In M.carrier)
    (h : FSNameMem (fsDomain M.carrier a) (fsIterLe M.carrier B.f a) (apply B.f a) (restrict p a)
      w' w) : ∃ p' ∈ fsDomain M.carrier α, (B.poset hα).Le p' p ∧ ZFSet.pair a w' ∈ p' ∧
        restrict p' a = restrict p a := by
  have ha2 := B.index_subset hα ha
  have hi := B.index_succ ha2
  have hl := B.index_lt ha2
  have hs : insert a a ⊆ α := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [ha, B.subset_of_mem hα ha hz]
  have has : a ⊆ insert a a := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hpi := restrict_mem_domain hα hi hs hp
  have hr := restrict_mem_domain hα hl (B.subset_of_mem hα ha) hp
  have hrr := restrict_restrict (p := p) has
  have hap : apply (restrict p (insert a a)) a = w := apply_eq hi hpi
    (mem_restrict.mpr ⟨hpw, a, ZFSet.mem_insert _ _, w, rfl⟩)
  have hle := insert_le (B := B) ha2 hr hw' hpi (by
    rw [hrr]; exact (B.poset hl).le_refl _ hr) fun _ _ ↦ by rwa [hap]
  have hu := (le_iff hi).mp hle |>.1
  obtain ⟨h1, h2, -, h4⟩ := fsIter_compat_of_le_restrict (book := B.f) hα hi hs hp hu hle
  refine ⟨_, h1, h4, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), ?_⟩
  rw [← restrict_restrict has, h2]
  exact Book.restrict_insert B ha2 hr hw' hu

/-! ### Initial segments of ordinals -/

/-- A transitive subset of a stage is an element of it or equal to it. -/
theorem mem_or_eq_of_transitive (ha : B.Index a) (hb : b ⊆ a) (ht : ∀ x ∈ b, ∀ y ∈ x, y ∈ b) :
    b ∈ a ∨ b = a := by
  by_cases h : ∃ ζ, ζ ∈ a ∧ ζ ∉ b
  · obtain ⟨ζ, ⟨h1, h2⟩, hmin⟩ := ZFSet.mem_wf.has_min {ζ | ζ ∈ a ∧ ζ ∉ b} h
    have ho := B.index_ordinal ha
    refine .inl ?_
    suffices b = ζ from this ▸ h1
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · rcases (ho.mem (hb hz)).mem_trichotomous (ho.mem h1) with h3 | rfl | h3
      · exact h3
      · exact (h2 hz).elim
      · exact (h2 (ht z hz ζ h3)).elim
    · by_contra hzb
      exact hmin z ⟨B.subset_of_mem ha h1 hz, hzb⟩ hz
  · push Not at h
    exact .inr (ZFSet.ext fun z ↦ ⟨fun hz ↦ hb hz, h z⟩)

/-! ### The level along a branch -/

/-- The ordinal `a` is the supremum of the ordinals `ξ < α` with `i(ξ) < δ`, and is not attained. -/
def IsSup (α i a δ : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ α, ∀ η ∈ δ, ZFSet.pair ξ η ∈ i → ξ ∈ a) ∧
    ∀ ξ ∈ a, ∃ ξ' ∈ α, ∃ η ∈ δ, ZFSet.pair ξ' η ∈ i ∧ ξ ∈ ξ'

theorem inter_sub {O : ZFSet.{u}} (hs : s ⊆ O) : s ∩ δ ⊆ O := fun _ hx ↦
  hs (ZFSet.mem_inter.mp hx).1

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- At almost all places the level of a branch is the supremum of the ordinals which the injection
puts below this place. -/
theorem exists_level_club (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hi : i ∈ M.carrier)
    (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hsmall : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ))
    (hlarge : ∀ ξ ∈ α, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ) → ξ ∈ a) :
    ∃ C ∈ St hG (B.index_lt hα), IsClubIn (St hG (B.index_lt hα)) C ∧ ∀ δ ∈ C, ∃ a ∈ α,
      IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r ∩ δ) ∧ IsSup α i a δ := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have hg := gs_mem hG hα'
  have hi' := hN hi
  have hαN := hN (B.index_mem hα')
  have hO := hN (aleph1In_mem (M := M.carrier))
  have h1 := aleph1_st hG hα'
  have hP := hN (nameSets_mem (M := M))
  have hA := hN (aleph2In_mem (M := M.carrier))
  have hiF := isFunction_of_isFunc hif
  have hio {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ i) := ZFSet.pair_mem_prod.mp (hif.1 h)
  obtain ⟨E₁, hE₁, hT₁⟩ := exists_ground_table hG hα' hsα
  obtain ⟨E₂, hE₂, hT₂⟩ := exists_ground_table hG hα' hrα
  have hE₁' := hN hE₁
  have hE₂' := hN hE₂
  -- the level of the initial segments as a definable relation
  have hlev {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) {a : ZFSet.{u}} (ha : a ∈ α) :
      IsLevel M (gs (G := G) hα') a (s ∩ δ) (r ∩ δ) ↔
        IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r ∩ δ) :=
    isLevel_congr hG hα' (B.index_of_mem hα' ha) (B.subset_of_mem hα' ha) (inter_sub hs)
      (inter_sub hr)
  have hL₁ := definable_lives_inter hN hg hsα
  have hL₂ := definable_lives_inter hN hg hrα
  have hlim := definable_isLim (N := St hG hα')
  have hLev : Definable2 (St hG hα') (fun a δ ↦
      IsLevel M (gs (G := G) hα') a (s ∩ δ) (r ∩ δ)) := by
    unfold IsLevel
    tvdef [hL₁, hL₂, hlim]
  -- a common bound for the closure properties
  have hbdd {x E : ZFSet.{u}} (hT : IsTable ∅ (fsIterLe M.carrier B.f α) (B.res G α)
      (aleph1In M.carrier) x E) {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M.carrier) :
      ∃ β ∈ aleph1In M.carrier, ∀ β', β ⊆ β' → γ ∈ x → ∃ q ∈ gs (G := G) hα', ZFSet.pair q γ ∈ E ∧
        ∀ b ∈ α, ∀ w ∈ aleph1In M.carrier, ZFSet.pair b w ∈ q →
          ∃ η ∈ β', ZFSet.pair b η ∈ i := by
    by_cases h : γ ∈ x
    · obtain ⟨q, hq, h2⟩ := (hT.mem_iff γ hγ).mp h
      obtain ⟨β, hβ, hb⟩ := exists_finite_bound (N := M.carrier)
        ((dom_finite hα' hq.2).image (apply i)) fun x ⟨b, hb, h⟩ ↦
          h ▸ apply_mem_codomain hif (dom_subset hα' hq.2 hb)
      refine ⟨β, hβ, fun β' hs _ ↦ ⟨q, (mem_gs hG hα').mpr hq, h2, fun b hbα w _ hbw ↦ ⟨apply i b,
        hs (hb _ ⟨b, mem_dom.mpr ⟨w, hbw⟩, rfl⟩), pair_apply_mem hiF
          ((dom_eq_of_isFunc hif).symm ▸ hbα)⟩⟩⟩
    · exact ⟨∅, zero_mem_aleph1, fun _ _ h' ↦ (h h').elim⟩
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := St hG hα') (R := fun γ β ↦
    (∀ ξ ∈ α, ZFSet.pair ξ γ ∈ i → ∃ ν ∈ β, ∀ a ∈ α,
      IsLevel M (gs (G := G) hα') a (s ∩ ν) (r ∩ ν) → ξ ∈ a) ∧
    (∀ ξ ∈ α, ZFSet.pair ξ γ ∈ i → ∃ ξ' ∈ α, ∃ η ∈ β, ZFSet.pair ξ' η ∈ i ∧ ξ ∈ ξ') ∧
    (γ ∈ s → ∃ q ∈ gs (G := G) hα', ZFSet.pair q γ ∈ E₁ ∧ ∀ b ∈ α, ∀ w ∈ aleph1In M.carrier,
      ZFSet.pair b w ∈ q → ∃ η ∈ β, ZFSet.pair b η ∈ i) ∧
    (γ ∈ r → ∃ q ∈ gs (G := G) hα', ZFSet.pair q γ ∈ E₂ ∧ ∀ b ∈ α, ∀ w ∈ aleph1In M.carrier,
      ZFSet.pair b w ∈ q → ∃ η ∈ β, ZFSet.pair b η ∈ i)) (by tvdef [hLev]) fun γ hγ ↦ by
    rw [h1] at hγ ⊢
    obtain ⟨β₃, hβ₃, h3⟩ := hbdd (hT₁ ∅) hγ
    obtain ⟨β₄, hβ₄, h4⟩ := hbdd (hT₂ ∅) hγ
    obtain ⟨β₁, hβ₁, h5⟩ : ∃ β ∈ aleph1In M.carrier, ∀ ξ ∈ α, ZFSet.pair ξ γ ∈ i →
        (∃ ν ∈ β, ∀ a ∈ α, IsLevel M (gs (G := G) hα') a (s ∩ ν) (r ∩ ν) → ξ ∈ a) ∧
          ∃ ξ' ∈ α, ∃ η ∈ β, ZFSet.pair ξ' η ∈ i ∧ ξ ∈ ξ' := by
      by_cases h : ∃ ξ ∈ α, ZFSet.pair ξ γ ∈ i
      · obtain ⟨ξ, hξ, hξγ⟩ := h
        obtain ⟨ν, hν, h5⟩ := hlarge ξ hξ
        have h6 := pair_apply_mem hiF ((dom_eq_of_isFunc hif).symm ▸ hl ξ hξ)
        obtain ⟨β, hβ, hb⟩ := exists_finite_bound (N := M.carrier)
          ((Set.finite_singleton (apply i (insert ξ ξ))).insert ν) fun x hx ↦ by
            rcases hx with rfl | rfl
            exacts [hν, (hio h6).2]
        refine ⟨β, hβ, fun ξ' _ h ↦ hii _ _ _ hξγ h ▸ ⟨⟨ν, hb ν (.inl rfl), fun a ha h ↦
          h5 a ha ((hlev hν ha).mp h)⟩, _, hl ξ hξ, _, hb _ (.inr rfl), h6,
            ZFSet.mem_insert _ _⟩⟩
      · exact ⟨∅, zero_mem_aleph1, fun ξ hξ h' ↦ (h ⟨ξ, hξ, h'⟩).elim⟩
    refine ⟨β₁ ∪ (β₃ ∪ β₄), union_mem_aleph1In hβ₁ (union_mem_aleph1In hβ₃ hβ₄), fun ξ hξ h ↦ ?_,
      fun ξ hξ h ↦ ?_, h3 _ fun x hx ↦ ?_, h4 _ fun x hx ↦ ?_⟩
    · obtain ⟨⟨ν, hν, h6⟩, -⟩ := h5 ξ hξ h
      exact ⟨ν, ZFSet.mem_union.mpr (.inl hν), h6⟩
    · obtain ⟨-, ξ', hξ', η, hη, h6⟩ := h5 ξ hξ h
      exact ⟨ξ', hξ', η, ZFSet.mem_union.mpr (.inl hη), h6⟩
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hx)))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hx)))
  refine ⟨C, hC, hCc, fun δ hδ ↦ ?_⟩
  have hδ1 : δ ∈ aleph1In M.carrier := h1 ▸ hCc.1 hδ
  have hδM := trans aleph1In_mem hδ1
  obtain ⟨a, ha, hla⟩ := hsmall δ hδ1
  have ha' := B.index_of_mem hα' ha
  have hla' := (isLevel_iff hG B.index_top ha' (B.index_subset ha') (inter_sub hs)
    (inter_sub hr)).mp hla
  have hcl := (hCm δ hδ).2
  have hup : ∀ ξ ∈ α, ∀ η ∈ δ, ZFSet.pair ξ η ∈ i → ξ ∈ a := fun ξ hξ η hη h ↦ by
    obtain ⟨β, hβ, -, β', hβ', h2, -⟩ := hcl η hη
    obtain ⟨ν, hν, h3⟩ := h2 ξ hξ h
    have hνδ := mem_aleph1In_trans hδ1 hν (mem_aleph1In_trans hδ1 hβ' hβ)
    have hν1 := mem_aleph1_trans hνδ hδ1
    have he {x : ZFSet.{u}} : (x ∩ δ) ∩ ν = x ∩ ν := by
      ext z
      simp only [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_aleph1In_trans hδ1 h.2 hνδ⟩, h.2⟩⟩
    have hνN := ground_subset hG ha' (trans aleph1In_mem hν1)
    obtain ⟨b, hb, hba, hlb⟩ := exists_isLevel hG ha' hla'.1 (inter_sub hs) (inter_sub hr)
      (he ▸ inter_mem hla'.2.1 hνN) (he ▸ inter_mem hla'.2.2.1 hνN)
    have hbs : b ⊆ a := hba.elim (B.subset_of_mem ha' ·) (· ▸ fun _ h ↦ h)
    have hbα : b ∈ α := hba.elim (B.subset_of_mem hα' ha ·) (· ▸ ha)
    exact hbs (h3 b hbα ((hlev hν1 hbα).mpr hlb))
  refine ⟨a, ha, hla, hup, ?_⟩
  -- the supremum
  let μ := ZFSet.sep (fun ξ ↦ ∃ ξ' ∈ α, ∃ η ∈ δ, ZFSet.pair ξ' η ∈ i ∧ ξ ∈ ξ') a
  have hμs : μ ⊆ a := ZFSet.sep_subset
  suffices μ = a from fun ξ hξ ↦ (ZFSet.mem_sep.mp (this.symm ▸ hξ)).2
  have hαo := B.index_ordinal hα'
  refine (mem_or_eq_of_transitive ha' hμs fun x hx y hy ↦ ?_).resolve_left fun hμ ↦ ?_
  · obtain ⟨hxa, ξ', hξ', η, hη, h2, h3⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨B.subset_of_mem ha' hxa hy, ξ', hξ', η, hη, h2,
      (hαo.mem hξ').isTransitive.mem_trans hy h3⟩
  have hμ' := B.index_of_mem ha' hμ
  have hmem {ξ η : ZFSet.{u}} (hξ : ξ ∈ α) (hη : η ∈ δ) (h : ZFSet.pair ξ η ∈ i) : ξ ∈ μ := by
    obtain ⟨β, hβ, -, β', hβ', -, h2, -⟩ := hcl η hη
    obtain ⟨ξ', hξ', η', hη', h3, h4⟩ := h2 ξ hξ h
    exact ZFSet.mem_sep.mpr ⟨hup ξ hξ η hη h, ξ', hξ', η', mem_aleph1In_trans hδ1 hη'
      (mem_aleph1In_trans hδ1 hβ' hβ), h3, h4⟩
  have hμl : IsLim μ := fun ξ hξ ↦ by
    obtain ⟨hξa, ξ', hξ', η, hη, h2, h3⟩ := ZFSet.mem_sep.mp hξ
    have h4 := hmem hξ' hη h2
    rcases (hαo.mem (hl ξ (B.subset_of_mem hα' ha hξa))).mem_trichotomous (hαo.mem hξ') with
      h5 | h5 | h5
    · exact ZFSet.mem_sep.mpr ⟨B.subset_of_mem ha' (hμs h4) h5, ξ', hξ', η, hη, h2, h5⟩
    · exact h5 ▸ h4
    · rcases ZFSet.mem_insert_iff.mp h5 with rfl | h5
      · exact (ZFSet.mem_irrefl _ h3).elim
      · exact (ZFSet.mem_asymm h3 h5).elim
  have hstage {x E : ZFSet.{u}} (hE : E ∈ M.carrier) (hx : x ⊆ aleph1In M.carrier)
      (hT : IsTable ∅ (fsIterLe M.carrier B.f α) (B.res G α) (aleph1In M.carrier) x E)
      (h : ∀ γ ∈ δ, γ ∈ x → ∃ q ∈ gs (G := G) hα', ZFSet.pair q γ ∈ E ∧ ∀ b ∈ α,
        ∀ w ∈ aleph1In M.carrier, ZFSet.pair b w ∈ q → ∃ η ∈ δ, ZFSet.pair b η ∈ i) :
      x ∩ δ ∈ St hG hμ' := by
    have hNμ := ground_subset hG hμ'
    have h2 := gs_mem hG hμ'
    have h3 := hNμ hδM
    have h4 := hNμ hE
    have he : x ∩ δ = ZFSet.sep (fun γ ↦ ∃ q ∈ gs (G := G) hμ', ZFSet.pair q γ ∈ E) δ := by
      ext γ
      rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
      refine and_congr_right fun hγ ↦ ⟨fun hγx ↦ ?_, fun ⟨q, hq, h5⟩ ↦ ?_⟩
      · obtain ⟨q, hq, h5, h6⟩ := h γ hγ hγx
        obtain ⟨hqG, hqd⟩ := (mem_gs hG hα').mp hq
        refine ⟨q, (mem_gs hG hμ').mpr ⟨hqG, mem_domain_of_dom hα' hμ' (fun _ h ↦
          B.subset_of_mem hα' ha (hμs h)) hqd fun b w hbw ↦ ?_⟩, h5⟩
        obtain ⟨h7, h8⟩ := ZFSet.pair_mem_prod.mp
          (((mem_fsDomain (B.index_mem hα')).mp hqd).2.1 hbw)
        obtain ⟨η, hη, h9⟩ := h6 b h7 w h8 hbw
        exact hmem h7 hη h9
      · obtain ⟨hqG, hqd⟩ := (mem_gs hG hμ').mp hq
        exact (hT.mem_iff γ (mem_aleph1_trans hγ hδ1)).mpr ⟨q, ⟨hqG, domain_mono hα' hμ'
          (fun _ h ↦ B.subset_of_mem hα' ha (hμs h)) hqd⟩, h5⟩
    rw [he]
    exact sep_mem_of_definable (by tvdef) h3
  have hdown {η β β' : ZFSet.{u}} (hβ : β ∈ δ) (hβ' : β' ∈ β) (hη : η ∈ β') : η ∈ δ :=
    mem_aleph1In_trans hδ1 hη (mem_aleph1In_trans hδ1 hβ' hβ)
  refine hla'.2.2.2 μ hμ hμl ⟨hstage hE₁ hs (hT₁ ∅) fun γ hγ hγs ↦ ?_,
    hstage hE₂ hr (hT₂ ∅) fun γ hγ hγr ↦ ?_⟩
  · obtain ⟨β, hβ, -, β', hβ', -, -, h2, -⟩ := hcl γ hγ
    obtain ⟨q, hq, h3, h4⟩ := h2 hγs
    exact ⟨q, hq, h3, fun b hb w hw h ↦ let ⟨η, h5, h6⟩ := h4 b hb w hw h
      ⟨η, hdown hβ hβ' h5, h6⟩⟩
  · obtain ⟨β, hβ, -, β', hβ', -, -, -, h2⟩ := hcl γ hγ
    obtain ⟨q, hq, h3, h4⟩ := h2 hγr
    exact ⟨q, hq, h3, fun b hb w hw h ↦ let ⟨η, h5, h6⟩ := h4 b hb w hw h
      ⟨η, hdown hβ hβ' h5, h6⟩⟩

end TopologyByExample.IndependentSplitting
