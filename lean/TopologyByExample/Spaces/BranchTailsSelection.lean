/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTails
public import TopologyByExample.Theorems.StrongFrechetUltrafilter

/-!
# Strong Fréchet selection for branch tails

A convergent ultrafilter tests the individual letters of the rows. At
most one branch has every one of its letter tests in the ultrafilter.
Countably many tests handle all other branches simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchTails

private def rowOpen (x : Space) (r : Row) : Set Space :=
  {y | y.row = r → y.row = x.row ∧ y.ht ≤ x.ht}

private theorem rowOpen_mem (x : Space) (r : Row) : rowOpen x r ∈ 𝓝 x := by
  refine IsOpen.mem_nhds ?_ (fun _ ↦ ⟨rfl, le_rfl⟩)
  refine ⟨fun y z hy he hl hz ↦ ?_, fun _ _ ↦
    ⟨{r}, ∅, finite_singleton _, finite_empty, by simp, fun y hy ↦ ?_⟩⟩
  · obtain ⟨hr, hm⟩ := hy (he.symm.trans hz)
    exact ⟨he.trans hr, hl.trans hm⟩
  exact .inl (by_contra fun hn ↦ hy (fun h ↦ (hn h).elim))

private def letter (i j : ℕ) : Set Space :=
  {y | ∃ h : i < y.row.1, y.row.2 ⟨i, h⟩ = j}

private def residual (p : Ultrafilter Space) (x : Space) :=
  {b : ℕ → ℕ | x ∉ tail b ∧ ∀ i, letter i (b i) ∈ p}

private theorem residual_unique (p : Ultrafilter Space) (x : Space) :
    (residual p x).Subsingleton := by
  intro b hb c hc
  funext i
  obtain ⟨_, ⟨_, he⟩, ⟨_, hf⟩⟩ := Filter.nonempty_of_mem
    (inter_mem (hb.2 i) (hc.2 i) : letter i (b i) ∩ letter i (c i) ∈ (p : Filter Space))
  exact he.symm.trans hf

private theorem avoid_tail (p : Ultrafilter Space) (x : Space) (f : ℕ → Space)
    (hr : ∀ r, ∀ᶠ n in atTop, f n ∈ rowOpen x r)
    (hl : ∀ i j, letter i j ∉ p → ∀ᶠ n in atTop, f n ∉ letter i j)
    (he : ∀ b ∈ residual p x, ∀ᶠ n in atTop, f n ∉ tail b)
    (b : ℕ → ℕ) (hb : x ∉ tail b) : ∀ᶠ n in atTop, f n ∉ tail b := by
  by_cases hm : ∀ i, letter i (b i) ∈ p
  · exact he b ⟨hb, hm⟩
  obtain ⟨i, hi⟩ := not_forall.mp hm
  have short : ∀ᶠ n in atTop, ∀ m ∈ Iic i, f n ∈ rowOpen x (word b m) :=
    (eventually_all_finite (finite_Iic i)).mpr fun m _ ↦ hr _
  filter_upwards [short, hl i _ hi] with n hn hn'
  rintro ⟨m, hm, hle⟩
  rcases le_or_gt m i with h | h
  · obtain ⟨hr', hh⟩ := hn m h hm
    exact hb ⟨m, hr'.symm.trans hm, hle.trans hh⟩
  apply hn'
  change ∃ h : i < (f n).row.1, (f n).row.2 ⟨i, h⟩ = b i
  rw [hm]
  exact ⟨h, rfl⟩

/-- Strong Fréchet selection holds throughout the branch tails space. -/
theorem stronglyFrechet : StronglyFrechetUrysohn Space := by
  intro A x hd hx
  obtain ⟨p, hp, ha⟩ := StronglyFrechetUrysohn.ultrafilter_rows hd hx
  let L := {u : ℕ × ℕ | letter u.1 u.2 ∉ p}
  let S := range (rowOpen x) ∪ ((fun u : ℕ × ℕ ↦ (letter u.1 u.2)ᶜ) '' L) ∪
    ((fun b ↦ (tail b)ᶜ) '' residual p x)
  have hc : S.Countable :=
    ((countable_range _).union ((to_countable L).image _)).union
      ((residual_unique p x).countable.image _)
  have hs : ∀ U ∈ S, U ∈ p := by
    rintro _ ((⟨r, rfl⟩ | ⟨u, hu, rfl⟩) | ⟨b, hb, rfl⟩)
    · exact hp (rowOpen_mem x r)
    · exact Ultrafilter.compl_mem_iff_notMem.mpr hu
    · exact hp ((isClosed_tail b).isOpen_compl.mem_nhds hb.1)
  obtain ⟨f, hf, hsel⟩ := StronglyFrechetUrysohn.select_countable ha hc hs
  have hr (r : Row) : ∀ᶠ n in atTop, f n ∈ rowOpen x r :=
    hsel _ (.inl (.inl (mem_range_self r)))
  have ht := avoid_tail p x f hr
    (fun i j h ↦ hsel _ (.inl (.inr ⟨(i, j), h, rfl⟩)))
    (fun b h ↦ hsel _ (.inr ⟨b, h, rfl⟩))
  refine ⟨f, hf, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨R, B, hR, hB, hm, he⟩ := ho.2 x hu
  have r : ∀ᶠ n in atTop, ∀ t ∈ R, f n ∈ rowOpen x t :=
    (eventually_all_finite hR).mpr fun t _ ↦ hr t
  have b : ∀ᶠ n in atTop, ∀ c ∈ B, f n ∉ tail c :=
    (eventually_all_finite hB).mpr fun c h ↦ ht c (hm c h)
  filter_upwards [r, b] with n hn hn'
  by_contra hn''
  rcases he (f n) hn'' with h | ⟨c, hc, h⟩
  · obtain ⟨he', hl⟩ := hn _ h rfl
    exact hn'' (ho.1 _ _ hu he' hl)
  exact hn' c hc h

end TopologyByExample.BranchTails
