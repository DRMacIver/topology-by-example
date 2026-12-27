/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaFamily
public import TopologyByExample.Spaces.RankedSigmaDiagonal
public import TopologyByExample.Spaces.RankedPChoquet

/-!
# Countable unions of supports and the Boolean group operations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type} [Nonempty A] {q : Rule}

theorem pieces (A : Type) [Nonempty A] :
    (∀ S, S ∈ supports A ↔
      #S ≤ 𝔠 ∧ S ⊆ coords A ∧ ∃ P, Covers P S ∧ ∀ p ∈ P, Good p) ∧
    parts (coords A) ⊆ supports A ∧
    (∀ S ∈ supports A, ∀ T ⊆ S, T ∈ supports A) ∧
      ∀ (I : Type) [Countable I] (f : I → Set (Label A)),
        (∀ i, f i ∈ supports A) → (⋃ i, f i) ∈ supports A :=
  ⟨fun _ ↦ mem_iff, all_countable, fun _ h _ ↦ restrict_mem h, fun _ _ _ ↦ union_mem⟩

omit [Nonempty A] in
theorem group_small (h : q = .basic .countable) :
    AdmitsTopologicalGroupStructure (Model A q) := by
  subst q
  exact group_countable A

omit [Nonempty A] in
theorem group_large (h : q = .basic .full) :
    AdmitsTopologicalGroupStructure (Model A q) := by
  subst q
  exact group_full A

theorem group_pieces (h : q = .pieces) :
    AdmitsTopologicalGroupStructure (Model A q) := by
  subst q
  exact admits_group A

theorem choquet_all (A : Type) [Nonempty A] (q : Rule) : StronglyChoquetSpace (Model A q) :=
  choquet_of_countable (contains_countable q) (fun _ h ↦ (bound h).2)

end TopologyByExample.RankedSigma
