/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Reserve

/-!
# Splitting cylinders inside a perfect kernel

For a countable list of colours, suppose each colour
accumulates throughout the same perfect set of binary
sequences. In each cylinder meeting this kernel reserve
one smaller cylinder for a mark of a given colour and
a disjoint cylinder for two further splittings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open PiNat

/-- A sequence of sets sharing a perfect subset of their closures. -/
structure Colours where
  /-- The sets indexed by the colours. -/
  sets : ℕ → Set Bits
  /-- The common perfect set. -/
  kernel : Set Bits
  /-- The common set is perfect. -/
  perfect : Perfect kernel
  /-- The common set lies in the closure of each of the sets. -/
  dense : ∀ n, kernel ⊆ closure (sets n)

namespace Colours

/-- A cylinder centred in the perfect set. -/
structure Node (C : Colours) where
  /-- The centre of the cylinder. -/
  centre : Bits
  /-- The centre lies in the perfect set. -/
  mem : centre ∈ C.kernel
  /-- The number of coordinates fixed by the cylinder. -/
  width : ℕ

namespace Node

variable {C : Colours} (p : C.Node)

/-- The cylinder of a node. -/
def body := cylinder p.centre p.width

theorem centre_mem : p.centre ∈ p.body := self_mem_cylinder _ _

theorem opened : IsOpen p.body := isOpen_cylinder (fun _ ↦ Bool) _ _

theorem closed : IsClosed p.body := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  refine mem_of_superset ((isOpen_cylinder (fun _ ↦ Bool) x p.width).mem_nhds
    (self_mem_cylinder _ _)) ?_
  intro y hy h
  exact hx (mem_cylinder_iff_eq.mpr ((mem_cylinder_iff_eq.mp hy).symm.trans
    (mem_cylinder_iff_eq.mp h)))

theorem nested {x : Bits} (h : x ∈ p.body) {n : ℕ} (hn : p.width ≤ n) :
    cylinder x n ⊆ p.body :=
  (cylinder_anti _ hn).trans (mem_cylinder_iff_eq.mp h).subset

theorem split : ∃ f : Bool → C.Node, (∀ b, (f b).body ⊆ p.body ∧ p.width < (f b).width) ∧
    Disjoint (f false).body (f true).body := by
  obtain ⟨y, ⟨hy, hm⟩, hn⟩ := accPt_iff_nhds.mp (C.perfect.preperfect _ p.mem) _
    (p.opened.mem_nhds p.centre_mem)
  let k := firstDiff y p.centre + 1
  have hk : p.width < k := Nat.lt_succ_of_le ((mem_cylinder_iff_le_firstDiff hn _).mp hy)
  let f : Bool → C.Node := fun b ↦ if b then ⟨y, hm, k⟩ else ⟨p.centre, p.mem, k⟩
  refine ⟨f, ?_, disjoint_left.mpr fun x hx h ↦ ?_⟩
  · intro b
    cases b
    · exact ⟨p.nested p.centre_mem hk.le, hk⟩
    exact ⟨p.nested hy hk.le, hk⟩
  have he : cylinder y k = cylinder p.centre k :=
    (mem_cylinder_iff_eq.mp h).symm.trans (mem_cylinder_iff_eq.mp hx)
  exact (Nat.lt_succ_self _).not_ge
    ((mem_cylinder_iff_le_firstDiff hn _).mp (mem_cylinder_iff_eq.mpr he))

/-- Two disjoint smaller cylinders centred in the perfect set. -/
def fork : Bool → C.Node := p.split.choose

theorem part (b : Bool) : (p.fork b).body ⊆ p.body := (p.split.choose_spec.1 b).1

theorem wider (b : Bool) : p.width < (p.fork b).width := (p.split.choose_spec.1 b).2

theorem apart : Disjoint (p.fork false).body (p.fork true).body := p.split.choose_spec.2

/-- The two parts of the first smaller cylinder. The second one is kept for a mark. -/
def child : Bool → C.Node := (p.fork false).fork

theorem inside (b : Bool) : (p.child b).body ⊆ p.body :=
  ((p.fork false).part b).trans (p.part false)

theorem longer (b : Bool) : p.width < (p.child b).width :=
  (p.wider false).trans ((p.fork false).wider b)

theorem disjoint : Disjoint (p.child false).body (p.child true).body :=
  (p.fork false).apart

theorem available (n : ℕ) : ((p.fork true).body ∩ C.sets n).Nonempty :=
  mem_closure_iff.mp (C.dense n (p.fork true).mem) _ (p.fork true).opened
    (p.fork true).centre_mem

/-- A point of the set with index `n` in the cylinder kept for the mark. -/
def mark (n : ℕ) := (p.available n).choose

theorem reserved (n : ℕ) : p.mark n ∈ (p.fork true).body :=
  (p.available n).choose_spec.1

theorem colour (n : ℕ) : p.mark n ∈ C.sets n := (p.available n).choose_spec.2

end Node

end Colours

end TopologyByExample.BoundaryGerms
