/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.TuningLimits
import Mathlib.Topology.Compactness.Compact

/-!
# Invariant compact sets of tuned parameters

After establishing the diameter estimates, restrict the alphabet to a finite
set of prime tunings. Their action on the coded parameters is exactly the action
of prefixing symbols. The map from the sequence space is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology MLC Function

namespace TopologyByExample.Tuning

variable {T : TuningData} {l : ℕ → T.P} {d : M}

/-- Reattaching a finite prefix to an itinerary acts on the parameter by
the tuning map of that prefix. -/
theorem itinerary_of_tail {r : ℕ} (hd : T.Itin d (fun k ↦ l (r + k))) :
    T.Itin (T.comp (T.pre l r) d) l := by
  intro n
  apply antitone_levels T l (Nat.le_add_left n r)
  rw [levels_add]
  exact ⟨d, hd n, rfl⟩

/-- A finite subalphabet has an invariant compact copy of its full sequence
space inside the infinitely renormalisable locus. The first symbol selects
the tuning and the shifted sequence selects the point to be tuned. -/
theorem exists_closedEmbedding_of_shrinking
    (hs : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {A : Type*} [TopologicalSpace A] [DiscreteTopology A] [CompactSpace A]
    {ι : A → T.P} (hi : Injective ι) :
    ∃ F : (ℕ → A) → M, IsClosedEmbedding F ∧ (∀ x, T.InfRen (F x)) ∧
      (∀ x, T.Itin (F x) (ι ∘ x)) ∧
      (∀ x, F x = T.τ (ι (x 0)) (F (fun n ↦ x (n + 1)))) := by
  let : TopologicalSpace T.P := ⊥
  have : DiscreteTopology T.P := ⟨rfl⟩
  obtain ⟨f, hf, hin, hit, hr⟩ := exists_continuous_coding T hs
  let e := fun x : ℕ → A ↦ ι ∘ x
  have he : Continuous e :=
    continuous_pi fun i ↦ (continuous_of_discreteTopology (f := ι)).comp (continuous_apply i)
  have he' : Injective e := fun x y h ↦ funext fun i ↦ hi (congrFun h i)
  refine ⟨f ∘ e, (hf.comp he).isClosedEmbedding (hin.comp he'), ?_, fun x ↦ hit _, ?_⟩
  · intro x
    change f (e x) ∈ {c | T.InfRen c}
    rw [← hr]
    exact mem_range_self _
  · intro x
    have ht := itinerary_of_tail (l := e x) (r := 1) (hit (fun k ↦ e x (1 + k)))
    have heq := (tendsto_diam_iff T (e x)).mp (hs _) _ _ ht (hit (e x))
    simp only [e, comp_apply, Nat.add_comm 1] at heq
    exact heq

end TopologyByExample.Tuning
