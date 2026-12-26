/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowIncidenceOrder
public import TopologyByExample.Spaces.RowIncidenceCovers
public import Mathlib.Topology.Baire.Lemmas

/-!
# Row incidence spaces with bounded columns off finitely many rows

The two spaces differ by imposing countable support on the tests. Both
are hyperconnected coherent Scott spaces with a basis of compact opens.
The bound on columns gives submetacompactness, while uncountably many
rows with uniformly bounded finite requirements obstruct metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RowIncidence.Bounded

open Point

/-- The rows are indexed by infinite binary sequences. -/
abbrev Label := ℕ → Bool

/-- Rows containing an entry at or above level `n`. -/
def high (t : Set (Label × ℕ)) (n : ℕ) : Set Label :=
  {i | ∃ k ≥ n, (i, k) ∈ t}

/-- Outside some finite set of rows, only bounded columns occur.
The parameter `small` optionally imposes countable support. -/
def tests (small : Bool) : Family Label ℕ where
  valid t := (∃ n : ℕ, (high t n).Finite) ∧ (small = true → (Prod.fst '' t).Countable)
  mono h ht := by
    obtain ⟨⟨n, hn⟩, hc⟩ := ht
    refine ⟨⟨n, hn.subset ?_⟩, fun e ↦ (hc e).mono (image_mono h)⟩
    rintro i ⟨k, hk, hi⟩
    exact ⟨k, hk, h hi⟩
  empty := ⟨⟨0, by simp [high]⟩, by simp⟩
  row_valid i := by
    refine ⟨⟨0, (finite_singleton i).subset ?_⟩, fun _ ↦ (countable_singleton i).mono ?_⟩
    · rintro j ⟨k, _, hj⟩
      exact hj
    · rintro _ ⟨a, ha, rfl⟩
      exact ha

private theorem valid_union (small : Bool) (s t : Set (Label × ℕ))
    (hs : (tests small).valid s) (ht : (tests small).valid t) :
    (tests small).valid (s ∪ t) := by
  obtain ⟨⟨n, hn⟩, hc⟩ := hs
  obtain ⟨⟨m, hm⟩, hd⟩ := ht
  refine ⟨⟨max n m, (hn.union hm).subset ?_⟩, fun h ↦ ?_⟩
  · rintro i ⟨k, hk, hi | hi⟩
    · exact Or.inl ⟨k, (le_max_left _ _).trans hk, hi⟩
    · exact Or.inr ⟨k, (le_max_right _ _).trans hk, hi⟩
  rw [image_union]
  exact (hc h).union (hd h)

/-- The space of tests with bounded columns off finitely many rows, and its feet. -/
abbrev Space (small : Bool) := Point (tests small)

variable (small : Bool)

/-- The basis of compact open sets from finite requirements. -/
theorem prespectral : PrespectralSpace (Space small) :=
  (tests small).prespectral

/-- Finite subtests approximate all the tests. -/
theorem scott : ScottTopologySpace (Space small) :=
  (tests small).scott

/-- Binary unions preserve the bound off finitely many rows. -/
theorem coherent : CoherentSpace (Space small) :=
  (tests small).coherent (valid_union small)

/-- Any two tests have a common upper bound. -/
theorem hyperconnected : PreirreducibleSpace (Space small) :=
  (tests small).hyperconnected (valid_union small)

/-- Any cover member containing the empty test is dense. -/
theorem weaklyLindelof : WeaklyLindelofSpace (Space small) :=
  (tests small).weaklyLindelof

/-- Requiring column `n` eventually excludes all but finitely many rows at each test. -/
theorem submetacompact : SubmetacompactSpace (Space small) := by
  refine (tests small).submetacompact_iff.mpr
    ⟨fun n _ ↦ {n}, fun _ _ ↦ finite_singleton _, fun t ht ↦ ?_⟩
  obtain ⟨n, hn⟩ := ht.1
  exact ⟨n, hn.subset fun i hi ↦ ⟨n, le_rfl, hi ⟨n, rfl, rfl⟩⟩⟩

/-- With countable support the single requirement `0` suffices for point-countability. -/
theorem metaLindelof : MetaLindelofSpace (Space true) := by
  refine (tests true).metaLindelof_iff.mpr
    ⟨fun _ ↦ {0}, fun _ ↦ finite_singleton _, fun t ht ↦ ?_⟩
  have hc : (Prod.fst '' t).Countable := ht.2 rfl
  refine hc.mono ?_
  intro i hi
  exact ⟨(i, 0), hi ⟨0, rfl, rfl⟩, rfl⟩

private theorem labels_uncountable : ¬(univ : Set Label).Countable := by
  rw [not_countable_univ_iff, uncountable_iff_forall_not_surjective]
  intro g hg
  obtain ⟨n, hn⟩ := hg (fun n ↦ !(g n n))
  have he : g n n = !(g n n) := congrFun hn n
  cases h : g n n <;> simp [h] at he

private theorem common_bound {f : Label → Set ℕ} (hf : ∀ i, (f i).Finite) :
    ∃ n : ℕ, ¬{i | f i ⊆ Iio n}.Countable := by
  by_contra! h
  apply labels_uncountable
  refine (countable_iUnion h).mono fun i _ ↦ ?_
  obtain ⟨n, hn⟩ := (hf i).bddAbove
  exact mem_iUnion.mpr ⟨n + 1, fun _ hk ↦ Nat.lt_succ_of_le (hn hk)⟩

private theorem valid_rectangle (s : Set Label) (n : ℕ) (hs : small = true → s.Countable) :
    (tests small).valid (s ×ˢ Iio n) := by
  refine ⟨⟨n, finite_empty.subset ?_⟩, fun e ↦ (hs e).mono ?_⟩
  · rintro i ⟨k, hk, _, hlt⟩
    exact (not_lt.mpr hk hlt).elim
  · rintro _ ⟨a, ha, rfl⟩
    exact ha.1

private theorem rectangle_subset {f : Label → Set ℕ} {s : Set Label} {n : ℕ}
    (hs : s ⊆ {i | f i ⊆ Iio n}) : s ⊆ support f (s ×ˢ Iio n) := by
  rintro i hi _ ⟨k, hk, rfl⟩
  exact ⟨hi, hs hi hk⟩

/-- A countably infinite rectangle suffices to defeat point-finiteness. -/
theorem not_metacompact : ¬MetacompactSpace (Space true) := by
  intro h
  obtain ⟨f, hf, hfin⟩ := (tests true).metacompact_iff.mp h
  obtain ⟨n, hn⟩ := common_bound hf
  have hi : {i | f i ⊆ Iio n}.Infinite := fun he ↦ hn he.countable
  obtain ⟨s, hs, hc, hi⟩ := hi.exists_subset_countable_infinite
  exact hi ((hfin _ (valid_rectangle true s n fun _ ↦ hc)).subset (rectangle_subset hs))

/-- Without the restriction on support, an uncountable rectangle defeats point-countability. -/
theorem not_metaLindelof : ¬MetaLindelofSpace (Space false) := by
  intro h
  obtain ⟨f, hf, hc⟩ := (tests false).metaLindelof_iff.mp h
  obtain ⟨n, hn⟩ := common_bound hf
  let s := {i | f i ⊆ Iio n}
  exact hn ((hc _ (valid_rectangle false s n (by simp))).mono (rectangle_subset subset_rfl))

/-- Entries in distinct rows at increasing levels give dense opens with empty intersection. -/
theorem not_baire : ¬BaireSpace (Space small) := by
  intro h
  have : PreirreducibleSpace (Space small) := hyperconnected small
  have hi : (univ : Set Label).Infinite := fun he ↦ labels_uncountable he.countable
  obtain ⟨e, he⟩ := Set.Infinite.natEmbedding _ hi
  let j : ℕ → Label := Subtype.val ∘ e
  have hj : Function.Injective j := Subtype.val_injective.comp he
  let G (n : ℕ) := ⋃ k ≥ n, (tests small).cone {(j k, k)}
  have ho (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (tests small).open_cone (finite_singleton (j k, k))
  have hd (n : ℕ) : Dense (G n) := by
    apply (ho n).dense
    refine ⟨test ⟨row ℕ (j n), (tests small).row_valid _⟩, mem_iUnion₂.mpr ⟨n, le_rfl, ?_⟩⟩
    exact (tests small).test_mem_cone.mpr (singleton_subset_iff.mpr rfl)
  obtain ⟨x, hx⟩ := (h.baire_property G ho hd).nonempty
  cases x with
  | foot i =>
    obtain ⟨_, _, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
    exact hmem
  | test t =>
    obtain ⟨n, hn⟩ := t.property.1
    obtain ⟨b, hb⟩ := (hn.preimage hj.injOn).bddAbove
    obtain ⟨k, hk, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (max n (b + 1)))
    have hkb : k ≤ b := hb (show j k ∈ high t.val n from
      ⟨k, (le_max_left _ _).trans hk, singleton_subset_iff.mp hmem⟩)
    exact Nat.not_succ_le_self b ((le_max_right _ _).trans (hk.trans hkb))

end TopologyByExample.RowIncidence.Bounded
