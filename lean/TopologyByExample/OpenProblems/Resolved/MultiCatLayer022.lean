/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer021

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer022`

DAG-level domain-clustered bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928/Attach.lean
section _Consolidated_001

/-!
# Attaching the vertex of the cone

We realize the shifted angular parameter when the radius is
positive. Its height tends uniformly to zero at the vertex.
The closed relation therefore allows any limiting direction
at the vertex. All of these realize the full triod.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open Knaster54.Winding hiding L

theorem fits_closed {Y : Type} [TopologicalSpace Y] {a : Y → A} {d : Y → Code}
    {h : Y → unitInterval} (ha : Continuous a) (hd : Continuous d) (hh : Continuous h) :
    IsClosed {y | fits (h y) (d y) (a y)} := by
  let ρ (y : Y) := (h y : ℝ) / 8
  let t (y : Y) := ((d y).2.1 : ℝ)
  let u (y : Y) := ((d y).2.2 : ℝ)
  let r (y : Y) := R (d y).1
  have hc : Continuous ρ := (continuous_subtypeVal.comp hh).div_const _
  have ht : Continuous t := continuous_subtypeVal.comp hd.snd.fst
  have hu : Continuous u := continuous_subtypeVal.comp hd.snd.snd
  have hr : Continuous r := R_c.comp hd.fst
  have cl : Continuous fun y => left (ρ y) (t y) (u y) := by unfold left; fun_prop
  have cr : Continuous fun y => right (ρ y) (t y) (u y) := by unfold right; fun_prop
  have hl (y : Y) : 0 ≤ left (ρ y) (t y) (u y) := by
    have hn : 0 ≤ t y := (d y).2.1.property.1
    have hv : 0 ≤ u y := (d y).2.2.property.1
    have hp : 0 ≤ ρ y := div_nonneg (h y).property.1 (by norm_num)
    have hq : 0 ≤ 1 - ρ y := by unfold ρ; linarith [(h y).property.2]
    unfold left
    positivity
  have hv (y : Y) : 0 ≤ right (ρ y) (t y) (u y) := by
    have hp : 0 ≤ ρ y := div_nonneg (h y).property.1 (by norm_num)
    have hq : 0 ≤ 3 - ρ y := by unfold ρ; linarith [(h y).property.2]
    have hn : 0 ≤ u y := (d y).2.2.property.1
    unfold right
    positivity
  have ce {f : Y → ℝ} (cf : Continuous f) (hf : ∀ y, 0 ≤ f y) :
      Continuous fun y => r y / (1 + r y * f y) := by
    apply hr.div (continuous_const.add (hr.mul cf))
    intro y
    change 1 + r y * f y ≠ 0
    have hn : 0 ≤ r y := (d y).1.val.1.property.1
    exact (add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg hn (hf y))).ne'
  have cp : IsClosed {y | PathData (ρ y) (t y) (u y)} :=
    ((isClosed_eq hu continuous_const).inter
      (isClosed_le (continuous_const.mul ht) (continuous_const.sub hc))).union
      ((isClosed_eq (continuous_const.mul ht)
        ((continuous_const.sub hc).add ((continuous_const.mul hc).mul hu))).union
      ((isClosed_eq hu continuous_const).inter
        (isClosed_le (continuous_const.add hc) (continuous_const.mul ht))))
  exact cp.inter ((isClosed_eq (hi_c.comp ha) (ce cl hl)).inter
    ((isClosed_eq (lo_c.comp ha) (ce cr hv)).inter
      (isClosed_eq (loss_c.comp ha)
        (((continuous_subtypeVal.comp hh).div_const _).smul (bary_c.comp hd)))))

/-- The relation used on the cylinder. -/
def Matches (p : S × unitInterval) (w : Code × A) : Prop :=
  fits p.2 w.1 w.2 ∧ H (way w.1) ≤ p.2 ∧ (p.2 ≠ 0 → way w.1 = shift p.1 p.2)

theorem matches_closed :
    IsClosed {q : (S × unitInterval) × Code × A | Matches q.1 q.2} := by
  have cw : Continuous (fun q : (S × unitInterval) × Code × A => way q.2.1) :=
    way_c.comp continuous_snd.fst
  change IsClosed ({q : (S × unitInterval) × Code × A | fits q.1.2 q.2.1 q.2.2} ∩
    ({q | H (way q.2.1) ≤ q.1.2} ∩ {q | q.1.2 ≠ 0 → way q.2.1 = shift q.1.1 q.1.2}))
  refine (fits_closed continuous_snd.snd continuous_snd.fst continuous_fst.snd).inter
    ((isClosed_le (Hc.comp cw) (continuous_subtypeVal.comp continuous_fst.snd)).inter ?_)
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro q hq
  change ¬(q.1.2 ≠ 0 → way q.2.1 = shift q.1.1 q.1.2) at hq
  obtain ⟨hp, hn⟩ := not_imp.mp hq
  have hm : {p : S × unitInterval | p.2 ≠ 0} ∈ 𝓝 q.1 :=
    (isClosed_singleton.isOpen_compl.preimage continuous_snd).mem_nhds hp
  have cs := (shift_c.continuousAt hm).comp (continuous_fst.continuousAt (x := q))
  filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds hm,
    (cw.continuousAt.ne_iff_eventually_ne cs).mp hn] with y hy he
  exact fun h => he (h hy)

theorem matches_exists (p : S × unitInterval) : ∃ w, Matches p w := by
  have aux : ∃ x : S, H x ≤ p.2 ∧ (p.2 ≠ 0 → x = shift p.1 p.2) := by
    by_cases he : p.2 = 0
    · exact ⟨edge 0, p.2.property.1, fun h => (h he).elim⟩
    · exact ⟨_, shift_le p.1 he, fun _ => rfl⟩
  obtain ⟨x, hh, hx⟩ := aux
  obtain ⟨⟨b, v⟩, rfl⟩ := dir_surj x
  obtain ⟨t, u, hp, hv⟩ := path_exists (ρ := (p.2 : ℝ) / 8)
    (div_nonneg p.2.property.1 (by norm_num)) (by linarith [p.2.property.2]) b.val.1 v
  obtain ⟨a, ha⟩ := fits_exists p.2 (b, t, u) hp
  refine ⟨((b, t, u), a), ha, ?_⟩
  change H (dir b (avg b.val.1 t u)) ≤ p.2 ∧
    (p.2 ≠ 0 → dir b (avg b.val.1 t u) = _)
  rw [hv]
  exact ⟨hh, hx⟩

theorem matches_vertex {p : S × unitInterval} {w : Code × A} (hp : p.2 = 0)
    (h : Matches p w) : hi w.2 = 0 ∧ loss w.2 = 0 := by
  have he : H (way w.1) = 0 :=
    le_antisymm (h.2.1.trans_eq (congrArg Subtype.val hp)) (way w.1).val.1.property.1
  have hr := (dir_rim_iff ..).mp he
  exact ⟨by rw [h.1.2.1, hr]; simp, by rw [h.1.2.2.2, hp]; simp⟩

theorem vertex_unique {p q : S × unitInterval} {w v : Code × A}
    (hp : p.2 = 0) (hq : q.2 = 0) (h : Matches p w) (g : Matches q v) : w.2 = v.2 := by
  obtain ⟨ha, hb⟩ := matches_vertex hp h
  obtain ⟨hc, hd⟩ := matches_vertex hq g
  exact limit_ext ha hc (hb.trans hd.symm) (by simp [hb])

theorem fits_recovers {h : unitInterval} {d : Code} {a : A} (he : fits h d a) :
    rad a = h ∧ ∀ e : rad a ≠ 0, Reads ⟨a, e⟩ d := by
  obtain ⟨hr, hw⟩ := rad_weights (i := I d.1) (u := d.2.2) he.2.2.2
  refine ⟨hr, fun e => Or.inl ?_⟩
  have hb := hw e
  rcases code_cases d with h0 | ⟨k, t, u, rfl⟩
  · have hl : lo a = 0 := by simp [he.2.2.1, h0]
    refine ⟨hl.trans_le h0.ge, ?_, hb, ?_⟩ <;> simp [hl, h0]
  · apply (regular_iff (a := ⟨a, e⟩) (fits_segment he) k t u).mpr
    have hc := (path_bounds (div_nonneg h.property.1 (by norm_num : (0 : ℝ) ≤ 8))
      (by linarith [h.property.2]) t.property u.property he.1).1
    exact ⟨by linarith, hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_001

-- Source: TbeOp0928/Unique.lean
section _Consolidated_002

/-!
# Uniqueness of the selected interval

At a common endpoint of two adjacent blocks, both descriptions give
the same graph interval. At the limiting triod the barycentric weights
determine all three deficits, and every arm has positive length.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

private theorem seam_eq {h t u s v : unitInterval} {k : ℕ} {a b : A}
    (hd : fits h (code k t u) a) (he : fits h (code (k + 1) s v) b)
    (ht : mix (code k t u) = 1) (hs : mix (code (k + 1) s v) = 0) : a = b := by
  obtain ⟨rfl, rfl⟩ := avg_one (block k).val.1 t u (z_pos (Nat.cast_nonneg k)) ht
  obtain ⟨rfl, rfl⟩ := avg_zero (block (k + 1)).val.1 s v
    (z_pos (Nat.cast_nonneg (k + 1))) hs
  apply pts_ext
  rw [(fits_segment hd).eq_image, (fits_segment he).eq_image]
  have hp := h.property.1
  have hq := h.property.2
  congr 2 <;> norm_num [left, right]
  · rw [min_eq_right (by linarith), min_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]
    ring

/-- A direction and radius specify a unique subcontinuum, independently of
the chosen code for the direction. -/
theorem fits_unique {h : unitInterval} {d e : Code} {a b : A}
    (hd : fits h d a) (he : fits h e b) (hc : Coincide d e) : a = b := by
  rcases hc with ⟨hr, hr', hb⟩ | ⟨k, l, t, u, s, v, rfl, rfl, hm⟩
  · apply limit_ext
    · rw [hd.2.1, hr, zero_div]
    · rw [he.2.1, hr', zero_div]
    · rw [hd.2.2.2, he.2.2.2, hb]
    · intro i
      rw [hd.2.2.2]
      have hp : 0 ≤ (h : ℝ) / 4 := div_nonneg h.property.1 (by norm_num)
      exact (mul_le_of_le_one_right hp (bary_mem d i).2).trans_lt (by linarith [h.property.2])
  · rcases blocks_eq hm with ⟨rfl, hts⟩ | ⟨rfl, ht, hs⟩ | ⟨rfl, ht, hs⟩
    · obtain ⟨rfl, rfl⟩ := path_unique (div_nonneg h.property.1 (by norm_num : (0 : ℝ) ≤ 8))
        (r := (block k).val.1) (t := t) (u := u) (t' := s) (u' := v)
        (z_pos (Nat.cast_nonneg k)) hd.1 he.1 hts
      exact pts_ext ((fits_segment hd).eq_image.trans (fits_segment he).eq_image.symm)
    · exact seam_eq hd he ht hs
    · exact (seam_eq he hd hs ht).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_002

-- Source: TbeOp2656.lean
section _Consolidated_003

/-!
# Uniquely homogeneous spaces with noncommuting homeomorphisms

The problems in Chapter 1 of *Recent Progress in General Topology III* are from
Arhangel'skii and van Mill, *Topological Homogeneity*. The construction uses paired
fractional linear maps of the complex plane, an orbit of zero, and a transfinite
diagonalization of continuous maps. All results are in
`TopologyByExample.OpenProblems.Solutions.TbeOp2656`.

* `uniquelyHomogeneous` answers Problem 17.18 (TBE-OP-2656) affirmatively.
* `notCoset` refutes the semitopological version of Problem 13.13 (TBE-OP-2204).
* `largeWeight` answers Problem 17.13(a) (TBE-OP-3806) affirmatively.

The same orbit and subgroups of powers also give `metrizableProfile` (TBE-OP-6178),
`nonmetrizableProfile` (TBE-OP-6177) and `nonseparableProfile` (TBE-OP-6181).
Continuity of the compact-open group
operations follows from three-point recovery of each fractional linear map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

end _Consolidated_003
