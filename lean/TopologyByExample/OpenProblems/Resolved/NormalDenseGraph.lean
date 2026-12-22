/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Theorems.DenseGraph

/-!
# Normality of the dense graph

Separate the vertex traces first. In each edge enlarge the two closed sets by
closed tails, then apply normality of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NormalDenseGraph

open DenseGraph

variable {X : Type} [TopologicalSpace X] {S : Set X}

private def safe (U : Set X) (B : Set (DenseGraph S)) (i : DenseGraphEdge S) : Set ℝ :=
  {t | ∀ s : ℝ, s - 1 < t → t < s + 1 → edge i s ∈ tube S U 0 ∧ edge i s ∉ B}

omit [TopologicalSpace X] in
private theorem closed_safe (U : Set X) (B : Set (DenseGraph S)) (i : DenseGraphEdge S) :
    IsClosed (safe U B i) := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro t ht
  change ¬∀ s : ℝ, s - 1 < t → t < s + 1 → edge i s ∈ tube S U 0 ∧ edge i s ∉ B at ht
  simp only [not_forall] at ht
  obtain ⟨s, h, k, l⟩ := ht
  exact ⟨Ioo (s - 1) (s + 1), fun _ hw h' ↦ l (h' s hw.1 hw.2), isOpen_Ioo, h, k⟩

private def assemble (U : Set X) (P : DenseGraphEdge S → Set ℝ) :
    Set (DenseGraph S) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => t ∈ P i

private theorem open_assemble {U : Set X} {B : Set (DenseGraph S)} (hu : IsOpen U)
    (hb : IsClosed B) (hd : ∀ x ∈ U, v x ∉ B) {P : DenseGraphEdge S → Set ℝ}
    (hp : ∀ i, IsOpen (P i)) (hs : ∀ i, safe U B i ⊆ P i) : IsOpen (assemble U P) := by
  refine ⟨hp, fun x hx ↦ ?_⟩
  obtain ⟨W, hw, hxw, r, hr, h⟩ := tube_basis (hb.isOpen_compl.mem_nhds (hd x hx))
  refine ⟨U ∩ W, hu.inter hw, ⟨hx, hxw⟩, r + 1, by linarith, ?_⟩
  rintro (y | ⟨i, t⟩) hy
  · exact hy.1
  apply hs i
  intro s a b
  have hs' : edge i s ∈ tube S (U ∩ W) r := by
    rcases hy with h' | ⟨ha, ht⟩ | ⟨hb', ht⟩
    · exact Or.inl h'
    · exact Or.inr (Or.inl ⟨ha, by linarith⟩)
    · exact Or.inr (Or.inr ⟨hb', by linarith⟩)
  exact ⟨tube_mono inter_subset_left hr.le hs', h (tube_mono inter_subset_right le_rfl hs')⟩

private theorem graph_normal [NormalSpace X] : NormalSpace (DenseGraph S) := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ :=
    normal_separation (ha.preimage continuous_v) (hb.preimage continuous_v) (hd.preimage _)
  have sep (i : DenseGraphEdge S) :
      SeparatedNhds (edge i ⁻¹' A ∪ safe U B i) (edge i ⁻¹' B ∪ safe V A i) := by
    apply normal_separation ((ha.preimage (continuous_edge i)).union (closed_safe _ _ _))
      ((hb.preimage (continuous_edge i)).union (closed_safe _ _ _))
    rw [Set.disjoint_left]
    intro t ht ht'
    have self (W : Set X) (C : Set (DenseGraph S)) (h : t ∈ safe W C i) :=
      h t (by linarith) (by linarith)
    rcases ht with h | h <;> rcases ht' with k | k
    · exact disjoint_left.mp hd h k
    · exact (self _ _ k).2 h
    · exact (self _ _ h).2 k
    · have h1 := (self _ _ h).1
      have h2 := (self _ _ k).1
      have hl : i.a.val ∈ U → i.a.val ∈ V → False := fun h ↦ disjoint_left.mp huv h
      have hr : i.b.val ∈ U → i.b.val ∈ V → False := fun h ↦ disjoint_left.mp huv h
      rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 <;> grind
  choose P Q hp hq hap hbq hd' using sep
  refine ⟨assemble U P, assemble V Q, open_assemble hu hb
    (fun _ h k ↦ disjoint_left.mp huv h (hbv k)) hp (fun i ↦ subset_union_right.trans (hap i)),
    open_assemble hv ha (fun _ h k ↦ disjoint_left.mp huv (hau k) h) hq
      (fun i ↦ subset_union_right.trans (hbq i)), ?_, ?_, ?_⟩
  · rintro (x | ⟨i, t⟩) hx
    · exact hau hx
    · exact hap i (Or.inl hx)
  · rintro (x | ⟨i, t⟩) hx
    · exact hbv hx
    · exact hbq i (Or.inl hx)
  · rw [Set.disjoint_left]
    rintro (x | ⟨i, t⟩) hx hy
    · exact disjoint_left.mp huv hx hy
    · exact disjoint_left.mp (hd' i) hx hy

/-- The dense graph of the Franklin–Rajagopalan space answers TBE-OP-11663. -/
public theorem op11663 : FrontierMined.GeneralObstructionRowMUA11663 := by
  have he := isClosedEmbedding_v (S := selected FranklinRajagopalan)
  exact ⟨onDense FranklinRajagopalan, inferInstance, inferInstance, graph_normal,
    fun _ ↦ FranklinRajagopalan.not_perfectlyNormalSpace he.isInducing.perfectlyNormalSpace,
    inferInstance, inferInstance, fun _ ↦ FranklinRajagopalan.not_lindelofSpace
      ⟨by rw [he.isInducing.isLindelof_iff, image_univ]; exact he.isClosed_range.isLindelof⟩⟩

end TopologyByExample.OpenProblems.Resolved.NormalDenseGraph
