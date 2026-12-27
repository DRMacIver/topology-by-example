/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsBases
public import TopologyByExample.Theorems.DecreasingSetGames

/-!
# Compact subspaces and neighbourhood games on the delayed rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

variable (C : Construction)

/-- Every countably compact subspace of any countable power has a countable base. -/
theorem compact_second {J : Type} [Countable J] {A : Set (J → C.Space)}
    (ha : IsCountablyCompact A) : SecondCountableTopology A := by
  have := C.power J
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  obtain ⟨D, hd, hi⟩ := Matching.separates C.matched.hasMatching
  have := hd.to_subtype
  let f : A → J → D → Bool := fun x j i ↦ (x.val j).val i
  have hc : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (continuous_apply i.val).comp (continuous_subtypeVal.comp
      ((continuous_apply j).comp continuous_subtypeVal))
  have he : Function.Injective f :=
    fun _ _ h ↦ Subtype.ext (funext fun j ↦ hi (congrFun h j))
  exact (hc.isClosedEmbedding he).isEmbedding.secondCountableTopology

/-- The countable power of this power is hereditarily Lindelöf. -/
theorem iterated (J : Type) [Countable J] : HereditarilyLindelofSpace (ℕ → J → C.Space) := by
  have := C.power (ℕ × J)
  let e : (ℕ × J → C.Space) ≃ₜ (ℕ → J → C.Space) := Homeomorph.piCurry
  exact e.symm.isInducing.hereditarilyLindelofSpace

/-- Each countable power of a subspace is itself hereditarily Lindelöf. -/
theorem subpowers {J : Type} [Countable J] (A : Set (J → C.Space))
    (K : Type) [Countable K] : HereditarilyLindelofSpace (K → A) := by
  have := C.power (K × J)
  let e : (K × J → C.Space) ≃ₜ (K → J → C.Space) := Homeomorph.piCurry
  have he : IsEmbedding (fun p : K → A ↦ fun i ↦ (p i).val) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  exact (e.symm.isEmbedding.comp he).isInducing.hereditarilyLindelofSpace

/-- In each nonempty power, SET wins both decreasing-set games by
offering the uncovered part at every move. -/
theorem games (J : Type) [Nonempty J] :
    ∃ V : (J → C.Space) → Set (J → C.Space), (∀ x, x ∈ V x ∧ IsOpen (V x)) ∧
      (∀ F : Set (J → C.Space), F.Finite → ∃ y, ∀ x ∈ F, y ∉ V x) ∧
      ∀ p : ℕ → J → C.Space, (∀ n, ∀ i < n, p n ∉ V (p i)) → ∃ y, ∀ i, y ∉ V (p i) :=
  DecreasingSetGames.uncovered (C.not_d J)

end Construction

end TopologyByExample.DelayedRows
