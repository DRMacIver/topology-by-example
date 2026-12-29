/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Rim
public import Mathlib.Data.Pi.Interval
import Mathlib.Tactic.Choose
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exactness on the rim

The octahedral nerve glues the potentials on the six slabs. The
necessary overlaps are themselves boxes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Set

variable {r n : ℤ}

instance (r n : ℤ) : Finite (Point r n) := by
  have h : rim r n = ⋃ s, Icc (lo r n s) (hi r n s) := by
    ext x
    exact mem_iUnion.symm
  exact Set.finite_coe_iff.mpr (h ▸ finite_iUnion (fun _ ↦ finite_Icc ..))

private def lift (x : Point r n) (s : SlabLabel) (p : Site) : Point r n :=
  if hp : p ∈ Icc (lo r n s) (hi r n s) then ⟨p, s, hp⟩ else x

private theorem lift_eq (x : Point r n) {s : SlabLabel} {p : Site}
    (hp : p ∈ Icc (lo r n s) (hi r n s)) : (lift x s p).val = p := by
  simp only [lift, hp, ↓reduceDIte]

private theorem lift_edge (x : Point r n) {s : SlabLabel} {p q : Site}
    (hp : p ∈ Icc (lo r n s) (hi r n s)) (hq : q ∈ Icc (lo r n s) (hi r n s))
    (h : Near p q) : (grid r n).edge (lift x s p) (lift x s q) :=
  ⟨by rw [lift_eq x hp, lift_eq x hq]; exact h, s, by
    change _ ∈ Icc ..; rwa [lift_eq x hp], by change _ ∈ Icc ..; rwa [lift_eq x hq]⟩

theorem joint (i j : SlabLabel) (x : Point r n) (hx : x ∈ slab r n i ∩ slab r n j)
    (y : Point r n) (hy : y ∈ slab r n i ∩ slab r n j) :
    Relation.ReflTransGen
      (fun u v ↦ u ∈ slab r n i ∩ slab r n j ∧ v ∈ slab r n i ∩ slab r n j ∧
        (grid r n).edge u v) x y := by
  let B := Icc (lo r n i ⊔ lo r n j) (hi r n i ⊓ hi r n j)
  have e : B = Icc (lo r n i) (hi r n i) ∩ Icc (lo r n j) (hi r n j) := by
    ext z
    simp only [B, mem_Icc, mem_inter_iff, sup_le_iff, le_inf_iff]
    tauto
  have hb (p : Site) (hp : p ∈ B) : lift x i p ∈ slab r n i ∩ slab r n j := by
    rw [e] at hp
    change (lift x i p).val ∈ Icc (lo r n i) (hi r n i) ∩ Icc (lo r n j) (hi r n j)
    rw [lift_eq x hp.1]
    exact hp
  have hm (p : Site) (hp : p ∈ B) : p ∈ Icc (lo r n i) (hi r n i) := by
    rw [e] at hp
    exact hp.1
  have hxx : x.val ∈ B := by rw [e]; exact hx
  have hyy : y.val ∈ B := by rw [e]; exact hy
  have h := box_path
    (r := fun u v ↦ u ∈ slab r n i ∩ slab r n j ∧ v ∈ slab r n i ∩ slab r n j ∧
      (grid r n).edge u v) (f := lift x i)
    (fun p hp q hq h ↦ ⟨hb p hp, hb q hq,
      lift_edge x (hm p hp) (hm q hq) h⟩)
    (fun _ _ h ↦ ⟨h.2.1, h.1, (grid ..).symm h.2.2⟩) hxx hyy
  rwa [show lift x i x.val = x from Subtype.ext (lift_eq x hx.1),
    show lift x i y.val = y from Subtype.ext (lift_eq x hy.1)] at h

theorem joined (hr : 0 < r) (hn : r ≤ n) : (grid r n).Joined := by
  apply (patches hr hn).joined Octahedron.join
  intro i x hx y hy
  induction joint i i x ⟨hx, hx⟩ y ⟨hy, hy⟩ with
  | refl => exact .refl
  | tail _ h ih => exact (ih h.1.1).tail h.2.2

theorem split (hr : 0 < r) (hn : r ≤ n) : (grid r n).Splits := by
  intro c hc
  obtain ⟨x, -, -, -⟩ := triangle hr hn (octahedron.refl (0, true))
    (octahedron.refl _) (octahedron.refl _)
  choose p hp using fun s ↦ box_potential (f := lift x s) hc
    (fun _ hx _ hy h ↦ lift_edge x hx hy h)
  refine (patches hr hn).exact_of_paths Octahedron.split (fun i y ↦ p i y.val)
    (fun i y z hy hz he ↦ ?_) joint
  have h := hp i y.val hy z.val hz he.1
  rwa [show lift x i y.val = y from Subtype.ext (lift_eq x hy),
    show lift x i z.val = z from Subtype.ext (lift_eq x hz)] at h

assert_standard_axioms split

end TopologyByExample.FixedPointIndex.Cubical.Rim
