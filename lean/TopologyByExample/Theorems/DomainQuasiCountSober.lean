/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IrreducibleBaire
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Sobriety from local closedness of points

In a first-countable completely Baire space every countable ascending
chain has an upper bound in its closure. Local closedness forces this
bound to be a member of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]

/-- In the closure of an ascending sequence, all the countably many
basic open neighbourhoods of its terms are dense. -/
theorem CompletelyBaire.exists_upper_bound (h : CompletelyBaire X) {u : ℕ → X}
    (hu : ∀ n, SpecLE (u n) (u (n + 1))) :
    ∃ z ∈ closure (range u), ∀ n, SpecLE (u n) z := by
  have hm {i j : ℕ} (hij : i ≤ j) : SpecLE (u i) (u j) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hu _)
  have hi : IsIrreducible (range u) := by
    refine ⟨range_nonempty _, ?_⟩
    rintro V W hv hw ⟨_, ⟨i, rfl⟩, hi⟩ ⟨_, ⟨j, rfl⟩, hj⟩
    exact ⟨u (max i j), mem_range_self _,
      specLE_iff_forall_isOpen.mp (hm (le_max_left _ _)) V hv hi,
      specLE_iff_forall_isOpen.mp (hm (le_max_right _ _)) W hw hj⟩
  let A := closure (range u)
  have : IrreducibleSpace A := Subtype.irreducibleSpace hi.closure
  have : BaireSpace A := h A isClosed_closure
  choose B hb using fun n ↦ (𝓝 (u n)).exists_antitone_basis
  let W (i : ℕ × ℕ) : Set A := Subtype.val ⁻¹' interior (B i.1 i.2)
  have ho (i) : IsOpen (W i) := isOpen_interior.preimage continuous_subtypeVal
  have hd (i) : Dense (W i) := (ho i).dense ⟨⟨u i.1, subset_closure (mem_range_self _)⟩,
    mem_interior_iff_mem_nhds.mpr ((hb i.1).mem i.2)⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  refine ⟨z, z.property, fun n ↦ specLE_iff_forall_isOpen.mpr fun U hU hx ↦ ?_⟩
  obtain ⟨k, -, hk⟩ := (hb n).toHasBasis.mem_iff.mp (hU.mem_nhds hx)
  exact hk (interior_subset (mem_iInter.mp hz (n, k)))

/-- Local closedness of points rules out strict ascending sequences, so
every nonempty directed set has a greatest element. -/
theorem CompletelyBaire.exists_greatest [TDSpace X] (h : CompletelyBaire X)
    {D : Set X} (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ z ∈ D, ∀ x ∈ D, SpecLE x z := by
  by_contra! hn
  have step (x : D) : ∃ y : D, SpecLE x.val y.val ∧ ¬SpecLE y.val x.val := by
    obtain ⟨a, ha, hax⟩ := hn x x.property
    obtain ⟨b, hb, hxb, hab⟩ := hd _ x.property _ ha
    exact ⟨⟨b, hb⟩, hxb, fun hbx ↦ hax (hab.trans hbx)⟩
  choose f hf hs using step
  let u : ℕ → D := Nat.rec ⟨hne.some, hne.some_mem⟩ fun _ ↦ f
  obtain ⟨z, hz, hu⟩ := h.exists_upper_bound (u := fun n ↦ (u n).val) (fun n ↦ hf (u n))
  obtain ⟨U, F, ho, hc, he⟩ := TDSpace.isLocallyClosed_singleton z
  have hz' : z ∈ U ∩ F := he.symm ▸ mem_singleton z
  obtain ⟨_, hx, n, rfl⟩ := mem_closure_iff.mp hz U ho hz'.1
  have huf : (u n).val ∈ F := (specLE_iff_specializes.mp (hu n)).mem_closed hc hz'.2
  have heq : (u n).val = z := by
    change (u n).val ∈ ({z} : Set X)
    rw [he]
    exact ⟨hx, huf⟩
  exact hs (u n) (heq.symm ▸ hu (n + 1))

/-- Every first-countable completely Baire space with locally closed points is sober. -/
theorem soberSpace_of_tdSpace_completelyBaire [TDSpace X] (h : CompletelyBaire X) :
    SoberSpace X := by
  refine { toT0Space := t0Space_of_tdSpace, sober := ?_ }
  intro A hi ha
  have := h A ha
  obtain ⟨z, hz, hg⟩ := h.exists_greatest hi.nonempty (directedOn_of_irreducible_baire hi)
  exact ⟨z, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hz) ha) hg⟩

end TopologyByExample
