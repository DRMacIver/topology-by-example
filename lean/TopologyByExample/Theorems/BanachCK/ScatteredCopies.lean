/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ScatteredLifts
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card

/-!
# Counting disjoint copies of a compact scattered space

If a closed subset of m copies of K maps continuously onto n copies
and K is nonempty compact scattered Hausdorff, then n ≤ m. Restrict
to a finite set supporting lifts in both products and count. In
particular different nonnegative finite multiples of K are never
homeomorphic, regardless of the Cantor–Bendixson height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.ScatteredSpace

variable {K I J Z : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K] [ScatteredSpace K]
  [Nonempty K] [Fintype I] [Fintype J] [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J]

/-- Count disjoint copies when a compact space embeds in one multiple
and maps onto the other. -/
theorem card_le_of_injective_surjective [TopologicalSpace Z] [CompactSpace Z]
    {e : Z → J × K} {p : Z → I × K} (he : Continuous e) (hi : Injective e)
    (hp : Continuous p) (hs : Surjective p) : Fintype.card I ≤ Fintype.card J := by
  let r := Prod.snd ∘ e
  have hr : IsLocallyInjective r := by
    intro z
    refine ⟨(Prod.fst ∘ e) ⁻¹' {(e z).1}, (isOpen_discrete _).preimage he.fst,
      rfl, fun x hx y hy h ↦ hi (Prod.ext ?_ h)⟩
    exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm
  obtain ⟨A, ha, hf, hl⟩ := exists_finite_liftsOver hp hs he.snd hr
  let := hf.fintype
  have : Nonempty A := ha.to_subtype
  choose f hfp hfr using fun a : I × A ↦ hl a.1 a.2 a.2.property
  let g : I × A → J × A := fun a ↦ ((e (f a)).1, ⟨(e (f a)).2, hfr a⟩)
  have hg : Injective g := by
    intro x y h
    have hxy : f x = f y :=
      hi (Prod.ext (congrArg (fun t : J × A ↦ t.1) h)
      (congrArg (fun t : J × A ↦ t.2.val) h))
    have h' := (hfp x).symm.trans ((congrArg p hxy).trans (hfp y))
    exact Prod.ext (congrArg (fun t : I × K ↦ t.1) h')
      (Subtype.ext (congrArg (fun t : I × K ↦ t.2) h'))
  have h := Fintype.card_le_of_injective g hg
  rw [Fintype.card_prod, Fintype.card_prod] at h
  exact le_of_mul_le_mul_right h Fintype.card_pos

/-- A continuous surjection from a closed subspace cannot increase
the number of disjoint copies. -/
theorem card_le_of_closed_surjection {S : Set (J × K)} (hc : IsClosed S)
    {p : S → I × K} (hp : Continuous p) (hs : Surjective p) :
    Fintype.card I ≤ Fintype.card J := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  exact card_le_of_injective_surjective continuous_subtypeVal Subtype.val_injective hp hs

/-- A homeomorphism of finite disjoint unions of copies preserves the
number of copies. -/
theorem card_eq_of_homeomorph_copies (e : I × K ≃ₜ J × K) :
    Fintype.card I = Fintype.card J :=
  le_antisymm (card_le_of_injective_surjective e.continuous e.injective continuous_id surjective_id)
    (card_le_of_injective_surjective e.symm.continuous e.symm.injective
      continuous_id surjective_id)

end TopologyByExample.ScatteredSpace
