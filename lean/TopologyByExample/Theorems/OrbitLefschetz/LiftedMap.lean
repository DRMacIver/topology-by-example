/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Simplices

/-!
# Computing the descended map on singular simplices

An equivariant lift gives a twisted map on the singular resolution.
On passing to orbits the resulting chain map is exactly pushforward
by the original continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz (Simplex)
open CWComplexes CWComplexes.CyclicChains

variable {G X U : Type} [Group G] [TopologicalSpace X] [TopologicalSpace U]
  [MulAction G U] [ContinuousConstSMul G U] [ContractibleSpace U] {p : U → X}
  (hp : IsQuotientCoveringMap p G) {φ : G →* G} (L : C(U, U))
  (he : ∀ (g : G) z, L (g • z) = φ g • L z)
  (f : C(X, X)) (hf : ∀ z, p (L z) = f (p z))

/-- The map on the resolution induced by an equivariant lift. -/
def lifted (he : ∀ (g : G) z, L (g • z) = φ g • L z) :
    Lift (singular hp) (singular hp) φ where
  app := concreteMapChain ℤ L
  aug := by
    suffices (augmentation (Simplex U 0)).comp (concreteMapChain ℤ L 0) =
        augmentation (Simplex U 0) from DFunLike.congr_fun this
    apply on_atoms
    intro s
    rw [augmentation_eq, LinearMap.comp_apply, aug_atom, atom, concreteMapChain_single]
    exact aug_atom _
  comm n := DFunLike.congr_fun (concreteBoundary_comp_mapChain ℤ L n)
  equiv n g := by
    suffices (concreteMapChain ℤ L n).comp (translate g) =
        (translate (φ g)).comp (concreteMapChain ℤ L n) from DFunLike.congr_fun this
    apply on_atoms
    intro s
    rw [LinearMap.comp_apply, LinearMap.comp_apply, translate_eq_push, translate_eq_push,
      push_atom, atom, atom, concreteMapChain_single, concreteMapChain_single]
    change atom _ = push _ (atom _)
    rw [push_atom]
    exact congrArg atom (ContinuousMap.ext fun z ↦ he g (s z))

include hf in
theorem lifted_down (n) : (lifted hp L he).down n = concreteMapChain ℚ f n := by
  apply ((singular hp).π n).ext
  intro z
  rw [Lift.down_put]
  change ConcreteChain ℤ U n at z
  change (simplices hp n).put (concreteMapChain ℤ L n z) =
    concreteMapChain ℚ f n ((simplices hp n).put z)
  induction z using chain_induction with
  | zero => simp only [map_zero]
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | term a k =>
    have h : (simplices hp n).label (L.comp a) = f.comp ((simplices hp n).label a) :=
      ContinuousMap.ext fun t ↦ hf (a t)
    have hm : concreteMapChain ℤ L n (atom a) = atom (L.comp a) :=
      concreteMapChain_single _ _ _ _ _
    simp only [map_zsmul, hm, Projection.put_atom, h, concreteMapChain_single]

end TopologyByExample.OrbitLefschetz
