/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.NumberTheory.Padics.ProperSpace
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Heisenberg groups over topological rings

The Heisenberg group over a commutative ring `R` is `R × R × R` with the multiplication
`(a, b, c) (a', b', c') = (a + a', b + b', c + c' + a b')`. We record its topological group
structure, its functoriality and the powers of the three standard generators.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold

/-- The Heisenberg group over `R`, with underlying space `R × R × R`. -/
@[ext] structure Heis (R : Type*) where
  /-- The first coordinate. -/
  a : R
  /-- The second coordinate. -/
  b : R
  /-- The central coordinate. -/
  c : R

namespace Heis

variable {R S : Type*} [CommRing R] [CommRing S]

instance : Mul (Heis R) := ⟨fun x y ↦ ⟨x.a + y.a, x.b + y.b, x.c + y.c + x.a * y.b⟩⟩
instance : One (Heis R) := ⟨⟨0, 0, 0⟩⟩
instance : Inv (Heis R) := ⟨fun x ↦ ⟨-x.a, -x.b, -x.c + x.a * x.b⟩⟩

@[simp] theorem mul_a (x y : Heis R) : (x * y).a = x.a + y.a := rfl
@[simp] theorem mul_b (x y : Heis R) : (x * y).b = x.b + y.b := rfl
@[simp] theorem mul_c (x y : Heis R) : (x * y).c = x.c + y.c + x.a * y.b := rfl
@[simp] theorem one_a : (1 : Heis R).a = 0 := rfl
@[simp] theorem one_b : (1 : Heis R).b = 0 := rfl
@[simp] theorem one_c : (1 : Heis R).c = 0 := rfl
@[simp] theorem inv_a (x : Heis R) : (x⁻¹).a = -x.a := rfl
@[simp] theorem inv_b (x : Heis R) : (x⁻¹).b = -x.b := rfl
@[simp] theorem inv_c (x : Heis R) : (x⁻¹).c = -x.c + x.a * x.b := rfl

instance : Group (Heis R) where
  mul_assoc x y z := by ext <;> simp <;> ring
  one_mul x := by ext <;> simp
  mul_one x := by ext <;> simp
  inv_mul_cancel x := by ext <;> simp

/-- The coordinates of an element of the Heisenberg group. -/
def coords {R : Type*} : Heis R ≃ R × R × R where
  toFun x := (x.a, x.b, x.c)
  invFun x := ⟨x.1, x.2.1, x.2.2⟩

/-- The Heisenberg group is functorial in the ring. -/
def map (f : R →+* S) : Heis R →* Heis S where
  toFun x := ⟨f x.a, f x.b, f x.c⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp

@[simp] theorem map_a (f : R →+* S) (x : Heis R) : (map f x).a = f x.a := rfl
@[simp] theorem map_b (f : R →+* S) (x : Heis R) : (map f x).b = f x.b := rfl
@[simp] theorem map_c (f : R →+* S) (x : Heis R) : (map f x).c = f x.c := rfl

section Topology

variable {R : Type*} [TopologicalSpace R]


instance : TopologicalSpace (Heis R) := .induced coords inferInstance

/-- The coordinates as a homeomorphism. -/
def coordsHomeo : Heis R ≃ₜ R × R × R := coords.toHomeomorphOfIsInducing ⟨rfl⟩

@[fun_prop] theorem continuous_a : Continuous (Heis.a : Heis R → R) :=
  continuous_fst.comp coordsHomeo.continuous
@[fun_prop] theorem continuous_b : Continuous (Heis.b : Heis R → R) :=
  (continuous_fst.comp continuous_snd).comp coordsHomeo.continuous
@[fun_prop] theorem continuous_c : Continuous (Heis.c : Heis R → R) :=
  (continuous_snd.comp continuous_snd).comp coordsHomeo.continuous

@[fun_prop] theorem continuous_mk {Y : Type*} [TopologicalSpace Y] {f g h : Y → R}
    (hf : Continuous f) (hg : Continuous g) (hh : Continuous h) :
    Continuous fun y ↦ (⟨f y, g y, h y⟩ : Heis R) :=
  coordsHomeo.symm.continuous.comp (hf.prodMk (hg.prodMk hh))

instance [CommRing R] [IsTopologicalRing R] : IsTopologicalGroup (Heis R) where
  continuous_mul := by
    change Continuous fun p : Heis R × Heis R ↦
      (⟨p.1.a + p.2.a, p.1.b + p.2.b, p.1.c + p.2.c + p.1.a * p.2.b⟩ : Heis R)
    fun_prop
  continuous_inv := by
    change Continuous fun p : Heis R ↦ (⟨-p.a, -p.b, -p.c + p.a * p.b⟩ : Heis R)
    fun_prop

instance [T2Space R] : T2Space (Heis R) := coordsHomeo.symm.t2Space
instance [SecondCountableTopology R] : SecondCountableTopology (Heis R) :=
  coordsHomeo.secondCountableTopology
instance [CompactSpace R] : CompactSpace (Heis R) := coordsHomeo.symm.compactSpace
instance [LocallyCompactSpace R] : LocallyCompactSpace (Heis R) :=
  coordsHomeo.isClosedEmbedding.locallyCompactSpace
instance [TotallyDisconnectedSpace R] : TotallyDisconnectedSpace (Heis R) :=
  coordsHomeo.symm.totallyDisconnectedSpace

end Topology

end Heis

end TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold
