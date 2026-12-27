/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Division
public import Mathlib.Topology.Homotopy.HSpaces

/-!
# Mal'tsev operations on compact H-spaces

A path connected compact Hausdorff neighbourhood extensor carrying an
H-space structure admits a continuous Mal'tsev operation. First make the
unit strict. Then the homotopy division problem with constant diagonal
data allows us to correct the proposed operation on the two diagonals.

Neither associativity nor homotopy associativity is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- Change a map on two closed sets along homotopies agreeing on their intersection. -/
theorem CompactANE.adjust [CompactSpace Z] [T2Space Z] (hX : CompactANE X)
    {A B : Set Z} (ha : IsClosed A) (hb : IsClosed B) {f : Z → X} (hf : Continuous f)
    {H J : I × Z → X} (hH : Continuous H) (hJ : Continuous J)
    (h₀ : ∀ z ∈ A, H (0, z) = f z) (j₀ : ∀ z ∈ B, J (0, z) = f z)
    (he : ∀ t : I, ∀ z ∈ A, z ∈ B → H (t, z) = J (t, z)) :
    ∃ g : C(Z, X), (∀ z ∈ A, g z = H (1, z)) ∧ ∀ z ∈ B, g z = J (1, z) := by
  obtain ⟨k, hk, hka, hkb⟩ := paste (isClosed_univ.prod ha) (isClosed_univ.prod hb)
    hH.continuousOn hJ.continuousOn (fun _ a b ↦ he _ _ a.2 b.2)
  rw [← prod_union] at hk
  have h₀' : ∀ z ∈ A ∪ B, k (0, z) = f z := by
    rintro z (hz | hz)
    · exact (hka (x := (0, z)) ⟨mem_univ _, hz⟩).trans (h₀ z hz)
    · exact (hkb (x := (0, z)) ⟨mem_univ _, hz⟩).trans (j₀ z hz)
  obtain ⟨L, hL, -, eq⟩ := hX.deform (ha.union hb) isClosed_univ hf.continuousOn hk h₀'
  rw [univ_prod_univ, continuousOn_univ] at hL
  exact ⟨⟨fun z ↦ L (1, z), hL.comp (continuous_const.prodMk continuous_id)⟩,
    fun z hz ↦ (eq 1 z (.inl hz)).trans (hka ⟨mem_univ _, hz⟩),
    fun z hz ↦ (eq 1 z (.inr hz)).trans (hkb ⟨mem_univ _, hz⟩)⟩

variable [CompactSpace X] [T2Space X]

/-- Make both unit identities strict by homotopy extension on the two axes. -/
theorem CompactANE.strict_unit [HSpace X] (hX : CompactANE X) :
    ∃ μ : C(X × X, X), (∀ x, μ (HSpace.e, x) = x) ∧ ∀ x, μ (x, HSpace.e) = x := by
  let e : X := HSpace.e
  let A := {q : X × X | q.1 = e}
  let B := {q : X × X | q.2 = e}
  let H : I × X × X → X := fun q ↦ HSpace.eHmul (q.1, q.2.2)
  let J : I × X × X → X := fun q ↦ HSpace.hmulE (q.1, q.2.1)
  have ha : IsClosed A := isClosed_eq continuous_fst continuous_const
  have hb : IsClosed B := isClosed_eq continuous_snd continuous_const
  have hH : Continuous H := by unfold H; fun_prop
  have hJ : Continuous J := by unfold J; fun_prop
  have hi (q : X × X) (hq : q ∈ A) : H (0, q) = HSpace.hmul q := by
    obtain ⟨x, y⟩ := q
    obtain rfl : x = e := hq
    exact HSpace.eHmul.toHomotopy.map_zero_left y
  have hj (q : X × X) (hq : q ∈ B) : J (0, q) = HSpace.hmul q := by
    obtain ⟨x, y⟩ := q
    obtain rfl : y = e := hq
    exact HSpace.hmulE.toHomotopy.map_zero_left x
  have he (t : I) (q : X × X) (h : q ∈ A) (h' : q ∈ B) : H (t, q) = J (t, q) := by
    obtain ⟨x, y⟩ := q
    obtain rfl : x = e := h
    obtain rfl : y = e := h'
    exact (HSpace.eHmul.eq_snd t (mem_singleton e)).trans
      (HSpace.hmulE.eq_snd t (mem_singleton e)).symm
  obtain ⟨μ, hl, hr⟩ := hX.adjust ha hb HSpace.hmul.continuous hH hJ hi hj he
  exact ⟨μ, fun x ↦ (hl (e, x) rfl).trans (HSpace.eHmul.toHomotopy.map_one_left x),
    fun x ↦ (hr (x, e) rfl).trans (HSpace.hmulE.toHomotopy.map_one_left x)⟩

/-- A path connected compact Hausdorff neighbourhood extensor with an H-space
structure has a continuous ternary operation satisfying the two Mal'tsev identities. -/
theorem CompactANE.maltsev [PathConnectedSpace X] [HSpace X] (hX : CompactANE X) :
    ∃ m : X → X → X → X, (∀ x y, m x y y = x) ∧ (∀ x y, m x x y = y) ∧
      Continuous (fun q : X × X × X ↦ m q.1 q.2.1 q.2.2) := by
  obtain ⟨μ, hl, hr⟩ := hX.strict_unit
  obtain ⟨d, H, hd, hH, hde, hh, h0, h1⟩ := hX.division hl hr
  let A := {q : X × X × X | q.2.1 = q.2.2}
  let B := {q : X × X × X | q.1 = q.2.1}
  let f : X × X × X → X := fun q ↦ μ (q.1, d q.2)
  let J : I × X × X × X → X := fun q ↦ H (q.1, q.2.2)
  have ha : IsClosed A := isClosed_eq continuous_snd.fst continuous_snd.snd
  have hb : IsClosed B := isClosed_eq continuous_fst continuous_snd.fst
  have hf : Continuous f := μ.continuous.comp (continuous_fst.prodMk (hd.comp continuous_snd))
  have hJ : Continuous J := hH.comp (continuous_fst.prodMk continuous_snd.snd)
  have hi (q : X × X × X) (h : q ∈ A) : q.1 = f q := by
    rcases q with ⟨x, y, z⟩
    obtain rfl : y = z := h
    exact (hr x).symm.trans (congrArg (fun w ↦ μ (x, w)) (hde y).symm)
  have hj (q : X × X × X) (h : q ∈ B) : J (0, q) = f q := by
    rcases q with ⟨x, y, z⟩
    obtain rfl : x = y := h
    exact h0 x z
  have he (t : I) (q : X × X × X) (h : q ∈ A) (h' : q ∈ B) : q.1 = J (t, q) := by
    rcases q with ⟨x, y, z⟩
    obtain rfl : y = z := h
    obtain rfl : x = y := h'
    exact (hh t x).symm
  obtain ⟨m, hm, hn⟩ := hX.adjust ha hb hf continuous_snd.fst hJ hi hj he
  exact ⟨fun x y z ↦ m (x, y, z), fun x y ↦ hm (x, y, y) rfl,
    fun x y ↦ (hn (x, x, y) rfl).trans (h1 x y), m.continuous⟩

end TopologyByExample.MaltsevCompact
