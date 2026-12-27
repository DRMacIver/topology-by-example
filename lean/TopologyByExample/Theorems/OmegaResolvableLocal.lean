/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Local tests for ω-resolvability

One may assemble a disjoint sequence of dense sets from local sequences
whose members all have the same nonempty closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

variable {X : Type*} [TopologicalSpace X]

private def compatible (D : ℕ → Set X) : Prop :=
  (Pairwise fun i j ↦ Disjoint (D i) (D j)) ∧ ∀ i j, D i ⊆ closure (D j)

private theorem maximal_sequence : ∃ D : ℕ → Set X, Maximal compatible D := by
  let S := {D : ℕ → Set X | compatible D}
  refine zorn_le₀ S fun c hc hchain ↦ ?_
  let D (n : ℕ) := ⋃ f ∈ c, f n
  have hsub {f : ℕ → Set X} (h : f ∈ c) : f ≤ D := fun n ↦
    subset_biUnion_of_mem (u := fun g : ℕ → Set X ↦ g n) h
  refine ⟨D, ⟨fun i j hij ↦ disjoint_left.mpr ?_, fun i j ↦ ?_⟩, fun _ h ↦ hsub h⟩
  · intro x hx hy
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.mp hx
    obtain ⟨g, hg, hxg⟩ := mem_iUnion₂.mp hy
    rcases hchain.total hf hg with h | h
    · exact disjoint_left.mp ((hc hg).1 hij) (h i hxf) hxg
    exact disjoint_left.mp ((hc hf).1 hij) hxf (h j hxg)
  exact iUnion₂_subset fun f hf ↦ ((hc hf).2 i j).trans (closure_mono (hsub hf j))

/-- Local sequences of disjoint sets with a common closure suffice. -/
theorem of_local (h : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ D : ℕ → Set X, (D 0).Nonempty ∧ (∀ n, D n ⊆ U) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ ∀ i j, D i ⊆ closure (D j)) :
    OmegaResolvableSpace X := by
  obtain ⟨D, ⟨hd, hc⟩, hm⟩ := maximal_sequence (X := X)
  refine ⟨D, fun n x ↦ ?_, hd⟩
  by_contra hx
  obtain ⟨F, ⟨y, hy⟩, hf, hp, he⟩ :=
    h _ isClosed_closure.isOpen_compl ⟨x, hx⟩
  have ha : compatible (fun i ↦ D i ∪ F i) := by
    refine ⟨fun i j hij ↦ disjoint_left.mpr ?_, fun i j ↦
      union_subset ((hc i j).trans (closure_mono subset_union_left))
        ((he i j).trans (closure_mono subset_union_right))⟩
    rintro z (hz | hz) (hz' | hz')
    · exact disjoint_left.mp (hd hij) hz hz'
    · exact hf _ hz' (hc i n hz)
    · exact hf _ hz (hc j n hz')
    exact disjoint_left.mp (hp hij) hz hz'
  exact hf 0 hy (hc 0 n (hm ha (fun _ ↦ subset_union_left) 0 (Or.inr hy)))

/-- It suffices that every nonempty open set contains a nonempty
ω-resolvable subspace. -/
theorem iff_subspaces : OmegaResolvableSpace X ↔
    ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ S ⊆ U, S.Nonempty ∧ OmegaResolvableSpace S := by
  refine ⟨fun h U hu hn ↦ ⟨U, Subset.rfl, hn, h.of_isOpenMap hu.isOpenMap_subtypeVal⟩,
    fun h ↦ of_local fun U hu hn ↦ ?_⟩
  obtain ⟨S, hs, he, D, hd, hp⟩ := h U hu hn
  have : Nonempty S := he.to_subtype
  refine ⟨fun n ↦ Subtype.val '' D n, (hd 0).nonempty.image _,
    fun _ ↦ image_subset_iff.mpr fun x _ ↦ hs x.property, fun i j hij ↦ disjoint_left.mpr ?_,
    fun i j ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact disjoint_left.mp (hp hij) hx (Subtype.val_injective he ▸ hy)
  rintro _ ⟨x, -, rfl⟩
  exact image_closure_subset_closure_image continuous_subtypeVal
    (mem_image_of_mem Subtype.val (hd j x))

end TopologyByExample.OmegaResolvableSpace
