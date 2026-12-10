/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.ChoquetCovers
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Order.KonigLemma

/-!
# Complete metrizability from a strong Choquet strategy

The locally finite covers obtained from the strategy extend to the metric completion. On a
G-delta neighborhood of the original space the active nodes at every level form a nonempty
finite set. Kőnig's lemma supplies a coherent play; its common point is the given point of
the completion.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Topology TopologicalSpace Function UniformSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private def lifted {X Y : Type} [TopologicalSpace Y] (e : X → Y) (U : Set X) : Set Y :=
  (closure (e '' Uᶜ))ᶜ

private theorem open_lifted {X Y : Type} [TopologicalSpace Y] (e : X → Y) (U : Set X) :
    IsOpen (lifted e U) := isClosed_closure.isOpen_compl

private theorem lifted_mono {X Y : Type} [TopologicalSpace Y] {e : X → Y} {U V : Set X}
    (hu : U ⊆ V) : lifted e U ⊆ lifted e V :=
  compl_subset_compl.mpr (closure_mono (image_mono (compl_subset_compl.mpr hu)))

private theorem trace_lifted {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) {U : Set X} (ho : IsOpen U) :
    e ⁻¹' lifted e U = U := by
  rw [lifted, preimage_compl, ← he.closure_eq_preimage_closure_image, ho.isClosed_compl.closure_eq,
    compl_compl]

private def regularPart {I Y : Type} [TopologicalSpace Y] (V : I → Set Y) : Set Y :=
  {y | ∃ W, IsOpen W ∧ y ∈ W ∧ {i | (V i ∩ W).Nonempty}.Finite}

private theorem open_regularPart {I Y : Type} [TopologicalSpace Y] (V : I → Set Y) :
    IsOpen (regularPart V) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro y ⟨W, hW, hy, hfin⟩
  exact ⟨W, fun z hz => ⟨W, hW, hz, hfin⟩, hW, hy⟩

private theorem regularPart_finite {I Y : Type} [TopologicalSpace Y] {V : I → Set Y} {y : Y}
    (h : y ∈ regularPart V) : {i | y ∈ V i}.Finite := by
  obtain ⟨W, _, hy, hfin⟩ := h
  exact hfin.subset fun i hi => ⟨y, hi, hy⟩

private theorem mem_regularPart {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hf : LocallyFinite U) (x : X) :
    e x ∈ regularPart (fun i => lifted e (U i)) := by
  obtain ⟨D, hx, hfin⟩ := hf x
  obtain ⟨H, hHD, hH, hxH⟩ := mem_nhds_iff.mp hx
  have tr (z : X) {V : Set X} (hv : IsOpen V) : e z ∈ lifted e V ↔ z ∈ V :=
    Set.ext_iff.mp (trace_lifted he hv) z
  refine ⟨lifted e H, open_lifted .., (tr _ hH).mpr hxH, hfin.subset ?_⟩
  intro i hi
  obtain ⟨z, hz₁, hz₂⟩ := hd.exists_mem_open ((open_lifted ..).inter (open_lifted ..)) hi
  exact ⟨z, (tr _ (ho _)).mp hz₁, hHD ((tr _ hH).mp hz₂)⟩

private theorem mem_lifted_closure {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e) {U : Set X} (hU : IsOpen U)
    {y : Y} (hy : y ∈ lifted e U) : y ∈ closure (e '' U) := by
  apply _root_.mem_closure_iff.mpr
  intro W hW hyW
  obtain ⟨z, hz₁, hz₂⟩ := hd.exists_mem_open (hW.inter (open_lifted e U)) ⟨y, hyW, hy⟩
  exact ⟨e z, hz₁, z, (Set.ext_iff.mp (trace_lifted he hU) z).mp hz₂, rfl⟩

private theorem finite_branch {A : ℕ → Type} [∀ n, Finite (A n)] [∀ n, Nonempty (A n)]
    (p : ∀ n, A (n + 1) → A n) : ∃ a : ∀ n, A n, ∀ n, p n (a (n + 1)) = a n := by
  let proj {i j : ℕ} (h : i ≤ j) (a : A j) := Nat.decreasingInduction
    (motive := fun n _ => A n) (fun n _ => p n) a h
  obtain ⟨a, ha⟩ := exists_seq_forall_proj_of_forall_finite (α := A) (fun h x => proj h x)
    (fun a => by simp [proj]) (fun {_ _ _} hij hjk a =>
      (Nat.decreasingInduction_trans (motive := fun n _ => A n) hij hjk (fun n _ => p n) a).symm)
    (fun _ _ => toFinite _)
  exact ⟨a, fun n => by simpa [proj] using ha (Nat.le_succ n)⟩

private theorem range_gdelta {X : Type} [MetricSpace X] (h : QagtPartQ2.IsStronglyChoquet X) :
    IsGδ (range ((↑) : X → Completion X)) := by
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := Completion.coe_isometry.isEmbedding
  have hd : DenseRange e := Completion.denseRange_coe
  obtain ⟨U, p, ho, hc, hf, hs, hwin⟩ := exists_choquet_covers h
  let V (n : ℕ) (i : X) := lifted e (U n i)
  let G (n : ℕ) := regularPart (V n) ∩ ⋃ i, V n i
  have eq : range e = ⋂ n, G n := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      apply mem_iInter.mpr
      intro n
      obtain ⟨i, hi⟩ := hc n x
      exact ⟨mem_regularPart he hd (U n) (ho n) (hf n) x, mem_iUnion.mpr
        ⟨i, (Set.ext_iff.mp (trace_lifted he (ho n i)) x).mpr hi⟩⟩
    · intro hy
      have hn (n : ℕ) : y ∈ G n := mem_iInter.mp hy n
      let I (n : ℕ) := {i : X // y ∈ V n i}
      have (n : ℕ) : Finite (I n) := (regularPart_finite (hn n).1).to_subtype
      have (n : ℕ) : Nonempty (I n) := nonempty_subtype.mpr (mem_iUnion.mp (hn n).2)
      let par (n : ℕ) (a : I (n + 1)) : I n := ⟨p n a.val, lifted_mono (hs n _) a.prop⟩
      obtain ⟨a, ha⟩ := finite_branch par
      obtain ⟨z, hz⟩ := hwin (fun n => (a n).val) (fun n => congrArg Subtype.val (ha n))
      refine ⟨z, ?_⟩
      change (z : Completion X) = y
      by_contra hne
      have hpos := dist_pos.mpr (Ne.symm hne)
      obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (half_pos hpos)
      have hyc := mem_lifted_closure he hd (ho n (a n).val) (a n).prop
      have hsub : e '' U n (a n).val ⊆ closedBall (e z) (2 / ((n : ℝ) + 1)) := by
        rintro _ ⟨w, hw, rfl⟩
        exact (Completion.dist_eq w z).trans_le (hz n w hw)
      have hle := closure_minimal hsub isClosed_closedBall hyc
      change dist y (z : Completion X) ≤ 2 / ((n : ℝ) + 1) at hle
      have h2 : 2 / ((n : ℝ) + 1) = 2 * (1 / ((n : ℝ) + 1)) := by ring
      rw [h2] at hle
      linarith
  rw [show range ((↑) : X → Completion X) = ⋂ n, G n from eq]
  exact IsGδ.iInter_of_isOpen fun n =>
    (open_regularPart _).inter (isOpen_iUnion fun _ => open_lifted ..)

/-- A metrizable strong Choquet space admits a compatible complete metric. -/
theorem complete_of_stronglyChoquet {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (h : QagtPartQ2.IsStronglyChoquet X) : IsCompletelyMetrizableSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have := (range_gdelta h).isCompletelyMetrizableSpace
  exact (Completion.coe_isometry (α := X)).isEmbedding.toHomeomorph.isClosedEmbedding
    |>.IsCompletelyMetrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
