/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.FillingModel
public import TopologyByExample.Forcing.DowCompacta.Result
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Preservation.Continuum
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# A compact neighbourhood system with Martin's axiom

Over a model of GCH leave the reserved stages unrestricted. Martin's
axiom at the first uncountable cardinal holds in the resulting
extension, and the continuum is the second uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Over a model of GCH, add a compact neighbourhood system together with Martin's axiom. -/
theorem martin_extension (M : CTM.{u}) (h : GCHIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      ∀ G, ∀ hg : IsGeneric P G, MartinAxiomAleph1In (M.extend _ hg).carrier ∧
        ContinuumEqAleph2In (M.extend _ hg).carrier ∧ PrincipleIn (M.extend _ hg).carrier := by
  obtain ⟨p⟩ := exists_plan (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨b, hb, ha⟩ := p.exists_unrestricted
  have hc := b.hasCCC b.index_top
  refine ⟨_, hc, fun G hg ↦ ?_⟩
  have hma := fsIter_satisfies_MA_aleph1 M b.mem b.func ha hg
  have hn : ¬ CHIn (M.extend _ hg).carrier :=
    fun hh ↦ chIn_implies_not_martinAxiomAleph1In hh hma
  exact ⟨hma, continuumEqAleph2In_of_ccc (gchIn_implies_chIn h) hc
    hasInjectionIn_fsDomain_aleph2 hg hn, hb.principle hg⟩

/-- The witness to failure of sequentiality occurs in the Martin axiom profile. -/
theorem exists_martin :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PrincipleIn N.carrier := by
  obtain ⟨M, -, hh, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨P, -, h⟩ := martin_extension M hh
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hm, hrest⟩ := h _ hg
  exact ⟨_, UniverseProfile.holds_martinAxiom hm, hrest⟩

end TopologyByExample.Forcing.DowCompacta
