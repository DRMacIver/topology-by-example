/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sections of a relation

The section of a set of pairs `R` at `x` is the set of all `y` with `(x, y) ∈ R`. It is defined as a
subset of the range of `R`, as a subset of a given set, and as a set of natural numbers.

## Main results

* `sectionOf R x`: the section of `R` at `x`.
* `sectionIn R B x`: the members of `B` in the section of `R` at `x`.
* `natSection R x`: the natural numbers in the section of `R` at `x`.
* `sectionOf_mem`, `sectionIn_mem`, `natSection_mem`: sections belong to the model.
* `DefTerm.sectionOf`: the section is a definable operation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R B x y : ZFSet.{u}}

/-- The section of a set of pairs. -/
def sectionOf (R x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ R) (ran R)

/-- The members of `B` in the section of a set of pairs. -/
def sectionIn (R B x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ R) B

/-- The natural numbers in the section of a set of pairs. -/
abbrev natSection (R x : ZFSet.{u}) : ZFSet.{u} := sectionIn R ZFSet.omega x

/-- The members of a section. -/
theorem mem_sectionOf : y ∈ sectionOf R x ↔ ZFSet.pair x y ∈ R :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ mem_ran.mpr ⟨x, h⟩)

/-- The members of a section in `B`. -/
theorem mem_sectionIn : y ∈ sectionIn R B x ↔ y ∈ B ∧ ZFSet.pair x y ∈ R := ZFSet.mem_sep

/-- The natural numbers in a section. -/
theorem mem_natSection : y ∈ natSection R x ↔ y ∈ ZFSet.omega ∧ ZFSet.pair x y ∈ R := ZFSet.mem_sep

/-- Sections belong to the model. -/
theorem sectionOf_mem (hR : R ∈ N) (hx : x ∈ N) : sectionOf R x ∈ N :=
  sep_mem_of_definable (by zfdef) (ran_mem hR)

/-- The members of `B` in a section form a set of the model. -/
theorem sectionIn_mem (hR : R ∈ N) (hB : B ∈ N) (hx : x ∈ N) : sectionIn R B x ∈ N :=
  sep_mem_of_definable (by zfdef) hB

/-- The natural numbers in a section form a set of the model. -/
theorem natSection_mem (hR : R ∈ N) (hx : x ∈ N) : natSection R x ∈ N :=
  sectionIn_mem hR omega_mem hx

/-- Sections of definable terms are definable terms. -/
theorem DefTerm.sectionOf {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t)
    (hs : DefTerm N s) : DefTerm N fun ρ ↦ Forcing.sectionOf (t ρ) (s ρ) :=
  .sep ht.ran (.mem' (.pair hs.shift (.var 0)) ht.shift)

end TopologyByExample.Forcing
