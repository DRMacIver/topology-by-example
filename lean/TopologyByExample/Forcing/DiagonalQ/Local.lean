/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.MartinAxiom.Centred
public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.QSetIteration.Step

/-!
# Permutations of labels and Cohen stages

The finite subsets of ω act on the labels at each stage. Each label has
an open stabiliser. At Cohen stages the action on one bit reverses its
value. The centred and linked colourings will preserve a Souslin tree
and the escaping sequence respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Hechler

/-- A group action on the labels in which each label has an open stabilizer. -/
structure Perm (W Γ π : ZFSet.{u}) : Prop where
  func : ∀ g ∈ Γ, ZFSet.IsFunc W W (apply π g)
  id : ∀ i ∈ W, apply (apply π ∅) i = i
  mul : ∀ g ∈ Γ, ∀ h ∈ Γ, ∀ i ∈ W, apply (apply π g) (apply (apply π h) i) =
    apply (apply π (Orbit.add g h)) i
  fixed : ∀ i ∈ W, ∃ m ∈ ZFSet.omega, ∀ g ∈ Γ, g ∩ m = ∅ → apply (apply π g) i = i

/-- An iterand with a centred decomposition and a linking witness for escape. -/
structure Local (V : Set ZFSet.{u}) [TransitiveModel V] (d : EscapeData.{u})
    (W R : ZFSet.{u}) : Prop where
  pre : IsPre W R
  centred : ∀ Q : ForcingPoset V, Q.P = W → Q.le = R → IsSigmaCentredIn V Q
  linked : ∃ c ∈ V, ∃ e ∈ V, Linked d R c e

/-- A coded Cohen order with a permutation action and a table of bit decisions. -/
structure Cohen (M : CTM.{u}) (d : EscapeData.{u}) (R π b : ZFSet.{u}) : Prop where
  mem : R ∈ M.carrier
  table : π ∈ M.carrier
  bits : b ∈ M.carrier
  perm : Perm (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega) π
  mono : ∀ g ∈ finSubsetsIn M.carrier ZFSet.omega, ∀ i ∈ aleph1In M.carrier,
    ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ R →
      ZFSet.pair (apply (apply π g) i) (apply (apply π g) j) ∈ R
  localOrder : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V →
    aleph1In V = aleph1In M.carrier → Local V d (aleph1In M.carrier) R
  flip : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V →
    ∀ H, IsGenericSet V (aleph1In M.carrier) R H → ∀ n ∈ ZFSet.omega,
      (∃ i ∈ H, i ∈ apply b n) ↔ ¬ ∃ i ∈ H, apply (apply π {n}) i ∈ apply b n

end TopologyByExample.Forcing.DiagonalQ
