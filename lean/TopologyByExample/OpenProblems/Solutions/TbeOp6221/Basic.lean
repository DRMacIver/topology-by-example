/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Setup
public import Mathlib.Topology.NatEmbedding

/-!
# TBE-OP-6221: elementary properties of `τ`

T1, hyperconnected (so not T2), every compact set finite (so not compact), separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A] [DiscreteTopology A]
  (S : Setup ι A Gen)

namespace Setup

omit [AddCommGroup A] [DiscreteTopology A] in
/-- A σ-open set contained in a σ-nowhere dense set is empty. -/
theorem eq_empty_of_isOpen_subset_nwd {U N : Set (ι → A)} (hU : IsOpen U)
    (hN : IsNowhereDense N) (h : U ⊆ N) : U = ∅ :=
  subset_empty_iff.1 <| (hN : interior (closure N) = ∅) ▸
    interior_maximal (h.trans subset_closure) hU

omit [DiscreteTopology A] in
/-- A basic ρ-closed set is not everything. -/
theorem IsBasic.ne_univ [Infinite A] [Nontrivial Gen] {C : Set (ι → A)} (hC : S.IsBasic C) :
    C ≠ univ := by
  obtain ⟨T, rfl⟩ := hC
  exact S.finite_union_coset_ne_univ T

omit [DiscreteTopology A] in
/-- A proper τ-closed set is contained in `C ∪ N` with `C` basic ρ-closed and `N` nowhere
dense. -/
theorem exists_basic_of_isTauClosed {s : Set (ι → A)} (hs : S.IsTauClosed s) (hne : s ≠ univ) :
    ∃ C N : Set (ι → A), S.IsBasic C ∧ IsNowhereDense N ∧ s ⊆ C ∪ N := by
  obtain ⟨F, N, ⟨B, hB, rfl⟩, hN, rfl⟩ := hs
  rcases B.eq_empty_or_nonempty with hB0 | ⟨b, hb⟩
  · subst hB0
    exact absurd (by simp) hne
  · exact ⟨b, N, hB b hb, hN, union_subset_union_left _ (sInter_subset_of_mem hb)⟩

theorem t1 [Infinite ι] [Nontrivial A] : T1Space (Tau S) := by
  refine ⟨fun v => (S.isClosed_tau_iff).2 ?_⟩
  have : DiscreteTopology ({v} : Set (ι → A)) := (subsingleton_singleton).isDiscrete.to_subtype
  exact S.isTauClosed_of_subset_nwd (nwd_of_discrete this) subset_rfl

/-- Any two nonempty τ-open sets meet (Neumann). -/
@[nolint unusedArguments]
theorem hyperconnected [Infinite ι] [Nontrivial A] [Infinite A] [Nontrivial Gen]
    {U V : Set (Tau S)} (hU : IsOpen U) (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) :
    (U ∩ V).Nonempty := by
  classical
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  have key : ∀ W : Set (Tau S), IsOpen W → W.Nonempty → ∃ C N : Set (ι → A),
      S.IsBasic C ∧ IsNowhereDense N ∧ (Wᶜ : Set (ι → A)) ⊆ C ∪ N := by
    intro W hW hW'
    refine S.exists_basic_of_isTauClosed ((S.isClosed_tau_iff).1 hW.isClosed_compl) ?_
    intro h
    obtain ⟨w, hw⟩ := hW'
    exact (show w ∈ (Wᶜ : Set (Tau S)) from h ▸ mem_univ w) hw
  obtain ⟨C₁, N₁, hC₁, hN₁, h₁⟩ := key U hU hU'
  obtain ⟨C₂, N₂, hC₂, hN₂, h₂⟩ := key V hV hV'
  apply (hC₁.union S hC₂).ne_univ S
  have hcl : IsClosed (C₁ ∪ C₂) := (hC₁.union S hC₂).isClosed S
  have hsub : (C₁ ∪ C₂)ᶜ ⊆ N₁ ∪ N₂ := by
    intro x hx
    simp only [mem_compl_iff, mem_union, not_or] at hx
    by_cases hxU : (x : Tau S) ∈ U
    · have hxV : (x : Tau S) ∉ V := fun hxV =>
        (show x ∈ (∅ : Set (Tau S)) from hUV ▸ ⟨hxU, hxV⟩)
      rcases h₂ hxV with h | h
      · exact absurd h hx.2
      · exact Or.inr h
    · rcases h₁ hxU with h | h
      · exact absurd h hx.1
      · exact Or.inl h
  have := eq_empty_of_isOpen_subset_nwd hcl.isOpen_compl (hN₁.union hN₂) hsub
  exact compl_empty_iff.1 this

theorem not_t2 [Infinite ι] [Nontrivial A] [Infinite A] [Nontrivial Gen] : ¬ T2Space (Tau S) := by
  intro h
  have : Nontrivial (Tau S) := inferInstanceAs (Nontrivial (ι → A))
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Tau S)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  exact (S.hyperconnected hU hV ⟨x, hxU⟩ ⟨y, hyV⟩).ne_empty hUV.inter_eq

/-- Every τ-compact set is finite. -/
theorem finite_of_isCompact [Infinite ι] [Nontrivial A] {K : Set (Tau S)} (hK : IsCompact K) :
    K.Finite := by
  by_contra hKi
  let K' : Set (ι → A) := K
  have : Infinite K' := (Set.infinite_coe_iff.2 hKi)
  obtain ⟨s, hsi, hsd⟩ := exists_infinite_discreteTopology K'
  let D : Set (ι → A) := Subtype.val '' s
  have hDd : IsDiscrete D :=
    (isDiscrete_iff_discreteTopology.2 hsd).image Topology.IsInducing.subtypeVal
  have hDn : IsNowhereDense D := nwd_of_discrete hDd.to_subtype
  have hDi : D.Infinite := hsi.image Subtype.val_injective.injOn
  let DT : Set (Tau S) := D
  have hclosed : ∀ t ⊆ DT, IsClosed t := fun t ht =>
    (S.isClosed_tau_iff).2 (S.isTauClosed_of_subset_nwd hDn ht)
  have hDK : DT ⊆ K := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have hDc : IsCompact DT := hK.of_isClosed_subset (hclosed _ subset_rfl) hDK
  have hDd' : IsDiscrete DT :=
    isDiscrete_iff_forall_mem_exists_isClosed.2 fun t ht =>
      ⟨t, hclosed t ht, inter_eq_left.2 ht⟩
  exact hDi (hDc.finite hDd')

theorem not_compactSpace [Infinite ι] [Nontrivial A] : ¬ CompactSpace (Tau S) := by
  intro h
  have hf := S.finite_of_isCompact (isCompact_univ (X := Tau S))
  have : Infinite (ι → A) := inferInstance
  exact (Set.infinite_univ (α := ι → A)) hf

/-- A countable τ-dense subset exists (when `ι`, `A` are countable). -/
theorem exists_countable_dense [Countable ι] [Countable A] [Infinite A] [Nontrivial Gen] :
    ∃ D : Set (Tau S), D.Countable ∧ Dense D := by
  obtain ⟨Q, hQc, hQd⟩ := TopologicalSpace.exists_countable_dense (ι → A)
  let Q' : Set (Tau S) := Q
  refine ⟨Q', hQc, ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hU'
  obtain ⟨C, N, hC, hN, hsub⟩ := S.exists_basic_of_isTauClosed
    ((S.isClosed_tau_iff).1 hU.isClosed_compl) (by
      intro h
      obtain ⟨w, hw⟩ := hU'
      exact (show w ∈ (Uᶜ : Set (Tau S)) from h ▸ mem_univ w) hw)
  have hW : IsOpen ((C ∪ closure N)ᶜ : Set (ι → A)) :=
    ((hC.isClosed S).union isClosed_closure).isOpen_compl
  have hWne : ((C ∪ closure N)ᶜ : Set (ι → A)).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    apply hC.ne_univ S
    have h' : (Cᶜ : Set (ι → A)) ⊆ closure N := by
      intro x hx
      have : x ∈ C ∪ closure N := h ▸ mem_univ x
      exact this.resolve_left hx
    have := eq_empty_of_isOpen_subset_nwd (hC.isClosed S).isOpen_compl hN.closure h'
    exact compl_empty_iff.1 this
  obtain ⟨q, hqW, hqQ⟩ := hQd.inter_open_nonempty _ hW hWne
  refine ⟨q, ?_, hqQ⟩
  by_contra hqU
  have := hsub (show q ∈ ((Uᶜ : Set (Tau S)) : Set (ι → A)) from hqU)
  simp only [mem_compl_iff, mem_union, not_or] at hqW
  rcases this with h | h
  · exact hqW.1 h
  · exact hqW.2 (subset_closure h)

end Setup

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
