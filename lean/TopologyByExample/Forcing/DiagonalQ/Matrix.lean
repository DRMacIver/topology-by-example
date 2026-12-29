/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Local
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tables of permutations

Choose a table one row at a time. An open stabiliser for each label gives a common
open stabiliser for every finite list of labels, including lists from different actions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Γ W π g i m n : ZFSet.{u}}

theorem matrix {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hg : Γ ∈ V)
    (hw : W ∈ V) (hp : Definable3 V P) (h : ∀ g ∈ Γ, ∀ i ∈ W, ∃ j ∈ W, P g i j) :
    ∃ π ∈ V, ∀ g ∈ Γ, ZFSet.IsFunc W W (apply π g) ∧
      ∀ i ∈ W, P g i (apply (apply π g) i) := by
  obtain ⟨π, hπ, hf, hv⟩ := exists_selector_of_definable hg (funsIn_mem hw hw)
    (P := fun g f ↦ ∀ i ∈ W, P g i (apply f i)) (by zfdef [hp]) fun g hg' ↦ by
      have hgv := trans hg hg'
      obtain ⟨f, hf, hfn, hv⟩ := exists_selector_of_definable hw hw (P := P g) (by zfdef [hp])
        (h g hg')
      exact ⟨f, (mem_funsIn hw hw).mpr ⟨hf, hfn⟩, hv⟩
  exact ⟨π, hπ, fun g hg' ↦ ⟨((mem_funsIn hw hw).mp (apply_mem_codomain hf hg')).2, hv g hg'⟩⟩

theorem Perm.mem (h : Perm W Γ π) (hg : g ∈ Γ) (hi : i ∈ W) :
    apply (apply π g) i ∈ W := apply_mem_codomain (h.func g hg) hi

theorem Perm.twice (h : Perm W Γ π) (hg : g ∈ Γ) (hi : i ∈ W) :
    apply (apply π g) (apply (apply π g) i) = i := by
  rw [h.mul _ hg _ hg _ hi, Orbit.add_self, h.id _ hi]

theorem disjoint_mono (h : g ∩ m = ∅) (hs : n ⊆ m) : g ∩ n = ∅ := by
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  obtain ⟨hxg, hxn⟩ := ZFSet.mem_inter.mp hx
  rw [← h]
  exact ZFSet.mem_inter.mpr ⟨hxg, hs hxn⟩

theorem finite_fixed {s : Set ZFSet.{u}} (hs : s.Finite)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ s, ∃ m ∈ ZFSet.omega, ∀ g ∈ Γ, g ∩ m = ∅ → P g i) :
    ∃ m ∈ ZFSet.omega, ∀ g ∈ Γ, g ∩ m = ∅ → ∀ i ∈ s, P g i := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ _ hi ↦ (Set.notMem_empty _ hi).elim⟩
  | @insert i s _ _ ih =>
    obtain ⟨m, hm, hm'⟩ := h i (Set.mem_insert i s)
    obtain ⟨n, hn, hn'⟩ := ih fun j hj ↦ h j (Set.mem_insert_of_mem i hj)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, zfNat_mem_omega (max a b), fun g hg hd j hj ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · exact hm' g hg (disjoint_mono hd (zfNat_subset_iff.mpr (le_max_left _ _)))
    · exact hn' g hg (disjoint_mono hd (zfNat_subset_iff.mpr (le_max_right _ _))) j hj

end TopologyByExample.Forcing.DiagonalQ
