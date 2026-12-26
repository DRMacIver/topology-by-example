/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Resolved.AlphaTwo.Selections

/-!
# Countable unions for the α₂ selection property of function spaces

Repeat every row infinitely often, omitting longer and longer initial
segments. A convergent diagonal on a subspace then gives a refinement in
which *every* diagonal converges on that subspace. For a countable union,
iterate the refinement and take the nth choice from the nth refined array.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlphaTwo

open SelectionAndReals CardinalCharacteristics

private def zero (X : Type) [TopologicalSpace X] : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩

private def Rows (X : Type) [TopologicalSpace X] :=
  {f : ℕ → ℕ → CpSpace X // ∀ n x, Tendsto (fun m ↦ (f n m).val x) atTop (𝓝 0)}

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem pointwise {u : ℕ → CpSpace X} :
    Tendsto u atTop (𝓝 (zero X)) ↔ ∀ x, Tendsto (fun n ↦ (u n).val x) atTop (𝓝 0) := by
  exact (tendsto_subtype_rng (p := fun g : X → ℝ ↦ Continuous g)).trans tendsto_pi_nhds

private theorem local_iff : Select (zero X) ↔ SequenceSelect (zero X) := by
  have : T1Space (CpSpace X) := by
    change T1Space {g : X → ℝ // Continuous g}
    infer_instance
  exact select_iff_sequence

private theorem refine_rows {e : Y → X} (he : Continuous e) (hy : Select (zero Y))
    (f : Rows X) :
    ∃ g : Rows X, (∀ n, range (g.val n) ⊆ range (f.val n)) ∧
      ∀ y, ∀ U ∈ 𝓝 (0 : ℝ), ∀ᶠ n in atTop, ∀ m, (g.val n m).val (e y) ∈ U := by
  let a (i j : ℕ) := f.val (Nat.unpair i).1 (j + (Nat.unpair i).2)
  let b (i j : ℕ) : CpSpace Y := ⟨(a i j).val ∘ e, (a i j).property.comp he⟩
  have ht (i) : Tendsto (b i) atTop (𝓝 (zero Y)) := by
    exact pointwise.mpr fun y ↦
      (f.property _ (e y)).comp (tendsto_add_atTop_nat (Nat.unpair i).2)
  obtain ⟨k, hk⟩ := local_iff.mp hy b ht
  let g (n m : ℕ) := f.val n (k (Nat.pair n m) + m)
  have hg (n x) : Tendsto (fun m ↦ (g n m).val x) atTop (𝓝 0) := by
    apply (f.property n x).comp
    exact tendsto_atTop_mono (fun m ↦ Nat.le_add_left m (k (Nat.pair n m))) tendsto_id
  refine ⟨⟨g, hg⟩, fun n ↦ ?_, fun y U hu ↦ ?_⟩
  · rintro _ ⟨m, rfl⟩
    exact mem_range_self _
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((pointwise.mp hk y) hu)
  filter_upwards [eventually_ge_atTop N] with n hn m
  have hw := hN (Nat.pair n m) (hn.trans (Nat.left_le_pair n m))
  simpa only [a, b, g, Nat.unpair_pair, Function.comp_apply] using hw

private theorem countable_union (A : ℕ → Set ℝ) (h : ∀ i, Select (zero (A i))) :
    Select (zero (⋃ i, A i)) := by
  let S := ⋃ i, A i
  let e (i : ℕ) : A i → S := inclusion (subset_iUnion A i)
  refine local_iff.mpr fun f ht ↦ ?_
  choose step hs good using fun i (g : Rows S) ↦ refine_rows
    (e := e i) (continuous_inclusion _) (h i) g
  let r : ℕ → Rows S := Nat.rec ⟨f, fun n ↦ pointwise.mp (ht n)⟩ step
  have hr (n) : Antitone fun i ↦ range ((r i).val n) :=
    antitone_nat_of_succ_le fun i ↦ hs i (r i) n
  let u (n) := (r (n + 1)).val n 0
  have hu (n) : u n ∈ range (f n) := hr n (Nat.zero_le (n + 1)) (mem_range_self 0)
  choose k hk using hu
  refine ⟨k, pointwise.mpr fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
  let y : A i := ⟨x.val, hi⟩
  refine tendsto_def.mpr fun U hU ↦ ?_
  filter_upwards [eventually_ge_atTop i, good i (r i) y U hU] with n hn hg
  have hmem : u n ∈ range ((r (i + 1)).val n) :=
    hr n (Nat.succ_le_succ hn) (mem_range_self 0)
  obtain ⟨m, hm⟩ := hmem
  change (f n (k n)).val x ∈ U
  rw [hk n, ← hm]
  exact hg m

/-- For bounding number ℵ₁ the family of subspaces in the question is countable. -/
public theorem cp_union_of_bounding_eq_aleph_one
    (hb : CardinalCharacteristics.boundingNumber = ℵ₁) : CpUnionBelowBPreservesS1Gamma0Gamma0 := by
  intro F hf h
  change Select (zero (⋃₀ F))
  rw [hb] at hf
  have hc : F.Countable := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hf)
  rcases F.eq_empty_or_nonempty with rfl | hne
  · rw [sUnion_empty]
    exact local_iff.mpr fun _ _ ↦ ⟨fun _ ↦ 0, pointwise.mpr fun x ↦ x.property.elim⟩
  obtain ⟨A, rfl⟩ := hc.exists_eq_range hne
  rw [sUnion_range]
  exact countable_union A fun i ↦ h _ (mem_range_self i)

end TopologyByExample.OpenProblems.Resolved.AlphaTwo
