/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Surface
public import TopologyByExample.Spaces.FiveLetters.Stabilizer

/-!
# Transport on the ten factors

An action of the symmetric group on three letters gives an action
of the symmetric group on five letters on tuples indexed by the ten
triples. To move a component, move the triple and apply the change
of order to its entry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology

namespace TopologyByExample.FiveLetters

variable {A : Type} (f : Perm (Fin 3) →* Perm A)
  (g h : Perm Letter) (x : Triple → A)

/-- Move all ten entries according to a permutation of letters. -/
def transport (t : Triple) : A :=
  f (shuffle g ((blocks g).symm t)) (x ((blocks g).symm t))

theorem transport_apply (s : Triple) :
    transport f g x (blocks g s) = f (shuffle g s) (x s) := by
  rw [transport, Equiv.symm_apply_apply]

theorem transport_mul : transport f (g * h) x = transport f g (transport f h x) := by
  funext t
  obtain ⟨s, rfl⟩ := (blocks (g * h)).surjective t
  rw [transport_apply, shuffle_mul, map_mul, map_mul, Perm.mul_apply, Perm.mul_apply,
    transport_apply, transport_apply]

theorem transport_one : transport f 1 x = x := by
  funext s
  have he := transport_apply f 1 x s
  rw [map_one, shuffle_one, map_one] at he
  exact he

/-- The permutation action on tuples. -/
def tuple : Perm Letter →* Perm (Triple → A) :=
  permutations (transport f) (transport_one f) (transport_mul f)

theorem tuple_apply (s : Triple) :
    tuple f g x (blocks g s) = f (shuffle g s) (x s) := transport_apply _ _ _ _

theorem tuple_continuous [TopologicalSpace A] (hf : ∀ u, Continuous (f u)) :
    Continuous (tuple f g) := continuous_pi fun t ↦
  (hf (shuffle g ((blocks g).symm t))).comp (continuous_apply _)

variable {N : Type} [Group N] (p : Perm (Fin 3) →* MulAut N)

/-- A tuple of group elements is transported by a group automorphism. -/
def tupleAut : Perm Letter →* MulAut (Triple → N) where
  toFun u :=
    { toEquiv := tuple ((MulAut.toPerm N).comp p) u
      map_mul' := by
        intro a b
        funext t
        let s := (blocks u).symm t
        exact map_mul (p (shuffle u s)) (a s) (b s) }
  map_one' := by
    apply MulEquiv.ext
    intro a
    exact congrArg (fun k : Perm (Triple → N) ↦ k a)
      (map_one (tuple ((MulAut.toPerm N).comp p)))
  map_mul' u v := by
    apply MulEquiv.ext
    intro a
    exact congrArg (fun k : Perm (Triple → N) ↦ k a)
      (map_mul (tuple ((MulAut.toPerm N).comp p)) u v)

theorem tupleAut_apply (a : Triple → N) (s : Triple) :
    tupleAut p g a (blocks g s) = p (shuffle g s) (a s) :=
  tuple_apply ((MulAut.toPerm N).comp p) g a s

theorem tupleAut_single (s : Triple) (n : N) :
    tupleAut p g (Pi.mulSingle s n) = Pi.mulSingle (blocks g s) (p (shuffle g s) n) := by
  funext t
  obtain ⟨u, rfl⟩ := (blocks g).surjective t
  rw [tupleAut_apply]
  by_cases h : u = s
  · subst u
    rw [Pi.mulSingle_eq_same, Pi.mulSingle_eq_same]
  rw [Pi.mulSingle_eq_of_ne h, Pi.mulSingle_eq_of_ne ((blocks g).injective.ne h), map_one]

end TopologyByExample.FiveLetters
