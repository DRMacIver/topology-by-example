/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeCover
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Pullback squares between coverings

A commuting square of coverings over a path connected source is a
pullback on points if it gives a bijection on a single fibre. Lifting
a path out of that fibre gives the required bijection everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology Set
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon

variable {A B X Y : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace X] [TopologicalSpace Y]
  {f : C(A, X)} {g : C(B, Y)} {l : C(X, Y)} {k : C(A, B)}
  (s : ∀ a, l (f a) = g (k a))

/-- The map between two fibres in a commuting square. -/
def fibreMap (b : B) : k ⁻¹' {b} → l ⁻¹' {g b} :=
  fun x ↦ ⟨f x, (s x).trans (congrArg g x.property)⟩

theorem fibreMap_path (hk : IsCoveringMap k) (hl : IsCoveringMap l)
    {b c : B} (p : Path b c) (a : k ⁻¹' {b}) :
    fibreMap s c (hk.monodromy (.mk p) a) =
      hl.monodromy (.mk (p.map g.continuous)) (fibreMap s b a) := by
  let F := hk.liftPath p.toContinuousMap a (p.source.trans a.property.symm)
  have he : l ∘ (f.comp F) = p.map g.continuous := by
    funext t
    exact (s (F t)).trans (congrArg g (congrFun (hk.liftPath_lifts ..) t))
  have hz : f.comp F 0 = (fibreMap s b a).val :=
    congrArg f (hk.liftPath_zero ..)
  exact Subtype.ext (hl.monodromy_eq_apply_one he hz).symm

theorem lifts_at [PathConnectedSpace B] (hk : IsCoveringMap k) (hl : IsCoveringMap l)
    (b : B) (hb : Bijective (fibreMap s b)) : Lifts f g l k := by
  have hall (c : B) : Bijective (fibreMap s c) := by
    let p := PathConnectedSpace.somePath b c
    have hk' := hk.monodromy_bijective (.mk p)
    have hl' := hl.monodromy_bijective (.mk (p.map g.continuous))
    have he : fibreMap s c ∘ hk.monodromy (.mk p) =
        hl.monodromy (.mk (p.map g.continuous)) ∘ fibreMap s b :=
      funext (fibreMap_path s hk hl p)
    constructor
    · intro u v h
      obtain ⟨a, rfl⟩ := hk'.2 u
      obtain ⟨a', rfl⟩ := hk'.2 v
      rw [fibreMap_path s hk hl, fibreMap_path s hk hl] at h
      rw [hb.1 (hl'.1 h)]
    intro x
    obtain ⟨a, ha⟩ := (hl'.comp hb).2 x
    exact ⟨_, (congrFun he a).trans ha⟩
  refine ⟨s, ?_, ?_⟩
  · intro x c h
    obtain ⟨a, ha⟩ := (hall c).2 ⟨x, h⟩
    exact ⟨a, congrArg Subtype.val ha, a.property⟩
  intro a a' h k'
  have hh : fibreMap s (k a') ⟨a, k'⟩ = fibreMap s (k a') ⟨a', rfl⟩ := Subtype.ext h
  exact congrArg Subtype.val ((hall _).1 hh)

end TopologyByExample.FiveLetters
