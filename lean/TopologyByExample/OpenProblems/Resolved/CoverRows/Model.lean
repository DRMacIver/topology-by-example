/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Amalgam
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Generic
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Model.Countable

/-!
# The model of the selection property

Countable closure preserves CH, and the chain condition preserves the second
uncountable cardinal. The promise added for a sequence of covers guarantees
that the chosen tests cover every row in the generic matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A binary matrix indexed by L, in which only a row's own column is all zeros,
admitting single selections from sequences of basic covers. -/
def InModel (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u}) : Prop :=
  ∃ m ∈ V, (∀ x ∈ L, ∀ j ∈ L, ((∃ n ∈ omega, pair j n ∈ line m x) ↔ x ≠ j)) ∧
    ∀ W ∈ V, (∀ n ∈ omega, ∀ x ∈ L, ∃ u ∈ tests V L, pair n u ∈ W ∧ Hits (line m x) u) →
      ∃ g ∈ V, IsFunc omega (tests V L) g ∧ (∀ n ∈ omega, pair n (apply g n) ∈ W) ∧
        ∀ x ∈ L, ∃ n ∈ omega, Hits (line m x) (apply g n)

theorem generic (X : CTM.{u}) {G : Set ZFSet.{u}} (hg : IsGeneric (poset X.carrier) G) :
    InModel (X.extend _ hg).carrier (K X.carrier) := by
  let V := (X.extend _ hg).carrier
  have : TransitiveModel V := (X.extend _ hg).model
  have hs : X.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hm : genericSet (poset X.carrier) G ∈ V := genericSet_mem_genericExtension _ hg.toIsFilter
  have he : tests V (K X.carrier) = tests X.carrier (K X.carrier) := by
    unfold tests
    rw [finSubsetsIn_eq_of_subset hs (bits_mem (km X.carrier))]
  refine ⟨_, matrix_mem hs hm, fun _ hx _ hj ↦ matrix_diag hg hx hj, ?_⟩
  rw [he]
  rintro W ⟨τ, ht, hname, rfl⟩ hcov
  obtain ⟨p, hp, g, hm, hgf, hc, hh⟩ :=
    capture hg ht (fun _ h ↦ reaches hg ht hname hcov h)
  refine ⟨g, hs hm, hgf, fun n hn ↦ ?_, fun x hx ↦ ?_⟩
  · exact (chosen_iff hg ht hname hn (apply_mem_codomain hgf hn)).mpr ⟨p, hp, hh _ hn⟩
  obtain ⟨u, hu, hv⟩ := hits_promise hg hp hc hx
  rw [mem_ran_iff (isFunction_of_isFunc hgf), dom_eq_of_isFunc hgf] at hu
  obtain ⟨n, hn, rfl⟩ := hu
  exact ⟨n, hn, hv⟩

theorem exists_model : ∃ X : CTM.{u}, CHIn X.carrier ∧ InModel X.carrier (aleph2In X.carrier) := by
  obtain ⟨X, _, hgch, _⟩ := exists_ctm_constructible.{u}
  let P := poset X.carrier
  obtain ⟨G, hg, _⟩ := exists_generic X P P.one_mem_P
  have hc : IsCountablyClosedIn X.carrier P := (isCountablyClosedIn_iff_isSigmaClosed P).mpr closed
  have hcc : HasAleph2CC X.carrier P := (hasKappaCC_aleph2In_iff P).mp (chain_condition hgch)
  refine ⟨X.extend P hg, countablyClosed_preserves_chIn X P hc hg (gchIn_implies_chIn hgch), ?_⟩
  rw [← alephNatIn_two, aleph2CC_and_countablyClosed_preserves_alephNat X P hc hcc hg]
  exact generic X hg

end TopologyByExample.Forcing.CoverRows
