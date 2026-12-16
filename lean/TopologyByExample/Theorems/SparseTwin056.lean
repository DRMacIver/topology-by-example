/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Order.Filter.Cofinite
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.SparseTwin056`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableWellFiltered
section _Consolidated_001

/-!
# Countable spaces with unique sequential limits are well-filtered

* In a countable space every compact set `K` is sequentially compact. Enumerate `K` as
  `k 0, k 1, …`. If a sequence in `K` had no subsequence converging to a point of `K`, we could
  pass recursively to infinite sets of indices `S 0 ⊇ S 1 ⊇ …` and choose open sets `V i ∋ k i`
  with `x n ∉ V i` for `n ∈ S (i + 1)`; the sets `V i` cover `K`, but no finitely many do.
* Let `𝒦` be a nonempty filtered family of compact sets with `⋂ 𝒦 ⊆ U`, `U` open, and suppose no
  member lies in `U`. Enumerate the space as `z 0, z 1, …` and choose a decreasing sequence
  `K 0 ⊇ K 1 ⊇ …` in `𝒦` with `z n ∉ K (n + 1)` whenever `z n ∉ ⋂ 𝒦`. Pick `p n ∈ K n \ U`. A
  subsequence of `p` converges to some `L`; for each `m`, the tail of this subsequence lies in the
  compact set `K m`, so a further subsequence converges to a point of `K m`, which equals `L` by
  uniqueness of sequential limits. Thus `L ∈ K m` for all `m`, and `L ∉ U` since `U` is open. So
  `L ∉ ⋂ 𝒦`; but `L = z j` and then `L ∉ K (j + 1)`, a contradiction.

Main result: `TopologyByExample.wellFilteredSpace_of_countable`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countable space, every sequence in a compact set has a subsequence converging to a
point of the set. -/
theorem exists_tendsto_subseq_of_countable [Countable X] {K : Set X} (hK : IsCompact K) {x : ℕ → X}
    (hx : ∀ n, x n ∈ K) :
    ∃ a ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a) := by
  by_contra H
  simp only [not_exists, not_and] at H
  have claim : ∀ S : Set ℕ, S.Infinite → ∀ a ∈ K,
      ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ {n | n ∈ S ∧ x n ∉ V}.Infinite := by
    intro S hS a ha
    by_contra hc
    simp only [not_exists, not_and, Set.not_infinite] at hc
    obtain ⟨φ, hφ, hφS⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hS)
    refine H a ha φ hφ ((nhds_basis_opens a).tendsto_right_iff.2 ?_)
    rintro V ⟨haV, hVo⟩
    have h2 : {n | n ∈ S ∧ x n ∉ V}ᶜ ∈ (atTop : Filter ℕ) := by
      rw [← Nat.cofinite_eq_atTop]; exact (hc V hVo haV).compl_mem_cofinite
    filter_upwards [hφ.tendsto_atTop h2] with n hn
    by_contra hxV
    exact hn ⟨hφS n, hxV⟩
  choose V hVo haV hinf using claim
  obtain ⟨e, he⟩ := (Set.to_countable K).exists_eq_range ⟨x 0, hx 0⟩
  have heK : ∀ i, e i ∈ K := fun i ↦ he ▸ mem_range_self i
  let seq : ℕ → {S : Set ℕ // S.Infinite} := fun i ↦ Nat.rec ⟨univ, infinite_univ⟩
    (fun i S ↦ ⟨{n | n ∈ S.val ∧ x n ∉ V S.val S.property (e i) (heK i)}, hinf _ _ _ _⟩) i
  let W : ℕ → Set X := fun i ↦ V (seq i).val (seq i).property (e i) (heK i)
  have hsucc : ∀ i, (seq (i + 1)).val = {n | n ∈ (seq i).val ∧ x n ∉ W i} := fun _ ↦ rfl
  have hanti : ∀ i j, i ≤ j → (seq j).val ⊆ (seq i).val := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ j _ ih => exact fun n hn ↦ ih ((hsucc j ▸ hn).1)
  have hcov : K ⊆ ⋃ i, W i := by
    intro k hk
    rw [he] at hk
    obtain ⟨i, rfl⟩ := hk
    exact mem_iUnion.2 ⟨i, haV _ _ _ _⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W (fun i ↦ hVo _ _ _ _) hcov
  obtain ⟨n, hn⟩ := (seq (t.sup id + 1)).property.nonempty
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (hx n))
  have hn' := hanti (i + 1) (t.sup id + 1) (Nat.succ_le_succ (Finset.le_sup (f := id) hi)) hn
  rw [hsucc] at hn'
  exact hn'.2 hxi

/-- A countable space with unique sequential limits is well-filtered. -/
theorem wellFilteredSpace_of_countable [Countable X] [UniqueSequentialLimitsSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  by_contra hno
  simp only [not_exists, not_and] at hno
  obtain ⟨K₀, hK₀⟩ := hne
  have hXne : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    exact hno K₀ hK₀ fun z ↦ (IsEmpty.false z).elim
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hC : ∀ z : X, ∃ C ∈ 𝒦, z ∈ ⋂₀ 𝒦 ∨ z ∉ C := by
    intro z
    by_cases hz : z ∈ ⋂₀ 𝒦
    · exact ⟨K₀, hK₀, Or.inl hz⟩
    · obtain ⟨C, hC, hzC⟩ := (not_forall₂).1 (fun h ↦ hz (mem_sInter.2 h))
      exact ⟨C, hC, Or.inr hzC⟩
  choose C hC𝒦 hCz using hC
  choose D hD𝒦 hD1 hD2 using hdir
  let seq : ℕ → {K // K ∈ 𝒦} := fun i ↦ Nat.rec ⟨K₀, hK₀⟩
    (fun i S ↦ ⟨D S.val S.property (C (e i)) (hC𝒦 _), hD𝒦 _ _ _ _⟩) i
  have hsucc : ∀ i, (seq (i + 1)).val ⊆ (seq i).val ∧ (seq (i + 1)).val ⊆ C (e i) :=
    fun i ↦ ⟨hD1 _ _ _ _, hD2 _ _ _ _⟩
  have hanti : ∀ i j, i ≤ j → (seq j).val ⊆ (seq i).val := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ j _ ih => exact (hsucc j).1.trans ih
  have hp : ∀ i, ∃ p ∈ (seq i).val, p ∉ U := fun i ↦ not_subset.1 (hno _ (seq i).property)
  choose p hpK hpU using hp
  obtain ⟨L, -, φ, hφ, hlim⟩ := exists_tendsto_subseq_of_countable (hK _ (seq 0).property).1
    (fun n ↦ hanti 0 n (Nat.zero_le n) (hpK n))
  have hLK : ∀ m, L ∈ (seq m).val := by
    intro m
    obtain ⟨L', hL', ψ, hψ, hlim'⟩ :=
    exists_tendsto_subseq_of_countable (x := fun n ↦ p (φ (n + m)))
        (hK _ (seq m).property).1 fun n ↦ hanti m (φ (n + m))
          ((Nat.le_add_left m n).trans (hφ.id_le _)) (hpK _)
    have hlim'' : Tendsto ((p ∘ φ) ∘ fun n ↦ ψ n + m) atTop (𝓝 L) :=
      hlim.comp ((tendsto_add_atTop_nat m).comp hψ.tendsto_atTop)
    have : L = L' := UniqueSequentialLimitsSpace.eq_of_tendsto hlim'' hlim'
    exact this ▸ hL'
  have hLU : L ∉ U := fun hLU ↦ by
    obtain ⟨n, hn⟩ := (hlim.eventually (hU.mem_nhds hLU)).exists
    exact hpU _ hn
  obtain ⟨j, rfl⟩ := he L
  rcases hCz (e j) with h | h
  · exact hLU (hsub h)
  · exact h ((hsucc j).2 (hLK (j + 1)))

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WellFilteredKC
section _Consolidated_002

/-!
# No first-countable well-filtered coherent $T_1$ space fails to be KC

The statement asks for a first-countable $T_1$ space that is well-filtered and coherent but not a
KC-space. No such space exists. If a compact set $K$ were not closed, first countability would give
a sequence $u_n$ in $K$ converging to a point $x$ outside $K$; by $T_1$ each point other than $x$
occurs only finitely often in the sequence. Each tail $\{u_n : n \ge N\}$ is the intersection of $K$
with the compact set formed by the tail and its limit, hence compact by coherence (all sets are
saturated in a $T_1$ space). These tails form a filtered family of compact saturated sets with empty
intersection, so well-filteredness would make one of them empty, which is absurd. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5145

open TopologyByExample TopologyByExample.OpenProblems
open Set Filter Topology

private theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X] (S : Set X) :
    IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa [SpecLE] using hab
    exact hEq ▸ ha

/-- A first-countable well-filtered coherent $T_1$ space is a KC-space: every compact subset is
closed. -/
theorem kcSpace_of_t1_wellFiltered_coherent_firstCountable {X : Type*} [TopologicalSpace X]
    [T1Space X] [WellFilteredSpace X] [CoherentSpace X] [FirstCountableTopology X] :
    KCSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hcl
  rw [← closure_subset_iff_isClosed] at hcl
  obtain ⟨x, hxcl, hxK⟩ := Set.not_subset.1 hcl
  obtain ⟨u, huK, hux⟩ := mem_closure_iff_seq_limit.1 hxcl
  have hev : ∀ c, c ≠ x → ∀ᶠ n in atTop, u n ≠ c := fun c hc ↦
    hux (isOpen_compl_singleton.mem_nhds hc.symm)
  let L : ℕ → Set X := fun N ↦ u '' Ici N
  have hLc : ∀ N, IsCompact (L N) := by
    intro N
    have h1 : Tendsto (fun n ↦ u (n + N)) atTop (𝓝 x) := hux.comp (tendsto_add_atTop_nat N)
    have h3 : L N = K ∩ insert x (range fun n ↦ u (n + N)) := by
      ext y
      constructor
      · rintro ⟨n, hn, rfl⟩
        exact ⟨huK n, Or.inr ⟨n - N, by simp [Nat.sub_add_cancel (mem_Ici.1 hn)]⟩⟩
      · rintro ⟨hyK, rfl | ⟨n, rfl⟩⟩
        · exact absurd hyK hxK
        · exact ⟨n + N, mem_Ici.2 (Nat.le_add_left _ _), rfl⟩
    rw [h3]
    exact CoherentSpace.isCompact_inter _ _ hK (isSaturated_of_t1Space _)
      h1.isCompact_insert_range (isSaturated_of_t1Space _)
  have hdir : DirectedOn (· ⊇ ·) (range L) := by
    rintro _ ⟨M, rfl⟩ _ ⟨N, rfl⟩
    exact ⟨L (max M N), ⟨_, rfl⟩, image_mono (Ici_subset_Ici.2 (le_max_left M N)),
      image_mono (Ici_subset_Ici.2 (le_max_right M N))⟩
  have hinter : ⋂₀ range L ⊆ ∅ := by
    intro y hy
    simp only [mem_sInter, mem_range, forall_exists_index, forall_apply_eq_imp_iff] at hy
    have hyx : y ≠ x := by
      obtain ⟨n, -, hn⟩ := hy 0
      exact fun h ↦ hxK (h ▸ hn ▸ huK n)
    obtain ⟨N, hN⟩ := (hev y hyx).exists_forall_of_atTop
    obtain ⟨n, hn, hny⟩ := hy N
    exact hN n hn hny
  obtain ⟨K', hK'mem, hK'⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range L)
    (range_nonempty L) hdir (by rintro _ ⟨N, rfl⟩; exact ⟨hLc N, isSaturated_of_t1Space _⟩)
    ∅ isOpen_empty hinter
  obtain ⟨N, rfl⟩ := hK'mem
  exact hK' ⟨N, mem_Ici.2 le_rfl, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5145

end
end _Consolidated_002
