/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.HolderBounds
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.DenseEmbedding
import Mathlib.Basic.Denumerable

/-!
# The compact space of Hölder functions is a Hilbert cube

Sample along an injective dense sequence. The relative position of the
current value inside its admissible interval gives a coordinate in the
unit interval. The resulting continuous map is injective by density.
The adjustment lemma realizes all finite coordinate prescriptions, so
compactness gives surjectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.Banach.holderCube

variable {X : Type*} [MetricSpace X] {x : ℕ → X}

/-- The admissible interval is nondegenerate at every stage. -/
theorem width_pos (hx : Injective x) (f : holderCube X) (n : ℕ) :
    0 < upper x f (x n) n - lower x f (x n) n :=
  sub_pos.mpr (lower_lt_upper _ _ _ fun _ hi ↦ hx.ne hi.ne)

/-- Normalized coordinates of a function along an injective sequence. -/
noncomputable def parameter (hx : Injective x) (f : holderCube X) (n : ℕ) : unitInterval :=
  ⟨(f.val (x n) - lower x f (x n) n) / (upper x f (x n) n - lower x f (x n) n),
    div_nonneg (sub_nonneg.mpr (mem_bounds x f (x n) n).1) (width_pos hx f n).le,
    (div_le_one (width_pos hx f n)).mpr
      (sub_le_sub (mem_bounds x f (x n) n).2 le_rfl)⟩

/-- Each normalized coordinate varies continuously. -/
theorem continuous_parameter (hx : Injective x) : Continuous (parameter hx) := by
  refine continuous_pi fun n ↦ Continuous.subtype_mk ?_ _
  have hl := continuous_lower x (x n) n
  have hu := continuous_upper x (x n) n
  exact (((continuous_apply (x n)).comp continuous_subtypeVal).sub hl).div (hu.sub hl)
    (fun f ↦ (width_pos hx f n).ne')

/-- An injective dense sequence gives injective coordinates. -/
theorem injective_parameter (hx : Injective x) (hd : DenseRange x) :
    Injective (parameter hx) := by
  intro f g he
  have hf : Continuous f.val := continuous_eval (F := fun _ ↦ f) continuous_const continuous_id
  have hg : Continuous g.val := continuous_eval (F := fun _ ↦ g) continuous_const continuous_id
  refine Subtype.ext (hd.equalizer hf hg (funext fun n ↦ ?_))
  change f.val (x n) = g.val (x n)
  induction n using Nat.strong_induction_on with
  | ind n ih =>
  obtain ⟨hl, hu⟩ := bounds_congr x f (x n) ih
  have hh := congrArg Subtype.val (congrFun he n)
  simp only [parameter, hl, hu] at hh
  exact sub_left_injective ((div_left_inj₀ (width_pos hx g n).ne').mp hh)

private theorem exists_initial (hx : Injective x) (a : ℕ → unitInterval) (n : ℕ) :
    ∃ f : holderCube X, ∀ i < n, parameter hx f i = a i := by
  induction n with
  | zero => exact ⟨⟨0, zero_mem⟩, by simp⟩
  | succ n ih =>
    obtain ⟨f, hf⟩ := ih
    let l := lower x f (x n) n
    let u := upper x f (x n) n
    let r := l + (a n).val * (u - l)
    have hw : 0 < u - l := width_pos hx f n
    have hl : l ≤ r := le_add_of_nonneg_right (mul_nonneg (a n).property.1 hw.le)
    have hu : r ≤ u := by
      have hh := mul_le_of_le_one_left hw.le (a n).property.2
      unfold r
      linarith
    obtain ⟨hrl, hi⟩ := (lower_le_iff x f (x n) n r).mp hl
    obtain ⟨hru, hj⟩ := (le_upper_iff x f (x n) n r).mp hu
    obtain ⟨g, hg, hkeep⟩ := exists_adjust f (x n) (r := r) ⟨hrl, hru⟩
    have he (i) (h : i < n) := hkeep (x i) (hi i h) (hj i h)
    refine ⟨g, Nat.forall_lt_succ_right.mpr ⟨fun i h ↦ ?_, ?_⟩⟩
    · obtain ⟨hl', hu'⟩ := bounds_congr x g (x i) (n := i) fun j hj ↦ he j (hj.trans h)
      rw [← hf i h]
      exact Subtype.ext (by simp only [parameter, he i h, hl', hu'])
    · obtain ⟨hl', hu'⟩ := bounds_congr x g (x n) he
      apply Subtype.ext
      simp only [parameter, hl', hu', hg]
      change (l + (a n).val * (u - l) - l) / (u - l) = (a n).val
      rw [add_sub_cancel_left, mul_div_cancel_right₀ _ hw.ne']

/-- Compactness extends finite prescriptions to all coordinates. -/
theorem surjective_parameter (hx : Injective x) : Surjective (parameter hx) := by
  intro a
  let F (n : ℕ) := ⋂ i < n, {f | parameter hx f i = a i}
  have hm : Antitone F := fun _ _ hn ↦ biInter_subset_biInter_left (Iio_subset_Iio hn)
  have hn (n : ℕ) : (F n).Nonempty := by
    obtain ⟨f, hf⟩ := exists_initial hx a n
    exact ⟨f, mem_iInter₂.mpr hf⟩
  have hc (n : ℕ) : IsClosed (F n) := by
    refine isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ ?_
    exact isClosed_eq ((continuous_apply i).comp (continuous_parameter hx)) continuous_const
  obtain ⟨f, hf⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hm.directed_ge hn (fun n ↦ (hc n).isCompact) hc
  exact ⟨f, funext fun i ↦ mem_iInter₂.mp (mem_iInter.mp hf (i + 1)) i i.lt_succ_self⟩

/-- On an infinite separable metric space the bounded Hölder functions
with the prescribed modulus form a Hilbert cube. -/
noncomputable def homeomorph (X : Type*) [MetricSpace X] [Infinite X] [SeparableSpace X] :
    (holderCube X) ≃ₜ (ℕ → unitInterval) := by
  let s := (exists_countable_dense X).choose
  have hs : s.Countable := (exists_countable_dense X).choose_spec.1
  have hd : Dense s := (exists_countable_dense X).choose_spec.2
  have := hs.to_subtype
  have := hd.infinite.to_subtype
  let e := (nonempty_equiv_of_countable : Nonempty (ℕ ≃ s)).some
  let x := Subtype.val ∘ e
  have hx : Injective x := Subtype.val_injective.comp e.injective
  have hdx : DenseRange x := by
    have he : range x = s := by simp [x, range_comp, e.surjective.range_eq]
    exact show Dense (range x) from he.symm ▸ hd
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (parameter hx)
    ⟨injective_parameter hx hdx, surjective_parameter hx⟩) (continuous_parameter hx)

end TopologyByExample.Banach.holderCube
