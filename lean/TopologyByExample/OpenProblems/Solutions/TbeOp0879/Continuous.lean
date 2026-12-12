/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Concentration
public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Frames

/-!
# The metric compact case of extreme amenability of the unitary group

For an infinite-dimensional complex Hilbert space, any action on a nonempty compact
metric space continuous for the strong operator topology has a fixed point. This is
the metric case of the Gromov–Milman fixed-point theorem as used in Tsankov,
*Automatic continuity for the unitary group*, Proc. Amer. Math. Soc. 141 (2013), 3674.

We use bounded differences to prove concentration on products of a finite-dimensional
unitary group.
An inverse orbit map on a finite set of test vectors is simulated by spreading its
values equally across many orthogonal copies. Any extensions of the resulting frames
to ambient unitaries work.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H X : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [MetricSpace X] [CompactSpace X] [Nonempty X]

private theorem local_model (F : Finset H) (S : Finset (UnitarySOT H)) :
    ∃ V : Submodule ℂ H, FiniteDimensional ℂ V ∧
      ∃ p : F → V, (∀ x, (p x : H) = x.val) ∧
        ∀ g : S, ∃ a : UnitarySOT V, ∀ x, (a⁻¹ (p x) : H) = (g.val)⁻¹ x.val := by
  let E := Submodule.span ℂ (F : Set H)
  let A := ⋃ g : S, (⇑(g.val)⁻¹) '' (F : Set H)
  have hA : A.Finite := finite_iUnion fun _ => F.finite_toSet.image _
  let V := Submodule.span ℂ ((F : Set H) ∪ A)
  have hV : FiniteDimensional ℂ V := FiniteDimensional.span_of_finite _ (F.finite_toSet.union hA)
  have hE : E ≤ V := Submodule.span_mono subset_union_left
  let j : E →ₗᵢ[ℂ] V := ⟨Submodule.inclusion hE, fun _ => rfl⟩
  let e : F → E := fun x => ⟨x.val, Submodule.subset_span x.property⟩
  refine ⟨V, hV, fun x => j (e x), fun _ => rfl, fun g => ?_⟩
  let f := (toLIE (g.val)⁻¹).toLinearEquiv.toLinearMap
  have h : E ≤ V.comap f := by
    refine Submodule.span_le.mpr fun x hx => ?_
    exact Submodule.subset_span (Or.inr (mem_iUnion.mpr ⟨g, x, hx, rfl⟩))
  let k : E →ₗᵢ[ℂ] V :=
    ⟨(f.comp E.subtype).codRestrict V fun x => h x.property,
      fun x => norm_apply (g.val)⁻¹ x.val⟩
  obtain ⟨a, ha⟩ := match_finite j k
  exact ⟨a⁻¹, fun x => by rw [inv_inv, ha]; rfl⟩

/-- Uniform small displacement at the identity, tested on finitely many vectors. -/
def SmallDisplacement (act : UnitarySOT H → X → X) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ F : Finset H, ∃ δ : ℝ, 0 < δ ∧ ∀ g : UnitarySOT H,
    (∀ v ∈ F, dist (g v) v < δ) → ∀ x, dist (act g x) x < η

private theorem approximate {b : ℕ → H} (hb : Orthonormal ℂ b)
    (act : UnitarySOT H → X → X)
    (hm : ∀ u v x, act (u * v) x = act u (act v x)) (hs : SmallDisplacement act)
    (S : Finset (UnitarySOT H)) {η : ℝ} (hη : 0 < η) :
    ∃ x : X, ∀ g ∈ S, dist (act g x) x < 5 * η := by
  classical
  obtain ⟨F, δ, hδ, h⟩ := hs η hη
  have hc (u v : UnitarySOT H) (x : X) (hu : ∀ y ∈ F, dist (u⁻¹ y) (v⁻¹ y) < δ) :
      dist (act u x) (act v x) < η := by
    have h' : ∀ y ∈ F, dist ((u * v⁻¹) y) y < δ := by
      intro y hy
      rw [UnitarySOT.mul_apply, ← dist_apply u⁻¹, inv_apply_self, dist_comm]
      exact hu y hy
    simpa only [← hm, inv_mul_cancel_right] using h _ h' (act v x)
  obtain ⟨V, hV, p, hp, ha⟩ := local_model F S
  choose a ha using ha
  let := compact_unitary V
  let := secondCountable_unitary V
  let M := (∑ x : F, (2 * ‖p x‖) ^ 2) / δ ^ 2
  obtain ⟨n, hn, hcon⟩ := concentrate_translates (K := UnitarySOT V)
    (X := X) (J := Option ↥S) hη M
  obtain ⟨k, hk, hcont, hcost⟩ := block_family hb V hn
  let d := fun z w => (∑ x : F, dist ((k z)⁻¹ (p x)) ((k w)⁻¹ (p x)) ^ 2) / δ ^ 2
  have h₁ (z) : Continuous (fun w => d w z) :=
    (continuous_finsetSum _ fun x _ => hcont (p x) z).div_const _
  have h₂ (z) : d z z = 0 := by simp [d]
  have h₃ (z w) : 0 ≤ d z w := by unfold d; positivity
  have h₄ z i v w (hvw : ∀ j, j ≠ i → v j = w j) : d v z ≤ d w z + M / n := by
    have ht := Finset.sum_le_sum (s := Finset.univ) fun (x : F) _ => hcost (p x) z i v w hvw
    rw [Finset.sum_add_distrib, ← Finset.sum_div] at ht
    unfold d M
    rw [div_right_comm _ (δ ^ 2), ← add_div]
    exact div_le_div_of_nonneg_right ht (by positivity)
  let x₀ := Classical.arbitrary X
  let c := fun z => act (k z) x₀
  have h₅ z w (hd : d z w < 1) : dist (c z) (c w) < η := by
    refine hc _ _ _ fun y hy => ?_
    have hle := Finset.single_le_sum (s := Finset.univ)
      (f := fun x : F => dist ((k z)⁻¹ (p x)) ((k w)⁻¹ (p x)) ^ 2)
      (fun _ _ => sq_nonneg _) (Finset.mem_univ (⟨y, hy⟩ : F))
    rw [hp] at hle
    have hlt := (div_lt_one (sq_pos_of_pos hδ)).mp hd
    exact lt_of_pow_lt_pow_left₀ 2 hδ.le (hle.trans_lt hlt)
  let u : Option ↥S → Fin n → UnitarySOT V := fun j _ => Option.elim j 1 a
  obtain ⟨z, hz⟩ := hcon d h₁ h₂ h₃ h₄ c h₅ u
  refine ⟨c z, fun g hg => ?_⟩
  let j : S := ⟨g, hg⟩
  have hh : dist (act g (c z)) (c (u (some j) * z)) < η := by
    unfold c
    rw [← hm]
    apply hc
    intro y hy
    let x : F := ⟨y, hy⟩
    change dist ((g * k z)⁻¹ y) ((k ((fun _ => a j) * z))⁻¹ y) < δ
    have hxy : (p x : H) = y := hp x
    rw [mul_inv_rev, UnitarySOT.mul_apply, ← hxy, hk, ha, hxy]
    simpa [j, x]
  have he : u none = 1 := rfl
  have hz' := hz (some j) none
  rw [he, one_mul] at hz'
  linarith [dist_triangle (act g (c z)) (c (u (some j) * z)) (c z)]

/-- Finite simultaneous approximations on a compact metric space give a fixed point. -/
theorem fixed_of_approximate {G : Type} (act : G → X → X)
    (hc : ∀ u, Continuous (act u))
    (h : ∀ S : Finset G, ∀ ε : ℝ, 0 < ε → ∃ x, ∀ g ∈ S, dist (act g x) x < ε) :
    ∃ x : X, ∀ g, act g x = x := by
  classical
  let I := G × {ε : ℝ // 0 < ε}
  let C := fun i : I => {x | dist (act i.1 x) x ≤ i.2.val}
  have hC : ∀ i, IsClosed (C i) :=
    fun i => isClosed_le ((hc i.1).dist continuous_id) continuous_const
  have hfin (s : Finset I) : (univ ∩ ⋂ i ∈ s, C i).Nonempty := by
    by_cases hs : s.Nonempty
    · obtain ⟨i, _, hi⟩ := s.exists_min_image (fun j => j.2.val) hs
      obtain ⟨x, hx⟩ := h (s.image Prod.fst) i.2.val i.2.property
      exact ⟨x, mem_univ _, mem_iInter₂.mpr fun j hj =>
        (hx j.1 (Finset.mem_image_of_mem _ hj)).le.trans (hi _ hj)⟩
    · simp [Finset.not_nonempty_iff_eq_empty.mp hs]
  obtain ⟨x, _, hx⟩ := isCompact_univ.inter_iInter_nonempty C hC hfin
  refine ⟨x, fun g => ?_⟩
  by_contra hg
  have hp := dist_pos.mpr hg
  have h' : dist (act g x) x ≤ dist (act g x) x / 2 :=
    mem_iInter.mp hx (g, ⟨_, half_pos hp⟩)
  linarith

/-- Metric compact fixed points from the finite-vector displacement criterion. -/
theorem fixed_of_displacement {b : ℕ → H} (hb : Orthonormal ℂ b)
    (act : UnitarySOT H → X → X) (hc : ∀ u, Continuous (act u))
    (hm : ∀ u v x, act (u * v) x = act u (act v x)) (hs : SmallDisplacement act) :
    ∃ x : X, ∀ g, act g x = x := by
  refine fixed_of_approximate act hc fun S ε hε => ?_
  simpa [show 5 * (ε / 5) = ε by ring] using
    approximate hb act hm hs S (show 0 < ε / 5 by positivity)

omit [Nonempty X] in
/-- Joint continuity gives the uniform finite-vector criterion by compactness. -/
theorem displacement_of_continuous (act : UnitarySOT H → X → X)
    (ho : ∀ x, act 1 x = x) (hc : Continuous (Function.uncurry act)) :
    SmallDisplacement act := by
  intro η hη
  let U := {p : UnitarySOT H × X | dist (act p.1 p.2) p.2 < η}
  have hU : IsOpen U := isOpen_lt (hc.dist continuous_snd) continuous_const
  have h : {1} ×ˢ (univ : Set X) ⊆ U := by
    rintro ⟨g, x⟩ ⟨hg, _⟩
    change g = 1 at hg
    simp [U, hg, ho, hη]
  obtain ⟨u, v, hu, _, h₁, hv, huv⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hU h
  have hmem : u ∈ 𝓝 (1 : UnitarySOT H) := hu.mem_nhds (h₁ rfl)
  let F : UnitarySOT H → H → H := fun g => g
  have hi : IsInducing F := ⟨rfl⟩
  rw [hi.nhds_eq_comap, Filter.mem_comap] at hmem
  obtain ⟨t, ht, htu⟩ := hmem
  rw [nhds_pi, Filter.mem_pi'] at ht
  obtain ⟨s, w, hw, hwt⟩ := ht
  choose δ hδ hd using fun y => Metric.mem_nhds_iff.mp (hw y)
  classical
  obtain ⟨y, _, hy⟩ := (insert 0 s).exists_min_image δ (Finset.insert_nonempty _ _)
  refine ⟨s, δ y, hδ y, fun g hg x => huv (a := (g, x)) ⟨htu (hwt ?_), hv (mem_univ _)⟩⟩
  intro z hz
  exact hd z ((hg z hz).trans_le (hy z (Finset.mem_insert_of_mem hz)))

/-- The strong unitary group has a fixed point in every continuous action on a nonempty
compact metric space. -/
theorem fixed_of_continuous {b : ℕ → H} (hb : Orthonormal ℂ b)
    (act : UnitarySOT H → X → X) (ho : ∀ x, act 1 x = x)
    (hm : ∀ u v x, act (u * v) x = act u (act v x))
    (hc : Continuous (Function.uncurry act)) :
    ∃ x : X, ∀ g, act g x = x :=
  fixed_of_displacement hb act (fun _ => hc.comp (continuous_const.prodMk continuous_id))
    hm (displacement_of_continuous act ho hc)

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
