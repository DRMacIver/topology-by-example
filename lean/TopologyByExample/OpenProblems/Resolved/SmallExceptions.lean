/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.Frames
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic

/-!
# Extension of maps outside zero-dimensional sets

Let `L` be an absolute neighbourhood extensor which is an absolute extensor for the compact
metrizable spaces of dimension at most one. A continuous map of a closed subset of a compact
metrizable space of dimension at most two to `L` extends to the complement of a closed
zero-dimensional set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open TopologyByExample.OpenProblems.QagtPartQ1 NbhdExtensor
open scoped Function

/-- Every map of a closed subset of a compact metrizable space of dimension at most one extends. -/
@[expose] def CurveExt (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z],
    TopologyByExample.CoveringDimLe Z 1 → IsAbsExtensor Z L

variable {X L : Type} [MetricSpace X] [CompactSpace X] [TopologicalSpace L]

/-- Finitely many disjoint small open sets with a complement of dimension at most one. -/
theorem exists_small_pieces (hX : SmallInductiveDimLe 2 X) {ε : ℝ} (hε : 0 < ε) :
    ∃ (ι : Type) (G : ι → Set X), (∀ i, IsOpen (G i)) ∧ Pairwise (Disjoint on G) ∧
      (∀ i, ∀ x ∈ G i, ∀ y ∈ G i, dist x y < ε) ∧ IsClosed (⋃ i, G i)ᶜ ∧
      TopologyByExample.CoveringDimLe ↥(⋃ i, G i)ᶜ 1 := by
  classical
  choose W hW hxW hWb hWd using fun x : X ↦ Frames.exists_frame hX (isClosed_singleton (x := x))
    (Metric.isOpen_ball (x := x) (ε := ε / 2)) (singleton_subset_iff.2
      (Metric.mem_ball_self (half_pos hε)))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W hW fun x _ ↦
    mem_iUnion.2 ⟨x, hxW x rfl⟩
  let G : Set t → Set X := fun s ↦ (⋂ x ∈ s, W x) ∩ ⋂ x ∈ sᶜ, (closure (W x))ᶜ
  have hG : ∀ s, IsOpen (G s) := fun s ↦
    ((toFinite s).isOpen_biInter fun x _ ↦ hW x).inter
      ((toFinite sᶜ).isOpen_biInter fun x _ ↦ isClosed_closure.isOpen_compl)
  have hGi : ∀ s, ∀ y ∈ G s, ∀ x : t, y ∈ W x ↔ x ∈ s := by
    intro s y hy x
    by_cases hx : x ∈ s
    · exact iff_of_true (mem_iInter₂.1 hy.1 x hx) hx
    · exact iff_of_false (fun h ↦ mem_iInter₂.1 hy.2 x hx (subset_closure h)) hx
  refine ⟨Set t, G, hG, fun s s' hss ↦ disjoint_left.2 fun y hy hy' ↦ hss ?_, ?_,
    (isOpen_iUnion hG).isClosed_compl, ?_⟩
  · ext x
    rw [← hGi s y hy x, ← hGi s' y hy' x]
  · intro s y hy z hz
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    have h1 := hWb x (subset_closure hyx)
    have h2 := hWb x (subset_closure ((hGi s z hz ⟨x, hx⟩).2 ((hGi s y hy ⟨x, hx⟩).1 hyx)))
    rw [Metric.mem_ball] at h1 h2
    linarith [dist_triangle_right y z x]
  · refine Frames.coveringDimLe_of_subset_iUnion (isOpen_iUnion hG).isClosed_compl
      (fun x : t ↦ frontier (W x)) (fun x ↦ isClosed_frontier) (fun y hy ↦ ?_) fun x ↦ hWd x
    by_contra h
    refine hy (mem_iUnion.2 ⟨{x | y ∈ W x}, mem_iInter₂.2 fun x hx ↦ hx, mem_iInter₂.2
      fun x hx hyx ↦ h (mem_iUnion.2 ⟨x, hyx, ?_⟩)⟩)
    rw [(hW x).interior_eq]
    exact hx

/-- One step of the extension. -/
theorem exists_step (hX : SmallInductiveDimLe 2 X) (hL : NbhdExt L) (hL' : CurveExt L)
    {F : Set X} (hF : IsClosed F) {f : X → L} (hf : ContinuousOn f F) {ε : ℝ} (hε : 0 < ε) :
    ∃ (F' : Set X) (f' : X → L), IsClosed F' ∧ F ⊆ interior F' ∧ ContinuousOn f' F' ∧
      EqOn f' f F ∧ ∃ (ι : Type) (G : ι → Set X), (∀ i, IsOpen (G i)) ∧
        Pairwise (Disjoint on G) ∧ (∀ i, ∀ x ∈ G i, ∀ y ∈ G i, dist x y < ε) ∧
        F'ᶜ ⊆ ⋃ i, G i := by
  classical
  obtain ⟨ι, G, hG, hGd, hGε, hT, hTd⟩ := exists_small_pieces hX hε
  set T : Set X := (⋃ i, G i)ᶜ with hTdef
  have : CompactSpace T := isCompact_iff_compactSpace.1 hT.isCompact
  have hcomp : ContinuousOn (fun x : T ↦ f x.val) ((↑) ⁻¹' F) :=
    hf.comp continuous_subtypeVal.continuousOn fun _ hx ↦ hx
  obtain ⟨g, hg, hgf⟩ := hL' T hTd ((↑) ⁻¹' F) (hF.preimage continuous_subtypeVal)
    (fun x ↦ f x.val.val) (continuousOn_iff_continuous_domRestrict.1 hcomp)
  let f₁ : X → L := fun x ↦ if h : x ∈ T then g ⟨x, h⟩ else f x
  have hf₁T : ContinuousOn f₁ T := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hg using 1
    ext x
    simp [f₁]
  have hf₁F : EqOn f₁ f F := fun x hx ↦ by
    by_cases h : x ∈ T
    · simp only [f₁, h, dite_true]
      exact hgf ⟨⟨x, h⟩, hx⟩
    · simp [f₁, h]
  obtain ⟨O, f', hO, hFO, hf', hff'⟩ := hL X (F ∪ T) f₁ (hF.union hT)
    ((hf.congr hf₁F).union_of_isClosed hf₁T hF hT)
  obtain ⟨V, hV, hFV, hVO⟩ := normal_exists_closure_subset (hF.union hT) hO hFO
  refine ⟨closure V, f', isClosed_closure, subset_union_left.trans
    (hFV.trans (interior_maximal subset_closure hV)), hf'.mono hVO,
    fun x hx ↦ (hff' (Or.inl hx)).trans (hf₁F hx), ι, G, hG, hGd, hGε, ?_⟩
  rw [compl_subset_comm]
  exact subset_union_right.trans (hFV.trans subset_closure)

/-- Extension of a map to the complement of a closed zero-dimensional set. -/
theorem exists_small_exception (hX : SmallInductiveDimLe 2 X) (hL : NbhdExt L)
    (hL' : CurveExt L) {F : Set X} (hF : IsClosed F) {f : X → L} (hf : ContinuousOn f F) :
    ∃ (C : Set X) (g : X → L), IsClosed C ∧ SmallInductiveDimLe 0 C ∧ Disjoint C F ∧
      ContinuousOn g Cᶜ ∧ EqOn g f F := by
  classical
  let St := {q : Set X × (X → L) // IsClosed q.1 ∧ ContinuousOn q.2 q.1}
  have hstep : ∀ (n : ℕ) (q : St), ∃ q' : St, q.val.1 ⊆ interior q'.val.1 ∧
      EqOn q'.val.2 q.val.2 q.val.1 ∧ ∃ (ι : Type) (G : ι → Set X), (∀ i, IsOpen (G i)) ∧
        Pairwise (Disjoint on G) ∧ (∀ i, ∀ x ∈ G i, ∀ y ∈ G i, dist x y < 1 / ((n : ℝ) + 1)) ∧
        q'.val.1ᶜ ⊆ ⋃ i, G i := by
    intro n q
    obtain ⟨F', f', h1, h2, h3, h4, h5⟩ := exists_step hX hL hL' q.property.1 q.property.2
      (Nat.one_div_pos_of_nat (n := n) (α := ℝ))
    exact ⟨⟨(F', f'), h1, h3⟩, h2, h4, h5⟩
  choose next hnext using hstep
  let Q : ℕ → St := fun n ↦ Nat.rec ⟨(F, f), hF, hf⟩ next n
  have hQ : ∀ n, Q (n + 1) = next n (Q n) := fun n ↦ rfl
  have h1 : ∀ n, (Q n).val.1 ⊆ interior (Q (n + 1)).val.1 := fun n ↦ by
    rw [hQ]; exact (hnext n _).1
  have hmono : Monotone fun n ↦ (Q n).val.1 :=
    monotone_nat_of_le_succ fun n ↦ (h1 n).trans interior_subset
  have h2 : ∀ n k, EqOn (Q (n + k)).val.2 (Q n).val.2 (Q n).val.1 := by
    intro n k
    induction k with
    | zero => exact fun _ _ ↦ rfl
    | succ k ih =>
      intro x hx
      rw [← ih hx, ← add_assoc, hQ]
      exact (hnext _ _).2.1 (hmono (Nat.le_add_right n k) hx)
  let O : Set X := ⋃ n, interior (Q n).val.1
  have hO : IsOpen O := isOpen_iUnion fun _ ↦ isOpen_interior
  have hQO : ∀ n, (Q n).val.1 ⊆ O := fun n ↦ (h1 n).trans (subset_iUnion_of_subset (n + 1)
    Subset.rfl)
  let g : X → L := fun x ↦ if h : ∃ n, x ∈ (Q n).val.1 then (Q (Nat.find h)).val.2 x else f x
  have hg : ∀ n, EqOn g (Q n).val.2 (Q n).val.1 := by
    intro n x hx
    have h : ∃ n, x ∈ (Q n).val.1 := ⟨n, hx⟩
    simp only [g, h, dite_true]
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (Nat.find_min' h hx)
    have := h2 (Nat.find h) k (Nat.find_spec h)
    rw [← hk] at this
    exact this.symm
  refine ⟨Oᶜ, g, hO.isClosed_compl, ?_, disjoint_left.2 fun x hx hxF ↦ hx (hQO 0 hxF), ?_, hg 0⟩
  · rintro ⟨x, hx⟩ U hU hxU
    obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU' x hxU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨-, -, ι, G, hG, hGd, hGn, hGc⟩ := hnext n (Q n)
    have hcov : ∀ y ∈ Oᶜ, ∃ i, y ∈ G i := fun y hy ↦
      mem_iUnion.1 (hGc fun h ↦ hy (hQO (n + 1) h))
    obtain ⟨i, hi⟩ := hcov x hx
    have hclopen : IsClopen ((↑) ⁻¹' G i : Set ↥Oᶜ) := by
      refine ⟨?_, (hG i).preimage continuous_subtypeVal⟩
      have : ((↑) ⁻¹' G i : Set ↥Oᶜ) = ((↑) ⁻¹' ⋃ j ∈ {j | j ≠ i}, G j)ᶜ := by
        ext y
        simp only [mem_preimage, mem_compl_iff, mem_iUnion, not_exists]
        refine ⟨fun h j hj hj' ↦ disjoint_left.1 (hGd hj) hj' h, fun h ↦ ?_⟩
        obtain ⟨j, hj⟩ := hcov y y.property
        by_contra h'
        exact h j (fun hji ↦ h' (hji ▸ hj)) hj
      rw [this]
      exact ((isOpen_biUnion fun j _ ↦ hG j).preimage continuous_subtypeVal).isClosed_compl
    refine ⟨_, hclopen.isOpen, hi, fun y hy ↦ hεU ?_, hclopen.frontier_eq⟩
    exact Metric.mem_ball.2 ((hGn i y hy x hi).trans hn)
  · rw [compl_compl]
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    refine ContinuousAt.continuousWithinAt ?_
    have h3 := (Q n).property.2.continuousAt (mem_interior_iff_mem_nhds.1 hn)
    exact h3.congr (mem_of_superset (mem_interior_iff_mem_nhds.1 hn) fun y hy ↦ (hg n hy).symm)

end TopologyByExample.OpenProblems.Resolved.Modification
