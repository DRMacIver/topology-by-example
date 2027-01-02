/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Bits
public import TopologyByExample.Theorems.AlphaAnalyticSequences
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Continuously coding convergent sets by convergent sequences

Whenever one sequence of indices converges, use it to fill the gaps
in a list of the first selected representatives of the distinct images.
At coordinate n this uses only the first n+1 bits, even for enumerations
with repeated values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TallIdeal PiNat

namespace TopologyByExample.Alpha

namespace Control

/-- A fixed finite block of input determines the value. -/
theorem continuous_of_prefix {A B : Type*} [TopologicalSpace A] [DiscreteTopology A]
    [TopologicalSpace B] {g : (ℕ → A) → B} (k : ℕ)
    (h : ∀ z w, w ∈ cylinder z k → g w = g z) : Continuous g := by
  apply continuous_iff_continuousAt.mpr
  intro z
  apply (continuousAt_const (x := z) (y := g z)).congr_of_eventuallyEq
  filter_upwards [(isOpen_cylinder (fun _ ↦ A) z k).mem_nhds (self_mem_cylinder _ _)]
    with w hw using h z w hw

variable {X : Type*} {f : ℕ → X}

/-- Extract distinct representatives in the enumeration of an infinite set. -/
theorem choose_indices {A : Set X} (ha : A ⊆ range f) (hi : A.Infinite) :
    ∃ e : ℕ → ℕ, Injective (f ∘ e) ∧ ∀ n, f (e n) ∈ A := by
  let a := hi.natEmbedding _
  choose e he using fun n ↦ ha (a n).property
  refine ⟨e, ?_, fun n ↦ (he n).symm ▸ (a n).property⟩
  intro i j hij
  exact a.injective (Subtype.ext ((he i).symm.trans (hij.trans (he j))))

/-- A selected index with no earlier selected copy of its image. -/
def Fresh (f : ℕ → X) (z : ℕ → Bool) (n : ℕ) : Prop :=
  z n = true ∧ ∀ i < n, f i = f n → z i ≠ true

/-- The selected values all appear at fresh indices. -/
theorem exists_fresh {z : ℕ → Bool} {y : X} (hy : y ∈ f '' decode z) :
    ∃ n, Fresh f z n ∧ f n = y := by
  classical
  have hm : ∃ n, z n = true ∧ f n = y := hy
  obtain ⟨hz, hf⟩ := Nat.find_spec hm
  exact ⟨Nat.find hm, ⟨hz, fun i hi he ht ↦ Nat.find_min hm hi ⟨ht, he.trans hf⟩⟩, hf⟩

/-- No value appears twice at fresh indices. -/
theorem fresh_injOn (f : ℕ → X) (z : ℕ → Bool) : InjOn f {n | Fresh f z n} := by
  intro i hi j hj he
  exact le_antisymm (le_of_not_gt fun h ↦ hi.2 _ h he.symm hj.1)
    (le_of_not_gt fun h ↦ hj.2 _ h he hi.1)

end Control

open Control

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- The successful sequence codes continuously test positive convergence,
as soon as at least one sequence code is successful. -/
theorem reduction_to_sequences (h : (convergentSequences x f).Nonempty) :
    ∃ g : (ℕ → Bool) → ℕ → ℕ, Continuous g ∧
      codes (convergingFamily x f) = g ⁻¹' convergentSequences x f := by
  classical
  obtain ⟨w, hw⟩ := h
  change Tendsto (f ∘ w) atTop (𝓝 x) at hw
  let g (z : ℕ → Bool) (n : ℕ) := if Fresh f z n then n else w n
  refine ⟨g, continuous_pi fun n ↦ continuous_of_prefix (n + 1) ?_, ?_⟩
  · intro z v hv
    have he : Fresh f v n ↔ Fresh f z n := by
      unfold Fresh
      rw [hv n (Nat.lt_succ_self _)]
      refine and_congr_right fun _ ↦ forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
      rw [hv i (Nat.lt_succ_of_lt hi)]
    simp only [g, he]
  ext z
  change Converges x (f '' decode z) ↔ Tendsto (f ∘ g z) atTop (𝓝 x)
  constructor
  · intro hc
    refine tendsto_def.mpr fun U hu ↦ ?_
    have hs : {i | Fresh f z i ∧ f i ∉ U}.Finite := by
      refine (hc U hu).of_injOn (f := f) ?_ ((fresh_injOn _ _).mono fun _ h ↦ h.1)
      exact fun i hi ↦ ⟨⟨i, hi.1.1, rfl⟩, hi.2⟩
    have he : ∀ᶠ i in atTop, ¬(Fresh f z i ∧ f i ∉ U) := by
      rw [← Nat.cofinite_eq_atTop]
      exact mem_cofinite.mpr (hs.subset fun _ hi ↦ not_not.mp hi)
    filter_upwards [he, hw.eventually hu] with i hi hw'
    change f (g z i) ∈ U
    by_cases hf : Fresh f z i
    · simp only [g, hf, ↓reduceIte]
      exact by_contra fun h ↦ hi ⟨hf, h⟩
    simp only [g, hf, ↓reduceIte]
    exact hw'
  intro hc U hu
  refine (converges_range_of_tendsto hc U hu).subset fun y hy ↦ ⟨?_, hy.2⟩
  obtain ⟨i, hi, he⟩ := exists_fresh hy.1
  exact ⟨i, by simp only [comp_apply, g, hi, ↓reduceIte, he]⟩

/-- Any infinite convergent set on the support produces a successful
sequence of indices. -/
theorem nonempty_sequences_of_infinite {A : Set X} (ha : A ⊆ range f) (hi : A.Infinite)
    (hc : Converges x A) : (convergentSequences x f).Nonempty := by
  obtain ⟨e, he, hm⟩ := choose_indices ha hi
  refine ⟨e, tendsto_def.mpr fun U hu ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  refine mem_cofinite.mpr ((hc U hu).of_injOn (f := f ∘ e) ?_ he.injOn)
  exact fun i hi ↦ ⟨hm i, hi⟩

/-- In the degenerate case of no successful sequences, the convergent
sets are exactly the finite images. -/
theorem finite_images_of_empty_sequences (h : ¬(convergentSequences x f).Nonempty) :
    codes (convergingFamily x f) = ⋃ k, boundedTest f (range f) k := by
  ext z
  change Converges x (f '' decode z) ↔ _
  rw [← finite_iff_boundedTest, inter_eq_self_of_subset_left (image_subset_range _ _)]
  refine ⟨fun hc ↦ not_infinite.mp ?_, fun hf _ _ ↦ hf.subset sdiff_subset⟩
  exact fun hi ↦ h (nonempty_sequences_of_infinite (image_subset_range _ _) hi hc)

end TopologyByExample.Alpha
