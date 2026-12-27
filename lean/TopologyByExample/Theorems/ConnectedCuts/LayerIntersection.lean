/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerGraph
public import Mathlib.Topology.Constructions.SumProd

/-!
# Intersection of saturated open sets

Every nonempty saturated open set contains a cylinder on the left.
Consequently its right part is dense in each layer whose index is at
least the prefix length. Two such sets meet on a common layer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

/-- The topological sum of the two copies. -/
abbrev Source := X ⊕ X

/-- A clopen layer of the right side. -/
def layer (k : ℕ) : Set X := {y | y 0 = k}

theorem layer_open (k : ℕ) : IsOpen (layer k) :=
  (isOpen_discrete ({k} : Set ℕ)).preimage (show Continuous (fun x : X ↦ x 0) from
    continuous_apply 0)

/-- The empty prefix imposing no constraints. -/
def emptyPrefix : Prefix := ⟨0, Fin.elim0⟩

theorem mem_emptyPrefix (x : X) : x ∈ cyl emptyPrefix :=
  fun i ↦ Fin.elim0 i

namespace Matching

/-- A set saturated under all identifications specified by `S`. -/
def Saturated (e : Matching) (S : Set ℕ) (U : Set Source) : Prop :=
  ∀ n ∈ S, Sum.inl (e.edge n).1 ∈ U ↔ Sum.inr (e.edge n).2 ∈ U

variable {e : Matching} {S : Set ℕ} {U V : Set Source}

theorem Frequent.left_dense (hf : e.Frequent S) :
    Dense ((fun i ↦ (e.edge i).1) '' S) := by
  refine dense_iff_inter_open.mpr fun W ho hn ↦ ?_
  obtain ⟨s, hs⟩ := exists_cyl ho hn
  obtain ⟨i, hi, hm⟩ := hf s emptyPrefix
    (high_of_free _ (mem_emptyPrefix (fun _ ↦ s.1)) le_rfl)
  exact ⟨_, hs hm.1, i, hi, rfl⟩

theorem Frequent.right_dense (hf : e.Frequent S) :
    Dense ((fun i ↦ (e.edge i).2) '' S) := by
  refine dense_iff_inter_open.mpr fun W ho hn ↦ ?_
  obtain ⟨s, hs⟩ := exists_cyl ho hn
  obtain ⟨i, hi, hm⟩ :=
    hf emptyPrefix s (high_of_free _ (prolong_mem s 0) (Nat.zero_le _))
  exact ⟨_, hs hm.2, i, hi, rfl⟩

theorem Frequent.left_cylinder (hf : e.Frequent S) (ho : IsOpen U) (hn : U.Nonempty)
    (hs : e.Saturated S U) : ∃ s, cyl s ⊆ Sum.inl ⁻¹' U := by
  apply exists_cyl (ho.preimage continuous_inl)
  obtain ⟨x | y, h⟩ := hn
  · exact ⟨x, h⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hm⟩ :=
    hf.right_dense.exists_mem_open (ho.preimage continuous_inr) ⟨y, h⟩
  exact ⟨_, (hs i hi).mpr hm⟩

theorem Frequent.right_layer (hf : e.Frequent S) (hu : e.Saturated S U) {s : Prefix}
    (hs : cyl s ⊆ Sum.inl ⁻¹' U) {k : ℕ} (hk : s.1 ≤ k)
    {W : Set X} (ho : IsOpen W) (hn : W.Nonempty) (hw : W ⊆ layer k) :
    ∃ y ∈ W, Sum.inr y ∈ U := by
  obtain ⟨t, ht⟩ := exists_cyl ho hn
  have hy : prolong t 0 0 = k := hw (ht (prolong_mem t 0))
  obtain ⟨i, hi, hm⟩ :=
    hf s t (high_of_free s (prolong_mem t 0) (hk.trans_eq hy.symm))
  exact ⟨_, ht hm.2, (hu i hi).mp (hs hm.1)⟩

theorem Frequent.inter (hf : e.Frequent S) (ho : IsOpen U) (hp : IsOpen V)
    (hn : U.Nonempty) (hm : V.Nonempty) (hu : e.Saturated S U) (hv : e.Saturated S V) :
    (U ∩ V).Nonempty := by
  obtain ⟨s, hs⟩ := hf.left_cylinder ho hn hu
  obtain ⟨t, ht⟩ := hf.left_cylinder hp hm hv
  let k := max s.1 t.1
  obtain ⟨y, hy, hyu⟩ :=
    hf.right_layer hu hs (le_max_left _ t.1) (layer_open k) ⟨fun _ ↦ k, rfl⟩ Subset.rfl
  obtain ⟨z, hz, hzv⟩ :=
    hf.right_layer hv ht (le_max_right s.1 _) ((ho.preimage continuous_inr).inter (layer_open k))
      ⟨y, hyu, hy⟩ inter_subset_right
  exact ⟨Sum.inr z, hz.1, hzv⟩

end Matching

end Layers

end TopologyByExample.ConnectedCuts
