/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.WayBelowUltrafilter
public import TopologyByExample.Theorems.SigmaDiscreteCharacter
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Rat.Encodable

/-!
# Rational interval levels over the real line with a generic point

A rational interval specifies a discrete level of real coordinates. A
neighbourhood at a node contains a patch on all sufficiently high levels,
as well as one isolated generic point. Compact patches in the real line
and intermediate levels give core compactness. The discrete levels give
a countability obstruction to local σ-compactness and to a σ-locally
finite network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GenericIntervals

/-- Levels are indexed by nonempty rational intervals. -/
abbrev Level := {i : ℚ × ℚ // i.1 < i.2}

/-- One isolated point and the nodes on the levels. -/
inductive Space
  | hub
  | node (x : ℝ) (i : Level)

open Space

instance : Nontrivial Space :=
  ⟨hub, node 0 ⟨(0, 1), zero_lt_one⟩, by nofun⟩

/-- The horizontal coordinate of a node, extended by zero at the generic point. -/
def coord : Space → ℝ
  | hub => 0
  | node x _ => x

/-- The generic point and the patch on every level above the threshold. -/
def tail (A : Set ℝ) (r : ℚ) : Set Space :=
  {z | match z with
    | hub => True
    | node x i => x ∈ A ∧ r < i.val.1}

theorem tail_mono {A B : Set ℝ} {r t : ℚ} (hs : A ⊆ B) (h : r ≤ t) :
    tail A t ⊆ tail B r := by
  rintro (_ | ⟨x, i⟩) hx
  · trivial
  exact ⟨hs hx.1, h.trans_lt hx.2⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x i, node x i ∈ U →
    ∃ A : Set ℝ, IsOpen A ∧ x ∈ A ∧ ∃ r < i.val.2, tail A r ⊆ U
  isOpen_univ _ i _ :=
    ⟨univ, isOpen_univ, mem_univ _, i.val.1, i.property, subset_univ _⟩
  isOpen_inter _ _ hu hv x i h := by
    obtain ⟨A, ho, ha, r, hr, hs⟩ := hu x i h.1
    obtain ⟨B, hp, hb, t, ht, hw⟩ := hv x i h.2
    exact ⟨A ∩ B, ho.inter hp, ⟨ha, hb⟩, max r t, max_lt hr ht,
      subset_inter ((tail_mono inter_subset_left (le_max_left _ _)).trans hs)
        ((tail_mono inter_subset_right (le_max_right _ _)).trans hw)⟩
  isOpen_sUnion _ h x i hx := by
    obtain ⟨U, hu, hy⟩ := mem_sUnion.mp hx
    obtain ⟨A, ho, ha, t, ht, hs⟩ := h U hu x i hy
    exact ⟨A, ho, ha, t, ht, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_hub : IsOpen ({hub} : Set Space) :=
  fun _ _ h ↦ by cases h

theorem isOpen_tail {A : Set ℝ} (ha : IsOpen A) (r : ℚ) : IsOpen (tail A r) :=
  fun _ i h ↦ ⟨A, ha, h.1, r, h.2.trans i.property, Subset.rfl⟩

/-- A basic neighbourhood at a node. -/
def basic (x : ℝ) (i : Level) (A : Set ℝ) (r : ℚ) : Set Space :=
  {node x i} ∪ tail A r

theorem isOpen_basic {x : ℝ} {i : Level} {A : Set ℝ} {r : ℚ}
    (ho : IsOpen A) (ha : x ∈ A) (hr : r < i.val.2) : IsOpen (basic x i A r) := by
  intro y j h
  rcases h with he | h
  · obtain ⟨rfl, rfl⟩ := node.inj (mem_singleton_iff.mp he)
    exact ⟨A, ho, ha, r, hr, subset_union_right⟩
  exact ⟨A, ho, h.1, r, h.2.trans j.property, subset_union_right⟩

theorem dense_hub : Dense ({hub} : Set Space) := by
  refine dense_iff_inter_open.mpr fun U ho ⟨z, hz⟩ ↦ ⟨hub, ?_, rfl⟩
  cases z with
  | hub => exact hz
  | node x i =>
    obtain ⟨_, -, -, _, -, hs⟩ := ho x i hz
    exact hs trivial

instance : HasGenericPoint Space := HasGenericPoint.iff_dense.mpr ⟨_, dense_hub⟩

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  dense_hub.mono (singleton_subset_iff.mpr isOpen_hub)

theorem not_hasClosedPoint : ¬ HasClosedPoint Space := by
  rintro ⟨z, hz⟩
  cases z with
  | hub =>
    have hn : node 0 ⟨(0, 1), zero_lt_one⟩ ≠ hub := by nofun
    obtain ⟨_, -, -, _, -, hs⟩ := hz.isOpen_compl _ _ hn
    exact hs (show hub ∈ tail _ _ from trivial) rfl
  | node x i =>
    obtain ⟨b, hb⟩ := exists_lt i.val.1
    obtain ⟨a, ha⟩ := exists_lt b
    let j : Level := ⟨(a, b), ha⟩
    have hn : node x j ≠ node x i := fun h ↦
      (hb.trans i.property).ne (congrArg (fun k : Level ↦ k.val.2) (node.inj h).2)
    obtain ⟨A, -, hx, r, hr, hs⟩ := hz.isOpen_compl x j hn
    exact hs (show node x i ∈ tail A r from ⟨hx, hr.trans hb⟩) rfl

instance : FirstCountableTopology Space where
  nhds_generated_countable z := by
    cases z with
    | hub =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp isOpen_hub]
      infer_instance
    | node x i =>
      let B := countableBasis ℝ
      have : Countable B := (countable_countableBasis ℝ).to_subtype
      have hb : (𝓝 (node x i)).HasBasis
          (fun k : B × ℚ ↦ x ∈ k.1.val ∧ k.2 < i.val.2)
          (fun k ↦ basic x i k.1.val k.2) := by
        refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
        · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
          obtain ⟨A, hp, ha, r, hr, ht⟩ := ho x i hx
          obtain ⟨W, hw, hm, hs⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open ha hp
          exact ⟨(⟨W, hw⟩, r), ⟨hm, hr⟩, (union_subset (singleton_subset_iff.mpr hx)
            ((tail_mono hs le_rfl).trans ht)).trans hv⟩
        rintro ⟨k, hk, hs⟩
        have ho : IsOpen k.1.val := (isBasis_countableBasis ℝ).isOpen k.1.property
        exact mem_of_superset ((isOpen_basic ho hk.1 hk.2).mem_nhds (Or.inl rfl)) hs
      exact hb.isCountablyGenerated

instance : TDSpace Space where
  isLocallyClosed_singleton := by
    rintro (_ | ⟨x, i⟩)
    · exact isOpen_hub.isLocallyClosed
    have ho : IsOpen (basic x i univ i.val.1) := isOpen_basic isOpen_univ (mem_univ _) i.property
    refine ⟨_, _, ho, (isOpen_tail isOpen_univ i.val.1).isClosed_compl, Subset.antisymm
      (singleton_subset_iff.mpr ⟨Or.inl rfl, fun h ↦ (lt_irrefl i.val.1) h.2⟩) ?_⟩
    exact fun _ h ↦ h.1.resolve_right h.2

instance : SigmaDiscreteSpace Space := by
  let D : Option Level → Set Space
    | none => {hub}
    | some i => range fun x ↦ node x i
  have hd (j) : IsDiscrete (D j) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    cases j with
    | none =>
      rintro z (hz : z = hub)
      exact ⟨_, isOpen_hub, hz.symm ▸ inter_self _⟩
    | some i =>
      rintro _ ⟨x, rfl⟩
      have ho : IsOpen (basic x i univ i.val.1) := isOpen_basic isOpen_univ (mem_univ _) i.property
      refine ⟨_, ho, Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨Or.inl rfl, mem_range_self x⟩)⟩
      rintro _ ⟨hx, y, rfl⟩
      exact hx.resolve_right fun h ↦ (lt_irrefl i.val.1) h.2
  obtain ⟨e, he⟩ := (countable_univ : (univ : Set (Option Level)).Countable).exists_eq_range
    univ_nonempty
  refine ⟨fun n ↦ D (e n), eq_univ_of_forall ?_, fun n ↦ hd (e n)⟩
  suffices ∀ z, ∃ j, z ∈ D j from fun z ↦ by
    obtain ⟨j, hj⟩ := this z
    obtain ⟨n, rfl⟩ := show j ∈ range e from he ▸ mem_univ _
    exact mem_iUnion.mpr ⟨n, hj⟩
  rintro (_ | ⟨x, i⟩)
  · exact ⟨none, rfl⟩
  exact ⟨some i, mem_range_self x⟩

/-- Shrink the horizontal patch to the interior of a compact subset and
raise the threshold. A level between the two thresholds supplies a limit. -/
theorem wayBelow_basic (x : ℝ) (i : Level) {A K : Set ℝ} (hk : IsCompact K)
    (hs : K ⊆ A) {r t : ℚ} (h : r < t) :
    WayBelowOpen (basic x i (interior K) t) (basic x i A r) := by
  refine wayBelowOpen_iff_ultrafilter.mpr
    ⟨union_subset_union_right _ (tail_mono (interior_subset.trans hs) h.le), fun u hu ↦ ?_⟩
  rcases Ultrafilter.union_mem_iff.mp hu with hpt | ht
  · exact ⟨_, Or.inl rfl, (Filter.le_pure_iff.mpr hpt).trans (pure_le_nhds _)⟩
  by_cases hh : ({hub} : Set Space) ∈ u
  · exact ⟨hub, Or.inr trivial, (Filter.le_pure_iff.mpr hh).trans (pure_le_nhds _)⟩
  have hm : K ∈ u.map coord := by
    change coord ⁻¹' K ∈ u
    refine mem_of_superset (inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr hh) ht) ?_
    rintro (_ | ⟨y, j⟩) hy
    · exact (hy.1 rfl).elim
    exact (show y ∈ K from interior_subset hy.2.1)
  obtain ⟨y, hy, hlim⟩ := hk.ultrafilter_le_nhds' (u.map coord) hm
  obtain ⟨a, hra, hat⟩ := exists_between h
  obtain ⟨b, hab, hbt⟩ := exists_between hat
  let j : Level := ⟨(a, b), hab⟩
  refine ⟨node y j, Or.inr ⟨hs hy, hra⟩, fun U hU ↦ ?_⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨B, hp, hb, s, hsb, hw⟩ := ho y j hx
  have hB : coord ⁻¹' B ∈ u := hlim (hp.mem_nhds hb)
  refine mem_of_superset (inter_mem hB ht) (Subset.trans ?_ (hw.trans hv))
  rintro (_ | ⟨z, k⟩) hz
  · trivial
  exact ⟨hz.1, (hsb.trans hbt).trans hz.2.2⟩

instance : CoreCompactSpace Space where
  exists_wayBelowOpen U ho z hz := by
    cases z with
    | hub =>
      refine ⟨_, isOpen_hub, rfl, singleton_subset_iff.mpr hz, fun 𝒰 _ hc ↦ ?_⟩
      obtain ⟨V, hv, hn⟩ := mem_sUnion.mp (hc hz)
      exact ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton V,
        singleton_subset_iff.mpr (mem_sUnion.mpr ⟨V, rfl, hn⟩)⟩
    | node x i =>
      obtain ⟨A, hp, ha, r, hr, hs⟩ := ho x i hz
      obtain ⟨K, hk, hx, hK⟩ := exists_compact_subset hp ha
      obtain ⟨t, hrt, ht⟩ := exists_between hr
      exact ⟨_, isOpen_basic isOpen_interior hx ht, Or.inl rfl, WayBelowOpen.mono Subset.rfl
        (wayBelow_basic x i hk hK hrt) (union_subset (singleton_subset_iff.mpr hz) hs)⟩

/-- An entire vertical fibre can be deleted while keeping the complement open. -/
theorem isClosed_fibre (x : ℝ) : IsClosed (range (node x)) := by
  refine isOpen_compl_iff.mp ?_
  intro y j hy
  have hne : y ≠ x := by
    rintro rfl
    exact hy (mem_range_self j)
  refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, hne, j.val.1, j.property, ?_⟩
  rintro _ hz ⟨i, rfl⟩
  exact hz.1 rfl

/-- A compact set can visit only countably many horizontal coordinates. -/
theorem compactSetsCountable : CompactSetsCountable Space := by
  intro K hk
  obtain ⟨S, -, hc, hs⟩ := SigmaDiscreteSpace.countable_subset_of_compact hk
  refine (((hc.image coord).biUnion fun x _ ↦ countable_range (node x)).insert hub).mono ?_
  rintro (_ | ⟨x, i⟩) hx
  · exact Or.inl rfl
  refine Or.inr (mem_iUnion₂.mpr ⟨x, ?_, mem_range_self i⟩)
  by_contra hn
  have hm : S ⊆ (range (node x))ᶜ := by
    rintro _ hu ⟨j, rfl⟩
    exact hn ⟨_, hu, rfl⟩
  exact hs _ (isClosed_fibre x).isOpen_compl hm hx (mem_range_self i)

/-- A neighbourhood at a node contains a real interval's worth of points
at one higher level. -/
theorem uncountable_nhds_node {x : ℝ} {i : Level} {U : Set Space} (hu : U ∈ 𝓝 (node x i)) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, hp, ha, r, hr, hs⟩ := ho x i hx
  obtain ⟨a, b, hab, hw⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hp.mem_nhds ha)
  obtain ⟨c, hbc⟩ := exists_gt i.val.2
  let j : Level := ⟨(i.val.2, c), hbc⟩
  have hm : Ioo a b ⊆ coord '' U :=
    fun y hy ↦ ⟨node y j, hv (hs ⟨hw hy, hr⟩), rfl⟩
  exact (hab.1.trans hab.2).not_ge (Cardinal.Real.Ioo_countable_iff.mp ((hc.image coord).mono hm))

theorem not_locallyCountable : ¬ LocallyCountableSpace Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out (node 0 ⟨(0, 1), zero_lt_one⟩)
  exact uncountable_nhds_node hu hc

end TopologyByExample.GenericIntervals
