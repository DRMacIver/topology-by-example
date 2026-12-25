/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import Mathlib.Tactic

/-!
# Unions of absolute extensors

Let a space be the union of two closed sets which are absolute extensors for the compact metrizable
spaces of dimension at most `j`. If their intersection is a neighbourhood extensor and an absolute
extensor for the spaces of dimension at most `j - 1`, then the union is an absolute extensor for the
spaces of dimension at most `j`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionExtensor

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise

variable {X Z : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  [TopologicalSpace Z] {P : Set Z}

omit [CompactSpace X] [MetrizableSpace X] in
/-- A partial map with values in a set as a map to the subtype. -/
theorem exists_codRestrict (hP : P.Nonempty) {F : Set X} {φ : X → Z} (hφ : ContinuousOn φ F)
    (hφP : MapsTo φ F P) : ∃ f : X → P, ContinuousOn f F ∧ ∀ x ∈ F, (f x : Z) = φ x := by
  classical
  let f : X → P := fun x ↦ if h : φ x ∈ P then ⟨φ x, h⟩ else ⟨_, hP.some_mem⟩
  have hf : ∀ x ∈ F, (f x : Z) = φ x := fun x hx ↦
    congrArg Subtype.val (dite_eq_left (hφP hx) : f x = ⟨φ x, hφP hx⟩)
  exact ⟨f, IsInducing.subtypeVal.continuousOn_iff.2 (hφ.congr hf), hf⟩

/-- Extension over a closed set of small dimension. -/
public theorem exists_extension_on {j : ℕ} (h : Ext j P) (hP : P.Nonempty) {D F : Set X}
    (hD : IsClosed D) (hj : Cut j D) (hF : IsClosed F) {φ : X → Z} (hφ : ContinuousOn φ F)
    (hφP : MapsTo φ F P) :
    ∃ ψ : X → Z, ContinuousOn ψ D ∧ MapsTo ψ D P ∧ EqOn ψ φ (F ∩ D) := by
  obtain ⟨f, hf, hfφ⟩ := exists_codRestrict hP hφ hφP
  obtain ⟨g, hg, hgf⟩ := Attach.exists_extension_on (h.closed hD hj) hF hf
  exact ⟨fun x ↦ g x, continuous_subtypeVal.comp_continuousOn hg, fun x _ ↦ (g x).property,
    fun x hx ↦ (congrArg Subtype.val (hgf hx)).trans (hfφ x hx.1)⟩

omit [CompactSpace X] in
/-- Extension to a neighbourhood. -/
theorem exists_extension_nhds (h : NbhdExt P) (hP : P.Nonempty) {F : Set X} (hF : IsClosed F)
    {φ : X → Z} (hφ : ContinuousOn φ F) (hφP : MapsTo φ F P) :
    ∃ (U : Set X) (ψ : X → Z), IsOpen U ∧ F ⊆ U ∧ ContinuousOn ψ U ∧ MapsTo ψ U P ∧
      EqOn ψ φ F := by
  obtain ⟨f, hf, hfφ⟩ := exists_codRestrict hP hφ hφP
  obtain ⟨U, g, hU, hFU, hg, hgf⟩ := h X F f hF hf
  exact ⟨U, fun x ↦ g x, hU, hFU, continuous_subtypeVal.comp_continuousOn hg,
    fun x _ ↦ (g x).property, fun x hx ↦ (congrArg Subtype.val (hgf hx)).trans (hfφ x hx)⟩

/-- The extension over one of the two halves. -/
theorem exists_half {j : ℕ} {P₁ P₀ : Set Z} (h : Ext j P₁) (hP : P₁.Nonempty) (h01 : P₀ ⊆ P₁)
    {X₁ F₁ D : Set X} (hX₁ : IsClosed X₁) (hj : Cut j X₁) (hF₁ : IsClosed F₁) (hD : IsClosed D)
    (hDX : D ⊆ X₁) {φ g : X → Z} (hφ : ContinuousOn φ F₁) (hφP : MapsTo φ F₁ P₁)
    (hg : ContinuousOn g D) (hgP : MapsTo g D P₀) (hgφ : EqOn φ g (F₁ ∩ D)) :
    ∃ ψ : X → Z, ContinuousOn ψ X₁ ∧ MapsTo ψ X₁ P₁ ∧ EqOn ψ φ (F₁ ∩ X₁) ∧ EqOn ψ g D := by
  classical
  let φ₁ : X → Z := fun x ↦ if x ∈ F₁ then φ x else g x
  have h1 : EqOn φ₁ φ F₁ := fun x hx ↦ ite_eq_left hx
  have h2 : EqOn φ₁ g D := fun x hx ↦ by
    by_cases hxF : x ∈ F₁
    · exact (h1 hxF).trans (hgφ ⟨hxF, hx⟩)
    · exact ite_eq_right hxF
  obtain ⟨ψ, hψ, hψP, hψφ⟩ := exists_extension_on h hP hX₁ hj (hF₁.union hD) (φ := φ₁)
    ((hφ.congr h1).union_of_isClosed (hg.congr h2) hF₁ hD) (by
      rintro x (hx | hx)
      · rw [h1 hx]
        exact hφP hx
      · rw [h2 hx]
        exact h01 (hgP hx))
  exact ⟨ψ, hψ, hψP, fun x hx ↦ (hψφ ⟨Or.inl hx.1, hx.2⟩).trans (h1 hx.1),
    fun x hx ↦ (hψφ ⟨Or.inr hx, hDX hx⟩).trans (h2 hx)⟩

/-- The union of two closed absolute extensors with a good intersection. -/
public theorem ext_union {j : ℕ} {P₁ P₂ : Set Z} (hP₁ : IsClosed P₁) (hP₂ : IsClosed P₂)
    (hne : (P₁ ∩ P₂).Nonempty) (h₁ : Ext (j + 1) P₁) (h₂ : Ext (j + 1) P₂)
    (h₀ : Ext j ↥(P₁ ∩ P₂)) (hN : NbhdExt ↥(P₁ ∩ P₂)) : Ext (j + 1) ↥(P₁ ∪ P₂) := by
  classical
  intro X _ _ _ hX F hF f hf
  let _ := metrizableSpaceMetric X
  obtain ⟨z₀, hz₀⟩ := hne
  let φ : X → Z := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else z₀
  have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
  have hφF : ContinuousOn φ F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert continuous_subtypeVal.comp hf using 1
    exact funext hφ
  have hφP : ∀ x ∈ F, φ x ∈ P₁ ∪ P₂ := fun x hx ↦ hφ ⟨x, hx⟩ ▸ (f ⟨x, hx⟩).property
  let F₁ : Set X := F ∩ φ ⁻¹' P₁
  let F₂ : Set X := F ∩ φ ⁻¹' P₂
  have hF₁ : IsClosed F₁ := hφF.preimage_isClosed_of_isClosed hF hP₁
  have hF₂ : IsClosed F₂ := hφF.preimage_isClosed_of_isClosed hF hP₂
  -- a neighbourhood of the set mapped to the intersection
  obtain ⟨U, g, hU, hFU, hg, hgP, hgφ⟩ := exists_extension_nhds hN ⟨z₀, hz₀⟩ (hF₁.inter hF₂)
    (hφF.mono fun x hx ↦ hx.1.1) fun x hx ↦ ⟨hx.1.2, hx.2.2⟩
  obtain ⟨V, hV, hFV, hVU⟩ := normal_exists_closure_subset (hF₁.inter hF₂) hU hFU
  have hE : IsClosed Vᶜ := hV.isClosed_compl
  obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hcut⟩ := hX (F₁ ∩ Vᶜ) (F₂ ∩ Vᶜ) (hF₁.inter hE)
    (hF₂.inter hE) (disjoint_left.2 fun x h h' ↦ h.2 (hFV ⟨h.1, h'.1⟩))
  rw [univ_inter] at hcut
  let N₁ : Set X := closure V ∩ {x | Metric.infEDist x F₁ ≤ Metric.infEDist x F₂}
  let N₂ : Set X := closure V ∩ {x | Metric.infEDist x F₂ ≤ Metric.infEDist x F₁}
  let X₁ : Set X := P ∩ Vᶜ ∪ N₁
  let X₂ : Set X := Q ∩ Vᶜ ∪ N₂
  have hX₁ : IsClosed X₁ := (hP.inter hE).union (isClosed_closure.inter
    (isClosed_le Metric.continuous_infEDist Metric.continuous_infEDist))
  have hX₂ : IsClosed X₂ := (hQ.inter hE).union (isClosed_closure.inter
    (isClosed_le Metric.continuous_infEDist Metric.continuous_infEDist))
  have hF : ∀ x ∈ F, x ∈ F₁ ∨ x ∈ F₂ := fun x hx ↦
    (hφP x hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have hXF₁ : ∀ x ∈ F, x ∈ X₁ → x ∈ F₁ := fun x hx hx1 ↦ (hF x hx).elim id fun h2 ↦ by
    rcases hx1 with h | h
    · exact (disjoint_left.1 hPB h.1 ⟨h2, h.2⟩).elim
    · have h3 : Metric.infEDist x F₁ ≤ Metric.infEDist x F₂ := h.2
      rw [Metric.infEDist_zero_of_mem h2] at h3
      exact (Metric.mem_iff_infEDist_zero_of_closed hF₁).2 (le_antisymm h3 zero_le)
  have hXF₂ : ∀ x ∈ F, x ∈ X₂ → x ∈ F₂ := fun x hx hx1 ↦ (hF x hx).symm.elim id fun h2 ↦ by
    rcases hx1 with h | h
    · exact (disjoint_left.1 hQA h.1 ⟨h2, h.2⟩).elim
    · have h3 : Metric.infEDist x F₂ ≤ Metric.infEDist x F₁ := h.2
      rw [Metric.infEDist_zero_of_mem h2] at h3
      exact (Metric.mem_iff_infEDist_zero_of_closed hF₂).2 (le_antisymm h3 zero_le)
  have hcov : ∀ x, x ∈ X₁ ∨ x ∈ X₂ := fun x ↦ by
    by_cases hx : x ∈ V
    · rcases le_total (Metric.infEDist x F₁) (Metric.infEDist x F₂) with h | h
      exacts [Or.inl (Or.inr ⟨subset_closure hx, h⟩), Or.inr (Or.inr ⟨subset_closure hx, h⟩)]
    · exact (hPQ (mem_univ x)).imp (fun h ↦ Or.inl ⟨h, hx⟩) fun h ↦ Or.inl ⟨h, hx⟩
  -- the map on the common part
  have hgN : ContinuousOn g (closure V) := hg.mono hVU
  obtain ⟨ψ₀, hψ₀, hψ₀P, hψ₀g⟩ := exists_extension_on h₀ ⟨z₀, hz₀⟩ (hP.inter hQ) hcut
    isClosed_closure hgN (hgP.mono_left hVU)
  let g₀ : X → Z := fun x ↦ if x ∈ closure V then g x else ψ₀ x
  have hg1 : EqOn g₀ g (closure V) := fun x hx ↦ ite_eq_left hx
  have hg2 : EqOn g₀ ψ₀ (P ∩ Q) := fun x hx ↦ by
    by_cases hxV : x ∈ closure V
    · exact (hg1 hxV).trans (hψ₀g ⟨hxV, hx⟩).symm
    · exact ite_eq_right hxV
  have hD : X₁ ∩ X₂ ⊆ closure V ∪ P ∩ Q := by
    rintro x ⟨h1 | h1, h2 | h2⟩
    exacts [Or.inr ⟨h1.1, h2.1⟩, Or.inl h2.1, Or.inl h1.1, Or.inl h1.1]
  have hg₀ : ContinuousOn g₀ (X₁ ∩ X₂) := ((hgN.congr hg1).union_of_isClosed (hψ₀.congr hg2)
    isClosed_closure (hP.inter hQ)).mono hD
  have hg₀P : MapsTo g₀ (X₁ ∩ X₂) (P₁ ∩ P₂) := fun x hx ↦ by
    rcases hD hx with h | h
    · rw [hg1 h]
      exact hgP (hVU h)
    · rw [hg2 h]
      exact hψ₀P h
  have hg₀φ : ∀ x ∈ F, x ∈ X₁ ∩ X₂ → φ x = g₀ x := fun x hx hxX ↦ by
    have h1 : x ∈ F₁ ∩ F₂ := ⟨hXF₁ x hx hxX.1, hXF₂ x hx hxX.2⟩
    rw [hg1 (subset_closure (hFV h1)), hgφ h1]
  obtain ⟨ψ₁, hψ₁, hψ₁P, hψ₁φ, hψ₁g⟩ := exists_half h₁ ⟨z₀, hz₀.1⟩ inter_subset_left hX₁
    (hX.mono (subset_univ _)) hF₁ (hX₁.inter hX₂) inter_subset_left
    (hφF.mono inter_subset_left) (fun x hx ↦ hx.2) hg₀ hg₀P fun x hx ↦ hg₀φ x hx.1.1 hx.2
  obtain ⟨ψ₂, hψ₂, hψ₂P, hψ₂φ, hψ₂g⟩ := exists_half h₂ ⟨z₀, hz₀.2⟩ inter_subset_right hX₂
    (hX.mono (subset_univ _)) hF₂ (hX₁.inter hX₂) inter_subset_right
    (hφF.mono inter_subset_left) (fun x hx ↦ hx.2) hg₀ hg₀P fun x hx ↦ hg₀φ x hx.1.1 hx.2
  let ψ : X → Z := fun x ↦ if x ∈ X₁ then ψ₁ x else ψ₂ x
  have h1 : EqOn ψ ψ₁ X₁ := fun x hx ↦ ite_eq_left hx
  have h2 : EqOn ψ ψ₂ X₂ := fun x hx ↦ by
    by_cases hx1 : x ∈ X₁
    · exact (h1 hx1).trans ((hψ₁g ⟨hx1, hx⟩).trans (hψ₂g ⟨hx1, hx⟩).symm)
    · exact ite_eq_right hx1
  have hψ : Continuous ψ := by
    rw [← continuousOn_univ, ← (eq_univ_of_forall hcov : X₁ ∪ X₂ = univ)]
    exact (hψ₁.congr h1).union_of_isClosed (hψ₂.congr h2) hX₁ hX₂
  have hψP : ∀ x, ψ x ∈ P₁ ∪ P₂ := fun x ↦ by
    rcases hcov x with h | h
    · rw [h1 h]
      exact Or.inl (hψ₁P h)
    · rw [h2 h]
      exact Or.inr (hψ₂P h)
  refine ⟨fun x ↦ ⟨ψ x, hψP x⟩, hψ.subtype_mk _, fun x ↦ Subtype.ext ?_⟩
  change ψ x = f x
  rw [← hφ]
  rcases hcov x with h | h
  · rw [h1 h]
    exact hψ₁φ ⟨hXF₁ x x.property h, h⟩
  · rw [h2 h]
    exact hψ₂φ ⟨hXF₂ x x.property h, h⟩

end TopologyByExample.OpenProblems.Resolved.UnionExtensor
