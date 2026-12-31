/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Search.Random
public import TopologyByExample.Forcing.OneRandomReal.Model
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingMixed
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.AlternatingReals
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Capture
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingBorel
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCanjar
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCohen
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingHechler
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingNarrow
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingSlaloms
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingSplitting
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingReals
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Special
import TopologyByExample.Forcing.AddOmegaOne.Bounds
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.Capture.Iteration.Projection.ProjectionLimit
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Forcing.Examples.StemForcing.Book
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.HechlerQSet.Model
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.Laver.Model
import TopologyByExample.Forcing.Mathias.Model
import TopologyByExample.Forcing.Miller.Uniformity
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.ProperModels.NarrowPoset
import TopologyByExample.Forcing.Random.CantorReals
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.ShortIteration.Model
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TowerQSet.Model
import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingBook

/-!
# Constructors for the thirteen-property search

The inputs are the construction theorems, including the ones before each
preparation or final collapse is attached. We enumerate possible continuations
of the hypotheses produced along the way. No classification of realisable
profiles is needed to run the search.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open Pattern ProperIteration

/-- A terminal recipe over any common ground. -/
def direct {v : UniverseProfile} (h : UniformlyPresented.{u} v) (info : Entry) :
    Edge.{u} .initial :=
  ⟨.endpoint v, info, h⟩

/-- Retain the ground, labels, sequence of Cohen reals and a tree for the coding stages. -/
def preparation : Edge.{u} .initial :=
  ⟨.prepared, ⟨``prepare_cohen, "ω₁ Cohen labels and their reals",
    "GCH and a binary Souslin tree", "one ccc forcing", [``cohenPoset_dense_diff],
    [``Cohen.homogeneous], ⟨[``addOne, ``cohenData], [``prepared_cohen], []⟩⟩, prepare_cohen⟩

/-- Finite-support bookkeeping on the standard frame. -/
def finiteSupport (name : Lean.Name) (objects effect : String)
    (witnesses : List Lean.Name) (preserves : Lean.Name) : Entry :=
  ⟨name, objects, effect, "finite support to ω₂, ccc iterands",
    [``hasInjectionIn_fsDomain_aleph2], [], ⟨witnesses, [preserves], [``fsIter_hasCCC]⟩⟩

/-- Use the very labels supplied by the preceding Cohen preparation. -/
def afterCohen {x : Pattern} {sh : Bool} (h : x.AfterCohen.{u} sh) (info : Entry) :
    Edge.{u} .prepared :=
  ⟨.endpoint (x.coding sh), info, CTM.Builds.single (by
    rintro M ⟨M₀, d, p⟩
    exact (h p).uniform (gchIn_implies_chIn p.gch))⟩

/-- Coding by escape sequences with optional tree stages. -/
def withLabels (sh : Bool) : List (Edge.{u} .prepared) :=
  [afterCohen (codes_cohen sh) (finiteSupport ``codes_cohen
    "Cohen sequence, old Cantor space as a Q-set" "nonmeagre range of the sequence"
    [``Prepared.cohenBook, ``EscapeData] ``Prepared.codeAt),
   afterCohen (codes_canjar sh) (finiteSupport ``codes_canjar
    "Canjar stages, old Cantor space as a Q-set" "unbounded family of size ℵ₁"
    [``Book.poset, ``EscapeData] ``Prepared.codeAt),
   afterCohen (codes_narrow sh) (finiteSupport ``codes_narrow
    "narrow sets, old Cantor space as a Q-set" "long constant runs in the Cohen family"
    [``Book.poset, ``EscapeData] ``Prepared.codeAt)]

/-- Countable-support coding, with optional tree stages. -/
def properCoding {x : Pattern} {sh : Bool} (h : x.Codes.{u} sh) (name : Lean.Name)
    (objects effect : String) : Edge.{u} .initial :=
  direct h.uniform ⟨name, objects ++ ", Q-set codes", effect,
    "countable support to ω₂, proper isomorphism condition", [], [],
    ⟨[``CodeStep, ``csIterPoset], [name, ``CodeAt.holds], [``AllPic]⟩⟩

/-- Coding constructions which can be started directly over the specified ground. -/
def codingSteps (sh : Bool) : List (Edge.{u} .initial) :=
  [direct (codes_tower sh).uniform (finiteSupport ``codes_tower
    "Hechler, Laver–Prikry stages and Q-set codes" "a tower of size ℵ₁"
    [``Tower.exists_stems_extension] ``codes_tower),
   direct (codes_hechler sh).uniform (finiteSupport ``codes_hechler
    "Hechler, avoiding stages and Q-set codes" "a splitting family of size ℵ₁"
    [``Avoid.exists_stems_extension] ``codes_hechler),
   properCoding (codes_borel_tower sh) ``codes_borel_tower
    "creature tower" "a tower and Borel's conjecture",
   properCoding (codes_borel_measured sh) ``codes_borel_measured
    "measured creatures" "small splitting and Borel's conjecture",
   properCoding (codes_splitting false sh) ``codes_splitting
    "finite-norm stages and unsplit reals" "small bounding and large uniformity",
   properCoding (codes_splitting true sh) ``codes_splitting
    "Miller stages" "small splitting and bounding, large uniformity",
   properCoding (codes_slaloms sh) ``codes_slaloms
    "small slaloms and Miller reals" "an ℵ₁-sized nonmeagre set and splitting family"] ++
  [false, true].flatMap fun wide ↦ [false, true].map fun part ↦
    properCoding (codes_smallD wide part sh) ``codes_smallD
      ((if wide then "wide trees" else "fixed coding poset") ++
        (if part then ", a ground partition" else ", partition tasks"))
      "small domination and the selected partition and uniformity signs"

/-- Real-adding iterations preserving ground trees. -/
def properPreserving {x : Pattern} (h : x.Preserving.{u}) (name : Lean.Name)
    (objects effect : String) (refs : References) : Edge.{u} .power :=
  preserving h ⟨name, objects, "alephs, binary Souslin trees, " ++ effect,
    "countable support to ω₂, proper stages with isomorphism control", [], [], refs⟩

/-- First choose a construction with a tree. The power sign can change later. -/
def keepingTrees : List (Edge.{u} .power) :=
  [cohenStep, iteratedRandomStep, hechlerStep,
   preserving preserving_predictions (finiteSupport ``preserving_predictions
    "σ-centred stems predicting small families" "binary Souslin trees and alephs"
    [``exists_stemForcing_book] ``fsIter_sigmaCentred_preserves_binarySouslinTree),
   preserving preserving_canjar (finiteSupport ``preserving_canjar
    "Canjar ultrafilters" "unbounded family, binary Souslin trees and alephs"
    [``CanjarIteration.exists_family] ``fsIter_sigmaCentred_preserves_binarySouslinTree),
   properPreserving preserving_mathias ``preserving_mathias
    "Mathias reals" "sparse agreement"
    ⟨[``mathiasIterPoset], [``mathiasIter_preserves_binarySouslinTree],
      [``mathiasIterSpec_isoFixed]⟩,
   properPreserving preserving_filterMiller ``preserving_filterMiller
    "Miller reals for big families" "small bounding"
    ⟨[``FilterMiller.iterPoset], [``FilterMiller.iter_souslin], [``FilterMiller.iterSpec_isoFixed]⟩,
   properPreserving preserving_laver ``preserving_laver
    "Laver reals" "a hitting family and sparse agreement"
    ⟨[``laverIterPoset], [``laverIter_preserves_binarySouslinTree], [``laverIterSpec_isoFixed]⟩,
   properPreserving preserving_miller ``preserving_miller
    "Miller reals" "small uniformity"
    ⟨[``millerIterPoset], [``millerIter_preserves_binarySouslinTree], [``millerIterSpec_isoFixed]⟩,
   properPreserving preserving_promises ``preserving_promises
    "partition promises" "small domination and uniformity"
    ⟨[``PartitionPromise.promiseSpec], [``PartitionForcing.souslin_iteration], [``AllPic]⟩,
   properPreserving preserving_promises_wide ``preserving_promises_wide
    "partition promises and wide trees" "small domination"
    ⟨[``PartitionPromise.promiseSpec, ``PartitionForcing.Different.wideSpec],
      [``PartitionForcing.Different.souslin_iteration_of_step], [``AllPic]⟩,
   preserving preserving_random ⟨``preserving_random,
    "ℵ₂ random reals and a closed partition", "alephs, trees and small domination",
    "one ccc forcing", [``rnd_decide_bit_dense], [],
    ⟨[``randomAleph2], [``randomPoset_preserves_binarySouslinTree], []⟩⟩,
   ⟨.raised sacks false, ⟨``next_sacks_of_powerBase,
      "Sacks reals, diamond and a closed partition", "alephs, trees and small uniformity",
      "countable support to ω₂, proper stages fixed by isomorphisms", [], [],
      ⟨[``sacksIterPoset], [``sacksIter_closedPartition_profile], [``sacksIterSpec_isoFixed]⟩⟩,
     CTM.Builds.single next_sacks_of_powerBase⟩]

/-- Alternate a real-adding order with the order eliminating Souslin trees. -/
def alternating {x : Pattern} (h : x.Alternating.{u}) (name : Lean.Name) (objects : String)
    (stages : List Lean.Name) :
    Edge.{u} .power :=
  ⟨.raised x true, ⟨name, objects ++ " alternating with tree forcing",
    "alephs and the power gap", "countable support to ω₂, PIC and real addition", [], [],
    ⟨``souslinFree :: stages, [``souslinFree_spec], [``allPic_souslinFree]⟩⟩,
    CTM.Builds.single h.next_of_powerBase⟩

/-- All the alternating constructions over the large-power ground. -/
def destroyingTrees : List (Edge.{u} .power) :=
  [alternating alternating_mathias_cohen ``alternating_mathias_cohen "Mathias and Cohen reals"
    [``mathiasIterSpec, ``cohenSpec],
   alternating alternating_mathias ``alternating_mathias "Mathias reals" [``mathiasIterSpec],
   alternating alternating_filterMiller_cohen ``alternating_filterMiller_cohen
    "Miller reals for big families and Cohen reals" [``FilterMiller.iterSpec, ``cohenSpec],
   alternating alternating_filterMiller ``alternating_filterMiller "Miller reals for big families"
    [``FilterMiller.iterSpec],
   alternating alternating_hechler ``alternating_hechler "Hechler reals" [``hechlerSpec],
   alternating alternating_laver ``alternating_laver "Laver reals" [``laverIterSpec],
   alternating alternating_narrow ``alternating_narrow "narrow sets" [``narrowSpec],
   alternating alternating_cohen ``alternating_cohen "Cohen reals" [``cohenSpec],
   alternating alternating_miller ``alternating_miller "Miller reals" [``millerIterSpec],
   alternating alternating_promises_wide ``alternating_promises_wide "promises and wide trees"
    [``PartitionPromise.promiseSpec, ``PartitionForcing.Different.wideSpec],
   alternating alternating_wide ``alternating_wide "wide trees"
    [``PartitionForcing.Different.wideSpec],
   alternating alternating_promises ``alternating_promises "partition promises"
    [``PartitionPromise.promiseSpec],
   alternating alternating_sacks ``alternating_sacks "Sacks reals" [``sacksIterSpec]]

/-- Constructions outside the regular cells. A tree with CH is already obtained by
either of the two preparatory steps. -/
def special : List (Edge.{u} .initial) :=
  [direct uniform_ch_noTree ⟨``uniform_ch_noTree, "Jensen tree forcing", "CH, no new reals",
      "countable support to ω₂, proper iteration", [], [],
      ⟨[``csIterPoset], [``NoNewReals.iterSpec_spec], [``CSIterAllProper]⟩⟩,
   direct uniform_martin (finiteSupport ``uniform_martin "ccc bookkeeping" "alephs"
    [``exists_fsBookkeeping_of_gch] ``builds_martin),
   direct uniform_tower_tree (finiteSupport ``uniform_tower_tree
      "σ-centred bookkeeping" "alephs and a ground Souslin tree"
      [``exists_forces_sigmaCentred] ``uniform_tower_tree),
   direct uniform_tower_noTree (finiteSupport ``uniform_tower_noTree
      "filling family and filtered Martin tests" "alephs and the filling family"
      [``Signed.next_filling] ``uniform_tower_noTree)]

/-- The preparations and capture iterations supplied as finite histories. -/
def capture : List (Edge.{u} .initial) :=
  let step (name : Lean.Name) (objects : String) : Entry :=
    ⟨name, objects, "large bounding, small covering",
      "diamond, power bound and countable-support capture iterations",
      [``hasInjectionIn_addOmega1Poset_of_gch_regular], [],
      ⟨[``CaptureResult], [name], [``CaptureProjection.ProjectionLimit.projects]⟩⟩
  [direct (uniform_capture_random_coding true)
    (step ``uniform_capture_random_coding "signed capture and Q-set codes")] ++
  [false, true].flatMap fun sh ↦
    direct (uniform_capture_coding sh) (step ``uniform_capture_coding "capture and Q-set codes") ::
    [false, true].map fun power ↦
      direct (uniform_capture power sh) (step ``uniform_capture "guided capture over large power")

/-- One random real changes splitting in a coding extension with a tree. -/
def afterCapture : Edge.{u} (.endpoint (mathiasNotBorel.coding false)) :=
  ⟨.endpoint (hechlerRandom.coding false), ⟨``CaptureSmall.next_souslin, "one random real",
    "a Q-set, a Souslin tree, small covering and large bounding",
    "one ccc forcing", [``rnd_decide_bit_dense], [],
    ⟨[``CaptureSmall.oneRandomPoset], [``CaptureSmall.holds_souslin_of_profile], []⟩⟩,
    CTM.Builds.single CaptureSmall.next_souslin⟩

/-- Random forcing over two different versions of Martin's axiom. -/
def withoutTrees (power : Bool) : List (Edge.{u} .initial) :=
  let info (name : Lean.Name) (objects effect : String) : Entry :=
    ⟨name, objects ++ " followed by random reals", effect ++ " and Souslin's hypothesis",
      "finite support to ω₂, ccc, then one random forcing",
      [``hasInjectionIn_fsDomain_aleph2, ``rnd_decide_bit_dense], [],
      ⟨[``randomPoset], [``random_without_tree], [``fsIter_hasCCC]⟩⟩
  [direct (random_martin power) (info ``random_martin "Martin's axiom" "large bounding"),
   direct (random_keeping power)
    (info ``random_keeping "the restricted axiom" "an increasing unbounded family")]

/-- All registered constructors, indexed by the hypothesis for their application. -/
def full : Index.{u} where
  outgoing
    | .initial => [powerBase, preparation] ++ special ++ capture ++
      [false, true].flatMap fun b ↦ codingSteps b ++ withoutTrees b
    | .power => keepingTrees ++ destroyingTrees
    | .prepared => [false, true].flatMap withLabels
    | .raised x sh => continuations x sh
    | .endpoint v =>
      if h : v = mathiasNotBorel.coding false then [h.symm ▸ afterCapture] else []

end TopologyByExample.Forcing.UniverseProfile.Search
