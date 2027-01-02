/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Search.Additional
public import TopologyByExample.Forcing.Cohen.Homogeneity
import TopologyByExample.Forcing.CanjarNodes.Tree
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Forcing.MartinAxiom.LargeContinuum
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PaddedMartin.Book
import TopologyByExample.Forcing.PaddedMartin.Power
import TopologyByExample.Forcing.ShortMathias.Model
import TopologyByExample.Forcing.Tall.Filters
import TopologyByExample.Forcing.Tall.Narrow

/-!
# Searchable joint constructions

The equality at the end checks the full requirements, including their
targets and order in the existing library. The metadata and further signs
are available to a search without computing a model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open Signed

/-- Finite-support bookkeeping for small orders. -/
def cccEntry (name : Lean.Name) (objects effect : String) (witness : Lean.Name) : Entry :=
  ⟨name, objects, effect, "finite support to ω₂, ccc iterands",
    [``hasInjectionIn_fsDomain_aleph2], [], ⟨[witness], [name], [``fsIter_hasCCC]⟩⟩

/-- An iteration after the labelled Cohen preparation. -/
def labelledEntry (name : Lean.Name) (objects effect : String) : Entry :=
  ⟨name, objects, effect, "Cohen preparation, then finite support to ω₂ with ccc iterands",
    [``cohenPoset_dense_diff, ``hasInjectionIn_fsDomain_aleph2], [``Cohen.homogeneous],
    ⟨[``Signed.prepare_cohen, ``EscapeData], [name], [``fsIter_hasCCC]⟩⟩

/-- The node constructions first carry the prepared family through the tree forcing. -/
def nodesEntry (name : Lean.Name) (objects effect : String) : Entry :=
  ⟨name, objects, effect,
    "Cohen preparation, tree forcing with countable traces, then finite support to ω₂ with ccc",
    [``cohenPoset_dense_diff, ``GenericLSpace.treePoset_small, ``hasInjectionIn_fsDomain_aleph2],
    [``Cohen.homogeneous],
    ⟨[``Signed.prepare_cohen, ``GenericLSpace.treePoset, ``EscapeData],
      [``GenericLSpace.treePoset_hasCountableTraces, name],
      [``GenericLSpace.treePoset_hasCCC, ``fsIter_hasCCC]⟩⟩

/-- The order on the longer index set has its own size and chain condition proofs. -/
def longEntry (name size chainCondition : Lean.Name) (objects effect : String)
    (witnesses : List Lean.Name) (symmetry : List Lean.Name := []) : Entry :=
  ⟨name, objects, effect, "long finite-support iteration, ccc at all stages", [size], symmetry,
    ⟨witnesses, [name], [chainCondition]⟩⟩

/-- The five additional signs common to several tall models. -/
def columnFacts : List Literal :=
  [(.continuumTwo, false), (.powerBound, true), (.splittingBound, true),
   (.columns, true), (.reaping, true)]

/-- The registered joint constructors, with all their extra signs. -/
def jointIndex : List Annotated.{u} :=
  [fromPair nodes_large (cccEntry ``nodes_large
    "thinning for covered nodes and σ-centred tests" "the ground thinning" ``prepare_nodes)
    [(.nodes, true), (.sigma, true), (.continuumTwo, true)] (fun _ h ↦ h),
   fromPair nodes_tower (cccEntry ``nodes_tower
    "thinning, a narrow tower and Q-set codes" "a tower of size ℵ₁" ``prepare_nodes)
    [(.nodes, true), (.continuumTwo, true)] (fun _ h ↦ h),
   fromPair nodes_splitting (cccEntry ``nodes_splitting
    "thinning and Q-set codes" "a splitting family of size ℵ₁" ``prepare_nodes)
    [(.nodes, true), (.continuumTwo, true)] (fun _ h ↦ h),
   register builds_fillingMartinAxiom_largeTowerNumber
    (cccEntry ``builds_fillingMartinAxiom_largeTowerNumber
      "filling family and filtered tests" "the filling family" ``builds_filling)
    (largeTowerNumber true) [(.filling, true)] (fun _ h ↦ h.2.2) (fun _ h ↦ h.1),
   fromPair builds_largeTowerNumber_noTree_openColouring
    (cccEntry ``builds_largeTowerNumber_noTree_openColouring
      "Cohen colour pair and open colouring stages" "the colour pair" ``builds_colour_pair)
    [(.continuumTwo, true), (.openColouring, true)] (fun _ h ↦ h),
   fromPair builds_largeTowerNumber_noTree_nontrivialAutomorphism
    (cccEntry ``builds_largeTowerNumber_noTree_nontrivialAutomorphism
      "tower and filling stages" "filling family and nontrivial automorphism"
      ``builds_filling_automorphism)
    [(.continuumTwo, true), (.automorphism, true)] (fun _ h ↦ h),
   fromPair builds_martinAxiom_nontrivialAutomorphism
    (cccEntry ``builds_martinAxiom_nontrivialAutomorphism
      "tower stages interspersed with Martin tests" "nontrivial automorphism"
      ``builds_strong_martinAxiom_nontrivialAutomorphism)
    [(.continuumTwo, true), (.automorphism, true)] (fun _ h ↦ h),
   fromPair builds_martin_splitting_power
    (longEntry ``builds_martin_splitting_power
      ``lma_hasInjectionIn_fsDomain ``lmaIter_hasCCC
      "Martin tests and many splitting families" "small splitting relative to the continuum"
      [``builds_manySplit_power])
    [(.splittingBound, true), (.powerBound, true), (.continuumOmega, true),
      (.continuumTwo, false), (.smallSplitting, true)] (fun _ h ↦ h.2),
   fromPair builds_martin_towerFamily_dominating
    (longEntry ``builds_martin_towerFamily_dominating
      ``PaddedMartin.conds_le ``PaddedMartin.Book.ccc
      "cofinally many Hechler reals from a padded schedule" "a large tower family"
      [``builds_tower_aleph3])
    [(.continuumTwo, false), (.powerBound, true), (.towerFamily, true),
      (.dominatingFamily, true)] (fun _ h ↦ h.2),
   fromPair builds_martin_columns
    (longEntry ``builds_martin_columns
      ``Tall.narrow_conds ``Tall.Policy.all_ccc
      "narrow Martin iteration and splitting columns" "an ℵ₂-sized splitting family"
      [``martin_step])
    columnFacts (fun _ h ↦ h),
   fromPair builds_martin_columns_nsv
    (longEntry ``builds_martin_columns_nsv
      ``Tall.narrow_conds ``Tall.Policy.all_ccc
      "one Cohen real for the NSV tower, then the narrow Martin iteration"
      "a σ-centred NSV tower"
      [``builds_nsv, ``martin_step] [``Cohen.homogeneous])
    (columnFacts ++ [(Extra.nsv, true)]) (fun _ h ↦ h),
   fromPair builds_coherent_splittingColumns
    ⟨``builds_coherent_splittingColumns, "coherent tree and splitting columns",
      "a coherent tree until the final forcing",
      "finite support to ω₃ with the product chain condition, then tree forcing",
      [``Tall.narrow_conds], [],
      ⟨[``builds_coherent_stage], [``builds_coherent_splittingColumns], [``Tall.Policy.all_ccc]⟩⟩
    [(.continuumThree, true), (.powerBound, true), (.splittingBound, true),
      (.smallSplitting, true), (.reaping, true), (.splitsSmall, true),
      (.missedGuesses, true), (.colouring, true), (.separation, true),
      (.unpredictability, true), (.columns, true), (.freeOrBounded, true)] (fun _ h ↦ h),
   fromPair builds_sigma_columns_nsv
    (longEntry ``builds_sigma_columns_nsv
      ``Tall.narrow_conds ``Tall.Policy.all_ccc
      "one Cohen real for the NSV tower, then σ-centred tests and splitting columns"
      "a σ-centred NSV tower and a Souslin tree"
      [``builds_nsv, ``sigma_step] [``Cohen.homogeneous])
    (columnFacts ++ [(Extra.nsv, true)]) (fun _ h ↦ h),
   fromPair builds_tree_columns
    ⟨``builds_tree_columns, "a pair of trees and splitting columns",
      "a second Souslin tree and missed Borel guesses",
      "long finite-support σ-centred iteration, then forcing with one tree",
      [``Tall.narrow_conds], [],
      ⟨[``builds_pair_stage], [``builds_tree_columns], [``Tall.Policy.all_ccc]⟩⟩
    (columnFacts ++ [(Extra.missedGuesses, true), (Extra.separation, true),
      (Extra.unpredictability, true)]) (fun _ h ↦ h),
   fromPair (nodes_qset true)
    (nodesEntry ``nodes_qset "covered nodes and narrow stages" "a ground splitting family")
    [(.nodes, true), (.continuumTwo, true)] (fun _ h ↦ h),
   fromPair nodes_canjar
    (nodesEntry ``nodes_canjar "covered nodes and Canjar stages" "an unbounded family")
    [(.nodes, true), (.continuumTwo, true)] (fun _ h ↦ h),
   fromPair builds_largeTowerNumber_splitting_power
    ⟨``builds_largeTowerNumber_splitting_power, "a Cohen real after the long Martin iteration",
      "a small splitting family and a power bound",
      "long finite-support ccc iteration, then one real", [``lma_hasInjectionIn_fsDomain], [],
      ⟨[``builds_manySplit_power], [``builds_largeTowerNumber_splitting_power],
        [``lmaIter_hasCCC]⟩⟩
    [(.splittingBound, true), (.powerBound, true)] (fun _ h ↦ h),
   fromPair (qset_columns false)
    (labelledEntry ``qset_columns "splitting columns, inseparable steps" "a binary Souslin tree")
    [(.continuumTwo, true), (.columns, true), (.inseparable, true)] (fun _ h ↦ h),
   fromPair (qset_columns true)
    (labelledEntry ``qset_columns "splitting columns, inseparable steps and tree stages"
      "an uncountable Q-set")
    [(.continuumTwo, true), (.columns, true), (.inseparable, true)] (fun _ h ↦ h),
   fromPair builds_sacks_towerFamily_ultrafilterTower
    ⟨``builds_sacks_towerFamily_ultrafilterTower, "a pair of trees and the Mathias iteration",
      "an ultrafilter tower, no reals added by the final tree",
      "ccc iteration to ω₁ with Hechler at limits, then forcing with a tree", [], [],
      ⟨[``builds_mathiasStage], [``builds_sacks_towerFamily_ultrafilterTower],
        [``ShortMathias.mixed_poset]⟩⟩
    [(.continuumTwo, true), (.towerFamily, true), (.ultrafilter, true)] (fun _ h ↦ h)]

/-- The inventory includes exactly the library's joint requests, retaining the full target. -/
theorem joint_coverage : jointIndex.{u}.map Annotated.joint = Signed.requests.{u} := by
  rfl

/-- Both Souslin entries for splitting columns are included separately. -/
theorem joint_count : jointIndex.{u}.length = 20 := by rfl

/-- Two signs obtained on a single run, together with the negated size assertion. -/
theorem joint_columns :
    (findJoint jointIndex.{u} [("Co", true)]
      [(.columns, true), (.nsv, true), (.continuumTwo, false)]).map
      (fun a ↦ a.entry.declaration) = [``builds_martin_columns_nsv] := by
  rfl

/-- The two automorphism endpoints and the column endpoints cannot be combined merely
because the Martin profile occurs in both groups. -/
theorem joint_no_splicing :
    (findJoint jointIndex.{u} [("Co", true)] [(.automorphism, true), (.columns, true)]).isEmpty =
      true := by decide +kernel

end TopologyByExample.Forcing.UniverseProfile.Search
