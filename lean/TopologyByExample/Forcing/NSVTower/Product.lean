/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.NSVTower.Conditions
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The product of the posets of a tower

Let `M₀ ⊆ M₁` be transitive models with the same `ω₁`, let `B` be a tower in `M₀` and let `c ⊆ ω` be
a set in `M₁`. We define in `M₁` the finite support product of countably many copies of the poset of
each club of `M₀` for the sets `B(α) ∩ c`. Let `H` be generic for it over `M₁`. For each club of
`M₀` there is in `M₁[H]` a sequence of sets `X(n) ⊆ ω` such that every condition `(F₀, F₁)` of the
poset of the club has an `n` for which `X(n)` contains the basic sets of the triples in `F₀` and is
disjoint from those of the triples in `F₁`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set of conditions of the product: the members `q` of `nsvProdRaw M₀` for which `c` contains
no member of `nsvBadSet B q`. -/
def nsvProdP (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ n ∈ nsvBadSet B q, n ∉ c) (nsvProdRaw M₀)

theorem mem_nsvProdP {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q : ZFSet.{u}} :
    q ∈ nsvProdP M₀ B c ↔ q ∈ nsvProdRaw M₀ ∧ ∀ n ∈ nsvBadSet B q, n ∉ c :=
  ZFSet.mem_sep

theorem nsvProdP_mem {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    nsvProdP M₀ B c ∈ M₁ := by
  have hd := definable_nsvBadSet (hSub hBM)
  have hm : ∀ q ∈ M₁, nsvBadSet B q ∈ M₁ := fun q hq ↦ nsvBadSet_mem (hSub hBM) hq
  exact sep_mem_of_definable (by zfdef [hd, hm]) (hSub nsvProdRaw_mem)

/-- The order of the product: `q'` is stronger than `q` if at each coordinate of `q` the two sets of
triples of `q'` contain those of `q`. -/
def nsvProdLe (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun q' q ↦ ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
    ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁)
    (nsvProdP M₀ B c) (nsvProdP M₀ B c)

theorem mem_nsvProdLe {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q' q : ZFSet.{u}} :
    ZFSet.pair q' q ∈ nsvProdLe M₀ B c ↔
      q' ∈ nsvProdP M₀ B c ∧ q ∈ nsvProdP M₀ B c ∧
      ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ :=
  ForcingPoset.mem_relation

theorem nsvBadSet_empty {B : ZFSet.{u}} : nsvBadSet B ∅ = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ hn ↦
    have ⟨_, _, _, _, h, _⟩ := ZFSet.mem_sep.mp hn
    ZFSet.notMem_empty _ h

/-- The finite support product in `M₁` of countably many copies of the poset of each club of `M₀`
for the sets `B(α) ∩ c`. -/
def nsvProdPoset (M₀ M₁ : Set ZFSet.{u}) [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) : ForcingPoset M₁ :=
  .ofRelation (V := M₁) (A := nsvProdP M₀ B c) (o := ∅)
    (R := fun q' q ↦ ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
      ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁)
    (nsvProdP_mem hSub hBM hcM)
    (mem_nsvProdP.mpr ⟨empty_mem_nsvProdRaw, by simp [nsvBadSet_empty]⟩)
    (by
      have h : Definable2 M₁ fun q' q ↦ ∀ i ∈ M₁, ∀ F₀ ∈ M₁, ∀ F₁ ∈ M₁,
          ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q → ∃ G₀ ∈ M₁, ∃ G₁ ∈ M₁,
            ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ := by zfdef
      refine h.of_iff fun ρ hρ ↦ ⟨fun h i F₀ F₁ hF ↦ ?_, fun h i hi F₀ _ F₁ _ hF ↦ ?_⟩
      · have h' := mem_of_pair_mem (trans (hρ 1) hF)
        have h'' := mem_of_pair_mem h'.2
        have ⟨G₀, _, G₁, _, h⟩ := h i h'.1 F₀ h''.1 F₁ h''.2 hF
        exact ⟨G₀, G₁, h⟩
      · obtain ⟨G₀, G₁, h⟩ := h i F₀ F₁ hF
        have h' := mem_of_pair_mem (mem_of_pair_mem (trans (hρ 0) h.1)).2
        exact ⟨G₀, h'.1, G₁, h'.2, h⟩)
    (fun _ _ _ F₀ F₁ h ↦ ⟨F₀, F₁, h, subset_rfl, subset_rfl⟩)
    (fun _ _ _ _ _ _ h1 h2 i F₀ F₁ h ↦ by
      obtain ⟨G₀, G₁, hG, h₀, h₁⟩ := h2 i F₀ F₁ h
      obtain ⟨H₀, H₁, hH, k₀, k₁⟩ := h1 i G₀ G₁ hG
      exact ⟨H₀, H₁, hH, h₀.trans k₀, h₁.trans k₁⟩)
    (fun _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim)

/-- Two members `q₁, q₂` of `nsvProdRaw M` have a coordinatewise union. -/
theorem exists_nsvProdJoin {M : Set ZFSet.{u}} [TransitiveModel M] {q₁ q₂ : ZFSet.{u}}
    (hq₁ : q₁ ∈ nsvProdRaw M) (hq₂ : q₂ ∈ nsvProdRaw M) :
    ∃ r ∈ nsvProdRaw M, (∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∪ q₂ →
        ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ r ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) ∧
      ∀ i H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ r →
        (∀ t ∈ H₀, ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∪ q₂ ∧ t ∈ F₀) ∧
        ∀ t ∈ H₁, ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∪ q₂ ∧ t ∈ F₁ := by
  obtain ⟨-, hfin₁, h₁⟩ := mem_nsvProdRaw_iff.mp hq₁
  obtain ⟨-, hfin₂, h₂⟩ := mem_nsvProdRaw_iff.mp hq₂
  have hq : q₁ ∪ q₂ ∈ M := union_mem (trans nsvProdRaw_mem hq₁) (trans nsvProdRaw_mem hq₂)
  have hfin : Set.Finite {z | z ∈ q₁ ∪ q₂} :=
    (hfin₁.union hfin₂).subset fun z hz ↦ ZFSet.mem_union.mp hz
  have h z (hz : z ∈ q₁ ∪ q₂) := (ZFSet.mem_union.mp hz).elim (h₁ z) (h₂ z)
  clear h₁ h₂
  generalize q₁ ∪ q₂ = q at hq hfin h ⊢
  have hK i : Set.Finite {t | ∃ F₀ F₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧ (t ∈ F₀ ∨ t ∈ F₁)} :=
    (finite_nsvTriples hfin h).subset fun _ h ↦ ⟨i, h⟩
  have hM {i t F₀ F₁} (hF : ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q) (ht : t ∈ F₀ ∨ t ∈ F₁) :
      t ∈ M :=
    have h' := mem_of_pair_mem (mem_of_pair_mem (trans hq hF)).2
    ht.elim (trans h'.1) (trans h'.2)
  choose H₀ hH₀ hf₀ h₀ using fun i ↦ exists_isFiniteIn_of_finite (M := M)
    (K := {t | ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧ t ∈ F₀})
    ((hK i).subset fun t ⟨F₀, F₁, hF, ht⟩ ↦ ⟨F₀, F₁, hF, .inl ht⟩)
    fun t ⟨F₀, F₁, hF, ht⟩ ↦ hM hF (.inl ht)
  choose H₁ hH₁ hf₁ h₁ using fun i ↦ exists_isFiniteIn_of_finite (M := M)
    (K := {t | ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧ t ∈ F₁})
    ((hK i).subset fun t ⟨F₀, F₁, hF, ht⟩ ↦ ⟨F₀, F₁, hF, .inr ht⟩)
    fun t ⟨F₀, F₁, hF, ht⟩ ↦ hM hF (.inr ht)
  have hd := (finite_dom hfin).image fun i ↦ ZFSet.pair i (ZFSet.pair (H₀ i) (H₁ i))
  obtain ⟨r, -, -, hr⟩ := exists_isFiniteIn_of_finite (M := M) hd (by
    rintro _ ⟨i, hi, rfl⟩
    exact pair_mem (trans (dom_mem hq) hi) (pair_mem (hH₀ i) (hH₁ i)))
  have hr' {i v} (hv : ZFSet.pair i v ∈ r) : i ∈ dom q ∧ v = ZFSet.pair (H₀ i) (H₁ i) := by
    obtain ⟨j, hj, e⟩ := (hr _).mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hj, rfl⟩
  refine ⟨r, mem_nsvProdRaw_iff.mpr ⟨⟨fun z hz ↦ ?_, fun i v w hv hw ↦
    (hr' hv).2.trans (hr' hw).2.symm⟩, hd.subset fun z ↦ (hr z).mp, fun z hz ↦ ?_⟩,
    fun i F₀ F₁ hF ↦ ⟨H₀ i, H₁ i, (hr _).mpr ⟨i, mem_dom.mpr ⟨_, hF⟩, rfl⟩,
      fun t ht ↦ (h₀ i t).mpr ⟨F₀, F₁, hF, ht⟩, fun t ht ↦ (h₁ i t).mpr ⟨F₀, F₁, hF, ht⟩⟩,
    fun i G₀ G₁ hG ↦ ?_⟩
  · obtain ⟨i, -, rfl⟩ := (hr z).mp hz
    exact ⟨_, _, rfl⟩
  · obtain ⟨i, hi, rfl⟩ := (hr z).mp hz
    obtain ⟨v, hv⟩ := mem_dom.mp hi
    obtain ⟨C, hC, n, hn, _, -, _, -, e⟩ := h _ hv
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp e
    have hT := nsvTriplesIn_mem (mem_clubsIn.mp hC).1
    have hs {F₀ F₁ t} (hF : ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ q)
        (ht : t ∈ F₀ ∨ t ∈ F₁) : t ∈ nsvTriplesIn M C := by
      obtain ⟨C', -, n', -, F₀', k₀, F₁', k₁, e⟩ := h _ hF
      obtain ⟨e, e'⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
      exact ht.elim (@((mem_finSubsetsIn hT).mp k₀).2.1 t) (@((mem_finSubsetsIn hT).mp k₁).2.1 t)
    refine ⟨C, hC, n, hn, _, (mem_finSubsetsIn hT).mpr ⟨hH₀ _, fun t ht ↦ ?_, hf₀ _⟩, _,
      (mem_finSubsetsIn hT).mpr ⟨hH₁ _, fun t ht ↦ ?_, hf₁ _⟩, rfl⟩
    · obtain ⟨F₀, F₁, hF, ht⟩ := (h₀ _ t).mp ht
      exact hs hF (.inl ht)
    · obtain ⟨F₀, F₁, hF, ht⟩ := (h₁ _ t).mp ht
      exact hs hF (.inr ht)
  · obtain ⟨-, e⟩ := hr' hG
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨fun t ↦ (h₀ i t).mp, fun t ↦ (h₁ i t).mp⟩

/-- Conditions of a model are conditions of a larger model with the same `ω₁`. -/
theorem nsvProdRaw_subset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) : nsvProdRaw M ⊆ nsvProdRaw N := by
  refine fun q hq ↦ mem_nsvProdRaw_iff.mpr ?_
  obtain ⟨hf, hfin, h⟩ := mem_nsvProdRaw_iff.mp hq
  refine ⟨hf, hfin, fun z hz ↦ ?_⟩
  obtain ⟨C, hC, n, hn, F₀, h₀, F₁, h₁, e⟩ := h z hz
  obtain ⟨hC, hCc⟩ := mem_clubsIn.mp hC
  have hT : finSubsetsIn N (nsvTriplesIn N C) = finSubsetsIn M (nsvTriplesIn M C) := by
    rw [← finSubsetsIn_eq_of_subset hMN (nsvTriplesIn_mem hC)]
    congr 1
    ext t
    simp only [mem_nsvTriplesIn, h1]
  exact ⟨C, mem_clubsIn.mpr ⟨hMN hC, by rwa [IsClubIn, h1]⟩, n, hn, F₀, hT ▸ h₀, F₁, hT ▸ h₁, e⟩

/-- Two conditions `q₁` and `q₂` are compatible if and only if `c` contains no member of
`nsvCrossBad B q₁ q₂`. -/
theorem nsvProdPoset_compat_iff {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c q₁ q₂ : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hq₁ : q₁ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P)
    (hq₂ : q₂ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P) :
    (nsvProdPoset M₀ M₁ hSub hBM hcM).Compat q₁ q₂ ↔ ∀ n ∈ nsvCrossBad B q₁ q₂, n ∉ c := by
  constructor
  · rintro ⟨r, _, hr1, hr2⟩ n hn
    obtain ⟨hrP, _, hExt1⟩ := mem_nsvProdLe.mp hr1
    obtain ⟨_, _, hExt2⟩ := mem_nsvProdLe.mp hr2
    have hrFn := (mem_nsvProdRaw_iff.mp (mem_nsvProdP.mp hrP).1).1
    obtain ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2, hDisj⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨H₀, H₁, hpr1, hF0, hF1⟩ := hExt1 i F₀ F₁ hp1
    obtain ⟨H₀', H₁', hpr2, hG0, hG1⟩ := hExt2 i G₀ G₁ hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 i _ _ hpr1 hpr2)
    refine (mem_nsvProdP.mp hrP).2 n (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hpr1, ?_⟩)
    rcases hDisj with ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ | ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩
    · exact ⟨t₀, hF0 ht₀, t₁, hG1 ht₁, h0, h1⟩
    · exact ⟨t₀, hG0 ht₀, t₁, hF1 ht₁, h0, h1⟩
  · intro hc
    obtain ⟨hq₁R, hc₁⟩ := mem_nsvProdP.mp hq₁
    obtain ⟨hq₂R, hc₂⟩ := mem_nsvProdP.mp hq₂
    obtain ⟨r, hr, h, h'⟩ := exists_nsvProdJoin hq₁R hq₂R
    have hrP : r ∈ nsvProdP M₀ B c := mem_nsvProdP.mpr ⟨hr, fun n hn ↦ by
      obtain ⟨hnW, i, H₀, H₁, hH, t₀, ht₀, t₁, ht₁, h0, h1⟩ := ZFSet.mem_sep.mp hn
      obtain ⟨F₀, F₁, hF, ht₀⟩ := (h' i H₀ H₁ hH).1 t₀ ht₀
      obtain ⟨G₀, G₁, hG, ht₁⟩ := (h' i H₀ H₁ hH).2 t₁ ht₁
      rcases ZFSet.mem_union.mp hF with hF | hF <;> rcases ZFSet.mem_union.mp hG with hG | hG
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((mem_nsvProdRaw_iff.mp hq₁R).1.2 i _ _ hF hG)
        exact hc₁ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hF, t₀, ht₀, t₁, ht₁, h0, h1⟩)
      · exact hc n (ZFSet.mem_sep.mpr
          ⟨hnW, i, F₀, F₁, G₀, G₁, hF, hG, .inl ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩⟩)
      · exact hc n (ZFSet.mem_sep.mpr
          ⟨hnW, i, G₀, G₁, F₀, F₁, hG, hF, .inr ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩⟩)
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((mem_nsvProdRaw_iff.mp hq₂R).1.2 i _ _ hF hG)
        exact hc₂ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hF, t₀, ht₀, t₁, ht₁, h0, h1⟩)⟩
    exact ⟨r, hrP,
      mem_nsvProdLe.mpr ⟨hrP, hq₁, fun i F₀ F₁ hF ↦ h i F₀ F₁ (ZFSet.mem_union.mpr (.inl hF))⟩,
      mem_nsvProdLe.mpr ⟨hrP, hq₂, fun i F₀ F₁ hF ↦ h i F₀ F₁ (ZFSet.mem_union.mpr (.inr hF))⟩⟩

/-- If GCH holds in `M₀` and `M₁` has the same `ω₂`, then the product has at most `ℵ₂` conditions
in `M₁`. -/
theorem hasInjectionIn_nsvProdPoset_aleph2 {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁] (hSub : M₀ ⊆ M₁)
    (hGCH : GCHIn M₀) (h2Eq : aleph2In M₁ = aleph2In M₀)
    {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    HasInjectionIn M₁ (nsvProdPoset M₀ M₁ hSub hBM hcM).P (aleph2In M₁) := by
  obtain ⟨f, hfM₀, hfInj⟩ := hasInjectionIn_nsvProdRaw_aleph2_of_gch (M := M₀) hGCH
  exact hasInjectionIn_trans (nsvProdP_mem hSub hBM hcM) (hSub nsvProdRaw_mem) aleph2In_mem
    (hasInjectionIn_of_subset (nsvProdP_mem hSub hBM hcM) fun _ h => (mem_nsvProdP.mp h).1)
    ⟨f, hSub hfM₀, h2Eq ▸ hfInj⟩

/-- A number lies in the basic set of a triple for the tower `α ↦ B(α) ∩ c` if and only if it lies
in `c` and in the basic set of the triple for `B`. -/
theorem nsvBasicHit_inter {M : Set ZFSet.{u}} [TransitiveModel M] {A B c t m : ZFSet.{u}}
    (hA : ∀ α ∈ aleph1In M, apply A α = apply B α ∩ c) (ht : t ∈ nsvAllTriples M) :
    NSVBasicHit A t m ↔ m ∈ c ∧ NSVBasicHit B t m := by
  obtain ⟨u, hu, k, -, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨ξ, hξ, α, hα, rfl⟩ := ZFSet.mem_prod.mp hu
  have h (A : ZFSet.{u}) : NSVBasicHit A (ZFSet.pair (ZFSet.pair ξ α) k) m ↔
      m ∈ nsvBasicSet A ξ α k := by
    refine ⟨fun ⟨ξ', α', k', e, h⟩ ↦ ?_, fun h ↦ ⟨ξ, α, k, rfl, h⟩⟩
    obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact h
  rw [h, h, nsvBasicSet_mem_iff, nsvBasicSet_mem_iff, hA α hα, hA ξ hξ, ZFSet.mem_inter,
    ZFSet.mem_inter]
  tauto

/-- Let `(F₀, F₁)` be a condition of the poset of a club `C₀` of `M₀`. The conditions of the
product whose value at `(C₀, n)`, for some `n`, is stronger than `(F₀, F₁)` form a dense set in
`M₁`. -/
theorem nsvProd_dense_sep {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) (h1Eq : aleph1In M₁ = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {C₀ F₀ F₁ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀)
    (hF : ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁ A C₀) :
    let Q := nsvProdPoset M₀ M₁ hSub hBM hcM
    let D := ZFSet.sep (fun q => ∃ n ∈ ZFSet.omega, ∃ G₀ G₁,
      ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁) Q.P
    D ∈ M₁ ∧ Q.IsDense D := by
  intro Q D
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  rw [nsvPosetP_eq_of_aleph1_eq hSub h1Eq hC₀M₀] at hF
  obtain ⟨_, h₀, _, h₁, e, hd⟩ := mem_nsvPosetP.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  have hT := finSubsetsIn_nsvTriplesIn_subset hC₀M₀
  have hT' := finSubsetsIn_mem (nsvAllTriples_mem (M := M₀))
  have hF₀ := hSub (trans hT' (hT h₀))
  have hF₁ := hSub (trans hT' (hT h₁))
  have hC₀M₁ := hSub hC₀M₀
  constructor
  · have h : Definable1 M₁ fun q ↦ ∃ n ∈ ZFSet.omega, ∃ G₀ ∈ M₁, ∃ G₁ ∈ M₁,
        ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ := by zfdef
    refine sep_mem_of_definable (h.of_iff fun ρ hρ ↦ exists_congr fun n ↦ and_congr_right fun _ ↦
      ⟨fun ⟨G₀, _, G₁, _, h⟩ ↦ ⟨G₀, G₁, h⟩, fun ⟨G₀, G₁, h⟩ ↦ ?_⟩) Q.P_mem
    have h' := mem_of_pair_mem (mem_of_pair_mem (trans (hρ 0) h.1)).2
    exact ⟨G₀, h'.1, G₁, h'.2, h⟩
  · intro q hq
    obtain ⟨hqR, hqc⟩ := mem_nsvProdP.mp hq
    have hinj : Function.Injective fun n : ℕ ↦ ZFSet.pair C₀ (zfNat.{u} n) :=
      fun _ _ h ↦ zfNat_injective (ZFSet.pair_inj.mp h).2
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (Set.infinite_range_of_injective hinj).exists_notMem_finite
      (finite_dom (mem_nsvProdRaw_iff.mp hqR).2.1)
    have hq' : insert (ZFSet.pair (ZFSet.pair C₀ (zfNat n)) (ZFSet.pair F₀ F₁)) q ∈ Q.P := by
      refine mem_nsvProdP.mpr
        ⟨insert_mem_nsvProdRaw hqR hC₀ (zfNat_mem_omega n) hn h₀ h₁, fun m hm hmc ↦ ?_⟩
      obtain ⟨hmW, j, G₀, G₁, hp, t₀, ht₀, t₁, ht₁, h0, h1⟩ := ZFSet.mem_sep.mp hm
      rcases ZFSet.mem_insert_iff.mp hp with e | hp
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2
        have k₀ := ((mem_finSubsetsIn nsvAllTriples_mem).mp (hT h₀)).2.1 ht₀
        have k₁ := ((mem_finSubsetsIn nsvAllTriples_mem).mp (hT h₁)).2.1 ht₁
        exact nsvDisjoint_iff.mp hd t₀ ht₀ t₁ ht₁ m ((nsvBasicHit_inter hA k₀).mpr ⟨hmc, h0⟩)
          ((nsvBasicHit_inter hA k₁).mpr ⟨hmc, h1⟩)
      · exact hqc m (ZFSet.mem_sep.mpr ⟨hmW, j, G₀, G₁, hp, t₀, ht₀, t₁, ht₁, h0, h1⟩) hmc
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq', _, zfNat_mem_omega n, F₀, F₁, ZFSet.mem_insert _ _,
      subset_rfl, subset_rfl⟩, mem_nsvProdLe.mpr ⟨hq', hq, fun j G₀ G₁ hp ↦
        ⟨G₀, G₁, ZFSet.mem_insert_of_mem _ hp, subset_rfl, subset_rfl⟩⟩⟩

/-- Let `H` be generic for the product over `M₁` and let `C₀` be a club of `M₀`. In `M₁[H]` there is
a sequence of sets of numbers such that for each condition `(F₀, F₁)` of the poset of `C₀` some
member of the sequence contains the basic sets of the triples in `F₀` and is disjoint from those of
the triples in `F₁`. -/
theorem nsvProdPoset_generic_separates {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (M₁ : CTM.{u}) (hSub : M₀ ⊆ M₁.carrier) (h1Eq : aleph1In M₁.carrier = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁.carrier) (hcSub : c ⊆ ZFSet.omega)
    (hAM : A ∈ M₁.carrier) (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {H : Set ZFSet.{u}} (hH : IsGeneric (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H)
    {C₀ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀) :
    ∃ XSeq ∈ (M₁.extend (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) hH).carrier,
      ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁.carrier A C₀ →
        ∃ n ∈ ZFSet.omega,
          (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
          (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n) := by
  set Q := nsvProdPoset M₀ M₁.carrier hSub hBM hcM with hQ
  let M₂ := M₁.extend Q hH
  have h12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  have hC₀M₂ := h12 (hSub hC₀M₀)
  have hh := definable_nsvBasicHit (h12 hAM)
  have hG : genericSet Q H ∈ M₂.carrier := genericSet_mem_genericExtension Q hH.toIsFilter
  -- the set `X(n)` is the union of the basic sets of the triples on the left at `(C₀, n)`
  obtain ⟨X, hX, -, hXn⟩ := exists_selector_of_definable (M := M₂.carrier) omega_mem
    (powersetIn_mem omega_mem) (P := fun n S ↦ S = ZFSet.sep (fun m ↦ ∃ q ∈ genericSet Q H,
      ∃ G₀ ∈ M₂.carrier, ∃ G₁ ∈ M₂.carrier, ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q ∧
        ∃ t ∈ G₀, NSVBasicHit A t m) ZFSet.omega) (by zfdef [hh]) fun n hn ↦
      have := trans omega_mem hn
      ⟨_, (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable (by zfdef [hh]) omega_mem,
        ZFSet.sep_subset⟩, rfl⟩
  refine ⟨X, hX, fun F₀ F₁ hF ↦ ?_⟩
  obtain ⟨hD, hDd⟩ := nsvProd_dense_sep hSub h1Eq hBM hcM hA hC₀ hF
  obtain ⟨q, hqH, hqD⟩ := hH.meets_dense _ hD hDd
  obtain ⟨_, n, hn, G₀, G₁, hqG, hG₀, hG₁⟩ := ZFSet.mem_sep.mp hqD
  have hS {q G₀ G₁ t} (hq : q ∈ H) (hG : ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q)
      (ht : t ∈ G₀ ∨ t ∈ G₁) : t ∈ nsvAllTriples M₀ := by
    obtain ⟨C, hC, _, -, _, h₀, _, h₁, e⟩ := (mem_nsvProdRaw_iff.mp
      (mem_nsvProdP.mp (hH.subset hq)).1).2.2 _ hG
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2
    have hT := finSubsetsIn_nsvTriplesIn_subset (mem_clubsIn.mp hC).1
    exact ht.elim (@((mem_finSubsetsIn nsvAllTriples_mem).mp (hT h₀)).2.1 t)
      (@((mem_finSubsetsIn nsvAllTriples_mem).mp (hT h₁)).2.1 t)
  refine ⟨n, hn, fun t ht ξ α k e m hm ↦ ?_, fun t₁ ht₁ ξ α k e m hm hmX ↦ ?_⟩
  · have hit : NSVBasicHit A t m := ⟨ξ, α, k, e, hm⟩
    have hmc := ((nsvBasicHit_inter hA (hS hqH hqG (.inl (hG₀ ht)))).mp hit).1
    have hG := mem_of_pair_mem (mem_of_pair_mem (trans (h12 (trans Q.P_mem (hH.subset hqH))) hqG)).2
    rw [hXn n hn]
    exact ZFSet.mem_sep.mpr ⟨hcSub hmc, q, (mem_genericSet hH.subset).mpr hqH, G₀, hG.1, G₁, hG.2,
      hqG, t, hG₀ ht, hit⟩
  · rw [hXn n hn] at hmX
    obtain ⟨hmW, q', hq'H, K₀, -, K₁, -, hq'K, t₀, ht₀, h0⟩ := ZFSet.mem_sep.mp hmX
    have hq'H : q' ∈ H := (mem_genericSet hH.subset).mp hq'H
    obtain ⟨r, hrH, hrq, hrq'⟩ := hH.directed hqH hq'H
    obtain ⟨hrP, _, hr1⟩ := mem_nsvProdLe.mp hrq
    obtain ⟨_, _, hr2⟩ := mem_nsvProdLe.mp hrq'
    obtain ⟨H₀, H₁, hrH1, _, h₁⟩ := hr1 _ G₀ G₁ hqG
    obtain ⟨H₀', H₁', hrH2, h₀, _⟩ := hr2 _ K₀ K₁ hq'K
    obtain ⟨hrR, hrc⟩ := mem_nsvProdP.mp hrP
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((mem_nsvProdRaw_iff.mp hrR).1.2 _ _ _ hrH1 hrH2)
    obtain ⟨hmc, h0⟩ := (nsvBasicHit_inter hA (hS hq'H hq'K (.inl ht₀))).mp h0
    obtain ⟨-, h1⟩ := (nsvBasicHit_inter hA (hS hqH hqG (.inr (hG₁ ht₁)))).mp ⟨ξ, α, k, e, hm⟩
    exact hrc m (ZFSet.mem_sep.mpr
      ⟨hmW, _, H₀, H₁, hrH1, t₀, h₀ ht₀, t₁, h₁ (hG₁ ht₁), h0, h1⟩) hmc

end TopologyByExample.Forcing
