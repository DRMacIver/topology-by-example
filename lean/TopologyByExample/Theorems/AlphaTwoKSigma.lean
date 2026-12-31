/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoKSubgroup
public import TopologyByExample.Theorems.AlphaTwoAbsorbTests
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# σ-compact nonarchimedean k-Menger groups with α₄

Given a countable compact cover, a compact subgroup meets some member
in a set with relative interior. The differences of pairs from that
member contain a neighbourhood of zero in the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactTails

open CoverGames

universe u


open scoped Pointwise

variable {G : Type u} [TopologicalSpace G] [AddGroup G] [NonarchimedeanAddGroup G]
  [T2Space G]

/-- The tail of a null sequence stays inside the differences of points
of one member of any given countable compact cover. -/
theorem differences (h : Wins .compact .fin .sequence G)
    {C : ℕ → Set G} (hc : ∀ n, IsCompact (C n)) (hu : ⋃ n, C n = univ)
    {s : ℕ → G} (hs : Tendsto s atTop (𝓝 0)) :
    ∃ i, ∃ᶠ n in atTop, s n ∈ C i - C i := by
  obtain ⟨N, hn⟩ := compact_tail h hs
  let K := tail s N
  have : CompactSpace K := isCompact_iff_compactSpace.mp hn
  let F (n : ℕ) := (Subtype.val : K → G) ⁻¹' C n
  have hf (n) : IsClosed (F n) := (hc n).isClosed.preimage continuous_subtypeVal
  have hh : ⋃ n, F n = univ := by
    unfold F
    rw [← preimage_iUnion, hu, preimage_univ]
  obtain ⟨i, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hf hh
  let t (n) : K := ⟨s (N + n), tail_mem (Nat.le_add_right _ _)⟩
  have hp : Tendsto (fun n : ℕ ↦ N + n) atTop atTop := by
    exact tendsto_atTop_mono (fun n ↦ Nat.le_add_left n N) tendsto_id
  have ht : Tendsto t atTop (𝓝 0) := IsInducing.subtypeVal.tendsto_nhds_iff.mpr (hs.comp hp)
  have ha' : Tendsto (fun n ↦ t n + a) atTop (𝓝 a) := by
    simpa using ht.add (tendsto_const_nhds (x := a))
  refine ⟨i, fun hnot ↦ ?_⟩
  obtain ⟨n, h1, h2⟩ := ((ha'.eventually (mem_interior_iff_mem_nhds.mp ha)).and
    (hp.eventually hnot)).exists
  exact h2 ⟨(t n + a).val, h1, a.val, (show a ∈ F i from interior_subset ha),
    add_sub_cancel_right _ _⟩

/-- In the σ-compact nonarchimedean case the ordinary k-Menger property
already upgrades α₄ to α₁. -/
theorem sigma [SigmaCompactSpace G] [Space .four G] (h : Wins .compact .fin .sequence G) :
    Space .one G := by
  have : T2Space (Multiplicative G) := (inferInstance : T2Space G)
  have : Space .four (Multiplicative G) := (inferInstance : Space .four G)
  refine Absorber.one_of_tests (G := Multiplicative G)
    (fun n ↦ (compactCovering G n - compactCovering G n : Set G)) ?_ ?_
  · intro i
    let C := compactCovering G i
    have hc : IsCompact C := isCompact_compactCovering G i
    have he : (C - C : Set G) = (fun z : G × G ↦ z.1 - z.2) '' (C ×ˢ C) := by
      ext x
      constructor
      · rintro ⟨a, ha, b, hb, rfl⟩
        exact ⟨(a, b), ⟨ha, hb⟩, rfl⟩
      rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
      exact ⟨a, ha, b, hb, rfl⟩
    exact (show IsCompact (C - C : Set G) by
      rw [he]
      exact (hc.prod hc).image (continuous_fst.sub continuous_snd))
  intro s hs
  exact differences h (isCompact_compactCovering G) (iUnion_compactCovering G) hs

end TopologyByExample.Alpha.CompactTails
