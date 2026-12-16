/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.GridProperties

/-!
# Curated-100 pruning pass 3 theorems

Four elementary implications resolving high-leverage curated-100 size-3 clusters:

* `TopologyByExample.firstCountable_pSpace_alexandrovDiscrete`: every first-countable P-space is
  Alexandrov.
* `TopologyByExample.firstCountable_pSpace_locallyCompactSpace`: every first-countable P-space is
  locally compact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact`: every
  first-countable space with no nontrivial convergent sequence is anticompact.
* `TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov`: every
  first-countable space with no nontrivial convergent sequence is Alexandrov.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. First-countable P-spaces are Alexandrov and locally compact -/

/-- Every first-countable P-space is Alexandrov. -/
theorem firstCountable_pSpace_alexandrovDiscrete {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨u, hbasis, _⟩ := exists_antitone_basis (𝓝 x)
  have hopen_n : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ u n := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact ⟨V, hVo, hxV, hVu⟩
  choose V hVo hxV hVu using hopen_n
  have hIo : IsOpen (⋂ n : ℕ, V n) := hP.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen hVo)
  have hxI : x ∈ ⋂ n : ℕ, V n := mem_iInter.mpr hxV
  have hIsub : (⋂ n : ℕ, V n) ⊆ ⋂₀ S := by
    intro y hy U hUS
    obtain ⟨n, _, hn⟩ := hbasis.mem_iff.mp ((hS U hUS).mem_nhds (hx U hUS))
    exact hn (hVu n (mem_iInter.mp hy n))
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

/-- Every first-countable P-space is locally compact. -/
theorem firstCountable_pSpace_locallyCompactSpace {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] [hP : PSpace X] : LocallyCompactSpace X := by
  have hA : AlexandrovDiscrete X := firstCountable_pSpace_alexandrovDiscrete
  refine ⟨fun x s hs ↦ ?_⟩
  let M : Set X := ⋂₀ {U : Set X | IsOpen U ∧ x ∈ U}
  have hMo : IsOpen M := hA.isOpen_sInter _ fun _ h ↦ h.1
  have hxM : x ∈ M := fun _ h ↦ h.2
  have hMsub : ∀ U : Set X, IsOpen U → x ∈ U → M ⊆ U := fun U hUo hxU ↦
    sInter_subset_of_mem ⟨hUo, hxU⟩
  have hMc : IsCompact M := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxM)
    exact ⟨{i}, fun y hy ↦
      mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hMsub (U i) (hUo i) hi hy⟩⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  exact ⟨M, hMo.mem_nhds hxM, (hMsub U hUo hxU).trans hUs, hMc⟩

/-! ### 2. First-countable spaces with no nontrivial convergent sequence -/

/-- In a first-countable space with no nontrivial convergent sequence, every point has a finite
open neighbourhood. -/
private theorem exists_finite_open_nhds_of_firstCountable_not_ncs {X : Type u} [TopologicalSpace X]
    [FirstCountableTopology X] (hncs : ¬ HasNontrivialConvergentSequence X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite := by
  obtain ⟨u, hbasis, hu_anti⟩ := exists_antitone_basis (𝓝 x)
  by_contra hinf
  push Not at hinf
  have hu_inf : ∀ n : ℕ, (u n).Infinite := fun n ↦ by
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.mp (hbasis.mem_iff.mpr ⟨n, trivial, Subset.rfl⟩)
    exact (hinf V hVo hxV).mono hVu
  -- Recursively choose pairwise distinct points `seq n ∈ u n`.
  let P : ℕ → Type u := fun n ↦ {l : List X // l.length = n ∧ l.Nodup ∧
      ∀ (i : ℕ) (hi : i < l.length), l[i] ∈ u i}
  let build : ∀ n : ℕ, P n := Nat.rec
    ⟨[], rfl, List.nodup_nil, fun _ hi ↦ absurd hi (Nat.not_lt_zero _)⟩
    fun n prev ↦
      let ⟨l, hlen, hnd, hmem⟩ := prev
      have hne : (u n \ {y | y ∈ l}).Nonempty :=
        ((hu_inf n).sdiff l.finite_toSet).nonempty
      let y : X := Classical.choose hne
      have hy : y ∈ u n \ {z | z ∈ l} := Classical.choose_spec hne
      ⟨l ++ [y], by simp [hlen], by
        rw [List.nodup_append]
        refine ⟨hnd, List.nodup_singleton y, fun a ha b hb heq ↦ ?_⟩
        rw [List.mem_singleton] at hb
        subst hb; subst heq
        exact hy.2 ha,
       fun i hi ↦ by
        rw [List.length_append, List.length_singleton, hlen] at hi
        by_cases hlt : i < n
        · have hi' : i < l.length := by omega
          rw [List.getElem_append_left hi']
          exact hmem i hi'
        · have hi_eq : i = n := by omega
          subst hi_eq
          have hget : (l ++ [y])[l.length] = y := by simp
          simpa [hlen] using hy.1⟩
  let seq : ℕ → X := fun n ↦
    (build (n + 1)).val[n]'(by rw [(build (n + 1)).property.1]; omega)
  have hprefix : ∀ (m n : ℕ) (hnm : n < m),
      (build m).val[n]'(by rw [(build m).property.1]; exact hnm) = seq n := by
    intro m
    induction m with
    | zero => intro _ h; exact absurd h (Nat.not_lt_zero _)
    | succ k ih =>
      intro n hnk
      by_cases hlt : n < k
      · have hlen : n < (build k).val.length := by rw [(build k).property.1]; omega
        have h1 : (build (k + 1)).val[n]'(by rw [(build (k + 1)).property.1]; omega) =
            (build k).val[n]'hlen :=
          List.getElem_append_left hlen
        exact h1.trans (ih n hlt)
      · have hkn : n = k := by omega
        subst hkn
        rfl
  have hseq_mem : ∀ n : ℕ, seq n ∈ u n := fun n ↦
    (build (n + 1)).property.2.2 n (by rw [(build (n + 1)).property.1]; omega)
  have hseq_inj : Function.Injective seq := by
    intro i j hij
    let m := max i j + 1
    have hi : i < m := by omega
    have hj : j < m := by omega
    have hi' : i < (build m).val.length := by rw [(build m).property.1]; exact hi
    have hj' : j < (build m).val.length := by rw [(build m).property.1]; exact hj
    have heq : (build m).val[i]'hi' = (build m).val[j]'hj' := by
      rw [hprefix m i hi, hprefix m j hj, hij]
    exact (List.Nodup.getElem_inj_iff (build m).property.2.1).mp heq
  have hseq_tend : Tendsto seq atTop (𝓝 x) := by
    rw [hbasis.tendsto_right_iff]
    intro N _
    rw [eventually_atTop]
    exact ⟨N, fun n hn ↦ hu_anti hn (hseq_mem n)⟩
  exact hncs ⟨seq, x, hseq_inj, hseq_tend⟩

/-- Every first-countable space with no nontrivial convergent sequence is anticompact. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_anticompact {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hKc ↦ ?_⟩
  have hcov : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Finite :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs
  choose U hUo hxU hUfin using hcov
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩
  exact (t.finite_toSet.biUnion fun x _ ↦ hUfin x).subset ht

/-- Every first-countable space with no nontrivial convergent sequence is Alexandrov. -/
theorem firstCountable_not_hasNontrivialConvergentSequence_alexandrov {X : Type u}
    [TopologicalSpace X] [FirstCountableTopology X]
    (hncs : ¬ HasNontrivialConvergentSequence X) : AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U₀, hU₀o, hxU₀, hU₀fin⟩ :=
    exists_finite_open_nhds_of_firstCountable_not_ncs hncs x
  let T : Set (Set X) := (fun W ↦ U₀ ∩ W) '' S
  have hTfin : T.Finite := by
    have hsub : T ⊆ 𝒫 U₀ := by
      rintro _ ⟨W, _, rfl⟩
      exact inter_subset_left
    exact hU₀fin.powerset.subset hsub
  have hTo : ∀ V ∈ T, IsOpen V := by
    rintro _ ⟨W, hWS, rfl⟩
    exact hU₀o.inter (hS W hWS)
  have hIo : IsOpen (U₀ ∩ ⋂₀ T) := hU₀o.inter (hTfin.isOpen_sInter hTo)
  have hxI : x ∈ U₀ ∩ ⋂₀ T := ⟨hxU₀, by rintro _ ⟨W, hWS, rfl⟩; exact ⟨hxU₀, hx W hWS⟩⟩
  have hIsub : U₀ ∩ ⋂₀ T ⊆ ⋂₀ S := fun y ⟨_, hyT⟩ W hWS ↦
    (hyT (U₀ ∩ W) ⟨W, hWS, rfl⟩).2
  exact Filter.mem_of_superset (hIo.mem_nhds hxI) hIsub

end TopologyByExample
