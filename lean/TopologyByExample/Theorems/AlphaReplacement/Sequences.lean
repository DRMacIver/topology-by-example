/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Simulation
import all TopologyByExample.Theorems.AlphaProperties

/-!
# When products admit injective convergent sequences

In an infinite product one can vary a fresh coordinate at every
step. In a finite product some projection must already have infinite
range. In the absence of such sequences, convergence to any one
point can be read in a two-point discrete space, even without T₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {a : ℕ → X}

/-- A convergent sequence of infinite range contains enough points. -/
theorem has_sequence (ha : Tendsto a atTop (𝓝 x)) (hi : (range a).Infinite) :
    HasNontrivialConvergentSequence X := by
  obtain ⟨b, hb, -, ht⟩ := tendsto_of_infinite (converges_range_of_tendsto ha) hi
  exact ⟨b, x, hb, ht⟩

/-- The exceptional values lie outside the intersection of the neighbourhoods. -/
theorem tendsto_iff_exceptions :
    Tendsto a atTop (𝓝 x) ↔ Converges x (range a) ∧
      ∀ b : X, ¬(∀ U ∈ 𝓝 x, b ∈ U) → (a ⁻¹' {b}).Finite := by
  refine ⟨fun h ↦ ⟨converges_range_of_tendsto h, fun b hb ↦ ?_⟩, fun ⟨h, he⟩ U hu ↦ ?_⟩
  · push Not at hb
    obtain ⟨U, hu, hb⟩ := hb
    rw [← Nat.cofinite_eq_atTop] at h
    exact (mem_cofinite.mp (h hu)).subset fun i he hi ↦ hb (he ▸ (show a i ∈ U from hi))
  rw [← Nat.cofinite_eq_atTop]
  refine mem_cofinite.mpr (((h U hu).biUnion fun b hb ↦
    he b (fun e ↦ hb.2 (e U hu))).subset ?_)
  exact fun n hn ↦ mem_iUnion₂.mpr ⟨a n, ⟨mem_range_self n, hn⟩, rfl⟩

/-- In the absence of nontrivial sequences a single Boolean test suffices. -/
theorem Simulates.of_no_sequence (h : ¬HasNontrivialConvergentSequence X) : Simulates X Bool := by
  classical
  intro x D _
  let P (b : X) := ∀ U ∈ 𝓝 x, b ∈ U
  let f (b : X) := decide (P b)
  have hx : f x = true := decide_eq_true (fun _ hu ↦ mem_of_mem_nhds hu)
  refine ⟨f, fun a _ ↦ ?_⟩
  rw [hx, nhds_discrete Bool, tendsto_pure]
  constructor
  · intro ha
    have hi : (range a).Finite := not_infinite.mp fun hn ↦ h (has_sequence ha hn)
    have he := tendsto_iff_exceptions.mp ha
    rw [← Nat.cofinite_eq_atTop]
    refine mem_cofinite.mpr (((hi.sep (fun b ↦ ¬P b)).biUnion fun b hb ↦
      he.2 b hb.2).subset ?_)
    exact fun i hn ↦ mem_iUnion₂.mpr ⟨a i, ⟨mem_range_self i,
      fun hp ↦ hn (decide_eq_true hp)⟩, rfl⟩
  intro ha U hu
  exact ha.mono fun i hi ↦ (show P (a i) from of_decide_eq_true hi) U hu

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem sequence_of_infinite [Infinite I] [∀ i, Nontrivial (Y i)] :
    HasNontrivialConvergentSequence (∀ i, Y i) := by
  classical
  choose b c h using fun i ↦ exists_pair_ne (Y i)
  let e := Infinite.natEmbedding I
  let a (n : ℕ) (i : I) := if e n = i then b i else c i
  refine ⟨a, c, fun n m he ↦ ?_, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  · by_contra hn
    have ht := congrFun he (e n)
    simp only [a, ↓reduceIte, ite_eq_right (e.injective.ne (Ne.symm hn))] at ht
    exact h _ ht
  rw [← Nat.cofinite_eq_atTop]
  apply tendsto_const_nhds.congr'
  exact mem_cofinite.mpr (((finite_singleton i).preimage e.injective.injOn).subset
    fun n hn ↦ by_contra fun h ↦ hn (ite_eq_right h).symm)

/-- The extra input for α₁.₅ products, including the empty product. -/
theorem sequence_product_iff [∀ i, Nontrivial (Y i)] :
    HasNontrivialConvergentSequence (∀ i, Y i) ↔
      Infinite I ∨ ∃ i, HasNontrivialConvergentSequence (Y i) := by
  classical
  constructor
  · rintro ⟨a, x, hi, ht⟩
    by_contra! hn
    have := hn.1
    let R (i) := range (fun n ↦ a n i)
    have hf (i) : (R i).Finite :=
      not_infinite.mp fun h ↦ hn.2 i (has_sequence (tendsto_pi_nhds.mp ht i) h)
    have : ∀ i, Finite (R i) := fun i ↦ (hf i).to_subtype
    let f (n : ℕ) (i) : R i := ⟨a n i, n, rfl⟩
    have : Finite ℕ := Finite.of_injective f fun _ _ he ↦
      hi (funext fun i ↦ congrArg Subtype.val (congrFun he i))
    exact _root_.not_finite ℕ
  rintro (h | ⟨i, a, x, hi, ht⟩)
  · exact sequence_of_infinite
  let b (j) := Classical.arbitrary (Y j)
  let f := Function.update b i
  have hf : Continuous f := continuous_const.update i continuous_id
  refine ⟨f ∘ a, f x, fun _ _ he ↦ hi ?_, hf.continuousAt.tendsto.comp ht⟩
  simpa only [comp_apply, f, update_self] using congrFun he i

end TopologyByExample.Alpha
