/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks

/-!
# Points detected by finite tests from a countable k-network

If a closed point cannot be distinguished by finitely many of the network
membership tests, a sequence approaching it without hitting it can be chosen
whose range is not compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableKNetwork

variable {X : Type*} [TopologicalSpace X] [CountableKNetwork X]

/-- Only countably many closed points can force every sequence converging to them
to have compact range. -/
theorem countable_compact_ranges :
    {x : X | IsClosed ({x} : Set X) ∧
      ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) → IsCompact (range u)}.Countable := by
  classical
  rcases isEmpty_or_nonempty X with h | h'
  · exact to_countable _
  obtain ⟨p⟩ := h'
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  obtain ⟨V, hv, -⟩ := hn.network p univ isOpen_univ (mem_univ p)
  obtain ⟨S, hs⟩ := hc.exists_eq_range ⟨V, hv⟩
  let pat (x : X) (n : ℕ) := (Finset.range n).filter fun i ↦ x ∈ S i
  let A := {x : X | IsClosed ({x} : Set X) ∧
    ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) → IsCompact (range u)}
  have detects (x : A) : ∃ n, ∀ y : X, pat x n = pat y n → x.val = y := by
    by_contra! h
    choose y hy hne using h
    have agree (W : Set X) (hw : W ∈ N) : ∀ᶠ n in atTop, (x.val ∈ W ↔ y n ∈ W) := by
      obtain ⟨i, rfl⟩ := (show W ∈ range S from hs ▸ hw)
      refine (eventually_gt_atTop i).mono fun n hlt ↦ ?_
      simpa [pat, hlt] using (Finset.ext_iff.mp (hy n) i)
    have lim : Tendsto y atTop (𝓝 x.val) := by
      refine tendsto_nhds.mpr fun U ho hx ↦ ?_
      obtain ⟨W, hw, hxw, hwu⟩ := hn.network x.val U ho hx
      exact (agree W hw).mono fun n he ↦ hwu (he.mp hxw)
    have miss : range y ⊆ ({x.val} : Set X)ᶜ := by
      rintro _ ⟨n, rfl⟩
      exact (hne n).symm
    obtain ⟨F, hFN, hf, hcov, hsub⟩ :=
      hn _ (x.property.2 y lim) _ x.property.1.isOpen_compl miss
    have avoid : ∀ᶠ n in atTop, ∀ W ∈ F, y n ∉ W := by
      refine (eventually_all_finite hf).mpr fun W hW ↦ ?_
      exact (agree W (hFN hW)).mono fun n he hw ↦
        hsub (mem_sUnion.mpr ⟨W, hW, he.mpr hw⟩) rfl
    obtain ⟨n, hn'⟩ := avoid.exists
    obtain ⟨W, hw, h⟩ := mem_sUnion.mp (hcov (mem_range_self n))
    exact hn' W hw h
  choose k hk using detects
  have hi : Function.Injective (fun x : A ↦ (k x, pat x (k x))) := by
    intro x y he
    obtain ⟨he', he''⟩ := Prod.mk.inj he
    exact Subtype.ext (hk x y (he''.trans (by rw [he'])))
  exact countable_coe_iff.mp hi.countable

end TopologyByExample.CountableKNetwork
