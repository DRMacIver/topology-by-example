/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerStretch
public import TopologyByExample.Spaces.GammaTowerEmbedding

/-!
# Normal successor subspaces from an uncountable Q-set

Mark increments by distinct members of an uncountable Q-set. Every
partitioner of prefixes then gives a partitioner of the increments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Filter Cardinal Blocks Ellentuck PsiPartitions GammaTowers.Tree


/-- Membership in any set of indices can be tested on late branch prefixes. -/
def Decodes (r : OmegaOne → Bits) :=
  ∀ A : Set OmegaOne, ∃ Z : Set ℕ, ∀ i, ∀ᶠ n in atTop, prefixCode (r i) n ∈ Z ↔ i ∈ A

theorem decodes_of_qSet {T : Set Bits} (hq : QSet T) (e : OmegaOne ↪ T) :
    Decodes (fun i ↦ (e i).val) := by
  intro A
  obtain ⟨Z, hz⟩ := branches.exists_partitioner (hq (e '' A)) (hq _)
  have he := (branches T).eventually_of_partitions
    (u := fun x ↦ prefixCode x.val) (fun _ ↦ rfl) (fun _ ↦ prefixCode_injective _) hz
  exact ⟨Z, fun i ↦ (he (e i)).mono fun _ hn ↦ hn.trans e.injective.mem_set_image⟩

theorem decodable (h : LargeQ) : ∃ r, Decodes r := by
  obtain ⟨T, ht, hq⟩ := h
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ T) := by
    change #OmegaOne ≤ #T
    rw [OmegaOne, mk_toType, Ordinal.card_omega, aleph_one_le_iff]
    exact lt_of_not_ge fun h ↦ ht (le_aleph0_iff_set_countable.mp h)
  exact ⟨_, decodes_of_qSet hq e⟩

namespace Chain

variable (C : Chain) {r : OmegaOne → Bits}

theorem stretch_normal (h : Decodes r) : NormalSpace (C.stretch r).increments.Space := by
  refine (C.stretch r).increments.normalSpace_iff.mpr fun A ↦ ?_
  obtain ⟨Z, hz⟩ := h A
  refine ⟨wordCode ⁻¹' Z, ?_, ?_⟩
  · intro a ha
    obtain ⟨i, m, rfl⟩ := occurs a
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hz (place i m))
    change ((C.stretch r).inc _ \ _).Finite
    rw [stretch_inc]
    apply ((finite_Iio k).image (markedCode (r (place i m)) m)).subset
    rintro _ ⟨⟨n, _, rfl⟩, hn⟩
    refine ⟨n, show n < k from lt_of_not_ge fun h' ↦ hn ?_, rfl⟩
    rw [mem_preimage, word_marked]
    exact (hk n h').mpr ha
  intro a ha
  obtain ⟨i, m, rfl⟩ := occurs a
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hz (place i m))
  change ((C.stretch r).inc _ ∩ _).Finite
  rw [stretch_inc]
  apply ((finite_Iio k).image (markedCode (r (place i m)) m)).subset
  rintro _ ⟨⟨n, _, rfl⟩, hn⟩
  rw [mem_preimage, word_marked] at hn
  exact ⟨n, lt_of_not_ge fun h' ↦ ha ((hk n h').mp hn), rfl⟩

end Chain

end TopologyByExample.GammaTowers
