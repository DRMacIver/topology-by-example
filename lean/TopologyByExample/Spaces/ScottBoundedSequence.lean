/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottPrefixMarkers
public import TopologyByExample.Spaces.ScottSplitChains
public import TopologyByExample.Theorems.ScottSequenceProducts
import TopologyByExample.Spaces.PowerCardinalities
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The bounded case with separating columns and large antichains

In a first-countable locally compact Scott dcpo, the existence of a
sequence converging to every point forces a greatest point. We realise
all the other conditions of the sequence reduction in one such dcpo.
Every point except the greatest dominates only finitely many terms.

Below each term put a compact antichain of cardinality continuum with
no countable family of open tests. In each antichain one injective
sequence has every point as a limit, including continuum many outside
its range. Every nonempty open set eventually contains these antichains
in their entirety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.ScottSequences.Bounded

open Antichains

/-- Prefix markers supply the columns and the split chains prevent
countable tests. -/
abbrev Space := Prefix.Point × Split.Space

/-- The unique point dominating infinitely many terms. -/
def greatest : Space := (Prefix.greatest, Split.greatest)

/-- A common predecessor of the sequence. -/
def root : Space := (Prefix.least, Split.greatest)

/-- Pair the term with the greatest point in the second factor. -/
def term (i : ℕ) : Space := (Prefix.term i, Split.greatest)

/-- The sequence at the ith level, using the positive indices. -/
def sequence (i k : ℕ) : Space := (Prefix.slice i (k + 1), Split.greatest)

/-- The copy of the double arrow at index zero of the ith level. -/
def splitCopy (i : ℕ) (d : DoubleArrow) : Space :=
  (Prefix.slice i 0, Split.copy i d)

/-- The first omission carries the diagonal copy of the double arrow.
The other omissions carry greatest points in the second factor. -/
def layer (i : ℕ) : Set Space :=
  range (sequence i) ∪ range (splitCopy i)

private theorem pair {a b : Prefix.Point} {x y : Split.Space}
    (ha : SpecLE a b) (hx : SpecLE x y) : SpecLE (a, x) (b, y) :=
  specLE_iff_specializes.mpr
    ((specLE_iff_specializes.mp ha).prod (specLE_iff_specializes.mp hx))

theorem le_greatest (x : Space) : SpecLE x greatest :=
  pair (Prefix.spec.mpr (subset_univ _)) (Split.le_greatest x.2)

private theorem no_root_tests : ¬ ScottIdeals.CountableTests root := by
  rintro ⟨U, hu, hsep⟩
  let f (d : DoubleArrow) : Space := (Prefix.least, Split.copy 0 d)
  have hc : Continuous f := continuous_const.prodMk (Split.continuous_copy 0)
  have hl (d) : SpecLE (f d) root := pair (specLE_refl _) (Split.le_greatest _)
  refine Split.no_tests (fun i ↦ f ⁻¹' U i) (fun i ↦ (hu i).preimage hc) ?_
  intro x y h
  exact Split.copy_anti ((hsep _ _ (hl x) (hl y) h).map continuous_snd)

private theorem columns (F : Set ℕ) (hf : F.Finite) :
    ∃ a : ℕ → Space, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
      (∀ i ∈ F, term i ∈ bounds a) ∧
      ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (term i) z → ¬ SpecLE (term j) z := by
  obtain ⟨n, hn⟩ := hf.bddAbove
  refine ⟨fun k ↦ (Prefix.column n k, Split.greatest),
    fun k ↦ pair (Prefix.column_dec n k) (specLE_refl _),
    fun i hi k ↦ pair (Prefix.term_le_column (hn hi) k) (specLE_refl _), ?_⟩
  intro i j hij z hz hi hj
  exact Prefix.column_separates hij (n := n) (fun k ↦ (hz k).map continuous_fst)
    (hi.map continuous_fst) (hj.map continuous_fst)

private theorem layer_le (i : ℕ) : layer i ⊆ closure {term i} := by
  rintro _ (⟨k, rfl⟩ | ⟨d, rfl⟩)
  · exact pair (Prefix.slice_le i (k + 1)) (specLE_refl _)
  · exact pair (Prefix.slice_le i 0) (Split.le_greatest _)

private theorem approx_le (i : ℕ) {x : Space} (hx : x ∈ layer i) :
    SpecLE (Prefix.approx i, Split.approx i) x := by
  rcases hx with ⟨k, rfl⟩ | ⟨d, rfl⟩
  · exact pair (Prefix.approx_le i (k + 1)) (Split.le_greatest _)
  · exact pair (Prefix.approx_le i 0) (Split.approx_le i d)

private theorem eventually_layer (V : Set Space) (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, layer i ⊆ V := by
  obtain ⟨x, hx⟩ := hne
  have ht : Tendsto (fun i ↦ (Prefix.approx i, Split.approx i)) atTop (𝓝 greatest) :=
    Prefix.tendsto_approx.prodMk_nhds Split.tendsto_approx
  have hm := specLE_iff_forall_isOpen.mp (le_greatest x) V hv hx
  filter_upwards [ht.eventually (hv.mem_nhds hm)] with i hi
  exact fun _ hz ↦ specLE_iff_forall_isOpen.mp (approx_le i hz) V hv hi

theorem universal (x : Space) : Tendsto term atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun V hv hx ↦ ?_
  filter_upwards [eventually_layer V hv ⟨x, hx⟩] with i hi
  have hm : sequence i 0 ∈ layer i := Or.inl (mem_range_self _)
  exact specLE_iff_forall_isOpen.mp (layer_le i hm) V hv (hi hm)

private theorem sequence_le {i k l : ℕ} (h : SpecLE (sequence i k) (sequence i l)) :
    k = l :=
  Nat.succ.inj (Prefix.slice_anti (h.map continuous_fst))

private theorem diagonal_le {i : ℕ} {x y : DoubleArrow}
    (h : SpecLE (splitCopy i x) (splitCopy i y)) : x = y :=
  Split.copy_anti (h.map continuous_snd)

private theorem sequence_inj (i) : Function.Injective (sequence i) :=
  fun _ _ h ↦ sequence_le (by rw [h]; exact specLE_refl _)

private theorem continuous_diagonal (i) : Continuous (splitCopy i) :=
  continuous_const.prodMk (Split.continuous_copy i)

private theorem layer_anti (i) : IsAntichain SpecLE (layer i) := by
  rintro _ (⟨k, rfl⟩ | ⟨x, rfl⟩) _ (⟨l, rfl⟩ | ⟨y, rfl⟩) hne h
  · exact hne (congrArg _ (sequence_le h))
  · exact (Nat.succ_ne_zero k) (Prefix.slice_anti (h.map continuous_fst))
  · exact (Nat.succ_ne_zero l) (Prefix.slice_anti (h.map continuous_fst)).symm
  · exact hne (congrArg _ (diagonal_le h))

private theorem layer_size (i) : #(layer i) = continuum := by
  have hd : Function.Injective (splitCopy i) :=
    fun _ _ h ↦ diagonal_le (by rw [h]; exact specLE_refl _)
  have he : #(range (splitCopy i)) = continuum :=
    (mk_range_eq _ hd).trans PowerCardinalities.doubleArrow
  refine le_antisymm ((mk_union_le _ _).trans ?_) (he.ge.trans
    (mk_le_mk_of_subset subset_union_right))
  rw [mk_range_eq _ (sequence_inj i), he, mk_nat, aleph0_add_continuum]

private theorem no_layer_tests (i) : ¬ Tests (layer i) := by
  rintro ⟨U, hu, hs⟩
  have hm (d) : splitCopy i d ∈ layer i := Or.inr (mem_range_self _)
  refine Split.no_tests (fun n ↦ splitCopy i ⁻¹' U n)
    (fun n ↦ (hu n).preimage (continuous_diagonal i)) ?_
  intro x y h
  have he := hs _ (hm x) _ (hm y) h
  exact diagonal_le (by rw [he]; exact specLE_refl _)

/- Lift a countable dense subset of the interval. If its full preimage
were a Gδ, the complement would project to a countable union of closed
sets missing that dense set, contradicting the Baire property. -/
private theorem doubleArrow_nonGdelta : CountableNonGdelta DoubleArrow := by
  obtain ⟨d, hd⟩ := exists_dense_seq unitInterval
  refine ⟨_, DoubleArrow.countable_proj_preimage (countable_range d), ?_⟩
  intro hg
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  let V (n) := (DoubleArrow.proj '' (U n)ᶜ)ᶜ
  have ho (n) : IsOpen (V n) :=
    ((hu n).isClosed_compl.isCompact.image DoubleArrow.continuous_proj).isClosed.isOpen_compl
  have hv (n) : Dense (V n) := by
    refine (show Dense (range d) from hd).mono ?_
    rintro _ ⟨i, rfl⟩ ⟨x, hx, h⟩
    have hx' : x ∈ DoubleArrow.proj ⁻¹' range d := ⟨i, h.symm⟩
    exact hx (mem_iInter.mp (he ▸ hx') n)
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen
    (fun n ↦ (ho n).inter (isOpen_compl_singleton (x := d n)))
    (fun n ↦ (hv n).inter_of_isOpen_left (dense_compl_singleton (d n)) (ho n))).nonempty
  obtain ⟨x, rfl⟩ := DoubleArrow.surjective_proj y
  have hx : x ∈ DoubleArrow.proj ⁻¹' range d := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ not_not.mp fun h ↦
      (mem_iInter.mp hy n).1 (mem_image_of_mem _ h)
  obtain ⟨n, hn⟩ := hx
  exact (mem_iInter.mp hy n).2 hn.symm

theorem countable_nonGdelta (i) : CountableNonGdelta (layer i) := by
  let f (d : DoubleArrow) : layer i := ⟨splitCopy i d, Or.inr (mem_range_self _)⟩
  have hc : Continuous f := (continuous_diagonal i).subtype_mk _
  refine doubleArrow_nonGdelta.map hc ?_
  intro x y e
  have h : splitCopy i x = splitCopy i y := congrArg Subtype.val e
  exact diagonal_le (by rw [h]; exact specLE_refl _)

private theorem tendsto_sequence (i : ℕ) {x : Space} (hx : x ∈ layer i) :
    Tendsto (sequence i) atTop (𝓝 x) := by
  have ht (k : ℕ) : Tendsto (fun j ↦ Prefix.slice i (j + 1)) atTop (𝓝 (Prefix.slice i k)) :=
    (Prefix.tendsto_slice i k).comp (tendsto_add_atTop_nat 1)
  rcases hx with ⟨k, rfl⟩ | ⟨d, rfl⟩
  · exact (ht (k + 1)).prodMk_nhds tendsto_const_nhds
  · exact (ht 0).prodMk_nhds
      (tendsto_const_nhds.mono_right (specLE_iff_specializes.mp (Split.le_greatest _)))

private theorem layer_compact (i) : IsCompact (layer i) := by
  refine IsCompact.union ?_ (isCompact_range (continuous_diagonal i))
  have hx : sequence i 0 ∈ layer i := Or.inl (mem_range_self _)
  simpa only [insert_eq_of_mem (mem_range_self _)] using
    (tendsto_sequence i hx).isCompact_insert_range

/-- One injective sequence converges to every point of the antichain. -/
theorem universal_limits (i) : UniversalLimits (layer i) :=
  ⟨sequence i, sequence_inj i, subset_union_left, fun _ hx ↦ tendsto_sequence i hx⟩

private theorem space_d : DSpace Space :=
  dSpace_prod_iff.mpr ⟨inferInstance, Split.dSpace⟩

/-- All conditions of the original configuration, except that the greatest
point must be exempt from the finite domination condition. Even the stronger
conclusions about compact antichains hold for fixed sets attached to the terms. -/
theorem bounded_sequence :
    DSpace Space ∧ ScottTopologySpace Space ∧ FirstCountableTopology Space ∧
    LocallyCompactSpace Space ∧ CompactSpace Space ∧ (∀ x, SpecLE x greatest) ∧
    ConfigurationAt root term {greatest} ∧
    (∀ i, IsCompact (layer i) ∧ layer i ⊆ closure {term i} ∧
      IsAntichain SpecLE (layer i) ∧ #(layer i) = continuum ∧
      ¬ Tests (layer i) ∧ CountableNonGdelta (layer i) ∧ UniversalLimits (layer i)) ∧
    ∀ V, IsOpen V → V.Nonempty → ∀ᶠ i in atTop, layer i ⊆ V := by
  have := Split.firstCountable
  have := Split.compact
  have := space_d
  have : CSpace Space := cSpace_prod_iff.mpr ⟨cSpace_of_bSpace, Split.cSpace⟩
  refine ⟨space_d, scottTopologySpace_of_cSpace_of_dSpace, inferInstance,
    locallyCompactSpace_of_cSpace, inferInstance, le_greatest, ⟨no_root_tests,
    fun i ↦ pair (Prefix.spec.mpr (empty_subset _)) (specLE_refl _), universal, ?_, ?_,
    columns⟩, fun i ↦ ⟨layer_compact i, layer_le i, layer_anti i, layer_size i,
      no_layer_tests i, countable_nonGdelta i, universal_limits i⟩, eventually_layer⟩
  · intro z hz
    have : T0Space Space := DSpace.t0
    exact finite_below universal fun h ↦ hz ((le_greatest z).antisymm (h greatest))
  · intro i j hij
    exact ⟨fun h ↦ hij.ne (Prefix.term_anti (h.map continuous_fst)),
      fun h ↦ hij.ne' (Prefix.term_anti (h.map continuous_fst))⟩

/-- One threshold for an open set works for all finite numbers of limits. -/
theorem eventually_all_limits {V : Set Space} (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, ∀ n, LimitObstruction V n (term i) := by
  filter_upwards [eventually_layer V hv hne] with i hi
  intro n
  exact ⟨layer i, layer_compact i, subset_inter hi (layer_le i), layer_anti i,
    (layer_size i).ge, no_layer_tests i, (universal_limits i).manyLimits (layer_size i) n⟩

end TopologyByExample.ScottSequences.Bounded
