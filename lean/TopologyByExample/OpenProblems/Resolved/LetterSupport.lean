/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CrossedHom
import Mathlib.Tactic.Group

/-!
# Supports of elements of a free group and orbits of pairs

For a set `B` of generators of a free group, `ρ B` is the retraction that maps the generators
outside `B` to `1`. The retractions act on the disjoint union of coset spaces of
`CrossedHom`. If `D₁` and `D₂` are disjoint sets of generators and no element of `D₁` is
related to an element of `D₂`, then two pairs of points with supports in `D₁` and in `D₂` lie in
the same orbit only if they are equal. Hence elements of a stable normal subgroup with such supports
have a commutator that is not in the second successor of the subgroup.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

variable {K : Type} {E : K → K → Prop}

open Classical in
/-- The retraction that kills the generators outside `B`. -/
noncomputable def ρ (B : Set K) : FreeGroup K →* FreeGroup K :=
  FreeGroup.lift fun ξ ↦ if ξ ∈ B then FreeGroup.of ξ else 1

theorem ρ_of_mem {B : Set K} {ξ : K} (h : ξ ∈ B) : ρ B (FreeGroup.of ξ) = FreeGroup.of ξ := by
  simp [ρ, h]

theorem ρ_of_not_mem {B : Set K} {ξ : K} (h : ξ ∉ B) : ρ B (FreeGroup.of ξ) = 1 := by
  simp [ρ, h]

theorem ρ_ρ (B B' : Set K) (u : FreeGroup K) : ρ B (ρ B' u) = ρ (B ∩ B') u := by
  have h : (ρ B).comp (ρ B') = ρ (B ∩ B') := by
    ext ξ
    by_cases h1 : ξ ∈ B' <;> by_cases h2 : ξ ∈ B <;> simp [ρ, h1, h2]
  exact DFunLike.congr_fun h u

theorem ρ_empty (u : FreeGroup K) : ρ ∅ u = 1 := by
  have h : ρ (∅ : Set K) = 1 := by
    ext ξ
    simp [ρ]
  exact DFunLike.congr_fun h u

theorem ρ_eq_of_subset {B B' : Set K} (h : B ⊆ B') {u : FreeGroup K} (hu : ρ B u = u) :
    ρ B' u = u := by
  conv_lhs => rw [← hu]
  rw [ρ_ρ, inter_eq_right.2 h, hu]

theorem exists_finset (u : FreeGroup K) : ∃ B : Finset K, ρ B u = u := by
  classical
  induction u using FreeGroup.induction_on with
  | one => exact ⟨∅, map_one _⟩
  | of ξ => exact ⟨{ξ}, ρ_of_mem (by simp)⟩
  | inv_of ξ h =>
    obtain ⟨B, hB⟩ := h
    exact ⟨B, by rw [map_inv, hB]⟩
  | mul x y hx hy =>
    obtain ⟨B, hB⟩ := hx
    obtain ⟨B', hB'⟩ := hy
    refine ⟨B ∪ B', ?_⟩
    rw [map_mul, ρ_eq_of_subset (by simp) hB, ρ_eq_of_subset (by simp) hB']

/-- Two elements with the same image under a map of generators, which is injective on their
supports `D` and `D'`. -/
theorem ρ_eq_of_map_eq {T : Type} (τ : K → T) {D D' : Set K} (hD : InjOn τ D) (hD' : InjOn τ D')
    {q q₀ : FreeGroup K} (h₀ : ρ D q₀ = q₀) (h : ρ D' q = q)
    (he : FreeGroup.map τ q = FreeGroup.map τ q₀) : ρ D q = ρ D' q₀ := by
  classical
  let G : FreeGroup T →* FreeGroup K := FreeGroup.lift fun t ↦
    if h : ∃ ξ ∈ D ∩ D', τ ξ = t then FreeGroup.of h.choose else 1
  have key {B : Set K} (hB : InjOn τ B) (hs : D ∩ D' ⊆ B) (u : FreeGroup K) :
      G (FreeGroup.map τ (ρ B u)) = ρ (D ∩ D') (ρ B u) := by
    have h1 : (G.comp (FreeGroup.map τ)).comp (ρ B) = (ρ (D ∩ D')).comp (ρ B) := by
      ext ξ
      simp only [MonoidHom.comp_apply]
      by_cases h2 : ξ ∈ B
      · rw [ρ_of_mem h2, FreeGroup.map.of]
        simp only [G, FreeGroup.lift_apply_of]
        by_cases h3 : ξ ∈ D ∩ D'
        · have h4 : ∃ η ∈ D ∩ D', τ η = τ ξ := ⟨ξ, h3, rfl⟩
          rw [dite_eq_left h4, ρ_of_mem h3, hB (hs h4.choose_spec.1) h2 h4.choose_spec.2]
        · rw [ρ_of_not_mem h3, dite_eq_right]
          rintro ⟨η, h4, h5⟩
          exact h3 (hB (hs h4) h2 h5 ▸ h4)
      · rw [ρ_of_not_mem h2]
        simp
    exact DFunLike.congr_fun h1 u
  have h1 := key hD inter_subset_left q₀
  have h2 := key hD' inter_subset_right q
  rw [h₀] at h1
  rw [h, he, h1] at h2
  calc ρ D q = ρ (D ∩ D') q := by rw [← ρ_ρ, h]
    _ = ρ (D' ∩ D) q₀ := by rw [← h2, inter_comm]
    _ = ρ D' q₀ := by rw [← ρ_ρ, h₀]

theorem ρ_mem_C (B : Set K) {ξ : K} {u : FreeGroup K} (hu : u ∈ C E ξ) : ρ B u ∈ C E ξ := by
  have h : C E ξ ≤ (C E ξ).comap (ρ B) := by
    refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨η, hη, rfl⟩
    by_cases h1 : η ∈ B
    · exact Subgroup.mem_comap.2 ((ρ_of_mem h1).symm ▸ Subgroup.subset_closure ⟨η, hη, rfl⟩)
    · exact Subgroup.mem_comap.2 (ρ_of_not_mem h1 ▸ one_mem _)
  exact h hu

/-- A subgroup that is mapped to itself by the retractions. -/
class Stable (N : Subgroup (FreeGroup K)) : Prop where
  /-- The retractions preserve the subgroup. -/
  out : ∀ (B : Set K) (u : FreeGroup K), u ∈ N → ρ B u ∈ N

instance : Stable (⊤ : Subgroup (FreeGroup K)) := ⟨fun _ _ _ ↦ Subgroup.mem_top _⟩

variable {N : Subgroup (FreeGroup K)} [Stable N]

theorem ρ_mem_sup (B : Set K) {ξ : K} {u : FreeGroup K} (hu : u ∈ N ⊔ C E ξ) :
    ρ B u ∈ N ⊔ C E ξ := by
  have h : N ⊔ C E ξ ≤ (N ⊔ C E ξ).comap (ρ B) :=
    sup_le (fun u hu ↦ Subgroup.mem_sup_left (Stable.out B u hu))
      fun u hu ↦ Subgroup.mem_sup_right (ρ_mem_C B hu)
  exact h hu

theorem ρ_mem_of_sup {B : Set K} {ξ : K} (hB : ∀ η ∈ B, ¬ E η ξ) {u : FreeGroup K}
    (hu : u ∈ N ⊔ C E ξ) : ρ B u ∈ N := by
  have h : N ⊔ C E ξ ≤ N.comap (ρ B) := by
    refine sup_le (fun u hu ↦ Stable.out B u hu) ((Subgroup.closure_le _).2 ?_)
    rintro _ ⟨η, hη, rfl⟩
    exact Subgroup.mem_comap.2 (ρ_of_not_mem (fun h ↦ hB η h hη) ▸ one_mem _)
  exact h hu

/-- The action of the retractions on the coset spaces. -/
noncomputable def r (B : Set K) (y : Y E N) : Y E N :=
  Quotient.liftOn' y.2 (fun g ↦ pt y.1 (ρ B g)) fun g h hh ↦ by
    rw [pt_eq, ← map_inv, ← map_mul]
    exact ρ_mem_sup B (QuotientGroup.leftRel_apply.1 hh)

theorem r_pt (B : Set K) (ξ : K) (g : FreeGroup K) : r B (pt ξ g : Y E N) = pt ξ (ρ B g) := rfl

theorem r_r (B B' : Set K) (y : Y E N) : r B (r B' y) = r (B ∩ B') y := by
  obtain ⟨ξ, g, rfl⟩ := exists_pt y
  rw [r_pt, r_pt, r_pt, ρ_ρ]

theorem r_fst (B : Set K) (y : Y E N) : (r B y).1 = y.1 := by
  obtain ⟨ξ, g, rfl⟩ := exists_pt y
  rfl

theorem r_smul (B : Set K) (w : FreeGroup K) (y : Y E N) : r B (w • y) = ρ B w • r B y := by
  obtain ⟨ξ, g, rfl⟩ := exists_pt y
  rw [smul_pt, r_pt, r_pt, smul_pt, map_mul]

theorem exists_pt_fixed {B : Set K} {y : Y E N} (h : r B y = y) :
    ∃ g, ρ B g = g ∧ y = pt y.1 g := by
  obtain ⟨ξ, g, rfl⟩ := exists_pt y
  refine ⟨ρ B g, by rw [ρ_ρ, inter_self], ?_⟩
  conv_lhs => rw [← h]
  rfl

open Classical in
/-- The linear map induced by a retraction. -/
noncomputable def R (B : Set K) : V E N →ₗ[ZMod 2] V E N :=
  Finsupp.linearCombination (ZMod 2) fun y ↦ if y.1 ∈ B then Finsupp.single (r B y) 1 else 0

theorem D_ρ (B : Set K) (u : FreeGroup K) : D E N (ρ B u) = R B (D E N u) := by
  induction u using free_induction with
  | h1 => simp
  | h w ξ =>
    have h1 : act (ρ B w) (D E N (ρ B (FreeGroup.of ξ))) =
        R B (act w (D E N (FreeGroup.of ξ))) := by
      rw [D_of, e, act_single, smul_pt, mul_one]
      by_cases h : ξ ∈ B
      · have h2 : (pt ξ w : Y E N).1 ∈ B := h
        rw [ρ_of_mem h, D_of, e, act_single, smul_pt, mul_one]
        simp [R, h2, r_pt]
      · have h2 : (pt ξ w : Y E N).1 ∉ B := h
        rw [ρ_of_not_mem h, D_one, map_zero]
        simp [R, h2]
    rw [map_mul, D_mul, D_mul, map_add, h1]
    exact add_left_inj _ |>.symm

theorem mem_support {B : Set K} {u : FreeGroup K} (hu : ρ B u = u) {x : Y E N}
    (hx : x ∈ (D E N u).support) : x.1 ∈ B ∧ r B x = x := by
  classical
  rw [← hu, D_ρ, R, Finsupp.linearCombination_apply, Finsupp.sum] at hx
  obtain ⟨y, -, hy⟩ := Finset.mem_biUnion.1 (Finsupp.support_finsetSum hx)
  have h1 := Finsupp.support_smul hy
  by_cases h : y.1 ∈ B
  · rw [ite_eq_left h] at h1
    have h2 : x = r B y := by simpa using Finsupp.support_single_subset h1
    refine ⟨by rw [h2, r_fst]; exact h, by rw [h2, r_r, inter_self]⟩
  · rw [ite_eq_right h] at h1
    simp at h1

instance : Stable (next E N) :=
  ⟨fun B u hu ↦ ⟨Stable.out B u hu.1, by rw [D_ρ, hu.2, map_zero]⟩⟩

variable (E) in
/-- The sets are disjoint and no element of the first set is related to an element of the second
set. -/
def Far (D₁ D₂ : Set K) : Prop := Disjoint D₁ D₂ ∧ ∀ ξ ∈ D₁, ∀ η ∈ D₂, ¬ E ξ η ∧ ¬ E η ξ

omit [Stable N] in
theorem Far.symm {D₁ D₂ : Set K} (h : Far E D₁ D₂) : Far E D₂ D₁ :=
  ⟨h.1.symm, fun ξ hξ η hη ↦ (h.2 η hη ξ hξ).symm⟩

theorem orbit_snd [N.Normal] {D₁ D₂ : Set K} (hD : Far E D₁ D₂) {x y : Y E N} {w : FreeGroup K}
    (h1 : x.1 ∈ D₁) (hx : r D₁ x = x) (hx' : r D₁ (w • x) = w • x) (hy : r D₂ y = y)
    (hy' : r D₂ (w • y) = w • y) : w • y = y := by
  obtain ⟨g, hg, hxg⟩ := exists_pt_fixed hx
  have h2 (u : FreeGroup K) : ρ D₂ (ρ D₁ u) = 1 := by
    rw [ρ_ρ, hD.1.symm.inter_eq, ρ_empty]
  have h3 : ρ D₂ g = 1 := by rw [← hg, h2]
  rw [hxg, smul_pt, r_pt, pt_eq] at hx'
  have h4 := ρ_mem_of_sup (fun η hη ↦ (hD.2 _ h1 η hη).2) hx'
  rw [map_mul, map_inv, h2, map_mul, h3, inv_one, one_mul, mul_one] at h4
  rw [← hy', r_smul, hy, smul_eq_of_mem h4]

/-- The commutator of elements with unrelated supports. -/
theorem commutator_not_mem [N.Normal] {D₁ D₂ : Set K} (hD : Far E D₁ D₂) {u₁ u₂ : FreeGroup K}
    (h₁ : u₁ ∈ N) (h₂ : u₂ ∈ N) (hu₁ : ρ D₁ u₁ = u₁) (hu₂ : ρ D₂ u₂ = u₂)
    (hn₁ : D E N u₁ ≠ 0) (hn₂ : D E N u₂ ≠ 0) : ⁅u₁, u₂⁆ ∉ next E (next E N) := by
  classical
  obtain ⟨x₀, hx₀⟩ := Finsupp.support_nonempty_iff.2 hn₁
  obtain ⟨y₀, hy₀⟩ := Finsupp.support_nonempty_iff.2 hn₂
  let b : Y E N → Y E N → ZMod 2 := fun x y ↦
    if ∃ w : FreeGroup K, x = w • x₀ ∧ y = w • y₀ then 1 else 0
  have hb (g : FreeGroup K) (x y : Y E N) : b (g • x) (g • y) = b x y := by
    refine if_congr ⟨?_, ?_⟩ rfl rfl
    · rintro ⟨w, h1, h2⟩
      exact ⟨g⁻¹ * w, by rw [mul_smul, ← h1, inv_smul_smul], by rw [mul_smul, ← h2, inv_smul_smul]⟩
    · rintro ⟨w, h1, h2⟩
      exact ⟨g * w, by rw [mul_smul, ← h1], by rw [mul_smul, ← h2]⟩
  have hE (ξ η : K) (h : E η ξ) : b (pt η 1) (pt ξ 1) = 0 := by
    refine ite_eq_right ?_
    rintro ⟨w, h1, h2⟩
    have h3 : η = x₀.1 := congrArg Sigma.fst h1
    have h4 : ξ = y₀.1 := congrArg Sigma.fst h2
    exact (hD.2 _ (mem_support hu₁ hx₀).1 _ (mem_support hu₂ hy₀).1).1 (h3 ▸ h4 ▸ h)
  intro hc
  have h1 := (next_next_le hb hE hc).2
  rw [t_commutator hb hE h₁ h₂, form_eq, form_eq, Finset.sum_eq_single x₀,
    Finset.sum_eq_single y₀, Finset.sum_eq_zero, sub_zero] at h1
  · have h2 : b x₀ y₀ = 1 := ite_eq_left ⟨1, (one_smul _ _).symm, (one_smul _ _).symm⟩
    exact one_ne_zero (h2.symm.trans h1)
  · intro x hx
    refine Finset.sum_eq_zero fun y hy ↦ ite_eq_right ?_
    rintro ⟨w, h2, h3⟩
    have h4 : x.1 = x₀.1 := (congrArg Sigma.fst h2).trans rfl
    exact Set.disjoint_left.1 hD.1 (h4 ▸ (mem_support hu₁ hx₀).1) (mem_support hu₂ hx).1
  · intro y hy hne
    refine ite_eq_right ?_
    rintro ⟨w, h2, h3⟩
    refine hne (h3.trans (orbit_snd hD (mem_support hu₁ hx₀).1 (mem_support hu₁ hx₀).2 ?_
      (mem_support hu₂ hy₀).2 ?_))
    · rw [← h2, (mem_support hu₁ hx₀).2]
    · rw [← h3, (mem_support hu₂ hy).2]
  · exact fun h ↦ (h hy₀).elim
  · intro x hx hne
    refine Finset.sum_eq_zero fun y hy ↦ ite_eq_right ?_
    rintro ⟨w, h2, h3⟩
    refine hne (h2.trans (orbit_snd hD.symm (mem_support hu₂ hy₀).1 (mem_support hu₂ hy₀).2 ?_
      (mem_support hu₁ hx₀).2 ?_))
    · rw [← h3, (mem_support hu₂ hy).2]
    · rw [← h2, (mem_support hu₁ hx).2]
  · exact fun h ↦ (h hx₀).elim

end TopologyByExample.OpenProblems.Resolved.CrossedHom
