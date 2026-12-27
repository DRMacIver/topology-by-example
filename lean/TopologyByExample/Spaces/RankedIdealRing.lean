/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportFinite
public import Mathlib.Algebra.Ring.BooleanRing
public import Mathlib.RingTheory.Ideal.Defs
public import Mathlib.Topology.Algebra.Ring.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A topological Boolean ring of ranked supports

The finite-union rule gives an ideal of the Boolean ring of all
binary functions. In its subspace topology this is a topological
ring with no identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.RankedIdeal

open RankedSupports

/-- Every function supported on a subset of an admitted support belongs to the ideal. -/
theorem mem_of_subset {a : Label} (ha : Valid a) {x : Label → Bool}
    (h : ∀ d, x d = true → d ∈ supp a) : x ∈ rows Valid := by
  obtain ⟨b, -, hb, hv⟩ := truncate ha {d | x d = true}
  refine ⟨b, hv, ?_⟩
  funext d
  rw [Bool.eq_iff_iff, code_true, hb, mem_inter_iff]
  exact and_iff_right_of_imp (h d)

/-- The ideal as a submodule over the full ring of functions. -/
def ideal : Ideal (Label → Bool) where
  carrier := rows Valid
  zero_mem' := rich.empty_mem
  add_mem' := by
    rintro _ _ ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hv⟩ := union ha hb
    refine mem_of_subset hv fun d hd ↦ ?_
    rw [hc, mem_union, ← code_true, ← code_true]
    rw [Pi.add_apply, Bool.add_eq_xor] at hd
    revert hd
    cases code a d <;> cases code b d <;> simp
  smul_mem' := by
    rintro f _ ⟨a, ha, rfl⟩
    refine mem_of_subset ha fun d hd ↦ ?_
    change f d * code a d = true at hd
    rw [Bool.mul_eq_and, Bool.and_eq_true] at hd
    exact (code_true _ _).mp hd.2

/-- The same set with the induced ring operations. -/
def ring : NonUnitalSubring (Label → Bool) where
  toAddSubgroup := ideal.toAddSubgroup
  mul_mem' := fun {_ _} _ hy ↦ ideal.smul_mem _ hy

/-- All three ring operations are continuous. -/
theorem topologicalRing : IsTopologicalRing ring := inferInstance

/-- Every element is idempotent for multiplication. -/
theorem idempotent (x : ring) : x * x = x := by
  ext d
  exact BooleanRing.mul_self _

/-- Symmetric difference makes the space a topological group. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup (X := ring)

/-- Every element misses some singleton, precluding an identity. -/
theorem no_identity : ¬∃ e : ring, ∀ x : ring, e * x = x := by
  rintro ⟨e, he⟩
  obtain ⟨a, ha, h⟩ : e.val ∈ rows Valid := e.property
  let b : Label := .node (rank a) ∅ (fun i ↦ False.elim i.property)
  have hb : Valid b := by
    apply rich.finite (finite_empty.subset (by simp [b, supp]))
    simp [b, supp]
  classical
  let u (d : Label) := decide (d = b)
  have hu : u ∈ rows Valid := rich.mem_rows (by simp [u]) (by simp [u, hb])
  let x : ring := ⟨u, hu⟩
  have eq : e.val b * u b = u b := congrFun (congrArg Subtype.val (he x)) b
  rw [Bool.mul_eq_and, show u b = true by simp [u], Bool.and_true, ← h, code_true] at eq
  exact lt_irrefl (rank a) (((valid_iff _).mp ha).1 b eq).1

end TopologyByExample.RankedIdeal
