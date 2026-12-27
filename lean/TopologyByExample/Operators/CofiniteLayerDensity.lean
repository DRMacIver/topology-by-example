/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedComplement
import TopologyByExample.Theorems.DenseSetStructure
public import TopologyByExample.Operators.CofiniteLayer
public import TopologyByExample.Theorems.PiBases
import Mathlib.Tactic.TypeStar

/-!
# Cofinite layer extensions

An infinite fresh layer has disjoint dense subsets, and every nowhere dense
set meets the layer in a finite set. An uncountable layer prevents even a
countable local π-base at a fresh point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CofiniteLayer

variable {X Y : Type*} [TopologicalSpace X]

/-- Each new point is closed even without separation in the original space. -/
theorem open_without_fresh (y : Y) :
    IsOpen ({fresh y}ᶜ : Set (CofiniteLayer X Y)) := by
  refine ⟨?_, Or.inr ?_⟩ <;> simp [preimage]

/-- Any infinite subset of the added layer is dense. -/
theorem dense_of_infinite {S : Set Y} (hs : S.Infinite) :
    Dense (fresh '' S : Set (CofiniteLayer X Y)) := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨y, hy, hu⟩ := hs.exists_notMem_finite (misses_finite ho hn)
  exact ⟨fresh y, not_not.mp hu, mem_image_of_mem _ hy⟩

/-- An uncountable layer prevents countable π-character. -/
theorem not_countablePiCharacter [Uncountable Y] :
    ¬ CountablePiCharacter (CofiniteLayer X Y) := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.out (fresh y : CofiniteLayer X Y)
  have hd := hc.biUnion (t := fun U _ ↦ (fresh ⁻¹' U)ᶜ) fun U hu ↦
    (misses_finite (hb U hu).1 (hb U hu).2).countable
  apply not_countable_univ ((hd.insert y).mono ?_)
  intro z _
  by_cases he : z = y
  · exact Or.inl he
  obtain ⟨U, hu, hs⟩ := hr _ (open_without_fresh z) fun hzy ↦ he (fresh.inj hzy).symm
  exact Or.inr (mem_iUnion₂.mpr ⟨U, hu, fun hz ↦ hs hz rfl⟩)

variable [Infinite Y]

/-- Splitting a sequence of distinct fresh points exhibits resolvability. -/
theorem resolvable : ResolvableSpace (CofiniteLayer X Y) := by
  let e := Infinite.natEmbedding Y
  have hi (f : ℕ → ℕ) (hf : Function.Injective f) : (range (e ∘ f)).Infinite :=
    infinite_range_of_injective (e.injective.comp hf)
  refine ⟨_, _, dense_of_infinite (hi (fun n ↦ 2 * n) (fun _ _ h ↦ by dsimp at h; omega)),
    dense_of_infinite (hi (fun n ↦ 2 * n + 1) (fun _ _ h ↦ by dsimp at h; omega)),
    disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩ ⟨_, ⟨j, rfl⟩, he⟩
  have : 2 * j + 1 = 2 * i := e.injective (fresh.inj he)
  omega

/-- The fresh layer is dense. -/
theorem dense_compl_old : Dense (range (old : X → CofiniteLayer X Y))ᶜ := by
  refine (dense_of_infinite (X := X) (infinite_univ (α := Y))).mono ?_
  rintro _ ⟨y, _, rfl⟩
  simp

/-- The nodec condition on the extension is precisely discreteness below. -/
theorem nodec_iff : NodecSpace (CofiniteLayer X Y) ↔ DiscreteTopology X := by
  constructor
  · exact fun h ↦ h.discrete_of_embedding closed_old.isEmbedding dense_compl_old
      closed_old.isClosed_range
  intro h A ha
  rcases A.eq_empty_or_nonempty with he | ⟨z, hz⟩
  · rw [he]
    exact isClosed_empty
  have hn : (closure A)ᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    exact isNowhereDense_iff_forall_notMem_nhds.mp ha z hz (he.symm ▸ Filter.univ_mem)
  have hf := misses_finite isClosed_closure.isOpen_compl hn
  rw [← isOpen_compl_iff]
  refine ⟨isOpen_discrete _, Or.inr ?_⟩
  simp only [preimage_compl, compl_compl] at hf ⊢
  exact hf.subset (preimage_mono subset_closure)

/-- An infinite layer turns the half separation axiom into the T₁ test on the base. -/
theorem tHalf_iff : THalfSpace (CofiniteLayer X Y) ↔ T1Space X := by
  constructor
  · intro h
    have : T1Space (CofiniteLayer X Y) := h.t1 resolvable.no_isolated
    exact (closed_old (Y := Y)).isEmbedding.t1Space
  intro h
  exact THalfSpace.of_t1

end TopologyByExample.CofiniteLayer
