/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.FillingModel
public import TopologyByExample.Forcing.DowCompacta.TreeModel
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Preservation.Power
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.Extension

/-!
# A compact neighbourhood system with Martin's axiom

With no restriction on the reserved stages Martin's
axiom at the first uncountable cardinal holds in the resulting
extension. Starting from a model with a suitable tower gives the
failure of countable tightness for some separable completely normal
compactum in that same model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Add a compact neighbourhood system together with Martin's axiom. -/
theorem martin_extension_of_pow (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      ∀ G, ∀ hg : IsGeneric P G, MartinAxiomAleph1In (M.extend _ hg).carrier ∧
        ContinuumEqAleph2In (M.extend _ hg).carrier ∧ PrincipleIn (M.extend _ hg).carrier := by
  obtain ⟨p⟩ := exists_plan hp
  obtain ⟨b, hb, ha⟩ := p.exists_unrestricted
  have hc := b.hasCCC b.index_top
  refine ⟨_, hc, fun G hg ↦ ?_⟩
  have hma := fsIter_satisfies_MA_aleph1 M b.mem b.func ha hg
  have hn : ¬ CHIn (M.extend _ hg).carrier :=
    fun hh ↦ chIn_implies_not_martinAxiomAleph1In hh hma
  exact ⟨hma, (ccc_continuum_and_power_of_pow1To2 hc hasInjectionIn_fsDomain_aleph2 hg hp hn).1,
    hb.principle hg⟩

/-- In particular, the required bound on names follows from GCH. -/
theorem martin_extension (M : CTM.{u}) (h : GCHIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      ∀ G, ∀ hg : IsGeneric P G, MartinAxiomAleph1In (M.extend _ hg).carrier ∧
        ContinuumEqAleph2In (M.extend _ hg).carrier ∧ PrincipleIn (M.extend _ hg).carrier :=
  martin_extension_of_pow M (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)

/-- The same extension also keeps the separation orders for an NSV tower σ-centred. -/
theorem exists_martin_tower :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier ∧
      PrincipleIn N.carrier := by
  obtain ⟨M, hp, hA, -⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  obtain ⟨P, hP, h⟩ := martin_extension_of_pow M hp
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hm, hc, hsys⟩ := h _ hg
  exact ⟨_, UniverseProfile.holds_martinAxiom hm, hc, hA.extend M P hP hg, hsys⟩

/-- The witness to failure of sequentiality occurs in the Martin axiom profile. -/
theorem exists_martin :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PrincipleIn N.carrier := by
  obtain ⟨N, hm, hc, -, hsys⟩ := exists_martin_tower.{u}
  exact ⟨N, hm, hc, hsys⟩

end TopologyByExample.Forcing.DowCompacta
