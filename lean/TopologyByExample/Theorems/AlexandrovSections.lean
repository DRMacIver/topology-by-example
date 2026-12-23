/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Convenient.GeneratedBy
public import TopologyByExample.Theorems.RadialMore

/-!
# Open sections of a product with an Alexandrov space

A subset is open once its sections in both directions are open. This lets us test
openness using maps into just one factor at a time.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [AlexandrovDiscrete Y]

/-- With an Alexandrov second factor, separate openness implies openness. -/
theorem isOpen_prod_of_sections {U : Set (X × Y)}
    (hx : ∀ y, IsOpen {x | (x, y) ∈ U}) (hy : ∀ x, IsOpen {y | (x, y) ∈ U}) :
    IsOpen U := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ h
  refine mem_of_superset (((hx y).prod (isOpen_nhdsKer (s := {y}))).mem_nhds
    ⟨h, subset_nhdsKer (mem_singleton y)⟩) ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  exact nhdsKer_singleton_subset_iff_mem_nhds.mpr ((hy a).mem_nhds ha) hb

/-- If a family of test spaces generates both factors, it generates the product
when the second factor is Alexandrov. No products of test spaces are required. -/
theorem isGeneratedBy_prod_alexandrov {ι : Type*} (P : ι → Type*) [∀ i, TopologicalSpace (P i)]
    [IsGeneratedBy P X] [IsGeneratedBy P Y] : IsGeneratedBy P (X × Y) := by
  constructor
  apply continuous_def.mpr
  intro U hU
  have h := WithGeneratedByTopology.isOpen_iff.mp hU
  apply isOpen_prod_of_sections
  · intro y
    apply (IsGeneratedBy.isOpen_iff P).mpr
    intro i f
    exact h ⟨fun t ↦ (f t, y), f.continuous.prodMk continuous_const⟩
  · intro x
    apply (IsGeneratedBy.isOpen_iff P).mpr
    intro i f
    exact h ⟨fun t ↦ (x, f t), continuous_const.prodMk f.continuous⟩

namespace RadialMore

/-- An Alexandrov factor preserves pseudoradiality. -/
theorem pseudo_prod_alexandrov [h : Pseudo X] : Pseudo (X × Y) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_prod_of_sections ?_ ?_)⟩
  · intro y
    exact (h.out _ (ha.preimage (f := fun x ↦ (x, y)) (by fun_prop))).isOpen_compl
  · intro x
    rw [isOpen_iff_forall_specializes]
    intro b y hs hy hb
    exact hy (ha.mem (f := fun _ : ℕ ↦ (x, b)) (fun _ ↦ hb)
      (tendsto_const_nhds.prodMk_nhds (tendsto_const_pure.mono_right (specializes_iff_pure.mp hs))))

/-- An Alexandrov factor preserves weak first countability. -/
theorem weak_prod_alexandrov [h : Weak X] : Weak (X × Y) := by
  obtain ⟨B, hr, hd, ho⟩ := h.out
  refine ⟨fun p n ↦ B p.1 n ×ˢ nhdsKer {p.2},
    fun p n ↦ ⟨hr _ _, subset_nhdsKer (mem_singleton _)⟩,
    fun p _ _ hmn ↦ Set.prod_mono (hd p.1 hmn) Subset.rfl, fun U ↦ ⟨?_, ?_⟩⟩
  · rintro hU ⟨x, y⟩ hxy
    have hx : IsOpen {a | (a, y) ∈ U} := hU.preimage (continuous_id.prodMk continuous_const)
    obtain ⟨n, hn⟩ := (ho _).mp hx x hxy
    refine ⟨n, ?_⟩
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    have hy : IsOpen {c | (a, c) ∈ U} := hU.preimage (continuous_const.prodMk continuous_id)
    exact nhdsKer_singleton_subset_iff_mem_nhds.mpr (hy.mem_nhds (hn ha)) hb
  · intro hU
    apply isOpen_prod_of_sections
    · intro y
      refine (ho _).mpr fun x hxy ↦ ?_
      obtain ⟨n, hn⟩ := hU (x, y) hxy
      exact ⟨n, fun _ ha ↦ hn ⟨ha, subset_nhdsKer (mem_singleton y)⟩⟩
    · intro x
      rw [isOpen_iff_mem_nhds]
      intro y hxy
      obtain ⟨n, hn⟩ := hU (x, y) hxy
      exact nhdsKer_singleton_subset_iff_mem_nhds.mp fun _ hb ↦ hn ⟨hr x n, hb⟩

end RadialMore

end TopologyByExample
