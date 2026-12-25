/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.CutPointCharacterisations
import Mathlib.Tactic

/-!
# Finite-to-one paths, and finite sets in homogeneous locally connected continua

* In a nondegenerate space in which any two points are joined by an arc there are finite-to-one
  paths with prescribed values at the ends and at one more moment
  (`exists_path_left`, `exists_path_right`).
* The complement of a finite set in a nondegenerate homogeneous locally connected continuum does
  not contain infinitely many disjoint nonempty relatively clopen sets
  (`not_isHomogeneousSpace`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous

/-! ### Finite-to-one paths -/

section Paths

variable {X : Type*} [TopologicalSpace X]

/-- There is a path from `x` to `y` on `[c, d]` which takes every value finitely often. -/
private def Joined' (c d : ℝ) (x y : X) : Prop :=
  ∃ p : ℝ → X, Continuous p ∧ p c = x ∧ p d = y ∧ ∀ w, (Icc c d ∩ p ⁻¹' {w}).Finite

private theorem joined_of_ne [InjectivelyPathConnectedSpace X] {c d : ℝ} (h : c < d) {x y : X}
    (hxy : x ≠ y) : Joined' c d x y := by
  obtain ⟨r, hr⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hd : 0 < d - c := sub_pos.2 h
  refine ⟨fun t ↦ r.extend ((t - c) / (d - c)), by fun_prop, by simp,
    by simp [div_self hd.ne'], fun w ↦ Set.Subsingleton.finite ?_⟩
  have hmem {t : ℝ} (ht : t ∈ Icc c d) : (t - c) / (d - c) ∈ unitInterval :=
    ⟨div_nonneg (sub_nonneg.2 ht.1) hd.le, (div_le_one hd).2 (by linarith [ht.2])⟩
  rintro s ⟨hs, hsw⟩ t ⟨ht, htw⟩
  have h1 : r.extend ((s - c) / (d - c)) = r.extend ((t - c) / (d - c)) := hsw.trans htw.symm
  rw [Path.extend_apply _ (hmem hs), Path.extend_apply _ (hmem ht)] at h1
  have h2 : (s - c) / (d - c) = (t - c) / (d - c) := congrArg Subtype.val (hr h1)
  rw [div_left_inj₀ hd.ne'] at h2
  linarith

private theorem joined_trans {c m d : ℝ} (hcm : c ≤ m) (hmd : m ≤ d) {x y z : X}
    (h : Joined' c m x y) (h' : Joined' m d y z) :
    ∃ p : ℝ → X, Continuous p ∧ p c = x ∧ p m = y ∧ p d = z ∧
      ∀ w, (Icc c d ∩ p ⁻¹' {w}).Finite := by
  obtain ⟨p, hp, hpc, hpm, hpf⟩ := h
  obtain ⟨q, hq, hqm, hqd, hqf⟩ := h'
  refine ⟨fun t ↦ if t ≤ m then p t else q t,
    Continuous.if_le hp hq continuous_id continuous_const ?_, by simp [hcm, hpc],
    by simp [hpm], ?_, fun w ↦ ((hpf w).union (hqf w)).subset ?_⟩
  · rintro t rfl
    exact hpm.trans hqm.symm
  · rcases hmd.eq_or_lt with rfl | h
    · simp [hpm, ← hqd, hqm]
    · simp [h.not_ge, hqd]
  · rintro t ⟨ht, htw⟩
    by_cases h : t ≤ m
    · exact Or.inl ⟨⟨ht.1, h⟩, by simpa [h] using htw⟩
    · exact Or.inr ⟨⟨(not_le.1 h).le, ht.2⟩, by simpa [h] using htw⟩

private theorem joined [InjectivelyPathConnectedSpace X] [Nontrivial X] {c d : ℝ} (h : c < d)
    (x y : X) : Joined' c d x y := by
  by_cases hxy : x = y
  · subst hxy
    obtain ⟨z, hz⟩ := exists_ne x
    have h1 : c < (c + d) / 2 := by linarith
    have h2 : (c + d) / 2 < d := by linarith
    obtain ⟨p, hp, hpc, -, hpd, hpf⟩ := joined_trans h1.le h2.le (joined_of_ne h1 hz.symm)
      (joined_of_ne h2 hz)
    exact ⟨p, hp, hpc, hpd, hpf⟩
  · exact joined_of_ne h hxy

/-- A finite-to-one path with prescribed values at the end `d` and at an earlier moment `s`. -/
public theorem exists_path_left [InjectivelyPathConnectedSpace X] [Nontrivial X] {c s d : ℝ}
    (hcs : c ≤ s) (hsd : s < d) (b y : X) :
    ∃ p : ℝ → X, Continuous p ∧ p s = b ∧ p d = y ∧ ∀ w, (Icc c d ∩ p ⁻¹' {w}).Finite := by
  rcases hcs.eq_or_lt with rfl | h
  · exact joined hsd b y
  · obtain ⟨p, hp, -, h1, h2, h3⟩ := joined_trans h.le hsd.le (joined h b b) (joined hsd b y)
    exact ⟨p, hp, h1, h2, h3⟩

/-- A finite-to-one path with prescribed values at the start `c` and at a later moment `s`. -/
public theorem exists_path_right [InjectivelyPathConnectedSpace X] [Nontrivial X] {c s d : ℝ}
    (hcs : c < s) (hsd : s ≤ d) (y b : X) :
    ∃ p : ℝ → X, Continuous p ∧ p c = y ∧ p s = b ∧ ∀ w, (Icc c d ∩ p ⁻¹' {w}).Finite := by
  rcases hsd.eq_or_lt with rfl | h
  · exact joined hcs y b
  · obtain ⟨p, hp, h1, h2, -, h3⟩ := joined_trans hcs.le h.le (joined hcs y b) (joined h b b)
    exact ⟨p, hp, h1, h2, h3⟩

end Paths

/-! ### Finite sets in homogeneous continua -/

section Homogeneous

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] [ConnectedSpace Y]
  [LocallyConnectedSpace Y] [Nontrivial Y]

/-- In a nondegenerate homogeneous locally connected continuum the complement of a finite set does
not contain infinitely many disjoint nonempty relatively clopen sets. -/
public theorem not_isHomogeneousSpace {F : Set Y} (hF : F.Finite) {W : ℕ → Set Y}
    (hW : ∀ n, IsOpen (W n)) (hne : ∀ n, (W n).Nonempty) (hdis : Pairwise (Disjoint on W))
    (hcl : ∀ n, closure (W n) ⊆ W n ∪ F) : ¬ IsHomogeneousSpace Y := by
  intro hhom
  -- no point is a cut point
  obtain ⟨y₀, -, -, hy₀, -⟩ := Characterisations.exists_two_nonCutPoints_of_compact_connected_t2
    (X := Y) (not_subsingleton_iff_nontrivial.2 inferInstance)
  have hnc (y : Y) : IsPreconnected ({y}ᶜ : Set Y) := by
    obtain ⟨h, rfl⟩ := hhom y₀ y
    have := hy₀.image h h.continuous.continuousOn
    rwa [image_compl_eq h.bijective, image_singleton] at this
  -- components of the sets `W n`
  choose x hx using hne
  let C (n : ℕ) : Set Y := connectedComponentIn (W n) (x n)
  have hCW (n) : C n ⊆ W n := connectedComponentIn_subset _ _
  have hCo (n) : IsOpen (C n) := (hW n).connectedComponentIn
  have hCx (n) : x n ∈ C n := mem_connectedComponentIn (hx n)
  have hCp (n) : IsPreconnected (C n) := isPreconnected_connectedComponentIn
  have hCdis {i j : ℕ} (h : i ≠ j) : Disjoint (C i) (C j) := (hdis h).mono (hCW i) (hCW j)
  have hCcl (n) : closure (C n) ⊆ C n ∪ F := by
    intro p hp
    rcases hcl n (closure_mono (hCW n) hp) with h | h
    · refine Or.inl ?_
      obtain ⟨q, hq, hq'⟩ := mem_closure_iff.1 hp _ (hW n).connectedComponentIn
        (mem_connectedComponentIn h)
      have h1 := connectedComponentIn_eq hq
      have h2 := connectedComponentIn_eq hq'
      change p ∈ connectedComponentIn (W n) (x n)
      rw [h2, ← h1]
      exact mem_connectedComponentIn h
    · exact Or.inr h
  -- every component has two points of `F` in its closure
  have htwo (n) : ∃ q : F × F, q.1 ≠ q.2 ∧ q.1.val ∈ closure (C n) ∧ q.2.val ∈ closure (C n) := by
    by_contra! H
    have hsub : (closure (C n) ∩ F).Subsingleton := by
      intro a ha b hb
      by_contra hab
      exact H (⟨a, ha.2⟩, ⟨b, hb.2⟩) (fun h ↦ hab (congrArg Subtype.val h)) ha.1 hb.1
    obtain ⟨y, hy⟩ : ∃ y, closure (C n) ∩ F ⊆ {y} := by
      rcases hsub.eq_empty_or_singleton with h | ⟨y, h⟩
      · exact ⟨y₀, by rw [h]; exact empty_subset _⟩
      · exact ⟨y, h.subset⟩
    obtain ⟨u, hu, hu'⟩ := (dense_compl_singleton y).inter_open_nonempty _ (hCo n) ⟨_, hCx n⟩
    obtain ⟨v, hv, hv'⟩ := (dense_compl_singleton y).inter_open_nonempty _ (hCo (n + 1))
      ⟨_, hCx (n + 1)⟩
    have hv'' : v ∉ closure (C n) := fun h ↦ by
      obtain ⟨w, hw, hw'⟩ := mem_closure_iff.1 h _ (hCo (n + 1)) hv
      exact (hCdis (Nat.succ_ne_self n)).le_bot ⟨hw, hw'⟩
    obtain ⟨w, -, hw, hw'⟩ := hnc y (C n) (closure (C n))ᶜ (hCo n) isClosed_closure.isOpen_compl
      (fun w hw ↦ by
        by_cases h : w ∈ closure (C n)
        · rcases hCcl n h with h' | h'
          · exact Or.inl h'
          · exact absurd (hy ⟨h, h'⟩) hw
        · exact Or.inr h) ⟨u, hu', hu⟩ ⟨v, hv', hv''⟩
    exact hw' (subset_closure hw)
  choose q hq hq1 hq2 using htwo
  have := hF.to_subtype
  obtain ⟨⟨y, y'⟩, hyy⟩ := Finite.exists_infinite_fiber q
  have hy0 : y ≠ y' := by
    obtain ⟨n, hn⟩ := (Set.infinite_coe_iff.1 hyy).nonempty
    have := hq n
    rwa [show q n = (y, y') from hn] at this
  -- a neighbourhood of `y` without other points of `F` in its closure
  obtain ⟨V, hV, hVc, hVF⟩ := exists_mem_nhds_isClosed_subset
    ((hF.subset (sdiff_subset (t := {y.val}))).isClosed.isOpen_compl.mem_nhds
      (show y.val ∈ (F \ {y.val})ᶜ from fun h ↦ h.2 rfl))
  have hfr {p : Y} (hp : p ∈ frontier (interior V)) : p ∉ F := by
    intro hpF
    rw [isOpen_interior.frontier_eq] at hp
    have hpV : p ∈ V := closure_minimal interior_subset hVc hp.1
    by_cases h : p = y.val
    · exact hp.2 (h ▸ mem_interior_iff_mem_nhds.2 hV)
    · exact hVF hpV ⟨hpF, h⟩
  have hpt (n : q ⁻¹' {(y, y')}) : ∃ p ∈ C n, p ∈ frontier (interior V) := by
    have hn : q n = (y, y') := n.property
    have h1 := hq1 n
    have h2 := hq2 n
    rw [hn] at h1 h2
    have h3 : y'.val ∉ V := fun h ↦ hVF h ⟨y'.property, fun h ↦ hy0 (Subtype.ext h.symm)⟩
    obtain ⟨p, hp, hp'⟩ : (closure (C n) ∩ frontier (interior V)).Nonempty := by
      by_contra! H
      obtain ⟨w, -, hw, hw'⟩ := (hCp n).closure (interior V) (closure (interior V))ᶜ
        isOpen_interior isClosed_closure.isOpen_compl (fun w hw ↦ by
          by_cases h : w ∈ interior V
          · exact Or.inl h
          · refine Or.inr fun h' ↦ ?_
            have : w ∈ closure (C n) ∩ frontier (interior V) :=
              ⟨hw, by rw [isOpen_interior.frontier_eq]; exact ⟨h', h⟩⟩
            rw [H] at this
            exact this) ⟨_, h1, mem_interior_iff_mem_nhds.2 hV⟩
        ⟨_, h2, fun h ↦ h3 (closure_minimal interior_subset hVc h)⟩
      exact hw' (subset_closure hw)
    rcases hCcl n hp with h | h
    · exact ⟨p, h, hp'⟩
    · exact absurd h (hfr hp')
  choose p hpC hpV using hpt
  have hinj : Injective p := by
    intro i j hij
    by_contra h
    exact (hCdis fun h' ↦ h (Subtype.ext h')).le_bot ⟨hpC i, hij ▸ hpC j⟩
  obtain ⟨z, hz, hzacc⟩ := (infinite_range_of_injective hinj).exists_accPt_of_subset_isCompact
    isClosed_frontier.isCompact (range_subset_iff.2 hpV)
  obtain ⟨N, hN, hNp, hNF⟩ := locallyConnectedSpace_iff_connected_subsets.1 inferInstance z _
    (hF.isClosed.isOpen_compl.mem_nhds (hfr hz))
  rw [accPt_iff_nhds] at hzacc
  obtain ⟨_, ⟨hiN, i, rfl⟩, hiz⟩ := hzacc N hN
  obtain ⟨_, ⟨⟨hjN, hji⟩, j, rfl⟩, -⟩ := hzacc (N ∩ {p i}ᶜ)
    (Filter.inter_mem hN (isOpen_compl_singleton.mem_nhds hiz.symm))
  have hij : i.val ≠ j.val := fun h ↦ hji (congrArg p (Subtype.ext h)).symm
  obtain ⟨w, -, hw, hw'⟩ := hNp (C i) (closure (C i))ᶜ (hCo i) isClosed_closure.isOpen_compl
    (fun w hw ↦ by
      by_cases h : w ∈ closure (C i)
      · rcases hCcl i h with h' | h'
        · exact Or.inl h'
        · exact absurd h' (hNF hw)
      · exact Or.inr h) ⟨_, hiN, hpC i⟩ ⟨_, hjN, fun h ↦ by
        obtain ⟨w, hw, hw'⟩ := mem_closure_iff.1 h _ (hCo j) (hpC j)
        exact (hCdis hij).le_bot ⟨hw', hw⟩⟩
  exact hw' (subset_closure hw)

end Homogeneous

end TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous
