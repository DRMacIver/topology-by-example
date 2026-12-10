/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import all TopologyByExample.OpenProblems.Solutions.TbeOp4036
import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Hyper

/-!
# A uniform limit of semi-confluent maps onto a Kelley continuum

Problem G39 of J. J. Charatonik and W. J. Charatonik in Pearl, *Problems from Topology
Proceedings*, p. 34, has a negative answer. L. Fernández and I. Puga gave a counterexample
in *On semi-Kelley continua*, Houston J. Math. 45 (2019), 307–315.

Here the target is the straight harmonic fan. Attach two intervals to its vertex and fix
the copy of the fan. Map the first interval up one ray to height 1/3. Map the second
interval up a different ray to height 1, then back down to height 2/3. Each map is
semi-confluent. A continuum missing the vertex meets only one ray. For a continuum
containing the vertex, the fixed copy and the initial parts of the two extra paths lie
in one component of the inverse image. Only the returning part can contribute another
component.

Let both rays converge to the limiting ray. The maps converge uniformly. The subinterval
from height 1/3 to 2/3 on the limiting ray has two isolated preimages with distinct
images, so the limiting map is not semi-confluent.

We use the harmonic fan and its subcontinuum betweenness lemma from `TbeOp4036`, and
the sufficient metric criterion for Kelley’s property from `KelleySpiral.Hyper`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Metric Function
open TopologyByExample.OpenProblems.Solutions.TbeOp4036
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4696

noncomputable section

/-! ## The harmonic fan and its Kelley property -/

abbrev Y := ↥L
def v : Y := ⟨A, A_mem_L⟩
instance : CompactSpace Y := isCompact_iff_compactSpace.1 (Lc_compact 0)
instance : ConnectedSpace Y := isConnected_iff_connectedSpace.1 ⟨⟨A, A_mem_L⟩, Lc_preconnected 0⟩
def radial (s : S) (u : unitInterval) : Y :=
  ⟨pt (u.val-1) s.val,
    pt_mem_Lc ⟨by linarith [u.property.1], by linarith [u.property.2]⟩ s.property⟩
theorem radial_cont : Continuous (fun z : S × unitInterval ↦ radial z.1 z.2) :=
  Continuous.subtype_mk (by unfold pt; fun_prop) _
@[simp] theorem radial_zero (s : S) : radial s 0 = v :=
  Subtype.ext (by apply Prod.ext <;> simp [radial, v, A, pt])
theorem radial_repr (y : Y) : ∃ (s : S) (u : unitInterval), radial s u = y := by
  obtain ⟨x, hx, s, hs, e⟩ := mem_Lc.1 y.property
  exact ⟨⟨s, hs⟩, ⟨x+1, by constructor <;> linarith [hx.1, hx.2]⟩,
    Subtype.ext (by simpa [radial] using e)⟩
def ht (y : Y) : unitInterval :=
  ⟨y.val.1 + 1, by obtain ⟨a, b, _⟩ := L_bounds y.property; constructor <;> linarith⟩
theorem ht_cont : Continuous ht := Continuous.subtype_mk (by fun_prop) _
@[simp] theorem ht_radial (s : S) (u : unitInterval) : ht (radial s u) = u :=
  Subtype.ext (by simp [ht, radial])
theorem slope_bound (s : S) : 0 ≤ s.val ∧ s.val ≤ 1 := by
  refine ⟨S_nonneg s.property, ?_⟩
  rcases s.property with h | ⟨n, h⟩
  · rw [h]; norm_num
  · rw [←h]; exact (div_le_one (by positivity)).2 (by linarith [Nat.cast_nonneg (α := ℝ) n])
theorem radial_dist_same (s : S) (a b : unitInterval) :
    dist (radial s a) (radial s b) = dist a b := by
  change max |(a.val-1)-(b.val-1)| |(1+(a.val-1))*s.val - (1+(b.val-1))*s.val| = |a.val-b.val|
  rw [←sub_mul]
  simp [abs_mul, abs_of_nonneg (slope_bound s).1,
    mul_le_of_le_one_right (abs_nonneg _) (slope_bound s).2]
theorem height_le_dist (x y : Y) : dist (ht x) (ht y) ≤ dist x y := by
  change |(x.val.1+1)-(y.val.1+1)| ≤ max |x.val.1-y.val.1| |x.val.2-y.val.2|
  simp
theorem radial_dist_change (s t : S) (a : unitInterval) :
    dist (radial s a) (radial t a) ≤ |s.val-t.val| := by
  change max |(a.val-1)-(a.val-1)| |(1+(a.val-1))*s.val - (1+(a.val-1))*t.val| ≤ _
  simp [←mul_sub, abs_mul, abs_of_nonneg a.property.1,
    mul_le_of_le_one_left (abs_nonneg _) a.property.2]
def rawQ (Q : Set Y) := Subtype.val '' Q
theorem single_ray {Q : Set Y} (hc : IsPreconnected Q) (hv : v ∉ Q)
    {s : S} {a : unitInterval} (hy : radial s a ∈ Q) : Q ⊆ range (radial s) := by
  intro y h
  obtain ⟨t, b, rfl⟩ := radial_repr y
  by_cases he : s = t
  · exact he ▸ mem_range_self _
  have h0 (s : S) (a : unitInterval) (h : radial s a ∈ Q) : 0 < a.val := by
    refine lt_of_le_of_ne a.property.1 (fun e ↦ hv ?_)
    have e' : a = 0 := Subtype.ext e.symm
    simpa [e'] using h
  have ht : A ∈ rawQ Q := A_mem_of_two_legs (hc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨z, -, rfl⟩; exact z.property)
    (by linarith [h0 s a hy] : -1 < a.val-1) (by linarith [h0 t b h] : -1 < b.val-1)
    (fun e ↦ he (Subtype.ext e)) ⟨_, hy, rfl⟩ ⟨_, h, rfl⟩
  obtain ⟨z, hz, he⟩ := ht
  exact (hv ((show z = v from Subtype.ext he) ▸ hz)).elim
theorem ray_ord {Q : Set Y} (hq : IsCompact Q) (hc : IsPreconnected Q) (s : S) :
    OrdConnected ((radial s) ⁻¹' Q) where
  out' {a} ha {b} hb u hu := by
    have h := seg_sub (hq.image continuous_subtypeVal).isClosed
      (hc.image _ continuous_subtypeVal.continuousOn)
      (show rawQ Q ⊆ L by rintro _ ⟨z, -, rfl⟩; exact z.property)
      (by linarith [a.property.1] : -1 ≤ a.val-1) (by linarith [b.property.1] : -1 ≤ b.val-1)
      (t := s.val) ⟨_, ha, rfl⟩ ⟨_, hb, rfl⟩
    have hu' : u.val-1 ∈ uIcc (a.val-1) (b.val-1) :=
      Icc_subset_uIcc ⟨sub_le_sub_right (show a.val ≤ u.val from hu.1) 1,
        sub_le_sub_right (show u.val ≤ b.val from hu.2) 1⟩
    obtain ⟨y, hy, e⟩ := h ⟨u.val-1, hu', rfl⟩
    change radial s u ∈ Q
    exact (show y = radial s u from Subtype.ext e) ▸ hy

theorem cont_ray (s : S) : Continuous (radial s) :=
  radial_cont.comp (continuous_const.prodMk continuous_id)

theorem scale_dist (s t : S) (a b k : unitInterval) :
    dist (radial s (k*a)) (radial t (k*b)) ≤ dist (radial s a) (radial t b) := by
  change max |(k.val*a.val-1)-(k.val*b.val-1)|
    |(1+(k.val*a.val-1))*s.val-(1+(k.val*b.val-1))*t.val| ≤
    max |(a.val-1)-(b.val-1)| |(1+(a.val-1))*s.val-(1+(b.val-1))*t.val|
  simp only [sub_sub_sub_cancel_right, add_sub_cancel, mul_assoc, ← mul_sub, abs_mul,
    abs_of_nonneg k.property.1]
  apply max_le_max
  · exact mul_le_of_le_one_left (abs_nonneg _) k.property.2
  · exact mul_le_of_le_one_left (abs_nonneg _) k.property.2

theorem metric_at_rooted {K : Set Y} (hc : IsClosed K) (hk : IsConnected K) (hv : v ∈ K)
    {s : S} {a : unitInterval} (hx : radial s a ∈ K) :
    KelleySpiral.MetricKelleyAt (radial s a) K := by
  intro ε hε
  refine ⟨ε, hε, fun y hy ↦ ?_⟩
  obtain ⟨t, b, rfl⟩ := radial_repr y
  let seg (j : unitInterval) := radial t (j*b)
  have hs : Continuous seg := (cont_ray t).comp (continuous_id.mul continuous_const)
  let E := range seg
  have he : IsConnected E := isConnected_range hs
  have h0 : v ∈ E := ⟨0, by simp [seg]⟩
  have h1 : radial t b ∈ E := ⟨1, by simp [seg]⟩
  refine ⟨K ∪ E, hc.union (isCompact_range hs).isClosed, hk.union ⟨v, hv, h0⟩ he,
    Or.inr h1, ?_, ?_⟩
  · rintro z (h | ⟨j, rfl⟩)
    · exact mem_thickening_iff.2 ⟨z, h, by simpa using hε⟩
    · have hz := (ray_ord hc.isCompact hk.2 s).out
          (show 0 ∈ radial s ⁻¹' K by simpa using hv) hx
          (show j*a ∈ Icc 0 a from ⟨(j*a).property.1,
            mul_le_of_le_one_left a.property.1 j.property.2⟩)
      exact mem_thickening_iff.2 ⟨radial s (j*a), hz, (scale_dist t s b a j).trans_lt
        (by rwa [dist_comm])⟩
  · intro z hz
    exact mem_thickening_iff.2 ⟨z, Or.inl hz, by simpa using hε⟩

theorem metric_at_unrooted {K : Set Y} (hc : IsClosed K) (hk : IsConnected K) (hv : v ∉ K)
    {s : S} {a : unitInterval} (hx : radial s a ∈ K) :
    KelleySpiral.MetricKelleyAt (radial s a) K := by
  let x := radial s a
  have ha : a.val ≠ 0 := fun e ↦ hv (by simpa [show a = 0 from Subtype.ext e] using hx)
  let sl (y : Y) := y.val.2 / (1+y.val.1)
  have hsl : ContinuousAt sl x := (continuous_snd.comp continuous_subtypeVal).continuousAt.div
    (continuous_const.add (continuous_fst.comp continuous_subtypeVal)).continuousAt (by
      simpa [x, radial, pt] using ha)
  have eqsl (s : S) (c : unitInterval) (hc : c.val ≠ 0) : sl (radial s c) = s.val := by
    simp [sl, radial, pt, hc]
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.1 hsl (ε/2) (half_pos hε)
  refine ⟨min δ (min (ε/2) a.val),
    lt_min hδ (lt_min (half_pos hε) (lt_of_le_of_ne a.property.1 ha.symm)), fun y hy ↦ ?_⟩
  obtain ⟨t, b, rfl⟩ := radial_repr y
  obtain ⟨hδ', hε', ha'⟩ := lt_min_iff.mp hy |>.imp_right lt_min_iff.mp
  have hdist : dist a b ≤ dist (radial s a) (radial t b) := by
    simpa using height_le_dist (radial s a) (radial t b)
  have hb : b.val ≠ 0 := by
    intro hh
    change |a.val-b.val| ≤ _ at hdist
    rw [hh, sub_zero, abs_of_nonneg a.property.1] at hdist
    exact ha'.not_ge hdist
  have hst : |s.val-t.val| < ε/2 := by
    obtain h := hd (x := radial t b) (by rwa [dist_comm])
    simpa only [eqsl s a ha, eqsl t b hb, x, Real.dist_eq, abs_sub_comm t.val] using h
  let g := radial t ∘ ht
  have hg : Continuous g := (cont_ray t).comp ht_cont
  let E := (radial t) '' uIcc a b
  have hEc : IsConnected E :=
    (show IsConnected (uIcc a b) from ⟨nonempty_uIcc, isPreconnected_uIcc⟩).image _
      (cont_ray t).continuousOn
  let L := g '' K ∪ E
  have gmem (w : Y) (hw : w ∈ K) : dist (g w) w < ε/2 := by
    obtain ⟨c, rfl⟩ := single_ray hk.2 hv hx hw
    simp only [g, comp_apply, ht_radial, dist_comm (radial t c)]
    exact (radial_dist_change s t c).trans_lt hst
  have hcross : (g '' K ∩ E).Nonempty :=
    ⟨radial t a, ⟨x, hx, by simp [g, x]⟩, ⟨a, left_mem_uIcc, rfl⟩⟩
  refine ⟨L, (hc.isCompact.image hg).isClosed.union (isCompact_uIcc.image (cont_ray t)).isClosed,
    (hk.image g hg.continuousOn).union hcross hEc, Or.inr ⟨b, right_mem_uIcc, rfl⟩, ?_, ?_⟩
  · rintro z (⟨w, hw, rfl⟩ | ⟨c, hc, rfl⟩)
    · exact mem_thickening_iff.2 ⟨w, hw, (gmem w hw).trans (half_lt_self hε)⟩
    · apply mem_thickening_iff.2
      refine ⟨x, hx, lt_of_le_of_lt (dist_triangle _ (radial t a) _) ?_⟩
      have hca : dist c a ≤ dist a b := by
        change |c.val-a.val| ≤ |a.val-b.val|
        have H : c.val ∈ uIcc a.val b.val := hc
        rcases le_total a.val b.val with hab | hba
        · rw [uIcc_of_le hab] at H
          rw [abs_of_nonneg (sub_nonneg.2 H.1), abs_of_nonpos (sub_nonpos.2 hab)]
          linarith [H.2]
        · rw [uIcc_of_ge hba] at H
          rw [abs_of_nonpos (sub_nonpos.2 H.2), abs_of_nonneg (sub_nonneg.2 hba)]
          linarith [H.1]
      rw [radial_dist_same]
      have hd' : dist (radial t a) x < ε/2 := by simpa [g, x] using gmem x hx
      linarith [hca.trans hdist]
  · intro w hw
    exact mem_thickening_iff.2 ⟨g w, Or.inl ⟨w, hw, rfl⟩,
      by rw [dist_comm]; exact (gmem w hw).trans (half_lt_self hε)⟩

def slope0 : S := ⟨0, zero_mem_S⟩

instance : Nontrivial Y := ⟨⟨v, radial slope0 1, fun h ↦ by
  have := congrArg ht h
  have hv : ht v = 0 := Subtype.ext (by norm_num [ht, v, A])
  rw [hv, ht_radial] at this
  exact zero_ne_one this⟩⟩

theorem kelley : HasPropertyOfKelley Y := by
  apply KelleySpiral.hasPropertyOfKelley_of_metricKelleyAt
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  intro x K hc hk hx
  obtain ⟨s, a, rfl⟩ := radial_repr x
  by_cases hv : v ∈ K
  · exact metric_at_rooted hc hk hv hx
  · exact metric_at_unrooted hc hk hv hx


abbrev I := unitInterval
/-! ## The fan with two attached intervals -/

abbrev Ambient := Y × I × I × I

def c0 (y : Y) : Ambient := (y, 0, 0, 0)
def c1 (u : I) : Ambient := (v, u, 0, 0)
def c2 (u : I) : Ambient := (v, 0, u, 0)
def c3 (u : I) : Ambient := (v, 0, 1, u)
def domain : Set Ambient := ((range c0 ∪ range c1) ∪ range c2) ∪ range c3
abbrev X := ↥domain
theorem hc0 : Continuous c0 := by unfold c0; fun_prop
theorem hc1 : Continuous c1 := by unfold c1; fun_prop
theorem hc2 : Continuous c2 := by unfold c2; fun_prop
theorem hc3 : Continuous c3 := by unfold c3; fun_prop
instance : CompactSpace X := isCompact_iff_compactSpace.1 <|
  (((isCompact_range hc0).union (isCompact_range hc1)).union (isCompact_range hc2)).union
    (isCompact_range hc3)
instance : ConnectedSpace X := by
  apply isConnected_iff_connectedSpace.1
  have h : IsConnected (range c0 ∪ range c1) := (isConnected_range hc0).union
    (show (range c0 ∩ range c1).Nonempty from ⟨c0 v, mem_range_self _, 0, rfl⟩)
    (isConnected_range hc1)
  have h' : IsConnected ((range c0 ∪ range c1) ∪ range c2) := h.union
    (show ((range c0 ∪ range c1) ∩ range c2).Nonempty from
      ⟨c0 v, Or.inl (mem_range_self _), 0, rfl⟩)
    (isConnected_range hc2)
  exact h'.union (show (((range c0 ∪ range c1) ∪ range c2) ∩ range c3).Nonempty from
    ⟨c2 1, Or.inr (mem_range_self _), 0, rfl⟩) (isConnected_range hc3)

def core (y : Y) : X := ⟨c0 y, Or.inl (Or.inl (Or.inl (mem_range_self _)))⟩
def e1 (u : I) : X := ⟨c1 u, Or.inl (Or.inl (Or.inr (mem_range_self _)))⟩
def e2 (u : I) : X := ⟨c2 u, Or.inl (Or.inr (mem_range_self _))⟩
def e3 (u : I) : X := ⟨c3 u, Or.inr (mem_range_self _)⟩
@[simp] theorem e1_zero : e1 0 = core v := rfl
@[simp] theorem e2_zero : e2 0 = core v := rfl
@[simp] theorem e3_zero : e3 0 = e2 1 := rfl
theorem cont_core : Continuous core := hc0.subtype_mk _
theorem cont_e1 : Continuous e1 := hc1.subtype_mk _
theorem cont_e2 : Continuous e2 := hc2.subtype_mk _
theorem cont_e3 : Continuous e3 := hc3.subtype_mk _
theorem casesX (x : X) :
    (∃ y, core y = x) ∨ (∃ u, e1 u = x) ∨ (∃ u, e2 u = x) ∨ (∃ u, e3 u = x) := by
  rcases x.property with (((⟨y, e⟩ | ⟨u, e⟩) | ⟨u, e⟩) | ⟨u, e⟩)
  · exact Or.inl ⟨y, Subtype.ext e⟩
  · exact Or.inr (Or.inl ⟨u, Subtype.ext e⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨u, Subtype.ext e⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨u, Subtype.ext e⟩))
instance : Nontrivial X :=
  (show Injective core from fun _ _ h ↦ congrArg (fun x : X ↦ x.val.1) h).nontrivial
theorem metric_X : IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

def third (u : I) : I := ⟨u.val/3, by constructor <;> linarith [u.property.1, u.property.2]⟩
def ret (u : I) : I := ⟨1-u.val/3, by constructor <;> linarith [u.property.1, u.property.2]⟩
def raw (s t : S) (x : Ambient) : ℝ × ℝ :=
  (x.1.val.1 + x.2.1.val/3 + x.2.2.1.val - x.2.2.2.val/3,
   x.1.val.2 + x.2.1.val/3*s.val + (x.2.2.1.val-x.2.2.2.val/3)*t.val)
theorem raw_c0 (s t : S) (y : Y) : raw s t (c0 y) = y.val := by simp [raw, c0]
theorem raw_c1 (s t : S) (u : I) : raw s t (c1 u) = (radial s (third u)).val := by
  ext <;> simp [raw, c1, radial, third, v, A, pt]; ring
theorem raw_c2 (s t : S) (u : I) : raw s t (c2 u) = (radial t u).val := by
  ext <;> simp [raw, c2, radial, v, A, pt]; ring
theorem raw_c3 (s t : S) (u : I) : raw s t (c3 u) = (radial t (ret u)).val := by
  apply Prod.ext <;> dsimp [raw, c3, radial, ret, v, A, pt] <;> ring
def fold (s t : S) (x : X) : Y :=
  ⟨raw s t x.val, by
    rcases casesX x with (⟨y, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact raw_c0 s t y ▸ y.property
    · exact raw_c1 s t u ▸ (radial s (third u)).property
    · exact raw_c2 s t u ▸ (radial t u).property
    · exact raw_c3 s t u ▸ (radial t (ret u)).property⟩
@[simp] theorem fold_core (s t : S) (y : Y) : fold s t (core y) = y := Subtype.ext (raw_c0 ..)
@[simp] theorem fold_e1 (s t : S) (u : I) : fold s t (e1 u) = radial s (third u) :=
  Subtype.ext (raw_c1 ..)
@[simp] theorem fold_e2 (s t : S) (u : I) : fold s t (e2 u) = radial t u := Subtype.ext (raw_c2 ..)
@[simp] theorem fold_e3 (s t : S) (u : I) : fold s t (e3 u) = radial t (ret u) :=
  Subtype.ext (raw_c3 ..)
theorem cont_fold (s t : S) : Continuous (fold s t) :=
  (show Continuous (raw s t) by unfold raw; fun_prop).comp continuous_subtypeVal
    |>.subtype_mk _
theorem surj_fold (s t : S) : Surjective (fold s t) := fun y ↦ ⟨core y, fold_core ..⟩

def sn (n : ℕ) : S := ⟨tn n, tn_mem_S n⟩
theorem sn_ne (n : ℕ) : sn n ≠ sn (n+1) := by
  intro h
  have e := congrArg Subtype.val h
  change 1/((n:ℝ)+1) = 1/(((n+1:ℕ):ℝ)+1) at e
  simp only [Nat.cast_add, Nat.cast_one] at e
  field_simp at e
  linarith
theorem uniform : ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, ∀ x : X,
    dist (fold (sn n) (sn (n+1)) x) (fold slope0 slope0 x) < ε := by
  intro ε hε
  have lim : Tendsto (fun n : ℕ ↦ 1/((n:ℝ)+1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 lim ε hε
  have bound (n : ℕ) (hn : n ≥ N) : |(sn n).val-slope0.val| < ε := hN _ hn
  refine ⟨N, fun n hn x ↦ ?_⟩
  rcases casesX x with (⟨y, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
  · simpa using hε
  · simp only [fold_e1]
    exact (radial_dist_change ..).trans_lt (bound n hn)
  · simp only [fold_e2]
    exact (radial_dist_change ..).trans_lt (bound _ (hn.trans (Nat.le_succ _)))
  · simp only [fold_e3]
    exact (radial_dist_change ..).trans_lt (bound _ (hn.trans (Nat.le_succ _)))

/-! ## Semi-confluence when the two rays are distinct -/

/-- If every point outside one preconnected set lies in a preconnected set mapping onto
the whole continuum, the component images are ordered by inclusion. -/
theorem component_dichotomy {A B : Type} [TopologicalSpace A] (f : A → B)
    (Q : Set B) (D : Set A) (hD : IsPreconnected D) (hDF : D ⊆ f ⁻¹' Q)
    (hrest : ∀ x ∈ f ⁻¹' Q, x ∉ D → ∃ E : Set A, IsPreconnected E ∧ x ∈ E ∧
      E ⊆ f ⁻¹' Q ∧ Q ⊆ f '' E) {x : A} (hx : x ∈ f ⁻¹' Q) :
    f '' connectedComponentIn (f ⁻¹' Q) x = Q ∨ connectedComponentIn (f ⁻¹' Q) x = D := by
  let C := connectedComponentIn (f ⁻¹' Q) x
  have hc : C ⊆ f ⁻¹' Q := connectedComponentIn_subset _ _
  by_cases h : C ⊆ D
  · exact Or.inr (h.antisymm (hD.subset_connectedComponentIn (h (mem_connectedComponentIn hx)) hDF))
  · obtain ⟨y, hy, hy'⟩ := Set.not_subset.1 h
    obtain ⟨E, he, hyE, hE, hQ⟩ := hrest y (hc hy) hy'
    exact Or.inl ((image_subset_iff.2 hc).antisymm (hQ.trans (image_mono (by
      change E ⊆ connectedComponentIn (f ⁻¹' Q) x
      rw [connectedComponentIn_eq hy]
      exact he.subset_connectedComponentIn hyE hE))))

abbrev Piece (e : I → X) (s t : S) (Q : Set Y) :=
  e '' ((fold s t ∘ e) ⁻¹' Q)
theorem piece_sub (e : I → X) (s t : S) (Q : Set Y) : Piece e s t Q ⊆ fold s t ⁻¹' Q :=
  image_subset_iff.2 Subset.rfl

theorem ray_piece (e : I → X) (he : Continuous e) (s t b : S) (g : I → I)
    (hmono : Monotone g ∨ Antitone g) (h : ∀ u, fold s t (e u) = radial b (g u))
    {Q : Set Y} (hc : IsCompact Q) (hq : IsPreconnected Q) : IsPreconnected (Piece e s t Q) := by
  apply IsPreconnected.image _ _ he.continuousOn
  apply isPreconnected_iff_ordConnected.2
  refine ⟨fun {a} ha {c} hc' u hu ↦ ?_⟩
  change fold s t (e u) ∈ Q
  rw [h]
  change fold s t (e a) ∈ Q at ha
  change fold s t (e c) ∈ Q at hc'
  rw [h] at ha hc'
  rcases hmono with hm | hm
  · exact (ray_ord hc hq b).out ha hc' ⟨hm hu.1, hm hu.2⟩
  · exact (ray_ord hc hq b).out hc' ha ⟨hm hu.2, hm hu.1⟩

theorem order_third : Monotone third := fun _ _ h ↦
  div_le_div_of_nonneg_right h (by norm_num : (0:ℝ) ≤ 3)
theorem order_ret : Antitone ret := fun a b h ↦
  sub_le_sub_left (div_le_div_of_nonneg_right (show a.val ≤ b.val from h)
    (by norm_num : (0:ℝ) ≤ 3)) 1

theorem distinct_legs {s t : S} (hst : s ≠ t) {a b : I} (h : radial s a = radial t b) :
    radial s a = v := by
  have e : a = b := by simpa using congrArg ht h
  subst b
  by_cases h0 : a.val = 0
  · simp [show a = 0 from Subtype.ext h0]
  · have h' := congrArg (fun z : Y ↦ z.val.2) h
    have hs : a.val*s.val = a.val*t.val := by simpa [radial, pt] using h'
    exact (hst (Subtype.ext (mul_left_cancel₀ h0 hs))).elim

theorem semi_fold {s t : S} (hst : s ≠ t) :
    PearlTopologyProceedings1.IsSemiConfluentMap (fold s t) := by
  refine ⟨cont_fold s t, surj_fold s t, fun Q hcomp hconn _ x y ↦ ?_⟩
  let f := fold s t
  let C := core '' Q
  let P := Piece e1 s t Q
  let R := Piece e2 s t Q
  let B := Piece e3 s t Q
  have hC : IsPreconnected C := hconn.2.image _ cont_core.continuousOn
  have hP : IsPreconnected P :=
    ray_piece _ cont_e1 _ _ s third (Or.inl order_third) (fold_e1 s t) hcomp hconn.2
  have hR : IsPreconnected R :=
    ray_piece _ cont_e2 _ _ t id (Or.inl monotone_id) (fold_e2 s t) hcomp hconn.2
  have hB : IsPreconnected B :=
    ray_piece _ cont_e3 _ _ t ret (Or.inr order_ret) (fold_e3 s t) hcomp hconn.2
  have hcsub : C ⊆ f ⁻¹' Q := by rintro _ ⟨w, hw, rfl⟩; simpa [f] using hw
  have hcov : Q ⊆ f '' C := fun w hw ↦ ⟨core w, ⟨w, hw, rfl⟩, fold_core ..⟩
  have hparts {x : X} (hx : x ∈ f ⁻¹' Q) : x ∈ C ∨ x ∈ P ∨ x ∈ R ∨ x ∈ B := by
    rcases casesX x with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact Or.inl ⟨w, by simpa [f] using hx, rfl⟩
    · exact Or.inr (Or.inl ⟨u, hx, rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨u, hx, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨u, hx, rfl⟩))
  let Full (z : X) := ∃ E : Set X, IsPreconnected E ∧ z ∈ E ∧ E ⊆ f ⁻¹' Q ∧ Q ⊆ f '' E
  have ans : ∃ D : Set X, IsPreconnected D ∧ D ⊆ f ⁻¹' Q ∧ ∀ z ∈ f ⁻¹' Q, z ∉ D → Full z := by
    by_cases hv : v ∈ Q
    · let T := (C ∪ P) ∪ R
      have hpc : core v ∈ C := ⟨v, hv, rfl⟩
      have hpp : core v ∈ P := ⟨0, by change fold s t (core v) ∈ Q; simpa using hv, rfl⟩
      have hpr : core v ∈ R := ⟨0, by simpa [comp_def, e2_zero] using hv, rfl⟩
      have hT : IsPreconnected T :=
        (hC.union (core v) hpc hpp hP).union (core v) (Or.inl hpc) hpr hR
      refine ⟨B, hB, piece_sub .., fun z hz hb ↦ ⟨T, hT, ?_,
          union_subset (union_subset hcsub (piece_sub ..)) (piece_sub ..),
        hcov.trans (image_mono (fun w hw ↦ Or.inl (Or.inl hw)))⟩⟩
      rcases hparts hz with h | h | h | h
      exacts [Or.inl (Or.inl h), Or.inl (Or.inr h), Or.inr h, (hb h).elim]
    · by_cases hs : (Q ∩ range (radial s)).Nonempty
      · obtain ⟨_, hw, ⟨a, rfl⟩⟩ := hs
        have hsingle := single_ray hconn.2 hv hw
        have hnt (u : I) : radial t u ∉ Q := by
          intro hu
          obtain ⟨b, hb⟩ := hsingle hu
          exact hv ((distinct_legs hst hb) ▸ hb.symm ▸ hu)
        refine ⟨P, hP, piece_sub .., fun z hz hp ↦ ?_⟩
        rcases hparts hz with h | h | ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩
        · exact ⟨C, hC, h, hcsub, hcov⟩
        · exact (hp h).elim
        · exact (hnt u (by simpa [comp_def] using hu)).elim
        · exact (hnt (ret u) (by simpa [comp_def] using hu)).elim
      · refine ⟨B, hB, piece_sub .., fun z hz hb ↦ ?_⟩
        rcases hparts hz with h | ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩ | h
        · exact ⟨C, hC, h, hcsub, hcov⟩
        · exact (hs ⟨radial s (third u), by simpa [comp_def] using hu, mem_range_self _⟩).elim
        · have h := single_ray hconn.2 hv (show radial t u ∈ Q by simpa [comp_def] using hu)
          refine ⟨R, hR, ⟨u, hu, rfl⟩, piece_sub .., fun w hw ↦ ?_⟩
          obtain ⟨u', rfl⟩ := h hw
          exact ⟨e2 u', ⟨u', by simpa [comp_def] using hw, rfl⟩, fold_e2 ..⟩
        · exact (hb h).elim
  obtain ⟨D, hd, hsub, hrest⟩ := ans
  have dx := component_dichotomy f Q D hd hsub hrest x.property
  have dy := component_dichotomy f Q D hd hsub hrest y.property
  change f '' (Subtype.val '' connectedComponent x) ⊆ f '' (Subtype.val '' connectedComponent y) ∨ _
  rw [← connectedComponentIn_eq_image x.property, ← connectedComponentIn_eq_image y.property]
  rcases dx with h | h
  · right
    rw [h]
    exact image_subset_iff.2 (connectedComponentIn_subset _ _)
  · rcases dy with h' | h'
    · left
      rw [h']
      exact image_subset_iff.2 (connectedComponentIn_subset _ _)
    · rw [h, h']
      exact Or.inl Subset.rfl

/-! ## Failure on the limiting ray -/

def lo : I := third 1
def hi : I := ret 1
def testQ : Set Y := radial slope0 '' Icc lo hi
theorem lohi : lo < hi := by change (1:ℝ)/3 < 1-1/3; norm_num
theorem test_mem (u : I) : radial slope0 u ∈ testQ ↔ u ∈ Icc lo hi :=
  ⟨fun ⟨w, hw, h⟩ ↦ (show w = u by simpa using congrArg ht h) ▸ hw, fun h ↦ ⟨u, h, rfl⟩⟩

theorem isolated_in {A : Type} [TopologicalSpace A] [T1Space A] {F : Set A} (x : F)
    {U : Set A} (ho : IsOpen U) (hx : x.val ∈ U) (h : ∀ y ∈ F, y ∈ U → y = x.val) :
    Subtype.val '' connectedComponent x = {x.val} := by
  have eq : (Subtype.val : F → A) ⁻¹' U = {x} := by
    ext y
    exact ⟨fun hy ↦ Subtype.ext (h y.val y.property hy), fun e ↦ (mem_singleton_iff.1 e) ▸ hx⟩
  have hcl : IsClopen ({x} : Set F) :=
    ⟨isClosed_singleton, eq ▸ (ho.preimage continuous_subtypeVal)⟩
  exact (by rw [show connectedComponent x = {x} from (hcl.connectedComponent_subset rfl).antisymm
    (singleton_subset_iff.2 mem_connectedComponent), image_singleton])

theorem not_semi : ¬ PearlTopologyProceedings1.IsSemiConfluentMap (fold slope0 slope0) := by
  intro h
  let f := fold slope0 slope0
  let F := f ⁻¹' testQ
  let x : F := ⟨e1 1,
    by change fold _ _ (e1 1) ∈ testQ; rw [fold_e1, test_mem]; exact ⟨le_rfl, lohi.le⟩⟩
  let y : F := ⟨e3 1,
    by change fold _ _ (e3 1) ∈ testQ; rw [fold_e3, test_mem]; exact ⟨lohi.le, le_rfl⟩⟩
  have hU : IsOpen {z : X | 0 < z.val.2.1.val} := isOpen_lt continuous_const (by fun_prop)
  have hV : IsOpen {z : X | 0 < z.val.2.2.2.val} := isOpen_lt continuous_const (by fun_prop)
  have hx := isolated_in x hU (show 0 < (1:ℝ) by norm_num) (by
    intro z hz hu
    rcases casesX z with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · obtain hw := ((test_mem _).1 (by simpa [F, f] using hz)).1
      change (1:ℝ)/3 ≤ u.val/3 at hw
      have eu : u = 1 := Subtype.ext (by change u.val = 1; linarith [u.property.2])
      exact congrArg e1 eu
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim)
  have hy := isolated_in y hV (show 0 < (1:ℝ) by norm_num) (by
    intro z hz hu
    rcases casesX z with (⟨w, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩ | ⟨u, rfl⟩)
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · exact ((lt_irrefl (0:ℝ)) hu).elim
    · obtain hw := ((test_mem _).1 (by simpa [F, f] using hz)).2
      change 1-u.val/3 ≤ 1-(1:ℝ)/3 at hw
      have eu : u = 1 := Subtype.ext (by change u.val = 1; linarith [u.property.2])
      exact congrArg e3 eu)
  have hQ : IsConnected testQ := (isConnected_Icc lohi.le).image _ (cont_ray slope0).continuousOn
  obtain hh := h.2.2 testQ (isCompact_Icc.image (cont_ray slope0)) hQ hQ.1 x y
  change f '' (Subtype.val '' connectedComponent x) ⊆ f '' (Subtype.val '' connectedComponent y) ∨
    f '' (Subtype.val '' connectedComponent y) ⊆ f '' (Subtype.val '' connectedComponent x) at hh
  have e : f x.val ≠ f y.val := fun he ↦ lohi.ne (by simpa [x, y, f, lo, hi] using congrArg ht he)
  simp [hx, hy, e, e.symm] at hh

/-- The sequence folds two additional intervals onto distinct rays of the harmonic fan.
Its uniform limit folds them onto the same ray and fails semi-confluence. -/
public theorem disproved :
    ¬ PearlTopologyProceedings1.PearlG39UniformLimitSemiConfluentOntoKelley :=
  fun h ↦ not_semi (h X Y (fold slope0 slope0) (fun n ↦ fold (sn n) (sn (n+1)))
    metric_X kelley (fun n ↦ semi_fold (sn_ne n)) uniform)
end
end TopologyByExample.OpenProblems.Solutions.TbeOp4696
