/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic

/-!
# Finite unions of convex sets in the Hilbert cube

We consider closed sets in the Hilbert cube which are unions of finitely many closed convex sets,
and continuous functions which are affine on each member of such a cover of the cube. We prove that
these functions are dense, that the set where two of them agree is again a finite union of closed
convex sets, and that such a union contains a connected one of the same kind with a prescribed
property, provided that the property passes to one of the two parts of each separation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

/-- The Hilbert cube. -/
abbrev Q : Type := ℕ → unitInterval

/-- The point which divides the segment from `x` to `y` in the ratio `t : (1 - t)`. -/
def mix (x y : Q) (t : unitInterval) : Q := fun i ↦
  ⟨(1 - t) * x i + t * y i, by
    obtain ⟨h0, h1⟩ := t.property
    obtain ⟨h2, h3⟩ := (x i).property
    obtain ⟨h4, h5⟩ := (y i).property
    constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 h1) h2, mul_nonneg h0 h4,
      mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h3), mul_nonneg h0 (sub_nonneg.2 h5)]⟩

theorem mix_apply (x y : Q) (t : unitInterval) (i : ℕ) :
    (mix x y t i : ℝ) = (1 - t) * x i + t * y i := rfl

/-- The set contains the segments between its points. -/
def IsConvex (C : Set Q) : Prop := ∀ x ∈ C, ∀ y ∈ C, ∀ t, mix x y t ∈ C

/-- The function is affine on the segments between points of the set. -/
def AffineOn (f : Q → ℝ) (C : Set Q) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, ∀ t, f (mix x y t) = (1 - t) * f x + t * f y

/-- The set does not depend on the coordinates from `N` on. -/
def Free (N : ℕ) (C : Set Q) : Prop := ∀ x ∈ C, ∀ i, N ≤ i → ∀ s, update x i s ∈ C

theorem IsConvex.inter {C D : Set Q} (hC : IsConvex C) (hD : IsConvex D) : IsConvex (C ∩ D) :=
  fun x hx y hy t ↦ ⟨hC x hx.1 y hy.1 t, hD x hx.2 y hy.2 t⟩

theorem Free.inter {N : ℕ} {C D : Set Q} (hC : Free N C) (hD : Free N D) : Free N (C ∩ D) :=
  fun x hx i hi s ↦ ⟨hC x hx.1 i hi s, hD x hx.2 i hi s⟩

theorem Free.mono {N M : ℕ} (h : N ≤ M) {C : Set Q} (hC : Free N C) : Free M C :=
  fun x hx i hi s ↦ hC x hx i (h.trans hi) s

theorem AffineOn.mono {f : Q → ℝ} {C D : Set Q} (h : AffineOn f D) (hCD : C ⊆ D) : AffineOn f C :=
  fun x hx y hy t ↦ h x (hCD hx) y (hCD hy) t

theorem IsConvex.isPreconnected {C : Set Q} (hC : IsConvex C) : IsPreconnected C := by
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ⟨range (mix x y), ?_, ⟨0, ?_⟩, ⟨1, ?_⟩, ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact hC x hx y hy t
  · funext i
    exact Subtype.ext (by simp [mix_apply])
  · funext i
    exact Subtype.ext (by simp [mix_apply])
  · refine isPreconnected_range (continuous_pi fun i ↦ Continuous.subtype_mk ?_ _)
    fun_prop

theorem IsConvex.le {C : Set Q} (hC : IsConvex C) {f g : Q → ℝ} (hf : AffineOn f C)
    (hg : AffineOn g C) : IsConvex (C ∩ {x | f x ≤ g x}) := by
  rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩ t
  refine ⟨hC x hx y hy t, ?_⟩
  change f (mix x y t) ≤ g (mix x y t)
  rw [hf x hx y hy, hg x hx y hy]
  exact add_le_add (mul_le_mul_of_nonneg_left hx' (sub_nonneg.2 t.property.2))
    (mul_le_mul_of_nonneg_left hy' t.property.1)

/-- A continuous function which depends only on the first `N` coordinates and is affine on each
member of a finite closed convex cover of the cube. -/
structure IsPiecewise (N : ℕ) (f : Q → ℝ) : Prop where
  continuous : Continuous f
  free : ∀ x i s, N ≤ i → f (update x i s) = f x
  exists_cover : ∃ 𝒟 : Set (Set Q), 𝒟.Finite ∧ ⋃₀ 𝒟 = univ ∧
    ∀ D ∈ 𝒟, IsClosed D ∧ IsConvex D ∧ Free N D ∧ AffineOn f D

theorem IsPiecewise.mono {N M : ℕ} (h : N ≤ M) {f : Q → ℝ} (hf : IsPiecewise N f) :
    IsPiecewise M f := by
  obtain ⟨h1, h2, 𝒟, h3, h4, h5⟩ := hf
  exact ⟨h1, fun x i s hi ↦ h2 x i s (h.trans hi), 𝒟, h3, h4, fun D hD ↦
    ⟨(h5 D hD).1, (h5 D hD).2.1, (h5 D hD).2.2.1.mono h, (h5 D hD).2.2.2⟩⟩

theorem isPiecewise_coord {N i : ℕ} (hi : i < N) (a b : ℝ) :
    IsPiecewise N fun x ↦ a + b * x i := by
  refine ⟨by fun_prop, fun x j s hj ↦ ?_, {univ}, finite_singleton _, sUnion_singleton _, ?_⟩
  · rw [update_of_ne (by omega)]
  · rintro _ rfl
    refine ⟨isClosed_univ, fun _ _ _ _ _ ↦ mem_univ _, fun _ _ _ _ _ ↦ mem_univ _,
      fun x _ y _ t ↦ ?_⟩
    beta_reduce
    rw [mix_apply]
    ring

/-- Two functions have a common cover on which one of them is the larger one. -/
theorem IsPiecewise.exists_common {N : ℕ} {f g : Q → ℝ} (hf : IsPiecewise N f)
    (hg : IsPiecewise N g) : ∃ 𝒟 : Set (Set Q), 𝒟.Finite ∧ ⋃₀ 𝒟 = univ ∧
      ∀ D ∈ 𝒟, IsClosed D ∧ IsConvex D ∧ Free N D ∧ AffineOn f D ∧ AffineOn g D ∧
        ((∀ x ∈ D, f x ≤ g x) ∨ ∀ x ∈ D, g x ≤ f x) := by
  obtain ⟨h1, h2, 𝒟, h3, h4, h5⟩ := hf
  obtain ⟨h1', h2', 𝒟', h3', h4', h5'⟩ := hg
  refine ⟨image2 (fun D D' ↦ D ∩ D' ∩ {x | f x ≤ g x}) 𝒟 𝒟' ∪
    image2 (fun D D' ↦ D ∩ D' ∩ {x | g x ≤ f x}) 𝒟 𝒟', (h3.image2 _ h3').union (h3.image2 _ h3'),
    eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · obtain ⟨D, hD, hx⟩ := h4.ge (mem_univ x)
    obtain ⟨D', hD', hx'⟩ := h4'.ge (mem_univ x)
    rcases le_total (f x) (g x) with h | h
    · exact ⟨_, Or.inl ⟨D, hD, D', hD', rfl⟩, ⟨hx, hx'⟩, h⟩
    · exact ⟨_, Or.inr ⟨D, hD, D', hD', rfl⟩, ⟨hx, hx'⟩, h⟩
  · rintro _ (⟨D, hD, D', hD', rfl⟩ | ⟨D, hD, D', hD', rfl⟩)
    · obtain ⟨a1, a2, a3, a4⟩ := h5 D hD
      obtain ⟨b1, b2, b3, b4⟩ := h5' D' hD'
      have c1 := a4.mono (C := D ∩ D') inter_subset_left
      have c2 := b4.mono (C := D ∩ D') inter_subset_right
      refine ⟨(a1.inter b1).inter (isClosed_le h1 h1'), (a2.inter b2).le c1 c2,
        (a3.inter b3).inter fun x hx i hi s ↦ ?_, c1.mono inter_subset_left,
        c2.mono inter_subset_left, Or.inl fun x hx ↦ hx.2⟩
      change f _ ≤ g _
      rw [h2 x i s hi, h2' x i s hi]
      exact hx
    · obtain ⟨a1, a2, a3, a4⟩ := h5 D hD
      obtain ⟨b1, b2, b3, b4⟩ := h5' D' hD'
      have c1 := a4.mono (C := D ∩ D') inter_subset_left
      have c2 := b4.mono (C := D ∩ D') inter_subset_right
      refine ⟨(a1.inter b1).inter (isClosed_le h1' h1), (a2.inter b2).le c2 c1,
        (a3.inter b3).inter fun x hx i hi s ↦ ?_, c1.mono inter_subset_left,
        c2.mono inter_subset_left, Or.inr fun x hx ↦ hx.2⟩
      change g _ ≤ f _
      rw [h2 x i s hi, h2' x i s hi]
      exact hx

theorem AffineOn.congr {f g : Q → ℝ} {D : Set Q} (hf : AffineOn f D) (hD : IsConvex D)
    (h : ∀ x ∈ D, g x = f x) : AffineOn g D := fun x hx y hy t ↦ by
  rw [h _ (hD x hx y hy t), h x hx, h y hy, hf x hx y hy]

theorem IsPiecewise.min {N : ℕ} {f g : Q → ℝ} (hf : IsPiecewise N f) (hg : IsPiecewise N g) :
    IsPiecewise N fun x ↦ min (f x) (g x) := by
  obtain ⟨𝒟, h1, h2, h3⟩ := hf.exists_common hg
  refine ⟨hf.continuous.min hg.continuous,
    fun x i s hi ↦ by rw [hf.free x i s hi, hg.free x i s hi], 𝒟, h1, h2, fun D hD ↦ ?_⟩
  obtain ⟨a1, a2, a3, a4, a5, a6 | a6⟩ := h3 D hD
  · exact ⟨a1, a2, a3, a4.congr a2 fun x hx ↦ min_eq_left (a6 x hx)⟩
  · exact ⟨a1, a2, a3, a5.congr a2 fun x hx ↦ min_eq_right (a6 x hx)⟩

theorem IsPiecewise.max {N : ℕ} {f g : Q → ℝ} (hf : IsPiecewise N f) (hg : IsPiecewise N g) :
    IsPiecewise N fun x ↦ max (f x) (g x) := by
  obtain ⟨𝒟, h1, h2, h3⟩ := hf.exists_common hg
  refine ⟨hf.continuous.max hg.continuous,
    fun x i s hi ↦ by rw [hf.free x i s hi, hg.free x i s hi], 𝒟, h1, h2, fun D hD ↦ ?_⟩
  obtain ⟨a1, a2, a3, a4, a5, a6 | a6⟩ := h3 D hD
  · exact ⟨a1, a2, a3, a5.congr a2 fun x hx ↦ max_eq_right (a6 x hx)⟩
  · exact ⟨a1, a2, a3, a4.congr a2 fun x hx ↦ max_eq_left (a6 x hx)⟩

/-- There is a dense sequence of piecewise affine functions. -/
theorem exists_dense_sequence : ∃ (u : ℕ → C(Q, ℝ)) (d : ℕ → ℕ), (∀ j, IsPiecewise (d j) (u j)) ∧
    ∀ (F : C(Q, ℝ)) (ε : ℝ), 0 < ε → ∃ j, dist F (u j) < ε := by
  let 𝒮 : Set C(Q, ℝ) := {F | ∃ N, IsPiecewise N F}
  have hne : 𝒮.Nonempty := ⟨⟨fun x : Q ↦ 0 + 0 * (x 0 : ℝ), by fun_prop⟩, 1,
    isPiecewise_coord one_pos 0 0⟩
  have hcl : closure 𝒮 = ⊤ := by
    refine ContinuousMap.sublattice_closure_eq_top 𝒮 hne ?_ ?_ ?_
    · rintro f ⟨N, hf⟩ g ⟨M, hg⟩
      exact ⟨_, (hf.mono (le_max_left N M)).min (hg.mono (le_max_right N M))⟩
    · rintro f ⟨N, hf⟩ g ⟨M, hg⟩
      exact ⟨_, (hf.mono (le_max_left N M)).max (hg.mono (le_max_right N M))⟩
    · intro v x y
      by_cases hxy : x = y
      · refine ⟨⟨fun z : Q ↦ v x + 0 * (z 0 : ℝ), by fun_prop⟩, ⟨1, isPiecewise_coord one_pos _ _⟩,
          ?_, ?_⟩
        · simp
        · simp [hxy]
      · obtain ⟨i, hi⟩ := Function.ne_iff.1 hxy
        have hi' : (y i : ℝ) - x i ≠ 0 := sub_ne_zero.2 fun h ↦ hi (Subtype.ext h.symm)
        let b := (v y - v x) / (y i - x i)
        refine ⟨⟨fun z : Q ↦ (v x - b * x i) + b * (z i : ℝ), by fun_prop⟩,
          ⟨i + 1, isPiecewise_coord (Nat.lt_succ_self i) _ _⟩, ?_, ?_⟩
        · simp
        · change v x - b * x i + b * (y i : ℝ) = v y
          have h1 : b * (y i - x i) = v y - v x := div_mul_cancel₀ _ hi'
          linarith
  have : Nonempty 𝒮 := hne.to_subtype
  let e := TopologicalSpace.denseSeq 𝒮
  choose d hd using fun j ↦ (e j).property
  refine ⟨fun j ↦ (e j).val, d, hd, fun F ε hε ↦ ?_⟩
  obtain ⟨G, hG, hFG⟩ := Metric.mem_closure_iff.1 (hcl.ge (mem_univ F)) (ε / 2) (half_pos hε)
  obtain ⟨j, hj⟩ := (TopologicalSpace.denseRange_denseSeq 𝒮).exists_dist_lt ⟨G, hG⟩ (half_pos hε)
  refine ⟨j, (dist_triangle F G _).trans_lt ?_⟩
  have hj' : dist G (e j).val < ε / 2 := hj
  linarith

/-- A finite union of nonempty closed convex sets which depend only on the first `N`
coordinates. -/
def IsPolyhedral (N : ℕ) (K : Set Q) : Prop :=
  ∃ 𝒞 : Set (Set Q), 𝒞.Finite ∧ K = ⋃₀ 𝒞 ∧
    ∀ C ∈ 𝒞, IsClosed C ∧ IsConvex C ∧ Free N C ∧ C.Nonempty

theorem isPolyhedral_univ : IsPolyhedral 0 univ :=
  ⟨{univ}, finite_singleton _, (sUnion_singleton _).symm, by
    rintro _ rfl
    exact ⟨isClosed_univ, fun _ _ _ _ _ ↦ mem_univ _, fun _ _ _ _ _ ↦ mem_univ _, univ_nonempty⟩⟩

theorem IsPolyhedral.isClosed {N : ℕ} {K : Set Q} (hK : IsPolyhedral N K) : IsClosed K := by
  obtain ⟨𝒞, h1, rfl, h2⟩ := hK
  exact h1.isClosed_sUnion fun C hC ↦ (h2 C hC).1

theorem IsPolyhedral.free {N : ℕ} {K : Set Q} (hK : IsPolyhedral N K) : Free N K := by
  obtain ⟨𝒞, h1, rfl, h2⟩ := hK
  rintro x ⟨C, hC, hx⟩ i hi s
  exact ⟨C, hC, (h2 C hC).2.2.1 x hx i hi s⟩

theorem IsPolyhedral.mono {N M : ℕ} (h : N ≤ M) {K : Set Q} (hK : IsPolyhedral N K) :
    IsPolyhedral M K := by
  obtain ⟨𝒞, h1, h2, h3⟩ := hK
  exact ⟨𝒞, h1, h2, fun C hC ↦ ⟨(h3 C hC).1, (h3 C hC).2.1, (h3 C hC).2.2.1.mono h,
    (h3 C hC).2.2.2⟩⟩

/-- The set where two piecewise affine functions agree. -/
theorem IsPolyhedral.eq_set {N : ℕ} {K : Set Q} (hK : IsPolyhedral N K) {f g : Q → ℝ}
    (hf : IsPiecewise N f) (hg : IsPiecewise N g) : IsPolyhedral N (K ∩ {x | f x = g x}) := by
  obtain ⟨𝒞, h1, rfl, h2⟩ := hK
  obtain ⟨𝒟, h3, h4, h5⟩ := hf.exists_common hg
  refine ⟨image2 (fun C D ↦ C ∩ D ∩ {x | f x = g x}) 𝒞 𝒟 ∩ {E | E.Nonempty},
    (h1.image2 _ h3).inter_of_left _, ?_, ?_⟩
  · ext x
    constructor
    · rintro ⟨⟨C, hC, hx⟩, hxe⟩
      obtain ⟨D, hD, hx'⟩ := h4.ge (mem_univ x)
      exact ⟨_, ⟨⟨C, hC, D, hD, rfl⟩, ⟨x, ⟨hx, hx'⟩, hxe⟩⟩, ⟨hx, hx'⟩, hxe⟩
    · rintro ⟨_, ⟨⟨C, hC, D, hD, rfl⟩, -⟩, ⟨hx, -⟩, hxe⟩
      exact ⟨⟨C, hC, hx⟩, hxe⟩
  · rintro _ ⟨⟨C, hC, D, hD, rfl⟩, hne⟩
    obtain ⟨a1, a2, a3, -⟩ := h2 C hC
    obtain ⟨b1, b2, b3, b4, b5, -⟩ := h5 D hD
    refine ⟨(a1.inter b1).inter (isClosed_eq hf.continuous hg.continuous), ?_,
      (a3.inter b3).inter ?_, hne⟩
    · rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩ t
      refine ⟨(a2.inter b2) x hx y hy t, ?_⟩
      change f _ = g _
      rw [b4 x hx.2 y hy.2, b5 x hx.2 y hy.2, show f x = g x from hx', show f y = g y from hy']
    · intro x hx i hi s
      change f _ = g _
      rw [hf.free x i s hi, hg.free x i s hi]
      exact hx

/-- A property which passes to one of the two parts of each separation holds for a connected
union of some of the convex sets. -/
theorem IsPolyhedral.exists_preconnected {N : ℕ} {K : Set Q} (hK : IsPolyhedral N K)
    {p : Set Q → Prop} (hp : p K)
    (h : ∀ A B : Set Q, IsClosed A → IsClosed B → Disjoint A B → A ∪ B ⊆ K → p (A ∪ B) →
      p A ∨ p B) : ∃ K' ⊆ K, IsPolyhedral N K' ∧ p K' ∧ IsPreconnected K' := by
  obtain ⟨𝒞, h1, rfl, h2⟩ := hK
  obtain ⟨𝒞', ⟨h3, h4⟩, h5⟩ := (h1.finite_subsets.subset (t := {𝒞' | 𝒞' ⊆ 𝒞 ∧ p (⋃₀ 𝒞')})
    fun _ h ↦ h.1).exists_minimal ⟨𝒞, subset_rfl, hp⟩
  have h2' : ∀ C ∈ 𝒞', IsClosed C ∧ IsConvex C ∧ Free N C ∧ C.Nonempty := fun C hC ↦ h2 C (h3 hC)
  have hcl : IsClosed (⋃₀ 𝒞') := (h1.subset h3).isClosed_sUnion fun C hC ↦ (h2' C hC).1
  refine ⟨⋃₀ 𝒞', sUnion_subset_sUnion h3, ⟨𝒞', h1.subset h3, rfl, h2'⟩, h4, ?_⟩
  refine isPreconnected_closed_iff.2 fun A B hA hB hAB hneA hneB ↦ ?_
  by_contra hne
  have hd : ∀ x ∈ ⋃₀ 𝒞', x ∈ A → x ∉ B := fun x hx hxA hxB ↦ hne ⟨x, hx, hxA, hxB⟩
  have key : ∀ A B : Set Q, IsClosed A → IsClosed B → ⋃₀ 𝒞' ⊆ A ∪ B → (⋃₀ 𝒞' ∩ B).Nonempty →
      (∀ x ∈ ⋃₀ 𝒞', x ∈ A → x ∉ B) → ¬ p (⋃₀ 𝒞' ∩ A) := by
    rintro A B hA hB hAB ⟨x, hx, hxB⟩ hd hpA
    have h6 : ⋃₀ {C ∈ 𝒞' | C ⊆ A} = ⋃₀ 𝒞' ∩ A := by
      ext y
      constructor
      · rintro ⟨C, ⟨hC, hCA⟩, hy⟩
        exact ⟨⟨C, hC, hy⟩, hCA hy⟩
      · rintro ⟨⟨C, hC, hy⟩, hyA⟩
        refine ⟨C, ⟨hC, fun z hz ↦ ?_⟩, hy⟩
        by_contra hzA
        obtain ⟨w, hw, hwA, hwB⟩ := isPreconnected_closed_iff.1 (h2' C hC).2.1.isPreconnected A B
          hA hB ((subset_sUnion_of_mem hC).trans hAB) ⟨y, hy, hyA⟩
          ⟨z, hz, (hAB ⟨C, hC, hz⟩).resolve_left hzA⟩
        exact hd w ⟨C, hC, hw⟩ hwA hwB
    obtain ⟨C, hC, hxC⟩ := hx
    have h7 : 𝒞' ⊆ {C ∈ 𝒞' | C ⊆ A} := h5 (y := {C ∈ 𝒞' | C ⊆ A})
      ⟨(sep_subset _ _).trans h3, by rwa [h6]⟩ (sep_subset _ _)
    exact hd x ⟨C, hC, hxC⟩ ((h7 hC).2 hxC) hxB
  have hun : ⋃₀ 𝒞' ∩ A ∪ ⋃₀ 𝒞' ∩ B = ⋃₀ 𝒞' := by
    rw [← inter_union_distrib_left, inter_eq_left.2 hAB]
  rcases h _ _ (hcl.inter hA) (hcl.inter hB)
    (disjoint_left.2 fun x hx hx' ↦ hd x hx.1 hx.2 hx'.2)
    (by rw [hun]; exact sUnion_subset_sUnion h3) (by rwa [hun]) with h8 | h8
  · exact key A B hA hB hAB hneB hd h8
  · exact key B A hB hA (by rwa [union_comm]) hneA (fun x hx hxB hxA ↦ hd x hx hxA hxB) h8

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
