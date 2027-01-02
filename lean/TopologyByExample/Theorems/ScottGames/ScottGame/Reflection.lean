/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Traces
public import TopologyByExample.Spaces.OmegaOne

/-!
# Detecting uncountable character on an ℵ₁-sized trace

A single point with a winning strategy and no countable neighbourhood
base admits a witness using at most ℵ₁ points. At each countable ordinal
one neighbourhood escapes all moves on previous histories. Add a witness
to this failure for each of those histories.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X] {x : X} {u : Moves X}

private theorem escape (hu : ∀ n a, u n a ∈ 𝓝 x)
    (hx : ¬(𝓝 x).IsCountablyGenerated) (D : Set X) (hc : D.Countable) :
    ∃ V ∈ 𝓝 x, ∃ g : ℕ → X, ∀ h : Hist D, ∃ j, g j ∈ playAt u h ∧ g j ∉ V := by
  have := hc.to_subtype
  have fail : ∃ V ∈ 𝓝 x, ∀ h : Hist D, ¬ playAt u h ⊆ V := by
    by_contra! h
    apply hx
    suffices (𝓝 x).HasBasis (fun _ ↦ True) (fun i : Hist D ↦ playAt u i) from
      this.isCountablyGenerated
    rw [hasBasis_iff]
    intro V
    refine ⟨fun hv ↦ ?_, fun ⟨i, _, hi⟩ ↦ mem_of_superset (hu _ _) hi⟩
    obtain ⟨i, hi⟩ := h V hv
    exact ⟨i, trivial, hi⟩
  obtain ⟨V, hv, he⟩ := fail
  choose y hy hn using fun h ↦ not_subset.mp (he h)
  have : Nonempty (Hist D) := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨g, hg⟩ := (countable_range y).exists_eq_range (range_nonempty y)
  refine ⟨V, hv, g, fun h ↦ ?_⟩
  obtain ⟨j, hj⟩ := (hg ▸ mem_range_self h : y h ∈ range g)
  exact ⟨j, hj.symm ▸ hy h, hj.symm ▸ hn h⟩

omit [TopologicalSpace X] in
private def earlier (a : OmegaOne) (p : ∀ b < a, ℕ → X) : Set X :=
  ⋃ b, ⋃ h : b < a, range (p b h)

omit [TopologicalSpace X] in
private theorem earlier_countable (a : OmegaOne) (p : ∀ b < a, ℕ → X) :
    (earlier a p).Countable :=
  (OmegaOne.countable_Iio a).biUnion fun b h ↦ countable_range (p b h)

private theorem long_escape (hu : ∀ n a, u n a ∈ 𝓝 x) (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ f : OmegaOne → ℕ → X, ∀ a, ∃ V ∈ 𝓝 x, ∀ h : Hist (earlier a (fun b _ ↦ f b)),
      ∃ j, f a j ∈ playAt u h ∧ f a j ∉ V := by
  choose V hv g hg using fun (a : OmegaOne) (p : ∀ b < a, ℕ → X) ↦
    escape hu hx _ (earlier_countable a p)
  let f : OmegaOne → ℕ → X := wellFounded_lt.fix g
  have he (a : OmegaOne) : f a = g a (fun b _ ↦ f b) := WellFounded.fix_eq _ _ _
  refine ⟨f, fun a ↦ ⟨V a (fun b _ ↦ f b), hv _ _, fun h ↦ ?_⟩⟩
  obtain ⟨j, hj⟩ := hg a (fun b _ ↦ f b) h
  exact ⟨j, by rw [he a]; exact hj⟩

/-- Reflection of failure of first countability, using a history basis
at one point and no order or compactness hypotheses. -/
theorem TraceBases.reflect (h : TraceBases x u) (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ f : OmegaOne × ℕ → X, ¬(𝓝[range f] x).IsCountablyGenerated := by
  obtain ⟨g, hg⟩ := long_escape h.mem hx
  let f : OmegaOne × ℕ → X := fun p ↦ g p.1 p.2
  let D := range f
  refine ⟨f, fun hc ↦ ?_⟩
  have : (𝓝[D] x).IsCountablyGenerated := hc
  obtain ⟨B, hb⟩ := (𝓝[D] x).exists_antitone_basis
  have step (n : ℕ) : ∃ i : Hist D, playAt u i ∩ D ⊆ B n := by
    obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hb.mem n)
    obtain ⟨i, hi⟩ := h.refines D U hu
    exact ⟨i, fun y hy ↦ hs ⟨hi hy, hy.2⟩⟩
  choose H hH using step
  choose e he using fun y : D ↦ (show ∃ p, f p = y.val from y.property)
  let A := ⋃ n, range (fun i ↦ (e ((H n).2 i)).1)
  have hA : A.Countable := countable_iUnion fun _ ↦ (Set.finite_range _).countable
  obtain ⟨b, hbound⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨a, hba⟩ := exists_gt b
  obtain ⟨V, hv, hV⟩ := hg a
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hv)
  have hsmall (i : Fin (H n).1) : ((H n).2 i).val ∈ earlier a (fun b _ ↦ g b) := by
    have hl : (e ((H n).2 i)).1 ∈ A := mem_iUnion.mpr ⟨n, mem_range_self i⟩
    exact mem_iUnion₂.mpr ⟨_, (hbound hl).trans_lt hba, (e ((H n).2 i)).2, he _⟩
  obtain ⟨j, hj, hmiss⟩ := hV ⟨(H n).1, fun i ↦ ⟨_, hsmall i⟩⟩
  exact hmiss (hn (hH n ⟨hj, mem_range_self (f := f) (a, j)⟩))

/-- A countable neighbourhood base at the point follows from countable bases
on all traces of size at most ℵ₁. -/
theorem TraceBases.of_small_traces (h : TraceBases x u)
    (ht : ∀ f : OmegaOne × ℕ → X, (𝓝[range f] x).IsCountablyGenerated) :
    (𝓝 x).IsCountablyGenerated := by
  by_contra hh
  obtain ⟨f, hf⟩ := h.reflect hh
  exact hf (ht f)

end TopologyByExample.ScottGame
