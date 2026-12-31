/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Total filling families with recurrent initial segments

Complete each partial function with natural number values. There
are only countably many finite patterns. After removing a bounded
initial segment, every pattern that occurs recurs cofinally. Copy
one of the remaining rows into the initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Filling

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f : ZFSet.{u}}

private theorem total (hf : f ∈ V) (hi : IsFunction f) (h : Fills V (aleph1In V) f) :
    ∃ g ∈ V, ZFSet.IsFunc (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega g ∧
      Fills V (aleph1In V) g := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let P (i v : ZFSet.{u}) := ∀ u ∈ ZFSet.omega, ZFSet.pair i u ∈ f → v = u
  obtain ⟨g, hg, hgf, hp⟩ := exists_selector_of_definable (prod_mem aleph1In_mem hw) hw
    (P := P) (by unfold P; zfdef) fun i _ ↦ by
      by_cases hv : ∃ v ∈ ZFSet.omega, ZFSet.pair i v ∈ f
      · obtain ⟨v, hv, hif⟩ := hv
        exact ⟨v, hv, fun u _ hm ↦ hi.2 _ _ _ hif hm⟩
      exact ⟨_, ZFSet.omega_zero, fun u hu hm ↦ (hv ⟨u, hu, hm⟩).elim⟩
  refine ⟨g, hg, hgf, fun S hS hs hu k hk ↦ ?_⟩
  obtain ⟨n, hn, hkn, hv⟩ := h S hS hs hu k hk
  refine ⟨n, hn, hkn, fun v hvn ↦ ?_⟩
  obtain ⟨ξ, hξ, he⟩ := hv v hvn
  have hm := ZFSet.pair_mem_prod.mpr ⟨hs hξ, hn⟩
  have he' := hp _ hm v (isOrdinal_omega.isTransitive _ hn hvn) he
  refine ⟨ξ, hξ, ?_⟩
  rw [← he']
  exact pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hm)

private def Matches (f a ξ : ZFSet.{u}) :=
  ∀ n ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, ZFSet.pair n v ∈ a → Val f ξ n v

private theorem cutoff (hf : f ∈ V) :
    ∃ δ ∈ aleph1In V, ∀ a ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega ZFSet.omega),
      ∀ ξ ∈ aleph1In V, ξ ∉ δ → Matches f a ξ →
        ∀ γ ∈ aleph1In V, ∃ η ∈ aleph1In V, γ ∈ η ∧ Matches f a η := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  let P (a α : ZFSet.{u}) := (∃ ξ ∈ aleph1In V, α ∈ ξ ∧ Matches f a ξ) →
    ∀ γ ∈ aleph1In V, ∃ η ∈ aleph1In V, γ ∈ η ∧ Matches f a η
  have hp : Definable2 V P := by unfold P Matches Val; zfdef
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound (finSubsetsIn_mem (prod_mem hw hw))
    (isCountableIn_finSubsetsIn (prod_mem hw hw) (isCountableIn_prod hw hw
      isCountableIn_omega isCountableIn_omega)) hp fun a _ ↦ by
        by_cases h : ∀ γ ∈ aleph1In V, ∃ η ∈ aleph1In V, γ ∈ η ∧ Matches f a η
        · exact ⟨_, omega_mem_aleph1In, fun _ ↦ h⟩
        obtain ⟨γ, hγ, hn⟩ := not_forall₂.mp h
        exact ⟨γ, hγ, fun he ↦ (hn he).elim⟩
  refine ⟨δ, hδ, fun a ha ξ hξ hx hm ↦ ?_⟩
  obtain ⟨α, hα, he⟩ := hb a ha
  have hle :=
    ((isOrdinal_aleph1In.mem hξ).mem_or_subset (isOrdinal_aleph1In.mem hδ)).resolve_left hx
  exact he ⟨ξ, hξ, hle hα, hm⟩

private theorem recurring_tail (hf : f ∈ V)
    (hi : ZFSet.IsFunc (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega f) :
    ∃ δ ∈ aleph1In V, ∀ ξ ∈ aleph1In V, ξ ∉ δ → ∀ N ∈ ZFSet.omega,
      ∀ γ ∈ aleph1In V, ∃ η ∈ aleph1In V, γ ∈ η ∧
        ∀ n ∈ N, ∀ v ∈ ZFSet.omega, Val f η n v → Val f ξ n v := by
  obtain ⟨δ, hδ, h⟩ := cutoff hf
  refine ⟨δ, hδ, fun ξ hξ hx N hN γ hγ ↦ ?_⟩
  let a := ZFSet.pairSep (fun n v ↦ Val f ξ n v) N ZFSet.omega
  have hN' := isOrdinal_omega.isTransitive _ hN
  have ha : a ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    refine mem_finSubsetsIn_of_finite (prod_mem omega_mem omega_mem) ?_ ?_
    · refine ((finite_of_mem_omega hN).image
        (fun n ↦ ZFSet.pair n (apply f (ZFSet.pair ξ n)))).subset ?_
      intro x hm
      obtain ⟨n, hn, v, -, rfl, he⟩ := ZFSet.mem_pairSep.mp hm
      exact ⟨n, hn, congrArg (ZFSet.pair n) (apply_eq_of_mem (isFunction_of_isFunc hi) he)⟩
    intro x hm
    obtain ⟨n, hn, v, hv, rfl, -⟩ := ZFSet.mem_pairSep.mp hm
    exact ZFSet.pair_mem_prod.mpr ⟨hN' hn, hv⟩
  obtain ⟨η, hη, hγη, hm⟩ := h a ha ξ hξ hx (fun _ _ _ _ hp ↦ (pair_mem_pairSep.mp hp).2.2) γ hγ
  refine ⟨η, hη, hγη, fun n hn v _ hv ↦ ?_⟩
  obtain ⟨u, hu, -⟩ := hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hN' hn⟩)
  have huw := (ZFSet.pair_mem_prod.mp (hi.1 hu)).2
  have he := hm n (hN' hn) u huw (pair_mem_pairSep.mpr ⟨hn, huw, hu⟩)
  rwa [(isFunction_of_isFunc hi).2 _ _ _ hv he]

/-- A filling family of partial functions suffices to obtain a total family with recurrence. -/
theorem Fills.exists_recurring (hf : f ∈ V) (hi : IsFunction f) (h : Fills V (aleph1In V) f) :
    ∃ g ∈ V, ZFSet.IsFunc (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega g ∧
      Fills V (aleph1In V) g ∧ Recurs (aleph1In V) g := by
  obtain ⟨g, hg, hgf, hg'⟩ := total hf hi h
  obtain ⟨δ, hδ, ht⟩ := recurring_tail hg hgf
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hδm := trans ho hδ
  classical
  let r (ξ : ZFSet.{u}) := if ξ ∈ δ then δ else ξ
  have hr (ξ) (hξ : ξ ∈ aleph1In V) : r ξ ∈ aleph1In V ∧ r ξ ∉ δ := by
    unfold r
    split
    · exact ⟨hδ, ZFSet.mem_irrefl _⟩
    exact ⟨hξ, by assumption⟩
  let P (i v : ZFSet.{u}) := ∀ ξ ∈ aleph1In V, ∀ n ∈ ZFSet.omega, i = ZFSet.pair ξ n →
    (ξ ∈ δ → Val g δ n v) ∧ (ξ ∉ δ → Val g ξ n v)
  obtain ⟨l, hl, hlf, hp⟩ := exists_selector_of_definable (prod_mem ho hw) hw (P := P)
    (by unfold P Val; zfdef) fun i hm ↦ by
      obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hm
      obtain ⟨v, hv, -⟩ := hgf.2 _ (ZFSet.pair_mem_prod.mpr ⟨(hr ξ hξ).1, hn⟩)
      refine ⟨v, (ZFSet.pair_mem_prod.mp (hgf.1 hv)).2, fun η _ k _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun h ↦ by simpa only [Val, r, ite_eq_left h] using hv,
        fun h ↦ by simpa only [Val, r, ite_eq_right h] using hv⟩
  have eqv (ξ) (hξ : ξ ∈ aleph1In V) (n) (hn : n ∈ ZFSet.omega) (v) :
      Val l ξ n v ↔ Val g (r ξ) n v := by
    have hi' := ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
    have hh := hp _ hi' ξ hξ n hn rfl
    have he : Val g (r ξ) n (apply l (ZFSet.pair ξ n)) := by
      unfold r
      split
      · exact hh.1 (by assumption)
      exact hh.2 (by assumption)
    have hm := pair_apply_mem (isFunction_of_isFunc hlf) ((dom_eq_of_isFunc hlf).symm ▸ hi')
    exact ⟨fun h ↦ (isFunction_of_isFunc hlf).2 _ _ _ hm h ▸ he,
      fun h ↦ (isFunction_of_isFunc hgf).2 _ _ _ he h ▸ hm⟩
  refine ⟨l, hl, hlf, ?_, ?_⟩
  · intro S hS hs hu k hk
    let T := ZFSet.sep (fun ξ ↦ δ ∈ ξ) S
    have hT : T ∈ V := sep_mem_of_definable (by zfdef) hS
    obtain ⟨n, hn, hkn, hv⟩ := hg' T hT (ZFSet.sep_subset.trans hs) (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, he⟩ := hu _ (union_mem_of_isOrdinal isOrdinal_aleph1In hδ hγ)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, (isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem
        (isOrdinal_aleph1In.mem (hs hξ)) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) he⟩,
        (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem (hs hξ))
          (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) he⟩) k hk
    refine ⟨n, hn, hkn, fun v hvn ↦ ?_⟩
    obtain ⟨ξ, hξ, he⟩ := hv v hvn
    obtain ⟨hξ, hd⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨ξ, hξ, (eqv ξ (hs hξ) n hn v).mpr ?_⟩
    simpa only [r, ite_eq_right (ZFSet.mem_asymm hd)] using he
  intro ξ hξ N hN γ hγ
  obtain ⟨η, hη, he, hr'⟩ := ht _ (hr ξ hξ).1 (hr ξ hξ).2 N hN _
    (union_mem_of_isOrdinal isOrdinal_aleph1In hδ hγ)
  have hd := (isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hη)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) he
  refine ⟨η, hη, (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem (isOrdinal_aleph1In.mem hη)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) he, fun n hn v hv hval ↦ ?_⟩
  have hn' := isOrdinal_omega.isTransitive _ hN hn
  apply (eqv ξ hξ n hn' v).mpr
  apply hr' n hn v hv
  simpa only [r, ite_eq_right (ZFSet.mem_asymm hd)] using (eqv η hη n hn' v).mp hval

end TopologyByExample.Forcing.Filling
