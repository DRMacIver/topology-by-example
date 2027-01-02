/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Fusion

/-!
# Finite restrictions on a colouring of an arbitrary set

The entry at position `n` can now vary with the witness. We keep track of finitely
many coordinates whose colour cannot be prescribed in advance. The sets of parameters
need not be closed. We shall use clopen tests on parameters to control the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity
namespace Variable

variable {ι : Type*} {d : ℕ → (ℕ → ℕ) → ι} {b : Bool}

/-- All colourings admitting a monochromatic list with parameter in `P`. -/
def masks (d : ℕ → (ℕ → ℕ) → ι) (b : Bool) (P : Set (ℕ → ℕ)) : Set (ι → Bool) :=
  {c | ∃ z ∈ P, ∀ n, c (d n z) = b}

/-- Removing all lists meeting the forbidden set. -/
def avoid (d : ℕ → (ℕ → ℕ) → ι) (P : Set (ℕ → ℕ)) (H : Set ι) : Set (ℕ → ℕ) :=
  {z ∈ P | ∀ n, d n z ∉ H}

/-- A positive family stays positive on avoiding a finite set away from the pins. -/
structure Node (d : ℕ → (ℕ → ℕ) → ι) (b : Bool) where
  /-- The remaining parameters. -/
  params : Set (ℕ → ℕ)
  /-- Finitely many exceptions to the avoidance property. -/
  pins : Set ι
  /-- Finiteness of the exceptions. -/
  finite : pins.Finite
  /-- The avoidance property. -/
  rich : ∀ H : Set ι, H.Finite → Disjoint pins H → ¬IsMeagre (masks d b (avoid d params H))

theorem masks_mono {P Q : Set (ℕ → ℕ)} (hp : P ⊆ Q) : masks d b P ⊆ masks d b Q := by
  rintro c ⟨z, h, e⟩
  exact ⟨z, hp h, e⟩

/-- A finite cylinder with everywhere nonmeagre intersection supplies the pins.
Pins unused by all parameters can be left out. -/
theorem node_of_positive {P : Set (ℕ → ℕ)} (hp : ¬IsMeagre (masks d b P)) :
    ∃ a : Node d b, a.params = P ∧ ∀ i ∈ a.pins, ∃ z ∈ P, ∃ n, d n z = i := by
  classical
  have hex : ∃ O : Set (ι → Bool), IsOpen O ∧ O.Nonempty ∧
      ∀ U ⊆ O, IsOpen U → U.Nonempty → ¬IsMeagre (U ∩ masks d b P) := by
    by_contra! hn
    exact hp (isMeagre_of_locally hn)
  obtain ⟨O, ho, ⟨c, hc⟩, hr⟩ := hex
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp ho c hc
  let F := {i ∈ (I : Set ι) | ∃ z ∈ P, ∃ n, d n z = i}
  have hf : F.Finite := I.finite_toSet.subset fun _ h ↦ h.1
  suffices h : ∀ H : Set ι, H.Finite → Disjoint F H →
      ¬IsMeagre (masks d b (avoid d P H)) from
    ⟨⟨P, F, hf, h⟩, rfl, fun i hi ↦ hi.2⟩
  intro H hH he
  let U := O ∩ (H \ (I : Set ι)).pi (fun _ ↦ {(!b)})
  have hu' : IsOpen U := ho.inter (isOpen_set_pi hH.sdiff
    fun _ _ ↦ isOpen_discrete _)
  have hne : U.Nonempty := by
    refine ⟨fun i ↦ if i ∈ I then c i else !b, hsub ?_, ?_⟩
    · intro i hi
      simpa only [ite_eq_left (Finset.mem_coe.mp hi)] using (hu i hi).2
    · intro i hi
      exact ite_eq_right hi.2
  intro hm
  apply hr U inter_subset_left hu' hne (hm.mono ?_)
  rintro c' ⟨hc', z, hz, hc''⟩
  refine ⟨z, ⟨hz, fun n h ↦ ?_⟩, hc''⟩
  have hn : d n z ∉ (I : Set ι) := fun h' ↦
    disjoint_left.mp he ⟨h', z, hz, n, rfl⟩ h
  have hbit : c' (d n z) = !b := hc'.2 _ ⟨h, hn⟩
  exact (Bool.not_eq_self _).mp (hbit.symm.trans (hc'' n))

theorem Node.positive (a : Node d b) : ¬IsMeagre (masks d b a.params) :=
  fun h ↦ a.rich ∅ finite_empty (disjoint_empty _) (h.mono (masks_mono fun _ h' ↦ h'.1))

theorem Node.nonempty (a : Node d b) : a.params.Nonempty := by
  obtain ⟨_, z, h, -⟩ := nonempty_of_not_isMeagre a.positive
  exact ⟨z, h⟩

/-- Countable refinement of the parameter cover is enough to preserve positivity. -/
theorem positive_open_cover {P : Set (ℕ → ℕ)} (hp : ¬IsMeagre (masks d b P))
    {α : Type*} (U : α → Set (ℕ → ℕ)) (ho : ∀ t, IsOpen (U t))
    (hcov : P ⊆ ⋃ t, U t) : ∃ t, ¬IsMeagre (masks d b (P ∩ U t)) := by
  obtain ⟨I, hi, he⟩ := TopologicalSpace.isOpen_iUnion_countable U ho
  rw [← he] at hcov
  have h : ¬IsMeagre (⋃ t ∈ I, masks d b (P ∩ U t)) := by
    intro hm
    apply hp (hm.mono ?_)
    rintro c ⟨z, hz, h⟩
    obtain ⟨t, ht, h'⟩ := mem_iUnion₂.mp (hcov hz)
    exact mem_iUnion₂.mpr ⟨t, ht, z, ⟨hz, h'⟩, h⟩
  obtain ⟨t, -, ht⟩ := exists_of_not_isMeagre_biUnion hi h
  exact ⟨t, ht⟩

/-- Pass to a cylinder of any required length. -/
theorem Node.shorten (a : Node d b) (n : ℕ) (H : Set ι) (hh : H.Finite)
    (ha : Disjoint a.pins H) :
    ∃ c : Node d b, c.params ⊆ a.params ∧ Disjoint c.pins H ∧
      ∃ z, c.params ⊆ cylinder z n := by
  obtain ⟨z, hz⟩ := positive_open_cover (a.rich H hh ha)
    (fun z ↦ cylinder z n) (fun z ↦ isOpen_cylinder _ z n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_cylinder _ _⟩)
  obtain ⟨c, he, hc⟩ := node_of_positive hz
  refine ⟨c, ?_, disjoint_left.mpr ?_, z, ?_⟩
  · rw [he]
    exact fun _ h ↦ h.1.1
  · intro i hi h
    obtain ⟨t, ht, k, rfl⟩ := hc i hi
    exact ht.1.2 k h
  · rw [he]
    exact inter_subset_right

end Variable
end TopologyByExample.LiphamComplexity
