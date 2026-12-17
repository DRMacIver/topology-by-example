/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedData
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Order.Lattice

/-!
# Projection of a space determined by interval constraints

The allowed values of each coordinate form a nonempty compact interval.
Projection remains monotone after imposing closed interval restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

local notation "B" => X × (ℕ → I)

/-- The complete lower bound for the indicated coordinate. -/
def lower (b : B) (j : J) : I := ⨆ n, T.lo j n b.1 * T.G.g j n b.2

/-- The complete upper bound for the indicated coordinate. -/
def upper (b : B) (j : J) : I := ⨅ n, σ (T.hi j n b.1 * T.G.g j n b.2)

/-- The gated restrictions are compatible by the compatibility before gating. -/
theorem lower_le (b : B) (j : J) : T.lower b j ≤ T.upper b j := by
  apply iSup_le
  intro n
  apply le_iInf
  intro m
  refine unitInterval.mul_le_left.trans ((show T.lo j n b.1 ≤ σ (T.hi j m b.1) from ?_).trans
    (unitInterval.strictAnti_symm.antitone unitInterval.mul_le_left))
  exact le_sub_iff_add_le.mpr (T.compat j n m b.1)

/-- The inequalities amount to membership of a single interval. -/
theorem allowed_iff (b : B) (j : J) (z : I) :
    T.allowed b.1 b.2 j z ↔ z ∈ Icc (T.lower b j) (T.upper b j) := by
  simp only [mem_Icc, lower, upper, iSup_le_iff, le_iInf_iff, ← forall_and]
  apply forall_congr'
  intro n
  rw [unitInterval.le_symm_comm (i := z)]
  rfl

/-- Clamp a free parameter to its allowed interval. -/
def clamp (b : B) (j : J) (t : I) : I := max (T.lower b j) (min (T.upper b j) t)

/-- A clamped value is allowed. -/
theorem allowed_clamp (b : B) (j : J) (t : I) : T.allowed b.1 b.2 j (T.clamp b j t) :=
  (T.allowed_iff b j _).mpr ⟨le_max_left _ _, max_le (T.lower_le _ _) (min_le_left _ _)⟩

/-- The projection which retains all auxiliary coordinates. -/
def proj : C(T.space, B) := ⟨fun p ↦ p.val.1, continuous_subtypeVal.fst⟩

/-- Each base point admits a lift. -/
theorem onto : Function.Surjective T.proj :=
  fun b ↦ ⟨⟨(b, fun j ↦ T.clamp b j 0), fun j ↦ T.allowed_clamp b j 0⟩, rfl⟩

instance [CompactSpace X] : CompactSpace T.space := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  simp only [allowed, ofPred_forall, ofPred_and]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun n ↦
    (isClosed_le (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))

/-- A closed box restricting the added coordinates. -/
def box (l h : J → I) : Set T.space := {p | ∀ j, p.val.2 j ∈ Icc (l j) (h j)}

private theorem box_closed (l h : J → I) : IsClosed (T.box l h) := by
  simp only [box, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_Icc.preimage
    ((continuous_apply j).comp continuous_subtypeVal.snd)

/-- A base point is feasible when every coordinate admits a value in the box. -/
def feasible (l h : J → I) (b : B) : Prop :=
  ∀ j, ∃ z ∈ Icc (l j) (h j), T.allowed b.1 b.2 j z

private theorem box_fibers (l h : J → I) :
    HasConnectedFibers (fun p : T.box l h ↦ T.proj p.val) := by
  intro b
  let W (j : J) := Icc (max (l j) (T.lower b j)) (min (h j) (T.upper b j))
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (Subtype.val '' ((fun p : T.box l h ↦ T.proj p.val) ⁻¹' {b})) =
      {b} ×ˢ pi univ W := by
    ext p
    constructor
    · rintro ⟨q, ⟨⟨⟨⟨x, z⟩, hz⟩, hq⟩, hx, rfl⟩, rfl⟩
      change x = b at hx
      subst x
      refine ⟨rfl, fun j _ ↦ ?_⟩
      have ha := (T.allowed_iff b j _).mp (hz j)
      exact ⟨max_le (hq j).1 ha.1, le_min (hq j).2 ha.2⟩
    · obtain ⟨x, z⟩ := p
      rintro ⟨(rfl : x = b), hz⟩
      have aux (j : J) := hz j trivial
      simp only [W, mem_Icc, max_le_iff, le_min_iff] at aux
      have ha : ∀ j, T.allowed x.1 x.2 j (z j) := fun j ↦
        (T.allowed_iff x j _).mpr ⟨(aux j).1.2, (aux j).2.2⟩
      exact ⟨⟨(x, z), ha⟩, ⟨⟨⟨(x, z), ha⟩, fun j ↦ ⟨(aux j).1.1, (aux j).2.1⟩⟩, rfl, rfl⟩, rfl⟩
  rw [he]
  exact isPreconnected_singleton.prod (isPreconnected_univ_pi fun j ↦ isPreconnected_Icc)

/-- Over a connected set of feasible bases the constrained portion is connected. -/
theorem connected_box [CompactSpace X] [T2Space X] (l h : J → I)
    {S : Set B} (hc : IsPreconnected S) (hf : ∀ b ∈ S, T.feasible l h b) :
    IsPreconnected (T.box l h ∩ T.proj ⁻¹' S) := by
  let f : T.box l h → B := fun p ↦ T.proj p.val
  have hcf : Continuous f := T.proj.continuous.comp continuous_subtypeVal
  have : CompactSpace (T.box l h) := isCompact_iff_compactSpace.mp (T.box_closed l h).isCompact
  have hs : S ⊆ range f := by
    intro b hb
    choose z hz ha using hf b hb
    exact ⟨⟨⟨(b, z), ha⟩, hz⟩, rfl⟩
  have hp := isPreconnected_preimage_of_connectedFibers hcf.isClosedMap
    (T.box_fibers l h) hc hs
  have he : Subtype.val '' (f ⁻¹' S) = T.box l h ∩ T.proj ⁻¹' S := by
    ext q
    exact ⟨by rintro ⟨p, hp, rfl⟩; exact ⟨p.property, hp⟩, fun hq ↦ ⟨⟨q, hq.1⟩, hq.2, rfl⟩⟩
  rw [← he]
  exact hp.image _ continuous_subtypeVal.continuousOn

/-- Each connected subset of the base has connected inverse image. -/
theorem connected_preimage [CompactSpace X] [T2Space X] {S : Set B} (hc : IsPreconnected S) :
    IsPreconnected (T.proj ⁻¹' S) := by
  have he : T.box (fun _ ↦ 0) (fun _ ↦ 1) = univ :=
    eq_univ_of_forall fun p j ↦ (p.val.2 j).property
  have h := T.connected_box (fun _ ↦ 0) (fun _ ↦ 1) hc (fun b _ j ↦
    ⟨T.clamp b j 0, (T.clamp b j 0).property, T.allowed_clamp b j 0⟩)
  rwa [he, univ_inter] at h

instance [CompactSpace X] [T2Space X] [ConnectedSpace X] : ConnectedSpace T.space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty B)
  obtain ⟨p, -⟩ := T.onto x
  have : PreconnectedSpace T.space := ⟨by simpa using T.connected_preimage isPreconnected_univ⟩
  exact { toNonempty := ⟨p⟩ }

/-- Projection forgetting all newly added coordinates. -/
def prev : C(T.space, X) := ⟨fun p ↦ p.val.1.1, T.proj.continuous.fst⟩

/-- Surjectivity after forgetting all the new coordinates. -/
theorem prev_onto : Function.Surjective T.prev := by
  intro x
  obtain ⟨p, hp⟩ := T.onto (x, fun _ ↦ 0)
  exact ⟨p, congrArg Prod.fst hp⟩

/-- Monotonicity after forgetting all the new coordinates. -/
theorem prev_mono [CompactSpace X] [T2Space X] : HasConnectedFibers T.prev := by
  intro x
  have he : T.prev ⁻¹' {x} = T.proj ⁻¹' ({x} ×ˢ univ) := by
    ext p
    exact ⟨fun hp ↦ ⟨hp, trivial⟩, fun hp ↦ hp.1⟩
  rw [he]
  exact T.connected_preimage (isPreconnected_singleton.prod isPreconnected_univ)

end TopologyByExample.Gated.Tests
