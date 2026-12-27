/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Order
public import TopologyByExample.Theorems.DendriteCombs.Directions
public import TopologyByExample.Theorems.MonotoneDendrites.Countable

/-!
# Countably many positions on a chosen spine and its side orders

Take an arc-dense countable set containing the two endpoints and
every branch point. Its points on the arc give a countable dense linear
order. Group the others according to their extra direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {X : Type} [TopologicalSpace X] {r z : X}

/-- A countable arc-dense set with all necessary attachment points. -/
structure Survey (r z : X) where
  /-- Marked points. -/
  marks : Set X
  /-- The marks are countable. -/
  countable : marks.Countable
  /-- Every nontrivial arc contains an interior mark. -/
  dense : ArcDense marks
  /-- Every branch point is marked. -/
  branch : branches X ⊆ marks
  /-- The root is marked. -/
  root : r ∈ marks
  /-- The upper end of the spine is marked. -/
  top : z ∈ marks

namespace Survey

/-- A mark on the spine. -/
structure Site (S : Survey r z) where
  /-- Underlying point. -/
  val : X
  /-- This point is marked. -/
  mem : val ∈ S.marks
  /-- This point is on the spine. -/
  path : Under r val z

variable [DendriteC2.Tree X]

/-- Countably many marks suffice in every second countable dendrite. -/
theorem exists_survey [SecondCountableTopology X] (r z : X) : Nonempty (Survey r z) := by
  obtain ⟨A, hc, hd⟩ := exists_countable_arcDense X
  have he := ((hc.union (branches_countable X)).insert z).insert r
  exact ⟨_, he, hd.mono (by grind), by grind, by simp, by simp⟩

variable (S : Survey r z)

omit [DendriteC2.Tree X] in
/-- Sites are determined by their underlying points. -/
theorem Site.injective : Injective (Site.val (S := S)) := by
  rintro ⟨x, _, _⟩ ⟨y, _, _⟩ h
  change x = y at h
  subst y
  rfl

instance : LinearOrder S.Site where
  le x y := Under r x.val y.val
  le_refl _ := Under.refl _ _
  le_trans _ _ _ := Under.trans
  le_antisymm _ _ h g := Site.injective _ (Under.antisymm h g)
  le_total x y := x.path.chain y.path
  toDecidableLE := Classical.decRel _

instance : Countable S.Site := by
  have : Countable S.marks := S.countable
  exact Injective.countable (f := fun i : S.Site ↦ (⟨i.val, i.mem⟩ : S.marks))
    fun _ _ h ↦ Site.injective _ (congrArg Subtype.val h)

/-- The spine sites preserve and reflect order. -/
theorem line : Placed r (Site.val (S := S)) := fun _ _ ↦ Iff.rfl

/-- The complete set of marks gives a dense cut order. -/
theorem cuts : Cuts r (Position.val (r := r) (A := S.marks)) := Position.cuts _ S.dense

instance : DenselyOrdered S.Site where
  dense i j h := by
    obtain ⟨u, hu, hv⟩ := S.cuts.dense _ _ ((S.line.lt i j).mp h)
    let k : S.Site := ⟨u.val, u.property, hv.le.trans j.path⟩
    exact ⟨k, (S.line.lt _ _).mpr hu, (S.line.lt _ _).mpr hv⟩

/-- The other marks in directions based at a single spine site. -/
def sideMarks (i : S.Site) : Set X := {x ∈ S.marks | Wing r i.val z x}

/-- Each off-spine mark has a strictly earlier off-spine mark at the same site. -/
theorem earlier (i : S.Site) (x : Position r (S.sideMarks i)) :
    ∃ y : Position r (S.sideMarks i), y < x := by
  have hw := x.property.2
  obtain ⟨u, hu, hv⟩ := S.cuts.dense i.val x.val ⟨hw.left, hw.ne.symm⟩
  have hg := hw.move (side_swap (forward (via hu hv.le) hu.ne.symm))
  exact ⟨⟨u.val, u.property, hg⟩, ((Position.placed _ _).lt _ _).mpr hv⟩

/-- Failure of comparison on one side has an earlier witness on that side. -/
theorem separated (i : S.Site) : SeparatedBelow (Position r (S.sideMarks i)) := by
  intro x y h
  obtain ⟨a, b, ha, hb, hn⟩ := S.cuts.separate (x := x.val) (y := y.val) h
  have ha' := ((S.cuts.placed.lt _ _).mp ha).trans hb
  have hi : Strict r i.val a.val := by
    have hne : ¬ Under r a.val i.val := fun hu ↦ hn (hu.trans y.property.2.left)
    exact ⟨(Under.chain x.property.2.left ha'.le).resolve_right hne,
      fun e ↦ hne (e ▸ Under.refl _ _)⟩
  have hw := x.property.2.move (side_swap (forward (via hi ha'.le) hi.ne.symm))
  exact ⟨⟨a.val, a.property, hw⟩, ((Position.placed _ _).lt _ _).mpr ha', hn⟩

/-- The side order at a site, with the order from the dendrite. -/
def tooth (i : S.Site) : Tooth where
  carrier := Position r (S.sideMarks i)
  below := ⟨S.earlier i⟩
  separated := S.separated i

instance (i : S.Site) : Countable (S.tooth i).carrier :=
  Position.countable _ (S.countable.mono (show S.sideMarks i ⊆ S.marks from fun _ h ↦ h.1))

/-- Every side order is semilinear. -/
theorem semilinear (i : S.Site) : TreeEmbedding.Semilinear (S.tooth i) :=
  Position.semilinear r (S.sideMarks i)

end Survey

end TopologyByExample.DendriteCombs
