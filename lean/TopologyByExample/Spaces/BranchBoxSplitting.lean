/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxWords
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# An infinite choice of incompatible tests at each node

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

/-- Cantor space as a source of tests. -/
abbrev Bits := ℕ → Bool

/-- A compact system of distinct branches. -/
structure Copy where
  /-- The branch named by a binary sequence. -/
  code : Bits → Branch
  /-- The branch depends continuously on the sequence. -/
  cont : Continuous code
  /-- Distinct sequences name distinct branches. -/
  inj : Injective code

/-- Choose a different branch that still agrees at a given level. -/
theorem Copy.split (E : Copy) (c : Bits) (M : ℕ) :
    ∃ L > M, ∃ d, word (E.code d) M = word (E.code c) M ∧
      word (E.code d) L ≠ word (E.code c) L := by
  have hn := E.cont.continuousAt (x := c) |>.preimage_mem_nhds
    ((isOpen_cylinder (fun _ ↦ ℕ) (E.code c) M).mem_nhds (self_mem_cylinder _ _))
  obtain ⟨_, ⟨p, n, rfl⟩, hc, hs⟩ :=
    (isTopologicalBasis_cylinders (E := fun _ : ℕ ↦ Bool)).mem_nhds_iff.mp hn
  let d := update c n (!c n)
  have hd : d ∈ cylinder p n := mem_cylinder_iff.mpr fun i hi ↦
    (update_of_ne hi.ne _ _).trans (mem_cylinder_iff.mp hc i hi)
  have he : d ≠ c := by
    intro h
    have hh := congrFun h n
    simp [d] at hh
  obtain ⟨N, hN⟩ := separates (E.inj.ne he)
  exact ⟨max (M + 1) N, by omega, d, word_eq (mem_cylinder_iff.mp (hs hd)),
    hN _ (le_max_right _ _)⟩

/-- A node prescribes the code through a fixed level. -/
structure Node where
  /-- Level at which to test. -/
  level : ℕ
  /-- Name of a witnessing branch. -/
  name : Bits

namespace Copy

variable (E : Copy)

/-- At each step separate a fresh branch from the central one, keeping the
previously fixed word. -/
def levels (p : Node) : ℕ → ℕ
  | 0 => p.level
  | k + 1 => (E.split p.name (levels p k)).choose

theorem chosen (p : Node) (k : ℕ) :
    E.levels p k < E.levels p (k + 1) ∧
    ∃ d, word (E.code d) (E.levels p k) = word (E.code p.name) (E.levels p k) ∧
      word (E.code d) (E.levels p (k + 1)) ≠ word (E.code p.name) (E.levels p (k + 1)) := by
  rw [levels]
  exact (E.split _ _).choose_spec

theorem increasing (p : Node) : StrictMono (E.levels p) :=
  strictMono_nat_of_lt_succ fun k ↦ (E.chosen p k).1

/-- The k-th child. -/
def child (p : Node) (k : ℕ) : Node :=
  ⟨E.levels p (k + 1), (E.chosen p k).2.choose⟩

theorem above (p : Node) (k : ℕ) : p.level < (E.child p k).level :=
  (E.increasing p).lt_iff_lt.mpr (Nat.succ_pos k)

theorem large (p : Node) (k : ℕ) : k < (E.child p k).level :=
  (E.increasing p).id_le (k + 1)

/-- The test b passes the constraint at p. -/
def fits (p : Node) (b : Branch) :=
  word b p.level = word (E.code p.name) p.level

theorem previous (p : Node) (k : ℕ) (b : Branch) (h : E.fits (E.child p k) b) :
    word b (E.levels p k) = word (E.code p.name) (E.levels p k) :=
  (earlier (E.chosen p k).1.le h).trans (E.chosen p k).2.choose_spec.1

theorem parent {p : Node} {k : ℕ} {b : Branch} (h : E.fits (E.child p k) b) :
    E.fits p b :=
  earlier ((E.increasing p).monotone (Nat.zero_le k)) (E.previous p k b h)

theorem exclusive {p : Node} {k l : ℕ} {b : Branch} (hk : E.fits (E.child p k) b)
    (hl : E.fits (E.child p l) b) (h : k < l) : False :=
  (E.chosen p k).2.choose_spec.2 (hk.symm.trans
    (earlier ((E.increasing p).monotone h) (E.previous p l b hl)))

end Copy

end TopologyByExample.BranchBox
