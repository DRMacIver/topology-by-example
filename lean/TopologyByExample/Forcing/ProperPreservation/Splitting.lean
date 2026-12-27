/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.HechlerIteration.Step

/-!
# Splitting families in countable support iterations

Code the digits of a real `x` in `2^ω`, that is the pairs `(j, x j)`, by natural numbers. If `A` is
an infinite set of natural numbers and `c < 2`, then the codes of `(j, c)` for `j ∈ A` form an
infinite set. So `x` splits `A` if the set of the codes of its digits meets the tails of these two
sets. Under CH, the digits of `ℵ₁` reals which do not form a meagre set meet each sequence of
infinite sets. This property is preserved by countable support iterations if each iterand preserves
the sets which meet all infinite sets of a countable model, and then `𝔰 = ℵ₁` in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PartitionForcing Hechler ProperIteration

/-- The rows are the tails of `ω`, and a set meets every row if it is infinite. -/
@[expose] def tailRows : ZFSet.{u} := ZFSet.pairSep (fun m i ↦ m ∈ i) ZFSet.omega ZFSet.omega

theorem mem_tailRows {m i : ZFSet.{u}} : ZFSet.pair m i ∈ tailRows ↔
    m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ m ∈ i :=
  pair_mem_pairSep

theorem tailRows_mem {V : Set ZFSet.{u}} [TransitiveModel V] : tailRows.{u} ∈ V :=
  pairSep_mem (by zfdef) omega_mem omega_mem

theorem nonemptyRows_tailRows : NonemptyRows tailRows.{u} := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ⟨_, ZFSet.omega_succ hm, mem_tailRows.mpr
    ⟨hm, ZFSet.omega_succ hm, ZFSet.mem_insert _ _⟩⟩⟩
  obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩

/-- The sets meeting every tail are the infinite ones. -/
theorem meetsSet_tailRows {W : ZFSet.{u}} : MeetsSet tailRows W ↔ IsInfiniteSubOmega W := by
  refine and_congr_right fun hW ↦ forall₂_congr fun m hm ↦ exists_congr fun i ↦
    and_congr_right fun hi ↦ ?_
  exact mem_tailRows.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hm, hW hi, h⟩⟩

/-- The sequence `t` has the digit with code `i`. -/
private def Digit (p t i : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair j c) i ∈ p → ZFSet.pair j c ∈ t

section Code

variable {p : ZFSet.{u}} (hp : IsInjection (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega p)
include hp

private theorem exists_code {j c : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) :
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j c) i ∈ p := by
  obtain ⟨i, hi, -⟩ := hp.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hj, hc⟩)
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hp.1.1 hi)).2, hi⟩

private theorem code_inj {j c j' c' i : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair j c) i ∈ p)
    (h' : ZFSet.pair (ZFSet.pair j' c') i ∈ p) : j = j' ∧ c = c' :=
  ZFSet.pair_inj.mp (hp.2 _ (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1 _
    (ZFSet.pair_mem_prod.mp (hp.1.1 h')).1 i (ZFSet.pair_mem_prod.mp (hp.1.1 h)).2 h h')

/-- The codes of the digits at the first places are bounded. -/
private theorem codes_bounded {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u},
    ∀ j ∈ n, ∀ c ∈ zfNat.{u} 2, ∀ i, ZFSet.pair (ZFSet.pair j c) i ∈ p → i ⊆ b := by
  refine uniform (P := fun j b ↦ ∀ c ∈ zfNat.{u} 2, ∀ i, ZFSet.pair (ZFSet.pair j c) i ∈ p →
    i ⊆ b) (fun j b c hbc h d hd i hi ↦ (h d hd i hi).trans hbc) hn fun j hj ↦ ?_
  have hjω := isOrdinal_omega.isTransitive _ hn hj
  refine uniform (P := fun c b ↦ ∀ i, ZFSet.pair (ZFSet.pair j c) i ∈ p → i ⊆ b)
    (fun j b c hbc h i hi ↦ (h i hi).trans hbc) (zfNat_mem_omega 2) fun c hc ↦ ?_
  obtain ⟨i, hi, hci⟩ := exists_code hp hjω hc
  exact ⟨i, hi, fun i' hi' ↦ (isFunction_of_isFunc hp.1).2 _ _ _ hci hi' ▸ fun _ h ↦ h⟩

/-- The places of digits with small codes are bounded. -/
private theorem places_bounded {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u},
    ∀ i ∈ n, ∀ j c, ZFSet.pair (ZFSet.pair j c) i ∈ p → j ⊆ b := by
  refine uniform (P := fun i b ↦ ∀ j c, ZFSet.pair (ZFSet.pair j c) i ∈ p → j ⊆ b)
    (fun j b c hbc h j c hi ↦ (h j c hi).trans hbc) hn fun i _ ↦ ?_
  by_cases h : ∃ j c, ZFSet.pair (ZFSet.pair j c) i ∈ p
  · obtain ⟨j, c, h⟩ := h
    exact ⟨j, (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1).1,
      fun j' c' h' ↦ (code_inj hp h' h).1 ▸ fun _ h ↦ h⟩
  · exact ⟨∅, ZFSet.omega_zero, fun j c h' ↦ (h ⟨j, c, h'⟩).elim⟩

private theorem digit_dense {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) : ∃ m ∈ ZFSet.omega.{u},
    ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ tailRows → ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧
      Digit p t i := by
  obtain ⟨b, hb, h⟩ := codes_bounded hp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  refine ⟨b, hb, fun i hi hbi ↦ ?_⟩
  have hbi := (mem_tailRows.mp hbi).2.2
  by_cases hc : ∃ j c, ZFSet.pair (ZFSet.pair j c) i ∈ p
  · obtain ⟨j, c, hc⟩ := hc
    obtain ⟨hj, hc2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.1.1 hc)).1
    obtain ⟨t, ht, hst, -, h2⟩ := exists_constant_extension hs (ZFSet.omega_succ hj) hc2
    refine ⟨t, ht, hst, fun j' _ c' _ h' ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := code_inj hp hc h'
    exact h2 j (ZFSet.mem_insert _ _) fun hjs ↦ ZFSet.mem_irrefl _ (h j hjs c hc2 i hc hbi)
  · exact ⟨s, hs, fun _ h ↦ h, fun j _ c _ h' ↦ (hc ⟨j, c, h'⟩).elim⟩

end Code

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- If the digits of the members of a set of `ℵ₁` reals still catch the infinite sets, then these
reals give a splitting family. -/
private theorem splitting_of_catches (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) {p X : ZFSet.{u}}
    (hpV : p ∈ V) (hp : IsInjection (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega p)
    (hX : X ∈ V) (hXc : HasInjectionIn V X (aleph1In V)) (hXs : X ⊆ cantorRealsIn V)
    (h : CatchesRows W ZFSet.omega tailRows (decided V (Digit p) X)) :
    SplittingNumberEqAleph1In W := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hN1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hPω : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hω
  let R (a x : ZFSet.{u}) := ∀ j ∈ ZFSet.omega.{u}, j ∈ a ↔ ZFSet.pair j (zfNat 1) ∈ x
  have hR : Definable2 V R := by unfold R; zfdef
  let 𝒮 := ZFSet.sep (fun a ↦ (∀ N ∈ ZFSet.omega.{u}, ∃ n ∈ a, N ∈ n) ∧ ∃ x ∈ X, R a x)
    (powersetIn V ZFSet.omega)
  have h𝒮 : 𝒮 ∈ V := sep_mem_of_definable (by zfdef [hR]) hPω
  have hsub {a : ZFSet.{u}} (ha : a ∈ 𝒮) : a ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp ha).1).2
  refine ⟨𝒮, hVW h𝒮, fun a ha ↦ ⟨hsub ha, (ZFSet.mem_sep.mp ha).2.1⟩, ?_, fun A hA hAi ↦ ?_⟩
  · obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans h𝒮 hX aleph1In_mem
      (hasInjectionIn_of_selector h𝒮 hX hR (fun a ha ↦ (ZFSet.mem_sep.mp ha).2.2)
        fun a ha a' ha' x _ h h' ↦ ZFSet.ext fun j ↦ ⟨fun hj ↦
          (h' j (hsub ha hj)).mpr ((h j (hsub ha hj)).mp hj), fun hj ↦
          (h j (hsub ha' hj)).mpr ((h' j (hsub ha' hj)).mp hj)⟩) hXc
    exact ⟨f, hVW hf, h1 ▸ hfi⟩
  have hAW := ((mem_powersetIn (M := W) omega_mem).mp hA).1
  have hpW := hVW hpV
  have hN2 : zfNat.{u} 2 ∈ W := trans omega_mem (zfNat_mem_omega 2)
  let D := ZFSet.pairSep (fun n i ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
    ZFSet.pair (ZFSet.pair m c) n ∈ p → ∃ j ∈ A, m ∈ j ∧ ZFSet.pair (ZFSet.pair j c) i ∈ p)
      ZFSet.omega ZFSet.omega
  have hD : D ∈ W := pairSep_mem (by zfdef) omega_mem omega_mem
  obtain ⟨B, hB, hBD⟩ := h D hD fun n hn m₀ hm₀ ↦ by
    by_cases hc : ∃ m c, ZFSet.pair (ZFSet.pair m c) n ∈ p
    · obtain ⟨m, c, hc⟩ := hc
      obtain ⟨hm, hc2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.1.1 hc)).1
      obtain ⟨b, hb, hbj⟩ := places_bounded hp (ZFSet.omega_succ hm₀)
      obtain ⟨j, hjA, hj⟩ := hAi.2 _ (omega_union hb hm)
      have hjω := hAi.1 hjA
      obtain ⟨i, hi, hji⟩ := exists_code hp hjω hc2
      refine ⟨i, hi, mem_tailRows.mpr ⟨hm₀, hi, ?_⟩, pair_mem_pairSep.mpr
        ⟨hn, hi, fun m' _ c' _ h' ↦ ?_⟩⟩
      · by_contra hmi
        have hi' : i ∈ insert m₀ m₀ := by
          rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hm₀) with
            h | rfl | h
          exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, (hmi h).elim]
        exact ZFSet.mem_irrefl _ (hbj i hi' j c hji (mem_of_subset_of_mem hb hjω
          (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hj))
      · obtain ⟨rfl, rfl⟩ := code_inj hp hc h'
        exact ⟨j, hjA, mem_of_subset_of_mem hm hjω
          (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hj, hji⟩
    · exact ⟨_, ZFSet.omega_succ hm₀, mem_tailRows.mpr ⟨hm₀, ZFSet.omega_succ hm₀,
        ZFSet.mem_insert _ _⟩, pair_mem_pairSep.mpr ⟨hn, ZFSet.omega_succ hm₀,
          fun m _ c _ h' ↦ (hc ⟨m, c, h'⟩).elim⟩⟩
  obtain ⟨-, x, hx, hxB⟩ := mem_decided.mp hB
  have hxf := isFunction_of_isFunc (mem_cantorRealsIn.mp (hXs hx)).2
  have key {N c : ZFSet.{u}} (hN : N ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) :
      ∃ j ∈ A, N ∈ j ∧ ZFSet.pair j c ∈ x := by
    obtain ⟨n, hn, hcn⟩ := exists_code hp hN hc
    obtain ⟨i, hi, hiD, hiB⟩ := hBD n hn
    obtain ⟨j, hj, hNj, hji⟩ := (pair_mem_pairSep.mp hiD).2.2 N hN c hc hcn
    obtain ⟨t, -, htx, ht⟩ := (hxB i hi).mp hiB
    exact ⟨j, hj, hNj, htx (ht j (hAi.1 hj) c hc hji)⟩
  let a := ZFSet.sep (fun j ↦ ZFSet.pair j (zfNat 1) ∈ x) ZFSet.omega
  have hxV := trans hX hx
  have ha : a ∈ V := sep_mem_of_definable (by zfdef) hω
  have hma {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) : j ∈ a ↔ ZFSet.pair j (zfNat 1) ∈ x :=
    ZFSet.mem_sep.trans (and_iff_right hj)
  have h1' : IsInfiniteSubOmega (A ∩ a) := ⟨fun j hj ↦ hAi.1 (ZFSet.mem_inter.mp hj).1,
    fun N hN ↦ by
      obtain ⟨j, hj, hNj, hjx⟩ := key hN zfNat_one_mem_two
      exact ⟨j, ZFSet.mem_inter.mpr ⟨hj, (hma (hAi.1 hj)).mpr hjx⟩, hNj⟩⟩
  refine ⟨a, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨ha, ZFSet.sep_subset⟩, fun N hN ↦ ?_,
    x, hx, fun j hj ↦ hma hj⟩, h1', fun j hj ↦ hAi.1 (ZFSet.mem_sdiff.mp hj).1, fun N hN ↦ ?_⟩
  · obtain ⟨j, hj, hNj⟩ := h1'.2 N hN
    exact ⟨j, (ZFSet.mem_inter.mp hj).2, hNj⟩
  · obtain ⟨j, hj, hNj, hjx⟩ := key hN empty_mem_zfNat_two
    exact ⟨j, ZFSet.mem_sdiff.mpr ⟨hj, fun hja ↦
      empty_ne_zfNat_one (hxf.2 _ _ _ hjx ((hma (hAi.1 hj)).mp hja))⟩, hNj⟩

section Iteration

variable {M : CTM.{u}}

/-- **Splitting families in countable support iterations.** Let every iterand be proper and preserve
the sets which meet all infinite sets of a countable model. Then `𝔰 = ℵ₁` in the extension of a
model of CH. -/
theorem csIter_splittingNumberEqAleph1In {κ α : ZFSet.{u}} {S : CSIterSpec M κ}
    (hCH : CHIn M.carrier) (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) tailRows)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hω (zfNat_mem_omega 2)
  obtain ⟨X, hX, hXc, hXs, hXn⟩ := exists_notMeagre hCH
  obtain ⟨p, hp, hpi⟩ := isCountableIn_prod hω h2 isCountableIn_omega
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
  have hΦ : Definable2 M.carrier (Digit p) := by unfold Digit; zfdef
  exact splitting_of_catches (subset_genericExtension _ hG.one_mem)
    (proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hα
      (csIter_shelah_extension S hproper hα)) hG) hp hpi hX hXc hXs
    (catchesRows_iterate hproper hlim tailRows_mem nonemptyRows_tailRows hrow hα hG
      (decided_mem hΦ hX) (catches_decided hΦ hX hXn fun _ hs ↦ digit_dense hpi hs))

/-- Alternate an iterand which preserves the sets meeting all infinite sets of a countable model
with the tree poset. Then `𝔰 = ℵ₁` in the last model. -/
theorem splittingNumberEqAleph1In_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : Supplies A fun N Q ↦ RowPreservingFor N.carrier Q tailRows) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  refine csIter_splittingNumberEqAleph1In hCH
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)).proper
    isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_) (ZFSet.mem_insert _ _) hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
  · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving hκ ho).mono
      fun _ _ h ↦ h tailRows) hγ he hK

end Iteration

end TopologyByExample.Forcing.ProperPreservation
