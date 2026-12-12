/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# A cylinder over a nonempty compact CW complex is not homogeneous

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u


variable {X : Type u} [TopologicalSpace X]

private theorem stable_centre {N : ℕ} {U : Set X} (ho : IsOpen U)
    (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U)
    (H : C(I × X, X)) (h : ∀ x, H (0, x) = x) :
    ∃ t : I, t ≠ 0 ∧ ∃ x, H (t, x) = (e ⟨0, mem_ball_self zero_lt_one⟩).val := by
  let a : (Fin N → I) → ball (0 : Fin N → ℝ) 1 := fun v ↦
    ⟨fun i ↦ (v i).val - 1 / 2, by
      rw [mem_ball, dist_pi_lt_iff zero_lt_one]
      intro i
      rw [Real.dist_eq, Pi.zero_apply, sub_zero, abs_lt]
      constructor <;> linarith [(v i).property.1, (v i).property.2]⟩
  have ha : Continuous a := (continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub continuous_const)).subtype_mk _
  let F (p : I × (Fin N → I)) := H (p.1, (e (a p.2)).val)
  have hF : Continuous F :=
    H.continuous.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp (e.continuous.comp (ha.comp continuous_snd))))
  let O : Set ((Fin N → I) × U) :=
    {p | ∀ i, |(a p.1).val i - (e.symm p.2).val i| < 1 / 2}
  have hO : IsOpen O := by
    simp only [O, ofPred_forall]
    apply isOpen_iInter_of_finite
    intro i
    apply isOpen_lt _ continuous_const
    exact (((continuous_apply i).comp (ha.comp continuous_fst).subtypeVal).sub
      ((continuous_apply i).comp (e.symm.continuous.comp continuous_snd).subtypeVal)).abs
  let R := (fun p ↦ (p.2, F p)) ⁻¹' (Prod.map id Subtype.val '' O)
  have hr : IsOpen R :=
    ((IsOpenMap.id.prodMap ho.isOpenMap_subtypeVal) O hO).preimage (continuous_snd.prodMk hF)
  have hsub : ({0} : Set I) ×ˢ univ ⊆ R := by
    rintro ⟨t, v⟩ ⟨ht, _⟩
    change t = 0 at ht
    subst t
    refine ⟨(v, e (a v)), fun i ↦ ?_, ?_⟩
    · simp
    · simp [F, h]
  obtain ⟨T, V, hT, _, h0, hV, hTV⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hr hsub
  obtain ⟨t, ht, ht0⟩ : ∃ t ∈ T, t ≠ 0 := by
    by_contra! hn
    have he : T = {0} := Subset.antisymm (fun _ ht ↦ hn _ ht) h0
    have hc : IsClopen T := ⟨he ▸ isClosed_singleton, hT⟩
    exact one_ne_zero (hn 1 (by rw [hc.eq_univ ⟨0, h0 rfl⟩]; trivial))
  have hs (v : Fin N → I) : ∃ y : U, (v, y) ∈ O ∧ y.val = F (t, v) := by
    obtain ⟨⟨w, y⟩, hy, he⟩ := hTV (mk_mem_prod ht (hV (mem_univ v)))
    have hw : w = v := congrArg Prod.fst he
    exact ⟨y, hw ▸ hy, congrArg Prod.snd he⟩
  choose y hy hy' using hs
  have hcy : Continuous y := continuous_induced_rng.mpr (by
    change Continuous (fun v ↦ (y v).val)
    simp_rw [hy']
    exact hF.comp (continuous_const.prodMk continuous_id))
  let g : (Fin N → I) → Fin N → I := fun v i ↦
    ⟨(v i).val - (e.symm (y v)).val i, by
      have hi : |(v i).val - 1 / 2 - (e.symm (y v)).val i| < 1 / 2 := hy v i
      rw [abs_lt] at hi
      constructor <;> linarith⟩
  have hg : Continuous g := continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub
      ((continuous_apply i).comp (e.symm.continuous.comp hcy).subtypeVal)).subtype_mk _
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out g hg
  have he : e.symm (y v) = ⟨0, mem_ball_self zero_lt_one⟩ := by
    apply Subtype.ext
    funext i
    have hgi : (v i).val - (e.symm (y v)).val i = (v i).val :=
      congrArg Subtype.val (congrFun hv i)
    change (e.symm (y v)).val i = 0
    linarith
  refine ⟨t, ht0, (e (a v)).val, ?_⟩
  change F (t, v) = _
  rw [← hy', ← he, e.apply_symm_apply]

/-- Every point in a compact homogeneous CW complex is the image of the centre
of a Euclidean cell under a homeomorphism. -/
theorem cw_centre_chart [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) :
    ∃ (N : ℕ) (U : Set X), IsOpen U ∧
      ∃ (e : ball (0 : Fin N → ℝ) 1 ≃ₜ U) (g : X ≃ₜ X),
        g (e ⟨0, mem_ball_self zero_lt_one⟩).val = x := by
  classical
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : Topology.CWComplex (Set.univ : Set X) := hCW
  have hc := cw_compact_finiteCells (X := X)
  rw [Topology.CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, hCW.cell n)
  have hn : Nonempty (Σ n, hCW.cell n) := by
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), hCW.map n i '' closedBall 0 1 := by
      rw [hCW.union']; exact Set.mem_univ x
    obtain ⟨n, hs⟩ := Set.mem_iUnion.mp hx
    obtain ⟨i, _⟩ := Set.mem_iUnion.mp hs
    exact ⟨⟨n, i⟩⟩
  obtain ⟨c, _, hc⟩ := (Finset.univ : Finset (Σ n, hCW.cell n)).exists_max_image
    Sigma.fst Finset.univ_nonempty
  have hmax (m) (hm : c.1 < m) : IsEmpty (hCW.cell m) :=
    ⟨fun j ↦ (hc ⟨m, j⟩ (Finset.mem_univ _)).not_gt hm⟩
  obtain ⟨ho, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim hmax c.2
  obtain ⟨g, hg⟩ := hh.out (e ⟨0, mem_ball_self zero_lt_one⟩).val x
  exact ⟨c.1, _, ho, e, g, hg⟩

/-- A compact homogeneous CW complex has no point omitted by every positive-time
map in a deformation of its identity. -/
theorem cw_compact_homogeneous_stable [h : CWComplexSpace X] [CompactSpace X]
    [hh : HomogeneousSpace X] (x : X) (H : C(I × X, X)) (h0 : ∀ y, H (0, y) = y) :
    ∃ t : I, t ≠ 0 ∧ ∃ y, H (t, y) = x := by
  obtain ⟨N, U, ho, e, g, hg⟩ := cw_centre_chart x
  let F : C(I × X, X) :=
    ⟨fun p ↦ g.symm (H (p.1, g p.2)), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := stable_centre ho e F (by intro y; simp [F, h0])
  exact ⟨t, ht, g y, (g.symm_apply_eq.mp hy).trans hg⟩

/-- The free boundary of the cylinder can be moved off itself by arbitrarily
small deformations. -/
theorem cylinder_not_homogeneous [CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    ¬HomogeneousSpace (X × I) := by
  intro h
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_right
  let H : C(I × X × I, X × I) := ⟨fun p ↦ (p.2.1, max p.1 p.2.2), by fun_prop⟩
  obtain ⟨t, ht, y, hy⟩ := cw_compact_homogeneous_stable
    (Classical.arbitrary X, (0 : I)) H (by intro p; simp [H])
  have he : max t y.2 = 0 := congrArg Prod.snd hy
  exact ht (le_antisymm ((le_max_left _ _).trans he.le) (unitInterval.nonneg t))

end TopologyByExample.CWComplexes

