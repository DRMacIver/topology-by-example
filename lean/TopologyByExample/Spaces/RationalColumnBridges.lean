/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledLevels
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Topology.Sequences

/-!
# Doubled bridges over rational columns

The countable isolated grid has one column for each rational. Each column
specialises to a pair of indistinguishable points. Every pair of rational
sequences with a common real limit gives another pair of indistinguishable
points at which both sequences of grid points converge.

This gives a separable, connected, limit point compact space with a compact
open basis and a continuous surjection onto the real line. The heights of
the grid points give a σ-locally finite network and point-finite refinements
of countable open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RationalColumnBridges

/-- A label for each column and each pair of sequences with a common limit. -/
inductive Label
  | column (q : ℚ)
  | bridge (r : ℝ) (s : Bool → ℕ → ℚ)
      (h : ∀ b, Tendsto (fun n ↦ (s b n : ℝ)) atTop (𝓝 r))

/-- The countable grid and the two vertices of each label. -/
inductive Space
  | grid (q : ℚ) (n : ℕ)
  | vertex (l : Label) (j : Bool)

open Label Space

instance : Nontrivial Space := ⟨grid 0 0, grid 0 1, by simp⟩

/-- Column vertices see their entire column. Bridge vertices see two tails. -/
def start : Label → ℕ → ℕ
  | column _, _ => 0
  | bridge .., k => k

/-- The sequences for a column are both the enumeration of that column. -/
def track : Label → Bool → ℕ → Space
  | column q, _, n => grid q n
  | bridge _ s _, b, n => grid (s b n) n

/-- The two vertices and the required part of each sequence. -/
def block (l : Label) (k : ℕ) : Set Space :=
  range (vertex l) ∪ ⋃ b, range fun n ↦ track l b (start l k + n)

theorem track_mem {l : Label} (b : Bool) {k m : ℕ} (hm : start l k ≤ m) :
    track l b m ∈ block l k := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
  exact Or.inr (mem_iUnion.mpr ⟨b, mem_range_self n⟩)

/-- A decreasing open neighbourhood base at each point. -/
def basic : Space → ℕ → Set Space
  | grid q n, _ => {grid q n}
  | vertex l _, k => block l k

theorem mem_basic (x : Space) (k : ℕ) : x ∈ basic x k := by
  cases x with
  | grid _ _ => rfl
  | vertex _ j => exact Or.inl (mem_range_self j)

private theorem basic_mono {x : Space} {k m : ℕ} (h : k ≤ m) : basic x m ⊆ basic x k := by
  cases x with
  | grid _ _ => exact subset_rfl
  | vertex l j =>
    have hs : start l k ≤ start l m := by cases l <;> first | exact h | exact le_rfl
    rintro y (hy | hy)
    · exact Or.inl hy
    obtain ⟨b, n, rfl⟩ := mem_iUnion.mp hy
    exact track_mem b (hs.trans (Nat.le_add_right _ _))

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := h U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_grid (q : ℚ) (n : ℕ) : IsOpen ({grid q n} : Set Space) := by
  rintro _ rfl
  exact ⟨0, subset_rfl⟩

private theorem label_of_mem {l t : Label} {j : Bool} {k : ℕ}
    (h : vertex t j ∈ block l k) : t = l := by
  rcases h with ⟨b, h⟩ | h
  · exact (vertex.inj h).1.symm
  obtain ⟨b, n, he⟩ := mem_iUnion.mp h
  cases l <;> cases he

theorem isOpen_basic (x : Space) (k : ℕ) : IsOpen (basic x k) := by
  cases x with
  | grid q n => exact isOpen_grid q n
  | vertex l j =>
    rintro (⟨q, n⟩ | ⟨t, b⟩) h
    · exact ⟨0, singleton_subset_iff.mpr h⟩
    obtain rfl := label_of_mem h
    exact ⟨k, subset_rfl⟩

theorem hasBasis_nhds (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun h ↦ ?_, fun ⟨k, _, hs⟩ ↦
    mem_of_superset ((isOpen_basic x k).mem_nhds (mem_basic x k)) hs⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk⟩ := ho x hx
  exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology Space :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

theorem tendsto_track (l : Label) (b j : Bool) (m : ℕ) :
    Tendsto (fun n ↦ track l b (m + n)) atTop (𝓝 (vertex l j)) := by
  apply (hasBasis_nhds _).tendsto_right_iff.mpr
  intro k _
  exact (eventually_ge_atTop (start l k)).mono fun n hn ↦
    track_mem b (hn.trans (Nat.le_add_left n m))

theorem isCompact_basic (x : Space) (k : ℕ) : IsCompact (basic x k) := by
  cases x with
  | grid _ _ => exact isCompact_singleton
  | vertex l j =>
    change IsCompact (block l k)
    rw [block, union_iUnion]
    refine isCompact_iUnion fun b ↦ ?_
    have h := (finite_range (vertex l)).isCompact.union
      (tendsto_track l b j (start l k)).isCompact_insert_range
    rw [union_insert, insert_eq_of_mem (Or.inl (mem_range_self j))] at h
    exact h

instance : PrespectralSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨k, hk⟩ := ho x hx
    exact ⟨_, ⟨isOpen_basic x k, isCompact_basic x k⟩, mem_basic x k, hk⟩

/-- The isolated grid is dense even at the bridge vertices. -/
theorem dense_grid : Dense (range fun i : ℚ × ℕ ↦ grid i.1 i.2) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | grid q n => exact ⟨_, hx, (q, n), rfl⟩
  | vertex l j =>
    obtain ⟨k, hk⟩ := ho _ hx
    refine ⟨_, hk (track_mem false le_rfl), ?_⟩
    cases l with
    | column q => exact ⟨(q, 0), rfl⟩
    | bridge _ s _ => exact ⟨(s false k, k), rfl⟩

instance : SeparableSpace Space := ⟨_, countable_range _, dense_grid⟩

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  dense_grid.mono (range_subset_iff.mpr fun i ↦ isOpen_grid i.1 i.2)

/-- Each grid point has the label of the column containing it. -/
def label : Space → Label
  | grid q _ => column q
  | vertex l _ => l

theorem specializes_vertex (j : Bool) (x : Space) : x ⤳ vertex (label x) j := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  apply hk
  cases x with
  | grid q n => exact track_mem (l := column q) false (Nat.zero_le n)
  | vertex _ b => exact Or.inl (mem_range_self b)

/-- Every point specialises to a distinct member of its label class. -/
theorem not_hasClosedPoint : ¬ HasClosedPoint Space := by
  rintro ⟨x, hx⟩
  obtain ⟨b, hb⟩ : ∃ b : Bool, x ≠ vertex (label x) b := by
    cases x with
    | grid _ _ => exact ⟨false, by simp⟩
    | vertex l b => exact ⟨!b, by cases b <;> simp⟩
  exact hb.symm ((specializes_vertex b x).mem_closed hx rfl)

/-- Splitting each pair into two layers suffices for σ-discreteness. -/
def rank : Space → ℕ
  | grid .. => 0
  | vertex _ b => b.toNat + 1

instance : SigmaDiscreteSpace Space := by
  refine ⟨fun n ↦ rank ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨rank x, rfl⟩, fun n ↦ ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_basic x 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_basic _ _, hx⟩)⟩
  rintro y ⟨h, hy⟩
  have he := (show rank x = n from hx).trans (Eq.symm (show rank y = n from hy))
  cases x with
  | grid _ _ => exact h
  | vertex l j =>
    cases y with
    | grid _ _ => cases he
    | vertex t b =>
      obtain rfl := label_of_mem h
      cases j <;> cases b <;> first | rfl | cases he

/-- The grid is placed at positive heights. -/
def height : Space → ℕ
  | grid _ n => n + 1
  | vertex .. => 0

private theorem near (x : Space) (k : ℕ) :
    {y | label y = label x ∨ k < height y} ∈ 𝓝 x := by
  refine mem_of_superset ((isOpen_basic x k).mem_nhds (mem_basic x k)) ?_
  cases x with
  | grid q n =>
    rintro _ rfl
    exact Or.inl rfl
  | vertex l j =>
    rintro y (⟨b, rfl⟩ | h)
    · exact Or.inl rfl
    obtain ⟨b, n, rfl⟩ := mem_iUnion.mp h
    cases l with
    | column _ => exact Or.inl rfl
    | bridge _ _ _ => exact Or.inr (Nat.lt_succ_of_le (Nat.le_add_right k n))

instance : SigmaLocallyFiniteNetwork Space := by
  apply LabelledLevels.network label height near
  intro x y hl hh
  cases x with
  | vertex l j =>
    change label y = l at hl
    subst l
    exact specializes_vertex j y
  | grid q n =>
    have he : y = grid q n := by
      cases y <;> simp_all [height, label]
    exact he ▸ specializes_rfl

instance : CountablyMetacompactSpace Space := by
  refine LabelledLevels.countablyMetacompact label height near ?_
    (fun l ↦ vertex l false) (specializes_vertex false)
  intro x h
  cases x with
  | grid q n => exact isOpen_grid q n
  | vertex _ _ => exact (Nat.not_lt_zero _ h).elim

/-- A column carries its rational value and a bridge the common limit. -/
noncomputable def Label.real : Label → ℝ
  | column q => q
  | bridge r _ _ => r

/-- The real label of a point. -/
noncomputable def value (x : Space) : ℝ := (label x).real

theorem continuous_value : Continuous value := by
  apply continuous_def.mpr
  intro U ho x hx
  cases x with
  | grid q n => exact ⟨0, singleton_subset_iff.mpr hx⟩
  | vertex l j =>
    cases l with
    | column q =>
      refine ⟨0, ?_⟩
      rintro y (⟨b, rfl⟩ | h)
      · exact hx
      obtain ⟨b, n, rfl⟩ := mem_iUnion.mp h
      exact hx
    | bridge r s hs =>
      have ht : ∀ᶠ n in atTop, ∀ b, (s b n : ℝ) ∈ U :=
        eventually_all.mpr fun b ↦ (hs b).eventually (ho.eventually_mem hx)
      obtain ⟨k, hk⟩ := eventually_atTop.mp ht
      refine ⟨k, ?_⟩
      rintro y (⟨b, rfl⟩ | h)
      · exact hx
      obtain ⟨b, n, rfl⟩ := mem_iUnion.mp h
      exact hk _ (Nat.le_add_right k n) b

/-- Both sequences may coincide, so every real number occurs. -/
theorem real_image : Continuous value ∧ Function.Surjective value := by
  refine ⟨continuous_value, fun r ↦ ?_⟩
  obtain ⟨s, -, -, hs⟩ := Real.exists_seq_rat_strictMono_tendsto r
  exact ⟨vertex (bridge r (fun _ ↦ s) (fun _ ↦ hs)) false, rfl⟩

theorem not_pseudocompact : ¬ PseudocompactSpace Space := by
  intro h
  have hb : BddAbove (range value) :=
    (h.bddAbove_and_bddBelow_range ⟨value, continuous_value⟩).1
  rw [real_image.2.range_eq] at hb
  exact not_bddAbove_univ hb

private def columns (H : Set Space) : Set ℝ :=
  (fun q : ℚ ↦ (q : ℝ)) '' {q | vertex (column q) false ∈ H}

private theorem columns_nonempty {H : Set Space} (hc : IsClopen H) (hne : H.Nonempty) :
    (univ ∩ closure (columns H)).Nonempty := by
  obtain ⟨_, hx, ⟨q, n⟩, rfl⟩ := dense_iff_inter_open.mp dense_grid H hc.isOpen hne
  exact ⟨q, mem_univ _, subset_closure ⟨q,
    (specializes_vertex false (grid q n)).mem_closed hc.isClosed hx, rfl⟩⟩

private theorem exists_track {H : Set Space} (hc : IsClopen H) {r : ℝ}
    (hr : r ∈ closure (columns H)) :
    ∃ s : ℕ → ℚ, Tendsto (fun n ↦ (s n : ℝ)) atTop (𝓝 r) ∧ ∀ n, grid (s n) n ∈ H := by
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hr
  choose s hs he using hf
  refine ⟨s, by rwa [show (fun n ↦ (s n : ℝ)) = f from funext he], fun n ↦ ?_⟩
  exact (specializes_vertex false (grid (s n) n)).mem_open hc.isOpen (hs n)

/-- A common closure point of the two sets of rational labels would yield
a bridge converging from both sides of the clopen partition. -/
private theorem disjoint_column_closures {H : Set Space} (hc : IsClopen H) :
    Disjoint (closure (columns H)) (closure (columns Hᶜ)) := by
  refine disjoint_left.mpr fun r hr hr' ↦ ?_
  obtain ⟨a, ha, h⟩ := exists_track hc hr
  obtain ⟨d, hd, h'⟩ := exists_track hc.compl hr'
  let s (b : Bool) := if b then a else d
  have hs (b : Bool) : Tendsto (fun n ↦ (s b n : ℝ)) atTop (𝓝 r) := by
    cases b
    · exact hd
    exact ha
  let l := bridge r s hs
  have ht (b : Bool) : Tendsto (fun n ↦ grid (s b n) n) atTop (𝓝 (vertex l false)) := by
    simpa only [zero_add, l, track] using tendsto_track l b false 0
  exact (hc.compl.isClosed.mem_of_tendsto (ht false) (Eventually.of_forall h'))
    (hc.isClosed.mem_of_tendsto (ht true) (Eventually.of_forall h))

instance : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun H hc ↦ ?_
  rcases H.eq_empty_or_nonempty with he | h
  · exact Or.inl he
  rcases Hᶜ.eq_empty_or_nonempty with he | h'
  · exact Or.inr (by simpa using congrArg compl he)
  have hcov : (univ : Set ℝ) ⊆ closure (columns H) ∪ closure (columns Hᶜ) := by
    rw [← closure_union]
    intro x _
    refine closure_mono ?_ (Rat.denseRange_cast x)
    rintro _ ⟨q, rfl⟩
    by_cases hq : vertex (column q) false ∈ H
    · exact Or.inl ⟨q, hq, rfl⟩
    exact Or.inr ⟨q, hq, rfl⟩
  obtain ⟨r, -, hr, hr'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    isClosed_closure isClosed_closure hcov (columns_nonempty hc h) (columns_nonempty hc.compl h')
  exact (disjoint_left.mp (disjoint_column_closures hc) hr hr').elim

end TopologyByExample.RationalColumnBridges
