/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Euler
public import TopologyByExample.Theorems.MaltsevCompact.K.Cyclic

/-!
# Vanishing on a proper subframe

Introduce a second cyclic action on both the frame directions and their
ambient space, calculate with Euler factors, then forget this action.
The ordinary restriction vanishes for classes annihilated by seven.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame.Restricts

variable {χ : G →* Circle} {j n : ℕ} {F : Frame X χ j n} {a b : K₀ X}

theorem vanish [Finite G] (h : F.Restricts 1 a b) (ho : ScalarOrder χ n)
    (hj : j < n) (ha : 7 • a = 0) : b = 0 := by
  let m := 7 ^ n
  have hm : n < m := Nat.lt_pow_self (by decide : 1 < 7)
  let : NeZero m := ⟨(Nat.zero_lt_of_lt hm).ne'⟩
  let p := MonoidHom.fst G (Cyc m)
  let i := MonoidHom.inl G (Cyc m)
  obtain ⟨d,hd⟩ := Restricts.exists_class (F.change p) (Cyc.aux G m) (K.change p a)
  have h7 : 7 • K.change p a = 0 := by rw [← map_nsmul, ha, map_zero]
  have hd7 : 7 • d = 0 := by
    have e := hd.nsmul 7
    rw [h7] at e
    exact e.zero
  have hz : K.change i d = 0 := hd.forget (Cyc.fibre X m) Cyc.spectrum Cyc.aux_pow
    (ho.comp p) hj hm h7 hd7
  have he := hd.change_group i
  have hi : (Cyc.aux G m).comp i = 1 := Cyc.aux_left
  have hc : K.change i (K.change p a) = a := by
    rw [change_comp]
    exact change_id a
  rw [hi, hc, hz] at he
  exact h.unique he

end Frame.Restricts

end TopologyByExample.MaltsevCompact.K
