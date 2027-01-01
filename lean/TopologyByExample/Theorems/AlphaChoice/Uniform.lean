/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Tails
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Uniform convergence of tails

For an arbitrary array of sequences tending to x, the cofinite-capture
ideal of the ranges consists exactly of the sets of rows on which we
can choose tails converging uniformly to x. We allow repetitions in a
row, repetitions between rows, and points specializing to x.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X} {I : Set ℕ}

/-- Eventually each chosen tail lies entirely in the given neighbourhood. -/
def UniformTails (x : X) (s : ℕ → ℕ → X) (I : Set ℕ) : Prop :=
  ∃ d : ℕ → ℕ, ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, i ∈ I → ∀ j ≥ d i, s i j ∈ U

private theorem avoids {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) (a : X) :
    ∀ᶠ j in atTop, u j = a → a ⤳ x := by
  by_cases ha : a ⤳ x
  · exact .of_forall fun _ _ ↦ ha
  rw [specializes_iff_pure] at ha
  change ¬ ∀ U ∈ 𝓝 x, a ∈ U at ha
  push Not at ha
  obtain ⟨U, hu', he⟩ := ha
  filter_upwards [hu.eventually hu'] with j hj h
  exact (he (h ▸ (show u j ∈ U from hj) : a ∈ U)).elim

/-- Cofinite capture on the ranges of convergent sequences gives
cutoffs independent of the neighbourhood. -/
theorem rowIdeal.uniformTails (hs : ∀ i, Tendsto (s i) atTop (𝓝 x))
    (hc : I ∈ rowIdeal .cofinite x (range ∘ s)) : UniformTails x s I := by
  obtain ⟨A, ha, ht⟩ := hc
  let c (n : ℕ) := s n.unpair.1 n.unpair.2
  have hp (i) : ∀ᶠ j in atTop, (i ∈ I → s i j ∈ A ∨ s i j ⤳ x) ∧
      ∀ n ≤ i, s i j = c n → c n ⤳ x := by
    apply Eventually.and
    · by_cases hi : i ∈ I
      · have hf : (range (s i) \ A).Finite := ht i hi
        filter_upwards [(eventually_all_finite hf).mpr
          (fun a _ ↦ avoids (hs i) a)] with j hj _
        exact or_iff_not_imp_left.mpr fun hn ↦ hj _ ⟨mem_range_self j, hn⟩ rfl
      exact .of_forall fun _ h ↦ (hi h).elim
    exact (eventually_all_finite (finite_Iic i)).mpr fun n _ ↦ avoids (hs i) (c n)
  choose d hd using fun i ↦ (hp i).exists_forall_of_atTop
  refine ⟨d, fun U hu ↦ ?_⟩
  have he : ∀ᶠ i in atTop, ∀ a ∈ A \ U, ∀ j ≥ d i, s i j ≠ a := by
    refine (eventually_all_finite (ha U hu)).mpr fun a hh ↦ ?_
    by_cases h : a ∈ range c
    · obtain ⟨n, rfl⟩ := h
      filter_upwards [eventually_ge_atTop n] with i hi j hj eq
      exact hh.2 (((hd i j hj).2 n hi eq).pure_le_nhds hu)
    refine .of_forall fun i j _ eq ↦ h ⟨Nat.pair i j, ?_⟩
    simpa only [c, Nat.unpair_pair] using eq
  filter_upwards [he] with i hi hm j hj
  rcases (hd i j hj).1 hm with h | h
  · exact by_contra fun hn ↦ hi _ ⟨h, hn⟩ j hj rfl
  exact h.pure_le_nhds hu

/-- The union of uniformly converging tails is a witness to cofinite capture. -/
theorem UniformTails.capture (h : UniformTails x s I)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 x)) :
    I ∈ rowIdeal .cofinite x (range ∘ s) := by
  obtain ⟨d, hd⟩ := h
  refine ⟨⋃ i ∈ I, s i '' Ici (d i), fun U hu ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨N, hn⟩ := eventually_atTop.mp (hd U hu)
    refine ((finite_Iio N).biUnion fun i _ ↦
      converges_range_of_tendsto (hs i) U hu).subset ?_
    rintro z ⟨hz, he⟩
    obtain ⟨i, hi, j, hj, rfl⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ he (hn i h hi j hj), mem_range_self j, he⟩
  refine ((finite_Iio (d i)).image (s i)).subset ?_
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact ⟨j, mem_Iio.mpr (lt_of_not_ge fun h ↦ hj (mem_iUnion₂.mpr ⟨i, hi, j, h, rfl⟩)), rfl⟩

/-- No restriction on repetitions or on the cardinalities of the ranges is needed. -/
theorem uniformTails_iff (hs : ∀ i, Tendsto (s i) atTop (𝓝 x)) :
    UniformTails x s I ↔ I ∈ rowIdeal .cofinite x (range ∘ s) :=
  ⟨fun h ↦ h.capture hs, rowIdeal.uniformTails hs⟩

end TopologyByExample.Alpha
