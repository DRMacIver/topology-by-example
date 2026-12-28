/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.SignChanges
import TopologyByExample.OpenProblems.Resolved.OddFunctions
import Mathlib.Tactic
import Mathlib.Topology.TietzeExtension

/-!
# The dimension of a set of common zeros

Let `Z` be the product of the spheres of the dimensions `2 ^ 3, 2 ^ 4, …`, with indices `0, 1, …`.
Let `s₁, s₂, …` be continuous real functions on `Z` such that `sₖ` is odd in the factor with index
`k` and even in all other factors. Then the set of the common zeros of the functions `sₖ` has
covering dimension greater than two. Otherwise there would be six functions on this set which are
odd in the first factor and have no common zero, and we could apply the theorem on common zeros of
equivariant functions to the Walsh components of their extensions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

open Solutions.CantorOrbit (Sphere Block Supports antipode antipode_antipode flip)

variable {N : ℕ}

/-! ### The characters -/

private def emb (a : Fin N) : Fin (N + 4) := ⟨a.val + 4, by omega⟩

private def char₁ (a : Fin N) : Supports (N + 4) := ⟨{emb a}, Finset.singleton_nonempty _⟩

private def char₂ (p : Fin 6 × Finset (Fin N)) : Supports (N + 4) :=
  ⟨insert ⟨3, by omega⟩ (p.2.image emb), Finset.insert_nonempty _ _⟩

private theorem mult_char₁ (j : Fin (N + 4)) :
    mult char₁ Finset.univ j ≤ if 3 < j.val then 1 else 0 := by
  have h (a : Fin N) (ha : peak (char₁ a) = j) : a.val + 4 = j.val := by
    rw [← ha, show peak (char₁ a) = emb a from Finset.max'_singleton _]
    rfl
  split_ifs with hj
  · refine Finset.card_le_one.2 fun a ha b hb ↦ Fin.ext ?_
    have h1 := h a (Finset.mem_filter.1 ha).2
    have h2 := h b (Finset.mem_filter.1 hb).2
    omega
  · refine (Finset.card_eq_zero.2 (Finset.filter_eq_empty_iff.2 fun a _ ha ↦ ?_)).le
    have := h a ha
    omega

private theorem mult_char₂ (j : Fin (N + 4)) :
    mult char₂ Finset.univ j ≤ if 3 ≤ j.val then 6 * 2 ^ (j.val - 3) else 0 := by
  have h (p : Fin 6 × Finset (Fin N)) (hp : peak (char₂ p) = j) :
      3 ≤ j.val ∧ ∀ a ∈ p.2, a.val + 4 ≤ j.val := by
    rw [← hp]
    exact ⟨Finset.le_max' _ (⟨3, by omega⟩ : Fin (N + 4)) (Finset.mem_insert_self _ _),
      fun a ha ↦ Finset.le_max' _ (emb a)
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ ha))⟩
  split_ifs with hj
  · let A : Finset (Fin N) := Finset.univ.filter fun a ↦ a.val + 4 ≤ j.val
    have h1 : A.card ≤ j.val - 3 := by
      rw [← Finset.card_range (j.val - 3)]
      refine Finset.card_le_card_of_injOn (fun a ↦ a.val) (fun a ha ↦ ?_)
        fun a _ b _ hab ↦ Fin.ext hab
      have h2 : a.val + 4 ≤ j.val := (Finset.mem_filter.1 ha).2
      exact Finset.mem_coe.2 (Finset.mem_range.2 (show a.val < j.val - 3 by omega))
    refine (Finset.card_le_card (t := Finset.univ ×ˢ A.powerset) fun p hp ↦ ?_).trans ?_
    · refine Finset.mem_product.2 ⟨Finset.mem_univ _, Finset.mem_powerset.2 fun a ha ↦ ?_⟩
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (h p (Finset.mem_filter.1 hp).2).2 a ha⟩
    · rw [Finset.card_product, Finset.card_powerset, Finset.card_univ, Fintype.card_fin]
      exact Nat.mul_le_mul_left 6 (Nat.pow_le_pow_right two_pos h1)
  · exact (Finset.card_eq_zero.2 (Finset.filter_eq_empty_iff.2 fun p _ hp ↦ hj (h p hp).1)).le

/-! ### Finitely many factors -/

/-- The inclusion of the product of finitely many spheres. -/
private noncomputable def incl (x : Block (N + 4)) : Spheres :=
  fun j ↦ if h : j < N + 1 then x ⟨j + 3, by omega⟩ else default

private theorem continuous_incl : Continuous (incl : Block (N + 4) → Spheres) := by
  refine continuous_pi fun j ↦ ?_
  by_cases h : j < N + 1
  · simp only [incl, h, dite_true]
    exact continuous_apply _
  · simp only [incl, h, dite_false]
    exact continuous_const

private theorem incl_flip (j : Fin (N + 4)) (x : Block (N + 4)) :
    incl (flip j x) = act (fun i ↦ i + 3 = j.val) (incl x) := by
  funext i
  by_cases h : i < N + 1
  · have h1 (y : Block (N + 4)) : incl y i = y ⟨i + 3, by omega⟩ := dite_eq_left h
    by_cases hij : i + 3 = j.val
    · rw [act_of (p := fun i ↦ i + 3 = j.val) hij, h1, h1]
      exact ite_eq_left (Fin.ext hij)
    · rw [act_of_not (p := fun i ↦ i + 3 = j.val) hij, h1, h1]
      exact ite_eq_right fun h2 ↦ hij (congrArg Fin.val h2)
  · have h1 (y : Block (N + 4)) : incl y i = default := dite_eq_right h
    rw [act_of_not (p := fun i ↦ i + 3 = j.val) (by omega), h1, h1]

/-- Finitely many functions of the given kinds have a common zero. -/
theorem exists_zero_spheres {s : Fin N → Spheres → ℝ} {v : Fin 6 → Spheres → ℝ}
    (hs : ∀ a, Continuous (s a)) (hv : ∀ i, Continuous (v i))
    (hs' : ∀ a : Fin N, IsOdd (a.val + 1) (s a)) (hv' : ∀ i z, v i (act (· = 0) z) = -v i z) :
    ∃ z, (∀ a, s a z = 0) ∧ ∀ i, v i z = 0 := by
  classical
  let g : Fin N ⊕ (Fin 6 × Finset (Fin N)) → Block (N + 4) → ℝ :=
    Sum.elim (fun a x ↦ s a (incl x)) fun p x ↦ walsh (v p.1) p.2 (incl x)
  suffices h : ∃ x, ∀ i, g i x = 0 by
    obtain ⟨x, hx⟩ := h
    exact ⟨incl x, fun a ↦ hx (Sum.inl a), fun i ↦ eq_zero_of_walsh fun S ↦ hx (Sum.inr (i, S))⟩
  refine exists_zero (Sum.elim char₁ char₂) (fun j ↦ ?_) g ?_ ?_
  · rw [mult_elim]
    refine (Nat.add_le_add (mult_char₁ j) (mult_char₂ j)).trans ?_
    by_cases h3 : 3 ≤ j.val
    · obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le h3
      rw [hc, ite_eq_left (Nat.le_add_right 3 c), Nat.add_sub_cancel_left, pow_add]
      have : 0 < 2 ^ c := by positivity
      split <;> omega
    · rw [ite_eq_right (by omega), ite_eq_right h3]
      exact Nat.zero_le _
  · rintro (a | p)
    · exact (hs a).comp continuous_incl
    · exact (continuous_walsh (hv p.1) p.2).comp continuous_incl
  · intro i j x
    by_cases h3 : 3 ≤ j.val
    · obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le h3
      have h4 : incl (flip j x) = act (· = c) (incl x) := by
        rw [incl_flip]
        congr 1
        funext i
        exact propext (by omega)
      rcases i with a | ⟨i, S⟩
      · change s a (incl (flip j x)) = if j ∈ ({emb a} : Finset _) then -s a (incl x) else _
        rw [h4]
        by_cases hac : c = a.val + 1
        · rw [ite_eq_left (Finset.mem_singleton.2 (Fin.ext (by change j.val = a.val + 4; omega))),
            hac]
          exact (hs' a).1 _
        · rw [ite_eq_right fun h5 ↦ hac (by
            have : j.val = a.val + 4 := congrArg Fin.val (Finset.mem_singleton.1 h5)
            omega)]
          exact (hs' a).2 c hac _
      · change walsh (v i) S (incl (flip j x)) =
          if j ∈ insert ⟨3, by omega⟩ (S.image emb) then -walsh (v i) S (incl x) else _
        rw [h4]
        rcases c with _ | c
        · rw [ite_eq_left (Finset.mem_insert.2 (Or.inl (Fin.ext hc)))]
          exact walsh_act_zero (hv' i) S _
        · have hcN : c < N := by omega
          have h5 : j ∈ insert (⟨3, by omega⟩ : Fin (N + 4)) (S.image emb) ↔
              (⟨c, hcN⟩ : Fin N) ∈ S := by
            rw [Finset.mem_insert, Finset.mem_image]
            constructor
            · rintro (h5 | ⟨a, ha, h5⟩)
              · have : j.val = 3 := congrArg Fin.val h5
                omega
              · have h6 : a.val + 4 = j.val := congrArg Fin.val h5
                rwa [show (⟨c, hcN⟩ : Fin N) = a from Fin.ext (by change c = a.val; omega)]
            · exact fun h5 ↦ Or.inr ⟨_, h5, Fin.ext (by change c + 4 = j.val; omega)⟩
          simp only [h5]
          exact walsh_act (v i) S ⟨c, hcN⟩ _
    · have h4 : incl (flip j x) = incl x := by
        rw [incl_flip]
        exact funext fun i ↦ act_of_not (by omega) _
      have h5 : j ∉ (Sum.elim char₁ char₂ i).val := by
        rcases i with a | ⟨i, S⟩
        · change j ∉ ({emb a} : Finset _)
          rw [Finset.mem_singleton]
          intro h5
          have : j.val = a.val + 4 := congrArg Fin.val h5
          omega
        · change j ∉ insert ⟨3, by omega⟩ (S.image emb)
          rw [Finset.mem_insert, Finset.mem_image]
          rintro (h5 | ⟨a, -, h5⟩)
          · have : j.val = 3 := congrArg Fin.val h5
            omega
          · have : a.val + 4 = j.val := congrArg Fin.val h5
            omega
      rw [ite_eq_right h5]
      rcases i with a | p
      · exact congrArg (s a) h4
      · exact congrArg (walsh (v p.1) p.2) h4

/-- The set of the common zeros has covering dimension greater than two. -/
theorem not_coveringDimLe {s : ℕ → Spheres → ℝ} (hs : ∀ k, Continuous (s k))
    (hs' : ∀ k, IsOdd (k + 1) (s k)) : ¬ CoveringDimLe 2 {z : Spheres | ∀ k, s k z = 0} := by
  intro hdim
  let X : Set Spheres := {z | ∀ k, s k z = 0}
  have hX : IsClosed X := by
    rw [show X = ⋂ k, {z | s k z = 0} from by ext; simp [X]]
    exact isClosed_iInter fun k ↦ isClosed_eq (hs k) continuous_const
  have : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  let σ (z : X) : X := ⟨act (· = 0) z.val, fun k ↦ by
    rw [(hs' k).2 0 (by omega)]
    exact z.property k⟩
  obtain ⟨u, hu, hu0⟩ := exists_odd (X := X) hdim (σ := σ)
    (((continuous_act _).comp continuous_subtypeVal).subtype_mk _)
    (fun z ↦ Subtype.ext (act_self _ _)) fun z hz ↦ by
      have h1 : act (· = 0) z.val 0 = z.val 0 := congrFun (congrArg Subtype.val hz) 0
      rw [act_of (p := (· = 0)) rfl] at h1
      exact antipode_ne' _ h1
  choose G hG using fun i ↦ (u i).exists_extension hX.isClosedEmbedding_subtypeVal
  have hG' (i) (z : X) : G i z = u i z := congrArg (fun f : C(X, ℝ) ↦ f z) (hG i)
  let v (i : Fin 6) (z : Spheres) : ℝ := G i z - G i (act (· = 0) z)
  have hv (i : Fin 6) : Continuous (v i) :=
    (G i).continuous.sub ((G i).continuous.comp (continuous_act _))
  let K (N : ℕ) : Set Spheres := {z | (∀ k < N, s k z = 0) ∧ ∀ i, v i z = 0}
  have hK (N : ℕ) : IsClosed (K N) := by
    rw [show K N = (⋂ k, ⋂ _ : k < N, {z | s k z = 0}) ∩ ⋂ i, {z | v i z = 0} from by
      ext; simp [K]]
    exact (isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hs k) continuous_const).inter
        (isClosed_iInter fun i ↦ isClosed_eq (hv i) continuous_const)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun N z hz ↦ ⟨fun k hk ↦ hz.1 k (by omega), hz.2⟩)
    (fun N ↦ by
      obtain ⟨z, h1, h2⟩ := exists_zero_spheres (N := N) (s := fun a ↦ s a.val) (v := v)
        (fun a ↦ hs a) hv (fun a ↦ hs' a) fun i z ↦ by
          change G i (act (· = 0) z) - G i (act (· = 0) (act (· = 0) z)) = -(G i z - _)
          rw [act_self]
          ring
      exact ⟨z, fun k hk ↦ h1 ⟨k, hk⟩, h2⟩)
    (hK 0).isCompact hK
  have hzX : z ∈ X := fun k ↦ (mem_iInter.1 hz (k + 1)).1 k (Nat.lt_succ_self k)
  obtain ⟨i, hi⟩ := hu0 ⟨z, hzX⟩
  have h1 : G i z - G i (act (· = 0) z) = 0 := (mem_iInter.1 hz 0).2 i
  have h2 : G i (act (· = 0) z) = -u i ⟨z, hzX⟩ := (hG' i (σ ⟨z, hzX⟩)).trans (hu i _)
  rw [h2, show G i z = u i ⟨z, hzX⟩ from hG' i ⟨z, hzX⟩] at h1
  exact hi (by linarith)

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
