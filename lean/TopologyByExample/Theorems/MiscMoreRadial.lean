/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.Order.AtTopBotIxx

import all TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# A one-dimensional CW structure on the radial interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace RadialInterval
open CWManifolds Metric

private def branch (d : Slope) (t : ℝ) : Wedge := Collapse.mk zeroSet (t, d)

private theorem continuous_branch (d : Slope) : Continuous (branch d) :=
  Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)

private def time : Wedge → ℝ :=
  Quotient.lift Prod.fst (by
    intro x y h
    rcases (show x = y ∨ x ∈ zeroSet ∧ y ∈ zeroSet from h) with rfl | h
    · rfl
    · exact (mem_zeroSet.mp h.1).trans (mem_zeroSet.mp h.2).symm)

private theorem continuous_time : Continuous time :=
  Collapse.isQuotientMap_mk.continuous_iff.mpr continuous_fst

private def edge (d : Slope) (k : ℤ) : PartialEquiv (Fin 1 → ℝ) Wedge where
  toFun v := branch d (realCell1Map k v)
  invFun x := (realCell1Map k).symm (time x)
  source := ball 0 1
  target := branch d '' (realCell1Map k).target
  map_source' v hv := mem_image_of_mem _ ((realCell1Map k).map_source hv)
  map_target' := by
    rintro _ ⟨t, ht, rfl⟩
    exact (realCell1Map k).map_target ht
  left_inv' v hv := (realCell1Map k).left_inv hv
  right_inv' := by
    rintro _ ⟨t, ht, rfl⟩
    exact congrArg (branch d) ((realCell1Map k).right_inv ht)

private theorem closed_edge (d : Slope) (k : ℤ) :
    edge d k '' closedBall 0 1 = branch d '' Icc (k : ℝ) (k + 1) := by
  rw [← realCell1Map_image_closedBall, image_image]
  rfl

private abbrev Vertices := {x : Wedge // ∃ k : ℤ, time x = k}

private def vertex (d : Slope) (k : ℤ) : Vertices := ⟨branch d k, k, rfl⟩

private def node (x : Vertices) : PartialEquiv (Fin 0 → ℝ) Wedge where
  toFun _ := x.val
  invFun _ := Fin.elim0
  source := ball 0 1
  target := {x.val}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [mem_ball_zero_iff]
    simp [Pi.norm_def]
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private theorem nonintegral {k j : ℤ} {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    realCell1Map k v ≠ (j : ℝ) := by
  have h := (realCell1Map k).map_source hv
  change (k : ℝ) < realCell1Map k v ∧ realCell1Map k v < k + 1 at h
  intro eq
  rw [eq] at h
  have h₁ : k < j := by exact_mod_cast h.1
  have h₂ : j < k + 1 := by exact_mod_cast h.2
  omega

private theorem closed_by_edges (A : Set Wedge) (h : ∀ d k,
    IsClosed (A ∩ edge d k '' closedBall 0 1)) : IsClosed A := by
  have htop : Tendsto ((↑) : ℤ → ℝ) atTop atTop := by
    refine tendsto_atTop.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_gt x
    exact (eventually_ge_atTop n).mono fun _ hk ↦ hn.le.trans (by exact_mod_cast hk)
  have hbot : Tendsto ((↑) : ℤ → ℝ) atBot atBot := by
    refine tendsto_atBot.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := exists_int_lt x
    exact (eventually_le_atBot n).mono fun _ hk ↦ le_trans (by exact_mod_cast hk) hn.le
  have hp (d : Slope) : IsClosed (branch d ⁻¹' A) := by
    have hlf := locallyFinite_Icc_of_tendsto htop (tendsto_atBot_add_const_right _ 1 hbot)
    let B := branch d ⁻¹' A
    have he : B = ⋃ k : ℤ, B ∩ Icc (k : ℝ) (k + 1) := by
      exact Subset.antisymm (fun x hx ↦ mem_iUnion.mpr
        ⟨⌊x⌋, hx, Int.floor_le _, (Int.lt_floor_add_one _).le⟩)
        (iUnion_subset fun _ ↦ inter_subset_left)
    change IsClosed B
    rw [he]
    apply (hlf.subset fun _ ↦ inter_subset_right).isClosed_iUnion
    intro k
    have hinj : Function.Injective (branch d) := Function.LeftInverse.injective
      (g := time) (fun _ ↦ rfl)
    have hh := (h d k).preimage (continuous_branch d)
    rw [closed_edge, preimage_inter, preimage_image_eq _ hinj] at hh
    exact hh
  rw [← Collapse.isQuotientMap_mk.isClosed_preimage, ← isOpen_compl_iff, isOpen_prod_iff]
  intro t d htd
  refine ⟨(branch d ⁻¹' A)ᶜ, {d}, (hp _).isOpen_compl, isOpen_discrete _, htd, rfl, ?_⟩
  rintro ⟨s, d'⟩ ⟨hs, hd⟩
  obtain rfl : d' = d := hd
  exact hs

private theorem node_ne_edge (x : Vertices) (d : Slope) (k : ℤ) {v : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) : edge d k v ≠ x.val := by
  obtain ⟨j, hj⟩ := x.property
  exact fun h ↦ nonintegral hv ((congrArg time h).trans hj)

private theorem edge_eq {d e : Slope} {j k : ℤ} {v w : Fin 1 → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (h : edge d j v = edge e k w) :
    (d, j) = (e, k) := by
  have eq : (realCell1Map j v, d) = (realCell1Map k w, e) :=
    Collapse.eq_of_mk_eq_mk_of_notMem h (fun hz ↦ nonintegral (k := j) (j := 0) hv
      ((mem_zeroSet.mp hz).trans Int.cast_zero.symm))
  have ha : realCell1Map j v ∈ Ioo (j : ℝ) (j + 1) := (realCell1Map j).map_source hv
  have hb : realCell1Map k w ∈ Ioo (k : ℝ) (k + 1) := (realCell1Map k).map_source hw
  rw [(Prod.mk.inj eq).1] at ha
  have h₁ : j < k + 1 := by exact_mod_cast ha.1.trans hb.2
  have h₂ : k < j + 1 := by exact_mod_cast hb.1.trans ha.2
  exact Prod.ext (Prod.mk.inj eq).2 (show j = k by omega)

/-- Give each line the integer subdivision and identify all zero vertices. -/
theorem cwComplex : CWComplexSpace RadialInterval := by
  classical
  apply (Homeomorph.cwComplexSpace_iff homeomorphWedge).mpr
  refine ⟨(Homeomorph.t2Space_iff homeomorphWedge).mp inferInstance, ⟨CWComplex.mk
    (cell := fun n ↦ match n with | 0 => Vertices | 1 => Slope × ℤ | _ + 2 => Empty)
    (map := fun n ↦ match n with
      | 0 => node
      | 1 => fun i ↦ edge i.1 i.2
      | _ + 2 => Empty.elim)
    (source_eq := fun n i ↦ match n, i with | 0, _ => rfl | 1, _ => rfl)
    (continuousOn := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => ((continuous_branch d).comp (continuous_const.add
          (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn)
    (continuousOn_symm := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, ⟨d, k⟩ => (continuous_pi fun _ ↦
          (continuous_const.mul (continuous_time.sub continuous_const)).sub
            continuous_const).continuousOn)
    (pairwiseDisjoint' := by
      rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      match n, i, m, j with
      | 0, x, 0, y =>
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
        have : y = x := Subtype.ext he
        exact hne (by subst y; rfl)
      | 0, x, 1, ⟨d, k⟩ =>
        rintro _ ⟨_, _, rfl⟩ ⟨v, hv, he⟩
        exact node_ne_edge x d k hv he
      | 1, ⟨d, k⟩, 0, x =>
        rintro _ ⟨v, hv, rfl⟩ ⟨_, _, he⟩
        exact node_ne_edge x d k hv he.symm
      | 1, ⟨d, k⟩, 1, ⟨e, j⟩ =>
        rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
        have eq := edge_eq (d := e) (j := j) (e := d) (k := k) hw hv he
        exact hne (by obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq; rfl))
    (mapsTo' := fun n i ↦ match n, i with
      | 0, _ => ⟨fun _ ↦ ∅, fun v hv ↦ by
          rw [mem_sphere_zero_iff_norm] at hv
          simp [Pi.norm_def] at hv⟩
      | 1, ⟨d, k⟩ =>
        ⟨fun m ↦ match m with | 0 => {vertex d k, vertex d (k + 1)} | _ + 1 => ∅,
          fun v hv ↦ by
          have hv1 := mem_sphere_zero_iff_norm.mp hv
          have h1 : |v 0| = 1 := le_antisymm
            (by simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
            (by
              rw [← hv1]
              exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun i ↦ by
                fin_cases i; simp [Real.norm_eq_abs])
          refine mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
          rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
          · refine mem_iUnion₂.mpr ⟨vertex d (k + 1), by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch d) (show ((k + 1 : ℤ) : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; push_cast; linarith)
          · refine mem_iUnion₂.mpr ⟨vertex d k, by simp,
              ⟨0, mem_closedBall_self zero_le_one, ?_⟩⟩
            exact congrArg (branch d) (show (k : ℝ) = realCell1Map k v by
              dsimp [realCell1Map]; linarith)⟩)
    (closed' := fun A _ hA ↦ closed_by_edges A fun d k ↦ hA 1 (d, k))
    (union' := by
      ext x
      obtain ⟨⟨t, d⟩, rfl⟩ := Collapse.surjective_mk x
      simp only [mem_iUnion, mem_univ, iff_true]
      refine ⟨1, (d, ⌊t⌋), ?_⟩
      change branch d t ∈ edge d ⌊t⌋ '' closedBall 0 1
      rw [closed_edge]
      exact mem_image_of_mem _ ⟨Int.floor_le _, (Int.lt_floor_add_one _).le⟩)⟩⟩

end RadialInterval

end TopologyByExample
