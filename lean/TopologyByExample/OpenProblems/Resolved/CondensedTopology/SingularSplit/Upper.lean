/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Memory
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Vertical
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Recovering a block from a coded product

A single cylinder with no promises has a fixed code, independent of
the model at a cut. Thus its occurrence in a generic open list can be
tested using just the coordinate filter and the ground coding of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper

open Forcing Forcing.TransitiveModel TraceFamily

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}

/-- Require precisely the inclusion of z at label i. -/
def entry (i z : ZFSet.{u}) : ZFSet.{u} := {ZFSet.pair i (ZFSet.pair {z} ∅)}

/-- A label marked as an atom. -/
def tag (d i : ZFSet.{u}) : ZFSet.{u} := insert (ZFSet.pair d (ZFSet.pair ∅ i)) d

/-- Ground code for a single requirement. -/
def code (d i z : ZFSet.{u}) : ZFSet.{u} := entry (tag d i) z

/-- A stage presenting all the factors, including those on the auxiliary labels. -/
def Round (J : Vertical M) (D : Memory M.carrier) (β : ZFSet.{u}) (hβ : β ∈ J.frame.L) : Prop :=
  J.frame.Good β (J.frame.le J.book β) (apply J.book β) ∧
  ∀ G, ∀ hg : IsGeneric (J.cut hβ) G,
    let N := (M.extend _ hg).carrier
    ∃ C ∈ N, ∃ T, ∃ hT : T ∈ N, ∃ hf : ZFSet.IsFunc D.L (ran T) T,
      (∀ x ∈ cantorRealsIn N, apply C x = ∅ ∨ ∃ k ∈ D.I, apply C x = D.active k) ∧
      (∀ a ∈ D.L, apply T a = family N (cantorRealsIn N) (allowed N (cantorRealsIn N) C a)) ∧
      ∃ P : Book.Presentation N J.frame.W
          (J.frame.eval (apply J.book β) (genericSet (J.cut hβ) G)),
        P.Q = (Factor.array (V := N) (subset_genericExtension _ hg.one_mem D.memL) hT hf).product ∧
          ∀ i ∈ D.L, ∀ z ∈ ZFSet.prod ZFSet.omega rndBinSeqs,
            code (aleph1In M.carrier) i z ∈ J.frame.W ∧
            apply P.π (code (aleph1In M.carrier) i z) = entry i z

/-- A row misses at least one distinguished label. -/
theorem escape (D : Memory V) {k : ZFSet.{u}} (hk : k ∈ D.I) :
    ∃ b ∈ alephOmegaIn V, b ∉ D.active k := by
  obtain ⟨a, ha, hi⟩ := D.small k hk
  by_contra! hn
  have hs : alephOmegaIn V ⊆ sectionIn D.A (alephOmegaIn V) k :=
    fun b hb ↦ mem_sectionIn.2 ⟨hb, (D.mem_active.1 (hn b hb)).2⟩
  exact isCardinalIn_alephOmegaIn.2 a ha (hasInjectionIn_trans alephOmegaIn_mem
    (sectionIn_mem D.memA alephOmegaIn_mem (trans D.memI hk)) (trans alephOmegaIn_mem ha)
    (hasInjectionIn_of_subset alephOmegaIn_mem hs) hi)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper
