/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConeMap
import Mathlib.Tactic

/-!
# Gluing the maps over the additional triangles

The maps over the triangles at the new vertex fit together to an extension of the given map over
the product of the unit interval and the realization of the complex with the additional cone.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ConeMap

open QagtPartQ1 Cocycle Polyhedron EdgeCone

variable {m : ℕ} {K : Set (Finset (Fin m))} {M : Type} [TopologicalSpace M]

/-- The coordinate along the edge. -/
noncomputable def along (j : Fin m) (x : Fin (m + 1) → ℝ) : I :=
  projIcc 0 1 zero_le_one (x j.castSucc / max (1 - x (Fin.last m)) (1 / 2))

/-- The coordinate towards the new vertex. -/
noncomputable def toward (x : Fin (m + 1) → ℝ) : I :=
  projIcc 0 1 zero_le_one (2 * x (Fin.last m))

theorem continuous_along (j : Fin m) : Continuous (along j) := by
  refine (continuous_projIcc (h := zero_le_one)).comp ((continuous_apply _).div
    ((continuous_const.sub (continuous_apply _)).max continuous_const) fun x ↦ ?_)
  exact (lt_of_lt_of_le (by norm_num) (le_max_right _ _)).ne'

theorem continuous_toward : Continuous (toward : (Fin (m + 1) → ℝ) → I) :=
  (continuous_projIcc (h := zero_le_one)).comp (continuous_const.mul (continuous_apply _))

/-- The coordinates vanish off the edge and the new vertex. -/
def Over (i j : Fin m) (x : Fin (m + 1) → ℝ) : Prop :=
  ∀ k : Fin m, k ≠ i → k ≠ j → x k.castSucc = 0

theorem isClosed_over (i j : Fin m) : IsClosed {x | Over i j x} := by
  simp only [Over, ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply _) continuous_const

theorem sum_over {i j : Fin m} {x : Fin (m + 1) → ℝ} (hx : Over i j x) (hij : i ≠ j) :
    ∑ k, x k = x i.castSucc + x j.castSucc + x (Fin.last m) := by
  rw [Fin.sum_univ_castSucc, Finset.sum_eq_add i j hij (fun k _ hk ↦ hx k hk.1 hk.2)
    (fun h ↦ (h (Finset.mem_univ i)).elim) fun h ↦ (h (Finset.mem_univ j)).elim]

theorem sum_over_self {i : Fin m} {x : Fin (m + 1) → ℝ} (hx : Over i i x) :
    ∑ k, x k = x i.castSucc + x (Fin.last m) := by
  rw [Fin.sum_univ_castSucc, Finset.sum_eq_single i (fun k _ hk ↦ hx k hk hk)
    fun h ↦ (h (Finset.mem_univ i)).elim]

theorem coords_of_degenerate {i j : Fin m} {x : Fin (m + 1) → ℝ} (h1 : ∑ k, x k = 1)
    (hx : Over i j x) (h : i = j ∨ x i.castSucc = 0 ∨ x j.castSucc = 0) :
    toward x = 1 ∨ along j x = 0 ∨ along j x = 1 := by
  by_cases hl : 1 / 2 ≤ x (Fin.last m)
  · exact Or.inl (projIcc_of_right_le _ (by linarith))
  refine Or.inr ?_
  have key : x j.castSucc = 0 ∨ x j.castSucc = 1 - x (Fin.last m) := by
    by_cases hij : i = j
    · subst hij
      have := sum_over_self hx
      exact Or.inr (by linarith)
    · have := sum_over hx hij
      rcases h with h | h | h
      · exact (hij h).elim
      · exact Or.inr (by linarith)
      · exact Or.inl h
  have hm : max (1 - x (Fin.last m)) (1 / 2) = 1 - x (Fin.last m) := max_eq_left (by linarith)
  rcases key with h | h
  · exact Or.inl (projIcc_of_le_left _ (by rw [h, zero_div]))
  · refine Or.inr (projIcc_of_right_le _ ?_)
    rw [hm, h, div_self]
    linarith

theorem coords_of_old (j : Fin m) {x : Fin (m + 1) → ℝ} (h0 : ∀ k, 0 ≤ x k)
    (h1 : ∑ k, x k = 1) (hl : x (Fin.last m) = 0) :
    toward x = 0 ∧ (along j x : ℝ) = x j.castSucc := by
  refine ⟨projIcc_of_le_left _ (by simp [hl]), ?_⟩
  have h2 : max (1 - x (Fin.last m)) (1 / 2) = 1 := by rw [hl]; norm_num
  have h3 : x j.castSucc ≤ 1 := h1 ▸ Finset.single_le_sum (fun k _ ↦ h0 k) (Finset.mem_univ _)
  rw [along, h2, div_one, coe_projIcc, min_eq_right h3, max_eq_right (h0 _)]

/-- The extension over the cone over the edges. -/
public theorem exists_extension (hK : IsSimplicialComplex m K) {o : Fin m} (ho : ∀ i, {o, i} ∈ K)
    (hr : Rigid K o) {Q : GeomRealization K × I → M} (hQ : Continuous Q) {x₀ : M}
    (h0 : ∀ l, Q (l, 0) = x₀) (h1 : ∀ l, Q (l, 1) = x₀)
    (he : ∀ (x : GeomRealization K) j, x.val ∈ face {o, j} → ∀ t, Q (x, t) = x₀) :
    ∃ R : GeomRealization (coned K) × I → M, Continuous R ∧ (∀ x, R (x, 0) = x₀) ∧
      (∀ x, R (x, 1) = x₀) ∧ ∀ (x : GeomRealization (coned K)) (y : GeomRealization K),
        x.val (Fin.last m) = 0 → (∀ i, x.val (Fin.castSucc i) = y.val i) →
          ∀ t, R (x, t) = Q (y, t) := by
  classical
  choose N hN using exists_fillings hK ho hr hQ h0 h1 he
  let ρ : GeomRealization (coned K) → GeomRealization K := fun x ↦
    if h : (fun i : Fin m ↦ x.val i.castSucc) ∈ GeomRealization K then ⟨_, h⟩ else vert hK o
  let B₀ : Set (GeomRealization (coned K) × I) := {p | p.1.val (Fin.last m) = 0}
  let B : Fin m × Fin m → Set (GeomRealization (coned K) × I) := fun ij ↦
    {p | ({ij.1, ij.2} ∈ K ∧ ij.1 ≤ ij.2) ∧ Over ij.1 ij.2 p.1.val}
  let f : Fin m × Fin m → GeomRealization (coned K) × I → M := fun ij p ↦
    N ij.1 ij.2 (along ij.2 p.1.val, p.2, toward p.1.val)
  let R : GeomRealization (coned K) × I → M := fun p ↦
    if p ∈ B₀ then Q (ρ p.1, p.2) else if h : ∃ ij, p ∈ B ij then f h.choose p else x₀
  have hv : Continuous fun p : GeomRealization (coned K) × I ↦ p.1.val :=
    continuous_subtypeVal.comp continuous_fst
  have hB₀ : IsClosed B₀ := isClosed_eq ((continuous_apply _).comp hv) continuous_const
  have hB : ∀ ij, IsClosed (B ij) := fun ij ↦ by
    by_cases h : {ij.1, ij.2} ∈ K ∧ ij.1 ≤ ij.2
    · convert (isClosed_over ij.1 ij.2).preimage hv using 1
      ext p
      exact ⟨fun hp ↦ hp.2, fun hp ↦ ⟨h, hp⟩⟩
    · convert isClosed_empty
      exact eq_empty_of_forall_notMem fun p hp ↦ h hp.1
  have hf : ∀ ij, ContinuousOn (f ij) (B ij) := fun ij ↦ by
    rcases (B ij).eq_empty_or_nonempty with h | ⟨p, hp⟩
    · rw [h]
      exact continuousOn_empty _
    · exact ((hN ij.1 ij.2 hp.1.1).1.comp (((continuous_along _).comp hv).prodMk
        (continuous_snd.prodMk (continuous_toward.comp hv)))).continuousOn
  have hcov : ∀ p, p ∉ B₀ → ∃ ij, p ∈ B ij := fun p hp ↦ by
    rcases cases hK p.1.property with h | ⟨i, j, h2, h3, h4⟩
    · exact (hp h.1).elim
    · exact ⟨(i, j), ⟨h2, h3⟩, h4⟩
  -- the values where an edge degenerates
  have hdeg : ∀ ij p, p ∈ B ij → (ij.1 = ij.2 ∨ p.1.val ij.1.castSucc = 0 ∨
      p.1.val ij.2.castSucc = 0) → f ij p = x₀ := fun ij p hp h ↦ by
    obtain ⟨-, -, h3, h4, -⟩ := hN ij.1 ij.2 hp.1.1
    change N ij.1 ij.2 (along ij.2 p.1.val, p.2, toward p.1.val) = x₀
    rcases coords_of_degenerate p.1.property.2.1 hp.2 h with h5 | h5 | h5
    · rw [h5, h3]
    · rw [h5, (h4 _ _).1]
    · rw [h5, (h4 _ _).2]
  have hold : ∀ ij p, p ∈ B ij → p ∈ B₀ → f ij p = Q (ρ p.1, p.2) := fun ij p hp hp0 ↦ by
    obtain ⟨h5, h6⟩ := coords_of_old ij.2 p.1.property.1 p.1.property.2.1 hp0
    change N ij.1 ij.2 (along ij.2 p.1.val, p.2, toward p.1.val) = _
    have hs := p.1.property.2.1
    have hρ : (fun i : Fin m ↦ p.1.val i.castSucc) ∈ GeomRealization K := by
      refine ⟨fun i ↦ p.1.property.1 _, ?_, _, hp.1.1, fun k hk ↦ ?_⟩
      · rwa [Fin.sum_univ_castSucc, show p.1.val (Fin.last m) = 0 from hp0, add_zero] at hs
      · by_contra h
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
        exact hk (hp.2 k h.1 h.2)
    rw [h5]
    refine (hN ij.1 ij.2 hp.1.1).2.1 _ _ _ fun k ↦ ?_
    have h7 : (ρ p.1).val k = p.1.val k.castSucc :=
      congrFun (congrArg Subtype.val (dite_eq_left hρ : ρ p.1 = ⟨_, hρ⟩)) k
    have h8 : p.1.val (Fin.last m) = 0 := hp0
    rw [h7, h6, vert_apply, vert_apply]
    by_cases hij : ij.1 = ij.2
    · have h9 := sum_over_self (hij ▸ hp.2 : Over ij.2 ij.2 p.1.val)
      rw [hij]
      by_cases hk : k = ij.2
      · rw [ite_eq_left hk, hk]
        linarith
      · rw [ite_eq_right hk, hp.2 k (hij ▸ hk) hk]
        ring
    · have h9 := sum_over hp.2 hij
      by_cases hk : k = ij.1
      · rw [ite_eq_left hk, ite_eq_right (hk ▸ hij), hk]
        linarith
      · by_cases hk' : k = ij.2
        · rw [ite_eq_right hk, ite_eq_left hk', hk']
          ring
        · rw [ite_eq_right hk, ite_eq_right hk', hp.2 k hk hk']
          ring
  have hcomp : ∀ ij kl p, p ∈ B ij → p ∈ B kl → ij ≠ kl → f ij p = x₀ := fun ij kl p h2 h3 h4 ↦ by
    refine hdeg ij p h2 ?_
    by_contra! h5
    have h6 : ij.1 = kl.1 ∨ ij.1 = kl.2 := by
      by_contra! h
      exact h5.2.1 (h3.2 _ h.1 h.2)
    have h7 : ij.2 = kl.1 ∨ ij.2 = kl.2 := by
      by_contra! h
      exact h5.2.2 (h3.2 _ h.1 h.2)
    have h8 := h2.1.2
    have h9 := h3.1.2
    rcases h6 with h6 | h6 <;> rcases h7 with h7 | h7
    · exact h5.1 (h6.trans h7.symm)
    · exact h4 (Prod.ext h6 h7)
    · exact h5.1 (le_antisymm h8 (by rw [h6, h7]; exact h9))
    · exact h5.1 (h6.trans h7.symm)
  have hRB : ∀ ij, EqOn R (f ij) (B ij) := fun ij p hp ↦ by
    by_cases h : p ∈ B₀
    · exact (ite_eq_left h).trans (hold ij p hp h).symm
    · have h2 : ∃ ij, p ∈ B ij := ⟨ij, hp⟩
      refine (ite_eq_right h).trans ((dite_eq_left h2).trans ?_)
      by_cases h3 : h2.choose = ij
      · rw [h3]
      · rw [hcomp _ _ p h2.choose_spec hp h3, hcomp _ _ p hp h2.choose_spec (Ne.symm h3)]
  have hρ0 : ∀ p ∈ B₀, (ρ p.1).val = fun i : Fin m ↦ p.1.val i.castSucc := fun p hp ↦ by
    rcases cases hK p.1.property with h | ⟨i, j, h2, h3, h4⟩
    · exact congrArg Subtype.val (dite_eq_left h.2 : ρ p.1 = ⟨_, h.2⟩)
    · have hs := p.1.property.2.1
      have h : (fun i : Fin m ↦ p.1.val i.castSucc) ∈ GeomRealization K := by
        refine ⟨fun i ↦ p.1.property.1 _, ?_, _, h2, fun k hk ↦ ?_⟩
        · rwa [Fin.sum_univ_castSucc, show p.1.val (Fin.last m) = 0 from hp, add_zero] at hs
        · by_contra h
          simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
          exact hk (h4 k h.1 h.2)
      exact congrArg Subtype.val (dite_eq_left h : ρ p.1 = ⟨_, h⟩)
  have hR₀ : ContinuousOn R B₀ := by
    have h : Continuous fun (p : GeomRealization (coned K) × I) (i : Fin m) ↦
        p.1.val i.castSucc := continuous_pi fun i ↦ (continuous_apply _).comp hv
    have h2 : ContinuousOn (fun p : GeomRealization (coned K) × I ↦ ρ p.1) B₀ :=
      IsInducing.subtypeVal.continuousOn_iff.2 (h.continuousOn.congr fun p hp ↦ hρ0 p hp)
    exact (hQ.comp_continuousOn (h2.prodMk continuousOn_snd)).congr fun p hp ↦ ite_eq_left hp
  have hR : Continuous R := by
    let C : Option (Fin m × Fin m) → Set (GeomRealization (coned K) × I) := fun a ↦ a.elim B₀ B
    refine (locallyFinite_of_finite C).continuous (eq_univ_of_forall fun p ↦ ?_) ?_ ?_
    · by_cases h : p ∈ B₀
      · exact mem_iUnion.2 ⟨none, h⟩
      · obtain ⟨ij, h⟩ := hcov p h
        exact mem_iUnion.2 ⟨some ij, h⟩
    · rintro (_ | ij)
      exacts [hB₀, hB ij]
    · rintro (_ | ij)
      exacts [hR₀, (hf ij).congr (hRB ij)]
  have hend : ∀ x t, (∀ l, Q (l, t) = x₀) → (∀ i j, {i, j} ∈ K → ∀ s r, N i j (s, t, r) = x₀) →
      R (x, t) = x₀ := fun x t h2 h3 ↦ by
    by_cases h : (x, t) ∈ B₀
    · exact (ite_eq_left h).trans (h2 _)
    · obtain ⟨ij, h4⟩ := hcov _ h
      exact (hRB ij h4).trans (h3 _ _ h4.1.1 _ _)
  refine ⟨R, hR, fun x ↦ hend x 0 h0 fun i j hij s r ↦ ((hN i j hij).2.2.2.2 s r).1,
    fun x ↦ hend x 1 h1 fun i j hij s r ↦ ((hN i j hij).2.2.2.2 s r).2, fun x y hx hxy t ↦ ?_⟩
  have h2 : (x, t) ∈ B₀ := hx
  refine (ite_eq_left h2).trans ?_
  rw [Subtype.ext ((hρ0 _ h2).trans (funext hxy)) (a1 := ρ x) (a2 := y)]

end TopologyByExample.OpenProblems.Resolved.ConeMap
