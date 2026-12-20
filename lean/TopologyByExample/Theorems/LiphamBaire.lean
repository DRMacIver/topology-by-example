/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import Mathlib.Tactic.TypeStar

/-!
# Baire locally connected biconnected spaces

For a nondegenerate T₁ locally connected biconnected space, the dense sets form a
free ultrafilter. In a Baire space these are exactly the residual sets, so the
ultrafilter is countably complete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X]
  [LocallyConnectedSpace X]

/-- Below the first measurable cardinal, a nondegenerate T₁ locally connected
biconnected space cannot be Baire. -/
theorem not_baireSpace_of_belowMeasurable_locallyConnected_biconnected [BelowMeasurable X] :
    ¬BaireSpace X := by
  intro h
  have : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  have big {S : Set X} (hd : Dense S) (hs : S.Subsingleton) : False := by
    have he : S = univ := hs.isClosed.closure_eq.symm.trans hd.closure_eq
    exact not_subsingleton X (subsingleton_univ_iff.mp (he ▸ hs))
  have residual_of_not_dense {S : Set X} (hn : ¬Dense S) : Sᶜ ∈ residual X := by
    have hne : (closure S)ᶜ.Nonempty := nonempty_compl.mpr
      (mt dense_iff_closure_eq.mpr hn)
    have ho := (isClosed_closure (s := S)).isOpen_compl
    exact mem_of_superset (residual_of_dense_open ho (ho.dense hne))
      (compl_subset_compl.mpr subset_closure)
  have hdec (S : Set X) : Sᶜ ∉ residual X ↔ S ∈ residual X := by
    constructor
    · intro hn
      by_contra hn'
      have hd : Dense S := by_contra fun hnd ↦ hn (residual_of_not_dense hnd)
      have hd' : Dense Sᶜ := by_contra fun hnd ↦ hn' (by
        simpa only [compl_compl] using residual_of_not_dense hnd)
      exact (BiconnectedSpace.partition_subsingleton S Sᶜ
        (isPreconnected_of_dense_of_preirreducible hd)
        (isPreconnected_of_dense_of_preirreducible hd') disjoint_compl_right
        (union_compl_self S)).elim (big hd) (big hd')
    · intro hs hsc
      exact (dense_of_mem_residual (inter_mem hs hsc)).nonempty.ne_empty (inter_compl_self S)
  let u := Ultrafilter.ofComplNotMemIff (residual X) hdec
  obtain ⟨x, hx⟩ := BelowMeasurable.out u (inferInstanceAs (CountableInterFilter (residual X)))
  exact big (dense_of_mem_residual (s := {x}) hx) subsingleton_singleton

end TopologyByExample
