/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Uncountable.Weave
public import TopologyByExample.Theorems.Transversal.Paths.Space
import all TopologyByExample.Theorems.Transversal.Paths.Basic

/-!
# Path tests on a single countable grid

Pick one exceptional coordinate for each path. At that coordinate
prohibit accumulation near the path unless it codes a scale member,
in which case restrict the heights. Each other coordinate is free.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

open CardinalCharacteristics

/-- Parameters for the countable grid with a prescribed family of exceptional paths. -/
structure Model (I : Type) where
  /-- Distinct paths coding the coordinates. -/
  b : I ↪ Path
  /-- Assign a single exceptional coordinate to each path. -/
  a : Path → I
  /-- The safe paths satisfy the simultaneous condition. -/
  rich : Rich (range fun z ↦ weave (b (a z)) z)ᶜ
  /-- Height bounds. -/
  f : BoundingIndex → ℕ → ℕ
  /-- These are positive, strictly increasing and form an unbounded scale. -/
  scale : Scale f

namespace Model

variable {I : Type} (M : Model I)

/-- The exceptional paths. -/
def target (z : Path) := weave (M.b (M.a z)) z

/-- Reading the odd bits recovers the parameter. -/
theorem target_injective : Injective M.target := by
  intro z w h
  funext i
  simpa only [target, weave_odd] using congrFun h (2 * i + 1)

/-- The set of all paths imposing no restriction. -/
def safe : Set Path := (range M.target)ᶜ

/-- The scale on the undoubled word lengths. -/
def even (i : BoundingIndex) (n : ℕ) := M.f i (2 * n)

theorem scale_even : Scale M.even := even_scale M.scale

/-- The grid, equipped below with the topology determined by the model. -/
def X (_M : Model I) := D

instance : Countable M.X := inferInstanceAs (Countable D)
instance : Infinite M.X :=
  Infinite.of_injective (fun n : ℕ ↦ ((origin.1, n) : M.X)) (fun _ _ h ↦ congrArg Prod.snd h)

/-- The empty word at height zero. -/
def apex : M.X := origin

/-- At an exceptional path one must have the corresponding height bound.
There is no such bound at a path whose parameter does not encode a scale term. -/
def accept (w : Path) : Set M.X :=
  {x | ∀ z, w = M.target z → ∃ i, code M.even i = z ∧ x.2 ≤ M.f i x.1.1}

/-- All points must be acceptable sufficiently near each path. -/
def Good (A : Set M.X) : Prop :=
  ∀ w : Path, ∃ n, ∀ x ∈ A, x ∈ cone w n → x ∈ M.accept w

theorem accepts_safe {w : Path} (hw : w ∈ M.safe) (x : M.X) : x ∈ M.accept w :=
  fun z h ↦ (hw ⟨z, h.symm⟩).elim

theorem accepts_target (z : Path) (x : M.X) :
    x ∈ M.accept (M.target z) ↔ ∃ i, code M.even i = z ∧ x.2 ≤ M.f i x.1.1 :=
  ⟨fun h ↦ h _ rfl, fun h _ he ↦ M.target_injective he ▸ h⟩

theorem good_fibre (p : Word) : M.Good (fibre p) := by
  refine fun _ ↦ ⟨p.1 + 1, ?_⟩
  rintro ⟨q, m⟩ (h : q = p) hm
  subst q
  exact (Nat.not_succ_le_self _ hm.1).elim

instance : TopologicalSpace M.X := Apex.top M.apex M.Good
instance : T2Space M.X := Apex.hausdorff M.apex M.Good
instance : FrechetUrysohnSpace M.X := Apex.frechet M.apex M.Good
instance : AlmostDiscreteSpace M.X :=
  Apex.almost M.apex M.Good (M.good_fibre origin.1) (fibre_infinite _)

theorem isolated (x : M.X) (hx : x ≠ M.apex) : IsOpen ({x} : Set M.X) :=
  Apex.isolated M.apex M.Good x hx

/-- Decreasing obstructions with empty intersection give exact convergence. -/
theorem converges_iff {A : Set M.X} : Converges M.apex A ↔ M.Good A := by
  refine ⟨fun ha z ↦ ?_, Apex.converges M.apex M.Good⟩
  let E (n) := {x : M.X | x ∈ cone z n ∧ x ∉ M.accept z}
  obtain ⟨n, hn⟩ := Apex.misses M.apex M.Good ha E
    (fun _ _ h _ hx ↦ ⟨cone_anti _ h hx.1, hx.2⟩)
    (fun x ↦ ⟨x.1.1 + 1, fun h ↦ Nat.not_succ_le_self _ h.1.1⟩)
    (fun B hb ↦ by
      obtain ⟨m, hm⟩ := hb z
      exact ⟨m, disjoint_left.mpr fun x hx h ↦ h.2 (hm x hx h.1)⟩)
  exact ⟨n, fun x hx h ↦ Classical.byContradiction fun hu ↦ disjoint_left.mp hn hx ⟨h, hu⟩⟩

end Model

end TopologyByExample.Alpha.Transversal.UncountableCutoff
