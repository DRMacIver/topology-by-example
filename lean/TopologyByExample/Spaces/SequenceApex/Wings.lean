/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Image
public import TopologyByExample.Theorems.SequenceApex.Collapse

/-!
# A countable partition of the puncture and its partial collapses

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Space

/-- Fix a missing label. -/
def absent : Label := denseSeq Label 0

/-- A first disagreement with the missing label. -/
def wing (n : ℕ) : Set Label :=
  {q | q n ≠ absent n ∧ ∀ m < n, q m = absent m}

theorem wing_open (n : ℕ) : IsOpen (wing n) := by
  have ho (m : ℕ) : IsOpen {q : Label | q m = absent m} := by
    change IsOpen ((fun q : Label ↦ q m) ⁻¹' {absent m})
    exact (isOpen_discrete _).preimage (continuous_apply m)
  have hc : IsOpen {q : Label | q n ≠ absent n} :=
    isOpen_compl_singleton.preimage (continuous_apply n)
  rw [show wing n = {q : Label | q n ≠ absent n} ∩
      ⋂ m ∈ Iio n, {q : Label | q m = absent m} by ext; simp [wing]]
  exact hc.inter ((finite_Iio n).isOpen_biInter fun i _ ↦ ho i)

theorem wing_nonempty (n : ℕ) : (wing n).Nonempty := by
  obtain ⟨z, hz⟩ := exists_ne (absent n)
  refine ⟨update absent n z, ?_, fun m hm ↦ update_of_ne hm.ne _ _⟩
  simpa using hz

theorem wing_unique {m n : ℕ} {q : Label} (hm : q ∈ wing m) (hn : q ∈ wing n) : m = n :=
  le_antisymm (le_of_not_gt fun h ↦ hn.1 (hm.2 n h))
    (le_of_not_gt fun h ↦ hm.1 (hn.2 m h))

theorem wing_covers (i : Index) : ∃ n, label i ∈ wing n := by
  classical
  have hn : label i ≠ absent := fun he ↦ (entry i).fresh ⟨0, he.symm⟩
  have h : ∃ n, label i n ≠ absent n := not_forall.mp fun hu ↦ hn (funext hu)
  exact ⟨Nat.find h, Nat.find_spec h, fun m hm ↦ not_not.mp (Nat.find_min h hm)⟩

/-- Any union of the corresponding sets in the puncture. -/
def part (S : Set ℕ) : Set Space := j ⁻¹' (e '' (Prod.fst ⁻¹' ⋃ n ∈ S, wing n))

theorem node_mem {i : Index} {S : Set ℕ} :
    node i ∈ part S ↔ ∃ n ∈ S, label i ∈ wing n := by
  change e (entry i).point ∈ e '' _ ↔ _
  rw [e_open.injective.mem_set_image]
  change label i ∈ ⋃ n ∈ S, wing n ↔ _
  simp only [mem_iUnion, exists_prop]

theorem apex_not (S : Set ℕ) : apex ∉ part S := by
  rintro ⟨b, _, he⟩
  exact e_ne b he.symm

theorem part_open (S : Set ℕ) : IsOpen (part S) := by
  have ho : IsOpen (⋃ n ∈ S, wing n) := isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ wing_open n
  exact (e_open.isOpenMap _ (ho.preimage continuous_fst)).preimage trace.continuous

theorem part_sector (S : Set ℕ) : Sector apex (part S) := by
  refine ⟨apex_not S, part_open S, isOpen_compl_iff.mp ?_⟩
  have he : (insert apex (part S))ᶜ = part Sᶜ := by
    ext x
    cases x with
    | apex => simp [apex_not]
    | node i =>
      obtain ⟨n, hn⟩ := wing_covers i
      have hmem (T : Set ℕ) : node i ∈ part T ↔ n ∈ T := by
        rw [node_mem]
        exact ⟨fun ⟨m, hm, hm'⟩ ↦ wing_unique hm' hn ▸ hm, fun h ↦ ⟨_, h, hn⟩⟩
      simp [hmem]
  exact he.symm ▸ part_open _

theorem part_detect (n : ℕ) : ∃ x : Space, x ≠ apex ∧ ∀ S, x ∈ part S ↔ n ∈ S := by
  obtain ⟨i, _, h⟩ := horizontal (wing_open n) (wing_nonempty n) 0
  refine ⟨node (i 0), by simp, fun S ↦ ?_⟩
  rw [node_mem]
  exact ⟨fun ⟨m, hm, hm'⟩ ↦ wing_unique hm' (h 0).1 ▸ hm, fun hn ↦ ⟨_, hn, (h 0).1⟩⟩

end TopologyByExample.SequenceApex
