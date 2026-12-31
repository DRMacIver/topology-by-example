/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.FilledTowers.Keep
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.Forcing.FilledTowers.Category
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.TowerAutomorphisms.Rows
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.Continuum
import TopologyByExample.Forcing.JointProfiles.Values

/-!
# Mixed towers with a Souslin tree

Once the free coordinates are σ-centred and determine the splitting and
bounding numbers, the remaining profile follows uniformly. Start with
large power at the first uncountable cardinal. To obtain equality with
the continuum, collapse at the end, keeping the automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel UniverseProfile

/-- The starting assumptions for a mixed tower iteration. -/
structure Ground (M : CTM.{u}) : Prop where
  /-- The cardinals are computed under CH. -/
  ch : CHIn M.carrier
  /-- A tree to preserve. -/
  tree : ExistsBinarySouslinTreeIn M.carrier
  /-- The power of the first uncountable cardinal exceeds the second. -/
  large : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
    (aleph2In M.carrier)

variable {M : CTM.{u}} {D : Code.{u}} {B : Book M}

/-- A ground for any of the mixed tower profiles. -/
theorem exists_ground : ∃ M : CTM.{u}, Ground M :=
  let ⟨M, hc, ht, hp⟩ := exists_ctm_ch_large_power.{u}
  ⟨M, hc, ht, hp⟩

/-- The canonical schedule uses the tower orders at the non-successor stages. -/
theorem Ground.code (hM : Ground M) :
    ∃ D : Code.{u}, D.T = limitStages M.carrier ∧ D.Ok M.carrier ∧ D.Full M.carrier :=
  exists_code hM.ch limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev

/-- The free orders preserve the ground tree. -/
@[expose] def Centred (D : Code.{u}) (B : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
    ∀ hg : FSStageGood M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β),
    ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M B.mem B.func (B.index_lt hβ)
        (apply_mem_codomain B.func hβ) hg.1 hK)

/-- Both power choices for any such tower and its free iterands. -/
theorem exists_profiles (power s b : Bool) (hM : Ground M)
    (hT : D.T = limitStages M.carrier) (ok : D.Ok M.carrier) (hD : D.Full M.carrier)
    (ht : IsTower D B) (hC : Centred D B)
    (h : ∀ G (hg : IsGeneric (B.poset B.index_top) G),
      (s ↔ SplittingNumberEqAleph1In (M.extend _ hg).carrier) ∧
      (b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier)) :
    ∃ N : CTM.{u}, (withTree power s b true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hcov := not_meagreCovering hg hT ok ht
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hc := continuumEqAleph2In_of_ccc hM.ch hccc hasInjectionIn_fsDomain_aleph2 hg
    fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hg
    (ccc_alephNatIn_eq M _ hccc hg) hc.2 hM.large
  obtain ⟨hs, hb⟩ := h G hg
  have hv := InvariantValues.of_large hs hb (iff_of_true rfl hcov)
    (iff_of_true rfl (not_meagreUniformity hg hT ok hD ht)) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  obtain ⟨T, htm, hts⟩ := hM.tree
  have htree : ExistsBinarySouslinTreeIn (M.extend _ hg).carrier :=
    ⟨T, subset_genericExtension _ hg.one_mem htm, keeps_souslin ok ht hC B.index_top htm hts hg⟩
  obtain ⟨N, hn, -, hvn⟩ := hv.exists_withoutQSet hc hp (iff_of_true rfl htree) power
  exact ⟨N, hvn, hn.continuumEqAleph2In hc,
    hn.sameReals.nontrivialAutomorphismIn (nontrivialAutomorphismIn hg hT ok hD ht)⟩

end TopologyByExample.Forcing.MixedTower
