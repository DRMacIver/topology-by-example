/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeControl
public import TopologyByExample.Spaces.HeRaw

/-!
# The ordered space of valid codes

We retain the blocks satisfying the order and trace conditions of
Zhengmao He's *A locally compact dcpo is not Scott sober*. To prove directed
completeness we need only check the directed subsets within each block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- A set of letters bounds the marker of the given point at the indicated coordinate. -/
def Bounds (i : Coord) (S : Finset (Letter i.2.2)) (x : Raw) : Prop :=
  x.ht = i.1 → Γ x.rk i.2.1 i.2.2 ⊆ S

/-- The axioms imposed at a code. The last one suffices for directed
completeness by restricting to the part above an element of minimal rank. -/
structure Good (x : Raw) : Prop where
  refl : x ∈ x.up
  anti : ∀ y ∈ x.up, x ∈ y.up → x = y
  trans : ∀ y ∈ x.up, y.up ⊆ x.up
  rank : ∀ y ∈ x.up, y.rk ≤ x.rk
  height : ∀ y ∈ x.up, x.ht ≤ y.ht
  trace : ∀ i : Coord, ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧ ∀ y ∈ x.up, Bounds i S y
  sup : ∀ D : Set Raw, D.Nonempty → (∀ y ∈ D, y ∈ x.up ∧ y.rk = x.rk) →
    DirectedOn (fun y z ↦ z ∈ y.up) D →
    ∃ z, (∀ y ∈ D, z ∈ y.up) ∧ (∀ w, (∀ y ∈ D, w ∈ y.up) → w ∈ z.up) ∧
      ∀ t < z.ht, ∃ y ∈ D, t < y.ht

/-- An admissible code and its upper bounds obey all the axioms. -/
def Safe (x : Raw) : Prop := Good x ∧ ∀ y ∈ x.up, Good y

theorem Safe.above {x y : Raw} (h : Safe x) (hy : y ∈ x.up) : Safe y :=
  ⟨h.2 y hy, fun _ hz ↦ h.2 _ (h.1.trans y hy hz)⟩

end TopologyByExample.He

namespace TopologyByExample

open He

/-- A point of the locally compact non-sober dcpo. -/
@[ext] structure HeDcpo where
  /-- Code in the hierarchy. -/
  raw : Raw
  /-- Validity is required throughout its upper cone. -/
  safe : Safe raw

namespace HeDcpo

/-- The rational height. -/
def ht (x : HeDcpo) := x.raw.ht

/-- The ordinal rank. -/
def rk (x : HeDcpo) := x.raw.rk

instance : PartialOrder HeDcpo where
  le x y := y.raw ∈ x.raw.up
  le_refl x := x.safe.1.refl
  le_antisymm x y h g := HeDcpo.ext (x.safe.1.anti y.raw h g)
  le_trans x y z h g := x.safe.1.trans y.raw h g

theorem rk_anti {x y : HeDcpo} (h : x ≤ y) : y.rk ≤ x.rk := x.safe.1.rank _ h

theorem ht_mono {x y : HeDcpo} (h : x ≤ y) : x.ht ≤ y.ht := x.safe.1.height _ h

/-- The trace bound on the whole upper cone. -/
theorem cone (x : HeDcpo) (i : Coord) : ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u x.ht) (weight i) ∧
    ∀ y ≥ x, y.ht = i.1 → Γ y.rk i.2.1 i.2.2 ⊆ S := by
  obtain ⟨S,hs,hb⟩ := x.safe.1.trace i
  exact ⟨S,hs,fun _ hy ↦ hb _ hy⟩

/-- Every directed subset has a supremum with height the supremum of the heights. -/
theorem complete (D : Set HeDcpo) (hne : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) :
    ∃ z, IsLUB D z ∧ ∀ t < z.ht, ∃ y ∈ D, t < y.ht := by
  obtain ⟨_,⟨x,hx,rfl⟩,hm⟩ := wellFounded_lt.has_min (rk '' D) (hne.image rk)
  let E := D ∩ Ici x
  have cofinal (y) (hy : y ∈ D) : ∃ z ∈ E, y ≤ z := by
    obtain ⟨z,hz,hyz,hxz⟩ := hd y hy x hx
    exact ⟨z,⟨hz,hxz⟩,hyz⟩
  have hxe : x ∈ E := ⟨hx,le_refl x⟩
  have he : ∀ y ∈ raw '' E, y ∈ x.raw.up ∧ y.rk = x.raw.rk := by
    rintro _ ⟨y,hy,rfl⟩
    exact ⟨hy.2, (rk_anti hy.2).antisymm (le_of_not_gt (hm _ (mem_image_of_mem _ hy.1)))⟩
  have hh : DirectedOn (fun y z : Raw ↦ z ∈ y.up) (raw '' E) := by
    rintro _ ⟨y,hy,rfl⟩ _ ⟨z,hz,rfl⟩
    obtain ⟨w,hw,hyw,hzw⟩ := hd y hy.1 z hz.1
    exact ⟨_, mem_image_of_mem raw (show w ∈ E from ⟨hw,le_trans hy.2 hyw⟩), hyw, hzw⟩
  obtain ⟨z,hz,hu,ht⟩ := x.safe.1.sup _ ((show E.Nonempty from ⟨x,hxe⟩).image raw) he hh
  let p : HeDcpo := ⟨z, x.safe.above (hz _ (mem_image_of_mem _ hxe))⟩
  refine ⟨p,⟨?_,?_⟩,fun t h ↦ ?_⟩
  · intro y hy
    obtain ⟨w,hw,hyw⟩ := cofinal y hy
    exact hyw.trans (hz _ (mem_image_of_mem _ hw))
  · intro w hw
    exact hu w.raw (by rintro _ ⟨y,hy,rfl⟩; exact hw hy.1)
  · obtain ⟨_,⟨y,hy,rfl⟩,hh⟩ := ht t h
    exact ⟨y,hy.1,hh⟩

end HeDcpo

end TopologyByExample
