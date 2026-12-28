/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchJob

/-!
# Countable sampling and thinning

Countably many code tests suffice, even when the set from which
they are sampled is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter Topology TopologicalSpace

theorem thin {X ι : Type*} [Countable ι] {S : Set X} (hs : ¬S.Countable)
    {P : ι → X → Prop} (h : ∀ x ∈ S, ∃ i, P i x) :
    ∃ i, ¬{x ∈ S | P i x}.Countable := by
  by_contra! hn
  refine hs ((countable_iUnion hn).mono ?_)
  intro x hx
  obtain ⟨i, hi⟩ := h _ hx
  exact mem_iUnion.mpr ⟨i, hx, hi⟩

theorem monochrome {X ι : Type*} [Countable ι] {S : Set X} (hs : ¬S.Countable) (f : X → ι) :
    ∃ i, ¬{x ∈ S | f x = i}.Countable := thin hs fun x _ ↦ ⟨f x, rfl⟩

theorem sample_image {X Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    (p : X → Z) {A : Set X} (h : A.Nonempty) :
    ∃ f : ℕ → X, (∀ i, f i ∈ A) ∧ closure (p '' A) ⊆ closure (range (p ∘ f)) := by
  let B := p '' A
  have : Nonempty B := (h.image p).to_subtype
  obtain ⟨u, hu⟩ := exists_dense_seq B
  choose f hf he using fun i ↦ show ∃ x ∈ A, p x = (u i).val from (u i).property
  refine ⟨f, hf, closure_minimal ?_ isClosed_closure⟩
  intro y hy
  have ht : (⟨y, hy⟩ : B) ∈ closure (range u) := hu _
  refine map_mem_closure continuous_subtypeVal ht ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨i, he i⟩

theorem accumulation {X : Type*} [TopologicalSpace X] {S : Set X} {u : ℕ → X}
    {x : X} (hu : ∀ n, u n ∈ S) (hn : ∀ n, u n ≠ x) (ht : Tendsto u atTop (𝓝 x)) :
    AccPt x (𝓟 S) := by
  refine accPt_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨k, hk⟩ := (ht.eventually hU).exists
  exact ⟨u k, ⟨hk, hu k⟩, hn k⟩

end TopologyByExample.FibrePatches
