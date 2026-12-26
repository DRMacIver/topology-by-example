/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.TriodArrangement
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Compact spaces which are cleavable over the simple triod

Let `X` be a compact Hausdorff space such that for every subset `A` of `X` there is a continuous map
`f` from `X` to the simple triod with `f ⁻¹' (f '' A) = A`. Then `X` embeds in the simple triod.
This answers a question of Arhangel'skii and Thompson.

The space is metrizable, every component is a point, an arc or a simple triod, and at most one point
is the centre of a triod or an inner point of an arc which is a limit of points outside of the arc.
We map the component of this point to the triod such that the point goes to the centre, and arrange
the other components along the three legs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

section

variable {X : Type} [MetricSpace X] [CompactSpace X] {f : X → Tri} {S : Set X}

/-- The case in which one of the components is a triod. -/
private theorem exists_of_centre (h : IsCleavableOver X Tri) (hf : Generic f S ∅) {b : X}
    (hb : Centre f (connectedComponent b) b) :
    ∃ F : X → Tri, Continuous F ∧ Function.Injective F := by
  have hK := isPreconnected_connectedComponent (x := b)
  have hKc := isClosed_connectedComponent (x := b)
  have hi := hf.injOn hK hKc
  have hbK : b ∈ connectedComponent b := mem_connectedComponent
  have hg : ∀ i, Continuous fun x ↦ (f x).val i := fun i ↦ (Tri.continuous_coord i).comp hf.cont
  have hbad : ∀ x, Bad f x → x = b := fun x hx ↦ hx.eq h hf (.inl hb)
  obtain ⟨H, hH, hH0, hHpos, hHi, hH1⟩ := exists_height hf (p := b)
    (fun x hx ↦ (hbad x (.inl hx)).symm ▸ hbK) (fun x hx ↦ (hbad x (hx.bad f)).symm ▸ hbK)
  choose d hdK hd using fun i ↦ hKc.isCompact.exists_isMaxOn ⟨b, hbK⟩ (hg i).continuousOn
  have hmax : ∀ i, ∀ x ∈ connectedComponent b, (f x).val i ≤ (f (d i)).val i := fun i x hx ↦
    hd i hx
  have hdpos : ∀ i, 0 < (f (d i)).val i := fun i ↦ by
    obtain ⟨x, hx, hx0⟩ := hb.2 i
    exact hx0.trans_le (hmax i x hx)
  obtain ⟨U, hU⟩ := exists_parts (p := b) d (fun i ↦ {x | 0 < (f x).val i})
    (fun i ↦ isOpen_lt continuous_const (hg i)) (fun i j x hx hx' ↦ by
      by_contra hij
      exact (hx' : 0 < (f x).val j).ne' (Tri.eq_zero (Ne.symm hij) hx)) (fun x hx hxc ↦ by
      have h0 : ∃ i, 0 < (f x).val i := by
        by_contra! hc
        have h1 : x = b := hi hx hbK (Subtype.ext (funext fun i ↦
          (le_antisymm (hc i) (Tri.nonneg _ _)).trans (hb.1 i).symm))
        exact hb.notMem_closure h hf (h1 ▸ hxc)
      obtain ⟨i, hi0⟩ := h0
      refine ⟨i, ?_, hi0⟩
      by_contra hne
      have hlt : (f x).val i < (f (d i)).val i := lt_of_le_of_ne (hmax i x hx) fun h2 ↦
        hne (hi hx (hdK i) (Tri.ext_pos h2 hi0))
      have hxb : x = b := by
        refine hbad x (.inr ⟨⟨connectedComponent b ∩ {y | (f x).val i / 2 ≤ (f y).val i},
          fun y ↦ (f y).val i, ?_, isPreconnected_ge hK (hg i) ?_,
          hKc.inter (isClosed_le continuous_const (hg i)), hg i, ?_, ⟨hx, ?_⟩, ?_,
          d i, ⟨hdK i, ?_⟩, hlt⟩, ?_⟩)
        · rw [← connectedComponent_eq hx]
          exact inter_subset_left
        · intro y hy z hz
          have h2 : (f y).val i = (f x).val i / 2 := hy.2
          have h3 : (f z).val i = (f x).val i / 2 := hz.2
          exact hi hy.1 hz.1 (Tri.ext_pos (h2.trans h3.symm) (h2 ▸ half_pos hi0))
        · intro y hy z hz hyz
          have h2 : (f x).val i / 2 ≤ (f y).val i := hy.2
          exact hi hy.1 hz.1 (Tri.ext_pos hyz ((half_pos hi0).trans_le h2))
        · change _ ≤ (f x).val i
          linarith
        · obtain ⟨y, hy, hy'⟩ := hK.intermediate_value hbK hx (hg i).continuousOn
            (show (f x).val i / 2 ∈ Icc ((f b).val i) ((f x).val i) by
              rw [hb.1 i]
              constructor <;> linarith)
          have hy2 : (f y).val i = (f x).val i / 2 := hy'
          refine ⟨y, ⟨hy, hy2.ge⟩, ?_⟩
          change (f y).val i < (f x).val i
          linarith
        · change _ ≤ (f (d i)).val i
          linarith
        · rwa [← connectedComponent_eq hx]
      exact hi0.ne' (hxb ▸ hb.1 i))
  let half : Tri → Tri := fun w ↦ ⟨fun i ↦ w.val i / 2, fun i ↦
    ⟨div_nonneg (Tri.nonneg w i) zero_le_two, by linarith [Tri.le_one w i]⟩, fun i j hij ↦
    (w.property.2 i j hij).imp (fun h ↦ div_eq_zero_iff.2 (.inl h))
      fun h ↦ div_eq_zero_iff.2 (.inl h)⟩
  have hhalf : Continuous half := Continuous.subtype_mk (continuous_pi fun i ↦
    (Tri.continuous_coord i).div_const 2) _
  refine exists_map hU hH hH0 hHpos hHi hH1 (hhalf.comp hf.cont) (fun x hx y hy hxy ↦ ?_) hdK
    (fun i x hx ↦ div_le_div_of_nonneg_right (hmax i x hx) zero_le_two) (fun i j hij ↦ ?_)
    fun i ↦ div_le_div_of_nonneg_right (Tri.le_one _ _) zero_le_two
  · refine hi hx hy (Subtype.ext (funext fun i ↦ ?_))
    have h1 : (f x).val i / 2 = (f y).val i / 2 := congrArg (fun w : Tri ↦ w.val i) hxy
    linarith
  · change (f (d i)).val j / 2 = 0
    rw [Tri.eq_zero hij (hdpos i), zero_div]

/-- The map from the line to the triod which sends `β` to the centre. -/
private noncomputable def fold (β s : ℝ) : Tri :=
  if β ≤ s then Tri.leg 0 ((s - β) / 4) else Tri.leg 1 ((β - s) / 4)

private theorem continuous_fold (β : ℝ) : Continuous (fold β) := by
  refine Continuous.if_le ((Tri.continuous_leg 0).comp (by fun_prop))
    ((Tri.continuous_leg 1).comp (by fun_prop)) continuous_const continuous_id fun s hs ↦ ?_
  subst hs
  rw [sub_self, zero_div]
  refine Subtype.ext (funext fun i ↦ ?_)
  have h0 : ∀ i j, (Tri.leg i 0).val j = 0 := fun i j ↦ by
    by_cases h : j = i
    · rw [h, Tri.leg_same ⟨le_rfl, zero_le_one⟩]
    · exact Tri.leg_ne h 0
  rw [h0, h0]

private theorem fold_coord {β s : ℝ} (hβ : |β| ≤ 1) (hs : |s| ≤ 1) :
    (fold β s).val 0 = max 0 ((s - β) / 4) ∧ (fold β s).val 1 = max 0 ((β - s) / 4) ∧
      (fold β s).val 2 = 0 := by
  rw [abs_le] at hβ hs
  unfold fold
  split_ifs with h
  · refine ⟨?_, ?_, Tri.leg_ne (by decide) _⟩
    · rw [Tri.leg_same ⟨by linarith, by linarith⟩, max_eq_right (by linarith)]
    · rw [Tri.leg_ne (by decide), max_eq_left (by linarith)]
  · refine ⟨?_, ?_, Tri.leg_ne (by decide) _⟩
    · rw [Tri.leg_ne (by decide), max_eq_left (by linarith)]
    · rw [Tri.leg_same ⟨by linarith, by linarith⟩, max_eq_right (by linarith)]

/-- The case in which one of the components is an arc and there are no triods. -/
private theorem exists_of_arc (hf : Generic f S ∅) {b : X} {u : X → ℝ} (hu : Continuous u)
    (hi : InjOn u (connectedComponent b)) (hu1 : ∀ x, |u x| ≤ 1)
    (hlo : ∃ y ∈ connectedComponent b, u y < u b) (hhi : ∃ y ∈ connectedComponent b, u b < u y)
    (hcen : ∀ x, ¬ Centre f (connectedComponent x) x) (hlim : ∀ x, Limit x → x = b) :
    ∃ F : X → Tri, Continuous F ∧ Function.Injective F := by
  have hKc := isClosed_connectedComponent (x := b)
  have hbK : b ∈ connectedComponent b := mem_connectedComponent
  obtain ⟨H, hH, hH0, hHpos, hHi, hH1⟩ := exists_height hf (p := b)
    (fun x hx ↦ (hcen x hx).elim) (fun x hx ↦ (hlim x hx).symm ▸ hbK)
  obtain ⟨lo, hloK, hlo'⟩ := hKc.isCompact.exists_isMinOn ⟨b, hbK⟩ hu.continuousOn
  obtain ⟨hi', hhiK, hhi'⟩ := hKc.isCompact.exists_isMaxOn ⟨b, hbK⟩ hu.continuousOn
  have h1 : ∀ x ∈ connectedComponent b, u lo ≤ u x := fun x hx ↦ hlo' hx
  have h2 : ∀ x ∈ connectedComponent b, u x ≤ u hi' := fun x hx ↦ hhi' hx
  have hlb : u lo < u b := by
    obtain ⟨y, hy, hyb⟩ := hlo
    exact (h1 y hy).trans_lt hyb
  have hbh : u b < u hi' := by
    obtain ⟨y, hy, hyb⟩ := hhi
    exact hyb.trans_le (h2 y hy)
  obtain ⟨m, hm, hm'⟩ := exists_between hlb
  obtain ⟨M, hM, hM'⟩ := exists_between hbh
  obtain ⟨U, hU⟩ := exists_parts (p := b) ![hi', lo, b]
    ![{x | M < u x}, {x | u x < m}, {x | m < u x} ∩ {x | u x < M}]
    (by
      intro i
      fin_cases i
      · exact isOpen_lt continuous_const hu
      · exact isOpen_lt hu continuous_const
      · exact (isOpen_lt continuous_const hu).inter (isOpen_lt hu continuous_const))
    (by
      have h01 : ∀ x, M < u x → u x < m → False := fun x h3 h4 ↦ by linarith
      have h02 : ∀ x, M < u x → m < u x ∧ u x < M → False := fun x h3 h4 ↦ by linarith [h4.2]
      have h12 : ∀ x, u x < m → m < u x ∧ u x < M → False := fun x h3 h4 ↦ by linarith [h4.1]
      intro i j x hx hx'
      fin_cases i <;> fin_cases j
      · rfl
      · exact (h01 x hx hx').elim
      · exact (h02 x hx hx').elim
      · exact (h01 x hx' hx).elim
      · rfl
      · exact (h12 x hx hx').elim
      · exact (h02 x hx' hx).elim
      · exact (h12 x hx' hx).elim
      · rfl)
    (by
      intro x hx hxc
      by_cases h3 : u hi' ≤ u x
      · have h4 : x = hi' := hi hx hhiK (le_antisymm (h2 x hx) h3)
        exact ⟨0, h4, h4 ▸ hM'⟩
      by_cases h5 : u x ≤ u lo
      · have h4 : x = lo := hi hx hloK (le_antisymm h5 (h1 x hx))
        exact ⟨1, h4, h4 ▸ hm⟩
      have h4 : x = b := by
        refine hlim x ?_
        rw [Limit, ← connectedComponent_eq hx]
        exact ⟨hxc, u, hu, hi, ⟨lo, hloK, not_le.1 h5⟩, hi', hhiK, not_le.1 h3⟩
      exact ⟨2, h4, h4 ▸ ⟨hm', hM⟩⟩)
  have hc := fun x ↦ fold_coord (hu1 b) (hu1 x)
  have hab := fun x ↦ abs_le.1 (hu1 x)
  refine exists_map hU hH hH0 hHpos hHi hH1 ((continuous_fold (u b)).comp hu)
    (fun x hx y hy hxy ↦ ?_) ?_ ?_ ?_ ?_
  · refine hi hx hy ?_
    have h3 : max 0 ((u x - u b) / 4) = max 0 ((u y - u b) / 4) := by
      rw [← (hc x).1, ← (hc y).1]
      exact congrArg (fun w : Tri ↦ w.val 0) hxy
    have h4 : max 0 ((u b - u x) / 4) = max 0 ((u b - u y) / 4) := by
      rw [← (hc x).2.1, ← (hc y).2.1]
      exact congrArg (fun w : Tri ↦ w.val 1) hxy
    rcases max_cases 0 ((u x - u b) / 4) with h5 | h5 <;>
      rcases max_cases 0 ((u y - u b) / 4) with h6 | h6 <;>
      rcases max_cases 0 ((u b - u x) / 4) with h7 | h7 <;>
      rcases max_cases 0 ((u b - u y) / 4) with h8 | h8 <;> linarith
  · intro i
    fin_cases i
    · exact hhiK
    · exact hloK
    · exact hbK
  · intro i x hx
    fin_cases i
    · change (fold (u b) (u x)).val 0 ≤ (fold (u b) (u hi')).val 0
      rw [(hc x).1, (hc hi').1]
      exact max_le_max le_rfl (by linarith [h2 x hx])
    · change (fold (u b) (u x)).val 1 ≤ (fold (u b) (u lo)).val 1
      rw [(hc x).2.1, (hc lo).2.1]
      exact max_le_max le_rfl (by linarith [h1 x hx])
    · change (fold (u b) (u x)).val 2 ≤ (fold (u b) (u b)).val 2
      rw [(hc x).2.2, (hc b).2.2]
  · have hb0 : ∀ j, (fold (u b) (u b)).val j = 0 := by
      intro j
      fin_cases j
      · exact (hc b).1.trans (by rw [sub_self, zero_div, max_self])
      · exact (hc b).2.1.trans (by rw [sub_self, zero_div, max_self])
      · exact (hc b).2.2
    have hh : 0 < (fold (u b) (u hi')).val 0 := by
      rw [(hc hi').1]
      exact lt_max_of_lt_right (by linarith)
    have hl : 0 < (fold (u b) (u lo)).val 1 := by
      rw [(hc lo).2.1]
      exact lt_max_of_lt_right (by linarith)
    intro i j hij
    fin_cases i
    · exact Tri.eq_zero hij hh
    · exact Tri.eq_zero hij hl
    · exact hb0 j
  · intro i
    fin_cases i
    · change (fold (u b) (u hi')).val 0 ≤ 1 / 2
      rw [(hc hi').1]
      exact max_le (by norm_num) (by linarith [hab hi', hab b])
    · change (fold (u b) (u lo)).val 1 ≤ 1 / 2
      rw [(hc lo).2.1]
      exact max_le (by norm_num) (by linarith [hab lo, hab b])
    · change (fold (u b) (u b)).val 2 ≤ 1 / 2
      rw [(hc b).2.2]
      norm_num

/-- The case in which all the components are points. -/
private theorem exists_of_points (hf : Generic f S ∅) (p : X)
    (hK : ∀ x : X, (connectedComponent x).Subsingleton) :
    ∃ F : X → Tri, Continuous F ∧ Function.Injective F := by
  obtain ⟨H, hH, hH0, hHpos, hHi, hH1⟩ := exists_height hf (p := p)
    (fun x hx ↦ by
      obtain ⟨y, hy, hy0⟩ := hx.2 0
      rw [hK x hy mem_connectedComponent, hx.1 0] at hy0
      exact hy0.false.elim)
    (fun x hx ↦ by
      obtain ⟨-, u, -, -, ⟨y, hy, hyx⟩, -⟩ := hx
      rw [hK x hy mem_connectedComponent] at hyx
      exact hyx.false.elim)
  obtain ⟨U, hU⟩ := exists_parts (p := p) (fun _ ↦ p) ![univ, ∅, ∅]
    (by
      intro i
      fin_cases i
      · exact isOpen_univ
      · exact isOpen_empty
      · exact isOpen_empty)
    (by
      intro i j x hx hx'
      fin_cases i <;> fin_cases j
      · rfl
      · exact hx'.elim
      · exact hx'.elim
      · exact hx.elim
      · rfl
      · exact hx.elim
      · exact hx.elim
      · exact hx.elim
      · rfl)
    fun x hx _ ↦ ⟨0, hK p hx mem_connectedComponent, mem_univ x⟩
  have h0 : ∀ j, (Tri.leg 0 0).val j = 0 := fun j ↦ by
    by_cases h : j = 0
    · rw [h, Tri.leg_same ⟨le_rfl, zero_le_one⟩]
    · exact Tri.leg_ne h 0
  exact exists_map hU hH hH0 hHpos hHi hH1 (e := fun _ ↦ Tri.leg 0 0) continuous_const
    (fun x hx y hy _ ↦ hK p hx hy) (fun _ ↦ mem_connectedComponent) (fun _ _ _ ↦ le_rfl)
    (fun _ j _ ↦ h0 j) fun i ↦ (h0 i).trans_le (by norm_num)

/-- A compact metrizable space which is cleavable over the triod has an injective continuous map to
the triod. -/
private theorem exists_injective (h : IsCleavableOver X Tri) :
    ∃ F : X → Tri, Continuous F ∧ Function.Injective F := by
  rcases isEmpty_or_nonempty X with hX | ⟨⟨p⟩⟩
  · exact ⟨fun x ↦ (hX.false x).elim, continuous_of_discreteTopology,
      fun x ↦ (hX.false x).elim⟩
  obtain ⟨f, S, -, hf⟩ := exists_generic h (Subset.refl (∅ : Set X))
  by_cases hcen : ∃ b, Centre f (connectedComponent b) b
  · obtain ⟨b, hb⟩ := hcen
    exact exists_of_centre h hf hb
  push Not at hcen
  have hcoord : ∀ x, ∃ u : X → ℝ, Continuous u ∧ InjOn u (connectedComponent x) ∧
      ∀ y, |u y| ≤ 1 := by
    intro x
    have h2 : ∃ k, ∀ y ∈ connectedComponent x, (f y).val k = 0 := by
      by_contra! hc
      obtain ⟨z, -, hz⟩ := exists_centre (p := x) hf.cont fun i ↦ by
        obtain ⟨y, hy, hy'⟩ := hc i
        exact ⟨y, hy, lt_of_le_of_ne (Tri.nonneg _ _) hy'.symm⟩
      exact hcen z hz
    obtain ⟨k, hk⟩ := h2
    exact exists_coordinate hf.cont
      (hf.injOn isPreconnected_connectedComponent isClosed_connectedComponent) hk
  by_cases hlim : ∃ b : X, Limit b
  · obtain ⟨b, hb⟩ := hlim
    have hb' := hb
    obtain ⟨-, u, hu, hi, h1, h2⟩ := hb'
    -- the values of the coordinate are made bounded
    obtain ⟨B, hB⟩ := (isCompact_range hu).isBounded.exists_norm_le
    have hB' : ∀ x, |u x| ≤ B := fun x ↦ hB _ ⟨x, rfl⟩
    have hB0 : 0 < B + 1 := by linarith [abs_nonneg (u b), hB' b]
    refine exists_of_arc hf (u := fun x ↦ u x / (B + 1)) (hu.div_const _) (fun x hx y hy hxy ↦
      hi hx hy ((div_left_inj₀ hB0.ne').1 hxy)) (fun x ↦ ?_) ?_ ?_ hcen
      fun x hx ↦ (hx.bad f).eq h hf (hb.bad f)
    · rw [abs_div, abs_of_pos hB0, div_le_one hB0]
      linarith [hB' x]
    · obtain ⟨y, hy, hyb⟩ := h1
      exact ⟨y, hy, div_lt_div_of_pos_right hyb hB0⟩
    · obtain ⟨y, hy, hyb⟩ := h2
      exact ⟨y, hy, div_lt_div_of_pos_right hyb hB0⟩
  push Not at hlim
  by_cases hnt : ∃ x : X, (connectedComponent x).Nontrivial
  · obtain ⟨x, hx⟩ := hnt
    obtain ⟨u, hu, hi, hu1⟩ := hcoord x
    have h1 : ∃ y ∈ connectedComponent x, ∃ z ∈ connectedComponent x, u y < u z := by
      obtain ⟨y, hy, z, hz, hyz⟩ := hx
      rcases lt_or_gt_of_ne fun h' ↦ hyz (hi hy hz h') with h' | h'
      · exact ⟨y, hy, z, hz, h'⟩
      · exact ⟨z, hz, y, hy, h'⟩
    obtain ⟨y, hy, z, hz, hyz⟩ := h1
    obtain ⟨s, hs, hs'⟩ := exists_between hyz
    obtain ⟨b, hb, rfl⟩ := isPreconnected_connectedComponent.intermediate_value hy hz
      hu.continuousOn ⟨hs.le, hs'.le⟩
    rw [connectedComponent_eq hb] at hi hy hz
    exact exists_of_arc hf hu hi hu1 ⟨y, hy, hs⟩ ⟨z, hz, hs'⟩ hcen fun x hx ↦ (hlim x hx).elim
  · push Not at hnt
    exact exists_of_points hf p fun x ↦ by simpa using hnt x

end

/-! ### The simple triod in the plane -/

open QagtPartQ1

/-- The coordinates of a point of the simple triod in the plane. -/
private noncomputable def toTri (p : SimpleTriod) : Tri :=
  ⟨![max p.val.1 0, max (-p.val.1) 0, p.val.2], by
    obtain ⟨⟨x, y⟩, h⟩ := p
    refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
    · rcases h with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ <;> dsimp only at h1 h2 h3 <;>
        fin_cases i
      · exact ⟨le_max_right _ _, max_le h2 zero_le_one⟩
      · exact ⟨le_max_right _ _, max_le (by linarith) zero_le_one⟩
      · exact ⟨h3.ge, h3.le.trans zero_le_one⟩
      · exact ⟨le_max_right _ _, max_le (by linarith) zero_le_one⟩
      · exact ⟨le_max_right _ _, max_le (by linarith) zero_le_one⟩
      · exact ⟨h3.ge, h3.le.trans zero_le_one⟩
      · exact ⟨le_max_right _ _, max_le (by linarith) zero_le_one⟩
      · exact ⟨le_max_right _ _, max_le (by linarith) zero_le_one⟩
      · exact ⟨h2, h3⟩
    · have key : (max x 0 = 0 ∨ max (-x) 0 = 0) ∧ (max x 0 = 0 ∨ y = 0) ∧
          (max (-x) 0 = 0 ∨ y = 0) := by
        rcases h with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ <;> dsimp only at h1 h2 h3
        · exact ⟨.inr (max_eq_right (by linarith)), .inr h3, .inr h3⟩
        · exact ⟨.inl (max_eq_right h2), .inr h3, .inr h3⟩
        · exact ⟨.inl (max_eq_right h1.le), .inl (max_eq_right h1.le),
            .inl (max_eq_right (by linarith))⟩
      fin_cases i <;> fin_cases j
      · exact (hij rfl).elim
      · exact key.1
      · exact key.2.1
      · exact key.1.symm
      · exact (hij rfl).elim
      · exact key.2.2
      · exact key.2.1.symm
      · exact key.2.2.symm
      · exact (hij rfl).elim⟩

private theorem continuous_toTri : Continuous toTri := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  have h1 : Continuous fun p : SimpleTriod ↦ p.val.1 := continuous_fst.comp continuous_subtypeVal
  have h2 : Continuous fun p : SimpleTriod ↦ p.val.2 := continuous_snd.comp continuous_subtypeVal
  fin_cases i
  · exact h1.max continuous_const
  · exact h1.neg.max continuous_const
  · exact h2

private theorem toTri_injective : Function.Injective toTri := by
  intro p q h
  have h0 : max p.val.1 0 = max q.val.1 0 := congrArg (fun w : Tri ↦ w.val 0) h
  have h1 : max (-p.val.1) 0 = max (-q.val.1) 0 := congrArg (fun w : Tri ↦ w.val 1) h
  have h2 : p.val.2 = q.val.2 := congrArg (fun w : Tri ↦ w.val 2) h
  refine Subtype.ext (Prod.ext ?_ h2)
  have key : ∀ x : ℝ, max x 0 - max (-x) 0 = x := fun x ↦ by
    rcases le_total 0 x with hx | hx
    · rw [max_eq_left hx, max_eq_right (by linarith), sub_zero]
    · rw [max_eq_right hx, max_eq_left (by linarith), zero_sub, neg_neg]
  rw [← key p.val.1, ← key q.val.1, h0, h1]

/-- The point of the simple triod in the plane with given coordinates. -/
private noncomputable def ofTri (w : Tri) : SimpleTriod :=
  ⟨(w.val 0 - w.val 1, w.val 2), by
    have h0 := w.property.1 0
    have h1 := w.property.1 1
    have h2 := w.property.1 2
    change (0 ≤ w.val 0 - w.val 1 ∧ w.val 0 - w.val 1 ≤ 1 ∧ w.val 2 = 0) ∨
      (-1 ≤ w.val 0 - w.val 1 ∧ w.val 0 - w.val 1 ≤ 0 ∧ w.val 2 = 0) ∨
      (w.val 0 - w.val 1 = 0 ∧ 0 ≤ w.val 2 ∧ w.val 2 ≤ 1)
    by_cases h : w.val 2 = 0
    · rcases w.property.2 0 1 (by decide) with h3 | h3
      · exact .inr (.inl ⟨by linarith [h1.2], by linarith [h1.1], h⟩)
      · exact .inl ⟨by linarith [h0.1], by linarith [h0.2], h⟩
    · have h3 := (w.property.2 0 2 (by decide)).resolve_right h
      have h4 := (w.property.2 1 2 (by decide)).resolve_right h
      exact .inr (.inr ⟨by rw [h3, h4, sub_zero], h2⟩)⟩

private theorem continuous_ofTri : Continuous ofTri :=
  Continuous.subtype_mk (((Tri.continuous_coord 0).sub (Tri.continuous_coord 1)).prodMk
    (Tri.continuous_coord 2)) _

private theorem ofTri_injective : Function.Injective ofTri := by
  intro v w h
  have h0 : v.val 0 - v.val 1 = w.val 0 - w.val 1 := congrArg (fun p : SimpleTriod ↦ p.val.1) h
  have h2 : v.val 2 = w.val 2 := congrArg (fun p : SimpleTriod ↦ p.val.2) h
  have h1 : v.val 0 = w.val 0 ∧ v.val 1 = w.val 1 := by
    have := Tri.nonneg v 0
    have := Tri.nonneg v 1
    have := Tri.nonneg w 0
    have := Tri.nonneg w 1
    rcases v.property.2 0 1 (by decide) with h3 | h3 <;>
      rcases w.property.2 0 1 (by decide) with h4 | h4 <;> constructor <;> linarith
  refine Subtype.ext (funext fun i ↦ ?_)
  fin_cases i
  · exact h1.1
  · exact h1.2
  · exact h2

/-- TBE-OP-4046: a compact Hausdorff space which is cleavable over the simple triod embeds in the
simple triod. -/
theorem op4046 : ArhangelskiiThompsonCompactCleavableOverTriodEmbeds := by
  intro X _ hX hX2 h
  have h' : IsCleavableOver X Tri := by
    intro A
    obtain ⟨f, hf, hA⟩ := h A
    refine ⟨toTri ∘ f, continuous_toTri.comp hf, ?_⟩
    rw [image_comp, preimage_comp, toTri_injective.preimage_image, hA]
  obtain ⟨e, he⟩ := exists_isEmbedding h'
  have : TopologicalSpace.MetrizableSpace X := he.metrizableSpace
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨F, hF, hFi⟩ := exists_injective h'
  exact ⟨ofTri ∘ F, ((continuous_ofTri.comp hF).isClosedEmbedding
    (ofTri_injective.comp hFi)).isEmbedding⟩

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
