/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaBlocks
import Mathlib.Data.Nat.Nth
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# A tall family missing tails of rows of blocks

For a fixed increasing sequence of endpoints the rows are disjoint,
so a free ultrafilter avoids all but at most one row. Diagonalisation
handles countably many such sequences simultaneously. Under CH a list
of all increasing sequences also enumerates all infinite sets by their
ranges, giving a tall family with the desired eventual block avoidance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.DeltaExample

open GammaPair

private def row (b : ℕ → ℕ) (n : ℕ) : Set ℕ :=
  {i | ∃ k, i ∈ Ico (b (Nat.pair n k)) (b (Nat.pair n k + 1))}

private theorem row_unique {b : ℕ → ℕ} (hb : StrictMono b) {i n m : ℕ}
    (hn : i ∈ row b n) (hm : i ∈ row b m) : n = m := by
  obtain ⟨k, hki, hik⟩ := hn
  obtain ⟨l, hli, hil⟩ := hm
  have he : Nat.pair n k = Nat.pair m l :=
    le_antisymm (Nat.lt_succ_iff.mp (hb.lt_iff_lt.mp (hki.trans_lt hil)))
      (Nat.lt_succ_iff.mp (hb.lt_iff_lt.mp (hli.trans_lt hik)))
  simpa only [Nat.unpair_pair] using congrArg (fun j ↦ j.unpair.1) he

private theorem avoid_rows (u : Ultrafilter ℕ) {b : ℕ → ℕ} (hb : StrictMono b) :
    ∀ᶠ n in atTop, (row b n)ᶜ ∈ u := by
  by_cases h : ∃ m, row b m ∈ u
  · obtain ⟨m, hm⟩ := h
    filter_upwards [eventually_gt_atTop m] with n hn
    refine Ultrafilter.compl_mem_iff_notMem.mpr fun he ↦ ?_
    obtain ⟨i, hi, hi'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hm he)
    exact hn.ne (row_unique hb hi hi')
  exact Eventually.of_forall fun n ↦
    Ultrafilter.compl_mem_iff_notMem.mpr fun he ↦ h ⟨n, he⟩

private theorem diagonal {c : Set ℕ} {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ atTop)
    (hc : c ∈ u) {F : Set (Set ℕ)} (hF : F.Countable) (hm : ∀ s ∈ F, s ∈ u) :
    ∃ s : Set ℕ, s.Infinite ∧ s ⊆ c ∧ ∀ t ∈ F, ∀ᶠ i in atTop, i ∈ s → i ∈ t := by
  obtain ⟨E, hf, hs, he⟩ := exhaustion hF
  have h (n : ℕ) : ∃ i ≥ n, i ∈ c ∧ ∀ t ∈ E n, i ∈ t := by
    have ht : ∀ᶠ i in (u : Filter ℕ), ∀ t ∈ E n, i ∈ t :=
      (eventually_all_finite (hf n)).mpr fun t h ↦ hm t (hs n h)
    have hn : ∀ᶠ i in (u : Filter ℕ), n ≤ i := hu (eventually_ge_atTop n)
    exact (hn.and
      ((show ∀ᶠ i in (u : Filter ℕ), i ∈ c from hc).and ht)).exists
  choose f hle hfc hfe using h
  refine ⟨range f, ?_, range_subset_iff.mpr hfc, fun t ht ↦ ?_⟩
  · intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    exact (Nat.not_succ_le_self M) ((hle (M + 1)).trans (hM (mem_range_self _)))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he t ht)
  obtain ⟨M, hM⟩ := ((finite_Iio N).image f).bddAbove
  filter_upwards [eventually_gt_atTop M] with i hi him
  obtain ⟨n, rfl⟩ := him
  exact hfe n t (hN n (le_of_not_gt fun hn ↦ hi.not_ge (hM (mem_image_of_mem f hn))))

/-- Every infinite set contains an infinite support meeting the block
avoidance requirements of any countable family of increasing sequences. -/
theorem exists_miss {c : Set ℕ} (hc : c.Infinite)
    {B : Set (ℕ → ℕ)} (hB : B.Countable) (hb : ∀ b ∈ B, StrictMono b) :
    ∃ x : Bits, {i | x i = true}.Infinite ∧ {i | x i = true} ⊆ c ∧ ∀ b ∈ B, Miss b x := by
  classical
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hc.cofinite_inf_principal_neBot
  obtain ⟨hu', hcu⟩ := le_inf_iff.mp hu
  rw [Nat.cofinite_eq_atTop] at hu'
  let F := ⋃ b ∈ B, range fun n ↦ (row b n)ᶜ
  have hf : F.Countable := hB.biUnion fun _ _ ↦ countable_range _
  obtain ⟨s, hs, hsc, hst⟩ := diagonal hu' (le_principal_iff.mp hcu)
    (hf.mono (sep_subset F fun t ↦ t ∈ u)) (fun _ ht ↦ ht.2)
  let x : Bits := fun i ↦ decide (i ∈ s)
  have he : {i | x i = true} = s := by ext; simp [x]
  refine ⟨x, he.symm ▸ hs, he.symm ▸ hsc, fun b h ↦ ?_⟩
  unfold Miss
  filter_upwards [avoid_rows u (hb b h)] with n hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hst (row b n)ᶜ ⟨mem_biUnion h (mem_range_self n), hn⟩)
  filter_upwards [eventually_ge_atTop N] with k hk i hi
  have hni := hk.trans ((Nat.right_le_pair n k).trans (((hb b h).id_le _).trans hi.1))
  exact decide_eq_false fun his ↦ hN i hni his ⟨k, hi⟩

private theorem enumerate_increasing (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ t : OmegaOne → ℕ → ℕ, (∀ α, StrictMono (t α)) ∧
      ∀ b : ℕ → ℕ, StrictMono b → ∃ α, t α = b := by
  classical
  obtain ⟨f, hf⟩ := GammaPair.enumerate hCH
  refine ⟨fun α ↦ if StrictMono (f α).2.2 then (f α).2.2 else id, fun α ↦ ?_, fun b hb ↦ ?_⟩
  · dsimp only
    split
    · assumption
    exact strictMono_id
  obtain ⟨α, hα⟩ := hf (false, ∅, b)
  exact ⟨α, by simp only [hα, ite_eq_left hb]⟩

/-- Under CH there is a tall family which misses the identity blocks
everywhere and misses the blocks of each increasing sequence on a tail. -/
theorem exists_tall (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ a : OmegaOne → Bits, Tall a ∧ (∀ α, Miss id (a α)) ∧
      ∀ b : ℕ → ℕ, StrictMono b → ∃ γ, ∀ β ≥ γ, Miss b (a β) := by
  obtain ⟨t, ht, he⟩ := enumerate_increasing hCH
  have h (α : OmegaOne) : ∀ b ∈ insert id (t '' Iic α), StrictMono b := by
    rintro _ (rfl | ⟨β, -, rfl⟩)
    · exact strictMono_id
    exact ht β
  choose a ha hs hm using fun α ↦ exists_miss
    (infinite_range_of_injective (ht α).injective)
    (((OmegaOne.countable_Iic α).image t).insert id) (h α)
  refine ⟨a, ?_, fun α ↦ hm α id (mem_insert _ _), ?_⟩
  · intro c hc
    obtain ⟨α, hα⟩ := he _ (Nat.nth_strictMono (p := fun i ↦ i ∈ c) hc)
    exact ⟨α, ha α, (hs α).trans (range_subset_iff.mpr fun i ↦ by
      rw [hα]
      exact Nat.nth_mem_of_infinite hc i)⟩
  intro b hb
  obtain ⟨γ, rfl⟩ := he b hb
  exact ⟨γ, fun β hβ ↦ hm β _ (Or.inr (mem_image_of_mem t hβ))⟩

end TopologyByExample.DeltaExample
