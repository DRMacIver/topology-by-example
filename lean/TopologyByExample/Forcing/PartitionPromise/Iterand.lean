/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Uniform
public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.PartitionPromise.Definable
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.PartitionPromise.Decisive

/-!
# The forcing with promises as an iterand

For a forcing `P` in `M` we define names for the forcing with promises of `M[G]`, uniformly in `P`.
Every condition of `M[G]` has a name built from the canonical names of the nodes, so there is a set
of names for all conditions. This gives a countable support iteration of any length, in which each
iterand is the forcing with promises of the model reached.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel TreePoset
open Iterand (powN pairN checkN mem_powN powN_mem mem_pairN pairN_mem mem_checkN checkN_mem
  defTerm_powN defTerm_pairN isName_powN isName_pairN isName_checkN exists_pairN
  Covers covers_checkN OrderFormula)

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- Names for all trees. -/
def treeN (P : ZFSet.{u}) : ZFSet.{u} := powN M P (checkN rndBinSeqs.{u})

/-- Names for all conditions. -/
def condN (P : ZFSet.{u}) : ZFSet.{u} := pairN (treeN M P) (powN M P (treeN M P))

variable {M} {P le τ z : ZFSet.{u}}

/-- The set of names for trees is in the model. -/
theorem treeN_mem (hP : P ∈ M) : treeN M P ∈ M := powN_mem hP (checkN_mem rndBinSeqs_mem)

/-- The set of names for conditions is in the model. -/
theorem condN_mem (hP : P ∈ M) : condN M P ∈ M :=
  pairN_mem (treeN_mem hP) (powN_mem hP (treeN_mem hP))

/-- The set of names for conditions is definable from the forcing. -/
theorem definable_condN : Definable2 M (fun P y ↦ y = condN M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have h1 := defTerm_powN hP (.const (checkN_mem (M := M) rndBinSeqs_mem))
  exact ((defTerm_pairN h1 (defTerm_powN hP h1)).graph.reindex
    (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The elements of `treeN` are names. -/
theorem isName_treeN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ treeN M P) : IsName P τ :=
  isName_powN hP (checkN_mem rndBinSeqs_mem) (fun _ ↦ isName_checkN h0) hτ

/-- The elements of `condN` are names. -/
theorem isName_condN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ condN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_treeN hP h0)
    (fun _ ↦ isName_powN hP (treeN_mem hP) fun _ ↦ isName_treeN hP h0) hτ

end Names

/-- A name for the largest condition. -/
def stageOne : ZFSet.{u} := opairName ∅ (check ∅ rndBinSeqs.{u}) ∅

/-- The name of the largest condition is in the model. -/
theorem stageOne_mem {M : Set ZFSet.{u}} [TransitiveModel M] : stageOne.{u} ∈ M :=
  opairName_mem (empty_mem M) (check_mem (empty_mem M) rndBinSeqs_mem) (empty_mem M)

/-- The name of the largest condition is in the set of names. -/
theorem stageOne_mem_condN {M : Set ZFSet.{u}} [TransitiveModel M] {P : ZFSet.{u}} (hP : P ∈ M)
    (h0 : ∅ ∈ P) : stageOne.{u} ∈ condN M P := by
  refine mem_pairN.mpr ⟨_, (mem_powN hP (checkN_mem rndBinSeqs_mem)).mpr
    ⟨check_mem (empty_mem M) rndBinSeqs_mem, fun z hz ↦ ?_⟩, ∅,
      (mem_powN hP (treeN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩
  obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨y, hy, rfl⟩, h0⟩

/-- The value of the name of the largest condition. -/
theorem val_stageOne {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G stageOne.{u} = ZFSet.pair rndBinSeqs.{u} ∅ := by
  have he : val G (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨_, _, h, -⟩ := mem_val.mp hx
    exact ZFSet.notMem_empty _ h
  rw [stageOne, val_opairName h0, he, val_check h0]

variable (M : CTM.{u})

/-- The formula for the order of the forcing with promises. -/
def promiseFormula : OrderFormula M.carrier where
  form V _ ρ := (promisePoset V).Le (ρ 0) (ρ 1)
  par _ := ∅
  uniform := uniform_le
  par_mem _ := empty_mem _

/-- **The iterand.** The forcing with promises of the extension by the preceding forcing. -/
def promiseIterand : Iterand M :=
  (promiseFormula M).iterand (one := stageOne) (fun N _ ↦ promisePoset N)
    (fun _ _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl) condN_mem definable_condN isName_condN
    stageOne_mem_condN (fun _ _ _ h0 ↦ (val_stageOne h0).symm) fun P ho σ hσ hσn ↦ by
      have hP := P.P_mem
      have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      have hB := checkN_mem (M := M.carrier) rndBinSeqs_mem
      obtain ⟨τ, hτ, hv⟩ := exists_pairN M ho hB (fun _ ↦ isName_checkN h0P) (treeN_mem hP)
        (fun _ ↦ isName_treeN hP h0P) hσ hσn
      refine ⟨τ, hτ, fun {G} hG hm ↦ ?_⟩
      obtain ⟨a, F, he⟩ := exists_pair hm
      obtain ⟨hF, ha⟩ := mem_iff.mp (he ▸ hm)
      have hc := covers_checkN M ho hG rndBinSeqs.{u}
      have hcT : Covers G (treeN M.carrier P.P) (nodeSets (M.extend P hG).carrier) :=
        hc.pow M hG hB (fun _ ↦ isName_checkN h0P) fun y hy ↦ mem_nodeSets.mp hy
      exact hv G hG a F he (fun x hx ↦ hc x (ha.1.2.1 hx))
        fun x hx ↦ hcT x ((mem_families.mp hF.mem_families).2 hx)

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The countable support iteration of the forcing with promises, of any length in the model. -/
def promiseSpec : CSIterSpec M κ := (promiseIterand M).spec hκ ho

open ProperIteration

/-- The iterand is the forcing with promises of the model reached. -/
theorem supplies_promise :
    Supplies (promiseSpec M hκ ho) fun N Q ↦ Q = promisePoset N.carrier :=
  (promiseIterand M).supplies_spec hκ ho fun _ _ _ _ _ ↦ rfl

/-- The iterand satisfies the isomorphism condition. -/
theorem supplies_promise_isPicIn : Supplies (promiseSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_promise M hκ ho).mono fun _ _ h ↦ h ▸ promisePoset_isPicIn

/-- The iterand is finitely decisive. -/
theorem supplies_promise_finitelyDecisive :
    Supplies (promiseSpec M hκ ho) fun N Q ↦ PartitionForcing.FinitelyDecisive N.carrier Q :=
  (supplies_promise M hκ ho).mono fun _ _ h ↦ h ▸ promisePoset_finitelyDecisive

end TopologyByExample.Forcing.PartitionPromise
