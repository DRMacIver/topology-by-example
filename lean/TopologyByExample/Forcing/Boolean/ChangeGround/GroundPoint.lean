/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Values
public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Boolean.Language

/-!
# Testing ground Boolean values over a larger model

One may restrict the generic quantifier to filters generic over a
larger ground, keeping both the parameters and the interpretation of
an assertion in the smaller extension. This separates testing the
old value from proving absoluteness of the particular assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TreePoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset V} {G : Set ZFSet.{u}} {p : ZFSet.{u}}

/-- A filter generic over the larger ground also meets every dense set
in the smaller one. -/
theorem IsGeneric.of_lift {h : V ⊆ W} (hg : IsGeneric (P.lift h) G) : IsGeneric P G :=
  IsGeneric.ground (P := P) (h := h) hg

namespace ForcingPoset

/-- The same name over the lifted order. -/
def Name.lift (τ : P.Name) (h : V ⊆ W) : (P.lift h).Name :=
  ⟨τ.code, h τ.mem, τ.isName⟩

@[forcing_simps]
theorem Name.eval_lift (τ : P.Name) {h : V ⊆ W} (hg : IsGeneric (P.lift h) G) :
    (τ.lift h).eval hg = τ.eval hg.of_lift := rfl

/-- It suffices to test an old Boolean value on generics over the larger ground. -/
theorem atCondition_le_iff_lift (h : V ⊆ N.carrier) (hp : p ∈ P.P) (a : P.completion) :
    P.atCondition hp ≤ a ↔ ∀ G, ∀ hg : IsGeneric (P.lift h) G, p ∈ G → hg.of_lift.point a :=
  atCondition_le_iff_point (S := P.lift h) (a := P.groundHom h a) hp

/-- A uniform assertion may be tested at the old extensions of precisely
those filters that are generic over the larger ground. -/
theorem forall_generic_lift_iff {P : ForcingPoset M.carrier} (h : M.carrier ⊆ N.carrier)
    (hp : p ∈ P.P) (ρ : ℕ → P.Name)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform R) :
    (∀ G, ∀ hg : IsGeneric P G, p ∈ G → R (M.extend P hg).carrier (fun i ↦ (ρ i).eval hg)) ↔
      ∀ G, ∀ hg : IsGeneric (P.lift h) G, p ∈ G →
        R (M.extend P hg.of_lift).carrier (fun i ↦ (ρ i).eval hg.of_lift) := by
  rw [← P.atCondition_le_boolean ρ hp R hR, atCondition_le_iff_lift h]
  exact forall₂_congr fun _ hg ↦ imp_congr_right fun _ ↦ P.point_boolean ρ R hR hg.of_lift

/-- The unconditional form, with the same ground and name environment. -/
theorem forall_generic_lift_iff_top {P : ForcingPoset M.carrier} (h : M.carrier ⊆ N.carrier)
    (ρ : ℕ → P.Name)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform R) :
    (∀ G, ∀ hg : IsGeneric P G, R (M.extend P hg).carrier (fun i ↦ (ρ i).eval hg)) ↔
      ∀ G, ∀ hg : IsGeneric (P.lift h) G,
        R (M.extend P hg.of_lift).carrier (fun i ↦ (ρ i).eval hg.of_lift) :=
  ⟨fun H _ hg ↦ H _ hg.of_lift, fun H G hg ↦
    (forall_generic_lift_iff h P.one_mem_P ρ hR).mpr (fun _ hg _ ↦ H _ hg) G hg hg.one_mem⟩

/-- Membership forced between two old names is absolute. -/
theorem Name.mem_lift_iff {P : ForcingPoset M.carrier} (σ τ : P.Name)
    (h : M.carrier ⊆ N.carrier) :
    (∀ G, ∀ hg : IsGeneric (P.lift h) G, (σ.lift h).eval hg ∈ (τ.lift h).eval hg) ↔
      ∀ G, ∀ hg : IsGeneric P G, σ.eval hg ∈ τ.eval hg :=
  (forall_generic_lift_iff_top h (Name.env [σ, τ])
    (R := fun _ _ e ↦ e 0 ∈ e 1) (.bounded (PureDelta0.mem 0 1))).symm

end ForcingPoset

end TopologyByExample.Forcing
