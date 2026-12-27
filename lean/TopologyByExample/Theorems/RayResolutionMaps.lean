/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionSequences
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# Relabelling rays

A sequence of positive heights tending to zero on one ray detects every
strictly lower label. Consequently a height-preserving change of labels is
continuous precisely when it is strictly monotone. It is an embedding
precisely when it comes from an order embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P Q : Type*}

/-- Change labels without changing heights. -/
def relabel (f : P → Q) (x : Space P) : Space Q := ⟨f x.label, x.height, x.pos⟩

/-- A sequence along the ray with label `q`, descending to height zero. -/
noncomputable def descending (q : P) (n : ℕ) : Space P :=
  ⟨q, 1 / (n + 1 : ℝ), by positivity⟩

variable [PartialOrder P] [PartialOrder Q]

/-- Descending on one ray detects strict inequality of labels. -/
theorem descending_tendsto_iff {x : Space P} {q : P} :
    Tendsto (descending q) atTop (𝓝 x) ↔ x.label < q := by
  have hh : Tendsto (fun n ↦ (descending q n).height) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨fun h ↦ ?_, fun h ↦ tendsto_of_higher (Eventually.of_forall fun _ ↦ h) hh⟩
  have ho : region x.label (Ioi (x.height / 2)) 1 ∈ 𝓝 x :=
    (isOpen_region isOpen_Ioi zero_lt_one).mem_nhds (.inl ⟨rfl, half_lt_self x.pos⟩)
  obtain ⟨n, hn, ht⟩ := ((h.eventually ho).and (hh.eventually_lt_const (half_pos x.pos))).exists
  exact (hn.resolve_left fun he ↦ ht.not_ge (le_of_lt he.2)).1

/-- A change of labels is continuous if and only if it preserves strict comparisons. -/
theorem continuous_relabel_iff {f : P → Q} : Continuous (relabel f) ↔ StrictMono f := by
  constructor
  · intro hf p q hp
    let x : Space P := ⟨p, 1, zero_lt_one⟩
    refine (descending_tendsto_iff (x := relabel f x) (q := f q)).mp ?_
    exact (hf.tendsto x).comp ((descending_tendsto_iff (q := q)).mpr hp)
  intro hf
  rw [continuous_def]
  intro U hu
  apply isOpen_iff.mpr
  intro x hx
  obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp hu _ hx
  refine ⟨V, d, hv, hm, hd, fun y hy ↦ hs ?_⟩
  exact hy.imp (fun he ↦ ⟨congrArg f he.1, he.2⟩) (fun hl ↦ ⟨hf hl.1, hl.2⟩)

/-- The ray space of a suborder embeds into the original ray space. -/
theorem isEmbedding_relabel (e : P ↪o Q) : IsEmbedding (relabel e) := by
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp ((continuous_relabel_iff.mpr e.strictMono).tendsto x))
    (fun U hu ↦ ?_)
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp ho x hx
  refine mem_comap.mpr ⟨region (e x.label) V d, (isOpen_region hv hd).mem_nhds
    (.inl ⟨rfl, hm⟩), fun y hy ↦ hw (hs ?_)⟩
  exact hy.imp (fun he ↦ ⟨e.injective he.1, he.2⟩) (fun hl ↦ ⟨e.lt_iff_lt.mp hl.1, hl.2⟩)

/-- A height-preserving relabelling is an embedding exactly when the
underlying function is an order embedding. -/
theorem isEmbedding_relabel_iff {f : P → Q} :
    IsEmbedding (relabel f) ↔ ∃ e : P ↪o Q, ⇑e = f := by
  refine ⟨fun h ↦ ?_, fun ⟨e, he⟩ ↦ he ▸ isEmbedding_relabel e⟩
  have hi : Function.Injective f := by
    intro p q he
    have he' : relabel f ⟨p, 1, zero_lt_one⟩ = relabel f ⟨q, 1, zero_lt_one⟩ :=
      Space.ext he rfl
    exact congrArg label (h.injective he')
  refine ⟨⟨⟨f, hi⟩, fun {p q} ↦ ?_⟩, rfl⟩
  change f p ≤ f q ↔ p ≤ q
  refine ⟨fun hp ↦ ?_, fun hp ↦ (continuous_relabel_iff.mp h.continuous).monotone hp⟩
  rcases hp.eq_or_lt with he | hl
  · exact (hi he).le
  let x : Space P := ⟨p, 1, zero_lt_one⟩
  refine ((descending_tendsto_iff (x := x) (q := q)).mp (h.tendsto_nhds_iff.mpr ?_)).le
  exact (descending_tendsto_iff (x := relabel f x) (q := f q)).mpr hl

/-- The canonical inclusion of the rays on a set of labels. -/
def inclusion (A : Set P) : C(Space A, Space P) :=
  ⟨relabel Subtype.val, (isEmbedding_relabel (OrderEmbedding.subtype (· ∈ A))).continuous⟩

/-- Restricting the label set gives the subspace topology. -/
theorem isEmbedding_inclusion (A : Set P) : IsEmbedding (inclusion A) :=
  isEmbedding_relabel (OrderEmbedding.subtype (· ∈ A))

/-- Restrict the labels of a map to any set containing its labels. -/
def restrictLabels {Z : Type*} [TopologicalSpace Z] (f : C(Z, Space P)) {A : Set P}
    (h : ∀ z, (f z).label ∈ A) : C(Z, Space A) where
  toFun z := ⟨⟨(f z).label, h z⟩, (f z).height, (f z).pos⟩
  continuous_toFun := (isEmbedding_inclusion A).isInducing.continuous_iff.mpr f.continuous

@[simp] theorem inclusion_restrictLabels {Z : Type*} [TopologicalSpace Z]
    (f : C(Z, Space P)) {A : Set P} (h : ∀ z, (f z).label ∈ A) :
    (inclusion A).comp (restrictLabels f h) = f := rfl

end TopologyByExample.RayResolution
