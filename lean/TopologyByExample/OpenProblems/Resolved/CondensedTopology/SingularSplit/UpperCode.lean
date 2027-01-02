/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Upper
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Atoms
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxPair
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.FiniteMaps

/-!
# Syntax and semantics of one inclusion with no promises

The code for a single inclusion uses just a label atom and natural
numbers. Its intended value is a legal condition for every table of
promises at that label.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper

open Forcing Forcing.TransitiveModel Forcing.OpenSplit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A L i z s T Y : ZFSet.{u}}

/-- A finite binary sequence is a code over any alphabet. -/
theorem sequence_mem (ha : A ∈ V) (hs : s ∈ rndBinSeqs) : s ∈ Syntax.W V A := by
  have hsm := trans (M := V) rndBinSeqs_mem hs
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.1 hs
  have hle : s ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro p hp
    obtain ⟨a, h, b, h', rfl⟩ := ZFSet.mem_prod.1 (hf.1 hp)
    exact ZFSet.pair_mem_prod.2 ⟨isOrdinal_omega.mem_trans h hn,
      isOrdinal_omega.mem_trans h' (zfNat_mem_omega 2)⟩
  refine Syntax.of_countable ha hsm (isCountableIn_of_subset hsm (prod_mem omega_mem omega_mem)
    hle (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)) ?_
  intro p hp
  obtain ⟨a, h, b, h', rfl⟩ := ZFSet.mem_prod.1 (hle hp)
  exact Syntax.pair ha (Syntax.ordinal_mem ha (omega_subset_aleph1In h))
    (Syntax.ordinal_mem ha (omega_subset_aleph1In h'))

/-- The singleton code is available in the frame even before the iteration. -/
theorem code_mem (ha : A ∈ V) (hl : ∀ a ∈ L, Atoms.label (aleph1In V) a ∈ A)
    (hi : i ∈ L) (hz : z ∈ ZFSet.prod ZFSet.omega rndBinSeqs) :
    code (aleph1In V) i z ∈ Syntax.W V A := by
  obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.1 hz
  have h0 := Syntax.ordinal_mem ha (omega_subset_aleph1In ZFSet.omega_zero)
  have hm := Syntax.pair ha (Syntax.ordinal_mem ha (omega_subset_aleph1In hn)) (sequence_mem ha hs)
  exact Syntax.single ha (Syntax.pair ha (Syntax.atom_mem ha (hl i hi))
    (Syntax.pair ha (Syntax.single ha hm) h0))

/-- The intended value is a condition of the unrestricted product. -/
theorem entry_mem (hl : L ∈ V) (ht : T ∈ V) (hf : ZFSet.IsFunc L Y T)
    (hi : i ∈ L) (hz : z ∈ ZFSet.prod ZFSet.omega rndBinSeqs) :
    entry i z ∈ (Factor.array hl ht hf).product.P := by
  let F := Factor.array hl ht hf
  have hc : ZFSet.pair {z} ∅ ∈ (F.part i).P := by
    refine Factor.mem_conditions.2 ⟨singleton_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
      hz, empty_mem_finSubsetsIn (prod_mem omega_mem (Factor.entry_mem ht i)), ?_⟩
    rintro _ _ _ _ ⟨_, _, h, _⟩
    exact (ZFSet.notMem_empty _ h).elim
  have hfun : IsFunction (entry i z) := by
    refine ⟨fun _ h ↦ ⟨_, _, ZFSet.mem_singleton.1 h⟩, ?_⟩
    exact fun _ _ _ h h' ↦ (ZFSet.pair_inj.1 ((ZFSet.mem_singleton.1 h).trans
      (ZFSet.mem_singleton.1 h').symm)).2
  refine F.mem_iff.2 ⟨(mem_finPartialFunsIn_iff F.memI F.memB).2
    ⟨singleton_mem_finSubsetsIn (prod_mem F.memI F.memB)
      (ZFSet.pair_mem_prod.2 ⟨hi, F.bounded i hi hc⟩), hfun⟩, ?_⟩
  intro j hj
  obtain ⟨u, hu⟩ := mem_dom.1 hj
  obtain ⟨hj, hu'⟩ := ZFSet.pair_inj.1 (ZFSet.mem_singleton.1 hu)
  subst j u
  rw [apply_eq_of_mem hfun hu]
  exact ⟨hi, hc⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper
