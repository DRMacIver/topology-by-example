/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PSpaces

/-!
# An arc-connected P-space that is not locally connected

Let `L = ℝ ∪ {∞}` be the one-point Lindelöfication of the discrete set `ℝ` (neighbourhoods of `∞`
are co-countable), and let `Y = L ∪ {e}` be its excluded-point extension: the open sets of `Y` are
the open sets of `L` together with `Y` itself. Then `Y` is a P-space, and any two points of `L` are
joined by the path that waits at the first point, passes through `e` at time `1/2`, and waits at
the second point.

The witness `W = Y × ℝ` carries the topology induced by the first projection (so the factor `ℝ` is
indiscrete). It is a P-space, and it is arc connected (in the sense of injective paths): the first
coordinate follows the path above, and the second coordinate, which may be any function, makes
the path injective. It is not locally connected at `(∞, 0)`: an open neighbourhood inside
`L × ℝ` projects onto a co-countable neighbourhood of `∞` in `L`, which contains some `r ∈ ℝ`, and
`{r}` and `L ∖ {r}` are disjoint open sets of `Y` separating it. Hence it is not locally path
connected either.

The declarations are in the namespace `TopologyByExample.ArcConnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.ArcConnectedPSpace

/-- Points of the excluded-point extension of the one-point Lindelöfication of `ℝ`. -/
inductive Pt : Type
  /-- The excluded point. -/
  | ex : Pt
  /-- The point at infinity of the Lindelöfication. -/
  | inf : Pt
  /-- A point of the discrete set `ℝ`. -/
  | pt (r : ℝ) : Pt

open Pt

/-- Open sets: the whole space, and sets missing the excluded point that are co-countable on `ℝ`
whenever they contain `∞`. -/
instance : TopologicalSpace Pt where
  IsOpen U := U = univ ∨ (ex ∉ U ∧ (inf ∈ U → {r | pt r ∉ U}.Countable))
  isOpen_univ := Or.inl rfl
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hU₁, hU₂⟩
    · simpa using hV
    rcases hV with rfl | ⟨hV₁, hV₂⟩
    · simpa using Or.inr ⟨hU₁, hU₂⟩
    refine Or.inr ⟨fun h ↦ hU₁ h.1, fun h ↦ ((hU₂ h.1).union (hV₂ h.2)).mono ?_⟩
    intro r hr
    by_contra h'
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
    exact hr ⟨h'.1, h'.2⟩
  isOpen_sUnion S hS := by
    by_cases hu : univ ∈ S
    · exact Or.inl (eq_univ_of_univ_subset (subset_sUnion_of_mem hu))
    refine Or.inr ⟨fun ⟨u, huS, hu'⟩ ↦ ?_, fun ⟨u, huS, hu'⟩ ↦ ?_⟩
    · rcases hS u huS with rfl | h
      · exact hu huS
      · exact h.1 hu'
    · rcases hS u huS with rfl | h
      · exact (hu huS).elim
      · exact (h.2 hu').mono
          (show {r | pt r ∉ ⋃₀ S} ⊆ {r | pt r ∉ u} from fun r hr hru ↦ hr ⟨u, huS, hru⟩)

theorem isOpen_iff {U : Set Pt} :
    IsOpen U ↔ U = univ ∨ (ex ∉ U ∧ (inf ∈ U → {r | pt r ∉ U}.Countable)) := Iff.rfl

instance : PSpace Pt where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    by_cases h : ∀ n, u n = univ
    · simp [h]
    push Not at h
    obtain ⟨n₀, hn₀⟩ := h
    have hex : ex ∉ u n₀ := ((hu n₀).resolve_left hn₀).1
    refine Or.inr ⟨fun h ↦ hex (mem_iInter.1 h n₀), fun h ↦ ?_⟩
    refine (countable_iUnion fun n ↦ ?_).mono (s₂ := ⋃ n, {r | pt r ∉ u n}) ?_
    · rcases hu n with h' | h'
      · simp [h']
      · exact h'.2 (mem_iInter.1 h n)
    · intro r hr
      simpa [mem_iInter] using hr

/-- The witness: `Pt × ℝ` with the topology induced by the first coordinate. -/
structure W : Type where
  /-- The coordinate in `Pt`. -/
  fst : Pt
  /-- The indiscrete real coordinate. -/
  snd : ℝ

instance : TopologicalSpace W := TopologicalSpace.induced W.fst inferInstance

instance : PSpace W := PSpace.of_isInducing (f := W.fst) ⟨rfl⟩

/-- The path in `Pt` waiting at `a`, passing through `ex` at time `1/2`, then waiting at `b`. -/
noncomputable def γ (a b : Pt) (t : I) : Pt :=
  if (t : ℝ) < 1 / 2 then a else if (t : ℝ) = 1 / 2 then ex else b

theorem continuous_γ (a b : Pt) : Continuous (γ a b) := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | ⟨hex, -⟩
  · simp
  have : γ a b ⁻¹' U = ({t : I | (t : ℝ) < 1 / 2} ∩ {_t | a ∈ U}) ∪
      ({t : I | 1 / 2 < (t : ℝ)} ∩ {_t | b ∈ U}) := by
    ext t
    simp only [mem_preimage, mem_union, mem_inter_iff, mem_ofPred_eq, γ]
    rcases lt_trichotomy (t : ℝ) (1 / 2) with h | h | h
    · rw [ite_eq_left h]
      exact ⟨fun ha ↦ Or.inl ⟨h, ha⟩,
        fun h' ↦ h'.elim (·.2) fun h'' ↦ absurd h''.1 (not_lt.2 h.le)⟩
    · rw [ite_eq_right (by rw [h]; exact lt_irrefl _), ite_eq_left h]
      simp only [hex, false_iff, not_or, not_and]
      exact ⟨fun h' ↦ absurd h' (by rw [h]; exact lt_irrefl _),
        fun h' ↦ absurd h' (by rw [h]; exact lt_irrefl _)⟩
    · rw [ite_eq_right (not_lt.2 h.le), ite_eq_right h.ne']
      exact ⟨fun hb ↦ Or.inr ⟨h, hb⟩,
        fun h' ↦ h'.elim (fun h'' ↦ absurd h''.1 (not_lt.2 h.le)) (·.2)⟩
  rw [this]
  exact ((isOpen_lt continuous_subtypeVal continuous_const).inter isOpen_const).union
    ((isOpen_lt continuous_const continuous_subtypeVal).inter isOpen_const)

/-- The second coordinate of the arc. -/
noncomputable def g (a b : ℝ) (t : I) : ℝ :=
  if a = b then (if (t : ℝ) = 1 then b else a + t) else a + t * (b - a)

instance : InjectivelyPathConnectedSpace W := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let f : I → W := fun t ↦ ⟨γ x.fst y.fst t, g x.snd y.snd t⟩
  have hf : Continuous f := continuous_induced_rng.2 (continuous_γ x.fst y.fst)
  have h0 : f 0 = x := by
    simp only [f, γ, g]
    norm_num
  have h1 : f 1 = y := by
    simp only [f, γ, g]
    norm_num
  refine ⟨⟨⟨f, hf⟩, h0, h1⟩, fun s t hst ↦ ?_⟩
  change f s = f t at hst
  simp only [f, W.mk.injEq] at hst
  obtain ⟨hγ, hg⟩ := hst
  simp only [g] at hg
  split_ifs at hg with hab hs ht ht
  · exact Subtype.ext (hs.trans ht.symm)
  · exfalso
    have ht0 : (t : ℝ) = 0 := by linarith
    have : t = 0 := Subtype.ext ht0
    have hs1 : s = 1 := Subtype.ext hs
    subst this hs1
    simp only [γ] at hγ
    norm_num at hγ
    exact hxy (by cases x; cases y; simp_all)
  · exfalso
    have hs0 : (s : ℝ) = 0 := by linarith
    have : s = 0 := Subtype.ext hs0
    have ht1 : t = 1 := Subtype.ext ht
    subst this ht1
    simp only [γ] at hγ
    norm_num at hγ
    exact hxy (by cases x; cases y; simp_all)
  · exact Subtype.ext (by linarith)
  · exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 (Ne.symm hab)) (by linarith))

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace W := by
  intro h
  let U : Set W := W.fst ⁻¹' {z | z ≠ ex}
  have hU : IsOpen U := isOpen_induced (Or.inr ⟨by simp, fun _ ↦ by simp⟩)
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h)
    ⟨inf, 0⟩ U (hU.mem_nhds (by simp [U]))
  obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.1 hVo
  have hexV : ex ∉ V' := fun hex ↦ hVU (show (⟨ex, 0⟩ : W) ∈ W.fst ⁻¹' V' from hex) rfl
  have hinf : inf ∈ V' := hxV
  have hcount := (hV'o.resolve_left fun h ↦ hexV (h ▸ mem_univ _)).2 hinf
  obtain ⟨r, hr⟩ : ∃ r, pt r ∈ V' := by
    by_contra hne
    push Not at hne
    exact not_countable_univ (hcount.mono fun r _ ↦ hne r)
  have hA : IsOpen (W.fst ⁻¹' {pt r}) := isOpen_induced (Or.inr ⟨by simp, by simp⟩)
  have hB : IsOpen (W.fst ⁻¹' {z | z ≠ pt r ∧ z ≠ ex}) := by
    refine isOpen_induced (Or.inr ⟨by simp, fun _ ↦ (countable_singleton r).mono ?_⟩)
    intro s hs
    simp only [mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, and_true, not_not,
      pt.injEq] at hs
    exact hs
  obtain ⟨z, -, hzA, hzB⟩ := hVc.isPreconnected _ _ hA hB
    (fun z hz ↦ by
      by_cases hzr : z.fst = pt r
      · exact Or.inl hzr
      · exact Or.inr ⟨hzr, fun h ↦ hexV (h ▸ hz)⟩)
    ⟨⟨pt r, 0⟩, hr, rfl⟩ ⟨⟨inf, 0⟩, hinf, by simp⟩
  exact hzB.1 hzA

end TopologyByExample.ArcConnectedPSpace
