/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.SineContinua
import Mathlib.Tactic

/-!
# A surjection between squares without a surjection between the factors

Prajs asked whether there are metric continua `X` and `Y` such that `X × X` can be mapped onto
`Y × Y`, but `X` cannot be mapped onto `Y`. Let `U` and `V` be metric continua such that `U × U`
cannot be mapped onto `V`, and `V × V` cannot be mapped onto `U`. Then `Y = U × V` and the union
`X` of `U × U` and `V × V` with one common point have the desired property. For `X` can be
retracted onto `U × U` and onto `V × V`, so that `X × X` is mapped onto
`(U × U) × (V × V) = Y × Y`. On the other hand, for any map `X → U × V` the second coordinate
omits a point `v` of `V` on the part `U × U`, the first coordinate omits a point `u` of `U` on the
part `V × V`, and so the map omits `(u, v)`.

For `U` we take a segment `C` with a ray on each side which oscillates towards it, and for `V` a
line with such a segment at each end. The line is dense in `V` and path connected, whereas `U` has
no dense path connected subset. And `C` is in the closure of every path component of `U`, whereas
two different path components of `V` are closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SquareSurjections

/-! ### The two continua -/

/-- A segment with a ray on each side. -/
private abbrev U : Set (ℝ × ℝ) := G fun x ↦ |x|

/-- A line with a segment at each end. -/
private abbrev V : Set (ℝ × ℝ) := G fun x ↦ 1 - |x|

private theorem hdU : Continuous fun x : ℝ ↦ |x| := continuous_abs

private theorem hdV : Continuous fun x : ℝ ↦ 1 - |x| := continuous_const.sub continuous_abs

private theorem hdU0 : ∀ x ∈ Icc (-1 : ℝ) 1, 0 ≤ |x| := fun x _ ↦ abs_nonneg x

private theorem hdV0 : ∀ x ∈ Icc (-1 : ℝ) 1, 0 ≤ 1 - |x| := fun _ hx ↦
  sub_nonneg.2 (abs_le.2 hx)

private instance : CompactSpace U := isCompact_iff_compactSpace.1 (isCompact_G hdU)

private instance : CompactSpace V := isCompact_iff_compactSpace.1 (isCompact_G hdV)

/-- The part of `G d` over an interval without zeros of `d` is path connected. -/
private theorem isPathConnected_over {d : ℝ → ℝ} (hd : Continuous d) {J : Set ℝ}
    (hJ : Convex ℝ J) (hne : J.Nonempty) (hJ1 : J ⊆ Icc (-1) 1) (hJd : ∀ x ∈ J, d x ≠ 0) :
    IsPathConnected {p : G d | p.val.1 ∈ J} := by
  have h1 : IsPathConnected ((fun x : ℝ ↦ (x, Real.sin (1 / d x))) '' J) :=
    (hJ.isPathConnected hne).image' (continuousOn_id.prodMk (Real.continuous_sin.comp_continuousOn
      (continuousOn_const.div hd.continuousOn hJd)))
  have h2 : (fun x : ℝ ↦ (x, Real.sin (1 / d x))) '' J ⊆ G d := by
    rintro _ ⟨x, hx, rfl⟩
    exact mem_G (hJ1 hx)
  have h3 := IsPathConnected.preimage_coe (U := G d) h1 h2
  convert! h3 using 1
  ext p
  constructor
  · exact fun hp ↦ ⟨p.val.1, hp, Prod.ext rfl (p.property.2.2 (hJd _ hp)).symm⟩
  · rintro ⟨x, hx, hp⟩
    change p.val.1 ∈ J
    rwa [← hp]

/-- The part of `G d` over a zero of `d` is path connected. -/
private theorem isPathConnected_bar {d : ℝ → ℝ} {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1)
    (h : d x = 0) : IsPathConnected {p : G d | p.val.1 = x} := by
  have h1 : IsPathConnected ((fun y : ℝ ↦ (x, y)) '' Icc (-1) 1) :=
    ((convex_Icc (-1 : ℝ) 1).isPathConnected ⟨0, by simp⟩).image (by fun_prop)
  have h2 : (fun y : ℝ ↦ (x, y)) '' Icc (-1) 1 ⊆ G d := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hx, hy, fun h' ↦ absurd h h'⟩
  have h3 := IsPathConnected.preimage_coe (U := G d) h1 h2
  convert! h3 using 1
  ext p
  constructor
  · rintro rfl
    exact ⟨p.val.2, p.property.2.1, rfl⟩
  · rintro ⟨y, -, hp⟩
    exact (congrArg Prod.fst hp).symm

/-- The middle of the segment of `U`. -/
private def centre : U := ⟨(0, 0), by simp, by simp, by simp⟩

/-- Every point of `U` is in a path connected set whose closure contains the centre. -/
private theorem exists_pathConnected (u : U) : ∃ P : Set U, IsPathConnected P ∧ u ∈ P ∧
    centre ∈ closure P := by
  have hcl {P : Set U} {S : Set (ℝ × ℝ)} (hS : S ⊆ (↑) '' P) (h : ((0, 0) : ℝ × ℝ) ∈ closure S) :
      centre ∈ closure P := by
    rw [closure_subtype]
    exact closure_mono hS h
  rcases lt_trichotomy u.val.1 0 with h | h | h
  · refine ⟨{p | p.val.1 ∈ Ico (-1) 0}, isPathConnected_over hdU (convex_Ico _ _) ⟨-1, by simp⟩
      (fun x hx ↦ ⟨hx.1, hx.2.le.trans zero_le_one⟩) (fun x hx ↦ (abs_pos_of_neg hx.2).ne'),
      ⟨u.property.1.1, h⟩, ?_⟩
    refine hcl subset_rfl ?_
    have := mem_closure_G (S := (↑) '' {p : U | p.val.1 ∈ Ico (-1 : ℝ) 0}) (z := fun w ↦ -w)
      (by fun_prop) (fun w hw ↦ ?_) (y := 0) (by simp)
    · simpa using this
    · have h1 : |-w| = w := by rw [abs_neg, abs_of_pos hw.1]
      have h2 := mem_G (d := fun x ↦ |x|) (x := -w) ⟨by linarith [hw.2], by linarith [hw.1]⟩
      rw [h1] at h2
      exact ⟨⟨_, h2⟩, ⟨by dsimp only; linarith [hw.2], by dsimp only; linarith [hw.1]⟩, rfl⟩
  · exact ⟨{p | p.val.1 = 0}, isPathConnected_bar (by simp) abs_zero, h, subset_closure rfl⟩
  · refine ⟨{p | p.val.1 ∈ Ioc 0 1}, isPathConnected_over hdU (convex_Ioc _ _) ⟨1, by simp⟩
      (fun x hx ↦ ⟨by linarith [hx.1], hx.2⟩) (fun x hx ↦ (abs_pos_of_pos hx.1).ne'),
      ⟨h, u.property.1.2⟩, ?_⟩
    refine hcl subset_rfl ?_
    have := mem_closure_G (S := (↑) '' {p : U | p.val.1 ∈ Ioc (0 : ℝ) 1}) (z := fun w ↦ w)
      (by fun_prop) (fun w hw ↦ ?_) (y := 0) (by simp)
    · simpa using this
    · have h2 := mem_G (d := fun x ↦ |x|) (x := w) ⟨by linarith [hw.1], hw.2⟩
      rw [abs_of_pos hw.1] at h2
      exact ⟨⟨_, h2⟩, hw, rfl⟩

/-- The line in `V`. -/
private def line : Set V := {p | p.val.1 ∈ Ioo (-1) 1}

private theorem isPathConnected_line : IsPathConnected line :=
  isPathConnected_over hdV (convex_Ioo _ _) ⟨0, by simp⟩ Ioo_subset_Icc_self fun x hx ↦
    (sub_pos.2 (abs_lt.2 hx)).ne'

private theorem dense_line : Dense line := by
  intro p
  rw [closure_subtype]
  have hl {w : ℝ} (hw : w ∈ Ioc (0 : ℝ) 1) {x : ℝ} (hx : |x| = 1 - w) :
      (x, Real.sin (1 / w)) ∈ ((↑) '' line : Set (ℝ × ℝ)) := by
    have h1 : |x| < 1 := by linarith [hw.1]
    have h2 := mem_G (d := fun x ↦ 1 - |x|) (x := x) (abs_le.1 h1.le)
    rw [hx, sub_sub_cancel] at h2
    exact ⟨⟨_, h2⟩, abs_lt.1 h1, rfl⟩
  rcases p.property.1.1.eq_or_lt with h | h
  · have := mem_closure_G (S := (↑) '' line) (z := fun w ↦ w - 1) (by fun_prop)
      (fun w hw ↦ hl hw (by rw [abs_of_nonpos (by linarith [hw.2])]; ring)) p.property.2.1
    rwa [zero_sub, h] at this
  rcases p.property.1.2.eq_or_lt with h' | h'
  · have := mem_closure_G (S := (↑) '' line) (z := fun w ↦ 1 - w) (by fun_prop)
      (fun w hw ↦ hl hw (abs_of_nonneg (by linarith [hw.2]))) p.property.2.1
    rwa [sub_zero, ← h'] at this
  · exact subset_closure ⟨p, ⟨h, h'⟩, rfl⟩

private instance : ConnectedSpace U := by
  refine { toNonempty := ⟨centre⟩, isPreconnected_univ := ?_ }
  refine isPreconnected_of_forall centre fun u _ ↦ ?_
  obtain ⟨P, hP, hu, hc⟩ := exists_pathConnected u
  exact ⟨closure P, subset_univ _, hc, subset_closure hu, hP.isConnected.isPreconnected.closure⟩

private instance : ConnectedSpace V := by
  have h := isPathConnected_line.isConnected.closure
  rw [dense_line.closure_eq] at h
  exact connectedSpace_iff_univ.2 h

private theorem endpoint_mem {x : ℝ} (hx : |x| = 1) : ((x, 0) : ℝ × ℝ) ∈ V :=
  ⟨abs_le.1 hx.le, by simp, fun h ↦ absurd (by simp [hx]) h⟩

private theorem side_mem {x : ℝ} (hx : |x| = 1) : ((x, Real.sin 1) : ℝ × ℝ) ∈ U :=
  ⟨abs_le.1 hx.le, ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩, fun _ ↦ by simp [hx]⟩

/-! ### No surjections -/

private theorem not_surjective_U {f : U × U → V} (hf : Continuous f) : ¬ Surjective f := by
  intro hs
  -- the image of the centre lies over each end
  have key {e : ℝ} (he : |e| = 1) : (f (centre, centre)).val.1 = e := by
    obtain ⟨⟨u, u'⟩, hu⟩ := hs ⟨(e, 0), endpoint_mem he⟩
    obtain ⟨P, hP, huP, hcP⟩ := exists_pathConnected u
    obtain ⟨P', hP', huP', hcP'⟩ := exists_pathConnected u'
    have h1 : IsPathConnected (f '' P ×ˢ P') := (hP.prod hP').image hf
    have h2 (q) (hq : q ∈ P ×ˢ P') : |(f q).val.1| = 1 := by
      have := zero_of_isPathConnected h1 hdV hdV0 (p := f (u, u')) (q := f q)
        ⟨_, ⟨huP, huP'⟩, rfl⟩ ⟨_, hq, rfl⟩ (by rw [hu]; simp [he])
      linarith
    have h3 : ∀ q ∈ P ×ˢ P', (f q).val.1 = e := by
      intro q hq
      have h4 : IsPreconnected ((fun q ↦ (f q).val.1) '' P ×ˢ P') :=
        (hP.prod hP').isConnected.isPreconnected.image _ (by fun_prop)
      by_contra h5
      have h6 : (f (u, u')).val.1 = e := by rw [hu]
      have h7 : (0 : ℝ) ∈ (fun q ↦ (f q).val.1) '' P ×ˢ P' := by
        have h8 := h2 q hq
        rcases (abs_eq zero_le_one).1 he with rfl | rfl <;>
          rcases (abs_eq zero_le_one).1 h8 with h | h
        · exact absurd h h5
        · exact h4.ordConnected.out ⟨q, hq, h⟩ ⟨(u, u'), ⟨huP, huP'⟩, h6⟩ (by simp)
        · exact h4.ordConnected.out ⟨(u, u'), ⟨huP, huP'⟩, h6⟩ ⟨q, hq, h⟩ (by simp)
        · exact absurd h h5
      obtain ⟨r, hr, hr0⟩ := h7
      have h9 := h2 r hr
      have hr0 : (f r).val.1 = 0 := hr0
      rw [hr0, abs_zero] at h9
      exact zero_ne_one h9
    have hcl : IsClosed {q : U × U | (f q).val.1 = e} := isClosed_eq (by fun_prop) continuous_const
    refine closure_minimal (fun q hq ↦ h3 q hq) hcl (?_ : (centre, centre) ∈ closure (P ×ˢ P'))
    rw [closure_prod_eq]
    exact ⟨hcP, hcP'⟩
  have h := (key (e := 1) (by simp)).symm.trans (key (e := -1) (by simp))
  norm_num at h

private theorem not_surjective_V {g : V × V → U} (hg : Continuous g) : ¬ Surjective g := by
  intro hs
  have hd : Dense (line ×ˢ line) := dense_line.prod dense_line
  have h1 := isPathConnected_line.prod isPathConnected_line
  obtain ⟨p, hp⟩ := h1.nonempty
  obtain ⟨a, ha⟩ := hs ⟨(1, Real.sin 1), side_mem (by simp)⟩
  obtain ⟨b, hb⟩ := hs ⟨(-1, Real.sin 1), side_mem (by simp)⟩
  have hc : Continuous fun q ↦ (g q).val.1 := by fun_prop
  -- a closed condition which holds on the dense set holds everywhere
  have hall {T : Set ℝ} (hT : IsClosed T) (h : ∀ q ∈ line ×ˢ line, (g q).val.1 ∈ T) (q) :
      (g q).val.1 ∈ T :=
    closure_minimal (s := line ×ˢ line) (t := {q | (g q).val.1 ∈ T}) h (hT.preimage hc) (hd q)
  by_cases h0 : ∃ q ∈ line ×ˢ line, (g q).val.1 = 0
  · obtain ⟨q, hq, hq0⟩ := h0
    have h2 := hall (isClosed_singleton (x := (0 : ℝ))) (fun r hr ↦ abs_eq_zero.1
      (zero_of_isPathConnected (h1.image hg) hdU hdU0 (p := g q) (q := g r) ⟨_, hq, rfl⟩
        ⟨_, hr, rfl⟩ (by simp [hq0]))) a
    rw [ha] at h2
    exact one_ne_zero h2
  · push Not at h0
    have h4 : IsPreconnected ((fun q ↦ (g q).val.1) '' line ×ˢ line) :=
      h1.isConnected.isPreconnected.image _ hc.continuousOn
    have h5 {q r} (hq : q ∈ line ×ˢ line) (hr : r ∈ line ×ˢ line) (h : (g q).val.1 < 0)
        (h' : 0 < (g r).val.1) : False := by
      obtain ⟨s, hs, hs0⟩ := h4.ordConnected.out ⟨q, hq, rfl⟩ ⟨r, hr, rfl⟩ ⟨h.le, h'.le⟩
      exact h0 s hs hs0
    rcases lt_or_gt_of_ne (h0 p hp) with h | h
    · have h2 := hall isClosed_Iic (fun r hr ↦ not_lt.1 fun h' ↦ h5 hp hr h h') a
      rw [ha] at h2
      exact absurd h2 (by simp)
    · have h2 := hall isClosed_Ici (fun r hr ↦ not_lt.1 fun h' ↦ h5 hr hp h' h) b
      rw [hb] at h2
      exact absurd h2 (by simp)

/-! ### The wedge -/

/-- A point of `V`. -/
private def base : V := ⟨(1, 0), endpoint_mem (by simp)⟩

/-- The union of `U × U` and `V × V` with one common point. -/
private def Wedge : Set ((U × U) × (V × V)) := {p | p.1 = (centre, centre) ∨ p.2 = (base, base)}

private theorem isMetricContinuum_wedge : IsMetricContinuum Wedge := by
  have hcl : IsClosed Wedge := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have h1 : IsPreconnected ((fun p : U × U ↦ (p, (base, base))) '' univ) :=
    isPreconnected_univ.image _ (by fun_prop)
  have h2 : IsPreconnected ((fun q : V × V ↦ ((centre, centre), q)) '' univ) :=
    isPreconnected_univ.image _ (by fun_prop)
  have h3 : IsConnected Wedge := by
    refine ⟨⟨((centre, centre), (base, base)), Or.inl rfl⟩, ?_⟩
    have m1 : ((centre, centre), (base, base)) ∈
        (fun p : U × U ↦ (p, ((base, base) : V × V))) '' univ := ⟨(centre, centre), mem_univ _, rfl⟩
    have m2 : ((centre, centre), (base, base)) ∈
        (fun q : V × V ↦ (((centre, centre) : U × U), q)) '' univ := ⟨(base, base), mem_univ _, rfl⟩
    have h4 := IsPreconnected.union ((centre, centre), (base, base)) m1 m2 h1 h2
    convert! h4 using 1
    ext ⟨p, q⟩
    constructor
    · rintro (h | h)
      · exact Or.inr ⟨q, mem_univ _, Prod.ext (Eq.symm h) rfl⟩
      · exact Or.inl ⟨p, mem_univ _, Prod.ext rfl (Eq.symm h)⟩
    · rintro (⟨p, -, h⟩ | ⟨p, -, h⟩)
      · exact Or.inr (congrArg Prod.snd h).symm
      · exact Or.inl (congrArg Prod.fst h).symm
  refine ⟨⟨?_, isCompact_iff_compactSpace.1 hcl.isCompact, isConnected_iff_connectedSpace.1 h3,
    inferInstance⟩, inferInstance⟩
  refine ⟨⟨((centre, centre), (base, base)), Or.inl rfl⟩,
    ⟨((⟨(1, Real.sin 1), side_mem (by simp)⟩, centre), (base, base)), Or.inr rfl⟩, fun h ↦ ?_⟩
  exact zero_ne_one (congrArg (fun p : Wedge ↦ p.val.1.1.val.1) h)

private theorem isMetricContinuum_prod : IsMetricContinuum (U × V) := by
  refine ⟨⟨⟨(centre, base), (⟨(1, Real.sin 1), side_mem (by simp)⟩, base), fun h ↦ ?_⟩,
    inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  exact zero_ne_one (congrArg (fun p : U × V ↦ p.1.val.1) h)

/-- There are metric continua `X` and `Y` such that `X × X` can be mapped onto `Y × Y`, but `X`
cannot be mapped onto `Y`. -/
public theorem op2523 :
    PearlTopologyProceedings2.PrajsSquaresSurjectionWithoutFactorSurjection := by
  refine ⟨Wedge, U × V, inferInstance, inferInstance, isMetricContinuum_wedge,
    isMetricContinuum_prod, ?_, ?_⟩
  · refine ⟨fun p ↦ ((p.1.val.1.1, p.2.val.2.1), (p.1.val.1.2, p.2.val.2.2)), by fun_prop, ?_⟩
    rintro ⟨⟨u, v⟩, ⟨u', v'⟩⟩
    exact ⟨(⟨((u, u'), (base, base)), Or.inr rfl⟩, ⟨((centre, centre), (v, v')), Or.inl rfl⟩), rfl⟩
  · rintro ⟨h, hh, hs⟩
    have h1 := not_surjective_U
      (f := fun p : U × U ↦ (h ⟨(p, (base, base)), Or.inr rfl⟩).2) (by fun_prop)
    have h2 := not_surjective_V
      (g := fun q : V × V ↦ (h ⟨((centre, centre), q), Or.inl rfl⟩).1) (by fun_prop)
    simp only [Surjective, not_forall, not_exists] at h1 h2
    obtain ⟨v, hv⟩ := h1
    obtain ⟨u, hu⟩ := h2
    obtain ⟨⟨⟨p, q⟩, hpq⟩, hx⟩ := hs (u, v)
    rcases hpq with h' | h'
    · obtain rfl : p = (centre, centre) := h'
      exact hu q (congrArg Prod.fst hx)
    · obtain rfl : q = (base, base) := h'
      exact hv p (congrArg Prod.snd hx)

end TopologyByExample.OpenProblems.Resolved.SquareSurjections
