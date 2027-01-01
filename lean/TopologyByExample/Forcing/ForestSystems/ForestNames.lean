/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.Forcing.ForestSystems.Forest
public import TopologyByExample.Forcing.ForestSystems.SystemPoset
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Names for the forest system forcing

The pool uses the names of tagged nodes of Souslin trees, then names for sets of nodes, pairs,
and sets of levelled nodes. The same pool contains a name for the largest system even when
`ω₁` changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces.ForestIterand

open TransitiveModel TreePoset Iterand

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P τ : ZFSet.{u}}

/-- Names of possible entries in a system. -/
def entryNames (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) : ZFSet.{u} :=
  let C := powN V P (nodeN V P)
  pairN (checkN ZFSet.omega) (pairN C C)

/-- A fixed name for the largest system. -/
def oneName : ZFSet.{u} := check ∅ oneSys

/-- The system names, including a fixed name for the largest system. -/
def systemNames (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) : ZFSet.{u} :=
  insert oneName (powN V P (entryNames V P))

/-- The entry names belong to the ground model. -/
theorem entryNames_mem (hP : P ∈ V) : entryNames V P ∈ V :=
  have hC := powN_mem hP (nodeN_mem hP)
  pairN_mem (checkN_mem omega_mem) (pairN_mem hC hC)

/-- The name of the largest system belongs to the ground model. -/
theorem oneName_mem : oneName.{u} ∈ V := check_mem (empty_mem V) oneSys_mem

/-- The name pool belongs to the ground model. -/
theorem systemNames_mem (hP : P ∈ V) : systemNames V P ∈ V :=
  insert_mem oneName_mem (powN_mem hP (entryNames_mem hP))

/-- The elements of the entry pool are names. -/
theorem isName_entryNames (hP : P ∈ V) (h0 : ∅ ∈ P) (hτ : τ ∈ entryNames V P) : IsName P τ := by
  have hC : ∀ t ∈ powN V P (nodeN V P), IsName P t := fun _ h ↦
    isName_powN hP (nodeN_mem hP) (fun _ ↦ isName_nodeN hP h0) h
  exact isName_pairN h0 (fun _ ↦ isName_checkN h0) (fun _ ↦ isName_pairN h0 hC hC) hτ

/-- The elements of the system pool are names. -/
theorem isName_systemNames (hP : P ∈ V) (h0 : ∅ ∈ P) (hτ : τ ∈ systemNames V P) : IsName P τ := by
  rcases ZFSet.mem_insert_iff.mp hτ with rfl | hτ
  · exact isName_check h0 _
  · exact isName_powN hP (entryNames_mem hP) (fun _ ↦ isName_entryNames hP h0) hτ

/-- The system name pool is definable from the set of preceding conditions. -/
theorem definable_systemNames : Definable2 V fun P y ↦ y = systemNames V P := by
  have hP : DefTerm V (fun ρ ↦ ρ 0) := .var 0
  have hB := defTerm_powN hP (.const (checkN_mem (M := V) square_mem))
  have hC := defTerm_powN hP (defTerm_pairN (defTerm_powN hP hB) hB)
  have hE := defTerm_pairN (.const (checkN_mem (M := V) omega_mem)) (defTerm_pairN hC hC)
  have h := DefTerm.insert (.const (oneName_mem (V := V))) (defTerm_powN hP hE)
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The fixed name evaluates to the largest system. -/
theorem val_oneName {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) : val G oneName.{u} = oneSys :=
  val_check h0 _

section Covers

variable (M : CTM.{u}) {Q : ForcingPoset M.carrier} (ho : Q.one = ∅)
  {G : Set ZFSet.{u}} (hg : IsGeneric Q G)

include ho hg

/-- The entry pool covers all possible entries when `ω₁` is preserved. -/
theorem covers_amb (h1 : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier) :
    Covers G (entryNames M.carrier Q.P)
      (amb (M.extend _ hg).carrier (forestNodes (M.extend _ hg).carrier)) := by
  have h0 := ho ▸ hg.one_mem
  have h0P := hg.subset h0
  have hc : Covers G (powN M.carrier Q.P (nodeN M.carrier Q.P))
      (fin (M.extend _ hg).carrier (forestNodes (M.extend _ hg).carrier)) :=
    (covers_nodeN M ho hg h1).pow M hg (nodeN_mem Q.P_mem) (fun _ ↦ isName_nodeN Q.P_mem h0P)
      fun a ha ↦ ⟨((mem_finSubsetsIn forestNodes_mem).mp ha).1,
        fun x hx ↦ forestNodes_subset (subset_of_mem_finSubsetsIn forestNodes_mem ha hx)⟩
  exact Covers.pair h0 (covers_checkN M ho hg _) (Covers.pair h0 hc hc fun _ h ↦ h) fun _ h ↦ h

/-- The entry pool covers every entry of the largest system even if `ω₁` changes. -/
theorem covers_oneSys : Covers G (entryNames M.carrier Q.P) oneSys := by
  have h0 := ho ▸ hg.one_mem
  have hC := nodeN_mem Q.P_mem
  have hE : (∅ : ZFSet.{u}) ∈ powN M.carrier Q.P (nodeN M.carrier Q.P) :=
    (mem_powN Q.P_mem hC).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  intro x hx
  obtain ⟨n, hn, e, he, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain rfl := ZFSet.mem_singleton.mp he
  refine ⟨opairName ∅ (check ∅ n) (opairName ∅ ∅ ∅), mem_pairN.mpr
    ⟨check ∅ n, mem_checkN.mpr ⟨n, hn, rfl⟩, opairName ∅ ∅ ∅,
      mem_pairN.mpr ⟨∅, hE, ∅, hE, rfl⟩, rfl⟩, ?_⟩
  rw [val_opairName h0, val_opairName h0, val_check h0, val_empty]

end Covers

/-- A single pool name reads the original name whenever its value is a forest system with
preserved `ω₁`, or the largest system. -/
theorem exists_systemName (M : CTM.{u}) (Q : ForcingPoset M.carrier) (ho : Q.one = ∅)
    {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName Q.P σ) :
    ∃ τ ∈ systemNames M.carrier Q.P, ∀ {G : Set ZFSet.{u}} (hg : IsGeneric Q G),
      (val G σ = oneSys ∨
        aleph1In (M.extend _ hg).carrier = aleph1In M.carrier ∧
          val G σ ∈ conds (M.extend _ hg).carrier (forestNodes (M.extend _ hg).carrier)
            (forestOrder (M.extend _ hg).carrier)) → val G τ = val G σ := by
  have h0 := ho ▸ Q.one_mem_P
  obtain ⟨τ, hτ, he⟩ := exists_powN M Q (PureDelta0.mem 0 1) (entryNames_mem Q.P_mem)
    (fun _ ↦ isName_entryNames Q.P_mem h0) hσ hσn
  refine ⟨τ, ZFSet.mem_insert_of_mem _ hτ, fun {G} hg hs ↦ ?_⟩
  have hcov : Covers G (entryNames M.carrier Q.P) (val G σ) := by
    rcases hs with h | ⟨h1, h⟩
    · exact h ▸ covers_oneSys M ho hg
    · intro x hx
      have hs := ((mem_conds forestNodes_mem).mp h).2
      exact covers_amb M ho hg h1 x (hs.subset_amb forestNodes_mem hx)
  exact ZFSet.ext fun x ↦ (he G hg x).trans
    ⟨fun ⟨_, _, _, hx⟩ ↦ hx, fun hx ↦ let ⟨ν, hν, hv⟩ := hcov x hx; ⟨ν, hν, hv, hx⟩⟩

assert_standard_axioms exists_systemName

end TopologyByExample.Forcing.CompactLSpaces.ForestIterand
