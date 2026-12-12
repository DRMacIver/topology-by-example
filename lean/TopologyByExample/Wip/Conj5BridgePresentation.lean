/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import Mathlib.Topology.MetricSpace.PiNat

/-!
# An open presentation with singleton fibers over a closed discrete set

A sequence of labels chooses a member of each of a sequence of shrinking covers.
At a marked point all labels are determined. Elsewhere each cover member has
infinitely many repeated labels. This gives an open projection from a
zero-dimensional nowhere locally compact Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Function Filter Metric Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open PolishSpaces

private theorem dense_compl_marked {Y : Type} [TopologicalSpace Y] [T1Space Y]
    [PreconnectedSpace Y] [Nontrivial Y] {T : Set Y} (hT : IsDiscrete T) :
    Dense Tᶜ := by
  refine interior_eq_empty_iff_dense_compl.mp (eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_)
  obtain ⟨W, hWo, hWT⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hT y (interior_subset hy)
  have hyW : y ∈ W := by
    have h : y ∈ W ∩ T := hWT.symm ▸ mem_singleton y
    exact h.1
  have he : interior T ∩ W = {y} := by
    refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hy, hyW⟩)
    intro z hz
    exact hWT ▸ (show z ∈ W ∩ T from ⟨hz.2, interior_subset hz.1⟩)
  have hc : IsClopen ({y} : Set Y) := ⟨isClosed_singleton, he ▸ isOpen_interior.inter hWo⟩
  obtain ⟨x, hxy⟩ := exists_ne y
  exact hxy (show x ∈ ({y} : Set Y) from (hc.eq_univ (singleton_nonempty _)).symm ▸ mem_univ x)

/-- An open presentation by a zero-dimensional nowhere locally compact Polish
space, with singleton fibers over the marked points. -/
theorem exists_right {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    [PreconnectedSpace Y] [Nontrivial Y] (T : Set Y) (hTc : IsClosed T) (hTd : IsDiscrete T) :
    ∃ (R : Type) (_ : TopologicalSpace R), PolishSpace R ∧ ZeroDimensionalSpace R ∧
      NowhereLocallyCompactSpace R ∧ ∃ q : R → Y, Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
        ∀ y ∈ T, (q ⁻¹' {y}).Subsingleton := by
  classical
  let := metrizableSpaceMetric Y
  let : DiscreteTopology T := isDiscrete_iff_discreteTopology.mp hTd
  let : Countable T := separableSpace_iff_countable.mp inferInstance
  choose W hWo hWT using fun t : T ↦
    isDiscrete_iff_forall_mem_exists_isOpen.mp hTd t.val t.property
  obtain ⟨d, hd⟩ := exists_dense_seq Y
  let I := T ⊕ (ℕ × ℕ)
  let : TopologicalSpace I := ⊥
  let : DiscreteTopology I := ⟨rfl⟩
  let : Countable I := inferInstanceAs (Countable (T ⊕ (ℕ × ℕ)))
  let : IsCompletelyMetrizableSpace (ℕ → I) := ⟨PiNat.metricSpace, rfl, PiNat.completeSpace⟩
  let rad (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hrpos (n : ℕ) : 0 < rad n := by dsimp [rad]; positivity
  have hrlim : Tendsto rad atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let U (n : ℕ) : I → Set Y
    | .inl t => W t ∩ ball t.val (rad n / 2)
    | .inr (k, _) => Tᶜ ∩ ball (d k) (rad n / 2)
  have hUo (n : ℕ) (i : I) : IsOpen (U n i) := by
    cases i with
    | inl t => exact (hWo t).inter isOpen_ball
    | inr p => exact hTc.isOpen_compl.inter isOpen_ball
  have hdiam (n : ℕ) (i : I) {x y : Y} (hx : x ∈ U n i) (hy : y ∈ U n i) :
      dist x y < rad n := by
    have hball {z : Y} (hx : x ∈ ball z (rad n / 2)) (hy : y ∈ ball z (rad n / 2)) :
        dist x y < rad n := by
      linarith [dist_triangle_right x y z, mem_ball.mp hx, mem_ball.mp hy]
    cases i with
    | inl t => exact hball hx.2 hy.2
    | inr p => exact hball hx.2 hy.2
  have hoff (n : ℕ) {y : Y} (hy : y ∉ T) : ∃ k, ∀ j, y ∈ U n (.inr (k, j)) := by
    obtain ⟨k, hk⟩ := Metric.denseRange_iff.mp hd y (rad n / 2) (half_pos (hrpos n))
    exact ⟨k, fun _ ↦ ⟨hy, mem_ball.mpr hk⟩⟩
  have hmark (n : ℕ) (y : T) : y.val ∈ U n (.inl y) := by
    have hy : y.val ∈ W y ∩ T := (hWT y).symm ▸ mem_singleton y.val
    exact ⟨hy.1, mem_ball_self (half_pos (hrpos n))⟩
  have huniq (n : ℕ) {y : Y} (hy : y ∈ T) {i : I} (hi : y ∈ U n i) :
      i = .inl ⟨y, hy⟩ := by
    cases i with
    | inl t =>
      have he : y ∈ ({t.val} : Set Y) := hWT t ▸ (show y ∈ W t ∩ T from ⟨hi.1, hy⟩)
      exact congrArg Sum.inl (Subtype.ext (mem_singleton_iff.mp he).symm)
    | inr p => exact (hi.1 hy).elim
  have hcov (n : ℕ) (y : Y) : ∃ i : I, y ∈ U n i := by
    by_cases hy : y ∈ T
    · exact ⟨.inl ⟨y, hy⟩, hmark n ⟨y, hy⟩⟩
    · obtain ⟨k, hk⟩ := hoff n hy
      exact ⟨.inr (k, 0), hk 0⟩
  let S : Set (Y × (ℕ → I)) := {z | ∀ n, z.1 ∈ U n (z.2 n)}
  let R := ↥S
  let q : R → Y := fun z ↦ z.val.1
  let label : R → (ℕ → I) := fun z ↦ z.val.2
  have hq : Continuous q := continuous_fst.comp continuous_subtypeVal
  have hlabel : Continuous label := continuous_snd.comp continuous_subtypeVal
  have hRpol : PolishSpace R := by
    have he : S = ⋂ n, ⋃ i : I, U n i ×ˢ ((fun s : ℕ → I ↦ s n) ⁻¹' {i}) := by
      ext z
      simp [S]
    refine (show IsGδ S from ?_).polishSpace
    rw [he]
    exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun i ↦
      (hUo n i).prod ((isOpen_discrete {i}).preimage (continuous_apply n))
  let C (s : ℕ → I) (m : ℕ) : Set R := label ⁻¹' PiNat.cylinder s m
  have hCo (s : ℕ → I) (m : ℕ) : IsOpen (C s m) :=
    (PiNat.isOpen_cylinder _ s m).preimage hlabel
  have hCc (s : ℕ → I) (m : ℕ) : IsClosed (C s m) := by
    apply IsClosed.preimage hlabel
    rw [PiNat.cylinder_eq_pi]
    exact isClosed_set_pi fun _ _ ↦ isClosed_singleton
  have hCn (z : R) (G : Set R) (hz : z ∈ G) (hGo : IsOpen G) :
      ∃ m, C (label z) m ⊆ G := by
    obtain ⟨H, hHo, hHG⟩ := isOpen_induced_iff.mp hGo
    have hzH : z.val ∈ H := by
      change z ∈ Subtype.val ⁻¹' H
      rwa [hHG]
    obtain ⟨A, B, hAo, hzA, hBo, hzB, hAB⟩ := mem_nhds_prod_iff'.mp (hHo.mem_nhds hzH)
    obtain ⟨ε, hε, hεA⟩ := Metric.isOpen_iff.mp hAo (q z) hzA
    obtain ⟨_, ⟨v, m, rfl⟩, hzm, hmB⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ I)).exists_subset_of_mem_open hzB hBo
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hrlim.eventually (gt_mem_nhds hε))
    let j := max m k
    refine ⟨j + 1, fun w hw ↦ ?_⟩
    have hlj : label w j = label z j := PiNat.mem_cylinder_iff.mp hw j (Nat.lt_succ_self j)
    have hwA : q w ∈ A := hεA (mem_ball.mpr
      ((hdiam j (label z j) (hlj ▸ w.property j) (z.property j)).trans (hk j (le_max_right _ _))))
    have hwB : label w ∈ B := hmB (PiNat.mem_cylinder_iff.mpr fun i hi ↦
      (PiNat.mem_cylinder_iff.mp hw i (hi.trans_le ((le_max_left m k).trans (Nat.le_succ j)))).trans
        (PiNat.mem_cylinder_iff.mp hzm i hi))
    exact hHG ▸ hAB (show w.val ∈ A ×ˢ B from ⟨hwA, hwB⟩)
  have hbase : IsTopologicalBasis {G : Set R | ∃ s m, G = C s m} :=
    isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨s, m, rfl⟩; exact hCo s m)
      (fun z G hz hGo ↦ by
        obtain ⟨m, hm⟩ := hCn z G hz hGo
        exact ⟨C (label z) m, ⟨_, _, rfl⟩, PiNat.self_mem_cylinder _ _, hm⟩)
  have hRzero : ZeroDimensionalSpace R := .of_isTopologicalBasis
    (by rintro _ ⟨s, m, rfl⟩; exact ⟨hCc s m, hCo s m⟩) hbase
  have himage (s : ℕ → I) (m : ℕ) : q '' C s m = ⋂ i : Fin m, U i (s i) := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      apply mem_iInter.mpr
      intro i
      exact (PiNat.mem_cylinder_iff.mp hz i i.isLt) ▸ z.property i
    · intro hy
      let s' (n : ℕ) := if n < m then s n else (hcov n y).choose
      have hs' (n : ℕ) : y ∈ U n (s' n) := by
        by_cases hn : n < m
        · simpa only [s', ite_eq_left hn] using mem_iInter.mp hy ⟨n, hn⟩
        · simpa only [s', ite_eq_right hn] using (hcov n y).choose_spec
      exact ⟨⟨(y, s'), hs'⟩, PiNat.mem_cylinder_iff.mpr fun i hi ↦ ite_eq_left hi, rfl⟩
  have hqOpen : IsOpenMap q := hbase.isOpenMap_iff.mpr (by
    rintro _ ⟨s, m, rfl⟩
    rw [himage]
    exact isOpen_iInter_of_finite fun i ↦ hUo i (s i))
  have hqSurj : Surjective q := fun y ↦
    ⟨⟨(y, fun n ↦ (hcov n y).choose), fun n ↦ (hcov n y).choose_spec⟩, rfl⟩
  have hRnlc : NowhereLocallyCompactSpace R := by
    refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
    obtain ⟨m, hm⟩ := hCn z (interior K) hz isOpen_interior
    let V := C (label z) m
    obtain ⟨y, hyV, hyT⟩ := (dense_compl_marked hTd).inter_open_nonempty _
      (hqOpen _ (hCo _ _)) ⟨q z, z, PiNat.self_mem_cylinder _ _, rfl⟩
    obtain ⟨w, hwV, rfl⟩ := hyV
    obtain ⟨k, hk⟩ := hoff m hyT
    let F := V ∩ q ⁻¹' {q w}
    have hF : IsClosed F := (hCc _ _).inter (isClosed_singleton.preimage hq)
    have hFk : IsCompact F :=
      hK.of_isClosed_subset hF (inter_subset_left.trans (hm.trans interior_subset))
    let ev (v : R) := label v m
    have hfin : (ev '' F).Finite :=
      (hFk.image ((continuous_apply m).comp hlabel)).finite_of_discrete
    have hall : range (fun j : ℕ ↦ (Sum.inr (k, j) : I)) ⊆ ev '' F := by
      rintro _ ⟨j, rfl⟩
      let s' := update (label w) m (.inr (k, j))
      have hs' (n : ℕ) : q w ∈ U n (s' n) := by
        by_cases hn : n = m
        · subst n
          simpa only [s', update_self] using hk j
        · simpa only [s', update_of_ne hn] using w.property n
      refine ⟨⟨(q w, s'), hs'⟩, ⟨?_, rfl⟩, update_self _ _ _⟩
      apply PiNat.mem_cylinder_iff.mpr
      intro n hn
      exact (update_of_ne hn.ne _ _).trans (PiNat.mem_cylinder_iff.mp hwV n hn)
    exact (infinite_range_of_injective
      (show Injective (fun j : ℕ ↦ (Sum.inr (k, j) : I)) from
        fun i j h ↦ congrArg Prod.snd (Sum.inr.inj h))).not_finite (hfin.subset hall)
  refine ⟨R, inferInstance, hRpol, hRzero, hRnlc, q, hq, hqOpen, hqSurj, ?_⟩
  intro y hy r hr s hs
  apply Subtype.ext
  refine Prod.ext (hr.trans hs.symm) (funext fun n ↦ ?_)
  exact (huniq n hy (hr ▸ r.property n)).trans (huniq n hy (hs ▸ s.property n)).symm

end TopologyByExample.Conj5Bridge
