/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Seminorm
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
import Mathlib.Tactic

/-!
# Tagging generators by initial segments of a seminorm

For a seminorm on a free abelian group record at each generator the
restriction to words on that and earlier generators. Two branches using
the same tag agree on the entire initial segment. In particular they
agree on a word as soon as they share its last generator.

Recording data on initial segments follows the idea of Deklan Webster's `MetricNodes`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

variable (I : Type) [LinearOrder I]

/-- Words supported on the initial segment ending at `i`. -/
abbrev Words (i : I) := {v : I →₀ ℤ // ∀ j ∈ v.support, j ≤ i}

/-- The generator index and a record of all seminorm values through that index. -/
abbrev Tag := Σ i : I, Words I i → ℝ

variable {I}

/-- A seminorm on the words of the full index set. -/
abbrev Branch (I : Type) := AddGroupSeminorm (I →₀ ℤ)

/-- Tag an index on a branch with the values through that index. -/
def tag (p : Branch I) (i : I) : Tag I := ⟨i, fun v ↦ p v.val⟩

theorem tag_injective (p : Branch I) : Function.Injective (tag p) :=
  fun _ _ h ↦ congrArg Sigma.fst h

/-- Rename the indices of a word by their tags. -/
def copyWord (p : Branch I) : (I →₀ ℤ) →+ (Tag I →₀ ℤ) :=
  Finsupp.mapDomain.addMonoidHom (tag p)

theorem copy_apply (p : Branch I) (x : I →₀ ℤ) (i : I) :
    copyWord p x (tag p i) = x i :=
  Finsupp.mapDomain_apply_of_injective (tag_injective p) x i

theorem tag_mem {p : Branch I} {x : I →₀ ℤ} {t : Tag I} (h : copyWord p x t ≠ 0) :
    t ∈ range (tag p) :=
  Finsupp.mem_range_of_mapDomain_ne_zero (x := x) h

theorem copy_injective (p : Branch I) : Function.Injective (copyWord p) := by
  intro x y h
  ext i
  rw [← copy_apply p x i, ← copy_apply p y i, h]

private theorem agree {p q : Branch I} {i : I} (h : tag p i = tag q i) :
    ∀ x : Words I i, p x.val = q x.val := by
  have he : (fun x : Words I i ↦ p x.val) = (fun x : Words I i ↦ q x.val) :=
    eq_of_heq (Sigma.mk.inj h).2
  exact congrFun he

theorem last_tag {q r : Branch I} {x : I →₀ ℤ} {i : I}
    (hlast : ∀ j ∈ x.support, j ≤ i) (h : tag q i ∈ range (tag r)) :
    copyWord q x = copyWord r x ∧ q x = r x := by
  obtain ⟨j, hj⟩ := h
  have he : j = i := congrArg Sigma.fst hj
  subst j
  refine ⟨Finsupp.mapDomain_congr rfl ?_, agree hj.symm ⟨x, hlast⟩⟩
  intro k hk
  unfold tag
  congr 1
  funext y
  exact agree hj.symm ⟨y.val, fun j h ↦ (y.property j h).trans (hlast k hk)⟩

end TopologyByExample.OpenProblems.Resolved.UniversalAbelian
