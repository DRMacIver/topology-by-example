import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- The underlying real number of a point of the Sorgenfrey line (the two types are the same set).
Using this function keeps the order relations elaborated on `ℝ`. -/
private def ofS (x : SorgenfreyLine) : ℝ := x

/-- The half-open interval `[p, q[` of the Sorgenfrey line, with `q` rational. -/
private def ivl (p : ℝ) (q : ℚ) : Set SorgenfreyLine := {z | p ≤ ofS z ∧ ofS z < q}

/-- The basic open sets `[p, q[` (with `q` rational) of the Sorgenfrey line are open. -/
private theorem isOpen_ivl (p : ℝ) (q : ℚ) (h : p < q) : IsOpen (ivl p q) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{Set.Ico p q}, Set.singleton_subset_iff.2 ⟨p, q, h, rfl⟩, ?_⟩
  rw [Set.sUnion_singleton]
  rfl

/-- If `p` lies outside a closed set `C`, some interval `[p, q[` with `q` rational misses `C`. -/
private theorem exists_Ico_disjoint_of_not_mem (C : Set SorgenfreyLine) (hC : IsClosed C)
    (p : SorgenfreyLine) (hp : p ∉ C) :
    ∃ q : ℚ, ofS p < q ∧ ∀ z : SorgenfreyLine, ofS p ≤ ofS z → ofS z < q → z ∉ C := by
  have hO : IsOpen Cᶜ := hC.isOpen_compl
  rw [isOpen_sorgenfreyLine_iff] at hO
  obtain ⟨S, hS, hcov⟩ := hO
  have hpU : ofS p ∈ ⋃₀ S := by
    rw [← hcov]
    exact hp
  obtain ⟨I, hI, hpI⟩ := Set.mem_sUnion.1 hpU
  obtain ⟨x, q, _, rfl⟩ := hS hI
  refine ⟨q, hpI.2, ?_⟩
  intro z hpz hzq hzC
  have hzI : ofS z ∈ Set.Ico x q := ⟨hpI.1.trans hpz, hzq⟩
  have hzU : ofS z ∈ ⋃₀ S := Set.mem_sUnion.2 ⟨_, hI, hzI⟩
  rw [← hcov] at hzU
  exact hzU hzC

/-- The Sorgenfrey line is `T₁`: every singleton is closed. -/
private theorem sorgenfrey_t1 : T1Space SorgenfreyLine := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun y hy => ?_
  have hy' : ofS y ≠ ofS x := hy
  rcases lt_or_gt_of_ne hy' with h | h
  · obtain ⟨q, hyq, hqx⟩ := exists_rat_btwn h
    refine ⟨ivl (ofS y) q, fun z hz hzx => ?_,
      isOpen_ivl _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have e : ofS z = ofS x := hzx
    have h1 : ofS z < (q : ℝ) := hz.2
    linarith
  · obtain ⟨q, hyq⟩ := exists_rat_gt (ofS y)
    refine ⟨ivl (ofS y) q, fun z hz hzx => ?_,
      isOpen_ivl _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have e : ofS z = ofS x := hzx
    have h1 : ofS y ≤ ofS z := hz.1
    linarith

/-- Engelking 1.5.D.sorgenfrey-normal. The Sorgenfrey line is a normal space in the book's sense
(`T₁` together with the separation of disjoint closed sets by disjoint open sets). -/
theorem sorgenfreyLine_isNormalSpace : IsNormalSpace SorgenfreyLine := by
  refine ⟨sorgenfrey_t1, fun A B hA hB hAB => ?_⟩
  -- For each point of `A` choose a half-open interval `[a, q_a[` missing `B`, and symmetrically.
  have hA' : ∀ a ∈ A, ∃ q : ℚ, ofS a < q ∧
      ∀ z : SorgenfreyLine, ofS a ≤ ofS z → ofS z < q → z ∉ B := by
    intro a ha
    refine exists_Ico_disjoint_of_not_mem B hB a fun hb => ?_
    have : a ∈ A ∩ B := ⟨ha, hb⟩
    rw [hAB] at this
    exact this
  have hB' : ∀ b ∈ B, ∃ q : ℚ, ofS b < q ∧
      ∀ z : SorgenfreyLine, ofS b ≤ ofS z → ofS z < q → z ∉ A := by
    intro b hb
    refine exists_Ico_disjoint_of_not_mem A hA b fun ha => ?_
    have : b ∈ A ∩ B := ⟨ha, hb⟩
    rw [hAB] at this
    exact this
  choose! qA hqA using hA'
  choose! qB hqB using hB'
  -- `U` and `V` are the unions of these intervals.
  refine ⟨⋃ a ∈ A, ivl (ofS a) (qA a),
    ⋃ b ∈ B, ivl (ofS b) (qB b),
    isOpen_biUnion fun a ha => isOpen_ivl _ _ (hqA a ha).1,
    isOpen_biUnion fun b hb => isOpen_ivl _ _ (hqB b hb).1, ?_, ?_, ?_⟩
  · intro a ha
    simp only [Set.mem_iUnion₂]
    exact ⟨a, ha, le_rfl, (hqA a ha).1⟩
  · intro b hb
    simp only [Set.mem_iUnion₂]
    exact ⟨b, hb, le_rfl, (hqB b hb).1⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    intro z hz
    obtain ⟨hzU, hzV⟩ := hz
    simp only [Set.mem_iUnion₂] at hzU hzV
    obtain ⟨a, ha, haz⟩ := hzU
    obtain ⟨b, hb, hbz⟩ := hzV
    have haz1 : ofS a ≤ ofS z := haz.1
    have haz2 : ofS z < (qA a : ℝ) := haz.2
    have hbz1 : ofS b ≤ ofS z := hbz.1
    have hbz2 : ofS z < (qB b : ℝ) := hbz.2
    rcases le_total (ofS a) (ofS b) with hab | hba
    · -- `b` lies in the interval `[a, q_a[`, which misses `B`
      exact (hqA a ha).2 b hab (hbz1.trans_lt haz2) hb
    · -- `a` lies in the interval `[b, q_b[`, which misses `A`
      exact (hqB b hb).2 a hba (haz1.trans_lt hbz2) ha

end Engelking
