/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableCoreExample
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Further properties of the countable branch space

Each branch gives compact sets with noncompact intersection. A countable family of
basic neighbourhoods can name only countably many of the branches it can omit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoreExample

instance : Nontrivial Point :=
  ⟨⟨⟨0, 0, 0⟩, ⟨0, 1, 0⟩, by simp⟩⟩

instance : NowhereLocallyCompactSpace Point := ⟨fun _ h ↦ interior_eq_empty h⟩

/-- There is no compact neighbourhood of any point. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Point := by
  intro h
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds (⟨0, 0, 0⟩ : Point)
  have hxi := mem_interior_iff_mem_nhds.mpr hx
  rw [interior_eq_empty hK] at hxi
  exact hxi

instance : PreirreducibleSpace Point where
  isPreirreducible_univ := by
    rintro U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨_, ⟨a, s, F, rfl⟩, _, h⟩ := basis.exists_subset_of_mem_open hx hU
    obtain ⟨_, ⟨b, t, G, rfl⟩, _, h'⟩ := basis.exists_subset_of_mem_open hy hV
    classical
    obtain ⟨q, _, hq⟩ := exists_rat_btwn
      (show min a b - 1 < min a b from sub_lt_self _ zero_lt_one)
    obtain ⟨j, hj, hk⟩ := fresh q 0 (s ∪ t) (F ∪ G)
    simp only [Finset.mem_union, not_or] at hj
    exact ⟨⟨q, 0, j⟩, trivial, h ⟨(lt_min_iff.mp hq).1, hj.1,
      fun k hks ↦ hk k (Finset.mem_union_left _ hks)⟩, h' ⟨(lt_min_iff.mp hq).2, hj.2,
      fun k hkt ↦ hk k (Finset.mem_union_right _ hkt)⟩⟩

private def family (S : Set ℕ) : Index where
  carrier := {x | height x < -1 ∨ (x.q = 0 ∧ x.i ∈ S)}
  nonempty := ⟨-1, -1, by simp, 0, by simp [height]⟩
  bdd := by
    refine ⟨-1, ?_⟩
    rintro _ ⟨q, rfl, i, hi⟩
    exact le_of_not_gt fun h ↦ hi 0 (.inl h)

private theorem family_injective : Function.Injective family := by
  intro S T h
  ext i
  have he := congrArg (fun k : Index ↦ (⟨0, i, 0⟩ : Point) ∈ k.carrier) h
  norm_num [family, height] at he
  exact he

private theorem family_cut (S : Set ℕ) : cut (family S) ≤ -1 :=
  csInf_le (family S).bdd ⟨-1, by simp, 0, by simp [family, height]⟩

private theorem compact_insert_upper (k : Index) (n : ℕ) :
    IsCompact (insert (upper k n) (range (lower k))) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨_, ⟨a, s, F, rfl⟩, hx, hsub⟩ := basis.exists_subset_of_mem_open hi (ho i)
  have hk : k ∉ s := fun h ↦ hx.2.2 k h (.inr (mem_range_self n))
  have hf := finite_missed (F := F) ((le_upper k n).trans_lt hx.1) hk
  have hr : (range (lower k) \ U i).Finite :=
    hf.subset fun _ h ↦ ⟨.inl h.1, fun hu ↦ h.2 (hsub hu)⟩
  obtain ⟨t, ht⟩ := hr.isCompact.elim_finite_subcover U ho
    (fun z hz ↦ hc (mem_insert_of_mem _ hz.1))
  refine ⟨insert i t, ?_⟩
  rintro z (rfl | hz)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  by_cases hu : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hu⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (ht ⟨hz, hu⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hzj⟩

/-- Two compact sets obtained from one branch have noncompact intersection. -/
theorem not_coherentSpace : ¬CoherentSpace Point := by
  intro h
  let k := family ∅
  have hsat (S : Set Point) : IsSaturated S :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _ (compact_insert_upper k 0)
    (hsat _) (compact_insert_upper k 1) (hsat _)
  have he : insert (upper k 0) (range (lower k)) ∩ insert (upper k 1) (range (lower k)) =
      range (lower k) := by
    have hne : upper k 0 ≠ upper k 1 := (upper_injective k).ne zero_ne_one
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  obtain ⟨a, ha, hb⟩ := bounded_below_cut (t := cut k) hc
    (by rintro _ ⟨n, rfl⟩; exact lower_lt k n)
  obtain ⟨n, hn⟩ := ((lower_tendsto k).eventually_const_lt ha).exists
  exact hn.not_ge (hb _ (mem_range_self n)).le

private theorem unused (s : ℕ → ℕ → Finset Index) :
    ∃ S : Set ℕ, ∀ j n, family S ∉ s j n := by
  let A := ⋃ j, ⋃ n, (s j n : Set Index)
  have hA : A.Countable :=
    countable_iUnion fun j ↦ countable_iUnion fun n ↦ (s j n).countable_toSet
  by_contra! h
  have hc : (univ : Set (Set ℕ)).Countable := by
    refine (hA.preimage family_injective).mono fun S _ ↦ ?_
    obtain ⟨j, n, hn⟩ := h S
    exact mem_iUnion₂.mpr ⟨j, n, hn⟩
  have := countable_univ_iff.mp hc
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  obtain ⟨n, hn⟩ := hf {n | n ∉ f n}
  have he : n ∈ f n ↔ n ∉ f n := Set.ext_iff.mp hn n
  exact not_iff_self he.symm

/-- Countably many local bases on the fibre at zero cannot omit all the
branches with cuts below zero. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Point := by
  classical
  intro h
  let x (j : ℕ) : Point := ⟨0, 0, j⟩
  have hb (j : ℕ) : ∃ V : ℕ → Set Point, (𝓝 (x j)).HasAntitoneBasis V := by
    have := h.nhds_generated_countable (x j)
    exact Filter.exists_antitone_basis (𝓝 (x j))
  choose V hV using hb
  have hu (j n : ℕ) : ∃ a s F, x j ∈ basic a s F ∧ basic a s F ⊆ V j n := by
    obtain ⟨U, hsub, ho, hx⟩ := mem_nhds_iff.mp ((hV j).mem n)
    obtain ⟨_, ⟨a, s, F, rfl⟩, hx', hs⟩ := basis.exists_subset_of_mem_open hx ho
    exact ⟨a, s, F, hx', hs.trans hsub⟩
  choose a s F hx hs using hu
  obtain ⟨S, hS⟩ := unused s
  let k := family S
  obtain ⟨j, _, hj⟩ := fresh 0 0 {k} ∅
  have hm : (branch k)ᶜ ∈ 𝓝 (x j) :=
    (isClosed_branch k).isOpen_compl.mem_nhds (hj k (Finset.mem_singleton_self _))
  obtain ⟨n, hn⟩ := (hV j).mem_iff.mp hm
  have ht : cut k < a j n :=
    (family_cut S).trans_lt ((show (-1 : ℝ) < height (x j) by simp [x, height]).trans (hx j n).1)
  have hf := finite_missed (F := F j n) ht (hS j n)
  apply infinite_range_of_injective (upper_injective k)
  exact hf.subset fun z hz ↦ ⟨.inr hz, fun hu ↦ hn (hs j n hu) (.inr hz)⟩

end TopologyByExample.CountableCoreExample
