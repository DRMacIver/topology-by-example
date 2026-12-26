/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.Kinds
public import TopologyByExample.Forcing.CoveredNodes.Limit
import TopologyByExample.Forcing.PnRows.Kill
import TopologyByExample.Forcing.PnRows.CentredStep
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Iterations with four kinds of iterands

Let `S` be a set of nodes in a model of the generalised continuum hypothesis, and suppose that the
extensions which keep the nodes allow the thinning of families of finite sets. We construct finite
support iterations of length `ω₂` with the four kinds of iterands of `IsKind`, such that all stages
have the property of centred families in extensions which keep the nodes. Each name for a relation
is listed at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}}

/-- Each condition has an extension which decides whether a named relation is a Souslin order. -/
private theorem exists_decides_souslin (B : Book M) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {F₀ p : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hp : p ∈ (B.poset (B.index_lt hα)).P) :
    ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
      ((∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, p' ∈ K →
          IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
            (B.listed (B.index_lt hα) F₀ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, p' ∈ K →
          ¬ IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
            (B.listed (B.index_lt hα) F₀ K)) := by
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := IsSouslinOrder T (ρ 2) (ρ 1)
  have hΨ : PureFormula Ψ := pureFormula_isSouslinOrder 2 1
  have hc := empty_mem M.carrier
  obtain ⟨Y, -, -, hY⟩ := B.exists_forcingSet hα hΨ hF₀ hF₀ hc
  obtain ⟨Z, -, -, hZ⟩ := B.exists_forcingSet hα hΨ.not hF₀ hF₀ hc
  obtain ⟨K, hK, hpK⟩ := exists_generic M _ hp
  by_cases h : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
      (B.listed (B.index_lt hα) F₀ K)
  · obtain ⟨q, hq, hqY⟩ := (hY K hK).mp h
    obtain ⟨r, -, hrp, hrq⟩ := hK.directed hpK hq
    exact ⟨r, hrp, .inl fun K' hK' hr ↦ (hY K' hK').mpr ⟨q, hK'.upward hr hrq.mem_right hrq, hqY⟩⟩
  · obtain ⟨q, hq, hqZ⟩ := (hZ K hK).mp h
    obtain ⟨r, -, hrp, hrq⟩ := hK.directed hpK hq
    exact ⟨r, hrp, .inr fun K' hK' hr ↦ (hZ K' hK').mpr ⟨q, hK'.upward hr hrq.mem_right hrq, hqZ⟩⟩

/-- **Iterations with four kinds of iterands.** All stages have the property of centred families,
all iterands are of the kinds described by `IsKind`, and each name for a relation is listed at
arbitrarily late stages. -/
theorem exists_kind_book {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) (hN : IsThinning M (NodeClass M S)) {A B₀ m : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hB : B₀ ∈ M.carrier) (hm : m ∈ M.carrier) :
    ∃ B : Book M,
      (∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα)) ∧
      (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
            (B.listed (B.index_lt hα) F K)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
            IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
              (B.listed (B.index_lt hα) F K) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨Ψ, hΨ, he⟩ := exists_kind_formula M A B₀ m
  obtain ⟨Ch, hCh, hChP⟩ := exists_definable_nodes hS
  have hcp := kindParams_mem hA hB hm
  have hlm (B : Book M) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      B.listed (B.index_lt hα) F K ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have he (B : Book M) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    he (M.extend _ hK).carrier R (B.listed (B.index_lt hα) F K)
      (subset_genericExtension _ hK.one_mem hB) (hlm B hα hF K hK)
  obtain ⟨B, h1, h2, h3⟩ := exists_centred_companions_of_succ hS hGCH hΨ hcp
    fun B α hα hb F₀ hF₀ ↦ by
      have hP : HasCentred M (NodeClass M S) (B.poset (B.index_lt hα)) :=
        hb α (ZFSet.mem_insert _ _)
      obtain ⟨B', h1, -, h2, h3⟩ := exists_next_of_dense hCh hChP B hα hΨ hcp hF₀ fun p hp ↦ by
        obtain ⟨p', hp', h | h⟩ := exists_decides_souslin B hα hF₀ hp
        · obtain ⟨q, hq, B', h1, h2, h3, h4⟩ := exists_next_destroys hN B hα hP hF₀ ∅
            (ForcingPoset.Le.mem_left (poset := B.poset (B.index_lt hα)) hp')
          have hPe : B'.poset (B'.index_lt hα) = B.poset (B.index_lt hα) :=
            Book.poset_congr (B.index_lt hα) h1
          refine ⟨q, (B.poset (B.index_lt hα)).le_trans hq hp', B', h1, h2, fun K hK hqK ↦ ?_, h4⟩
          have hs : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
              (B'.listed (B'.index_lt hα) F₀ K) := by
            have hK' : IsGeneric (B.poset (B.index_lt hα)) K := hPe ▸ hK
            have h := h K hK' (hK'.upward hqK
              (ForcingPoset.Le.mem_right (poset := B.poset (B.index_lt hα)) hq) hq)
            unfold Book.listed at h ⊢
            simp only [hPe]
            exact h
          refine (he B' hα hF₀ K hK _).mpr ⟨?_, (B'.good_iff hα).mp h2 K hK, fun _ ↦ h3 K hK hqK,
            fun h ↦ (h hs).elim, fun h ↦ (h hs).elim, fun h ↦ (h hs).elim⟩
          unfold Book.rel fsEvalRel
          exact ZFSet.sep_subset
        · refine ⟨p', hp', exists_next_centred B hα hP hΨ hF₀ hcp fun K hK hpK ↦ ?_⟩
          obtain ⟨e1, hCH'⟩ := FSBook.stage_ch M B.mem B.func hCH hα hK
          have h := h K hK hpK
          have hx := exists_centred_kind (A := A) (m := m) hCH'
            (subset_genericExtension _ hK.one_mem hB) (hlm B hα hF₀ K hK) (e1.symm ▸ h)
          rw [e1] at hx
          obtain ⟨R, hR, hc, hk⟩ := hx
          exact ⟨R, hR, hc, (he B hα hF₀ K hK R).mpr hk⟩
      exact ⟨B', h1, h2, h3⟩
  have h2' (α) (hα : α ∈ aleph2In M.carrier) : ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        IsKind (M.extend _ hK).carrier A B₀ m (aleph1In M.carrier) (B.rel hα K)
          (B.listed (B.index_lt hα) F K) := by
    obtain ⟨F, hF, h⟩ := h2 α hα
    exact ⟨F, hF, fun K hK ↦ (he B hα hF K hK _).mp (h K hK)⟩
  refine ⟨B, h1, fun α hα ↦ ?_, h2', fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨F, -, h⟩ := h2' α hα
    exact (B.good_iff hα).mpr fun K hK ↦ (h K hK).ccc
  · obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (he B hα hF K hK _).mp (h K hK)⟩

section Names

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem cnt_of_finite {a : ZFSet.{u}} (h : a ∈ N) (hf : IsFiniteIn N a)
    (hs : a ⊆ fsDomain N (aleph2In N)) : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) :=
  (mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mpr ⟨h, hs, isCountableIn_of_isFiniteIn h hf⟩

private theorem cnt_singleton : {∅} ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) := by
  refine cnt_of_finite (singleton_mem (empty_mem N)) ?_ fun x hx ↦ ?_
  · exact isFiniteIn_insert (empty_mem N) (empty_mem N) isFiniteIn_empty
  · rw [ZFSet.mem_singleton.mp hx]
    exact empty_mem_fsDomain aleph2In_mem

private theorem isFunction_nice {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders N) : IsFunction F :=
  isFunction_of_isFunc ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hF).2

end Names

/-- Each relation of the ground model has a name whose value does not depend on the filter. -/
theorem exists_constant_name {m : ZFSet.{u}} (hm : m ∈ M.carrier)
    (hs : m ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ (B : Book M) (α : ZFSet.{u}) (hα : B.Index α) (K),
      IsGeneric (B.poset hα) K → B.listed hα F K = m := by
  have hO := prod_mem (aleph1In_mem (M := M.carrier)) aleph1In_mem
  have hC := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M.carrier)))
  have h0 := empty_mem M.carrier
  have h0C : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) :=
    cnt_of_finite h0 isFiniteIn_empty (ZFSet.empty_subset _)
  have h1C := cnt_singleton (N := M.carrier)
  have h1 := trans hC h1C
  let F := ZFSet.pairSep (fun z v ↦ z ∈ m ∧ v = {∅} ∨ z ∉ m ∧ v = ∅)
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))
  have hFm {z v : ZFSet.{u}} : ZFSet.pair z v ∈ F ↔ z ∈ ZFSet.prod (aleph1In M.carrier)
      (aleph1In M.carrier) ∧ v ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) ∧
        (z ∈ m ∧ v = {∅} ∨ z ∉ m ∧ v = ∅) := Filling.pair_mem_pairSep
  have hF : F ∈ fsNicePreorders M.carrier := by
    refine (mem_funsIn hO hC).mpr ⟨pairSep_mem ((((PureDelta0.mem 0 2).and
      (PureDelta0.eq 1 3)).or ((PureDelta0.mem 0 2).not.and (PureDelta0.isEmpty 1))).toDefinable2
        (M := M.carrier) [m, {∅}] (by simp [hm, h1]) |>.of_iff fun _ _ ↦ Iff.rfl) hO hC,
          Filling.pairSep_subset, fun z hz ↦ ?_⟩
    by_cases h : z ∈ m
    · refine ⟨{∅}, hFm.mpr ⟨hz, h1C, .inl ⟨h, rfl⟩⟩, fun v hv ↦ ?_⟩
      obtain ⟨-, -, h' | h'⟩ := hFm.mp hv
      exacts [h'.2, (h'.1 h).elim]
    · refine ⟨∅, hFm.mpr ⟨hz, h0C, .inr ⟨h, rfl⟩⟩, fun v hv ↦ ?_⟩
      obtain ⟨-, -, h' | h'⟩ := hFm.mp hv
      exacts [(h h'.1).elim, h'.2]
  have hFi := isFunction_nice hF
  refine ⟨F, hF, fun B α hα K hK ↦ ZFSet.ext fun z ↦ ?_⟩
  unfold Book.listed fsEvalRel
  refine ZFSet.mem_sep.trans ⟨fun ⟨hz, t, ht, _⟩ ↦ ?_, fun hz ↦ ⟨hs hz, ∅, ?_, ?_⟩⟩
  · by_contra h
    rw [apply_eq_of_mem hFi (hFm.mpr ⟨hz, h0C, .inr ⟨h, rfl⟩⟩)] at ht
    exact ZFSet.notMem_empty _ ht
  · rw [apply_eq_of_mem hFi (hFm.mpr ⟨hs hz, h1C, .inl ⟨hz, rfl⟩⟩)]
    exact ZFSet.mem_singleton.mpr rfl
  · exact (mem_genericSet hK.subset).mpr hK.one_mem

assert_standard_axioms exists_kind_book
assert_standard_axioms exists_constant_name

end TopologyByExample.Forcing.PnRows
