/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.InnerProductSpace.StarOrder
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.UniformSpace.HeineCantor
public import Mathlib.Topology.UniformSpace.OfCompactT2
public import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Isometric
import Mathlib.Analysis.Normed.Module.DoubleDual
import Mathlib.Analysis.Normed.Module.Normalize
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
public import TopologyByExample.Theorems.Consolidated.TbeOp0879
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0879/Continuous.lean
section _Consolidated_001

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
  have h₂ (z) : d z z = 0 := by simp only [Finset.univ_eq_attach, dist_self, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero, zero_div, d]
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
    · simp only [Finset.not_nonempty_iff_eq_empty.mp hs, Finset.notMem_empty, iInter_of_empty,
        iInter_univ, Std.le_refl, inf_of_le_left, univ_nonempty]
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
    simp only [hg, mem_ofPred_eq, ho, dist_self, hη, U]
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

end
end
end _Consolidated_001

-- Source: TbeOp0879/Generate.lean
section _Consolidated_002

/-!
# Generating a pointwise stabilizer in the unitary group

Given two overlapping infinite blocks with finite joint orthogonal complement,
the unitary groups of the two blocks generate its pointwise stabilizer in bounded
length. The intermediate frames leave an infinite-dimensional orthogonal complement
so that matching them always extends to a unitary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem add_frame {x y : ℕ → H} (hx : Orthonormal ℂ x) (hy : Orthonormal ℂ y)
    (hxy : ∀ i j, inner ℂ (x i) (y j) = 0) : Orthonormal ℂ (Sum.elim x y) := by
  constructor
  · rintro (i | i)
    · exact hx.norm_eq_one i
    · exact hy.norm_eq_one i
  · rintro (i | i) (j | j) h
    · exact hx.inner_eq_zero (fun e ↦ h (congrArg Sum.inl e))
    · exact hxy i j
    · exact inner_eq_zero_symm.mp (hxy j i)
    · exact hy.inner_eq_zero (fun e ↦ h (congrArg Sum.inr e))

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

private theorem frame_basis {x y : ℕ → H} (hx : Orthonormal ℂ x) (hy : Orthonormal ℂ y)
    (hxy : ∀ i j, inner ℂ (x i) (y j) = 0) :
    ∃ b : HilbertBasis (ℕ ⊕ ℕ) ℂ H, ∀ i, b (.inl i) = x i := by
  classical
  have ho := add_frame hx hy hxy
  have hom := (orthonormal_subtype_range ho.linearIndependent.injective).mpr ho
  obtain ⟨B, b, hs, hb⟩ := hom.exists_hilbertBasis_extension
  let u : ℕ → B := fun i ↦ ⟨x i, hs ⟨Sum.inl i, rfl⟩⟩
  have hu : Function.Injective u := fun i j e ↦
    hx.linearIndependent.injective (congrArg Subtype.val e)
  have hi : (range u)ᶜ.Infinite := by
    let v : ℕ → B := fun i ↦ ⟨y i, hs ⟨Sum.inr i, rfl⟩⟩
    have hv : Function.Injective v := fun i j e ↦
      hy.linearIndependent.injective (congrArg Subtype.val e)
    apply (infinite_range_of_injective hv).mono
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have hh : Sum.inl j = (Sum.inr i : ℕ ⊕ ℕ) :=
      ho.linearIndependent.injective (congrArg Subtype.val h)
    contradiction
  have hn := b.orthonormal
  rw [hb] at hn
  have hc : Countable B := (basis_countable hn).to_subtype
  obtain ⟨f, hf⟩ := (inferInstance : Countable ↥((range u)ᶜ))
  obtain ⟨g, hg⟩ := Function.Embedding.schroeder_bernstein (hi.natEmbedding _).injective hf
  let e := (Equiv.sumCongr (Equiv.ofInjective u hu) (Equiv.ofBijective g hg)).trans
    (Equiv.Set.sumCompl (range u))
  refine ⟨b.reindex e.symm, fun i ↦ ?_⟩
  rw [HilbertBasis.reindex_apply, Equiv.symm_symm, hb]
  rfl

private def Room (A : Submodule ℂ H) (x : ℕ → H) : Prop :=
  (∀ i, x i ∈ A) ∧ Orthonormal ℂ x ∧
    ∃ y : ℕ → H, (∀ i, y i ∈ A) ∧ Orthonormal ℂ y ∧ ∀ i j, inner ℂ (x i) (y j) = 0

private theorem room_basis {A : Submodule ℂ H} [CompleteSpace A] {x : ℕ → H} (hx : Room A x) :
    ∃ b : HilbertBasis (ℕ ⊕ ℕ) ℂ A, ∀ i, (b (.inl i) : H) = x i := by
  obtain ⟨hxA, hx, y, hyA, hy, hxy⟩ := hx
  let u : ℕ → A := fun i ↦ ⟨x i, hxA i⟩
  let v : ℕ → A := fun i ↦ ⟨y i, hyA i⟩
  have hu : Orthonormal ℂ u := A.subtypeₗᵢ.orthonormal_comp_iff.mp hx
  have hv : Orthonormal ℂ v := A.subtypeₗᵢ.orthonormal_comp_iff.mp hy
  obtain ⟨b, hb⟩ := frame_basis hu hv hxy
  exact ⟨b, fun i ↦ congrArg Subtype.val (hb i)⟩

private theorem match_room {A : Submodule ℂ H} [CompleteSpace A]
    {x y : ℕ → H} (hx : Room A x) (hy : Room A y) :
    ∃ g : UnitarySOT H, (∀ i, g (x i) = y i) ∧ ∀ z ∈ Aᗮ, g z = z := by
  classical
  obtain ⟨b, hb⟩ := room_basis hx
  obtain ⟨c, hc⟩ := room_basis hy
  let a : UnitarySOT A := b.repr.trans c.repr.symm
  obtain ⟨g, h, hg⟩ := extend_unitary A a
  refine ⟨g, fun i ↦ ?_, hg⟩
  rw [← hb, ← hc, h]
  change (c.repr.symm (b.repr (b (.inl i))) : H) = _
  rw [HilbertBasis.repr_self, HilbertBasis.repr_symm_single]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem avoid {A : Submodule ℂ H} (ha : ¬ FiniteDimensional ℂ A) [CompleteSpace A]
    {S : Set H} (hS : S.Finite) :
    ∃ x ∈ A, ‖x‖ = 1 ∧ ∀ y ∈ S, inner ℂ y x = 0 := by
  let M := Submodule.span ℂ (A.orthogonalProjectionOnto '' S)
  have hf : FiniteDimensional ℂ M := Module.Finite.span_of_finite ℂ (hS.image _)
  have hn : Mᗮ ≠ ⊥ := by
    intro h
    have he := Submodule.orthogonal_eq_bot_iff.mp h
    have ht : FiniteDimensional ℂ (⊤ : Submodule ℂ A) := he ▸ hf
    exact ha (LinearEquiv.finiteDimensional (Submodule.topEquiv (R := ℂ) (M := A)))
  obtain ⟨x, hx, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hn
  let u := (‖x‖ : ℂ)⁻¹ • x
  have hu : u ∈ Mᗮ := Mᗮ.smul_mem _ hx
  refine ⟨u, u.property, norm_smul_inv_norm (𝕜 := ℂ) (x := x) hne, fun y hy ↦ ?_⟩
  rw [← Submodule.inner_orthogonalProjectionOnto_eq_of_mem_right]
  exact hu _ (Submodule.subset_span ⟨y, hy, rfl⟩)

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem alternating {A : Submodule ℂ H} (ha : ¬ FiniteDimensional ℂ A)
    [CompleteSpace A] (g : UnitarySOT H) :
    ∃ x : ℕ → H, (∀ i, x i ∈ A) ∧ Orthonormal ℂ x ∧
      ∀ i j, i ≠ j → inner ℂ (g (x i)) (x j) = 0 := by
  let S (n : ℕ) (u : Fin n → H) := range u ∪ range (g ∘ u) ∪ range ((g⁻¹ : UnitarySOT H) ∘ u)
  have hf (n u) : (S n u).Finite :=
    ((finite_range _).union (finite_range _)).union (finite_range _)
  choose v hv using fun n u ↦ avoid ha (hf n u)
  let step (n : ℕ) (f : ∀ m, m < n → H) := v n (fun i ↦ f i i.isLt)
  let x := Nat.strongRec (motive := fun _ ↦ H) step
  have hx (n : ℕ) : x n ∈ A ∧ ‖x n‖ = 1 ∧
      ∀ y ∈ S n (fun i ↦ x i), inner ℂ y (x n) = 0 := by
    have he : x n = v n (fun i ↦ x i) := Nat.strongRec_eq step n
    rw [he]
    exact hv n _
  refine ⟨x, fun i ↦ (hx i).1, ⟨fun i ↦ (hx i).2.1, ?_⟩, ?_⟩
  · intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hx j).2.2 _ (Or.inl (Or.inl ⟨⟨i, h⟩, rfl⟩))
    · exact inner_eq_zero_symm.mp ((hx i).2.2 _ (Or.inl (Or.inl ⟨⟨j, h⟩, rfl⟩)))
  · intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hx j).2.2 _ (Or.inl (Or.inr ⟨⟨i, h⟩, rfl⟩))
    · rw [show g (x i) = toLIE g (x i) from rfl, LinearIsometryEquiv.inner_map_eq_flip]
      exact inner_eq_zero_symm.mp ((hx i).2.2 _ (Or.inr ⟨⟨j, h⟩, rfl⟩))

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem ortho_basis {D : Submodule ℂ H} (b : HilbertBasis ℕ ℂ D) {x : H}
    (hx : ∀ n, inner ℂ x (b n : H) = 0) : x ∈ Dᗮ := by
  rw [Submodule.mem_orthogonal']
  intro y hy
  let z : D := ⟨y, hy⟩
  have h := (b.hasSum_repr z).map D.subtypeₗᵢ D.subtypeₗᵢ.continuous
  let f := innerSL ℂ x
  have h' := h.mapL f
  change f (D.subtypeₗᵢ z) = 0
  apply h'.unique
  convert hasSum_zero (β := ℕ) (α := ℂ) using 1
  ext i
  simp only [Submodule.coe_subtypeₗᵢ, Submodule.coe_subtype, Function.comp_apply, SetLike.val_smul,
      map_smul, coe_innerSL_apply, hx, smul_eq_mul, mul_zero, f]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem room_of_subseq {A : Submodule ℂ H} {x : ℕ → H} (hm : ∀ i, x i ∈ A)
    (hx : Orthonormal ℂ x) (f g : ℕ → ℕ) (hf : Function.Injective f)
    (hg : Function.Injective g) (hfg : ∀ i j, f i ≠ g j) : Room A (fun i ↦ x (f i)) :=
  ⟨fun i ↦ hm (f i), hx.comp f hf, fun j ↦ x (g j), fun j ↦ hm (g j), hx.comp g hg,
    fun i j ↦ hx.inner_eq_zero (hfg i j)⟩

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem perp_sup {D E : Submodule ℂ H} {x : H} (hd : x ∈ Dᗮ)
    (he : x ∈ Eᗮ) : x ∈ (D ⊔ E)ᗮ := by
  intro v hv
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hv
  rw [inner_add_left, hd a ha, he b hb, add_zero]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem room_map {A B : Submodule ℂ H} {x : ℕ → H} (hx : Room A x) (hab : A ≤ B) :
    Room B x := by
  obtain ⟨hm, ho, y, hn, hp, hxy⟩ := hx
  exact ⟨fun i ↦ hab (hm i), ho, y, fun j ↦ hab (hn j), hp, hxy⟩

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_basis {D : Submodule ℂ H} (b : HilbertBasis ℕ ℂ D)
    (g : UnitarySOT H) (hg : ∀ n, g (b n) = b n) : ∀ x ∈ D, g x = x := by
  intro x hx
  have hs := (b.hasSum_repr ⟨x, hx⟩).map D.subtypeₗᵢ D.subtypeₗᵢ.continuous
  apply ((hs.map (toLIE g) (toLIE g).continuous).unique)
  convert hs using 1
  · funext i
    simp only [Function.comp_apply, map_smul]
    exact congrArg (fun v ↦ (b.repr ⟨x, hx⟩ i) • v) (hg i)
  · rfl

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_sup {D E : Submodule ℂ H} {g : UnitarySOT H}
    (hd : ∀ x ∈ D, g x = x) (he : ∀ x ∈ E, g x = x) : ∀ x ∈ D ⊔ E, g x = x := by
  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hx
  exact (map_add (toLIE g) a b).trans (congrArg₂ (· + ·) (hd a ha) (he b hb))

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_inv {F : Submodule ℂ H} {g : UnitarySOT H} (hf : ∀ x ∈ F, g x = x) :
    ∀ x ∈ F, g⁻¹ x = x := fun x hx ↦
  (congrArg (g⁻¹ : UnitarySOT H) (hf x hx).symm).trans (inv_apply_self g x)

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fits {F : Submodule ℂ H} {g : UnitarySOT H} (hf : ∀ x ∈ F, g x = x)
    {x : H} (hx : x ∈ Fᗮ) : g x ∈ Fᗮ := by
  intro y hy
  exact (congrArg (fun v ↦ inner ℂ v (g x)) (hf y hy).symm).trans
    (((toLIE g).inner_map_map y x).trans (hx y hy))

private theorem move_frame {A D E : Submodule ℂ H} [CompleteSpace A]
    (ha : ¬ FiniteDimensional ℂ A) (hE : E ≤ Aᗮ)
    (p : HilbertBasis ℕ ℂ D) (hp : Room A (fun i ↦ (p i : H)))
    (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) :
    ∃ a b : UnitarySOT H, (∀ x ∈ Aᗮ, a x = x) ∧ (∀ x ∈ Aᗮ, b x = x) ∧
      Room (D ⊔ E)ᗮ (fun n ↦ (b⁻¹ * g * a) (p n)) := by
  obtain ⟨x, hm, ho, cross⟩ := alternating ha g
  have hx := room_of_subseq hm ho (fun i ↦ 4 * i) (fun i ↦ 4 * i + 2)
    (by intro i j h; dsimp only at h; omega) (by intro i j h; dsimp only at h; omega)
    (by intro i j; omega)
  have hy := room_of_subseq hm ho (fun i ↦ 2 * i + 1) (fun i ↦ 2 * i)
    (by intro i j h; dsimp only at h; omega) (by intro i j h; dsimp only at h; omega)
    (by intro i j; omega)
  obtain ⟨a, hap, ha'⟩ := match_room hp hx
  obtain ⟨b, hbp, hb'⟩ := match_room hp hy
  have he (i) : x i ∈ Eᗮ := (Submodule.mem_orthogonal _ _).mpr fun y hy' ↦
    inner_eq_zero_symm.mp (hE hy' _ (hm i))
  have hbE : ∀ y ∈ E, b y = y := fun y hy' ↦ hb' y (hE hy')
  let t : ℕ → H := fun i ↦ b⁻¹ (g (x (2 * i)))
  have ht (i) : t i ∈ (D ⊔ E)ᗮ := by
    refine perp_sup (ortho_basis p (fun j ↦ ?_)) (fits (fixes_inv hbE) (fits hg (he _)))
    change inner ℂ ((toLIE b).symm (g (x (2 * i)))) ↑(p j) = 0
    rw [LinearIsometryEquiv.inner_map_eq_flip]
    change inner ℂ (g (x (2 * i))) (b (p j)) = 0
    rw [hbp]
    exact cross _ _ (by omega)
  have hn : Orthonormal ℂ t :=
    ((ho.comp (fun i ↦ 2 * i) (by intro i j h; dsimp only at h; omega)).comp_linearIsometryEquiv
      (toLIE g)).comp_linearIsometryEquiv (toLIE b).symm
  refine ⟨a, b, ha', hb', ?_⟩
  have ht' := room_of_subseq ht hn (fun i ↦ 2 * i) (fun i ↦ 2 * i + 1)
    (by intro i j h; dsimp only at h; omega) (by intro i j h; dsimp only at h; omega)
    (by intro i j; omega)
  convert ht' using 1
  funext i
  rw [UnitarySOT.mul_apply, UnitarySOT.mul_apply, hap, show 4 * i = 2 * (2 * i) by omega]

/-- The stabilizer of E is a product of five elements alternately supported on A
and fixing D and E pointwise, provided D has infinite dimension and codimension in A. -/
public theorem generate_stabilizer (A D E : Submodule ℂ H) (hA : IsClosed (A : Set H))
    (hD : IsClosed (D : Set H)) (hDE : D ≤ A) (hE : E ≤ Aᗮ) (_he : FiniteDimensional ℂ E)
    (hd : ¬ FiniteDimensional ℂ D) (hr : ¬ FiniteDimensional ℂ (A ⊓ Dᗮ : Submodule ℂ H))
    (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) :
    ∃ a b c d e : UnitarySOT H, (∀ x ∈ Aᗮ, a x = x) ∧ (∀ x ∈ Aᗮ, b x = x) ∧
      (∀ x ∈ Aᗮ, c x = x) ∧ (∀ x ∈ D ⊔ E, d x = x) ∧
      (∀ x ∈ D ⊔ E, e x = x) ∧ g = a * d * b * e * c := by
  let R := A ⊓ Dᗮ
  have hR : IsClosed (R : Set H) := hA.inter D.isClosed_orthogonal
  have : CompleteSpace A := hA.isComplete.completeSpace_coe
  have : CompleteSpace D := hD.isComplete.completeSpace_coe
  have : CompleteSpace R := hR.isComplete.completeSpace_coe
  have ha : ¬ FiniteDimensional ℂ A :=
    fun hf ↦ hd (Submodule.finiteDimensional_of_le hDE)
  obtain ⟨p⟩ := countable_basis hd
  obtain ⟨r⟩ := countable_basis (H := R) hr
  have ho : Orthonormal ℂ (fun i ↦ (r i : H)) := r.orthonormal.comp_linearIsometry R.subtypeₗᵢ
  have hp : Room A (fun i ↦ (p i : H)) :=
    ⟨fun i ↦ hDE (p i).property, p.orthonormal.comp_linearIsometry D.subtypeₗᵢ,
      fun i ↦ (r i : H), fun i ↦ (r i).property.1, ho, fun i j ↦
      (r j).property.2 _ (p i).property⟩
  have hz := room_of_subseq (A := R) (x := fun i ↦ (r i : H)) (fun i ↦ (r i).property) ho
    (fun i ↦ 2 * i) (fun i ↦ 2 * i + 1)
    (by intro i j h; dsimp only at h; omega) (by intro i j h; dsimp only at h; omega)
    (by intro i j; omega)
  have hrb : R ≤ (D ⊔ E)ᗮ := fun _ hx ↦ perp_sup hx.2
    ((Submodule.mem_orthogonal' _ _).mpr fun _ hy ↦ hE hy _ hx.1)
  obtain ⟨a, b, ha', hb', hk⟩ := move_frame ha hE p hp g hg
  let k := b⁻¹ * g * a
  obtain ⟨u, hu, hu'⟩ := match_room hk (room_map hz hrb)
  obtain ⟨v, hv, hv'⟩ := match_room (room_map hz (show R ≤ A from inf_le_left)) hp
  have huf (x) (hx : x ∈ D ⊔ E) : u x = x := hu' x (fun y hy ↦
    inner_eq_zero_symm.mp (hy x hx))
  have hfix : ∀ x ∈ D ⊔ E, (v * u * k) x = x := by
    apply fixes_sup
    · apply fixes_basis p
      intro i
      change v (u ((b⁻¹ * g * a) (p i))) = _
      rw [hu, hv]
    · intro x hx
      change v (u (b⁻¹ (g (a x)))) = x
      rw [ha' x (hE hx), hg x hx, fixes_inv hb' x (hE hx), huf x (Submodule.mem_sup_right hx),
        hv' x (hE hx)]
  refine ⟨b, v⁻¹, a⁻¹, u⁻¹, v * u * k, hb', fixes_inv hv', fixes_inv ha', fixes_inv huf,
    hfix, ?_⟩
  dsimp only [k]
  simp only [mul_assoc, inv_mul_cancel_left, mul_inv_cancel_left, mul_inv_cancel, mul_one]

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end _Consolidated_002

-- Source: TbeOp1978.lean
section _Consolidated_003

/-!
# The infinite symmetric group does not have Kirchberg's property

The infinite symmetric group `S_∞ = Equiv.Perm ℕ`, with the topology of pointwise convergence,
does not have Kirchberg's property: there are commuting finite families `a` and `b` in `S_∞` that
cannot be approximated by commuting families generating relatively compact subgroups.

Let `Q` be the countable group of permutations of `ℚ` generated by `α : x ↦ x + 1`, `β : x ↦ 2x`
and the parity swap `γ` exchanging `2j` and `2j + 1` for integers `j`. Then `β α β⁻¹ = α²` and
`γ α² = α² γ`, but `γ α ≠ α γ`. Identify `Q` with `ℕ`, and let `a` and `b` be the left and right
translations of `Q` by the three generators. If `a'` is close to `a` and `b'` is close to `b`, every
element of `a'` commutes with every element of `b'`, and `a'` generates a relatively compact
subgroup `Λ`, then the orbit `O` of the identity of `Q` under `Λ` is finite, `O` is contained in
the orbit of the identity under the group generated by `b'`, and so the two relations hold on all
of `O`. In the finite group of permutations of `O`, the relations force `α` to have odd order, so
`α` is a power of `α²` and commutes with `γ`; but closeness forces the commutator of `γ` and `α`
to move the identity of `Q`.

Only the relative compactness of the subgroup generated by `a'` is used. So the conclusion also
holds for the formulation of Kirchberg's property in which a homomorphism `F_∞ × F_∞ → G` is to be
approximated pointwise by homomorphisms with relatively compact range (Pestov and Uspenskij), which
asks for more.

Source: V. Pestov, Forty-plus annotated questions about large topological groups, in Open Problems
in Topology II (E. Pearl, ed.), Elsevier 2007, Chapter 44, Question 42(a), p. 448, and the
definition of Kirchberg's property preceding it (read, in the preprint version).

The construction (left and right regular representations of the group generated by `x ↦ x + 1`,
`x ↦ 2x` and a parity swap on the rationals, a group in which a nontrivial commutator is forced to
vanish on every finite orbit) and the argument were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. No published
answer to the question was found. Not claimed as new (it may well be known); not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Equiv Topology
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1978

/-- In a finite group, if `b a b⁻¹ = a²` and `c` commutes with `a²`, then `c` commutes with `a`:
the first relation forces `a` to have odd order, so `a` is a power of `a²`. -/
theorem commute_of_conj_eq_sq {H : Type*} [Group H] [Finite H] {a b c : H}
    (h₁ : b * a * b⁻¹ = a ^ 2) (h₂ : c * a ^ 2 = a ^ 2 * c) : c * a = a * c := by
  have hd : 0 < orderOf a := orderOf_pos a
  have hconj : orderOf (a ^ 2) = orderOf a := by
    rw [← h₁]
    exact (SemiconjBy.orderOf_eq b (show b * a = b * a * b⁻¹ * b by group)).symm
  have hdiv : orderOf a / Nat.gcd (orderOf a) 2 = orderOf a :=
    (orderOf_pow' a two_ne_zero).symm.trans hconj
  rw [Nat.div_eq_self] at hdiv
  have hodd : Odd (orderOf a) := Nat.coprime_two_right.1 (hdiv.resolve_left hd.ne')
  obtain ⟨k, hk⟩ := hodd
  have ha : (a ^ 2) ^ (k + 1) = a := by
    rw [← pow_mul, show 2 * (k + 1) = orderOf a + 1 by omega, pow_succ, pow_orderOf_eq_one,
      one_mul]
  have := (Commute.pow_right (h₂ : Commute c (a ^ 2)) (k + 1)).eq
  rwa [ha] at this

/-- The obstruction. Let `a'` and `b'` be triples of permutations of `X` such that every `a' i`
commutes with every `b' j`, each `a' i` sends `o` to where `(b' i)⁻¹` sends it, the words
`β α β⁻¹ α⁻²` and `γ α² γ⁻¹ α⁻²` in `α = a' 0`, `β = a' 1`, `γ = a' 2` fix `o` while
`γ α γ⁻¹ α⁻¹` moves it. Then the orbit of `o` under the group generated by `a'` is infinite. -/
theorem obstruction {X : Type*} (a' b' : Fin 3 → Perm X) (o : X)
    (hcomm : ∀ i j, a' i * b' j = b' j * a' i) (hpt : ∀ i, a' i o = (b' i)⁻¹ o)
    (hr₁ : (a' 1 * a' 0 * (a' 1)⁻¹ * (a' 0 ^ 2)⁻¹) o = o)
    (hr₂ : (a' 2 * a' 0 ^ 2 * (a' 2)⁻¹ * (a' 0 ^ 2)⁻¹) o = o)
    (hc : (a' 2 * a' 0 * (a' 2)⁻¹ * (a' 0)⁻¹) o ≠ o) :
    ¬ (MulAction.orbit (Subgroup.closure (range a')) o).Finite := by
  intro hfin
  set Λ := Subgroup.closure (range a')
  set Ρ := Subgroup.closure (range b')
  have hΡ : ∀ v ∈ Ρ, ∀ i, a' i * v = v * a' i := by
    intro v hv
    induction hv using Subgroup.closure_induction with
    | mem x hx => obtain ⟨j, rfl⟩ := hx; exact fun i => hcomm i j
    | one => simp only [mul_one, one_mul, implies_true]
    | mul x y _ _ hx hy => intro i; rw [← mul_assoc, hx i, mul_assoc, hy i, mul_assoc]
    | inv x _ hx => intro i; rw [mul_inv_eq_iff_eq_mul, mul_assoc, hx i, inv_mul_cancel_left]
  have hΛ : ∀ w ∈ Λ, ∀ v ∈ Ρ, w * v = v * w := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem x hx => obtain ⟨i, rfl⟩ := hx; exact fun v hv => hΡ v hv i
    | one => simp only [one_mul, mul_one, implies_true]
    | mul x y _ _ hx hy =>
      intro v hv; rw [mul_assoc, hy v hv, ← mul_assoc, hx v hv, mul_assoc]
    | inv x _ hx =>
      intro v hv; rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, hx v hv, mul_inv_cancel_right]
  have horb : ∀ w ∈ Λ, ∃ v ∈ Ρ, w o = v o := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      exact ⟨(b' i)⁻¹, inv_mem (Subgroup.subset_closure ⟨i, rfl⟩), hpt i⟩
    | one => exact ⟨1, one_mem _, rfl⟩
    | mul x y hx _ ihx ihy =>
      obtain ⟨vx, hvx, hx'⟩ := ihx
      obtain ⟨vy, hvy, hy'⟩ := ihy
      refine ⟨vy * vx, mul_mem hvy hvx, ?_⟩
      rw [Perm.mul_apply, hy', ← Perm.mul_apply, hΛ x hx vy hvy, Perm.mul_apply, hx',
        Perm.mul_apply]
    | inv x hx ih =>
      obtain ⟨v, hv, hxv⟩ := ih
      refine ⟨v⁻¹, inv_mem hv, Perm.inv_eq_iff_eq.2 ?_⟩
      rw [← Perm.mul_apply, hΛ x hx _ (inv_mem hv), Perm.mul_apply, hxv]
      simp only [Perm.coe_inv, symm_apply_apply]
  have hfix : ∀ r ∈ Λ, r o = o → ∀ y ∈ MulAction.orbit Λ o, r y = y := by
    rintro r hr hro _ ⟨w, rfl⟩
    obtain ⟨v, hv, hwv⟩ := horb w w.property
    change r ((w : Perm X) o) = (w : Perm X) o
    rw [hwv, ← Perm.mul_apply, hΛ r hr v hv, Perm.mul_apply, hro]
  have : Finite (MulAction.orbit Λ o) := hfin.to_subtype
  let ρ := MulAction.toPermHom Λ (MulAction.orbit Λ o)
  have key : ∀ r : Λ, (r : Perm X) o = o → ρ r = 1 := by
    intro r hr
    ext ⟨y, hy⟩
    rw [MulAction.toPermHom_apply, MulAction.toPerm_apply, MulAction.orbit.coe_smul]
    exact hfix r r.property hr y hy
  let gA : Λ := ⟨a' 0, Subgroup.subset_closure ⟨0, rfl⟩⟩
  let gB : Λ := ⟨a' 1, Subgroup.subset_closure ⟨1, rfl⟩⟩
  let gC : Λ := ⟨a' 2, Subgroup.subset_closure ⟨2, rfl⟩⟩
  have h₁ : ρ gB * ρ gA * (ρ gB)⁻¹ = ρ gA ^ 2 := by
    have := key (gB * gA * gB⁻¹ * (gA ^ 2)⁻¹) (by
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_pow]; exact hr₁)
    simp only [map_mul, map_inv, map_pow] at this
    exact mul_inv_eq_one.1 this
  have h₂ : ρ gC * ρ gA ^ 2 = ρ gA ^ 2 * ρ gC := by
    have := key (gC * gA ^ 2 * gC⁻¹ * (gA ^ 2)⁻¹) (by
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_pow]; exact hr₂)
    simp only [map_mul, map_inv, map_pow] at this
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at this
    exact this
  have h₃ : ρ (gC * gA * gC⁻¹ * gA⁻¹) = 1 := by
    simp only [map_mul, map_inv]
    rw [commute_of_conj_eq_sq h₁ h₂, mul_inv_cancel_right, mul_inv_cancel]
  have := congrArg (fun p : Perm (MulAction.orbit Λ o) => (p ⟨o, MulAction.mem_orbit_self o⟩ : X))
    h₃
  simp only [ρ, MulAction.toPermHom_apply, MulAction.toPerm_apply, MulAction.orbit.coe_smul,
    Perm.one_apply, Subgroup.smul_def, Perm.smul_def, Subgroup.coe_mul, Subgroup.coe_inv] at this
  exact hc this

/-- The topology of pointwise convergence on `Equiv.Perm ℕ` does not have Kirchberg's property. -/
theorem not_hasKirchbergProperty :
    letI := Perm.pointwiseTopology ℕ; ¬ HasKirchbergProperty (Perm ℕ) := by
  let := Perm.pointwiseTopology ℕ
  intro hK
  obtain ⟨ι⟩ : Nonempty (paritySwapGroup ≃ ℕ) :=
    ⟨(nonempty_denumerable paritySwapGroup).some.eqv⟩
  let s : Fin 3 → paritySwapGroup := ![ga, gb, gc]
  let a : Fin 3 → Perm ℕ := fun i => ι.permCongr (Equiv.mulLeft (s i))
  let b : Fin 3 → Perm ℕ := fun j => ι.permCongr (Equiv.mulRight (s j)⁻¹)
  have hab : ∀ i j, a i * b j = b j * a i := by
    intro i j
    ext n
    simp only [Perm.coe_mul, Function.comp_apply, permCongr_apply, coe_mulRight, symm_apply_apply,
        coe_mulLeft, mul_assoc, a, b]
  -- The prescription set.
  let P : List paritySwapGroup :=
    [1, ga, gb, gc, ga⁻¹ * 1, ga⁻¹ * (ga⁻¹ * 1), gb⁻¹ * (ga⁻¹ * (ga⁻¹ * 1)),
      ga * (gb⁻¹ * (ga⁻¹ * (ga⁻¹ * 1))), gc⁻¹ * (ga⁻¹ * (ga⁻¹ * 1)),
      ga * (gc⁻¹ * (ga⁻¹ * (ga⁻¹ * 1))), ga * (ga * (gc⁻¹ * (ga⁻¹ * (ga⁻¹ * 1)))),
      gc⁻¹ * (ga⁻¹ * 1), ga * (gc⁻¹ * (ga⁻¹ * 1))]
  let F : Finset ℕ := (P.map ι).toFinset
  let U : Set (Perm ℕ) := {h | ∀ n ∈ F, h n = n}
  have hU : IsOpen U := by
    rw [isOpen_pointwiseTopology_iff]
    intro g hg
    exact ⟨F, fun h hh n hn => (hh n hn).trans (hg n hn)⟩
  obtain ⟨a', b', ha', hb', hcomm, hcpt, -⟩ := hK 3 3 a b hab U hU (fun n _ => rfl)
  have hA : ∀ i, ∀ x ∈ P, a' i (ι x) = ι (s i * x) := by
    intro i x hx
    have h := ha' i (ι x) (List.mem_toFinset.2 (List.mem_map_of_mem hx))
    rw [Perm.mul_apply, Perm.inv_eq_iff_eq] at h
    rw [h]
    simp only [permCongr_apply, symm_apply_apply, coe_mulLeft, a]
  have hB : ∀ j, ∀ x ∈ P, b' j (ι x) = ι (x * (s j)⁻¹) := by
    intro j x hx
    have h := hb' j (ι x) (List.mem_toFinset.2 (List.mem_map_of_mem hx))
    rw [Perm.mul_apply, Perm.inv_eq_iff_eq] at h
    rw [h]
    simp only [permCongr_apply, symm_apply_apply, coe_mulRight, b]
  have hAinv : ∀ i x, (s i)⁻¹ * x ∈ P → (a' i)⁻¹ (ι x) = ι ((s i)⁻¹ * x) := by
    intro i x hx
    rw [Perm.inv_eq_iff_eq, hA i _ hx, mul_inv_cancel_left]
  have hs : ∀ i, s i ∈ P := by
    intro i
    fin_cases i <;> simp [P, s]
  have hpt : ∀ i, a' i (ι 1) = (b' i)⁻¹ (ι 1) := by
    intro i
    rw [hA i 1 (by simp [P]), Perm.eq_inv_iff_eq, mul_one, hB i _ (hs i), mul_inv_cancel]
  have hr₁ : (a' 1 * a' 0 * (a' 1)⁻¹ * (a' 0 ^ 2)⁻¹) (ι 1) = ι 1 := by
    simp only [pow_two, mul_inv_rev, Perm.mul_apply]
    rw [hAinv 0 _ (by simp [P, s]), hAinv 0 _ (by simp [P, s]), hAinv 1 _ (by simp [P, s]),
      hA 0 _ (by simp [P, s]), hA 1 _ (by simp [P, s])]
    congr 1
    convert gb_mul_ga_mul_gb_inv using 1
    simp only [s, Matrix.cons_val_zero, Matrix.cons_val_one]
    group
  have hr₂ : (a' 2 * a' 0 ^ 2 * (a' 2)⁻¹ * (a' 0 ^ 2)⁻¹) (ι 1) = ι 1 := by
    simp only [pow_two, mul_inv_rev, Perm.mul_apply]
    rw [hAinv 0 _ (by simp [P, s]), hAinv 0 _ (by simp [P, s]), hAinv 2 _ (by simp [P, s]),
      hA 0 _ (by simp [P, s]), hA 0 _ (by simp [P, s]), hA 2 _ (by simp [P, s])]
    congr 1
    convert gc_mul_ga_sq_mul_gc_inv using 1
    simp only [s, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons,
      pow_two, mul_inv_rev, mul_one, mul_assoc]
  have hc : (a' 2 * a' 0 * (a' 2)⁻¹ * (a' 0)⁻¹) (ι 1) ≠ ι 1 := by
    simp only [Perm.mul_apply]
    rw [hAinv 0 _ (by simp [P, s]), hAinv 2 _ (by simp [P, s]), hA 0 _ (by simp [P, s]),
      hA 2 _ (by simp [P, s])]
    intro h
    refine gc_mul_ga_mul_gc_inv_ne ?_
    rw [← ι.injective h]
    simp only [s, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons]
    group
  refine obstruction a' b' (ι 1) hcomm hpt hr₁ hr₂ hc ?_
  have hev : Continuous fun h : Perm ℕ => h (ι 1) :=
    continuous_discrete_rng.2 fun y => Perm.isOpen_pointwiseTopology_setOf_apply_eq (ι 1) y
  refine ((hcpt.image hev).finite_of_discrete).subset ?_
  rintro _ ⟨w, rfl⟩
  exact ⟨w, subset_closure w.property, rfl⟩

/-- Pestov's Question 42(a) has a negative answer: the infinite symmetric group `S_∞`, with the
topology of pointwise convergence, does not have Kirchberg's property. -/
theorem disproved : ¬ PestovInfiniteSymmetricGroupKirchbergProperty := fun h =>
  not_hasKirchbergProperty (@h (Perm ℕ) _ (Perm.pointwiseTopology ℕ) (Equiv.refl _)
    Perm.isTopologicalGroup_pointwiseTopology (fun _ _ => rfl) isOpen_pointwiseTopology_iff)

end TopologyByExample.OpenProblems.Solutions.TbeOp1978

end
end _Consolidated_003

-- Source: ReflexiveRepresentability/Quotient.lean
section _Consolidated_004

/-!
# Every normed space is a quotient of a reflexively representable group

For a set `S`, let `ExpL1Group S` be the group of finitely supported functions `S →₀ ℝ` with the
invariant metric `d (x, y) = √(2 (1 - exp (-‖x - y‖₁)))`. This metric is the distance between the
images of `x` and `y` in the GNS space of the positive definite function `exp (-‖·‖₁)`, so the
group is reflexively representable; its topology is that of the `ℓ₁` norm.

For a real normed space `E` and `S` its unit sphere, the homomorphism
`x ↦ ∑ₛ x s • s : ExpL1Group S → E` is continuous, open and surjective. Hence every real normed
space, as an additive topological group, is a quotient of a reflexively representable group. With
the theorem of Ferri and Galindo that `c₀` is not reflexively representable, this shows that
quotients of reflexively representable groups need not be reflexively representable, as Ferri and
Galindo observed (using `ℓ₁` and Schoenberg's theorem that `exp (-‖·‖)` is positive definite on
`ℓ₁`). We use a dense subgroup of `ℓ₁(S)` instead of `ℓ₁` and prove the positive definiteness
needed directly.

## Main results

* `isReflexivelyRep_expL1Group`: `ExpL1Group S` is reflexively representable.
* `sphereSum`: the homomorphism onto `E`, with `continuous_sphereSum`, `isOpenMap_sphereSum` and
  `surjective_sphereSum`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Real
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

/-- The finitely supported real functions on `S`, with the metric
`√(2 (1 - exp (-‖x - y‖₁)))` (defined below). -/
def ExpL1Group (S : Type*) : Type _ := S →₀ ℝ

namespace ExpL1Group

variable {S : Type*}

noncomputable instance : AddCommGroup (ExpL1Group S) := inferInstanceAs (AddCommGroup (S →₀ ℝ))

noncomputable instance : Module ℝ (ExpL1Group S) := inferInstanceAs (Module ℝ (S →₀ ℝ))

/-- The identification of `ExpL1Group S` with `S →₀ ℝ`. -/
noncomputable def equiv : (S →₀ ℝ) ≃ₗ[ℝ] ExpL1Group S := LinearEquiv.refl ℝ (S →₀ ℝ)

/-- The `ℓ₁` norm. -/
noncomputable def l1 (x : ExpL1Group S) : ℝ := ((equiv.symm x : S →₀ ℝ).sum fun _ a => |a|)

theorem l1_nonneg (x : ExpL1Group S) : 0 ≤ l1 x :=
  Finsupp.sum_nonneg fun _ _ => abs_nonneg _

@[simp] theorem l1_zero : l1 (0 : ExpL1Group S) = 0 := by simp [l1]

theorem l1_eq_zero {x : ExpL1Group S} (hx : l1 x = 0) : x = 0 := by
  rw [l1, Finsupp.sum, Finset.sum_eq_zero_iff_of_nonneg fun _ _ => abs_nonneg _] at hx
  apply equiv.symm.injective
  ext s
  by_contra h
  exact (Finsupp.mem_support_iff.1 (Finsupp.mem_support_iff.2 h)) (abs_eq_zero.1 (hx s
    (Finsupp.mem_support_iff.2 h)))

theorem l1_single (s : S) (a : ℝ) : l1 (equiv (Finsupp.single s a)) = |a| := by
  simp only [l1, LinearEquiv.symm_apply_apply, abs_zero, Finsupp.sum_single_index]

/-- The positive definite function `exp (-‖x‖₁)`. -/
noncomputable def expL1 (S : Type*) : PosDefFun (ExpL1Group S) :=
  ⟨fun x => exp (-l1 x), by
    have := posSemidef_exp_neg_sum_abs_sub S
    exact this⟩

theorem expL1_apply (x : ExpL1Group S) : expL1 S x = exp (-l1 x) := rfl

/-- The invariant norm `√(2 (1 - exp (-‖x‖₁)))`. -/
noncomputable def normFun (x : ExpL1Group S) : ℝ := √(2 * (1 - exp (-l1 x)))

theorem norm_gnsVec_sub_eq (x y : ExpL1Group S) :
    ‖gnsVec (expL1 S) x - gnsVec (expL1 S) y‖ = normFun (x - y) := by
  rw [norm_gnsVec_sub, normFun, expL1_apply, expL1_apply, l1_zero, neg_zero, exp_zero]

theorem normFun_eq (x : ExpL1Group S) :
    normFun x = ‖gnsVec (expL1 S) x - gnsVec (expL1 S) 0‖ := by
  rw [norm_gnsVec_sub_eq, sub_zero]

/-- The invariant norm of `ExpL1Group S`, as an additive group norm. -/
noncomputable def addGroupNorm : AddGroupNorm (ExpL1Group S) where
  toFun := normFun
  map_zero' := by simp only [normFun, l1_zero, neg_zero, exp_zero, sub_self, mul_zero, sqrt_zero]
  add_le' x y := by
    rw [normFun_eq, normFun_eq, normFun_eq]
    calc ‖gnsVec (expL1 S) (x + y) - gnsVec (expL1 S) 0‖
        ≤ ‖gnsVec (expL1 S) (x + y) - gnsVec (expL1 S) y‖ +
          ‖gnsVec (expL1 S) y - gnsVec (expL1 S) 0‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ = _ := by rw [norm_gnsVec_sub_eq, add_sub_cancel_right, normFun_eq]
  neg' x := by
    have h1 := norm_gnsVec_sub_eq (S := S) 0 x
    rw [norm_sub_rev, norm_gnsVec_sub_eq, sub_zero, zero_sub] at h1
    exact h1.symm
  eq_zero_of_map_eq_zero' x hx := by
    apply l1_eq_zero
    have h : 2 * (1 - exp (-l1 x)) = 0 := by
      have := Real.sqrt_eq_zero'.1 hx
      have h2 : 0 ≤ 2 * (1 - exp (-l1 x)) := by
        have := exp_le_one_iff.2 (neg_nonpos.2 (l1_nonneg x))
        linarith
      linarith
    have : exp (-l1 x) = 1 := by linarith
    have := exp_eq_one_iff _ |>.1 this
    linarith

noncomputable instance : NormedAddCommGroup (ExpL1Group S) := addGroupNorm.toNormedAddCommGroup

theorem norm_eq (x : ExpL1Group S) : ‖x‖ = √(2 * (1 - exp (-l1 x))) := rfl

theorem norm_sq (x : ExpL1Group S) : ‖x‖ ^ 2 = 2 * (1 - exp (-l1 x)) := by
  rw [norm_eq, sq_sqrt]
  have := exp_le_one_iff.2 (neg_nonpos.2 (l1_nonneg x))
  linarith

theorem norm_lt_of_l1_lt {x : ExpL1Group S} {ε : ℝ} (hε : 0 < ε) (hx : l1 x < ε ^ 2 / 2) :
    ‖x‖ < ε := by
  refine (sq_lt_sq₀ (norm_nonneg x) hε.le).1 ?_
  rw [norm_sq]
  have := add_one_le_exp (-l1 x)
  linarith

theorem l1_lt_of_norm_lt {x : ExpL1Group S} {ε : ℝ}
    (hx : ‖x‖ < √(2 * (1 - exp (-ε)))) : l1 x < ε := by
  have h := (sq_lt_sq' (by linarith [norm_nonneg x, sqrt_nonneg (2 * (1 - exp (-ε)))]) hx)
  rw [norm_sq, sq_sqrt] at h
  · have : exp (-ε) < exp (-l1 x) := by linarith
    have := exp_lt_exp.1 this
    linarith
  · by_contra h'
    have := sqrt_eq_zero'.2 (le_of_lt (not_le.1 h'))
    rw [this] at hx
    exact absurd hx (not_lt.2 (norm_nonneg x))

theorem isometry_gnsVec : Isometry (gnsVec (expL1 S)) :=
  Isometry.of_dist_eq fun x y => by
    rw [dist_eq_norm, dist_eq_norm, norm_gnsVec_sub_eq]
    rfl

theorem continuous_expL1 : Continuous (expL1 S).toFun := by
  have : (expL1 S).toFun = fun x => 1 - ‖x‖ ^ 2 / 2 := by
    ext x
    rw [norm_sq]
    change exp (-l1 x) = _
    ring
  rw [this]
  fun_prop

/-- `ExpL1Group S` is reflexively representable. -/
theorem isReflexivelyRep_expL1Group (S : Type) : IsReflexivelyRep (Multiplicative (ExpL1Group S)) :=
  isReflexivelyRep_of_posDefFun (expL1 S) continuous_expL1
    isometry_gnsVec.isUniformInducing.isInducing

end ExpL1Group

open ExpL1Group

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The homomorphism `x ↦ ∑ₛ x s • s` from `ExpL1Group` of the unit sphere of `E` onto `E`. -/
noncomputable def sphereSum : ExpL1Group (Metric.sphere (0 : E) 1) →+ E :=
  (Finsupp.linearCombination ℝ fun s : Metric.sphere (0 : E) 1 => (s : E)).toAddMonoidHom.comp
    (ExpL1Group.equiv.symm : ExpL1Group _ ≃ₗ[ℝ] _).toLinearMap.toAddMonoidHom

variable {E}

theorem norm_sphereSum_le (x : ExpL1Group (Metric.sphere (0 : E) 1)) :
    ‖sphereSum E x‖ ≤ l1 x := by
  simp only [sphereSum, AddMonoidHom.coe_comp, comp_apply, LinearMap.toAddMonoidHom_coe,
    LinearEquiv.coe_toLinearMap, Finsupp.linearCombination_apply, l1]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun s _ => ?_)
  rw [norm_smul, norm_eq_of_mem_sphere s, mul_one, Real.norm_eq_abs]

theorem exists_sphereSum_eq (q : E) :
    ∃ x : ExpL1Group (Metric.sphere (0 : E) 1), sphereSum E x = q ∧ l1 x ≤ ‖q‖ := by
  rcases eq_or_ne q 0 with rfl | hq
  · exact ⟨0, map_zero _, by simp⟩
  · have hq' : ‖q‖ ≠ 0 := norm_ne_zero_iff.2 hq
    refine ⟨ExpL1Group.equiv (Finsupp.single ⟨‖q‖⁻¹ • q, by
      simp [norm_smul, hq']⟩ ‖q‖), ?_, by rw [l1_single, abs_norm]⟩
    simp only [sphereSum, AddMonoidHom.coe_comp, LinearMap.toAddMonoidHom_coe,
        LinearEquiv.coe_toLinearMap, comp_apply, LinearEquiv.symm_apply_apply,
        Finsupp.linearCombination_single, smul_smul, ne_eq, hq', not_false_eq_true,
        mul_inv_cancel₀, one_smul]

theorem surjective_sphereSum : Surjective (sphereSum E) :=
  fun q => (exists_sphereSum_eq q).imp fun _ h => h.1

theorem continuous_sphereSum : Continuous (sphereSum E) := by
  refine continuous_of_continuousAt_zero _ ?_
  rw [ContinuousAt, map_zero, Metric.tendsto_nhds_nhds]
  intro ε hε
  refine ⟨√(2 * (1 - exp (-ε))), sqrt_pos.2 ?_, fun x hx => ?_⟩
  · have := exp_lt_one_iff.2 (neg_lt_zero.2 hε)
    linarith
  · rw [dist_zero_right] at hx ⊢
    exact (norm_sphereSum_le x).trans_lt (l1_lt_of_norm_lt hx)

theorem isOpenMap_sphereSum : IsOpenMap (sphereSum E) := by
  rw [isOpenMap_iff_nhds_le]
  intro x U hU
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 (Filter.mem_map.1 hU)
  refine Metric.mem_nhds_iff.2 ⟨ε ^ 2 / 2, by positivity, fun q hq => ?_⟩
  obtain ⟨y, hy, hyl⟩ := exists_sphereSum_eq (q - sphereSum E x)
  have hxy : x + y ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]
    refine norm_lt_of_l1_lt hε (hyl.trans_lt ?_)
    rwa [Metric.mem_ball, dist_eq_norm] at hq
  have := hεU hxy
  rwa [Set.mem_preimage, map_add, hy, add_sub_cancel] at this

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_004

-- Source: TbeOp1151/Special.lean
section _Consolidated_005

/-!
# Restricting Chu quasi-representations to the unit quaternions

The alternating line in the tensor square of the two-dimensional representation is fixed.
After adjoining the trivial representation a unitary can exchange that line with the new
coordinate. Preserving this intertwining relation forces the determinant of the restricted
quasi-representation to be one. The first row then determines the entire matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Opit2Ch38To55 TbeOp0464

variable {n : ℕ}

private abbrev Sq (n : ℕ) := Fin n → Fin n → ℂ

private def adj (A : Sq n) : Sq n := fun i j ↦ star (A j i)

private theorem unitary_adj (A : UnitaryMatrix n) : matMul A.val (adj A.val) = matId n := by
  funext i j
  exact A.property i j

private def twice (A : Sq n) : Sq (n * n) := fun i j ↦
  let a : Fin n × Fin n := finProdFinEquiv.symm i
  let b : Fin n × Fin n := finProdFinEquiv.symm j
  A a.1 b.1 * A a.2 b.2

private theorem twice_apply (A : Sq n) (a b : Fin n × Fin n) :
    twice A (finProdFinEquiv a) (finProdFinEquiv b) = A a.1 b.1 * A a.2 b.2 := by
  simp only [twice, Equiv.symm_apply_apply]

private theorem twice_id : twice (matId n) = matId (n * n) := by
  funext i j
  obtain ⟨⟨a, b⟩, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨⟨c, d⟩, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  by_cases h : a = c <;> simp [twice_apply, matId, h]

private theorem twice_mul (A B : Sq n) :
    twice (matMul A B) = matMul (twice A) (twice B) := by
  funext i j
  obtain ⟨a, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨b, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  rw [twice_apply]
  unfold matMul
  rw [Finset.sum_mul_sum, ← (finProdFinEquiv (m := n) (n := n)).sum_comp,
    Fintype.sum_prod_type]
  simp only [twice_apply]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ mul_mul_mul_comm _ _ _ _

private def tensorSquare (π : FinUnitaryRep G n) : FinUnitaryRep G (n * n) :=
  ⟨⟨fun g ↦ ⟨twice (π.val g).val, by
      have ha (A : Sq n) : adj (twice A) = twice (adj A) := by
        funext i j
        simp only [adj, twice, finProdFinEquiv_symm_apply, star_mul', RCLike.star_def]
      have hu : matMul (twice (π.val g).val) (adj (twice (π.val g).val)) = matId (n * n) := by
        rw [ha, ← twice_mul, unitary_adj, twice_id]
      exact fun i j ↦ congrFun (congrFun hu i) j⟩, continuous_of_discreteTopology⟩,
    by change twice (π.val 1).val = _; rw [π.property.1, twice_id],
    fun g h ↦ by
      change twice (π.val (g * h)).val = matMul (twice (π.val g).val) (twice (π.val h).val)
      rw [π.property.2, twice_mul]⟩

private theorem tensorSquare_apply (p : ChuQuasiDual G) (π : FinUnitaryRep G n) :
    (p.val _ (tensorSquare π)).val = twice (p.val n π).val := by
  funext i j
  obtain ⟨a, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨b, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  rw [twice_apply]
  exact p.property.2.2 n n finProdFinEquiv π π (tensorSquare π)
    (fun g ↦ twice_apply (π.val g).val) a b

private def trivRep : FinUnitaryRep G 1 :=
  ⟨⟨fun _ ↦ ⟨fun _ _ ↦ 1, by simp⟩,
    continuous_of_discreteTopology⟩, by
      funext i j
      simp only [RCLike.star_def, ContinuousMap.coe_mk, Subsingleton.elim i j, matId, ↓reduceIte],
    fun g h ↦ by funext i j; simp [matMul]⟩

private theorem trivRep_apply (p : ChuQuasiDual G) : (p.val 1 trivRep).val 0 0 = 1 := by
  have ht := p.property.2.2 1 1 finProdFinEquiv trivRep trivRep trivRep
    (fun _ _ _ ↦ (one_mul (1 : ℂ)).symm) (0, 0) (0, 0)
  change (p.val 1 trivRep).val 0 0 = (p.val 1 trivRep).val 0 0 * (p.val 1 trivRep).val 0 0 at ht
  have hn : (p.val 1 trivRep).val 0 0 ≠ 0 := by
    intro he
    have hu := (p.val 1 trivRep).property 0 0
    simp only [Finset.univ_unique, Fin.default_eq_zero, Fin.isValue, RCLike.star_def,
        Finset.sum_singleton, he, map_zero, mul_zero, ↓reduceIte, zero_ne_one] at hu
  exact mul_left_cancel₀ hn (ht.symm.trans (mul_one _).symm)

private def pad (A : Sq n) : Sq (n + 1) :=
  Fin.lastCases (Fin.lastCases 1 fun _ ↦ 0) fun i ↦ Fin.lastCases 0 (A i)

private theorem pad_id : pad (matId n) = matId (n + 1) := by
  funext i j
  have h (i : Fin n) : Fin.last n ≠ i.castSucc := (Fin.castSucc_ne_last _).symm
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp [pad, matId, h]

private theorem pad_mul (A B : Sq n) :
    pad (matMul A B) = matMul (pad A) (pad B) := by
  funext i j
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;>
    simp [pad, matMul, Fin.sum_univ_castSucc]

private def plusTriv (π : FinUnitaryRep G n) : FinUnitaryRep G (n + 1) :=
  ⟨⟨fun g ↦ ⟨pad (π.val g).val, by
      have ha (A : Sq n) : adj (pad A) = pad (adj A) := by
        funext i j
        cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp [pad, adj]
      have hu : matMul (pad (π.val g).val) (adj (pad (π.val g).val)) = matId (n + 1) := by
        rw [ha, ← pad_mul, unitary_adj, pad_id]
      exact fun i j ↦ congrFun (congrFun hu i) j⟩, continuous_of_discreteTopology⟩,
    by change pad (π.val 1).val = _; rw [π.property.1, pad_id],
    fun g h ↦ by
      change pad (π.val (g * h)).val = matMul (pad (π.val g).val) (pad (π.val h).val)
      rw [π.property.2, pad_mul]⟩

private theorem plusTriv_apply (p : ChuQuasiDual G) (π : FinUnitaryRep G n) :
    (p.val _ (plusTriv π)).val = pad (p.val n π).val := by
  obtain ⟨h₀₀, h₁₁, h₀₁, h₁₀⟩ := p.property.2.1 n 1 finSumFinEquiv π trivRep (plusTriv π)
    (fun g ↦ by
      refine ⟨fun i j ↦ ?_, fun i j ↦ ?_, fun i j ↦ ?_, fun i j ↦ ?_⟩
      · change pad (π.val g).val i.castSucc j.castSucc = _
        simp only [pad, RCLike.star_def, Fin.lastCases_castSucc]
      · fin_cases i; fin_cases j
        change pad (π.val g).val (Fin.last n) (Fin.last n) = 1
        simp only [pad, RCLike.star_def, Fin.lastCases_last]
      · fin_cases j
        change pad (π.val g).val i.castSucc (Fin.last n) = 0
        simp only [pad, RCLike.star_def, Fin.lastCases_castSucc, Fin.lastCases_last]
      · fin_cases i
        change pad (π.val g).val (Fin.last n) j.castSucc = 0
        simp only [pad, RCLike.star_def, Fin.lastCases_last, Fin.lastCases_castSucc])
  funext i j
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp only [pad,
    Fin.lastCases_last, Fin.lastCases_castSucc]
  · exact (h₁₁ 0 0).trans (trivRep_apply p)
  · exact h₁₀ 0 _
  · exact h₀₁ _ 0
  · exact h₀₀ _ _

private def squarePlusOne (A : Sq 2) : Sq 5 :=
  let a := A 0 0
  let b := A 0 1
  let c := A 1 0
  let d := A 1 1
  ![![a*a, a*b, b*a, b*b, 0],
    ![a*c, a*d, b*c, b*d, 0],
    ![c*a, c*b, d*a, d*b, 0],
    ![c*c, c*d, d*c, d*d, 0],
    ![0,   0,   0,   0,   1]]

private theorem pad_twice (A : Sq 2) : pad (twice A) = squarePlusOne A := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

private def phase : ℂ := ⟨1 / 2, 1 / 2⟩

private theorem phase_ne_zero : phase ≠ 0 := by
  intro h
  have hh := congrArg Complex.re h
  norm_num [phase] at hh

private def exchange : UnitaryMatrix 5 :=
  ⟨![![1, 0, 0, 0, 0],
      ![0, 1/2, 1/2, 0, phase],
      ![0, 1/2, 1/2, 0, -phase],
      ![0, 0, 0, 1, 0],
      ![0, phase, -phase, 0, 0]], by
    intro i j
    fin_cases i <;> fin_cases j <;> norm_num [Fin.sum_univ_five, phase, Complex.star_def] <;>
      apply Complex.ext <;> norm_num [Complex.div_re, Complex.div_im, Complex.normSq_apply]⟩

private theorem exchange_commutes (A : Sq 2) (h : A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1) :
    matMul (squarePlusOne A) exchange.val = matMul exchange.val (squarePlusOne A) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [matMul, Fin.sum_univ_five, squarePlusOne, exchange] <;> ring_nf
  · linear_combination phase * h
  · linear_combination -phase * h
  · linear_combination -phase * h
  · linear_combination phase * h

private theorem det_of_exchange (A : Sq 2)
    (h : matMul (squarePlusOne A) exchange.val = matMul exchange.val (squarePlusOne A)) :
    A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
  have h' := congrFun (congrFun h 1) 4
  simp only [matMul, squarePlusOne, Fin.isValue, Matrix.cons_val', Matrix.cons_val_fin_one,
      Matrix.cons_val_one, Matrix.cons_val_zero, RCLike.star_def, exchange, one_div,
      Matrix.cons_val, Fin.sum_univ_five, mul_zero, zero_add, mul_neg, add_zero, mul_one] at h'
  apply mul_right_cancel₀ phase_ne_zero
  linear_combination h'

private theorem quat_det (x : ThreeSphere) :
    (quat x).val 0 0 * (quat x).val 1 1 - (quat x).val 0 1 * (quat x).val 1 0 = 1 := by
  have h := Quaternion.normSq_eq_norm_mul_self x.val
  rw [Quaternion.normSq_def', norm_eq_of_mem_sphere, one_mul] at h
  apply Complex.ext <;> norm_num [quat] <;> linarith

/-- The alternating line in the tensor square of each evaluation representation is trivial.
The unitary exchanging that line with an additional trivial coordinate is an intertwiner.
Commuting with it forces the determinant of the quasi-representation to equal one. -/
theorem rho_det (p : ChuQuasiDual G) (x : ThreeSphere) :
    let A := (p.val 2 (rho x)).val
    A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
  let π := plusTriv (tensorSquare (rho x))
  have hπ (g : G) : (π.val g).val = squarePlusOne (quat (g.toMap x)).val :=
    pad_twice (quat (g.toMap x)).val
  have h := p.property.1 5 exchange π π fun g ↦ by
    rw [hπ]
    exact exchange_commutes _ (quat_det _)
  have he : (p.val 5 π).val = squarePlusOne (p.val 2 (rho x)).val := by
    unfold π
    rw [plusTriv_apply, tensorSquare_apply p (rho x), pad_twice]
  rw [he] at h
  exact det_of_exchange _ h

/-- A special unitary matrix equals the quaternionic matrix of its first row. -/
theorem quat_firstRow_of_det (A : UnitaryMatrix 2)
    (h : A.val 0 0 * A.val 1 1 - A.val 0 1 * A.val 1 0 = 1) : quat (firstRow A) = A := by
  have h₀ := A.property 0 0
  have h₁ := A.property 1 0
  simp only [Fin.sum_univ_two, ite_true, ite_eq_right (by decide : (1 : Fin 2) ≠ 0)] at h₀ h₁
  have hc : A.val 1 0 = -star (A.val 0 1) := by
    linear_combination A.val 0 0 * h₁ - A.val 1 0 * h₀ - star (A.val 0 1) * h
  have hd : A.val 1 1 = star (A.val 0 0) := by
    linear_combination A.val 0 1 * h₁ - A.val 1 1 * h₀ + star (A.val 0 0) * h
  apply Subtype.ext
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [quat, firstRow, hc, hd]

/-- On the compact family of point evaluations, all Chu quasi-representations are
quaternionic. Consequently their sphere maps respect pointwise multiplication. -/
theorem quat_traceMap (p : ChuQuasiDual G) (x : ThreeSphere) :
    quat (traceMap p x) = p.val 2 (rho x) := by
  rw [traceMap_apply]
  exact quat_firstRow_of_det _ (rho_det p x)

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end
end _Consolidated_005

-- Source: TbeOp0464/Move.lean
section _Consolidated_006

/-!
# Moving a modification of the identity around the sphere

We alter the identity near a center so its image omits that center. The resulting maps
are null-homotopic and vary continuously with the center and radius. For a fixed
representation the value on an admissible modification is locally constant, by the
supported commutator calculation. The admissible radii at a center form an interval,
and removing the finitely many exceptional centers leaves a connected space. Thus
the value is independent of both parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Filter Opit2Ch38To55
open scoped Quaternion Topology

/-- Before normalization, push each nearby point away from the center `u`.
The parameter `t` is the reciprocal radius. -/
private def pushAway (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) : ℍ :=
  (x : ℍ) - (2 * max 0 (1 - dist x u * t)) • (u : ℍ)

/-- Any point on the closed positive ray through `u` would have come from `u` itself,
which is sent to `-u`. -/
private lemma pushAway_avoids_ray (u : ThreeSphere) (t : ℝ) (x : ThreeSphere)
    {a : ℝ} (ha : 0 ≤ a) : pushAway u t x ≠ a • (u : ℍ) := by
  intro he
  let c := 2 * max 0 (1 - dist x u * t)
  have hc : 0 ≤ c := by unfold c; positivity
  have hx : (x : ℍ) = (a + c) • (u : ℍ) := by
    rw [add_smul]
    exact sub_eq_iff_eq_add.mp he
  have hr := congrArg norm hx
  rw [norm_smul, norm_eq_of_mem_sphere, norm_eq_of_mem_sphere, mul_one,
    Real.norm_of_nonneg (add_nonneg ha hc)] at hr
  rw [← hr, one_smul] at hx
  have hu : x = u := Subtype.ext hx
  simp only [hu, dist_self, zero_mul, sub_zero, zero_le_one, sup_of_le_right, mul_one, c] at hr
  linarith

private lemma pushAway_ne_zero (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) :
    pushAway u t x ≠ 0 := by
  simpa only [ne_eq, zero_smul] using pushAway_avoids_ray u t x (le_refl (0 : ℝ))

/-- Normalize the displaced point back to the unit sphere. -/
private def deform (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) : ThreeSphere :=
  ⟨NormedSpace.normalize (pushAway u t x), mem_sphere_zero_iff_norm.mpr
    (NormedSpace.norm_normalize (pushAway_ne_zero u t x))⟩

private lemma continuous_deform :
    Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ deform z.1.1 z.1.2 z.2) := by
  have hc : Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦
      pushAway z.1.1 z.1.2 z.2) := by unfold pushAway; fun_prop
  exact ((hc.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr
    (pushAway_ne_zero z.1.1 z.1.2 z.2)).smul hc).subtype_mk _

private lemma deform_avoids_center (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) :
    deform u t x ≠ u := by
  intro he
  apply pushAway_avoids_ray u t x (norm_nonneg (pushAway u t x))
  have hn : NormedSpace.normalize (pushAway u t x) = (u : ℍ) := congrArg Subtype.val he
  simpa only [hn] using (NormedSpace.norm_smul_normalize (pushAway u t x)).symm

/-- A map missing one point is homotopic first to its antipode and then to the unit. -/
private lemma null_of_omits (f : C(ThreeSphere, ThreeSphere)) (u : ThreeSphere)
    (hf : ∀ x, f x ≠ u) : f.Homotopic 1 := by
  have := CWManifolds.threeSphere_pathConnectedSpace
  let p := PathConnectedSpace.somePath (-u) (1 : ThreeSphere)
  refine (homotopic_of_ne_neg f (ContinuousMap.const _ (-u)) (fun x ↦ ?_)).trans ?_
  · simpa only [ContinuousMap.const_apply, neg_neg, ne_eq] using hf x
  · exact ⟨{
      toFun := fun z ↦ p z.1
      continuous_toFun := p.continuous.comp continuous_fst
      map_zero_left := fun _ ↦ p.source
      map_one_left := fun _ ↦ p.target
    }⟩

/-- The family indexed by center and radius. We use only positive radii. -/
private def moving (p : ThreeSphere × ℝ) : G :=
  let f : C(ThreeSphere, ThreeSphere) :=
    ⟨deform p.1 p.2⁻¹, continuous_deform.comp (f := fun x ↦ ((p.1, p.2⁻¹), x))
      (continuous_const.prodMk continuous_id)⟩
  G.mk f (null_of_omits f p.1 (deform_avoids_center p.1 p.2⁻¹))

/-- A null-homotopic modification of the identity within radius `r` of `u`. -/
def bump (u : ThreeSphere) (r : ℝ) (_hr : 0 < r) (_hr' : r < 1) : G := moving (u, r)

/-- Off the chosen closed ball the modification leaves each point fixed. -/
theorem bump_eq (u : ThreeSphere) (r : ℝ) (hr : 0 < r) (hr' : r < 1) (x : ThreeSphere)
    (hx : x ∉ closedBall u r) : (bump u r hr hr').toMap x = x := by
  have hg : r < dist x u := lt_of_not_ge (mt mem_closedBall.mpr hx)
  have h : 1 - dist x u * r⁻¹ ≤ 0 := by
    rw [← div_eq_mul_inv, sub_nonpos, le_div_iff₀ hr, one_mul]
    exact hg.le
  apply Subtype.ext
  change NormedSpace.normalize (pushAway u r⁻¹ x) = (x : ℍ)
  rw [pushAway, max_eq_left h, mul_zero, zero_smul, sub_zero]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere x)

private lemma moving_continuousAt (p : ThreeSphere × ℝ) (hp : 0 < p.2) (x : ThreeSphere) :
    ContinuousAt (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ (moving z.1).toMap z.2) (p, x) := by
  let f : (ThreeSphere × ℝ) × ThreeSphere → (ThreeSphere × ℝ) × ThreeSphere :=
    fun z ↦ ((z.1.1, z.1.2⁻¹), z.2)
  have hf : ContinuousAt f (p, x) := by
    unfold f
    exact (continuousAt_fst.fst.prodMk (continuousAt_fst.snd.inv₀ hp.ne')).prodMk continuousAt_snd
  exact continuous_deform.continuousAt.comp (f := f) hf

/-- Compactness keeps the quotient of two nearby modifications uniformly near the identity. -/
private lemma quotient_near_one (p : ThreeSphere × ℝ) (hp : 0 < p.2)
    {W : Set ThreeSphere} (hW : W ∈ 𝓝 (1 : ThreeSphere)) :
    ∀ᶠ q in 𝓝 p, ∀ x, ((moving p)⁻¹ * moving q).toMap x ∈ W := by
  have hc := isCompact_univ (X := ThreeSphere)
  suffices ∀ᶠ q in 𝓝 p, ∀ x ∈ (univ : Set ThreeSphere),
      ((moving p)⁻¹ * moving q).toMap x ∈ W by simpa only [G.toMap_mul, G.toMap_inv,
          ContinuousMap.mul_apply, ContinuousMap.inv_apply, Subtype.forall, mem_sphere_iff_norm,
          sub_zero, mem_univ, forall_const] using this
  apply hc.eventually_forall_of_forall_eventually
  intro x _
  have hf : ContinuousAt (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦
      ((moving p)⁻¹ * moving z.1).toMap z.2) (p, x) :=
    ((moving p).toMap.continuous.comp continuous_snd).continuousAt.inv.mul
      (moving_continuousAt p hp x)
  apply hf.preimage_mem_nhds
  simpa only [inv_mul_cancel, G.toMap_one, ContinuousMap.one_apply] using hW

/-- The closed ball remains inside the chosen open neighborhood for nearby parameters. -/
private lemma nearby_balls (p : ThreeSphere × ℝ) {U : Set ThreeSphere} (hU : IsOpen U)
    (hb : closedBall p.1 p.2 ⊆ U) :
    ∀ᶠ q in 𝓝 p, closedBall q.1 q.2 ⊆ U := by
  have he : ∀ᶠ q : ThreeSphere × ℝ in 𝓝 p, ∀ x ∈ Uᶜ, q.2 < dist x q.1 := by
    apply hU.isClosed_compl.isCompact.eventually_forall_of_forall_eventually
    intro x hx
    have hc : Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ dist z.2 z.1.1) := by
      fun_prop
    exact continuousAt_fst.snd.eventually_lt hc.continuousAt
      (lt_of_not_ge (fun h ↦ hx (hb (mem_closedBall.mpr h))))
  filter_upwards [he] with q hq x hx
  by_contra hn
  exact (hq x hn).not_ge (mem_closedBall.mp hx)

variable {n : ℕ}

/-- A small change of the parameters gives a quotient killed by the representation.
Continuity is used only for the sphere-valued functions. -/
private lemma nearby_value (π : FinUnitaryRep G n) (p : ThreeSphere × ℝ)
    (hp : Admissible π p.1 p.2) :
    ∀ᶠ q in 𝓝 p, Admissible π q.1 q.2 ∧ π.val (moving q) = π.val (moving p) := by
  obtain ⟨U, hU, hpU, hg⟩ := hp.2.2
  obtain ⟨W, hW, hk⟩ := kills_small π
  have hi : ∀ᶠ q in 𝓝 p, q.2 ∈ Ioo (0 : ℝ) 1 :=
    continuousAt_snd.preimage_mem_nhds (Ioo_mem_nhds hp.1 hp.2.1)
  filter_upwards [hi, nearby_balls p hU hpU, quotient_near_one p hp.1 hW] with q hq hqU hquot
  refine ⟨⟨hq.1, hq.2, U, hU, hqU, hg⟩, ?_⟩
  have hs : closure {x | ((moving p)⁻¹ * moving q).toMap x ≠ 1} ⊆ U := by
    refine (closure_minimal ?_ (isClosed_closedBall.union isClosed_closedBall)).trans
      (union_subset hpU hqU)
    intro x hx
    by_contra hn
    have hxp : (moving p).toMap x = x := bump_eq p.1 p.2 hp.1 hp.2.1 x (fun h ↦ hn (.inl h))
    have hxq : (moving q).toMap x = x := bump_eq q.1 q.2 hq.1 hq.2 x (fun h ↦ hn (.inr h))
    exact hx (by simp [hxp, hxq])
  have he := hk U hU hg _ hs hquot
  have hm : π.val (moving p * ((moving p)⁻¹ * moving q)) = π.val (moving p * 1) := by
    apply Subtype.ext
    rw [π.property.2, he, π.property.2]
  simpa only [RCLike.star_def, mul_inv_cancel_left, mul_one] using hm

/-- The admissible radii form an interval because shrinking a ball preserves admissibility. -/
private lemma same_center (π : FinUnitaryRep G n) (u : ThreeSphere)
    {r s : ℝ} (hr : Admissible π u r) (hs : Admissible π u s) :
    π.val (moving (u, r)) = π.val (moving (u, s)) := by
  let R := {t : ℝ | Admissible π u t}
  have hi : R.OrdConnected := by
    constructor
    intro a ha b hb t ht
    obtain ⟨U, hU, hsub, hg⟩ := hb.2.2
    exact ⟨ha.1.trans_le ht.1, ht.2.trans_lt hb.2.1, U, hU,
      (closedBall_subset_closedBall ht.2).trans hsub, hg⟩
  have : PreconnectedSpace R := isPreconnected_iff_preconnectedSpace.mp hi.isPreconnected
  have hc : IsLocallyConstant (fun t : R ↦ π.val (moving (u, t.val))) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    have hf : Continuous (fun z : R ↦ (u, z.val)) :=
      continuous_const.prodMk continuous_subtypeVal
    exact (hf.continuousAt.tendsto.eventually (nearby_value π (u, t.val) t.property)).mono
      (fun _ h ↦ h.2)
  exact hc.apply_eq_of_preconnectedSpace ⟨r, hr⟩ ⟨s, hs⟩

/-- Stereographic projection from a deleted point leaves only finitely many points
to avoid in Euclidean three-space. -/
private lemma sphere_complement_preconnected {s : Set ThreeSphere} (hs : s.Finite) :
    IsPreconnected sᶜ := by
  rcases s.eq_empty_or_nonempty with h | ⟨u, hu⟩
  · have := CWManifolds.threeSphere_pathConnectedSpace
    rw [h, compl_empty]
    exact isPreconnected_univ
  have : Fact (Module.finrank ℝ ℍ = 3 + 1) :=
    ⟨Quaternion.linearIsometryEquivTuple.toLinearEquiv.finrank_eq.trans
      finrank_euclideanSpace_fin⟩
  let e := stereographic' 3 u
  have ht : e.target = univ := stereographic'_target u
  have hx : e.source = {u}ᶜ := stereographic'_source u
  have hi : InjOn e.symm (e.symm ⁻¹' s) := e.symm.injOn.mono (by
    change _ ⊆ e.target
    rw [ht]
    exact subset_univ _)
  have hr : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 3)) := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  have hc := (hs.preimage hi).countable.isConnected_compl_of_one_lt_rank hr
  have he : e.symm '' (e.symm ⁻¹' s)ᶜ = sᶜ := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact hz
    · intro h
      have hm : x ∈ e.source := by
        rw [hx]
        exact fun hxu ↦ h ((show x = u from hxu) ▸ hu)
      refine ⟨e x, ?_, e.left_inv hm⟩
      change e.symm (e x) ∉ s
      rwa [e.left_inv hm]
  rw [← he]
  exact (hc.image e.symm (e.continuousOn_symm.mono
    (by rw [ht]; exact subset_univ _))).isPreconnected

private lemma center_iff (π : FinUnitaryRep G n) (u : ThreeSphere) :
    u ∈ (exceptional π)ᶜ ↔ ∃ r, Admissible π u r := by
  change (¬ ¬ ∃ U, IsOpen U ∧ u ∈ U ∧ Good π U) ↔ _
  rw [not_not]
  constructor
  · rintro ⟨U, hU, hu, hg⟩
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hU u hu
    obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hε zero_lt_one)
    obtain ⟨hrε, hr₁⟩ := lt_min_iff.mp hr'
    exact ⟨r, hr, hr₁, U, hU, (closedBall_subset_ball hrε).trans hsub, hg⟩
  · rintro ⟨r, hr, _, U, hU, hsub, hg⟩
    exact ⟨U, hU, hsub (mem_closedBall_self hr.le), hg⟩

/-- All admissible modifications have the same image. At each nonexceptional center,
choose any admissible radius. Its value is locally constant because the same radius works
at all nearby centers and changing the radius there preserves the value. -/
theorem move {n : ℕ} (π : FinUnitaryRep G n) {u v : ThreeSphere} {r s : ℝ}
    (hu : Admissible π u r) (hv : Admissible π v s) :
    π.val (bump u r hu.1 hu.2.1) = π.val (bump v s hv.1 hv.2.1) := by
  let X := (exceptional π)ᶜ
  have : PreconnectedSpace X := isPreconnected_iff_preconnectedSpace.mp
    (sphere_complement_preconnected (finite_exceptional π))
  let a : X := ⟨u, (center_iff π u).mpr ⟨r, hu⟩⟩
  let b : X := ⟨v, (center_iff π v).mpr ⟨s, hv⟩⟩
  choose radius hr using fun x : X ↦ (center_iff π x.val).mp x.property
  have hc : IsLocallyConstant (fun x : X ↦ π.val (moving (x.val, radius x))) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    have hf : Continuous (fun y : X ↦ (y.val, radius x)) :=
      continuous_subtypeVal.prodMk continuous_const
    filter_upwards [hf.continuousAt.tendsto.eventually
      (nearby_value π (x.val, radius x) (hr x))] with y hy
    exact (same_center π y.val (hr y) hy.1).trans hy.2
  exact (same_center π u hu (hr a)).trans
    ((hc.apply_eq_of_preconnectedSpace a b).trans (same_center π v (hr b) hv))

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_006

-- Source: Glasner/Integers.lean
section _Consolidated_007

/-!
# Integer sets witnessing failure of extreme amenability

Pull back a sequence of symmetric neighborhoods by the powers of a generator.
They can be chosen to exclude each nonzero exponent in turn. If a syndetic
difference set misses an open set, we can also arrange that a translate of
the first neighborhood misses that difference set.

Conversely these sets give a Hausdorff group topology on the integers. The
requirement that all their translates meet every Bohr neighborhood of zero
forces all continuous characters to be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55
open scoped Pointwise

namespace TopologyByExample.Glasner

/-- A countable neighborhood basis at zero for a Hausdorff group topology on the integers,
with every translate of each member meeting every Bohr neighborhood of zero. -/
structure IntegerBasis (U : ℕ → Set ℤ) : Prop where
  /-- Each set contains zero. -/
  zero : ∀ n, 0 ∈ U n
  /-- Each set is symmetric. -/
  neg : ∀ n x, x ∈ U n → -x ∈ U n
  /-- The sum of two elements lies in the preceding set. -/
  add : ∀ n x y, x ∈ U (n + 1) → y ∈ U (n + 1) → x + y ∈ U n
  /-- The intersection contains no nonzero integer. -/
  separates : ∀ x : ℤ, x ≠ 0 → ∃ n, x ∉ U n
  /-- The sets meet every translate of every Bohr neighborhood. -/
  meets : ∀ n d, ∀ D ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ k ∈ D, k - d ∈ U n

/-- A syndetic set whose differences miss a translate of the first basis neighborhood. -/
def IntegerWitness : Prop :=
  ∃ (U : ℕ → Set ℤ) (S : Set ℤ) (d : ℤ), IntegerBasis U ∧
    (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) ∧
    ∀ x ∈ S, ∀ y ∈ S, x - y - d ∉ U 0

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

private theorem injective_powers (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (hn : ¬ IsExtremelyAmenable G) : Function.Injective (fun n : ℤ ↦ a ^ n) := by
  apply injective_zpow_iff_not_isOfFinOrder.mpr
  intro h
  have hfin : (Subgroup.zpowers a : Set G).Finite := h.finite_zpowers
  have hd : Dense (Subgroup.zpowers a : Set G) := by
    apply ha.mono
    rintro _ ⟨k, rfl⟩
    exact Subgroup.mem_zpowers_iff.mpr ⟨k, rfl⟩
  have heq := hfin.isClosed.closure_eq.symm.trans hd.closure_eq
  have : CompactSpace G := ⟨heq ▸ hfin.isCompact⟩
  have htriv (g : G) : g = 1 := by
    by_contra hne
    obtain ⟨χ, _, hχ⟩ := OpenProblems.Solutions.TbeOp0898.exists_char_of_notMem
      (⊥ : Subgroup G) (show IsClosed ({1} : Set G) from isClosed_singleton) hne
    exact hχ (hc χ.toMonoidHom χ.continuous g)
  apply hn
  rintro X t act _ _ ⟨x⟩ hact
  exact ⟨x, fun g ↦ by rw [htriv g, hact.2.1]⟩

private theorem pullback_basis (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    (hi : Function.Injective (fun n : ℤ ↦ a ^ n)) {W : Set G} (hw : W ∈ 𝓝 (1 : G)) :
    ∃ U, IntegerBasis U ∧ ∀ k ∈ U 0, a ^ k ∈ W := by
  have : Nonempty {x : ℤ // x ≠ 0} := ⟨1, one_ne_zero⟩
  obtain ⟨e, he⟩ := exists_surjective_nat {x : ℤ // x ≠ 0}
  let N := {V : Set G // V ∈ 𝓝 (1 : G) ∧ V⁻¹ = V}
  have shrink (V : Set G) (hv : V ∈ 𝓝 (1 : G)) : ∃ B : N, B.val * B.val ⊆ V := by
    obtain ⟨B, hb, _, hi, hs⟩ := exists_closed_nhds_one_inv_eq_mul_subset hv
    exact ⟨⟨B, hb, hi⟩, hs⟩
  obtain ⟨B, hb⟩ := shrink W hw
  have step (n : ℕ) (V : N) :
      ∃ B : N, B.val * B.val ⊆ V.val \ {a ^ (e n).val} := by
    have hn : (1 : G) ≠ a ^ (e n).val := fun h ↦
      (e n).property (hi (h.symm.trans (zpow_zero _).symm))
    exact shrink _ (inter_mem V.property.1 (isClosed_singleton.isOpen_compl.mem_nhds hn))
  choose next hn using step
  let V : ℕ → N := Nat.rec B next
  have sub (T : N) : T.val ⊆ T.val * T.val := subset_mul_left _ (mem_of_mem_nhds T.property.1)
  let U (n : ℕ) := {k : ℤ | a ^ k ∈ (V n).val}
  refine ⟨U, ⟨?_, ?_, ?_, ?_, ?_⟩, fun _ hk ↦ hb (sub B hk)⟩
  · intro n
    change a ^ (0 : ℤ) ∈ (V n).val
    rw [zpow_zero]
    exact mem_of_mem_nhds (V n).property.1
  · intro n x hx
    change a ^ (-x) ∈ (V n).val
    rw [zpow_neg, ← Set.mem_inv, (V n).property.2]
    exact hx
  · intro n x y hx hy
    exact (hn n (V n) (show a ^ (x + y) ∈ _ from ⟨_, hx, _, hy, (zpow_add a x y).symm⟩)).1
  · intro x hx
    obtain ⟨n, h⟩ := he ⟨x, hx⟩
    exact ⟨n + 1, fun hm ↦ (hn n (V n) (sub (V (n + 1)) hm)).2
      (show a ^ x = a ^ (e n).val by rw [h])⟩
  · intro n d D hD
    have hv : (fun g : G ↦ g / a ^ d) ⁻¹' (V n).val ∈ 𝓝 (a ^ d) :=
      (continuous_id.div_const _).continuousAt.preimage_mem_nhds
        (by simpa only [id_eq, div_self'] using (V n).property.1)
    obtain ⟨_, hk, k, hkd, rfl⟩ := mem_closure_iff_nhds.mp (dense_powers_of_bohr a ha hc hD
      (a ^ d)) _ hv
    exact ⟨k, hkd, show a ^ (k - d) ∈ (V n).val by rw [zpow_sub, ← div_eq_mul_inv]; exact hk⟩

/-- From a group counterexample, extract a countable family on the integers. -/
theorem witness_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) : IntegerWitness := by
  obtain ⟨G, g, t, a, ht, ht₂, ha, hc, hn⟩ := h
  have h := mt (extremely_of_dense_differences a) hn
  simp only [not_forall, exists_prop, dense_iff_inter_open] at h
  obtain ⟨S, hs, W, hw, hne, hmiss⟩ := h
  obtain ⟨_, ⟨d, rfl⟩, hd⟩ := ha.exists_mem_open hw hne
  have hv : (fun g : G ↦ g * a ^ d) ⁻¹' W ∈ 𝓝 1 :=
    (hw.preimage (continuous_mul_const _)).mem_nhds (by simpa only [mem_preimage, one_mul] using hd)
  obtain ⟨U, hu, hsub⟩ := pullback_basis a ha hc (injective_powers a ha hc hn) hv
  refine ⟨U, S, d, hu, hs, fun x hx y hy hxy ↦ hmiss ⟨a ^ (x - y), ?_, x - y,
    ⟨x, hx, y, hy, rfl⟩, rfl⟩⟩
  have hm : a ^ (x - y - d) * a ^ d ∈ W := hsub _ hxy
  rwa [← zpow_add, sub_add_cancel] at hm

end TopologyByExample.Glasner

end
end _Consolidated_007

-- Source: TbeOp2831.lean
section _Consolidated_008

/-!
# TBE-OP-2831: determined compact abelian groups and the uniformity of the null ideal

TBE-OP-2831 (Comfort, Question 5.5, with `κ = non(N)`) asks whether a compact Hausdorff abelian
group is determined exactly when its weight is below `non(N)`, the least cardinality of a
non-null set of reals. By the theorem of Hernández, Macario and Trigos-Arrieta (with the
converse of Chasco and Außenhofer), a compact Hausdorff abelian group is determined exactly when
its weight is below `ℵ₁` (`isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one`). So the
statement amounts to `non(N) = ℵ₁`, and this file packages a `SplitByConsistentHypotheses`
certificate with positive hypothesis the continuum hypothesis and negative hypothesis Martin's
axiom for `ℵ₁`.

* Under CH, `ℵ₁ ≤ non(N) ≤ 𝔠 = ℵ₁`, so the statement is the theorem just quoted (`of_ch`).
* Under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null, so `ℵ₁ < non(N)`; the product `𝕋^{ω₁}` of
  `ℵ₁` circles has weight exactly `ℵ₁ < non(N)` but is not determined (`not_of_maAlephOne`).
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under CH and fails under
`MA(ℵ₁)`, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof
that any set-theoretic sentence expressing the statement is independent of ZFC: the two
implications are theorems of Lean's type theory about Lean's one universe, not derivations in
ZFC. Nor does it show that Lean leaves the statement undecided, since a sentence true in a
countable transitive model can fail in `ZFSet.{0}`.

The characterization of determined compact abelian groups is an existing library theorem. The
set-theoretic inputs (`ℵ₁ ≤ non(N) ≤ 𝔠`; under `MA(ℵ₁)` every set of at most `ℵ₁` reals is
null, by Rothberger's argument for `cov(M) ≤ non(N)`) and the weight of `𝕋^{ω₁}` are standard
facts, written out here by the agents; no source was read in writing this file. Not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

open TopologyByExample.Forcing TopologyByExample.OpenProblems.Opit2Ch38To55 Cardinal

/-- TBE-OP-2831 holds under the continuum hypothesis: then `non(N) = ℵ₁`, and a compact
Hausdorff abelian group is determined exactly when its weight is below `ℵ₁`. -/
theorem of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    ComfortDeterminedCompactAbelianIffWeightLtNonNull := by
  intro G _ _ hG h2 hc
  rw [nonNullCardinal_eq_aleph_one_of_ch hCH]
  exact CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one

/-- TBE-OP-2831 fails under `MA(ℵ₁)`: then `ℵ₁ < non(N)`, and the product of `ℵ₁` circles has
weight `ℵ₁ < non(N)` but, having uncountable weight, is not determined. -/
theorem not_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    ¬ ComfortDeterminedCompactAbelianIffWeightLtNonNull := by
  intro h
  have hlt : topWeight Torus < nonNullCardinal :=
    topWeight_eq_aleph_one ▸ aleph_one_lt_nonNullCardinal_of_maAlephOne hMA
  have hdet := (h Torus inferInstance inferInstance inferInstance).2 hlt
  have := CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one.1 hdet
  exact this.ne topWeight_eq_aleph_one

/-- TBE-OP-2831 (a compact Hausdorff abelian group is determined iff its weight is below
`non(N)`) holds under CH and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with
ZFC as sentences faithful at the ambient universe. This is not a proof that the statement is
independent of ZFC, nor that Lean leaves it undecided. -/
def split :
    SplitByConsistentHypotheses ComfortDeterminedCompactAbelianIffWeightLtNonNull where
  pos := Cardinal.continuum.{0} = aleph 1
  neg := SetTheory.MartinsAxiomKappa (aleph 1)
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := of_ch
  not_of_neg := not_of_maAlephOne

end TopologyByExample.OpenProblems.Solutions.TbeOp2831

end
end _Consolidated_008

-- Source: TbeOp1979/Limits.lean
section _Consolidated_009

/-!
# Row, column and level limits in the twisted grid

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped _root_.OnePoint

/-- The node showing sheet s from its row and sheet t from its column. -/
@[expose] def grid (r : ℕ) (c : Col) (s t : Sheet) (n : ℕ) : Total :=
  ⟨.node r c (n, s⁻¹ * t), s⟩

/-- Escape in the column and level coordinates leaves the specified row label. -/
theorem row_limit (r : ℕ) (s t : Sheet) :
    Tendsto (fun a : Col × ℕ ↦ grid r a.1 s t a.2) (cofinite ×ˢ atTop)
      (𝓝 ⟨.row r, s⟩) := by
  let l : Filter (Col × ℕ) := cofinite ×ˢ atTop
  have hc : Tendsto (fun a : Col × ℕ ↦ (a.1 : OnePoint Col)) l (𝓝 ∞) :=
    coe_infty.comp tendsto_fst
  have hn := (level_infty (s⁻¹ * t)).comp (show Tendsto Prod.snd l atTop from tendsto_snd)
  have hl := ((continuous_tag t).tendsto ∞).comp hc
  apply model_embedding.tendsto_nhds_iff.mpr
  simpa [grid, model, base, twisting, tag, Function.comp_def] using
    (tendsto_const_nhds (x := (r : OnePoint ℕ))).prodMk_nhds (hc.prodMk_nhds hn)
      |>.prodMk_nhds ((tendsto_const_nhds (x := ((r, s) : OnePoint (ℕ × Sheet)))).prodMk_nhds hl)

/-- Escape in the row and level coordinates leaves the specified column label. -/
theorem col_limit (c : Col) (s t : Sheet) :
    Tendsto (fun a : ℕ × ℕ ↦ grid a.1 c s t a.2) (cofinite ×ˢ atTop)
      (𝓝 ⟨.col c, t⟩) := by
  let l : Filter (ℕ × ℕ) := cofinite ×ˢ atTop
  have hr : Tendsto (fun a : ℕ × ℕ ↦ (a.1 : OnePoint ℕ)) l (𝓝 ∞) :=
    coe_infty.comp tendsto_fst
  have hn := (level_infty (s⁻¹ * t)).comp (show Tendsto Prod.snd l atTop from tendsto_snd)
  have hl := ((continuous_tag s).tendsto ∞).comp hr
  apply model_embedding.tendsto_nhds_iff.mpr
  simpa [grid, model, base, twisting, tag, Function.comp_def] using
    hr.prodMk_nhds ((tendsto_const_nhds (x := (c : OnePoint Col))).prodMk_nhds hn)
      |>.prodMk_nhds (hl.prodMk_nhds (tendsto_const_nhds (x := ((c, t) : OnePoint (Col × Sheet)))))

/-- The four possible pairs of sheet labels tend to the same point downstairs. -/
theorem grid_limit (r : ℕ) (c : Col) (s t : Sheet) :
    Tendsto (fun n ↦ base (grid r c s t n).place) atTop
      (𝓝 (r, c, (∞ : OnePoint Level)) : Filter Box) :=
  tendsto_const_nhds.prodMk_nhds (tendsto_const_nhds.prodMk_nhds (level_infty (s⁻¹ * t)))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

end
end _Consolidated_009

-- Source: TbeOp4576.lean
section _Consolidated_010

/-!
# A bounded topological group that is not functionally balanced (TBE-OP-4576)

Bouziad and Troallic ask (E. Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 38,
Question 6, p. 364) whether every injective, respectively bounded, topological group is
functionally balanced (`FSIN`: every bounded left uniformly continuous real function is right
uniformly continuous). This file answers the bounded case in the negative.

The witness is the group `IntervalGroup` of increasing self-homeomorphisms of `[0, 1]` with the
compact-open topology, a Hausdorff topological group.

* It is bounded: given a left uniformly continuous `v` and `g`, the maps
  `k_t = (1 - t) id + t g⁻¹` join `1` to `g⁻¹`, and consecutive points `k_{j/N}⁻¹` of the chain
  from `1` to `g` differ on the left by an element within supremum distance `1 / N` of the
  identity, so `|v g| ≤ |v 1| + N`.
* It is not functionally balanced: `f g = g (1 / 2)` is bounded and right uniformly continuous,
  but not left uniformly continuous. For every neighbourhood of the identity there are `u` in it
  moving `1 / 2` to `c = 1 / 2 - η` and a piecewise linear `x` with `x c = 1 / 4` and
  `x (1 / 2) = 3 / 4`; then `x⁻¹ (x u) = u` while `f x - f (x u) = 1 / 2`.

The catalogue states functional balance with left and right exchanged (every bounded right
uniformly continuous function is left uniformly continuous); the two forms are equivalent via
inversion, which exchanges the two uniformities and preserves boundedness, and we disprove the
catalogue's form directly.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. A negative answer to the bounded case is
recorded, in a preprint of Peng, Xie and Yang (arXiv:2611.01802), as due to A. Bouziad (Appl.
Gen. Topol. 20 (2019)), by a different argument (heredity of functional balance and the
Hartman–Mycielski embedding into a bounded group); Bouziad's paper was not read, and the
argument here is not his. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4576

open IntervalGroup

/-! ### Fixed endpoints -/

/-- Every element fixes `0`. -/
@[simp]
theorem IntervalGroup.apply_zero (g : IntervalGroup) : g 0 = 0 := by
  have h := g.strictMono.monotone (unitInterval.nonneg' : (0 : I) ≤ g⁻¹ 0)
  rw [apply_inv_self] at h
  exact le_antisymm h unitInterval.nonneg'

/-- Every element fixes `1`. -/
@[simp]
theorem IntervalGroup.apply_one (g : IntervalGroup) : g 1 = 1 := by
  have h := g.strictMono.monotone (unitInterval.le_one' : g⁻¹ 1 ≤ 1)
  rw [apply_inv_self] at h
  exact le_antisymm unitInterval.le_one' h

/-! ### Boundedness -/

/-- The convex combination `(1 - t) id + t g⁻¹`, an element of `IntervalGroup`. -/
noncomputable def chain (g : IntervalGroup) (t : I) : IntervalGroup :=
  mk (fun s => ⟨(1 - t) * s + t * (g⁻¹ s : ℝ), by
      have := t.property; have := s.property; have := (g⁻¹ s).property
      simp only [mem_Icc] at *
      constructor <;> nlinarith⟩)
    ((((continuous_const.mul continuous_subtypeVal).add
      (continuous_const.mul (continuous_subtypeVal.comp (toCM g⁻¹).continuous))).subtype_mk _))
    (by
      intro a b hab
      have hg : (g⁻¹ a : ℝ) < g⁻¹ b := g⁻¹.strictMono hab
      have hab' : (a : ℝ) < b := hab
      have ht := t.property
      simp only [mem_Icc] at ht
      change (1 - (t : ℝ)) * a + t * (g⁻¹ a : ℝ) < (1 - t) * b + t * (g⁻¹ b : ℝ)
      rcases eq_or_lt_of_le ht.2 with h | h
      · rw [h]; linarith
      · nlinarith [mul_pos (sub_pos.2 h) (sub_pos.2 hab'), mul_le_mul_of_nonneg_left hg.le ht.1])
    (Subtype.ext (by simp)) (Subtype.ext (by simp))

/-- The values of `chain`. -/
@[simp]
theorem coe_chain_apply (g : IntervalGroup) (t s : I) :
    (chain g t s : ℝ) = (1 - t) * s + t * (g⁻¹ s : ℝ) := rfl

/-- The chain starts at the identity. -/
theorem chain_zero (g : IntervalGroup) : chain g 0 = 1 :=
  ext fun s => Subtype.ext (by simp)

/-- The chain ends at `g⁻¹`. -/
theorem chain_one (g : IntervalGroup) : chain g 1 = g⁻¹ :=
  ext fun s => Subtype.ext (by simp)

/-- Points of the chain at parameters `t` and `t'` differ, on the right, by an element within
supremum distance `|t - t'|` of the identity. -/
theorem dist_chain_mul_inv_le (g : IntervalGroup) (t t' : I) :
    dist (chain g t * (chain g t')⁻¹).toCM (ContinuousMap.id I) ≤ |(t : ℝ) - t'| := by
  refine dist_le_of_forall (abs_nonneg _) fun x => ?_
  obtain ⟨r, rfl⟩ : ∃ r, x = chain g t' r := ⟨_, (apply_inv_self _ x).symm⟩
  rw [mul_apply, inv_apply_self, coe_chain_apply, coe_chain_apply,
    show (1 - (t : ℝ)) * r + t * (g⁻¹ r : ℝ) - ((1 - t') * r + t' * (g⁻¹ r : ℝ)) =
      (t - t') * ((g⁻¹ r : ℝ) - r) by ring, abs_mul]
  refine mul_le_of_le_one_right (abs_nonneg _) ?_
  have := r.property; have := (g⁻¹ r).property
  simp only [mem_Icc] at *
  rw [abs_le]; constructor <;> linarith

/-- `IntervalGroup` is a bounded topological group: every left uniformly continuous real
function on it is bounded. -/
theorem isBoundedGroup : IsBoundedGroup IntervalGroup := by
  refine ⟨inferInstance, fun v hv => ?_⟩
  obtain ⟨U, hU, h1, hvU⟩ := hv 1 one_pos
  obtain ⟨δ, hδ, hball⟩ := exists_ball_subset hU h1
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hNpos : (0 : ℝ) < N := lt_trans (by positivity) hN
  have hNδ : 1 / (N : ℝ) < δ := by
    rw [div_lt_iff₀ hNpos]; rw [div_lt_iff₀ hδ] at hN; linarith
  refine ⟨|v 1| + N, fun g => ?_⟩
  let t : ℕ → I := fun j =>
    ⟨min (j / N) 1, le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have key : ∀ j : ℕ, |v (chain g (t j))⁻¹| ≤ |v 1| + j := by
    intro j
    induction j with
    | zero =>
      have : t 0 = 0 := Subtype.ext (by simp [t])
      simp only [this, chain_zero, inv_one, CharP.cast_eq_zero, add_zero, Std.le_refl]
    | succ j ih =>
      have hstep : ((chain g (t j))⁻¹)⁻¹ * (chain g (t (j + 1)))⁻¹ ∈ U := by
        rw [inv_inv]
        refine hball _ ((dist_chain_mul_inv_le g _ _).trans_lt (lt_of_le_of_lt ?_ hNδ))
        refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
        rw [sub_self, abs_zero, max_le_iff]
        refine ⟨le_of_eq ?_, by positivity⟩
        rw [abs_sub_comm, ← sub_div, abs_div, abs_of_pos hNpos]
        push_cast; congr 1; rw [abs_of_pos (by ring_nf; exact one_pos)]; ring
      have h := hvU _ _ hstep
      have h' := abs_sub_abs_le_abs_sub (v (chain g (t (j + 1)))⁻¹) (v (chain g (t j))⁻¹)
      rw [abs_sub_comm] at h
      push_cast
      linarith
  have htN : t N = 1 := Subtype.ext (by simp only [div_self hNpos.ne', min_self, Icc.coe_one, t])
  simpa only [ge_iff_le, htN, chain_one, inv_inv] using key N

/-! ### Failure of functional balance -/

/-- The midpoint `1 / 2` of the unit interval. -/
noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The real value of `half`. -/
@[simp]
theorem coe_half : (half : ℝ) = 1 / 2 := rfl

/-- A piecewise linear element close to the identity, moving `1 / 2` down by `η`. -/
noncomputable def shiftMap (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) : IntervalGroup :=
  ofReal (fun s => max ((1 - 2 * η) * s) (1 + (1 + 2 * η) * (s - 1))) (by fun_prop)
    (fun a b hab => max_lt_max (by nlinarith) (by nlinarith))
    (by simp only [mul_zero, zero_sub]; exact max_eq_left (by nlinarith))
    (by simp only [mul_one, sub_self, mul_zero, add_zero]; exact max_eq_right (by linarith))

/-- The values of `shiftMap η`. -/
theorem coe_shiftMap_apply (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I) :
    (shiftMap η hη0 hη p : ℝ) = max ((1 - 2 * η) * p) (1 + (1 + 2 * η) * (p - 1)) := rfl

/-- `shiftMap η` sends `1 / 2` to `1 / 2 - η`. -/
theorem coe_shiftMap_half (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    (shiftMap η hη0 hη half : ℝ) = 1 / 2 - η := by
  rw [coe_shiftMap_apply, coe_half, show (1 - 2 * η) * (1 / 2) = 1 / 2 - η by ring,
    show 1 + (1 + 2 * η) * (1 / 2 - 1) = 1 / 2 - η by ring, max_self]

/-- `shiftMap η` is within supremum distance `η` of the identity. -/
theorem dist_shiftMap_le (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    dist (shiftMap η hη0 hη).toCM (ContinuousMap.id I) ≤ η := by
  refine dist_le_of_forall hη0.le fun x => ?_
  have hx := x.property
  simp only [mem_Icc] at hx
  rw [coe_shiftMap_apply, abs_le]
  constructor
  · rcases le_total (x : ℝ) (1 / 2) with h | h
    · have := le_max_left ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)); nlinarith
    · have := le_max_right ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)); nlinarith
  · have : max ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)) ≤ x :=
      max_le (by nlinarith) (by nlinarith)
    linarith

/-- A piecewise linear element sending `1 / 2 - η` to `1 / 4` and `1 / 2` to `3 / 4`. -/
noncomputable def stretchMap (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) : IntervalGroup :=
  ofReal (fun s => min (max (s / (4 * (1 / 2 - η))) (1 / 4 + (s - (1 / 2 - η)) / (2 * η)))
      (3 / 4 + (s - 1 / 2) / 2)) (by fun_prop (disch := (rw [ne_eq]; intro h; linarith)))
    (fun a b hab => lt_min
      ((min_le_left _ _).trans_lt (max_lt_max
        (by rw [div_lt_div_iff_of_pos_right (by linarith)]; exact hab)
        (by rw [add_lt_add_iff_left, div_lt_div_iff_of_pos_right (by linarith)]; linarith)))
      ((min_le_right _ _).trans_lt (by linarith)))
    (by
      have : 1 / 4 + (0 - (1 / 2 - η)) / (2 * η) ≤ 0 := by
        rw [← le_neg_iff_add_nonpos_left, div_le_iff₀ (by positivity)]
        nlinarith
      rw [zero_div, max_eq_left this]
      exact min_eq_left (by norm_num))
    (by
      have : 1 ≤ 1 / 4 + (1 - (1 / 2 - η)) / (2 * η) := by
        rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
        nlinarith
      rw [min_eq_right ((show (3 : ℝ) / 4 + (1 - 1 / 2) / 2 = 1 by norm_num).le.trans
        (this.trans (le_max_right _ _)))]
      norm_num)

/-- The values of `stretchMap η`. -/
theorem coe_stretchMap_apply (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I) :
    (stretchMap η hη0 hη p : ℝ) = min (max (p / (4 * (1 / 2 - η)))
      (1 / 4 + (p - (1 / 2 - η)) / (2 * η))) (3 / 4 + (p - 1 / 2) / 2) := rfl

/-- `stretchMap η` sends `1 / 2 - η` to `1 / 4`. -/
theorem coe_stretchMap_of_eq (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I)
    (hp : (p : ℝ) = 1 / 2 - η) : (stretchMap η hη0 hη p : ℝ) = 1 / 4 := by
  have hc : 1 / 2 - η ≠ 0 := by linarith
  rw [coe_stretchMap_apply, hp,
    show (1 / 2 - η) / (4 * (1 / 2 - η)) = 1 / 4 by
      rw [div_eq_iff (mul_ne_zero four_ne_zero hc)]; ring,
    sub_self, zero_div, add_zero, max_self]
  exact min_eq_left (by linarith)

/-- `stretchMap η` sends `1 / 2` to `3 / 4`. -/
theorem coe_stretchMap_half (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    (stretchMap η hη0 hη half : ℝ) = 3 / 4 := by
  rw [coe_stretchMap_apply, coe_half,
    show 1 / 4 + (1 / 2 - (1 / 2 - η)) / (2 * η) = 3 / 4 by field_simp; ring,
    show (3 : ℝ) / 4 + (1 / 2 - 1 / 2) / 2 = 3 / 4 by norm_num]
  have hA : (1 / 2 : ℝ) / (4 * (1 / 2 - η)) ≤ 3 / 4 := by
    rw [div_le_iff₀ (by linarith)]
    nlinarith
  rw [max_eq_right hA, min_self]

/-- `IntervalGroup` is not functionally balanced: `g ↦ g (1 / 2)` is bounded and right
uniformly continuous but not left uniformly continuous. -/
theorem not_isBoundedFSINGroup : ¬ IsBoundedFSINGroup IntervalGroup := by
  rintro ⟨-, h⟩
  have key := h (fun g => (g half : ℝ))
    ⟨1, fun g => by
      have := (g half).property; simp only [mem_Icc] at this; rw [abs_le]; constructor <;> linarith⟩
    (fun ε hε => ⟨_, isOpen_ball ε, one_mem_ball hε, fun x y hxy => by
      have hx : x half = (x * y⁻¹) (y half) := by simp only [IntervalGroup.mul_apply,
          inv_apply_self]
      rw [hx]
      exact (abs_sub_le_dist _ _).trans_lt hxy⟩)
  obtain ⟨V, hV, h1, hVf⟩ := key (1 / 2) (by norm_num)
  obtain ⟨δ, hδ, hball⟩ := exists_ball_subset hV h1
  set η := min (δ / 2) (1 / 8) with hηdef
  have hη0 : 0 < η := lt_min (by positivity) (by norm_num)
  have hη : η ≤ 1 / 8 := min_le_right _ _
  set u := shiftMap η hη0 hη
  set x := stretchMap η hη0 hη
  have hu : u ∈ V := hball u ((dist_shiftMap_le η hη0 hη).trans_lt
    ((min_le_left _ _).trans_lt (by linarith)))
  have := hVf x (x * u) (by rwa [inv_mul_cancel_left])
  rw [mul_apply, coe_stretchMap_half,
    coe_stretchMap_of_eq η hη0 hη _ (coe_shiftMap_half η hη0 hη)] at this
  norm_num at this

/-- The bounded case of Bouziad–Troallic Question 6 has a negative answer: the group of
increasing self-homeomorphisms of `[0, 1]` is a bounded Hausdorff topological group that is not
functionally balanced. -/
theorem disproved : ¬ BouziadTroallicBoundedGroupIsFsin := fun h =>
  not_isBoundedFSINGroup (h IntervalGroup inferInstance isBoundedGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4576

end
end _Consolidated_010

-- Source: TbeOp0879/Action.lean
section _Consolidated_011

/-!
# Uniform displacement of an action on a compact metric space

The action need only be continuous in the space variable. We cover its inverse maps
by balls in the separable space of continuous self-maps with the uniform metric.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

/-- The maximum distance moved by an element is a symmetric subadditive displacement.
Approximating the inverse maps gives the covering property for left quotients. -/
public theorem displacement_for_action {G X : Type} [Group G] [MetricSpace X] [CompactSpace X]
    [Nonempty X] (act : G → X → X) (hc : ∀ u, Continuous (act u))
    (ho : ∀ x, act 1 x = x) (hm : ∀ u v x, act (u * v) x = act u (act v x)) :
    ∃ L : Displacement G, ∀ u x, dist (act u x) x ≤ L.len u := by
  let F (g : G) : C(X, X) := ⟨act g, hc g⟩
  let len (g : G) := dist (F g) (ContinuousMap.id X)
  have hle (g : G) (x : X) : dist (act g x) x ≤ len g :=
    ContinuousMap.dist_apply_le_dist (f := F g) (g := ContinuousMap.id X) x
  have invle (g : G) : len g⁻¹ ≤ len g := by
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    change dist (act g⁻¹ x) x ≤ len g
    have h := hle g (act g⁻¹ x)
    rw [← hm, mul_inv_cancel, ho, dist_comm] at h
    exact h
  refine ⟨⟨len, fun g ↦ le_antisymm (invle g) (by simpa using invle g⁻¹), ?_, ?_⟩, hle⟩
  · intro u v
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    change dist (act (u * v) x) x ≤ _
    rw [hm]
    exact (dist_triangle _ (act v x) _).trans (add_le_add (hle u _) (hle v _))
  · intro ε hε
    have : Nonempty C(X, X) := ⟨ContinuousMap.id X⟩
    choose c h using fun u : G ↦ (denseRange_denseSeq C(X, X)).exists_dist_lt (F u⁻¹)
      (half_pos hε)
    refine ⟨c, fun u v huv ↦ ?_⟩
    have h₁ := h u
    rw [huv] at h₁
    have hd : dist (F u⁻¹) (F v⁻¹) ≤ ε :=
      (dist_triangle_right _ _ _).trans
        ((add_le_add h₁.le (h v).le).trans (le_of_eq (add_halves ε)))
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    have h₂ : dist (act u⁻¹ (act v x)) (act v⁻¹ (act v x)) ≤ ε :=
      ContinuousMap.dist_le_iff_of_nonempty.mp hd (act v x)
    rw [← hm, ← hm, inv_mul_cancel, ho] at h₂
    exact h₂

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end _Consolidated_011

-- Source: TbeOp0879/Overlap.lean
section _Consolidated_012

/-!
# Overlapping subspaces by almost disjoint permutations

We adapt the pigeonhole argument of Tsankov, *Automatic continuity for the unitary
group*, Lemma 6, using almost disjoint permutations. A countable cover yields a second
small subgroup. Its fixed subspace lies in the sum of a half of the first block and a
finite-dimensional subspace of the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

private def code (s : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact 2 * Nat.pair n (Encodable.encode ((Finset.range n).filter (· ∈ s)))

private theorem code_eq {s t : Set ℕ} {n m : ℕ} (h : code s n = code t m) :
    n = m ∧ ∀ k < n, k ∈ s ↔ k ∈ t := by
  classical
  unfold code at h
  obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h)
  subst m
  have he := Encodable.encode_injective h₂
  exact ⟨rfl, fun k hk => by simpa [hk] using (Finset.ext_iff.mp he k)⟩

private def flip (s : Set ℕ) : ℕ ⊕ ℕ → ℕ ⊕ ℕ := by
  classical
  exact Sum.elim (fun n => Sum.inr (code s n)) fun m =>
    if h : m ∈ range (code s) then Sum.inl h.choose else Sum.inr m

private theorem flip_code (s : Set ℕ) (n : ℕ) : flip s (.inr (code s n)) = .inl n := by
  have h : code s n ∈ range (code s) := mem_range_self n
  simp only [flip, mem_range, Sum.elim_inr, h, ↓reduceDIte, (code_eq h.choose_spec).1]

private theorem invol (s : Set ℕ) : Function.Involutive (flip s) := by
  rintro (n | m)
  · exact flip_code s n
  · by_cases h : m ∈ range (code s)
    · obtain ⟨n, rfl⟩ := h
      rw [flip_code]; rfl
    · simp only [flip, mem_range, Sum.elim_inr, h, ↓reduceDIte]

private theorem throw (s t : Set ℕ) (k : ℕ) (hk : ¬(k ∈ s ↔ k ∈ t)) (n : ℕ) :
    (flip s (flip t (.inl n)) = .inl n ∧ n ≤ k) ∨
      ∃ m, flip s (flip t (.inl n)) = .inr (2 * m) := by
  change (flip s (.inr (code t n)) = .inl n ∧ _) ∨
    ∃ m, flip s (.inr (code t n)) = .inr (2 * m)
  by_cases h : code t n ∈ range (code s)
  · obtain ⟨m, hm⟩ := h
    obtain ⟨rfl, he⟩ := code_eq hm
    exact Or.inl ⟨by rw [← hm, flip_code], le_of_not_gt fun hl => hk (he _ hl)⟩
  · right
    rw [show flip s (.inr (code t n)) = .inr (code t n) by simp [flip, h]]
    unfold code
    exact ⟨_, rfl⟩

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem basis_le (A B : Submodule ℂ H) (b : HilbertBasis ℕ ℂ A)
    (hB : IsClosed (B : Set H)) (h : ∀ i, (b i : H) ∈ B) : A ≤ B := by
  let C := B.comap A.subtype
  have hc : IsClosed (C : Set A) := hB.preimage continuous_subtypeVal
  have hx : Submodule.span ℂ (range b) ≤ C := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    exact h i
  have ht := Submodule.topologicalClosure_minimal _ hx hc
  rw [b.dense_span] at ht
  exact fun x hx => ht (show (⟨x, hx⟩ : A) ∈ (⊤ : Submodule ℂ A) from trivial)

private theorem combined [CompleteSpace H] (A : Submodule ℂ H) (a : HilbertBasis ℕ ℂ A)
    (b : HilbertBasis ℕ ℂ Aᗮ) : ∃ c : HilbertBasis (ℕ ⊕ ℕ) ℂ H,
      (∀ i, c (.inl i) = (b i : H)) ∧ (∀ i, c (.inr i) = (a i : H)) := by
  let v : ℕ ⊕ ℕ → H := Sum.elim (fun i => (b i : H)) (fun i => (a i : H))
  have hv : Orthonormal ℂ v := by
    constructor
    · rintro (i | i)
      · exact b.orthonormal.norm_eq_one _
      · exact a.orthonormal.norm_eq_one _
    · rintro (i | i) (j | j) h
      · exact b.orthonormal.inner_eq_zero fun he => h (congrArg Sum.inl he)
      · exact inner_eq_zero_symm.mp ((b i).property _ (a j).property)
      · exact (b j).property _ (a i).property
      · exact a.orthonormal.inner_eq_zero fun he => h (congrArg Sum.inr he)
  have ht : (Submodule.span ℂ (range v))ᗮ = ⊥ := by
    refine eq_bot_iff.mpr fun x hx => ?_
    have h (i) : inner ℂ (v i) x = 0 :=
      hx _ (Submodule.subset_span (mem_range_self i))
    have hA := basis_le A (ℂ ∙ x)ᗮ a (Submodule.isClosed_orthogonal _) fun i =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mpr (h (.inr i))
    have hB := basis_le Aᗮ (ℂ ∙ x)ᗮ b (Submodule.isClosed_orthogonal _) fun i =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mpr (h (.inl i))
    have he : x ∈ Aᗮ := fun y hy =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hA hy)
    exact inner_self_eq_zero.mp (Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hB he))
  refine ⟨HilbertBasis.mkOfOrthogonalEqBot hv ht, ?_⟩
  rw [HilbertBasis.coe_mkOfOrthogonalEqBot]
  exact ⟨fun _ => rfl, fun _ => rfl⟩

private theorem perm_unitary [CompleteSpace H] (c : HilbertBasis (ℕ ⊕ ℕ) ℂ H) (s : Set ℕ) :
    ∃ g : UnitarySOT H, ∀ i, g (c i) = c (flip s i) := by
  let d := c.reindex (invol s).toPerm
  refine ⟨c.repr.trans d.repr.symm, fun i => ?_⟩
  change d.repr.symm (c.repr (c i)) = _
  rw [HilbertBasis.repr_self, HilbertBasis.repr_symm_single, HilbertBasis.reindex_apply]
  rfl

private theorem inf_of_seq {v : ℕ → H} (hv : Orthonormal ℂ v) (D : Submodule ℂ H)
    (h : ∀ i, v i ∈ D) : ¬FiniteDimensional ℂ D := by
  intro hd
  let w : ℕ → D := fun i => ⟨v i, h i⟩
  have hw : Orthonormal ℂ w := D.subtypeₗᵢ.orthonormal_comp_iff.mp hv
  have := hw.linearIndependent.finite
  exact not_finite ℕ

private theorem fixed_on_basis (A : Submodule ℂ H) (b : HilbertBasis ℕ ℂ A)
    (g : UnitarySOT H) (h : ∀ i, g (b i) = (b i : H)) : ∀ x ∈ A, g x = x := by
  let F := LinearMap.ker ((toLIE g).toLinearEquiv.toLinearMap - LinearMap.id)
  have hF : IsClosed (F : Set H) :=
    isClosed_eq ((toLIE g).continuous.sub continuous_id) continuous_const
  have ha := basis_le A F b hF fun i => sub_eq_zero.mpr (h i)
  exact fun x hx => sub_eq_zero.mp (ha hx)

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

/-- Two small subgroups have transverse supports modulo a finite-dimensional space.
The complementary parts within the original support are both infinite-dimensional. -/
theorem overlap (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (A : Submodule ℂ H) (hA : IsClosed (A : Set H)) (ha : ¬ FiniteDimensional ℂ A)
    (hb : ¬ FiniteDimensional ℂ Aᗮ)
    (h : ∀ g : UnitarySOT H, (∀ x ∈ Aᗮ, g x = x) → L.len g ≤ ε) :
    ∃ D E : Submodule ℂ H, IsClosed (D : Set H) ∧ D ≤ A ∧ E ≤ Aᗮ ∧
      FiniteDimensional ℂ E ∧ ¬ FiniteDimensional ℂ D ∧
      ¬ FiniteDimensional ℂ (A ⊓ Dᗮ : Submodule ℂ H) ∧
      ∀ g : UnitarySOT H, (∀ x ∈ D ⊔ E, g x = x) → L.len g ≤ 3 * ε := by
  classical
  have : CompleteSpace A := hA.completeSpace_coe
  obtain ⟨a⟩ := countable_basis ha
  obtain ⟨b⟩ := countable_basis hb
  obtain ⟨c, hc, hc'⟩ := combined A a b
  choose P hp using perm_unitary c
  obtain ⟨s, t, hst, hl⟩ := L.pair P hε
  obtain ⟨k, hk⟩ := not_forall.mp (mt Set.ext hst)
  let w := (P s)⁻¹ * P t
  let e : ℕ → H := fun i => (a (2 * i) : H)
  let r : ℕ → H := fun i => (a (2 * i + 1) : H)
  let D := (Submodule.span ℂ (range e)).topologicalClosure
  let E := Submodule.span ℂ ((fun i => (b i : H)) '' (Finset.range (k+1) : Set ℕ))
  have hD : D ≤ A := by
    refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) hA
    rintro _ ⟨i, rfl⟩
    exact (a _).property
  have hE : E ≤ Aᗮ := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, _, rfl⟩
    exact (b i).property
  have hdim : FiniteDimensional ℂ E :=
    FiniteDimensional.span_of_finite _ ((Finset.finite_toSet _).image _)
  have he (i : ℕ) : e i ∈ D :=
    Submodule.le_topologicalClosure _ (Submodule.subset_span (mem_range_self i))
  have hr (i : ℕ) : r i ∈ A ⊓ Dᗮ := by
    have hd : D ≤ (ℂ ∙ r i)ᗮ := by
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_)
        (Submodule.isClosed_orthogonal _)
      rintro _ ⟨j, rfl⟩
      exact Submodule.mem_orthogonal_singleton_iff_inner_left.mpr
        (a.orthonormal.inner_eq_zero (i := 2 * j) (j := 2 * i + 1) (by omega))
    exact ⟨(a _).property, fun y hy => Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hd hy)⟩
  have h' := a.orthonormal.comp_linearIsometry A.subtypeₗᵢ
  refine ⟨D, E, Submodule.isClosed_topologicalClosure _, hD, hE, hdim,
    inf_of_seq (v := e) (h'.comp (fun i => 2 * i) (by intro i j h; dsimp only at h; omega)) _ he,
    inf_of_seq (v := r) (h'.comp (fun i => 2 * i + 1) (by intro i j h; dsimp at h; omega)) _ hr, ?_⟩
  have hw (n : ℕ) : w (b n) ∈ D ⊔ E := by
    have hps (i) : (P s)⁻¹ (c i) = c (flip s i) := by
      simpa only [hp, invol s i] using inv_apply_self (P s) (c (flip s i))
    rw [← hc]
    change ((P s)⁻¹ * P t) _ ∈ _
    rw [UnitarySOT.mul_apply, hp, hps]
    rcases throw s t k hk n with ⟨hle, hn⟩ | ⟨m, hm⟩
    · rw [hle, hc]
      exact (show E ≤ D ⊔ E from le_sup_right)
        (Submodule.subset_span ⟨n, Finset.mem_range.mpr (by omega), rfl⟩)
    · rw [hm, hc']
      exact (show D ≤ D ⊔ E from le_sup_left) (he m)
  intro g hg
  have hfix := fixed_on_basis Aᗮ b (w⁻¹ * g * w) fun i => by
    rw [UnitarySOT.mul_apply, UnitarySOT.mul_apply, hg _ (hw i), inv_apply_self]
  have h₁ := h _ hfix
  have h₂ := L.mul w (w⁻¹ * g * w)
  have h₃ := L.mul (w * (w⁻¹ * g * w)) w⁻¹
  rw [L.inv, show w * (w⁻¹ * g * w) * w⁻¹ = g by group] at h₃
  change L.len w ≤ ε at hl
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_012

-- Source: UnitaryTransversals/CompactPhases.lean
section _Consolidated_013

/-!
# Compactness of finite tuples of phases

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [t : TopologicalSpace (UnitarySOT H)] [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)]

/-- If all sufficiently small unitaries preserve each test line, their phase tuples belong to
a compact torus. The isolation assumption then forces the identity to have a finite neighborhood. -/
theorem discrete_of_phases (W : Set (UnitarySOT H)) (hW : W ∈ 𝓝 1)
    (F : Finset H) (r : ℝ) (hr : 0 < r)
    (hiso : ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1)
    (hp : ∀ v ∈ F, ∀ᶠ g : UnitarySOT H in 𝓝 1, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v) :
    DiscreteTopology (UnitarySOT H) := by
  classical
  let d := fun p : UnitarySOT H × UnitarySOT H => p.1⁻¹ * p.2
  have hd : Continuous d := continuous_fst.inv.mul continuous_snd
  have hpair : d ⁻¹' W ∈ 𝓝 (1, 1) := hd.continuousAt.preimage_mem_nhds (by simpa [d] using hW)
  obtain ⟨S,hS,T,hT,hST⟩ := mem_nhds_prod_iff.mp hpair
  let B := S ∩ T ∩ {g : UnitarySOT H | ∀ v ∈ F, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v}
  have hB : B ∈ 𝓝 1 := inter_mem (inter_mem hS hT) (F.eventually_all.mpr hp)
  apply discreteTopology_of_isOpen_singleton_one
  apply isOpen_singleton_of_finite_mem_nhds 1 hB
  by_contra hb
  let : Infinite B := Set.infinite_coe_iff.mpr hb
  let g := Infinite.natEmbedding B
  choose a ha he using fun (n : ℕ) (v : F) => (g n).property.2 v v.property
  have hball (n : ℕ) : a n ∈ Metric.closedBall (0 : F → ℂ) 1 := by
    rw [Metric.mem_closedBall,dist_zero_right,pi_norm_le_iff_of_nonneg zero_le_one]
    exact fun v => (ha n v).le
  obtain ⟨z,_,φ,hφ,hz⟩ := (isCompact_closedBall _ _).tendsto_subseq hball
  let C := 1 + ∑ v ∈ F, ‖v‖
  have hC : 0 < C := by dsimp only [C]; positivity
  obtain ⟨k,hk⟩ := Metric.cauchySeq_iff.mp hz.cauchySeq (r/C) (div_pos hr hC)
  let m := φ k
  let n := φ (k+1)
  have hclose : ‖a n - a m‖ < r/C := by
    simpa only [Function.comp_apply, dist_eq_norm] using hk (k+1) (Nat.le_succ k) k le_rfl
  let x := (g m).val
  let y := (g n).val
  have hxy : x⁻¹ * y ∈ W := hST (show (x,y) ∈ S ×ˢ T from
    ⟨(g m).property.1.1,(g n).property.1.2⟩)
  have hid := hiso _ hxy (by
    intro v hv
    let w : F := ⟨v,hv⟩
    have hvC : ‖v‖ ≤ C := by
      have h := Finset.single_le_sum (f := fun u : H => ‖u‖) (fun u _ => norm_nonneg u) hv
      dsimp only [C]
      linarith
    have hc : ‖a n w - a m w‖ < r / C := (norm_le_pi_norm (a n - a m) w).trans_lt hclose
    calc dist ((x⁻¹*y) v) v = dist (y v) (x v) := by
          rw [← UnitarySOT.dist_apply x,UnitarySOT.mul_apply,UnitarySOT.apply_inv_self]
      _ = ‖a n w - a m w‖ * ‖v‖ := by
          rw [show y v = a n w • v from (he n w).symm,
            show x v = a m w • v from (he m w).symm,dist_eq_norm,← sub_smul,norm_smul]
      _ ≤ ‖a n w - a m w‖ * C := by gcongr
      _ < r := (lt_div_iff₀ hC).mp hc)
  have hval : x = y := inv_mul_eq_one.mp hid
  exact (hφ (Nat.lt_succ_self k)).ne (g.injective (Subtype.ext hval))

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_013

-- Source: ReflexiveRepresentability/Criterion.lean
section _Consolidated_014

/-!
# A criterion for groups that are not reflexively representable

We transfer the shuffle property of `TopologyByExample.ReflexiveRepresentability.Shuffle` to the
notion `IsReflexivelyRep` of reflexive representability used in the open-problem modules (a
topological embedding into the surjective linear isometries of a reflexive real Banach space,
with the strong operator topology), and derive a criterion for subgroups of spaces `C(K, ℝ)`.

Let `G` embed, additively and topologically, into `C(K, ℝ)` for a compact space `K`. Suppose that
there are functions `fₙ : K → [0, 1]`, increasing in `n`, such that for `m < l` some point has
`fₘ = 0` and `fₗ = 1`, and that the image of `G` contains every `k⁻¹ • fₙ`. With
`sₙ = k⁻¹ • fₙ`, the alternating sums `-s n₁ + s n₂ - s n₃ + ⋯` (`k` pairs, `n₁ < n₂ < ⋯`) have
norm at most `1 / k`, while the block sums `-(s m₁ + ⋯ + s mₖ) + s mₖ₊₁ + ⋯ + s m₂ₖ` have norm
at least `1`. The shuffle property then shows that `G` is not reflexively representable. This is
the argument of Ferri and Galindo for `c₀`, which we apply to `c₀` and to `C([0, 1])`.

## Main results

* `exists_mem_nhds_shuffle_of_isReflexivelyRep`: the shuffle property of reflexively representable
  groups.
* `not_isReflexivelyRep_of_continuousMap`: the criterion.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A surjective linear isometry, as a continuous linear map. -/
noncomputable def LinIsoOp.toCLM (T : LinIsoOp V) : V →L[ℝ] V :=
  LinearMap.mkContinuous
    { toFun := T.val
      map_add' := T.property.1
      map_smul' := T.property.2.1 } 1 fun x => by simp only [LinearMap.coe_mk, AddHom.coe_mk,
          T.property.2.2.2 x, one_mul, Std.le_refl]

@[simp] theorem LinIsoOp.toCLM_apply (T : LinIsoOp V) (x : V) : LinIsoOp.toCLM T x = T.val x :=
  rfl

/-- A reflexively representable group has the shuffle property: for countably many pairs of
commuting sequences `a i`, `b i` and a neighbourhood `U` of `1`, there is a neighbourhood `N` of
`1` such that, if all alternating products `b n₁ * a n₂ * ⋯` (`k` pairs, increasing indices) lie
in `N`, then some block product `b m₁ * ⋯ * b mₖ * a mₖ₊₁ * ⋯ * a m₂ₖ` (increasing indices) lies
in `U`. -/
theorem exists_mem_nhds_shuffle_of_isReflexivelyRep {G : Type} [Group G] [TopologicalSpace G]
    (hG : IsReflexivelyRep G) {κ : Type*} [Countable κ] (a b : κ → ℕ → G)
    (hab : ∀ i n m, Commute (a i n) (b i m)) {U : Set G} (hU : U ∈ 𝓝 1) :
    ∃ N ∈ 𝓝 (1 : G), ∀ i k, (∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) →
      wordProd (altWord (b i) (a i) k) ns ∈ N) →
      ∃ ns : List ℕ, ns.length = 2 * k ∧ ns.Pairwise (· < ·) ∧
        wordProd (blockWord (b i) (a i) k) ns ∈ U := by
  obtain ⟨V, _, _, h, ⟨_, hrefl⟩, ⟨hcont, hone, hmul⟩, hemb⟩ := hG
  have hV : Surjective (inclusionInDoubleDual ℝ V) := fun Φ => by
    obtain ⟨v, hv⟩ := hrefl Φ
    exact ⟨v, ContinuousLinearMap.ext fun φ => (hv φ).symm⟩
  let ρ : G →* (V →L[ℝ] V) :=
    { toFun := fun g => LinIsoOp.toCLM (h g)
      map_one' := ContinuousLinearMap.ext fun x => by simp only [LinIsoOp.toCLM_apply, hone,
          one_apply_eq_self]
      map_mul' := fun g₁ g₂ => ContinuousLinearMap.ext fun x => by simp [hmul] }
  have hρ : ∀ g x, ρ g x = (h g).val x := fun _ _ => rfl
  have hiso : ∀ g x, ‖ρ g x‖ = ‖x‖ := fun g x => (h g).property.2.2.2 x
  have hcont' : ∀ x, Continuous fun g => ρ g x := fun x =>
    (continuous_apply x).comp (continuous_subtypeVal.comp hcont)
  have hemb' : ∀ U ∈ 𝓝 (1 : G), ∃ F : Finset V, ∃ η > 0,
      ∀ g, (∀ v ∈ F, ‖ρ g v - v‖ < η) → g ∈ U := by
    intro U hU
    have hemb2 : IsEmbedding fun g => (h g).val := IsEmbedding.subtypeVal.comp hemb
    rw [hemb2.isInducing.nhds_eq_comap, mem_comap] at hU
    obtain ⟨W', hW', hW'U⟩ := hU
    rw [nhds_pi, Filter.mem_pi] at hW'
    obtain ⟨I, hI, t, ht, hIt⟩ := hW'
    have hball : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ v ∈ I, Metric.ball v η ⊆ t v := by
      refine (hI.eventually_all).2 fun v _ => ?_
      have htv : t v ∈ 𝓝 v := by simpa only [hone] using ht v
      obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.1 htv
      filter_upwards [Ioo_mem_nhdsGT hr] with η hη
      exact (Metric.ball_subset_ball hη.2.le).trans hrt
    obtain ⟨η, hηI, hη⟩ := (hball.and self_mem_nhdsWithin).exists
    refine ⟨hI.toFinset, η, hη, fun g hg => hW'U (hIt fun v hv => hηI v hv ?_)⟩
    rw [Metric.mem_ball, dist_eq_norm]
    exact hg v (hI.mem_toFinset.2 hv)
  exact ReflexiveRepresentability.exists_mem_nhds_shuffle hV ρ hiso hcont' hemb' a b hab hU

theorem wordProd_append {M : Type*} [Monoid M] (w₁ w₂ : List (ℕ → M)) (ns : List ℕ) :
    wordProd (w₁ ++ w₂) ns = wordProd w₁ ns * wordProd w₂ (ns.drop w₁.length) := by
  induction w₁ generalizing ns with
  | nil => simp only [List.nil_append, wordProd_nil, List.length_nil, List.drop_zero, one_mul]
  | cons s w ih =>
    cases ns with
    | nil => simp only [wordProd, List.cons_append, List.zipWith_nil_right, List.prod_nil,
        List.length_cons, List.drop_nil, mul_one]
    | cons n ns => simp only [List.cons_append, wordProd_cons_cons, ih, List.length_cons,
        List.drop_succ_cons, mul_assoc]

/-- **Criterion for non-representability.** Let `G` embed topologically and additively into
`C(K, ℝ)`, `K` compact. Suppose that `fₙ : K → [0, 1]` is increasing in `n`, that for `m < l`
some point has `fₘ = 0` and `fₗ = 1`, and that every `k⁻¹ • fₙ` lies in the image of `G`. Then
`G` is not reflexively representable. -/
theorem not_isReflexivelyRep_of_continuousMap {G : Type} [Group G] [TopologicalSpace G]
    {K : Type*} [TopologicalSpace K] [CompactSpace K] (ι : G → C(K, ℝ)) (hι : IsEmbedding ι)
    (hmul : ∀ x y, ι (x * y) = ι x + ι y) (f : ℕ → C(K, ℝ)) (h0 : ∀ n x, 0 ≤ f n x)
    (h1 : ∀ n x, f n x ≤ 1) (hmono : ∀ x, Monotone fun n => f n x)
    (hsep : ∀ m l, m < l → ∃ x, f m x = 0 ∧ f l x = 1)
    (hsurj : ∀ (k : ℕ) n, ∃ γ, ι γ = (k : ℝ)⁻¹ • f n) : ¬ IsReflexivelyRep G := by
  intro hG
  have hι1 : ι 1 = 0 := by
    have := hmul 1 1
    rw [mul_one] at this
    simpa only [left_eq_add] using this
  have hιinv : ∀ x, ι x⁻¹ = -ι x := fun x => by
    have := hmul x⁻¹ x
    rw [inv_mul_cancel, hι1] at this
    exact (neg_eq_of_add_eq_zero_left this.symm).symm
  have hcomm : ∀ x y : G, Commute x y := fun x y =>
    hι.injective (by rw [hmul, hmul, add_comm])
  choose γ hγ using hsurj
  let a : ℕ → ℕ → G := γ
  let b : ℕ → ℕ → G := fun k n => (γ k n)⁻¹
  -- the neighbourhood `U` of norm less than `1`
  set U := ι ⁻¹' Metric.ball 0 1 with hUdef
  have hU : U ∈ 𝓝 (1 : G) := hι.continuous.continuousAt.preimage_mem_nhds (by
    rw [hι1]; exact Metric.ball_mem_nhds _ one_pos)
  obtain ⟨N, hN, hshuffle⟩ :=
    exists_mem_nhds_shuffle_of_isReflexivelyRep hG a b (fun _ _ _ => hcomm _ _) hU
  rw [hι.isInducing.nhds_eq_comap, mem_comap, hι1] at hN
  obtain ⟨W, hW, hWN⟩ := hN
  obtain ⟨r, hr, hrW⟩ := Metric.mem_nhds_iff.1 hW
  obtain ⟨k₀, hk₀⟩ := exists_nat_one_div_lt hr
  set k := k₀ + 1 with hk
  set c : ℝ := (k : ℝ)⁻¹ with hc
  have hkpos : (0 : ℝ) < k := by positivity
  have hcpos : 0 < c := inv_pos.2 hkpos
  have hcr : c < r := by
    calc c = 1 / ((k₀ : ℝ) + 1) := by simp only [hc, hk, Nat.cast_add, Nat.cast_one, one_div]
      _ < r := hk₀
  have hia : ∀ n x, ι (a k n) x = c * f n x := fun n x => by simp only [hγ, ContinuousMap.coe_smul,
      Pi.smul_apply, smul_eq_mul, hc, a]
  have hib : ∀ n x, ι (b k n) x = -(c * f n x) := fun n x => by simp only [hιinv, hγ,
      ContinuousMap.neg_apply, ContinuousMap.coe_smul, Pi.smul_apply, smul_eq_mul, hc, b]
  -- alternating products are small
  have halt_bound : ∀ (x : K) (j : ℕ) (ns : List ℕ) (M : ℕ), ns.length = 2 * j →
      ns.Pairwise (· < ·) → (∀ n ∈ ns, M ≤ n) →
      0 ≤ ι (wordProd (altWord (b k) (a k) j) ns) x ∧
        ι (wordProd (altWord (b k) (a k) j) ns) x ≤ c * (1 - f M x) := by
    intro x j
    induction j with
    | zero =>
      intro ns M _ _ _
      simp only [altWord, wordProd_nil, hι1, ContinuousMap.zero_apply, le_refl, true_and]
      exact mul_nonneg hcpos.le (by linarith [h1 M x])
    | succ j ih =>
      intro ns M hlen hpw hM
      match ns, hlen with
      | n₁ :: n₂ :: rest, hlen =>
        simp only [List.length_cons] at hlen
        have hrest : rest.length = 2 * j := by omega
        simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at hpw
        obtain ⟨⟨h12, _⟩, h2r, hpwr⟩ := hpw
        obtain ⟨ih0, ih1⟩ := ih rest n₂ hrest hpwr fun n hn => (h2r n hn).le
        have m1 := hmono x (hM n₁ (by simp only [List.mem_cons, true_or]))
        have m2 := hmono x h12.le
        simp only at m1 m2
        simp only [altWord, wordProd_cons_cons, hmul, ContinuousMap.add_apply, hia, hib]
        constructor <;> nlinarith
  have halt : ∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) →
      wordProd (altWord (b k) (a k) k) ns ∈ N := by
    intro ns hlen hpw
    refine hWN (hrW ?_)
    rw [mem_ball_zero_iff]
    refine lt_of_le_of_lt ((ContinuousMap.norm_le _ hcpos.le).2 fun x => ?_) hcr
    obtain ⟨e0, e1⟩ := halt_bound x k ns 0 hlen hpw fun n _ => Nat.zero_le n
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith [h0 0 x]
  -- but no block product is in `U`
  obtain ⟨ns, hlen, hpw, hmem⟩ := hshuffle k k halt
  have hlenb : (List.replicate k (b k)).length = k := List.length_replicate
  have hrep : ∀ (s : ℕ → G) (g : ℕ → ℝ) (x : K), (∀ n, ι (s n) x = g n) →
      ∀ (j : ℕ) (ms : List ℕ), ι (wordProd (List.replicate j s) ms) x =
        ((ms.take j).map g).sum := by
    intro s g x hs j
    induction j with
    | zero => intro ms; simp only [List.replicate_zero, wordProd_nil, hι1,
        ContinuousMap.zero_apply, List.take_zero, List.map_nil, List.sum_nil]
    | succ j ih =>
      intro ms
      cases ms with
      | nil => simp only [wordProd, List.zipWith_nil_right, List.prod_nil, hι1,
          ContinuousMap.zero_apply, List.take_nil, List.map_nil, List.sum_nil]
      | cons n ms => simp only [List.replicate_succ, wordProd_cons_cons, hmul,
          ContinuousMap.add_apply, hs, ih, List.map_take, List.take_succ_cons, List.map_cons,
          List.sum_cons]
  set ms := ns.take k with hms
  set ls := ns.drop k with hls
  have hns : ns = ms ++ ls := (List.take_append_drop k ns).symm
  have hmslen : ms.length = k := by simp only [hms, List.length_take, hlen, inf_eq_left]; omega
  have hlslen : ls.length = k := by simp only [hls, List.length_drop, hlen]; omega
  have hpw' := hpw
  rw [hns, List.pairwise_append] at hpw'
  obtain ⟨-, -, hcross⟩ := hpw'
  have hmsne : ms.toFinset.Nonempty := by
    rw [List.toFinset_nonempty_iff, ← List.length_pos_iff_ne_nil, hmslen]; omega
  have hlsne : ls.toFinset.Nonempty := by
    rw [List.toFinset_nonempty_iff, ← List.length_pos_iff_ne_nil, hlslen]; omega
  set mM := ms.toFinset.max' hmsne
  set lm := ls.toFinset.min' hlsne
  have hmM : mM ∈ ms := List.mem_toFinset.1 (Finset.max'_mem _ _)
  have hlm : lm ∈ ls := List.mem_toFinset.1 (Finset.min'_mem _ _)
  obtain ⟨x, hx0, hx1⟩ := hsep mM lm (hcross mM hmM lm hlm)
  have hms0 : ∀ n ∈ ms, f n x = 0 := fun n hn => by
    have := hmono x (Finset.le_max' _ n (List.mem_toFinset.2 hn))
    simp only at this
    linarith [h0 n x]
  have hls1 : ∀ n ∈ ls, f n x = 1 := fun n hn => by
    have := hmono x (Finset.min'_le _ n (List.mem_toFinset.2 hn))
    simp only at this
    linarith [h1 n x]
  have hval : ι (wordProd (blockWord (b k) (a k) k) ns) x = 1 := by
    rw [blockWord, wordProd_append, hmul, ContinuousMap.add_apply, hlenb,
      hrep (b k) (fun n => -(c * f n x)) x (hib · x) k ns,
      hrep (a k) (fun n => c * f n x) x (hia · x) k (ns.drop k), ← hms, ← hls,
      List.take_of_length_le hlslen.le]
    have hs1 : (ms.map fun n => -(c * f n x)).sum = 0 := by
      rw [List.map_congr_left (g := fun _ => (0 : ℝ)) fun n hn => by simp [hms0 n hn]]
      simp only [List.map_const', List.sum_replicate, nsmul_zero]
    have hs2 : (ls.map fun n => c * f n x).sum = k * c := by
      rw [List.map_congr_left (g := fun _ => c) fun n hn => by simp only [hls1 n hn, mul_one]]
      simp only [List.map_const', hlslen, List.sum_replicate, nsmul_eq_mul]
    rw [hs1, hs2, hc]
    field_simp
    simp only [zero_add]
  have := ContinuousMap.norm_coe_le_norm (ι (wordProd (blockWord (b k) (a k) k) ns)) x
  rw [hval] at this
  have h' : ‖ι (wordProd (blockWord (b k) (a k) k) ns)‖ < 1 := by
    simpa only [hUdef, mem_preimage, Metric.mem_ball, dist_zero_right] using hmem
  norm_num at this
  linarith

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_014

-- Source: TbeOp0461.lean
section _Consolidated_015

/-!
# A nontrivial Bohr-convergent sequence in `F₂`

Problem TBE-OP-0461 (Galindo–Hernández–Wu, *Open Problems in Topology II*, Chapter 42,
Question 10) asks whether the discrete free group on two generators contains a nontrivial
sequence converging in its Bohr topology. A. Thom answered yes (*Convergent sequences in discrete
groups*, Canad. Math. Bull. 56 (2013), Proposition 3.1 and Proposition 3.7): there are nontrivial
`z_k ∈ F₂` with `‖1 - π(z_k)‖ ≤ C(n) 2⁻ᵏ` for every unitary representation `π : F₂ → U(n)`.
The catalogue statement asks for an injective sequence converging in every finite-dimensional
unitary representation; we take Thom's sequence and the limit `1`.

* `thom_uniform`: Thom's Proposition 3.1 in uniform form. For every `n` there is `q` such that
  `‖1 - ρ (thomSeq j)‖ ≤ 2⁻¹² / 2 ^ j` for every homomorphism `ρ : F₂ → U(n)` and every `j ≥ q`.
* `thomSeq_injective`: the elements `thomSeq j` are pairwise distinct.
* `exists_injective_of_isFreeGroupTwo`, `repHom`, `tendsto_unitaryMatrix_of_norm`: transport along
  the catalogue's `IsFreeGroupTwo` and its matrix encoding of finite-dimensional unitary
  representations.

The argument follows Thom's proof of Proposition 3.1, with these differences of detail. The
conjugating elements of the recursion are `a b`, `a⁻¹ b`, `b` according to the index modulo `3`
(Thom uses a free family `aˡ b a⁻ˡ`), so that the words are reduced as written; this gives their
nontriviality and also their pairwise distinctness, which Thom does not state
(`TbeOp0461.Words`). A single two-step estimate replaces Thom's separate spreading and decay
estimates (`TbeOp0461.Decay`). Thom's Lemma 3.2 is proved with a finite cover of the unit ball
and the pigeonhole principle instead of the Haar measure (`TbeOp0461.Unitary`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology FreeGroup
open scoped Matrix.Norms.L2Operator
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- Thom's sequence: `thomSeq j = thomWord (2 j) 0`. -/
def thomSeq (j : ℕ) : FreeGroup (Fin 2) := thomWord (2 * j) 0

/-- Thom's sequence consists of nontrivial elements. -/
theorem thomSeq_ne_one (j : ℕ) : thomSeq j ≠ 1 := thomWord_ne_one _ _

/-- Thom's sequence is injective. -/
theorem thomSeq_injective : Function.Injective thomSeq := fun _ _ h =>
  by simpa only [mul_eq_mul_left_iff, OfNat.ofNat_ne_zero, or_false] using thomWord_injective 0 h

/-- **Thom's Proposition 3.1 (uniform form).** For every dimension `n` there is `q` such that
`‖1 - ρ (thomSeq j)‖ ≤ 2⁻¹² / 2 ^ j` for all homomorphisms `ρ : F₂ → U(n)` and all `j ≥ q`. -/
theorem thom_uniform (n : ℕ) : ∃ q : ℕ, ∀ ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin n) ℂ,
    ∀ j, q ≤ j → uLen (ρ (thomSeq j)) ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  obtain ⟨q, hq⟩ := exists_pow_uLen_le (n := n) (ε := (2 ^ 12)⁻¹) (by positivity)
  refine ⟨q, fun ρ j hj => ?_⟩
  obtain ⟨m, hm1, hmq, hm⟩ := hq (ρ (of 0))
  exact thomLength_le isThomLength_uLen ρ hm1 hmq hm hj

/-- For each fixed homomorphism into `U(n)`, the images of Thom's sequence tend to `1`
(in the norm). -/
theorem tendsto_uLen_thomSeq (n : ℕ) (ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin n) ℂ) :
    Tendsto (fun j => uLen (ρ (thomSeq j))) atTop (𝓝 0) := by
  obtain ⟨q, hq⟩ := thom_uniform n
  have hlim : Tendsto (fun j : ℕ => ((2 : ℝ) ^ 12)⁻¹ / 2 ^ j) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul ((2 : ℝ) ^ 12)⁻¹
    simpa only [div_eq_mul_inv, one_mul, inv_pow, mul_zero] using this
  refine squeeze_zero' (Eventually.of_forall fun j => isThomLength_uLen.nonneg _) ?_ hlim
  exact eventually_atTop.2 ⟨q, fun j hj => hq ρ j hj⟩

/-! ### The catalogue encoding -/

/-- A catalogue unitary matrix is in `Matrix.unitaryGroup`. -/
theorem mem_unitaryGroup_of_unitaryMatrix {n : ℕ} (U : UnitaryMatrix n) :
    (Matrix.of U.val : Matrix (Fin n) (Fin n) ℂ) ∈ Matrix.unitaryGroup (Fin n) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff]
  ext i j
  simpa only [RCLike.star_def, Matrix.mul_apply, Matrix.of_apply, Matrix.star_apply,
      Matrix.one_apply] using U.property i j

/-- A homomorphism into the matrices underlying a catalogue representation. -/
noncomputable def repHom {G : Type} [Group G] [TopologicalSpace G] {n : ℕ}
    (π : FinUnitaryRep G n) : G →* Matrix.unitaryGroup (Fin n) ℂ where
  toFun g := ⟨Matrix.of (π.val g).val, mem_unitaryGroup_of_unitaryMatrix _⟩
  map_one' := by
    ext i j
    simp only [π.property.1, Submonoid.coe_one, Matrix.of_apply, Matrix.one_apply]
  map_mul' g h := by
    ext i j
    simp only [π.property.2, Submonoid.coe_mul, Matrix.of_apply, Matrix.mul_apply]

/-- The matrix of `repHom π g` is the catalogue matrix `π g`. -/
theorem repHom_apply {G : Type} [Group G] [TopologicalSpace G] {n : ℕ} (π : FinUnitaryRep G n)
    (g : G) : ((repHom π g : Matrix.unitaryGroup (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ) =
      Matrix.of (π.val g).val := rfl

/-- Norm convergence of catalogue matrices gives convergence in the catalogue topology. -/
theorem tendsto_unitaryMatrix_of_norm {n : ℕ} {u : ℕ → UnitaryMatrix n} {v : UnitaryMatrix n}
    (h : Tendsto (fun k => ‖(Matrix.of (u k).val : Matrix (Fin n) (Fin n) ℂ) - Matrix.of v.val‖)
      atTop (𝓝 0)) : Tendsto u atTop (𝓝 v) := by
  rw [tendsto_subtype_rng]
  have : Tendsto (fun k => (Matrix.of (u k).val : Matrix (Fin n) (Fin n) ℂ)) atTop
      (𝓝 (Matrix.of v.val)) := tendsto_iff_norm_sub_tendsto_zero.2 h
  exact this

/-- The free group `F₂` embeds in any group satisfying the catalogue's `IsFreeGroupTwo`. -/
theorem exists_injective_of_isFreeGroupTwo {G : Type} [Group G] (hG : IsFreeGroupTwo G) :
    ∃ φ : FreeGroup (Fin 2) →* G, Function.Injective φ ∧
      ∃ ψ : G →* FreeGroup (Fin 2), ∀ x, ψ (φ x) = x := by
  obtain ⟨a, b, hu⟩ := hG
  obtain ⟨ψ, ⟨hψa, hψb⟩, -⟩ := hu (FreeGroup (Fin 2)) (of 0) (of 1)
  let φ : FreeGroup (Fin 2) →* G := FreeGroup.lift ![a, b]
  have hψφ : ψ.comp φ = MonoidHom.id _ := by
    ext i
    fin_cases i <;> simp [φ, hψa, hψb]
  refine ⟨φ, fun x y hxy => ?_, ψ, fun x => DFunLike.congr_fun hψφ x⟩
  have := congrArg ψ hxy
  simpa using (DFunLike.congr_fun hψφ x).symm.trans (this.trans (DFunLike.congr_fun hψφ y))

/-- **TBE-OP-0461** (Thom). The discrete free group on two generators contains an injective
sequence converging in every finite-dimensional unitary representation. -/
theorem proved : GalindoHernandezWuFreeGroupTwoBohrConvSeq := by
  intro G _ _ _ hG
  obtain ⟨φ, hφ, -⟩ := exists_injective_of_isFreeGroupTwo hG
  refine ⟨fun j => φ (thomSeq j), 1, hφ.comp thomSeq_injective, fun n π => ?_⟩
  apply tendsto_unitaryMatrix_of_norm
  have h := tendsto_uLen_thomSeq n ((repHom π).comp φ)
  have e : ∀ j, ‖(Matrix.of (π.val (φ (thomSeq j))).val : Matrix (Fin n) (Fin n) ℂ) -
      Matrix.of (π.val 1).val‖ = uLen ((repHom π).comp φ (thomSeq j)) := by
    intro j
    rw [uLen, ← norm_neg, neg_sub, MonoidHom.comp_apply, repHom_apply]
    congr 2
    rw [← repHom_apply, _root_.map_one, Submonoid.coe_one]
  simpa only [e] using h

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end
end _Consolidated_015

-- Source: TbeOp0464/Assembly.lean
section _Consolidated_016

/-!
# A continuous element of the Chu quasi-dual

On any three representations we can use a single modification of the identity. This gives all
the coherence identities. For continuity in a fixed dimension, use a finite family of disjoint
balls. The representations on which a given ball works form a closed set if we require
commutation on a fixed larger open neighborhood. On that set our function is an evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55

variable {m n k : ℕ}

private theorem small_ball (u : ThreeSphere) {U : Set ThreeSphere} (hu : u ∈ U) (ho : IsOpen U) :
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ closedBall u r ⊆ U := by
  obtain ⟨r, hr, hU⟩ := nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hu)
  exact ⟨min r (1 / 2), lt_min hr (by norm_num),
    lt_of_le_of_lt (min_le_right _ _) (by norm_num),
    (closedBall_subset_closedBall (min_le_left _ _)).trans hU⟩

/-- Three representations admit a common ball. -/
theorem common_ball (π : FinUnitaryRep G m) (ρ : FinUnitaryRep G n)
    (σ : FinUnitaryRep G k) :
    ∃ u r, Admissible π u r ∧ Admissible ρ u r ∧ Admissible σ u r := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨u, hu⟩ :=
    ((finite_exceptional π).union ((finite_exceptional ρ).union (finite_exceptional σ)))
      |>.exists_notMem
  simp only [mem_union, exceptional, mem_ofPred, not_or, not_not] at hu
  obtain ⟨⟨U, ho, hu, hg⟩, ⟨V, hp, hv, hi⟩, ⟨W, hq, hw, hj⟩⟩ := hu
  obtain ⟨r, hr, hr', h⟩ := small_ball u
    (U := U ∩ (V ∩ W)) ⟨hu, hv, hw⟩ (ho.inter (hp.inter hq))
  exact ⟨u, r, ⟨hr, hr', U, ho, fun _ hx ↦ (h hx).1, hg⟩,
    ⟨hr, hr', V, hp, fun _ hx ↦ (h hx).2.1, hi⟩, hr, hr', W, hq, fun _ hx ↦ (h hx).2.2, hj⟩

private theorem continuous_at_element (g : G) :
    Continuous fun π : FinUnitaryRep G n ↦ π.val g :=
  (continuous_eval_const g).comp continuous_subtypeVal

private theorem closed_good (U : Set ThreeSphere) :
    IsClosed {π : FinUnitaryRep G n | Good π U} := by
  simp only [Good, ofPred_forall]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_at_element (a * b))
      (continuous_at_element (b * a))


/-- Evaluate using any sufficiently small ball at a nonexceptional point. -/
def selected (π : FinUnitaryRep G n) : UnitaryMatrix n :=
  let u := (common_ball π π π).choose
  let r := (common_ball π π π).choose_spec.choose
  have h : Admissible π u r := (common_ball π π π).choose_spec.choose_spec.1
  π.val (bump u r h.1 h.2.1)

private theorem selected_eq (π : FinUnitaryRep G n) {u : ThreeSphere} {r : ℝ}
    (h : Admissible π u r) :
    selected π = π.val (bump u r h.1 h.2.1) :=
  move π (common_ball π π π).choose_spec.choose_spec.1 h

/-- Finite closed pasting of the evaluations. -/
theorem selected_continuous (n : ℕ) :
    Continuous (selected (n := n)) := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨s, _, hs⟩ := (Set.infinite_univ (α := ThreeSphere)).exists_subset_card_eq
    (Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) + 1)
  obtain ⟨U, ho, hd⟩ := s.finite_toSet.t2_separation
  refine continuous_iff_isClosed.mpr fun t ht ↦ ?_
  have e : selected ⁻¹' t = ⋃ x ∈ (s : Set ThreeSphere),
      {π | Good π (U x)} ∩ (selected ⁻¹' t) := by
    ext π
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred, Finset.mem_coe]
    exact ⟨fun h ↦ by
      obtain ⟨x, hx, hg⟩ := exists_good π s U hd (by rw [hs]; exact Nat.lt_succ_self _)
      exact ⟨x, hx, hg, h⟩, by rintro ⟨_, _, _, h⟩; exact h⟩
  rw [e]
  apply s.finite_toSet.isClosed_biUnion
  intro x _
  obtain ⟨r, hr, hr', hx⟩ := small_ball x (ho x).1 (ho x).2
  have he : {π | Good π (U x)} ∩ (selected ⁻¹' t) =
      {π | Good π (U x)} ∩ ((fun π : FinUnitaryRep G n ↦ π.val (bump x r hr hr')) ⁻¹' t) := by
    ext π
    simp only [mem_inter_iff, mem_ofPred, mem_preimage]
    exact and_congr_right fun h ↦ by
      rw [selected_eq π (show Admissible π x r from ⟨hr, hr', U x, (ho x).2, hx, h⟩)]
  rw [he]
  exact (closed_good _).inter (ht.preimage (continuous_at_element _))

/-- Simultaneous agreement on three representations. -/
theorem simultaneous (π : FinUnitaryRep G m) (ρ : FinUnitaryRep G n)
    (σ : FinUnitaryRep G k) :
    ∃ g : G, selected π = π.val g ∧ selected ρ = ρ.val g ∧ selected σ = σ.val g := by
  obtain ⟨u, r, hπ, hρ, hσ⟩ := common_ball π ρ σ
  exact ⟨bump u r hπ.1 hπ.2.1, selected_eq π hπ, selected_eq ρ hρ,
    selected_eq σ hσ⟩

/-- The value of a modification supported over any admissible ball. -/
def patch : ChuQuasiDual G := by
  refine ⟨fun n ↦ ⟨selected, selected_continuous n⟩, ?_, ?_, ?_⟩
  · intro n U π ρ h
    obtain ⟨g, hπ, hρ, _⟩ := simultaneous π ρ ρ
    simp only [ContinuousMap.coe_mk, hπ, hρ]
    exact h g
  · intro m n e π ρ σ h
    obtain ⟨g, hπ, hρ, hσ⟩ := simultaneous π ρ σ
    simp only [ContinuousMap.coe_mk, hπ, hρ, hσ]
    exact h g
  · intro m n e π ρ σ h
    obtain ⟨g, hπ, hρ, hσ⟩ := simultaneous π ρ σ
    simp only [ContinuousMap.coe_mk, hπ, hρ, hσ]
    exact h g

/-- At a point evaluation the modification can be made away from that point. -/
theorem patch_eval (π : FinUnitaryRep G n) (x : ThreeSphere) (f : ThreeSphere → UnitaryMatrix n)
    (h : ∀ g : G, π.val g = f (g.toMap x)) : patch.val n π = f x := by
  have : Infinite ThreeSphere := sphere_infinite
  obtain ⟨u, hu⟩ := (Set.finite_singleton x).exists_notMem
  obtain ⟨r, hr, hr', hb⟩ := small_ball u (U := {x}ᶜ) hu isClosed_singleton.isOpen_compl
  have hg : Good π {x}ᶜ := by
    intro a b ha _
    rw [h, h]
    simp [ha x (by simp)]
  have ha : Admissible π u r := ⟨hr, hr', _, isClosed_singleton.isOpen_compl, hb, hg⟩
  change selected π = f x
  rw [selected_eq π ha, h, bump_eq u r hr hr' x (fun hx ↦ hb hx rfl)]

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_016

-- Source: TbeOp0465.lean
section _Consolidated_017

/-!
# TBE-OP-0465: a nontrivial Tychonoff `G`-space with only trivial `G`-compactifications

Smirnov asked (in the 1980s; recorded by Megrelishvili, *Open Problems in Topology II*, Ch. 43,
Question 2.2) whether there are a Hausdorff topological group `G` and a nontrivial Tychonoff
`G`-space `X` whose only equivariant compactification is a point, i.e. every continuous equivariant
map from `X` into a compact Hausdorff `G`-space is constant. Pestov (*A topological transformation
group without non-trivial equivariant compactifications*, Adv. Math. 311 (2017),
arXiv:1601.03084; full text read) answered yes, with a separable metrizable group acting on the
space of rationals.

We prove `proved : SmirnovNontrivialTychonoffTrivialGCompactifications` with a variant of Pestov's
construction (files `Space`, `Group`, `Action`): the space `Pt` of iterated double fans with a
tree ultrametric, acted on by the group `Gsub` of lifted slot shifts with the topology of pointwise
convergence.

The collapse argument (`const_of_equivariant`) follows Megrelishvili's fan argument as presented
by Pestov (§3.1, §3.5, §5.3). Let `f : Pt → Y` be continuous and equivariant, `Y` compact
Hausdorff. Since `Y` is compact, group elements close to the identity move every point of `Y` by
a uniformly small amount (`IsCompact.mem_uniformity_of_prod`); such elements include every shift
of a slot not occurring in a given finite set of points. On the `n`-th edge of the double fan from
`x` to `y`, the shift carrying a point near the mark `mark s k` to a point near the next mark
outwards shows that `f` of these two marks are close for all large `n`; by induction on `k`, `f`
of `mark s k` is close to `f` of the tip for large `n`. As the marks `mark s k` converge to the
base point uniformly in `n`, `f (tip n) → f x` (side `false`) and `f (tip n) → f y` (side `true`),
so `f x = f y`.

Departures from Pestov: all stages are built at once as an inductive type, with fans on all ordered
pairs (including `x = y`); rational intervals are replaced by `ℤ`-chains, and the acting group
consists of lifted integer shifts of these chains rather than all order-preserving bijections of
the intervals; the metric is a tree ultrametric rather than a path metric. The resulting space
is countable and metrizable, and every point is the limit of the marks of the fans based at it;
we do not formalize its identification with the rationals, which the question does not require.
The detailed proofs of continuity are our own (written by the agents, not taken from the paper).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

theorem isGAction_act : Opit2Ch38To55.IsGAction act :=
  ⟨continuous_act, fun _ => rfl, fun _ _ _ => rfl⟩

theorem dist_mark_side (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    dist (Pt.fan x y n (.mark s k)) (side s x y) = (2⁻¹ : ℝ) ^ (k + 1) := by
  have := dist_par (fan_ne_root x y n (.mark s k))
  rw [show par (Pt.fan x y n (.mark s k)) = side s x y from rfl] at this
  rw [this]; simp only [wt, inv_pow, NNReal.coe_inv, NNReal.coe_pow, NNReal.coe_ofNat]

theorem dist_slot_neg (x y : Pt) (n : ℕ) (s : Bool) (k J : ℕ) :
    dist (Pt.fan x y n (.slot s k (-(J : ℤ)))) (Pt.fan x y n (.mark s k)) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ J := by
  have := dist_par (fan_ne_root x y n (.slot s k (-(J : ℤ))))
  have hp : par (Pt.fan x y n (.slot s k (-(J : ℤ)))) = Pt.fan x y n (.mark s k) := by
    rw [par_slot]; simp only [show -(J : ℤ) ≤ 0 by omega, ↓reduceIte]
  rw [hp] at this
  rw [this, wt_slot]; simp only [inv_pow, Int.natAbs_neg, Int.natAbs_natCast, NNReal.coe_mul,
      NNReal.coe_inv, NNReal.coe_pow, NNReal.coe_ofNat]

theorem dist_slot_pos (x y : Pt) (n : ℕ) (s : Bool) (k J : ℕ) :
    dist (Pt.fan x y n (.slot s k ((J : ℤ) + 1))) (Pt.fan x y n (outerPos s k)) =
      (2⁻¹ : ℝ) ^ (k + 2) * 2⁻¹ ^ (J + 1) := by
  have := dist_par (fan_ne_root x y n (.slot s k ((J : ℤ) + 1)))
  have hp : par (Pt.fan x y n (.slot s k ((J : ℤ) + 1))) = Pt.fan x y n (outerPos s k) := by
    rw [par_slot]; simp only [show ¬ (J : ℤ) + 1 ≤ 0 by omega, ↓reduceIte]
  rw [hp] at this
  rw [this, wt_slot]
  have : ((J : ℤ) + 1).natAbs = J + 1 := by omega
  simp only [inv_pow, this, NNReal.coe_mul, NNReal.coe_inv, NNReal.coe_pow, NNReal.coe_ofNat]

theorem tendsto_slot_neg (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    Tendsto (fun J : ℕ => Pt.fan x y n (.slot s k (-(J : ℤ)))) atTop
      (𝓝 (Pt.fan x y n (.mark s k))) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [dist_slot_neg]
  have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num)).const_mul ((2⁻¹ : ℝ) ^ (k + 2))
  simpa only [inv_pow, mul_zero] using this

theorem tendsto_slot_pos (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) :
    Tendsto (fun J : ℕ => Pt.fan x y n (.slot s k ((J : ℤ) + 1))) atTop
      (𝓝 (Pt.fan x y n (outerPos s k))) := by
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [dist_slot_pos]
  have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num)).comp (tendsto_add_atTop_nat 1)).const_mul ((2⁻¹ : ℝ) ^ (k + 2))
  simpa only [inv_pow, Function.comp_apply, mul_zero] using this

/-- For a finite set of points, all large edges carry slots not occurring in these points. -/
theorem eventually_not_mem_slots (F : Finset Pt) (x y : Pt) (s : Bool) (k : ℕ) :
    ∀ᶠ n in atTop, ∀ q ∈ F, (x, y, n, s, k) ∉ slots q := by
  refine Filter.eventually_atTop.2 ⟨(F.biUnion slots).sup (fun t => t.2.2.1) + 1, ?_⟩
  intro n hn q hq ht
  have : n ≤ (F.biUnion slots).sup (fun t => t.2.2.1) :=
    Finset.le_sup (f := fun t : Slot => t.2.2.1) (Finset.mem_biUnion.2 ⟨q, hq, ht⟩)
  omega

section Collapse

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
  {actY : Gsub → Y → Y} {f : Pt → Y}

/-- Every continuous equivariant map from `Pt` into a compact Hausdorff `Gsub`-space is
constant. -/
theorem const_of_equivariant (hY : Opit2Ch38To55.IsGAction actY) (hf : Continuous f)
    (heq : ∀ g x, f (act g x) = actY g (f x)) (x₁ x₂ : Pt) : f x₁ = f x₂ := by
  let _ : UniformSpace Y := uniformSpaceOfCompactR1
  -- group elements fixing a finite set move all points of `Y` uniformly little
  have hunif : ∀ U ∈ 𝓤 Y, ∃ F : Finset Pt, ∀ g : Gsub,
      (∀ p ∈ F, (g : Equiv.Perm Pt) p = p) → ∀ z, (actY g z, z) ∈ U := by
    intro U hU
    obtain ⟨v, hv, hvU⟩ := isCompact_univ.mem_uniformity_of_prod (f := actY)
      (s := univ) (q := 1) hY.1.continuousOn (mem_univ _) hU
    rw [nhdsWithin_univ] at hv
    obtain ⟨F, hF⟩ := exists_finset_of_mem_nhds_one hv
    refine ⟨F, fun g hg z => ?_⟩
    have := hvU g (hF g hg) z (mem_univ _)
    rwa [hY.2.1] at this
  -- the slot step on side `s`
  have step : ∀ (x y : Pt) (s : Bool) (k : ℕ), ∀ U ∈ 𝓤 Y, ∀ᶠ n in atTop,
      (f (.fan x y n (.mark s k)), f (.fan x y n (outerPos s k))) ∈ U := by
    intro x y s k U hU
    obtain ⟨W, hW, hWs, hWU⟩ := comp_comp_symm_mem_uniformity_sets hU
    obtain ⟨F, hF⟩ := hunif W hW
    filter_upwards [eventually_not_mem_slots F x y s k] with n hn
    have h1 : ∀ᶠ J : ℕ in atTop,
        (f (.fan x y n (.slot s k (-(J : ℤ)))), f (.fan x y n (.mark s k))) ∈ W :=
      ((hf.tendsto _).comp (tendsto_slot_neg x y n s k)) (SetRel.ball_mem_nhds _ hW)
    have h2 : ∀ᶠ J : ℕ in atTop,
        (f (.fan x y n (.slot s k ((J : ℤ) + 1))), f (.fan x y n (outerPos s k))) ∈ W :=
      ((hf.tendsto _).comp (tendsto_slot_pos x y n s k)) (SetRel.ball_mem_nhds _ hW)
    obtain ⟨J, hJ1, hJ2⟩ := (h1.and h2).exists
    set g := shiftElt (x, y, n, s, k) (2 * (J : ℤ) + 1)
    have hg : ∀ p ∈ F, (g : Equiv.Perm Pt) p = p := fun p hp =>
      shiftElt_apply_of_not_mem _ (hn p hp)
    have hgz : act g (.fan x y n (.slot s k (-(J : ℤ)))) =
        .fan x y n (.slot s k ((J : ℤ) + 1)) := by
      change ((shiftElt (x, y, n, s, k) (2 * (J : ℤ) + 1) : Gsub) : Equiv.Perm Pt) _ = _
      have hj : -(J : ℤ) + (2 * J + 1) = J + 1 := by ring
      rw [shiftElt_apply_slot, hj]
    have h3 := hF g hg (f (.fan x y n (.slot s k (-(J : ℤ)))))
    rw [← heq, hgz] at h3
    exact hWU (SetRel.prodMk_mem_comp (SetRel.prodMk_mem_comp (SetRel.symm W hJ1)
      (SetRel.symm W h3)) hJ2)
  -- by induction, marks are close to the tip on all large edges
  have marks : ∀ (x y : Pt) (s : Bool) (k : ℕ), ∀ U ∈ 𝓤 Y, ∀ᶠ n in atTop,
      (f (.fan x y n (.mark s k)), f (.fan x y n .tip)) ∈ U := by
    intro x y s k
    induction k with
    | zero => exact step x y s 0
    | succ k ih =>
      intro U hU
      obtain ⟨W, hW, hWU⟩ := comp_mem_uniformity_sets hU
      filter_upwards [step x y s (k + 1) W hW, ih W hW] with n h1 h2
      exact hWU (SetRel.prodMk_mem_comp h1 h2)
  -- the tips converge to the base point of each side
  have tips : ∀ (x y : Pt) (s : Bool),
      Tendsto (fun n => f (.fan x y n .tip)) atTop (𝓝 (f (side s x y))) := by
    intro x y s
    rw [nhds_eq_comap_uniformity, tendsto_comap_iff]
    intro U hU
    obtain ⟨W, hW, hWs, hWU⟩ := comp_symm_mem_uniformity_sets hU
    have hball : f ⁻¹' SetRel.ball W (f (side s x y)) ∈ 𝓝 (side s x y) :=
      hf.continuousAt.preimage_mem_nhds (SetRel.ball_mem_nhds _ hW)
    obtain ⟨δ, hδ, hδb⟩ := Metric.mem_nhds_iff.1 hball
    obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (2⁻¹ : ℝ) < 1)
    have hclose : ∀ n, (f (side s x y), f (.fan x y n (.mark s K))) ∈ W := by
      intro n
      have hmem : Pt.fan x y n (.mark s K) ∈ Metric.ball (side s x y) δ := by
        rw [Metric.mem_ball, dist_mark_side]
        calc (2⁻¹ : ℝ) ^ (K + 1) ≤ 2⁻¹ ^ K :=
              pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
          _ < δ := hK
      exact SetRel.symm W (hδb hmem)
    apply Filter.mem_map.2
    filter_upwards [marks x y s K W hW] with n hn
    exact hWU (SetRel.prodMk_mem_comp (hclose n) hn)
  exact tendsto_nhds_unique (tips x₁ x₂ false) (tips x₁ x₂ true)

end Collapse

/-- **TBE-OP-0465** (Smirnov's question, answered by Pestov 2017): there are a Hausdorff
topological group `G` and a nontrivial Tychonoff `G`-space `X` such that every continuous
equivariant map from `X` into a compact Hausdorff `G`-space is constant. -/
theorem proved : Opit2Ch38To55.SmirnovNontrivialTychonoffTrivialGCompactifications :=
  ⟨Gsub, Pt, inferInstance, inferInstance, inferInstance, act, inferInstance, inferInstance,
    inferInstance, ⟨⟨.base false, .base true, by simp⟩⟩, isGAction_act,
    fun _ _ _ _ _ _ hY hf heq => const_of_equivariant hY hf heq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end
end _Consolidated_017

-- Source: TbeOp1979.lean
section _Consolidated_018

/-!
# An orbit-space compactification that cannot be lifted

Problem TBE-OP-1979 (a question of L. G. Zambakhidze, Question 2.9 of M. Megrelishvili's chapter
of *Open Problems in Topology II*, 2007) asks whether, for a compact group `G` and a Tychonoff
`G`-space `X`, every compactification `B` of the orbit space `X/G` is the orbit space of some
`G`-compactification of `X` (an equivariant compact Hausdorff space containing `X` as a dense
subspace) over `X/G`. The answer is no, already for the two-element group acting freely. With a
countable set of rows `R`, an uncountable discrete set of columns `C` and `L = ℕ × S` for the
two-element group `S`, take `B = R* × C* × L*` (one-point compactifications) and let the orbit
space be the dense subspace made of the finite grid together with the row ends `(r, ∞, ∞)` and
column ends `(∞, c, ∞)`. Above each grid point the two sheets carry a row label and a column
label, twisted by the `S`-component of the level. In any equivariant compactification lying over
`B`, choosing a column outside countably many exceptions and then a suitable row produces four
distinct limits over the point `(r, c, ∞)`, which cannot form an orbit of a group of order two.
No published source recording this answer was found; not claimed as new.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped _root_.OnePoint
open Opit2Ch38To55

private theorem common_column {P : ℕ → Col → Prop} (h : ∀ r, ∀ᶠ c in cofinite, P r c) :
    ∃ c, ∀ r, P r c := by
  classical
  by_contra! bad
  have hc (r : ℕ) : {c | ¬ P r c}.Countable := (h r).countable
  apply not_countable_univ (α := Col)
  apply (countable_iUnion hc).mono
  intro c _
  obtain ⟨r, hr⟩ := bad c
  exact mem_iUnion.mpr ⟨r, hr⟩

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

private theorem separate (f : Sheet → Y) (hi : Injective f) :
    ∃ F : Sheet → Set Y, (∀ s, F s ∈ 𝓝 (f s) ∧ IsClosed (F s)) ∧
      Pairwise (fun s t ↦ Disjoint (F s) (F t)) := by
  have h : Pairwise (fun s t ↦ Disjoint (𝓝 (f s)) (𝓝 (f t))) :=
    fun _ _ ne ↦ disjoint_nhds_nhds.mpr (hi.ne ne)
  exact h.exists_mem_filter_basis_of_disjoint fun s ↦ closed_nhds_basis (f s)

private theorem limits_in_one_fiber (i : Total → Y) (hi : IsEmbedding i)
    (p : Y → Box) (hp : Continuous p) (he : ∀ x, p (i x) = base x.place) :
    ∃ f : Sheet × Sheet → Y, Injective f ∧ ∀ a b, p (f a) = p (f b) := by
  classical
  have inject_end (v : Place) : Injective (fun s ↦ i (⟨v, s⟩ : Total)) :=
    fun _ _ e ↦ congrArg Total.sheet (hi.injective e)
  choose R hR dR using fun r ↦ separate (fun s ↦ i ⟨.row r, s⟩) (inject_end (.row r))
  choose C hC dC using fun c ↦ separate (fun s ↦ i ⟨.col c, s⟩) (inject_end (.col c))
  have rows (r : ℕ) : ∀ᶠ c in cofinite, ∀ s t : Sheet,
      ∀ᶠ n in atTop, i (grid r c s t n) ∈ R r s := by
    apply eventually_all.mpr
    intro s
    apply eventually_all.mpr
    intro t
    exact Filter.Eventually.curry (((hi.continuous.tendsto _).comp (row_limit r s t)) (hR r s).1)
  have cols (c : Col) : ∀ᶠ r in (cofinite : Filter ℕ), ∀ s t : Sheet,
      ∀ᶠ n in atTop, i (grid r c s t n) ∈ C c t := by
    apply eventually_all.mpr
    intro s
    apply eventually_all.mpr
    intro t
    exact Filter.Eventually.curry (((hi.continuous.tendsto _).comp (col_limit c s t)) (hC c t).1)
  obtain ⟨c, hc⟩ := common_column rows
  obtain ⟨r, hr⟩ := (cols c).exists
  obtain ⟨u, hu⟩ := exists_ultrafilter_le (atTop : Filter ℕ)
  let seq (a : Sheet × Sheet) (n : ℕ) := i (grid r c a.1 a.2 n)
  let f (a : Sheet × Sheet) := (u.map (seq a)).lim
  have lims (a : Sheet × Sheet) : Tendsto (seq a) u (𝓝 (f a)) := (u.map (seq a)).le_nhds_lim
  have rowmem (a : Sheet × Sheet) : f a ∈ R r a.1 :=
    (hR r a.1).2.mem_of_tendsto (lims a) (hu (hc r a.1 a.2))
  have colmem (a : Sheet × Sheet) : f a ∈ C c a.2 :=
    (hC c a.2).2.mem_of_tendsto (lims a) (hu (hr a.1 a.2))
  refine ⟨f, ?_, ?_⟩
  · intro a b e
    apply Prod.ext
    · by_contra ne
      exact Set.disjoint_left.mp (dR r ne) (rowmem a) (e ▸ rowmem b)
    · by_contra ne
      exact Set.disjoint_left.mp (dC c ne) (colmem a) (e ▸ colmem b)
  · have down (a : Sheet × Sheet) : p (f a) = ((r : OnePoint ℕ), (c : OnePoint Col), ∞) := by
      apply tendsto_nhds_unique ((hp.tendsto _).comp (lims a))
      simpa only [Function.comp_def, seq, he] using (grid_limit r c a.1 a.2).mono_left hu
    exact fun a b ↦ (down a).trans (down b).symm

/-- A free action of a two-element compact group on a Tychonoff space has an orbit
compactification over which any compact Hausdorff extension has a fiber of size at least four. -/
theorem disproved : ¬ ZambakhidzeCompactGroupLiftOrbitCompactification := by
  intro h
  obtain ⟨Y, t, a, i, p, hK, hT, _, hi, _, _, hp, hOrbit, he⟩ := h Sheet Total Place Box
    act Total.place base inferInstance inferInstance inferInstance inferInstance action_spec.1
    place_quotient action_spec.2 inferInstance inferInstance base_embedding base_dense
  obtain ⟨f, hf, hsame⟩ := limits_in_one_fiber i hi p hp.continuous he
  choose g hg using fun x ↦ (hOrbit _ _).mp (hsame (1, 1) x)
  have hinj : Injective g := fun x y e ↦ hf ((hg x).symm.trans (e ▸ hg y))
  exact (by decide : ¬ Fintype.card (Sheet × Sheet) ≤ Fintype.card Sheet)
    (Fintype.card_le_of_injective _ hinj)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

end
end _Consolidated_018

-- Source: TbeOp0879/Lift.lean
section _Consolidated_019

/-!
# From a small point stabilizer to small compressions

A relative rotation of a finite-dimensional subspace and an orthogonal copy, obtained
from a countable cover, gives access to a ball of operator compressions. The dilation
of a contraction uses a factorization of the positive defect operator. Unitaries with
equal compressions belong to the same double coset of the pointwise stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H V : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

private theorem match_maps {M : Type} [AddCommGroup M] [Module ℂ M] [FiniteDimensional ℂ M]
    (f g : M →ₗ[ℂ] H) (h : ∀ x, ‖f x‖ = ‖g x‖) :
    ∃ w : UnitarySOT H, ∀ x, w (f x) = g x := by
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  have he (x : LinearMap.range f) : f (r x) = x :=
    congrArg Subtype.val (LinearMap.congr_fun hr x)
  let u : LinearMap.range f →ₗᵢ[ℂ] H :=
    ⟨g.comp r, fun x => (h (r x)).symm.trans (congrArg norm (he x))⟩
  obtain ⟨w, hw⟩ := match_frames (LinearMap.range f).subtypeₗᵢ u
  refine ⟨w, fun x => (hw (f.rangeRestrict x)).trans ?_⟩
  change g (r (f.rangeRestrict x)) = g x
  rw [← sub_eq_zero, ← map_sub, ← norm_eq_zero, ← h, map_sub, he]
  simp only [LinearMap.codRestrict_apply, sub_self, norm_zero]

private theorem match_pair (e j f k : V →ₗᵢ[ℂ] H)
    (h : ∀ x y, inner ℂ (e x) (j y) = inner ℂ (f x) (k y)) :
    ∃ w : UnitarySOT H, (∀ x, w (e x) = f x) ∧ ∀ x, w (j x) = k x := by
  let A := e.toLinearMap.coprod j.toLinearMap
  let B := f.toLinearMap.coprod k.toLinearMap
  have he : ∀ x, ‖A x‖ = ‖B x‖ := by
    rintro ⟨x, y⟩
    change ‖e x + j y‖ = ‖f x + k y‖
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simp only [norm_add_sq (𝕜 := ℂ), LinearIsometry.norm_map, h]
  obtain ⟨w, hw⟩ := match_maps A B he
  exact ⟨w, fun x => by simpa [A, B] using hw (x, 0),
    fun y => by simpa [A, B] using hw (0, y)⟩

private theorem defect (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ S : V →L[ℂ] V, ∀ x, ‖T x‖ ^ 2 + ‖S x‖ ^ 2 = ‖x‖ ^ 2 := by
  have : CompleteSpace V := FiniteDimensional.completeSpace ℂ V
  let P := 1 - star T * T
  have hp (x : V) : inner ℂ (P x) x = ((‖x‖ ^ 2 - ‖T x‖ ^ 2 : ℝ) : ℂ) := by
    simp [P, ContinuousLinearMap.star_eq_adjoint, inner_sub_left,
      ContinuousLinearMap.adjoint_inner_left, inner_self_eq_norm_sq_to_K]
  have hP : 0 ≤ P := by
    rw [ContinuousLinearMap.nonneg_iff_isPositive, ContinuousLinearMap.isPositive_iff_complex]
    intro x
    rw [hp]
    have h := sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg _) (ht x) 2)
    simpa only [RCLike.re_to_complex, Complex.ofReal_re, true_and] using And.intro
      (rfl : ((‖x‖ ^ 2 - ‖T x‖ ^ 2 : ℝ) : ℂ) = _) h
  obtain ⟨S, hs⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hP
  refine ⟨S, fun x => ?_⟩
  have h := congrArg Complex.re (hp x)
  rw [hs, mul_apply_eq_comp, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_inner_left, Complex.ofReal_re] at h
  change RCLike.re (inner ℂ (S x) (S x)) = _ at h
  rw [inner_self_eq_norm_sq] at h
  linarith

private theorem rotation (e j : V →ₗᵢ[ℂ] H) (he : ∀ x y, inner ℂ (e x) (j y) = 0)
    (a b : ℝ) (hab : a ^ 2 + b ^ 2 = 1) :
    ∃ w : UnitarySOT H, (∀ x, w (e x) = (a : ℂ) • e x + (b : ℂ) • j x) ∧
      ∀ x, w (j x) = (b : ℂ) • e x + (-a : ℂ) • j x := by
  have hf (c d : ℝ) (hcd : c ^ 2 + d ^ 2 = 1) (x : V) :
      ‖(c : ℂ) • e x + (d : ℂ) • j x‖ = ‖x‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [norm_add_sq (𝕜 := ℂ), inner_smul_left, inner_smul_right, he]
    simp only [mul_zero, map_zero, add_zero, norm_smul, LinearIsometry.norm_map,
      Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs, ← add_mul, hcd, one_mul]
  let f : V →ₗᵢ[ℂ] H :=
    ⟨(a : ℂ) • e.toLinearMap + (b : ℂ) • j.toLinearMap, hf a b hab⟩
  let k : V →ₗᵢ[ℂ] H :=
    ⟨(b : ℂ) • e.toLinearMap + (-a : ℂ) • j.toLinearMap, fun x => by
      change ‖(b : ℂ) • e x + (-a : ℂ) • j x‖ = ‖x‖
      simpa only [Complex.ofReal_neg] using hf b (-a) (by nlinarith) x⟩
  apply match_pair e j f k
  intro x y
  change inner ℂ (e x) (j y) =
    inner ℂ ((a : ℂ) • e x + (b : ℂ) • j x) ((b : ℂ) • e y + (-a : ℂ) • j y)
  simp only [he, inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
    inner_eq_zero_symm.mp (he y x), LinearIsometry.inner_map_map, Complex.conj_ofReal]
  ring

private theorem small_rotation (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (e j : V →ₗᵢ[ℂ] H) (he : ∀ x y, inner ℂ (e x) (j y) = 0) :
    ∃ (w : UnitarySOT H) (c s : ℝ), L.len w ≤ ε ∧ s ≠ 0 ∧
      ∀ x, w (e x) = (c : ℂ) • e x + (s : ℂ) • j x := by
  choose P hp hp' using fun t => rotation e j he _ _ (Real.cos_sq_add_sin_sq (Real.arctan t))
  obtain ⟨f, hf⟩ := L.cover ε hε
  have h : ¬Function.Injective (f ∘ P) := fun h' => not_countable h'.countable
  unfold Function.Injective at h
  push Not at h
  obtain ⟨u, v, huv, hne⟩ := h
  let a := Real.arctan u
  let b := Real.arctan v
  refine ⟨(P u)⁻¹ * P v, Real.cos (a - b), Real.sin (a - b), hf _ _ huv, ?_, fun x => ?_⟩
  · have hl := Real.arctan_mem_Ioo u
    have hr := Real.arctan_mem_Ioo v
    change -_ < a ∧ a < _ at hl
    change -_ < b ∧ b < _ at hr
    rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith), sub_eq_zero]
    exact fun h' => hne (Real.arctan_injective h')
  · rw [UnitarySOT.mul_apply]
    have h₁ : (Real.cos b : ℂ) = (Real.cos a : ℂ) * (Real.cos (a-b) : ℂ) +
        (Real.sin a : ℂ) * (Real.sin (a-b) : ℂ) := by
      norm_cast
      rw [← Real.cos_sub, sub_sub_cancel]
    have h₂ : (Real.sin b : ℂ) = (Real.sin a : ℂ) * (Real.cos (a-b) : ℂ) -
        (Real.cos a : ℂ) * (Real.sin (a-b) : ℂ) := by
      norm_cast
      rw [← Real.sin_sub, sub_sub_cancel]
    have h₃ : P v (e x) = P u ((Real.cos (a-b) : ℂ) • e x + (Real.sin (a-b) : ℂ) • j x) := by
      change P v (e x) = toLIE (P u) _
      rw [map_add, map_smul, map_smul, coe_toLIE, hp, hp, hp']
      unfold a b at *
      rw [h₁, h₂]
      module
    rw [h₃, inv_apply_self]

private theorem dilate (e j k : V →ₗᵢ[ℂ] H)
    (hej : ∀ x y, inner ℂ (e x) (j y) = 0) (hek : ∀ x y, inner ℂ (e x) (k y) = 0)
    (hjk : ∀ x y, inner ℂ (j x) (k y) = 0)
    (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ u : UnitarySOT H, (∀ x, u (e x) = e x) ∧
      (∀ x y, inner ℂ (e x) (u (j y)) = 0) ∧
      ∀ x y, inner ℂ (j x) (u (j y)) = inner ℂ x (T y) := by
  obtain ⟨S, hs⟩ := defect T ht
  let f := j.toLinearMap.comp T.toLinearMap + k.toLinearMap.comp S.toLinearMap
  have hn (x : V) : ‖f x‖ = ‖x‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    change ‖j (T x) + k (S x)‖ ^ 2 = _
    simp only [norm_add_sq (𝕜 := ℂ), hjk, map_zero, mul_zero, add_zero,
      LinearIsometry.norm_map, hs]
  let w : V →ₗᵢ[ℂ] H := ⟨f, hn⟩
  have hw (x y : V) : inner ℂ (e x) (w y) = 0 := by
    change inner ℂ (e x) (j (T y) + k (S y)) = 0
    rw [inner_add_right, hej, hek, add_zero]
  obtain ⟨u, hu, hu'⟩ := match_pair e j e w fun x y => (hej x y).trans (hw x y).symm
  refine ⟨u, hu, fun x y => by rw [hu', hw], fun x y => ?_⟩
  rw [hu']
  change inner ℂ (j x) (j (T y) + k (S y)) = _
  rw [inner_add_right, hjk, add_zero, j.inner_map_map]

private theorem realize (L : Displacement (UnitarySOT H)) (ε : ℝ)
    (e j k : V →ₗᵢ[ℂ] H)
    (hej : ∀ x y, inner ℂ (e x) (j y) = 0) (hek : ∀ x y, inner ℂ (e x) (k y) = 0)
    (hjk : ∀ x y, inner ℂ (j x) (k y) = 0)
    (h : ∀ u : UnitarySOT H, (∀ x, u (e x) = e x) → L.len u ≤ ε)
    (w : UnitarySOT H) (c s : ℝ) (hl : L.len w ≤ ε)
    (hw : ∀ x, w (e x) = (c : ℂ) • e x + (s : ℂ) • j x)
    (T : V →L[ℂ] V) (ht : ∀ x, ‖T x‖ ≤ ‖x‖) :
    ∃ v : UnitarySOT H, L.len v ≤ 3 * ε ∧ ∀ x y,
      inner ℂ (e x) (v (e y)) =
      (c : ℂ) ^ 2 * inner ℂ x y + (s : ℂ) ^ 2 * inner ℂ x (T y) := by
  obtain ⟨u, hu, h₁, h₂⟩ := dilate e j k hej hek hjk T ht
  refine ⟨w⁻¹ * u * w, ?_, fun x y => ?_⟩
  · linarith [L.inv w, h u hu, L.mul w⁻¹ u, L.mul (w⁻¹ * u) w]
  · simp only [UnitarySOT.mul_apply]
    rw [← (toLIE w).inner_map_map, coe_toLIE, apply_inv_self, hw, hw]
    change inner ℂ _ (toLIE u _) = _
    rw [map_add, map_smul, map_smul, coe_toLIE, hu]
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      Complex.conj_ofReal, h₁, h₂, inner_eq_zero_symm.mp (hej y x), e.inner_map_map]
    ring

private theorem match_compression (L : Displacement (UnitarySOT H)) (ε : ℝ)
    (e : V →ₗᵢ[ℂ] H) (h : ∀ u : UnitarySOT H, (∀ x, u (e x) = e x) → L.len u ≤ ε)
    (v g : UnitarySOT H) (hg : ∀ x y, inner ℂ (e x) (v (e y)) = inner ℂ (e x) (g (e y))) :
    L.len g ≤ L.len v + 2 * ε := by
  obtain ⟨u, hu, hu'⟩ := match_pair e ((toLIE v).toLinearIsometry.comp e) e
    ((toLIE g).toLinearIsometry.comp e) hg
  have hfix : ∀ x, ((u * v)⁻¹ * g) (e x) = e x := by
    intro x
    have he : (u * v) (e x) = g (e x) := hu' x
    rw [UnitarySOT.mul_apply, ← he, inv_apply_self]
  have ht := L.mul (u * v) ((u * v)⁻¹ * g)
  rw [mul_inv_cancel_left] at ht
  linarith [h u hu, h _ hfix, L.mul u v]

private theorem unit_ball (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, ∀ x : E, ‖g x - x‖ ≤ δ * ‖x‖ := by
  let := FiniteDimensional.proper ℂ E
  let U := {p : UnitarySOT H × E | ‖p.1 p.2 - p.2‖ < δ}
  have hc : Continuous (fun p : UnitarySOT H × E => (p.2 : H)) :=
    continuous_subtypeVal.comp continuous_snd
  have hu : IsOpen U := isOpen_lt
    ((UnitarySOT.continuous_eval.comp (continuous_fst.prodMk hc)).sub hc).norm continuous_const
  let S := Metric.sphere (0 : E) 1
  have ha : {1} ×ˢ S ⊆ U := by
    rintro ⟨g, x⟩ ⟨hg, _⟩
    change g = 1 at hg
    simp only [hg, mem_ofPred_eq, UnitarySOT.one_apply, sub_self, norm_zero, hδ, U]
  obtain ⟨u, v, h₁, _, h₂, h₃, h₄⟩ :=
    generalized_tube_lemma isCompact_singleton (isCompact_sphere _ _) hu ha
  filter_upwards [h₁.mem_nhds (h₂ (mem_singleton (1 : UnitarySOT H)))] with g hg
  intro x
  by_cases hx : x = 0
  · subst x
    simp only [ZeroMemClass.coe_zero, show g 0 = 0 from map_zero (toLIE g), sub_self, norm_zero,
        mul_zero, Std.le_refl]
  have hn := norm_pos_iff.mpr hx
  let a := (‖x‖ : ℂ)⁻¹
  have he : ‖a‖ = ‖x‖⁻¹ := by simp only [← Submodule.norm_coe, norm_inv, Complex.norm_real,
      norm_norm, a]
  have hy : a • x ∈ S := by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul, he, inv_mul_cancel₀ hn.ne']
  have hb : ‖toLIE g (a • (x : H)) - a • (x : H)‖ < δ :=
    h₄ (a := (g, a • x)) ⟨hg, h₃ hy⟩
  rw [map_smul, ← smul_sub, norm_smul, he, inv_mul_eq_div, div_lt_iff₀ hn] at hb
  exact hb.le

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

private theorem spare (hi : ¬FiniteDimensional ℂ H) (E : Submodule ℂ H)
    [FiniteDimensional ℂ E] (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : ∃ j : V →ₗᵢ[ℂ] H, ∀ x, j x ∈ Eᗮ := by
  have h : ¬FiniteDimensional ℂ Eᗮ := by
    intro hf
    apply hi
    apply FiniteDimensional.of_surjective (E ⊔ Eᗮ).subtype
    intro x
    exact ⟨⟨x, by rw [Submodule.sup_orthogonal_of_hasOrthogonalProjection]; trivial⟩, rfl⟩
  obtain ⟨b⟩ := countable_basis h
  obtain ⟨j⟩ := embed_finite b.orthonormal V
  exact ⟨Eᗮ.subtypeₗᵢ.comp j, fun x => (j x).property⟩

omit [CompleteSpace H] [TopologicalSpace.SeparableSpace H] in
private theorem compress_delta (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    (v g : UnitarySOT H) (s : ℝ) (hs : s ≠ 0)
    (hg : ∀ x : E, ‖g x - x‖ ≤ s ^ 2 * ‖x‖) :
    ∃ T : E →L[ℂ] E, (∀ x, ‖T x‖ ≤ ‖x‖) ∧ ∀ x y : E,
      (s : ℂ) ^ 2 * inner ℂ x (T y) =
        inner ℂ (x : H) (v (g y)) - inner ℂ (x : H) (v y) := by
  let e := E.subtypeL
  let f := (toLIE v).toContinuousLinearEquiv.toContinuousLinearMap
  let h := (toLIE g).toContinuousLinearEquiv.toContinuousLinearMap
  let T := E.orthogonalProjectionOnto.comp ((f.comp (h.comp e)) - (f.comp e))
  have he (x : E) : T x = E.orthogonalProjectionOnto (v (g x) - v x) := rfl
  refine ⟨((s : ℂ) ^ 2)⁻¹ • T, fun x => ?_, fun x y => ?_⟩
  · rw [smul_apply, norm_smul, norm_inv, norm_pow, Complex.norm_real,
      Real.norm_eq_abs, sq_abs, inv_mul_le_iff₀ (sq_pos_of_ne_zero hs), he]
    refine (E.orthogonalProjectionOnto.le_of_opNorm_le
      E.orthogonalProjectionOnto_norm_le _).trans ?_
    rw [one_mul, ← dist_eq_norm, dist_apply, dist_eq_norm]
    exact hg x
  · rw [smul_apply, inner_smul_right, ← mul_assoc,
      mul_inv_cancel₀ (by exact pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr hs)), one_mul, he,
      Submodule.inner_orthogonalProjectionOnto_eq_of_mem_left, inner_sub_right]

/-- A displacement bound on a finite frame stabilizer gives a bound on a strong
neighborhood of the identity. -/
theorem small_neighborhood (hi : ¬FiniteDimensional ℂ H)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (E : Submodule ℂ H) [FiniteDimensional ℂ E]
    (h : ∀ u : UnitarySOT H, (∀ x ∈ E, u x = x) → L.len u ≤ ε) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, L.len g ≤ 8 * ε := by
  let e := E.subtypeₗᵢ
  obtain ⟨j, hj⟩ := spare hi E E
  obtain ⟨k, hk⟩ := spare hi (E ⊔ LinearMap.range j.toLinearMap) E
  have hej (x y : E) : inner ℂ (e x) (j y) = 0 := hj y _ x.property
  have hek (x y : E) : inner ℂ (e x) (k y) = 0 := hk y _ (Submodule.mem_sup_left x.property)
  have hjk (x y : E) : inner ℂ (j x) (k y) = 0 :=
    hk y _ (Submodule.mem_sup_right ⟨x, rfl⟩)
  have h' (u : UnitarySOT H) (hu : ∀ x, u (e x) = e x) : L.len u ≤ ε :=
    h _ fun x hx => hu ⟨x, hx⟩
  obtain ⟨w, c, s, hl, hs, hw⟩ := small_rotation L hε e j hej
  have liftT := realize L ε e j k hej hek hjk h' w c s hl hw
  obtain ⟨v, hv, hv'⟩ := liftT 0 (by simp)
  filter_upwards [unit_ball E (sq_pos_of_ne_zero hs)] with g hg
  obtain ⟨T, ht, ht'⟩ := compress_delta E v g s hs hg
  obtain ⟨u, hu, hu'⟩ := liftT T ht
  have hc (x y : E) : inner ℂ (e x) (u (e y)) = inner ℂ (e x) ((v * g) (e y)) := by
    rw [hu', ht']
    have h₀ := hv' x y
    simp only [zero_apply, inner_zero_right, mul_zero, add_zero] at h₀
    rw [← h₀]
    exact add_sub_cancel _ _
  have hm := match_compression L ε e h' u (v * g) hc
  have hp := L.mul v⁻¹ (v * g)
  rw [inv_mul_cancel_left, L.inv] at hp
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_019

-- Source: TbeOp2400.lean
section _Consolidated_020

/-!
# The strong unitary group has no transversal Hausdorff group topology

Dikranjan and Shakhmatov, *Selected topics from the structure theory of topological groups*,
Question 57(ii), ask whether the unitary group of an infinite-dimensional Hilbert space admits a
transversal group topology. The catalogue takes the strong operator topology and a separable
complex Hilbert space. The answer in that setting is negative. The obstruction works for any
complex inner product space containing an infinite orthonormal sequence.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

/-- A Hausdorff group topology complementary to the strong operator topology must be discrete. -/
theorem discrete_of_inf_eq_bot {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (b : ℕ → H) (hb : Orthonormal ℂ b) [t : TopologicalSpace (UnitarySOT H)]
    [IsTopologicalGroup (UnitarySOT H)] [T2Space (UnitarySOT H)]
    (h : UnitarySOT.instTopologicalSpace H ⊓ t = ⊥) : DiscreteTopology (UnitarySOT H) := by
  obtain ⟨W,hW,F,r,hr,hiso⟩ := isolate t h
  obtain ⟨i,hi⟩ := centralizer_open b hb W hW F r hr hiso
  have hdim : ¬ FiniteDimensional ℂ H := fun _ =>
    Module.Finite.not_linearIndependent_of_infinite b hb.linearIndependent
  exact discrete_of_phases W hW F r hr hiso (fun v _ => eventually_phase hdim (hb.1 i) hi v)

private noncomputable abbrev L2 := lp (fun _ : ℕ => ℂ) 2

/-- The strong unitary group on complex ℓ² is a counterexample to the catalogue proposition. -/
theorem disproved : ¬ Opit2Ch38To55.DikranjanShakhmatovUnitaryHilbertAdmitsTransversalTopology := by
  intro h
  let b : HilbertBasis ℕ ℂ L2 := ⟨LinearIsometryEquiv.refl ℂ _⟩
  have hs : IsSeparable (Submodule.span ℂ (range b) : Set L2) :=
    (countable_range b).isSeparable.span
  have hsep : SeparableSpace L2 := isSeparable_univ_iff.mp (by
    simpa only [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe]
      using hs.closure)
  obtain ⟨t,ht,h₂,hnd,htrans⟩ := h L2 inferInstance hsep
    ⟨b,b.orthonormal.1,fun _ _ he => b.orthonormal.2 he⟩ (UnitarySOT L2) inferInstance
    ⟨UnitarySOT.unitarySOTHomeomorph _,fun _ => rfl,fun _ _ _ => rfl⟩
  exact hnd (@discrete_of_inf_eq_bot _ _ _ b b.orthonormal t ht h₂ htrans)

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_020

-- Source: ReflexiveRepresentability/Examples.lean
section _Consolidated_021

/-!
# `c₀` and `C([0, 1])` are not reflexively representable

We apply the criterion `not_isReflexivelyRep_of_continuousMap` to two Banach spaces, viewed as
additive topological groups.

* `c₀`, realized as the continuous real functions on the one-point compactification of `ℕ` that
  vanish at infinity, with the supremum norm. The test functions are the indicators of the
  initial segments `{0, …, n - 1}` of `ℕ`. This is the theorem of Ferri and Galindo.
* `C([0, 1])`. The test functions are the ramps `x ↦ min 1 (max 0 (2ⁿ⁺¹ x - 1))`, which increase
  with `n`; at `x = 2⁻⁽ᵐ⁺¹⁾` the `m`-th ramp vanishes and every later one equals `1`.

Any topological group isomorphic to one of these spaces (through an additive homeomorphism, or
more generally an additive embedding onto a subgroup containing the test functions and their
rational multiples) is not reflexively representable.

## Main results

* `not_isReflexivelyRep_of_cZero`: groups embedded in `C(OnePoint ℕ, ℝ)` with image containing
  `c₀`.
* `cZeroSubmodule`: `c₀` as a closed subspace of `C(OnePoint ℕ, ℝ)`, a real Banach space.
* `not_isReflexivelyRep_multiplicative_cZero`: the additive group of `c₀` is not reflexively
  representable.
* `not_isReflexivelyRep_of_continuousMap_unitInterval`: groups isomorphic to `C([0, 1])`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

/-! ### `c₀` -/

/-- The indicator of the initial segment `{0, …, n - 1}` of `ℕ`, as a continuous function on the
one-point compactification vanishing at infinity. -/
def cZeroIndicator (n : ℕ) : C(OnePoint ℕ, ℝ) :=
  OnePoint.continuousMapMkNat (fun i => if i < n then 1 else 0) 0
    (tendsto_const_nhds.congr' ((eventually_ge_atTop n).mono fun i hi => by
      simp only [not_lt.2 hi, ↓reduceIte]))

@[simp] theorem cZeroIndicator_some (n i : ℕ) :
    cZeroIndicator n (i : OnePoint ℕ) = if i < n then 1 else 0 := rfl

@[simp] theorem cZeroIndicator_infty (n : ℕ) : cZeroIndicator n OnePoint.infty = 0 := rfl

/-- A topological group that embeds additively into `C(OnePoint ℕ, ℝ)`, with image containing
every function vanishing at infinity, is not reflexively representable. -/
theorem not_isReflexivelyRep_of_cZero {G : Type} [Group G] [TopologicalSpace G]
    (ι : G → C(OnePoint ℕ, ℝ)) (hι : IsEmbedding ι) (hmul : ∀ x y, ι (x * y) = ι x + ι y)
    (hrange : ∀ f : C(OnePoint ℕ, ℝ), f OnePoint.infty = 0 → ∃ γ, ι γ = f) :
    ¬ IsReflexivelyRep G := by
  refine not_isReflexivelyRep_of_continuousMap ι hι hmul cZeroIndicator ?_ ?_ ?_ ?_ ?_
  · intro n x
    induction x using OnePoint.rec <;> simp; split_ifs <;> norm_num
  · intro n x
    induction x using OnePoint.rec <;> simp; split_ifs <;> norm_num
  · intro x m n hmn
    induction x using OnePoint.rec with
    | infty => simp only [cZeroIndicator_infty, Std.le_refl]
    | coe i =>
      simp only [cZeroIndicator_some]
      split_ifs with h1 h2 <;> norm_num
      omega
  · intro m l hml
    exact ⟨(m : OnePoint ℕ), by simp, by simp [hml]⟩
  · intro k n
    exact hrange _ (by simp)

/-- The space `c₀` of continuous real functions on `OnePoint ℕ` vanishing at infinity, as a
subspace of `C(OnePoint ℕ, ℝ)`. -/
def cZeroSubmodule : Submodule ℝ C(OnePoint ℕ, ℝ) where
  carrier := {f | f OnePoint.infty = 0}
  add_mem' {f g} hf hg := by simp_all only [mem_ofPred_eq, ContinuousMap.add_apply, add_zero]
  zero_mem' := rfl
  smul_mem' c f hf := by simp_all only [mem_ofPred_eq, ContinuousMap.coe_smul, Pi.smul_apply,
      smul_eq_mul, mul_zero]

theorem isClosed_cZeroSubmodule : IsClosed (cZeroSubmodule : Set C(OnePoint ℕ, ℝ)) :=
  isClosed_eq (continuous_eval_const _) continuous_const

instance : CompleteSpace cZeroSubmodule := isClosed_cZeroSubmodule.completeSpace_coe

/-- The additive group of the Banach space `c₀` is not reflexively representable (Ferri and
Galindo). -/
theorem not_isReflexivelyRep_multiplicative_cZero :
    ¬ IsReflexivelyRep (Multiplicative cZeroSubmodule) := by
  refine not_isReflexivelyRep_of_cZero (fun g => (Multiplicative.toAdd g).val)
    (IsEmbedding.subtypeVal.comp (Homeomorph.ofAdd.symm.isEmbedding)) (fun x y => rfl)
    fun f hf => ⟨Multiplicative.ofAdd ⟨f, hf⟩, rfl⟩

/-! ### `C([0, 1])` -/

/-- The ramp `x ↦ min 1 (max 0 (2ⁿ⁺¹ x - 1))` on `[0, 1]`. -/
noncomputable def unitIntervalRamp (n : ℕ) : C(Icc (0 : ℝ) 1, ℝ) :=
  ⟨fun x => min 1 (max 0 (2 ^ (n + 1) * (x : ℝ) - 1)), by fun_prop⟩

@[simp] theorem unitIntervalRamp_apply (n : ℕ) (x : Icc (0 : ℝ) 1) :
    unitIntervalRamp n x = min 1 (max 0 (2 ^ (n + 1) * (x : ℝ) - 1)) := rfl

/-- A topological group isomorphic to `C([0, 1])` by an additive homeomorphism (more generally,
an additive embedding onto) is not reflexively representable. -/
theorem not_isReflexivelyRep_of_continuousMap_unitInterval {G : Type} [Group G]
    [TopologicalSpace G] (ι : G → C(Icc (0 : ℝ) 1, ℝ)) (hι : IsEmbedding ι)
    (hmul : ∀ x y, ι (x * y) = ι x + ι y) (hsurj : Surjective ι) :
    ¬ IsReflexivelyRep G := by
  refine not_isReflexivelyRep_of_continuousMap ι hι hmul unitIntervalRamp ?_ ?_ ?_ ?_ ?_
  · intro n x; simp only [unitIntervalRamp_apply, le_inf_iff, zero_le_one, le_sup_left, and_self]
  · intro n x; simp only [unitIntervalRamp_apply, inf_le_left]
  · intro x m n hmn
    have hx : (0 : ℝ) ≤ x := x.property.1
    have hpow : (2 : ℝ) ^ (m + 1) ≤ 2 ^ (n + 1) :=
      pow_le_pow_right₀ (by norm_num) (by omega)
    simp only [unitIntervalRamp_apply]
    gcongr
  · intro m l hml
    have hpos : (0 : ℝ) < 2 ^ (m + 1) := by positivity
    have hle : (2 : ℝ) ^ (m + 1) ≥ 1 := one_le_pow₀ (by norm_num)
    refine ⟨⟨(2 ^ (m + 1))⁻¹, by positivity, inv_le_one_of_one_le₀ hle⟩, ?_, ?_⟩
    · simp only [unitIntervalRamp_apply, ne_eq, hpos.ne', not_false_eq_true, mul_inv_cancel₀,
        sub_self, max_self, zero_le_one, inf_of_le_right]
    · have h2 : (2 : ℝ) ^ (l + 1) * (2 ^ (m + 1))⁻¹ = 2 ^ (l - m) := by
        rw [show l + 1 = (l - m) + (m + 1) by omega, pow_add, mul_assoc,
          mul_inv_cancel₀ hpos.ne', mul_one]
      have h3 : (2 : ℝ) ≤ 2 ^ (l - m) := by
        calc (2 : ℝ) = 2 ^ 1 := (pow_one 2).symm
          _ ≤ 2 ^ (l - m) := pow_le_pow_right₀ (by norm_num) (by omega)
      simp only [unitIntervalRamp_apply, h2]
      rw [max_eq_right (by linarith), min_eq_left (by linarith)]
  · intro k n
    exact hsurj _

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_021

-- Source: TbeOp0163/Chu.lean
section _Consolidated_022

/-!
# Elements of the Chu quasi-dual from strongly Bohr-convergent sequences

Let `G` be a topological group and `w : ℕ → G` a sequence with `‖1 - π(w j)‖ ≤ C(n) 2⁻ʲ` for all
`n`-dimensional unitary representations `π` (in the catalogue's encoding `FinUnitaryRep`). For a
set `S ⊆ ℕ` the ordered infinite product `∏_{j ∈ S} π(w j)` converges uniformly on each
`FinUnitaryRep G n`, and its limit `chuElem w hw S` is an element of the Chu quasi-dual
`ChuQuasiDual G`: the limit is continuous in `π`, and the direct-sum, tensor-product and
intertwining conditions pass to the limit (`chuElem`). Under a separation hypothesis, different
sets `S` give different elements (`chuElem_ne`).

This is the construction behind A. Thom's remark that a finitely generated group which is not
virtually abelian is not Chu reflexive (*Convergent sequences in discrete groups*, Canad. Math.
Bull. 56 (2013), Section 4).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Matrix.Norms.L2Operator BoundedContinuousFunction
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.OpenProblems.Solutions.TbeOp0461

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

variable {G : Type} [Group G] [TopologicalSpace G]

/-! ### Matrix lemmas -/

section MatLemmas

variable {n : ℕ}

local notation "Mat" => Matrix (Fin n) (Fin n) ℂ

/-- Left multiplication by a unitary preserves the operator norm. -/
theorem norm_unitary_mul (u : Matrix.unitaryGroup (Fin n) ℂ) (A : Mat) :
    ‖(u : Mat) * A‖ = ‖A‖ :=
  CStarRing.norm_coe_unitary_mul u A

/-- `uLen` is the distance to the identity. -/
theorem uLen_eq_norm_sub_one (u : Matrix.unitaryGroup (Fin n) ℂ) :
    uLen u = ‖(u : Mat) - 1‖ := by
  rw [uLen, norm_sub_rev]

/-- The distance between `a b` and `a` is `uLen b`. -/
theorem norm_mul_sub_self (a b : Matrix.unitaryGroup (Fin n) ℂ) :
    ‖((a * b : Matrix.unitaryGroup (Fin n) ℂ) : Mat) - (a : Mat)‖ = uLen b := by
  rw [uLen_eq_norm_sub_one, Submonoid.coe_mul,
    show (a : Mat) * b - a = a * (b - 1) by rw [mul_sub, mul_one], norm_unitary_mul]

/-- The identity has length `0`. -/
theorem uLen_one : uLen (1 : Matrix.unitaryGroup (Fin n) ℂ) = 0 := by
  simp only [uLen, OneMemClass.coe_one, sub_self, norm_zero]

/-- `uLen u > 0` exactly when `u ≠ 1`. -/
theorem uLen_pos {u : Matrix.unitaryGroup (Fin n) ℂ} (hu : u ≠ 1) : 0 < uLen u := by
  rw [uLen, norm_pos_iff, sub_ne_zero]
  intro h
  exact hu (Subtype.ext h.symm)

end MatLemmas

/-! ### Partial products -/

/-- The `j`-th factor: `w j` if `j ∈ S`, else `1`. -/
noncomputable def factor (w : ℕ → G) (S : Set ℕ) (j : ℕ) : G := by
  classical exact if j ∈ S then w j else 1

/-- The partial products `∏_{j < N, j ∈ S} w j` (in increasing order of `j`). -/
noncomputable def partProd (w : ℕ → G) (S : Set ℕ) : ℕ → G
  | 0 => 1
  | N + 1 => partProd w S N * factor w S N

/-- The matrix of `π g`, as an element of the normed algebra of matrices. -/
noncomputable def repMat {n : ℕ} (π : FinUnitaryRep G n) (g : G) : Matrix (Fin n) (Fin n) ℂ :=
  (repHom π g : Matrix (Fin n) (Fin n) ℂ)

/-- A factor is no longer than the corresponding term of `w`. -/
theorem uLen_factor_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) (j : ℕ) :
    uLen (repHom π (factor w S j)) ≤ uLen (repHom π (w j)) := by
  classical
  unfold factor
  split_ifs
  · exact le_rfl
  · rw [map_one, uLen_one]; exact isThomLength_uLen.nonneg _

/-- Consecutive partial products differ by the length of the new factor. -/
theorem dist_partProd_succ {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) (N : ℕ) :
    dist (repMat π (partProd w S N)) (repMat π (partProd w S (N + 1))) =
      uLen (repHom π (factor w S N)) := by
  rw [dist_comm, dist_eq_norm, repMat, repMat, partProd, map_mul, norm_mul_sub_self]

/-- `π ↦ π g` is continuous on `FinUnitaryRep G n`. -/
theorem continuous_repMat {n : ℕ} (g : G) : Continuous fun π : FinUnitaryRep G n => repMat π g := by
  have : Continuous (fun π : FinUnitaryRep G n => ((π.val g).val : Fin n → Fin n → ℂ)) :=
    continuous_subtypeVal.comp ((continuous_eval_const g).comp continuous_subtypeVal)
  exact this

/-- The matrices `π g` have norm at most `1`. -/
theorem norm_repMat_le {n : ℕ} (π : FinUnitaryRep G n) (g : G) : ‖repMat π g‖ ≤ 1 :=
  norm_coe_unitary_le _

/-- The partial products as bounded continuous functions of the representation. -/
noncomputable def approx (w : ℕ → G) (S : Set ℕ) (n N : ℕ) :
    FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ :=
  BoundedContinuousFunction.mkOfBound ⟨fun π => repMat π (partProd w S N), continuous_repMat _⟩ 2
    fun π π' => by
      refine (dist_le_norm_add_norm _ _).trans ?_
      have := norm_repMat_le π (partProd w S N)
      have := norm_repMat_le π' (partProd w S N)
      simp only [ContinuousMap.coe_mk]
      linarith

/-- The decay hypothesis: `‖1 - π(w j)‖ ≤ C(n) 2⁻ʲ` uniformly in `π ∈ FinUnitaryRep G n`. -/
def Decays (w : ℕ → G) : Prop :=
  ∀ n : ℕ, ∃ C : ℝ, ∀ (π : FinUnitaryRep G n) (j : ℕ), uLen (repHom π (w j)) ≤ C * (1 / 2) ^ j

/-- The partial products converge uniformly on each `FinUnitaryRep G n`. -/
theorem exists_lim {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    ∃ F : FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ,
      Tendsto (approx w S n) atTop (𝓝 F) := by
  obtain ⟨C₀, hC₀⟩ := hw n
  set C := max C₀ 0
  have hC0 : 0 ≤ C := le_max_right _ _
  have hC : ∀ (π : FinUnitaryRep G n) (j : ℕ), uLen (repHom π (w j)) ≤ C * (1 / 2) ^ j :=
    fun π j => (hC₀ π j).trans (by gcongr; exact le_max_left _ _)
  have hcauchy : CauchySeq (approx w S n) := by
    refine cauchySeq_of_dist_le_of_summable (fun N => C * (1 / 2) ^ N) (fun N => ?_)
      ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left C)
    rw [BoundedContinuousFunction.dist_le (by positivity)]
    intro π
    simp only [approx, BoundedContinuousFunction.mkOfBound_coe, ContinuousMap.coe_mk]
    rw [dist_partProd_succ]
    exact (uLen_factor_le π w S N).trans (hC π N)
  exact cauchySeq_tendsto_of_complete hcauchy

/-- The limit of the partial products, as a bounded continuous function of the representation. -/
noncomputable def limFun {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ :=
  Classical.choose (exists_lim hw S n)

/-- The partial products converge uniformly to `limFun`. -/
theorem tendsto_limFun {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    Tendsto (approx w S n) atTop (𝓝 (limFun hw S n)) :=
  Classical.choose_spec (exists_lim hw S n)

/-- Pointwise convergence of the partial products, in the normed algebra of matrices. -/
theorem tendsto_limFun_apply {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ}
    (π : FinUnitaryRep G n) :
    Tendsto (fun N => repMat π (partProd w S N)) atTop (𝓝 (limFun hw S n π)) :=
  ((continuous_eval_const π).tendsto _).comp (tendsto_limFun hw S n)

/-- Pointwise convergence of the partial products, entrywise. -/
theorem tendsto_limFun_pi {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ}
    (π : FinUnitaryRep G n) :
    Tendsto (fun N => ((π.val (partProd w S N)).val : Fin n → Fin n → ℂ)) atTop
      (𝓝 ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) : Fin n → Fin n → ℂ)) :=
  tendsto_limFun_apply hw S π

/-- An identity between continuous functions of two convergent sequences passes to the limit. -/
theorem lim_eq {α β γ : Type*} [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    [T2Space γ] {u : ℕ → α} {v : ℕ → β} {a : α} {b : β} (hu : Tendsto u atTop (𝓝 a))
    (hv : Tendsto v atTop (𝓝 b)) {Φ : α → γ} {Ψ : β → γ} (hΦ : Continuous Φ)
    (hΨ : Continuous Ψ) (h : ∀ N, Φ (u N) = Ψ (v N)) : Φ a = Ψ b := by
  refine tendsto_nhds_unique ((hΦ.tendsto a).comp hu) ?_
  have := (hΨ.tendsto b).comp hv
  simpa only [Function.comp_def, ← h] using this

/-- An identity `Φ (u N) = c` passes to the limit. -/
theorem lim_eq_const {α γ : Type*} [TopologicalSpace α] [TopologicalSpace γ] [T2Space γ]
    {u : ℕ → α} {a : α} (hu : Tendsto u atTop (𝓝 a)) {Φ : α → γ} (hΦ : Continuous Φ) {c : γ}
    (h : ∀ N, Φ (u N) = c) : Φ a = c :=
  lim_eq hu (tendsto_const_nhds (x := c)) hΦ continuous_id h

/-- The limit matrices are unitary. -/
theorem limFun_unitary {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ} (π : FinUnitaryRep G n)
    (i j : Fin n) :
    Finset.univ.sum (fun k : Fin n => (limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) i k *
      star ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) j k)) = if i = j then 1 else 0 :=
  lim_eq_const (tendsto_limFun_pi hw S π)
    (Φ := fun A : Fin n → Fin n → ℂ => Finset.univ.sum fun k : Fin n => A i k * star (A j k))
    (by fun_prop) fun N => (π.val (partProd w S N)).property i j

/-- The element of the Chu quasi-dual given by the infinite product `∏_{j ∈ S} w j`. -/
noncomputable def chuElem {w : ℕ → G} (hw : Decays w) (S : Set ℕ) : ChuQuasiDual G :=
  ⟨fun n => ⟨fun π => ⟨(limFun hw S n π : Matrix (Fin n) (Fin n) ℂ), limFun_unitary hw S π⟩,
      by
        have : Continuous fun π => ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) :
            Fin n → Fin n → ℂ) := (limFun hw S n).continuous
        exact this.subtype_mk _⟩,
    by
      intro n U π₁ π₂ h
      exact lim_eq (tendsto_limFun_pi hw S π₂) (tendsto_limFun_pi hw S π₁)
        (Φ := fun A => matMul A U.val) (Ψ := fun B => matMul U.val B)
        (by unfold matMul; fun_prop) (by unfold matMul; fun_prop) fun N => h _,
    by
      intro m n e π₁ π₂ π h
      refine ⟨fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_⟩
      · exact lim_eq (tendsto_limFun_pi hw S π) (tendsto_limFun_pi hw S π₁)
          (Φ := fun A => A (e (Sum.inl i)) (e (Sum.inl j))) (Ψ := fun B => B i j)
          (by fun_prop) (by fun_prop) fun N => (h (partProd w S N)).1 i j
      · exact lim_eq (tendsto_limFun_pi hw S π) (tendsto_limFun_pi hw S π₂)
          (Φ := fun A => A (e (Sum.inr i)) (e (Sum.inr j))) (Ψ := fun B => B i j)
          (by fun_prop) (by fun_prop) fun N => (h (partProd w S N)).2.1 i j
      · exact lim_eq_const (tendsto_limFun_pi hw S π)
          (Φ := fun A => A (e (Sum.inl i)) (e (Sum.inr j)))
          (by fun_prop) fun N => (h (partProd w S N)).2.2.1 i j
      · exact lim_eq_const (tendsto_limFun_pi hw S π)
          (Φ := fun A => A (e (Sum.inr i)) (e (Sum.inl j)))
          (by fun_prop) fun N => (h (partProd w S N)).2.2.2 i j,
    by
      intro m n e π₁ π₂ π h a b
      exact lim_eq (tendsto_limFun_pi hw S π)
        ((tendsto_limFun_pi hw S π₁).prodMk_nhds (tendsto_limFun_pi hw S π₂))
        (Φ := fun A => A (e a) (e b)) (Ψ := fun B => B.1 a.1 b.1 * B.2 a.2 b.2)
        (by fun_prop) (by fun_prop) fun N => h (partProd w S N) a b⟩

/-- The value of `chuElem` at `π` is the limit of the partial products. -/
theorem chuElem_apply {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ} (π : FinUnitaryRep G n) :
    ((chuElem hw S).val n π).val = (limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) := rfl

/-! ### Different sets give different elements -/

omit [TopologicalSpace G] in
/-- Partial products for two sets that agree below `i` agree up to `i`. -/
theorem partProd_eq_of_agree (w : ℕ → G) {S T : Set ℕ} {i : ℕ} (h : ∀ j < i, j ∈ S ↔ j ∈ T) :
    ∀ N ≤ i, partProd w S N = partProd w T N
  | 0, _ => rfl
  | N + 1, hN => by
    classical
    rw [partProd, partProd, partProd_eq_of_agree w h N (by omega)]
    congr 1
    simp only [factor, h N (by omega)]

/-- The length of a block of the product is at most the sum of the lengths of its factors. -/
theorem uLen_tail_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) {M : ℕ} :
    ∀ N, M ≤ N → uLen (repHom π ((partProd w S M)⁻¹ * partProd w S N)) ≤
      ∑ j ∈ Finset.Ico M N, uLen (repHom π (factor w S j)) := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => simp only [inv_mul_cancel, map_one, uLen_one, Std.le_refl, Finset.Ico_eq_empty_of_le,
      Finset.sum_empty]
  | succ N hMN ih =>
    rw [partProd, ← mul_assoc, map_mul, Finset.sum_Ico_succ_top hMN]
    exact (isThomLength_uLen.mul_le _ _).trans (by linarith)

/-- A tail bound for sums of lengths. -/
theorem sum_tail_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (X : Set ℕ) {i : ℕ} {c : ℝ}
    (hc : 0 ≤ c) (htail : ∀ j, i < j → uLen (repHom π (w j)) ≤ c / 8 * (1 / 2) ^ j) (N : ℕ) :
    ∑ j ∈ Finset.Ico (i + 1) N, uLen (repHom π (factor w X j)) ≤ c / 4 := by
  calc ∑ j ∈ Finset.Ico (i + 1) N, uLen (repHom π (factor w X j))
      ≤ ∑ j ∈ Finset.Ico (i + 1) N, c / 8 * (1 / 2 : ℝ) ^ j := by
        refine Finset.sum_le_sum fun j hj => (uLen_factor_le π w X j).trans (htail j ?_)
        rw [Finset.mem_Ico] at hj; omega
    _ ≤ ∑ j ∈ Finset.range N, c / 8 * (1 / 2 : ℝ) ^ j := by
        refine Finset.sum_le_sum_of_subset_of_nonneg (fun j hj => ?_) fun _ _ _ => by positivity
        rw [Finset.mem_Ico] at hj; rw [Finset.mem_range]; omega
    _ = c / 8 * ∑ j ∈ Finset.range N, (1 / 2 : ℝ) ^ j := by rw [Finset.mul_sum]
    _ ≤ c / 8 * 2 := by gcongr; exact sum_geometric_two_le N
    _ = c / 4 := by ring

/-- **Separation.** Let `i` be the first index at which `S` and `T` differ, with `i ∈ S`. If some
representation `π` moves `w i` by `c > 0` and moves every later `w j` by at most `c 2⁻ʲ / 8`, then
the elements of the quasi-dual given by `S` and `T` differ at `π`. -/
theorem chuElem_ne {w : ℕ → G} (hw : Decays w) {S T : Set ℕ} {i : ℕ}
    (hST : ∀ j < i, j ∈ S ↔ j ∈ T) (hiS : i ∈ S) (hiT : i ∉ T) {d : ℕ} (π : FinUnitaryRep G d)
    (hc0 : 0 < uLen (repHom π (w i)))
    (htail : ∀ j, i < j → uLen (repHom π (w j)) ≤ uLen (repHom π (w i)) / 8 * (1 / 2) ^ j) :
    (chuElem hw S).val d π ≠ (chuElem hw T).val d π := by
  classical
  set c := uLen (repHom π (w i)) with hc
  have key : ∀ N, i + 1 ≤ N →
      c / 2 ≤ dist (repMat π (partProd w S N)) (repMat π (partProd w T N)) := by
    intro N hN
    obtain ⟨a, haS⟩ : ∃ a, partProd w S i = a := ⟨_, rfl⟩
    have hTa : partProd w T i = a := (partProd_eq_of_agree w hST i le_rfl).symm.trans haS
    have hS1 : partProd w S (i + 1) = a * w i := by simp only [partProd, haS, factor, hiS,
        ↓reduceIte]
    have hT1 : partProd w T (i + 1) = a := by simp only [partProd, hTa, factor, hiT, ↓reduceIte,
        mul_one]
    obtain ⟨tS, eS', htS⟩ : ∃ t, partProd w S N = partProd w S (i + 1) * t ∧
        t = (partProd w S (i + 1))⁻¹ * partProd w S N := ⟨_, by group, rfl⟩
    obtain ⟨tT, eT', htT⟩ : ∃ t, partProd w T N = partProd w T (i + 1) * t ∧
        t = (partProd w T (i + 1))⁻¹ * partProd w T N := ⟨_, by group, rfl⟩
    rw [hS1] at eS'
    rw [hT1] at eT'
    have eS : partProd w S N = a * w i * tS := eS'
    have eT : partProd w T N = a * tT := eT'
    have bS : uLen (repHom π tS) ≤ c / 4 := by
      rw [htS]; exact (uLen_tail_le π w S N hN).trans (sum_tail_le π w S hc0.le htail N)
    have bT : uLen (repHom π tT) ≤ c / 4 := by
      rw [htT]; exact (uLen_tail_le π w T N hN).trans (sum_tail_le π w T hc0.le htail N)
    have hdist : dist (repMat π (partProd w S N)) (repMat π (partProd w T N)) =
        ‖(repHom π (w i) : Matrix (Fin d) (Fin d) ℂ) * (repHom π tS : Matrix (Fin d) (Fin d) ℂ) -
          (repHom π tT : Matrix (Fin d) (Fin d) ℂ)‖ := by
      rw [dist_eq_norm, repMat, repMat, eS, eT, map_mul, map_mul, map_mul, Submonoid.coe_mul,
        Submonoid.coe_mul, Submonoid.coe_mul, mul_assoc, ← mul_sub, norm_unitary_mul]
    set Z : Matrix (Fin d) (Fin d) ℂ := (repHom π (w i) : Matrix (Fin d) (Fin d) ℂ)
    set P : Matrix (Fin d) (Fin d) ℂ := (repHom π tS : Matrix (Fin d) (Fin d) ℂ)
    set Q : Matrix (Fin d) (Fin d) ℂ := (repHom π tT : Matrix (Fin d) (Fin d) ℂ)
    have h1 : ‖Z * P - Z‖ = uLen (repHom π tS) := by
      have := norm_mul_sub_self (repHom π (w i)) (repHom π tS)
      rwa [Submonoid.coe_mul] at this
    have h2 : ‖Q - 1‖ = uLen (repHom π tT) := (uLen_eq_norm_sub_one _).symm
    have h3 : c = ‖Z - 1‖ := uLen_eq_norm_sub_one _
    have tri : ‖Z - 1‖ ≤ ‖Z * P - Q‖ + ‖Z * P - Z‖ + ‖Q - 1‖ := by
      have e : Z - 1 = (Z * P - Q) - (Z * P - Z) + (Q - 1) := by abel
      rw [e]
      exact (norm_add_le _ _).trans (by linarith [norm_sub_le (Z * P - Q) (Z * P - Z)])
    rw [hdist]
    linarith
  have hlim : c / 2 ≤ dist (limFun hw S d π) (limFun hw T d π) :=
    ge_of_tendsto ((tendsto_limFun_apply hw S π).dist (tendsto_limFun_apply hw T π))
      (eventually_atTop.2 ⟨i + 1, key⟩)
  intro heq
  have : (limFun hw S d π : Matrix (Fin d) (Fin d) ℂ) = limFun hw T d π := by
    rw [← chuElem_apply, ← chuElem_apply, heq]
  rw [this, dist_self] at hlim
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0163

end
end _Consolidated_022

-- Source: TbeOp1151/D.lean
section _Consolidated_023

/-!
# The group structure of the Chu quasi-dual

Pointwise unitary multiplication and conjugate transpose preserve the three coherence
conditions. They are continuous for the compact-open topology by pairing continuous maps
and postcomposing with the corresponding continuous matrix operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Opit2Ch38To55 TbeOp0464 TbeOp0461

variable {m n : ℕ}

/-- The square matrix of a unitary operator. -/
abbrev mat (U : UnitaryMatrix n) : Matrix (Fin n) (Fin n) ℂ := Matrix.of U.val

/-- Rows of a unitary matrix are orthonormal. -/
theorem data_unitary (U : UnitaryMatrix n) : mat U * star (mat U) = 1 :=
  Matrix.mem_unitaryGroup_iff.mp (mem_unitaryGroup_of_unitaryMatrix U)

/-- Columns of a unitary matrix are orthonormal. -/
theorem data_unitary' (U : UnitaryMatrix n) : star (mat U) * mat U = 1 :=
  (mem_unitaryGroup_of_unitaryMatrix U).1

/-- Regard a square unitary matrix as a catalogue unitary. -/
def package (A : Matrix (Fin n) (Fin n) ℂ) (h : A * star A = 1) : UnitaryMatrix n :=
  ⟨A, fun i j ↦ by simpa [Matrix.mul_apply, Matrix.one_apply] using congrFun (congrFun h i) j⟩

private theorem continuous_entry (i j : Fin n) : Continuous fun a : UnitaryMatrix n ↦ a.val i j :=
  (continuous_apply j).comp ((continuous_apply i).comp continuous_subtypeVal)

/-- Continuous unitary multiplication. -/
def mulU (n : ℕ) : C(UnitaryMatrix n × UnitaryMatrix n, UnitaryMatrix n) where
  toFun p := package (mat p.1 * mat p.2) (by
    rw [star_mul, mul_assoc, ← mul_assoc (mat p.2), data_unitary, one_mul, data_unitary])
  continuous_toFun := by
    apply Continuous.subtype_mk
    change Continuous fun p : UnitaryMatrix n × UnitaryMatrix n ↦ matMul p.1.val p.2.val
    unfold matMul
    refine continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_finsetSum _ fun k _ ↦ ?_
    exact ((continuous_entry i k).comp continuous_fst).mul
      ((continuous_entry k j).comp continuous_snd)

/-- Continuous unitary inversion. -/
def invU (n : ℕ) : C(UnitaryMatrix n, UnitaryMatrix n) where
  toFun U := package (star (mat U)) (by rw [star_star, data_unitary'])
  continuous_toFun := by
    apply Continuous.subtype_mk
    change Continuous fun U : UnitaryMatrix n ↦ fun i j ↦ star (U.val j i)
    exact continuous_pi fun i ↦ continuous_pi fun j ↦
      (continuous_entry j i).star

/-- Inversion preserves unitary equivalence. -/
theorem inv_intertwine (U A B : UnitaryMatrix n)
    (h : matMul B.val U.val = matMul U.val A.val) :
    matMul (invU n B).val U.val = matMul U.val (invU n A).val := by
  have he : mat B * mat U = mat U * mat A := h
  change star (mat B) * mat U = mat U * star (mat A)
  have h' := congrArg (fun x ↦ star (mat B) * x * star (mat A)) he
  rwa [← mul_assoc, data_unitary', one_mul, mul_assoc _ (mat U * mat A),
    mul_assoc (mat U), data_unitary, mul_one, eq_comm] at h'

/-- Multiplication preserves unitary equivalence. -/
theorem mul_intertwine (U A B C D : UnitaryMatrix n)
    (h : matMul B.val U.val = matMul U.val A.val)
    (k : matMul D.val U.val = matMul U.val C.val) :
    matMul (mulU n (B, D)).val U.val = matMul U.val (mulU n (A, C)).val := by
  have he : mat B * mat U = mat U * mat A := h
  have ke : mat D * mat U = mat U * mat C := k
  change mat B * mat D * mat U = mat U * (mat A * mat C)
  rw [mul_assoc, ke, ← mul_assoc, he, mul_assoc]

/-- Multiplication respects the tensor product. -/
theorem mul_tensor (e : Fin m × Fin n ≃ Fin (m * n))
    (A C : UnitaryMatrix m) (B D : UnitaryMatrix n) (P Q : UnitaryMatrix (m * n))
    (h : ∀ a b : Fin m × Fin n, P.val (e a) (e b) = A.val a.1 b.1 * B.val a.2 b.2)
    (k : ∀ a b : Fin m × Fin n, Q.val (e a) (e b) = C.val a.1 b.1 * D.val a.2 b.2)
    (a b : Fin m × Fin n) :
    matMul P.val Q.val (e a) (e b) = matMul A.val C.val a.1 b.1 * matMul B.val D.val a.2 b.2 := by
  unfold matMul
  rw [← e.sum_comp, Fintype.sum_prod_type, Fintype.sum_mul_sum]
  exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ by
    rw [h, k]
    dsimp only
    ring

/-- The two summands occupy the diagonal blocks in the given indexing. -/
abbrev Block (e : Fin m ⊕ Fin n ≃ Fin (m + n)) (P : Fin (m + n) → Fin (m + n) → ℂ)
    (A : Fin m → Fin m → ℂ) (B : Fin n → Fin n → ℂ) : Prop :=
  (∀ i j : Fin m, P (e (.inl i)) (e (.inl j)) = A i j) ∧
  (∀ i j : Fin n, P (e (.inr i)) (e (.inr j)) = B i j) ∧
  (∀ (i : Fin m) (j : Fin n), P (e (.inl i)) (e (.inr j)) = 0) ∧
  (∀ (i : Fin n) (j : Fin m), P (e (.inr i)) (e (.inl j)) = 0)

/-- Multiplication preserves the block decomposition. -/
theorem mul_block (e : Fin m ⊕ Fin n ≃ Fin (m + n))
    (A C : UnitaryMatrix m) (B D : UnitaryMatrix n) (P Q : UnitaryMatrix (m + n))
    (h : Block e P.val A.val B.val) (k : Block e Q.val C.val D.val) :
    Block e (matMul P.val Q.val) (matMul A.val C.val) (matMul B.val D.val) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro i j <;> unfold matMul <;>
    rw [← e.sum_comp, Fintype.sum_sum_type] <;>
    simp only [h.1, h.2.1, h.2.2.1, h.2.2.2, k.1, k.2.1, k.2.2.1, k.2.2.2,
      mul_zero, zero_mul, Finset.sum_const_zero, add_zero, zero_add]

/-- Evaluation of all representations at a single group element. -/
def evaluation (g : G) : ChuQuasiDual G :=
  ⟨fun _ ↦ ⟨fun π ↦ π.val g, (continuous_eval_const g).comp continuous_subtypeVal⟩,
    fun _ _ _ _ h ↦ h g, fun _ _ _ _ _ _ h ↦ h g, fun _ _ _ _ _ _ h ↦ h g⟩

/-- The quasi-dual as a group, with its given compact-open topology. -/
def D : Type := ChuQuasiDual G

instance : TopologicalSpace D := inferInstanceAs (TopologicalSpace (ChuQuasiDual G))

/-- Identify the group with the underlying space of quasi-representations. -/
def unpack : D ≃ₜ ChuQuasiDual G := Homeomorph.refl _

instance : One D := ⟨evaluation 1⟩

instance : Mul D where
  mul p q := by
    refine ⟨fun n ↦ (mulU n).comp (((unpack p).val n).prodMk ((unpack q).val n)), ?_, ?_, ?_⟩
    · intro n U π ρ h
      exact mul_intertwine U _ _ _ _ ((unpack p).property.1 n U π ρ h)
        ((unpack q).property.1 n U π ρ h)
    · intro m n e π ρ σ h
      exact mul_block e _ _ _ _ _ _ ((unpack p).property.2.1 m n e π ρ σ h)
        ((unpack q).property.2.1 m n e π ρ σ h)
    · intro m n e π ρ σ h
      exact mul_tensor e _ _ _ _ _ _ ((unpack p).property.2.2 m n e π ρ σ h)
        ((unpack q).property.2.2 m n e π ρ σ h)

instance : Inv D where
  inv p := by
    refine ⟨fun n ↦ (invU n).comp ((unpack p).val n), ?_, ?_, ?_⟩
    · intro n U π ρ h
      exact inv_intertwine U _ _ ((unpack p).property.1 n U π ρ h)
    · intro m n e π ρ σ h
      obtain ⟨ha, hb, hc, hd⟩ := (unpack p).property.2.1 m n e π ρ σ h
      exact ⟨fun i j ↦ congrArg star (ha j i), fun i j ↦ congrArg star (hb j i),
        fun i j ↦ (congrArg star (hd j i)).trans (star_zero ℂ),
        fun i j ↦ (congrArg star (hc j i)).trans (star_zero ℂ)⟩
    · intro m n e π ρ σ h a b
      have he := (unpack p).property.2.2 m n e π ρ σ h b a
      exact (congrArg star he).trans (by rw [star_mul, mul_comm]; rfl)

/-- Pointwise matrix value of a quasi-representation. -/
abbrev value (a : D) (π : FinUnitaryRep G n) : Matrix (Fin n) (Fin n) ℂ :=
  mat ((unpack a).val n π)

/-- Equality of all matrix values suffices. -/
theorem ext {a b : D} (h : ∀ (n : ℕ) (π : FinUnitaryRep G n), value a π = value b π) :
    a = b :=
  unpack.injective (Subtype.ext (funext fun n ↦ ContinuousMap.ext fun π ↦
    Subtype.ext (Matrix.of.injective (h n π))))

/-- The unit has identity matrix at every representation. -/
theorem value_one (π : FinUnitaryRep G n) : value 1 π = 1 := by
  change Matrix.of (π.val 1).val = _
  rw [π.property.1]
  ext i j
  simp only [Matrix.of_apply, matId, Matrix.one_apply]

/-- Multiplication is pointwise. -/
theorem value_mul (a b : D) (π : FinUnitaryRep G n) :
    value (a * b) π = value a π * value b π := rfl

/-- Inversion is pointwise. -/
theorem value_inv (a : D) (π : FinUnitaryRep G n) :
    value a⁻¹ π = star (value a π) := rfl

instance : Group D where
  mul_assoc a b c := ext fun _ π ↦ mul_assoc (value a π) (value b π) (value c π)
  one_mul a := ext fun _ π ↦ by rw [value_mul, value_one, one_mul]
  mul_one a := ext fun _ π ↦ by rw [value_mul, value_one, mul_one]
  inv_mul_cancel a := ext fun _ π ↦ by
    rw [value_mul, value_inv, value_one]
    exact data_unitary' _

private theorem continuous_component (n : ℕ) : Continuous fun a : D ↦ (unpack a).val n :=
  (continuous_apply n).comp (continuous_subtypeVal.comp unpack.continuous)

instance : IsTopologicalGroup D where
  continuous_mul := by
    apply unpack.isInducing.continuous_iff.mpr
    apply continuous_induced_rng.mpr
    refine continuous_pi fun n ↦ ?_
    exact (ContinuousMap.continuous_postcomp (mulU n)).comp <|
      ContinuousMap.continuous_prodMk.comp (((continuous_component n).comp continuous_fst).prodMk
        ((continuous_component n).comp continuous_snd))
  continuous_inv := by
    apply unpack.isInducing.continuous_iff.mpr
    apply continuous_induced_rng.mpr
    exact continuous_pi fun n ↦
      (ContinuousMap.continuous_postcomp (invU n)).comp (continuous_component n)

/-- The evaluation homomorphism to the quasi-dual. -/
def epsilon : G →* D where
  toFun := evaluation
  map_one' := rfl
  map_mul' g h := ext fun _ π ↦ congrArg Matrix.of (π.property.2 g h)

/-- Evaluation at the given element. -/
theorem epsilon_apply (g : G) (n : ℕ) (π : FinUnitaryRep G n) :
    (unpack (epsilon g)).val n π = π.val g := rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end
end _Consolidated_023

-- Source: TbeOp0464.lean
section _Consolidated_024

/-!
# A discrete MAP group whose evaluation image is not dense in its Chu quasi-dual

Poguntke's question appears as Question 3 in Chapter 42 of *Open Problems in Topology II*
(Galindo, Hernández and Wu). The group consists of null-homotopic self-maps of the unit
quaternions, with pointwise multiplication and the discrete topology. The quasi-representation
constructed from moving local modifications of the identity restricts to the identity on the
family of point evaluations. In contrast, the restriction of any group element sends at least
one point to its antipode, and that condition is closed for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55

/-- On the compact family of point evaluations, the patched quasi-representation
recovers the identity of the three-sphere. -/
theorem traceMap_patch : traceMap patch = ContinuousMap.id ThreeSphere := by
  ext x : 1
  rw [traceMap_apply, patch_eval (rho x) x quat (rho_apply x), firstRow_quat]
  rfl

/-- **TBE-OP-0464**. Even for discrete maximally almost periodic groups the evaluation
image can fail to be dense in the Chu quasi-dual. -/
theorem not_poguntkeEvaluationDenseInChuQuasiDual :
    ¬ PoguntkeEvaluationDenseInChuQuasiDual := by
  intro h
  exact not_dense_of_trace_id patch traceMap_patch
    (h G inferInstance inferInstance inferInstance isMAP)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_024

-- Source: TbeOp0164.lean
section _Consolidated_025

/-!
# An abelian group that is not reflexively representable

Problem TBE-OP-0164 (Glasner and Megrelishvili; Question 6.3 in *Open Problems in Topology II*)
asks whether some Hausdorff abelian topological group fails to be reflexively representable,
that is, topologically isomorphic to a group of linear isometries of a reflexive Banach space with
the strong operator topology. Ferri and Galindo showed that the additive group of `c₀` is such a
group (Theorem 2.4 of their paper; `not_isReflexivelyRep_multiplicative_cZero`).

## Main result

* `proved`: the problem, witnessed by `c₀`.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0164

/-- **TBE-OP-0164** holds: the additive group of `c₀` is a Hausdorff abelian topological group that
is not reflexively representable (Ferri and Galindo). -/
theorem proved : GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable :=
  ⟨Multiplicative cZeroSubmodule, inferInstance, inferInstance, inferInstance, inferInstance,
    not_isReflexivelyRep_multiplicative_cZero⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0164

end
end _Consolidated_025
