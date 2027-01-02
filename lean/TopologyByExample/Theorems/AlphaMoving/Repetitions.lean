/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Constant
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Repetitions of moving limits

At a T₁ point one may always test the three moving conditions with
injective sequences of row limits. For uniform tails we must keep
all occurrences, which is possible by interleaving the finitely
many rows with each particular limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [T1Space X] {x : X}

/-- Factor the list through an injective one by a map tending to infinity. -/
theorem distinct_limits {z : ℕ → X} (hn : ∀ i, z i ≠ x) (hz : Tendsto z atTop (𝓝 x)) :
    ∃ (w : ℕ → X) (r : ℕ → ℕ), Injective w ∧ (∀ i, w i ≠ x) ∧ Tendsto w atTop (𝓝 x) ∧
      Tendsto r atTop atTop ∧ z = w ∘ r := by
  have hx : x ∉ range z := by
    rintro ⟨i, hi⟩
    exact hn i hi
  have hi : (range z).Infinite := fun h ↦ hx (h.isClosed.mem_of_tendsto hz
    (Eventually.of_forall fun i ↦ mem_range_self i))
  have := hi.to_subtype
  have := (countable_range z).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ range z) := nonempty_equiv_of_countable
  let w (i) := (e i).val
  let r (i) := e.symm ⟨z i, mem_range_self i⟩
  have hw : Injective w := Subtype.val_injective.comp e.injective
  have he (i) : w (r i) = z i := congrArg Subtype.val (e.apply_symm_apply _)
  refine ⟨w, r, hw, fun i h ↦ hx (h ▸ (e i).property), ?_, ?_, (funext he).symm⟩
  · intro U hu
    rw [← Nat.cofinite_eq_atTop]
    exact mem_cofinite.mpr (((converges_range_of_tendsto hz U hu).preimage hw.injOn).subset
      fun i hi ↦ ⟨(e i).property, hi⟩)
  refine tendsto_atTop.2 fun n ↦ ?_
  have ht : x ∉ w '' Iio n := fun h ↦ hx (by
    obtain ⟨i, -, rfl⟩ := h
    exact (e i).property)
  filter_upwards [hz.eventually (((finite_Iio n).image w).isClosed.isOpen_compl.mem_nhds ht)]
    with i hi
  exact le_of_not_gt fun h ↦ hi ⟨r i, h, he i⟩

/-- To shrink neighbourhoods it suffices to handle distinct points. -/
theorem MovingOpen.of_injective
    (h : ∀ z : ℕ → X, Injective z → (∀ i, z i ≠ x) → Tendsto z atTop (𝓝 x) →
      ShrinksTo x z) : MovingOpen x := by
  intro z hn hz
  obtain ⟨w, r, hw, hw', ht, hr, rfl⟩ := distinct_limits hn hz
  obtain ⟨V, hv, he⟩ := h w hw hw' ht
  exact ⟨V ∘ r, fun _ ↦ hv _, fun U hu ↦ hr.eventually (he U hu)⟩

/-- For infinite thinning simply pass to an injective subsequence. -/
theorem MovingRows.of_injective
    (h : ∀ (z : ℕ → X) (s : ℕ → ℕ → X), Injective z → (∀ i, z i ≠ x) →
      Tendsto z atTop (𝓝 x) → (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → ThinRows x s) :
    MovingRows x := by
  intro z s hn hz hs
  obtain ⟨w, r, hw, -, -, hr, rfl⟩ := distinct_limits hn hz
  obtain ⟨a, ha, hc⟩ := strictMono_subseq_of_tendsto_atTop hr
  exact (h _ (s ∘ a) (hw.comp hc.injective) (fun _ ↦ hn _)
    (hz.comp ha.tendsto_atTop) fun _ ↦ hs _).of_comp ha

/-- For tails retain every occurrence by combining a finite batch into one sequence. -/
theorem MovingTails.of_injective
    (h : ∀ (z : ℕ → X) (s : ℕ → ℕ → X), Injective z → (∀ i, z i ≠ x) →
      Tendsto z atTop (𝓝 x) → (∀ i, Tendsto (s i) atTop (𝓝 (z i))) →
      UniformTails x s univ) : MovingTails x := by
  intro z s hn hz hs
  obtain ⟨w, r, hw, hw', ht, hr, rfl⟩ := distinct_limits hn hz
  let t (n k : ℕ) := if r k.unpair.1 = n then s k.unpair.1 k.unpair.2 else w n
  have hu (n) : Tendsto (t n) atTop (𝓝 (w n)) := by
    intro U hU
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hr.eventually (eventually_gt_atTop n))
    have hf (i : ℕ) : {j | r i = n ∧ s i j ∉ U}.Finite := by
      by_cases he : r i = n
      · have hm : U ∈ 𝓝 ((w ∘ r) i) := by rwa [comp_apply, he]
        have hh := hs i hm
        rw [← Nat.cofinite_eq_atTop] at hh
        exact (mem_cofinite.mp hh).subset fun _ h ↦ h.2
      exact finite_empty.subset fun _ h ↦ (he h.1).elim
    rw [← Nat.cofinite_eq_atTop]
    refine mem_cofinite.mpr (((finite_Iio N).biUnion fun i _ ↦ (hf i).image (Nat.pair i)).subset
      fun k hk ↦ ?_)
    change t n k ∉ U at hk
    unfold t at hk
    split at hk
    next he =>
      exact mem_iUnion₂.mpr ⟨_, lt_of_not_ge fun h ↦ (hN _ h).ne' he,
        _, ⟨he, hk⟩, Nat.pair_unpair _⟩
    exact (hk (mem_of_mem_nhds hU)).elim
  obtain ⟨d, hd⟩ := h w t hw hw' ht hu
  refine ⟨d ∘ r, fun U hU ↦ ?_⟩
  filter_upwards [hr.eventually (hd U hU)] with i hi _ j hj
  have he := hi trivial (Nat.pair i j) (hj.trans (Nat.right_le_pair _ _))
  simpa only [t, Nat.unpair_pair, ite_true] using he

end TopologyByExample.Alpha
