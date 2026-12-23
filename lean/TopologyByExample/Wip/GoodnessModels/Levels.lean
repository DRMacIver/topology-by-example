/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Levels along a branch, and coins

Let `(s, r)` be a pair of subsets of `ω₁` in a stage of a finite-support iteration of `σ`-centred
posets, and let `μ` be the first limit stage which contains both. The initial segments at `δ` have a
level, which is at most `μ`. For all `δ` in a club of the ground model either the level is `μ`, or
the level is the supremum of the ordinals below `μ` to which an injection of the ground model gives
numbers below `δ`. The same case occurs for all `δ` in the club.

The iterand at `μ` adds a generic function on `ω₁`. Its value at the place `(δ, ω)` is called the
coin for `δ`. In each unbounded set of countable ordinals of stage `μ` there is some `δ` for which
the coin differs from the value of `s` at `δ`.

* `exists_first_stage`: the stage `μ`;
* `exists_ground_club`: the club of the ground model;
* `exists_coin`: a place with the right coin.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α μ i s r c d S : ZFSet.{u}}

/-- The first limit stage which contains two subsets of `ω₁`. Either the levels of the initial
segments are smaller, and then they are unbounded, or the level is this stage from some place on. -/
theorem exists_first_stage (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α → B.Good a ∧ CentredAt hG ha)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα)) :
    ∃ (μ : ZFSet.{u}) (hμ : μ ∈ aleph2In M.carrier), (μ ∈ α ∨ μ = α) ∧ IsLim μ ∧
      s ∈ St hG (B.index_lt hμ) ∧ r ∈ St hG (B.index_lt hμ) ∧
      (((∀ δ ∈ aleph1In M.carrier, ∃ a ∈ μ, IsLevel M (gs (G := G) B.index_top) a
          (s ∩ δ) (r ∩ δ)) ∧
        ∀ ξ ∈ μ, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ μ, IsLevel M (gs (G := G) B.index_top) a
          (s ∩ δ) (r ∩ δ) → ξ ∈ a) ∨
      ∃ γ₀ ∈ aleph1In M.carrier, ∀ δ ∈ aleph1In M.carrier, γ₀ ∈ δ →
        IsLevel M (gs (G := G) B.index_top) μ (s ∩ δ) (r ∩ δ)) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hα' := B.index_lt hα
  by_cases hA : ∃ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a ∧ s ∈ St hG (B.index_of_mem hα' ha) ∧
      r ∈ St hG (B.index_of_mem hα' ha)
  · obtain ⟨a, ha, hal, hsa, hra⟩ := hA
    obtain ⟨μ, hμ, h1, h2⟩ := ih a ha (B.index_subset hα' ha) hal
      (fun b hb hba ↦ hC b hb (B.subset_of_mem hα' ha hba)) hsa hra
    exact ⟨μ, hμ, .inl (h1.elim (B.subset_of_mem hα' ha ·) (· ▸ ha)), h2⟩
  refine ⟨α, hα, .inr rfl, hl, hsα, hrα, ?_⟩
  by_cases hB : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ)
  · refine .inl ⟨hB, fun ξ hξ ↦ ?_⟩
    by_contra! hno
    have hξ' := B.index_of_mem hα' hξ
    have ho := B.index_ordinal hα'
    have hoξ := B.index_ordinal hξ'
    -- the supremum of the limits up to `ξ`
    let μ := ZFSet.sep (fun η ↦ ∃ a ∈ insert ξ ξ, IsLim a ∧ η ∈ a) ξ
    have hsub {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) : a ⊆ ξ :=
      (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h) (hoξ.isTransitive _ ·)
    have haμ {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) (hal : IsLim a) : a ⊆ μ := fun z hz ↦
      ZFSet.mem_sep.mpr ⟨hsub ha hz, a, ha, hal, hz⟩
    have hμ : μ ∈ α := (mem_or_eq_of_transitive hξ' ZFSet.sep_subset fun x hx y hy ↦ by
      obtain ⟨hxξ, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx
      have ha' : B.Index a := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hξ')
        (B.index_of_mem hξ' ·)
      exact haμ ha hal ((B.index_ordinal ha').isTransitive _ hxa hy)).elim
        (B.subset_of_mem hα' hξ ·)
          fun h ↦ (show μ = ξ from h) ▸ hξ
    have hμl : IsLim μ := fun x hx ↦
      let ⟨_, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx; haμ ha hal (hal x hxa)
    have hμ' := B.index_of_mem hα' hμ
    have hμs := B.subset_of_mem hα' hμ
    have key {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) :
        s ∩ δ ∈ St hG hμ' ∧ r ∩ δ ∈ St hG hμ' := by
      obtain ⟨a, ha, hla, hξa⟩ := hno δ hδ
      have ha' := B.index_of_mem hα' ha
      have h2 := (isLevel_iff hG B.index_top ha' (B.index_subset ha') (inter_sub hs)
        (inter_sub hr)).mp hla
      have haξ : a ∈ insert ξ ξ := by
        rcases (ho.mem ha).mem_trichotomous (ho.mem hξ) with h | h | h
        · exact ZFSet.mem_insert_of_mem _ h
        · exact h ▸ ZFSet.mem_insert _ _
        · exact (hξa h).elim
      have h3 := st_mono hG hμ' ha' (haμ haξ h2.1)
      exact ⟨h3 h2.2.1, h3 h2.2.2.1⟩
    have hinit {x : ZFSet.{u}} (hx : x ⊆ aleph1In M.carrier) (hxα : x ∈ St hG hα')
        (h : ∀ δ ∈ aleph1In M.carrier, x ∩ δ ∈ St hG hμ') : x ∈ St hG hμ' :=
      mem_of_initial hG hα hμ' hμs hC hx hxα
        fun δ hδ ↦ ⟨_, h δ hδ, fun η hη ↦ ZFSet.mem_inter.trans (and_iff_left hη)⟩
    exact hA ⟨μ, hμ, hμl, hinit hs hsα fun δ hδ ↦ (key hδ).1, hinit hr hrα fun δ hδ ↦ (key hδ).2⟩
  · push Not at hB
    obtain ⟨γ₀, hγ₀, hno⟩ := hB
    refine .inr ⟨γ₀, hγ₀, fun δ hδ hγδ ↦ ?_⟩
    have hδN := ground_subset hG hα' (trans aleph1In_mem hδ)
    refine (isLevel_iff hG B.index_top hα' (B.index_subset hα') (inter_sub hs)
      (inter_sub hr)).mpr ⟨hl, inter_mem hsα hδN, inter_mem hrα hδN, fun b hb hbl h2 ↦ ?_⟩
    have hb' := B.index_of_mem hα' hb
    obtain ⟨a, ha, hla⟩ := exists_isLevel_inter hG hb' hbl (inter_sub hs) (inter_sub hr)
      h2.1 h2.2 hγ₀
    have he {x : ZFSet.{u}} : (x ∩ δ) ∩ γ₀ = x ∩ γ₀ := by
      ext z
      simp only [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_trans_aleph1 hδ h.2 hγδ⟩, h.2⟩⟩
    rw [he, he] at hla
    exact hno a ((ZFSet.mem_insert_iff.mp ha).elim (· ▸ hb) (B.subset_of_mem hα' hb ·)) hla

/-- **The levels at the places of a club of the ground model.** -/
theorem exists_ground_club (hG : IsGeneric (B.poset B.index_top) G)
    (hμ : μ ∈ aleph2In M.carrier) (hccc : HasCCC M.carrier (B.poset (B.index_lt hμ)))
    (hl : IsLim μ) (hi : i ∈ M.carrier) (hif : ZFSet.IsFunc μ (aleph1In M.carrier) i)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsμ : s ∈ St hG (B.index_lt hμ))
    (hrμ : r ∈ St hG (B.index_lt hμ))
    (hlev : ((∀ δ ∈ aleph1In M.carrier, ∃ a ∈ μ, IsLevel M (gs (G := G) B.index_top) a
          (s ∩ δ) (r ∩ δ)) ∧
        ∀ ξ ∈ μ, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ μ, IsLevel M (gs (G := G) B.index_top) a
          (s ∩ δ) (r ∩ δ) → ξ ∈ a) ∨
      ∃ γ₀ ∈ aleph1In M.carrier, ∀ δ ∈ aleph1In M.carrier, γ₀ ∈ δ →
        IsLevel M (gs (G := G) B.index_top) μ (s ∩ δ) (r ∩ δ)) :
    ∃ C ∈ M.carrier, IsClubIn M.carrier C ∧
      ((∀ δ ∈ C, ∃ a ∈ μ, IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r ∩ δ) ∧
          IsSup μ i a δ) ∨
        ∀ δ ∈ C, IsLevel M (gs (G := G) B.index_top) μ (s ∩ δ) (r ∩ δ)) := by
  rcases hlev with ⟨h1, h2⟩ | ⟨γ₀, hγ₀, h⟩
  · obtain ⟨C, hC, hCc, hCl⟩ := exists_level_club hG hμ hl hi hif hii hs hr hsμ hrμ h1 h2
    obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M _ hccc
      (res_gen hG (B.index_lt hμ)) hC hCc
    exact ⟨C₀, hC₀, hC₀c, .inl fun δ hδ ↦ hCl δ (hC₀C hδ)⟩
  · refine ⟨_, (isClubIn_above hγ₀).1, (isClubIn_above hγ₀).2, .inr fun δ hδ ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hδ
    exact h δ h1 h2

/-- The blocks in which the places with the numbers `∅` and `ω` are exchanged. -/
theorem exists_exchange {N : Set ZFSet.{u}} [TransitiveModel N] (hd : IsBlocks N d) :
    ∃ d', IsBlocks N d' ∧ ∀ δ ∈ aleph1In N, ∀ ξ,
      ZFSet.pair (ZFSet.pair δ ∅) ξ ∈ d' ↔ ZFSet.pair (ZFSet.pair δ ZFSet.omega) ξ ∈ d := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  have hdN := hd.mem
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hw0 : ZFSet.omega.{u} ≠ ∅ := fun h ↦ ZFSet.notMem_empty ∅ (h ▸ ZFSet.omega_zero)
  have h0w : (∅ : ZFSet.{u}) ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) :=
    ZFSet.mem_insert_of_mem _ ZFSet.omega_zero
  let ex (n m : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ m = ZFSet.omega) ∨ (n = ZFSet.omega ∧ m = ∅) ∨ (n ≠ ∅ ∧ n ≠ ZFSet.omega ∧ m = n)
  let d' := ZFSet.sep (fun x ↦ ∃ δ ∈ aleph1In N, ∃ n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}),
    ∃ ξ ∈ aleph1In N, x = ZFSet.pair (ZFSet.pair δ n) ξ ∧
      ∃ m ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}), ((n = ∅ ∧ m = ZFSet.omega) ∨
        (n = ZFSet.omega ∧ m = ∅) ∨ (n ≠ ∅ ∧ n ≠ ZFSet.omega ∧ m = n)) ∧
        ZFSet.pair (ZFSet.pair δ m) ξ ∈ d)
    (ZFSet.prod (ZFSet.prod (aleph1In N) (insert ZFSet.omega ZFSet.omega)) (aleph1In N))
  have hd' : d' ∈ N := sep_mem_of_definable (by tvdef) (prod_mem (prod_mem hO hw1) hO)
  have hm {δ n ξ : ZFSet.{u}} : ZFSet.pair (ZFSet.pair δ n) ξ ∈ d' ↔ δ ∈ aleph1In N ∧
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) ∧ ∃ m, ex n m ∧
        ZFSet.pair (ZFSet.pair δ m) ξ ∈ d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, δ', hδ, n', hn, ξ', -, h1, m, -, h2, h3⟩
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      exact ⟨hδ, hn, m, h2, h3⟩
    · rintro ⟨hδ, hn, m, h2, h3⟩
      obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (hd.func.1 h3)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩, h5⟩, δ, hδ, n, hn, ξ, h5,
        rfl, m, (ZFSet.pair_mem_prod.mp h4).2, h2, h3⟩
  have hexists (n : ZFSet.{u}) (hn : n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u})) :
      ∃ m ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}), ex n m := by
    by_cases h1 : n = ∅
    · exact ⟨_, ZFSet.mem_insert _ _, .inl ⟨h1, rfl⟩⟩
    by_cases h2 : n = ZFSet.omega
    · exact ⟨∅, h0w, .inr (.inl ⟨h2, rfl⟩)⟩
    · exact ⟨n, hn, .inr (.inr ⟨h1, h2, rfl⟩)⟩
  have hfun {n m m' : ZFSet.{u}} (h1 : ex n m) (h2 : ex n m') : m = m' := by
    rcases h1 with ⟨a1, a2⟩ | ⟨a1, a2⟩ | ⟨a1, a2, a3⟩ <;>
      rcases h2 with ⟨b1, b2⟩ | ⟨b1, b2⟩ | ⟨b1, b2, b3⟩ <;> grind
  have hinj {n n' m : ZFSet.{u}} (h1 : ex n m) (h2 : ex n' m) : n = n' := by
    rcases h1 with ⟨a1, a2⟩ | ⟨a1, a2⟩ | ⟨a1, a2, a3⟩ <;>
      rcases h2 with ⟨b1, b2⟩ | ⟨b1, b2⟩ | ⟨b1, b2, b3⟩ <;> grind
  refine ⟨d', ⟨hd', ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun a ξ b h1 h2 ↦ ?_⟩, fun δ hδ ξ ↦ ?_⟩
  · obtain ⟨δ, hδ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨m, hmw, h1⟩ := hexists n hn
    refine ⟨place d δ m, hm.mpr ⟨hδ, hn, m, h1, (hd.pair_iff hδ hmw).mpr rfl⟩, fun ξ h2 ↦ ?_⟩
    obtain ⟨-, -, m', h3, h4⟩ := hm.mp h2
    obtain rfl := hfun h1 h3
    exact (hd.pair_iff hδ hmw).mp h4
  · obtain ⟨δ, -, n, -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
    obtain ⟨δ', -, n', -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
    obtain ⟨-, -, m, h3, h4⟩ := hm.mp h1
    obtain ⟨-, -, m', h5, h6⟩ := hm.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hd.inj _ _ _ h4 h6)
    rw [hinj h3 h5]
  · refine hm.trans ⟨fun ⟨_, _, m, h1, h2⟩ ↦ ?_, fun h ↦ ⟨hδ, h0w, _, .inl ⟨rfl, rfl⟩, h⟩⟩
    exact hfun h1 (.inl ⟨rfl, rfl⟩) ▸ h2

/-- **A place with the right coin.** The coin for `δ` is the value of the generic function of the
stage `μ` at the place `(δ, ω)`. Each unbounded set of countable ordinals of this stage contains
some `δ` for which the coin is `1` if and only if `δ` is not in `s`. -/
theorem exists_coin (hG : IsGeneric (B.poset B.index_top) G) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hμ : μ ∈ aleph2In M.carrier) (hg : B.Good μ) (hC : CohenAt B c hμ)
    (hsμ : s ∈ St hG (B.index_lt hμ)) (hSμ : S ∈ St hG (B.index_lt hμ))
    (hSs : S ⊆ aleph1In M.carrier) (hSu : ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ S, γ ∈ δ) :
    ∃ δ ∈ S, BitAt M d c (gs (G := G) B.index_top) μ δ ZFSet.omega ↔ δ ∉ s := by
  obtain ⟨d', hd', hdd⟩ := exists_exchange hd
  obtain ⟨H, hX, -, hbit⟩ := isGenExt_cohen hG hc hμ hg hC
  have hN := ground_subset hG (B.index_lt hμ)
  have h1 := aleph1_st hG (B.index_lt hμ)
  have hd'N := hN hd'.mem
  have h0N := empty_mem (St hG (B.index_lt hμ))
  have h1N := one_mem (St hG (B.index_lt hμ))
  have h0w : (∅ : ZFSet.{u}) ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) :=
    ZFSet.mem_insert_of_mem _ ZFSet.omega_zero
  obtain ⟨p, hp, δ, hδ, ξ, hξ, h2⟩ := hX.meets_dense (Φ := fun p ↦ ∃ δ ∈ S, ∃ ξ ∈ aleph1In
      (St hG (B.index_lt hμ)), ZFSet.pair (ZFSet.pair δ ∅) ξ ∈ d' ∧
        ((ZFSet.pair ξ ∅ ∈ p ∧ δ ∈ s) ∨ (ZFSet.pair ξ {∅} ∈ p ∧ δ ∉ s)))
    (by
      have hO := aleph1In_mem (M := St hG (B.index_lt hμ))
      tvdef) fun p hp ↦ by
      have hfin : {δ | δ ∈ aleph1In M.carrier ∧ ∃ i, ZFSet.pair (place d' δ ∅) i ∈ p}.Finite :=
        Set.Finite.of_finite_image ((finite_dom_cohen hp).subset (by
          rintro _ ⟨δ, hδ, rfl⟩
          exact hδ.2)) fun a ha b hb hab ↦ (hd'.place_inj ha.1 hb.1 h0w h0w hab).1
      obtain ⟨γ, hγ, hb⟩ := exists_finite_bound (N := M.carrier) hfin fun x hx ↦ hx.1
      obtain ⟨δ, hδ, hγδ⟩ := hSu γ hγ
      have hδO := hSs hδ
      have hnew : ∀ ξ ∈ ({place d' δ ∅} : Set ZFSet.{u}), ∀ j, ZFSet.pair ξ j ∉ p := by
        rintro _ rfl j h
        exact ZFSet.mem_asymm hγδ (hb δ ⟨hδO, j, h⟩)
      have hpl := hd'.place_mem hδO h0w
      have hpd := (hd'.pair_iff hδO h0w).mpr rfl
      by_cases hs : δ ∈ s
      · obtain ⟨q, hq, hpq, h⟩ := exists_cohen_extend hp (mem_two.mpr (.inl rfl))
          (Set.finite_singleton _) (by rintro _ rfl; exact h1.symm ▸ hpl) hnew
        exact ⟨q, hq, pair_mem_cohenLe.mpr ⟨hq, hp, hpq⟩, δ, hδ, _, h1.symm ▸ hpl, hpd,
          .inl ⟨h _ rfl, hs⟩⟩
      · obtain ⟨q, hq, hpq, h⟩ := exists_cohen_extend hp (mem_two.mpr (.inr rfl))
          (Set.finite_singleton _) (by rintro _ rfl; exact h1.symm ▸ hpl) hnew
        exact ⟨q, hq, pair_mem_cohenLe.mpr ⟨hq, hp, hpq⟩, δ, hδ, _, h1.symm ▸ hpl, hpd,
          .inr ⟨h _ rfl, hs⟩⟩
  obtain ⟨h2, h3⟩ := h2
  have hδO := hSs hδ
  obtain rfl := (hd'.pair_iff hδO h0w).mp h2
  have h4 : BitAt M d c (gs (G := G) B.index_top) μ δ ZFSet.omega ↔
      BitAt M d' c (gs (G := G) B.index_top) μ δ ∅ := by
    unfold BitAt
    simp only [hdd δ hδO]
  refine ⟨δ, hδ, ?_⟩
  rw [h4, ← hbit d' hd' δ hδO ∅ ZFSet.omega_zero]
  rcases h3 with ⟨h3, hs⟩ | ⟨h3, hs⟩
  · exact iff_of_false (fun h ↦ zero_ne_one (Bit.unique hX ⟨p, hp, h3⟩ h)) (not_not.mpr hs)
  · exact iff_of_true ⟨p, hp, h3⟩ hs

end TopologyByExample.GoodnessModels
