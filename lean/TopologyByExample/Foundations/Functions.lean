/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Sets
public import TopologyByExample.Forcing.Logic.Graphs

/-!
# Maps given by internal graphs

An ordinary Lean function on the points need not be represented. Use
`Map.ofRelation` to build a graph. Evaluation of existing graphs requires
no closure hypotheses. Images and preimages use Separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

variable {M : MembershipModel.{u}} {A B C : M.Domain}

/-- A map whose graph belongs to the model. No topology is required. -/
structure Map (A B : M.Domain) where
  /-- Internal set of ordered pairs. -/
  graph : M.Domain
  /-- The graph has domain A and values in B. -/
  valid : M.Maps A B graph

namespace Map

/-- Evaluate at a point in the domain. -/
def eval (f : Map A B) (x : Elem A) : Elem B :=
  ⟨f.valid.get x.property, f.valid.get_mem x.property⟩

instance : CoeFun (Map A B) (fun _ => Elem A → Elem B) := ⟨eval⟩

theorem edge (f : Map A B) (x : Elem A) : M.Edge f.graph x.val (f x).val :=
  f.valid.edge x.property

/-- Onto the specified internal codomain. -/
def Surjective (f : Map A B) : Prop := ∀ y : Elem B, ∃ x : Elem A, f x = y

/-- Injective on the specified internal domain. -/
def Injective (f : Map A B) : Prop := ∀ ⦃x y : Elem A⦄, f x = f y → x = y

/-- Inverse image by Separation on the domain. -/
def preimage [M.Has .separation] (f : Map A B) (U : Part B) : Part A :=
  Part.collect A fun x => ∃ y ∈ U.val, M.Edge f.graph x y

/-- Direct image by Separation on the codomain. -/
def image [M.Has .separation] (f : Map A B) (U : Part A) : Part B :=
  Part.collect B fun y => ∃ x ∈ U.val, M.Edge f.graph x y

/-- Range within a known bound. -/
def range [M.Has .separation] (f : Map A B) : Part B := f.image (Part.full A)

variable [M.Has .extensionality] [M.Has .pairing]

theorem edge_iff (f : Map A B) (x : Elem A) {y : M.Domain} :
    M.Edge f.graph x.val y ↔ y = (f x).val := f.valid.edge_iff_eq x.property

theorem ext {f g : Map A B} (h : ∀ x : Elem A, f x = g x) : f = g := by
  have e : f.graph = g.graph := f.valid.ext g.valid fun x hx y hy =>
    (g.edge_iff ⟨x, hx⟩).mpr (((f.edge_iff ⟨x, hx⟩).mp hy).trans
      (congrArg Subtype.val (h ⟨x, hx⟩)))
  cases f
  cases g
  cases e
  rfl

variable [M.Has .separation]

@[simp] theorem mem_preimage (f : Map A B) (U : Part B) (x : Elem A) :
    x ∈ f.preimage U ↔ f x ∈ U := by
  unfold preimage
  rw [Part.mem_collect]
  constructor
  · rintro ⟨y, hy, he⟩
    rw [(f.edge_iff x).mp he] at hy
    exact hy
  · exact fun h => ⟨_, h, f.edge x⟩

@[simp] theorem mem_image (f : Map A B) (U : Part A) (y : Elem B) :
    y ∈ f.image U ↔ ∃ x : Elem A, x ∈ U ∧ f x = y := by
  unfold image
  rw [Part.mem_collect]
  constructor
  · rintro ⟨x, hx, he⟩
    exact ⟨⟨x, U.sub _ hx⟩, hx,
      Subtype.ext (f.valid.unique (f.valid.edge (U.sub _ hx)) he)⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨_, hx, f.edge x⟩

theorem preimage_mono (f : Map A B) {U V : Part B} (h : U ⊆ V) :
    f.preimage U ⊆ f.preimage V := fun x hx =>
  (f.mem_preimage V x).mpr (h _ ((f.mem_preimage U x).mp hx))

theorem Surjective.preimage_injective {f : Map A B} (hf : f.Surjective)
    {U V : Part B} (e : f.preimage U = f.preimage V) : U = V := by
  apply Part.ext
  intro y
  obtain ⟨x, rfl⟩ := hf y
  rw [← mem_preimage, ← mem_preimage, e]

variable [M.Has .union] [M.Has .powerset]

/-- Code a definable total single-valued relation with given bounds. -/
def ofRelation (A B : M.Domain) (R : M.Domain → M.Domain → Prop)
    (ht : ∀ x ∈ A, ∃ y ∈ B, R x y)
    (hu : ∀ x ∈ A, ∀ y ∈ B, ∀ z ∈ B, R x y → R x z → y = z)
    (hd : M.RelDef R := by set_definable) : Map A B :=
  ⟨_, (Classical.choose_spec (hd.maps A B ht hu)).1⟩

theorem satisfies {R : M.Domain → M.Domain → Prop} {ht hu hd} (x : Elem A) :
    R x.val (ofRelation A B R ht hu hd x).val :=
  (((Classical.choose_spec (hd.maps A B ht hu)).2 _ _).mp
    ((ofRelation A B R ht hu hd).edge x)).2.2

/-- Identity on an internal set. -/
def id (A : M.Domain) : Map A A :=
  ofRelation A A (fun x y => y = x) (fun x hx => ⟨x, hx, rfl⟩)
    (fun _ _ _ _ _ _ h k => h.trans k.symm)

@[simp] theorem id_apply (x : Elem A) : id A x = x :=
  Subtype.ext (satisfies (R := fun a b => b = a) x)

/-- Composition, bounded by the product of the source and target. -/
def comp (g : Map B C) (f : Map A B) : Map A C :=
  ofRelation A C (fun x z => ∃ y, M.Edge f.graph x y ∧ M.Edge g.graph y z)
    (fun x hx => by
      let a : Elem A := ⟨x, hx⟩
      exact ⟨_, (g (f a)).property, _, f.edge a, g.edge (f a)⟩)
    (by
      rintro x _ y _ z _ ⟨b, eb, ey⟩ ⟨c, ec, ez⟩
      exact g.valid.unique ey (f.valid.unique ec eb ▸ ez))

@[simp] theorem comp_apply (g : Map B C) (f : Map A B) (x : Elem A) :
    g.comp f x = g (f x) := by
  have h : ∃ y, M.Edge f.graph x.val y ∧ M.Edge g.graph y (g.comp f x).val := by
    unfold comp
    exact satisfies (R := fun a b => ∃ y, M.Edge f.graph a y ∧ M.Edge g.graph y b) x
  obtain ⟨y, hy, e⟩ := h
  rw [(f.edge_iff x).mp hy] at e
  exact Subtype.ext ((g.edge_iff _).mp e)

/-- Restrict the source of an internal map. -/
def restrict (f : Map A B) (U : Part A) : Map U.val B :=
  ofRelation U.val B (M.Edge f.graph) (fun _ hx => f.valid.total (U.sub _ hx))
    (fun _ _ _ _ _ _ => f.valid.unique)

@[simp] theorem restrict_apply (f : Map A B) (U : Part A) (x : Elem U.val) :
    f.restrict U x = f ⟨x.val, U.sub _ x.property⟩ := by
  apply Subtype.ext
  apply (f.edge_iff ⟨x.val, U.sub _ x.property⟩).mp
  unfold restrict
  exact satisfies x

end Map

end TopologyByExample.Foundations
