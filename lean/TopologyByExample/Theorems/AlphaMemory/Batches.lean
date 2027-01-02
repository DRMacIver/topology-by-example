/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Lists

/-!
# Controlling countably many points per inning

The responder predicts a sequential neighbourhood from the visible
past alone. For each neighbourhood U, eventually all points of the
current list inside that prediction must lie in U. A full strategy
for one point suffices, even if the schedule hides many of the
previous moves, provided there is no infinite independent set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Memory

open Choice Games

variable {X : Type*} [TopologicalSpace X] {x : X} {R : ℕ → ℕ → Prop}

/-- A prediction before the current countable list is seen. -/
def Batches (R : ℕ → ℕ → Prop) (x : X) : Prop :=
  ∃ W : ℕ → (ℕ → ℕ → X) → Set X,
    (∀ n a b, (∀ i < n, R i n → a i = b i) → W n a = W n b) ∧
    (∀ n a, Meets x (W n a)) ∧
    ∀ a U, U ∈ 𝓝 x → ∀ᶠ n in atTop, range (a n) ∩ W n a ⊆ U

/-- Along an infinite clique every fixed list of previous points can
eventually be consulted. A counterexample to uniform control would
give such a clique of bad innings. -/
theorem batches_of_history (h : History x) (hr : ¬Independent R) : Batches R x := by
  obtain ⟨V, hv, hw⟩ := forces_iff.mp h
  obtain ⟨e, he⟩ := exists_surjective_nat (List (ℕ × ℕ))
  let W (n : ℕ) (a : ℕ → ℕ → X) := ⋂ i ∈ Iic n, V (read x R n a (e i))
  refine ⟨W, fun n a b hab ↦ ?_,
    fun n a ↦ meets_biInter (finite_Iic n) fun _ _ ↦ hv _, fun a U hu ↦ ?_⟩
  · unfold W
    exact iInter_congr fun i ↦ iInter_congr fun _ ↦ congr_arg V (read_eq x n hab (e i))
  by_contra hn
  have hi : {n | ¬ range (a n) ∩ W n a ⊆ U}.Infinite :=
    Nat.frequently_atTop_iff_infinite.mp (not_eventually.mp hn)
  obtain ⟨T, ht, hi, hT⟩ := clique hr hi
  obtain ⟨l, hl⟩ := refines_support hw (support a T) hu
  obtain ⟨p, hp⟩ := restore x hT a l
  obtain ⟨i, rfl⟩ := he p
  have hf : ∃ᶠ n in atTop, n ∈ T := Nat.frequently_atTop_iff_infinite.mpr hi
  obtain ⟨n, hn, hle, he⟩ := (hf.and_eventually ((eventually_ge_atTop i).and hp)).exists
  apply ht hn
  rintro z ⟨hz, hz'⟩
  apply hl
  refine ⟨⟨n, hn, hz⟩, ?_⟩
  rw [← he hn]
  exact mem_iInter₂.mp hz' i hle

/-- Without memory a countable family of predictions suffices. -/
theorem batches_of_markov (R : ℕ → ℕ → Prop) (h : Markov x) : Batches R x := by
  obtain ⟨V, hv, he⟩ := markov_iff.mp h
  refine ⟨fun n _ ↦ ⋂ i ∈ Iic n, V i, fun _ _ _ _ ↦ rfl,
    fun n _ ↦ meets_biInter (finite_Iic n) fun _ _ ↦ hv _, fun _ U hu ↦ ?_⟩
  obtain ⟨i, hi⟩ := he U hu
  exact (eventually_ge_atTop i).mono fun _ hn _ hz ↦ hi (mem_iInter₂.mp hz.2 _ hn)

end TopologyByExample.Alpha.Memory
