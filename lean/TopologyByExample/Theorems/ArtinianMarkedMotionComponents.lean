/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionControl
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import TopologyByExample.Theorems.ArtinianEnds

/-!
# Control on products with a disconnected finite factor

It suffices to have an unmarked point in each component. In
particular one whole kind of endpoint can be left unmarked.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open RigidChainProduct

/-- A point in each component fixed by all mark-preserving symmetries
suffices for commutativity. -/
theorem controlled_components [AlexandrovDiscrete X] [ArtinianSpace Y] [T0Space Y]
    [AbelianHomeomorphismGroup Y] (s : PreservesLines X Y)
    (h : ∀ x, ∃ u, ¬ P u ∧ ∀ k : X → Y, IsLocallyConstant k → k u = k x)
    (hc : MarkedFibres.Controlled P) {g : Y ≃ₜ Y} (hg : FixedByAll g)
    (hfix : ∃ y, g y = y) : MarkedFibres.Controlled (stripes P g) := by
  obtain ⟨u, hu⟩ := hfix
  have keep (e : X × Y ≃ₜ X × Y) (he : ∀ z, stripes P g (e z) ↔ stripes P g z)
      (x : X) : P (baseOfLines s e u x) ↔ P x := by
    have h₁ : (e (x, u)).2 = u := hg (fibreOfLines s e x u) _ hu
    have h₂ := he (x, u)
    simp only [stripes, h₁, hu, ne_eq, not_true_eq_false, or_false] at h₂
    exact h₂
  have eq (d : X × Y ≃ₜ X × Y) (z : X × Y) : (d z).1 = baseOfLines s d u z.1 := s d _ _ _
  constructor
  · intro e f he hf
    apply Homeomorph.ext
    rintro ⟨x, y⟩
    have aux (d t : X × Y ≃ₜ X × Y) (ht : ∀ z, stripes P g (t z) ↔ stripes P g z) :
        (d (t (x, y))).2 = (d (x, (t (x, y)).2)).2 := by
      obtain ⟨v, hv, hk⟩ := h x
      let k (z : X) := (d (z, (t (x, y)).2)).2
      have hl : IsLocallyConstant k := s.locallyConstant d _
      let a := baseOfLines s t u
      have ha : a v = v := hc.2 _ (keep t ht) _ hv
      have hp : IsLocallyConstant (k ∘ a) := fun U ↦ (hl U).preimage a.continuous
      have he' : k (a v) = k (a x) := hk _ hp
      rw [ha] at he'
      change k (t (x, y)).1 = k x
      rw [eq]
      exact he'.symm.trans (hk k hl)
    have hb := congrArg (fun p : X ≃ₜ X ↦ p x)
      (hc.1 _ _ (keep e he) (keep f hf))
    have hv := congrArg (fun p : Y ≃ₜ Y ↦ p y)
      (AbelianHomeomorphismGroup.out (fibreOfLines s e x y) (fibreOfLines s f x y))
    refine Prod.ext ?_ ((aux f e he).trans (hv.trans (aux e f hf).symm))
    change (f (e (x, y))).1 = (e (f (x, y))).1
    rw [eq, eq, eq, eq]
    exact hb
  rintro e he ⟨x, y⟩ hn
  obtain ⟨hx, hy⟩ := not_or.mp hn
  exact Prod.ext ((s e x y u).trans (hc.2 _ (keep e he) _ hx))
    (hg (fibreOfLines s e x y) y (not_not.mp hy))

/-- When one kind of endpoint is entirely unmarked, the first factor
need not be connected. -/
theorem controlled_endpoints [Finite X] [T0Space X] [ArtinianSpace Y] [T0Space Y]
    [AbelianHomeomorphismGroup Y] (hi : InitialChain Y (Nat.card X))
    (f : Motion P A B H D C) (h : ¬A ∨ ¬B)
    (hc : MarkedFibres.Controlled P) {g : Y ≃ₜ Y} (hg : FixedByAll g) :
    MarkedFibres.Controlled (stripes P g) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨b, hb⟩ := (ArtinianEnds.End.generic_of_initial hi).out
  have hh : g b ⤳ b := by simpa using (hb (g.symm b)).map g.continuous
  refine controlled_components hi.preserves ?_ hc hg ⟨b, (hh.antisymm (hb _)).eq⟩
  intro x
  rcases h with h | h
  · obtain ⟨v, hv, hx⟩ := isolated x
    exact ⟨v, fun hp ↦ h (f.opens v hv hp),
      fun k hk ↦ hx.mem_open (hk.isOpen_fiber (k x)) rfl⟩
  obtain ⟨v, hx, hv⟩ := closed_above x
  exact ⟨v, fun hp ↦ h (f.closed v hv hp),
    fun k hk ↦ hx.mem_closed (hk.isClosed_fiber (k x)) rfl⟩

end TopologyByExample.MarkedFibres.Moving
