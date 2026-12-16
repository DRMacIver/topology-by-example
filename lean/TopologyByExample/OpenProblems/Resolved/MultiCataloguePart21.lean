/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart14
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart15
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart19
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart20
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.Spaces.RealAndMetric.Bundle03
import TopologyByExample.Theorems.Consolidated.GeneralPart05

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart21`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0903.lean
section _Consolidated_001

/-!
# Fixed points on cones over dendroids

R. Mańka, *Results and Problems in Fixed Point Theory for Tree-Like Continua*,
Topology Proceedings 39 (2012), pp. 119–120, deduces the cone result (Corollary 3.5)
from a theorem of A. Tominaga (Theorem 3.4 there). Mańka cites Tominaga,
*A note on a fixed point theorem of Okhezin*, Proc. Amer. Math. Soc. 114 (1992),
1139–1143. He also observes after Theorem 3.6 that small tree retractions suffice.

Here we use the approximative absolute retract property obtained from small tree
retractions in `TbeOp0718.aar`. For a fixed-point-free map of a cone, all pairs of
points related by the map at the same height stay uniformly away from the vertex
and have uniformly separated base coordinates. Approximating the base through the
Hilbert cube and applying the cube fixed-point theorem contradicts this separation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped OnePoint unitInterval
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0903

variable {X : Type}

/-- Include the half-open cylinder in the closed cylinder. -/
private def incl : X × ↥(Ico (0 : ℝ) 1) → X × I :=
  Prod.map id (inclusion Ico_subset_Icc_self)

/-- Collapse the upper face to the point at infinity. -/
private noncomputable def collapse (z : X × I) : ConeSpace X :=
  if h : (z.2 : ℝ) < 1 then ↑(z.1, (⟨z.2, z.2.property.1, h⟩ : Ico (0 : ℝ) 1))
  else ∞

/-- Finite points of the cone have their original cylinder coordinates. -/
private theorem collapse_incl (z : X × ↥(Ico (0 : ℝ) 1)) : collapse (incl z) = ↑z :=
  dite_eq_left z.2.property.2

/-- The upper face is sent to the vertex. -/
private theorem collapse_top (x : X) : collapse (x, 1) = ∞ :=
  dite_eq_right (lt_irrefl (1 : ℝ))

/-- Away from the vertex the preimage is the inclusion of the finite part. -/
private theorem preimage_collapse {s : Set (ConeSpace X)} (hs : ∞ ∉ s) :
    collapse ⁻¹' s = incl '' ((↑) ⁻¹' s : Set (X × ↥(Ico (0 : ℝ) 1))) := by
  ext ⟨x, t⟩
  constructor
  · intro h
    change collapse (x, t) ∈ s at h
    by_cases ht : (t : ℝ) < 1
    · rw [collapse, dite_eq_left ht] at h
      exact ⟨(x, ⟨t, t.property.1, ht⟩), h, rfl⟩
    · rw [collapse, dite_eq_right ht] at h
      exact (hs h).elim
  · rintro ⟨z, hz, he⟩
    rw [mem_preimage, ← he, collapse_incl]
    exact hz

section Cylinder

variable [TopologicalSpace X] [T2Space X]

/-- Open sets at the vertex pull back to complements of compact sets. -/
private theorem continuous_collapse : Continuous (collapse (X := X)) := by
  have hi : IsOpenEmbedding (incl (X := X)) := by
    refine IsOpenEmbedding.id.prodMap (.inclusion _ ?_)
    rw [show (Subtype.val ⁻¹' Ico (0 : ℝ) 1 : Set I) = {t : I | (t : ℝ) < 1} from
      Set.ext fun t ↦ and_iff_right t.property.1]
    exact isOpen_lt continuous_subtypeVal continuous_const
  refine continuous_def.mpr fun s hs ↦ ?_
  by_cases h : ∞ ∈ s
  · rw [← isClosed_compl_iff, ← preimage_compl, preimage_collapse (notMem_compl_iff.mpr h)]
    exact (((OnePoint.isOpen_def.mp hs).1 h).image hi.continuous).isClosed
  · rw [preimage_collapse h]
    exact hi.isOpenMap _ ((OnePoint.isOpen_def.mp hs).2)

variable [CompactSpace X] [Nonempty X]

/-- Identify the one-point compactification with the quotient by the upper face. -/
private theorem quotient_collapse : IsQuotientMap (collapse (X := X)) := by
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) := HalfOpenInterval.locallyCompactSpace
  refine continuous_collapse.isClosedMap.isQuotientMap continuous_collapse ?_
  intro z
  induction z using OnePoint.rec with
  | infty => exact ⟨(Classical.arbitrary X, 1), collapse_top _⟩
  | coe z => exact ⟨incl z, collapse_incl z⟩

/-- A continuous map constant on the upper face descends to the cone. -/
private theorem descend {Y : Type} [TopologicalSpace Y] {g : X × I → Y} {y : Y}
    (hg : Continuous g) (htop : ∀ x, g (x, 1) = y) :
    ∃ a : ConeSpace X → Y, Continuous a ∧ ∀ z, a (collapse z) = g z := by
  let a : ConeSpace X → Y := fun z ↦ z.elim y (g ∘ incl)
  have ha (z : X × I) : a (collapse z) = g z := by
    obtain ⟨x, t⟩ := z
    rcases t.property.2.eq_or_lt with ht | ht
    · have h : t = 1 := Subtype.ext ht
      rw [h, collapse_top, htop]
      rfl
    · rw [collapse, dite_eq_left ht]
      rfl
  refine ⟨a, quotient_collapse.continuous_iff.mpr ?_, ha⟩
  rwa [show a ∘ collapse = g from funext ha]

end Cylinder

/-- The separation of same-height pairs related by a fixed-point-free map. -/
private theorem separation [MetricSpace X] [CompactSpace X] {f : ConeSpace X → ConeSpace X}
    (hf : Continuous f) (hn : ∀ z, f z ≠ z) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x y : X, ∀ t : I, f (collapse (x, t)) = collapse (y, t) →
      ε ≤ 1 - (t : ℝ) ∧ ε ≤ dist y x := by
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) := HalfOpenInterval.locallyCompactSpace
  let S : Set (X × X × I) :=
    {z | f (collapse (z.1, z.2.2)) = collapse (z.2.1, z.2.2)}
  have hS : IsClosed S := isClosed_eq
    (hf.comp (continuous_collapse.comp (continuous_fst.prodMk continuous_snd.snd)))
    (continuous_collapse.comp (continuous_snd.fst.prodMk continuous_snd.snd))
  let d : X × X × I → ℝ := fun z ↦ min (1 - (z.2.2 : ℝ)) (dist z.2.1 z.1)
  have hd : Continuous d := by unfold d; fun_prop
  have hpos : ∀ z ∈ S, 0 < d z := by
    rintro ⟨x, y, t⟩ h
    change f (collapse (x, t)) = collapse (y, t) at h
    refine lt_min (sub_pos.mpr (lt_of_le_of_ne t.property.2 ?_)) (dist_pos.mpr ?_)
    · intro he
      have ht : t = 1 := Subtype.ext he
      rw [ht, collapse_top, collapse_top] at h
      exact hn _ h
    · change y ≠ x
      rintro rfl
      exact hn _ h
  obtain ⟨ε, hε, he⟩ := hS.isCompact.exists_forall_le' hd.continuousOn hpos
  exact ⟨ε, hε, fun x y t h ↦ le_min_iff.mp (he (x, y, t) h)⟩

/-- Use the extra coordinate for height. Taper the remaining coordinates to zero
at the vertex, preserving the base map below the top strip of width ε. -/
private theorem encode [TopologicalSpace X] [T2Space X] [CompactSpace X] [Nonempty X]
    {i : X → ℕ → I} (hi : Continuous i) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : ConeSpace X → Option ℕ → I, Continuous a ∧
      (∀ x t, a (collapse (x, t)) none = t) ∧
      ∀ x (t : I), ε ≤ 1 - (t : ℝ) → (fun n ↦ a (collapse (x, t)) (some n)) = i x := by
  let scale : I → I := fun t ↦
    ⟨min 1 ((1 - (t : ℝ)) / ε),
      le_min zero_le_one (div_nonneg (sub_nonneg.mpr t.property.2) hε.le), min_le_left _ _⟩
  have hc : Continuous scale := by unfold scale; fun_prop
  have h1 : scale 1 = 0 := by ext; simp [scale]
  let g : X × I → Option ℕ → I := fun z j ↦ j.elim z.2 (fun n ↦ scale z.2 * i z.1 n)
  have hg : Continuous g := by
    refine continuous_pi fun j ↦ ?_
    cases j with
    | none => exact continuous_snd
    | some n =>
      exact (hc.comp continuous_snd).mul ((continuous_apply n).comp (hi.comp continuous_fst))
  have htop (x : X) : g (x, 1) = fun j ↦ j.elim 1 (fun _ ↦ 0) := by
    funext j
    cases j <;> simp [g, h1]
  obtain ⟨a, ha, he⟩ := descend hg htop
  refine ⟨a, ha, fun x t ↦ congrFun (he (x, t)) none, ?_⟩
  intro x t ht
  have hs : scale t = 1 := Subtype.ext (min_eq_left ((one_le_div hε).mpr ht))
  funext n
  rw [he]
  exact (congrArg (· * i x n) hs).trans (one_mul _)

/-- The cone over a compact metric approximative absolute retract has the fixed-point property. -/
theorem coneFPP_of_aar [MetricSpace X] (hX : IsApproxAbsoluteRetract X) :
    HasFixedPointProperty (ConeSpace X) := by
  have : CompactSpace X := hX.1
  have : Nonempty X := hX.2.1
  intro f hf
  by_contra! hn
  obtain ⟨ε, hε, hsep⟩ := separation hf hn
  obtain ⟨i, hi⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  let : MetricSpace (ℕ → I) := metrizableSpaceMetric _
  obtain ⟨p, hp, happ⟩ := hX.2.2 _ i hi ε hε
  obtain ⟨a, ha, hheight, hbase⟩ := encode hi.continuous hε
  let base : (Option ℕ → I) → X := fun u ↦ p (fun n ↦ u (some n))
  have hb : Continuous base := hp.comp (continuous_pi fun n ↦ continuous_apply (some n))
  let b : (Option ℕ → I) → ConeSpace X := fun u ↦ collapse (base u, u none)
  have hbc : Continuous b := continuous_collapse.comp (hb.prodMk (continuous_apply none))
  obtain ⟨u, hu⟩ := (CompleteInvariance.fixedPointProperty_pi_unitInterval (Option ℕ)).out
    (a ∘ f ∘ b) (ha.comp (hf.comp hbc))
  obtain ⟨⟨y, t⟩, hy⟩ := quotient_collapse.surjective (f (b u))
  have he : a (collapse (y, t)) = u := (congrArg a hy).trans hu
  have ht : t = u none := (hheight y t).symm.trans (congrFun he none)
  subst t
  obtain ⟨hl, hd⟩ := hsep (base u) y (u none) hy.symm
  have h : (fun n ↦ u (some n)) = i y := by
    simpa only [he] using hbase y (u none) hl
  have heq : base u = p (i y) := congrArg p h
  rw [heq] at hd
  exact (happ y).not_ge hd

/-- TBE-OP-0903. Every continuous self-map of the cone over a dendroid has a fixed point. -/
theorem coneOverDendroidFPP : ContinuaAndDimension.ConeOverDendroidFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  exact coneFPP_of_aar (TbeOp0718.aar X hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0903

end
end _Consolidated_001

-- Source: TbeOp0502/Crooked.lean
section _Consolidated_002

/-!
# Crooked iterates for lifts of the doubling map

We prove the approximation step of P. Minc, *A hereditarily indecomposable tree-like
continuum without the fixed point property*, §2, for real lifts. The perturbation here is
the identity plus an odd periodic wave. Its swing fixes the number of iterates needed,
while its step size can still be chosen arbitrarily small. At each iteration, overlapping
small intervals have approximately nested images by the return property of the walk.
As soon as one interval is large, its image contains almost all of a neighbourhood of
that interval. This bounds the loss in propagating approximate nesting.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

namespace Bend

variable {I J : Set ℝ} {r : ℝ} {f : ℝ → ℝ}

theorem near_common (ci : IsCompact I) (hz : (I ∩ J).Nonempty)
    (hi : diam I ≤ r) : Inside r I J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  intro x hx
  refine ⟨z,h₂,?_⟩
  rw [← Real.dist_eq]
  exact (dist_le_diam_of_mem ci.isBounded hx h₁).trans hi

theorem spread_bound (ci : IsCompact I) (cj : IsCompact J)
    (hz : (I ∩ J).Nonempty) : diam (I ∪ J) ≤ diam I + diam J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  apply diam_le_of_forall_dist_le (add_nonneg diam_nonneg diam_nonneg)
  rintro x (hx | hx) y (hy | hy)
  · exact le_add_of_le_of_nonneg (dist_le_diam_of_mem ci.isBounded hx hy) diam_nonneg
  · exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hx h₁) (dist_le_diam_of_mem cj.isBounded h₂ hy))
  · rw [dist_comm]
    exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hy h₁) (dist_le_diam_of_mem cj.isBounded h₂ hx))
  · exact le_add_of_nonneg_of_le diam_nonneg (dist_le_diam_of_mem cj.isBounded hx hy)

variable (p : Wave)

theorem comparison (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r)
    (h : Comparable r I J) : Comparable (5 * r) (p.move '' I) (p.move '' J) := by
  have inc {A B : Set ℝ} (cb : IsCompact B) (hb : IsConnected B) (hB : p.t ≤ diam B)
      (k : Inside r A B) : Inside (5 * r) (p.move '' A) (p.move '' B) := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨y,hy,he⟩ := k _ hx
    obtain ⟨z,hz,he'⟩ := p.enlarge hb cb hB hy he
    exact ⟨z,hz,he'.trans (by linarith [p.ht])⟩
  have promote {A B : Set ℝ} (k : Inside (5 * p.t) A B) : Inside (5 * r) A B := by
    intro x hx
    obtain ⟨y,hy,e⟩ := k x hx
    exact ⟨y,hy,e.trans (by linarith)⟩
  have hz' : (J ∩ I).Nonempty := by rwa [inter_comm]
  rcases le_total p.t (diam I) with ei | ei
  · rcases le_total p.t (diam J) with ej | ej
    · exact h.imp (inc cj hj ej) (inc ci hi ei)
    exact .inr (inc ci hi ei (near_common cj hz' (ej.trans hr)))
  rcases le_total p.t (diam J) with ej | ej
  · exact .inl (inc cj hj ej (near_common ci hz (ei.trans hr)))
  exact (p.bend ci hi cj hj hz (by linarith [spread_bound ci cj hz])).imp promote promote

theorem inside_lip {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (h : Inside r I J) : Inside (L * r) (f '' I) (f '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨y,hy,he⟩ := h x hx
  exact ⟨_,mem_image_of_mem _ hy,(hl x y).trans
    (mul_le_mul_of_nonneg_left he (zero_le_one.trans hL))⟩

theorem propagate {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (hf : Continuous f) (n : ℕ) (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r) (h : Comparable r I J) :
    Comparable ((5 * L) ^ n * r) ((f ∘ p.move)^[n] '' I) ((f ∘ p.move)^[n] '' J) := by
  induction n generalizing I J r with
  | zero => simpa using h
  | succ n ih =>
    let g := f ∘ p.move
    have hg : Continuous g := hf.comp p.cont
    have h₁ := comparison p ci hi cj hj hz hr h
    have k : Comparable (L * (5 * r)) (g '' I) (g '' J) := by
      unfold g
      rw [image_comp, image_comp]
      exact h₁.imp (inside_lip hL hl) (inside_lip hL hl)
    obtain ⟨z,hz₁,hz₂⟩ := hz
    have kn := ih (ci.image hg) (hi.image _ hg.continuousOn) (cj.image hg)
      (hj.image _ hg.continuousOn)
      ⟨g z,mem_image_of_mem _ hz₁,mem_image_of_mem _ hz₂⟩
      (by linarith [le_mul_of_one_le_left (p.ht.le.trans hr) hL,p.ht]) k
    rw [iterate_succ, image_comp _ _ I, image_comp _ _ J, pow_succ, show
      (5 * L) ^ n * (5 * L) * r = (5 * L) ^ n * (L * (5 * r)) by ring]
    exact kn

theorem adjusted (hf : Stage f) : Stage (f ∘ p.move) := by
  obtain ⟨a,ha⟩ := hf.lip
  obtain ⟨b,hb⟩ := p.lip
  refine ⟨⟨_,ha.comp hb⟩, ?_, ?_, ?_⟩
  · intro x
    simp only [Function.comp_apply, p.odd, hf.odd]
  · intro k x
    simp only [Function.comp_apply, p.periodic, hf.period]
  intro I ci hi
  rw [image_comp]
  exact (mul_le_mul_of_nonneg_left (p.stretch ci hi) (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
    (hf.expands _ (ci.image p.cont) (hi.image _ p.cont.continuousOn))

theorem growth (hf : Stage f) (ci : IsCompact I) (hi : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * diam I ≤ diam (f^[n] '' I) := by
  induction n generalizing I with
  | zero => simp
  | succ n ih =>
    have hc := hf.lip.choose_spec.continuous
    rw [iterate_succ, image_comp, pow_succ, mul_assoc]
    exact (mul_le_mul_of_nonneg_left (hf.expands _ ci hi) (by positivity)).trans
      (ih (ci.image hc) (hi.image _ hc.continuousOn))

theorem bent {L μ : ℝ} (hL : 1 ≤ L) (hf : Stage f)
    (hl : ∀ x y, |f x - f y| ≤ L * |x - y|) (n : ℕ)
    (hμ : μ < (3 / 2) ^ n * (p.swing / 2)) :
    Bends ((f ∘ p.move)^[n + 1]) μ ((5 * L) ^ (n + 1) * p.t) := by
  intro I J ci hi cj hj hz e
  have cu := ci.union cj
  have hu := IsConnected.union hz hi hj
  have hs : diam (I ∪ J) ≤ p.t := by
    by_contra! h
    have h₁ := p.grow cu hu h.le
    have h₂ := hf.expands _ (cu.image p.cont) (hu.image _ p.cont.continuousOn)
    have h₃ := growth (adjusted p hf) (cu.image (hf.lip.choose_spec.continuous.comp p.cont))
      (hu.image _ (hf.lip.choose_spec.continuous.comp p.cont).continuousOn) n
    rw [iterate_succ, image_comp] at e
    have h₄ : p.swing / 2 ≤ diam ((f ∘ p.move) '' (I ∪ J)) := by
      rw [image_comp]
      linarith [diam_nonneg (s := p.move '' (I ∪ J))]
    exact hμ.not_ge ((mul_le_mul_of_nonneg_left h₄ (by positivity : 0 ≤ (3 / 2 : ℝ) ^ n)).trans
      (h₃.trans e))
  have hi' := (diam_mono (subset_union_left (s := I) (t := J)) cu.isBounded).trans hs
  exact propagate p hL hl hf.lip.choose_spec.continuous (n + 1) ci hi cj hj hz le_rfl
    (.inl (near_common ci hz hi'))

theorem wave_exists {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ p : Wave, p.swing = a ∧ p.t ≤ b := by
  obtain ⟨n,e⟩ := exists_nat_gt (a / b)
  have hn := (div_pos ha hb).trans e
  have ht := div_pos ha hn
  obtain ⟨q,hq⟩ := exists_nat_gt (64 / (a / n))
  have he := (div_lt_iff₀ ht).mp hq
  rw [mul_comm] at he
  refine ⟨⟨n,by exact_mod_cast hn,q,a / n,ht,he.le⟩, div_mul_cancel₀ _ hn.ne', ?_⟩
  change a / n ≤ b
  rw [div_le_iff₀ hn,mul_comm]
  exact ((div_lt_iff₀ hb).mp e).le

end Bend

/-- A perturbation as small as desired ensures crookedness of one iterate
for the prescribed image bound and tolerance. -/
theorem tune : Adjustment := by
  intro f hf μ δ η _ hδ hη
  obtain ⟨s,hs⟩ := hf.lip
  let L := max 1 (s : ℝ)
  have hL : 1 ≤ L := le_max_left _ _
  have hpos := zero_lt_one.trans_le hL
  have hl (x y : ℝ) : |f x - f y| ≤ L * |x - y| := by
    rw [← Real.dist_eq, ← Real.dist_eq]
    exact (hs.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) dist_nonneg)
  let a := η / L
  have ha : 0 < a := div_pos hη hpos
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (μ / (a / 2)) (by norm_num : 1 < (3 / 2 : ℝ))
  rw [div_lt_iff₀ (half_pos ha)] at hn
  obtain ⟨p,he,ht⟩ := Bend.wave_exists ha
    (show 0 < δ / (5 * L) ^ (n + 1) from div_pos hδ (by positivity))
  have hsize : (5 * L) ^ (n + 1) * p.t ≤ δ := by
    rw [mul_comm]
    exact (le_div_iff₀ (by positivity)).mp ht
  refine ⟨f ∘ p.move, n + 1, Bend.adjusted p hf, ?_, ?_⟩
  · intro x
    refine (hl _ _).trans ((mul_le_mul_of_nonneg_left (p.move_bound x) hpos.le).trans ?_)
    rw [he,← mul_div_assoc,show L * a = η from mul_div_cancel₀ η hpos.ne']
    linarith
  intro I J ci hi cj hj hz hm
  have h := Bend.bent p hL hf hl n (by rwa [he]) I J ci hi cj hj hz hm
  have relax {A B : Set ℝ} (e : Bend.Inside ((5 * L) ^ (n + 1) * p.t) A B) :
      Bend.Inside δ A B := by
    intro x hx
    obtain ⟨y,hy,k⟩ := e x hx
    exact ⟨y,hy,k.trans hsize⟩
  exact h.imp relax relax

/-- There exists a degree-two lift close to doubling with crooked iterates
at every scale. -/
theorem exists_scalar : Nonempty Scalar := makeScalar tune

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_002

-- Source: TbeOp0502/Bond.lean
section _Consolidated_003

/-!
# A degree-two map on the split continuum

The perturbed map sends a point of the lifted ray at parameter `t` to the point
at `u t`. The scalar fold identities determine the base image everywhere. Where
the target fibre splits, the itinerary shift uniquely specifies its label.
These two requirements define a closed graph. The first bond, of degree six,
gives a direct fixed-point obstruction for every permitted perturbation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

theorem width_first : width 1 = 6 := by
  have h : N 1 = 6 := by decide
  simp [width, h]

theorem saw_zero (t : ℝ) : saw 0 t = fold t := by simp [saw, width_zero]

theorem height_core (x : core) : height x.val = atLevel 0 x := rfl

theorem saw_zero_shift (k : ℤ) (t : ℝ) : saw 0 t = saw 0 (t - 2 * k) := by
  have h := saw_period 0 k (t - 2 * k)
  rw [width_zero, mul_one, add_sub_cancel] at h
  exact h

theorem closed_tagged : IsClosed {p : Xm × Hm | Tagged p.1 p.2} :=
  isClosed_eq (continuous_fst.comp (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_fst)))
    ((continuous_const.sub (height.continuous.comp continuous_fst)).smul
      (continuous_ι.comp continuous_snd))

variable (v : Scalar)

theorem Scalar.zero : v.u 0 = 0 := by
  have h := v.odd 0
  rw [neg_zero] at h
  linarith

theorem Scalar.abs_apply (x : ℝ) : |v.u (|x|)| = |v.u x| := by
  rcases le_total 0 x with h | h
  · rw [abs_of_nonneg h]
  · rw [abs_of_nonpos h, v.odd, abs_neg]

theorem Scalar.tail (t : Tail) : 1 < v.u t := by
  have h : (1 : ℝ) < t := t.property
  linarith [(abs_le.mp (v.near t)).1]

/-- If a perturbed image is near the left endpoint at level one, it comes
from the part of a lap where the image stays within one unit of the centre. -/
theorem Scalar.near_zero {t : ℝ} (h : saw 1 (v.u t) < 1) : |v.u (saw 0 t)| < 1 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff (saw_mem 1 (v.u t))).mp rfl
  let j : ℤ := 3 * k
  let b : ℝ := t - 2 * j
  have eq : |v.u b| = saw 1 (v.u t) := by
    have he : v.u t = 4 * j + v.u b := by
      rw [← v.period]
      congr 1
      unfold b
      ring
    have hd : 4 * (j : ℝ) = 2 * width 1 * k := by
      unfold j
      rw [width_first]
      push_cast
      ring
    have hp := (saw_mem 1 (v.u t)).1
    rcases hk with hk | hk
    · rw [show v.u b = saw 1 (v.u t) by linarith, abs_of_nonneg hp]
    · rw [show v.u b = -saw 1 (v.u t) by linarith, abs_neg, abs_of_nonneg hp]
  have hb : |b| ≤ width 0 := by
    have h₀ := abs_lt.mp (eq.trans_lt h)
    rw [width_zero, abs_le]
    constructor <;> linarith [abs_le.mp (v.near b)]
  rw [saw_zero_shift j t, saw_eq_abs hb, v.abs_apply, eq]
  exact h

/-- Every fixed coordinate at level one lies above a very small level zero value. -/
theorem Scalar.fixed_small {t : ℝ} (ht : t ∈ Icc 0 (width 1)) (h : saw 1 (v.u t) = t) :
    saw 0 t ≤ 1 / 8 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff ht).mp h
  rw [width_first] at hk
  have hnear := abs_le.mp (v.near t)
  rcases hk with hk | hk
  · rw [saw_zero_shift (6 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith
  · rw [saw_zero_shift (2 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith

/-- The defining equations for the perturbed map, including the label at a split fibre. -/
def Related (x y : core) : Prop :=
  (∀ i, atLevel i y = saw i (v.u (atLevel i x))) ∧
    (1 ≤ |v.u (height x.val)| ∨ ∃ z, Tagged x.val z ∧ Tagged y.val (rm z))

theorem related_closed : IsClosed {p : core × core | Related v p.1 p.2} := by
  let D : Set ((core × core) × Hm) :=
    {p | Tagged p.1.1.val p.2} ∩ {p | Tagged p.1.2.val (rm p.2)}
  have hd : IsClosed D := by
    exact (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)).prodMk
        continuous_snd)).inter (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_snd.comp continuous_fst)).prodMk
        (rm.continuous.comp continuous_snd)))
  have he : {p : core × core | ∃ z, Tagged p.1.val z ∧ Tagged p.2.val (rm z)} =
      Prod.fst '' D := by
    ext p
    constructor
    · exact fun ⟨z, hz⟩ => ⟨(p, z), hz, rfl⟩
    · rintro ⟨⟨p, z⟩, hz, rfl⟩
      exact ⟨z, hz⟩
  simp only [Related, ofPred_and, ofPred_forall, ofPred_or, he]
  refine (isClosed_iInter fun i => isClosed_eq ((atLevel i).continuous.comp continuous_snd)
    ((continuous_saw i).comp (v.cont.comp ((atLevel i).continuous.comp continuous_fst)))).inter
    ((isClosed_le continuous_const ?_).union (isClosedMap_fst_of_compactSpace _ hd))
  exact (v.cont.comp (height.continuous.comp
    (continuous_subtypeVal.comp continuous_fst))).abs

/-- Existence on the dense set. The label is read at the nearest even integer
whenever its distance to the parameter is strictly less than one. -/
theorem related_tail (t : Tail) : Related v (tailPt t) (tailPt ⟨v.u t, v.tail t⟩) := by
  let t' : Tail := ⟨v.u t, v.tail t⟩
  have ht : height (tailPt t).val = fold t := by
    rw [height_core, atLevel_tailPt, saw_zero]
  constructor
  · intro i
    rw [atLevel_tailPt, atLevel_tailPt, v.saw_apply]
  suffices h₀ : ¬ 1 ≤ |v.u (height (tailPt t).val)| →
      ∃ z, Tagged (tailPt t).val z ∧ Tagged (tailPt t').val (rm z) from
      or_iff_not_imp_left.mpr h₀
  · intro h
    have hu : |v.u (fold t)| < 1 := by rwa [ht, not_le] at h
    have hs : fold t < 1 := by linarith [abs_lt.mp hu, abs_le.mp (v.near (fold t))]
    obtain ⟨k, hk⟩ := (fold_eq_iff (fold_mem_unitInterval t)).mp rfl
    have hdist : |2 * k - (t : ℝ)| < 1 := by
      rw [abs_lt]
      rcases hk with hk | hk <;> constructor <;> linarith [(fold_mem_unitInterval t).1]
    have hdist' : |2 * (2 * k) - v.u (t : ℝ)| < 1 := by
      rw [abs_lt]
      have hu' := abs_lt.mp hu
      rcases hk with hk | hk
      · have he := v.period k (fold t)
        rw [← hk] at he
        constructor <;> linarith
      · have he := v.period k (-fold t)
        rw [← sub_eq_add_neg, ← hk, v.odd] at he
        constructor <;> linarith
    have hpos : 0 < (2 * k : ℝ) := by
      linarith [(abs_lt.mp hdist).1, (show (1 : ℝ) < t from t.property)]
    let b : E' := ⟨ray (2 * k), ray_even k, ray_ne_e hpos⟩
    have hbg : gmap b.val ∈ E ∧ gmap b.val ≠ e :=
      ⟨gmap_mem_E b.property.1, fun e => b.property.2 ((gmap_eq_e_iff b.val).mp e)⟩
    refine ⟨wm b, tagged_of_close (central_tailLift t) b (ht.trans_lt hs) ?_, ?_⟩
    · intro i
      change |coord i (ray (2 * k)) - coord i (baseProj wm (tailLift t))| < 1
      rw [base_tailLift, coord_ray, coord_ray]
      exact (saw_lipschitz i _ _).trans_lt hdist
    · rw [rm_wm b hbg]
      have hd (i : ℕ) :
          |coord i (gmap b.val) - coord i (baseProj wm (tailLift t'))| < 1 := by
        change |coord i (gmap (ray (2 * k))) - _| < 1
        rw [base_tailLift, ray_double, coord_ray, coord_ray]
        exact (saw_lipschitz i _ _).trans_lt hdist'
      have hd0 := hd 0
      rw [coord_zero, show ((gmap b.val).val 0 : ℝ) = 0 from hbg.1] at hd0
      exact tagged_of_close (central_tailLift t') _ (by
        change coord 0 (baseProj wm (tailLift t')) < 1
        linarith [abs_lt.mp hd0]) hd

/-- Existence everywhere follows from closedness and compactness. -/
theorem exists_related (x : core) : ∃ y, Related v x y := by
  have h : range tailPt ⊆ Prod.fst '' {p : core × core | Related v p.1 p.2} := by
    rintro _ ⟨t, rfl⟩
    exact ⟨(_, _), related_tail v t, rfl⟩
  obtain ⟨⟨a, y⟩, hrel, rfl⟩ := closure_minimal h
    (isClosedMap_fst_of_compactSpace _ (related_closed v)) (denseRange_tailPt x)
  exact ⟨y, hrel⟩

theorem image_ambiguous {x x' y y' : core} (h : base x = base x')
    (a : Related v x y) (b : Related v x' y') (hne : y ≠ y') :
    |v.u (height x.val)| < 1 := by
  have hcoord (i : ℕ) : atLevel i x = atLevel i x' := congrArg (coord i) h
  have hm : base y = base y' := by
    apply coord_ext
    intro i
    change atLevel i y = atLevel i y'
    rw [a.1, b.1, hcoord]
  have hc : atLevel 1 y = height y.val ∧ height y.val < 1 :=
    central_ambiguity (core_central y) (core_central y') hm (fun e => hne (Subtype.ext e)) 1
  have he := hc.1.trans_lt hc.2
  rw [a.1] at he
  rw [height_core, atLevel_le (show 0 ≤ 1 by decide)]
  exact v.near_zero he

theorem unique_related {x y y' : core} (a : Related v x y) (b : Related v x y') :
    y = y' := by
  by_contra hn
  have hl := image_ambiguous v rfl a b hn
  obtain ⟨z, hz, hw⟩ := a.2.resolve_left hl.not_ge
  obtain ⟨z', hz', hw'⟩ := b.2.resolve_left hl.not_ge
  have he : z = z' := hz.unique hz' (by
    linarith [abs_lt.mp hl, abs_le.mp (v.near (height x.val))])
  subst z'
  apply hn
  refine Subtype.ext (central_ext (core_central y) (core_central y') ?_ hw hw')
  exact coord_ext fun i => (a.1 i).trans (b.1 i).symm

/-- The perturbed map on the closed subcontinuum. -/
def perturb : C(core, core) where
  toFun x := (exists_related v x).choose
  continuous_toFun := by
    apply continuous_of_isClosed_graph
    convert related_closed v using 1
    ext ⟨x, y⟩
    change (exists_related v x).choose = y ↔ Related v x y
    exact ⟨fun he => he ▸ (exists_related v x).choose_spec,
      unique_related v (exists_related v x).choose_spec⟩

theorem related_perturb (x : core) : Related v x (perturb v x) :=
  (exists_related v x).choose_spec

theorem atLevel_perturb (i : ℕ) (x : core) :
    atLevel i (perturb v x) = saw i (v.u (atLevel i x)) := (related_perturb v x).1 i

theorem atLevel_iterate (n i : ℕ) (x : core) :
    atLevel i ((perturb v)^[n] x) = saw i (v.u^[n] (atLevel i x)) := by
  induction n with
  | zero =>
    rw [iterate_zero_apply, iterate_zero_apply, saw_eq_self (atLevel_mem i x)]
  | succ n ih =>
    rw [iterate_succ_apply', iterate_succ_apply', atLevel_perturb, ih, v.saw_apply]

theorem perturb_surjective : Surjective (perturb v) := by
  apply range_eq_univ.mp
  apply eq_univ_of_full (isCompact_range (perturb v).continuous)
  intro i t ht
  have hp := width_pos i
  have hlarge : width i ≤ v.u (width i) := by
    linarith [width_one i, (abs_le.mp (v.near (width i))).1]
  have h : t ∈ Icc (v.u 0) (v.u (width i)) := ⟨by rw [v.zero]; exact ht.1,
    ht.2.trans hlarge⟩
  obtain ⟨s, hs, hu⟩ := intermediate_value_Icc hp.le v.cont.continuousOn h
  obtain ⟨x, hx⟩ := atLevel_full i hs
  exact ⟨perturb v x, mem_range_self _, by rw [atLevel_perturb, hx, hu, saw_eq_self ht]⟩

theorem perturb_no_fixed (x : core) : perturb v x ≠ x := by
  intro h
  have a := related_perturb v x
  rw [h] at a
  have hs := v.fixed_small (atLevel_mem 1 x) (a.1 1).symm
  rw [← atLevel_le (show 0 ≤ 1 by decide), ← height_core] at hs
  have hu : |v.u (height x.val)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith [abs_le.mp (v.near (height x.val)), (height_mem x.val).1]
  obtain ⟨z, hz, hz'⟩ := a.2.resolve_left hu.not_ge
  exact itinShift_iterate_ne (k := 1) one_pos z (hz'.unique hz (by linarith))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_003

-- Source: TbeOp0336/Circle.lean
section _Consolidated_004

/-!
# An even-degree bonding map and its natural extension

For Heath's example we use the real scalar perturbation from TbeOp0502 before
folding. On a circle of length two it has degree two. On the same domain it
also gives a lift to the double cover of that circle.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

scoped instance twoPos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩
scoped instance fourPos : Fact (0 < (4 : ℝ)) := ⟨by norm_num⟩

/-- Circle of length two. -/
abbrev Circ := AddCircle (2 : ℝ)

/-- Its double cover. -/
abbrev Doub := AddCircle (4 : ℝ)

/-- Quotient modulo two. -/
abbrev p (t : ℝ) : Circ := t

/-- Quotient modulo four. -/
abbrev q (t : ℝ) : Doub := t

theorem cp : Continuous p := AddCircle.continuous_mk' _
theorem cq : Continuous q := AddCircle.continuous_mk' _

theorem addTwo (t : ℝ) : p (t + 2) = p t := AddCircle.coe_add_period _ _
theorem addFour (t : ℝ) : q (t + 4) = q t := AddCircle.coe_add_period _ _

theorem two_gap {a b : ℝ} (he : p a = p b) (h : |a - b| < 2) : a = b := by
  have hh : p (a - b) = 0 := by rw [p, AddCircle.coe_sub, sub_eq_zero]; exact he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hh
  rw [zsmul_eq_mul] at hn
  rw [← hn, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h
  have lt : |(n : ℝ)| < 1 := by linarith
  have z : n = 0 := by
    have : |n| < 1 := by exact_mod_cast lt
    rw [abs_lt] at this
    omega
  rw [z] at hn
  simpa [eq_comm, sub_eq_zero] using hn

variable (v : Scalar)

theorem step (t : ℝ) : v.u (t + 2) = v.u t + 4 := by
  have h := v.period 1 t
  norm_num at h
  rwa [add_comm, add_comm (v.u t)]

theorem per : Periodic (p ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, show v.u t + 4 = v.u t + 2 + 2 by ring, addTwo]

theorem per4 : Periodic (q ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, addFour]

/-- The degree-two circle map. -/
def bond : C(Circ, Circ) :=
  ⟨(per v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cp.comp v.cont)⟩

/-- The map into the double cover induced by the same real lift. -/
def up : C(Circ, Doub) :=
  ⟨(per4 v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cq.comp v.cont)⟩

theorem bond_p (x : ℝ) : bond v (p x) = p (v.u x) := rfl
theorem up_p (x : ℝ) : up v (p x) = q (v.u x) := rfl

theorem bond_onto : Surjective (bond v) := by
  intro x
  obtain ⟨a, ha, rfl⟩ := AddCircle.eq_coe_Ico x
  have hu : v.u 0 = 0 := by
    have ho := v.odd 0
    simp only [neg_zero] at ho
    linarith
  have hb := step v 0
  rw [zero_add, hu] at hb
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 2)
    v.cont.continuousOn (show a ∈ Icc (v.u 0) (v.u 2) from
      ⟨hu.symm ▸ ha.1, by linarith [ha.2]⟩)
  exact ⟨p t, by rw [bond_p, ht]⟩

/-- Natural extension of the circle map. -/
abbrev Sol := natExt (bond v)

/-- Its coordinate projections. -/
abbrev coord (n : ℕ) := proj (bond v) n

theorem onto (n : ℕ) : Surjective (coord v n) :=
  surjective_projection (X := fun _ => Circ) (constSys (bond v)) (fun _ => bond_onto v) n

theorem metric : IsMetricContinuum (Sol v) :=
  ⟨⟨(onto v 0).nontrivial, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

theorem projection_cover {ι : Type} (W : ι → Set (Sol v)) (ho : ∀ i, IsOpen (W i))
    (hc : ⋃ i, W i = univ) :
    ∃ (n : ℕ) (V : ι → Set Circ), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, coord v n ⁻¹' V i ⊆ W i :=
  exists_projection_refinement (X := fun _ => Circ) (constSys (bond v))
    (fun _ => bond_onto v) W ho hc

theorem iter_coe (t : ℝ) (n : ℕ) :
    (bond v : Circ → Circ)^[n] (p t) = p (v.u^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, bond_p, iterate_succ_apply']

theorem iter_coord (m n : ℕ) (x : Sol v) :
    (bond v : Circ → Circ)^[n] (coord v (m + n) x) = coord v m x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, Nat.add_succ, coord, proj_succ]
    exact ih

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_004

-- Source: TbeOp0502/Nesting.lean
section _Consolidated_005

/-!
# Nesting over the scaled interval projections

If a compact interval maps to a proper part of one coordinate under an iterate,
its unfolded image has length at most twice the width of that coordinate. For
two intersecting continua with incomparable projected images, the bound applies
to both intervals at a common coordinate. The crookedness condition then rules
out lifting the pair through every iterate, as in the projection argument of
P. Minc, *A hereditarily indecomposable tree-like continuum without the fixed
point property*, Proposition 2.9.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

variable (v : Scalar)

theorem atLevel_image (n i : ℕ) (C : Set core) :
    atLevel i '' ((perturb v)^[n] '' C) = saw i '' (v.u^[n] '' (atLevel i '' C)) := by
  simp only [image_image, atLevel_iterate]

theorem diam_unfolded {n i : ℕ} {C : Set core} (hc : IsConnected C)
    {t : ℝ} (ht : t ∈ Icc 0 (width i))
    (hm : t ∉ atLevel i '' ((perturb v)^[n] '' C)) :
    Metric.diam (v.u^[n] '' (atLevel i '' C)) ≤ 2 * width i := by
  rw [atLevel_image] at hm
  exact diam_le_of_saw_omits
    ((hc.image _ (atLevel i).continuous.continuousOn).image _
      (v.cont.iterate n).continuousOn) ht hm

theorem expand_iterate {I : Set ℝ} (hi : IsCompact I) (hc : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * Metric.diam I ≤ Metric.diam (v.u^[n] '' I) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc, iterate_succ', image_comp]
    exact (mul_le_mul_of_nonneg_left ih (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
      (v.expands _ (hi.image (v.cont.iterate n))
        (hc.image _ (v.cont.iterate n).continuousOn))

/-- A point of the base outside a projected compact set stays outside at all late levels. -/
theorem separate_levels {C : Set core} (hc : IsCompact C) {x : core} (h : base x ∉ base '' C) :
    ∃ k, ∀ i ≥ k, atLevel i x ∉ atLevel i '' C := by
  have hex : ∃ k, atLevel k x ∉ atLevel k '' C := by
    by_contra! hn
    exact h (exists_matching hc hn)
  obtain ⟨k, hk⟩ := hex
  refine ⟨k, fun i hi => ?_⟩
  rintro ⟨y, hy, he⟩
  exact hk ⟨y, hy, by rw [atLevel_le hi y, atLevel_le hi x, he]⟩

private theorem disallow_approx {i : ℕ} {V : Set core} {x : core}
    (hc : IsCompact V) (hx : atLevel i x ∉ atLevel i '' V) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      atLevel i x ∈ saw i '' I → atLevel i '' V = saw i '' J →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (hc.image (atLevel i).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha, he⟩ hJ h
  obtain ⟨b, hb', hab⟩ := h a ha
  have hm : saw i b ∈ atLevel i '' V := hJ.symm ▸ mem_image_of_mem _ hb'
  apply hb _ hm
  rw [Metric.mem_ball, ← he, Real.dist_eq, abs_sub_comm]
  exact (saw_lipschitz i a b).trans_lt (hab.trans_lt hd)

/-- A pair admitting lifts through every iterate must have nested base images. -/
theorem nested_base_images {U V : Set core} (hu : IsCompact U) (hv : IsCompact V)
    (hl : CanLift (perturb v) U V) :
    base '' U ⊆ base '' V ∨ base '' V ⊆ base '' U := by
  by_contra! hn
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := not_subset.mp hn.1
  obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := not_subset.mp hn.2
  obtain ⟨k, hk⟩ := separate_levels hv hx'
  obtain ⟨l, hl'⟩ := separate_levels hu hy'
  let i := max k l
  have Hx := hk i (le_max_left _ _)
  have Hy := hl' i (le_max_right _ _)
  obtain ⟨ε, hε, h1⟩ := disallow_approx hv Hx
  obtain ⟨η, hη, h2⟩ := disallow_approx hu Hy
  let δ := min ε η / 2
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨n, hb⟩ := v.bends (4 * width i) δ (by linarith [width_pos i]) hδ
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, rfl, rfl⟩ := hl n
  let I := v.u^[n] '' (atLevel i '' C)
  let J := v.u^[n] '' (atLevel i '' D)
  have hIC : Metric.diam I ≤ 2 * width i := diam_unfolded v hc (atLevel_mem i y) Hy
  have hJD : Metric.diam J ≤ 2 * width i := diam_unfolded v hd (atLevel_mem i x) Hx
  have hm : Metric.diam (v.u^[n] '' (atLevel i '' C ∪ atLevel i '' D)) ≤ 4 * width i := by
    rw [image_union]
    have hs := Metric.diam_union
      (show v.u^[n] (atLevel i z) ∈ I from mem_image_of_mem _ (mem_image_of_mem _ hz))
      (show v.u^[n] (atLevel i z) ∈ J from mem_image_of_mem _ (mem_image_of_mem _ hz'))
    rw [dist_self] at hs
    exact hs.trans (by linarith)
  have hf := (atLevel i).continuous
  have hI : atLevel i x ∈ saw i '' I := by
    rw [show saw i '' I = _ from (atLevel_image v n i C).symm]
    exact mem_image_of_mem _ hx
  have hJ : atLevel i y ∈ saw i '' J := by
    rw [show saw i '' J = _ from (atLevel_image v n i D).symm]
    exact mem_image_of_mem _ hy
  rcases hb _ _ (c.image hf) (hc.image _ hf.continuousOn) (d.image hf)
    (hd.image _ hf.continuousOn)
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩ hm with h | h
  · exact h1 I J δ (by unfold δ; linarith [min_le_left ε η]) hI (atLevel_image v n i D) h
  · exact h2 J I δ (by unfold δ; linarith [min_le_right ε η]) hJ (atLevel_image v n i C) h

/-- The height span of all sufficiently late lifts of any proper subcontinuum is small. -/
theorem late_small {U : Set core} (hu : IsCompact U) (hne : U ≠ univ) :
    ∃ m : ℕ, ∀ n ≥ m, ∀ C : Set core, IsCompact C → IsConnected C →
      (perturb v)^[n] '' C = U → ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 8 := by
  have h : ¬ ∀ i, Icc 0 (width i) ⊆ atLevel i '' U := fun h =>
    hne (eq_univ_of_full hu h)
  push Not at h
  obtain ⟨i, hi⟩ := h
  obtain ⟨s, hs, hmiss⟩ := not_subset.mp hi
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (16 * width i) (by norm_num : (1 : ℝ) < 3 / 2)
  refine ⟨m, fun n hn C hc cc he x hx y hy => ?_⟩
  rw [← he] at hmiss
  have hi := (expand_iterate v (hc.image (atLevel i).continuous)
    (cc.image _ (atLevel i).continuous.continuousOn) n).trans (diam_unfolded v cc hs hmiss)
  have hd : Metric.diam (atLevel i '' C) < 1 / 8 := by
    have hp := hm.trans_le (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 3 / 2) hn)
    by_contra! hd
    nlinarith [width_pos i]
  rw [height_core, height_core, atLevel_le (Nat.zero_le i) x, atLevel_le (Nat.zero_le i) y]
  apply (saw_lipschitz _ _ _).trans_lt
  rw [← Real.dist_eq]
  exact (Metric.dist_le_diam_of_mem (hc.image (atLevel i).continuous).isBounded
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)).trans_lt hd

/-- Below height one the label varies continuously, so it is constant on
each connected set avoiding that height. -/
theorem same_tag {C : Set core} (hc : IsConnected C)
    (h : ∀ x ∈ C, height x.val < 1) {x y : core} (hx : x ∈ C) (hy : y ∈ C) :
    ∃ z, Tagged x.val z ∧ Tagged y.val z := by
  let tag : C → Hm := fun t => (exists_tag t.val.val).choose
  have tag_spec (t : C) : Tagged t.val.val (tag t) := (exists_tag _).choose_spec
  have cont : Continuous tag := by
    apply continuous_of_isClosed_graph
    let p : C × Hm → Xm × Hm := fun a => (a.1.val.val, a.2)
    have eq : graph tag = p ⁻¹' {a | Tagged a.1 a.2} := by
      ext ⟨t, z⟩
      change tag t = z ↔ Tagged t.val.val z
      exact ⟨fun he => he ▸ tag_spec t, fun hz => (tag_spec t).unique hz (h _ t.property)⟩
    rw [eq]
    exact closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        continuous_snd)
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hc
  have he : tag ⟨x, hx⟩ = tag ⟨y, hy⟩ := by
    apply eq_of_forall_cell_eq
    intro k
    have H := (isConnected_range ((continuous_cell k).comp cont)).isPreconnected.subsingleton
    exact H (mem_range_self (⟨x, hx⟩ : C)) (mem_range_self (⟨y, hy⟩ : C))
  exact ⟨_, tag_spec ⟨x, hx⟩, he.symm ▸ tag_spec ⟨y, hy⟩⟩

/-- On a connected set of small height span, equality in the base determines
the next image, even when two labels above the same base point are possible. -/
theorem perturb_eq_of_small {C : Set core} (hc : IsConnected C)
    (hs : ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 4)
    {x y : core} (hx : x ∈ C) (hy : y ∈ C) (he : base x = base y) :
    perturb v x = perturb v y := by
  by_contra hn
  have ha := image_ambiguous v he (related_perturb v x) (related_perturb v y) hn
  have hu (w : core) (hw : w ∈ C) : height w.val < 1 := by
    linarith [abs_lt.mp ha, abs_le.mp (v.near (height x.val)), abs_lt.mp (hs w hw x hx)]
  obtain ⟨z, hz, hz'⟩ := same_tag hc hu hx hy
  exact hn (congrArg (perturb v) (Subtype.ext
    (central_ext (core_central x) (core_central y) he hz hz')))

theorem nested_perturb : NestedImages (perturb v) := by
  intro U V hu hv hl
  by_contra! hn
  obtain ⟨m, hm⟩ := late_small v hu (fun e => hn.2 (e.symm ▸ subset_univ _))
  obtain ⟨n, hn'⟩ := late_small v hv (fun e => hn.1 (e.symm ▸ subset_univ _))
  let k := max m n
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, can, hC, hD⟩ := hl (k + 1)
  have hcs := hm (k + 1) (by unfold k; omega) C c hc hC
  have hds := hn' (k + 1) (by unfold k; omega) D d hd hD
  have hb (x : core) (hx : x ∈ C ∪ D) : |height x.val - height z.val| < 1 / 8 := by
    rcases hx with hx | hx
    · exact hcs x hx z hz
    · exact hds x hx z hz'
  have hsmall (x : core) (hx : x ∈ C ∪ D) (y : core) (hy : y ∈ C ∪ D) :
      |height x.val - height y.val| < 1 / 4 := by
    rw [abs_lt]
    constructor <;> linarith [abs_lt.mp (hb x hx), abs_lt.mp (hb y hy)]
  have aux (x y : core) (hx : x ∈ C ∪ D) (hy : y ∈ C ∪ D) (he : base x = base y) :
      (perturb v)^[k + 1] x = (perturb v)^[k + 1] y := by
    rw [iterate_succ_apply, iterate_succ_apply,
      perturb_eq_of_small v (hc.union ⟨z, hz, hz'⟩ hd) hsmall hx hy he]
  rw [← hC, ← hD] at hn
  rcases nested_base_images v c d can with H | H
  · apply hn.1
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inr hy) (.inl hx) he⟩
  · apply hn.2
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inl hy) (.inr hx) he⟩

theorem hereditary_perturb :
    IsHereditarilyIndecomposable (natExt (perturb v)) :=
  hereditary_natExt _ (treeLike_natExt _ core_treeLike (perturb_surjective v)).1.1
    (nested_perturb v)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_005

-- Source: TbeOp0336/Charts.lean
section _Consolidated_006

/-!
# Two small sheets over neighborhoods in a single coordinate

Local separation gives two disjoint balls about a fiber. On preimages
of a sufficiently fine coordinate cover the resulting two labels are
characterized, up to exchange, by a fixed distance threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

variable {X : Type} [MetricSpace X]

/-- Two points have the same label precisely when their distance is small. -/
def Labels (ρ : ℝ) (D : Set X) (g : X → Bool) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, g x = g y ↔ dist x y < ρ / 2

/-- A change of labeling is either the identity or a swap. -/
theorem Labels.change {ρ : ℝ} {D : Set X} {g k : X → Bool}
    (hg : Labels ρ D g) (hk : Labels ρ D k) :
    ∃ b : Bool, ∀ x ∈ D, g x = (k x ^^ b) := by
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨false, by simp⟩
  refine ⟨k x ^^ g x, ?_⟩
  intro y hy
  have eq := (hg x hx y hy).trans (hk x hx y hy).symm
  revert eq
  cases g x <;> cases g y <;> cases k x <;> cases k y <;> decide

theorem Labels.restrict {ρ : ℝ} {D E : Set X} {g : X → Bool}
    (hg : Labels ρ D g) (hs : E ⊆ D) : Labels ρ E g :=
  fun x hx y hy => hg x (hs hx) y (hs hy)

private theorem two_balls {a b : X} {ρ : ℝ} (hd : ρ ≤ dist a b) :
    ∃ g : X → Bool, ContinuousOn g (ball a (ρ / 5) ∪ ball b (ρ / 5)) ∧
      Labels ρ (ball a (ρ / 5) ∪ ball b (ρ / 5)) g := by
  classical
  let A := ball a (ρ / 5)
  let B := ball b (ρ / 5)
  let g (x : X) := if x ∈ A then true else false
  have left (x) (hx : x ∈ A) : g x = true := ite_eq_left hx
  have right (x) (hx : x ∈ B) : g x = false := by
    apply ite_eq_right
    intro hx'
    linarith [mem_ball.mp hx, mem_ball.mp hx', dist_triangle_left a b x,
      (dist_nonneg : 0 ≤ dist x a)]
  have same (z x y : X) (hx : dist x z < ρ / 5) (hy : dist y z < ρ / 5) :
      dist x y < ρ / 2 := by
    linarith [dist_triangle_right x y z, (dist_nonneg : 0 ≤ dist x z)]
  have far (x y : X) (hx : x ∈ A) (hy : y ∈ B) : ρ / 2 ≤ dist x y := by
    linarith [mem_ball.mp hx, mem_ball.mp hy, dist_triangle_left a b x,
      dist_triangle_right x b y, dist_comm b y, (dist_nonneg : 0 ≤ dist x a)]
  refine ⟨g, continuousOn_of_locally_continuousOn ?_, ?_⟩
  · rintro x (hx | hx)
    · exact ⟨A, isOpen_ball, hx, (continuousOn_const (c := true)).congr
        fun y hy => left y hy.2⟩
    · exact ⟨B, isOpen_ball, hx, (continuousOn_const (c := false)).congr
        fun y hy => right y hy.2⟩
  · rintro x (hx | hx) y (hy | hy)
    · simp only [left x hx, left y hy, same a x y (mem_ball.mp hx) (mem_ball.mp hy)]
    · simp [left x hx, right y hy, (far x y hx hy).not_gt]
    · rw [dist_comm]
      simp [right x hx, left y hy, (far y x hy hx).not_gt]
    · simp only [right x hx, right y hy, same b x y (mem_ball.mp hx) (mem_ball.mp hy)]

variable [CompactSpace X] {v : Scalar} {f : X → Sol v} {K : Set (Sol v)}

/-- A single coordinate suffices to locate all the sheet charts. -/
theorem charts (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {ρ : ℝ} (hr : 0 < ρ) (hg : ∀ z ∈ K, Gap f ρ z) :
    ∃ n : ℕ, ∀ z : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ z ∈ U ∧
      ContinuousOn g ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) ∧
      Labels ρ ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) g := by
  have aux (y : Sol v) : ∃ (V : Set (Sol v)) (g : X → Bool), IsOpen V ∧ y ∈ V ∧
      ContinuousOn g (f ⁻¹' (K ∩ V)) ∧ Labels ρ (f ⁻¹' (K ∩ V)) g := by
    by_cases hy : y ∈ K
    · obtain ⟨a, b, hne, ha, hb, hab⟩ := pair h y
      obtain ⟨g, hc, hl⟩ := two_balls (hg y hy a b ha hb hne)
      let O := ball a (ρ / 5) ∪ ball b (ρ / 5)
      let V := (f '' Oᶜ)ᶜ
      have ho : IsOpen O := isOpen_ball.union isOpen_ball
      have hv : y ∈ V := by
        rintro ⟨x, hx, hxy⟩
        rcases hab x hxy with rfl | rfl
        · exact hx (.inl (mem_ball_self (by positivity)))
        · exact hx (.inr (mem_ball_self (by positivity)))
      have hs : f ⁻¹' (K ∩ V) ⊆ O :=
        fun x hx => Classical.byContradiction fun hno => hx.2 ⟨x, hno, rfl⟩
      exact ⟨V, g, (hf.isClosedMap _ ho.isClosed_compl).isOpen_compl, hv,
        hc.mono hs, hl.restrict hs⟩
    · refine ⟨Kᶜ, fun _ => false, hk.closed.isOpen_compl, hy, continuousOn_const, ?_⟩
      exact fun _ hx => (hx.2 hx.1).elim
  choose V g ho hy hc hl using aux
  obtain ⟨n, U, hu, hcov, hs⟩ := projection_cover v V ho
    (eq_univ_of_forall fun y => mem_iUnion.mpr ⟨y, hy y⟩)
  refine ⟨n, ?_⟩
  intro z
  obtain ⟨y, hz⟩ := mem_iUnion.mp (show z ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  have sub : (f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U y ⊆ f ⁻¹' (K ∩ V y) :=
    fun _ hx => ⟨hx.1, hs y hx.2⟩
  exact ⟨U y, g y, hu y, hz, (hc y).mono sub, (hl y).restrict sub⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_006

-- Source: TbeOp0336/Lift.lean
section _Consolidated_007

/-!
# The first projection has no real lift

Following Lemma 1 of Heath's 1996 paper, the first projection cannot lift
because a lift descends to some finite coordinate. For the tree-cover
definition, integer labels on the nerve let local inverse branches agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

private theorem tree_lift {Y : Type} [TopologicalSpace Y] (ht : IsTreeLikeContinuum Y)
    (F : C(Y, Circ)) : ∃ g : C(Y, ℝ), ∀ x, p (g x) = F x := by
  classical
  let := ht.1.1.2.1
  let W (r : ℝ) := F ⁻¹' (p '' Ioo r (r + 1))
  have ho (r : ℝ) : IsOpen (W r) :=
    F.continuous.isOpen_preimage _ (QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo)
  have hc : univ ⊆ ⋃ r, W r := by
    intro x _
    obtain ⟨a, _, ha⟩ := AddCircle.eq_coe_Ico (F x)
    exact mem_iUnion.mpr ⟨a - 1/2, a, ⟨by linarith, by linarith⟩, ha⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho hc
  let z (j : Fin s.card) : ℝ := (s.equivFin.symm j).val
  have hs' : ⋃ j, W (z j) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    refine mem_iUnion.mpr ⟨s.equivFin ⟨r, hr⟩, ?_⟩
    simpa only [z, Equiv.symm_apply_apply] using hyr
  obtain ⟨m, U, hm, hu, hcov, _, hp, he⟩ := ht.2 _ _ (fun j => ho (z j)) hs'
  choose a ha using fun i => (hu i).2.2
  let b (i : Fin m) := z (a i)
  let L (i : Fin m) (x : Y) := (AddCircle.equivIco 2 (b i) (F x)).val
  have proj (i) (x) : p (L i x) = F x := AddCircle.coe_equivIco
  have branch (i) (x) (hx : x ∈ U i) : L i x ∈ Ioo (b i) (b i + 1) := by
    obtain ⟨t, ht', et⟩ := ha i hx
    change t ∈ Ioo (b i) (b i + 1) at ht'
    change (t : Circ) = F x at et
    have hlt : t ∈ Ico (b i) (b i + 2) := ⟨ht'.1.le, by linarith [ht'.2]⟩
    simpa only [L, ← et, AddCircle.equivIco_coe_eq hlt] using ht'
  let G (i : Fin m) (k : ℤ) (x : Y) := L i x + k * 2
  have proj' (i k x) : p (G i k x) = F x := by
    have hz : p (k * 2) = 0 :=
      (AddCircle.coe_eq_zero_iff _).mpr ⟨k, zsmul_eq_mul ..⟩
    exact (AddCircle.coe_add ..).trans (by rw [show ((L i x : ℝ) : Circ) = _ from proj i x,
      show ((k * 2 : ℝ) : Circ) = _ from hz, add_zero])
  let R (i j : Fin m) (k l : ℤ) := ∀ x ∈ U i ∩ U j, G i k x = G j l x
  have step' (i j) (hh : (U i ∩ U j).Nonempty) (k : ℤ) : ∃ l, R i j k l := by
    obtain ⟨x, hxi, hxj⟩ := hh
    have hz : p (G i k x - L j x) = 0 := (AddCircle.coe_sub ..).trans
      (sub_eq_zero.mpr ((proj' ..).trans (proj ..).symm))
    obtain ⟨l, hl⟩ := (AddCircle.coe_eq_zero_iff _).mp hz
    rw [zsmul_eq_mul] at hl
    refine ⟨l, ?_⟩
    rintro y ⟨hyi, hyj⟩
    apply two_gap ((proj' ..).trans (proj' ..).symm)
    unfold G at *
    obtain ⟨h1, h2⟩ := branch _ _ hxi
    obtain ⟨h3, h4⟩ := branch _ _ hxj
    obtain ⟨h5, h6⟩ := branch _ _ hyi
    obtain ⟨h7, h8⟩ := branch _ _ hyj
    rw [abs_lt]
    constructor <;> linarith
  obtain ⟨w, hw⟩ := TbeOp0250.Nerve.label R
    (fun _ _ _ _ h x hx => (h x ⟨hx.2, hx.1⟩).symm) step' hm hp he
  choose j hj using fun x => mem_iUnion.mp (show x ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  let g (x : Y) := G (j x) (w (j x)) x
  refine ⟨⟨g, continuous_iff_continuousAt.mpr ?_⟩, fun x => proj' ..⟩
  intro x
  let i := j x
  have hne : F x ≠ p (b i) := by
    intro ex
    obtain ⟨h1, h2⟩ := branch i x (hj x)
    exact h1.ne' (two_gap ((proj i x).trans ex) (by rw [abs_lt]; constructor <;> linarith))
  have hg : ContinuousAt (G i (w i)) x :=
    ((continuous_subtypeVal.continuousAt.comp
      ((AddCircle.continuousAt_equivIco 2 (b i) hne).comp
        F.continuous.continuousAt))).add continuousAt_const
  apply hg.congr_of_eventuallyEq
  filter_upwards [(hu i).1.mem_nhds (hj x)] with y hy
  by_cases h : j y = i
  · simp only [g, h]
  exact hw _ _ h ⟨y, hj y, hy⟩ y ⟨hj y, hy⟩

variable (v : Scalar)

private theorem growth (n : ℕ) : v.u^[n] 0 + 2 ≤ v.u^[n] 2 := by
  suffices ∃ k : ℕ, 0 < k ∧ v.u^[n] 2 = 2 * (k : ℝ) + v.u^[n] 0 by
    obtain ⟨k, hk, he⟩ := this
    have h : 1 ≤ (k : ℝ) := by exact_mod_cast hk
    linarith
  induction n with
  | zero => exact ⟨1, by decide, by simp⟩
  | succ n ih =>
    obtain ⟨k, hk, he⟩ := ih
    refine ⟨2 * k, by omega, ?_⟩
    have hp := v.period (k : ℤ) (v.u^[n] 0)
    push_cast at hp ⊢
    rw [iterate_succ_apply', iterate_succ_apply', he, hp]
    ring

private theorem essential (n : ℕ) (g : C(Circ, ℝ))
    (he : ∀ y, p (g y) = (bond v : Circ → Circ)^[n] y) : False := by
  let d (t : ℝ) := g (p t) - v.u^[n] t
  have hd : Continuous d := (g.continuous.comp cp).sub (v.cont.iterate n)
  have hp (t) : p (d t) = 0 :=
    (AddCircle.coe_sub ..).trans (sub_eq_zero.mpr ((he _).trans (iter_coe v t n)))
  have ht : d 2 ≤ d 0 - 1 := by
    have e : p 2 = p 0 := by simp [p]
    unfold d
    rw [e]
    linarith [growth v n]
  obtain ⟨t, _, et⟩ := isPreconnected_univ.intermediate_value (mem_univ 2) (mem_univ 0)
    hd.continuousOn (show d 0 - 1 ∈ Icc (d 2) (d 0) from ⟨ht, by linarith⟩)
  have := two_gap ((hp t).trans (hp 0).symm) (by rw [abs_lt]; constructor <;> linarith)
  linarith

/-- The first projection is essential, excluding a cover refinement with tree nerve. -/
theorem not_tree : ¬ IsTreeLikeContinuum (Sol v) := by
  intro ht
  obtain ⟨g, hg⟩ := tree_lift ht (coord v 0)
  let W (r : ℝ) := g ⁻¹' Ioo (r - 1) (r + 1)
  have ho (r) : IsOpen (W r) := isOpen_Ioo.preimage g.continuous
  have hc : ⋃ r, W r = univ := eq_univ_of_forall fun x =>
    mem_iUnion.mpr ⟨g x, by change g x ∈ Ioo _ _; exact ⟨by linarith, by linarith⟩⟩
  obtain ⟨n, V, _, hcov, hs⟩ := projection_cover v W ho hc
  have factor : FactorsThrough g (coord v n) := by
    intro x y hxy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show coord v n x ∈ ⋃ i, V i from hcov ▸ mem_univ _)
    have hx : g x ∈ Ioo (i - 1) (i + 1) := hs i hi
    have hy : g y ∈ Ioo (i - 1) (i + 1) :=
      hs i (show coord v n y ∈ V i from hxy ▸ hi)
    apply two_gap
    · rw [hg, hg, ← iter_coord v 0 n, ← iter_coord v 0 n y, zero_add, hxy]
    · rw [abs_lt]
      constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]
  have hq := (coord v n).continuous.isClosedMap.isQuotientMap
    (coord v n).continuous (onto v n)
  apply essential v n (hq.lift g factor)
  intro y
  obtain ⟨x, rfl⟩ := onto v n y
  have e : hq.lift g factor (coord v n x) = g x :=
    DFunLike.congr_fun (hq.lift_comp g factor) x
  rw [e, hg]
  simpa using (iter_coord v 0 n x).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_007

-- Source: TbeOp0336/Nested.lean
section _Consolidated_008

/-!
# Nesting subcontinua in the even-degree circle limit

A compact connected set omitting a point of a circle lifts to a compact interval
of the line. Applying the scalar bending estimate to two intersecting such lifts
rules out incomparability of subcontinua in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

private theorem short {A : Set ℝ} (ha : IsPreconnected A) (hne : p '' A ≠ univ) :
    diam A ≤ 2 := by
  refine diam_le_of_forall_dist_le (by norm_num) ?_
  have aux (x : ℝ) (hx : x ∈ A) (y : ℝ) (hy : y ∈ A) : y - x ≤ 2 := by
    by_contra! h
    have ht : Icc x (x + 2) ⊆ A :=
      (Icc_subset_Icc_right (show x + 2 ≤ y by linarith)).trans (ha.Icc_subset hx hy)
    apply hne
    exact univ_subset_iff.mp ((AddCircle.coe_image_Icc_eq (2 : ℝ) x) ▸ image_mono
      (f := p) ht)
  intro x hx y hy
  rw [Real.dist_eq, abs_sub_le_iff]
  exact ⟨aux y hy x hx, aux x hx y hy⟩

/-- Lift a proper connected compact part of the circle through any given real representative. -/
private theorem lift_part {A : Set Circ} (ha : IsCompact A) (hc : IsPreconnected A)
    (hne : A ≠ univ) {t : ℝ} (ht : p t ∈ A) :
    ∃ I : Set ℝ, IsCompact I ∧ IsConnected I ∧ t ∈ I ∧ p '' I = A := by
  obtain ⟨z, hz⟩ := not_forall.mp (mt eq_univ_of_forall hne)
  obtain ⟨a, _, rfl⟩ := AddCircle.eq_coe_Ico z
  let g (x : Circ) : ℝ := (AddCircle.equivIco 2 a x).val
  have hg : ContinuousOn g A := fun x hx =>
    (continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco 2 a (ne_of_mem_of_not_mem hx hz))).continuousWithinAt
  let f (x : Circ) := g x - g (p t) + t
  have hf : ContinuousOn f A := (hg.sub continuousOn_const).add continuousOn_const
  refine ⟨f '' A, ha.image_of_continuousOn hf, (show IsConnected A from
    ⟨⟨_, ht⟩, hc⟩).image f hf, ⟨_, ht, by simp [f]⟩, ?_⟩
  have he : p ∘ f = id := by
    funext x
    change p (g x - g (p t) + t) = x
    have hg' (y : Circ) : p (g y) = y := AddCircle.coe_equivIco
    simp only [p, AddCircle.coe_add, AddCircle.coe_sub] at *
    rw [hg', hg', sub_add_cancel]
  rw [image_image, show (fun x => p (f x)) = id from he, image_id]

private theorem misses {a : Circ} {s : Set Circ} (h : a ∉ s) : s ≠ univ :=
  fun e => h (e.symm ▸ mem_univ a)

variable (v : Scalar) {A B : Set (Sol v)}

private theorem late {x : Sol v} (ha : IsCompact A) (hx : x ∉ A) :
    ∃ m, ∀ n ≥ m, coord v n x ∉ coord v n '' A := by
  obtain ⟨m, U, _, hxU, hU⟩ := exists_projection_nhds (X := fun _ => Circ)
    (constSys (bond v)) ha.isClosed.isOpen_compl hx
  refine ⟨m, ?_⟩
  rintro n hmn ⟨y, hy, he⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
  have hh : coord v m y = coord v m x := by
    rw [← iter_coord v m k y, he, iter_coord]
  exact hU (show coord v m y ∈ U from hh.symm ▸ (show coord v m x ∈ U from hxU)) hy

private theorem block {m : ℕ} {x : Sol v} (ha : IsCompact A)
    (hx : coord v m x ∉ coord v m '' A) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      coord v m x ∈ p '' I → p '' J = coord v m '' A →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (ha.image (coord v m).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha', he⟩ hJ hs
  obtain ⟨b, hb', hdist⟩ := hs a ha'
  suffices p b ∈ ball (coord v m x) ε from
    hb this (hJ ▸ mem_image_of_mem p hb')
  rw [mem_ball, ← he, dist_comm, dist_eq_norm, ← AddCircle.coe_sub]
  exact (QuotientAddGroup.norm_mk_le_norm.trans (Real.norm_eq_abs _).le).trans_lt
    (hdist.trans_lt hd)

private theorem at_iter (m n : ℕ) {I : Set ℝ} (he : p '' I = coord v (m + n) '' A) :
    p '' (v.u^[n] '' I) = coord v m '' A := by
  rw [← image_comp, show p ∘ v.u^[n] = (bond v : Circ → Circ)^[n] ∘ p from
    funext fun x => (iter_coe v x n).symm, image_comp, he, ← image_comp,
    show (bond v : Circ → Circ)^[n] ∘ coord v (m + n) = coord v m from funext (iter_coord v m n)]

/-- Intersecting compact connected subsets are comparable by inclusion. -/
theorem nested : HasNestedSubcontinua (Sol v) := by
  intro A B ha hca hb hcb hi
  by_contra! h
  obtain ⟨x, hxa, hxb⟩ := not_subset.mp h.1
  obtain ⟨y, hyb, hya⟩ := not_subset.mp h.2
  obtain ⟨r, hr⟩ := late v hb hxb
  obtain ⟨s, hs⟩ := late v ha hya
  let m := max r s
  have hx := hr m (le_max_left ..)
  have hy := hs m (le_max_right ..)
  obtain ⟨ε, he, he'⟩ := block v hb hx
  obtain ⟨η, hf, hf'⟩ := block v ha hy
  obtain ⟨δ, hd, hd'⟩ := exists_between (lt_min he hf)
  obtain ⟨n, hn⟩ := v.bends 4 δ (by norm_num) hd
  obtain ⟨z, hza, hzb⟩ := hi
  obtain ⟨t, _, ht⟩ := AddCircle.eq_coe_Ico (coord v (m + n) z)
  have ha' := ha.image (coord v (m + n)).continuous
  have hb' := hb.image (coord v (m + n)).continuous
  obtain ⟨I, ci, hi, ti, ei⟩ := lift_part ha'
    (hca.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hs (m + n) ((le_max_right r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hza, ht.symm⟩)
  obtain ⟨J, cj, hj, tj, ej⟩ := lift_part hb'
    (hcb.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hr (m + n) ((le_max_left r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hzb, ht.symm⟩)
  have ia := at_iter v m n ei
  have jb := at_iter v m n ej
  have hc := v.cont.iterate n
  have h1 := short (hi.image _ hc.continuousOn).2 (ia.symm ▸ misses hy)
  have h2 := short (hj.image _ hc.continuousOn).2 (jb.symm ▸ misses hx)
  have bd : diam (v.u^[n] '' (I ∪ J)) ≤ 4 := by
    rw [image_union]
    exact (Bend.spread_bound (ci.image hc) (cj.image hc)
      ⟨_, mem_image_of_mem _ ti, mem_image_of_mem _ tj⟩).trans (by linarith)
  rcases hn I J ci hi cj hj ⟨_, ti, tj⟩ bd with h | h
  · exact he' _ _ _ (lt_min_iff.mp hd').1 (ia.symm ▸ mem_image_of_mem _ hxa) jb h
  · exact hf' _ _ _ (lt_min_iff.mp hd').2 (jb.symm ▸ mem_image_of_mem _ hyb) ia h

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_008

-- Source: TbeOp0502.lean
section _Consolidated_009

/-!
# A hereditarily indecomposable tree-like continuum without the fixed-point property

This gives the negative answer to Rogers's Question 7 (TBE-OP-0502). The result is
the period-one case of P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Trans. Amer. Math. Soc. 352 (2000), Theorem 1.1.

We adapt Minc’s perturbation method and pass to a natural extension.
Here we use a subcontinuum of Lucas Wiman's labelled example in
`TreeLike.PeriodicPointFree`. The perturbation on a dense ray comes from an odd
degree-two lift on the real line. We obtain crooked iterates at all scales by
the Baire theorem and detect nesting of subcontinua through the scaled
interval projections. The itinerary shift on the split fibres prevents fixed
points. The shift of the natural extension is a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

/-- A hereditarily indecomposable tree-like metric continuum can admit
a fixed-point-free homeomorphism. -/
theorem counterexample : ∃ (X : Type) (_ : TopologicalSpace X),
    IsTreeLikeContinuum X ∧ IsHereditarilyIndecomposable X ∧
      ∃ f : X ≃ₜ X, ∀ x, f x ≠ x := by
  obtain ⟨v⟩ := exists_scalar
  refine ⟨TreeLike.natExt (perturb v), inferInstance,
    TreeLike.treeLike_natExt _ core_treeLike (perturb_surjective v),
    hereditary_perturb v, TreeLike.shift (perturb v), fun x hx => ?_⟩
  exact perturb_no_fixed v (TreeLike.proj (perturb v) 0 x)
    (congrArg (TreeLike.proj (perturb v) 0) hx)

/-- Rogers's Question 7 has a negative answer. -/
theorem not_rogers : ¬ RogersHereditarilyIndecomposableTreeLikeFPP := by
  obtain ⟨X, _, ht, hh, f, hf⟩ := counterexample
  intro h
  obtain ⟨x, hx⟩ := h X ht hh _ f.continuous
  exact hf x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end _Consolidated_009

-- Source: TbeOp0336/Transport.lean
section _Consolidated_010

/-!
# Transporting two labels along intervals

All fibers with the same coordinate can be labeled at once. At each
endpoint the two available labelings differ by at most one swap, even
if the fibers form a disconnected set. Passing around the circle twice
therefore retains the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

variable {X : Type} [MetricSpace X] (D : Set X) (z : X → Circ)

/-- The points over a specified real representative. -/
def level (t : ℝ) := {x ∈ D | z x = p t}

/-- The part of the pullback over an interval. -/
def track (a b : ℝ) : Set (ℝ × X) := {w | w.1 ∈ Icc a b ∧ w.2 ∈ level D z w.1}

/-- Labels on a closed interval, varying continuously in the pullback. -/
structure Run (ρ a b : ℝ) (F : ℝ × X → Bool) : Prop where
  cont : ContinuousOn F (track D z a b)
  lab : ∀ t ∈ Icc a b, Labels ρ (level D z t) (fun x => F (t, x))

variable {D z} {ρ a b c : ℝ} {F G : ℝ × X → Bool}

private theorem track_closed (hd : IsClosed D) (hz : Continuous z) :
    IsClosed (track D z a b) :=
  (isClosed_Icc.preimage continuous_fst).inter ((hd.preimage continuous_snd).inter
    (isClosed_eq (hz.comp continuous_snd) (cp.comp continuous_fst)))

private theorem Run.swap (hf : Run D z ρ a b F) (w : Bool) :
    Run D z ρ a b (fun x => F x ^^ w) := by
  refine ⟨(show Continuous (fun y => y ^^ w) from continuous_of_discreteTopology).comp_continuousOn
    hf.cont, ?_⟩
  intro t ht x hx y hy
  exact Bool.xor_left_inj.trans (hf.lab t ht x hx y hy)

private theorem Run.paste (hd : IsClosed D) (hz : Continuous z)
    (hf : Run D z ρ a b F) (hg : Run D z ρ b c G)
    (he : ∀ x ∈ level D z b, F (b, x) = G (b, x)) :
    Run D z ρ a c (fun w => if w.1 ≤ b then F w else G w) := by
  constructor
  · have h₁ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z a b) :=
      hf.cont.congr fun _ hw => ite_eq_left hw.1.2
    have h₂ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z b c) := by
      apply hg.cont.congr
      rintro ⟨t, x⟩ ⟨⟨ht, _⟩, hx⟩
      change (if t ≤ b then F (t, x) else G (t, x)) = G (t, x)
      split
      · obtain rfl := le_antisymm (by assumption : t ≤ b) ht
        exact he x hx
      · rfl
    apply (h₁.union_of_isClosed h₂ (track_closed hd hz) (track_closed hd hz)).mono
    rintro ⟨t, x⟩ ⟨⟨h1, h2⟩, hx⟩
    exact (le_total t b).imp (fun h => ⟨⟨h1, h⟩, hx⟩) fun h => ⟨⟨h, h2⟩, hx⟩
  · intro t ht
    by_cases h : t ≤ b
    · simpa only [h, ↓reduceIte] using hf.lab t ⟨ht.1, h⟩
    · simpa only [h, ↓reduceIte] using hg.lab t ⟨(not_le.mp h).le, ht.2⟩

private theorem attach (hd : IsClosed D) (hz : Continuous z) (hab : a ≤ b)
    (hbc : b ≤ c) (hf : Run D z ρ a b F) (hg : Run D z ρ b c G) :
    ∃ H, Run D z ρ a c H := by
  obtain ⟨w, hw⟩ := (hf.lab b ⟨hab, le_rfl⟩).change (hg.lab b ⟨le_rfl, hbc⟩)
  exact ⟨_, hf.paste hd hz (hg.swap w) hw⟩

/-- Refine the chart cover on one traversal and splice labels at shared endpoints. -/
theorem first_turn (hd : IsClosed D) (hz : Continuous z)
    (h : ∀ u : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ u ∈ U ∧
      ContinuousOn g (D ∩ z ⁻¹' U) ∧ Labels ρ (D ∩ z ⁻¹' U) g) :
    ∃ H, Run D z ρ 0 2 H := by
  choose U g ho hu hc hl using h
  let A (u : Circ) : Set (Icc (0 : ℝ) 2) := (p ∘ Subtype.val) ⁻¹' U u
  have hA (u) : IsOpen (A u) := (ho u).preimage (cp.comp continuous_subtypeVal)
  have hcv : univ ⊆ ⋃ u, A u := fun t _ => mem_iUnion.mpr ⟨p t.val, hu _⟩
  obtain ⟨t, ht, hm, ⟨m, htop⟩, he⟩ :=
    exists_monotone_Icc_subset_open_cover_Icc (by norm_num : (0 : ℝ) ≤ 2) hA hcv
  have step (i : ℕ) : ∃ H, Run D z ρ (t i) (t (i + 1)) H := by
    obtain ⟨u, hs⟩ := he i
    have sub (r : ℝ) (hr : r ∈ Icc (t i).val (t (i + 1)).val) :
        level D z r ⊆ D ∩ z ⁻¹' U u := by
      intro x hx
      have h' : r ∈ Icc (0 : ℝ) 2 :=
        ⟨(t i).property.1.trans hr.1, hr.2.trans (t (i + 1)).property.2⟩
      have hh : p r ∈ U u := hs (show (⟨r, h'⟩ : Icc (0 : ℝ) 2) ∈ _ from ⟨hr.1, hr.2⟩)
      exact ⟨hx.1, show z x ∈ U u from hx.2.symm ▸ hh⟩
    exact ⟨g u ∘ Prod.snd, (hc u).comp continuous_snd.continuousOn
      (fun _ hw => sub _ hw.1 hw.2), fun _ hr => (hl u).restrict (sub _ hr)⟩
  have aux (i : ℕ) : ∃ H, Run D z ρ 0 (t (i + 1)) H := by
    induction i with
    | zero => simpa only [ht] using step 0
    | succ i ih =>
      obtain ⟨F, hf⟩ := ih
      obtain ⟨G, hg⟩ := step (i + 1)
      exact attach hd hz (t (i + 1)).property.1 (hm (Nat.le_succ _)) hf hg
  simpa only [htop (m + 1) (Nat.le_succ _)] using aux m

/-- The discrepancy after one turn is a single bit, which cancels when repeated. -/
theorem twice (hd : IsClosed D) (hz : Continuous z) (hf : Run D z ρ 0 2 F) :
    ∃ H, Run D z ρ 0 4 H ∧ ∀ x ∈ level D z 0, H (0, x) = H (4, x) := by
  have per (t : ℝ) : level D z (t - 2) = level D z t := by
    have hh : p (t - 2) = p t := by simp [p]
    simp only [level, hh]
  have h0 : level D z 2 = level D z 0 := by simpa using (per 2).symm
  have lab : Labels ρ (level D z 0) (fun x => F (2, x)) := by
    rw [← h0]
    exact hf.lab 2 (by norm_num)
  obtain ⟨w, hw⟩ := lab.change (hf.lab 0 (by norm_num))
  let G (u : ℝ × X) := F (u.1 - 2, u.2)
  have hg : Run D z ρ 2 4 G := by
    have sub (t : ℝ) (ht : t ∈ Icc (2 : ℝ) 4) : t - 2 ∈ Icc (0 : ℝ) 2 :=
      ⟨by linarith [ht.1], by linarith [ht.2]⟩
    constructor
    · exact hf.cont.comp (f := fun u : ℝ × X => (u.1 - 2, u.2))
        ((continuous_fst.sub continuous_const).prodMk continuous_snd).continuousOn
        fun u hu => ⟨sub _ hu.1, (per u.1).symm ▸ hu.2⟩
    · intro t ht
      rw [← per t]
      exact hf.lab _ (sub t ht)
  have seam (x) (hx : x ∈ level D z 2) : F (2, x) = (G (2, x) ^^ w) := by
    simpa only [G, sub_self] using hw x (h0 ▸ hx)
  refine ⟨_, hf.paste hd hz (hg.swap w) seam, ?_⟩
  intro x hx
  norm_num [G]
  rw [hw x hx, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_010

-- Source: TbeOp0336/Descent.lean
section _Consolidated_011

/-!
# The two labels descend through the lifted coordinate

The real interval parameter can only be ambiguous at the endpoints.
Agreement there gives a continuous label on the original domain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

variable {X : Type} [MetricSpace X] [CompactSpace X] {D : Set X} {z : X → Circ}
    {ρ : ℝ} {H : ℝ × X → Bool}

/-- A closed traversal on the double cover yields labels on the domain. -/
theorem descend (hd : IsClosed D) (hf : Run D z ρ 0 4 H)
    (he : ∀ x ∈ level D z 0, H (0, x) = H (4, x))
    {u : X → Doub} (hu : Continuous u) (hp : ∀ x t, u x = q t → z x = p t) :
    ∃ g : X → Bool, ContinuousOn g D ∧ ∀ x ∈ D, ∀ y ∈ D, u x = u y →
      g x = g y → dist x y < ρ / 2 := by
  choose r hr er using fun x => AddCircle.eq_coe_Ico (u x)
  let g (x : X) := H (r x, x)
  have spec (x : X) (hx : x ∈ D) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 4)
      (et : u x = q t) : g x = H (t, x) := by
    rcases ht.2.eq_or_lt with e | h
    · subst t
      have hz : u x = q 0 := et.trans (by simp [q])
      have ez : r x = 0 := AddCircle.injOn_coe_Ico 4 0 (by simpa using hr x)
        (by norm_num) ((er x).trans hz)
      unfold g
      rw [ez]
      exact he x ⟨hx, hp x _ hz⟩
    · have eq : r x = t := AddCircle.injOn_coe_Ico 4 0 (by simpa using hr x)
        (by simpa using (show t ∈ Ico (0 : ℝ) 4 from ⟨ht.1, h⟩)) ((er x).trans et)
      exact congrArg (fun a => H (a, x)) eq
  refine ⟨g, ?_, ?_⟩
  · let T : Set (ℝ × X) := Icc (0 : ℝ) 4 ×ˢ D ∩ {w | u w.2 = q w.1}
    have hc : IsCompact T := (isCompact_Icc.prod hd.isCompact).inter_right
      (isClosed_eq (hu.comp continuous_snd) (cq.comp continuous_fst))
    let := isCompact_iff_compactSpace.mp hc
    let π (w : T) : D := ⟨w.val.2, w.property.1.2⟩
    have hπ : Continuous π := continuous_subtypeVal.snd.subtype_mk _
    have hs : Surjective π := fun x =>
      ⟨⟨(r x.val, x.val), ⟨Ico_subset_Icc_self (hr x.val), x.property⟩, (er x.val).symm⟩, rfl⟩
    apply continuousOn_iff_continuous_domRestrict.mpr
    apply (hπ.isClosedMap.isQuotientMap hπ hs).continuous_iff.mpr
    have sub (w : T) : w.val ∈ track D z 0 4 :=
      ⟨w.property.1.1, w.property.1.2, hp _ _ w.property.2⟩
    apply (hf.cont.comp_continuous continuous_subtypeVal sub).congr
    intro w
    exact (spec _ w.property.1.2 _ w.property.1.1 w.property.2).symm
  · intro x hx y hy eu eg
    have ht := Ico_subset_Icc_self (hr x)
    have ey : u y = q (r x) := eu.symm.trans (er x).symm
    exact (hf.lab _ ht x ⟨hx, hp x _ (er x).symm⟩ y ⟨hy, hp y _ ey⟩).mp
      (eg.trans (spec _ hy _ ht ey))

private theorem lower {a b : ℝ} (h : q a = q b) : p a = p b := by
  have hper : Periodic p 4 := fun x => by
    rw [show x + 4 = x + 2 + 2 by ring, addTwo, addTwo]
  exact congrArg hper.lift h

/-- The bonding map lifts to the double cover, so over any connected
restriction the two sheets would give a nonconstant continuous bit. -/
theorem no_separated {v : Scalar} {f : X → Sol v} {K : Set (Sol v)}
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    (hr : 0 < ρ) (hg : ∀ z ∈ K, Gap f ρ z) : False := by
  obtain ⟨n, hn⟩ := charts hf h hk hr hg
  have hz := (coord v n).continuous.comp hf
  have hd := hk.closed.preimage hf
  obtain ⟨F, hF⟩ := first_turn hd hz hn
  obtain ⟨G, hG, he⟩ := twice hd hz hF
  let u := up v ∘ coord v (n + 1) ∘ f
  have hu : Continuous u := (up v).continuous.comp ((coord v (n + 1)).continuous.comp hf)
  have hp (x : X) (t : ℝ) (e : u x = q t) : (coord v n ∘ f) x = p t := by
    obtain ⟨a, _, ha⟩ := AddCircle.eq_coe_Ico (coord v (n + 1) (f x))
    change up v (coord v (n + 1) (f x)) = q t at e
    change p a = _ at ha
    rw [← ha, up_p] at e
    have h' : bond v (coord v (n + 1) (f x)) = coord v n (f x) :=
      TreeLike.proj_succ _ _ _
    rw [comp_apply, ← h', ← ha, bond_p]
    exact lower e
  obtain ⟨g, hc, hlabel⟩ := descend hd hG he hu hp
  obtain ⟨z, hzk⟩ := hk.conn.1
  obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z
  have hxd : x ∈ f ⁻¹' K := show f x ∈ K from hx.symm ▸ hzk
  have hyd : y ∈ f ⁻¹' K := show f y ∈ K from hy.symm ▸ hzk
  have eu : u x = u y := by simp only [u, comp_apply, hx, hy]
  have hlt := hlabel x hxd y hyd eu (hk.pre.2.constant hc hxd hyd)
  linarith [hg z hzk _ _ hx hy hxy]

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_011

-- Source: TbeOp0336.lean
section _Consolidated_012

/-!
# Heath's negative answers to both parts of Question 2

We adapt Jo W. Heath, *A non-treelike continuum that is not the 2-to-1
image of any continuum*, Proc. Amer. Math. Soc. 124 (1996), 3571–3578,
§2, Lemmas 1–2 and Theorem 1. A crooked degree-two circle map built
from the scalar of TbeOp0502 yields an inverse limit with nested
intersecting subcontinua. A putative two-to-one map would restrict to a
connected preimage with uniformly separated pairs. We directly transport
binary labels over a double turn and descend along the next coordinate,
contradicting connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

/-- Heath's inverse limit refutes the proposed characterization. -/
theorem not_two_to_one : ¬ HeathEveryNonTreeLikeIsExactlyTwoToOneImage := by
  intro h
  obtain ⟨v⟩ := exists_scalar
  obtain ⟨X, t, f, hx, hf, h₂⟩ := h (Sol v) (metric v) (not_tree v)
  let := hx.1.2.1
  let := hx.1.2.2.1
  let := hx.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨K, hK⟩ := reduce (nested v) hf h₂
  obtain ⟨ρ, hr, hg⟩ := separated (nested v) hf h₂ hK
  exact no_separated hf h₂ hK hr hg

/-- A two-fold cover or an exactly two-to-one retraction would in
particular supply an exactly two-to-one continuous map. -/
theorem not_retraction_or_cover : ¬ HeathEveryNonTreeLikeTwoToOneRetractionOrDoubleCover := by
  intro h
  apply not_two_to_one
  intro Y _ hy ht
  obtain ⟨X, t, f, hx, hf, h₂, _⟩ := h Y hy ht
  exact ⟨X, t, f, hx, hf, h₂⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end
end _Consolidated_012
