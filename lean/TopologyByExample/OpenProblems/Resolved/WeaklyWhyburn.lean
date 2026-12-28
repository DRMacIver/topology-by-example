/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.AnalyticEmbedding
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metric
import Mathlib.Topology.Instances.Rat

/-!
# `C_p(ℝ^ω)` is not weakly Whyburn

Take two copies of the rational numbers. A set is open if its trace `U` on the first copy is open
in the rational numbers and its trace on the second copy contains a dense open subset of `U`. This
is a countable zero-dimensional Hausdorff space. The second copy consists of isolated points and is
dense, but no subset of it has exactly one accumulation point: a subset which has an accumulation
point is somewhere dense in the rational numbers, and so it accumulates at all points of a nonempty
open set. So the space is not weakly Whyburn.

Its continuous real functions form a Borel subset of the power of the real line. Therefore it is
homeomorphic to a closed subspace of `C_p(ℝ^ω)`, and the latter space is not weakly Whyburn.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WeaklyWhyburn

/-- The points of the countable space: two copies of the rational numbers. -/
structure Pt where
  /-- The rational number. -/
  pos : ℚ
  /-- The copy. -/
  iso : Bool

/-- The trace on the first copy. -/
def low (U : Set Pt) : Set ℚ := {q | ⟨q, false⟩ ∈ U}

/-- The trace on the second copy, which consists of isolated points. -/
def upp (U : Set Pt) : Set ℚ := {q | ⟨q, true⟩ ∈ U}

private theorem dense_inter {A B : Set ℚ} (hA : IsOpen A) :
    closure A ∩ interior (closure B) ⊆ closure (A ∩ B) := by
  rintro q ⟨h1, h2⟩
  refine mem_closure_iff.mpr fun W hW hq ↦ ?_
  obtain ⟨r, ⟨hrW, hrB⟩, hrA⟩ := mem_closure_iff.mp h1 _ (hW.inter isOpen_interior) ⟨hq, h2⟩
  obtain ⟨p, ⟨hpW, hpA⟩, hpB⟩ := mem_closure_iff.mp (interior_subset hrB) _ (hW.inter hA) ⟨hrW, hrA⟩
  exact ⟨p, hpW, hpA, hpB⟩

instance : TopologicalSpace Pt where
  IsOpen U := IsOpen (low U) ∧ low U ⊆ closure (interior (upp U))
  isOpen_univ := by
    have h1 : low univ = univ := rfl
    have h2 : upp univ = univ := rfl
    simp [h1, h2]
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun q hq ↦ ?_⟩
    change q ∈ closure (interior (upp U ∩ upp V))
    rw [interior_inter]
    exact dense_inter isOpen_interior ⟨hU.2 hq.1, interior_maximal hV.2 hV.1 hq.2⟩
  isOpen_sUnion S hS := by
    have h1 : low (⋃₀ S) = ⋃ U ∈ S, low U := by
      ext q
      simp [low]
    refine ⟨h1 ▸ isOpen_biUnion fun U hU ↦ (hS U hU).1, fun q hq ↦ ?_⟩
    obtain ⟨U, hU, hq⟩ := hq
    have hsub : upp U ⊆ upp (⋃₀ S) := fun r hr ↦ mem_sUnion.mpr ⟨U, hU, hr⟩
    exact closure_mono (interior_mono hsub) ((hS U hU).2 hq)

private theorem isOpen_def {U : Set Pt} :
    IsOpen U ↔ IsOpen (low U) ∧ low U ⊆ closure (interior (upp U)) := Iff.rfl

private theorem countable_Pt : Countable Pt :=
  Function.Injective.countable (f := fun p : Pt ↦ (p.pos, p.iso)) fun p q h ↦ by
    cases p
    cases q
    simpa using h

private theorem isClopen_iso (q : ℚ) : IsClopen ({⟨q, true⟩} : Set Pt) := by
  have h1 : low {⟨q, true⟩} = ∅ := by ext; simp [low]
  have h2 : low ({⟨q, true⟩} : Set Pt)ᶜ = univ := by ext; simp [low]
  have h3 : upp ({⟨q, true⟩} : Set Pt)ᶜ = {q}ᶜ := by ext; simp [upp]
  refine ⟨⟨?_⟩, ?_⟩
  · rw [isOpen_def, h2, h3, isOpen_compl_singleton.interior_eq, closure_compl_singleton]
    exact ⟨isOpen_univ, Subset.rfl⟩
  · rw [isOpen_def, h1]
    exact ⟨isOpen_empty, empty_subset _⟩

/-- A clopen set defined by a clopen set and an open set which is dense in it. -/
def box (V G : Set ℚ) : Set Pt := {p | p.pos ∈ V ∧ (p.iso = true → p.pos ∈ G)}

private theorem isClopen_box {V G : Set ℚ} (hV : IsClopen V) (hG : IsOpen G) (h : V ⊆ closure G) :
    IsClopen (box V G) := by
  have h1 : low (box V G) = V := by ext; simp [low, box]
  have h2 : upp (box V G) = V ∩ G := by ext; simp [upp, box]
  have h3 : low (box V G)ᶜ = Vᶜ := by ext; simp [low, box]
  have h4 : Vᶜ ⊆ upp (box V G)ᶜ := by
    intro q hq hq'
    exact hq hq'.1
  refine ⟨⟨?_⟩, ?_⟩
  · rw [isOpen_def, h3]
    exact ⟨hV.compl.2, (hV.compl.2.subset_interior_iff.mpr h4).trans subset_closure⟩
  · rw [isOpen_def, h1, h2, (hV.2.inter hG).interior_eq, inter_comm]
    refine ⟨hV.2, fun q hq ↦ dense_inter hG ⟨h hq, ?_⟩⟩
    exact interior_mono subset_closure (hV.2.interior_eq.symm ▸ hq)

private theorem t35 : T35Space Pt := by
  have hb : IsTopologicalBasis {s : Set Pt | IsClopen s} := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.2) fun p U hp hU ↦ ?_
    obtain ⟨q, b⟩ := p
    cases b
    · obtain ⟨V, hV, hqV, hVU⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace ℚ)).exists_subset_of_mem_open
          (show q ∈ low U from hp) (isOpen_def.mp hU).1
      refine ⟨box V (interior (upp U)), isClopen_box hV isOpen_interior
        (hVU.trans (isOpen_def.mp hU).2), ⟨hqV, fun h ↦ by simp at h⟩, ?_⟩
      rintro ⟨r, b⟩ ⟨h1, h2⟩
      cases b
      · exact hVU h1
      · exact interior_subset (s := upp U) (h2 rfl)
    · exact ⟨_, isClopen_iso q, rfl, singleton_subset_iff.mpr hp⟩
  have : ZeroDimensionalSpace Pt := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr hb
  have : T1Space Pt := by
    refine ⟨fun ⟨q, b⟩ ↦ ?_⟩
    cases b
    · have h2 : low ({⟨q, false⟩} : Set Pt)ᶜ = {q}ᶜ := by ext; simp [low]
      have h3 : upp ({⟨q, false⟩} : Set Pt)ᶜ = univ := by ext; simp [upp]
      refine ⟨?_⟩
      rw [isOpen_def, h2, h3]
      exact ⟨isOpen_compl_singleton, by simp⟩
    · exact (isClopen_iso q).1
  exact { }

/-! ### The space is not weakly Whyburn -/

/-- The set of isolated points. -/
def A : Set Pt := {p | p.iso = true}

private theorem mem_closure_of {B : Set Pt} {q : ℚ} (h : q ∈ interior (closure (upp B))) :
    (⟨q, false⟩ : Pt) ∈ closure B := by
  refine mem_closure_iff.mpr fun U hU hq ↦ ?_
  obtain ⟨r, h1, h2⟩ := mem_closure_iff.mp ((isOpen_def.mp hU).2 hq) _ isOpen_interior h
  obtain ⟨s, h3, h4⟩ := mem_closure_iff.mp (interior_subset h1) _ isOpen_interior h2
  exact ⟨⟨s, true⟩, interior_subset (s := upp U) h3, h4⟩

private theorem nonempty_of_mem_closure {B : Set Pt} (hB : B ⊆ A) {q : ℚ}
    (h : (⟨q, false⟩ : Pt) ∈ closure B) : (interior (closure (upp B))).Nonempty := by
  by_contra! hn
  have h1 : IsClopen (box univ (closure (upp B))ᶜ) := by
    refine isClopen_box isClopen_univ isClosed_closure.isOpen_compl ?_
    rw [closure_compl, hn, compl_empty]
  obtain ⟨⟨r, b⟩, h2, h3⟩ := mem_closure_iff.mp h _ h1.2 ⟨trivial, fun h ↦ by simp at h⟩
  have hb : b = true := hB h3
  subst hb
  exact h2.2 rfl (subset_closure h3)

private theorem not_weaklyWhyburn : ¬ TkachukCpOpenProblems.IsWeaklyWhyburnSpace Pt := by
  intro h
  have hA : ¬ IsClosed A := by
    intro hc
    have h1 : (⟨0, false⟩ : Pt) ∈ closure A := by
      refine mem_closure_of ?_
      have : upp A = univ := by ext; simp [upp, A]
      simp [this]
    rw [hc.closure_eq] at h1
    simp [A] at h1
  obtain ⟨B, ⟨q, b⟩, hB, hz, he⟩ := h A hA
  have hb : b = false := by
    have := hz.2
    simpa [A] using this
  subst hb
  have hq : (⟨q, false⟩ : Pt) ∈ closure B := (he.symm.subset rfl).1
  obtain ⟨r, hr, hrq⟩ := (dense_compl_singleton q).inter_open_nonempty _ isOpen_interior
    (nonempty_of_mem_closure hB hq)
  have h1 : (⟨r, false⟩ : Pt) ∈ closure B \ B := by
    refine ⟨mem_closure_of hr, fun h ↦ ?_⟩
    have := hB h
    simp [A] at this
  rw [he] at h1
  exact hrq (congrArg Pt.pos h1)

/-- The weak Whyburn property passes to closed subspaces. -/
private theorem transfer {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {j : Y → Z}
    (hj : IsClosedEmbedding j) (h : TkachukCpOpenProblems.IsWeaklyWhyburnSpace Z) :
    TkachukCpOpenProblems.IsWeaklyWhyburnSpace Y := by
  intro A hA
  obtain ⟨B', z', hB, hz, he⟩ := h (j '' A) fun hc ↦ hA (by
    rw [← preimage_image_eq A hj.injective]
    exact hc.preimage hj.continuous)
  obtain ⟨z, rfl⟩ : z' ∈ range j :=
    closure_minimal (image_subset_range j A) hj.isClosed_range hz.1
  have hB' : j '' (j ⁻¹' B') = B' :=
    image_preimage_eq_of_subset (hB.trans (image_subset_range j A))
  refine ⟨j ⁻¹' B', z, fun y hy ↦ ?_, ⟨?_, fun hzA ↦ hz.2 ⟨z, hzA, rfl⟩⟩, ?_⟩
  · obtain ⟨a, ha, hay⟩ := hB hy
    exact hj.injective hay ▸ ha
  · rw [hj.isInducing.closure_eq_preimage_closure_image]
    exact hz.1
  · rw [hj.isInducing.closure_eq_preimage_closure_image, hB', ← preimage_sdiff, he]
    ext y
    exact hj.injective.eq_iff

/-! ### The continuous functions form a Borel set -/

private theorem isOpen_iff_low {U : Set ℚ} :
    IsOpen U ↔ ∀ q, q ∈ U → ∃ V : countableBasis ℚ, q ∈ V.val ∧ ∀ r, r ∈ V.val → r ∈ U := by
  rw [(isBasis_countableBasis ℚ).isOpen_iff]
  refine forall₂_congr fun q _ ↦ ?_
  simp [subset_def, and_left_comm]

private theorem subset_iff_upp {U W : Set ℚ} : U ⊆ closure (interior W) ↔
    ∀ q, q ∈ U → ∀ V : countableBasis ℚ, q ∈ V.val →
      ∃ V' : countableBasis ℚ, (V.val ∩ V'.val).Nonempty ∧ ∀ r, r ∈ V'.val → r ∈ W := by
  refine forall₂_congr fun q _ ↦ ?_
  constructor
  · intro h V hq
    obtain ⟨r, hr, hr'⟩ := mem_closure_iff.mp h _ (isOpen_of_mem_countableBasis V.property) hq
    obtain ⟨V', hV', hrV', hs⟩ :=
      (isBasis_countableBasis ℚ).exists_subset_of_mem_open hr' isOpen_interior
    exact ⟨⟨V', hV'⟩, ⟨r, hr, hrV'⟩, fun s hs' ↦ interior_subset (hs hs')⟩
  · intro h
    refine (isBasis_countableBasis ℚ).mem_closure_iff.mpr fun V hV hq ↦ ?_
    obtain ⟨V', ⟨r, hr, hr'⟩, hs⟩ := h ⟨V, hV⟩ hq
    exact ⟨r, hr, interior_maximal hs (isOpen_of_mem_countableBasis V'.property) hr'⟩

private theorem continuous_iff_countable (f : Pt → ℝ) : Continuous f ↔
    ∀ O : countableBasis ℝ,
      (∀ q, f ⟨q, false⟩ ∈ O.val → ∃ V : countableBasis ℚ, q ∈ V.val ∧
        ∀ r, r ∈ V.val → f ⟨r, false⟩ ∈ O.val) ∧
      (∀ q, f ⟨q, false⟩ ∈ O.val → ∀ V : countableBasis ℚ, q ∈ V.val →
        ∃ V' : countableBasis ℚ, (V.val ∩ V'.val).Nonempty ∧
          ∀ r, r ∈ V'.val → f ⟨r, true⟩ ∈ O.val) := by
  rw [(isBasis_countableBasis ℝ).continuous_iff, SetCoe.forall]
  refine forall₂_congr fun O _ ↦ ?_
  rw [isOpen_def, isOpen_iff_low, subset_iff_upp]
  rfl

private theorem analytic : MeasureTheory.AnalyticSet {f : Pt → ℝ | Continuous f} := by
  have := countable_Pt
  have := (countable_countableBasis ℚ).to_subtype
  have := (countable_countableBasis ℝ).to_subtype
  refine MeasurableSet.analyticSet ?_
  have hm (p : Pt) (O : countableBasis ℝ) : Measurable fun f : Pt → ℝ ↦ f p ∈ O.val :=
    measurableSet_setOfPred.mp (measurable_pi_apply p
      (isOpen_of_mem_countableBasis O.property).measurableSet)
  simp only [continuous_iff_countable]
  refine measurableSet_setOfPred.mpr (Measurable.forall fun O ↦ Measurable.and ?_ ?_)
  · refine Measurable.forall fun q ↦ (hm _ O).imp (Measurable.exists fun V ↦
      measurable_const.and (Measurable.forall fun r ↦ measurable_const.imp (hm _ O)))
  · refine Measurable.forall fun q ↦ (hm _ O).imp (Measurable.forall fun V ↦
      measurable_const.imp (Measurable.exists fun V' ↦
        measurable_const.and (Measurable.forall fun r ↦ measurable_const.imp (hm _ O))))

/-- TBE-OP-1893: the space `C_p(ℝ^ω)` is not weakly Whyburn. -/
public theorem op1893 : ¬ TkachukCpOpenProblems.CpRealOmegaWeaklyWhyburn := by
  intro h
  have := countable_Pt
  have := t35
  obtain ⟨j, hj⟩ := AnalyticEmbedding.exists_isClosedEmbedding analytic
  exact not_weaklyWhyburn (transfer hj h)

end TopologyByExample.OpenProblems.Resolved.WeaklyWhyburn
