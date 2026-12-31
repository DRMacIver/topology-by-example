/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Local
public import TopologyByExample.Forcing.FreeHechler.Bit

/-!
# Families of presentations for paired finite support iterations

To support paired generic filters, a family of iterands needs four facts. The
presentations are uniformly definable. Each order has two incompatible conditions.
Stems belong to the ground model. Finally, two presentations related by an elementary
bridge have compatible projections. These data are local to the iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Elementary TreePoset Hechler

/-- The two orders admit paired extensions agreeing on `K`. Any condition may be
prescribed on the left. A condition with matching stems may be prescribed on both sides. -/
@[expose] def JointProjection (V W : Set ZFSet.{u}) [TransitiveModel V]
    (R R' K z z' : ZFSet.{u}) : Prop :=
  ∃ C, Pairing.Projects V (aleph1In V) R R' (K ∩ aleph1In V) C ∧
    Pairing.Projects W (aleph1In V) R' R (K ∩ aleph1In V) (flip C) ∧
    (∀ i ∈ aleph1In V, ∃ j ∈ aleph1In V, C i j) ∧
    ∀ i s, HasStem V z i s → HasStem W z' i s → C i i

/-- A family of codes for orders to which the paired generic construction applies. -/
structure PresentationFamily where
  /-- What a code asserts about the order `R`. -/
  holds : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop
  /-- The relation is uniform in the model, so names for the codes can be chosen together. -/
  uniform : Uniform fun V _ ρ ↦ holds V (ρ 1) (ρ 0)
  /-- The order supplies a fresh bit. -/
  incompatible : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R z}, holds V R z →
    ∃ i ∈ aleph1In V, HasIncompatible (aleph1In V) (fun k j ↦ ZFSet.pair k j ∈ R) i
  /-- Every stem belongs to any model with the same first uncountable ordinal. -/
  stem : ∀ {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U] {R z i},
    holds V R z → aleph1In V = aleph1In U → i ∈ aleph1In V → ∃ s ∈ U, HasStem V z i s
  /-- The common countable information can be preserved when extending the two filters. -/
  projects : ∀ {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ K R R' z}
    (b : ElemBridge V W θ K), CountableElemModel V θ K → aleph1In V = aleph1In W →
    b.map (aleph1In V) = aleph1In W → (∀ x ∈ K ∩ aleph1In V, b.map x = x) →
    (∀ x ∈ Hechler.FS, b.map x = x) → R ∈ V → R' ∈ W →
    IsPre (aleph1In V) R → IsPre (aleph1In V) R' → z ∈ K →
    holds V R z → holds W R' (b.map z) → JointProjection V W R R' K z (b.map z)

/-- Copies of the free set orders and of Hechler forcing. -/
@[expose] def freeHechler : PresentationFamily.{u} where
  holds := Presentation
  uniform := uniform_presentation
  incompatible := Presentation.hasIncompatible
  stem := Presentation.exists_stem
  projects := Presentation.exists_projects

end TopologyByExample.Forcing.Book
