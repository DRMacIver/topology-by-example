/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude

/-!
# Patching homeomorphisms on shrinking sets

At a moved point the patch agrees locally with one map. At a common fixed
point continuity reduces to finitely many maps and a tail estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function

variable {X : Type*} [TopologicalSpace X] {U : ℕ → Set X} {f : ℕ → X ≃ₜ X}

private noncomputable def patchMap (U : ℕ → Set X) (f : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ U n then f h.choose x else x

private theorem patchMap_apply (hd : Pairwise (Disjoint on U)) (f : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ U n) : patchMap U f x = f n x := by
  have h : ∃ n, x ∈ U n := ⟨n,hx⟩
  have e : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [patchMap, dite_eq_left h, e]

private theorem patchMap_fixed {x : X} (h : ∀ n, f n x = x) : patchMap U f x = x := by
  unfold patchMap
  split
  · exact h _
  · rfl

private theorem maps_patch_piece (hf : ∀ n x, x ∉ U n → f n x = x)
    (n : ℕ) : MapsTo (f n) (U n) (U n) := by
  intro x hx
  by_contra hn
  exact hn (((f n).injective (hf n _ hn)).symm ▸ hx)

private theorem leftInverse_patchMap (hd : Pairwise (Disjoint on U))
    (hf : ∀ n x, x ∉ U n → f n x = x) :
    LeftInverse (patchMap U fun n ↦ (f n).symm) (patchMap U f) := by
  intro x
  by_cases h : ∃ n, x ∈ U n
  · obtain ⟨n,hx⟩ := h
    rw [patchMap_apply hd f hx, patchMap_apply hd _ (maps_patch_piece hf n hx)]
    exact (f n).symm_apply_apply x
  simp [patchMap, h]

private theorem continuous_patchMap [T2Space X] (p : X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : x ≠ p ∧ ∃ n, f n x ≠ x
  · obtain ⟨-, n, hn⟩ := h
    apply (f n).continuous.continuousAt.congr
    filter_upwards [(isOpen_ne_fun (f n).continuous continuous_id).mem_nhds hn] with y hy
    have hny : y ∈ U n := by
      by_contra hh
      exact hy (hf n y hh)
    exact (patchMap_apply hd f hny).symm
  have hx (n : ℕ) : f n x = x := by
    by_cases e : x = p
    · subst x
      exact hf n p (hp n)
    by_contra he
    exact h ⟨e,n,he⟩
  rw [ContinuousAt, patchMap_fixed hx]
  refine tendsto_def.mpr fun V hv ↦ ?_
  have htail : ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, y ∈ U n → f n y ∈ V := by
    by_cases e : x = p
    · subst x
      obtain ⟨N,hN⟩ := eventually_atTop.1 (ht V hv)
      exact ⟨N, Eventually.of_forall fun _ n hn hy ↦ hN n hn (maps_patch_piece hf n hy)⟩
    obtain ⟨A,B,ha,hb,hxa,hpb,hd'⟩ := t2_separation e
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht B (hb.mem_nhds hpb))
    refine ⟨N, ?_⟩
    filter_upwards [ha.mem_nhds hxa] with y hy n hn hny
    exact (disjoint_left.mp hd' hy (hN n hn hny)).elim
  obtain ⟨N,hN⟩ := htail
  have hhead : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio N, f n y ∈ V :=
    (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
      ((f n).continuous.tendsto x).eventually (by rwa [hx n])
  filter_upwards [hv, hhead, hN] with y hy he hl
  change patchMap U f y ∈ V
  unfold patchMap
  split
  next h' =>
    rcases lt_or_ge h'.choose N with hn | hn
    · exact he _ hn
    · exact hl _ hn h'.choose_spec
  exact hy

/-- Homeomorphisms supported on pairwise disjoint sets shrinking to an exterior point
can be patched together, even when the sets are not open. -/
theorem exists_shrinking_patch [T2Space X] (p : X) (U : ℕ → Set X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_patchMap p hd hp ht hf
    continuous_invFun := continuous_patchMap p hd hp ht (f := fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

end TopologyByExample.HomeoGroups
