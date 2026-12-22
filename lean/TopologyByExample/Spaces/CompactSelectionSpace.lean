/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionOracle
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# A space of labelled countable ordinals with ladder convergence

Ladders converge to prescribed points and have a common filter member in
their labels. Diamond guesses force every neighbourhood to contain, up to
countably many exceptions, a set defined by a finite membership test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter TopologicalSpace

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics

/-- Labels range over a filter. A ladder has a common lower bound among the
labels, and converges to its endpoint in the topology of finite tests. -/
structure System where
  /-- Filter of labels. -/
  F : Filter ℕ
  /-- The label at each countable ordinal. -/
  label : I → Set ℕ
  /-- Each label belongs to the filter. -/
  mem : ∀ i, label i ∈ F
  /-- Each filter member occurs as a label. -/
  onto : ∀ A ∈ F, ∃ i, label i = A
  /-- Points of each ladder. -/
  row : I → Set I
  /-- Endpoint of each ladder. -/
  tip : I → I
  /-- Each ladder lies below its index. -/
  below : ∀ a, row a ⊆ Iio a
  /-- A bounded initial part of a ladder is finite. -/
  thin : ∀ a b : I, b < a → (row a ∩ Iio b).Finite
  /-- Every positive finite test at the endpoint holds on a tail. -/
  converge : ∀ a (t : Finset ℕ), (t : Set ℕ) ⊆ label (tip a) →
    {i ∈ row a | ¬(t : Set ℕ) ⊆ label i}.Finite
  /-- There is a filter member contained in every label on a ladder. -/
  common : ∀ a, ∃ A ∈ F, ∀ i ∈ row a, A ⊆ label i
  /-- Uncountably many approximations at every precision contain a whole ladder. -/
  guess : ∀ (x : I) (S : Set I),
    (∀ t : Finset ℕ, (t : Set ℕ) ⊆ label x → ¬{i ∈ S | (t : Set ℕ) ⊆ label i}.Countable) →
    ∃ a, tip a = x ∧ row a ⊆ S ∧ (row a).Infinite
  /-- A nonzero limit closure point with an empty ladder. -/
  quiet : ∀ f : I → I, ∃ a : I, IsSuccLimit a ∧ row a = ∅ ∧ ∀ b < a, f b < a

/-- A countable ordinal in the ladder topology. -/
structure Point (d : System) where
  /-- Underlying ordinal. -/
  idx : I

variable {d : System}

open Point

instance : TopologicalSpace (Point d) where
  IsOpen U := ∀ a, mk (d.tip a) ∈ U → {i ∈ d.row a | mk i ∉ U}.Finite
  isOpen_univ := fun _ _ ↦ finite_empty.subset fun _ h ↦ (h.2 trivial).elim
  isOpen_inter U V hu hv a h := by
    refine ((hu a h.1).union (hv a h.2)).subset fun i hi ↦ ?_
    by_cases h' : mk i ∈ U
    · exact Or.inr ⟨hi.1, fun h'' ↦ hi.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨hi.1, h'⟩
  isOpen_sUnion S hs a h := by
    obtain ⟨U, hU, ht⟩ := h
    exact (hs U hU a ht).subset fun i hi ↦ ⟨hi.1, fun hm ↦ hi.2 ⟨U, hU, hm⟩⟩

/-- Each finite test of label membership is open. -/
theorem isOpen_test (t : Finset ℕ) :
    IsOpen {x : Point d | (t : Set ℕ) ⊆ d.label x.idx} :=
  fun a h ↦ d.converge a t h

/-- A neighbourhood contains a positive finite test apart from countably many points. -/
theorem test_of_open {U : Set (Point d)} (hu : IsOpen U) {x : I} (hx : mk x ∈ U) :
    ∃ t : Finset ℕ, (t : Set ℕ) ⊆ d.label x ∧
      {i : I | mk i ∉ U ∧ (t : Set ℕ) ⊆ d.label i}.Countable := by
  by_contra! hn
  obtain ⟨a, ha, hs, hi⟩ := d.guess x {i | mk i ∉ U} hn
  exact hi ((hu a (ha.symm ▸ hx)).subset fun _ h ↦ ⟨h, hs h⟩)

/-- A ladder together with its endpoint and the point indexing the ladder. -/
def piece (d : System) (a : I) : Set (Point d) :=
  insert (mk (d.tip a)) (insert (mk a) (mk '' d.row a))

/-- Each ladder piece is compact. -/
theorem compact_piece (a : I) : IsCompact (piece d a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hf : (piece d a \ U i).Finite := by
    refine (((ho i a hi).image mk).insert (mk a)).subset ?_
    rintro x ⟨hx, hn⟩
    rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
    · exact (hn hi).elim
    · exact mem_insert _ _
    exact mem_insert_of_mem _ ⟨b, ⟨hb, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

/-- The convergent ladder pieces suffice to detect openness. -/
instance : CompactlyCoherentSpace (Point d) := by
  apply CompactlyCoherentSpace.of_isOpen
  intro U hu a ha
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (hu _ (compact_piece (d := d) a))
  have hm (x : Point d) (hx : x ∈ piece d a) : x ∈ V ↔ x ∈ U :=
    Set.ext_iff.mp he ⟨x, hx⟩
  refine (hv a ((hm _ (mem_insert _ _)).mpr ha)).subset ?_
  rintro i ⟨hi, hn⟩
  exact ⟨hi, fun h ↦ hn ((hm _ (mem_insert_of_mem _ (mem_insert_of_mem _
    (mem_image_of_mem _ hi)))).mp h)⟩

/-- A subset of a compact set that meets each ladder finitely is finite. -/
theorem finite_trace {K : Set (Point d)} (hk : IsCompact K)
    {s : Set I} (hs : ∀ a, (d.row a ∩ s).Finite) (h : ∀ i ∈ s, mk i ∈ K) : s.Finite := by
  have hc (t : Set I) (ht : t ⊆ s) : IsClosed (mk '' t : Set (Point d)) := by
    rw [← isOpen_compl_iff]
    intro a _
    refine (hs a).subset fun i hi ↦ ⟨hi.1, ?_⟩
    obtain ⟨j, hj, he⟩ := not_not.mp hi.2
    exact (Point.mk.inj he) ▸ ht hj
  have hf : (mk '' s : Set (Point d)).Finite := by
    apply (hk.of_isClosed_subset (hc s Subset.rfl) (image_subset_iff.mpr h)).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨a, ha, rfl⟩
    refine ⟨_, (hc (s \ {a}) sdiff_subset).isOpen_compl, ?_⟩
    ext x
    constructor
    · rintro ⟨hn, b, hb, rfl⟩
      have hba : b = a := by_contra fun hne ↦ hn ⟨b, ⟨hb, hne⟩, rfl⟩
      exact congrArg mk hba
    rintro rfl
    refine ⟨?_, mem_image_of_mem _ ha⟩
    rintro ⟨b, hb, he⟩
    exact hb.2 (Point.mk.inj he)
  exact hf.of_finite_image fun _ _ _ _ he ↦ Point.mk.inj he

end TopologyByExample.LabelledLadders
