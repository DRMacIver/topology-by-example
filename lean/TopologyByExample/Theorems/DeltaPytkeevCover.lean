/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GerlitsNagyDelta
import Mathlib.Data.Nat.Pairing

/-!
# Intersections of infinite subfamilies of an ω-cover

The δ property yields a sequence of infinite subfamilies whose
intersections still form an ω-cover. This condition applies to the
Pytkeev property of function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*}

/-- Each finite subset of S lies in the intersection of some member of
a sequence of infinite subfamilies of the given family. -/
@[expose] def HasPytkeevRefinement (𝒰 : Set (Set X)) (S : Set X) : Prop :=
  ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ 𝒰 ∧ (V n).Infinite) ∧
    ∀ F : Finset X, (F : Set X) ⊆ S → ∃ n, ∀ U ∈ V n, (F : Set X) ⊆ U

namespace HasPytkeevRefinement

variable {𝒰 : Set (Set X)} {A : ℕ → Set X} {S : Set X}

private theorem of_frequently (h : ∃ᶠ k in atTop, HasPytkeevRefinement 𝒰 (A k))
    (hs : ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ A k) : HasPytkeevRefinement 𝒰 S := by
  choose a ha hb using frequently_atTop.mp h
  choose V hv hc using hb
  refine ⟨fun i ↦ V (Nat.unpair i).1 (Nat.unpair i).2,
    fun i ↦ hv _ _, fun F hF ↦ ?_⟩
  have he : ∀ᶠ k in atTop, ∀ x ∈ F, x ∈ A k :=
    (eventually_all_finset F).mpr fun x hx ↦ hs x (hF hx)
  obtain ⟨k, hk⟩ := eventually_atTop.mp he
  obtain ⟨n, hn⟩ := hc k F fun x hx ↦ hk _ (ha k) x hx
  exact ⟨Nat.pair k n, by simpa only [Nat.unpair_pair] using hn⟩

private theorem of_eventually (h : ∀ᶠ k in atTop, ∃ U ∈ 𝒰, A k ⊆ U)
    (hs : ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ A k) (hn : ¬∃ U ∈ 𝒰, S ⊆ U) :
    HasPytkeevRefinement 𝒰 S := by
  let V (j : ℕ) := {U ∈ 𝒰 | ∃ k ≥ j, A k ⊆ U}
  have hi (j : ℕ) : (V j).Infinite := by
    intro hfin
    have ht : ∀ᶠ k in atTop, ∀ U ∈ V j, ¬ A k ⊆ U := by
      refine (eventually_all_finite hfin).mpr fun U hu ↦ ?_
      obtain ⟨x, hx, hxu⟩ := not_subset.mp fun e ↦ hn ⟨U, hu.1, e⟩
      exact (hs x hx).mono fun _ hxa hsub ↦ hxu (hsub hxa)
    obtain ⟨k, hk, ⟨U, hu, hU⟩, ht'⟩ := ((eventually_ge_atTop j).and (h.and ht)).exists
    exact ht' U ⟨hu, k, hk, hU⟩ hU
  refine ⟨V, fun j ↦ ⟨fun _ hu ↦ hu.1, hi j⟩, fun F hF ↦ ?_⟩
  have he : ∀ᶠ k in atTop, ∀ x ∈ F, x ∈ A k :=
    (eventually_all_finset F).mpr fun x hx ↦ hs x (hF hx)
  obtain ⟨j, hj⟩ := eventually_atTop.mp he
  refine ⟨j, fun U hu ↦ ?_⟩
  obtain ⟨k, hk, hU⟩ := hu.2
  exact fun x hx ↦ hU (hj k hk x hx)

end HasPytkeevRefinement

/-- Every open ω-cover of a δ-space admits a sequence of infinite
subfamilies whose intersections form an ω-cover. -/
theorem GerlitsNagyDelta.pytkeev_refinement [TopologicalSpace X]
    (h : GerlitsNagyDelta X) (𝒰 : Set (Set X)) (hu : 𝒰 ∈ omegaCovers X) :
    HasPytkeevRefinement 𝒰 univ := by
  let L := {S | (∃ U ∈ 𝒰, S ⊆ U) ∨ HasPytkeevRefinement 𝒰 S}
  have hc (A : ℕ → Set X) (ha : ∀ k, A k ∈ L) (S : Set X)
      (hs : ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ A k) : S ∈ L := by
    by_cases hn : ∃ U ∈ 𝒰, S ⊆ U
    · exact .inl hn
    refine Or.inr ?_
    by_cases hf : ∃ᶠ k in atTop, HasPytkeevRefinement 𝒰 (A k)
    · exact HasPytkeevRefinement.of_frequently hf hs
    exact HasPytkeevRefinement.of_eventually
      ((not_frequently.mp hf).mono fun k hk ↦ (ha k).resolve_right hk) hs hn
  have hu' : univ ∈ L := by
    refine h 𝒰 hu L (fun U hU ↦ .inl ⟨U, hU, Subset.rfl⟩) (fun A ha ↦ hc A ha _ ?_)
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact eventually_atTop.mpr ⟨n, fun k hk ↦ mem_iInter.mp hn ⟨k, hk⟩⟩
  refine hu'.resolve_left ?_
  rintro ⟨U, hU, he⟩
  exact hu.1.not_univ ((univ_subset_iff.mp he) ▸ hU)

end TopologyByExample.SelectionPrinciples
