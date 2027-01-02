/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Images

/-!
# Counting sets with possibly many codes

A point may have several codes. If a selector exists for the
appropriate domain and codomain, such a coding gives an injection.
In particular natural number codes need no axiom of choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B w : M.Domain}

theorem SelectsOn.injection (h : M.SelectsOn A B) (R : M.Domain → M.Domain → Prop)
    (ht : ∀ x ∈ A, ∃ y ∈ B, R x y)
    (hi : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ B, R x z → R y z → x = y)
    (hd : M.RelDef R := by set_definable) : M.BoundedBy A B := by
  obtain ⟨f, hf, e⟩ := h.graph ht hd
  exact Injects.bound (f := f) ⟨hf, fun x hx y hy z hz a b =>
    hi x hx y hy z hz (e _ hx _ a) (e _ hy _ b)⟩

theorem Naturals.countable_of_codes (hw : M.Naturals w) (A : M.Domain)
    (R : M.Domain → M.Domain → Prop) (ht : ∀ x ∈ A, ∃ y ∈ w, R x y)
    (hi : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ w, R x z → R y z → x = y)
    (hd : M.RelDef R := by set_definable) : M.BoundedBy A w :=
  ((BoundedBy.of_subset (subset_refl w)).selects hw A).injection R ht hi hd

end TopologyByExample.Forcing.MembershipModel
