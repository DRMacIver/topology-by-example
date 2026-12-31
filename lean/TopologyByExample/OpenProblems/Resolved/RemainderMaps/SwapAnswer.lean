/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemainderMaps.SwapHalves
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# A proper subgroup of trivial autohomeomorphisms cannot be normal

Given an arbitrary autohomeomorphism of the remainder, apply it to
the second half and fix the first. Conjugating the trivial swap with
this map records the given autohomeomorphism on passage from the first
half to the second. Triviality of every such conjugate forces every
autohomeomorphism to be induced by a self-map of the naturals. Applying
the same statement to inverses gives triviality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.BetaNatPerm TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.RemainderSwap

open BetaNatAndUltrafilters

/-- A self-map of the natural numbers induces the given action. -/
def Realises (f : ℕ → ℕ) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) : Prop :=
  ∀ u, (h u).val = u.val.map f

variable {h : BetaNatRemainder ≃ₜ BetaNatRemainder} {f g : ℕ → ℕ}

theorem from_cofinite {A B : Set ℕ} (e : A ≃ B) (ha : Aᶜ.Finite)
    (hf : ∀ x : A, f x = e x) (u : BetaNatRemainder) (S : Set ℕ) :
    S ∈ u.val.map f ↔ (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) ∈ u.val := by
  have he : (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) = A ∩ f ⁻¹' S := by
    ext n
    constructor
    · rintro ⟨a, hs, rfl⟩
      refine ⟨a.property, ?_⟩
      change f a ∈ S
      rw [hf]
      exact hs
    · rintro ⟨hn, hs⟩
      refine ⟨⟨n, hn⟩, ?_, rfl⟩
      change (e ⟨n, hn⟩).val ∈ S
      rw [← hf]
      exact hs
  rw [he, Ultrafilter.mem_map]
  have hu : A ∈ u.val := u.property (mem_cofinite.mpr ha)
  exact ⟨fun h ↦ inter_mem hu h, fun h ↦ mem_of_superset h inter_subset_right⟩

theorem induced_of_trivial (ht : IsTrivialBetaNatAutohomeo h) : ∃ f, Realises f h := by
  classical
  obtain ⟨A, B, e, ha, _, he⟩ := ht
  let f (n : ℕ) := if hn : n ∈ A then (e ⟨n, hn⟩).val else 0
  have hf (x : A) : f x = e x := dite_eq_left x.property
  exact ⟨f, fun u ↦ Ultrafilter.ext fun S ↦ (he u S).trans (from_cofinite e ha hf u S).symm⟩

theorem Realises.trivial (hf : Realises f h) (hg : Realises g h.symm) :
    IsTrivialBetaNatAutohomeo h := by
  let A := {n | g (f n) = n}
  let B := {n | f (g n) = n}
  have ha : Aᶜ.Finite := finite_ne_of_map_eq (f := g ∘ f) (f' := id) fun u ↦ by
    rw [← Ultrafilter.map_map, ← hf, ← hg, h.symm_apply_apply, Ultrafilter.map_id]
  have hb : Bᶜ.Finite := finite_ne_of_map_eq (f := f ∘ g) (f' := id) fun u ↦ by
    rw [← Ultrafilter.map_map, ← hg, ← hf, h.apply_symm_apply, Ultrafilter.map_id]
  let e : A ≃ B :=
    { toFun := fun x ↦ ⟨f x, congrArg f x.property⟩
      invFun := fun y ↦ ⟨g y, congrArg g y.property⟩
      left_inv := fun x ↦ Subtype.ext x.property
      right_inv := fun y ↦ Subtype.ext y.property }
  refine ⟨A, B, e, ha, hb, fun u S ↦ ?_⟩
  rw [hf]
  exact from_cofinite e ha (fun _ ↦ rfl) u S

theorem trivial_swap : IsTrivialBetaNatAutohomeo (permHomeo swapper) := by
  have hs : Realises swapper (permHomeo swapper) := fun _ ↦ rfl
  exact hs.trivial (g := swapper.symm) fun _ ↦ rfl

theorem via_swap (h : BetaNatRemainder ≃ₜ BetaNatRemainder)
    (hn : ∀ k : BetaNatRemainder ≃ₜ BetaNatRemainder,
      IsTrivialBetaNatAutohomeo (k.symm.trans ((permHomeo swapper).trans k))) :
    ∃ f, Realises f h := by
  let k := (halves.symm.trans ((Homeomorph.refl _).sumCongr h)).trans halves
  have hl (u : BetaNatRemainder) : k.symm (halves (.inl u)) = halves (.inl u) := by
    apply k.injective
    rw [k.apply_symm_apply]
    unfold k
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply, halves.symm_apply_apply]
    rfl
  have hr (u : BetaNatRemainder) : k (halves (.inr u)) = halves (.inr (h u)) := by
    unfold k
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply, halves.symm_apply_apply]
    rfl
  obtain ⟨f, hf⟩ := induced_of_trivial (hn k)
  refine ⟨invFun right ∘ (f ∘ left), fun u ↦ ?_⟩
  have hu := hf (halves (.inl u))
  rw [Homeomorph.trans_apply, hl, Homeomorph.trans_apply, halves_swap, hr] at hu
  change (h u).val.map right = (u.val.map left).map f at hu
  have he := congrArg (Ultrafilter.map (invFun right)) hu
  have hi : invFun right ∘ right = id := funext (leftInverse_invFun right_inj)
  rw [Ultrafilter.map_map, hi, Ultrafilter.map_id, Ultrafilter.map_map,
    Ultrafilter.map_map] at he
  exact he

/-- Triv cannot be a proper normal subgroup of the full group. -/
theorem not_proper_normal : ¬ TrivProperNormalSubgroupAut := by
  rintro ⟨⟨h, hh⟩, hn⟩
  obtain ⟨f, hf⟩ := via_swap h (fun k ↦ hn _ k trivial_swap)
  obtain ⟨g, hg⟩ := via_swap h.symm (fun k ↦ hn _ k trivial_swap)
  exact hh (hf.trivial hg)

end TopologyByExample.OpenProblems.Resolved.RemainderSwap
