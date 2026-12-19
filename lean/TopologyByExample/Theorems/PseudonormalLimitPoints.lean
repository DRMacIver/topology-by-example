/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointBumps
import all TopologyByExample.Theorems.ClosedPointBumps
import TopologyByExample.Theorems.TinyBundle010
import Mathlib.Tactic.TypeStar

/-!
# Limit point compactness and extremal disconnectedness

Clopen closures of a locally finite family of open sets supply continuous
functions. In the pseudonormal case a countably infinite closed discrete
set would then contradict pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In an extremally disconnected pseudocompact space a locally finite
family of open sets has only finitely many nonempty members. -/
theorem finite_nonempty_locallyFinite_open_of_extremallyDisconnected
    [ExtremallyDisconnected X] [PseudocompactSpace X] {ι : Type*} {U : ι → Set X}
    (hU : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) : {i | (U i).Nonempty}.Finite := by
  classical
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  have hne (n : ℕ) : (U (e n)).Nonempty := (e n).property
  choose x hx using hne
  let K (n : ℕ) := closure (U (e n))
  have hk (n) : IsClopen (K n) :=
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (ho _)⟩
  let f (n : ℕ) := (K n).indicator fun _ ↦ (n : ℝ)
  have hf (n) : Continuous (f n) := (hk n).continuous_indicator continuous_const
  have hl : LocallyFinite fun n ↦ Function.support (f n) := by
    apply (hU.closure.comp_injective (Subtype.val_injective.comp e.injective)).subset
    intro n y hy
    exact Classical.byContradiction fun h ↦ hy (indicator_of_notMem h _)
  let F : C(X, ℝ) := ⟨fun y ↦ ∑ᶠ n, f n y, continuous_finsum hf hl⟩
  obtain ⟨M, hm⟩ := PseudocompactSpace.bddAbove_range F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hpos (i) : 0 ≤ f i (x n) := by
    by_cases h : x n ∈ K i <;> simp [f, h]
  have he : f n (x n) = n := indicator_of_mem (subset_closure (hx n)) _
  have hle : f n (x n) ≤ F (x n) := single_le_finsum n (hl.point_finite (x n)) hpos
  exact hn.not_ge (he ▸ hle.trans (hm (mem_range_self (x n))))

namespace PseudonormalSpace

variable [PseudonormalSpace X]

/-- Expand a countable set with no limit point to a locally finite family
of nonempty open sets. -/
theorem limitPointCompact_of_finite_locallyFinite
    (h : ∀ U : ℕ → Set X, LocallyFinite U → (∀ n, IsOpen (U n)) →
      {n | (U n).Nonempty}.Finite) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  classical
  intro s hs
  by_contra hno
  let e := hs.natEmbedding s
  let x (n) := (e n).val
  have he : Function.Injective x := Subtype.val_injective.comp e.injective
  have hc (t : Set X) (ht : t ⊆ range x) : IsClosed t := by
    have hts : t ⊆ s := ht.trans (range_subset_iff.mpr fun n ↦ (e n).property)
    exact isClosed_iff_accPt.mpr fun y hy ↦ (hno ⟨y, hy.mono (principal_mono.mpr hts)⟩).elim
  obtain ⟨U, ho, hx, hl⟩ := expand he hc
  exact infinite_univ ((h U hl ho).subset fun n _ ↦ ⟨x n, hx n⟩)

variable [PseudocompactSpace X]

/-- Pseudonormal extremally disconnected pseudocompact spaces are limit point compact. -/
theorem limitPointCompact_of_extremallyDisconnected [ExtremallyDisconnected X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  limitPointCompact_of_finite_locallyFinite fun _ ↦
    finite_nonempty_locallyFinite_open_of_extremallyDisconnected

/-- Pseudonormal completely regular pseudocompact spaces are limit point compact. -/
theorem limitPointCompact_of_completelyRegular [CompletelyRegularSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  limitPointCompact_of_finite_locallyFinite fun _ ↦ finite_nonempty_locallyFinite_open

end PseudonormalSpace

end TopologyByExample
