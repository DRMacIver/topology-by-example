/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterPairs
public import TopologyByExample.Theorems.NetworkPointClosures
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.ProjectiveProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Rational and real labels for pairs of ultrafilter limits

For rational labels the isolated points are countable. With all real
labels the ultrafilters are principal and every point has a finite
neighbourhood. Both examples have a σ-locally finite network and are
countably metacompact. The projection onto the real line precludes
projective Rothbergerness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UltrafilterPairs

open Space

variable {A : Type} {L : Labels A}

/-- Separate the isolated points and the two members of each pair. -/
def rank : Space L → ℕ
  | pt _ => 0
  | twin _ false => 1
  | twin _ true => 2

instance : SigmaDiscreteSpace (Space L) := by
  refine ⟨fun n ↦ rank ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨rank x, rfl⟩, fun n ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain rfl : rank x = n := hx
  cases x with
  | pt a => exact ⟨_, open_pt a, inter_eq_self_of_subset_left (singleton_subset_iff.mpr rfl)⟩
  | twin r b =>
    refine ⟨block L r univ, open_block univ_mem, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨twin_mem _ _ _, rfl⟩)⟩
    rintro _ ⟨⟨c, rfl⟩ | ⟨a, -, rfl⟩, he⟩
    · change rank (twin _ c : Space L) = rank (twin _ b : Space L) at he
      cases b <;> cases c <;> first | rfl | cases he
    cases b <;> cases (show rank (pt a : Space L) = rank (twin _ _ : Space L) from he)

theorem dense_points : DenseRange (pt : A → Space L) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨a | ⟨r, b⟩, hx⟩
  · exact ⟨_, hx, mem_range_self a⟩
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem (ho r b hx).2
  exact ⟨pt a, ha, mem_range_self a⟩

theorem not_projectivelyRothberger : ¬ ProjectivelyRothberger (Space L) := by
  intro h
  exact CoverGames.not_rothberger_of_interval continuous_id (by simp)
    (h ℝ label continuous_label surjective_label)

theorem countablyMetacompact [SigmaLocallyFiniteNetwork (Space L)] :
    CountablyMetacompactSpace (Space L) :=
  SigmaDiscreteSpace.countablyMetacompact_iff.mpr fun x ↦
    (finite_closure_singleton x).isCompact

/-- Use the singleton network, assigning an isolated point to its own layer
or treating all points in one layer when each filter is principal. -/
theorem network (g : A → ℕ)
    (h : ∀ r n, ∃ U ∈ L.u r, (U ∩ g ⁻¹' {n}).Finite) : SigmaLocallyFiniteNetwork (Space L) := by
  let level : Space L → ℕ
    | pt a => g a
    | twin _ _ => 0
  let B (n : ℕ) : Set (Set (Space L)) := (fun x ↦ {x}) '' (level ⁻¹' {n})
  refine ⟨B, fun x U _ hx ↦ ⟨{x}, mem_iUnion.mpr ⟨level x, x, rfl, rfl⟩,
    rfl, singleton_subset_iff.mpr hx⟩, fun n x ↦ ?_⟩
  have ht : ∃ V ∈ 𝓝 x, (V ∩ level ⁻¹' {n}).Finite := by
    cases x with
    | pt a => exact ⟨_, (open_pt a).mem_nhds rfl, (finite_singleton _).inter_of_left _⟩
    | twin r b =>
      obtain ⟨U, hu, hf⟩ := h r n
      refine ⟨_, (open_block hu).mem_nhds (twin_mem _ _ _),
        ((finite_range (twin (L := L) r)).union (hf.image pt)).subset ?_⟩
      rintro _ ⟨hm | ⟨a, ha, rfl⟩, he⟩
      · exact Or.inl hm
      exact Or.inr ⟨a, ⟨ha, he⟩, rfl⟩
  obtain ⟨V, hv, hf⟩ := ht
  have he := hf.image (fun x ↦ ({x} : Set (Space L)))
  refine ⟨V, hv, (he.preimage (Subtype.val_injective (p := fun U ↦ U ∈ B n)).injOn).subset ?_⟩
  rintro ⟨_, ⟨x, hx, rfl⟩⟩ ⟨y, hy, hV⟩
  obtain rfl : y = x := hy
  exact ⟨_, ⟨hV, hx⟩, rfl⟩

/-- Rational labels with a pair at every real limit. -/
noncomputable def rationals : Labels ℚ :=
  ofDense (fun q : ℚ ↦ (q : ℝ)) Rat.cast_injective Rat.denseRange_cast

/-- All labels present, with their principal ultrafilters. -/
noncomputable def reals : Labels ℝ :=
  ofDense id Function.injective_id denseRange_id

instance [Countable A] : SigmaLocallyFiniteNetwork (Space L) := by
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat A
  exact network g fun r n ↦ ⟨_, univ_mem,
    ((finite_singleton n).preimage hg.injOn).inter_of_right _⟩

instance [Countable A] : LocallyCountableSpace (Space L) where
  out x := by
    cases x with
    | pt a => exact ⟨_, (open_pt a).mem_nhds rfl, countable_singleton _⟩
    | twin r b =>
      exact ⟨_, (open_block (L := L) univ_mem).mem_nhds (twin_mem r b _),
        (countable_range _).union ((countable_univ).image _)⟩

instance [Countable A] : SeparableSpace (Space L) :=
  ⟨⟨_, countable_range _, dense_points⟩⟩

theorem real_principal (r : ℝ) : reals.u r = pure r := reals.principal r

instance : LocallyFiniteSpace (Space reals) where
  out x := by
    cases x with
    | pt a => exact ⟨_, (open_pt a).mem_nhds rfl, finite_singleton _⟩
    | twin r b =>
      have hm : {r} ∈ reals.u r := by rw [real_principal]; exact Ultrafilter.mem_pure.mpr rfl
      exact ⟨_, (open_block hm).mem_nhds (twin_mem r b _),
        (finite_range _).union ((finite_singleton _).image _)⟩

instance : SigmaLocallyFiniteNetwork (Space reals) := by
  refine network (fun _ ↦ 0) fun r n ↦ ⟨{r}, ?_, (finite_singleton _).inter_of_left _⟩
  rw [real_principal]
  exact Ultrafilter.mem_pure.mpr rfl

theorem density_le : Cardinals.density (Space reals) ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, dense_points, mk_range_le.trans ?_⟩
  exact mk_real.le

end TopologyByExample.UltrafilterPairs
