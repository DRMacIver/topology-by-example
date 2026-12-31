/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Search

/-!
# Compatible assignments have even trace

Two rows of the pentagon and two of the heptagon are eliminated
by the colouring equations. The remaining variables satisfy the
pairwise conditions found in the finite search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Rows

/-- Constraints left after the four colour relations and the common
sum h have been imposed. Here x,p,q are rows zero, three and four of
the pentagon, and y,u,w,z are rows zero, two, four and five of the
heptagon. -/
def Fits (h x y z u w p q : ℕ) : Prop :=
  let v := h ^^^ y ^^^ z ^^^ u
  let d := p ^^^ y ^^^ u ^^^ w
  let a := w ^^^ (x ^^^ h) ^^^ q
  let b := q ^^^ v ^^^ z ^^^ d
  x < 256 ∧ y < 256 ∧ z < 256 ∧ u < 256 ∧ w < 256 ∧ p < 256 ∧ q < 256 ∧ h < 256 ∧
  good x (x ^^^ h) ∧ good y (y ^^^ h) ∧ good z (z ^^^ h) ∧
  good (y ^^^ z) (y ^^^ z ^^^ h) ∧ good y z ∧ good y u ∧ good z u ∧
  good y v ∧ good z v ∧ good x p ∧ good (x ^^^ h) q ∧ good y w ∧ good u w ∧
  good u d ∧ good v d ∧ good w d ∧ good p a ∧ good q a ∧
  good v b ∧ good w b ∧ good z b ∧ good d b

variable {h x y z u w p q : ℕ}

theorem xor_lt (hx : x < 256) (hy : y < 256) : x ^^^ y < 256 :=
  Nat.xor_lt_two_pow (n := 8) hx hy

theorem mem_fourth (hp : p < 256) (hw : w < 256)
    (hy : good y w) (hu : good u w) {v : ℕ} (hv : good v (p ^^^ y ^^^ u ^^^ w)) :
    w ∈ fourth p y u v := by
  unfold fourth
  split
  · rename_i h
    obtain ⟨rfl, rfl⟩ := h
    simp only [Nat.xor_zero] at hv
    exact List.mem_map.mpr ⟨_, mem_partners (xor_lt hp hw) hv,
      by rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]⟩
  exact mem_both hw hy hu

theorem special_trace (H : Fits 242 x y z u w p q) :
    trace 242 x (y ^^^ z) z = false := by
  obtain ⟨hx, hy, hz, hu, hw, hp, hq, -, gx, gy, gz, -, gyz, gyu, gzu, gyv, gzv, gxp, gxq,
    gyw, guw, gud, gvd, gwd, gpa, gqa, gvb, gwb, gzb, gdb⟩ := H
  apply Bool.eq_false_iff.mpr
  intro ht
  have hx' := mem_special hx gx
  have hz' := mem_special hz gz
  have hy' := mem_special hy gy
  have hh : special.any (fun j ↦ trace 242 j (y ^^^ z) z) = true :=
    List.any_eq_true.mpr ⟨x, hx', ht⟩
  have e₁ := List.all_eq_true.mp (List.all_eq_true.mp search_all y hy') z hz'
  simp only [gyz, hh, Bool.not_true, Bool.false_or] at e₁
  have e₂ := List.all_eq_true.mp e₁ u (mem_both hu gyu gzu)
  simp only [gyv, gzv, Bool.and_self, Bool.not_true, Bool.false_or] at e₂
  have e₃ := List.all_eq_true.mp e₂ x hx'
  simp only [ht, Bool.not_true, Bool.false_or] at e₃
  have e₄ := List.all_eq_true.mp (List.all_eq_true.mp e₃ p (mem_partners hp gxp))
    w (mem_fourth hp hw gyw guw gvd)
  simp only [gud, gvd, gwd, Bool.and_self, Bool.not_true, Bool.false_or] at e₄
  have e₅ := List.all_eq_true.mp e₄ q (mem_partners hq gxq)
  simp only [last, gpa, gqa, gvb, gwb, gzb, gdb, Bool.and_self, Bool.not_true] at e₅
  contradiction

private theorem sums_eq (x h : ℕ) : x ^^^ (x ^^^ h) = h := by
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

/-- Every compatible assignment has even sum of diagonal minors. -/
theorem even_trace (H : Fits h x y z u w p q) : trace h x (y ^^^ z) z = false := by
  by_cases he : h = 242
  · exact he ▸ special_trace (he ▸ H)
  obtain ⟨hx, hy, hz, -, -, -, -, hh, gx, -, gz, gy, -⟩ := H
  have hyz := xor_lt hy hz
  by_cases ht : h = 240 ∨ h = 246
  · have off {a : ℕ} (ha : a < 256) (ga : good a (a ^^^ h)) :=
      heptagon ha (xor_lt ha hh) ga (by rw [sums_eq]; exact ht)
    obtain ⟨x₂, x₃⟩ := off hx gx
    have y₂ := (off hyz gy).1
    have z₃ := (off hz gz).2
    simp only [trace, x₂, x₃, y₂, z₃, Bool.xor_self, Bool.and_false]
  have off {a : ℕ} (ha : a < 256) (ga : good a (a ^^^ h)) :
      first a (a ^^^ h) = false := by
    apply Bool.eq_false_iff.mpr
    intro hf
    have h' := pentagon ha (xor_lt ha hh) ga hf
    rw [sums_eq] at h'
    exact ht (h'.imp_right (fun r ↦ r.resolve_left he))
  simp only [trace, off hx gx, off hyz gy, off hz gz, Bool.false_and, Bool.xor_self]

end TopologyByExample.PolygonCover.Rows
