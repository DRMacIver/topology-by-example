/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseCubePatches

/-!
# Alternating cylinders obstruct the F-space property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseCube

noncomputable section

variable {I D : Type*} [TopologicalSpace D] [DiscreteTopology D] {S : Set (I → D)}

omit [DiscreteTopology D] in
private theorem cozero {U : Set S} (hu : IsClopen U) : IsCozero U := by
  classical
  refine ⟨U.indicator (fun _ => 1), hu.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

omit [DiscreteTopology D] in
private theorem separate [FSpace S] (U V : Set S)
    (hu : IsCozero U) (hv : IsCozero V) (hd : Disjoint U V) :
    Disjoint (closure U) (closure V) := by
  have repr (A : Set S) (h : IsCozero A) : ∃ f : C(S, ℝ), {x | f x ≠ 0} = A := by
    obtain ⟨f, hf, he⟩ := h
    refine ⟨⟨f, hf⟩, ?_⟩
    change (f ⁻¹' {0})ᶜ = A
    rw [he, compl_compl]
  obtain ⟨f, rfl⟩ := repr U hu
  obtain ⟨g, rfl⟩ := repr V hv
  exact FSpace.out f g hd

variable (x : S) (e : ℕ ↪ I)

/-- The first disagreement with `x` along `e` is at `n`. -/
private def layer (n : ℕ) : Set S :=
  {y | (∀ k < n, y.val (e k) = x.val (e k)) ∧ y.val (e n) ≠ x.val (e n)}

private theorem layer_clopen (n : ℕ) : IsClopen (layer x e n) := by
  classical
  have he : layer x e n =
      (patch S x.val ((Finset.range n).image e)) \ patch S x.val {e n} := by
    ext y
    simp [layer, patch]
  rw [he]
  exact (clopen _ _).inter (clopen _ _).compl

private theorem layers_cozero (b : ℕ) : IsCozero (⋃ k, layer x e (2 * k + b)) := by
  rw [← sUnion_range]
  exact isCozero_sUnion (countable_range _) (forall_mem_range.mpr fun _ =>
    cozero (layer_clopen _ _ _))

private theorem approach [Nontrivial D] (hd : Dense S) (b : ℕ) :
    x ∈ closure (⋃ k, layer x e (2 * k + b)) := by
  classical
  refine mem_closure_iff.mpr fun U ho hx => ?_
  obtain ⟨F, hf⟩ := refine ho hx
  have hin : Function.Injective (fun k => e (2 * k + b)) := by
    intro j k hj
    have := e.injective hj
    omega
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hin).exists_notMem_finset F
  let n := 2 * k + b
  obtain ⟨d, hd'⟩ := exists_ne (x.val (e n))
  let H := (Finset.range (n + 1)).image e
  obtain ⟨y, hy⟩ := realize hd (Function.update x.val (e n) d) (F ∪ H)
  have he (i) (hi : i ∈ H) := hy i (Finset.mem_union_right _ hi)
  refine ⟨y, hf fun i hi => ?_, mem_iUnion.mpr ⟨k, ?_, ?_⟩⟩
  · refine (hy i (Finset.mem_union_left _ hi)).trans (Function.update_of_ne ?_ _ _)
    exact fun h => hk (show e n ∈ F from h ▸ hi)
  · intro j hj
    rw [he _ (Finset.mem_image_of_mem e (Finset.mem_range.mpr (show j < n + 1 by omega)))]
    exact Function.update_of_ne (e.injective.ne (ne_of_lt hj)) _ _
  · change y.val (e n) ≠ x.val (e n)
    rw [he _ (Finset.mem_image_of_mem e (Finset.mem_range.mpr (lt_add_one _))),
      Function.update_self]
    exact hd'

/-- Every point is in the closures of two disjoint cozero sets. -/
theorem not_fSpace [Infinite I] [Nontrivial D] (hd : Dense S) : ¬FSpace S := by
  classical
  obtain ⟨a, ha⟩ := hd.nonempty
  let x : S := ⟨a, ha⟩
  let e : ℕ ↪ I := Infinite.natEmbedding I
  intro hf
  apply disjoint_left.mp (separate _ _ (layers_cozero x e 0) (layers_cozero x e 1) ?_)
    (approach x e hd 0) (approach x e hd 1)
  refine disjoint_left.mpr fun y hu hv => ?_
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hu
  obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hv
  by_cases h : m ≤ n
  · exact hm' (hn _ (by omega))
  · exact hn' (hm _ (by omega))

end

end TopologyByExample.DenseCube
