/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Piece
public import TopologyByExample.Theorems.HigmanCores.WingFixed
public import TopologyByExample.Theorems.HigmanCores.Retraction
public import TopologyByExample.Theorems.HigmanCores.Bounds

/-!
# Fixed points on all forty contracted diagrams

Let a monotone map on a core have no fixed point. Precomposition
with the quotient map gives a map with incomparable images on the
original diagram. In one of the two wings the image bounds permit
projection back onto that wing. A fixed point of this composite
is either fixed by the original map or on the attaching loop. In
the latter case its image is below it, again forcing a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

theorem transfer_fixed {X Y : Type} [PartialOrder X] [PartialOrder Y]
    (e : X ≃o Y) (h : OrderFixedPointProperty X) : OrderFixedPointProperty Y := by
  intro f hf
  obtain ⟨x, hx⟩ := h (fun x ↦ e.symm (f (e x)))
    (fun _ _ h ↦ e.symm.monotone (hf _ _ (e.monotone h)))
  exact ⟨e x, e.symm_apply_eq.mp hx⟩

theorem piece_fixed (i : Fin 40) {s : Side} (hs : s.Present) :
    OrderFixedPointProperty (Piece i s) := by
  rcases hs with rfl | rfl
  · exact transfer_fixed (firstIso i) (wing_fixed _)
  exact transfer_fixed (secondIso i) (wing_fixed _)

variable {i : Fin 40} {f : Core i → Core i}

/-- Use the wing whose image bounds hold to find a point whose image
is below it. -/
theorem exists_decreasing {s : Side} (hs : s.Present) (hf : Monotone f)
    (hb : s.Bounded (fun x ↦ (f (gate i x)).val)) : ∃ x, f x ≤ x := by
  have hreg (x : Core i) (hx : x.val ∈ carrier s.piece) :
      (f x).val ∈ carrier s.region := by
    obtain ⟨y, hy, rfl⟩ := lift_piece i s hs x hx
    exact hb.1 y hy
  have hinner (x : Core i) (hx : x.val ∈ carrier s.loop) :
      (f x).val ∈ carrier s.inner := by
    obtain ⟨y, hy⟩ := exists_old x.val (Side.loop_properties hs hx).2.1
    have he : gate i y = x :=
      Subtype.ext ((gate_old i (hy.symm ▸ x.property)).trans hy)
    rw [← he]
    exact hb.2 y (hy.symm ▸ hx)
  have toPiece (x : Piece i s) :
      Side.proj hs (f (includePiece i x)).val ∈ carrier (keep i.val &&& s.piece) := by
    rw [piece_mem]
    by_cases h : (f (includePiece i x)).val ∈ carrier s.piece
    · rw [Side.proj_eq hs h]
      exact ⟨(f _).property, h⟩
    have hm := Side.proj_into hs (hreg _ (mem_piece i x)) h
    have hp := Side.loop_properties hs hm
    exact ⟨hp.2.2 i, hp.1⟩
  let r : Piece i s → Piece i s := fun x ↦ ⟨_, toPiece x⟩
  have hr : Monotone r := by
    intro x y e
    exact Side.proj_mono hs (hreg _ (mem_piece i x)) (hreg _ (mem_piece i y))
      (hf (show includePiece i x ≤ includePiece i y from e))
  obtain ⟨x, hx⟩ := piece_fixed i hs r (fun _ _ h ↦ hr h)
  have he : Side.proj hs (f (includePiece i x)).val = x.val := congrArg Subtype.val hx
  refine ⟨includePiece i x, ?_⟩
  by_cases h : (f (includePiece i x)).val ∈ carrier s.piece
  · rw [Side.proj_eq hs h] at he
    exact he.le
  have hl := Side.proj_into hs (hreg _ (mem_piece i x)) h
  rw [he] at hl
  exact (Side.le_proj hs (hinner (includePiece i x) hl)).trans he.le

/-- Every contraction in the family has the fixed-point property. -/
theorem fixed (i : Fin 40) : OrderFixedPointProperty (Core i) := by
  intro f h
  have hf : Monotone f := fun _ _ e ↦ h _ _ e
  by_contra! hn
  let g : base.Space → ambient.Space := fun x ↦ (f (gate i x)).val
  have hg : Monotone g := fun _ _ e ↦ hf (gate_mono i e)
  have ht : ∃ x, f x ≤ x := by
    rcases Side.alternative hg (misses i hf hn) with hl | hr
    · exact exists_decreasing (Or.inl rfl) hf hl
    exact exists_decreasing (Or.inr rfl) hf hr
  obtain ⟨x, hx⟩ := ht
  exact (Arc.incomparable hf hn x).2 hx

end TopologyByExample.FinitePoset.HigmanCores
