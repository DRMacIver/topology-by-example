/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Keep
public import TopologyByExample.Forcing.FilledTowers.Profiles
public import TopologyByExample.Forcing.HechlerSouslin.Stages
public import TopologyByExample.Forcing.TreeNormality.Traces
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.TowerAutomorphisms.Rows

/-!
# Mixed towers with the trace axiom

Interspersing orders with countable traces among the free stages allows
forcing with the preserved tree at the end. The mixed tower supplies the
nontrivial automorphism before that step, so it is present afterwards too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel UniverseProfile CoherentTree HechlerSouslin CoherentNormality

variable {M : CTM.{u}} {D : Code.{u}} {B : Book M} {S : ZFSet.{u}}

/-- An admissible or σ-centred iterand at each free stage preserves the tree
throughout the tower iteration. -/
theorem preserves (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    (ok : D.Ok M.carrier) (ht : IsTower D B)
    (hf : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β →
      FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ ∨
        CentredStage B.mem B.func (apply B.f β) hβ)
    {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hg : IsGeneric (B.poset hα) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier S :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (prod_hasCCC_of_free _ (souslinTreePoset_hasCCC S hS hT) ok ht
      (fun β hβ hn hc ↦ stageCCC_of_prod (fsFrame M.carrier) B.mem B.func hβ fun h K hk ↦
        prodAt B.mem B.func hβ (hf β hβ hn h) hc K hk _ rfl rfl) hα) hg

/-- Run the mixed tower and then force with the coherent tree. -/
theorem exists_without_tree (s b : Bool) (hGCH : GCHIn M.carrier)
    (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) (hco : Coherent S)
    (hdt : D.T = limitStages M.carrier) (ok : D.Ok M.carrier) (hd : D.Full M.carrier)
    (ht : IsTower D B) (hhit : B.SchedulesNames Adm S)
    (hf : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → B.Good β →
      FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ ∨
        CentredStage B.mem B.func (apply B.f β) hβ)
    (h : ∀ G (hg : IsGeneric (B.poset B.index_top) G),
      (s ↔ SplittingNumberEqAleph1In (M.extend _ hg).carrier) ∧
      (b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier)) :
    ∃ N : CTM.{u}, (withoutTree false s b true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨G, hg, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have hs := subset_genericExtension _ hg.one_mem hS
  have ht' := preserves hS hT ok ht hf B.index_top hg
  have hMA : MartinAxiomTraces (M.extend _ hg).carrier (souslinTreePoset S hs ht') :=
    trace_axiom B.mem B.func hhit hS
      (fun _ hβ _ hk ↦ preserves hS hT ok ht hf (B.index_lt hβ) hk) hg
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hg (not_meagreCovering hg hdt ok ht)
  obtain ⟨hs, hb⟩ := h G hg
  obtain ⟨N, hn, hN⟩ := hMA.exists_withoutTree (V := M.extend _ hg) (n := true) hco hc hp hs hb
    (iff_of_true rfl (not_meagreUniformity hg hdt ok hd ht))
  exact ⟨N, hN, hn.continuumEqAleph2In hc,
    hn.treeStep.lastStep.sameReals.nontrivialAutomorphismIn
      (nontrivialAutomorphismIn hg hdt ok hd ht),
    hn.borelGuessesMissedIn, hn.separationPrincipleIn, hn.unpredictabilityPrincipleIn⟩

end TopologyByExample.Forcing.MixedTower
