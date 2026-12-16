/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# `TopologyByExample.Spaces.SparseTwin050`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.MultiFan
section _Consolidated_001

/-!
# A compact first-countable T₁ space which is neither locally compact nor coherent

A countable grid has two limit points. The first sees tails of whole rows and the
second has cofinite neighbourhoods. A row is closed and discrete away from the second
point. The first column converges to both points but is not compact on its own.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable metric fan with a second limit point having cofinite neighbourhoods. -/
inductive MultiFan
  /-- The limit of the rows. -/
  | p
  /-- The point with cofinite neighbourhoods. -/
  | q
  /-- An isolated point on the grid. -/
  | pt (i j : ℕ)

namespace MultiFan

/-- Basic neighbourhoods indexed by the cutoff for the rows or the sum of the indices. -/
def basic (x : MultiFan) (n : ℕ) : Set MultiFan :=
  insert x {y | ∃ i j, y = pt i j ∧ ((x = p ∧ n ≤ i) ∨ (x = q ∧ n ≤ i + j))}

private theorem basic_mono {x : MultiFan} {m n : ℕ} (h : m ≤ n) :
    basic x n ⊆ basic x m := by
  rintro y (hy | ⟨i, j, rfl, h'⟩)
  · exact Or.inl hy
  exact Or.inr ⟨i, j, rfl, h'.imp (And.imp_right (h.trans ·)) (And.imp_right (h.trans ·))⟩

instance : TopologicalSpace MultiFan where
  IsOpen s := ∀ x ∈ s, ∃ n, basic x n ⊆ s
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h s hs x hxs
    exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

private theorem basic_pt (i j n : ℕ) : basic (pt i j) n = {pt i j} := by
  simp [basic]

private theorem open_pt (i j : ℕ) : IsOpen {pt i j} := by
  intro x hx
  obtain rfl : x = pt i j := hx
  exact ⟨0, (basic_pt _ _ _).subset⟩

private theorem open_basic (x : MultiFan) (n : ℕ) : IsOpen (basic x n) := by
  rintro y (rfl | ⟨i, j, rfl, h⟩)
  · exact ⟨n, subset_rfl⟩
  exact ⟨0, (basic_pt _ _ _).subset.trans
    (singleton_subset_iff.mpr (Or.inr ⟨i, j, rfl, h⟩))⟩

/-- Each point has the indicated countable neighbourhood base. -/
theorem hasBasis_nhds (x : MultiFan) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, h⟩ ↦
    mem_of_superset ((open_basic x n).mem_nhds (mem_insert _ _)) h⟩⟩
  obtain ⟨t, hts, ht, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := ht x hx
  exact ⟨n, trivial, hn.trans hts⟩

instance instFirstCountableTopology : FirstCountableTopology MultiFan :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

instance instT1Space : T1Space MultiFan where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro y hy
    have hne : x ≠ y := Ne.symm hy
    cases x with
    | p | q => exact ⟨0, by simp [subset_compl_singleton_iff, basic, hne]⟩
    | pt i j =>
      refine ⟨i + j + 1, ?_⟩
      simp [subset_compl_singleton_iff, basic, hne]

private theorem grid_tendsto : Tendsto (fun a : ℕ × ℕ ↦ pt a.1 a.2) cofinite (𝓝 q) := by
  refine (hasBasis_nhds q).tendsto_right_iff.mpr fun n _ ↦ ?_
  refine (((finite_Iio n).prod (finite_Iio n)).eventually_cofinite_notMem).mono ?_
  rintro ⟨i, j⟩ h
  simp only [mem_prod, mem_Iio] at h
  exact Or.inr ⟨i, j, rfl, Or.inr ⟨rfl, by omega⟩⟩

instance instCompactSpace : CompactSpace MultiFan where
  isCompact_univ := by
    have he : (univ : Set MultiFan) =
        insert p (insert q (range fun a : ℕ × ℕ ↦ pt a.1 a.2)) := by
      ext x
      cases x <;> simp
    rw [he]
    exact grid_tendsto.isCompact_insert_range_of_cofinite.insert p

private theorem not_compact_grid {f : ℕ → MultiFan} (hf : Function.Injective f)
    (ho : ∀ i, IsOpen {f i}) : ¬ IsCompact (range f) := by
  intro hc
  apply (infinite_range_of_injective hf) (hc.finite ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  exact ⟨_, ho i, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self i))⟩

/-- Every neighbourhood of the first limit that avoids the second contains an entire
row as a relatively closed infinite discrete subset. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace MultiFan := by
  intro h
  obtain ⟨K, hK, hp, hsub⟩ := exists_compact_subset
    (isClosed_singleton (x := q)).isOpen_compl (show p ∈ ({q} : Set MultiFan)ᶜ by simp)
  obtain ⟨n, _, hn⟩ := (hasBasis_nhds p).mem_iff.mp (mem_interior_iff_mem_nhds.mp hp)
  have hc : IsClosed (insert q (range (pt n))) := by
    apply isOpen_compl_iff.mp
    intro x hx
    refine ⟨n + 1, ?_⟩
    rintro _ (rfl | ⟨i, j, rfl, hi⟩)
    · exact hx
    rcases hi with h | ⟨rfl, _⟩
    · simp [show n ≠ i by omega]
    · simp at hx
  have he : K ∩ insert q (range (pt n)) = range (pt n) := by
    refine Subset.antisymm (fun x hx ↦ hx.2.resolve_left (hsub hx.1)) ?_
    rintro _ ⟨j, rfl⟩
    exact ⟨hn (Or.inr ⟨n, j, rfl, Or.inl ⟨rfl, le_rfl⟩⟩), Or.inr (mem_range_self j)⟩
  exact not_compact_grid (f := pt n) (fun _ _ h ↦ (pt.inj h).2) (open_pt n)
    (he ▸ hK.inter_right hc)

private theorem saturated (s : Set MultiFan) : IsSaturated s :=
  isSaturated_iff_forall_specLE.mpr fun _ ha _ hab ↦
    (specializes_iff_eq.mp (specLE_iff_specializes.mp hab)) ▸ ha

/-- The first column converges to each limit point. Adding either gives a compact
set, but their intersection is the discrete infinite column itself. -/
theorem not_coherentSpace : ¬ CoherentSpace MultiFan := by
  intro h
  let f (i : ℕ) := pt i 0
  have hp : Tendsto f atTop (𝓝 p) := by
    refine (hasBasis_nhds p).tendsto_right_iff.mpr fun n _ ↦ ?_
    exact (eventually_ge_atTop n).mono fun i hi ↦ Or.inr ⟨i, 0, rfl, Or.inl ⟨rfl, hi⟩⟩
  have hq : Tendsto f atTop (𝓝 q) := by
    refine (hasBasis_nhds q).tendsto_right_iff.mpr fun n _ ↦ ?_
    exact (eventually_ge_atTop n).mono fun i hi ↦ Or.inr ⟨i, 0, rfl, Or.inr ⟨rfl, hi⟩⟩
  have hc := h.isCompact_inter _ _ hp.isCompact_insert_range (saturated _)
    hq.isCompact_insert_range (saturated _)
  have he : insert p (range f) ∩ insert q (range f) = range f := by
    ext x
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  exact not_compact_grid (f := f) (fun _ _ h ↦ (pt.inj h).1) (fun i ↦ open_pt i 0) hc

end MultiFan
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.OpenDense
section _Consolidated_002

/-!
# The topology of dense open sets

Retain the empty set and all dense open sets of the original space.
Two nonempty open sets always meet in this topology, while every originally
closed set with empty interior stays closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Spaces.OpenDense

/-- The original points with the coarser topology of dense open sets. -/
def X (A : Type) := A

variable {A : Type}

/-- The identity on the underlying points, from the original to the coarser topology. -/
def f : A → X A := fun a ↦ a

theorem bijective : Function.Bijective (f (A := A)) :=
  ⟨fun _ _ he ↦ he, fun x ↦ ⟨x, rfl⟩⟩

instance [Nontrivial A] : Nontrivial (X A) := bijective.injective.nontrivial

variable [TopologicalSpace A]

instance : TopologicalSpace (X A) where
  IsOpen U := IsOpen (f ⁻¹' U) ∧ (U.Nonempty → Dense (f ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ dense_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    exact (hu.2 ⟨x, hx⟩).inter_of_isOpen_left (hv.2 ⟨x, hy⟩) hu.1
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact ((hs U hu).2 ⟨x, hxu⟩).mono (preimage_mono (subset_sUnion_of_mem hu))

/-- Every retained open set was originally open. -/
theorem continuous_f : Continuous (f (A := A)) :=
  continuous_def.mpr fun _ hu ↦ hu.1

/-- A closed set with empty interior stays closed. -/
theorem closed_image (S : Set A) (hc : IsClosed S) (hi : interior S = ∅) :
    IsClosed (f '' S) := by
  rw [← isOpen_compl_iff]
  change IsOpen (f ⁻¹' (f '' S)ᶜ) ∧ ((f '' S)ᶜ.Nonempty → Dense (f ⁻¹' (f '' S)ᶜ))
  rw [preimage_compl, preimage_image_eq S bijective.injective]
  exact ⟨hc.isOpen_compl, fun _ ↦ interior_eq_empty_iff_dense_compl.mp hi⟩

instance : PreirreducibleSpace (X A) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hn hm
  obtain ⟨x, hx, hy⟩ := (hv.2 hm).inter_open_nonempty _ hu.1 (hn.preimage bijective.surjective)
  exact ⟨f x, hx, hy⟩

/-- The whole space is irreducible and cannot have a generic point in the T₁ case. -/
theorem notSober [Nontrivial A] [T1Space (X A)] : ¬SoberSpace (X A) := by
  intro h
  have : IrreducibleSpace (X A) := { toNonempty := inferInstance }
  obtain ⟨x, hx⟩ := exists_ne (genericPoint (X A))
  exact hx (specializes_iff_eq.mp (genericPoint_specializes x)).symm

end TopologyByExample.Spaces.OpenDense

end
end _Consolidated_002
