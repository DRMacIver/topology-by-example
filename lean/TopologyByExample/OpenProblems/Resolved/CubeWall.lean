/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.CubeInner
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Tactic
import Mathlib.Topology.Instances.ZMod

/-!
# A topological group in the Hilbert cube which lies in no copy of `ℝ^ℕ`

We find two disjoint copies of `ℝ^ℕ` in the Hilbert cube, one on each side of a wall, such that one
of them contains the wall. Their union is homeomorphic to the topological group `ℤ/2 × ℝ^ℕ`. A copy
of `ℝ^ℕ` which contains the union would be separated by the wall. This is impossible, because the
wall is compact and the complement of a compact set in `ℝ^ℕ` is pathwise connected.

The copy which contains the wall is obtained from the unknotting theorem of R. D. Anderson for
`Z`-sets in the Hilbert cube. The question is Question 4.3 (for `τ = ω`) of A. V. Arhangel'skii and
J. van Mill, Questions Answers Gen. Topology 40 (2022), p. 107.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeWall

open CubeMatch CubeUnknot QagtPartQ3

/-- Any two points outside a compact subset of `ℝ^ℕ` can be joined by a path outside the set. -/
public theorem joinedIn_compl {K : Set (ℕ → ℝ)} (hK : IsCompact K) {a b : ℕ → ℝ} (ha : a ∉ K)
    (hb : b ∉ K) : JoinedIn Kᶜ a b := by
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hK.isClosed.isOpen_compl a ha
  obtain ⟨J, v, hv, hJ⟩ := isOpen_pi_iff.1 hK.isClosed.isOpen_compl b hb
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (I ∪ J)
  rw [Finset.notMem_union] at hn
  obtain ⟨M, hM⟩ := (hK.image (continuous_apply n)).bddAbove
  have key (c : ℕ → ℝ) (z : ℕ → ℝ) (hz : z ∈ segment ℝ c (update c n (M + 1))) (i : ℕ)
      (hi : i ≠ n) : z i = c i := by
    obtain ⟨s, t, -, -, hst, rfl⟩ := hz
    simp only [Pi.add_apply, Pi.smul_apply, update_of_ne hi, smul_eq_mul]
    rw [← add_mul, hst, one_mul]
  have h1 : JoinedIn Kᶜ a (update a n (M + 1)) := .of_segment_subset fun z hz ↦ hI fun i hi ↦ by
    rw [key a z hz i (fun h ↦ hn.1 (h ▸ hi))]
    exact (hu i hi).2
  have h2 : JoinedIn Kᶜ b (update b n (M + 1)) := .of_segment_subset fun z hz ↦ hJ fun i hi ↦ by
    rw [key b z hz i (fun h ↦ hn.2 (h ▸ hi))]
    exact (hv i hi).2
  refine (h1.trans (.of_segment_subset fun z hz hzK ↦ ?_)).trans h2.symm
  have h3 : z n = M + 1 := by
    obtain ⟨s, t, -, -, hst, rfl⟩ := hz
    simp only [Pi.add_apply, Pi.smul_apply, update_self, smul_eq_mul]
    rw [← add_mul, hst, one_mul]
  have h4 : z n ≤ M := hM ⟨z, hzK, rfl⟩
  linarith

/-- The real line as the open interval in the segment. -/
public noncomputable def line (t : ℝ) : Seg :=
  ⟨(Homeomorph.unitBall t : ℝ), by
    have h := (Homeomorph.unitBall t).property
    rw [mem_ball_zero_iff, Real.norm_eq_abs] at h
    exact abs_le.1 h.le⟩

/-- The line is embedded into the segment. -/
public theorem isEmbedding_line : IsEmbedding line := by
  have h : IsEmbedding fun t : ℝ ↦ (Homeomorph.unitBall t : ℝ) :=
    IsEmbedding.subtypeVal.comp Homeomorph.unitBall.isEmbedding
  refine IsEmbedding.of_comp (f := line) (g := Subtype.val) ?_ continuous_subtypeVal h
  exact (continuous_subtypeVal.comp Homeomorph.unitBall.continuous).subtype_mk _

/-- The open interval belongs to the image of the line. -/
public theorem mem_range_line {y : Seg} (hy : Inner y) : y ∈ range line := by
  refine ⟨Homeomorph.unitBall.symm ⟨y, ?_⟩, Subtype.ext ?_⟩
  · rw [mem_ball_zero_iff, Real.norm_eq_abs]
    exact hy
  · change ((Homeomorph.unitBall (Homeomorph.unitBall.symm _) : Metric.ball (0 : ℝ) 1) : ℝ) = y
    rw [Homeomorph.apply_symm_apply]

/-- The image of the line belongs to the open interval. -/
public theorem inner_line (t : ℝ) : Inner (line t) := by
  have h := (Homeomorph.unitBall t).property
  rwa [mem_ball_zero_iff, Real.norm_eq_abs] at h

/-- The power `ℝ^ℕ` as the interior of the cube. -/
noncomputable def plane (v : ℕ → ℝ) : Cube := fun j ↦ line (v j)

theorem isEmbedding_plane : IsEmbedding plane := IsEmbedding.piMap fun _ ↦ isEmbedding_line

/-- The half of the cube to the right of the wall. -/
noncomputable def right (x : Cube) : Cube :=
  update x 0 ⟨(x 0 + 1) / 2, by linarith [(x 0).property.1], by linarith [(x 0).property.2]⟩

/-- A part of the cube to the left of the wall. -/
noncomputable def left (x : Cube) : Cube :=
  update x 0 ⟨(x 0 - 3) / 4, by linarith [(x 0).property.1], by linarith [(x 0).property.2]⟩

theorem isEmbedding_right : IsEmbedding right := by
  have h : Continuous right := continuous_id.update 0
    (Continuous.subtype_mk
      (((continuous_subtypeVal.comp (continuous_apply 0)).add continuous_const).div_const 2) _)
  refine (h.isClosedEmbedding fun x y hxy ↦ ?_).isEmbedding
  funext j
  have h1 := congrFun hxy j
  by_cases hj : j = 0
  · subst hj
    simp only [right, update_self, Subtype.mk.injEq] at h1
    exact Subtype.ext (by linarith)
  · simpa only [right, update_of_ne hj] using h1

theorem isEmbedding_left : IsEmbedding left := by
  have h : Continuous left := continuous_id.update 0
    (Continuous.subtype_mk
      (((continuous_subtypeVal.comp (continuous_apply 0)).sub continuous_const).div_const 4) _)
  refine (h.isClosedEmbedding fun x y hxy ↦ ?_).isEmbedding
  funext j
  have h1 := congrFun hxy j
  by_cases hj : j = 0
  · subst hj
    simp only [left, update_self, Subtype.mk.injEq] at h1
    exact Subtype.ext (by linarith)
  · simpa only [left, update_of_ne hj] using h1

theorem right_apply (x : Cube) : (right x 0 : ℝ) = (x 0 + 1) / 2 := by simp [right]

theorem left_apply (x : Cube) : (left x 0 : ℝ) = (x 0 - 3) / 4 := by simp [left]

/-- The first coordinate is prescribed, and the other ones are the coordinates of the point. -/
def cons (c : Seg) (f : Seg → Seg) (y : Cube) : Cube
  | 0 => c
  | j + 1 => f (y j)

theorem continuous_cons {c : Seg} {f : Seg → Seg} (hf : Continuous f) : Continuous (cons c f) :=
  continuous_pi fun
    | 0 => continuous_const
    | j + 1 => hf.comp (continuous_apply j)

theorem cons_injective {c : Seg} {f : Seg → Seg} (hf : Injective f) : Injective (cons c f) :=
  fun _ _ h ↦ funext fun j ↦ hf (congrFun h (j + 1))

/-- The left end of the segment. -/
def bot : Seg := ⟨-1, by norm_num, by norm_num⟩

/-- There is a homeomorphism of the cube which maps the interior onto a set containing a face. -/
theorem exists_homeo : ∃ g : Cube ≃ₜ Cube, (∀ x : Cube, x 0 = bot → x ∈ range (g ∘ plane)) ∧
    ∃ v, g (plane v) 0 ≠ bot := by
  obtain ⟨g, hg, -⟩ := exists_unknot (i₁ := cons (line 0) halve) (i₂ := cons bot id)
    (continuous_cons continuous_halve) (continuous_cons continuous_id)
    (cons_injective halve_injective) (cons_injective injective_id)
    (zset_of_inner (isCompact_range (continuous_cons continuous_halve)).isClosed fun n ↦
      ⟨n + 1, by omega, by
        rintro _ ⟨y, rfl⟩
        exact inner_halve (y n)⟩)
    ((zset_face 0).mono (isCompact_range (continuous_cons continuous_id)).isClosed (by
      rintro _ ⟨y, rfl⟩ h
      have h1 : |(-1 : ℝ)| < 1 := h
      norm_num at h1)) 0 one_pos fun k j hj ↦ absurd hj (Nat.not_lt_zero j)
  have h1 (x : Cube) (hx : x 0 = bot) : ∃ y, x = g (cons (line 0) halve y) := by
    refine ⟨fun j ↦ x (j + 1), ?_⟩
    rw [hg]
    funext j
    cases j with
    | zero => exact hx
    | succ j => rfl
  refine ⟨g, fun x hx ↦ ?_, fun _ ↦ 1, fun h ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := h1 x hx
    have h2 (j : ℕ) : cons (line 0) halve y j ∈ range line := by
      cases j with
      | zero => exact ⟨0, rfl⟩
      | succ j => exact mem_range_line (inner_halve _)
    choose v hv using h2
    exact ⟨v, congrArg g (funext hv)⟩
  · obtain ⟨y, hy⟩ := h1 _ h
    have h2 : line 1 = line 0 := congrFun (g.injective hy) 0
    exact one_ne_zero (isEmbedding_line.injective h2)

/-- The group `ℤ/2 × ℝ^ℕ` is the sum of two copies of `ℝ^ℕ`. -/
noncomputable def sumHomeo : (ℕ → ℝ) ⊕ (ℕ → ℝ) ≃ₜ ZMod 2 × (ℕ → ℝ) :=
  letI e : ZMod 2 × (ℕ → ℝ) ≃ (ℕ → ℝ) ⊕ (ℕ → ℝ) :=
    ((show ZMod 2 ≃ Bool from finTwoEquiv).prodCongr (.refl _)).trans (Equiv.boolProdEquivSum _)
  { toEquiv := e.symm
    continuous_toFun := continuous_sum_dom.2
      ⟨Continuous.prodMk continuous_const continuous_id,
        Continuous.prodMk continuous_const continuous_id⟩
    continuous_invFun := continuous_prod_of_discrete_left.2 fun a ↦ by
      change Continuous fun v ↦ e (a, v)
      fin_cases a
      · exact continuous_inl
      · exact continuous_inr }

/-- A space homeomorphic to a topological group has a group structure of this kind. -/
public theorem exists_group {X G : Type*} [TopologicalSpace X] [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] (e : X ≃ₜ G) : ∃ _ : Group X, IsTopologicalGroup X := by
  let _ : Group X := e.toEquiv.group
  let f : X →* G :=
    { toFun := e
      map_one' := e.apply_symm_apply _
      map_mul' := fun _ _ ↦ e.apply_symm_apply _ }
  exact ⟨inferInstance, IsInducing.isTopologicalGroup f e.isInducing⟩

/-- **TBE-OP-1163.** There is a subspace of the Hilbert cube which is homeomorphic to a topological
group and is not contained in a subspace of the cube homeomorphic to `ℝ^ℕ`. -/
public theorem op1163 : ArhangelskiiVanMillHilbertCubeGroupNotInRealOmega := by
  obtain ⟨g, hg, v₀, hv₀⟩ := exists_homeo
  let h : (ℕ → Icc (0 : ℝ) 1) ≃ₜ Cube :=
    Homeomorph.piCongrRight fun _ ↦ (iccHomeoI (-1 : ℝ) 1 (by norm_num)).symm
  let φ : (ℕ → ℝ) ⊕ (ℕ → ℝ) → Cube := Sum.elim (right ∘ g ∘ plane) (left ∘ plane)
  have ht : Continuous fun x : Cube ↦ (x 0 : ℝ) := continuous_subtypeVal.comp (continuous_apply 0)
  have hr (x : Cube) : 0 ≤ (right x 0 : ℝ) := by
    rw [right_apply]
    linarith [(x 0).property.1]
  have hl (x : Cube) : (left x 0 : ℝ) ≤ -1 / 2 := by
    rw [left_apply]
    linarith [(x 0).property.2]
  have hφ : IsEmbedding φ := by
    refine .sumElim_of_separatedNhds
      (isEmbedding_right.comp (g.isEmbedding.comp isEmbedding_plane))
      (isEmbedding_left.comp isEmbedding_plane)
      ⟨{x | (-1 / 4 : ℝ) < x 0}, {x | (x 0 : ℝ) < -1 / 4}, isOpen_lt continuous_const ht,
        isOpen_lt ht continuous_const, ?_, ?_, ?_⟩
    · rintro _ ⟨v, rfl⟩
      exact lt_of_lt_of_le (by norm_num) (hr _)
    · rintro _ ⟨v, rfl⟩
      exact lt_of_le_of_lt (hl _) (by norm_num)
    · exact disjoint_left.2 fun x hx hx' ↦
        lt_asymm (show (-1 / 4 : ℝ) < x 0 from hx) hx'
  have hψ : IsEmbedding (h.symm ∘ φ) := h.symm.isEmbedding.comp hφ
  refine ⟨range (h.symm ∘ φ), ?_, ?_⟩
  · let e : range (h.symm ∘ φ) ≃ₜ ZMod 2 × (ℕ → ℝ) := hψ.toHomeomorph.symm.trans sumHomeo
    exact exists_group (G := Multiplicative (ZMod 2 × (ℕ → ℝ))) e
  · rintro ⟨Y, hXY, ⟨e⟩⟩
    let S : Set (ℕ → Icc (0 : ℝ) 1) := {x | (h x 0 : ℝ) = 0}
    have hS : IsClosed S := isClosed_eq (ht.comp h.continuous) continuous_const
    have hSY : S ⊆ Y := by
      intro x hx
      refine hXY ?_
      let y : Cube := update (h x) 0 bot
      obtain ⟨v, hv⟩ := hg y (update_self _ _ _)
      refine ⟨.inl v, ?_⟩
      change h.symm (right (g (plane v))) = x
      rw [show g (plane v) = y from hv, Homeomorph.symm_apply_eq]
      funext j
      by_cases hj : j = 0
      · subst hj
        refine Subtype.ext ?_
        rw [right_apply, show (h x 0 : ℝ) = 0 from hx]
        simp [y, bot]
      · simp only [right, y, update_of_ne hj]
    have hK : IsCompact (e '' (Subtype.val ⁻¹' S)) := by
      refine IsCompact.image ?_ e.continuous
      rw [Subtype.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.2 hSY]
      exact hS.isCompact
    have hmem (y : Y) (hy : (h y.val 0 : ℝ) ≠ 0) : e y ∉ e '' (Subtype.val ⁻¹' S) := by
      rintro ⟨z, hz, hzy⟩
      exact hy (e.injective hzy ▸ hz)
    let a : Y := ⟨h.symm (φ (.inl v₀)), hXY ⟨_, rfl⟩⟩
    let b : Y := ⟨h.symm (φ (.inr v₀)), hXY ⟨_, rfl⟩⟩
    have ha : 0 < (h a.val 0 : ℝ) := by
      refine lt_of_lt_of_eq ?_ (congrArg (fun x : Cube ↦ (x 0 : ℝ)) (h.apply_symm_apply _).symm)
      change (0 : ℝ) < right (g (plane v₀)) 0
      rw [right_apply]
      have h1 : (-1 : ℝ) < g (plane v₀) 0 := lt_of_le_of_ne (g (plane v₀) 0).property.1
        fun h2 ↦ hv₀ (Subtype.ext h2.symm)
      linarith
    have hb : (h b.val 0 : ℝ) < 0 := by
      refine lt_of_eq_of_lt (congrArg (fun x : Cube ↦ (x 0 : ℝ)) (h.apply_symm_apply _)) ?_
      exact lt_of_le_of_lt (hl _) (by norm_num)
    obtain ⟨γ, hγ⟩ := joinedIn_compl hK (hmem a ha.ne') (hmem b hb.ne)
    let f : unitInterval → ℝ := fun s ↦ h (e.symm (γ s)).val 0
    have hf : Continuous f :=
      ht.comp (h.continuous.comp (continuous_subtypeVal.comp (e.symm.continuous.comp γ.continuous)))
    have hf0 : f 0 = h a.val 0 := by
      simp only [f, γ.source, e.symm_apply_apply]
    have hf1 : f 1 = h b.val 0 := by
      simp only [f, γ.target, e.symm_apply_apply]
    obtain ⟨s, hs⟩ := mem_range_of_exists_le_of_exists_ge hf ⟨1, (hf1.trans_lt hb).le⟩
      ⟨0, (ha.trans_eq hf0.symm).le⟩
    exact hγ s ⟨e.symm (γ s), hs, e.apply_symm_apply _⟩

end TopologyByExample.OpenProblems.Resolved.CubeWall
