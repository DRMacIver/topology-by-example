/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A countable nonsequential Noetherian space

Adjoin a point to the natural numbers. Use the singletons and the members of an infinite
maximal almost-disjoint family on the naturals as a closed subbasis. Each block has the
cofinite topology, so every subset of the space is compact. The naturals are dense, but
maximality prevents a sequence of natural numbers from converging to the added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NoetherianMAD

/-- The natural numbers with one additional point. -/
def Space := Option ℕ

/-- The inclusion of the natural numbers. -/
def nat : ℕ → Space := some

/-- The extra point. -/
def point : Space := none

instance : Nonempty Space := ⟨point⟩

private theorem injective_nat : Function.Injective nat := Option.some_injective _

/-- The space is infinite. -/
theorem not_finite : ¬Finite Space := not_finite_iff_infinite.mpr
  (Infinite.of_injective nat injective_nat)

/-- The underlying set is countable. -/
instance countable : Countable Space := inferInstanceAs (Countable (Option ℕ))

/-- Both the almost-disjoint blocks and singletons are used as closed subbasic sets. -/
def piece : (↥infiniteMADFamily ⊕ Space) → Set Space
  | .inl A => nat '' A.val
  | .inr x => {x}

private theorem finite_inter {i j} (hne : i ≠ j) : (piece i ∩ piece j).Finite := by
  cases i with
  | inr x => exact (finite_singleton x).subset inter_subset_left
  | inl A =>
    cases j with
    | inr y => exact (finite_singleton y).subset inter_subset_right
    | inl B =>
      have hab : A.val ≠ B.val := fun h ↦ hne (congrArg Sum.inl (Subtype.ext h))
      rw [piece, piece, ← image_inter injective_nat]
      exact (maximal_infiniteMADFamily.finite_inter A.property B.property hab).image _

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ F : Set (↥infiniteMADFamily ⊕ Space),
    F.Finite ∧ (∀ i ∈ F, x ∉ piece i) ∧ Uᶜ ⊆ ⋃ i ∈ F, piece i
  isOpen_univ _ _ := ⟨∅, finite_empty, by simp, by simp⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨F, hf, hxF, hF⟩ := hU x hx.1
    obtain ⟨G, hg, hxG, hG⟩ := hV x hx.2
    refine ⟨F ∪ G, hf.union hg, ?_, ?_⟩
    · exact fun i hi ↦ hi.elim (hxF i) (hxG i)
    · rw [compl_inter, biUnion_union]
      exact union_subset_union hF hG
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hxU⟩ := hx
    obtain ⟨F, hf, hxF, hF⟩ := hS U hu x hxU
    exact ⟨F, hf, hxF, (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hF⟩

/-- All subbasic pieces are closed. -/
theorem isClosed_piece (i) : IsClosed (piece i) := by
  rw [← isOpen_compl_iff]
  intro x hx
  exact ⟨{i}, finite_singleton i, by simpa using hx, by simp⟩

/-- Singletons are closed. -/
instance t1Space : T1Space Space where
  t1 x := isClosed_piece (.inr x)

private theorem finite_sdiff {i} {U : Set Space} (hU : IsOpen U)
    {x : Space} (hx : x ∈ U) (hi : x ∈ piece i) : (piece i \ U).Finite := by
  obtain ⟨F, hf, hxF, hF⟩ := hU x hx
  refine (hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j)
    fun he ↦ hxF j hj (he ▸ hi)).subset ?_
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF hy.2)
  exact mem_iUnion₂.mpr ⟨j, hj, hy.1, hyj⟩

private theorem compact_of_compact_remainders {K : Set Space}
    (h : ∀ U : Set Space, IsOpen U → ∀ x ∈ K, x ∈ U → IsCompact (K \ U)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨t, ht⟩ := (h _ (hU i) x hx hi).elim_finite_subcover U hU
    (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hiy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hiy⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hiy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem compact_of_subset_piece {K : Set Space} {i} (hK : K ⊆ piece i) :
    IsCompact K :=
  compact_of_compact_remainders fun _ ho _ hx hu ↦
    ((finite_sdiff ho hu (hK hx)).subset (sdiff_subset_sdiff_left hK)).isCompact

/-- Each subspace is compact. One open set leaves only finitely many pieces to cover. -/
instance noetherianSpace : NoetherianSpace Space := by
  apply noetherianSpace_iff_isCompact.mpr
  intro K
  apply compact_of_compact_remainders
  intro U hU x _ hx
  obtain ⟨F, hf, _, hF⟩ := hU x hx
  have he : K \ U = ⋃ i ∈ F, (K \ U) ∩ piece i := by
    rw [← inter_iUnion₂]
    symm
    apply inter_eq_left.mpr
    exact fun _ h ↦ hF h.2
  rw [he]
  exact hf.isCompact_biUnion fun _ _ ↦ compact_of_subset_piece inter_subset_right

/-- Countability gives countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  ⟨fun A _ hx ↦ ⟨A, subset_refl _, A.to_countable, hx⟩⟩

private theorem inter_piece_finite_of_tendsto {u : ℕ → Space} {x : Space}
    (ht : Tendsto u atTop (𝓝 x)) {i} (hi : x ∉ piece i) :
    (piece i ∩ range u).Finite := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (ht.eventually ((isClosed_piece i).isOpen_compl.mem_nhds hi))
  refine ((finite_lt_nat n).image u).subset ?_
  rintro _ ⟨hm, m, rfl⟩
  exact ⟨m, lt_of_not_ge (fun h ↦ hn m h hm), rfl⟩

/-- No sequence of natural numbers converges outside the naturals. -/
theorem isSeqClosed_range_nat : IsSeqClosed (range nat) := by
  intro u x hu ht
  by_contra hx
  have hi : (range u).Infinite := by
    intro hf
    exact hx (range_subset_iff.mpr hu (hf.isClosed.mem_of_tendsto ht
      (.of_forall fun n ↦ mem_range_self n)))
  have hpre : (nat ⁻¹' range u).Infinite := by
    intro hf
    exact hi (finite_of_finite_preimage hf (range_subset_iff.mpr hu))
  obtain ⟨A, hA, ha⟩ := maximal_infiniteMADFamily.meets_infinite _ hpre
  have hm := inter_piece_finite_of_tendsto ht (i := .inl ⟨A, hA⟩)
    (fun h ↦ hx (image_subset_range _ _ h))
  exact ha ((hm.preimage injective_nat.injOn).subset fun n hn ↦
    ⟨mem_image_of_mem nat hn.1, hn.2⟩)

/-- The added point adheres to the naturals since finitely many blocks miss all but finitely
many points of a further block. -/
theorem point_mem_closure : point ∈ closure (range nat) := by
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨F, hf, _, hF⟩ := hU point hx
  have : Infinite ↥infiniteMADFamily := infinite_infiniteMADFamily.to_subtype
  have hf' : (Sum.inl ⁻¹' F).Finite := hf.preimage Sum.inl_injective.injOn
  obtain ⟨A, ha⟩ := hf'.exists_notMem
  let i : ↥infiniteMADFamily ⊕ Space := .inl A
  have hni : i ∉ F := ha
  have hi : (piece i).Infinite :=
    (maximal_infiniteMADFamily.infinite_members _ A.property).image injective_nat.injOn
  have hfin := hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j) (fun he ↦ hni (he.symm ▸ hj))
  obtain ⟨y, hy, hny⟩ := hi.exists_notMem_finite hfin
  refine ⟨y, ?_, image_subset_range _ _ hy⟩
  by_contra hyU
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF hyU)
  exact hny (mem_iUnion₂.mpr ⟨j, hj, hy, hyj⟩)

/-- The natural numbers form a sequentially closed subset that is not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace Space := by
  intro _
  have hp := point_mem_closure
  rw [isSeqClosed_range_nat.isClosed.closure_eq] at hp
  obtain ⟨n, hn⟩ := hp
  exact Option.some_ne_none n hn

end TopologyByExample.NoetherianMAD
