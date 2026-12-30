/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Layer
public import Mathlib.SetTheory.Cardinal.Basic
import Mathlib.Topology.DiscreteSubset

/-!
# A closed discrete family of disjoint supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Cardinal

universe u

namespace Layer

variable {I K : Type u} [TopologicalSpace K] [T1Space K] {d : K} {P : Set K}

/-- Using a countably infinite block for each label yields a closed
discrete subset of the layer with as many points as there are labels. -/
theorem blocks (I : Type u) (hd : d ∉ P) (hp : P.Nonempty) :
    ∃ D : Set (layer (I × ℕ) d P), IsClosed D ∧ IsDiscrete D ∧ #I ≤ #D := by
  classical
  obtain ⟨b, hb⟩ := hp
  have hne : b ≠ d := fun he ↦ hd (he ▸ hb)
  let f (i : I) (j : I × ℕ) := if j.1 = i then b else d
  have hf (i) : f i ∈ layer (I × ℕ) d P := by
    constructor
    · refine (countable_range (Prod.mk i (β := ℕ))).mono ?_
      rintro ⟨j, n⟩ hj
      obtain rfl : j = i := by_contra fun hn ↦ hj (by simp [f, hn])
      exact ⟨n, rfl⟩
    · refine (infinite_range_of_injective (show Injective (Prod.mk i (β := ℕ)) from
        fun _ _ he ↦ congrArg Prod.snd he)).mono ?_
      rintro _ ⟨n, rfl⟩
      exact show f i (i, n) ∈ P by simp [f, hb]
  let g (i : I) : layer (I × ℕ) d P := ⟨_, hf i⟩
  have hi : Injective g := by
    intro i j he
    have hm : f i (i, 0) = f j (i, 0) := congrArg (fun x ↦ x.val (i, 0)) he
    by_contra hn
    simp [f, hn, hne] at hm
  have closed (D) (hs : D ⊆ range g) : IsClosed D := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨⟨i, n⟩, hm⟩ := x.property.2.nonempty
    have hn : x.val (i, n) ≠ d := fun he ↦ hd (he ▸ (show x.val (i, n) ∈ P from hm))
    let U := {z : layer (I × ℕ) d P | z.val (i, n) ≠ d}
    have hev : Continuous (fun z : layer (I × ℕ) d P ↦ z.val (i, n)) :=
      (continuous_apply (i, n)).comp continuous_subtypeVal
    have hu : IsOpen U := (isClosed_singleton (x := d)).isOpen_compl.preimage hev
    have he : U ∩ D ⊆ {g i} := by
      rintro z ⟨hz, hd⟩
      obtain ⟨j, rfl⟩ := hs hd
      obtain rfl : i = j := by_contra fun hij ↦ hz (by change f j (i, n) = d; simp [f, hij])
      exact rfl
    by_cases ha : g i ∈ D
    · have hx' : x ∉ ({g i} : Set (layer (I × ℕ) d P)) := fun h ↦
        hx ((show x = g i from h).symm ▸ ha)
      exact mem_of_superset (inter_mem (hu.mem_nhds hn) (isClosed_singleton.isOpen_compl.mem_nhds
        hx')) fun _ hy h ↦ hy.2 (he ⟨hy.1, h⟩)
    exact mem_of_superset (hu.mem_nhds hn) fun y hy h ↦
      ha ((show y = g i from he ⟨hy, h⟩) ▸ h)
  refine ⟨range g, closed _ Subset.rfl, ?_, (mk_range_eq _ hi).ge⟩
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun D hs ↦
    ⟨D, closed D hs, inter_eq_left.mpr hs⟩

end Layer

end TopologyByExample.OrderedCantorPairs
