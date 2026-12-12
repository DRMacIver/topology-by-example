/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Frames
public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.LpPerm

/-!
# Small subgroups supported on a single block

This version of the diagonal argument in Tsankov, *Automatic continuity for the unitary
group*, Proc. Amer. Math. Soc. 141 (2013), Lemmas 5–6, uses shifts on copies indexed by
the integers. A shift and a half-line diagonal have commutator supported on one copy.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

/-- A symmetric subadditive displacement with countable covers by sets of small diameter. -/
structure Displacement (G : Type) [Group G] where
  /-- The displacement assigned to each group element. -/
  len : G → ℝ
  inv : ∀ g, len g⁻¹ = len g
  mul : ∀ u v, len (u * v) ≤ len u + len v
  cover : ∀ ε : ℝ, 0 < ε → ∃ c : G → ℕ, ∀ u v, c u = c v → len (u⁻¹ * v) ≤ ε

variable {G : Type} [Group G]

/-- Two members of a family indexed by subsets of the naturals must be close. -/
theorem Displacement.pair (L : Displacement G) (f : Set ℕ → G) {ε : ℝ} (hε : 0 < ε) :
    ∃ s t : Set ℕ, s ≠ t ∧ L.len ((f s)⁻¹ * f t) ≤ ε := by
  obtain ⟨c, hc⟩ := L.cover ε hε
  have h := Function.cantor_injective (c ∘ f)
  unfold Function.Injective at h
  push Not at h
  obtain ⟨s, t, hst, hne⟩ := h
  exact ⟨s, t, hne, hc _ _ hst⟩

variable {H K : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K]

private abbrev Blocks (ι V : Type) [NormedAddCommGroup V] :=
  lp (fun _ : ι => V) 2

private def put {ι : Type} [DecidableEq ι] (i : ι) : H →ₗᵢ[ℂ] Blocks ι H where
  toFun := lp.single (E := fun _ => H) 2 i
  map_add' := lp.single_add (E := fun _ => H) 2 i
  map_smul' := lp.single_smul (E := fun _ => H) 2 i
  norm_map' := lp.norm_single (E := fun _ => H) (by norm_num : 0 < (2 : ENNReal)) i

private theorem basis_blocks [CompleteSpace H] (b : HilbertBasis ℕ ℂ H)
    (ι : Type) [Denumerable ι] : Nonempty (HilbertBasis ℕ ℂ (Blocks ι H)) := by
  classical
  let v : ι × ℕ → Blocks ι H := fun p => lp.single 2 p.1 (b p.2)
  have hv : Orthonormal ℂ v := by
    refine ⟨fun p => ?_, ?_⟩
    · rw [show v p = lp.single 2 p.1 (b p.2) from rfl, lp.norm_single (by norm_num),
        b.orthonormal.norm_eq_one]
    · rintro ⟨i, m⟩ ⟨j, n⟩ h
      simp only [v, lp.inner_single_left, lp.single_apply, Pi.single_apply]
      split
      · rename_i he
        exact b.orthonormal.inner_eq_zero fun hm => h (Prod.ext he hm)
      · exact inner_zero_right _
  have hs : (Submodule.span ℂ (range v))ᗮ = ⊥ := by
    refine eq_bot_iff.mpr fun x hx => ?_
    change x = 0
    refine lp.ext <| funext fun i => b.repr.injective <| lp.ext <| funext fun j => ?_
    have h := hx (v (i, j)) (Submodule.subset_span (mem_range_self (i, j)))
    simp only [v, lp.inner_single_left] at h
    simp [HilbertBasis.repr_apply_apply, h]
  exact ⟨(HilbertBasis.mkOfOrthogonalEqBot hv hs).reindex (Denumerable.eqv _)⟩

variable {ι : Type}

private def diagFun (f : ι → UnitarySOT K) (x : Blocks ι K) : Blocks ι K := by
  refine ⟨fun i => f i (x i), ?_⟩
  have hp : 0 < (2 : ENNReal).toReal := by norm_num
  change Memℓp (E := fun _ => K) (fun i => f i (x i)) 2
  rw [memℓp_gen_iff hp]
  simp only [norm_apply]
  exact (lp.memℓp x).summable hp

private def diag (f : ι → UnitarySOT K) : UnitarySOT (Blocks ι K) :=
  show Blocks ι K ≃ₗᵢ[ℂ] Blocks ι K from
    { toFun := diagFun f
      invFun := diagFun fun i => (f i)⁻¹
      map_add' := fun x y => lp.ext <| funext fun i => map_add (toLIE (f i)) (x i) (y i)
      map_smul' := fun c x => lp.ext <| funext fun i => map_smul (toLIE (f i)) c (x i)
      left_inv := fun x => lp.ext <| funext fun i => inv_apply_self (f i) (x i)
      right_inv := fun x => lp.ext <| funext fun i => apply_inv_self (f i) (x i)
      norm_map' := fun x => by
        have hp : 0 < (2 : ENNReal).toReal := by norm_num
        rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp]
        simp [diagFun, norm_apply] }

private theorem diag_put [DecidableEq ι] (f : ι → UnitarySOT K) (i : ι) (x : K) :
    diag f (put i x) = put i (f i x) := by
  refine lp.ext <| funext fun j => ?_
  change f j (lp.single (E := fun _ => K) 2 i x j) = lp.single (E := fun _ => K) 2 i (f i x) j
  by_cases h : j = i
  · subst j; simp
  · simp [lp.single_apply, h, show f j 0 = 0 from map_zero (toLIE (f j))]

/-- A unitary preserves the orthogonal complement of a block whenever its restriction to
that block is unitary. -/
theorem preserves_orthogonal (e : K →ₗᵢ[ℂ] H) (u : UnitarySOT H) (w : UnitarySOT K)
    (he : ∀ x, u (e x) = e (w x)) (y : H) (hy : ∀ x, inner ℂ (e x) y = 0) :
    ∀ x, inner ℂ (e x) (u y) = 0 := by
  intro x
  have h := (toLIE u).inner_map_map (e (w⁻¹ x)) y
  simp only [coe_toLIE, he, apply_inv_self] at h
  exact h.trans (hy _)

/-- Restrict a unitary supported on the image of an isometry to that image. -/
theorem restrict_supported [CompleteSpace H] [CompleteSpace K] (e : K →ₗᵢ[ℂ] H) (u : UnitarySOT H)
    (hu : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = y) :
    ∃ w : UnitarySOT K, ∀ x, u (e x) = e (w x) := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  have h (v : UnitarySOT H) (hv : ∀ y ∈ Aᗮ, v y = y) (z : A) : v z ∈ A := by
    apply (show Aᗮᗮ ≤ A from A.orthogonal_orthogonal.le)
    intro y hy
    have he := (toLIE v).inner_map_map y z.val
    rw [coe_toLIE, hv y hy] at he
    exact he.trans ((A.mem_orthogonal' y).mp hy _ z.property)
  have hi (y) (hy : y ∈ Aᗮ) : u⁻¹ y = y := by
    simpa [hu _ hy] using inv_apply_self u y
  let k : A →ₗᵢ[ℂ] A :=
    ⟨((toLIE u).toLinearEquiv.toLinearMap.comp A.subtype).codRestrict A (h _ hu),
      fun x => norm_apply u x.val⟩
  have hs : Function.Surjective k := by
    intro x
    exact ⟨⟨_, h _ hi x⟩, Subtype.ext (apply_inv_self u x.val)⟩
  let w := (e.equivRange.trans (LinearIsometryEquiv.ofSurjective k hs)).trans e.equivRange.symm
  refine ⟨w, fun x => ?_⟩
  exact congrArg Subtype.val (e.equivRange.apply_symm_apply (k (e.equivRange x))).symm

variable [CompleteSpace H]

/-- Extend a unitary along an isometry, leaving the complementary summand fixed. -/
theorem extend_along [CompleteSpace K] (e : K →ₗᵢ[ℂ] H) (w : UnitarySOT K) :
    ∃ u : UnitarySOT H, (∀ x, u (e x) = e (w x)) ∧
      ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = y := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  let v := (e.equivRange.symm.trans (toLIE w)).trans e.equivRange
  obtain ⟨u, hu, h⟩ := extend_unitary A v
  refine ⟨u, fun x => (hu (e.equivRange x)).trans ?_, h⟩
  change e (w (e.equivRange.symm (e.equivRange x))) = e (w x)
  rw [LinearIsometryEquiv.symm_apply_apply]

omit [CompleteSpace H] in
private theorem row [CompleteSpace K] (b : HilbertBasis ℕ ℂ H) (a : HilbertBasis ℕ ℂ K)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε) :
    ∃ e : K →ₗᵢ[ℂ] H, ∀ w : UnitarySOT K, ∃ u : UnitarySOT H,
      L.len u ≤ ε ∧ ∀ x, u (e x) = e (w x) := by
  obtain ⟨B⟩ := basis_blocks a ℕ
  let E := B.repr.trans b.repr.symm
  let j (i : ℕ) := E.toLinearIsometry.comp (put i)
  obtain ⟨c, hc⟩ := L.cover ε hε
  have hx : ∃ i : ℕ, ∀ w : UnitarySOT K, ∃ u : UnitarySOT H,
      c u = i ∧ ∀ x, u (j i x) = j i (w x) := by
    by_contra! h
    choose f hf using h
    let u : UnitarySOT H := (E.symm.trans (toLIE (diag f))).trans E
    obtain ⟨x, hne⟩ := hf (c u) u rfl
    apply hne
    change E (diag f (E.symm (E (put (c u) x)))) = E (put (c u) (f (c u) x))
    rw [LinearIsometryEquiv.symm_apply_apply, diag_put]
  obtain ⟨i, hi⟩ := hx
  obtain ⟨v, hv, hv'⟩ := hi 1
  refine ⟨j i, fun w => ?_⟩
  obtain ⟨u, hu, hu'⟩ := hi w
  refine ⟨v⁻¹ * u, hc _ _ (hv.trans hu.symm), fun x => ?_⟩
  rw [UnitarySOT.mul_apply, hu']
  simpa only [hv', UnitarySOT.one_apply] using inv_apply_self v (j i (w x))

private abbrev I := ℕ × ℤ

private def rot (r : ℕ → ℤ) : Equiv.Perm I where
  toFun j := (j.1, j.2 + r j.1)
  invFun j := (j.1, j.2 - r j.1)
  left_inv j := by simp
  right_inv j := by simp

private theorem get_shift (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (e : Blocks I H →ₗᵢ[ℂ] H) :
    ∃ (T : UnitarySOT H) (r : ℕ → ℤ) (i : ℕ), L.len T ≤ ε ∧ r i = 1 ∧
      (∀ j x, T (e (put j x)) = e (put (rot r j) x)) ∧
      ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, T y = y := by
  classical
  let m (s : Set ℕ) (i : ℕ) : ℤ := if i ∈ s then 1 else 0
  let p (s : Set ℕ) : UnitarySOT (Blocks I H) := lpPerm (rot (m s)).symm
  choose P hP hP' using fun s => extend_along e (p s)
  have hp (s : Set ℕ) (j : I) (x : H) :
      P s (e (put j x)) = e (put (rot (m s) j) x) := by
    rw [hP]
    exact congrArg e (lpPerm_single (𝕜 := ℂ) (rot (m s)).symm j x)
  obtain ⟨s, t, hst, h⟩ := L.pair P hε
  have hx : ∃ s t : Set ℕ, ∃ i : ℕ, i ∉ s ∧ i ∈ t ∧ L.len ((P s)⁻¹ * P t) ≤ ε := by
    by_cases ht : t ⊆ s
    · obtain ⟨i, his, hit⟩ := Set.not_subset.mp (show ¬s ⊆ t from fun h' => hst (h'.antisymm ht))
      exact ⟨t, s, i, hit, his, by simpa [L.inv] using (L.inv ((P s)⁻¹ * P t)).le.trans h⟩
    · obtain ⟨i, hit, his⟩ := Set.not_subset.mp ht
      exact ⟨s, t, i, his, hit, h⟩
  obtain ⟨s, t, i, his, hit, h⟩ := hx
  let r := m t - m s
  refine ⟨(P s)⁻¹ * P t, r, i, h, by simp [r, m, hit, his], ?_, ?_⟩
  · intro j x
    have hj : rot (m s) (rot r j) = rot (m t) j := by
      simp [rot, r]; omega
    rw [UnitarySOT.mul_apply, hp, ← hj, ← hp, inv_apply_self]
  · intro y hy
    rw [UnitarySOT.mul_apply, hP' t y hy]
    simpa only [hP' s y hy] using inv_apply_self (P s) y

private theorem unitary_ext [CompleteSpace K] (e : Blocks I K →ₗᵢ[ℂ] H)
    (u v : UnitarySOT H) (h : ∀ j x, u (e (put j x)) = v (e (put j x)))
    (h' : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = v y) : u = v := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  have he (x : Blocks I K) : u (e x) = v (e x) := by
    have hs := lp.hasSum_single ENNReal.ofNat_ne_top x
    have hu :=
      (hs.mapL e.toContinuousLinearMap).mapL (toLIE u).toContinuousLinearEquiv.toContinuousLinearMap
    have hv :=
      (hs.mapL e.toContinuousLinearMap).mapL (toLIE v).toContinuousLinearEquiv.toContinuousLinearMap
    exact hu.unique (hv.congr_fun fun j => h j (x j))
  refine DFunLike.ext _ _ fun x => ?_
  have hA : u (A.starProjection x) = v (A.starProjection x) := by
    obtain ⟨z, hz⟩ := (A.orthogonalProjectionOnto x).property
    exact congrArg u hz.symm |>.trans ((he z).trans (congrArg v hz))
  have hd := h' _ (Submodule.sub_starProjection_mem_orthogonal (K := A) x)
  change toLIE u (x - A.starProjection x) = toLIE v (x - A.starProjection x) at hd
  rw [map_sub, map_sub, coe_toLIE, coe_toLIE, hA] at hd
  exact sub_left_inj.mp hd

omit [CompleteSpace H] in
private theorem block_orth (e : Blocks I H →ₗᵢ[ℂ] H) {i j : I} (h : j ≠ i) (x : H) :
    e (put j x) ∈ (LinearMap.range (e.comp (put i)).toLinearMap)ᗮ := by
  rintro _ ⟨y, rfl⟩
  change inner ℂ (e (lp.single 2 i y)) (e (lp.single 2 j x)) = 0
  rw [e.inner_map_map, lp.inner_single_left, lp.single_apply, Pi.single_eq_of_ne (Ne.symm h),
    inner_zero_right]

private theorem commutator (i : ℕ) (r : ℕ → ℤ) (hr : r i = 1)
    (e : Blocks I H →ₗᵢ[ℂ] H) (T g : UnitarySOT H)
    (hT : ∀ j x, T (e (put j x)) = e (put (rot r j) x))
    (hT' : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, T y = y)
    (hg : ∀ y ∈ (LinearMap.range (e.comp (put (i, 0))).toLinearMap)ᗮ, g y = y) :
    ∃ w : UnitarySOT (Blocks I H), ∀ D : UnitarySOT H,
      (∀ x, D (e x) = e (w x)) → D * T = g * T * D := by
  obtain ⟨a, ha⟩ := restrict_supported (e.comp (put (i, 0))) g hg
  change ∀ x, g (e (put (i, 0) x)) = e (put (i, 0) (a x)) at ha
  let f (j : I) := if j.1 = i ∧ 0 ≤ j.2 then a else 1
  refine ⟨diag f, fun D hD => unitary_ext e _ _ ?_ ?_⟩
  · rintro ⟨j, k⟩ x
    simp only [UnitarySOT.mul_apply, hT, hD, diag_put]
    by_cases h : j = i
    · subst j
      change e (put (i, k + r i) (f (i, k + r i) x)) =
        g (e (put (i, k + r i) (f (i, k) x)))
      rw [hr]
      by_cases hk : k + 1 = 0
      · have hk' : k = -1 := by omega
        rw [hk, ha]
        simp [f, hk', UnitarySOT.one_apply]
      · rw [hg _ (block_orth e (by simpa using hk) _)]
        have hiff : 0 ≤ k + 1 ↔ 0 ≤ k := by omega
        simp [f, hiff]
    · rw [hg _ (block_orth e (by simp [rot, h]) _)]
      simp [rot, f, h]
  · intro y hy
    have hd : D y ∈ (LinearMap.range e.toLinearMap)ᗮ := by
      rintro _ ⟨x, rfl⟩
      exact preserves_orthogonal e D (diag f) hD y (fun z => hy _ ⟨z, rfl⟩) x
    have hg' : g (D y) = D y := hg _ (by
      rintro _ ⟨x, rfl⟩
      exact hd _ ⟨put (i, 0) x, rfl⟩)
    simp only [UnitarySOT.mul_apply, hT' y hy, hT' (D y) hd, hg']

omit [CompleteSpace H] in
/-- A copy of an infinite-dimensional space witnesses infinite dimension. -/
theorem infinite_of_copy (h : ¬FiniteDimensional ℂ H) (E : Submodule ℂ H)
    (e : H →ₗᵢ[ℂ] H) (he : ∀ x, e x ∈ E) : ¬FiniteDimensional ℂ E := by
  intro hf
  exact h (FiniteDimensional.of_injective (e.toLinearMap.codRestrict E he)
    (fun _ _ heq => e.injective (congrArg Subtype.val heq)))

/-- Every countably covered displacement is uniformly small on the subgroup supported
on some closed subspace of infinite dimension and codimension. -/
theorem small_block (b : HilbertBasis ℕ ℂ H) (L : Displacement (UnitarySOT H))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A : Submodule ℂ H, IsClosed (A : Set H) ∧ ¬FiniteDimensional ℂ A ∧
      ¬FiniteDimensional ℂ Aᗮ ∧ ∀ g : UnitarySOT H, (∀ x ∈ Aᗮ, g x = x) → L.len g ≤ ε := by
  have hd : 0 < ε / 4 := by positivity
  obtain ⟨a⟩ := basis_blocks b I
  obtain ⟨e, he⟩ := row b a L hd
  obtain ⟨T, r, i, hT, hr, ht, ht'⟩ := get_shift L hd e
  let f := e.comp (put (i, 0))
  let A := LinearMap.range f.toLinearMap
  have hi : ¬FiniteDimensional ℂ H := by
    intro h
    have := b.orthonormal.linearIndependent.finite
    exact (not_finite ℕ)
  refine ⟨A, f.isometry.isClosedEmbedding.isClosed_range, infinite_of_copy hi A f
    (fun x => ⟨x, rfl⟩), infinite_of_copy hi Aᗮ (e.comp (put (i, 1)))
    (fun x => block_orth e (by simp) x), fun g hg => ?_⟩
  obtain ⟨w, hw⟩ := commutator i r hr e T g ht ht' hg
  obtain ⟨D, hD, hD'⟩ := he w
  have heq : g = D * T * D⁻¹ * T⁻¹ := by rw [hw D hD']; group
  rw [heq]
  have h₁ := L.mul D T
  have h₂ := L.mul (D * T) D⁻¹
  have h₃ := L.mul (D * T * D⁻¹) T⁻¹
  rw [L.inv] at h₂ h₃
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
