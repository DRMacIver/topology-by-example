/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Uniform

/-!
# Uniform convergence when the row limits move

Consider arrays whose row limits tend to x while staying different
from x. We ask for infinitely many infinite subrows, for tails of
all the rows, or for whole neighbourhoods of the row limits, lying
eventually in each neighbourhood of x. The constant case of this
last demand is exactly countable character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X} {s : ℕ → ℕ → X}

/-- Infinitely many infinite subrows converge uniformly. -/
def ThinRows (x : X) (s : ℕ → ℕ → X) : Prop :=
  ∃ (r : ℕ → ℕ) (c : ℕ → ℕ → ℕ), StrictMono r ∧ (∀ n, StrictMono (c n)) ∧
    ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, ∀ j, s (r i) (c i j) ∈ U

/-- Neighbourhoods of the moving points converge to x. -/
def ShrinksTo (x : X) (z : ℕ → X) : Prop :=
  ∃ V : ℕ → Set X, (∀ i, V i ∈ 𝓝 (z i)) ∧ ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, V i ⊆ U

/-- Uniform thinning for arrays with moving row limits distinct from x. -/
def MovingRows (x : X) : Prop :=
  ∀ ⦃z : ℕ → X⦄ ⦃s : ℕ → ℕ → X⦄, (∀ i, z i ≠ x) → Tendsto z atTop (𝓝 x) →
    (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → ThinRows x s

/-- Uniform tails for arrays with moving row limits distinct from x. -/
def MovingTails (x : X) : Prop :=
  ∀ ⦃z : ℕ → X⦄ ⦃s : ℕ → ℕ → X⦄, (∀ i, z i ≠ x) → Tendsto z atTop (𝓝 x) →
    (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → UniformTails x s univ

/-- One may choose entire neighbourhoods before seeing the rows. -/
def MovingOpen (x : X) : Prop :=
  ∀ ⦃z : ℕ → X⦄, (∀ i, z i ≠ x) → Tendsto z atTop (𝓝 x) → ShrinksTo x z

/-- Neighbourhoods suffice to control any subsequent choice of sequences. -/
theorem ShrinksTo.tails (h : ShrinksTo x z) (hs : ∀ i, Tendsto (s i) atTop (𝓝 (z i))) :
    UniformTails x s univ := by
  obtain ⟨V, hv, hu⟩ := h
  choose d hd using fun i ↦ ((hs i).eventually (hv i)).exists_forall_of_atTop
  exact ⟨d, fun U hU ↦ (hu U hU).mono fun i hi _ _ hj ↦ hi (hd i _ hj)⟩

/-- Neighbourhood selection implies tail selection. -/
theorem MovingOpen.tails (h : MovingOpen x) : MovingTails x :=
  fun _ _ hn hz ↦ (h hn hz).tails

/-- Uniform tails can be indexed as infinite subrows. -/
theorem UniformTails.thin (h : UniformTails x s univ) : ThinRows x s := by
  obtain ⟨d, hd⟩ := h
  exact ⟨id, fun i j ↦ d i + j, strictMono_id, fun _ _ _ h ↦ Nat.add_lt_add_left h _,
    fun U hu ↦ (hd U hu).mono fun _ hi _ ↦ hi trivial _ (Nat.le_add_right _ _)⟩

/-- Tail selection implies infinite thinning. -/
theorem MovingTails.rows (h : MovingTails x) : MovingRows x :=
  fun _ _ hn hz hs ↦ (h hn hz hs).thin

/-- At a point of countable character even the row limit restriction is unnecessary. -/
theorem shrinksTo_of_first (h : (𝓝 x).IsCountablyGenerated)
    (hz : Tendsto z atTop (𝓝 x)) : ShrinksTo x z := by
  obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
  let V (i : ℕ) := ⋂ n ∈ {n | n ≤ i ∧ B n ∈ 𝓝 (z i)}, B n
  refine ⟨V, fun i ↦ (biInter_mem (show {n | n ≤ i ∧ B n ∈ 𝓝 (z i)}.Finite from
    (finite_Iic i).subset fun _ hn ↦ hn.1)).mpr fun _ hn ↦ hn.2, fun U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hu
  filter_upwards [eventually_ge_atTop n, hz.eventually (interior_mem_nhds.mpr (hb.mem n))]
    with i hi hz'
  exact (iInter₂_subset n ⟨hi, mem_interior_iff_mem_nhds.mp hz'⟩).trans hn

/-- The constant test for neighbourhoods detects a countable local base. -/
theorem shrinksTo_const_iff :
    ShrinksTo x (fun _ ↦ x) ↔ (𝓝 x).IsCountablyGenerated := by
  refine ⟨fun ⟨V, hv, hd⟩ ↦ ?_, fun h ↦ shrinksTo_of_first h tendsto_const_nhds⟩
  suffices (𝓝 x).HasBasis (fun _ ↦ True) V from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, fun ⟨i, _, hi⟩ ↦ mem_of_superset (hv i) hi⟩
  obtain ⟨i, hi⟩ := (hd U hu).exists
  exact ⟨i, trivial, hi⟩

/-- In particular all three moving conditions hold at first countable points. -/
theorem movingOpen_of_first (h : (𝓝 x).IsCountablyGenerated) : MovingOpen x :=
  fun _ _ ↦ shrinksTo_of_first h

end TopologyByExample.Alpha
