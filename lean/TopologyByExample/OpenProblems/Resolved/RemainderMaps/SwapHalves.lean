/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemainderStars
public import TopologyByExample.Theorems.TinyBundle058

/-!
# Two copies of the remainder of the natural numbers

Identify the remainder with a disjoint sum of two copies. Swapping the
copies comes from a permutation of the natural numbers. The sets `star A`
are from `RemainderStars`, by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.BetaNatPerm TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.RemainderSwap

open RemainderStars

/-- The embedding associated with an injection. -/
def push (i : ℕ → ℕ) (hi : Injective i) (u : BetaNatRemainder) : BetaNatRemainder :=
  ⟨u.val.map i, (Filter.map_mono u.property).trans hi.tendsto_cofinite⟩

theorem continuous_push {i : ℕ → ℕ} (hi : Injective i) : Continuous (push i hi) :=
  ((StoneCechNaturals.continuous_map_nat i).comp continuous_subtypeVal).subtype_mk _

theorem injective_push {i : ℕ → ℕ} (hi : Injective i) : Injective (push i hi) := by
  intro u v h
  have hu : u.val.map i = v.val.map i := congrArg Subtype.val h
  have hcomp : invFun i ∘ i = id := funext (leftInverse_invFun hi)
  have h' := congrArg (Ultrafilter.map (invFun i)) hu
  rw [Ultrafilter.map_map, Ultrafilter.map_map, hcomp, Ultrafilter.map_id,
    Ultrafilter.map_id] at h'
  exact Subtype.ext h'

theorem range_push {i : ℕ → ℕ} (hi : Injective i) :
    range (push i hi) = RemainderStars.star (range i) := by
  ext u
  constructor
  · rintro ⟨p, rfl⟩
    change range i ∈ p.val.map i
    rw [Ultrafilter.mem_map, preimage_range]
    exact univ_mem
  · intro hu
    change range i ∈ u.val at hu
    let p : BetaNatRemainder :=
      ⟨u.val.comap hi hu, (Filter.comap_mono u.property).trans (Filter.comap_cofinite_le _)⟩
    refine ⟨p, Subtype.ext ?_⟩
    change (u.val.comap hi hu).map i = u.val
    apply Ultrafilter.ext
    intro A
    rw [Ultrafilter.mem_map, Ultrafilter.mem_comap, image_preimage_eq_inter_range]
    exact ⟨fun h ↦ mem_of_superset h inter_subset_left, fun h ↦ inter_mem h hu⟩

/-- One half of the naturals. -/
def left (n : ℕ) := Equiv.natSumNatEquivNat (.inl n)

/-- The other half of the naturals. -/
def right (n : ℕ) := Equiv.natSumNatEquivNat (.inr n)

theorem left_inj : Injective left := Equiv.natSumNatEquivNat.injective.comp Sum.inl_injective

theorem right_inj : Injective right := Equiv.natSumNatEquivNat.injective.comp Sum.inr_injective

theorem right_range : range right = (range left)ᶜ := by
  ext n
  obtain ⟨m | m, rfl⟩ := Equiv.natSumNatEquivNat.surjective n <;>
    simp [right, left] <;> omega

/-- The permutation swapping halves. -/
def swapper : Equiv.Perm ℕ :=
  Equiv.natSumNatEquivNat.symm.trans ((Equiv.sumComm ℕ ℕ).trans Equiv.natSumNatEquivNat)

theorem switch (u : BetaNatRemainder) :
    permHomeo swapper (push left left_inj u) = push right right_inj u := by
  apply Subtype.ext
  change (u.val.map left).map swapper = u.val.map right
  have h : swapper ∘ left = right := by
    funext n
    simp [swapper, left, right]
  rw [Ultrafilter.map_map, h]

/-- The map onto the two halves of the remainder. -/
def join : BetaNatRemainder ⊕ BetaNatRemainder → BetaNatRemainder :=
  Sum.elim (push left left_inj) (push right right_inj)

theorem join_bijective : Bijective join := by
  have he : range (push right right_inj) = (range (push left left_inj))ᶜ := by
    rw [range_push, range_push, right_range, star_compl]
  have hne (u v) : push left left_inj u ≠ push right right_inj v := by
    intro h
    have hm : push right right_inj v ∈ range (push right right_inj) := mem_range_self _
    rw [he] at hm
    exact hm ⟨u, h⟩
  constructor
  · rintro (u | u) (v | v) h
    · exact congrArg Sum.inl (injective_push left_inj h)
    · exact (hne u v h).elim
    · exact (hne v u h.symm).elim
    · exact congrArg Sum.inr (injective_push right_inj h)
  · intro u
    by_cases h : u ∈ range (push left left_inj)
    · obtain ⟨v, hv⟩ := h
      exact ⟨.inl v, hv⟩
    · obtain ⟨v, hv⟩ : u ∈ range (push right right_inj) := he.symm ▸
        (show u ∈ (range (push left left_inj))ᶜ from h)
      exact ⟨.inr v, hv⟩

/-- Splitting the remainder into two copies of itself. -/
def halves : BetaNatRemainder ⊕ BetaNatRemainder ≃ₜ BetaNatRemainder :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective join join_bijective)
    ((continuous_push left_inj).sumElim (continuous_push right_inj))

theorem halves_swap (u : BetaNatRemainder) :
    permHomeo swapper (halves (.inl u)) = halves (.inr u) := switch u

end TopologyByExample.OpenProblems.Resolved.RemainderSwap
