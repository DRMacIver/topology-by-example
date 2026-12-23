/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.DifferentStage
public import TopologyByExample.Forcing.CompactnessFails.Levels
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.CompactnessFails.Levels

/-!
# Covering the Cantor space by nowhere dense trees

* `DifferentStage.exists_strings`: a stage adds a set of finite sequences of zeros and ones which is
  dense, such that every point of the model has only finitely many initial segments in it.
* `IsLevels.meagreCoveringEqAleph1In`: if a model is the union of `ω₁` levels and there is such a
  set over each of them, then `cov(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel CanjarIteration PartitionTight PartitionForcing

/-- The set `x` of finite sequences is dense, and every point of `V` has only finitely many initial
segments in `x`. -/
@[expose] def Avoids (V : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  (∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ x, s ⊆ t ∧ n ⊆ dom t) ∧
    ∀ c ∈ V, ZFSet.IsFunc ZFSet.omega (zfNat 2) c → ∃ n ∈ ZFSet.omega.{u}, ∀ t ∈ x, n ⊆ dom t →
      ¬ t ⊆ c

/-- The domain of a term is a term. -/
private theorem term_dom {N : Set ZFSet.{u}} [TransitiveModel N]
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) : Term N (fun ρ ↦ dom (t ρ)) := by
  refine Term.map₂ (f := fun x _ ↦ dom x) ?_ (fun _ hx _ _ ↦ dom_mem hx) ht ht
  have h : DefinablePred N (fun ρ ↦ (∀ z ∈ ρ 0, z ∈ dom (ρ 1)) ∧
      ∀ z ∈ N, z ∈ dom (ρ 1) → z ∈ ρ 0) :=
    definable_and (Term.ball (Term.var 0) (Term.inDom (Term.var 0) (Term.var 2)))
      (definable_all (definable_imp (Term.inDom (Term.var 0) (Term.var 2))
        (Term.in_ (Term.var 0) (Term.var 1))))
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · exact subset_antisymm (fun z hz ↦ h.1 z hz) fun z hz ↦
      h.2 z (trans (dom_mem (hρ 1)) hz) hz
  · change ρ 0 = dom (ρ 1) at h
    exact ⟨fun _ hz ↦ h ▸ hz, fun _ _ hz ↦ h ▸ hz⟩

section Rich

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem dom_toSet (l : Str) : dom (toSet.{u} l) = zfNat l.length :=
  dom_eq_of_isFunc (isFunc_toSet l)

omit [TransitiveModel N] in
/-- The codes of long extensions of a finite sequence form a rich relation. -/
private theorem rich_extensions {j s n L : ZFSet.{u}}
    (hj : ZFSet.IsFunc rndBinSeqs ZFSet.omega j)
    (hji : ∀ x₁ ∈ rndBinSeqs.{u}, ∀ x₂ ∈ rndBinSeqs.{u}, ∀ y ∈ ZFSet.omega.{u},
      ZFSet.pair x₁ y ∈ j → ZFSet.pair x₂ y ∈ j → x₁ = x₂)
    (hs : s ∈ rndBinSeqs.{u}) (hn : n ∈ ZFSet.omega.{u})
    (hL : ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, n ⊆ a → ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
      dom t = a → ZFSet.pair t k ∈ j → ZFSet.pair a k ∈ L) : Rich N L := by
  intro m hm
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s, rfl⟩ := exists_toSet hs
  let t (i : Fin (m + 1)) : Str :=
    s ++ (List.replicate i.val false ++ true :: List.replicate (m + n - i.val) false)
  have htl (i : Fin (m + 1)) : (t i).length = s.length + (m + n + 1) := by
    simp only [t, List.length_append, List.length_replicate, List.length_cons]
    omega
  have hti : Function.Injective t := by
    intro i i' h
    have h := List.append_cancel_left h
    ext
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have h' := congrArg (fun l : List Bool ↦ l[i.val]?) h
      simp [List.getElem?_append, hlt] at h'
    · have h' := congrArg (fun l : List Bool ↦ l[i'.val]?) h
      simp [List.getElem?_append, hlt] at h'
  have hval (i : Fin (m + 1)) : ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (toSet (t i)) k ∈ j := by
    obtain ⟨k, hk, -⟩ := hj.2 _ (toSet_mem (t i))
    exact ⟨k, (ZFSet.pair_mem_prod.mp (hj.1 hk)).2, hk⟩
  choose k hkω hk using hval
  refine ⟨_, zfNat_mem_omega (s.length + (m + n + 1)), zfNat_subset_iff.mpr (by omega),
    fun p _ hp ↦ ?_⟩
  by_contra! hno
  have hall (i : Fin (m + 1)) : ∃ l : Fin m, ZFSet.pair (zfNat l.val) (k i) ∈ p := by
    obtain ⟨l, hl, hlp⟩ := hno (k i) (hkω i) (hL _ (zfNat_mem_omega _) _ (hkω i)
      (zfNat_subset_iff.mpr (by omega)) _ (toSet_mem (t i))
        (toSet_subset.mpr (List.prefix_append _ _)) ((dom_toSet _).trans (by rw [htl])) (hk i))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm hl)
    exact ⟨⟨l, zfNat_mem_iff.mp hl⟩, hlp⟩
  choose l hl using hall
  have hlinj : Function.Injective l := fun i i' h ↦ by
    have h1 := hp _ (zfNat_mem_omega _) _ (hkω i) _ (hkω i') (hl i) (h ▸ hl i')
    exact hti (toSet_injective (hji _ (toSet_mem _) _ (toSet_mem _) _ (hkω i) (hk i)
      (h1 ▸ hk i')))
  simpa using Fintype.card_le_of_injective l hlinj

variable {K : Set ZFSet.{u}} [TransitiveModel K] {O Q B R H : ZFSet.{u}}

/-- A stage adds a dense set of finite sequences which contains only finitely many initial segments
of each point of the model. -/
theorem _root_.TopologyByExample.Forcing.DifferentStage.exists_strings
    (h : DifferentStage N O ZFSet.omega Q B R) (hO : O ∈ N)
    (hR : R ∈ N) (hNK : N ⊆ K) (hH : GenericSet N K O R H) :
    ∃ x ∈ K, x ⊆ rndBinSeqs ∧ Avoids N x := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hωK : ZFSet.omega.{u} ∈ K := omega_mem
  have hQK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  obtain ⟨j, hj, hjf, hji⟩ := isCountableIn_rndBinSeqs (M := N)
  have hjK := hNK hj
  obtain ⟨y, hy, -, hmeet, hfin⟩ := h.exists_different hO hR hNK hH
  let x := ZFSet.sep (fun t ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, dom t ⊆ a ∧
    a ⊆ dom t ∧ ZFSet.pair t k ∈ j ∧ ZFSet.pair a k ∈ y) rndBinSeqs
  have hx : x ∈ K := by
    refine sep_mem' hQK ?_
    definable_terms
    all_goals exact term_dom (Term.var _)
  refine ⟨x, hx, ZFSet.sep_subset, fun s hs n hn ↦ ?_, fun c hc hcf ↦ ?_⟩
  · have hsN := trans hQ hs
    have hnN := trans hω hn
    let L := ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair a k ∧
      n ⊆ a ∧ ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ dom t ⊆ a ∧ a ⊆ dom t ∧ ZFSet.pair t k ∈ j)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hL : L ∈ N := by
      refine sep_mem' (prod_mem hω hω) ?_
      definable_terms
      all_goals exact term_dom (Term.var _)
    obtain ⟨a, ha, k, hk, hakL, haky⟩ := hmeet L hL (rich_extensions hjf hji hs hn
      fun a ha k hk hna t ht hst hta htk ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩, a,
        ha, k, hk, rfl, hna, t, ht, hst,
          hta.subset, hta.symm.subset, htk⟩)
    obtain ⟨-, a', -, k', -, he, hna, t, ht, hst, hta, hta', htk⟩ :=
      ZFSet.mem_sep.mp hakL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, a, ha, k, hk, hta, hta', htk, haky⟩, hst,
      fun _ h ↦ hta' (hna h)⟩
  · let p := ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair a k ∧
      ∃ t ∈ rndBinSeqs.{u}, t ⊆ c ∧ dom t ⊆ a ∧ a ⊆ dom t ∧ ZFSet.pair t k ∈ j)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hp : p ∈ N := by
      refine sep_mem' (prod_mem hω hω) ?_
      definable_terms
      all_goals exact term_dom (Term.var _)
    have hpm {a k : ZFSet.{u}} (h : ZFSet.pair a k ∈ p) : ∃ t ∈ rndBinSeqs.{u}, t ⊆ c ∧
        dom t = a ∧ ZFSet.pair t k ∈ j := by
      obtain ⟨-, a', -, k', -, he, t, ht, htc, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨t, ht, htc, subset_antisymm h1 h2, h3⟩
    have hle {t t' : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (htc : t ⊆ c) (htc' : t' ⊆ c)
        (hd : dom t = dom t') : t ⊆ t' := fun z hz ↦ by
      obtain ⟨m, -, htf⟩ := mem_finSeqs.mp ht
      obtain ⟨i, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
      obtain ⟨b', hb'⟩ := mem_dom.mp (hd ▸ mem_dom.mpr ⟨b, hz⟩)
      rwa [(isFunction_of_isFunc hcf).2 _ _ _ (htc hz) (htc' hb')]
    obtain ⟨n, hn, h⟩ := hfin p hp fun a _ k _ l _ h1 h2 ↦ by
      obtain ⟨t, ht, htc, hta, htk⟩ := hpm h1
      obtain ⟨t', ht', htc', hta', htk'⟩ := hpm h2
      obtain rfl : t = t' := subset_antisymm (hle ht htc htc' (hta.trans hta'.symm))
        (hle ht' htc' htc (hta'.trans hta.symm))
      exact (isFunction_of_isFunc hjf).2 _ _ _ htk htk'
    refine ⟨n, hn, fun t ht hnt htc ↦ ?_⟩
    obtain ⟨htB, a, ha, k, hk, hta, hta', htk, haky⟩ := ZFSet.mem_sep.mp ht
    exact h a ha (fun _ h ↦ hta (hnt h)) k hk haky
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩, a, ha, k, hk, rfl, t, htB,
        htc, hta, hta', htk⟩)

end Rich

variable {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
  {V : ZFSet.{u} → Set ZFSet.{u}}

/-- If over each level there is a dense set of finite sequences with finitely many initial segments
of each point of the level, then `cov(ℳ) = ℵ₁`. -/
theorem IsLevels.meagreCoveringEqAleph1In (hV : IsLevels N₀ N V)
    (hx : ∀ β ∈ aleph1In N, ∃ x ∈ N, x ⊆ rndBinSeqs ∧ Avoids (V β) x) :
    MeagreCoveringEqAleph1In N := by
  have h1 := aleph1In_mem (M := N)
  have hQ := rndBinSeqs_mem (M := N)
  have hP := powersetIn_mem hQ
  have hω := omega_mem (M := N)
  have hC := cantorRealsIn_mem (M := N)
  have h2ω : ∀ {c : ZFSet.{u}}, ZFSet.IsFunc ZFSet.omega (zfNat 2) c →
      c ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun hc z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  obtain ⟨S, hS, hSV⟩ := hV.level _ (prod_mem omega_mem omega_mem) isCountableIn_prod_omega
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (I := aleph1In N)
    (B := powersetIn N rndBinSeqs) (P := fun β x ↦
      (∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ x, s ⊆ t ∧ n ⊆ dom t) ∧
      ∀ c ∈ cantorRealsIn N, ZFSet.pair β c ∈ S → ∃ n ∈ ZFSet.omega.{u}, ∀ t ∈ x, n ⊆ dom t →
        ¬ t ⊆ c) h1 hP (by
      unfold Definable2
      definable_terms
      all_goals exact term_dom (Term.var _)) fun β hβ ↦ by
        obtain ⟨x, hxN, hxs, hx1, hx2⟩ := hx β hβ
        refine ⟨x, (mem_powersetIn hQ).mpr ⟨hxN, hxs⟩, hx1, fun c hc hcS ↦ ?_⟩
        have hcf := (mem_cantorRealsIn.mp hc).2
        exact hx2 c ((hSV β hβ c (h2ω hcf)).mp hcS) hcf
  have hFp {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) : ZFSet.pair β (apply F β) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf ▸ hβ)
  let I := ZFSet.prod (aleph1In N) ZFSet.omega
  have hI : I ∈ N := prod_mem h1 hω
  obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable (I := I) (B := powersetIn N rndBinSeqs)
    (P := fun i T ↦ ∃ β ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, i = ZFSet.pair β n ∧
      ∃ x ∈ powersetIn N rndBinSeqs, ZFSet.pair β x ∈ F ∧ (∀ s ∈ T, ∀ t ∈ x, n ⊆ dom t → ¬ t ⊆ s) ∧
        ∀ s ∈ rndBinSeqs.{u}, (∀ t ∈ x, n ⊆ dom t → ¬ t ⊆ s) → s ∈ T) hI hP (by
      unfold Definable2
      definable_terms
      all_goals exact term_dom (Term.var _)) fun i hi ↦ by
        obtain ⟨β, hβ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
        have hxP := apply_mem_codomain hFf hβ
        have hxN := trans hP hxP
        have hnN := trans hω hn
        let x := apply F β
        let T := ZFSet.sep (fun s ↦ ∀ t ∈ x, n ⊆ dom t → ¬ t ⊆ s) rndBinSeqs
        have hT : T ∈ N := by
          refine sep_mem' hQ ?_
          definable_terms
          exact term_dom (Term.var _)
        exact ⟨T, (mem_powersetIn hQ).mpr ⟨hT, ZFSet.sep_subset⟩, β, hβ, n, hn, rfl, x, hxP, hFp hβ,
          fun s hs ↦ (ZFSet.mem_sep.mp hs).2, fun s hs h ↦ ZFSet.mem_sep.mpr ⟨hs, h⟩⟩
  have key {β n : ZFSet.{u}} (hβ : β ∈ aleph1In N) (hn : n ∈ ZFSet.omega.{u}) (s : ZFSet.{u})
      (hs : s ∈ rndBinSeqs.{u}) : s ∈ apply E (ZFSet.pair β n) ↔
        ∀ t ∈ apply F β, n ⊆ dom t → ¬ t ⊆ s := by
    obtain ⟨β', -, n', -, he, x, -, hx, h1, h2⟩ := hEs _ (ZFSet.pair_mem_prod.mpr ⟨hβ, hn⟩)
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he
    subst h3 h4
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hx]
    exact ⟨h1 s, h2 s hs⟩
  have hr := ran_mem hE
  have hmem {i : ZFSet.{u}} (hi : i ∈ I) : apply E i ∈ ran E :=
    mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hEf) (dom_eq_of_isFunc hEf ▸ hi)⟩
  have hri : HasInjectionIn N (ran E) (aleph1In N) := by
    refine hasInjectionIn_trans hr hI h1 (hasInjectionIn_of_hasSurjectionIn hr hI
      ⟨E, hE, ⟨fun z hz ↦ ?_, hEf.2⟩, fun y hy ↦ ?_⟩) ?_
    · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hEf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hEf.1 hx)).1, hx⟩
    · exact hasInjectionIn_trans hI (prod_mem h1 h1) h1
        (hasInjectionIn_of_subset hI fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_alephNatIn 1 hb⟩)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  refine ⟨ran E, hr, hri, fun T hT ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hT
    obtain ⟨hiI, hTP⟩ := ZFSet.pair_mem_prod.mp (hEf.1 hi)
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hEf) hi
    obtain ⟨β, hβ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hiI
    refine ⟨((mem_powersetIn hQ).mp hTP).2, fun s hs ↦ ?_⟩
    obtain ⟨t, ht, hst, hnt⟩ := (h β hβ).1 s hs n hn
    have htB := ((mem_powersetIn hQ).mp (apply_mem_codomain hFf hβ)).2 ht
    exact ⟨t, htB, hst, fun htT ↦ (key hβ hn t htB).mp htT t ht hnt fun _ h ↦ h⟩
  · obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    obtain ⟨β, hβ, hcβ⟩ := hV.cover _ (prod_mem omega_mem omega_mem) isCountableIn_prod_omega c hcN
      (h2ω hcf)
    obtain ⟨n, hn, hno⟩ := (h β hβ).2 c hc ((hSV β hβ c (h2ω hcf)).mpr hcβ)
    exact ⟨_, hmem (ZFSet.pair_mem_prod.mpr ⟨hβ, hn⟩), fun s hs hsc ↦ (key hβ hn s hs).mpr
      fun t ht hnt hts ↦ hno t ht hnt fun _ h ↦ hsc (hts h)⟩

end TopologyByExample.Forcing.CompactnessFails
