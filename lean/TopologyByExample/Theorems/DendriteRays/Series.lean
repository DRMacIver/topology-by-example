/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Intervals
public import TopologyByExample.Theorems.DendriteRays.Divergence
public import TopologyByExample.Theorems.DendriteRays.Sites
public import Mathlib.Order.WithBot

/-!
# Bounded and terminal series of coded branches

Group each three successive steps of a rising branch sequence
into an open interval containing two internal branches. The intervals
can be placed in a secondary direction, or augmented by one final
interval beyond all the others.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r z p q a b x y : X}

namespace Intervals

/-- Three steps at a time give a sequence of disjoint open intervals
with two branch sites in each. -/
def series {u : ℕ → X} (h : Rises r u) (hb : ∀ n, u n ∈ branches X)
    (ha : Under r a (u 0)) (hz : ∀ n, Under r (u n) z) : Intervals ℕ r a z where
  left n := u (3 * n)
  right n := u (3 * n + 3)
  lo _ := ha.trans (h.le (Nat.zero_le _))
  hi _ := hz _
  ordered _ _ hlt := h.le (by omega)
  sites n := ⟨u (3 * n + 1), u (3 * n + 2), h (by omega), h (by omega), h (by omega),
    hb _, hb _⟩

/-- Place a last interval above the entire sequence. -/
def finish (A : Intervals ℕ r a p) (ha : Under r a p) (hb : Under r p b)
    (h : TwoSites r p b) : Intervals (WithTop ℕ) r a b where
  left i := i.recTopCoe p A.left
  right i := i.recTopCoe b A.right
  lo i := by
    cases i using WithTop.recTopCoe with
    | top => exact ha
    | coe i => exact A.lo i
  hi i := by
    cases i using WithTop.recTopCoe with
    | top => exact Under.refl _ _
    | coe i => exact (A.hi i).trans hb
  ordered i j hij := by
    cases i using WithTop.recTopCoe with
    | top => exact (not_top_lt hij).elim
    | coe i =>
      cases j using WithTop.recTopCoe with
      | top => exact A.hi i
      | coe j => exact A.ordered i j (WithTop.coe_lt_coe.mp hij)
  sites i := by
    cases i using WithTop.recTopCoe with
    | top => exact h
    | coe i => exact A.sites i

end Intervals

/-- A rich interval of branch sites supplies a code bounded by a final
branch. -/
theorem Rich.intervals {S : Survey r z} {i j : BranchSite S} (h : Rich i j) :
    Nonempty (Intervals (WithTop ℕ) r i.val.val j.val.val) := by
  obtain ⟨u, c, d, e, hu, hcd, hde, hej, hi⟩ := h
  have hr : Rises r (fun n ↦ (u n).val.val) := fun _ _ h ↦ BranchSite.rises (hu h)
  let A := Intervals.series hr (fun n ↦ (u n).property)
    (BranchSite.rises (hi 0).1).le (fun n ↦ (BranchSite.rises (hi n).2).le)
  exact ⟨A.finish (BranchSite.rises ((hi 0).1.trans (hi 0).2)).le
    (BranchSite.rises (hcd.trans (hde.trans hej))).le
    ⟨_, _, BranchSite.rises hcd, BranchSite.rises hde, BranchSite.rises hej,
      d.property, e.property⟩⟩

/-- A whole infinite coded sequence used as a single side order. -/
def ending (c : ℕ → Prop) : Tooth where
  carrier := Comb (code c)
  separated := Comb.separated _

/-- Fit a terminal sequence inside a single new side, using a side ray. -/
theorem SideRay.layout {u : ℕ → X} (h : SideRay r p z u) (ha : Strict r a p)
    (hb : Strict r p b) (hz : Under r b z) (c : ℕ → Prop) :
    ∃ P : Layout r z (center (ending c)), P.Inside a b := by
  obtain ⟨v, hv⟩ := h.rises.bound
  let A := Intervals.series h.rises h.branch (Under.refl _ _) hv
  obtain ⟨P, hP⟩ := A.layout (Under.refl _ _) c
  refine center_layout (T := ending c) ha (.refl _ _) hb hz P.placement fun x ↦ .inl ?_
  have hx := (hP.eval x).1
  have h₀ : Strict r p (u 0) := ⟨h.wing.left, h.wing.ne.symm⟩
  exact h.wing.move (forward (via h₀ hx.le) h.wing.ne)

end TopologyByExample.DendriteRays
