/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Defs

/-!
# The doubled Charatonik spiral continuum: basic facts

We show that the space `X` of `KelleySpiral.Defs` is a metric continuum and record the elementary
facts about it used later: which parametrized curves lie in `X`, the isometric involution `τ` of `X`
exchanging the two copies, and a description of the points of `X` near the circle `R` and in the
lower half of `X`.

* Closedness: the first copy `Y` is the band `|s| ≤ 1` minus an open set (for `s > 0` the points
  with `θ ≠ 1/s` and `1/s` not a natural number, for `s < 0` the points with `θ ≠ -1/s`); `Λ` is
  closed and the second copy is the preimage of `Y` under the continuous map `τ`. Being closed
  and bounded in `𝕋 × ℝ`, `X` is compact.
* Connectedness: each spiral is connected and has the circle `R` in its closure (the points at
  parameter `t + m`, `m → ∞`, tend to the point of `R` at angle `t`); the circle `R_n` meets the
  outer spiral at `q_n`, `Λ` meets it at `q_1`, and the second copy is the image of the first
  under `τ`.

This is the routine verification, stated in passing in the papers cited in `KelleySpiral.Defs`,
that the example is a continuum; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Basic

/-- A natural number is zero on the unit circle `ℝ/ℤ`. -/
theorem natCast_coe (n : ℕ) : ((n : ℝ) : UnitAddCircle) = 0 := by
  have : ((n : ℝ) : UnitAddCircle) = ((n • (1 : ℝ) : ℝ) : UnitAddCircle) := by simp
  rw [this, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]

/-- The real number `1` is zero on the unit circle `ℝ/ℤ`. -/
theorem one_coe : ((1 : ℝ) : UnitAddCircle) = 0 := AddCircle.coe_period 1

end Basic

open Basic

/-- The outer spiral lies in `X`. -/
theorem outer_mem {φ : ℝ} (h : 1 ≤ φ) : outer φ ∈ XSet := by
  have hφ : 0 < φ := by linarith
  refine Or.inl (Or.inr (Or.inl ⟨show 0 < 1 / φ by positivity, ?_, Or.inl ?_⟩))
  · simp only [outer]; exact (div_le_one hφ).2 h
  · simp [outer]

/-- The inner spiral lies in `X`. -/
theorem inner_mem {φ : ℝ} (h : 1 ≤ φ) : inner φ ∈ XSet := by
  have hφ : 0 < φ := by linarith
  refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩))
  · simp only [inner, neg_div]
    exact neg_le_neg ((div_le_one hφ).2 h)
  · change -1 / φ < 0
    rw [neg_div, neg_neg_iff_pos]; positivity
  · simp [inner, neg_div]

/-- The limit circle `R = {s = 0}` lies in `X`. -/
theorem circ_zero_mem (φ : ℝ) : circ 0 φ ∈ XSet := Or.inl (Or.inl rfl)

/-- The circles `R_n = {s = 1/n}` lie in `X`. -/
theorem circ_inv_nat_mem {n : ℕ} (hn : 1 ≤ n) (φ : ℝ) : circ (1 / n) φ ∈ XSet := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) < n := by linarith
  refine Or.inl (Or.inr (Or.inl ⟨show (0 : ℝ) < 1 / n by positivity, ?_,
    Or.inr ⟨n, by simp [circ]⟩⟩))
  simp only [circ]; exact (div_le_one h0).2 hn'

/-- The joining segment `Λ` lies in `X`. -/
theorem lam_mem {s : ℝ} (h1 : 1 ≤ s) (h3 : s ≤ 3) : ((0 : UnitAddCircle), s) ∈ XSet :=
  Or.inr (Or.inl ⟨rfl, h1, h3⟩)

/-- `τ` is an involution. -/
theorem tau_tau (p : E) : tau (tau p) = p := by simp [tau]

/-- `τ` maps `X` into itself. -/
theorem tau_mem {p : E} (hp : p ∈ XSet) : tau p ∈ XSet := by
  rcases hp with h | ⟨h1, h2, h3⟩ | h
  · exact Or.inr (Or.inr (by rwa [tau_tau]))
  · exact Or.inr (Or.inl ⟨h1, by simp [tau]; linarith, by simp [tau]; linarith⟩)
  · exact Or.inl h

/-- `τ` is an isometry of the cylinder. -/
theorem isometry_tau : Isometry tau := by
  refine Isometry.of_dist_eq fun p q => ?_
  simp only [tau, Prod.dist_eq, Real.dist_eq]
  congr 1
  rw [← abs_neg]; ring_nf

/-- τ restricted to X, an isometric involution. -/
def tauX : X ≃ᵢ X where
  toFun p := ⟨tau p.val, tau_mem p.property⟩
  invFun p := ⟨tau p.val, tau_mem p.property⟩
  left_inv p := Subtype.ext (tau_tau p.val)
  right_inv p := Subtype.ext (tau_tau p.val)
  isometry_toFun := fun p q => by
    simp only [Subtype.edist_mk_mk]; exact isometry_tau.edist_eq _ _

/-- The underlying point of `τ p`. -/
@[simp] theorem tauX_val (p : X) : (tauX p).val = tau p.val := rfl

/-- `τ` reflects the radial coordinate in `s = 2`. -/
@[simp] theorem sc_tauX (p : X) : sc (tauX p) = 4 - sc p := rfl

/-- `τ` preserves the angular coordinate. -/
@[simp] theorem ang_tauX (p : X) : ang (tauX p) = ang p := rfl

/-- The first copy lies in the band `|s| ≤ 1`. -/
theorem abs_sc_le_of_inY {p : E} (h : InY p) : |p.2| ≤ 1 := by
  rcases h with h | ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩
  · simp [h]
  · rw [abs_of_pos h0]; exact h1
  · rw [abs_of_neg h1]; linarith

namespace Basic

/-- The open set removed from the band `|s| ≤ 1` to obtain the first copy. -/
def YGap : Set E :=
  {p | 0 < p.2 ∧ p.1 ≠ ((1 / p.2 : ℝ) : UnitAddCircle) ∧ 1 / p.2 ∉ range ((↑) : ℕ → ℝ)} ∪
    {p | p.2 < 0 ∧ p.1 ≠ ((-1 / p.2 : ℝ) : UnitAddCircle)}

/-- The removed set is open. -/
theorem isOpen_YGap : IsOpen YGap := by
  have hdiag : IsOpen {q : UnitAddCircle × UnitAddCircle | q.1 ≠ q.2} :=
    isClosed_diagonal.isOpen_compl
  have hpos : IsOpen {p : E | 0 < p.2} := isOpen_lt continuous_const continuous_snd
  have hneg : IsOpen {p : E | p.2 < 0} := isOpen_lt continuous_snd continuous_const
  have hinv : ContinuousOn (fun p : E => 1 / p.2) {p : E | 0 < p.2} :=
    continuousOn_const.div continuous_snd.continuousOn fun p hp => (ne_of_gt hp)
  have hinv' : ContinuousOn (fun p : E => -1 / p.2) {p : E | p.2 < 0} :=
    continuousOn_const.div continuous_snd.continuousOn fun p hp => (ne_of_lt hp)
  have h1 := ContinuousOn.isOpen_inter_preimage
    (continuous_fst.continuousOn.prodMk ((AddCircle.continuous_mk' 1).comp_continuousOn hinv))
    hpos hdiag
  have h2 := ContinuousOn.isOpen_inter_preimage hinv hpos
    Nat.isClosedEmbedding_coe_real.isClosed_range.isOpen_compl
  have h3 := ContinuousOn.isOpen_inter_preimage
    (continuous_fst.continuousOn.prodMk ((AddCircle.continuous_mk' 1).comp_continuousOn hinv'))
    hneg hdiag
  convert (h1.inter h2).union h3 using 1
  ext p
  simp only [YGap, mem_union, mem_inter_iff, mem_preimage, mem_compl_iff, mem_ofPred_eq]
  tauto

/-- The first copy is the band `|s| ≤ 1` minus the open set `YGap`. -/
theorem setOf_inY_eq : {p : E | InY p} = {p : E | |p.2| ≤ 1} \ YGap := by
  ext ⟨θ, s⟩
  change InY (θ, s) ↔ |s| ≤ 1 ∧ ¬ ((0 < s ∧ θ ≠ ((1 / s : ℝ) : UnitAddCircle) ∧
    1 / s ∉ range ((↑) : ℕ → ℝ)) ∨ (s < 0 ∧ θ ≠ ((-1 / s : ℝ) : UnitAddCircle)))
  unfold InY
  dsimp only
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · rw [abs_of_neg hs]
    constructor
    · rintro (h | ⟨h, -⟩ | ⟨h1, -, h2⟩)
      · exact absurd h hs.ne
      · linarith
      · refine ⟨by linarith, ?_⟩
        rintro (⟨h, -⟩ | ⟨-, h⟩)
        · linarith
        · exact h h2
    · rintro ⟨h1, h2⟩
      refine Or.inr (Or.inr ⟨by linarith, hs, ?_⟩)
      by_contra h
      exact h2 (Or.inr ⟨hs, h⟩)
  · simp
  · rw [abs_of_pos hs]
    constructor
    · rintro (h | ⟨-, h1, h2⟩ | ⟨-, h, -⟩)
      · exact absurd h hs.ne'
      · refine ⟨h1, ?_⟩
        rintro (⟨-, h3, h4⟩ | ⟨h, -⟩)
        · rcases h2 with h2 | ⟨n, hn⟩
          · exact h3 h2
          · exact h4 ⟨n, hn.symm⟩
        · linarith
      · linarith
    · rintro ⟨h1, h2⟩
      refine Or.inr (Or.inl ⟨hs, h1, ?_⟩)
      by_contra h
      push Not at h
      exact h2 (Or.inl ⟨hs, h.1, fun ⟨n, hn⟩ => h.2 n hn.symm⟩)

/-- The first copy is closed in the cylinder. -/
theorem isClosed_setOf_inY : IsClosed {p : E | InY p} := by
  rw [setOf_inY_eq]
  exact (isClosed_le (continuous_abs.comp continuous_snd) continuous_const).sdiff isOpen_YGap

/-- `τ` is continuous. -/
theorem continuous_tau : Continuous tau := isometry_tau.continuous

end Basic

/-- `X` is closed in the cylinder. -/
theorem isClosed_XSet : IsClosed XSet := by
  change IsClosed ({p : E | InY p} ∪ ({p | InLam p} ∪ tau ⁻¹' {p | InY p}))
  refine isClosed_setOf_inY.union (IsClosed.union ?_ (isClosed_setOf_inY.preimage continuous_tau))
  have : {p : E | InLam p} = Prod.fst ⁻¹' {0} ∩ {p : E | 1 ≤ p.2} ∩ {p : E | p.2 ≤ 3} := by
    ext p
    simp only [InLam, mem_inter_iff, mem_preimage, mem_singleton_iff, mem_ofPred_eq, and_assoc]
  rw [this]
  exact ((isClosed_singleton.preimage continuous_fst).inter
    (isClosed_le continuous_const continuous_snd)).inter
    (isClosed_le continuous_snd continuous_const)

namespace Basic

/-- `X` lies in the band `-1 ≤ s ≤ 5`. -/
theorem XSet_subset : XSet ⊆ univ ×ˢ Icc (-1 : ℝ) 5 := by
  rintro p (h | ⟨-, h1, h3⟩ | h)
  · have := abs_le.1 (abs_sc_le_of_inY h)
    exact ⟨trivial, by linarith, by linarith⟩
  · exact ⟨trivial, by linarith, by linarith⟩
  · have := abs_le.1 (abs_sc_le_of_inY h)
    simp only [tau] at this
    exact ⟨trivial, by linarith, by linarith⟩

end Basic

/-- `X` is compact. -/
theorem isCompact_XSet : IsCompact XSet :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset isClosed_XSet XSet_subset

instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XSet

namespace Basic

/-- Shifting the outer spiral parameter by a whole number of turns. -/
theorem outer_eq_add_nat (t : ℝ) (m : ℕ) : outer (t + m) = ((t : UnitAddCircle), 1 / (t + m)) := by
  simp [outer, natCast_coe]

/-- Shifting the inner spiral parameter by a whole number of turns. -/
theorem inner_eq_add_nat (t : ℝ) (m : ℕ) :
    inner (t + m) = ((t : UnitAddCircle), -(1 / (t + m))) := by
  simp [inner, natCast_coe, neg_div]

/-- `t + m → ∞` as `m → ∞`. -/
theorem tendsto_add_nat (t : ℝ) : Tendsto (fun m : ℕ => t + (m : ℝ)) atTop atTop :=
  tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop

/-- `1 / (t + m) → 0` as `m → ∞`. -/
theorem tendsto_inv_add_nat (t : ℝ) : Tendsto (fun m : ℕ => 1 / (t + (m : ℝ))) atTop (𝓝 0) := by
  simp only [one_div]; exact tendsto_inv_atTop_zero.comp (tendsto_add_nat t)

/-- `φ ↦ 1 / φ` is continuous on `[1, ∞)`. -/
theorem continuousOn_coe_div : ContinuousOn (fun φ : ℝ => 1 / φ) (Ici 1) :=
  continuousOn_const.div continuousOn_id fun x hx => by
    simp only [mem_Ici] at hx; linarith

/-- The parametrization of the outer spiral is continuous. -/
theorem continuousOn_outer : ContinuousOn outer (Ici 1) :=
  (AddCircle.continuous_mk' 1).continuousOn.prodMk continuousOn_coe_div

/-- The parametrization of the inner spiral is continuous. -/
theorem continuousOn_inner : ContinuousOn inner (Ici 1) := by
  have : inner = fun φ : ℝ => ((φ : UnitAddCircle), -(1 / φ)) := by
    ext φ <;> simp [inner, neg_div]
  rw [this]
  exact (AddCircle.continuous_mk' 1).continuousOn.prodMk continuousOn_coe_div.neg

/-- The circle `R` lies in the closure of the outer spiral. -/
theorem range_circ_zero_subset_closure_outer : range (circ 0) ⊆ closure (outer '' Ici 1) := by
  rintro _ ⟨t, rfl⟩
  have ht : Tendsto (fun m : ℕ => outer (t + m)) atTop (𝓝 (circ 0 t)) := by
    simp only [outer_eq_add_nat]
    exact tendsto_const_nhds.prodMk_nhds (tendsto_inv_add_nat t)
  refine mem_closure_of_tendsto ht ?_
  · filter_upwards [(tendsto_add_nat t).eventually (eventually_ge_atTop 1)] with m hm
    exact mem_image_of_mem _ hm

/-- The circle `R` lies in the closure of the inner spiral. -/
theorem range_circ_zero_subset_closure_inner : range (circ 0) ⊆ closure (inner '' Ici 1) := by
  rintro _ ⟨t, rfl⟩
  have ht : Tendsto (fun m : ℕ => inner (t + m)) atTop (𝓝 (circ 0 t)) := by
    simp only [inner_eq_add_nat]
    have := (tendsto_inv_add_nat t).neg
    rw [neg_zero] at this
    exact tendsto_const_nhds.prodMk_nhds this
  refine mem_closure_of_tendsto ht ?_
  · filter_upwards [(tendsto_add_nat t).eventually (eventually_ge_atTop 1)] with m hm
    exact mem_image_of_mem _ hm

/-- The joining segment as a set. -/
def lamSet : Set E := (fun s : ℝ => ((0 : UnitAddCircle), s)) '' Icc 1 3

/-- The two spirals, the circle `R` and the segment `Λ`. -/
def coreSet : Set E := (outer '' Ici 1 ∪ range (circ 0)) ∪ (inner '' Ici 1 ∪ range (circ 0)) ∪
  lamSet

/-- The first copy together with `Λ`. -/
def halfSet : Set E := ⋃ m : ℕ, coreSet ∪ range (circ (1 / ((m : ℝ) + 1)))

/-- The outer spiral starts at `q_1 = (0, 1)`. -/
theorem outer_one : outer 1 = ((0 : UnitAddCircle), 1) := by simp [outer, one_coe]

/-- The spirals, `R` and `Λ` form a connected set. -/
theorem isPreconnected_coreSet : IsPreconnected coreSet := by
  have ho : IsPreconnected (outer '' Ici 1 ∪ range (circ 0)) :=
    (isPreconnected_Ici.image _ continuousOn_outer).subset_closure subset_union_left
      (union_subset subset_closure range_circ_zero_subset_closure_outer)
  have hi : IsPreconnected (inner '' Ici 1 ∪ range (circ 0)) :=
    (isPreconnected_Ici.image _ continuousOn_inner).subset_closure subset_union_left
      (union_subset subset_closure range_circ_zero_subset_closure_inner)
  have hl : IsPreconnected lamSet :=
    isPreconnected_Icc.image _ (continuous_const.prodMk continuous_id).continuousOn
  have hoi := ho.union (circ 0 0) (Or.inr ⟨0, rfl⟩) (Or.inr ⟨0, rfl⟩) hi
  refine hoi.union ((0 : UnitAddCircle), 1) ?_
    (show ((0 : UnitAddCircle), (1 : ℝ)) ∈ lamSet from ⟨1, ⟨le_rfl, by norm_num⟩, rfl⟩) hl
  exact Or.inl (Or.inl ⟨1, (mem_Ici.2 le_rfl), outer_one⟩)

/-- `q_1 = (0, 1)` lies in the core set. -/
theorem mem_coreSet_one : ((0 : UnitAddCircle), (1 : ℝ)) ∈ coreSet :=
  Or.inl (Or.inl (Or.inl ⟨1, (mem_Ici.2 le_rfl), outer_one⟩))

/-- The core set lies in the first copy with `Λ`. -/
theorem coreSet_subset_halfSet : coreSet ⊆ halfSet := fun _ hp =>
  mem_iUnion.2 ⟨0, Or.inl hp⟩

/-- The first copy together with `Λ` is connected. -/
theorem isPreconnected_halfSet : IsPreconnected halfSet := by
  refine isPreconnected_iUnion ⟨((0 : UnitAddCircle), (1 : ℝ)),
    mem_iInter.2 fun m => Or.inl mem_coreSet_one⟩ fun m => ?_
  refine isPreconnected_coreSet.union (outer ((m : ℝ) + 1)) ?_ ⟨(m : ℝ) + 1, ?_⟩
    (isPreconnected_range ((AddCircle.continuous_mk' 1).prodMk continuous_const))
  · exact Or.inl (Or.inl (Or.inl ⟨(m : ℝ) + 1, by simp, rfl⟩))
  · simp [circ, outer]

/-- `τ q_1 = (0, 3)`. -/
theorem tau_one : tau ((0 : UnitAddCircle), 1) = ((0 : UnitAddCircle), 3) := by
  simp [tau]; norm_num

/-- The first copy with `Λ`, together with its mirror image, is connected. -/
theorem isPreconnected_halfSet_union : IsPreconnected (halfSet ∪ tau '' halfSet) := by
  refine isPreconnected_halfSet.union ((0 : UnitAddCircle), 3) ?_ ?_
    (isPreconnected_halfSet.image _ continuous_tau.continuousOn)
  · exact coreSet_subset_halfSet (Or.inr ⟨3, ⟨by norm_num, le_rfl⟩, rfl⟩)
  · exact ⟨_, coreSet_subset_halfSet mem_coreSet_one, tau_one⟩

/-- The first copy with `Λ` lies in `X`. -/
theorem halfSet_subset_XSet : halfSet ⊆ XSet := by
  intro p hp
  obtain ⟨m, hm⟩ := mem_iUnion.1 hp
  rcases hm with (((⟨φ, hφ, rfl⟩ | ⟨φ, rfl⟩) | (⟨φ, hφ, rfl⟩ | ⟨φ, rfl⟩)) | ⟨s, ⟨h1, h3⟩, rfl⟩) |
    ⟨φ, rfl⟩
  · exact outer_mem hφ
  · exact circ_zero_mem φ
  · exact inner_mem hφ
  · exact circ_zero_mem φ
  · exact lam_mem h1 h3
  · have := circ_inv_nat_mem (n := m + 1) (by omega) φ
    simpa using this

/-- Every point of the first copy lies in `halfSet`. -/
theorem mem_halfSet_of_inY {p : E} (h : InY p) : p ∈ halfSet := by
  obtain ⟨θ, s⟩ := p
  obtain ⟨φ, rfl⟩ := QuotientAddGroup.mk_surjective θ
  rcases h with h | ⟨hs, h1, h | ⟨n, hn⟩⟩ | ⟨h1, hs, h⟩
  · dsimp only at h; subst h
    exact coreSet_subset_halfSet (Or.inl (Or.inl (Or.inr ⟨φ, rfl⟩)))
  · dsimp only at hs h1 h
    refine coreSet_subset_halfSet (Or.inl (Or.inl (Or.inl ⟨1 / s, ?_, ?_⟩)))
    · exact one_le_one_div hs h1
    · simp only [outer, one_div_one_div]; rw [h]
  · dsimp only at hs h1 hn
    have hn1 : 1 ≤ (n : ℝ) := by rw [← hn]; exact one_le_one_div hs h1
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := Nat.exists_eq_succ_of_ne_zero (by
      rintro rfl; norm_num at hn1)
    refine mem_iUnion.2 ⟨k, Or.inr ⟨φ, ?_⟩⟩
    have : s = 1 / ((k : ℝ) + 1) := by rw [← Nat.cast_succ, ← hn, one_div_one_div]
    simp [circ, this]
  · dsimp only at hs h1 h
    refine coreSet_subset_halfSet (Or.inl (Or.inr (Or.inl ⟨-1 / s, ?_, ?_⟩)))
    · rw [mem_Ici, le_div_iff_of_neg hs]; linarith
    · simp only [inner]; rw [h]; congr 1; field_simp

/-- `X` is the first copy with `Λ` together with its mirror image. -/
theorem XSet_eq : XSet = halfSet ∪ tau '' halfSet := by
  refine Subset.antisymm ?_ (union_subset halfSet_subset_XSet ?_)
  · rintro p (h | ⟨h0, h1, h3⟩ | h)
    · exact Or.inl (mem_halfSet_of_inY h)
    · obtain ⟨θ, s⟩ := p
      dsimp only at h0 h1 h3; subst h0
      exact Or.inl (coreSet_subset_halfSet (Or.inr ⟨s, ⟨h1, h3⟩, rfl⟩))
    · exact Or.inr ⟨tau p, mem_halfSet_of_inY h, tau_tau p⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact tau_mem (halfSet_subset_XSet hp)

/-- `X` is connected. -/
theorem isConnected_XSet : IsConnected XSet := by
  rw [XSet_eq]
  exact ⟨⟨_, Or.inl (coreSet_subset_halfSet mem_coreSet_one)⟩, isPreconnected_halfSet_union⟩

end Basic

instance : ConnectedSpace X := isConnected_iff_connectedSpace.1 isConnected_XSet

instance : Nontrivial X :=
  ⟨⟨⟨_, circ_zero_mem 0⟩, ⟨_, lam_mem (le_refl 1) (by norm_num)⟩, by
    intro h; have := congrArg (fun p : X => p.val.2) h; simp [circ] at this⟩⟩

/-- `X` is a metric continuum. -/
theorem isMetricContinuum_X : TopologyByExample.OpenProblems.IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Points of X with |s| < 1 lie on R, a circle R_n, or one of the spirals. -/
theorem cases_of_abs_sc_lt_one (p : X) (h : |sc p| < 1) :
    sc p = 0 ∨ (∃ n : ℕ, 2 ≤ n ∧ sc p = 1 / n) ∨ (∃ φ : ℝ, 1 < φ ∧ p.val = outer φ) ∨
      (∃ φ : ℝ, 1 < φ ∧ p.val = inner φ) := by
  obtain ⟨⟨θ, s⟩, hp⟩ := p
  simp only [sc] at h ⊢
  have hlt := abs_lt.1 h
  rcases hp with hY | ⟨-, h1, -⟩ | hY
  · rcases hY with h0 | ⟨hs, -, hθ | ⟨n, hn⟩⟩ | ⟨-, hs, hθ⟩
    · exact Or.inl h0
    · refine Or.inr (Or.inr (Or.inl ⟨1 / s, ?_, ?_⟩))
      · dsimp only at hs ⊢; rw [lt_div_iff₀ hs]; linarith
      · dsimp only at hθ; simp only [outer, one_div_one_div]; rw [hθ]
    · dsimp only at hs hn ⊢
      have h1n : (1 : ℝ) < n := by rw [← hn, lt_div_iff₀ hs]; linarith
      refine Or.inr (Or.inl ⟨n, by exact_mod_cast h1n, ?_⟩)
      rw [← hn, one_div_one_div]
    · refine Or.inr (Or.inr (Or.inr ⟨-1 / s, ?_, ?_⟩))
      · dsimp only at hs ⊢; rw [lt_div_iff_of_neg hs]; linarith
      · dsimp only at hθ hs; simp only [inner]; rw [hθ]; congr 1; field_simp
  · dsimp only at h1; linarith
  · have := abs_le.1 (abs_sc_le_of_inY hY); simp only [tau] at this; linarith

/-- Points of X with s ≤ 2 lie in the first copy or on the lower half of Λ. -/
theorem inY_or_lam_of_sc_le_two (p : X) (h : sc p ≤ 2) :
    InY p.val ∨ (InLam p.val ∧ sc p ≤ 2) := by
  rcases p.property with hY | hL | hY
  · exact Or.inl hY
  · exact Or.inr ⟨hL, h⟩
  · have := abs_le.1 (abs_sc_le_of_inY hY); simp only [tau, sc] at this h; linarith

end TopologyByExample.OpenProblems.Solutions.KelleySpiral
