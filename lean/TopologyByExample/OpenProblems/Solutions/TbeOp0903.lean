/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Solutions.TbeOp0718
import TopologyByExample.OpenProblems.Solutions.TbeOp2578.CubeFixedPoint
import TopologyByExample.Spaces.HalfOpenInterval
import Mathlib.Topology.MetricSpace.PiNat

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
