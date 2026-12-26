/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Supports
public import TopologyByExample.Spaces.SplitBranchCompact
import TopologyByExample.Theorems.InjectiveChoice

/-!
# Compact sets on rational height lines

At a given cut the branches meeting a compact set infinitely often can be
labelled by points of that set above the cut. At the supremum of the heights
with uncountable fibres there would be only countably many such branches.
Choosing points approaching the supremum outside their supports contradicts
maximality at that cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.HeightLines

instance : TopologicalSpace Point := SplitBranch.topology Point

open SplitBranch

/-- The vertical label of a point, extended arbitrarily to the origin. -/
def tag : Point → Label
  | .base => 0
  | .node i _ _ => i

variable {K : Set Point}

/-- An infinite intersection with a compactum forces the label to occur
strictly above the cut. -/
theorem tag_above (hK : IsCompact K) {t : Cut} {i : Label}
    (h : (K ∩ (branch t i).support).Infinite) :
    i ∈ tag '' {x ∈ K | t.val < height x} := by
  obtain ⟨x, hx, n, rfl⟩ := meets_upper hK (branch_mem t i) h
  exact ⟨_, ⟨hx, lt_above _ _ _⟩, rfl⟩

private theorem countable_of_fibres (h : ∀ r, {x ∈ K | height x = r}.Countable) :
    K.Countable := by
  refine (heights_countable.biUnion fun r _ ↦ h r).mono ?_
  exact fun x hx ↦ mem_biUnion (mem_range_self x) ⟨hx, rfl⟩

private theorem exists_cut (hk : IsCompact K) (hu : ¬K.Countable) :
    ∃ t : Cut, {x ∈ K | t.val < height x}.Countable ∧
      ∀ a < t.val, ¬{x ∈ K | 0 < height x ∧ a < height x ∧ height x ≤ t.val}.Countable := by
  let R := {r | ¬{x ∈ K | height x = r}.Countable}
  have hn : R.Nonempty := by
    by_contra h
    exact hu (countable_of_fibres fun r ↦ by_contra fun hr ↦ h ⟨r, hr⟩)
  obtain ⟨b, hb⟩ := bounded hk
  have hbdd : BddAbove R := by
    refine ⟨b, fun r hr ↦ le_of_not_gt fun h ↦ hr (countable_empty.mono ?_)⟩
    rintro x ⟨hx, he⟩
    exact ((hb x hx).not_ge (h.le.trans_eq he.symm)).elim
  have hp : ∀ r ∈ R, 0 < r := by
    intro r hr
    by_contra! h
    apply hr
    refine (countable_singleton origin).mono ?_
    rintro x ⟨-, he⟩
    exact show x = origin from by_contra fun hn ↦ (height_pos hn).not_ge (he.trans_le h)
  obtain ⟨r, hr⟩ := hn
  refine ⟨⟨sSup R, (hp r hr).le.trans (le_csSup hbdd hr)⟩, ?_, ?_⟩
  · apply countable_of_fibres
    intro u
    by_contra h
    have hm : u ∈ R := by
      change ¬{x ∈ K | height x = u}.Countable
      intro hc
      apply h
      apply hc.mono
      rintro _ ⟨⟨hx, -⟩, he⟩
      exact ⟨hx, he⟩
    apply h
    refine countable_empty.mono ?_
    rintro x ⟨⟨-, hx⟩, he⟩
    exact (hx.not_ge (he.trans_le (le_csSup hbdd hm))).elim
  intro a ha hc
  obtain ⟨u, hu, hu'⟩ := exists_lt_of_lt_csSup ⟨r, hr⟩ ha
  apply hu
  refine hc.mono ?_
  rintro x ⟨hx, he⟩
  exact ⟨hx, he.symm ▸ hp u hu, he.symm ▸ hu', he.trans_le (le_csSup hbdd hu)⟩

/-- Every compact subset is countable. -/
theorem compact_countable (hk : IsCompact K) : K.Countable := by
  by_contra hu
  obtain ⟨t, ht, hf⟩ := exists_cut hk hu
  let D := ⋃ i ∈ tag '' {x ∈ K | t.val < height x}, (branch t i).support
  have hd : D.Countable := (ht.image _).biUnion fun i _ ↦ (branch t i).countable
  let A (n : ℕ) := {x ∈ K | 0 < height x ∧ t.val - 1 / (n + 1 : ℝ) < height x ∧
    height x ≤ t.val} \ D
  have ha (n : ℕ) : (A n).Infinite := by
    intro h
    apply hf _ (sub_lt_self _ (show 0 < 1 / (n + 1 : ℝ) by positivity))
    exact (h.countable.union hd).mono fun _ hx ↦
      or_iff_not_imp_right.mpr fun hh ↦ ⟨hx, hh⟩
  obtain ⟨f, hi, hm⟩ := exists_injective_choice_of_countable A ha
  have htend : Approaches t (range f) := by
    apply approaches_range
    intro a h b hb
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
    filter_upwards [eventually_ge_atTop N] with n hn
    have he : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    exact ⟨lt_trans (by linarith) (hm n).1.2.2.1, (hm n).1.2.2.2.trans_lt hb⟩
  obtain ⟨i, hi⟩ := meets_branch (countable_range _) (infinite_range_of_injective hi)
    (forall_mem_range.mpr fun n ↦ (hm n).1.2.1) htend
  have hsub : range f ⊆ K := range_subset_iff.mpr fun n ↦ (hm n).1.1
  have hi' := tag_above hk (hi.mono (inter_subset_inter_left _ hsub))
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hi.nonempty
  exact (hm n).2 (mem_biUnion hi' hx)

/-- In a compactum the origin can be separated from all positive heights
by deleting finitely many branches and taking a small ray. -/
theorem not_positive (K : Set Point) (hk : IsCompact K) : ¬Positive branches K := by
  classical
  intro hp
  let t : Cut := ⟨0, le_rfl⟩
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp ((compact_countable hk).image tag)
  let s (n : ℕ) := (Finset.range n).image fun j ↦ branch t (g j)
  have hs (n : ℕ) : ↑(s n) ⊆ branches (X := Point) := by
    intro B hb
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hb
    exact branch_mem _ _
  choose f hf hf' hlt hav using fun n : ℕ ↦
    hp (1 / (n + 1 : ℝ)) (by positivity) (s n) (hs n)
  have hi : (range f).Infinite := by
    intro h
    obtain ⟨_, ⟨j, rfl⟩, hm⟩ := (range f).exists_min_image height h (range_nonempty f)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hf' j)
    exact ((hlt n).trans hn).not_ge (hm _ (mem_range_self n))
  have ht : Approaches t (range f) := by
    apply approaches_range
    intro a ha b hb
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < b from hb)
    filter_upwards [eventually_ge_atTop N] with n hn
    have he : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    exact ⟨lt_trans ha (hf' n), (hlt n).trans (he.trans_lt hN)⟩
  obtain ⟨i, h⟩ := meets_branch (countable_range _) hi (forall_mem_range.mpr hf') ht
  obtain ⟨j, rfl⟩ := hg ((image_mono (sep_subset K _)) (tag_above hk
    (h.mono (inter_subset_inter_left _ (range_subset_iff.mpr hf)))))
  refine h ((finite_le_nat j).image f |>.subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact mem_image_of_mem _ (le_of_not_gt fun hgt ↦
    hav n _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hgt)) hn)

/-- The origin is open on each compact test and fails to be open in the space. -/
theorem not_kOne : ¬CompactlyCoherentSpace Point :=
  SplitBranch.not_kOne not_positive

end TopologyByExample.HeightLines
