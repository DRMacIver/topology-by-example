/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.GridProperties

/-!
# The countable-deletion refinement of a topology

Refine a topology by allowing the deletion of countable sets from open sets: the open sets of the
refinement are the sets that contain, around each of their points, an open set minus a countable
set. Countable sets become closed, so in the refinement every compact set is finite. If every
nonempty open set of the original space is uncountable, the refinement of a connected space is
connected: a clopen partition of the refinement spreads to two disjoint open sets of the original
space covering it. Being finer, the refinement keeps total disconnectedness of subspaces and
continuous real functions.

The declarations are in the namespace `TopologyByExample.CountableDeletion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A type synonym carrying the countable-deletion refinement of the topology of `X`. -/
def CountableDeletion (X : Type) : Type := X

namespace CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- The identity map from the original space. -/
def mk (x : X) : CountableDeletion X := x

/-- The identity map to the original space. -/
def out (y : CountableDeletion X) : X := y

/-- Open sets of the refinement: around each point, an open set minus a countable set. -/
def IsOpenSet (U : Set (CountableDeletion X)) : Prop :=
  ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ out x ∈ V ∧ ∃ C : Set X, C.Countable ∧ ∀ y, out y ∈ V →
    out y ∉ C → y ∈ U

/-- The countable-deletion refinement. -/
instance : TopologicalSpace (CountableDeletion X) where
  IsOpen := IsOpenSet
  isOpen_univ := fun x _ ↦ ⟨univ, isOpen_univ, mem_univ _, ∅, countable_empty,
    fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht := by
    rintro x ⟨hxs, hxt⟩
    obtain ⟨V, hV, hxV, C, hC, hVs⟩ := hs x hxs
    obtain ⟨W, hW, hxW, D, hD, hWt⟩ := ht x hxt
    exact ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, C ∪ D, hC.union hD, fun y hy hyC ↦
      ⟨hVs y hy.1 fun h ↦ hyC (Or.inl h), hWt y hy.2 fun h ↦ hyC (Or.inr h)⟩⟩
  isOpen_sUnion S hS := by
    rintro x ⟨s, hsS, hxs⟩
    obtain ⟨V, hV, hxV, C, hC, hVs⟩ := hS s hsS x hxs
    exact ⟨V, hV, hxV, C, hC, fun y hy hyC ↦ ⟨s, hsS, hVs y hy hyC⟩⟩

/-- The refinement is finer than the original topology. -/
theorem continuousOut : Continuous (out : CountableDeletion X → X) :=
  continuous_def.2 fun U hU _ hx ↦ ⟨U, hU, hx, ∅, countable_empty, fun _ hy _ ↦ hy⟩

/-- Countable sets are closed in the refinement. -/
theorem isClosedOfCountable {C : Set (CountableDeletion X)} (hC : C.Countable) : IsClosed C := by
  refine ⟨fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, out '' C, hC.image _, fun y _ hy ↦ ?_⟩⟩
  exact fun hyC ↦ hy ⟨y, hyC, rfl⟩

/-- The refinement is `T₁`. -/
instance : T1Space (CountableDeletion X) :=
  ⟨fun _ ↦ isClosedOfCountable (countable_singleton _)⟩

/-- Openness in the refinement. -/
theorem isOpenIff {U : Set (CountableDeletion X)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- Every compact set of the refinement is finite. -/
theorem anticompactSpace : AnticompactSpace (CountableDeletion X) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  set S : Set (CountableDeletion X) :=
    range fun n : ℕ ↦ (Set.Infinite.natEmbedding K hinf n : CountableDeletion X)
  have hSK : S ⊆ K := by rintro _ ⟨n, rfl⟩; exact Subtype.prop _
  have hSc : S.Countable := countable_range _
  have hSinf : S.Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp (Set.Infinite.natEmbedding K hinf).injective)
  have hScpt : IsCompact S := hK.of_isClosed_subset (isClosedOfCountable hSc) hSK
  obtain ⟨t, ht⟩ := hScpt.elim_finite_subcover (fun s : S ↦ (S \ {(s : CountableDeletion X)})ᶜ)
    (fun s ↦ (isClosedOfCountable (hSc.mono sdiff_subset)).isOpen_compl)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩)
  refine hSinf ((t.finite_toSet.image Subtype.val).subset fun x hx ↦ ?_)
  obtain ⟨s, hst, hxs⟩ := mem_iUnion₂.1 (ht hx)
  have : x = s := by
    by_contra hne
    exact hxs ⟨hx, hne⟩
  exact ⟨s, hst, this.symm⟩

/-- If every nonempty open set of a connected space is uncountable, its countable-deletion
refinement is connected. -/
theorem preconnectedSpace [PreconnectedSpace X]
    (hunc : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) :
    PreconnectedSpace (CountableDeletion X) := by
  refine preconnectedSpace_iff_clopen.2 fun A hA ↦ ?_
  let spread (B : Set (CountableDeletion X)) : Set X :=
    ⋃₀ {V | IsOpen V ∧ ∃ C : Set X, C.Countable ∧ ∀ y, out y ∈ V → out y ∉ C → y ∈ B}
  have hspOpen : ∀ B, IsOpen (spread B) := fun B ↦ isOpen_sUnion fun V hV ↦ hV.1
  have hspSub : ∀ B : Set (CountableDeletion X), IsOpen B → ∀ x ∈ B, out x ∈ spread B := by
    intro B hB x hx
    obtain ⟨V, hV, hxV, C, hC, hVB⟩ := isOpenIff.1 hB x hx
    exact ⟨V, ⟨hV, C, hC, hVB⟩, hxV⟩
  have hdisj : Disjoint (spread A) (spread Aᶜ) := by
    rw [Set.disjoint_left]
    rintro z ⟨V, ⟨hV, C, hC, hVA⟩, hzV⟩ ⟨W, ⟨hW, D, hD, hWB⟩, hzW⟩
    have hnc := hunc (V ∩ W) (hV.inter hW) ⟨z, hzV, hzW⟩
    obtain ⟨y, hyVW, hyCD⟩ : ∃ y ∈ V ∩ W, y ∉ C ∪ D := by
      by_contra h
      push Not at h
      exact hnc ((hC.union hD).mono h)
    exact hWB (mk y) hyVW.2 (fun h ↦ hyCD (Or.inr h))
      (hVA (mk y) hyVW.1 fun h ↦ hyCD (Or.inl h))
  have hcompl : (spread A)ᶜ = spread Aᶜ := by
    ext z
    refine ⟨fun hz ↦ ?_, fun hz hzA ↦ Set.disjoint_left.1 hdisj hzA hz⟩
    by_cases hzA : mk z ∈ A
    · exact absurd (hspSub A hA.isOpen _ hzA) hz
    · exact hspSub Aᶜ hA.compl.isOpen _ hzA
  have hclopen : IsClopen (spread A) :=
    ⟨by rw [← isOpen_compl_iff, hcompl]; exact hspOpen _, hspOpen A⟩
  rcases isClopen_iff.1 hclopen with h | h
  · refine Or.inl (eq_empty_of_forall_notMem fun x hx ↦ ?_)
    have := hspSub A hA.isOpen x hx
    rw [h] at this
    exact this
  · refine Or.inr (eq_univ_of_forall fun x ↦ ?_)
    by_contra hx
    have := hspSub Aᶜ hA.compl.isOpen x hx
    rw [← hcompl, h] at this
    exact this (mem_univ _)

/-- Totally disconnected subsets of the original space stay totally disconnected. -/
theorem isTotallyDisconnectedOfOut {S : Set (CountableDeletion X)}
    (h : IsTotallyDisconnected (out '' S)) : IsTotallyDisconnected S := by
  intro t hts htc a ha b hb
  exact h (out '' t) (image_mono hts) (htc.image _ continuousOut.continuousOn)
    ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩

end CountableDeletion

end TopologyByExample
