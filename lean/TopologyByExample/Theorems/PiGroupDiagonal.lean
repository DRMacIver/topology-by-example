/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiGroups
public import TopologyByExample.Theorems.GridProperties

/-!
# Diagonals of hereditarily normal topological groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.GroupDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem singleton [Group X] [IsTopologicalGroup X] [CompletelyNormalSpace X]
    [T2Space X] {x : X} {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) (hn : ∀ n, u n ≠ x) :
    IsGδ ({x} : Set X) := by
  choose A B ha hb hua hxb hd using fun n ↦ t2_separation (hn n)
  let C := (⋃ n, A n)ᶜ
  have h1 : Disjoint (closure (range u)) (C \ {x}) := by
    refine disjoint_left.mpr fun y hy h ↦ ?_
    rcases closure_minimal (subset_insert x (range u))
      hu.isCompact_insert_range.isClosed hy with he | ⟨n, rfl⟩
    · exact h.2 he
    exact h.1 (mem_iUnion.mpr ⟨n, hua n⟩)
  have h2 : Disjoint (range u) (closure (C \ {x})) := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ h
    exact closure_minimal sdiff_subset (isOpen_iUnion ha).isClosed_compl h
      (mem_iUnion.mpr ⟨n, hua n⟩)
  obtain ⟨P, Q, hp, hq, hup, hcq, hpq⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  let f (n : ℕ) (y : X) := u n * x⁻¹ * y
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ B n ∩ f n ⁻¹' P,
    fun n ↦ (hb n).inter (hp.preimage (continuous_const.mul continuous_id)), ?_⟩
  ext y
  rw [mem_iInter]
  constructor
  · intro hy n
    have hxy : y = x := hy
    subst y
    exact ⟨hxb n, show f n x ∈ P by simpa [f] using hup (mem_range_self n)⟩
  intro h
  by_contra hy
  have hyc : y ∈ C := by
    intro he
    obtain ⟨n, he⟩ := mem_iUnion.mp he
    exact disjoint_left.mp (hd n) he (h n).1
  have ht : Tendsto (fun n ↦ f n y) atTop (𝓝 y) := by
    simpa [f] using (hu.mul_const x⁻¹).mul_const y
  obtain ⟨n, hnq⟩ := (ht.eventually (hq.eventually_mem (hcq ⟨hyc, hy⟩))).exists
  exact disjoint_left.mp hpq (h n).2 hnq

/-- A nontrivial convergent sequence gives a Gδ diagonal in a hereditarily normal group. -/
theorem diagonal [h : AdmitsTopologicalGroupStructure X]
    (ht : CompletelyNormalSpace X ∧ T2Space X) (hn : ¬ SequentiallyDiscreteSpace X) :
    IsGδ (Set.diagonal X) := by
  obtain ⟨g, hg⟩ := h.out
  have := ht.1
  have := ht.2
  by_contra bad
  apply hn
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra he
  rw [not_eventually] at he
  obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop he
  have hx := singleton (hu.comp hφ.tendsto_atTop) hne
  have eq : Set.diagonal X = (fun p : X × X ↦ p.1⁻¹ * p.2 * x) ⁻¹' {x} := by
    ext ⟨a, b⟩
    simp [Set.diagonal, inv_mul_eq_one]
  rw [eq] at bad
  exact bad (hx.preimage ((continuous_fst.inv.mul continuous_snd).mul continuous_const))

end TopologyByExample.GroupDiagonal
