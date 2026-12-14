/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions

/-!
# Wave-2 ZFC obstructions for Lipham spaces

Two further ZFC obstruction theorems built on the hyperconnectedness of locally connected
$T_1$ nondegenerate biconnected spaces:

* `separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected`: every locally
  connected, $T_1$, nondegenerate, biconnected space with a countable dispersion set is separable
  (the countable dispersion set must be dense, since any nonempty open subset of its complement
  would be dense, connected, and nondegenerate).
* `not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected`: every separable, locally
  connected, Lindelöf, $T_1$, nondegenerate, biconnected space fails to be countable dense
  homogeneous (dropping the homogeneity hypothesis from the wave-1 result).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every locally connected, $T_1$, nondegenerate, biconnected space with a countable dispersion
set is separable. -/
theorem separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : SeparableSpace X := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hDcnt, hDtd⟩ := ‹HasCountableDispersionSet X›
  refine ⟨⟨D, hDcnt, ?_⟩⟩
  rw [dense_iff_closure_eq]
  by_contra hne
  have hUne : (closure D)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hne hemp
  have hUo : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hUdense : Dense (closure D)ᶜ := hUo.dense hUne
  have hUconn : IsPreconnected (closure D)ᶜ := isPreconnected_of_dense_of_preirreducible hUdense
  have hUsub : (closure D)ᶜ ⊆ Dᶜ := compl_subset_compl.mpr subset_closure
  have hUss : (closure D)ᶜ.Subsingleton := hDtd _ hUsub hUconn
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨x, hxU⟩ := hUne
  have hopen_sing : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = (closure D)ᶜ := by
      ext y; exact ⟨fun hy ↦ hy ▸ hxU, fun hy ↦ hUss hy hxU⟩
    exact heq ▸ hUo
  have huniv : ({x} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen_sing⟩).resolve_left (singleton_nonempty x).ne_empty
  have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
  have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- Every separable, locally connected, Lindelöf, $T_1$, nondegenerate, biconnected space is not
countable dense homogeneous. -/
theorem not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  -- Obtain a nonempty countable open subset `U` (which is automatically dense).
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hDc_not_dense : ¬ Dense Dᶜ := fun hDc ↦ by
    have hAc := isPreconnected_of_dense_of_preirreducible hDdense
    have hAcc := isPreconnected_of_dense_of_preirreducible hDc
    rcases BiconnectedSpace.partition_subsingleton D Dᶜ hAc hAcc
        disjoint_compl_right (union_compl_self D) with hDs | hDcs
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxD⟩ := hDdense.nonempty
      have hDc_eq : Dᶜ = {x}ᶜ := by
        ext y; simp only [mem_compl_iff, mem_singleton_iff]
        exact ⟨fun hy h ↦ hy (h ▸ hxD), fun h hy ↦ h (hDs hy hxD)⟩
      have hopen : IsOpen ({x} : Set X) := by
        -- `D = {x}` is dense in a T1 space, so `{x}ᶜ` is empty, contradicting nontriviality
        have : closure D = {x} := by
          have : D = {x} := by ext y; exact ⟨fun hy ↦ hDs hy hxD, fun hy ↦ hy ▸ hxD⟩
          rw [this, isClosed_singleton.closure_eq]
        rw [hDdense.closure_eq] at this
        have ha : a ∈ ({x} : Set X) := this ▸ trivial
        have hb : b ∈ ({x} : Set X) := this ▸ trivial
        exact (hab (ha.trans hb.symm)).elim
      exact (hab (by
        have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left
          (singleton_nonempty x).ne_empty
        have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
        have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
        exact ha.trans hb.symm))
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxDc⟩ := hDc.nonempty
      have : closure Dᶜ = {x} := by
        have : Dᶜ = {x} := by ext y; exact ⟨fun hy ↦ hDcs hy hxDc, fun hy ↦ hy ▸ hxDc⟩
        rw [this, isClosed_singleton.closure_eq]
      rw [hDc.closure_eq] at this
      have ha : a ∈ ({x} : Set X) := this ▸ trivial
      have hb : b ∈ ({x} : Set X) := this ▸ trivial
      exact hab (ha.trans hb.symm)
  rw [dense_iff_closure_eq] at hDc_not_dense
  let U : Set X := (closure Dᶜ)ᶜ
  have hUo : IsOpen U := isClosed_closure.isOpen_compl
  have hUne : U.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hDc_not_dense hemp
  have hUcnt : U.Countable := hDcnt.mono fun x hx ↦ by by_contra hxD; exact hx (subset_closure hxD)
  have hUdense : Dense U := hUo.dense hUne
  -- For every `x : X`, CDH maps the open set `U` onto `insert x U`, so `insert x U` is open!
  have hopen_ins (x : X) : IsOpen (insert x U) := by
    obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out U (insert x U)
      hUcnt hUdense (hUcnt.insert x) (hUdense.mono (subset_insert x U))
    exact he ▸ e.isOpenMap U hUo
  have hcov : Set.univ ⊆ ⋃ x : X, insert x U := fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_insert x U⟩
  obtain ⟨t, htcnt, htcov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X)) (fun x ↦ insert x U)
      hopen_ins hcov
  have huniv_cnt : (Set.univ : Set X).Countable :=
    (htcnt.biUnion fun x _ ↦ hUcnt.insert x).mono htcov
  have : Countable X := Set.countable_univ_iff.mp huniv_cnt
  -- A countable crowded T1 space is never CDH (`univ` vs `{x₀}ᶜ`).
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hd_compl : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    by_contra hemp
    have hVsub : V ⊆ {x₀} := fun y hyV ↦ by
      by_contra hne
      exact hemp ⟨y, hyV, hne⟩
    have hVeq : V = {x₀} := by
      obtain ⟨y, hyV⟩ := hVne
      have hy0 : y = x₀ := hVsub hyV
      ext z; exact ⟨fun hz ↦ hVsub hz, fun hz ↦ hz ▸ hy0 ▸ hyV⟩
    have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hVeq ▸ hVo⟩).resolve_left
      (singleton_nonempty x₀).ne_empty
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have ha : a ∈ ({x₀} : Set X) := huniv ▸ trivial
    have hb : b ∈ ({x₀} : Set X) := huniv ▸ trivial
    exact hab (ha.trans hb.symm)
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x₀}ᶜ : Set X)
    (Set.to_countable _) dense_univ (Set.to_countable _) hd_compl
  have : x₀ ∈ ({x₀}ᶜ : Set X) := by
    rw [← he]; exact ⟨e.symm x₀, trivial, e.apply_symm_apply x₀⟩
  exact this rfl

end TopologyByExample
