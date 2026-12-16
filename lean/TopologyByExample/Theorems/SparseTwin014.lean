/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Constructions.SumProd
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# `TopologyByExample.Theorems.SparseTwin014`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AlexandrovLocallyArcConnected
section _Consolidated_001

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

/-- The minimal neighbourhood is arc connected. -/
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

/-- An arc connected Alexandrov space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete [AlexandrovDiscrete X]
    [InjectivelyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hU hxU := by
    have hmin : ∀ O, IsOpen O → x ∈ O → nhdsKer {x} ⊆ O := fun O hO hxO ↦
      nhdsKer_singleton_subset_iff_mem_nhds.2 (hO.mem_nhds hxO)
    exact ⟨nhdsKer {x}, isOpen_nhdsKer, subset_nhdsKer (mem_singleton x), hmin U hU hxU,
      injectivelyPathConnectedSpace_of_minimal isOpen_nhdsKer (subset_nhdsKer
          (mem_singleton x)) hmin⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcConnectedExamples
section _Consolidated_002

/-!
# Arc connectedness of convex sets and countability obstructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
  [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E]

/-- Straight segments give injective paths between distinct points of a convex set. -/
theorem injectivelyPathConnectedSpace_of_convex {s : Set E}
    (hs : Convex ℝ s) : InjectivelyPathConnectedSpace s := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : (x : E) ≠ (y : E) := fun h ↦ hxy (Subtype.ext h)
  let p := Path.segment (x : E) (y : E)
  have hp : ∀ t, p t ∈ s := fun t ↦
    hs.segment_subset x.property y.property (by rw [← Path.range_segment]; exact mem_range_self t)
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk hp
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, fun a b h ↦ Path.segment_injective_of_ne hne (congrArg Subtype.val h)⟩

/-- Real topological vector spaces are arc connected. -/
theorem injectivelyPathConnectedSpace_of_real_vector_space : InjectivelyPathConnectedSpace E :=
  ⟨fun x y hxy ↦ ⟨Path.segment x y, Path.segment_injective_of_ne hxy⟩⟩

/-- Real normed spaces have open convex balls as an arc-connected neighborhood basis. -/
theorem locallyInjectivelyPathConnectedSpace_of_normedSpace {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] : LocallyInjectivelyPathConnectedSpace F := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 hU x hx
  exact ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hsub,
    injectivelyPathConnectedSpace_of_convex (convex_ball x r)⟩

/-- An arc-connected countable space has at most one point. -/
theorem subsingleton_of_countable_of_injectivelyPathConnectedSpace {X : Type*} [TopologicalSpace X]
    [Countable X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hcount : Countable unitInterval := hp.countable
  have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at hle
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle

/-- Countable spaces with two distinct points cannot be arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_countable_of_nontrivial {X : Type*}
    [TopologicalSpace X]
    [Countable X] [Nontrivial X] : ¬ InjectivelyPathConnectedSpace X := by
  intro h
  have := subsingleton_of_countable_of_injectivelyPathConnectedSpace (X := X)
  exact not_subsingleton X this

/-- The closed unit interval is arc connected. -/
theorem injectivelyPathConnectedSpace_unitInterval : InjectivelyPathConnectedSpace unitInterval :=
  injectivelyPathConnectedSpace_of_convex (convex_Icc (0 : ℝ) 1)

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ArcTransfers
section _Consolidated_003

/-!
# Products of arc connected spaces

Injectivity of one coordinate path makes a product path injective. No separation assumption
or nonemptiness condition is required. Projection does not preserve injectivity, so no
converse is asserted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products of two arc connected spaces are arc connected. -/
instance (priority := 100) injectivelyPathConnectedSpace_prod [InjectivelyPathConnectedSpace X]
    [InjectivelyPathConnectedSpace Y] :
    InjectivelyPathConnectedSpace (X × Y) := by
  constructor
  intro a b hab
  by_cases hx : a.1 = b.1
  · have hy : a.2 ≠ b.2 := fun h ↦ hab (Prod.ext hx h)
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path a.2 b.2 hy
    obtain ⟨p⟩ := PathPreconnectedSpace.joined a.1 b.1
    exact ⟨p.prod q, fun _ _ h ↦ hq (congrArg Prod.snd h)⟩
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a.1 b.1 hx
    obtain ⟨q⟩ := PathPreconnectedSpace.joined a.2 b.2
    exact ⟨p.prod q, fun _ _ h ↦ hp (congrArg Prod.fst h)⟩

/-- Arbitrary products of arc connected spaces are arc connected. -/
instance (priority := 100) injectivelyPathConnectedSpace_pi {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, InjectivelyPathConnectedSpace (Z i)] :
    InjectivelyPathConnectedSpace (∀ i, Z i) := by
  classical
  constructor
  intro a b hab
  have hi : ∃ i, a i ≠ b i := by
    by_contra h
    push Not at h
    exact hab (funext h)
  obtain ⟨i, hi⟩ := hi
  choose p hp using fun j (h : a j ≠ b j) ↦ InjectivelyPathConnectedSpace.exists_injective_path
      (a j) (b j) h
  let q : ∀ j, Path (a j) (b j) := fun j ↦
    if h : a j = b j then h ▸ Path.refl (a j) else p j h
  refine ⟨Path.pi q, fun s t h ↦ ?_⟩
  have he : q i s = q i t := congrFun h i
  simp only [q, dite_eq_right hi] at he
  exact hp i hi he

/-- Products of locally arc connected spaces are locally arc connected. -/
instance (priority := 100) locallyInjectivelyPathConnectedSpace_prod
    [LocallyInjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace Y] :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  constructor
  intro x U hU hx
  obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hU x.1 x.2 hx
  obtain ⟨C, hCo, hxC, hCA, hC⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.1 A hAo hxA
  obtain ⟨D, hDo, hxD, hDB, hD⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.2 B hBo hxB
  let := hC
  let := hD
  refine ⟨C ×ˢ D, hCo.prod hDo, ⟨hxC, hxD⟩, (prod_mono hCA hDB).trans hAB, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod C D)).mpr inferInstance

end TopologyByExample

end
end _Consolidated_003
