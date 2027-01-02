/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DenseOpenTopology.Profile
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Subspaces of cubes in which all countable patterns occur

Let a space have the topology of coordinatewise convergence for a family of uncountably many
functions with values in a discrete set, and suppose that the coordinates in every countable set
can be prescribed. We show that a function with two values is continuous if it is continuous on all
closed nowhere dense sets. We also give a condition under which the compact sets of the topology of
dense open sets are nowhere dense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.DenseOpen

variable {Y J F : Type} [TopologicalSpace Y] [TopologicalSpace F] [DiscreteTopology F]

/-- The coordinates in `φ` determine the topology, and each countable pattern occurs. -/
structure Patterns (φ : Y → J → F) : Prop where
  /-- The coordinates are continuous. -/
  continuous : ∀ j, Continuous fun y ↦ φ y j
  /-- Every neighbourhood contains a cylinder. -/
  cylinder : ∀ {y : Y} {U : Set Y}, U ∈ 𝓝 y →
    ∃ S : Set J, S.Finite ∧ ∀ z, EqOn (φ z) (φ y) S → z ∈ U
  /-- Countably many coordinates can be prescribed. -/
  realize : ∀ S : Set J, S.Countable → ∀ p : J → F, ∃ y, EqOn (φ y) p S

variable {φ : Y → J → F}

theorem Patterns.basic (h : Patterns φ) (y : Y) {S : Set J} (hS : S.Finite) :
    ∀ᶠ z in 𝓝 y, EqOn (φ z) (φ y) S :=
  (eventually_all_finite hS).mpr fun j _ ↦
    (h.continuous j).continuousAt.eventually ((isOpen_discrete {φ y j}).mem_nhds rfl)

/-- The set of points with prescribed coordinates in an infinite set is closed and nowhere
dense. -/
theorem Patterns.nowhereDense [Nontrivial F] (h : Patterns φ) {T : Set J} (hT : T.Infinite)
    (p : J → F) : IsClosed {y | EqOn (φ y) p T} ∧ interior {y | EqOn (φ y) p T} = ∅ := by
  classical
  constructor
  · have : {y | EqOn (φ y) p T} = ⋂ j ∈ T, (fun y ↦ φ y j) ⁻¹' {p j} := by
      ext y
      simp [EqOn]
    rw [this]
    exact isClosed_biInter fun j _ ↦ (isClosed_discrete _).preimage (h.continuous j)
  · by_contra! hne
    obtain ⟨y, hy⟩ := hne
    obtain ⟨S, hS, hs⟩ := h.cylinder (mem_interior_iff_mem_nhds.mp hy)
    obtain ⟨t, ht, htS⟩ := hT.exists_notMem_finite hS
    obtain ⟨v, hv⟩ := exists_ne (p t)
    obtain ⟨z, hz⟩ := h.realize (insert t S) (hS.countable.insert t) (update (φ y) t v)
    have h1 := hs z fun j hj ↦ (hz (mem_insert_of_mem _ hj)).trans
      (update_of_ne (ne_of_mem_of_not_mem hj htS) _ _)
    exact hv ((update_self t v (φ y)).symm.trans ((hz (mem_insert _ _)).symm.trans (h1 ht)))

omit [DiscreteTopology F] in
theorem Patterns.crowded [Nontrivial F] [Infinite J] (h : Patterns φ) : Crowded Y := by
  classical
  intro y hy
  obtain ⟨S, hS, hs⟩ := h.cylinder (hy.mem_nhds rfl)
  obtain ⟨t, -, ht⟩ := infinite_univ.exists_notMem_finite hS
  obtain ⟨v, hv⟩ := exists_ne (φ y t)
  obtain ⟨z, hz⟩ := h.realize (insert t S) (hS.countable.insert t) (update (φ y) t v)
  have h1 : z = y := hs z fun j hj ↦ (hz (mem_insert_of_mem _ hj)).trans
    (update_of_ne (ne_of_mem_of_not_mem hj ht) _ _)
  have h2 := hz (mem_insert t S)
  rw [h1, update_self] at h2
  exact hv h2.symm

/-- A countable set of indices closed under a function which assigns finite sets to finite sets. -/
private theorem exists_closed (G : Finset J → Set J) (hG : ∀ S, (G S).Finite) {T : Set J}
    (hT : T.Countable) : ∃ U : Set J, U.Countable ∧ T ⊆ U ∧ ∀ S : Finset J, ↑S ⊆ U → G S ⊆ U := by
  let U : ℕ → Set J := fun n ↦ n.rec T fun _ V ↦ V ∪ ⋃ S ∈ {S : Finset J | (S : Set J) ⊆ V}, G S
  have hstep (n : ℕ) : U (n + 1) = U n ∪ ⋃ S ∈ {S : Finset J | (S : Set J) ⊆ U n}, G S := rfl
  have hc (n : ℕ) : (U n).Countable := by
    induction n with
    | zero => exact hT
    | succ n ih =>
      rw [hstep]
      have h0 := (countable_ofPred_finite_subset ih).preimage (Finset.coe_injective (α := J))
      have h1 : {S : Finset J | (S : Set J) ⊆ U n}.Countable := by
        refine h0.mono fun S hS ↦ ?_
        exact ⟨S.finite_toSet, hS⟩
      exact ih.union (h1.biUnion fun S _ ↦ (hG S).countable)
  have hm : Monotone U := monotone_nat_of_le_succ fun n ↦ by
    rw [hstep]
    exact subset_union_left
  refine ⟨⋃ n, U n, countable_iUnion hc, subset_iUnion U 0, fun S hS ↦ ?_⟩
  obtain ⟨n, hn⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion (s := S) hS
  refine subset_trans ?_ (subset_iUnion U (n + 1))
  rw [hstep]
  exact subset_union_of_subset_right (subset_biUnion_of_mem (u := G) hn) _

/-- Continuity on closed nowhere dense sets implies continuity. -/
theorem Patterns.generated [Nontrivial F] [Uncountable J] (h : Patterns φ) : Generated Y := by
  classical
  intro f hf
  by_contra hcon
  obtain ⟨y, hy⟩ : ∃ y, ¬ ContinuousAt f y := by
    by_contra! h1
    exact hcon (continuous_iff_continuousAt.mpr h1)
  have hz (S : Finset J) : ∃ z, EqOn (φ z) (φ y) S ∧ f z ≠ f y := by
    by_contra! h1
    exact hy (tendsto_const_nhds.congr' ((h.basic y S.finite_toSet).mono fun z hz ↦
      (h1 z hz).symm))
  choose z hzS hzf using hz
  let j := Infinite.natEmbedding J
  have key {T : Set J} (hT : T.Infinite) (x : Y) : ∃ G : Set J, G.Finite ∧
      ∀ w, EqOn (φ w) (φ x) (T ∪ G) → f w = f x := by
    obtain ⟨h1, h2⟩ := h.nowhereDense hT (φ x)
    have h3 := (hf _ h1 h2) x (fun _ _ ↦ rfl)
    have h4 : ∀ᶠ w in 𝓝[{y | EqOn (φ y) (φ x) T}] x, f w = f x :=
      h3.eventually ((isOpen_discrete {f x}).mem_nhds rfl)
    rw [eventually_nhdsWithin_iff] at h4
    obtain ⟨G, hG, hg⟩ := h.cylinder h4
    exact ⟨G, hG, fun w hw ↦ hg w (hw.mono subset_union_right) (hw.mono subset_union_left)⟩
  have hT₀ : (range j).Infinite := infinite_range_of_injective j.injective
  choose G hG hGf using fun S ↦ key hT₀ (z S)
  obtain ⟨U, hU, hTU, hGU⟩ := exists_closed G hG (countable_range j)
  have hUc : (Uᶜ).Infinite := fun hfin ↦
    not_countable (α := J) (countable_univ_iff.mp
      ((hU.union hfin.countable).mono fun x _ ↦ em (x ∈ U)))
  let i := hUc.natEmbedding
  let T : Set J := range fun n ↦ (i n).val
  have hT : T.Infinite := infinite_range_of_injective (Subtype.val_injective.comp i.injective)
  have hTc {t} (ht : t ∈ T) : t ∉ U := by
    obtain ⟨n, rfl⟩ := ht
    exact (i n).property
  obtain ⟨G', hG', hGf'⟩ := key hT y
  let S : Finset J := (hG'.inter_of_left U).toFinset
  have hS : (S : Set J) = G' ∩ U := (hG'.inter_of_left U).coe_toFinset
  have hSU : (S : Set J) ⊆ U := hS ▸ inter_subset_right
  obtain ⟨w, hw⟩ := h.realize (U ∪ (T ∪ G')) (hU.union ((countable_range _).union hG'.countable))
    fun t ↦ if t ∈ U then φ (z S) t else φ y t
  have h1 : f w = f (z S) := hGf S w fun t ht ↦ by
    have htU : t ∈ U := ht.elim (fun h ↦ hTU h) fun h ↦ hGU S hSU h
    exact (hw (.inl htU)).trans (ite_eq_left htU)
  have h2 : f w = f y := hGf' w fun t ht ↦ by
    refine (hw (.inr ht)).trans ?_
    by_cases htU : t ∈ U
    · refine (ite_eq_left htU).trans (hzS S ?_)
      rcases ht with ht | ht
      · exact (hTc ht htU).elim
      · rw [hS]
        exact ⟨ht, htU⟩
    · exact ite_eq_right htU
  exact hzf S (h1.symm.trans h2)

/-- If each infinite set contains a sequence whose subsets are separated by continuous functions
and the space has at most continuum many points, then the compact sets of the topology of dense
open sets are finite. -/
theorem finite_of_isCompact [T2Space Y] (hc : Crowded Y) (hcard : #Y ≤ 𝔠)
    (hi : ∀ A : Set Y, A.Infinite → ∃ x : ℕ → Y, (∀ n, x n ∈ A) ∧
      ∀ b : ℕ → Prop, ∃ C : Set Y, IsClopen C ∧ ∀ n, x n ∈ C ↔ b n)
    (K : Set (Dop Y)) (hK : IsCompact K) : (toDop ⁻¹' K).Finite := by
  classical
  by_contra hKf
  obtain ⟨x, hxK, hx⟩ := hi _ hKf
  let N : Set Y := closure (range x)
  have hN : interior N = ∅ := by
    by_contra! hne
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp (interior_subset hne.some_mem) _ isOpen_interior
      hne.some_mem
    obtain ⟨C, hC, hCn⟩ := hx fun m ↦ x m = x n
    refine hc (x n) ?_
    have h1 : N ∩ C ⊆ {x n} := by
      intro u hu
      by_contra hne
      obtain ⟨_, ⟨h2, h3⟩, m, rfl⟩ := mem_closure_iff.mp hu.1 (C ∩ {x n}ᶜ)
        (hC.isOpen.inter isOpen_compl_singleton) ⟨hu.2, hne⟩
      exact h3 ((hCn m).mp h2)
    convert isOpen_interior.inter hC.isOpen using 1
    refine Subset.antisymm ?_ fun u hu ↦ h1 ⟨interior_subset hu.1, hu.2⟩
    rintro _ rfl
    exact ⟨hy, (hCn n).mpr rfl⟩
  have hlim (V : Ultrafilter ℕ) : ∃ k : Y, Tendsto x V (𝓝 k) := by
    obtain ⟨k, hk, hkV⟩ := hK.ultrafilter_le_nhds (V.map fun n ↦ toDop (x n))
      (le_principal_iff.mpr (Eventually.of_forall (f := (V : Filter ℕ)) hxK))
    refine ⟨ofDop k, ?_⟩
    by_contra hcon
    obtain ⟨O, ⟨hkO, hO⟩, hOV⟩ : ∃ O : Set Y, (ofDop k ∈ O ∧ IsOpen O) ∧ x ⁻¹' O ∉ V := by
      by_contra! h1
      exact hcon ((nhds_basis_opens (ofDop k)).tendsto_right_iff.mpr h1)
    have h1 : IsClosed (ofDop ⁻¹' (N ∩ Oᶜ) : Set (Dop Y)) :=
      isClosed_of_nowhereDense (isClosed_closure.inter hO.isClosed_compl)
        (subset_empty_iff.mp ((interior_mono inter_subset_left).trans hN.subset))
    have h2 : k ∈ (ofDop ⁻¹' (N ∩ Oᶜ) : Set (Dop Y)) := by
      refine h1.mem_of_tendsto (f := fun n ↦ toDop (x n)) (b := (V : Filter ℕ)) hkV ?_
      filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hOV] with n hn
      exact ⟨subset_closure (mem_range_self n), hn⟩
    exact h2.2 hkO
  choose k hk using hlim
  have hinj : Injective k := by
    intro V V' hVV
    refine Ultrafilter.coe_le_coe.mp fun A hA ↦ ?_
    obtain ⟨C, hC, hCn⟩ := hx (· ∈ A)
    have h1 : k V' ∈ C := hC.isClosed.mem_of_tendsto (hk V') (by
      filter_upwards [hA] with n hn
      exact (hCn n).mpr hn)
    rw [← hVV] at h1
    filter_upwards [(hk V).eventually (hC.isOpen.mem_nhds h1)] with n hn
    exact (hCn n).mp hn
  have h1 := (mk_le_of_injective hinj).trans hcard
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h1
  exact (cantor _).not_ge h1

/-- Under the same conditions the compact sets of the topology of dense open sets are nowhere
dense. -/
theorem compact_nowhereDense [T2Space Y] (hc : Crowded Y) (hcard : #Y ≤ 𝔠)
    (hi : ∀ A : Set Y, A.Infinite → ∃ x : ℕ → Y, (∀ n, x n ∈ A) ∧
      ∀ b : ℕ → Prop, ∃ C : Set Y, IsClopen C ∧ ∀ n, x n ∈ C ↔ b n)
    (K : Set (Dop Y)) (hK : IsCompact K) : interior (closure (toDop ⁻¹' K)) = ∅ := by
  classical
  have hfin {A : Set Y} (hA : A.Finite) : interior A = ∅ := by
    by_contra! hne
    obtain ⟨y, hy⟩ := hne
    have h1 : IsOpen (interior A \ (A \ {y})) := isOpen_interior.sdiff hA.sdiff.isClosed
    refine hc y ?_
    convert h1 using 1
    ext u
    constructor
    · rintro rfl
      exact ⟨hy, fun h ↦ h.2 rfl⟩
    · rintro ⟨h2, h3⟩
      by_contra h4
      exact h3 ⟨interior_subset h2, h4⟩
  have hKf := finite_of_isCompact hc hcard hi K hK
  rw [hKf.isClosed.closure_eq]
  exact hfin hKf

end TopologyByExample.DenseOpen
