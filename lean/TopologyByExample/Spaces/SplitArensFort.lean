/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# A countable space of countable type which is not compactly coherent

Adjoin to the Arens–Fort space a second point whose neighbourhoods
contain all but finitely many whole rows. Including both points produces
a countable outer base, but every compact subset still meets each row in
only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SplitArensFort

/-- Two nonisolated points and countably many rows. -/
inductive Space where
  /-- The Arens–Fort point. -/
  | p
  /-- The point with a countable local base. -/
  | q
  /-- The isolated points. -/
  | dot (i j : ℕ)

open Space

instance : Nontrivial Space := ⟨p, q, fun h ↦ by cases h⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (p ∈ U → ∀ᶠ i in atTop, ∀ᶠ j in atTop, dot i j ∈ U) ∧
    (q ∈ U → ∀ᶠ i in atTop, ∀ j, dot i j ∈ U)
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · filter_upwards [hu.1 h.1, hv.1 h.2] with _ hi hj using hi.and hj
    filter_upwards [hu.2 h.1, hv.2 h.2] with _ hi hj j using ⟨hi j, hj j⟩
  isOpen_sUnion S h := by
    constructor
    · rintro ⟨U, hu, hp⟩
      exact ((h U hu).1 hp).mono fun _ hi ↦ hi.mono fun _ hj ↦ subset_sUnion_of_mem hu hj
    rintro ⟨U, hu, hq⟩
    exact ((h U hu).2 hq).mono fun _ hi j ↦ subset_sUnion_of_mem hu (hi j)

/-- Countability of the underlying set. -/
theorem countable : Countable Space := by
  let f : Bool ⊕ (ℕ × ℕ) → Space := Sum.elim (fun b ↦ if b then p else q)
    (fun a ↦ dot a.1 a.2)
  apply Function.Surjective.countable (f := f)
  intro x
  cases x with
  | p => exact ⟨.inl true, rfl⟩
  | q => exact ⟨.inl false, rfl⟩
  | dot i j => exact ⟨.inr (i, j), rfl⟩

private theorem open_away {U : Set Space} (h : ∀ᶠ i in atTop, ∀ j, dot i j ∈ U) :
    IsOpen U :=
  ⟨fun _ ↦ h.mono fun _ hi ↦ Eventually.of_forall hi, fun _ ↦ h⟩

/-- All singletons are closed. -/
theorem t1 : T1Space Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  apply open_away
  cases x with
  | p => exact Eventually.of_forall fun _ _ h ↦ by cases h
  | q => exact Eventually.of_forall fun _ _ h ↦ by cases h
  | dot i j =>
    filter_upwards [eventually_gt_atTop i] with _ hi _ h using hi.ne' (dot.inj h).1

/-- Any set containing the second point has countable outer character. -/
theorem countable_character {L : Set Space} (hq : q ∈ L) :
    (𝓝ˢ L).IsCountablyGenerated := by
  let V (n : ℕ) := L ∪ {z | ∃ i ≥ n, ∃ j, z = dot i j}
  have ho (n : ℕ) : IsOpen (V n) :=
    open_away ((eventually_ge_atTop n).mono fun i hi j ↦ .inr ⟨i, hi, j, rfl⟩)
  have hb : (𝓝ˢ L).HasBasis (fun _ ↦ True) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hL, hs⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨n, hn⟩ := eventually_atTop.1 (hu.2 (hL hq))
      refine ⟨n, trivial, union_subset (hL.trans hs) ?_⟩
      rintro _ ⟨i, hi, j, rfl⟩
      exact hs (hn i hi j)
    rintro ⟨n, -, hn⟩
    exact mem_of_superset ((ho n).mem_nhdsSet.mpr subset_union_left) hn
  exact hb.isCountablyGenerated

/-- The second point can be adjoined to any compact set. -/
theorem countableType : CountableTypeSpace Space :=
  fun K hk ↦ ⟨insert q K, subset_insert _ _, hk.insert _, countable_character (mem_insert _ _)⟩

private theorem finite_on_rows {K : Set Space} (hk : IsCompact K) (i : ℕ) :
    ∀ᶠ j in atTop, dot i j ∉ K := by
  let U (n : ℕ) := {z : Space | ∀ j, z = dot i j → j ≤ n}
  have ho (n : ℕ) : IsOpen (U n) := by
    apply open_away
    filter_upwards [eventually_gt_atTop i] with _ hi _ _ h using (hi.ne' (dot.inj h).1).elim
  have hc : K ⊆ ⋃ n, U n := by
    intro z _
    by_cases h : ∃ j, z = dot i j
    · obtain ⟨j, rfl⟩ := h
      exact mem_iUnion.mpr ⟨j, fun _ he ↦ (dot.inj he).2.ge⟩
    exact mem_iUnion.mpr ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  have hd : Directed (· ⊆ ·) U :=
    directed_of_isDirected_le fun _ _ h _ hz j hj ↦ (hz j hj).trans h
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hc hd
  filter_upwards [eventually_gt_atTop n] with j hj hm using hj.not_ge (hn hm j rfl)

/-- The Arens–Fort point is relatively isolated in every compact subspace,
but is not isolated in the whole space. -/
theorem not_compactlyCoherent : ¬ CompactlyCoherentSpace Space := by
  intro h
  have ho : IsOpen ({p} : Set Space) := by
    refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
    let W := insert p (Kᶜ ∩ ({q} : Set Space)ᶜ)
    have hw : IsOpen W := by
      refine ⟨fun _ ↦ Eventually.of_forall fun i ↦ (finite_on_rows hk i).mono
        fun _ hj ↦ .inr ⟨hj, fun he ↦ by cases he⟩, ?_⟩
      rintro (h | h)
      · cases h
      exact (h.2 rfl).elim
    have he : (Subtype.val : K → Space) ⁻¹' {p} = Subtype.val ⁻¹' W := by
      ext x
      exact ⟨fun hx ↦ .inl hx, fun hx ↦ hx.resolve_right fun ht ↦ ht.1 x.property⟩
    rw [he]
    exact hw.preimage continuous_subtypeVal
  obtain ⟨_, hi⟩ := (ho.1 rfl).exists
  obtain ⟨_, hj⟩ := hi.exists
  cases hj

end TopologyByExample.SplitArensFort
