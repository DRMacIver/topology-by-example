/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Stage
import TopologyByExample.Forcing.IndependentSplitting.Uniform
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# A σ-centred poset adding an unsplit real

A condition consists of a finite set and a reservoir in a nonprincipal ultrafilter.
Shrinking the reservoir decides one side of any old set. The finite sets supply a centring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ShortMathias

open TransitiveModel CanjarIteration IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O : ZFSet.{u}}

/-- There is an iterand on any index set large enough to enumerate the conditions. -/
theorem exists_stage (hO : O ∈ N) (hwO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hpow : HasInjectionIn N (powersetIn N ZFSet.omega) O) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ Stage N O ZFSet.omega R := by
  obtain ⟨U, hu⟩ := exists_isUltrafilterIn (N := N)
  have hw := omega_mem (M := N)
  have hP := powersetIn_mem hw
  have hU := hu.mem
  let B := ZFSet.sep (fun a ↦ a ∈ U) (powersetIn N ZFSet.omega)
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hP
  have hb {a : ZFSet.{u}} : a ∈ B ↔ a ∈ N ∧ a ⊆ ZFSet.omega ∧ a ∈ U := by
    change _ ∈ ZFSet.sep _ _ ↔ _
    rw [ZFSet.mem_sep, mem_powersetIn hw, and_assoc]
  have hwB : ZFSet.omega ∈ B := by
    refine hb.mpr ⟨hw, fun _ h ↦ h, ?_⟩
    rcases hu.ultra _ hw (fun _ h ↦ h) with h | h
    · exact h
    · obtain ⟨x, -, -, hx⟩ := hu.often _ h ∅ ZFSet.omega_zero
      exact ((ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sdiff.mp hx).1).elim
  have hinter {a b : ZFSet.{u}} (ha : a ∈ B) (hb' : b ∈ B) : a ∩ b ∈ B := by
    obtain ⟨ha, hs, ha'⟩ := hb.mp ha
    obtain ⟨hb', -, hb''⟩ := hb.mp hb'
    exact hb.mpr ⟨inter_mem ha hb', fun _ h ↦ hs (ZFSet.mem_inter.mp h).1, hu.inter _ ha' _ hb''⟩
  let F := b3FinSubsetsIn N ZFSet.omega
  have hF : F ∈ N := b3FinSubsetsIn_mem hw
  have hf {s} : s ∈ F ↔ s ∈ N ∧ s ⊆ ZFSet.omega ∧ IsFiniteIn N s := mem_b3FinSubsetsIn hw
  have hF0 : ∅ ∈ F := hf.mpr ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hc : IsCountableIn N F :=
    b3_hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (hasInjectionIn_refl hw)
  have hFB := prod_mem hF hB
  have hi := hasInjectionIn_trans hFB (prod_mem hO hO) hO (hasInjectionIn_prod_map hF hB hO hO
    (hasInjectionIn_trans hF hw hO hc (hasInjectionIn_of_subset hw hwO))
    (hasInjectionIn_trans hB hP hO (hasInjectionIn_of_subset hB ZFSet.sep_subset) hpow)) hOO
  have hz := ZFSet.pair_mem_prod.mpr ⟨hF0, hwB⟩
  obtain ⟨f, hfN, hff, hs, hz⟩ := Hechler.exists_pointed hO hFB (hwO ZFSet.omega_zero) hz
    (hasSurjectionIn_of_hasInjectionIn hFB hO hz hi)
  have get {ξ} (hξ : ξ ∈ O) : ∃ s ∈ F, ∃ a ∈ B, ZFSet.pair ξ (ZFSet.pair s a) ∈ f := by
    obtain ⟨x, hx, -⟩ := hff.2 ξ hξ
    obtain ⟨s, hs, a, ha, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
    exact ⟨s, hs, a, ha, hx⟩
  have put {s a} (hs' : s ∈ F) (ha : a ∈ B) : ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s a) ∈ f :=
    hs _ (ZFSet.pair_mem_prod.mpr ⟨hs', ha⟩)
  have uniq {ξ s a t b} (h : ZFSet.pair ξ (ZFSet.pair s a) ∈ f)
      (h' : ZFSet.pair ξ (ZFSet.pair t b) ∈ f) : s = t ∧ a = b :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ h h')
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ η ∈ O, p = ZFSet.pair ξ η ∧
    ∃ s ∈ F, ∃ a ∈ B, ∃ t ∈ F, ∃ b ∈ B, ZFSet.pair ξ (ZFSet.pair s a) ∈ f ∧
      ZFSet.pair η (ZFSet.pair t b) ∈ f ∧ t ⊆ s ∧ a ⊆ b ∧ ∀ x ∈ s, x ∉ t → x ∈ b)
    (ZFSet.prod O O)
  have hR : R ∈ N := by
    refine sep_mem' (prod_mem hO hO) ?_
    definable_terms
  have le {ξ η s t a b} (hξ : ZFSet.pair ξ (ZFSet.pair s a) ∈ f)
      (hη : ZFSet.pair η (ZFSet.pair t b) ∈ f) :
      ZFSet.pair ξ η ∈ R ↔ t ⊆ s ∧ a ⊆ b ∧ ∀ x ∈ s, x ∉ t → x ∈ b := by
    constructor
    · intro h
      obtain ⟨-, _, -, _, -, hp, _, -, _, -, _, -, _, -, h1, h2, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := uniq hξ h1
      obtain ⟨rfl, rfl⟩ := uniq hη h2
      exact h
    · intro h
      obtain ⟨hξ', h⟩ := And.intro (ZFSet.pair_mem_prod.mp (hff.1 hξ)) h
      obtain ⟨hη', htb⟩ := ZFSet.pair_mem_prod.mp (hff.1 hη)
      obtain ⟨hs, ha⟩ := ZFSet.pair_mem_prod.mp hξ'.2
      obtain ⟨ht, hb⟩ := ZFSet.pair_mem_prod.mp htb
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ'.1, hη'⟩, ξ, hξ'.1, η, hη', rfl,
        s, hs, a, ha, t, ht, b, hb, hξ, hη, h⟩
  refine ⟨R, hR, ZFSet.sep_subset, fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_,
    fun ξ hξ η hη ζ hζ h1 h2 ↦ ?_, ?_, ?_⟩
  · obtain ⟨s, -, a, -, hs⟩ := get hξ
    exact (le hs hs).mpr ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim⟩
  · obtain ⟨s, hs, a, ha, h⟩ := get hξ
    exact (le h hz).mpr ⟨ZFSet.empty_subset _, (hb.mp ha).2.1, fun _ hx _ ↦ (hf.mp hs).2.1 hx⟩
  · obtain ⟨s, -, a, -, hs⟩ := get hξ
    obtain ⟨t, -, b, -, ht⟩ := get hη
    obtain ⟨u, -, c, -, hu⟩ := get hζ
    obtain ⟨h1, h2', h3⟩ := (le hs ht).mp h1
    obtain ⟨h4, h5, h6⟩ := (le ht hu).mp h2
    refine (le hs hu).mpr ⟨fun _ h ↦ h1 (h4 h), fun _ h ↦ h5 (h2' h), fun x hx hn ↦ ?_⟩
    by_cases h : x ∈ t
    · exact h6 x h hn
    · exact h5 (h3 x hx h)
  · let C := ZFSet.sep (fun p ↦ ∃ s ∈ F, ∃ ξ ∈ O, p = ZFSet.pair s ξ ∧
        ∃ a ∈ B, ZFSet.pair ξ (ZFSet.pair s a) ∈ f) (ZFSet.prod F O)
    have hC : C ∈ N := by
      refine sep_mem' (prod_mem hF hO) ?_
      definable_terms
    have c {s ξ} (hs : s ∈ F) (hξ : ξ ∈ O) : ZFSet.pair s ξ ∈ C ↔
        ∃ a ∈ B, ZFSet.pair ξ (ZFSet.pair s a) ∈ f := by
      refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hξ⟩,
        s, hs, ξ, hξ, rfl, h⟩⟩
      obtain ⟨-, _, -, _, -, hp, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact h
    refine ⟨F, hF, hc, C, hC, fun ξ hξ ↦ ?_, fun s hs ↦ ?_,
      fun s hs ξ hξ η hη h1 h2 ↦ ?_⟩
    · obtain ⟨s, hs, h⟩ := get hξ
      exact ⟨s, hs, (c hs hξ).mpr h⟩
    · obtain ⟨ξ, hξ, h⟩ := put hs hwB
      exact ⟨ξ, hξ, (c hs hξ).mpr ⟨_, hwB, h⟩⟩
    · obtain ⟨a, ha, h1⟩ := (c hs hξ).mp h1
      obtain ⟨b, hb, h2⟩ := (c hs hη).mp h2
      obtain ⟨ζ, hζ, h3⟩ := put hs (hinter ha hb)
      exact ⟨ζ, hζ, (c hs hζ).mpr ⟨_, hinter ha hb, h3⟩,
        (le h3 h1).mpr ⟨fun _ h ↦ h, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
          fun _ h hn ↦ (hn h).elim⟩,
        (le h3 h2).mpr ⟨fun _ h ↦ h, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
          fun _ h hn ↦ (hn h).elim⟩⟩
  · let E := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ x ∈ ZFSet.omega, p = ZFSet.pair ξ x ∧
        ∃ s ∈ F, ∃ a ∈ B, ZFSet.pair ξ (ZFSet.pair s a) ∈ f ∧ x ∈ s)
        (ZFSet.prod O ZFSet.omega)
    have hE : E ∈ N := by
      refine sep_mem' (prod_mem hO hw) ?_
      definable_terms
    have e {ξ s a x} (h : ZFSet.pair ξ (ZFSet.pair s a) ∈ f) (hx : x ∈ ZFSet.omega) :
        ZFSet.pair ξ x ∈ E ↔ x ∈ s := by
      obtain ⟨hξ, hsa⟩ := ZFSet.pair_mem_prod.mp (hff.1 h)
      obtain ⟨hs, ha⟩ := ZFSet.pair_mem_prod.mp hsa
      refine ⟨fun h' ↦ ?_, fun h' ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx⟩,
        ξ, hξ, x, hx, rfl, s, hs, a, ha, h, h'⟩⟩
      obtain ⟨-, _, -, _, -, hp, _, -, _, -, h1, h2⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (uniq h h1).1.symm ▸ h2
    refine ⟨E, hE, fun ξ hξ η hη hle x hx he ↦ ?_, fun ξ hξ n hn ↦ ?_,
      fun A hA hAw ξ hξ ↦ ?_⟩
    · obtain ⟨s, -, a, -, h1⟩ := get hξ
      obtain ⟨t, -, b, -, h2⟩ := get hη
      exact (e h2 hx).mpr (((le h2 h1).mp hle).1 ((e h1 hx).mp he))
    · obtain ⟨s, hs, a, ha, h1⟩ := get hξ
      obtain ⟨x, hx, hnx, hxa⟩ := hu.often _ (hb.mp ha).2.2 n hn
      obtain ⟨hsN, hsw, hfin⟩ := hf.mp hs
      have hi : insert x s ∈ F := hf.mpr ⟨insert_mem (trans hw hx) hsN, fun y hy ↦
        (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h.symm ▸ hx) fun h ↦ hsw h,
        isFiniteIn_insert (trans hw hx) hsN hfin⟩
      obtain ⟨η, hη, h2⟩ := put hi ha
      refine ⟨η, hη, (le h2 h1).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h,
        fun y hy hn ↦ ?_⟩, x, hx, hnx, (e h2 hx).mpr (ZFSet.mem_insert _ _)⟩
      exact (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h.symm ▸ hxa) fun h ↦ (hn h).elim
    · obtain ⟨s, hs, a, ha, h1⟩ := get hξ
      obtain ⟨k, hk, hsk⟩ := b3_finSubset_omega_bounded hs
      have aux {b} (h : b ∈ B) : ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧
          ∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ x ∈ ZFSet.omega, k ∈ x →
            ZFSet.pair ζ x ∈ E → x ∈ b := by
        obtain ⟨η, hη, h2⟩ := put hs (hinter ha h)
        refine ⟨η, hη, (le h2 h1).mpr ⟨fun _ h ↦ h, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
          fun _ h hn ↦ (hn h).elim⟩, fun ζ hζ hle x hx hkx he ↦ ?_⟩
        obtain ⟨t, -, b, -, h3⟩ := get hζ
        exact (ZFSet.mem_inter.mp (((le h3 h2).mp hle).2.2 x ((e h3 hx).mp he)
          fun h ↦ ZFSet.mem_asymm hkx (hsk x h))).2
      rcases hu.ultra A hA hAw with h | h
      · obtain ⟨η, hη, hle, h⟩ := aux (hb.mpr ⟨hA, hAw, h⟩)
        exact ⟨η, hη, hle, k, hk, .inl h⟩
      · obtain ⟨η, hη, hle, h⟩ := aux (hb.mpr ⟨sdiff_mem hw hA,
          fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1, h⟩)
        exact ⟨η, hη, hle, k, hk, .inr fun ζ hζ hle x hx hkx he ↦
          (ZFSet.mem_sdiff.mp (h ζ hζ hle x hx hkx he)).2⟩

end TopologyByExample.Forcing.ShortMathias
