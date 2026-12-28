/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BandSelections
public import TopologyByExample.Theorems.CutPointBounds
public import TopologyByExample.Theorems.WeaklySigmaDiscrete

/-!
# Weakly σ-discrete star-compact spaces and cuts

Take the first finite initial segment of the discrete layers meeting
all the nested sides. Inside a side missing all previous layers the
initial segment is closed discrete. It supplies marks in disjoint bands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace NestedSides

/-- A closed discrete set meeting every side prevents star-compactness. -/
theorem not_starCompact_of_closed_discrete (s : NestedSides X) {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D)
    (h : ∀ F ∈ s.sides, (D ∩ F).Nonempty) : ¬ StarCompact X := by
  have hit (F : Set X) (hf : F ∈ s.sides) :
      ∃ G ∈ s.sides, (D ∩ (interior F \ G)).Nonempty := by
    obtain ⟨H, hh, hsub⟩ := s.smaller F hf
    obtain ⟨x, hx, hy⟩ := h H hh
    obtain ⟨G, hg, hxg⟩ := s.misses x
    exact ⟨G, hg, x, hx, s.inside H hh F hf hsub hy, hxg⟩
  obtain ⟨M, hm, hu, hfar⟩ := s.bands (fun U ↦ (D ∩ U).Nonempty) hit
  have hcl : IsClosed (D ∩ ⋃₀ M) := isClosed_of_subset_discrete_closed inter_subset_left hd hc
  refine s.not_starCompact hm (fun _ hU ↦ ⟨(hu _ hU).1, (hu _ hU).2.1⟩)
    hcl inter_subset_right fun F hf ↦ ?_
  obtain ⟨U, hU, hs⟩ := hfar F hf
  obtain ⟨x, hx, hy⟩ := (hu _ hU).2.2
  exact ⟨U, hU, hs, x, ⟨hx, mem_sUnion.mpr ⟨U, hU, hy⟩⟩, hy⟩

/-- Weak σ-discreteness and star-compactness are incompatible with
the existence of nested sides. -/
theorem not_starCompact_of_weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X]
    (s : NestedSides X) : ¬ StarCompact X := by
  classical
  intro h
  obtain ⟨D, hd, hc, he⟩ := WeaklySigmaDiscreteSpace.out (X := X)
  let C (n : ℕ) := ⋃ i < n, D i
  have hall : ∃ n, ∀ F ∈ s.sides, (C n ∩ F).Nonempty := by
    apply s.uniform h fun n F ↦ (C n ∩ F).Nonempty
    · rintro n F G hsub ⟨x, hx, hy⟩
      exact ⟨x, hx, hsub hy⟩
    intro F hf
    obtain ⟨x, hx⟩ := (s.closed _ hf).2
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact ⟨i + 1, x, mem_iUnion₂.mpr ⟨i, i.lt_succ_self, hi⟩, interior_subset hx⟩
  have hh := Nat.find_spec hall
  have hp (i) (hi : i < Nat.find hall) := Nat.find_min hall hi
  generalize Nat.find hall = n at hh hp
  cases n with
  | zero =>
    obtain ⟨F, hf⟩ := s.inhabited
    obtain ⟨x, hx, -⟩ := hh F hf
    simp [C] at hx
  | succ k =>
    have hn := hp k k.lt_succ_self
    push Not at hn
    obtain ⟨G, hg, hG⟩ := hn
    let E := C (k + 1) ∩ G
    have hsub : E ⊆ D k := by
      rintro x ⟨hx, hxg⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hl
      · exact hxi
      exact (eq_empty_iff_forall_notMem.mp hG x ⟨mem_iUnion₂.mpr ⟨i, hl, hxi⟩, hxg⟩).elim
    have hcl : IsClosed E := (hc _).inter (s.closed _ hg).1
    refine s.not_starCompact_of_closed_discrete hcl ((hd _).mono hsub) ?_ h
    intro F hf
    rcases s.chain.total hf hg with hfg | hgf
    · obtain ⟨x, hx, hy⟩ := hh F hf
      exact ⟨x, ⟨hx, hfg hy⟩, hy⟩
    obtain ⟨x, hx, hy⟩ := hh G hg
    exact ⟨x, ⟨hx, hy⟩, hgf hy⟩

end NestedSides

/-- Weakly σ-discrete star-compact spaces cannot consist of cut points. -/
theorem CutPointSpace.not_of_weaklySigmaDiscrete_starCompact
    [WeaklySigmaDiscreteSpace X] (h : StarCompact X) : ¬ CutPointSpace X := by
  intro hcut
  obtain ⟨s⟩ := nestedSides (X := X)
  exact s.not_starCompact_of_weaklySigmaDiscrete h

end TopologyByExample
