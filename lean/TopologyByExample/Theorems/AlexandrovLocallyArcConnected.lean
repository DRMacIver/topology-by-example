/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Arc connected Alexandrov spaces are locally arc connected

In an Alexandrov space every point `x` has a smallest open neighbourhood `V`, and a map from
`[0, 1]` that takes values in `V` is continuous at any parameter where it takes the value `x`.
Let `y ≠ z` be points of `V` and let `γ` be an arc from `y` to `z`. If `γ` stays in `V` there is
nothing to do. Otherwise, starting from `y`, follow `γ` until just before the first parameter at
which it leaves `V` or reaches `x`, reparametrised over `[0, 1)`, and then jump to `x`; this is an
arc from `y` to `x` inside `V`. Doing the same from `z` along the reversed arc gives an arc from
`z` to `x`, and the two arcs meet only at `x` because they follow `γ` on parameters before and
after a parameter where `γ` is outside `V`. Their concatenation is an arc from `y` to `z` in `V`.

Main result: `TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The concatenation of two arcs meeting only at their common endpoint is an arc. -/
theorem injective_trans {a b c : X} {p : Path a b} {q : Path b c} (hp : Function.Injective p)
    (hq : Function.Injective q) (hpq : ∀ s t, p s = q t → p s = b) :
    Function.Injective (p.trans q) := by
  intro s t h
  rw [Path.trans_apply, Path.trans_apply] at h
  split_ifs at h with hs ht ht
  · have := congrArg Subtype.val (hp h)
    simp only at this
    exact Subtype.ext (by linarith)
  · have hb := hpq _ _ h
    have := congrArg Subtype.val (hq (h.symm.trans (hb.trans q.source.symm)))
    simp only [Icc.coe_zero] at this
    linarith
  · have hb := hpq _ _ h.symm
    have := congrArg Subtype.val (hq (h.trans (hb.trans q.source.symm)))
    simp only [Icc.coe_zero] at this
    linarith
  · have := congrArg Subtype.val (hq h)
    simp only at this
    exact Subtype.ext (by linarith)

section Minimal

variable {x : X} {V : Set X} (hV : IsOpen V) (hxV : x ∈ V)
  (hVmin : ∀ O, IsOpen O → x ∈ O → V ⊆ O)
include hV hxV hVmin

/-- From a point `w ≠ x` of `V`, an arc leaving `V` yields an arc from `w` to `x` inside `V` that
follows the given arc before it first leaves `V`. -/
theorem exists_arc_to {w q : X} (γ : Path w q) (hγ : Function.Injective γ) (hw : w ∈ V)
    (hwx : w ≠ x) (t₀ : I) (ht₀ : γ t₀ ∉ V) :
    ∃ δ : Path w x, Function.Injective δ ∧ (∀ s, δ s ∈ V) ∧
      ∀ s, δ s ≠ x → ∃ t : I, t < t₀ ∧ δ s = γ t := by
  let E : Set I := γ ⁻¹' Vᶜ ∪ γ ⁻¹' {x}
  have hEc : IsClosed E :=
    (hV.isClosed_compl.preimage γ.continuous).union
      (subsingleton_singleton.preimage hγ).isClosed
  obtain ⟨α, hαE, hαmin⟩ := hEc.isCompact.exists_isLeast ⟨t₀, Or.inl ht₀⟩
  have hαt₀ : α ≤ t₀ := hαmin (Or.inl ht₀)
  have h0E : (0 : I) ∉ E := by
    rintro (h | h)
    · exact h (by simpa using hw)
    · exact hwx (by simpa using h)
  have hαpos : (0 : ℝ) < α := by
    rcases (unitInterval.nonneg α).lt_or_eq with h | h
    · exact h
    · exact (h0E (by convert hαE; exact Subtype.ext h)).elim
  have hgood : ∀ t : I, t < α → γ t ∈ V ∧ γ t ≠ x := by
    intro t ht
    have htE : t ∉ E := fun h ↦ (lt_irrefl _ (ht.trans_le (hαmin h)))
    simp only [E, mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff, not_or,
      not_not] at htE
    exact htE
  have hmem : ∀ s : I, (α : ℝ) * s ∈ Icc (0 : ℝ) 1 := fun s ↦
    ⟨mul_nonneg (unitInterval.nonneg α) (unitInterval.nonneg s),
      by nlinarith [unitInterval.le_one α, unitInterval.nonneg s, unitInterval.le_one s,
        unitInterval.nonneg α]⟩
  have hlt : ∀ s : I, (s : ℝ) < 1 → (⟨(α : ℝ) * s, hmem s⟩ : I) < α := by
    intro s hs
    change (α : ℝ) * s < α
    nlinarith
  classical
  let f : I → X := fun s ↦ if (s : ℝ) < 1 then γ ⟨(α : ℝ) * s, hmem s⟩ else x
  have hfV : ∀ s, f s ∈ V := by
    intro s
    by_cases hs : (s : ℝ) < 1
    · simp only [f, hs, ite_true]
      exact (hgood _ (hlt s hs)).1
    · simp only [f, hs, ite_false]
      exact hxV
  have hfcont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) < 1
    · have hev : f =ᶠ[𝓝 s] fun s ↦ γ.extend ((α : ℝ) * s) := by
        filter_upwards [(isOpen_lt continuous_subtypeVal continuous_const).mem_nhds hs]
          with s' hs'
        simp only [f, hs', ite_true]
        exact (γ.extend_extends' ⟨_, hmem s'⟩).symm
      refine ContinuousAt.congr ?_ hev.symm
      exact (γ.continuous_extend.comp (continuous_const.mul continuous_subtypeVal)).continuousAt
    · have hfs : f s = x := by simp only [f, hs, ite_false]
      rw [ContinuousAt, hfs, tendsto_nhds]
      exact fun O hO hxO ↦ Eventually.of_forall fun s' ↦ hVmin O hO hxO (hfV s')
  let δ : Path w x :=
    { toFun := f
      continuous_toFun := hfcont
      source' := by
        have : ((0 : I) : ℝ) < 1 := by simp
        simp only [f, this, ite_true]
        convert γ.source using 2
        exact Subtype.ext (by simp)
      target' := by simp [f] }
  refine ⟨δ, ?_, hfV, ?_⟩
  · intro s t h
    change f s = f t at h
    by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (t : ℝ) < 1
    · simp only [f, hs, ht, ite_true] at h
      have := congrArg Subtype.val (hγ h)
      simp only at this
      exact Subtype.ext (mul_left_cancel₀ hαpos.ne' this)
    · simp only [f, hs, ht, ite_true, ite_false] at h
      exact ((hgood _ (hlt s hs)).2 h).elim
    · simp only [f, hs, ht, ite_true, ite_false] at h
      exact ((hgood _ (hlt t ht)).2 h.symm).elim
    · exact Subtype.ext ((le_antisymm (unitInterval.le_one s) (not_lt.1 hs)).trans
        (le_antisymm (unitInterval.le_one t) (not_lt.1 ht)).symm)
  · intro s hs
    change f s ≠ x at hs
    by_cases hs1 : (s : ℝ) < 1
    · refine ⟨_, (hlt s hs1).trans_le hαt₀, ?_⟩
      change f s = _
      simp only [f, hs1, ite_true]
    · simp only [f, hs1, ite_false] at hs
      exact (hs rfl).elim

/-- The minimal neighbourhood is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_minimal
    [InjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace V := by
  refine ⟨fun y z hyz ↦ ?_⟩
  have hyz' : (y : X) ≠ z := fun h ↦ hyz (Subtype.ext h)
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path (y : X) z hyz'
  suffices h : ∃ p : Path (y : X) z, Function.Injective p ∧ ∀ s, p s ∈ V by
    obtain ⟨p, hp, hpV⟩ := h
    refine ⟨⟨⟨fun s ↦ ⟨p s, hpV s⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
      Subtype.ext p.target⟩, fun s t h ↦ hp (congrArg Subtype.val h)⟩
  by_cases hin : ∀ t, γ t ∈ V
  · exact ⟨γ, hγ, hin⟩
  push Not at hin
  obtain ⟨t₀, ht₀⟩ := hin
  have hγs : Function.Injective γ.symm := hγ.comp unitInterval.symm_bijective.injective
  have ht₀' : γ.symm (σ t₀) ∉ V := by simpa using ht₀
  by_cases hyx : (y : X) = x
  · have hzx : (z : X) ≠ x := fun h ↦ hyz' (hyx.trans h.symm)
    obtain ⟨δ, hδ, hδV, -⟩ := exists_arc_to hV hxV hVmin γ.symm hγs z.property hzx (σ t₀) ht₀'
    exact ⟨δ.symm.cast hyx rfl, hδ.comp unitInterval.symm_bijective.injective,
      fun s ↦ hδV _⟩
  by_cases hzx : (z : X) = x
  · obtain ⟨δ, hδ, hδV, -⟩ := exists_arc_to hV hxV hVmin γ hγ y.property hyx t₀ ht₀
    exact ⟨δ.cast rfl hzx, hδ, hδV⟩
  obtain ⟨δ₁, hδ₁, hδ₁V, hδ₁γ⟩ := exists_arc_to hV hxV hVmin γ hγ y.property hyx t₀ ht₀
  obtain ⟨δ₂, hδ₂, hδ₂V, hδ₂γ⟩ :=
    exists_arc_to hV hxV hVmin γ.symm hγs z.property hzx (σ t₀) ht₀'
  refine ⟨δ₁.trans δ₂.symm, injective_trans hδ₁ (hδ₂.comp
    unitInterval.symm_bijective.injective) ?_, fun s ↦ ?_⟩
  · intro s t h
    by_contra hne
    obtain ⟨t₁, ht₁, h₁⟩ := hδ₁γ s hne
    have hne₂ : δ₂ (σ t) ≠ x := fun h' ↦ hne (h.trans (by simpa using h'))
    obtain ⟨t₂, ht₂, h₂⟩ := hδ₂γ (σ t) hne₂
    have heq : γ t₁ = γ (σ t₂) := by
      rw [← h₁, h]
      simpa using h₂
    have := hγ heq
    subst this
    have h3 : (σ t₂ : ℝ) < t₀ := ht₁
    have h4 : (t₂ : ℝ) < σ t₀ := ht₂
    simp only [coe_symm_eq] at h3 h4
    linarith
  · rw [Path.trans_apply]
    split_ifs
    · exact hδ₁V _
    · exact hδ₂V _

end Minimal

/-- An injectively path connected Alexandrov space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete [AlexandrovDiscrete X]
    [InjectivelyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hU hxU := by
    have hmin : ∀ O, IsOpen O → x ∈ O → nhdsKer {x} ⊆ O := fun O hO hxO ↦
      nhdsKer_singleton_subset_iff_mem_nhds.2 (hO.mem_nhds hxO)
    exact ⟨nhdsKer {x}, isOpen_nhdsKer, subset_nhdsKer (mem_singleton x), hmin U hU hxU,
      injectivelyPathConnectedSpace_of_minimal isOpen_nhdsKer (subset_nhdsKer
          (mem_singleton x)) hmin⟩

end TopologyByExample
