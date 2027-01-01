/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A bounded universal sequence with separating decreasing sequences

A point consists of a set of natural numbers and a set of markers.
For each initial segment through n included in the point, at least
one marker in row n must be present. This condition is preserved by
directed unions. Each finite set of requirements inside a point extends
to a finite point by supplying the finitely many missing markers.

The ith term omits just i and has all markers in rows strictly below i.
Two different terms together contain every natural number. A decreasing
sequence of upper bounds can discard the markers in one row one by one,
so no lower bound can itself be above two terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Scott6120.Prefix

/-- Ordinary elements and markers indexed by a row and column. -/
abbrev Atom := ℕ ⊕ (ℕ × ℕ)

open Sum

/-- Every complete prefix must be witnessed by at least one marker. -/
@[ext] structure Point where
  /-- The set of ordinary elements and markers. -/
  val : Set Atom
  /-- A witness in each required row. -/
  row : ∀ n, (∀ i ≤ n, inl i ∈ val) → ∃ k, inr (n, k) ∈ val

/-- A basic open set specifies finitely many ordinary elements and markers. -/
def box (F : Set Atom) : Set Point := {x | F ⊆ x.val}

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ F : Set Atom, F.Finite ∧ F ⊆ x.val ∧ box F ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, empty_subset _, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨F, hf, hfx, hfu⟩ := hu x hx.1
    obtain ⟨G, hg, hgx, hgv⟩ := hv x hx.2
    exact ⟨_, hf.union hg, union_subset hfx hgx, fun y hy ↦
      ⟨hfu (subset_union_left.trans hy), hgv (subset_union_right.trans hy)⟩⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨F, hf, hfx, hfu⟩ := hs U hu x hx
    exact ⟨F, hf, hfx, hfu.trans (subset_sUnion_of_mem hu)⟩

theorem open_box {F : Set Atom} (h : F.Finite) : IsOpen (box F) :=
  fun _ hx ↦ ⟨F, h, hx, Subset.rfl⟩

theorem spec {x y : Point} : SpecLE x y ↔ x.val ⊆ y.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h a ha
    exact singleton_subset_iff.mp
      (h _ (open_box (finite_singleton a)) (singleton_subset_iff.mpr ha))
  · intro h U hu hx
    obtain ⟨F, -, hf, hsub⟩ := hu x hx
    exact hsub (hf.trans h)

instance : T0Space Point :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦ Point.ext (subset_antisymm
    (spec.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec.mp (specLE_iff_specializes.mpr h.specializes)))

instance : SecondCountableTopology Point := by
  let B (F : Finset Atom) := box F
  have h : IsTopologicalBasis (range B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact open_box F.finite_toSet
    intro x U hx hu
    obtain ⟨F, hf, hfx, hsub⟩ := hu x hx
    exact ⟨box F, ⟨hf.toFinset, by simp [B]⟩, hfx, hsub⟩
  exact ⟨⟨_, countable_range _, h.eq_generateFrom⟩⟩

/-- Fill only the rows for which all required ordinary elements are present. -/
private theorem complete_finite (x : Point) {F : Set Atom} (hf : F.Finite) (hs : F ⊆ x.val) :
    ∃ y : Point, y.val.Finite ∧ F ⊆ y.val ∧ y.val ⊆ x.val := by
  let D := {n : ℕ | ∀ i ≤ n, inl i ∈ F}
  have hd : D.Finite :=
    (hf.preimage (f := inl) inl_injective.injOn).subset fun n hn ↦ hn n le_rfl
  have : Finite D := hd
  choose k hk using fun n : D ↦ x.row n fun i hi ↦ hs (n.property i hi)
  let tag (n : D) : Atom := inr (n.val, k n)
  refine ⟨⟨F ∪ range tag, ?_⟩, hf.union (finite_range tag), subset_union_left,
    union_subset hs (range_subset_iff.mpr hk)⟩
  intro n hn
  have h : n ∈ D := by
    intro i hi
    exact (hn i hi).resolve_right (by rintro ⟨m, hm⟩; cases hm)
  exact ⟨k ⟨n, h⟩, Or.inr (mem_range_self (⟨n, h⟩ : D))⟩

instance : BSpace Point where
  exists_open_saturation U hu x hx := by
    obtain ⟨F, hf, hfx, hsub⟩ := hu x hx
    obtain ⟨y, hy, hfy, hyx⟩ := complete_finite x hf hfx
    have he : saturation ({y} : Set Point) = box y.val := by
      ext z
      rw [saturation_singleton_eq]
      exact spec
    exact ⟨y, hsub hfy, he.symm ▸ open_box hy, he.symm ▸ (show x ∈ box y.val from hyx)⟩

private theorem finite_bound {D : Set Point} (hne : D.Nonempty) (hd : DirectedOn SpecLE D)
    {F : Set Atom} (hf : F.Finite) (hs : F ⊆ ⋃ x ∈ D, x.val) :
    ∃ y ∈ D, F ⊆ y.val := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, empty_subset _⟩
  | @insert a F _ _ ih =>
    obtain ⟨x, hx, ha⟩ := mem_iUnion₂.mp (hs (mem_insert _ _))
    obtain ⟨y, hy, hf⟩ := ih ((subset_insert _ _).trans hs)
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact ⟨z, hz, insert_subset (spec.mp hxz ha) (hf.trans (spec.mp hyz))⟩

instance : DSpace Point where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    have valid (n : ℕ) (hn : ∀ i ≤ n, inl i ∈ ⋃ x ∈ D, x.val) :
        ∃ k, inr (n, k) ∈ ⋃ x ∈ D, x.val := by
      obtain ⟨x, hx, hs⟩ := finite_bound hne hd ((finite_Iic n).image inl)
        (image_subset_iff.mpr hn)
      obtain ⟨k, hk⟩ := x.row n fun i hi ↦ hs (mem_image_of_mem _ hi)
      exact ⟨k, mem_iUnion₂.mpr ⟨x, hx, hk⟩⟩
    let s : Point := ⟨⋃ x ∈ D, x.val, valid⟩
    refine ⟨s, ⟨fun x hx ↦ spec.mpr (subset_biUnion_of_mem hx),
      fun y hy ↦ spec.mpr (iUnion₂_subset fun x hx ↦ spec.mp (hy x hx))⟩, ?_⟩
    refine mem_closure_iff.mpr fun U hu hs ↦ ?_
    obtain ⟨F, hf, hfs, hsub⟩ := hu s hs
    obtain ⟨x, hx, hfx⟩ := finite_bound hne hd hf hfs
    exact ⟨x, hsub hfx, hx⟩

/-- No ordinary elements and no markers. -/
def least : Point := ⟨∅, fun n hn ↦ (hn n le_rfl).elim⟩

/-- All ordinary elements and all markers. -/
def greatest : Point := ⟨univ, fun _ _ ↦ ⟨0, trivial⟩⟩

instance : Nonempty Point := ⟨least⟩

instance : CompactSpace Point where
  isCompact_univ := by
    have h : saturation ({least} : Set Point) = univ := by
      rw [saturation_singleton_eq]
      exact eq_univ_of_forall fun _ ↦ spec.mpr (empty_subset _)
    exact h ▸ isCompact_saturation_singleton least

private theorem tendsto_of_mem {p : ℕ → Point} {x : Point}
    (h : ∀ a ∈ x.val, ∀ᶠ i in atTop, a ∈ (p i).val) : Tendsto p atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨F, hf, hs, hsub⟩ := hu x hx
  exact (hf.eventually_all.mpr (fun a ha ↦ h a (hs ha))).mono fun _ h ↦
    hsub (fun a ha ↦ h a ha)

/-- Keep the ordinary elements of S other than i, and the rows of markers below i. -/
def omitAt (i : ℕ) (S : Set ℕ) : Point where
  val := {a | Sum.elim (fun j ↦ j ≠ i ∧ j ∈ S) (fun p ↦ p.1 < i) a}
  row n hn := by
    by_cases h : n < i
    · exact ⟨0, h⟩
    exact ((hn i (le_of_not_gt h)).1 rfl).elim

/-- The ith term omits i and includes all markers from rows below i. -/
def term (i : ℕ) := omitAt i univ

/-- Omit one more ordinary element, strictly past the first omission. -/
def slice (i k : ℕ) := omitAt i {i + 1 + k}ᶜ

/-- A common predecessor for all points in the ith slice. -/
def approx (i : ℕ) := omitAt i (Iio i)

theorem term_anti {i j : ℕ} (h : SpecLE (term i) (term j)) : i = j := by
  by_contra he
  exact (spec.mp h (show inl j ∈ (term i).val from ⟨Ne.symm he, trivial⟩)).1 rfl

theorem slice_anti {i k l : ℕ} (h : SpecLE (slice i k) (slice i l)) : k = l := by
  by_contra he
  have hm : inl (i + 1 + l) ∈ (slice i k).val :=
    ⟨by omega, show i + 1 + l ≠ i + 1 + k by omega⟩
  exact (spec.mp h hm).2 rfl

theorem slice_le (i k : ℕ) : SpecLE (slice i k) (term i) := by
  apply spec.mpr
  rintro (j | p) h
  · exact ⟨h.1, trivial⟩
  · exact h

theorem approx_le (i k : ℕ) : SpecLE (approx i) (slice i k) := by
  apply spec.mpr
  rintro (j | p) h
  · have hj : j < i := h.2
    exact ⟨h.1, show j ≠ i + 1 + k by omega⟩
  · exact h

theorem tendsto_approx : Tendsto approx atTop (𝓝 greatest) := by
  apply tendsto_of_mem
  rintro (j | p) -
  · exact (eventually_gt_atTop j).mono fun i hi ↦ ⟨hi.ne, hi⟩
  · exact eventually_gt_atTop p.1

/-- The slice converges to each of its own terms. -/
theorem tendsto_slice (i l : ℕ) : Tendsto (slice i) atTop (𝓝 (slice i l)) := by
  apply tendsto_of_mem
  rintro (j | p) h
  · exact (eventually_gt_atTop j).mono fun k hk ↦ ⟨h.1, show j ≠ i + 1 + k by omega⟩
  · exact Eventually.of_forall fun _ ↦ h

theorem compact_slice (i : ℕ) : IsCompact (range (slice i)) := by
  simpa only [insert_eq_of_mem (mem_range_self _)] using
    (tendsto_slice i 0).isCompact_insert_range

/-- At stage k, remove the first k markers of row n. -/
def column (n k : ℕ) : Point where
  val := {a | Sum.elim (fun _ ↦ True) (fun p ↦ p.1 = n → k ≤ p.2) a}
  row _ _ := ⟨k, fun _ ↦ le_rfl⟩

theorem column_dec (n k : ℕ) : SpecLE (column n (k + 1)) (column n k) := by
  apply spec.mpr
  rintro (j | p) h
  · trivial
  · exact fun he ↦ (Nat.le_succ k).trans (h he)

theorem term_le_column {i n : ℕ} (hi : i ≤ n) (k : ℕ) : SpecLE (term i) (column n k) := by
  apply spec.mpr
  rintro (j | p) h
  · trivial
  · exact fun he ↦ ((show p.1 < i from h).not_ge (hi.trans_eq he.symm)).elim

/-- Completeness of the ordinary prefix would force a marker in row n. -/
theorem column_separates {i j n : ℕ} {z : Point} (hij : i < j)
    (hz : ∀ k, SpecLE z (column n k)) (hi : SpecLE (term i) z) (hj : SpecLE (term j) z) :
    False := by
  have full (l : ℕ) : inl l ∈ z.val := by
    by_cases he : l = i
    · exact spec.mp hj (show inl l ∈ (term j).val from ⟨he ▸ hij.ne, trivial⟩)
    exact spec.mp hi (show inl l ∈ (term i).val from ⟨he, trivial⟩)
  obtain ⟨k, hk⟩ := z.row n fun l _ ↦ full l
  exact (Nat.not_succ_le_self k) (spec.mp (hz (k + 1)) hk rfl)

end TopologyByExample.OpenProblems.Scott6120.Prefix
