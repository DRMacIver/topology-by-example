/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Surface
public import TopologyByExample.Spaces.Octagon.CircleDegree

/-!
# Homology of the three cuffs

In degrees zero and one the three oriented generators supply coordinates
on the homology of the disjoint union. The two attaching maps act by
summing the classes of the graph circuits and by winding around the
three core circles respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule
attribute [local instance] circle_path

namespace Cuffs

variable {n : ℕ}

/-- Image of one homology class on one cuff. -/
def onCuff (i : Fin 3) (x : H Turn n) : H Cuffs n :=
  hmap (summand (fun _ : Fin 3 ↦ Turn) i) n x

/-- A weighted triple of copies of a homology generator. -/
def triple (x : H Turn n) (a b c : ℤ) : H Cuffs n :=
  a • onCuff 0 x + (b • onCuff 1 x + c • onCuff 2 x)

theorem triple_eq (x : H Turn n) (a b c : ℤ) :
    triple x a b c = threeH (fun _ ↦ Turn) n (a • x, b • x, c • x) := by
  rw [threeH_apply, map_zsmul, map_zsmul, map_zsmul]
  rfl

theorem triple_span {x : H Turn n} (hx : Generator x) (z : H Cuffs n) :
    ∃ a b c : ℤ, triple x a b c = z := by
  obtain ⟨⟨u, v, w⟩, rfl⟩ := (threeH (fun _ ↦ Turn) n).surjective z
  obtain ⟨a, rfl⟩ := hx.2 u
  obtain ⟨b, rfl⟩ := hx.2 v
  obtain ⟨c, rfl⟩ := hx.2 w
  exact ⟨a, b, c, triple_eq x a b c⟩

theorem triple_zero {x : H Turn n} (hx : Generator x) {a b c : ℤ} :
    triple x a b c = 0 ↔ a = 0 ∧ b = 0 ∧ c = 0 := by
  constructor
  · rw [triple_eq, map_eq_zero_iff _ (threeH (fun _ ↦ Turn) n).injective]
    intro h
    exact ⟨hx.cancel (congrArg Prod.fst h), hx.cancel (congrArg (fun z ↦ z.2.1) h),
      hx.cancel (congrArg (fun z ↦ z.2.2) h)⟩
  rintro ⟨rfl, rfl, rfl⟩
  simp [triple]

theorem vanish (n : ℕ) : Subsingleton (H Cuffs (n + 2)) := by
  have := circle_vanish n
  exact (threeH (fun _ ↦ Turn) (n + 2)).surjective.subsingleton

theorem attach_cuff (i : Fin 3) (x : H Turn n) :
    hmap attach n (onCuff i x) = hmap (gamma i) n x := by
  rw [onCuff, ← hmap_comp]
  rfl

theorem attach_triple_zero (a b c : ℤ) :
    hmap attach 0 (triple (pointClass Turn) a b c) = (a + (b + c)) • pointClass Theta := by
  simp only [triple, map_add, map_zsmul, attach_cuff, point_map, add_zsmul]

theorem attach_triple_one (a b c : ℤ) :
    hmap attach 1 (triple epsilon a b c) = a • alpha 0 + (b • alpha 1 + c • alpha 2) := by
  simp only [triple, map_add, map_zsmul, attach_cuff, gamma_epsilon]

theorem attach_surjective : Surjective (hmap attach 1) := by
  intro z
  obtain ⟨a, b, rfl⟩ := alpha_span z
  exact ⟨triple epsilon a b 0, by rw [attach_triple_one, zero_zsmul, add_zero]⟩

end Cuffs

/-- Wind each of the three circles a prescribed number of times. -/
def powers (p : Fin 3 → ℕ) : C(Cuffs, Cuffs) := family fun i ↦ wind (p i)

namespace Cuffs

variable (p : Fin 3 → ℕ)

theorem powers_cuff (i : Fin 3) {n : ℕ} (x : H Turn n) :
    hmap (powers p) n (onCuff i x) = onCuff i (hmap (wind (p i)) n x) := by
  rw [onCuff, onCuff, ← hmap_comp, ← hmap_comp]
  rfl

theorem powers_zero (z : H Cuffs 0) : hmap (powers p) 0 z = z := by
  obtain ⟨a, b, c, rfl⟩ := triple_span (point_generator Turn) z
  simp only [triple, map_add, map_zsmul, powers_cuff, point_map]

theorem powers_one (a b c : ℤ) :
    hmap (powers p) 1 (triple epsilon a b c) =
      triple epsilon (a * p 0) (b * p 1) (c * p 2) := by
  simp only [triple, map_add, map_zsmul, powers_cuff, wind_epsilon]
  simp only [onCuff, map_zsmul, mul_zsmul]

theorem powers_injective (hp : ∀ i, 0 < p i) : Injective (hmap (powers p) 1) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨a, b, c, rfl⟩ := triple_span epsilon_generator z
  rw [powers_one, triple_zero epsilon_generator] at hz
  exact (triple_zero epsilon_generator).mpr
    ⟨(mul_eq_zero.mp hz.1).resolve_right (by exact_mod_cast (hp 0).ne'),
      (mul_eq_zero.mp hz.2.1).resolve_right (by exact_mod_cast (hp 1).ne'),
      (mul_eq_zero.mp hz.2.2).resolve_right (by exact_mod_cast (hp 2).ne')⟩

end Cuffs

end TopologyByExample.CWOctagon
