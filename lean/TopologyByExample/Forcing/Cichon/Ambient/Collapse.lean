/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Check
public import TopologyByExample.Forcing.Cichon.Ambient.Formula
public import TopologyByExample.Forcing.Cichon.Reflection.Frame

/-!
# Forcing commutes with elementary collapse

The statement holds for any forcing and every elementary hull containing
the order data and the displayed arguments. There is no chain condition
or countable closure assumption on the order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

/-- An elementary collapse preserves predicates expressed uniformly across
transitive models, evaluated on visible assignments. -/
theorem Hull.expresses (s : Hull.{u})
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (h : Expresses R)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ s.carrier) :
    R s.model.carrier (s.π ∘ ρ) ↔ R Set.univ ρ := by
  obtain ⟨φ, hf⟩ := h
  exact (hf s.model.carrier _ (fun i => s.mem_model (hρ i)) trivial).symm.trans
    ((s.realize φ ρ hρ).trans (hf Set.univ ρ (fun _ => Set.mem_univ _) trivial))

/-- Being a name is absolute for a visible poset and a visible set. -/
theorem Hull.isName_iff (s : Hull.{u}) {X x : ZFSet.{u}}
    (hX : X ∈ s.carrier) (hx : x ∈ s.carrier) :
    IsName (s.π X) (s.π x) ↔ IsName X x :=
  s.expresses (Expresses.isName 0 1) (envCons X fun _ => x)
    (by rintro (_ | _) <;> [exact hX; exact hx])

namespace Restriction

variable {s : Hull.{u}} {P : ForcingPoset (Set.univ : Set ZFSet.{u})}
    {Q : ForcingPoset s.model.carrier} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}

/-- The original weak forcing relation at any condition is preserved
and reflected by the collapse. -/
theorem forces_iff (h : Restriction s P Q) (hP : P.P ∈ s.carrier)
    (hle : P.le ∈ s.carrier) (φ : ZFFormula) (hp : p ∈ s.carrier)
    (hρ : ∀ i, ρ i ∈ s.carrier) :
    Forces Q φ (s.π p) (s.π ∘ ρ) ↔ Forces P φ p ρ := by
  rw [← uniformForces_iff_forces Q φ (ρ := s.π ∘ ρ) (s.mem_model hp) (fun i => s.mem_model (hρ i)),
    ← uniformForces_iff_forces P φ (Set.mem_univ p) (fun i => Set.mem_univ (ρ i)),
    h.1, h.2.1]
  exact s.expresses (Expresses.uniformForces φ 0 1 2 (· + 3))
    (envCons P.P (envCons P.le (envCons p ρ)))
    (by rintro (_ | _ | _ | i) <;> [exact hP; exact hle; exact hp; exact hρ i])

/-- Forcing a statement with canonical names as parameters. -/
theorem forces_check_iff (h : Restriction s P Q) (hP : P.P ∈ s.carrier)
    (hle : P.le ∈ s.carrier) (ho : P.one ∈ s.carrier) (φ : ZFFormula)
    (hp : p ∈ s.carrier) (hρ : ∀ i, ρ i ∈ s.carrier) :
    Forces Q φ (s.π p) (check Q.one ∘ s.π ∘ ρ) ↔ Forces P φ p (check P.one ∘ ρ) := by
  have he : check Q.one ∘ s.π ∘ ρ = s.π ∘ (check P.one ∘ ρ) := by
    rw [h.2.2]
    exact funext fun i => (s.collapse_check ho (hρ i)).symm
  rw [he]
  exact h.forces_iff hP hle φ hp (fun i => s.check_mem ho (hρ i))

/-- In particular the weakest condition forces a statement with
ground-model parameters exactly when its collapse does. -/
theorem forces_top_iff (h : Restriction s P Q) (hP : P.P ∈ s.carrier)
    (hle : P.le ∈ s.carrier) (ho : P.one ∈ s.carrier) (φ : ZFFormula)
    (hρ : ∀ i, ρ i ∈ s.carrier) :
    Forces Q φ Q.one (check Q.one ∘ s.π ∘ ρ) ↔ Forces P φ P.one (check P.one ∘ ρ) := by
  have he := h.forces_check_iff hP hle ho φ ho hρ
  rwa [← h.2.2] at he

end Restriction

end TopologyByExample.Forcing.Reflection
