/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Translations in the strip construction of Rudin's manifold

Each lower strip in the construction permits a free change of
vertical coordinate. Use this to make all the coordinate changes
translations after a common identification of the interval with ℝ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel RudinManifold.Req

/-- An increasing real coordinate on the open unit interval. -/
def height : I ≃o ℝ := by
  have h : StrictMono (SeparatedRealSubsets.intervalRescale 0 1 zero_lt_one) := by
    intro x y hxy
    change (2 * (x : ℝ) - 0 - 1) / (1 - 0) < (2 * (y : ℝ) - 0 - 1) / (1 - 0)
    simpa using mul_lt_mul_of_pos_left (show (x : ℝ) < y from hxy) (by norm_num : (0 : ℝ) < 2)
  let e := SeparatedRealSubsets.intervalReal 0 1 zero_lt_one
  exact StrictMono.orderIsoOfSurjective e ((orderIsoIooNegOneOne ℝ).symm.strictMono.comp h)
    e.surjective

/-- Translate the midpoint to the prescribed height. -/
def shift (v : I) : I ≃o I :=
  (height.trans (OrderIso.addRight (height v - height mid))).trans height.symm

theorem height_shift (v y : I) :
    height (shift v y) = height y + (height v - height mid) := by
  change height (height.symm _) = _
  exact height.apply_symm_apply _

theorem shift_mid (v : I) : shift v mid = v := by
  apply height.injective
  rw [height_shift]
  abel

/-- Inherited parametrisations must preserve vertical differences. -/
def Agrees (p q : Panel) (x : I) : Prop :=
  ∃ e : I ≃o I, (∀ y z, height (e y) - height (e z) = height y - height z) ∧
    p =ᶠ[𝓝 x] reparam q e

theorem Agrees.trans {p q r : Panel} {x : I} (h : Agrees p q x) (h' : Agrees q r x) :
    Agrees p r x := by
  obtain ⟨e, hd, he⟩ := h
  obtain ⟨f, hd', hf⟩ := h'
  refine ⟨e.trans f, fun y z ↦ (hd' _ _).trans (hd y z), ?_⟩
  filter_upwards [he, hf] with t ht ht'
  rw [ht]
  unfold reparam
  rw [ht']
  rfl

/-- Reparametrising the full vertical interval preserves all the
estimates that let the strips accumulate at the centre. -/
def adjust {a : I} (s : Strips a) (e : ℕ → I ≃o I) : Strips a where
  p n := reparam (s.p n) (e n)
  l := s.l
  r := s.r
  good n := (s.good n).reparam_good _
  width := s.width
  gap := s.gap
  lt := s.lt
  lim := s.lim
  left := s.left
  right := s.right
  size n x hx y := s.size n x hx (e n y)

/-- Use the existing lower strips, cancelling the original change of
height before putting the translation in its place. -/
theorem translated_strips {r : Req} (w : Witness r) (c : ∀ n, Chart (w.d n).1) :
    ∃ s : Strips r.tag, ∀ n, (w.d n).1 ∈ Icc (s.l n) (s.r n) ∧
      s.p n = reparam (c n).p (shift (w.d n).2) := by
  obtain ⟨s, hs⟩ := lower_strips w c
  let e (n : ℕ) := (shift (w.d n).2).trans (changeHeight (w.d n).2).symm
  refine ⟨adjust s e, fun n ↦ ⟨(hs n).1, ?_⟩⟩
  change reparam (s.p n) (e n) = _
  rw [(hs n).2]
  ext x y
  · rfl
  simp [reparam, e]

end TopologyByExample.RudinDiagonal
