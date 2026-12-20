/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A generic point with open tails of a grid

Every nonempty open set contains the generic point and all rows from
some index onward. This makes for a countable neighbourhood base at
each point. Each row is closed discrete, so no compact set has interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GenericTails

/-- A countable grid with one additional point. -/
inductive Space
  /-- The generic point. -/
  | tip
  /-- The point with index j in row i. -/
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
  IsOpen U := U.Nonempty → tip ∈ U ∧ ∃ n, ∀ i ≥ n, ∀ j, pt i j ∈ U
  isOpen_univ := fun _ ↦ ⟨trivial, 0, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv h := by
    obtain ⟨h1, m, hm⟩ := hu (h.mono inter_subset_left)
    obtain ⟨h2, n, hn⟩ := hv (h.mono inter_subset_right)
    exact ⟨⟨h1, h2⟩, max m n, fun i hi j ↦
      ⟨hm i (le_of_max_le_left hi) j, hn i (le_of_max_le_right hi) j⟩⟩
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    obtain ⟨ht, n, hn⟩ := hs U hu ⟨x, hx⟩
    exact ⟨mem_sUnion_of_mem ht hu, n, fun i hi j ↦ mem_sUnion_of_mem (hn i hi j) hu⟩

instance : HasGenericPoint Space :=
  ⟨tip, fun x ↦ specializes_iff_forall_open.mpr fun _ hu hx ↦ (hu ⟨x, hx⟩).1⟩

private theorem closed_pt (i j : ℕ) : IsClosed ({pt i j} : Set Space) := by
  refine isOpen_compl_iff.mp fun _ ↦ ⟨by simp, i + 1, ?_⟩
  intro k hk l he
  exact (Nat.ne_of_gt hk) (pt.inj he).1

instance : T0Space Space where
  t0 x y h := by
    have he := inseparable_iff_forall_isClosed.mp h
    cases x with
    | pt i j => exact ((he _ (closed_pt i j)).mp rfl : y = pt i j).symm
    | tip =>
      cases y with
      | tip => rfl
      | pt i j => exact (he _ (closed_pt i j)).mpr rfl

instance : FirstCountableTopology Space := by
  refine ⟨fun x ↦ ?_⟩
  let B (n : ℕ) : Set Space := insert x (insert tip (⋃ i ≥ n, range (pt i)))
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) B := by
    rw [hasBasis_iff]
    intro U
    constructor
    · intro hu
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨ht, n, hn⟩ := ho ⟨x, hx⟩
      refine ⟨n, trivial, insert_subset (hv hx) (insert_subset (hv ht) ?_)⟩
      apply iUnion₂_subset
      intro i hi
      rintro _ ⟨j, rfl⟩
      exact hv (hn i hi j)
    rintro ⟨n, _, hn⟩
    have ho : IsOpen (B n) := fun _ ↦ ⟨.inr (.inl rfl), n,
      fun i hi j ↦ .inr (.inr (mem_iUnion₂.mpr ⟨i, hi, mem_range_self j⟩))⟩
    exact mem_of_superset (ho.mem_nhds (mem_insert _ _)) hn
  exact hb.isCountablyGenerated

/-- A compact set has finite intersection with every row and conversely. -/
theorem compact_iff (K : Set Space) :
    IsCompact K ↔ ∀ i, {j | pt i j ∈ K}.Finite := by
  classical
  constructor
  · intro hk i
    let U (n : ℕ) := {x : Space | ∀ j, x = pt i j → j ≤ n}
    have ho (n : ℕ) : IsOpen (U n) := fun _ ↦ ⟨by simp [U], i + 1,
      fun k hk _ _ he ↦ False.elim (Nat.ne_of_gt hk (pt.inj he).1)⟩
    have hcov : K ⊆ ⋃ n, U n := by
      rintro (_ | ⟨k, j⟩) _
      · exact mem_iUnion.mpr ⟨0, by simp [U]⟩
      exact mem_iUnion.mpr ⟨j, fun _ h ↦ le_of_eq (pt.inj h).2.symm⟩
    have hm : Monotone U := fun _ _ h _ hx j he ↦ (hx j he).trans h
    obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hcov hm.directed_le
    exact (finite_Iic n).subset fun j hj ↦ hn hj j rfl
  intro hf
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨ht, n, hn⟩ := ho a ⟨x, ha⟩
  have hfin : (K \ U a).Finite := by
    refine ((finite_Iio n).biUnion fun i _ ↦ (hf i).image (pt i)).subset ?_
    rintro (_ | ⟨i, j⟩) ⟨hk, hu⟩
    · exact (hu ht).elim
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hu (hn i h j), j, hk, rfl⟩
  obtain ⟨F, hF⟩ := hfin.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert a F, fun y hy ↦ ?_⟩
  by_cases ha : y ∈ U a
  · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, ha⟩
  obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp (hF ⟨hy, ha⟩)
  exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hyb⟩

/-- Every nonempty open set contains an entire infinite row. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hk ↦ not_nonempty_iff_eq_empty.mp fun h ↦ ?_⟩
  obtain ⟨_, n, hn⟩ := (show IsOpen (interior K) from isOpen_interior) h
  obtain ⟨j, hj⟩ := ((compact_iff K).mp hk n).exists_notMem
  exact hj (show pt n j ∈ K from interior_subset (hn n le_rfl j))

end TopologyByExample.GenericTails
