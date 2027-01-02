/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetOperations

/-!
# Elements and internal subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

variable {M : MembershipModel.{u}} {A B : M.Domain}

/-- A point with evidence that it belongs to the indicated set. -/
abbrev Elem (A : M.Domain) := {x : M.Domain // x ∈ A}

/-- A subset represented by an actual element of the model. -/
structure Part (A : M.Domain) where
  /-- The set of the model representing this subset. -/
  val : M.Domain
  /-- Every member belongs to the ambient set. -/
  sub : val ⊆ A

namespace Part

instance : Membership (Elem A) (Part A) := ⟨fun U x => x.val ∈ U.val⟩
instance : HasSubset (Part A) := ⟨fun U V => ∀ x : Elem A, x ∈ U → x ∈ V⟩

theorem subset_iff {U V : Part A} : U ⊆ V ↔ U.val ⊆ V.val :=
  ⟨fun h x hx => h ⟨x, U.sub x hx⟩ hx, fun h x hx => h x.val hx⟩

theorem ext [M.Has .extensionality] {U V : Part A} (h : ∀ x : Elem A, x ∈ U ↔ x ∈ V) :
    U = V := by
  have e : U.val = V.val := eq_of_subsets
    (subset_iff.mp fun x => (h x).mp) (subset_iff.mp fun x => (h x).mpr)
  cases U
  cases V
  cases e
  rfl

/-- Regard a subset as a subset of a larger set. -/
def widen (U : Part A) (h : A ⊆ B) : Part B := ⟨U.val, subset_trans U.sub h⟩

/-- The entire set, considered as a subset of itself. -/
def full (A : M.Domain) : Part A := ⟨A, subset_refl A⟩

@[simp] theorem mem_full (x : Elem A) : x ∈ full A := x.property

variable [M.Has .separation]

/-- Bounded comprehension with a checked first-order definition. -/
def collect (A : M.Domain) (P : M.Domain → Prop) (hd : M.ClassDef P := by set_definable) :
    Part A := ⟨M.cut A P hd, cut_subset A P hd⟩

@[simp] theorem mem_collect {P : M.Domain → Prop} {hd : M.ClassDef P} (x : Elem A) :
    x ∈ collect A P hd ↔ P x.val :=
  (mem_cut (hd := hd)).trans ⟨And.right, fun h => ⟨x.property, h⟩⟩

instance : Inter (Part A) := ⟨fun U V => collect A fun x => x ∈ U.val ∧ x ∈ V.val⟩
instance : Union (Part A) := ⟨fun U V => collect A fun x => x ∈ U.val ∨ x ∈ V.val⟩
instance : SDiff (Part A) := ⟨fun U V => collect A fun x => x ∈ U.val ∧ x ∉ V.val⟩

@[simp] theorem mem_inter {U V : Part A} {x : Elem A} :
    x ∈ U ∩ V ↔ x ∈ U ∧ x ∈ V := mem_collect x

@[simp] theorem mem_union {U V : Part A} {x : Elem A} :
    x ∈ U ∪ V ↔ x ∈ U ∨ x ∈ V := mem_collect x

@[simp] theorem mem_sdiff {U V : Part A} {x : Elem A} :
    x ∈ U \ V ↔ x ∈ U ∧ x ∉ V := mem_collect x

/-- Intersect with a smaller ambient set. -/
def restrict (U : Part A) (B : Part A) : Part B.val := collect B.val fun x => x ∈ U.val

@[simp] theorem mem_restrict {U B : Part A} {x : Elem B.val} :
    x ∈ U.restrict B ↔ (⟨x.val, B.sub _ x.property⟩ : Elem A) ∈ U := mem_collect x

end Part

end TopologyByExample.Foundations
