/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferFrame
public import TopologyByExample.Forcing.Poset.OnePoint
import TopologyByExample.Forcing.Names.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The inner layered order

The layered order over the poset with one condition is contained in the layered order over an
arbitrary poset `Q`. The two orders agree on the smaller one, and every condition of the larger
order has a reduction in the smaller one. The reductions are found by comparing the filters of true
conditions of the two orders for the same generic filter of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {n n' k k' k₀ k₀' i i' x : ZFSet.{u}} {St : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem rank_lt_pair (x y : ZFSet.{u}) :
    x.rank < (ZFSet.pair x y).rank ∧ y.rank < (ZFSet.pair x y).rank := by
  have h : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
    rw [ZFSet.pair]
    exact ZFSet.mem_pair.mpr (.inr rfl)
  have h := ZFSet.rank_lt_of_mem h
  exact ⟨(ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (.inl rfl))).trans h,
    (ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (.inr rfl))).trans h⟩

private theorem rank_lt_top (c j s τ : ZFSet.{u}) :
    c.rank < (top c j s τ).rank ∧ τ.rank < (top c j s τ).rank :=
  ⟨(rank_lt_pair _ _).1, ((rank_lt_pair _ _).2.trans (rank_lt_pair _ _).2).trans
    (rank_lt_pair _ _).2⟩

/-- More candidates give more true conditions. -/
theorem TrueSet.mono (hk : TrueSet n k₀ St i k) (hk' : TrueSet n' k₀' St i' k')
    (hn : ∀ x ∈ k, x ∈ n → x ∈ n') (h₀ : k₀ ⊆ k₀') (hi : i ⊆ i') : k ⊆ k' := by
  suffices ∀ o : Ordinal, ∀ x : ZFSet.{u}, x.rank = o → x ∈ k → x ∈ k' from
    fun x hx ↦ this _ x rfl hx
  intro o
  induction o using WellFoundedLT.induction with
  | ind o ih =>
  rintro x rfl hx
  rcases (hk x).mp hx with hx₀ | ⟨hxn, j, hj, c, hc, s, hs, τ, rfl, hSt, ho⟩
  · exact (hk' x).mpr (.inl (h₀ hx₀))
  obtain ⟨h1, h2⟩ := rank_lt_top c j s τ
  refine (hk' _).mpr (.inr ⟨hn _ hx hxn, j, hi hj, c, ih _ h1 c rfl hc, s, hs, τ, rfl, hSt,
    fun v hv a ha hsv hva ↦ ?_⟩)
  obtain ⟨m, hm, hma, t, ht, hp⟩ := ho v hv a ha hsv hva
  exact ⟨m, hm, hma, t, ih _ ((rank_lt_of_pair_mem_right hp).trans h2) t rfl ht, hp⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The order `P₁` is contained in `P`, the orders agree on `P₁`, and every condition of `P` has a
reduction in `P₁`. -/
structure SubOrder (P₁ P : ForcingPoset M) : Prop where
  sub : P₁.P ⊆ P.P
  le_iff : ∀ x ∈ P₁.P, ∀ y ∈ P₁.P, P.Le x y ↔ P₁.Le x y
  reduce : ∀ x ∈ P.P, ∃ r ∈ P₁.P, ∀ r' ∈ P₁.P, P₁.Le r' r → P.Compat r' x

namespace SubOrder

variable {P₁ P : ForcingPoset M} {τ τ' c s s' : ZFSet.{u}} (h : SubOrder P₁ P)
include h

theorem totalName (hτ : TotalName P₁ τ) : TotalName P τ := by
  refine ⟨fun z hz ↦ ?_, fun v hv c hc ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hτ.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, h.sub hb⟩
  obtain ⟨r, hr, hrc⟩ := h.reduce c hc
  obtain ⟨d, hd, hdr, t, ht, hdt, m, hm, hp⟩ := hτ.2 v hv r hr
  obtain ⟨e, he, hed, hec⟩ := hrc d hd hdr
  exact ⟨e, he, hec, t, h.sub ht, hed.trans ((h.le_iff d hd t ht).mpr hdt), m, hm, hp⟩

theorem follows_iff (hτ : TotalName P₁ τ) (hc : c ∈ P₁.P) :
    Follows P c s s' τ ↔ Follows P₁ c s s' τ := by
  refine and_congr_right fun _ ↦ forall₂_congr fun v _ ↦ forall₂_congr fun a _ ↦
    imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun t ↦ ?_
  constructor
  · rintro ⟨-, hle, hp⟩
    have ht := (ZFSet.pair_mem_prod.mp (hτ.1 hp)).2
    exact ⟨ht, (h.le_iff c hc t ht).mp hle, hp⟩
  · rintro ⟨ht, hle, hp⟩
    exact ⟨h.sub ht, (h.le_iff c hc t ht).mpr hle, hp⟩

theorem refines_iff (hτ : TotalName P₁ τ) (hτ' : TotalName P₁ τ') :
    Refines P τ τ' ↔ Refines P₁ τ τ' := by
  constructor
  · intro H v hv m hm t ht hp
    obtain ⟨m', hm', hmm, t', -, hle, hp'⟩ := H v hv m hm t (h.sub ht) hp
    have ht' := (ZFSet.pair_mem_prod.mp (hτ'.1 hp')).2
    exact ⟨m', hm', hmm, t', ht', (h.le_iff t ht t' ht').mp hle, hp'⟩
  · intro H v hv m hm t _ hp
    have ht := (ZFSet.pair_mem_prod.mp (hτ.1 hp)).2
    obtain ⟨m', hm', hmm, t', ht', hle, hp'⟩ := H v hv m hm t ht hp
    exact ⟨m', hm', hmm, t', h.sub ht', (h.le_iff t ht t' ht').mpr hle, hp'⟩

end SubOrder

variable {Q : ForcingPoset M} {δ : ZFSet.{u}} {L L₁ : ZFSet.{u} → ForcingPoset M}

/-- True conditions of the larger order that belong to the smaller one are true for the smaller
order. -/
theorem TrueSet.inner {Q₁ : ForcingPoset M} {N : Set ZFSet.{u}} (hL₁ : Layers Q₁ δ L₁)
    (hk : TrueSet n k₀ St i k) (hk' : TrueSet n' k₀' St i k') (hN : ∀ x ∈ n, x ∈ N)
    (hn : ∀ x, x ∈ n' ↔ x ∈ (L₁ δ).P ∧ x ∈ N) (h₀ : ∀ x ∈ k₀, x ∈ (L₁ δ).P → x ∈ k₀')
    (hmono : ∀ j ∈ δ, (L₁ j).P ⊆ (L₁ δ).P) (x : ZFSet.{u}) (hx : x ∈ k) (hxP : x ∈ (L₁ δ).P) :
    x ∈ k' := by
  have hδ := ZFSet.mem_insert δ δ
  suffices ∀ o : Ordinal, ∀ x : ZFSet.{u}, x.rank = o → x ∈ k → x ∈ (L₁ δ).P → x ∈ k' from
    this _ x rfl hx hxP
  intro o
  induction o using WellFoundedLT.induction with
  | ind o ih =>
  rintro x rfl hx hxP
  rcases (hk x).mp hx with hx₀ | ⟨hxn, j, hj, c, hc, s, hs, τ, rfl, hSt, ho⟩
  · exact (hk' x).mpr (.inl (h₀ x hx₀ hxP))
  obtain ⟨h1, h2⟩ := rank_lt_top c j s τ
  obtain ⟨hjδ, hcP, -, -, hτ⟩ := hL₁.of_top_mem hδ hxP
  refine (hk' _).mpr (.inr ⟨(hn _).mpr ⟨hxP, hN _ hxn⟩, j, hj, c,
    ih _ h1 c rfl hc (hmono j hjδ hcP), s, hs, τ, rfl, hSt, fun v hv a ha hsv hva ↦ ?_⟩)
  obtain ⟨m, hm, hma, t, ht, hp⟩ := ho v hv a ha hsv hva
  exact ⟨m, hm, hma, t, ih _ ((rank_lt_of_pair_mem_right hp).trans h2) t rfl ht
    (hmono j hjδ (ZFSet.pair_mem_prod.mp (hτ.1 hp)).2), hp⟩

/-- The inclusion of the orders of a stage, given the earlier stages. -/
private theorem sub_of_earlier (hL : Layers Q δ L)
    (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁) (hi : i ∈ insert δ δ)
    (h : ∀ j ∈ i, SubOrder (L₁ j) (L j)) : (L₁ i).P ⊆ (L i).P := by
  intro x hx
  rcases (hL₁.mem_iff i hi x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩
  · rw [ZFSet.mem_singleton.mp hq]
    exact hL.base_mem hi Q.one_mem_P
  exact hL.top_mem hi hj ((h j hj).sub hc) hs hτ ((h j hj).totalName hn)

/-- The orders of a stage agree, given the earlier stages. -/
private theorem le_of_earlier (ho : ZFSet.IsOrdinal δ) (hL : Layers Q δ L)
    (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁) (hi : i ∈ insert δ δ)
    (h : ∀ j ∈ i, SubOrder (L₁ j) (L j)) (x : ZFSet.{u}) (hx : x ∈ (L₁ i).P) (y : ZFSet.{u})
    (hy : y ∈ (L₁ i).P) : (L i).Le x y ↔ (L₁ i).Le x y := by
  have hdown {j} (hj : j ∈ i) (hyj : y ∈ (L j).P) : y ∈ (L₁ j).P := by
    have hj' := stage_mem ho hi hj
    rcases (hL₁.mem_iff i hi y).mp hy with ⟨q, hq, rfl⟩ | ⟨l, hl, c, hc, s, hs, τ, hτ, hn, rfl⟩
    · exact hL₁.base_mem hj' hq
    exact hL₁.top_mem hj' (hL.of_top_mem hj' hyj).1 hc hs hτ hn
  rcases (hL₁.mem_iff i hi x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩
  · obtain rfl := ZFSet.mem_singleton.mp hq
    rw [hL.base_le_iff hi, hL₁.base_le_iff hi]
    constructor
    · rintro ⟨q', -, rfl, -⟩
      have := hL₁.of_base_mem hi hy
      obtain rfl := ZFSet.mem_singleton.mp this
      exact ⟨_, this, rfl, (ForcingPoset.onePoint _ Q.one_mem).le_refl _ this⟩
    · rintro ⟨q', hq', rfl, -⟩
      obtain rfl := ZFSet.mem_singleton.mp hq'
      exact ⟨_, Q.one_mem_P, rfl, Q.le_refl _ Q.one_mem_P⟩
  have hs' := h j hj
  rw [hL.top_le_iff hi, hL₁.top_le_iff hi]
  constructor
  · rintro ⟨-, -, -, -, -, hle | ⟨c', -, s', hsF, τ', hτ', -, rfl, h1, h2, h3⟩⟩
    · exact ⟨hj, hc, hs, hτ, hn, .inl ((hs'.le_iff c hc y (hdown hj hle.mem_right)).mp hle)⟩
    obtain ⟨-, hc', -, -, hn'⟩ := hL₁.of_top_mem hi hy
    exact ⟨hj, hc, hs, hτ, hn, .inr ⟨c', hc', s', hsF, τ', hτ', hn', rfl,
      (hs'.le_iff c hc c' hc').mp h1, (hs'.follows_iff hn' hc).mp h2,
      (hs'.refines_iff hn hn').mp h3⟩⟩
  · rintro ⟨-, -, -, -, -, hle | ⟨c', hc', s', hsF, τ', hτ', hn', rfl, h1, h2, h3⟩⟩
    · exact ⟨hj, hs'.sub hc, hs, hτ, hs'.totalName hn,
        .inl ((hs'.le_iff c hc y hle.mem_right).mpr hle)⟩
    exact ⟨hj, hs'.sub hc, hs, hτ, hs'.totalName hn, .inr ⟨c', hs'.sub hc', s', hsF, τ', hτ',
      hs'.totalName hn', rfl, (hs'.le_iff c hc c' hc').mpr h1, (hs'.follows_iff hn' hc).mpr h2,
      (hs'.refines_iff hn hn').mpr h3⟩⟩

/-- The only filter on the first stage of the inner order. -/
theorem genericIn_point {N : Set ZFSet.{u}} (ho : ZFSet.IsOrdinal δ)
    (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁) (h1 : base Q.one ∈ N) :
    GenericIn (L₁ ∅) N {base Q.one} := by
  have h0 := zero_stage ho
  have hb : base Q.one ∈ (L₁ ∅).P := hL₁.base_mem h0 (ZFSet.mem_singleton.mpr rfl)
  have hP {x} (hx : x ∈ (L₁ ∅).P) : x = base Q.one := by
    rcases (hL₁.mem_iff ∅ h0 x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, -⟩
    · rw [ZFSet.mem_singleton.mp hq]
    exact (ZFSet.notMem_empty j hj).elim
  refine ⟨fun p hp ↦ ZFSet.mem_singleton.mp hp ▸ ⟨hb, h1⟩, hL₁.one ∅ h0 ▸
    ZFSet.mem_singleton.mpr rfl, fun p _ q _ hle ↦ ZFSet.mem_singleton.mpr (hP hle.mem_right),
      fun p hp q hq ↦ ?_, fun D _ hd ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hq]
    exact ⟨_, ZFSet.mem_singleton.mpr rfl, (L₁ ∅).le_refl _ hb, (L₁ ∅).le_refl _ hb⟩
  obtain ⟨q, hq, -⟩ := hd.2 _ hb
  exact ⟨_, ZFSet.mem_singleton.mpr rfl, hP (hd.1 hq) ▸ hq⟩

variable {V : CTM.{u}} {B : Book V} {C α γ e : ZFSet.{u}} {F : Set ZFSet.{u}}

/-- **Inner order.** The layered order over the poset with one condition is contained in the
layered order over `Q`, with reductions. -/
theorem Frame.subOrder (h : Frame B C α γ e M F δ) (hL : Layers Q δ L)
    (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁) (i : ZFSet.{u})
    (hi : i ∈ insert δ δ) : SubOrder (L₁ i) (L i) := by
  have ho := h.ordinal
  induction i using ZFSet.inductionOn with
  | h i ih =>
  have ih := fun j hj ↦ ih j hj (stage_mem ho hi hj)
  have hsub := sub_of_earlier hL hL₁ hi ih
  refine ⟨hsub, le_of_earlier ho hL hL₁ hi ih, fun x hx ↦ ?_⟩
  by_contra! hcon
  have hP := (L i).P_mem
  have hl := (L i).le_mem
  have hP₁ := (L₁ i).P_mem
  let D := ZFSet.sep (fun r ↦ ¬ ∃ y ∈ (L i).P, ZFSet.pair y r ∈ (L i).le ∧
    ZFSet.pair y x ∈ (L i).le) (L₁ i).P
  have hxM := trans hP hx
  have hD : D ∈ M := sep_mem_of_definable (by zfdef) hP₁
  have hDd : DenseIn (L₁ i).P (L₁ i).le D := ⟨ZFSet.sep_subset, fun r hr ↦ by
    obtain ⟨r', hr', hle, hc⟩ := hcon r hr
    exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', hc⟩, hle⟩⟩
  obtain ⟨z, hz, hz'⟩ := exists_adequate hL₁ h.length ho
  have h1 : base Q.one ∈ M := pair_mem Q.one_mem (empty_mem M)
  have h0i : i = ∅ ∨ ∅ ∈ i := by
    by_cases h0 : i = ∅
    · exact .inl h0
    exact .inr (empty_mem_of_isOrdinal ((ZFSet.isOrdinal_succ ho).mem hi) h0)
  obtain ⟨c, hc, hr, -⟩ := hL.exists_reduction ho (zero_stage ho) i hi h0i x hx
  obtain ⟨θ, H, hH, hHl, -, hiH, n, k₀, -, hs, G, hG, hF, k, hk, hkg, hxk⟩ :=
    h.exists_realization hL hi hx hc hr [D, z, base Q.one] (by simp [hD, hz, h1])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hHl
  have hs₁ : Setting B C α γ e M F _ δ L₁ {y | y ∈ H} ((L₁ δ).P ∩ H) {base Q.one} :=
    h.setting hL₁ (hz' _ (fun _ ↦ hH.inside) (.elem hH.toElemModel) hHl.2.1)
      ⟨fun _ ↦ ZFSet.mem_inter, genericIn_point ho hL₁ hHl.2.2⟩
      (inter_mem (L₁ δ).P_mem hH.internal) (singleton_mem h1)
  obtain ⟨k₁, -, hk₁⟩ := hs₁.exists_true_top hG hF hi
  obtain ⟨r, hr, hrD⟩ := (hs₁.generic_true i hi hiH G hG hF k₁ hk₁).meets D hHl.1 hDd
  have hiδ : i ⊆ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact fun _ h ↦ h
    exact ho.isTransitive _ hi
  have hrk : r ∈ k := hk₁.mono hk (fun y hy _ ↦ by
    obtain ⟨hy, hyH⟩ := hk₁.sub hL₁ ho hs₁.begin hi hy
    exact (hs.begin.mem_iff y).mpr ⟨hL.mono_subset ho (ZFSet.mem_insert _ _) hi hiδ (hsub hy),
      hyH⟩) (fun y hy ↦ by
        rw [ZFSet.mem_singleton.mp hy, ← hL.one ∅ (zero_stage ho)]
        exact hs.begin.generic.one) (fun _ h ↦ h) hr
  obtain ⟨y, hy, hyr, hyx⟩ := hkg.dir r hrk x hxk
  exact (ZFSet.mem_sep.mp hrD).2 ⟨y, (hkg.sub y hy).1, hyr, hyx⟩

assert_standard_axioms Frame.subOrder

end TopologyByExample.Forcing.Hechler
