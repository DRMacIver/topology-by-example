/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.InvariantCore.TriodCore

/-!
# Recognizing a triod by its three coordinates

If a connected compact subset of a triod meets every open arm, it
contains the origin and has an initial interval on each arm. Otherwise
the difference of the other two coordinates embeds it in the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TriodCoincidence

open Opit2Ch18To37

local notation "T" => SimpleModSpace 3

private def r (i : Fin 3) (x : T) : ℝ := x.val i

private theorem cr (i : Fin 3) : Continuous (r i) :=
  continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)

private theorem pos_or_zero (i : Fin 3) (x : T) : 0 < r i x ∨ r i x = 0 :=
  (x.val i).property.1.lt_or_eq.imp_right Eq.symm

private theorem nz (x : T) (i : Fin 3) (h : r i x ≠ 0) : x.val i ≠ 0 :=
  fun he ↦ h (congrArg Subtype.val he)

private theorem sparse (x : T) (i j : Fin 3) (h : i ≠ j) : r i x = 0 ∨ r j x = 0 := by
  by_contra! hn
  exact h (x.property i j (nz x i hn.1) (nz x j hn.2))

private theorem inj_diff (x y : T) (i j k : Fin 3) (hij : i ≠ j)
    (hall : ∀ l, l = i ∨ l = j ∨ l = k)
    (hx : r k x = 0) (hy : r k y = 0) (h : r i x - r j x = r i y - r j y) :
    x = y := by
  have hx' := sparse x i j hij
  have hy' := sparse y i j hij
  have hxi := pos_or_zero i x
  have hxj := pos_or_zero j x
  have hyi := pos_or_zero i y
  have hyj := pos_or_zero j y
  refine Subtype.ext (funext fun l ↦ Subtype.ext (show r l x = r l y from ?_))
  rcases hall l with rfl | rfl | rfl <;> grind

variable {K : Set T}

private theorem all_arms [CompactSpace K] [ConnectedSpace K]
    {u v : K → K} (p : Pair u v) (hu : Surjective u) (k : Fin 3) :
    ∃ x ∈ K, 0 < r k x := by
  by_contra! h
  have hz (x : K) : r k x.val = 0 := (pos_or_zero _ _).resolve_left (h x x.property).not_gt
  have aux : ∃ i j : Fin 3, i ≠ j ∧ ∀ l, l = i ∨ l = j ∨ l = k := by
    fin_cases k <;> decide
  obtain ⟨i, j, hij, hall⟩ := aux
  exact p.no_inj hu _ (((cr i).sub (cr j)).comp continuous_subtypeVal)
    fun x y he ↦ Subtype.ext (inj_diff x y i j k hij hall (hz x) (hz y) he)

private def origin : T := ⟨fun _ ↦ 0, by simp⟩

private theorem centre (hK : IsConnected K) (h : ∀ k, ∃ x ∈ K, 0 < r k x) :
    origin ∈ K := by
  obtain ⟨x, hx, h0⟩ := h 0
  obtain ⟨y, hy, h1⟩ := h 1
  have h2 := (sparse x 0 1 (by decide)).resolve_left h0.ne'
  have h3 := (sparse x 0 2 (by decide)).resolve_left h0.ne'
  have h4 := (sparse y 0 1 (by decide)).resolve_right h1.ne'
  obtain ⟨z, hz, he⟩ := hK.2.intermediate_value₂ hy hx (cr 0).continuousOn
    ((cr 1).add (cr 2)).continuousOn
    (by change r 0 y ≤ r 1 y + r 2 y; have := pos_or_zero 2 y; grind)
    (by change r 1 x + r 2 x ≤ r 0 x; grind)
  change r 0 z = r 1 z + r 2 z at he
  have heq : z = origin := by
    have hz0 := pos_or_zero 0 z
    have hz1 := pos_or_zero 1 z
    have hz2 := pos_or_zero 2 z
    have hs1 := sparse z 0 1 (by decide)
    have hs2 := sparse z 0 2 (by decide)
    refine Subtype.ext (funext fun i ↦ Subtype.ext (show r i z = 0 from ?_))
    fin_cases i <;> norm_num <;> grind
  exact heq ▸ hz

private theorem box (hK : IsConnected K) (hz : origin ∈ K)
    (b : Fin 3 → T) (hb : ∀ i, b i ∈ K) (x : T)
    (hx : ∀ i, r i x ≤ r i (b i)) : x ∈ K := by
  by_cases h : ∃ i, r i x ≠ 0
  · obtain ⟨i, hi⟩ := h
    obtain ⟨y, hy, he⟩ := hK.2.intermediate_value hz (hb i) (cr i).continuousOn
      (show r i x ∈ Icc (r i origin) (r i (b i)) from ⟨(x.val i).property.1, hx i⟩)
    have heq : y = x := by
      refine Subtype.ext (funext fun j ↦ Subtype.ext (show r j y = r j x from ?_))
      by_cases hj : i = j
      · exact hj ▸ he
      exact ((sparse y i j hj).resolve_left (he.symm ▸ hi : r i y ≠ 0)).trans
        ((sparse x i j hj).resolve_left hi).symm
    exact heq ▸ hy
  push Not at h
  have heq : x = origin := Subtype.ext (funext fun i ↦ Subtype.ext (h i))
  exact heq.symm ▸ hz

theorem shrink (htc : CompactSpace T) (hc : IsCompact K) (hK : IsConnected K)
    {u v : K → K} (p : Pair u v) (hu : Surjective u) : Nonempty (T ≃ₜ K) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hK
  have ht := all_arms p hu
  have hz := centre hK ht
  choose b hb hm using fun i ↦ hc.exists_isMaxOn hK.nonempty (cr i).continuousOn
  let a (i : Fin 3) := r i (b i)
  have ha (i : Fin 3) : 0 < a i := by
    obtain ⟨z, hz, hp⟩ := ht i
    exact hp.trans_le (hm i hz)
  let t (x : T) : T := ⟨fun i ↦ (b i).val i * x.val i,
    fun i j hi hj ↦ x.property i j
      (fun h ↦ hi (by simp [h])) (fun h ↦ hj (by simp [h]))⟩
  let e (x : T) : K := ⟨t x, box hK hz b hb _ fun i ↦
    show a i * r i x ≤ a i from mul_le_of_le_one_right (ha i).le (x.val i).property.2⟩
  have ce : Continuous e := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _) _
    exact continuous_const.mul ((continuous_apply i).comp continuous_subtypeVal)
  have he : Bijective e := by
    constructor
    · intro x y h
      refine Subtype.ext (funext fun i ↦ Subtype.ext ?_)
      have hw : a i * r i x = a i * r i y := congrArg (fun z : K ↦ r i z) h
      exact mul_left_cancel₀ (ha i).ne' hw
    · intro y
      let w (i : Fin 3) : unitInterval := ⟨r i y / a i,
        div_nonneg (y.val.val i).property.1 (ha i).le,
        (div_le_one (ha i)).mpr (hm i y.property)⟩
      have hw (i : Fin 3) (h : w i ≠ 0) : y.val.val i ≠ 0 :=
        nz _ _ fun he ↦ h (Subtype.ext (show r i y / a i = 0 by rw [he, zero_div]))
      refine ⟨⟨w, fun i j hi hj ↦ y.val.property i j (hw i hi) (hw j hj)⟩,
        Subtype.ext (Subtype.ext (funext fun i ↦ Subtype.ext ?_))⟩
      change a i * (r i y / a i) = r i y
      exact mul_div_cancel₀ _ (ha i).ne'
  exact ⟨(ce.isClosedEmbedding he.1).isEmbedding.toHomeomorphOfSurjective he.2⟩

end TopologyByExample.OpenProblems.Resolved.TriodCoincidence
