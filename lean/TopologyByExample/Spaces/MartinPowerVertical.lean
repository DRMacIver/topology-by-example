/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerMaps
public import TopologyByExample.Spaces.SplitPowerClopen

/-!
# Vertical homeomorphisms over a fixed projection

Keep the first coordinate fixed. This makes it possible to
adjust the other coordinates independently, each depending only
on the original value of the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

variable {M X L J : Type} [TopologicalSpace M] [TopologicalSpace X] (T : Tests M L)
  {S : Tests X J} (c : Control S)

/-- Read both sets of binary coordinates on the product. -/
def productTests : Tests (M × X) (L ⊕ J) where
  read p := Sum.elim (T.read p.1) (S.read p.2)
  continuous := continuous_pi <| Sum.rec
    (fun l ↦ (T.at_bit l).comp continuous_fst)
    (fun j ↦ (S.at_bit j).comp continuous_snd)
  injective := fun _ _ h ↦ Prod.ext
    (T.injective (funext fun l ↦ congrFun h (.inl l)))
    (S.injective (funext fun j ↦ congrFun h (.inr j)))

/-- A vertical move preserves the first coordinate and membership
of the second in the given set of movable points. -/
def vertical : Gauge (M × X) (L ⊕ J) where
  tests := productTests (S := S) T
  time := Sum.elim (fun _ ↦ 0) c.time
  allowed f := ∀ p, (f p).1 = p.1 ∧ ((f p).2 ∈ c.H ↔ p.2 ∈ c.H)
  start _ := ⟨rfl, Iff.rfl⟩
  reverse f hf p := by
    have h := hf (f.symm p)
    rw [Homeomorph.apply_symm_apply] at h
    exact ⟨h.1.symm, h.2.symm⟩

namespace Vertical

variable {T c}

theorem fst (f : (vertical T c).Move) (p : M × X) : (f.map p).1 = p.1 :=
  (f.valid p).1

theorem core (f : (vertical T c).Move) (p : M × X) : (f.map p).2 ∈ c.H ↔ p.2 ∈ c.H :=
  (f.valid p).2

theorem agree {n : ℕ} {f g : (vertical T c).Move}
    (h : ∀ j, c.time j < n → ∀ p, S.read (f.map p).2 j = S.read (g.map p).2 j)
    (h' : ∀ j, c.time j < n → ∀ p, S.read (f.map.symm p).2 j = S.read (g.map.symm p).2 j) :
    (vertical T c).Agree n f g := by
  constructor
  · rintro (l | j) hj p
    · exact congrArg (fun m ↦ T.read m l) ((fst f p).trans (fst g p).symm)
    exact h j hj p
  rintro (l | j) hj p
  · exact congrArg (fun m ↦ T.read m l) ((fst f.inv p).trans (fst g.inv p).symm)
  exact h' j hj p

end Vertical

end TopologyByExample.MartinPower
