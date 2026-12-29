/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Many
public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Sentence
import TopologyByExample.Forcing.AddOmegaOne.Bounds
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Preservation.Cardinals
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# A model with simultaneous tests for directed relations

Start with GCH and force with countable assignments of bits on
ω₃ × ω₂ × ω₂. The number of antichains is at most ℵ₃ and a name for
a subset of ω₂ is represented by ω₂ many antichains. Thus the labels
still suffice to index all colourings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The number of conditions is bounded by the number of labels. -/
theorem poset_bound (hc : GCHIn V) {hk : keys (aleph3In V) (aleph2In V) ∈ V} :
    HasInjectionIn V (poset hk).P (aleph3In V) := by
  have hs : aleph2In V ∈ V := aleph2In_mem
  have hl : aleph3In V ∈ V := aleph3In_mem
  have h2 : zfNat.{u} 2 ∈ V := zfNat_mem 2
  have hr := isRegularCardinalIn_alephNatIn (M := V) 2
  have hw : ZFSet.omega ⊆ aleph3In V := omega_subset_alephNatIn 3
  have hi := hasInjectionIn_of_subset hs
    ((isOrdinal_alephNatIn 3).isTransitive _ (alephNatIn_mem_succ 2))
  have hls := hasInjectionIn_prod_of_bounds hl hr.1.1 hw hl hs (hasInjectionIn_refl hl) hi
  have hij := hasInjectionIn_prod_of_bounds hl hr.1.1 hw (prod_mem hl hs) hs hls hi
  have hi2 := hasInjectionIn_of_subset h2
    ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans hw)
  have ha := prod_mem hk h2
  have hbound := hasInjectionIn_prod_of_bounds hl hr.1.1 hw hk h2 hij hi2
  refine hasInjectionIn_trans (poset hk).P_mem (cntSubsetsIn_mem ha) hl
    (hasInjectionIn_of_subset (poset hk).P_mem fun p hp ↦ ?_)
    (hasInjectionIn_cntSubsetsIn_of_gch_regular hc hl hr.1 hr.2 ha hbound)
  obtain ⟨hp, hs, -, hd⟩ := (mem_poset hk).mp hp
  exact (mem_cntSubsetsIn ha).mpr ⟨hp, hs, countable_graph hp hs hd⟩

/-- The matrix in the extension by countable conditions. -/
theorem matrix (M : CTM.{u}) (hc : GCHIn M.carrier)
    {hk : keys (aleph3In M.carrier) (aleph2In M.carrier) ∈ M.carrier}
    {G : Set ZFSet.{u}} (hg : IsGeneric (poset hk) G) :
    MatrixIn (M.extend _ hg).carrier := by
  let P := poset hk
  have hs : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hl : aleph3In M.carrier ∈ M.carrier := aleph3In_mem
  have hch := gchIn_implies_chIn hc
  have hcc := cc hk hch
  have ho : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have he : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M P (closed hk) hcc hg 2
  unfold MatrixIn
  rw [he]
  refine ⟨_, ho hl, ?_, _, sUnion_mem (M := (M.extend _ hg).carrier)
    (genericSet_mem_genericExtension P hg.toIsFilter), generic_function hg,
    generic_many M hl hs hk hch hg⟩
  have hr := isRegularCardinalIn_alephNatIn (M := M.carrier) 2
  have ha := hasInjectionIn_antichains_of_aleph2CC hc hl hr.1 hr.2
    (alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide)) P hcc (poset_bound hc)
  have hnames := funsIn_mem hs (antichainsIn_mem P)
  have hbound := hasInjectionIn_funsIn_of_gch_regular hc hl hr.1 hr.2
    (alephNatIn_mem_succ 2) (antichainsIn_mem P) ha
  exact hasInjectionIn_trans (powersetIn_mem (ho hs)) (ho hnames) (ho hl)
    (ccc_powersetIn_injects_funsIn_antichains M P hg hs) (hbound.in_larger_model ho)

/-- Consistency certificate for the matrix hypothesis. -/
def consistent : ConsistentWithZFC (MatrixIn (Set.univ : Set ZFSet.{0})) := by
  apply Classical.choice
  obtain ⟨M, -, hc, -⟩ := exists_ctm_constructible.{0}
  have hs : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hk : keys (aleph3In M.carrier) (aleph2In M.carrier) ∈ M.carrier :=
    prod_mem (prod_mem aleph3In_mem hs) hs
  obtain ⟨G, hg, -⟩ := exists_generic M (poset hk) (poset hk).one_mem_P
  exact (CTM.Witnesses.of_sentence (M := M.extend _ hg)
    matrix_sentence Iff.rfl (matrix M hc hg)).consistent

end TopologyByExample.Forcing.DowkerFilter.Internal
