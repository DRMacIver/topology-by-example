/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Carrier
import Mathlib.Tactic.NormNum

/-!
# Assigning the ports to cells

A junction belongs to its first leaf's right port. All other points used by a
route belong to the cell of the unique centre of their half block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {X D : Type} [Countable D]

/-- Coordinates inside a half block. -/
def ray (e : D × Bool) (t : ℝ) : Carrier X D := north (block e t)

/-- The point where the two sides of a connector join. -/
def joint (q : D × D) : Carrier X D := south (block q 0)

theorem ray_chart (G : X → Filter (Carrier X D)) (e : D × Bool) (t : ℝ) :
    map (ray e) (𝓝 t) = atlas G (ray e t) := by
  change map (north ∘ block e) (𝓝 t) = _
  rw [← map_map, (block_embedding e).map_nhds_eq, north_chart G]
  rfl

theorem joint_eq {q r : D × D} (h : joint q = (joint r : Carrier X D)) : q = r :=
  (block_eq (i := q) (j := r) (x := 0) (y := 0) (by norm_num) (by norm_num)
    (south_injective h)).1

theorem ray_eq {e f : D × Bool} {s t : ℝ} (hs : s ∈ Ioo (0 : ℝ) 4)
    (ht : t ∈ Ioo (0 : ℝ) 4) (h : ray e s = (ray f t : Carrier X D)) : e = f ∧ s = t := by
  have hh : Ioo (0 : ℝ) 4 ⊆ Ioo (-2 : ℝ) 5 := Ioo_subset_Ioo (by norm_num) (by norm_num)
  exact block_eq (hh hs) (hh ht) (north_injective h)

theorem ray_hub (x : X) (e : D × Bool) (t : ℝ) : ray e t ≠ hub x := by
  intro h
  cases h

theorem joint_hub (x : X) (q : D × D) : joint q ≠ hub x := by
  rw [joint, south_free (zero_not_entry q)]
  intro h
  cases h

theorem ray_joint (e : D × Bool) (t : ℝ) (q : D × D) : (ray e t : Carrier X D) ≠ joint q := by
  rw [joint, south_free (zero_not_entry q)]
  intro h
  cases h

/-- Each junction is assigned to the right-hand port of its first leaf. -/
def segment (e : D × Bool) (I : Set ℝ) : Set (Carrier X D) :=
  (ray e '' I) ∪ {y | e.2 = true ∧ ∃ j, y = joint (e.1, j)}

theorem segment_mono (e : D × Bool) {I J : Set ℝ} (h : I ⊆ J) :
    (segment e I : Set (Carrier X D)) ⊆ segment e J :=
  union_subset_union (image_mono h) Subset.rfl

theorem hub_not_segment (x : X) (e : D × Bool) (I : Set ℝ) : hub x ∉ segment e I := by
  rintro (⟨t, _, h⟩ | ⟨-, j, h⟩)
  · exact ray_hub _ _ _ h
  exact joint_hub _ _ h.symm

theorem segment_eq {e f : D × Bool} {y : Carrier X D}
    (he : y ∈ segment e (Ioo 0 4)) (hf : y ∈ segment f (Ioo 0 4)) : e = f := by
  rcases he with ⟨s, hs, rfl⟩ | ⟨he, j, rfl⟩
  · rcases hf with ⟨t, ht, h⟩ | ⟨-, k, h⟩
    · exact (ray_eq ht hs h).1.symm
    exact (ray_joint _ _ _ h).elim
  rcases hf with ⟨t, -, h⟩ | ⟨hf, k, h⟩
  · exact (ray_joint _ _ _ h).elim
  exact Prod.ext (congrArg (fun q : D × D ↦ q.1) (joint_eq h)) (he.trans hf.symm)

theorem full {e : D × Bool} {y : Carrier X D}
    (hy : y ∈ segment e (Ico 1 4)) : y ∈ segment e (Ioo 0 4) :=
  segment_mono (I := Ico 1 4) (J := Ioo 0 4) e (fun _ h ↦ ⟨zero_lt_one.trans_le h.1, h.2⟩) hy

variable {L : Set X} [Countable L]

/-- A centre together with its two half blocks if it is a leaf. -/
def cell (L : Set X) [Countable L] (x : X) : Set (Carrier X L) :=
  {hub x} ∪ {y | ∃ i : L, i.val = x ∧ ∃ b, y ∈ segment (i, b) (Ioo 0 4)}

theorem cell_eq {x x' : X} {y : Carrier X L} (hx : y ∈ cell L x) (hx' : y ∈ cell L x') :
    x = x' := by
  rcases hx with rfl | ⟨i, rfl, b, h⟩
  · rcases hx' with he | ⟨j, -, c, hc⟩
    · exact Sum.inl.inj he
    exact (hub_not_segment _ _ _ hc).elim
  rcases hx' with rfl | ⟨j, rfl, c, hc⟩
  · exact (hub_not_segment _ _ _ h).elim
  exact congrArg Subtype.val (congrArg Prod.fst (segment_eq h hc))

/-- The two marked ports at the leaves of an arbitrary scattered basis. -/
def ports (L : Set X) [Countable L] : Ports (Carrier X L) L where
  centre := hub
  cell := cell L
  owns _ := Or.inl rfl
  unique := cell_eq
  port i b := segment (i, b) (Ico 1 4)
  mark i b := ray (i, b) 1
  inside i b _ hy := Or.inr ⟨i, rfl, b, full hy⟩
  separate i b := by
    rw [disjoint_left]
    intro y ha hb
    have h : b = !b := congrArg Prod.snd (segment_eq (full ha) (full hb))
    cases b <;> contradiction
  marked i b := Or.inl ⟨1, by norm_num, rfl⟩
  inner i b := map (ray (i, b)) (𝓝[≤] 1)
  outer i b := map (ray (i, b)) (𝓝[≥] 1)

theorem port_filter (G : X → Filter (Carrier X L)) (i : L) (b : Bool) :
    (ports L).inner i b ⊔ (ports L).outer i b = atlas G ((ports L).mark i b) := by
  change map (ray (i, b)) _ ⊔ map (ray (i, b)) _ = _
  rw [← map_sup, nhdsLE_sup_nhdsGE, ray_chart G]
  rfl

end Circles

end TopologyByExample.HalfLineBridges
