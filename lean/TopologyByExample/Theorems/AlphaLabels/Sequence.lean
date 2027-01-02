/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Height
public import TopologyByExample.Theorems.AlphaTiming.Fubini
public import TopologyByExample.Theorems.AlphaLabels.Motion
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A compact space separating sequences from arbitrary compact fibres

Take countably many convergent sequences in disjoint compact open
subspaces and add the point at infinity. A converging set can meet
at most one of the open subspaces infinitely. In particular its trace
on the isolated labels belongs to the Fubini square of the finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Labels

open CompactSum Timing

/-- Countably many compact convergent sequences and one more limit. -/
abbrev Base := SumSpace (fun _ : ℕ ↦ OnePoint ℕ)

namespace Base

/-- The copies of the converging sequence. -/
abbrev row (i : ℕ) : OnePoint ℕ → Base := incl (K := fun _ ↦ OnePoint ℕ) i

/-- The isolated labels. -/
def entry (i j : ℕ) := row i j

/-- Enumerate all isolated labels except those in the first row. -/
def remaining (n : ℕ) := entry (n.unpair.1 + 1) n.unpair.2

theorem countable : Countable Base := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  exact inferInstanceAs (Countable (Option (Σ _ : ℕ, OnePoint ℕ)))

theorem height : cbDerivedSetIter 3 (univ : Set Base) = ∅ := by
  refine CompactSum.height fun _ ↦ CompactSum.successor ?_
  exact eq_empty_iff_forall_notMem.mpr fun x ↦
    not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mpr (isOpen_discrete _)

theorem embeds (i : ℕ) : IsOpenEmbedding (row i) := CompactSum.embedding i

theorem compact_row (i : ℕ) : IsCompact (range (row i)) :=
  isCompact_range (embeds i).continuous

theorem entry_injective (i : ℕ) : Injective (entry i) :=
  (embeds i).injective.comp coe_injective

theorem tends (i : ℕ) : Tendsto (entry i) atTop (𝓝 (row i ∞)) := by
  have ht : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  exact ((embeds i).continuous.tendsto _).comp ht

theorem row_eq {a : Base} {i j : ℕ} (ha : a ∈ range (row i)) (hb : a ∈ range (row j)) :
    i = j := by
  obtain ⟨b, rfl⟩ := ha
  obtain ⟨c, he⟩ := hb
  exact congrArg Sigma.fst (coe_injective he.symm)

theorem small {a : Base} {F : Set Base} (h : Converges a F) :
    remaining ⁻¹' F ∈ fubini fin := by
  rw [mem_fubini]
  have hl (i) (hi : {j | Nat.pair i j ∈ remaining ⁻¹' F}.Infinite) :
      a ∈ range (row (i + 1)) := by
    by_contra hn
    have hf := h _ ((compact_row (i + 1)).isClosed.isOpen_compl.mem_nhds hn)
    apply hi
    apply (hf.preimage (entry_injective (i + 1)).injOn).subset
    intro j hj
    have hj' : entry (i + 1) j ∈ F := by
      simpa only [mem_ofPred_eq, mem_preimage, remaining, Nat.unpair_pair] using hj
    exact ⟨hj', fun he ↦ he (mem_range_self _)⟩
  exact Set.Subsingleton.finite fun i hi j hj ↦ Nat.succ.inj (row_eq (hl i hi) (hl j hj))

end Base

end TopologyByExample.Alpha.Labels
