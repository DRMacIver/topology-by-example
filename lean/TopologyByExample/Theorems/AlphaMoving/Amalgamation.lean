/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Sequence
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamation along a convergent sequence

Use the first property at each term to combine its pieces of the
input rows. Moving tail selection puts those answers together.
Apply the first property at the limit once more to absorb the
remainders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Motion

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X}

/-- Simultaneous control of the tails for this list of row limits. -/
@[expose] def Along (x : X) (z : ℕ → X) : Prop :=
  ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → UniformTails x s univ

/-- Combine one answer per term into a set approaching the whole sequence. -/
theorem Along.combine (h : Along x z) (B : ℕ → Set X)
    (hc : ∀ n, (B n).Countable) (hb : ∀ n, Converges (z n) (B n)) :
    ∃ A, Approaches (insert x (range z)) A ∧ ∀ n, (B n \ A).Finite := by
  have he (n) : ∃ s : ℕ → X, Tendsto s atTop (𝓝 (z n)) ∧ (B n \ range s).Finite := by
    rcases (B n).finite_or_infinite with hf | hi
    · exact ⟨fun _ ↦ z n, tendsto_const_nhds, hf.sdiff⟩
    obtain ⟨a, ha⟩ := Choice.stream_of_row (hc n) hi (hb n)
    exact ⟨a.val, a.property.2, by
      rw [show range a.val = B n from ha, sdiff_self]
      exact finite_empty⟩
  choose s hs hf using he
  obtain ⟨d, hd⟩ := h s hs
  let A := ⋃ i, s i '' Ici (d i)
  refine ⟨A, fun W hw hW ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨N, hn⟩ := eventually_atTop.mp (hd W (hw.mem_nhds (hW (mem_insert _ _))))
    have hF (i) : (range (s i) \ W).Finite :=
      converges_range_of_tendsto (hs i) W (hw.mem_nhds (hW (.inr (mem_range_self _))))
    apply ((finite_Iio N).biUnion fun i _ ↦ hF i).subset
    rintro p ⟨hp, he⟩
    obtain ⟨i, j, hj, rfl⟩ := mem_iUnion.mp hp
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ he (hn _ h trivial j hj),
      mem_range_self _, he⟩
  apply ((hf n).union ((finite_Iio (d n)).image (s n))).subset
  rintro p ⟨hp, he⟩
  by_cases hm : p ∈ range (s n)
  · obtain ⟨j, rfl⟩ := hm
    exact .inr ⟨j, mem_Iio.mpr (lt_of_not_ge fun hj ↦ he (mem_iUnion.mpr
      ⟨n, j, hj, rfl⟩)), rfl⟩
  exact .inl ⟨hp, hm⟩

/-- A single use of the moving tail condition suffices when the first
property holds at all points of the convergent sequence. -/
theorem one_sequence [T2Space X] (hz : Tendsto z atTop (𝓝 x)) (hx : Selects .one x)
    (ho : ∀ i, Selects .one (z i)) (h : Along x z) : One (insert x (range z)) := by
  intro t ht
  choose V hv hm he using patches hz
  choose B hc hb hf using fun i ↦ (ho i).one_countable (fun n ↦ t n ∩ V i)
    fun n ↦ ⟨(ht n).1.mono inter_subset_left, (ht n).2.piece (he i)⟩
  obtain ⟨A, ha, hA⟩ := h.combine B hc hb
  have hR (n) : Converges x (t n \ A) := by
    refine (ht n).2.remainder hz hv hm fun i ↦ ?_
    apply ((hf i n).union (hA i)).subset
    exact fun p hp ↦ or_iff_not_imp_right.mpr fun h' ↦
      ⟨hp.1, fun he' ↦ h' ⟨he', hp.2⟩⟩
  obtain ⟨D, -, hd, hD⟩ := hx.one_countable (fun n ↦ t n \ A)
    (fun n ↦ ⟨(ht n).1.mono sdiff_subset, hR n⟩)
  exact ⟨A ∪ D, ha.union (of_converges (mem_insert _ _) hd), fun n ↦
    (hD n).subset fun _ hp ↦ ⟨⟨hp.1, fun h' ↦ hp.2 (.inl h')⟩, fun h' ↦ hp.2 (.inr h')⟩⟩

end TopologyByExample.Alpha.Motion
