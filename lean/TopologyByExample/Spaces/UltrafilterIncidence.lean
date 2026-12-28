/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterFaces
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.TinyBundle023

/-!
# Common specializations for finite collections of principal ultrafilters

Attach an extra point below each nonempty finite set of natural numbers
in the Stone–Čech compactification. The compact subspace stays dense,
and the new points give superconnectedness without providing any limit
for a subsequence of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A dense family whose nonempty finite parts have common specializations
witnesses superconnectedness. -/
theorem SuperconnectedSpace.of_dense_faces {X I : Type*} [TopologicalSpace X]
    (v : I → X) (hv : DenseRange v)
    (hd : ∀ s : Finset I, s.Nonempty → ∃ x, ∀ i ∈ s, v i ⤳ x) :
    SuperconnectedSpace X := by
  classical
  constructor
  intro S hf hn ho
  choose i hi using fun U : S ↦ hv.exists_mem_open (ho U U.property).1 (ho U U.property).2
  have : Finite S := hf.to_subtype
  let F := (finite_range i).toFinset
  have hm (U : S) : i U ∈ F := (finite_range i).mem_toFinset.mpr (mem_range_self _)
  obtain ⟨W, hw⟩ := hn
  obtain ⟨x, hx⟩ := hd F ⟨_, hm ⟨W, hw⟩⟩
  refine ⟨x, fun U hu ↦ ?_⟩
  exact closure_mono (singleton_subset_iff.mpr (hi ⟨U, hu⟩)) (hx _ (hm ⟨U, hu⟩)).mem_closure

namespace UltrafilterFaces

open Space

/-- The face carried by a finite set of vertices specializes them all. -/
theorem superconnected : SuperconnectedSpace Space := by
  let v (n : ℕ) := face {n} (Finset.singleton_nonempty n)
  refine SuperconnectedSpace.of_dense_faces v ?_ ?_
  · refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨z, hz⟩
    obtain ⟨B, hb, hs⟩ := hu z hz
    have hn : B.Nonempty := by
      cases z with
      | tip => exact Filter.nonempty_of_mem (show B ∈ hyperfilter ℕ from hb)
      | face s he => exact (show (s : Set ℕ).Nonempty from he).mono hb
    obtain ⟨n, h⟩ := hn
    refine ⟨v n, hs ?_, mem_range_self _⟩
    change (↑({n} : Finset ℕ) : Set ℕ) ⊆ B
    simpa using h
  refine fun s hs ↦ ⟨face s hs, fun i hi ↦ specializes_iff_forall_open.mpr ?_⟩
  intro U hu hx
  obtain ⟨B, hb, hB⟩ := hu _ hx
  refine hB ?_
  change (↑({i} : Finset ℕ) : Set ℕ) ⊆ B
  simpa using (show i ∈ B from (show (s : Set ℕ) ⊆ B from hb) hi)

end UltrafilterFaces

namespace UltrafilterIncidence

/-- A nonempty finite subset of the natural numbers. -/
abbrev Face := {s : Finset ℕ // s.Nonempty}

/-- The ultrafilters and the additional face points. -/
inductive Space
  /-- An ultrafilter on the natural numbers. -/
  | base (p : Ultrafilter ℕ)
  /-- A point below a finite set of principal ultrafilters. -/
  | face (s : Face)

open Space

/-- A principal ultrafilter. -/
def nat (n : ℕ) : Space := base (pure n)

private theorem inj : Function.Injective nat :=
  fun _ _ h ↦ Ultrafilter.pure_injective (base.inj h)

instance : Nontrivial Space := inj.nontrivial

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ s, face s ∈ U → ∀ i ∈ s.val, nat i ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun s h i hi ↦
    ⟨hu.2 s h.1 i hi, hv.2 s h.2 i hi⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro s hs i hi
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hs
    exact mem_sUnion.mpr ⟨U, hu, (h U hu).2 s hm i hi⟩

private theorem open_base {U : Set (Ultrafilter ℕ)} (hu : IsOpen U) :
    IsOpen (base '' U) := by
  have he : Function.Injective base := fun _ _ ↦ base.inj
  refine ⟨by rwa [he.preimage_image], ?_⟩
  rintro s ⟨_, _, h⟩
  contradiction

private theorem open_nat (n : ℕ) : IsOpen ({nat n} : Set Space) := by
  have he : ({pure n} : Set (Ultrafilter ℕ)) = {p | {n} ∈ p} := by
    ext p
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    intro h
    obtain ⟨i, hi, hp⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n)
      (show {n} ∈ p from h)
    obtain rfl : i = n := hi
    exact hp
  rw [nat, ← image_singleton, he]
  exact open_base (ultrafilter_isOpen_basic _)

private theorem dense_nat : DenseRange nat := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  cases x with
  | base p =>
    obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hu.1 ⟨p, hx⟩
    exact ⟨nat n, hn, mem_range_self _⟩
  | face s =>
    obtain ⟨i, hi⟩ := s.property
    exact ⟨nat i, hu.2 s hx i hi, mem_range_self _⟩

/-- The principal ultrafilters remain isolated and dense. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine dense_nat.mono ?_
  rintro _ ⟨i, rfl⟩
  exact open_nat i

instance : SuperconnectedSpace Space :=
  SuperconnectedSpace.of_dense_faces nat dense_nat fun s hs ↦
    ⟨face ⟨s, hs⟩, fun i hi ↦ specializes_iff_forall_open.mpr fun _ hu hx ↦
      hu.2 ⟨s, hs⟩ hx i hi⟩

/-- The set of all ultrafilters forms a dense compact subspace. -/
theorem compactBounded : CompactBoundedSpace Space := by
  have hc : Continuous base := ⟨fun _ h ↦ h.1⟩
  refine CompactBoundedSpace.of_compact_dense (isCompact_range hc) (dense_nat.mono ?_)
  rintro _ ⟨n, rfl⟩
  exact mem_range_self _

private theorem open_face (s : Face) : IsOpen (insert (face s) (nat '' (s.val : Set ℕ))) := by
  refine ⟨?_, ?_⟩
  · have ho : IsOpen (nat '' (s.val : Set ℕ)) := by
      refine isOpen_iff_forall_mem_open.mpr ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨_, singleton_subset_iff.mpr (mem_image_of_mem _ hn), open_nat n, rfl⟩
    have he : base ⁻¹' insert (face s) (nat '' (s.val : Set ℕ)) =
        base ⁻¹' (nat '' (s.val : Set ℕ)) := by
      ext p
      simp
    rw [he]
    exact ho.1
  rintro t (h | ⟨i, _, h⟩)
  · obtain rfl := face.inj h
    exact fun i hi ↦ Or.inr (mem_image_of_mem nat hi)
  contradiction

/-- Open singletons of the principal ultrafilters have no convergent subsequence. -/
theorem not_sequentiallyPseudocompact : ¬ SequentiallyPseudocompactSpace Space := by
  intro h
  obtain ⟨x, φ, hφ, hx⟩ := h _ open_nat fun _ ↦ singleton_nonempty _
  have ht : Tendsto (nat ∘ φ) atTop (𝓝 x) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    filter_upwards [hx V hv] with n hn
    obtain ⟨_, hz, rfl⟩ := hn
    exact hz
  cases x with
  | base p =>
    have hp : Tendsto (fun n ↦ (pure (φ n) : Ultrafilter ℕ)) atTop (𝓝 p) := by
      refine tendsto_def.mpr fun U hu ↦ ?_
      obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hu
      filter_upwards [ht.eventually ((open_base ho).mem_nhds (mem_image_of_mem base hv))]
        with n hn
      obtain ⟨q, hq, he⟩ := hn
      exact hs (show (pure (φ n) : Ultrafilter ℕ) ∈ V from base.inj he ▸ hq)
    exact StoneCechNaturals.not_injective_of_tendsto hp
      (Ultrafilter.pure_injective.comp hφ.injective)
  | face s =>
    obtain ⟨m, hm⟩ := s.val.finite_toSet.bddAbove
    obtain ⟨n, hn, hne⟩ := ((ht.eventually ((open_face s).mem_nhds (mem_insert _ _))).and
      (eventually_gt_atTop m)).exists
    rcases hn with h | ⟨k, hk, he⟩
    · contradiction
    exact hne.not_ge ((hφ.id_le n).trans ((inj he).symm.le.trans (hm hk)))

end UltrafilterIncidence

end TopologyByExample
