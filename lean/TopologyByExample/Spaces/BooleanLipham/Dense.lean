/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Seed
import TopologyByExample.Spaces.BiconnectedGroups.Example

/-!
# The countable dense subgroup

Adapted from Deklan Webster's seed density argument in `BiconnectedGroups`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

/-- A seed fulfilling all monochromatic trace and density conditions. -/
theorem seed_exists [IsTopologicalAddGroup X] [T1Space X] [SecondCountableTopology X]
    (w : Wall f) :
    ∃ (d : ℕ → Coordinate → X) (m : Coordinate → ℕ), DenseRange d ∧
      Trace f d (AddSubgroup.closure (range d)) ∧ WallDense f d m := by
  classical
  obtain ⟨m, c, tag, htag, hcol⟩ := choose_levels
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis X
  obtain ⟨W, hw, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : X)) isOpen_univ
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  have hsmall {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
      ∃ j, x ∈ b j ∧ b j ⊆ U := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨j, hj⟩
  let U (i : Coordinate) (n : ℕ) := b (tag n i)
  let E (i : Coordinate) := {n | (n ∈ i.1 ↔ c i) ∧ ∃ p ∈ U i n, f p = 0}
  have ho (i : Coordinate) (n : ℕ) : IsOpen (U i n) := hb.isOpen (mem_range_self _)
  have hp (i : Coordinate) (n : ℕ) : ∃ p ∈ U i n, n ∈ E i → f p = 0 := by
    by_cases hn : n ∈ E i
    · obtain ⟨p, hu, hz⟩ := hn.2
      exact ⟨p, hu, fun _ ↦ hz⟩
    · have hne : (U i n).Nonempty := ne_empty_iff_nonempty.mp fun h' ↦ he ⟨_, h'⟩
      obtain ⟨p, hu⟩ := hne
      exact ⟨p, hu, fun h' ↦ (hn h').elim⟩
  choose v hv hvz hspan using fun i ↦ seed_coordinate w (E i) (U i) (ho i) (hp i)
  let d (n : ℕ) (i : Coordinate) := v i n
  have hd (n : ℕ) (i : Coordinate) {j : ℕ} (hj : tag n i = j) : d n i ∈ b j :=
    hj ▸ (show d n i ∈ b (tag n i) from hv i n)
  refine ⟨d, m, ?_, ?_, ?_⟩
  · rw [DenseRange, dense_iff_inter_open]
    rintro V hV ⟨x, hx⟩
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV x hx
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    obtain ⟨n, hn⟩ := htag F t
    exact ⟨d n, hsub fun j hj ↦ (ht j hj).2 (hd _ _ (hn j hj)), mem_range_self _⟩
  · intro i
    refine ⟨c i, fun x hx hx' ↦ ?_⟩
    obtain ⟨n, hn, heq⟩ := hspan i d i (fun _ ↦ rfl) x hx hx'
    exact ⟨n, heq, hn.1⟩
  · rintro i J hi hJ O hO ⟨p, hp, hp'⟩ V hV ⟨z, hz⟩
    obtain ⟨k, hk, hk'⟩ := hsmall hp hO
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV z hz
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    let s (j : Coordinate) := if hj : j ∈ J then t ⟨j, hj⟩ else k
    let A := insert i (F.image Subtype.val)
    have hA : ∀ j ∈ A, m i ≤ m j := by
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact le_rfl
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hj
      exact hJ _ x.prop
    obtain ⟨n, hn, hn'⟩ := hcol i A hA s
    have hni : tag n i = k := by simpa [s, hi] using hn' i (Finset.mem_insert_self _ _)
    have hE : n ∈ E i :=
      ⟨hn, p, show p ∈ b (tag n i) from hni.symm ▸ hk, hp'⟩
    refine ⟨n, hk' (hd n i hni), hvz i n hE, hsub fun j hj ↦ ?_⟩
    refine (ht j hj).2 (hd n j.val ?_)
    simpa [s, j.prop] using
      hn' j.val (Finset.mem_insert_of_mem (Finset.mem_image_of_mem Subtype.val hj))

end TopologyByExample.BooleanLipham
