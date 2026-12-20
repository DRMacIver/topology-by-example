/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPathDensity
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.TinyBundle061

/-!
# The cardinality of nontrivial path components

A single countable dispersion set suffices to code every point in a nontrivial
path component by a sequence converging to that point. If sequential limits
are unique, their union has cardinality at most the continuum. Where the
path components are open, each remaining point belongs to every dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample.DispersionPathDensity

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]

/-- A set of at most continuum many points has sequential closure of size
at most the continuum in a space with unique sequential limits. -/
theorem seqClosure_card {D : Set X} (hD : #D ≤ 𝔠) : #(seqClosure D) ≤ 𝔠 := by
  have h (x : seqClosure D) : ∃ f : ℕ → D, Tendsto (fun n ↦ (f n).val) atTop (𝓝 x.val) := by
    obtain ⟨u, hu, hl⟩ := x.property
    exact ⟨fun n ↦ ⟨u n, hu n⟩, hl⟩
  choose f hf using h
  have hi : Injective f := by
    intro x y he
    have hx := hf x
    rw [he] at hx
    exact Subtype.ext (UniqueSequentialLimitsSpace.eq_of_tendsto hx (hf y))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
  exact (power_le_power_right hD).trans_eq continuum_power_aleph0

variable [HasCountableDispersionSet X]

/-- The union of all nonsingleton path components has cardinality at most
the continuum, with no local connectedness assumption. -/
theorem union_card : #{x : X | ∃ y, Joined x y ∧ x ≠ y} ≤ 𝔠 := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  obtain ⟨D, hD, h⟩ := exists_set (X := X)
  refine le_trans (mk_le_mk_of_subset (t := seqClosure D) ?_) (seqClosure_card ?_)
  · rintro x ⟨y, hj, hn⟩
    exact h hj hn
  · exact (mk_le_aleph0_iff.mpr hD.to_subtype).trans aleph0_le_continuum

private theorem exact_card (hp : ∀ x : X, ∃ y, Joined x y ∧ x ≠ y)
    (hn : ¬TotallyPathDisconnectedSpace X) : #X = 𝔠 := by
  have he : {x : X | ∃ y, Joined x y ∧ x ≠ y} = Set.univ := Set.eq_univ_of_forall hp
  have hu := union_card (X := X)
  rw [he, mk_univ] at hu
  exact hu.antisymm (le_of_not_gt fun h ↦
    hn (SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum h))

/-- A nondegenerate path connected space in this class has cardinality continuum. -/
theorem path_card [PathPreconnectedSpace X] [Nontrivial X] : #X = 𝔠 := by
  apply exact_card
  · intro x
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, PathPreconnectedSpace.joined x y, hy.symm⟩
  · intro h
    obtain ⟨x, y, hne⟩ := exists_pair_ne X
    exact hne (h.eq_of_joined x y (PathPreconnectedSpace.joined x y))

/-- A single nonconstant path suffices in a homogeneous space. -/
theorem homogeneous_card [HomogeneousSpace X] (hn : ¬TotallyPathDisconnectedSpace X) :
    #X = 𝔠 := by
  refine exact_card (fun x ↦ ?_) hn
  by_contra! h
  apply hn
  refine ⟨fun y z hj ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out y x
  have hj' := hj.map e.continuous
  rw [he] at hj'
  exact e.injective (he.trans (h _ hj'))

/-- When path components are open, the density controls the remaining points. -/
theorem density_card (ho : LocalHomotopy.OpenPathComponents X) :
    #X ≤ max 𝔠 (Cardinals.density X) := by
  obtain ⟨D, hd, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let P := {x : X | ∃ y, Joined x y ∧ x ≠ y}
  have h : P ∪ D = Set.univ := by
    apply Set.eq_univ_of_forall
    intro x
    obtain ⟨y, hy, hyD⟩ := mem_closure_iff.mp (hd x) _
      (LocalHomotopy.paths_iff.mp ho x) (mem_pathComponent_self x)
    by_cases he : x = y
    · exact Or.inr (he.symm ▸ hyD)
    exact Or.inl ⟨y, hy, he⟩
  have hle : #P ≤ max 𝔠 (Cardinals.density X) := union_card.trans (le_max_left _ _)
  have hd' := hc.trans (le_max_right 𝔠 _)
  have hb := (mk_union_le P D).trans (add_le_add hle hd')
  rwa [h, mk_univ, Cardinal.add_eq_self (aleph0_le_continuum.trans (le_max_left _ _))] at hb

/-- A dense set of size at most the continuum bounds the whole space
by the continuum if path components are open. -/
theorem open_paths_card (ho : LocalHomotopy.OpenPathComponents X)
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  (density_card ho).trans (max_le le_rfl hd)

end TopologyByExample.DispersionPathDensity
