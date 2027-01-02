/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Functions
public import TopologyByExample.Forcing.Logic.OpenCovers
public import TopologyByExample.Forcing.Logic.FiniteFamilies

/-!
# Indexed families with an internal bound

The graph and the bound live in the model. Values have type `Part A`.
The constructor uses Separation inside a known product, even for an infinite family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

open MembershipModel.Topology

variable {M : MembershipModel.{u}} {I J A B w : M.Domain}

/-- One graph with values in the internal power set. -/
structure Parts (I A : M.Domain) where
  /-- The internal graph indexing the members of the family. -/
  graph : M.Domain
  /-- Every value of the graph is a subset of A. -/
  valid : Subsets M I A graph

variable [M.Has .extensionality] [M.Has .powerset]

namespace Parts

/-- The underlying map, with its bound made explicit. -/
def toMap (s : Parts I A) : Map I (M.power A) := ⟨s.graph, s.valid.maps⟩

/-- The subset at an internal index. -/
def eval (s : Parts I A) (i : Elem I) : Part A :=
  ⟨(s.toMap i).val, mem_power.mp (s.toMap i).property⟩

instance : CoeFun (Parts I A) (fun _ => Elem I → Part A) := ⟨eval⟩

theorem edge (s : Parts I A) (i : Elem I) : M.Edge s.graph i.val (s i).val :=
  s.toMap.edge i

variable [M.Has .pairing]

theorem at_iff (s : Parts I A) (i : Elem I) {P : M.Domain → Prop} :
    At M s.graph i.val P ↔ P (s i).val := by
  constructor
  · rintro ⟨U, e, h⟩
    rw [s.valid.maps.unique e (s.edge i)] at h
    exact h
  · exact fun h => ⟨_, s.edge i, h⟩

theorem all_iff (s : Parts I A) (P : M.Domain → Prop) :
    (∀ i ∈ I, At M s.graph i P) ↔ ∀ i : Elem I, P (s i).val :=
  ⟨fun h i => (s.at_iff i).mp (h i.val i.property),
    fun h i hi => (s.at_iff ⟨i, hi⟩).mpr (h ⟨i, hi⟩)⟩

variable [M.Has .union] [M.Has .separation]

theorem exists_collect (I A : M.Domain) (R : M.Domain → M.Domain → Prop)
    (hd : M.RelDef R := by set_definable) :
    ∃ s : Parts I A, ∀ (i : Elem I) (x : Elem A), x ∈ s i ↔ R i.val x.val := by
  have h : M.RelDef (fun i U => ∀ x, x ∈ U ↔ x ∈ A ∧ R i x) := by set_definable
  obtain ⟨g, hg, law⟩ := h.maps I (M.power A)
    (fun i _ => ⟨M.cut A (R i), mem_power.mpr (cut_subset A (R i)), fun _ => mem_cut⟩)
    (fun _ _ _ _ _ _ a b => MembershipModel.ext fun x => (a x).trans (b x).symm)
  let s : Parts I A := ⟨g, _, power_spec A, hg⟩
  refine ⟨s, fun i x => ?_⟩
  exact (((law _ _).mp (s.edge i)).2.2 x.val).trans ⟨And.right, fun e => ⟨x.property, e⟩⟩

/-- Simultaneous bounded comprehension. Each fibre lies in the same power set. -/
def collect (I A : M.Domain) (R : M.Domain → M.Domain → Prop)
    (hd : M.RelDef R := by set_definable) : Parts I A :=
  Classical.choose (exists_collect I A R hd)

@[simp] theorem mem_collect {R : M.Domain → M.Domain → Prop} {hd : M.RelDef R}
    (i : Elem I) (x : Elem A) : x ∈ collect I A R hd i ↔ R i.val x.val :=
  Classical.choose_spec (exists_collect I A R hd) i x

/-- Reindex the family by an internal map. -/
def reindex (s : Parts I A) (f : Map J I) : Parts J A :=
  let g := s.toMap.comp f
  ⟨g.graph, _, power_spec A, g.valid⟩

@[simp] theorem reindex_apply (s : Parts I A) (f : Map J I) (i : Elem J) :
    s.reindex f i = s (f i) := by
  apply Part.ext
  intro x
  change x.val ∈ (s.toMap.comp f i).val ↔ x.val ∈ (s.toMap (f i)).val
  rw [Map.comp_apply]

/-- Pointwise images, without choosing a family of image sets externally. -/
def image (s : Parts I A) (f : Map A B) : Parts I B :=
  collect I B fun i y => ∃ U, M.Edge s.graph i U ∧ ∃ x ∈ U, M.Edge f.graph x y

@[simp] theorem image_apply (s : Parts I A) (f : Map A B) (i : Elem I) :
    s.image f i = f.image (s i) := by
  apply Part.ext
  intro y
  unfold image Map.image
  rw [mem_collect, Part.mem_collect]
  constructor
  · rintro ⟨U, e, h⟩
    rw [s.valid.maps.unique e (s.edge i)] at h
    exact h
  · exact fun h => ⟨_, s.edge i, h⟩

/-- Keep the members of each original set mapped into a specified selection. -/
def select (s : Parts I A) (f : Map A B) (t : Parts I B) : Parts I A :=
  collect I A fun i x => (∃ U, M.Edge s.graph i U ∧ x ∈ U) ∧
    ∃ V, M.Edge t.graph i V ∧ ∃ y ∈ V, M.Edge f.graph x y

@[simp] theorem mem_select (s : Parts I A) (f : Map A B) (t : Parts I B)
    (i : Elem I) (x : Elem A) :
    x ∈ s.select f t i ↔ x ∈ s i ∧ f x ∈ t i := by
  unfold select
  rw [mem_collect]
  constructor
  · rintro ⟨⟨U, e, h⟩, V, d, y, hy, ey⟩
    rw [s.valid.maps.unique e (s.edge i)] at h
    rw [t.valid.maps.unique d (t.edge i), (f.edge_iff x).mp ey] at hy
    exact ⟨h, hy⟩
  · exact fun h => ⟨⟨_, s.edge i, h.1⟩, _, t.edge i, _, h.2, f.edge x⟩

end Parts

variable [M.Has .pairing] [M.Has .union] [M.Has .separation]

/-- A set mapping injectively into a finite subset is finite, over the given ω. -/
theorem Map.Injective.finite_of_image_subset {f : Map A B} (hf : f.Injective)
    (hw : M.Naturals w) {U : Part A} {V : Part B} (fin : Finite M w V.val)
    (h : ∀ x : Elem A, x ∈ U → f x ∈ V) : Finite M w U.val := by
  apply fin.of_fibres hw (fun y x => M.Edge f.graph x y)
  · intro x hx
    let a : Elem A := ⟨x, U.sub _ hx⟩
    exact ⟨_, h a hx, f.edge a⟩
  · intro y _
    by_cases ex : ∃ x ∈ U.val, M.Edge f.graph x y
    · obtain ⟨x, hx, e⟩ := ex
      refine ⟨M.single x, Finite.single hw x, fun z hz d => (M.mem_single _ _).mpr ?_⟩
      apply congrArg Subtype.val (hf (x := ⟨z, U.sub _ hz⟩) (y := ⟨x, U.sub _ hx⟩) ?_)
      exact Subtype.ext (((f.edge_iff _).mp d).symm.trans ((f.edge_iff _).mp e))
    exact ⟨_, fin, fun x hx e => (ex ⟨x, hx, e⟩).elim⟩

end TopologyByExample.Foundations
