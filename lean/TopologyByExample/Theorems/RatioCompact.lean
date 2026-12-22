/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioBlocks
public import TopologyByExample.Theorems.LimitSober
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.TypeStar

/-!
# Ultrafilter limits for words with bounded label ratios

One positive test bounds the level and restricts all the labels to a finite
alphabet. An ultrafilter containing that test therefore chooses a limit
block by block. Its positive tests are precisely those in the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RatioBlocks

open CompactBlocks (Valid bad Word)

variable {G : Type*} [Group G] [Countable G]
  {f : Ultrafilter (Total G)} {n i : ℕ} {g : G}

private theorem level_of_test (h : slice n i g ∈ f) :
    ∃ m, ∀ᶠ x in f.toFilter, Valid x.val.val m ∧ Ratios x.val.val m := by
  have hm : ∀ᶠ x in f.toFilter, ∃ m ∈ Iic n, Valid x.val.val m ∧ Ratios x.val.val m := by
    refine eventually_of_mem h fun x hx ↦ ?_
    obtain ⟨m, hv, hr⟩ := x.property
    refine ⟨m, mem_Iic.mpr (le_of_not_gt fun he ↦ ?_), hv, hr⟩
    exact Option.some_ne_none g ((show x.val.val n i = some g from hx).symm.trans
      (hv.before n he i))
  obtain ⟨m, -, hv⟩ := (Ultrafilter.eventually_exists_mem_iff (finite_Iic n)).mp hm
  exact ⟨m, hv⟩

private theorem word_of_test (h : slice n i g ∈ f) :
    ∃ w : Word G, ∀ k, ∀ᶠ x in f.toFilter, x.val.val k = w k := by
  let A := (g * ·) '' D G n
  have ha : A.Finite := (finite n).image _
  let B := insert none (some '' A)
  have hb : B.Finite := (ha.image _).insert _
  have slot (k j : ℕ) : ∃ a : Option G, ∀ᶠ x in f.toFilter, x.val.val k j = a := by
    have ht : ∀ᶠ x in f.toFilter, ∃ a ∈ B, x.val.val k j = a := by
      refine eventually_of_mem h fun x hx ↦ ⟨_, ?_, rfl⟩
      cases he : x.val.val k j with
      | none => exact mem_insert _ _
      | some a => exact Or.inr (mem_image_of_mem _ (labels_subset hx ⟨k, j, he⟩))
    obtain ⟨a, -, he⟩ := (Ultrafilter.eventually_exists_mem_iff hb).mp ht
    exact ⟨a, he⟩
  choose w hw using slot
  obtain ⟨m, hm⟩ := level_of_test h
  have high (k j : ℕ) (hj : m < j) : w k j = none := by
    obtain ⟨x, ⟨hv, -⟩, he⟩ := (hm.and (hw k j)).exists
    exact he.symm.trans (hv.bound k j hj)
  refine ⟨w, fun k ↦ ?_⟩
  have hall : ∀ᶠ x in f.toFilter, ∀ j ∈ Iic m, x.val.val k j = w k j :=
    (eventually_all_finite (finite_Iic m)).mpr fun j _ ↦ hw k j
  filter_upwards [hall, hm] with x hx hv
  funext j
  rcases le_or_gt j m with hj | hj
  · exact hx j hj
  · exact (hv.1.bound k j hj).trans (high k j hj).symm

private theorem valid_limit {m : ℕ} {w : Word G}
    (hv : ∀ᶠ x in f.toFilter, Valid x.val.val m ∧ Ratios x.val.val m)
    (hw : ∀ n, ∀ᶠ x in f.toFilter, x.val.val n = w n) : Valid w m ∧ Ratios w m := by
  have card (S : Set ℕ) (hf : S.Finite) (hS : S ⊆ bad w m) : S.ncard ≤ m := by
    have hb : ∀ᶠ x in f.toFilter, ∀ n ∈ S, n ∈ bad x.val.val m := by
      refine (eventually_all_finite hf).mpr fun n hn ↦ ?_
      filter_upwards [hw n, hw (n + 1)] with x he he'
      refine ⟨(hS hn).1, ?_⟩
      rintro ⟨a, h₁, h₂⟩
      exact (hS hn).2 ⟨a, he.symm.trans h₁, he'.symm.trans h₂⟩
    obtain ⟨x, ⟨hx, -⟩, h⟩ := (hv.and hb).exists
    exact (ncard_le_ncard (show S ⊆ bad x.val.val m from fun _ hn ↦ h _ hn) hx.finite).trans
      hx.card
  have hfin : (bad w m).Finite := by
    by_contra h
    obtain ⟨S, hS, hf, hc⟩ := Set.Infinite.exists_subset_ncard_eq h (m + 1)
    exact (Nat.not_succ_le_self m) (hc.ge.trans (card S hf hS))
  refine ⟨⟨?_, ?_, ?_, hfin, card _ hfin Subset.rfl⟩, ?_⟩
  · intro n hn i
    obtain ⟨x, ⟨hx, -⟩, he⟩ := (hv.and (hw n)).exists
    exact (congrFun he i).symm.trans (hx.before n hn i)
  · intro n hn
    obtain ⟨x, ⟨hx, -⟩, he⟩ := (hv.and (hw n)).exists
    rw [← he]
    exact hx.after n hn
  · intro n i hi
    obtain ⟨x, ⟨hx, -⟩, he⟩ := (hv.and (hw n)).exists
    exact (congrFun he i).symm.trans (hx.bound n i hi)
  · rintro a ⟨k, j, ha⟩ b ⟨l, r, hb⟩
    obtain ⟨x, ⟨-, hr⟩, he, he'⟩ := (hv.and ((hw k).and (hw l))).exists
    exact hr a ⟨k, j, by rwa [he]⟩ b ⟨l, r, by rwa [he']⟩

private theorem subbasis (G : Type*) [Group G] [Countable G] :
    (inferInstance : TopologicalSpace (Total G)) =
      generateFrom {U | ∃ n i g, U = slice n i g} := by
  change induced (Subtype.val : Total G → CompactBlocks.Total G)
    (generateFrom {U | ∃ n i g, U = CompactBlocks.slice n i g}) = _
  rw [induced_generateFrom_eq]
  congr 1
  ext U
  constructor
  · rintro ⟨_, ⟨n, i, g, rfl⟩, rfl⟩
    exact ⟨n, i, g, rfl⟩
  · rintro ⟨n, i, g, rfl⟩
    exact ⟨_, ⟨n, i, g, rfl⟩, rfl⟩

private theorem test_limit (h : slice n i g ∈ f) :
    ∃ y : Total G, f.toFilter ≤ 𝓝 y ∧ ∀ k j a, y.val.val k j = some a ↔ slice k j a ∈ f := by
  obtain ⟨m, hm⟩ := level_of_test h
  obtain ⟨w, hw⟩ := word_of_test h
  have hv := valid_limit hm hw
  let y : Total G := ⟨⟨w, m, hv.1⟩, m, hv⟩
  have hy (k j : ℕ) (a : G) : y.val.val k j = some a ↔ slice k j a ∈ f := by
    change w k j = some a ↔ _
    refine ⟨fun he ↦ (hw k).mono fun x hx ↦ (congrFun hx j).trans he, fun hmem ↦ ?_⟩
    obtain ⟨x, hx, hg⟩ := Filter.nonempty_of_mem (inter_mem (hw k) hmem)
    exact (congrFun hx j).symm.trans hg
  refine ⟨y, ?_, hy⟩
  change f.toFilter ≤ @nhds (Total G) inferInstance y
  rw [subbasis G, nhds_generateFrom]
  refine le_iInf₂ ?_
  rintro _ ⟨ht, k, j, a, rfl⟩
  exact le_principal_iff.mpr ((hy k j a).mp ht)

/-- A convergent ultrafilter has a limit specialising to every other limit. -/
theorem greatest_limit {x : Total G} (hx : f.toFilter ≤ 𝓝 x) :
    ∃ y : Total G, f.toFilter ≤ 𝓝 y ∧ ∀ z : Total G, f.toFilter ≤ 𝓝 z → y ⤳ z := by
  obtain ⟨m, hm, -⟩ := x.property
  obtain ⟨i, a, ha⟩ := hm.after m le_rfl
  obtain ⟨y, hy, he⟩ := test_limit (f := f) (n := m) (i := i) (g := a)
    (hx ((open_slice m i a).mem_nhds ha))
  refine ⟨y, hy, fun z hz ↦ (subtype_specializes_iff _ _).mpr ?_⟩
  exact CompactBlocks.specializes_iff.mpr fun n j b hg ↦
    (he n j b).mpr (hz ((open_slice n j b).mem_nhds hg))

/-- The greatest limit property supplies a generic point of each irreducible closed set. -/
theorem total_quasiSober : QuasiSober (Total G) :=
  quasiSober_of_limit fun _ _ h ↦ greatest_limit h

/-- Simultaneously prescribing labels in any nonempty family of slots cuts out a compact set. -/
theorem compact_tests {S : Set (Set (Total G))} (hne : S.Nonempty)
    (hs : ∀ U ∈ S, ∃ n i g, U = slice n i g) : IsCompact (⋂₀ S) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun u hu ↦ ?_
  have every (V : Set (Total G)) (hV : V ∈ S) : V ∈ u :=
    mem_of_superset hu (sInter_subset_of_mem hV)
  obtain ⟨U, hU⟩ := hne
  obtain ⟨n, i, a, rfl⟩ := hs U hU
  obtain ⟨y, hy, he⟩ := test_limit (every _ hU)
  refine ⟨y, ?_, hy⟩
  intro V hV
  obtain ⟨k, j, b, rfl⟩ := hs V hV
  exact (he k j b).mpr (every _ hV)

/-- A single positive test is compact. -/
theorem isCompact_slice (n i : ℕ) (g : G) : IsCompact (slice n i g) := by
  simpa using compact_tests (singleton_nonempty (slice n i g)) (by
    rintro U hU
    exact ⟨n, i, g, mem_singleton_iff.mp hU⟩)

/-- Nonempty finite families of positive tests give compact neighbourhoods. -/
theorem total_locallyCompact : LocallyCompactSpace (Total G) where
  local_compact_nhds := by
    intro x U hU
    obtain ⟨m, hm, -⟩ := x.property
    obtain ⟨i, g, hg⟩ := hm.after m le_rfl
    have hb := isTopologicalBasis_of_subbasis (subbasis G)
    obtain ⟨V, hV, hxV, hsub⟩ := hb.mem_nhds_iff.mp hU
    refine ⟨slice m i g ∩ V, inter_mem ((open_slice m i g).mem_nhds hg)
      ((hb.isOpen hV).mem_nhds hxV), inter_subset_right.trans hsub, ?_⟩
    obtain ⟨S, ⟨_, hs⟩, rfl⟩ := hV
    rw [← sInter_insert]
    refine compact_tests (insert_nonempty ..) ?_
    rintro _ (rfl | h)
    · exact ⟨m, i, g, rfl⟩
    · exact hs h

end TopologyByExample.RatioBlocks
