/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Core compactness for a countable space of rational heights

Lowering the cutoff gives a way-below neighbourhood. Each exceptional branch
either has finite trace below the new cutoff or contains an upper point covered
by an open set which misses only finitely many points of that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoreExample

/-- A lower ray with finitely many points and branches removed. -/
def basic (a : ℝ) (s : Finset Index) (F : Finset Point) : Set Point :=
  {x | height x < a ∧ x ∉ F ∧ ∀ k ∈ s, x ∉ branch k}

instance : TopologicalSpace Point :=
  generateFrom {U | ∃ a s F, U = basic a s F}

/-- The punctured lower rays form a basis. -/
theorem basis : IsTopologicalBasis {U | ∃ a s F, U = basic a s F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨a, s, F, rfl⟩ _ ⟨b, t, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨min a b, s ∪ t, F ∪ G, rfl⟩, ?_, ?_⟩
    · refine ⟨lt_min hx.1 hy.1, ?_, fun k hk ↦ ?_⟩
      · simp [hx.2.1, hy.2.1]
      · exact (Finset.mem_union.mp hk).elim (hx.2.2 k) (hy.2.2 k)
    · rintro y ⟨h, hF, hs⟩
      simp only [Finset.mem_union, not_or] at hF
      exact ⟨⟨(lt_min_iff.mp h).1, hF.1, fun k hk ↦ hs k (Finset.mem_union_left _ hk)⟩,
        ⟨(lt_min_iff.mp h).2, hF.2, fun k hk ↦ hs k (Finset.mem_union_right _ hk)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨height x + 1, ∅, ∅, rfl⟩, ?_⟩
    simp [basic]

/-- Every punctured lower ray is open. -/
theorem isOpen_basic (a : ℝ) (s : Finset Index) (F : Finset Point) :
    IsOpen (basic a s F) := basis.isOpen ⟨a, s, F, rfl⟩

instance instT1Space : T1Space Point where
  t1 x := by
    classical
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, isOpen_basic (height y + 1) ∅ {x}, ?_⟩)
    · exact fun z hz ↦ by simpa using hz.2.1
    · simp_all [basic]

private theorem finite_exceptions (k : Index) (s : Finset Index) (F : Finset Point)
    (hk : k ∉ s) :
    {x ∈ branch k | x ∈ F ∨ ∃ l ∈ s, x ∈ branch l}.Finite := by
  have h : (⋃ l ∈ (s : Set Index), branch k ∩ branch l).Finite :=
    s.finite_toSet.biUnion fun l hl ↦ branch_inter_finite (by rintro rfl; exact hk hl)
  refine (F.finite_toSet.union h).subset ?_
  rintro x ⟨hx, hF | ⟨l, hl, hxl⟩⟩
  · exact Or.inl hF
  · exact Or.inr (mem_iUnion₂.mpr ⟨l, hl, hx, hxl⟩)

private theorem branch_eventually (k : Index) {p : Point → Prop}
    (hl : ∀ᶠ n in atTop, p (lower k n)) (hu : ∀ᶠ n in atTop, p (upper k n)) :
    {x ∈ branch k | ¬p x}.Finite := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hl hu
  refine ((hl.image (lower k)).union (hu.image (upper k))).subset ?_
  rintro _ ⟨(⟨n, rfl⟩ | ⟨n, rfl⟩), h⟩
  · exact Or.inl ⟨n, h, rfl⟩
  · exact Or.inr ⟨n, h, rfl⟩

/-- A ray above the cut misses only finitely many points of any undeleted branch. -/
theorem finite_missed {k : Index} {a : ℝ} {s : Finset Index} {F : Finset Point}
    (ht : cut k < a) (hk : k ∉ s) : (branch k \ basic a s F).Finite := by
  have h := branch_eventually k (p := fun x ↦ height x < a)
    ((lower_tendsto k).eventually_lt_const ht) ((upper_tendsto k).eventually_lt_const ht)
  refine (h.union (finite_exceptions k s F hk)).subset fun x hx ↦ ?_
  by_cases ha : height x < a
  · right
    refine ⟨hx.1, ?_⟩
    by_contra! he
    exact hx.2 ⟨ha, he.1, he.2⟩
  · exact Or.inl ⟨hx.1, ha⟩

private theorem cover_branch {a b : ℝ} (hba : b < a) (s : Finset Index) (F : Finset Point)
    {𝒰 : Set (Set Point)} (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : basic a s F ⊆ ⋃₀ 𝒰)
    (k : Index) : ∃ W ∈ 𝒰, ((branch k ∩ basic b s F) \ W).Finite := by
  obtain ⟨q, _, hqa⟩ := exists_rat_btwn hba
  obtain ⟨j, hj⟩ := fresh q 0 s F
  obtain ⟨U, hU, _⟩ := mem_sUnion.mp (hc (show (⟨q, 0, j⟩ : Point) ∈ basic a s F from ⟨hqa, hj⟩))
  by_cases hk : k ∈ s
  · exact ⟨U, hU, finite_empty.subset fun x hx ↦ (hx.1.2.2.2 k hk hx.1.1).elim⟩
  by_cases ht : cut k < a
  · have hf := (finite_missed (F := F) ht hk).preimage (upper_injective k).injOn
    obtain ⟨n, hn⟩ := hf.exists_notMem
    have hn' : upper k n ∈ basic a s F :=
      by_contra fun h ↦ hn ⟨Or.inr ⟨n, rfl⟩, h⟩
    obtain ⟨W, hw, hnw⟩ := mem_sUnion.mp (hc hn')
    obtain ⟨_, ⟨c, t, G, rfl⟩, h, hsub⟩ := basis.exists_subset_of_mem_open hnw (ho W hw)
    have hkt : k ∉ t := fun he ↦ h.2.2 k he (Or.inr ⟨n, rfl⟩)
    exact ⟨W, hw, (finite_missed (F := G) ((le_upper k n).trans_lt h.1) hkt).subset
      fun _ hx ↦ ⟨hx.1.1, fun he ↦ hx.2 (hsub he)⟩⟩
  · have hb := hba.trans_le (le_of_not_gt ht)
    have hf := branch_eventually k (p := fun x ↦ b < height x)
      ((lower_tendsto k).eventually_const_lt hb) ((upper_tendsto k).eventually_const_lt hb)
    exact ⟨U, hU, hf.subset fun _ hx ↦ ⟨hx.1.1, not_lt_of_ge hx.1.2.1.le⟩⟩

instance instCoreCompactSpace : CoreCompactSpace Point where
  exists_wayBelowOpen U hU x hx := by
    obtain ⟨_, ⟨a, s, F, rfl⟩, hxa, hsub⟩ := basis.exists_subset_of_mem_open hx hU
    obtain ⟨b, hxb, hba⟩ := exists_between hxa.1
    have hsmall : basic b s F ⊆ U := fun _ h ↦ hsub ⟨h.1.trans hba, h.2⟩
    refine ⟨_, isOpen_basic b s F, ⟨hxb, hxa.2⟩, hsmall, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨q, hbq, hqa⟩ := exists_rat_btwn hba
    obtain ⟨j, hj⟩ := fresh q 0 s F
    have hy : (⟨q, 0, j⟩ : Point) ∈ basic a s F := ⟨hqa, hj⟩
    obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hc (hsub hy))
    obtain ⟨_, ⟨c, t, G, rfl⟩, hyc, hW⟩ := basis.exists_subset_of_mem_open hyw (ho W hw)
    choose A hA hf using cover_branch hba s F ho (hsub.trans hc)
    let B := insert W (A '' (t : Set Index))
    have hB : B ⊆ 𝒰 := insert_subset hw (image_subset_iff.mpr fun k _ ↦ hA k)
    have hfin : B.Finite := (t.finite_toSet.image A).insert W
    have hrest : (basic b s F \ ⋃₀ B).Finite := by
      refine (G.finite_toSet.union (t.finite_toSet.biUnion
        (t := fun k ↦ (branch k ∩ basic b s F) \ A k) fun k _ ↦ hf k)).subset ?_
      rintro z ⟨hz, hn⟩
      by_cases hg : z ∈ G
      · exact Or.inl hg
      right
      by_contra he
      refine hn (mem_sUnion.mpr ⟨W, Or.inl rfl, hW ⟨hz.1.trans (hbq.trans hyc.1), hg, ?_⟩⟩)
      intro k hk hzk
      apply he
      exact mem_iUnion₂.mpr ⟨k, hk, ⟨hzk, hz⟩,
        fun h ↦ hn (mem_sUnion.mpr ⟨A k, Or.inr ⟨k, hk, rfl⟩, h⟩)⟩
    have hcov' : basic b s F \ ⋃₀ B ⊆ ⋃ W ∈ 𝒰, W := by
      rw [← sUnion_eq_biUnion]
      exact sdiff_subset.trans (hsmall.trans hc)
    obtain ⟨D, hd, hd', hcov⟩ := hrest.isCompact.elim_finite_subcover_image ho hcov'
    refine ⟨B ∪ D, union_subset hB hd, hfin.union hd', ?_⟩
    rw [sUnion_union]
    have hr : basic b s F \ ⋃₀ B ⊆ ⋃₀ D := by simpa [sUnion_eq_biUnion] using hcov
    exact fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ hr ⟨hz, h⟩

end TopologyByExample.CountableCoreExample
