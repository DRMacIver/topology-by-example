/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Branching
public import TopologyByExample.Theorems.CoreCube.Construction
import Mathlib.Tactic.NormNum

/-!
# Markings of the time grid with an arbitrary vertex space

Even if the vertex space is uncountable, one can mark all rational times and all grid
coordinates at one distinguished vertex. Elsewhere the set of marks can be sparse.
We require activity below time one and allow either rule for the row cutoffs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

/-- A countable system of row sites on the time grid, with two attachment sites.
The vertex space need not be Alexandrov or even countable. -/
structure GridMarks {F : Type} (v : F × Grid) (P C Q : Bool) where
  /-- The sites. -/
  D : Set (CoreBase.Space v P C Q)
  /-- There are countably many sites. -/
  count : D.Countable
  /-- Only rational times are marked. -/
  rational : D ⊆ CoreBase.Space.marks v P C Q
  /-- All rational times over the distinguished first coordinate are marked. -/
  axis : ∀ x ∈ CoreBase.Space.marks v P C Q, x.vertex.1 = v.1 → x ∈ D
  /-- Sites requiring tails of rows. -/
  active : Set D
  /-- The initial part always requires tails. -/
  early : ∀ d : D, d.val.time < 1 → d ∈ active
  /-- The bifurcation heights label the rows injectively. -/
  code : D × ℕ ↪ ℕ
  /-- The first attachment site. -/
  p : D
  /-- The second attachment site. -/
  q : D

namespace GridMarks

variable {F : Type} {v : F × Grid} {P C Q : Bool} (M : GridMarks v P C Q) (u : Bool)

/-- The row design belonging to a marking, with uniform or pointwise cutoffs. -/
abbrev design [TopologicalSpace F] : Design where
  B := CoreBase.Space v P C Q
  top := inferInstance
  D := M.D
  count := M.count
  active := M.active
  uniform := u
  code := M.code
  p := M.p
  q := M.q

open CoreBase.Space

/-- The site on the axis at a rational time. -/
def site (t : ℝ) (ht : Allowed P t) (hr : t ∈ range (Rat.cast : ℚ → ℝ)) : M.D :=
  ⟨CoreBase.Space.axis v C Q t ht, M.axis _ hr rfl⟩

variable [TopologicalSpace F]

/-- A point with infinitely many distinct active predecessors. -/
theorem predecessors :
    ∃ (b : CoreBase.Space v P C Q) (d : ℕ → M.D), Injective d ∧
      (∀ i, d i ∈ M.active) ∧ ∀ i, (d i).val ⤳ b := by
  let b := CoreBase.Space.axis v C Q 0 (P := P) zero_allowed
  obtain ⟨g, hi, hg⟩ := Grid.lower v.2
  let f : Grid → CoreBase.Space v P C Q := fun k ↦
    ordinary 0 (v.1, k) zero_allowed fun _ h ↦ False.elim (by norm_num at h)
  let d : ℕ → M.D := fun i ↦ ⟨f (g i), M.axis _ ⟨0, Rat.cast_zero⟩ rfl⟩
  refine ⟨b, d, fun i j h ↦ hi (congrArg (fun x : M.D ↦ x.val.vertex.2) h),
    fun i ↦ M.early _ zero_lt_one, fun i ↦ ?_⟩
  exact CoreBase.Space.spec.mpr ⟨rfl, specializes_rfl.prod (hg i), id⟩

/-- The times of limits of active sites include the whole open unit interval. -/
theorem interval : Ioo (0 : ℝ) 1 ⊆ time '' closure (Subtype.val '' M.active) := by
  rintro t ⟨h0, h1⟩
  let b := line v P C Q t
  have hb : b.time = t := line_time ⟨h0.le, fun _ ↦ h1.le.trans (by norm_num)⟩
  refine ⟨b, mem_closure_iff.mpr ?_, hb⟩
  intro U hu hbu
  have ho := (hu.preimage (line v P C Q).continuous).inter
    (isOpen_Ioo (a := (0 : ℝ)) (b := 1))
  obtain ⟨s, ⟨hs, hs0, hs1⟩, hr⟩ := Rat.denseRange_cast.inter_open_nonempty _ ho
    ⟨t, hbu, h0, h1⟩
  have he : (line v P C Q s).time = s :=
    line_time ⟨hs0.le, fun _ ↦ hs1.le.trans (by norm_num)⟩
  have hm : (line v P C Q s).time ∈ range (Rat.cast : ℚ → ℝ) := by rw [he]; exact hr
  let d : M.D := ⟨line v P C Q s, M.axis _ hm rfl⟩
  exact ⟨_, hs, d, M.early d (he.trans_lt hs1), rfl⟩

end GridMarks

end TopologyByExample.CoreCube
