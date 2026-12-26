/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Perfect
import all TopologyByExample.Spaces.BiconnectedGroups.Example

/-!
# A topological embedding in Mycielski’s theorem

The level argument adapts Deklan Webster’s construction in `BiconnectedGroups.Example`.
Its diameter bound gives continuity at every branch, and the finite-level constraints
give injectivity and avoidance on all finite tuples of distinct branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Metric Filter Topology TopologicalSpace

namespace TopologyByExample.BiconnectedGroups.Mycielski

variable {X ι : Type} {A : ι → Type}

/-- Mycielski's theorem with a Cantor embedding, for a countable family of finite-arity
closed nowhere dense relations on a perfect complete metric space. -/
theorem exists_embedding [MetricSpace X] [CompleteSpace X] [PerfectSpace X] [Nonempty X]
    [Countable ι] [∀ i, Finite (A i)]
    (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i := by
  classical
  obtain ⟨c, hci⟩ := Countable.exists_injective_nat ι
  obtain ⟨L, _, hs⟩ := levels_exist R c hc hn hci
    (fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩)
  choose f hf using branch_point R c L hs
  have hcont : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun a ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨n, hsmall⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      |>.eventually (gt_mem_nhds hε)).exists
    filter_upwards [(PiNat.isOpen_cylinder (fun _ ↦ Bool) a (n + 1)).mem_nhds
      (PiNat.self_mem_cylinder a _)] with b hb
    have he : initial b (n + 1) = initial a (n + 1) :=
      funext fun i ↦ hb i.val i.isLt
    apply lt_trans _ hsmall
    exact (hs n).2.1 _ (f b) (hf b _) (f a) (by rw [he]; exact hf a _)
  have level (n : ℕ) {τ : Type} (t : τ → ℕ → Bool)
      (ht : Injective fun j ↦ initial (t j) (n + 1)) :
      ∃ (z : Word (n + 1) → X) (e : τ ↪ Word (n + 1)), z ∘ e = f ∘ t ∧
        Injective z ∧ ∀ i, c i ≤ n → ∀ u : A i ↪ Word (n + 1), z ∘ u ∉ R i := by
    let e : τ ↪ Word (n + 1) := ⟨_, ht⟩
    let z := extend e (f ∘ t) fun w ↦ (L (n + 1) w).property.2.some
    have he : z ∘ e = f ∘ t := extend_comp e.injective _ _
    refine ⟨z, e, he, (hs n).2.2 z ?_⟩
    intro w
    by_cases hw : ∃ j, e j = w
    · obtain ⟨j, rfl⟩ := hw
      rw [show z (e j) = f (t j) from congrFun he j]
      exact hf (t j) _
    rw [show z w = _ from extend_apply' _ _ _ hw]
    exact (L (n + 1) w).property.2.some_mem
  have hi : Injective f := by
    intro a b hab
    let S : Set (ℕ → Bool) := {a, b}
    have : Finite S := ((finite_singleton b).insert a).to_subtype
    obtain ⟨n, _, ht⟩ := separated (t := (Subtype.val : S → _)) Subtype.val_injective 0
    obtain ⟨z, e, hz, hinj, _⟩ := level n _ ht
    have hinj' : Injective (f ∘ (Subtype.val : S → _)) := hz ▸ hinj.comp e.injective
    exact congrArg Subtype.val (hinj' (a₁ := ⟨a, by simp [S]⟩) (a₂ := ⟨b, by simp [S]⟩) hab)
  refine ⟨f, (hcont.isClosedEmbedding hi).isEmbedding, fun i t ht ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := separated ht (c i)
  obtain ⟨z, e, hz, _, havoid⟩ := level n t he
  rw [← hz]
  exact havoid i hn e

end TopologyByExample.BiconnectedGroups.Mycielski
