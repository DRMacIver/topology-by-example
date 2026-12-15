/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A half compact extension of a free ultrafilter

At infinity a neighbourhood must contain almost all of a prescribed
set in addition to a filter member. Finite omissions cost only a
countable factor in the local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterHalfCompactExtension

private theorem open_nat (S : Set ℕ) (hs : S ∈ hyperfilter ℕ) : IsOpen (nat '' S) :=
  Or.inr ⟨mem_of_superset hs (subset_preimage_image _ _), by simp⟩

theorem ultraHalf_piCharacter : hyperCharacter ≤ piCharacter UltrafilterHalfCompactExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
    (fun _ ho hn _ ↦ (ho.resolve_left hn.ne_empty).1)

theorem ultraHalf_character : character UltrafilterHalfCompactExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  rw [character_le_iff hk]
  rintro (n | _)
  · refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
      (fun _ h hx ↦ (h.resolve_left (nonempty_of_mem hx).ne_empty).1) ?_
    intro S hs
    rw [← image_insert_eq]
    exact open_nat _ (mem_of_superset hs (subset_insert _ _))
  obtain ⟨C, hm, hr, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let V := fun p : C × Finset ℕ ↦ insert infty (nat '' (p.1.val ∪ (A \ ↑p.2)))
  refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    refine ⟨Or.inr ⟨mem_of_superset (hm _ p.1.property) (fun _ hn ↦ mem_insert_of_mem _
      (mem_image_of_mem _ (Or.inl hn))), fun _ ↦ p.2.finite_toSet.subset ?_⟩, mem_insert _ _⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn (mem_insert_of_mem _ (mem_image_of_mem _ (Or.inr ⟨ha, h⟩)))
  · intro U ho hx
    obtain ⟨hu, hf⟩ := ho.resolve_left (nonempty_of_mem hx).ne_empty
    obtain ⟨S, hS, hs⟩ := hr _ hu
    refine ⟨_, mem_range_self ((⟨S, hS⟩ : C), (hf hx).toFinset),
      insert_subset hx (image_subset_iff.mpr (union_subset hs ?_))⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn ((hf hx).mem_toFinset.mpr ⟨ha, h⟩)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hc (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

assert_standard_axioms ultraHalf_piCharacter
assert_standard_axioms ultraHalf_character

end TopologyByExample.Cardinals.Standard
