/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Poset
public import TopologyByExample.Forcing.Cichon.Localization.Evaluation
public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import TopologyByExample.Forcing.Cichon.Reflection.Hull

/-!
# Boolean evaluations over the collapse of a positive cone

A generic for the collapsed poset selects positive elements of the original
algebra in the elementary hull. An ordinary Boolean evaluation extending
those choices will serve to read all the names in the hull.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Preparation Filter

/-- The internal order and top element are obtained by the same collapse
as the set of conditions. -/
def Restriction (s : Hull.{u}) (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (Q : ForcingPoset s.model.carrier) : Prop :=
  Q.P = s.π P.P ∧ Q.le = s.π P.le ∧ Q.one = s.π P.one

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- A positive Boolean element as a condition of the coded poset. -/
def code (q : BooleanForcing.Positive B) : ZFSet.{u} := preorderCode (OrderDual.toDual q)

theorem code_injective : Function.Injective (@code B _) :=
  preorderCode_injective.comp OrderDual.toDual.injective

/-- A fixed injective parameterization of real names by sets. -/
def nameCode (B : Type u) [CompleteBooleanAlgebra B] : RealName B ↪ ZFSet.{u} :=
  ⟨preorderCode, preorderCode_injective⟩

variable [Nontrivial B]

theorem code_mem (q : BooleanForcing.Positive B) : code q ∈ (BooleanForcing.poset B).P :=
  preorderCode_mem_preorderConditions _

theorem code_le {q r : BooleanForcing.Positive B} :
    (BooleanForcing.poset B).Le (code q) (code r) ↔ BooleanForcing.val q ≤ BooleanForcing.val r :=
  univPosetOfPreorder_le_iff (a := OrderDual.toDual q) (b := OrderDual.toDual r)

theorem lift_code {s : Hull.{u}} {P : ForcingPoset s.model.carrier}
    (hr : Restriction s (BooleanForcing.poset B) P) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    ∃ q : BooleanForcing.Positive B, code q ∈ s.carrier ∧ s.π (code q) = p := by
  rw [hr.1] at hp
  obtain ⟨a, ha, h, he⟩ := s.mem.mp hp
  obtain ⟨q, rfl⟩ :=
    (mem_preorderConditions (P := (BooleanForcing.Positive B)ᵒᵈ)).mp h
  exact ⟨OrderDual.ofDual q, ha, he⟩

theorem restrict_code_le {s : Hull.{u}} {P : ForcingPoset s.model.carrier}
    (hr : Restriction s (BooleanForcing.poset B) P) {q r : BooleanForcing.Positive B}
    (hq : code q ∈ s.carrier) (hr' : code r ∈ s.carrier) :
    P.Le (s.π (code q)) (s.π (code r)) ↔ BooleanForcing.val q ≤ BooleanForcing.val r := by
  rw [ForcingPoset.Le, hr.2.1, s.pair_iff hq hr']
  exact code_le

/-- The data for evaluating the ambient algebra over one generic extension
of the collapsed hull. -/
structure Frame (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] where
  /-- Ground parameters. -/
  s : Hull.{u}
  /-- Poset in the collapsed hull. -/
  P : ForcingPoset s.model.carrier
  /-- This is the collapse of the positive cone. -/
  restrict : Restriction s (BooleanForcing.poset B) P
  /-- The poset is ccc internally. -/
  ccc : HasCCC s.model.carrier P
  /-- The actual generic filter. -/
  G : Set ZFSet.{u}
  /-- Genericity over the collapsed ground. -/
  generic : IsGeneric P G
  /-- A two-valued point on the ambient algebra. -/
  w : Point B
  /-- The point accepts all the conditions selected by the generic. -/
  extendsGeneric : ∀ q : BooleanForcing.Positive B, code q ∈ s.carrier →
    s.π (code q) ∈ G → w (BooleanForcing.val q)

/-- The transitive extension determined by the generic. -/
def Frame.N (t : Frame B) : Set ZFSet.{u} := (t.s.model.extend t.P t.generic).carrier

instance (t : Frame B) : TransitiveModel t.N := (t.s.model.extend t.P t.generic).model

/-- The elementary hull contains the chosen code of this name. -/
def Frame.visible (t : Frame B) (x : RealName B) : Prop := nameCode B x ∈ t.s.carrier

/-- Evaluate on every frame over sufficiently closed hulls. -/
def frames (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] : Filter (Frame B) :=
  Filter.comap Frame.s hulls

instance : CountableInterFilter (frames B) :=
  inferInstanceAs (CountableInterFilter (Filter.comap (Frame.s (B := B)) hulls))

theorem eventually_frame {p : Hull.{u} → Prop} (h : ∀ᶠ s in hulls, p s) :
    ∀ᶠ t in frames B, p t.s := h.comap Frame.s

theorem Frame.lift {t : Frame B} {p : ZFSet.{u}} (hp : p ∈ t.P.P) :
    ∃ q : BooleanForcing.Positive B, code q ∈ t.s.carrier ∧ t.s.π (code q) = p :=
  lift_code t.restrict hp

end TopologyByExample.Forcing.Reflection
