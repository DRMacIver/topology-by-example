/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottPrefixMarkers
public import TopologyByExample.Wip.ScottSplitChains
public import TopologyByExample.Wip.ScottManyLimits
import TopologyByExample.Spaces.PowerCardinalities

/-!
# The bounded case with separating columns and large antichains

In a first-countable locally compact Scott dcpo, the existence of a
sequence converging to every point forces a greatest point. We realise
all the other conditions of the sequence reduction in one such dcpo.
Every point except the greatest dominates only finitely many terms.

Below each term put a compact antichain of cardinality continuum with
no countable family of open tests. In the same antichain one injective
sequence has infinitely many distinct limits outside its range. Every
nonempty open set eventually contains these antichains in their entirety.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.OpenProblems.Scott6120.Bounded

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

/-- A compact antichain below the ith term. -/
def layer (i : ℕ) : Set Space :=
  range (Prefix.slice i) ×ˢ range (Split.copy i)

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
  rintro ⟨a, b⟩ ⟨⟨k, rfl⟩, ⟨d, rfl⟩⟩
  exact pair (Prefix.slice_le i k) (Split.le_greatest _)

private theorem eventually_layer (V : Set Space) (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, layer i ⊆ V := by
  obtain ⟨x, hx⟩ := hne
  have ht : Tendsto (fun i ↦ (Prefix.approx i, Split.approx i)) atTop (𝓝 greatest) :=
    Prefix.tendsto_approx.prodMk_nhds Split.tendsto_approx
  have hm := specLE_iff_forall_isOpen.mp (le_greatest x) V hv hx
  filter_upwards [ht.eventually (hv.mem_nhds hm)] with i hi
  rintro ⟨a, b⟩ ⟨⟨k, rfl⟩, ⟨d, rfl⟩⟩
  exact specLE_iff_forall_isOpen.mp
    (pair (Prefix.approx_le i k) (Split.approx_le i d)) V hv hi

theorem universal (x : Space) : Tendsto term atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun V hv hx ↦ ?_
  filter_upwards [eventually_layer V hv ⟨x, hx⟩] with i hi
  have hm : (Prefix.slice i 0, Split.copy i ⊥) ∈ layer i :=
    ⟨mem_range_self _, mem_range_self _⟩
  exact specLE_iff_forall_isOpen.mp (layer_le i hm) V hv (hi hm)

private theorem layer_compact (i) : IsCompact (layer i) :=
  (Prefix.compact_slice i).prod (isCompact_range (Split.continuous_copy i))

private theorem layer_anti (i) : IsAntichain SpecLE (layer i) := by
  rintro ⟨a, b⟩ ⟨⟨k, rfl⟩, ⟨x, rfl⟩⟩ ⟨c, d⟩ ⟨⟨l, rfl⟩, ⟨y, rfl⟩⟩ hne h
  obtain rfl := Prefix.slice_anti (h.map continuous_fst)
  obtain rfl := Split.copy_anti (h.map continuous_snd)
  exact hne rfl

private theorem layer_size (i) : #(layer i) = continuum := by
  have ha : Function.Injective (Prefix.slice i) := by
    intro k l he
    exact Prefix.slice_anti (by rw [he]; exact specLE_refl _)
  have hb : Function.Injective (Split.copy i) := by
    intro x y he
    exact Split.copy_anti (by rw [he]; exact specLE_refl _)
  have he : #DoubleArrow = continuum := PowerCardinalities.doubleArrow
  rw [layer, ← range_prodMap]
  simpa only [lift_id, mk_prod, mk_nat, he, aleph0_mul_continuum] using
    mk_range_eq_of_injective (ha.prodMap hb)

private theorem no_layer_tests (i) : ¬ Tests (layer i) := by
  rintro ⟨U, hu, hs⟩
  let f (d : DoubleArrow) : Space := (Prefix.slice i 0, Split.copy i d)
  have hc : Continuous f := continuous_const.prodMk (Split.continuous_copy i)
  have hm (d) : f d ∈ layer i := ⟨mem_range_self _, mem_range_self _⟩
  refine Split.no_tests (fun n ↦ f ⁻¹' U n) (fun n ↦ (hu n).preimage hc) ?_
  intro x y h
  have he := hs _ (hm x) _ (hm y) h
  exact Split.copy_anti ((show SpecLE (f x) (f y) from he ▸ specLE_refl _).map
    continuous_snd)

/-- One injective sequence suffices for countably many distinct limits. -/
def InfiniteLimits (A : Set Space) : Prop :=
  ∃ a q : ℕ → Space, Function.Injective a ∧ Function.Injective q ∧
    range a ⊆ A ∧ ∀ k, q k ∈ A \ range a ∧ Tendsto a atTop (𝓝 (q k))

theorem infinite_limits (i) : InfiniteLimits (layer i) := by
  let f (k : ℕ) : Space := (Prefix.slice i k, Split.copy i ⊥)
  have hf : Function.Injective f := by
    intro k l he
    exact Prefix.slice_anti ((show SpecLE (f k) (f l) from he ▸ specLE_refl _).map
      continuous_fst)
  have hm (k) : f k ∈ layer i := ⟨mem_range_self _, mem_range_self _⟩
  have hs : StrictMono (fun k : ℕ ↦ 2 * k) :=
    fun _ _ h ↦ Nat.mul_lt_mul_of_pos_left h (by decide)
  refine ⟨fun k ↦ f (2 * k), fun k ↦ f (2 * k + 1), fun k l h ↦ hs.injective (hf h),
    fun k l h ↦ hs.injective (Nat.add_right_cancel (hf h)),
    range_subset_iff.mpr fun k ↦ hm _, fun k ↦ ⟨⟨hm _, ?_⟩, ?_⟩⟩
  · rintro ⟨l, hl⟩
    have : 2 * l = 2 * k + 1 := hf hl
    omega
  · exact ((Prefix.tendsto_slice i (2 * k + 1)).comp hs.tendsto_atTop).prodMk_nhds
      tendsto_const_nhds

private theorem space_d : DSpace Space :=
  dSpace_prod_iff.mpr ⟨inferInstance, Split.dSpace⟩

/-- All conditions of the original configuration, except that the greatest
point must be exempt from the finite domination condition. Even the stronger
conclusions about compact antichains hold for fixed sets attached to the terms. -/
theorem bounded_sequence :
    DSpace Space ∧ ScottTopologySpace Space ∧ FirstCountableTopology Space ∧
    LocallyCompactSpace Space ∧ CompactSpace Space ∧ (∀ x, SpecLE x greatest) ∧
    ¬ ScottIdeals.CountableTests root ∧ (∀ i, SpecLE root (term i)) ∧
    (∀ x, Tendsto term atTop (𝓝 x)) ∧
    (∀ z ≠ greatest, {i | SpecLE (term i) z}.Finite) ∧
    (∀ i j, i < j → ¬ SpecLE (term i) (term j) ∧ ¬ SpecLE (term j) (term i)) ∧
    (∀ F : Set ℕ, F.Finite → ∃ a : ℕ → Space, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
      (∀ i ∈ F, term i ∈ bounds a) ∧
      ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (term i) z → ¬ SpecLE (term j) z) ∧
    (∀ i, IsCompact (layer i) ∧ layer i ⊆ closure {term i} ∧
      IsAntichain SpecLE (layer i) ∧ #(layer i) = continuum ∧
      ¬ Tests (layer i) ∧ InfiniteLimits (layer i)) ∧
    ∀ V, IsOpen V → V.Nonempty → ∀ᶠ i in atTop, layer i ⊆ V := by
  have := Split.firstCountable
  have := Split.compact
  have := space_d
  have : CSpace Space := cSpace_prod_iff.mpr ⟨cSpace_of_bSpace, Split.cSpace⟩
  refine ⟨space_d, scottTopologySpace_of_cSpace_of_dSpace, inferInstance,
    locallyCompactSpace_of_cSpace, inferInstance, le_greatest, no_root_tests,
    fun i ↦ pair (Prefix.spec.mpr (empty_subset _)) (specLE_refl _), universal, ?_, ?_,
    columns, fun i ↦ ⟨layer_compact i, layer_le i, layer_anti i, layer_size i,
      no_layer_tests i, infinite_limits i⟩, eventually_layer⟩
  · intro z hz
    have : T0Space Space := DSpace.t0
    have hn : greatest ∈ (closure ({z} : Set Space))ᶜ :=
      fun h ↦ hz ((le_greatest z).antisymm h)
    obtain ⟨n, h⟩ := eventually_atTop.mp ((universal greatest).eventually
      (isClosed_closure.isOpen_compl.mem_nhds hn))
    exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun he ↦ h i he hi
  · intro i j hij
    exact ⟨fun h ↦ hij.ne (Prefix.term_anti (h.map continuous_fst)),
      fun h ↦ hij.ne' (Prefix.term_anti (h.map continuous_fst))⟩

/-- One threshold for an open set works for all finite numbers of limits. -/
theorem eventually_all_limits {V : Set Space} (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, ∀ n, LimitObstruction V n (term i) := by
  filter_upwards [eventually_layer V hv hne] with i hi
  obtain ⟨a, q, ha, hq, hr, hm⟩ := infinite_limits i
  intro n
  exact ⟨layer i, layer_compact i, subset_inter hi (layer_le i), layer_anti i,
    (layer_size i).ge, no_layer_tests i, a, q ∘ Fin.val, ha, hq.comp Fin.val_injective,
    hr, fun k ↦ hm k.val⟩

end TopologyByExample.OpenProblems.Scott6120.Bounded
