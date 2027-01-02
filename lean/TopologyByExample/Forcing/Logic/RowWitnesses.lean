/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.TopologyEvidence
public import TopologyByExample.Forcing.Logic.ForcingRows

/-!
# Simultaneous counterexamples at a single strengthening

The witnesses for a finite row share one name for the natural
numbers. The required background depends on the negative answers.
Only a request for a counterexample to F uses Replacement here.
The converse checks the supplied objects using uniqueness alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

open Internal Topology AxiomSystem

variable {l : Row} {w : S.Name}

/-- The additional assumptions required to exhibit the requested counterexamples
once a name for ω has been given. -/
def CanFind (S : NameModel P) (p : P.Condition) (l : Row) : Prop :=
  ∀ t ∈ l, S.ForcesTheory p (AxiomSystem.named (S.evidence t).findWith).theory

theorem CanFind.mono (h : S.CanFind p l) (hq : P.le q p) :
    S.CanFind q l := fun t ht => (h t ht).mono hq

theorem ForcesTheory.canFind (h : S.ForcesTheory p zfWithoutFoundation.theory) :
    S.CanFind p l := by
  rintro (c | c) _
  · exact empty_background _ _
  cases c <;> first
    | exact empty_background _ _
    | exact h.named (L := F.witnessAt.assumptions)
    | exact h.named (L := Tr.witnessAt.assumptions)
    | exact h.named (L := Mp.witnessAt.assumptions)

theorem ForcesTheory.canFind_of_no_F (h : S.ForcesTheory p zermeloWithoutFoundation.theory)
    (hl : Test.no .F ∉ l) : S.CanFind p l := by
  rintro (c | c) hc
  · exact empty_background _ _
  cases c <;> first
    | exact (hl hc).elim
    | exact empty_background _ _
    | exact h.named (L := Tr.witnessAt.assumptions)
    | exact h.named (L := Mp.witnessAt.assumptions)

/-- All counterexamples are available at the same condition. -/
def ShowsRow (S : NameModel P) (p : P.Condition) (w : S.Name) (l : Row) : Prop :=
  ∀ t ∈ l, S.Shows p w t

theorem ShowsRow.mono (h : S.ShowsRow p w l) (hq : P.le q p) :
    S.ShowsRow q w l := fun t ht => (h t ht).mono hq

theorem ShowsRow.yes (h : S.ShowsRow p w l) (c : Principle) (hc : Test.yes c ∈ l := by decide) :
    S.Forces p c.formula := h _ hc

theorem ShowsRow.no (h : S.ShowsRow p w l) (c : Principle) (hc : Test.no c ∈ l := by decide) :
    (S.counterexamples c).atName p w := h _ hc

theorem Forces.showRowAt (h : S.Forces p (Row.formula l)) (hw : Naturals.forcing S p w)
    (ha : S.CanFind p l) : P.DenseBelow p fun q => S.ShowsRow q w l :=
  ForcingOrder.DenseBelow.list (D := fun q t => S.Shows q w t) l
    (fun hs hq => hs.mono hq) fun t ht =>
      (S.evidence t).find ((forces_row l).mp h t ht) hw (ha t ht)

/-- Each witness is at the same strengthening, including ω. -/
theorem Forces.showRow (h : S.Forces p (Row.formula l))
    (hw : S.ForcesTheory p (AxiomSystem.named existsNaturals.assumptions).theory)
    (ha : S.CanFind p l) : P.DenseBelow p fun q =>
      ∃ w, Naturals.forcing S q w ∧ S.ShowsRow q w l :=
  (force_naturals hw).bind fun _ hq ⟨w, hn⟩ =>
    ((h.mono hq).showRowAt hn (ha.mono hq)).map fun _ hr hs => ⟨w, hn.mono hr, hs⟩

theorem Shows.verify {t : Test} (h : S.Shows p w t) (hw : Naturals.forcing S p w)
    (he : S.ForcesTheory p (AxiomSystem.named [.extensionality, .separation]).theory) :
    S.Forces p t.formula := by
  refine (S.evidence t).verify h hw ?_
  cases t with
  | yes _ => exact empty_background _ _
  | no c =>
    have h' : S.ForcesTheory p (AxiomSystem.named [.extensionality]).theory :=
      he.named (by simp [AxiomSystem.named])
    cases c <;> first | exact he | exact h'

theorem ShowsRow.verify (h : S.ShowsRow p w l) (hw : Naturals.forcing S p w)
    (he : S.ForcesTheory p (AxiomSystem.named [.extensionality, .separation]).theory) :
    S.Forces p (Row.formula l) :=
  (forces_row l).mpr fun t ht => (h t ht).verify hw he

theorem ForcesTheory.row_iff (h : S.ForcesTheory p zfWithoutFoundation.theory) (l : Row) :
    S.Forces p (Row.formula l) ↔ P.DenseBelow p fun q =>
      ∃ w, Naturals.forcing S q w ∧ S.ShowsRow q w l :=
  ⟨fun k => k.showRow h.named h.canFind, fun k =>
    Forces.of_dense (k.map fun _ hq ⟨_, hw, hs⟩ => hs.verify hw (h.mono hq).named)⟩

end NameModel

end TopologyByExample.Forcing
