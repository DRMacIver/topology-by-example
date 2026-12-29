/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilledTowers.Profiles
public import TopologyByExample.Forcing.FilledTowers.TraceEndpoint
public import TopologyByExample.Forcing.TowerQSet.Book
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.Iteration.Iterand.Mix
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.TowerQSet.Splitting

/-!
# Nontrivial automorphisms with large bounding and splitting numbers

The two extra orders needed here are σ-centred. A cofinal sequence of
Hechler stages makes the bounding number large. Interleaved Laver-Prikry
stages make the splitting number large. No particular tower of subsets
of the integers needs to survive, so every section of the parameter for
the Laver-Prikry stages can be the whole of ω.

To preserve a Souslin tree, simply alternate at the successors. To get rid
of all Souslin trees, schedule both orders alongside admissible names and
add a branch through the coherent tree at the end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile HechlerSouslin CoherentTree CoherentNormality
  ProperIteration

namespace MixedTower

variable {M : CTM.{u}} {B : Book M}

/-- The relation on `ω₁ × ω` with every vertical section equal to `ω`. -/
noncomputable abbrev fullSections (M : CTM.{u}) :=
  ZFSet.prod (aleph1In M.carrier) ZFSet.omega

theorem fullSections_mem : fullSections M ∈ M.carrier :=
  prod_mem aleph1In_mem omega_mem

theorem large_of_cofinal (hCH : CHIn M.carrier)
    (hh : ∀ γ ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ∈ β ∧
      Hechler.AlwaysCopy M B.mem B.func (apply B.f β) hβ)
    (hp : ∀ γ ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ∈ β ∧
      Tower.AlwaysPrikry M B.mem B.func (fullSections M) (apply B.f β) hβ)
    (G) (hg : IsGeneric (B.poset B.index_top) G) :
    (false = true ↔ SplittingNumberEqAleph1In (M.extend _ hg).carrier) ∧
    (true = true ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier) := by
  obtain ⟨X, hX, hs⟩ := Hechler.exists_eventuallySplits hCH
  refine ⟨iff_of_false Bool.false_ne_true
    (Tower.not_splittingNumberEqAleph1In M hCH B.mem B.func fullSections_mem ?_ hp hg),
    iff_of_true rfl (not_bounding_and_not_meagreCovering M B.mem B.func hX hs hh hg).1⟩
  intro β hβ K hK x _ ho
  refine ⟨_, omega_mem_aleph1In, fun η hη _ k hk ↦ ?_⟩
  obtain ⟨j, hj, hkj, hx⟩ := ho k hk
  exact ⟨j, hj, hkj, ZFSet.pair_mem_prod.mpr ⟨hη, hj⟩, hx⟩

private theorem centred {β : ZFSet.{u}} {hβ : β ∈ aleph2In M.carrier}
    (h : Hechler.AlwaysCopy M B.mem B.func (apply B.f β) hβ ∨
      Tower.AlwaysPrikry M B.mem B.func (fullSections M) (apply B.f β) hβ) :
    CentredStage B.mem B.func (apply B.f β) hβ := by
  rcases h with h | h
  · exact centredStage_of_hechler B.mem B.func h
  exact fun K hK _ hP hl ↦ (h K hK).isSigmaCentredIn hP hl

end MixedTower

open MixedTower

/-- **Cell 1, with a Souslin tree.** A nontrivial automorphism is possible
at either value of the power of the first uncountable cardinal. -/
theorem exists_nontrivialAutomorphism_large_tree (power : Bool) : ∃ N : CTM.{u},
    (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hm⟩ := MixedTower.exists_ground.{u}
  obtain ⟨D, hdt, ok, hd⟩ := hm.code
  obtain ⟨B, ht, hB⟩ := exists_default_book ok
    ((Hechler.followable_alwaysCopy M hm.ch).on_stages
      (Tower.followable_alwaysPrikry M hm.ch fullSections_mem) (evens_mem aleph2In_mem))
  refine exists_profiles power false true hm hdt ok hd ht ?_ (large_of_cofinal hm.ch ?_ ?_)
  · intro β hβ hn _ K hK
    obtain ⟨F, hF, hy, hn⟩ := hB β hβ hn
    exact centred (B := B) (or_iff_not_imp_left.mpr fun h ↦ hn (fun h' ↦ h (hy h')))
      K hK _ rfl rfl
  · intro γ hγ
    obtain ⟨δ, hδ, hγδ, ho⟩ := (exists_even_odd (succ_mem_aleph2In hγ)).2
    have hε := succ_mem_aleph2In hδ
    exact ⟨_, hε, ZFSet.mem_insert_of_mem _ (hγδ (ZFSet.mem_insert _ _)), (hB _ hε
      (hdt.symm ▸ insert_notMem_limitStages δ)).choose_spec.2.1 ((succ_mem_evens hδ hε).mpr ho)⟩
  · intro γ hγ
    obtain ⟨δ, hδ, hγδ, he⟩ := (exists_even_odd (succ_mem_aleph2In hγ)).1
    have hε := succ_mem_aleph2In hδ
    exact ⟨_, hε, ZFSet.mem_insert_of_mem _ (hγδ (ZFSet.mem_insert _ _)), (hB _ hε
      (hdt.symm ▸ insert_notMem_limitStages δ)).choose_spec.2.2 fun h ↦
      (succ_mem_evens hδ hε).mp h he⟩

assert_standard_axioms exists_nontrivialAutomorphism_large_tree

/-- **Cell 1, without Souslin trees.** The automorphism and the three
principles obtained from the final tree forcing hold simultaneously. -/
theorem exists_nontrivialAutomorphism_large_traces : ∃ N : CTM.{u},
    (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, -, hgch, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hs, ht, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  have hc := gchIn_implies_chIn hgch
  obtain ⟨D, hdt, ok, hd⟩ := MixedTower.exists_code hc limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨B, hT, hhit, hh, hp, hB⟩ := exists_scheduled_pair hgch ok hdt
    (Book.isRule_has pureFormula_adm hs) (Hechler.followable_alwaysCopy M hc)
    (Tower.followable_alwaysPrikry M hc fullSections_mem)
  refine exists_without_tree false true hgch hs ht (coherent_of_merging hs ht hm)
    hdt ok hd hT hhit.returns ?_ (large_of_cofinal hc (hh _ FSBook.empty_nice)
      (hp _ FSBook.empty_nice))
  exact fun β hβ hn _ ↦ (hB β hβ hn).choose_spec.2.imp_right (centred (B := B))

assert_standard_axioms exists_nontrivialAutomorphism_large_traces

end TopologyByExample.Forcing
