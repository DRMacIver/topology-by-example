/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.LowerPolish
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.PlaneGrid
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.PlanePartition
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Charalambous's space and its lower bounds

We define `CSpace data`: the set `A = ℂ \ Cgrid` with the subspace topology of
`tauJ data univ`, the space of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76, Section 4, and prove its lower bounds:

* `false_of_partition` (general form of the paper's Proposition 3): there are no disjoint open
  sets `U₁ ⊇ A ∩ B(c, r₁)` and `U₂ ⊇ A \ B̄(c, r₂)` whose complement is zero-dimensional;
* `not_largeInductiveDimLe_one`, `not_smallInductiveDimLe_one`, `not_coveringDimLe_zero`;
* `isCosmicSpace_CSpace`.

Proof of `false_of_partition` (following the paper): let `V i` be the complement of the
`tauJ`-closure of `A \ U i`, a `tauJ`-open set with trace `U i` on `A`. The euclidean interiors of
`V 1` and `V 2` are disjoint, since their intersection is a euclidean open subset of the
countable set `Cgrid`. Their complement `M` is a compact partition between two concentric
circles, so it contains a proper continuum, which is some `K α`. Now `M ∩ A` lies in the union
of the complement of `U 1 ∪ U 2` and the countable set of points of `V i` outside its interior
(the countable reduction), which is zero-dimensional by the countable sum theorem; hence so is
`E α ⊆ M ∩ A`, and being Lindelöf it has `Ind ≤ 0`, contradicting Lemma 5. The step "`M`
contains a proper continuum" is proved in `PlanePartition` by our own argument, without
Janiszewski's theorem. For `ind`, we work at a point of `A \ P`, where the neighbourhoods are
euclidean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- A subspace of a zero-dimensional space is zero-dimensional. -/
theorem zeroDimensionalSpace_subtype {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
    (s : Set X) : ZeroDimensionalSpace s := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (IsInducing.subtypeVal.isTopologicalBasis isTopologicalBasis_isClopen)
  rintro _ ⟨u, hu, rfl⟩
  exact hu.preimage continuous_subtypeVal

/-- A countable subset of the plane has empty interior. -/
theorem interior_eq_empty_of_countable {s : Set ℂ} (hs : s.Countable) : interior s = ∅ :=
  interior_eq_empty_iff_dense_compl.2 (hs.dense_compl ℂ)

/-- There is a point of `A` off all rational circles. -/
theorem exists_mem_A_notMem_P : ∃ x, x ∈ A ∧ x ∉ P := by
  let f : RatCircleIdx ⊕ (ℚ × ℚ) → Set ℂ := fun i ↦ match i with
    | .inl c => ratCircle c
    | .inr pq => {((x₀ + pq.1 : ℝ) : ℂ) + ((y₀ + pq.2 : ℝ) : ℂ) * Complex.I}
  have hcl : ∀ i, IsClosed (f i) := by
    rintro (c | pq)
    · exact isClosed_sphere
    · exact isClosed_singleton
  have hne : (⋃ i, f i) ≠ univ := by
    intro h
    obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hcl h
    rcases i with c | pq
    · have : interior (ratCircle c) = ∅ := interior_sphere _ c.radius_pos.ne'
      exact hi.ne_empty this
    · exact hi.ne_empty (interior_singleton _)
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).1 hne
  refine ⟨z, fun hzC ↦ ?_, fun hzP ↦ ?_⟩
  · obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hzC
    exact hz (mem_iUnion.2 ⟨.inr (p, q), rfl⟩)
  · obtain ⟨c, hc⟩ := mem_iUnion.1 hzP
    exact hz (mem_iUnion.2 ⟨.inl c, hc⟩)

variable {ι : Type} {K : ι → Set ℂ} {a : ι → ℕ → ℕ}

/-- **Charalambous's space**: the set `A = ℂ \ Cgrid` with the subspace topology of
`tauJ data univ`. -/
abbrev CSpace (data : ∀ α, ThmOneData (K α) Cgrid (a α)) : Type :=
  {z : TauSp data univ // z ∈ A}

variable (data : ∀ α, ThmOneData (K α) Cgrid (a α))

/-- The point of the plane underlying a point of `CSpace data`. -/
def CSpace.toC (z : CSpace data) : ℂ := z.val

/-- The identity map from `TauSp data J` to the euclidean plane. -/
def TauSp.toC {J : Set ι} (z : TauSp data J) : ℂ := z

/-- The identity map from `TauSp data J` to the euclidean plane is continuous. -/
theorem continuous_TauSp_toC (J : Set ι) : Continuous (TauSp.toC data (J := J)) :=
  continuous_def.2 fun s hs ↦ TopologicalSpace.le_def.1 (tauJ_le data J) s hs

/-- The underlying point depends continuously (for the euclidean topology) on a point of
`CSpace data`. -/
theorem continuous_CSpace_toC : Continuous (CSpace.toC data) :=
  (continuous_TauSp_toC data univ).comp continuous_subtypeVal

/-- **`CSpace data` is cosmic.** -/
theorem isCosmicSpace_CSpace : IsCosmicSpace (CSpace data) :=
  isCosmicSpace_subspace (isCosmicSpace_tauJ data univ) _

/-- The largest `tauJ data univ`-open subset of the plane whose trace on `A` is `U` (for open
`U`): the complement of the closure of `A \ U`. -/
def Vset (U : Set (CSpace data)) : Set ℂ :=
  (@closure (TauSp data univ) _ (A \ Subtype.val '' U))ᶜ

/-- `Vset data U` is `tauJ data univ`-open. -/
theorem isOpen_Vset (U : Set (CSpace data)) : IsOpen[tauJ data univ] (Vset data U) :=
  (@isClosed_closure (TauSp data univ) _ _).isOpen_compl

/-- Points of an open `U` lie in `Vset data U`. -/
theorem mem_Vset_of_mem {U : Set (CSpace data)} (hU : IsOpen U) {z : CSpace data} (hz : z ∈ U) :
    CSpace.toC data z ∈ Vset data U := by
  intro hcl
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  have hzO : z.val ∈ O := by
    have : z ∈ Subtype.val ⁻¹' O := hOU ▸ hz
    exact this
  obtain ⟨w, hwO, hwA, hwU⟩ := (@mem_closure_iff (TauSp data univ) _ _ _).1 hcl O hO hzO
  apply hwU
  refine ⟨⟨w, hwA⟩, ?_, rfl⟩
  rw [← hOU]
  exact hwO

/-- Points of `A` in `Vset data U` lie in `U`. -/
theorem mem_of_mem_Vset {U : Set (CSpace data)} {z : CSpace data}
    (hz : CSpace.toC data z ∈ Vset data U) : z ∈ U := by
  by_contra hzU
  refine hz (@subset_closure (TauSp data univ) _ _ _ ⟨z.property, ?_⟩)
  rintro ⟨w, hw, hwz⟩
  exact hzU (Subtype.val_injective hwz ▸ hw)

/-- A euclidean open set whose trace on `A` lies in `U` lies in `Vset data U`. -/
theorem subset_Vset {U : Set (CSpace data)} {G : Set ℂ} (hG : IsOpen G)
    (hGU : ∀ z : CSpace data, CSpace.toC data z ∈ G → z ∈ U) : G ⊆ Vset data U := by
  intro z hzG hcl
  obtain ⟨w, hwG, hwA, hwU⟩ := (@mem_closure_iff (TauSp data univ) _ _ _).1 hcl G
    (isOpen_tauJ_of_isOpen data univ hG) hzG
  exact hwU ⟨⟨w, hwA⟩, hGU ⟨w, hwA⟩ hwG, rfl⟩

/-- **L7 (Proposition 3, general form).** There are no disjoint open sets `U₁ ⊇ A ∩ B(c, r₁)`
and `U₂ ⊇ A \ B̄(c, r₂)` of `CSpace data` whose complement is zero-dimensional. -/
theorem false_of_partition (hF : FamilyHyp K a) {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁)
    (hr : r₁ < r₂) {U₁ U₂ : Set (CSpace data)} (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂)
    (hdisj : Disjoint U₁ U₂) (h₁ : {z | CSpace.toC data z ∈ ball c r₁} ⊆ U₁)
    (h₂ : {z | CSpace.toC data z ∉ closedBall c r₂} ⊆ U₂)
    (hL : ZeroDimensionalSpace ((U₁ ∪ U₂)ᶜ : Set (CSpace data))) : False := by
  classical
  let Ast : Set (TauSp data univ) := A
  let V := Vset data
  have hVo := isOpen_Vset data
  have hVmem : ∀ U : Set (CSpace data), IsOpen U → ∀ z : CSpace data, z ∈ U →
      CSpace.toC data z ∈ V U := fun _ hU _ hz ↦ mem_Vset_of_mem data hU hz
  have hVA : ∀ U : Set (CSpace data), ∀ z : CSpace data, CSpace.toC data z ∈ V U → z ∈ U :=
    fun _ _ hz ↦ mem_of_mem_Vset data hz
  have hVsub : ∀ U : Set (CSpace data), ∀ G : Set ℂ, IsOpen G →
      (∀ z : CSpace data, CSpace.toC data z ∈ G → z ∈ U) → G ⊆ V U :=
    fun _ _ hG hGU ↦ subset_Vset data hG hGU
  let W₁ : Set ℂ := interior (V U₁)
  let W₂ : Set ℂ := interior (V U₂)
  have hW : Disjoint W₁ W₂ := by
    have hsub : W₁ ∩ W₂ ⊆ Cgrid := by
      intro z ⟨hz1, hz2⟩
      by_contra hzA
      have h1 := hVA U₁ ⟨z, hzA⟩ (interior_subset hz1)
      have h2 := hVA U₂ ⟨z, hzA⟩ (interior_subset hz2)
      exact disjoint_left.1 hdisj h1 h2
    have : W₁ ∩ W₂ ⊆ interior Cgrid :=
      interior_maximal hsub (isOpen_interior.inter isOpen_interior)
    rw [interior_eq_empty_of_countable Cgrid_countable] at this
    exact disjoint_iff_inter_eq_empty.2 (subset_empty_iff.1 this)
  have hW₁ : ball c r₁ ⊆ W₁ := interior_maximal (hVsub U₁ _ isOpen_ball fun z hz ↦ h₁ hz)
    isOpen_ball
  have hW₂ : (closedBall c r₂)ᶜ ⊆ W₂ :=
    interior_maximal (hVsub U₂ _ isClosed_closedBall.isOpen_compl fun z hz ↦ h₂ hz)
      isClosed_closedBall.isOpen_compl
  obtain ⟨K₀, hK₀M, hK₀c, hK₀conn, hK₀nt⟩ := exists_continuum_of_partition (M := (W₁ ∪ W₂)ᶜ)
    hr₁ hr isOpen_interior isOpen_interior hW hW₁ hW₂ (compl_compl _).symm
  obtain ⟨α, hα⟩ := hF.surj K₀ hK₀c hK₀conn hK₀nt
  -- the countable exceptional set
  let N : Set ℂ := (V U₁ \ W₁) ∪ (V U₂ \ W₂)
  have hNc : N.Countable :=
    (countable_diff_interior_tauJ data (hVo U₁)).union (countable_diff_interior_tauJ data (hVo U₂))
  -- the zero-dimensional subspace `Y` of `CSpace data`
  let L : Set (CSpace data) := (U₁ ∪ U₂)ᶜ
  let Nset : Set (CSpace data) := Subtype.val ⁻¹' N
  have hNsetc : Nset.Countable := hNc.preimage Subtype.val_injective
  let Y : Set (CSpace data) := L ∪ Nset
  have hcos : IsCosmicSpace Y := isCosmicSpace_subspace (isCosmicSpace_CSpace data) Y
  have : LindelofSpace Y := lindelofSpace_of_isCosmicSpace hcos
  have hLc : IsClosed L := (hU₁.union hU₂).isClosed_compl
  have : Countable Nset := hNsetc.to_subtype
  let F : Option Nset → Set Y := fun i ↦ match i with
    | none => Subtype.val ⁻¹' L
    | some n => {y | y.val = n.val}
  have hYzero : ZeroDimensionalSpace Y := by
    refine zeroDimensionalSpace_of_iUnion_closed_countable F ?_ ?_ ?_
    · rintro (_ | n)
      · exact hLc.preimage continuous_subtypeVal
      · exact isClosed_singleton.preimage continuous_subtypeVal
    · refine eq_univ_of_forall fun y ↦ ?_
      rcases y.property with hy | hy
      · exact mem_iUnion.2 ⟨none, hy⟩
      · exact mem_iUnion.2 ⟨some ⟨y.val, hy⟩, rfl⟩
    · rintro (_ | n)
      · rw [zeroDimensionalSpace_subspace_iff]
        have : (Subtype.val '' (Subtype.val ⁻¹' L : Set Y) : Set (CSpace data)) = L := by
          rw [Subtype.image_preimage_coe]
          exact inter_eq_right.2 subset_union_left
        change ZeroDimensionalSpace
          (Subtype.val '' (Subtype.val ⁻¹' L : Set Y) : Set (CSpace data))
        rw [this]
        exact hL
      · refine zeroDimensionalSpace_of_countable_set (Set.Subsingleton.countable ?_)
        intro y hy y' hy'
        exact Subtype.val_injective (hy.trans hy'.symm)
  -- `E α` lies in `Y`
  let Est : Set (TauSp data univ) := (data α).E
  let E' : Set (CSpace data) := Subtype.val ⁻¹' Est
  have hEA : ((data α).E : Set ℂ) ⊆ A := fun z hz hzC ↦
    disjoint_left.1 (data α).E_disjoint hz hzC
  have hE'Y : E' ⊆ Y := by
    intro z hz
    have hzM : z.val ∈ (W₁ ∪ W₂)ᶜ := hK₀M (hα ▸ (data α).E_subset hz)
    by_cases hzU : z ∈ U₁ ∪ U₂
    · right
      rcases hzU with hz1 | hz2
      · exact Or.inl ⟨hVmem U₁ hU₁ z hz1, fun h ↦ hzM (Or.inl h)⟩
      · exact Or.inr ⟨hVmem U₂ hU₂ z hz2, fun h ↦ hzM (Or.inr h)⟩
    · exact Or.inl hzU
  have hE'zero : ZeroDimensionalSpace E' := by
    have h := zeroDimensionalSpace_subtype (Subtype.val ⁻¹' E' : Set Y)
    rw [zeroDimensionalSpace_subspace_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hE'Y] at h
    exact h
  have hEzero : ZeroDimensionalSpace Est := by
    have h := (zeroDimensionalSpace_subspace_iff Ast E').1 hE'zero
    have heq : (Subtype.val '' E' : Set (TauSp data univ)) = Est := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact hw
      · intro hz
        exact ⟨⟨z, hEA hz⟩, hz, rfl⟩
    exact heq ▸ h
  have : LindelofSpace Est :=
    lindelofSpace_of_isCosmicSpace (isCosmicSpace_subspace (isCosmicSpace_tauJ data univ) Est)
  exact not_largeInductiveDimLe_zero_E data hF α (largeInductiveDimLe_zero_of_lindelof (X := Est))

/-- A form of Proposition 3 for a single open set: no open `V` with `A ∩ B(c, r₁) ⊆ V` and
closure inside `B̄(c, r₂)` has a zero-dimensional frontier. -/
theorem false_of_frontier (hF : FamilyHyp K a) {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁)
    (hr : r₁ < r₂) {V : Set (CSpace data)} (hV : IsOpen V)
    (h₁ : {z | CSpace.toC data z ∈ ball c r₁} ⊆ V)
    (h₂ : closure V ⊆ {z | CSpace.toC data z ∈ closedBall c r₂})
    (hfr : ZeroDimensionalSpace (frontier V)) : False := by
  have heq : (V ∪ (closure V)ᶜ)ᶜ = frontier V := by
    rw [compl_union, compl_compl, frontier, hV.interior_eq, sdiff_eq, inter_comm]
  refine false_of_partition data hF hr₁ hr hV isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) h₁ (fun z hz hzc ↦ hz (h₂ hzc)) ?_
  rw [heq]
  exact hfr

/-- **`Ind (CSpace data) > 1`.** -/
theorem not_largeInductiveDimLe_one (hF : FamilyHyp K a) :
    ¬ LargeInductiveDimLe 1 (CSpace data) := by
  intro h
  have hct := continuous_CSpace_toC data
  obtain ⟨V, hV, hFV, hVU, hfr⟩ := h {z | CSpace.toC data z ∈ closedBall (0 : ℂ) 1}
    {z | CSpace.toC data z ∈ ball (0 : ℂ) 2} (isClosed_closedBall.preimage hct)
    (isOpen_ball.preimage hct) (fun z hz ↦ closedBall_subset_ball (by norm_num) hz)
  have hfr0 : ZeroDimensionalSpace (frontier V) :=
    zeroDimensionalSpace_of_largeInductiveDimLe_zero hfr
  refine false_of_frontier data hF (c := 0) one_pos (by norm_num : (1 : ℝ) < 2) hV
    (fun z hz ↦ hFV (ball_subset_closedBall hz)) ?_ hfr0
  exact closure_minimal (hVU.trans fun z hz ↦ ball_subset_closedBall hz)
    (isClosed_closedBall.preimage hct)

/-- **`ind (CSpace data) > 1`**, witnessed at a point of `A \ P`. -/
theorem not_smallInductiveDimLe_one (hF : FamilyHyp K a) :
    ¬ SmallInductiveDimLe 1 (CSpace data) := by
  intro h
  have hct := continuous_CSpace_toC data
  obtain ⟨x, hxA, hxP⟩ := exists_mem_A_notMem_P
  let p : CSpace data := ⟨x, hxA⟩
  obtain ⟨V, hV, hpV, hVU, hfr⟩ := h p {z | CSpace.toC data z ∈ ball x 1}
    (isOpen_ball.preimage hct) (mem_ball_self one_pos)
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hV
  have hxO : x ∈ O := by
    have : p ∈ Subtype.val ⁻¹' O := hOV ▸ hpV
    exact this
  have hxD : x ∉ ⋃ α ∈ (univ : Set ι), (data α).D := fun hx ↦ by
    obtain ⟨α, -, hα⟩ := mem_iUnion₂.1 hx
    exact hxP ((data α).D_subset hα).2
  have hOn : O ∈ 𝓝 x := by
    rw [← nhds_tauJ_eq_of_notMem data hxD]
    exact @IsOpen.mem_nhds ℂ (tauJ data univ) _ _ hO hxO
  obtain ⟨r, hr, hrO⟩ := Metric.mem_nhds_iff.1 hOn
  have hfr0 : ZeroDimensionalSpace (frontier V) := smallInductiveDimLe_zero_iff.1 hfr
  refine false_of_frontier data hF (c := x) (r₁ := min r (1 / 2)) (r₂ := 1)
    (lt_min hr (by norm_num)) ((min_le_right _ _).trans_lt (by norm_num)) hV ?_ ?_ hfr0
  · intro z hz
    rw [← hOV]
    exact hrO (ball_subset_ball (min_le_left _ _) hz)
  · exact closure_minimal (hVU.trans fun z hz ↦ ball_subset_closedBall hz)
      (isClosed_closedBall.preimage hct)

/-- **`dim (CSpace data) > 0`.** -/
theorem not_coveringDimLe_zero (hF : FamilyHyp K a) :
    ¬ OpenProblems.CoveringDimLe 0 (CSpace data) := fun h ↦
  not_largeInductiveDimLe_one data hF
    (largeInductiveDimLe_mono (largeInductiveDimLe_zero_of_coveringDimLe_zero h) zero_le_one)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
