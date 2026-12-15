/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneTrace
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The chosen free ultrafilter on the natural numbers

The single-ultrafilter space and its square have the same character.
For the ultrafilter topology and its compact variant this cardinal also
measures local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

/-- The basis cardinality of the specific free ultrafilter on the naturals
used to construct the examples. -/
def hyperCharacter : Cardinal.{0} := ultraCharacter (hyperfilter ℕ)

theorem aleph_one_le_hyperCharacter : ℵ₁ ≤ hyperCharacter := by
  rw [aleph_one_le_iff, ← mk_nat]
  exact mk_lt_ultraCharacter _ fun A hA ↦ by
    rw [mk_nat, aleph0_le_mk_iff]
    exact Set.infinite_coe_iff.mpr fun hf ↦ hf.notMem_hyperfilter hA

theorem hyperCharacter_le_continuum : hyperCharacter ≤ 𝔠 := by
  simpa only [hyperCharacter, mk_nat, two_power_aleph0] using ultraCharacter_le (hyperfilter ℕ)

theorem aleph0_le_hyperCharacter : ℵ₀ ≤ hyperCharacter :=
  aleph0_lt_aleph_one.le.trans aleph_one_le_hyperCharacter

section Single

open SingleUltrafilter

theorem single_character : character (SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  let F := hyperfilter ℕ
  have ho (A : Set ℕ) (hA : A ∈ F) : IsOpen (insert (point F) (nat F '' A)) := by
    apply isOpen_iff.mpr
    intro _
    exact mem_of_superset hA fun n hn ↦ mem_insert_of_mem _ (mem_image_of_mem _ hn)
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace F (nat F) (point F)
    (fun _ h hx ↦ isOpen_iff.mp h hx) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    intro x
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · exact local_base_of_trace (p := F) le_rfl (fun _ h hx ↦ isOpen_iff.mp h hx) ho
    · exact ⟨{{nat F n}}, by simpa [F] using isOpen_singleton_nat (F := F) n,
        fun U _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
        (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
          aleph0_le_hyperCharacter⟩
  intro A hA
  refine ⟨_, ho A hA, mem_insert _ _, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, he⟩ := (mem_insert_iff.mp hn).resolve_left (nat_ne_point n)
  exact nat_injective he ▸ hm

theorem singleSquare_character : character (SingleUltrafilter (hyperfilter ℕ) ×
    SingleUltrafilter (hyperfilter ℕ)) = hyperCharacter := by
  have : Nonempty (SingleUltrafilter (hyperfilter ℕ)) := ⟨point _⟩
  rw [character_prod, single_character, max_self]

end Single

section Free

open UltrafilterTopology

theorem free_piCharacter :
    hyperCharacter ≤ piCharacter (UltrafilterTopology (hyperfilter ℕ)) := by
  let e := (equivNat (hyperfilter ℕ)).symm
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite e.injective
  · intro A hA
    apply isOpen_iff.mpr
    left
    exact mem_filter.mpr (mem_of_superset hA (subset_preimage_image _ _))
  exact fun _ ho hn _ ↦ mem_filter.mp (mem_filter_of_isOpen ho hn)

theorem free_character :
    character (UltrafilterTopology (hyperfilter ℕ)) ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  intro x
  let e := (equivNat (hyperfilter ℕ)).symm
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := e) le_rfl
    (fun _ ho hx ↦ mem_filter.mp (mem_filter_of_isOpen ho ⟨x, hx⟩)) ?_
  intro A hA
  exact isOpen_iff.mpr (Or.inl (mem_filter.mpr (mem_of_superset hA fun _ hn ↦
    mem_insert_of_mem _ (mem_image_of_mem _ hn))))

end Free

section Compact

open CompactUltrafilterTopology

private theorem open_nat (A : Set ℕ) (hA : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  refine isOpen_iff.mpr (Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩)
  rintro ⟨n, -, hn⟩
  exact (nat_ne_infty n hn).elim

theorem compactUltra_piCharacter : hyperCharacter ≤ piCharacter CompactUltrafilterTopology := by
  apply ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
  exact fun _ ho hn _ ↦ ((isOpen_iff.mp ho).resolve_left hn.ne_empty).1

theorem compactUltra_character : character CompactUltrafilterTopology ≤ hyperCharacter := by
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro ⟨_ | n⟩
  · refine local_base_of_cofinite aleph0_le_hyperCharacter ?_
    intro U hU hx
    have hf := ((isOpen_iff.mp hU).resolve_left ((nonempty_of_mem hx).ne_empty)).2 hx
    apply (hf.image nat).subset
    rintro ⟨_ | n⟩ hn
    · exact (hn hx).elim
    exact ⟨n, hn, rfl⟩
  refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
    (fun _ ho hx ↦ ((isOpen_iff.mp ho).resolve_left ((nonempty_of_mem hx).ne_empty)).1) ?_
  intro A hA
  change IsOpen (insert (nat n) _)
  rw [← image_insert_eq]
  exact open_nat _ (mem_of_superset hA (subset_insert _ _))

end Compact

assert_standard_axioms aleph_one_le_hyperCharacter
assert_standard_axioms hyperCharacter_le_continuum
assert_standard_axioms singleSquare_character
assert_standard_axioms compactUltra_piCharacter

end TopologyByExample.Cardinals.Standard
