/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeSpace
public import TopologyByExample.OpenProblems.Resolved.LargeGuessed
public import TopologyByExample.OpenProblems.Resolved.LargeFew

/-!
# The space of a guessing ladder family is connected and asymmetric

The space of a ladder family is connected, since any two points of the cube are joined by chains of
small steps. If the family treats every sequence of codes, then the coordinate functions of the
cube and the polynomials in the members of the family satisfy the condition of asymmetry, from
which it follows that the space has few operators.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Topology

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type} {g : Ω → (Ω → I) → ℝ}

theorem nontrivial_spc [Nonempty Ω] : Nontrivial (Spc g) := by
  let ξ : Ω := Classical.arbitrary Ω
  refine ⟨pt g fun _ => 0, pt g fun _ => 1, fun h => ?_⟩
  have h1 : ((0 : I) : ℝ) = ((1 : I) : ℝ) := congrFun (congrArg Subtype.val h) (ξ, true)
  simp at h1

theorem connectedSpace_spc [LinearOrder Ω] [WellFoundedLT Ω] {η : Ω → ℕ → Ω}
    [CompactSpace (Spc g)] (hg : LadderFam η g) : ConnectedSpace (Spc g) := by
  classical
  have : Nonempty (Spc g) := ⟨pt g fun _ => 0⟩
  refine { toPreconnectedSpace := preconnectedSpace_iff_clopen.mpr fun s hs => ?_
           toNonempty := this }
  let f : C(Spc g, ℝ) := ⟨s.indicator fun _ => 1, (continuous_const.indicator fun a ha => by
    rw [hs.frontier_eq] at ha
    exact ha.elim)⟩
  have hf1 (z : Spc g) (hz : z ∈ s) : f z = 1 := indicator_of_mem hz fun _ => (1 : ℝ)
  have hf0 (z : Spc g) (hz : z ∉ s) : f z = 0 := indicator_of_notMem hz fun _ => (1 : ℝ)
  obtain ⟨p, hp⟩ := exists_poly_near f (ε := 1 / 4) (by norm_num)
  obtain ⟨H, -, δ, hδ, h1⟩ := uCont_val (B := univ) hg.fam_mem_Icc (p := p)
    (fun _ _ => mem_univ _) (1 / 4) (by norm_num)
  have hstep (x y : Ω → I) (hxy : Close g H δ x y) (hx : pt g x ∈ s) : pt g y ∈ s := by
    by_contra hy
    have h2 := abs_lt.mp (hp (pt g x))
    have h3 := abs_lt.mp (hp (pt g y))
    have h4 := abs_lt.mp (h1 x y hxy)
    rw [hf1 _ hx, poly_pt] at h2
    rw [hf0 _ hy, poly_pt] at h3
    linarith [h2.1, h3.2, h4.2]
  by_cases hs0 : ∃ x, pt g x ∈ s
  · obtain ⟨x, hx⟩ := hs0
    right
    have h2 (y : Ω → I) : pt g y ∈ s := by
      have h3 := hg.chain H hδ x y
      induction h3 with
      | refl => exact hx
      | tail _ h ih => exact hstep _ _ h ih
    exact eq_univ_of_forall fun z => hs.isClosed.closure_subset_iff.mpr
      (range_subset_iff.mpr h2) (denseRange_pt z)
  · left
    push Not at hs0
    by_contra h
    obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp h
    obtain ⟨x, hx⟩ := denseRange_pt.exists_mem_open hs.isOpen ⟨z, hz⟩
    exact hs0 x hx

theorem asymmetric_spc [CompactSpace (Spc g)] (hg : Guessing g) :
    Asymmetric (fun ξ => coord g (ξ, true)) (range (poly g)) := by
  intro p U ν hpD hp hU hUp
  choose P hP using hpD
  have hclip (n : ℕ) (x : Ω → I) : clip (p n) (pt g x) = cut (val g (P n) x) := by
    rw [← poly_pt, hP]
    rfl
  choose z hz using fun ξ n => (hU ξ n).2
  choose q hq hqU using fun ξ n => exists_poly_pos (hU ξ n).1 (hz ξ n)
  have hqU' (ξ : Ω) (n : ℕ) (x : Ω → I) (hx : x ∈ Pos g (q ξ n)) : pt g x ∈ U ξ n :=
    hqU ξ n _ (by rw [poly_pt]; exact hx)
  obtain ⟨α, ζ, M, h1, h2, h3⟩ := hg P q ν
    (fun n m hnm x => by
      rw [← hclip, ← hclip]
      exact hp n m hnm _)
    (fun ξ n => by
      obtain ⟨x, hx⟩ := denseRange_pt.exists_mem_open
        (isOpen_lt continuous_const (poly g (q ξ n)).continuous) ⟨z ξ n, hq ξ n⟩
      exact ⟨x, by rw [mem_ofPred_eq, poly_pt] at hx; exact hx⟩)
    (fun ξ n m x hx => by
      rw [← hclip]
      exact hUp ξ n m _ (hqU' ξ n x hx))
  refine ⟨ζ, M, coord g (α, false), fun n hn z hz => ?_, fun z hz => ?_, ?_⟩
  · have h4 (z : Spc g) : clip (p n) z * coord g (α, false) z =
        clip (p n) z * (clip (p n) z * dir (ν (ζ n) n) (coord g (ζ n, true) z)) := by
      refine denseRange_pt.induction_on z (isClosed_eq (by fun_prop) ?_) fun x => ?_
      · refine (clip (p n)).continuous.mul ((clip (p n)).continuous.mul ?_)
        cases ν (ζ n) n
        · exact continuous_const.sub (coord g (ζ n, true)).continuous
        · exact (coord g (ζ n, true)).continuous
      · by_cases hx : clip (p n) (pt g x) = 0
        · rw [hx, zero_mul, zero_mul]
        · have h5 := h1 n hn x (by rwa [← hclip])
          rw [← hclip] at h5
          exact congrArg (clip (p n) (pt g x) * ·) h5
    exact mul_left_cancel₀ hz (h4 z)
  · rw [mem_closure_iff]
    intro O hO hzO
    obtain ⟨x, hxO, hx⟩ := denseRange_pt.exists_mem_open
      (hO.inter (isOpen_ne_fun (coord g (α, false)).continuous continuous_const)) ⟨z, hzO, hz⟩
    by_contra h
    refine hx (h2 x fun n hn => ?_)
    by_contra h4
    refine h ⟨pt g x, hxO, mem_iUnion₂.mpr ⟨n, hn, ?_⟩⟩
    change clip (p n) (pt g x) ≠ 0
    rwa [hclip]
  · have h4 (N : Set ℕ) : pt g '' (⋃ n ∈ N, Pos g (q (ζ n) n)) ⊆ ⋃ n ∈ N, U (ζ n) n := by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨n, hn, hqU' _ _ _ hx⟩
    exact h3.closure_inter.mono (inter_subset_inter (closure_mono (h4 M)) (closure_mono (h4 Mᶜ)))

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
