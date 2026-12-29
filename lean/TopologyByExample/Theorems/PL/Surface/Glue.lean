/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Bistellar.Basic
public import TopologyByExample.Theorems.PL.Realization.Cone

/-!
# Extending a relative sequence of bistellar moves

A cone replacement is carried out within a larger complex, keeping
the adjoining complex fixed. To extend it over a new simplex, keep
that simplex fixed during the old sequence and then make a single
bistellar move.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Bistellar

namespace Surface

variable {V : Type*} [DecidableEq V] {P Q T : Finset V} {w : V}
  {K L B C M N : PreAbstractSimplicialComplex V}

/-- A sequence changing K into a cone on B can leave in place any
complex attached only along B, provided the apex is fresh. -/
def ConeReplacement (w : V) (K B : PreAbstractSimplicialComplex V) : Prop :=
  ∀ M : PreAbstractSimplicialComplex V, {w} ∉ M → K ⊓ M ≤ B →
    Bistellar.Equivalent M (K ⊔ M) (cone B w ⊔ M)

namespace ConeReplacement

/-- In particular the replacement fixes the base. -/
theorem relative (h : ConeReplacement w K B) (hb : B ≤ K) (hw : {w} ∉ K) :
    Bistellar.Equivalent B K (cone B w) := by
  have g := h B (fun h' ↦ hw (hb h')) inf_le_right
  rwa [sup_eq_left.mpr hb, sup_eq_left.mpr (le_cone _ _)] at g

/-- An elementary move in the presence of a protected subcomplex. -/
theorem move (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hleft : K = region P Q ⊔ N) (hright : L = region Q P ⊔ N)
    (hql : Q ∉ K) (hpr : P ∉ L) (hpm : P ∉ M) (hqm : Q ∉ M) :
    Bistellar.Equivalent M (K ⊔ M) (L ⊔ M) := by
  rw [hleft, hright, sup_assoc, sup_assoc]
  rw [hleft, Bistellar.mem_sup] at hql
  rw [hright, Bistellar.mem_sup] at hpr
  exact .move P Q (N ⊔ M) hp hq hd (fun h ↦ Or.elim h (fun g ↦ hpr (Or.inr g)) hpm)
    (fun h ↦ Or.elim h (fun g ↦ hql (Or.inr g)) hqm) le_sup_right

/-- An initial simplex can be replaced in a single move. -/
theorem initial (hp : P.Nonempty) (hw : w ∉ P) (h : cone B w = region {w} P) :
    ConeReplacement w (simplex P) B := by
  intro M hwm hpm
  have hp' : P ∉ B := by
    intro g
    have hc : P ∈ cone B w := le_cone B w g
    rw [h, mem_region] at hc
    exact hc.2.2 Subset.rfl
  have hPm : P ∉ M := fun g ↦ hp' (hpm ⟨⟨hp, Subset.rfl⟩, g⟩)
  rw [h, ← region_singleton hw]
  exact .move P {w} M hp (singleton_nonempty _) (disjoint_singleton_right.mpr hw)
    hPm hwm le_rfl


/-- Extend a cone replacement across a simplex whenever the new local
configuration differs by a single bistellar move. -/
theorem attach (h : ConeReplacement w K B) (hw : w ∉ T)
    (hattach : K ⊓ simplex T ≤ B) (hboundary : C ≤ simplex T ⊔ B)
    (hp : P ∈ simplex T) (hpc : P ∉ C)
    (hwq : w ∈ Q) (hqb : Q ∉ cone B w) (hd : Disjoint P Q)
    (hleft : cone B w ⊔ simplex T = region P Q ⊔ N)
    (hright : cone C w = region Q P ⊔ N) :
    ConeReplacement w (simplex T ⊔ K) C := by
  intro M hwm hmeet
  have hwt : {w} ∉ simplex T := fun g ↦ hw (singleton_subset_iff.mp g.2)
  have hw' : {w} ∉ simplex T ⊔ M := fun g ↦ Or.elim g hwt hwm
  have hold : K ⊓ (simplex T ⊔ M) ≤ B := by
    rintro s ⟨hs, hs' | hs'⟩
    · exact hattach ⟨hs, hs'⟩
    · have hsc := hmeet (show s ∈ (simplex T ⊔ K) ⊓ M from ⟨Or.inr hs, hs'⟩)
      exact Or.elim (hboundary hsc) (fun g ↦ hattach ⟨hs, g⟩) id
  have hleft' := (h _ hw' hold).mono (R' := M) le_sup_right
  rw [← sup_assoc, sup_comm K (simplex T), ← sup_assoc] at hleft'
  have hpw : w ∉ P := fun g ↦ hw (hp.2 g)
  have hpr : P ∉ cone C w := fun g ↦ hpc ((mem_cone_of_notMem hpw).mp g)
  have hql : Q ∉ cone B w ⊔ simplex T :=
    fun g ↦ Or.elim g hqb (fun g' ↦ hw (g'.2 hwq))
  have hpm : P ∉ M := fun g ↦ hpc (hmeet ⟨Or.inl hp, g⟩)
  have hqm : Q ∉ M := fun g ↦ hwm (face_of_subset g (singleton_subset_iff.mpr hwq)
    (singleton_nonempty _))
  exact hleft'.trans (move hp.1 ⟨_, hwq⟩ hd hleft hright hql hpr hpm hqm)

end ConeReplacement

end Surface

end TopologyByExample.PL
