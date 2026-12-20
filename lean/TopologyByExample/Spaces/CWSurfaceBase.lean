/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeamBase
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# Two finite orders for surfaces assembled from six squares

At each end of a double mapping cylinder take the theta graph. For each edge,
the other two edges form a circle. Join corresponding circles across the
cylinder, reversing the vertices in just the first gluing in the twisted case.
The resulting order has four vertices, twelve edges and six faces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample.CWSurface

open FinitePoset FinitePoset.DoubleCylinder FinitePoset.Pi1Cert.Examples

/-- Two vertices below three parallel edges. -/
def theta : Code := ⟨[1, 2, 7, 11, 19], by decide +kernel⟩

/-- Face order of the theta graph. -/
abbrev Θ := theta.Space

/-- Face order of a two-edge circle. -/
abbrev F := circle4Code.Space

/-- Three disjoint copies of the face order of a circle. -/
def seams : Code :=
  ⟨[1, 2, 7, 11, 16, 32, 112, 176, 256, 512, 1792, 2816], by decide +kernel⟩

/-- The common source of the two gluing maps. -/
abbrev A := seams.Space

/-- Include the circle indexed by the omitted edge. -/
def copy (j : Fin 3) : F ↪o A where
  toFun x := ⟨4 * j.val + x.val, (show ∀ i : Fin 3, ∀ a : F, 4 * i.val + a.val < seams.n
    by decide +kernel) j x⟩
  inj' x y h := Code.Space.ext (Nat.add_left_cancel (congrArg Code.Space.val h))
  map_rel_iff' := by decide +revert +kernel

/-- At the first end, circle j visits the next two edges in cyclic order. -/
def f : A →o Θ :=
  let idx (x : A) := [0, 1, 3, 4, 0, 1, 4, 2, 0, 1, 2, 3].getD x.val 0
  let m (x : A) : Θ := ⟨idx x, (show ∀ a, idx a < theta.n by decide +kernel) x⟩
  ⟨m, by unfold Monotone; decide +kernel⟩

/-- The second end has an optional vertex swap on the first circle only. -/
def g (twisted : Bool) : A →o Θ :=
  if twisted then
    let idx (x : A) := [1, 0, 3, 4, 0, 1, 4, 2, 0, 1, 2, 3].getD x.val 0
    let m (x : A) : Θ := ⟨idx x, (show ∀ a, idx a < theta.n by decide +kernel) x⟩
    ⟨m, by unfold Monotone; decide +kernel⟩
  else f

/-- The two theta graphs, the joining edges and the square faces. -/
abbrev Model (twisted : Bool) := DoubleCylinder f (g twisted)

variable (twisted : Bool)

/-- Read a label as a target or source point. -/
def decode (k : Fin 22) : Model twisted :=
  if h : k.val < 5 then left ⟨k.val, h⟩
  else if h' : k.val < 10 then right ⟨k.val - 5, show k.val - 5 < 5 by omega⟩
  else mid ⟨k.val - 10, show k.val - 10 < 12 by omega⟩

/-- Concatenate the labels of the two targets and the source. -/
def encode : Model twisted → Fin 22
  | left x => ⟨x.val, Nat.lt_trans (show x.val < 5 from x.lt) (by decide)⟩
  | right x => ⟨5 + x.val, by have : x.val < 5 := x.lt; omega⟩
  | mid x => ⟨10 + x.val, by have : x.val < 12 := x.lt; omega⟩

/-- The two successive blocks of five points are the targets. The last twelve
points are the three circles, numbered in blocks of four. -/
def number : Fin 22 ≃ Model twisted where
  toFun := decode twisted
  invFun := encode twisted
  left_inv := by intro k; unfold decode; split_ifs <;> apply Fin.ext <;> simp [encode] <;> omega
  right_inv := by
    rintro (x | x | x)
    · simp [decode, encode, show x.val < 5 from x.lt]
    · have : x.val < 5 := x.lt
      simp [decode, encode, show 5 + x.val < 10 by omega]
    · simp [decode, encode, show ¬10 + x.val < 5 by omega]

instance : Fintype (Model twisted) := Fintype.ofEquiv _ (number twisted)

instance : DecidableEq (Model twisted) := fun x y ↦
  decidable_of_iff ((number twisted).symm x = (number twisted).symm y)
    (number twisted).symm.injective.eq_iff

instance : DecidableLE (Model twisted) := by
  rintro (x | x | x) (y | y | y) <;>
    change Decidable (rel _ _) <;> simp only [rel] <;> infer_instance

/-- Every edge meets both vertices of the theta graph. -/
theorem thetaConnected : PathConnectedSpace Θ :=
  Pi1Cert.pathConnectedSpace ⟨0, [0, 2, 0, 0, 0], [0, 2, 1, 1, 1]⟩ (by decide +kernel)

/-- The common circles join the two connected targets. -/
theorem modelConnected : PathConnectedSpace (Model twisted) := by
  have := thetaConnected
  have : Nonempty A := ⟨⟨0, by decide⟩⟩
  exact DoubleCylinder.connected _ _

/-- The geometric realisation of the chains. -/
abbrev Space := McCord.Realization (Model twisted)

/-- McCord's comparison from the surface to the finite order. -/
noncomputable def comparison : WeakComparison (Space twisted) (WithUpperSet (Model twisted)) :=
  McCord.Realization.weakComparison

/-- The upper-set topology on the order is the cylinder topology. -/
noncomputable def upper : WeakComparison (WithUpperSet (Model twisted)) (Model twisted) :=
  WeakComparison.ofHomeomorph IsUpperSet.WithUpperSetHomeomorph

end TopologyByExample.CWSurface
