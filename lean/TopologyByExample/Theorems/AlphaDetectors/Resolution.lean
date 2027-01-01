/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Countable
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Resolving the point at infinity by compact labels

Given a countable-to-one continuous labelling of a locally compact
Hausdorff space, keep its graph and attach the whole label space
over infinity. If the labels form a first countable compact
Hausdorff space the result is a first countable compactum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Resolution

variable {Y K : Type*} (r : Y → K)

/-- The graph of the labelling, with all labels at infinity. -/
def graph : Set (OnePoint Y × K) := {p | ∀ y : Y, p.1 = ↑y → p.2 = r y}

/-- The space projecting onto the one-point compactification. -/
abbrev Source := ↥(graph r)

/-- Forget the label. -/
def project (p : Source r) : OnePoint Y := p.val.1

/-- The label coordinate. -/
def label (p : Source r) : K := p.val.2

/-- The new fibre over infinity. -/
def edge (t : K) : Source r := ⟨(∞, t), fun _ h ↦ (coe_ne_infty _ h.symm).elim⟩

theorem onto [Nonempty K] : Surjective (project r) := by
  intro y
  cases y using OnePoint.rec with
  | infty => exact ⟨edge r (Classical.arbitrary K), rfl⟩
  | coe y => exact ⟨⟨(↑y, r y), fun _ h ↦ congrArg r (coe_injective h)⟩, rfl⟩

theorem injective_away : InjOn (project r) (project r ⁻¹' {∞})ᶜ := by
  intro a ha b _ he
  obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.mp (show project r a ≠ ∞ from ha)
  exact Subtype.ext (Prod.ext he ((a.property y hy.symm).trans
    (b.property y (he.symm.trans hy.symm)).symm))

theorem countable (hc : ∀ t, (r ⁻¹' {t}).Countable) (t : K) :
    (label r ⁻¹' {t}).Countable := by
  have hi : InjOn (project r) (label r ⁻¹' {t}) :=
    fun _ ha _ hb h ↦ Subtype.ext (Prod.ext h (Eq.trans ha (Eq.symm hb)))
  apply countable_of_injective_of_countable_image hi
  apply (((hc t).image ((↑) : Y → OnePoint Y)).insert ∞).mono
  rintro _ ⟨a, ha, rfl⟩
  by_cases he : project r a = ∞
  · exact .inl he
  obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.mp he
  exact .inr ⟨y, (a.property y hy.symm).symm.trans ha, hy⟩

variable [TopologicalSpace Y] [TopologicalSpace K]

theorem embedding : IsEmbedding (edge r) :=
  IsEmbedding.of_comp ((continuous_const.prodMk continuous_id).subtype_mk _)
    (show Continuous (label r) from continuous_snd.comp continuous_subtypeVal) IsEmbedding.id

omit [TopologicalSpace Y] [TopologicalSpace K] in
theorem fibre : project r ⁻¹' {∞} = range (edge r) :=
  Set.ext fun a ↦ ⟨fun h ↦ ⟨label r a, Subtype.ext (Prod.ext (Eq.symm h) rfl)⟩,
    by rintro ⟨t, rfl⟩; rfl⟩

variable {r}

theorem closed [T2Space K] (hr : Continuous r) : IsClosed (graph r) := by
  let j := Prod.map ((↑) : Y → OnePoint Y) (id : K → K)
  have hj : IsOpenMap j := (isOpenEmbedding_coe.prodMap IsOpenEmbedding.id).isOpenMap
  have he : (graph r)ᶜ = j '' {a : Y × K | a.2 ≠ r a.1} := by
    ext p
    constructor
    · intro hp
      obtain ⟨y, hy⟩ := not_forall.mp hp
      exact ⟨(y, p.2), fun h ↦ hy fun _ ↦ h, Prod.ext (not_imp.mp hy).1.symm rfl⟩
    rintro ⟨⟨y, t⟩, ht, rfl⟩ hp
    exact ht (hp y rfl)
  rw [← isOpen_compl_iff, he]
  exact hj _ (isClosed_eq continuous_snd (hr.comp continuous_fst)).isOpen_compl

variable [T2Space Y] [WeaklyLocallyCompactSpace Y] [CompactSpace K] [T2Space K]

omit [T2Space Y] [WeaklyLocallyCompactSpace Y] in
theorem compact (hr : Continuous r) : CompactSpace (Source r) :=
  isCompact_iff_compactSpace.mp (closed hr).isCompact

theorem first [FirstCountableTopology K] (hr : Continuous r)
    (hc : ∀ t, (r ⁻¹' {t}).Countable) : FirstCountableTopology (Source r) := by
  have := compact hr
  exact first_countable_source (show Continuous (label r) from
    continuous_snd.comp continuous_subtypeVal) (countable r hc)

theorem firstFibres [FirstCountableTopology K] [Nonempty K] (hr : Continuous r)
    (hc : ∀ t, (r ⁻¹' {t}).Countable) : FirstFibres (project r) := by
  have := compact hr
  have := first hr hc
  exact ⟨(show Continuous (project r) from continuous_fst.comp continuous_subtypeVal).isProperMap,
    onto r, fun _ ↦ inferInstance⟩

end TopologyByExample.Alpha.Resolution
