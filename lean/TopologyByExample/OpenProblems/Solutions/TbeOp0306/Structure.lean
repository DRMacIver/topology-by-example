/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Pointwise function spaces in analytic spaces

A separable metrizable parameter space for the pointwise function space produces
a countable separating family on the domain and a countable network there.
Separation in the ambient space supplies a continuous test for each evaluation.
Only its behavior on large values and close to zero is prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous real-valued separators on a completely regular space. -/
public theorem separator [CompletelyRegularSpace X] (x : X) {K : Set X}
    (hk : IsClosed K) (hx : x ∉ K) :
    ∃ f : X → ℝ, Continuous f ∧ f x = 1 ∧ ∀ y ∈ K, f y = 0 := by
  obtain ⟨g, hg, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x K hk hx
  refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub
    (continuous_subtypeVal.comp hg), by simp [h₀], fun y hy ↦ ?_⟩
  simp [h₁ hy]

/-- Pointwise evaluation is continuous at each fixed argument. -/
public theorem continuous_eval (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The restrictions of the parameter map to codes for the embedded subspace. -/
public theorem parameter {q : (ℕ → ℕ) → Y} (hq : Continuous q) (hs : Surjective q)
    {e : CpSpace X → Y} (he : IsEmbedding e) :
    ∃ (S : Set (ℕ → ℕ)) (r : S → CpSpace X), Continuous r ∧ Surjective r := by
  let S := q ⁻¹' range e
  let f : S → range e := fun a ↦ ⟨q a, a.property⟩
  have hf : Continuous f := (hq.comp continuous_subtypeVal).subtype_mk _
  have hsf : Surjective f := by
    rintro ⟨y, hy⟩
    obtain ⟨a, rfl⟩ := hs y
    exact ⟨⟨a, hy⟩, rfl⟩
  let g := he.toHomeomorph.symm
  exact ⟨S, g ∘ f, g.continuous.comp hf, g.surjective.comp hsf⟩

variable [T35Space X]

/-- A countable family of functions separating a point from any finite set. -/
@[expose] public def Separates (v : ℕ → X → ℝ) : Prop :=
  ∀ x : X, ∀ F : Finset X, ∃ j, 1 ≤ v j x ∧ ∀ y ∈ F, y ≠ x → v j y = 0

/-- Obtain cutoffs by using a dense sequence and clipping small values to zero. -/
public theorem cutoffs {S : Type} [TopologicalSpace S] [SecondCountableTopology S]
    {r : S → CpSpace X} (hr : Continuous r) (hs : Surjective r) :
    ∃ v : ℕ → X → ℝ, (∀ j, Continuous (v j)) ∧ Separates v := by
  classical
  have : Nonempty S := ⟨(hs ⟨fun _ ↦ 0, continuous_const⟩).choose⟩
  let d := r ∘ denseSeq S
  have hd : DenseRange d := hs.denseRange.comp (denseRange_denseSeq _) hr
  refine ⟨fun j y ↦ max (4 * (d j).val y - 2) 0, fun j ↦
    ((continuous_const.mul (d j).property).sub continuous_const).max continuous_const, ?_⟩
  intro x F
  obtain ⟨g, hg, h₁, h₀⟩ := separator x (F.erase x).finite_toSet.isClosed (by simp)
  have ho : IsOpen ({f : CpSpace X | 3 / 4 < f.val x} ∩
      ⋂ y ∈ F.erase x, {f : CpSpace X | f.val y < 1 / 2}) :=
    (isOpen_lt continuous_const (continuous_eval x)).inter
      (isOpen_biInter_finset fun y _ ↦ isOpen_lt (continuous_eval y) continuous_const)
  obtain ⟨j, hj, hj'⟩ := hd.exists_mem_open ho
    ⟨⟨g, hg⟩, show (3 : ℝ) / 4 < g x by rw [h₁]; norm_num,
      mem_iInter₂.mpr fun y hy ↦ show g y < 1 / 2 by rw [h₀ y hy]; norm_num⟩
  refine ⟨j, le_max_of_le_left ?_, fun y hy hne ↦ max_eq_right ?_⟩
  · change (3 : ℝ) / 4 < (d j).val x at hj
    linarith
  · have hh : (d j).val y < 1 / 2 := mem_iInter₂.mp hj' y (Finset.mem_erase.mpr ⟨hne, hy⟩)
    linarith

/-- A countable network on the domain suffices to extract a countable subcover
of any subset. Here network members test positivity on a whole parameter neighborhood. -/
public theorem all_lindelof {S : Type} [TopologicalSpace S] [SecondCountableTopology S]
    {r : S → CpSpace X} (hr : Continuous r) (hs : Surjective r) (s : Set X) :
    IsLindelof s := by
  classical
  let N := fun B : Set S ↦ {x : X | ∀ z ∈ B, 0 < (r z).val x}
  have hn (x : X) (U : Set X) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ B ∈ countableBasis S, x ∈ N B ∧ N B ⊆ U := by
    obtain ⟨g, hg, h₁, h₀⟩ := separator x ho.isClosed_compl (fun h ↦ h hx)
    obtain ⟨z, hz⟩ := hs ⟨g, hg⟩
    have hopen : IsOpen {t | 0 < (r t).val x} :=
      isOpen_lt continuous_const ((continuous_eval x).comp hr)
    have hmem : 0 < (r z).val x := by rw [hz]; exact zero_lt_one.trans_eq h₁.symm
    obtain ⟨B, hb, hzb, hsub⟩ :=
      (isBasis_countableBasis S).exists_subset_of_mem_open hmem hopen
    refine ⟨B, hb, fun t ht ↦ hsub ht, fun y hy ↦ ?_⟩
    by_contra h
    have hp := hy z hzb
    rw [hz] at hp
    exact (h₀ y h).not_gt hp
  refine isLindelof_iff_countable_subcover.mpr fun {ι} U ho hc ↦ ?_
  let T := {B ∈ countableBasis S | ∃ i, N B ⊆ U i}
  have ht : T.Countable := (countable_countableBasis S).mono fun _ h ↦ h.1
  let := ht.to_subtype
  choose i hi using fun B : T ↦ B.property.2
  refine ⟨range i, countable_range i, fun x hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨B, hb, hxb, hsub⟩ := hn x _ (ho j) hj
  let t : T := ⟨B, hb, j, hsub⟩
  exact mem_iUnion₂.mpr ⟨i t, mem_range_self _, hi t hxb⟩

omit [T35Space X] in
/-- A test on the host separates large evaluations from the origin. The finite
set comes from continuity of the test restricted to the embedded space. -/
public theorem evaluation_test [T35Space Y] {e : CpSpace X → Y} (he : IsEmbedding e) (x : X) :
    ∃ (u : Y → ℝ) (F : Finset X), Continuous u ∧
      (∀ f : CpSpace X, 1 ≤ f.val x → u (e f) = 0) ∧
      ∀ f : CpSpace X, (∀ y ∈ F, f.val y = 0) → 3 / 4 < u (e f) := by
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  obtain ⟨O, ho, hO⟩ := he.isInducing.isOpen_iff.mp
    (isOpen_lt (continuous_eval x) (continuous_const (y := (1 : ℝ))))
  have hz : e z ∈ O := by
    change z ∈ e ⁻¹' O
    rw [hO]
    exact zero_lt_one
  obtain ⟨u, hu, h₁, h₀⟩ := separator (e z) ho.isClosed_compl (fun h ↦ h hz)
  have hv : IsOpen {f : CpSpace X | 3 / 4 < u (e f)} :=
    isOpen_lt continuous_const (hu.comp he.continuous)
  have hmem : z ∈ {f : CpSpace X | 3 / 4 < u (e f)} := by
    simp only [mem_ofPred_eq, h₁]
    norm_num
  obtain ⟨V, hV, hr⟩ := isOpen_induced_iff.mp hv
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hV z.val ((Set.ext_iff.mp hr z).mpr hmem)
  refine ⟨u, F, hu, fun f hf ↦ h₀ _ ?_, fun f hf ↦ ?_⟩
  · intro h
    have : f ∈ e ⁻¹' O := h
    rw [hO] at this
    exact hf.not_gt this
  · change f ∈ {f : CpSpace X | 3 / 4 < u (e f)}
    rw [← hr]
    refine hs (mem_pi.mpr fun y hy ↦ ?_)
    rw [hf y hy]
    exact (hw y hy).2

end TopologyByExample.OpenProblems.AnalyticHost
