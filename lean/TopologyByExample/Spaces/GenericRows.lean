/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Cofinite rows with a generic point

Every nonempty open set contains the generic point and all but finitely
many points of each row. An injective sequence in a single row converges
everywhere. Compact sets meet only finitely many rows, so the space is
hemicompact and nowhere locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.GenericRows

/-- A countable grid with an additional generic point. -/
inductive Space
  /-- The generic point. -/
  | tip
  /-- The point with index `j` in row `i`. -/
  | pt (i j : ℕ)

open Space

instance : Nontrivial Space := ⟨tip, pt 0 0, by simp⟩

instance : Countable Space := by
  let code : Space → Option (ℕ × ℕ)
    | tip => none
    | pt i j => some (i, j)
  apply Function.Injective.countable (f := code)
  rintro (_ | _) (_ | _) h <;> simp_all [code]

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → tip ∈ U ∧ ∀ i, {j | pt i j ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h := by
    obtain ⟨htu, hfu⟩ := hu (h.mono inter_subset_left)
    obtain ⟨htv, hfv⟩ := hv (h.mono inter_subset_right)
    refine ⟨⟨htu, htv⟩, fun i ↦ ((hfu i).union (hfv i)).subset fun j hj ↦ ?_⟩
    exact not_and_or.mp hj
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    obtain ⟨ht, hf⟩ := hs U hu ⟨x, hx⟩
    exact ⟨mem_sUnion_of_mem ht hu, fun i ↦ (hf i).subset fun _ h h' ↦
      h (mem_sUnion_of_mem h' hu)⟩

instance : HasGenericPoint Space :=
  ⟨tip, fun x ↦ specializes_iff_forall_open.mpr fun _ hu hx ↦ (hu ⟨x, hx⟩).1⟩

private theorem closed_of_finite_rows {A : Set Space} (ht : tip ∉ A)
    (hf : ∀ i, {j | pt i j ∈ A}.Finite) : IsClosed A := by
  rw [← isOpen_compl_iff]
  exact fun _ ↦ ⟨ht, fun i ↦ by simpa using hf i⟩

private theorem closed_pt (i j : ℕ) : IsClosed ({pt i j} : Set Space) :=
  closed_of_finite_rows (by simp) fun k ↦
    (finite_singleton j).subset fun _ h ↦ (pt.inj h).2

instance : T0Space Space where
  t0 x y h := by
    have he := inseparable_iff_forall_isClosed.mp h
    cases x with
    | pt i j => exact ((he _ (closed_pt i j)).mp rfl : y = pt i j).symm
    | tip =>
      cases y with
      | tip => rfl
      | pt i j => exact (he _ (closed_pt i j)).mpr rfl

instance : FrechetUrysohnSpace Space where
  closure_subset_seqClosure A x hx := by
    by_cases ht : tip ∈ A
    · exact ⟨fun _ ↦ tip, fun _ ↦ ht, tendsto_nhds.mpr fun _ hu h ↦
        Eventually.of_forall fun _ ↦ (hu ⟨x, h⟩).1⟩
    by_cases hf : ∀ i, {j | pt i j ∈ A}.Finite
    · rw [(closed_of_finite_rows ht hf).closure_eq] at hx
      exact subset_seqClosure hx
    obtain ⟨i, hi⟩ := not_forall.mp hf
    let e := (show {j | pt i j ∈ A}.Infinite from hi).natEmbedding
    refine ⟨fun n ↦ pt i (e n), fun n ↦ (e n).property, tendsto_nhds.mpr ?_⟩
    intro U hu h
    have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
      ((hu ⟨x, h⟩).2 i).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at he
    exact he.mono fun _ hn ↦ not_not.mp hn

private theorem compact_of_bound {K : Set Space} {n : ℕ}
    (h : ∀ i j, pt i j ∈ K → i ≤ n) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨ht, hf⟩ := ho a ⟨x, ha⟩
  have hfin : (K \ U a).Finite := by
    refine ((finite_Iic n).biUnion fun i _ ↦ (hf i).image (pt i)).subset ?_
    rintro (_ | ⟨i, j⟩) ⟨hk, hn⟩
    · exact (hn ht).elim
    exact mem_iUnion₂.mpr ⟨i, h i j hk, j, hn, rfl⟩
  obtain ⟨F, hF⟩ := hfin.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert a F, fun y hy ↦ ?_⟩
  by_cases ha : y ∈ U a
  · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, ha⟩
  obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp (hF ⟨hy, ha⟩)
  exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hyb⟩

/-- A set is compact exactly when its row indices are bounded. -/
theorem compact_iff (K : Set Space) : IsCompact K ↔ ∃ n, ∀ i j, pt i j ∈ K → i ≤ n := by
  classical
  refine ⟨fun hk ↦ ?_, fun ⟨_, h⟩ ↦ compact_of_bound h⟩
  choose! f hf using (fun i (h : ∃ j, pt i j ∈ K) ↦ h)
  let U (n : ℕ) : Set Space := {x | match x with
    | tip => True
    | pt i j => i ≤ n ∨ j ≠ f i}
  have ho (n : ℕ) : IsOpen (U n) := fun _ ↦
    ⟨trivial, fun i ↦ (finite_singleton (f i)).subset fun j h ↦
      by_contra fun h' ↦ h (Or.inr h')⟩
  have hc : K ⊆ ⋃ n, U n := by
    rintro (_ | ⟨i, j⟩) _
    · exact mem_iUnion.mpr ⟨0, trivial⟩
    exact mem_iUnion.mpr ⟨i, Or.inl le_rfl⟩
  have hm : Monotone U := by
    rintro a b hab (_ | ⟨i, j⟩) h
    · trivial
    exact (show i ≤ a ∨ j ≠ f i from h).imp_left (fun h' ↦ h'.trans hab)
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hc (directed_of_isDirected_le hm)
  refine ⟨n, fun i j hij ↦ ?_⟩
  exact (show i ≤ n ∨ f i ≠ f i from hn (hf i ⟨j, hij⟩)).resolve_right (not_not.mpr rfl)

/-- The generic point and finitely many initial rows exhaust all compact sets. -/
theorem hemicompact : CompactTests.Hemicompact Space := by
  let K (n : ℕ) : Set Space := {x | match x with
    | tip => True
    | pt i _ => i ≤ n}
  refine ⟨K, fun n ↦ compact_of_bound (n := n) (fun _ _ h ↦ h), fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := (compact_iff A).mp ha
  refine ⟨n, ?_⟩
  rintro (_ | ⟨i, j⟩) h
  · trivial
  exact hn i j h

/-- Every nonempty open set meets rows arbitrarily far out. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hk ↦ not_nonempty_iff_eq_empty.mp fun h ↦ ?_⟩
  obtain ⟨n, hn⟩ := (compact_iff K).mp hk
  obtain ⟨j, hj⟩ := (((show IsOpen (interior K) from isOpen_interior) h).2 (n + 1)).exists_notMem
  exact Nat.not_succ_le_self n (hn _ j (interior_subset (not_not.mp hj)))

end TopologyByExample.GenericRows
