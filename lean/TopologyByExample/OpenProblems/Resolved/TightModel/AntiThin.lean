/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Picked

/-!
# Uncountable spread after the final branch

A countable enumeration in the outer model would bound the
heights of the selected successor points. The isolating basic
opens may be traces of opens on a larger space.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open SmallCompact Parts

variable {H₀ : Set ZFSet.{u}} {l d e l₀ : ZFSet.{u}}

/-- The indicated incidences are realized on the old points by
basic sets of a possibly larger space. -/
def Traces (G : Set ZFSet.{u}) (X B : ZFSet.{u}) :=
  D.X ⊆ X ∧ ∀ i ∈ D.I, ∃ U ∈ B, ∀ x ∈ D.X, x ∈ U ↔ D.InOpen G x i

variable {Ω : Set ZFSet.{u}} [TransitiveModel Ω]
  {E} {P₁ : E.chart.Selection} (U₀ : E.chart.Through P₁ G H₀)
  (hs : M.carrier ⊆ Ω) (hω : aleph1In Ω = aleph1In M.carrier)
  (hL : P₁.chosen G ∈ Ω) (hG : genericSet E.poset H₀ ∈ Ω)
include U₀ hs hω hL hG

/-- The successor values are uncountable in every such outer model. -/
theorem many : ¬ IsCountableIn Ω (E.picked (P₁.chosen G) H₀) := by
  intro hc
  let R (x γ : ZFSet.{u}) := ∃ l ∈ P₁.chosen G,
    E.AtSuccessor (P₁.chosen G) H₀ l x ∧ γ = left l
  have hd' : Definable2 Ω (E.AtSuccessor (P₁.chosen G) H₀) :=
    E.at_def (show IsGeneric E.poset H₀ from U₀.tree) hL hG
  have hd : Definable2 Ω R := by
    unfold R
    zfdef [hd', Kit.fst_def (V := Ω)]
  obtain ⟨β, hb, h⟩ := exists_countable_bound (E.picked_mem hs U₀.tree hL hG) hc hd (by
    intro x hx
    obtain ⟨_, l, hl, hh⟩ := ZFSet.mem_sep.mp hx
    exact ⟨left l, hω.symm ▸ P₁.small hl, l, hl, hh, rfl⟩)
  rw [hω] at hb
  obtain ⟨l, hl, hβ, hn⟩ := U₀.unbounded hb
  obtain ⟨x, hx, hv⟩ := E.value U₀.tree (E.chart.seen_mem U₀.tree (P₁.typed hl))
  have hx' : x ∈ E.picked (P₁.chosen G) H₀ := ZFSet.mem_sep.mpr ⟨hx, l, hl, hn, hv⟩
  obtain ⟨_, hlt, e, he, hh, rfl⟩ := h x hx'
  obtain ⟨i, _, hxi, hi⟩ := isolating U₀ hl hx ⟨hn, hv⟩
  obtain rfl := (hi e he x hx hh.2 hxi).1
  exact ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem hb).isTransitive _ hlt hβ)

/-- A basis with the prescribed traces cannot have countable spread. -/
theorem anti_thin (h : E.Traces H₀ X B) : ¬ ThinAt Ω ZFSet.omega X B := by
  intro ht
  have hp := E.picked_mem hs U₀.tree hL hG
  apply many U₀ hs hω hL hG
  apply ht _ hp (fun _ hx ↦ h.1 (E.picked_sub hx))
  intro x hx
  obtain ⟨i, hi, hxi, hi'⟩ := discrete U₀ hx
  obtain ⟨U, hu, he⟩ := h.2 _ hi
  exact ⟨U, hu, (he x (E.picked_sub hx)).mpr hxi,
    fun y hy h' ↦ hi' y hy ((he y (E.picked_sub hy)).mp h')⟩

end Reading

end TopologyByExample.Forcing.LevelSelection
