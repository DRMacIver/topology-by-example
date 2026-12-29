/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Data.List.Infix
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Sequences

/-!
# Connecting private copies of converging real sequences

For each converging sequence, take a column of isolated copies of its terms.
Vertices over each term link its copy to the shared point with the same
real label. Vertices over the limit link the tail to the shared limit point.
Every clopen set is saturated for the quotient onto the reals.

The vertices branch towards more special points, so every nonempty closed
set is uncountable. The private columns allow a σ-locally finite k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequenceBridges

/-- An arbitrary converging real sequence, including constant sequences. -/
structure Column where
  /-- The successive labels in this column. -/
  term : ℕ → ℝ
  /-- The label at the limiting vertex. -/
  limit : ℝ
  /-- The successive labels converge to the label of the vertex. -/
  converges : Tendsto term atTop (𝓝 limit)

/-- The label at an ordinary index, or the limit for `none`. -/
def Column.value (s : Column) (j : Option ℕ) : ℝ := j.elim s.limit s.term

/-- Shared real points, private copies of the terms, and trees of vertices. -/
inductive Space
  | shared (x : ℝ)
  | copy (s : Column) (n : ℕ)
  | vertex (s : Column) (j : Option ℕ) (w : List ℝ)

open Space

instance : Nontrivial Space := ⟨shared 0, shared 1, fun h ↦ zero_ne_one (shared.inj h)⟩

/-- Each vertex sees the shared point with its label and all its ancestors. -/
def fixedPart (s : Column) (j : Option ℕ) (w : List ℝ) : Set Space :=
  insert (shared (s.value j)) (vertex s j '' {v | v <:+ w})

theorem finite_fixedPart (s : Column) (j : Option ℕ) (w : List ℝ) :
    (fixedPart s j w).Finite := by
  refine ((w.tails.finite_toSet.image (vertex s j)).insert (shared (s.value j))).subset ?_
  rintro _ (h | ⟨v, hv, rfl⟩)
  · exact Or.inl h
  exact Or.inr ⟨v, (List.mem_tails _ _).mpr hv, rfl⟩

/-- At a finite index one private term is required. At the limit a tail is required. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ s j w, vertex s j w ∈ U → fixedPart s j w ⊆ U ∧
    ∀ᶠ n in atTop, copy s (j.getD n) ∈ U
  isOpen_univ _ _ _ _ := ⟨subset_univ _, Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv s j w h := by
    obtain ⟨ha, hb⟩ := hu s j w h.1
    obtain ⟨hc, hd⟩ := hv s j w h.2
    exact ⟨subset_inter ha hc, hb.and hd⟩
  isOpen_sUnion _ ho s j w h := by
    obtain ⟨U, hu, hh⟩ := mem_sUnion.mp h
    obtain ⟨ha, hb⟩ := ho U hu s j w hh
    exact ⟨ha.trans (subset_sUnion_of_mem hu), hb.mono fun _ hn ↦ subset_sUnion_of_mem hu hn⟩

/-- The private tail at a limit index, and a singleton at a finite index. -/
def tail (s : Column) (j : Option ℕ) (k : ℕ) : Set Space :=
  range fun n ↦ copy s (j.getD (k + n))

/-- A countable family of basic neighbourhoods at each point. -/
def basic : Space → ℕ → Set Space
  | shared x, _ => {shared x}
  | copy s n, _ => {copy s n}
  | vertex s j w, k => fixedPart s j w ∪ tail s j k

theorem mem_basic (x : Space) (k : ℕ) : x ∈ basic x k := by
  cases x with
  | shared _ | copy _ _ => rfl
  | vertex _ _ w => exact Or.inl (Or.inr ⟨w, List.suffix_rfl, rfl⟩)

theorem isOpen_basic (x : Space) (k : ℕ) : IsOpen (basic x k) := by
  intro s j w h
  cases x with
  | shared _ | copy _ _ => cases h
  | vertex t i v =>
    rcases h with (h | ⟨u, hu, h⟩) | ⟨n, h⟩
    · cases h
    · cases h
      refine ⟨fun y hy ↦ Or.inl ?_, ?_⟩
      · rcases hy with he | ⟨a, ha, rfl⟩
        · exact Or.inl he
        exact Or.inr ⟨a, List.IsSuffix.trans ha hu, rfl⟩
      filter_upwards [eventually_ge_atTop k] with m hm
      obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
      exact Or.inr ⟨n, rfl⟩
    cases h

theorem hasBasis_nhds (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, hs⟩ ↦
    mem_of_superset ((isOpen_basic x k).mem_nhds (mem_basic x k)) hs⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | shared _ | copy _ _ => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hx)⟩
  | vertex s j w =>
    obtain ⟨ha, hb⟩ := ho s j w hx
    obtain ⟨k, hk⟩ := eventually_atTop.mp hb
    refine ⟨k, trivial, (union_subset ha ?_).trans hv⟩
    rintro _ ⟨n, rfl⟩
    exact hk _ (Nat.le_add_right k n)

instance : FirstCountableTopology Space :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

instance : LocallyCountableSpace Space where
  out x := by
    refine ⟨_, (isOpen_basic x 0).mem_nhds (mem_basic x 0), ?_⟩
    cases x with
    | shared _ | copy _ _ => exact countable_singleton _
    | vertex s j w => exact (finite_fixedPart s j w).countable.union (countable_range _)

/-- Each private tail converges to every vertex over the limit. -/
theorem tendsto_vertex (s : Column) (j : Option ℕ) (w : List ℝ) (k : ℕ) :
    Tendsto (fun n ↦ copy s (j.getD (k + n))) atTop (𝓝 (vertex s j w)) := by
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ho s j w hx).2
  exact eventually_atTop.mpr ⟨m, fun n hn ↦ hv (hm _ (hn.trans (Nat.le_add_left n k)))⟩

theorem isCompact_basic (x : Space) (k : ℕ) : IsCompact (basic x k) := by
  cases x with
  | shared _ | copy _ _ => exact isCompact_singleton
  | vertex s j w =>
    have h := (finite_fixedPart s j w).isCompact.union
      (tendsto_vertex s j w k).isCompact_insert_range
    rw [union_insert] at h
    change IsCompact (insert (vertex s j w) (basic (vertex s j w) k)) at h
    rw [insert_eq_of_mem (mem_basic _ _)] at h
    exact h

instance : PrespectralSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨k, _, hk⟩ := (hasBasis_nhds x).mem_iff.mp (ho.mem_nhds hx)
    exact ⟨_, ⟨isOpen_basic x k, isCompact_basic x k⟩, mem_basic x k, hk⟩

/-- Every vertex has an isolated shared point in each neighbourhood. -/
theorem denseIsolatedPoints : DenseIsolatedPoints Space := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U hu ⟨x, hx⟩
  cases x with
  | shared x => exact ⟨_, hx, isOpen_basic (shared x) 0⟩
  | copy s n => exact ⟨_, hx, isOpen_basic (copy s n) 0⟩
  | vertex s j w =>
    exact ⟨shared (s.value j), (hu s j w hx).1 (mem_insert _ _), isOpen_basic (shared _) 0⟩

/-- All isolated points have rank zero. Positive ranks record the depth in a tree. -/
def rank : Space → ℕ
  | shared _ | copy _ _ => 0
  | vertex _ _ w => w.length + 1

private theorem eq_of_mem_basic_of_rank {x y : Space} (h : y ∈ basic x 0)
    (he : rank x ≤ rank y) : y = x := by
  cases x with
  | shared _ | copy _ _ => exact h
  | vertex s j w =>
    rcases h with (h | ⟨v, hv, rfl⟩) | ⟨n, rfl⟩
    · subst y
      cases he
    · have hlen := List.IsSuffix.length_le hv
      exact congrArg (vertex s j) (List.IsSuffix.eq_of_length hv
        (hlen.antisymm (Nat.le_of_succ_le_succ he)))
    cases he

instance : T0Space Space := by
  refine (t0Space_iff_exists_isOpen_xor_mem _).mpr fun x y h ↦ ?_
  rcases le_total (rank x) (rank y) with hxy | hyx
  · exact ⟨_, isOpen_basic x 0, Or.inl ⟨mem_basic _ _, fun hy ↦
      h (eq_of_mem_basic_of_rank hy hxy).symm⟩⟩
  exact ⟨_, isOpen_basic y 0, Or.inr ⟨mem_basic _ _, fun hx ↦
    h (eq_of_mem_basic_of_rank hx hyx)⟩⟩

instance : SigmaDiscreteSpace Space := by
  refine ⟨fun n ↦ rank ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨rank x, rfl⟩, fun n ↦ ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_basic x 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_basic _ _, hx⟩)⟩
  rintro y ⟨h, hy⟩
  exact eq_of_mem_basic_of_rank h ((show rank x = n from hx).trans (Eq.symm hy)).le

/-- A vertex belongs to the closure of every point in its fixed part. -/
theorem specializes_vertex {s : Column} {j : Option ℕ} {w : List ℝ} {x : Space}
    (hx : x ∈ fixedPart s j w) : x ⤳ vertex s j w :=
  specializes_iff_forall_open.mpr fun _ ho hv ↦ (ho s j w hv).1 hx

/-- Finite-index vertices are also in the closure of their private points. -/
theorem copy_specializes (s : Column) (n : ℕ) (w : List ℝ) :
    copy s n ⤳ vertex s (some n) w := by
  apply specializes_iff_forall_open.mpr
  intro U ho hv
  obtain ⟨k, hk⟩ := (ho s (some n) w hv).2.exists
  exact hk

/-- Each vertex forces all its children into any closed set containing it. -/
theorem eq_empty_of_countable_closed {C : Set Space} (hc : C.Countable) (hd : IsClosed C) :
    C = ∅ := by
  have miss (s : Column) (j : Option ℕ) (w : List ℝ) : vertex s j w ∉ C := by
    intro hv
    have hi : Function.Injective (fun r ↦ vertex s j (r :: w)) := by
      intro r t he
      exact (List.cons.inj (vertex.inj he).2.2).1
    refine not_countable_univ ((hc.preimage hi).mono fun r _ ↦ ?_)
    have hs : vertex s j w ⤳ vertex s j (r :: w) :=
      specializes_vertex (Or.inr ⟨w, List.suffix_cons _ _, rfl⟩)
    exact hs.mem_closed hd hv
  apply eq_empty_iff_forall_notMem.mpr
  rintro (x | ⟨s, n⟩ | ⟨s, j, w⟩) h
  · let s : Column := ⟨fun _ ↦ x, x, tendsto_const_nhds⟩
    have hs : shared x ⤳ vertex s none [] := specializes_vertex (Or.inl rfl)
    exact miss s none [] (hs.mem_closed hd h)
  · exact miss s (some n) [] ((copy_specializes s n []).mem_closed hd h)
  exact miss s j w h

instance : PseudonormalSpace Space where
  out S T hs hd _ _ := by
    rw [eq_empty_of_countable_closed hs hd]
    exact SeparatedNhds.empty_left T

/-- In particular, no singleton is closed. -/
theorem not_hasClosedPoint : ¬ HasClosedPoint Space := by
  rintro ⟨x, hx⟩
  exact (singleton_nonempty x).ne_empty (eq_empty_of_countable_closed (countable_singleton _) hx)

/-- Index the private singletons by their positions in the columns. -/
def level : Space → ℕ
  | shared _ | vertex _ _ _ => 0
  | copy _ n => n

/-- A layer of the network consists of singletons and private tails. -/
def layer (n : ℕ) : Set (Set Space) :=
  ((fun y ↦ {y}) '' (level ⁻¹' {n})) ∪ range (fun s ↦ tail s none n)

private theorem singleton_mem (x : Space) : {x} ∈ ⋃ n, layer n :=
  mem_iUnion.mpr ⟨level x, Or.inl ⟨x, rfl, rfl⟩⟩

private theorem tail_mem (s : Column) (j : Option ℕ) (k : ℕ) :
    tail s j k ∈ ⋃ n, layer n := by
  cases j with
  | none => exact mem_iUnion.mpr ⟨k, Or.inr (mem_range_self s)⟩
  | some n =>
    have he : tail s (some n) k = {copy s n} := range_const (ι := ℕ) (c := copy s n)
    exact he.symm ▸ singleton_mem _

/-- A basic set meets at most one private column and otherwise is finite. -/
private theorem basic_shape (x : Space) :
    ∃ (s : Column) (F : Set Space), F.Finite ∧ ∀ y ∈ basic x 0,
      match y with
      | copy t _ => t = s
      | _ => y ∈ F := by
  cases x with
  | shared x =>
    refine ⟨⟨fun _ ↦ x, x, tendsto_const_nhds⟩, _, finite_singleton (shared x), ?_⟩
    rintro _ rfl
    exact rfl
  | copy s n =>
    refine ⟨s, ∅, finite_empty, ?_⟩
    rintro _ rfl
    exact rfl
  | vertex s j w =>
    refine ⟨s, _, finite_fixedPart s j w, ?_⟩
    rintro _ ((rfl | ⟨v, hv, rfl⟩) | ⟨n, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨v, hv, rfl⟩
    exact rfl

theorem locallyFinite_layer (n : ℕ) : LocallyFinite fun b : layer n ↦ b.val := by
  intro x
  obtain ⟨s, F, hf, hs⟩ := basic_shape x
  have h := ((hf.insert (copy s n)).image (fun y ↦ ({y} : Set Space))).insert (tail s none n)
  refine ⟨_, (isOpen_basic x 0).mem_nhds (mem_basic _ _),
    (h.preimage (Subtype.val_injective (p := fun y ↦ y ∈ layer n)).injOn).subset ?_⟩
  rintro ⟨V, hv⟩ ⟨y, hy, hx⟩
  have he := hs y hx
  rcases hv with ⟨z, hz, rfl⟩ | ⟨t, rfl⟩
  · obtain rfl : y = z := hy
    refine Or.inr ⟨y, ?_, rfl⟩
    cases y with
    | shared _ | vertex _ _ _ => exact Or.inr he
    | copy t m => exact Or.inl (congrArg₂ copy he (show m = n from hz))
  obtain ⟨k, rfl⟩ := hy
  exact Or.inl (congrArg (fun t ↦ tail t none n) he)

/-- Each basic set is a finite union of network members. -/
private theorem basic_union (x : Space) (k : ℕ) :
    ∃ A ⊆ ⋃ n, layer n, A.Finite ∧ ⋃₀ A = basic x k := by
  cases x with
  | shared x =>
    exact ⟨_, singleton_subset_iff.mpr (singleton_mem (shared x)), finite_singleton _,
      sUnion_singleton _⟩
  | copy s n =>
    exact ⟨_, singleton_subset_iff.mpr (singleton_mem (copy s n)), finite_singleton _,
      sUnion_singleton _⟩
  | vertex s j w =>
    let A := (fun y ↦ ({y} : Set Space)) '' fixedPart s j w
    have ha : ⋃₀ A = fixedPart s j w := by
      ext y
      simp [A]
    refine ⟨insert (tail s j k) A, insert_subset (tail_mem s j k)
      (image_subset_iff.mpr fun y _ ↦ singleton_mem y),
      ((finite_fixedPart s j w).image _).insert _, ?_⟩
    rw [sUnion_insert, ha, union_comm]
    rfl

/-- Compactness reduces a cover by basic sets to finitely many finite unions. -/
theorem isKNetwork : IsKNetwork (⋃ n, layer n) := by
  intro K hk U ho hku
  choose k _ hs using fun x : K ↦
    (hasBasis_nhds x.val).mem_iff.mp (ho.mem_nhds (hku x.property))
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun x : K ↦ basic x.val (k x))
    (fun _ ↦ isOpen_basic _ _) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, mem_basic _ _⟩
  choose A ha hfin he using fun x : K ↦ basic_union x.val (k x)
  refine ⟨⋃ x ∈ F, A x, iUnion₂_subset fun x _ ↦ ha x,
    F.finite_toSet.biUnion fun x _ ↦ hfin x, ?_⟩
  simp only [sUnion_iUnion, he]
  exact ⟨hf, iUnion₂_subset fun x _ ↦ hs x⟩

instance : SigmaLocallyFiniteKNetwork Space := ⟨layer, isKNetwork, locallyFinite_layer⟩

/-- A vertex and its shared point have the same real label. -/
def label : Space → ℝ
  | shared x => x
  | copy s n => s.term n
  | vertex s j _ => s.value j

theorem continuous_label : Continuous label := by
  apply continuous_def.mpr
  intro U hu s j w hv
  refine ⟨?_, ?_⟩
  · rintro _ (rfl | ⟨v, _, rfl⟩) <;> exact hv
  · cases j with
    | none => exact s.converges.eventually (hu.eventually_mem hv)
    | some _ => exact Eventually.of_forall fun _ ↦ hv

/-- Closed inverse images detect closed sets by testing every convergent sequence. -/
theorem isQuotientMap_label : IsQuotientMap label := by
  refine isQuotientMap_iff_isClosed.mpr ⟨fun x ↦ ⟨shared x, rfl⟩, fun U ↦
    ⟨fun hu ↦ hu.preimage continuous_label, fun hu ↦ ?_⟩⟩
  refine IsSeqClosed.isClosed fun f x hf hx ↦ ?_
  let s : Column := ⟨f, x, hx⟩
  exact hu.mem_of_tendsto (tendsto_vertex s none [] 0) (Eventually.of_forall fun n ↦ hf (0 + n))

/-- The label is an unbounded real function. -/
theorem not_pseudocompact : ¬ PseudocompactSpace Space :=
  RealExtension.not_pseudocompactSpace_of_continuous_surjective continuous_label
    isQuotientMap_label.surjective

/-- Clopen sets cannot distinguish different points carrying the same label. -/
theorem saturated {U : Set Space} (hu : IsClopen U) : label ⁻¹' (shared ⁻¹' U) = U := by
  have agree {x y : Space} (h : x ⤳ y) : x ∈ U ↔ y ∈ U :=
    ⟨h.mem_closed hu.isClosed, h.mem_open hu.isOpen⟩
  have hv (s : Column) (j : Option ℕ) (w : List ℝ) :
      shared (s.value j) ∈ U ↔ vertex s j w ∈ U :=
    agree (specializes_vertex (Or.inl rfl))
  ext x
  cases x with
  | shared _ => rfl
  | copy s n => exact (hv s (some n) []).trans (agree (copy_specializes s n [])).symm
  | vertex s j w => exact hv s j w

instance : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have hs : IsClopen (shared ⁻¹' U) := by
    rw [← isQuotientMap_label.isClopen_preimage, saturated hu]
    exact hu
  rw [← saturated hu]
  rcases isClopen_iff.mp hs with he | he
  · exact Or.inl (by rw [he, preimage_empty])
  exact Or.inr (by rw [he, preimage_univ])

end TopologyByExample.SequenceBridges
