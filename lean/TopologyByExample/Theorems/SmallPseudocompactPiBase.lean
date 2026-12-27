/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Open sets avoiding short covers

Repeat the members of a countable π-base. If a family has no finite
subfamily with dense union, the indices avoiding its members have the
strong finite intersection property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Filter Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

theorem repeated [h : CountablePiWeight X] [Nonempty X] :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) ∧
      ∀ W : Set X, IsOpen W → W.Nonempty → {n | U n ⊆ W}.Infinite := by
  obtain ⟨B, ⟨hb, hp⟩, hc⟩ := h.out
  obtain ⟨B₀, hB, _⟩ := hp univ isOpen_univ univ_nonempty
  have : Nonempty B := ⟨⟨B₀, hB⟩⟩
  have := hc.to_subtype
  obtain ⟨e, he⟩ : ∃ e : ℕ → B × ℕ, Function.Surjective e :=
    countable_iff_exists_surjective.mp inferInstance
  refine ⟨fun n ↦ (e n).1.val, fun n ↦ hb _ (e n).1.property, ?_⟩
  intro W hw hw' hf
  obtain ⟨V, hv, hs⟩ := hp _ hw hw'
  apply (infinite_univ : (univ : Set ℕ).Infinite)
  refine (hf.image (fun n ↦ (e n).2)).subset fun k _ ↦ ?_
  obtain ⟨n, hn⟩ := he (⟨V, hv⟩, k)
  exact ⟨n, by change (e n).1.val ⊆ W; rwa [hn], congrArg Prod.snd hn⟩

variable {I : Type u} [Nonempty I]

theorem witnesses {U : ℕ → Set X}
    (hu : ∀ W : Set X, IsOpen W → W.Nonempty → {n | U n ⊆ W}.Infinite)
    (V : I → Set X) (hn : ∀ F : Finset I, ¬(univ : Set X) ⊆ ⋃ i ∈ F, closure (V i)) :
    HasSFIP (range (fun i ↦ {n | Disjoint (U n) (V i)})) := by
  classical
  intro G hg
  choose! e he using fun T (ht : T ∈ G) ↦ hg ht
  let F := G.image e
  let W := (⋃ i ∈ F, closure (V i))ᶜ
  have ho : IsOpen W := (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure).isOpen_compl
  obtain ⟨x, _, hx⟩ := Set.not_subset.mp (hn F)
  refine (hu W ho ⟨x, hx⟩).mono fun n hn ↦ mem_iInter₂.mpr fun T ht ↦ ?_
  rw [← he T ht]
  exact disjoint_left.mpr fun y hy hy' ↦ hn hy (mem_iUnion₂.mpr
    ⟨e T, Finset.mem_image_of_mem _ ht, subset_closure hy'⟩)

end TopologyByExample.SmallPseudocompact
