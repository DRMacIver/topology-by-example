/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer020
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03
import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer021`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928/Cone.lean
section _Consolidated_001

/-!
# Recovering the winding cone from a shifted section

At positive radius advance the ray by the reciprocal of the radius minus one,
using the displacement of Knaster54.Winding. Recovering the original point then
gives a retraction onto the cone, whose fixed-point obstruction transfers to the
ambient space. No control of the angular coordinate is needed at the cone vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L
open TopologyByExample.OpenProblems

/-- The forward displacement at the start of a winding trace. -/
def shift (x : S) (r : unitInterval) : S := advance x (offset r 0)

theorem shift_c : ContinuousOn (uncurry shift) {p | p.2 ≠ 0} := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  let D := {p : S × unitInterval // p.2 ≠ 0}
  have hc : Continuous (fun p : D => (p.val.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_subtypeVal.snd
  have hn (p : D) : (p.val.2 : ℝ) ≠ 0 := fun h => p.property (Subtype.ext h)
  have ho : Continuous (fun p : D => offset p.val.2 0) := by
    apply Continuous.subtype_mk
    exact (continuous_const.max ((hc.inv₀ hn).sub continuous_const)).add
      ((continuous_const.mul (continuous_const.sub hc)).mul continuous_const)
  exact advance_cont.comp (continuous_subtypeVal.fst.prodMk ho)

theorem shift_le (x : S) {r : unitInterval} (hr : r ≠ 0) : H (shift x r) ≤ r :=
  trace_height_le (x, r)
    (lt_of_le_of_ne r.property.1 fun h => hr (Subtype.ext h.symm)) 0

private theorem phase_of_height (x : S) (hp : 0 < H x) :
    θ x = (((H x)⁻¹ - 1 : ℝ) : Phase) :=
  x.property.resolve_left hp.ne'

private def undo (x : S) (r : unitInterval) (hr : r ≠ 0) : S :=
  backPoint r hr (H x) x.val.1.property (θ x) (phase_of_height x)

private theorem undo_cont :
    Continuous (fun p : {p : S × unitInterval // p.2 ≠ 0} =>
      undo p.val.1 p.val.2 p.property) :=
  recovered_cont Prod.snd continuous_snd (fun p => H p.1) (Hc.comp continuous_fst)
    (fun p => p.1.val.1.property) (fun p => θ p.val.1) (θc.comp continuous_subtypeVal.fst)
    (fun _ => phase_of_height _)

private theorem undo_shift (x : S) {r : unitInterval} (hr : r ≠ 0) :
    undo (shift x r) r hr = x := by
  have hp : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 fun h => hr (Subtype.ext h.symm)
  have hoff : (offset r 0 : ℝ) = (r : ℝ)⁻¹ - 1 := by simp [offset_pos_height _ _ hp]
  apply backPoint_after x
  · rw [shift, advance_H, hoff]
  · rw [shift, advance_θ, hoff]

variable {B : Type} [TopologicalSpace B]

private theorem apex_lift {Y : Type} [TopologicalSpace Y] (π : S × unitInterval → Y)
    (hπ : Continuous π) (h0 : ∀ x, π (x, 0) = π (pole, 0))
    (rad : B → unitInterval) (cr : Continuous rad)
    (f : {x : B // rad x ≠ 0} → S) (cf : Continuous f) :
    Continuous (fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)) := by
  let g := fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)
  change Continuous g
  have cg : ContinuousOn g {x | rad x ≠ 0} := by
    refine continuousOn_iff_continuous_domRestrict.mpr
      ((hπ.comp (cf.prodMk (cr.comp continuous_subtypeVal))).congr ?_)
    intro p
    change _ = g p.val
    simp [g, p.property]
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : rad x = 0
  · rw [ContinuousAt, tendsto_nhds]
    intro U ho hu
    have hm : π (pole, 0) ∈ U := by simpa [g, hx] using hu
    let V := (Prod.snd '' (π ⁻¹' Uᶜ))ᶜ
    have hv : IsOpen V :=
      (isClosedMap_snd_of_compactSpace _ (ho.isClosed_compl.preimage hπ)).isOpen_compl
    have hmem : rad x ∈ V := by
      rw [hx]
      rintro ⟨⟨s, t⟩, hs, ht⟩
      change t = 0 at ht
      subst t
      exact hs ((h0 s).symm ▸ hm)
    filter_upwards [cr.continuousAt.preimage_mem_nhds (hv.mem_nhds hmem)] with y hy
    change g y ∈ U
    unfold g
    split
    · exact hm
    · rename_i h
      exact by_contra fun h' => hy ⟨(f ⟨y, h⟩, rad y), h', rfl⟩
  · exact cg.continuousAt ((isClosed_singleton.isOpen_compl.preimage cr).mem_nhds hx)

/-- A section with the prescribed radial and shifted angular coordinates yields
a retraction onto a copy of the winding cone, hence a fixed-point-free map. -/
theorem not_fpp [T2Space B] (rad : B → unitInterval) (cr : Continuous rad)
    (angle : {x : B // rad x ≠ 0} → S) (ca : Continuous angle)
    (j : S × unitInterval → B) (cj : Continuous j) (hr : ∀ p, rad (j p) = p.2)
    (ha : ∀ p (h : rad (j p) ≠ 0), angle ⟨j p, h⟩ = shift p.1 p.2)
    (hz : ∀ x, j (x, 0) = j (pole, 0)) : ¬ HasFixedPointProperty B := by
  let f := fun p : {x : B // rad x ≠ 0} => undo (angle p) (rad p.val) p.property
  have cf : Continuous f := undo_cont.comp
    ((ca.prodMk (cr.comp continuous_subtypeVal)).subtype_mk fun p => p.property)
  have hf (p) (h : rad (j p) ≠ 0) : f ⟨j p, h⟩ = p.1 := by
    have hp : p.2 ≠ 0 := fun he => h ((hr p).trans he)
    unfold f
    dsimp only
    rw [ha p h]
    exact (congrArg (fun r : {r : unitInterval // r ≠ 0} =>
      undo (shift p.1 p.2) r.val r.property) (show (⟨rad (j p), h⟩ : {r : unitInterval // r ≠ 0}) =
        ⟨p.2, hp⟩ from Subtype.ext (hr p))).trans (undo_shift _ hp)
  let π : S × unitInterval → range j := Set.rangeFactorization j
  have cπ : Continuous π := cj.subtype_mk _
  have he (p : S × unitInterval) (h : p.2 = 0) : π p = π (pole, 0) := by
    rcases p with ⟨x, t⟩
    change t = 0 at h
    subst t
    exact Subtype.ext (hz x)
  have hk (p q) : π p = π q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) := by
    constructor
    · intro h
      have e : j p = j q := congrArg Subtype.val h
      have h2 := (hr p).symm.trans ((congrArg rad e).trans (hr q))
      by_cases hp : rad (j p) = 0
      · exact Or.inr ⟨(hr p).symm.trans hp, h2.symm.trans ((hr p).symm.trans hp)⟩
      · have hq : rad (j q) ≠ 0 := e ▸ hp
        exact Or.inl (Prod.ext ((hf p hp).symm.trans
          ((congrArg f (Subtype.ext e)).trans (hf q hq))) h2)
    · rintro (rfl | ⟨hp, hq⟩)
      · rfl
      · exact (he p hp).trans (he q hq).symm
  let g := fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)
  have cg : Continuous g := apex_lift π cπ (fun x => he (x, 0) rfl) rad cr f cf
  have hg (y : range j) : g y.val = y := by
    obtain ⟨y, p, rfl⟩ := y
    change g (j p) = π p
    unfold g
    split
    · rename_i h
      exact (he p ((hr p).symm.trans h)).symm
    · rename_i h
      rw [hf p h, hr]
  intro hb
  apply concrete_cone_not_fpp π (.of_surjective_continuous Set.rangeFactorization_surjective cπ) hk
  intro F hF
  obtain ⟨x, hx⟩ := hb (Subtype.val ∘ F ∘ g) (continuous_subtypeVal.comp (hF.comp cg))
  exact ⟨g x, (hg (F (g x))).symm.trans (congrArg g hx)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_001

-- Source: TbeOp0928/Read.lean
section _Consolidated_002

/-!
# Reading the direction on the positive-radius part

A graph interval with endpoints s and t belongs to block k at
offset v when s+t = 3+2(k+v). Intervals with an earlier centre
are assigned to the initial point. We clear denominators so the
relation extends over the limiting triod, where only the normalized
deficits determine the angular coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing
open Knaster54.Winding hiding L

/-- Direction of a parameter. -/
def way (d : Code) := dir d.1 (mix d)

theorem way_c : Continuous way := dir_c.comp (continuous_fst.prodMk mix_c)

theorem way_eq (d e : Code) : way d = way e ↔ Coincide d e := by
  rw [way, way, dir_eq_iff]
  constructor
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, hd, he, h⟩)
    · rw [mix_lim hd, mix_lim he] at hw
      exact Or.inl ⟨hd, he, hw⟩
    · exact Or.inr ⟨k, l, d.2.1, d.2.2, e.2.1, e.2.2, Prod.ext hd rfl, Prod.ext he rfl, h⟩
  · rintro (⟨hd, he, hw⟩ | ⟨k, l, t, u, s, v, rfl, rfl, h⟩)
    · exact Or.inl ⟨hd, he, by rw [mix_lim hd, mix_lim he]; exact hw⟩
    · exact Or.inr ⟨k, l, rfl, rfl, h⟩

/-- The two bounds prevent spurious extra solutions at vanishing heights. -/
def Regular (a : P) (d : Code) : Prop :=
  lo a.val ≤ R d.1 ∧ R d.1 ≤ 6 * lo a.val ∧ vec a = bary d ∧
    R d.1 * (lo a.val + hi a.val) =
      lo a.val * hi a.val * (2 + R d.1 * (3 + 2 * d.2.1))

/-- Clip the initial interval of centres to the start of the winding ray. -/
def Early (a : P) (d : Code) : Prop :=
  d = code 0 0 0 ∧ 1 ≤ 4 * lo a.val ∧ lo a.val + hi a.val ≤ 5 * lo a.val * hi a.val

/-- All valid descriptions of a direction. -/
def Reads (a : P) (d : Code) : Prop := Regular a d ∨ Early a d

theorem reads_closed : IsClosed {p : P × Code | Reads p.1 p.2} := by
  have cl : Continuous (fun p : P × Code => lo p.1.val) :=
    lo_c.comp (continuous_subtypeVal.comp continuous_fst)
  have ch : Continuous (fun p : P × Code => hi p.1.val) :=
    hi_c.comp (continuous_subtypeVal.comp continuous_fst)
  have cr : Continuous (fun p : P × Code => R p.2.1) := R_c.comp continuous_snd.fst
  have ct : Continuous (fun p : P × Code => (p.2.2.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.snd.fst
  exact ((isClosed_le cl cr).inter ((isClosed_le cr (continuous_const.mul cl)).inter
    ((isClosed_eq (vec_c.comp continuous_fst) (bary_c.comp continuous_snd)).inter
      (isClosed_eq (cr.mul (cl.add ch)) ((cl.mul ch).mul
        (continuous_const.add (cr.mul (continuous_const.add (continuous_const.mul ct))))))))).union
    ((isClosed_eq continuous_snd continuous_const).inter
      ((isClosed_le continuous_const (continuous_const.mul cl)).inter
        (isClosed_le (cl.add ch) ((continuous_const.mul cl).mul ch))))

private theorem regular_eq {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v : unitInterval) :
    z k * (lo a.val + hi a.val) = lo a.val * hi a.val * (2 + z k * (3 + 2 * v)) ↔
      s + t = 3 + 2 * ((k : ℝ) + v) := by
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor <;> intro he <;> linarith

theorem regular_iff {a : P} {s t : ℝ} (h : Segment a.val s t)
    (k : ℕ) (v u : unitInterval) :
    Regular a (code k v u) ↔ s + t = 3 + 2 * ((k : ℝ) + v) ∧ vec a = weights k u := by
  constructor
  · rintro ⟨_, _, hw, he⟩
    exact ⟨(regular_eq h k v).mp he, hw⟩
  · rintro ⟨he, hw⟩
    refine ⟨?_, ?_, hw, (regular_eq h k v).mpr he⟩
    · rw [h.last]
      exact z_anti.antitoneOn (by exact Nat.cast_nonneg k) (h.start.trans h.order)
        (by linarith [v.property.1, h.order])
    · change z k ≤ 6 * lo a.val
      rw [h.last]
      have hs := h.start
      have ht := hs.trans h.order
      unfold z
      field_simp
      linarith [v.property.2]

private theorem early_iff {a : P} {s t : ℝ} (h : Segment a.val s t) (d : Code) :
    Early a d ↔ d = code 0 0 0 ∧ s + t ≤ 3 := by
  unfold Early
  rw [h.first, h.last]
  have hs := h.start
  have ht := hs.trans h.order
  unfold z
  field_simp
  constructor
  · rintro ⟨e, _, hh⟩
    exact ⟨e, by linarith⟩
  · rintro ⟨e, hh⟩
    exact ⟨e, by linarith, by linarith⟩

theorem reads_exists (a : P) : ∃ d, Reads a d := by
  rcases (hi_nn a.val).eq_or_lt with h0 | h0
  · obtain ⟨i, u, hu⟩ := vec_exists a
    have hl : lo a.val = 0 := le_antisymm (h0 ▸ lo_hi a.val) (lo_nn a.val)
    refine ⟨(rim i, 0, u), Or.inl ⟨by rw [hl]; exact le_rfl, ?_, hu, ?_⟩⟩ <;> simp [hl]
  obtain ⟨s, t, h⟩ := segment_exists (lo_pos h0 (loss_pos a))
  by_cases he : s + t ≤ 3
  · exact ⟨_, Or.inr ((early_iff h _).mpr ⟨rfl, he⟩)⟩
  let c := (s + t - 3) / 2
  have hc : 0 ≤ c := by unfold c; linarith
  let k := ⌊c⌋₊
  have hl : (k : ℝ) ≤ c := Nat.floor_le hc
  have hu : c < k + 1 := Nat.lt_floor_add_one c
  let v : unitInterval := ⟨c - k, by constructor <;> linarith⟩
  have hlen := len h (loss_small a)
  have hh : (↑(k + 2 : ℕ) : ℝ) ∈ Icc s t := by
    unfold c at hl hu
    push_cast
    constructor <;> linarith
  have hw := tip_hit (n := k + 2) (h.mem hh)
  rw [Nat.cast_add, Nat.cast_ofNat] at hw
  obtain ⟨u, hu⟩ := vec_at a k hw
  refine ⟨_, Or.inl ((regular_iff h k v u).mpr ⟨?_, hu⟩)⟩
  change s + t = 3 + 2 * ((k : ℝ) + (c - k))
  unfold c
  ring

private theorem regular_early {a : P} {d e : Code} (hd : Regular a d) (he : Early a e) :
    Coincide d e := by
  have hl : 0 < lo a.val := by linarith [he.2.1]
  obtain ⟨s, t, h⟩ := segment_exists hl
  obtain ⟨rfl, he⟩ := (early_iff h e).mp he
  rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
  · exact (hl.not_ge (hd.1.trans h0.le)).elim
  obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
  have hk : k = 0 := by exact_mod_cast (show (k : ℝ) = 0 by linarith [v.property.1])
  subst k
  rw [Nat.cast_zero] at hc hw
  have hv : v = 0 := Subtype.ext (show (v : ℝ) = 0 by linarith [v.property.1])
  subst v
  have hlen := len h (loss_small a)
  have h1 : loss a.val ((2 : L) + 2) = 0 := by
    have e : (2 : L) + 2 = ↑(1 : ℕ) := by decide
    rw [e]
    apply tip_hit
    apply h.mem
    change s ≤ ↑(1 : ℕ) ∧ ↑(1 : ℕ) ≤ t
    norm_num at hc ⊢
    constructor <;> linarith
  obtain ⟨w, ew⟩ := vec_at a 2 h1
  have h' : weights 2 w = weights (2 + 1) u := ew.symm.trans hw
  obtain ⟨_, rfl⟩ := weights_next h'
  exact Or.inr ⟨0, 0, 0, 0, 0, 0, rfl, rfl, rfl⟩

theorem reads_unique (a : P) (d e : Code) (hd : Reads a d) (he : Reads a e) :
    Coincide d e := by
  rcases hd with hd | hd <;> rcases he with he | he
  · rcases (lo_nn a.val).eq_or_lt with hl | hl
    · have nn (d : Code) : 0 ≤ R d.1 := d.1.val.1.property.1
      exact Or.inl ⟨by linarith [hd.2.1, nn d], by linarith [he.2.1, nn e],
        hd.2.2.1.symm.trans he.2.2.1⟩
    obtain ⟨s, t, h⟩ := segment_exists hl
    rcases code_cases d with h0 | ⟨k, v, u, rfl⟩
    · exact (hl.not_ge (hd.1.trans h0.le)).elim
    rcases code_cases e with h0 | ⟨l, x, y, rfl⟩
    · exact (hl.not_ge (he.1.trans h0.le)).elim
    obtain ⟨hc, hw⟩ := (regular_iff h k v u).mp hd
    obtain ⟨hc', hw'⟩ := (regular_iff h l x y).mp he
    exact coincide_finite (by linarith) (hw.symm.trans hw')
  · exact regular_early hd he
  · exact (regular_early he hd).symm
  · rw [hd.1, he.1, ← way_eq]

theorem direction_exists :
    ∃ g : P → S, Continuous g ∧ ∀ a d, Reads a d → g a = way d :=
  factor_closed Reads reads_closed reads_exists way way_c
    (fun a d e hd he => (way_eq d e).mpr (reads_unique a d e hd he))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_002

-- Source: TbeOp0928/Section.lean
section _Consolidated_003

/-!
# Realizing a prescribed direction and radius

The two extremal heights locate the graph interval on the ray.
At the limiting triod both heights vanish and we use the three
deficits to construct a subcontinuum instead.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- The subcontinuum realizes the prescribed offset, weights and radius. -/
def fits (h : unitInterval) (d : Code) (a : A) : Prop :=
  PathData ((h : ℝ) / 8) d.2.1 d.2.2 ∧
  hi a = R d.1 / (1 + R d.1 * left ((h : ℝ) / 8) d.2.1 d.2.2) ∧
  lo a = R d.1 / (1 + R d.1 * right ((h : ℝ) / 8) d.2.1 d.2.2) ∧
  loss a = ((h : ℝ) / 4) • bary d

private theorem translated (k : ℕ) (s : ℝ) :
    R (block k) / (1 + R (block k) * s) = z (k + s) := by
  have hp : (1 : ℝ) + k ≠ 0 := by positivity
  rw [R_block, z, z, inv_eq_one_div, div_mul_eq_mul_div, one_mul,
    add_div' _ _ _ hp, div_div_div_cancel_right₀ hp, one_mul, one_div, add_assoc]

private theorem ordered (k : ℕ) {h t u : unitInterval} (hp : PathData ((h : ℝ) / 8) t u) :
    0 ≤ k + left ((h : ℝ) / 8) t u ∧
      k + left ((h : ℝ) / 8) t u ≤ k + right ((h : ℝ) / 8) t u := by
  have hh := div_le_div_of_nonneg_right h.property.2 (by norm_num : (0 : ℝ) ≤ 8)
  obtain ⟨_, hl, hl', hr, _⟩ :=
    path_bounds (div_nonneg h.property.1 (by norm_num)) hh t.property u.property hp
  exact ⟨add_nonneg (Nat.cast_nonneg k) hl, by linarith⟩

theorem fits_segment {h t u : unitInterval} {k : ℕ} {a : A} (hd : fits h (code k t u) a) :
    Segment a (k + left ((h : ℝ) / 8) t u) (k + right ((h : ℝ) / 8) t u) := by
  obtain ⟨hs, ht⟩ := ordered k (h := h) (t := t) (u := u) hd.1
  exact ⟨hs, ht, hd.2.1.trans (translated k _), hd.2.2.1.trans (translated k _)⟩

theorem fits_exists (h : unitInterval) (d : Code)
    (hp : PathData ((h : ℝ) / 8) d.2.1 d.2.2) : ∃ a, fits h d a := by
  rcases code_cases d with hr | ⟨k, t, u, rfl⟩
  · have hm (i : L) : (((h : ℝ) / 4) • bary d) i ∈ Icc (0 : ℝ) 1 := by
      have hh : 0 ≤ (h : ℝ) / 4 := div_nonneg h.property.1 (by norm_num)
      exact ⟨mul_nonneg hh (bary_mem d i).1,
        (mul_le_of_le_one_right hh (bary_mem d i).2).trans (by linarith [h.property.2])⟩
    obtain ⟨a, ha, he⟩ := limit_exists _ hm
    have h0 : lo a = 0 := le_antisymm ((lo_hi a).trans_eq ha) (lo_nn a)
    exact ⟨a, hp, by simp [ha, hr], by simp [h0, hr], he⟩
  · obtain ⟨hs, ht⟩ := ordered k (h := h) (t := t) (u := u) hp
    obtain ⟨a, hseg⟩ := segment_of_bounds hs ht
    exact ⟨a, hp, hseg.first.trans (translated k _).symm, hseg.last.trans (translated k _).symm,
      segment_loss (h := h) (t := t) (u := u) (k := k) hp hseg⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_003

-- Source: TbeOp2656/Profiles.lean
section _Consolidated_004

/-!
# Three nonabelian uniquely homogeneous homeomorphism profiles

The orbit itself is metrizable. The subgroup indexed by a well-order of size continuum
is separable, while a longer well-order produces a nonseparable subgroup. Neither
subgroup is first countable. The same coordinate projection arguments establish
the other requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open HomeomorphismProfiles TopologicalSpace

attribute [local instance] orbitTopology

local instance : MetrizableSpace orbitGroup := orbit_embedding.metrizableSpace

local instance : SecondCountableTopology orbitGroup := orbit_embedding.secondCountableTopology

local instance : SecondCountableTopology label.ker := IsEmbedding.subtypeVal.secondCountableTopology

theorem orbit_system : System (fun _ : Unit ↦ MonoidHom.id orbitGroup) := by
  refine ⟨orbit_strong.left, orbit_strong.unique, ?_, fun _ a ↦ ⟨a.val, rfl⟩⟩
  exact IsInducing.of_comp (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply ()) IsInducing.id

/-- The metrizable homeomorphism profile TBE-OP-6178. -/
theorem metrizableProfile : HomeomorphismProfile00000110011100001101100 := by
  let d := (MonoidHom.fst Label Label).comp label
  obtain ⟨x, hx⟩ := label_onto (Multiplicative.ofAdd 1, 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrArg Prod.fst hx
  have hd : DenseRange (Subtype.val : label.ker → orbitGroup) := by
    change Dense (range _)
    rw [Subtype.range_val]
    exact orbit_strong.dense
  obtain ⟨D, hc, hD⟩ := exists_countable_dense label.ker
  have h := orbit_system
  refine ⟨orbitGroup, inferInstance, ⟨h.unique⟩, h.notCompact (), inferInstance, inferInstance,
    h.notCountable (), h.notAbelian (), h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image Subtype.val) (hd.dense_image continuous_subtypeVal hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp a.property)

variable {J : Type} [LinearOrder J]

/-- The projection to the orbit at one edge of the well-order. -/
def project (i : Edge J) : pattern label J →* orbitGroup :=
  (Pi.evalMonoidHom (fun _ ↦ orbitGroup) i).comp (pattern label J).subtype

theorem pattern_system [WellFoundedLT J] : System (project (J := J)) :=
  ⟨orbit_strong.pattern_left, orbit_strong.pattern_unique, IsInducing.subtypeVal,
    fun _ a ↦ ⟨includeKernel (fun _ ↦ a), rfl⟩⟩

theorem pattern_not_metric (hJ : ℵ₀ < #J) : ¬ MetrizableSpace (pattern label J) := by
  classical
  intro hm
  obtain ⟨a, ha⟩ := orbit_strong.ne_one
  let d : J → pattern label J := fun j ↦ includeKernel (Function.update 1 (loop j) a)
  have hn (j : J) : d j ≠ 1 := by
    intro he
    have he' : (Function.update (1 : Edge J → label.ker) (loop j) a (loop j)).val = 1 :=
      congrArg (fun x : pattern label J ↦ x.val (loop j)) he
    rw [Function.update_self] at he'
    exact ha (Subtype.ext he')
  have ht : Tendsto d cofinite (𝓝 1) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    apply EventuallyEq.tendsto
    filter_upwards [eventually_cofinite_ne i.val.1] with j hj
    change (Function.update (1 : Edge J → label.ker) (loop j) a i).val = 1
    rw [Function.update_of_ne (fun he ↦ hj (congrArg (fun k : Edge J ↦ k.val.1) he.symm))]
    rfl
  obtain ⟨U, hU⟩ := (𝓝 (1 : pattern label J)).exists_antitone_basis
  have hc (n : ℕ) : (d ⁻¹' U n)ᶜ.Countable :=
    (mem_cofinite.mp (ht (hU.mem n))).countable
  have hu : (Set.univ : Set J).Countable := by
    apply (countable_iUnion hc).mono
    intro j _
    obtain ⟨n, hn'⟩ := hU.mem_iff.mp (compl_singleton_mem_nhds (hn j).symm)
    exact mem_iUnion.mpr ⟨n, fun h ↦ hn' h rfl⟩
  have := countable_univ_iff.mp hu
  exact hJ.not_ge mk_le_aleph0

theorem pattern_profile [WellFoundedLT J] (hJ : #J = 𝔠) :
    HomeomorphismProfile00000110011100001101000 := by
  have hI : #(Edge J) ≤ 𝔠 := by
    apply (mk_subtype_le _).trans
    rw [mk_prod, lift_id, hJ, mul_eq_self aleph0_lt_continuum.le]
  have hsep : SeparableSpace (Edge J → label.ker) := separable_power hI
  have hd := orbit_strong.dense_includeKernel (J := J)
  have hn := pattern_not_metric (aleph0_lt_continuum.trans_eq hJ.symm)
  obtain ⟨j⟩ : Nonempty J := mk_ne_zero_iff.mp (by rw [hJ]; exact continuum_ne_zero)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  obtain ⟨D, hc, hD⟩ := exists_countable_dense (Edge J → label.ker)
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, hn, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ?_⟩
  apply h.notCDH d hx' (hc.image includeKernel) (hd.dense_image continuous_includeKernel hD)
  rintro _ ⟨a, _, rfl⟩
  exact congrArg Prod.fst (MonoidHom.mem_ker.mp (a (loop j)).property)

/-- The nonmetrizable homeomorphism profile TBE-OP-6177. -/
theorem nonmetrizableProfile : HomeomorphismProfile00000110011100001101000 :=
  pattern_profile (mk_ord_toType 𝔠)

/-- No countable family distinguishes all coordinate maps when the well-order
has more than continuum many points. -/
theorem pattern_not_separable [WellFoundedLT J] (hJ : 𝔠 < #J) :
    ¬ SeparableSpace (pattern label J) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (pattern label J)
  let f := fun (j : J) (x : pattern label J) ↦ pt (x.val (loop j)) false
  have hf (j : J) : Continuous (f j) := pattern_system.coord_continuous (loop j) false
  have hinj : Function.Injective (fun j (x : D) ↦ f j x.val) := by
    intro i j he
    have he' : f i = f j := Continuous.ext_on hd (hf i) (hf j)
      fun x hx ↦ congrFun he ⟨x, hx⟩
    exact orbit_strong.tag_separates fun x ↦ congrArg (fun a ↦ (label a).1)
      (coord_injective false (congrFun he' x))
  apply hJ.not_ge
  apply (mk_le_of_injective hinj).trans
  rw [mk_arrow, lift_id, lift_id, mk_complex]
  exact (power_le_power_left continuum_ne_zero
    (le_aleph0_iff_set_countable.mpr hc)).trans_eq continuum_power_aleph0

/-- On a longer well-order the subgroup is nonseparable. The definition of
countable dense homogeneity then holds since there are no countable dense sets. -/
theorem longer_pattern_profile [WellFoundedLT J] (hJ : 𝔠 < #J) :
    HomeomorphismProfile00000110011100101101000 := by
  have hcard := aleph0_lt_continuum.trans hJ
  have : Infinite J := infinite_iff.mpr hcard.le
  obtain ⟨j⟩ := (inferInstance : Nonempty J)
  let d := ((MonoidHom.fst Label Label).comp label).comp (project (loop j))
  obtain ⟨x, hx⟩ := orbit_strong.tag_onto (fun _ : J ↦ Multiplicative.ofAdd 1)
  have hx' : d x = Multiplicative.ofAdd 1 := congrFun hx j
  have h := pattern_system (J := J)
  refine ⟨pattern label J, inferInstance, ⟨h.unique⟩, h.notCompact (loop j),
    inferInstance, pattern_not_metric hcard, h.notCountable (loop j), h.notAbelian (loop j),
    h.notTorsion d hx', h.compactOpen, ⟨?_⟩⟩
  intro D _ hc hd _ _
  exact (pattern_not_separable hJ ⟨D, hc, hd⟩).elim

/-- The nonseparable homeomorphism profile TBE-OP-6181. -/
theorem nonseparableProfile : HomeomorphismProfile00000110011100101101000 :=
  longer_pattern_profile ((cantor 𝔠).trans_eq (mk_ord_toType _).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end

end _Consolidated_004
