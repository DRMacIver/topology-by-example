/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfChains
public import TopologyByExample.Theorems.SparseTwin033
import TopologyByExample.Theorems.SparseTwin032
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Total singular chains over a commutative ring

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

open Lefschetz (Simplex)

variable (X : Type*) [TopologicalSpace X]

/-- Singular simplices of all dimensions. -/
abbrev SX := Σ n, Simplex X n

/-- Include a single homogeneous component. -/
def incl (n : ℕ) : ConcreteChain 𝕜 X n →ₗ[𝕜] V (SX X) :=
  extend fun s ↦ e ⟨n, s⟩

/-- Project onto one homogeneous component. -/
def proj (n : ℕ) : V (SX X) →ₗ[𝕜] ConcreteChain 𝕜 X n :=
  extend fun s ↦ if h : s.1 = n then e (h ▸ s.2 : Simplex X n) else 0

@[simp]
theorem incl_e (n : ℕ) (s : Simplex X n) : incl X n (e s) = e ⟨n, s⟩ := by
  simp [incl]

@[simp]
theorem proj_incl (n : ℕ) (c : ConcreteChain 𝕜 X n) : proj X n (incl X n c) = c := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => simp [proj]

theorem proj_ne {m n : ℕ} (hne : m ≠ n) (c : ConcreteChain 𝕜 X n) :
    proj X m (incl X n c) = 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => simp [proj, Ne.symm hne]

private theorem mem (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    incl X n c ∈ G Sigma.fst n := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
  | smul r _ ha => rw [map_smul]; exact Submodule.smul_mem _ r ha
  | basis i =>
    rw [incl_e]
    exact Finsupp.single_mem_supported _ _ rfl

/-- Boundary on singular simplices of arbitrary degree. -/
def onBasis : SX X → V (SX X)
  | ⟨0, _⟩ => 0
  | ⟨n + 1, s⟩ => incl X n (concreteBoundary 𝕜 X n (e s))

private lemma dinc (n : ℕ) (c : ConcreteChain 𝕜 X (n + 1)) :
    extend (onBasis X) (incl X (n + 1) c) = incl X n (concreteBoundary 𝕜 X n c) := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, extend_e]; rfl

private lemma inc0 (c : ConcreteChain 𝕜 X 0) :
    extend (onBasis X) (incl X 0 c) = 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, extend_e]; rfl

private lemma aug_inc (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    aug Sigma.fst (incl X n c) = if n = 0 then
      (Finsupp.lsum 𝕜 (fun _ ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜)) c : 𝕜) else 0 := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => rw [map_add, map_add, ha, hb, map_add]; split <;> simp
  | smul _ _ ha => rw [map_smul, map_smul, ha, map_smul]; split <;> simp
  | basis i => rw [incl_e, aug_e]; simp only [e, Finsupp.lsum_single, LinearMap.id_apply]

/-- Singular chains over a commutative ring graded by simplex dimension. -/
abbrev sing : Chains where
  B := SX X
  g := Sigma.fst
  d := extend (onBasis X)
  dg := by
    rintro ⟨_ | n, s⟩ <;> rw [extend_e]
    · exact Submodule.zero_mem _
    exact mem X n _
  dz := by
    rintro ⟨n, s⟩ (hn : n = 0)
    subst n
    rw [extend_e]
    rfl
  dd := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis i =>
      rw [extend_e]
      rcases i with ⟨_ | _ | n, s⟩
      · simp [onBasis]
      · exact inc0 X _
      rw [onBasis, dinc, ← LinearMap.comp_apply (concreteBoundary 𝕜 X n),
        concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]
  ad := by
    intro x
    induction x using lin with
    | zero => simp
    | add _ _ ha hb => simp [ha, hb]
    | smul _ _ ha => simp [ha]
    | basis i =>
      rw [extend_e]
      rcases i with ⟨_ | _ | n, s⟩
      · simp [onBasis]
      · rw [onBasis, aug_inc, ite_eq_left rfl, e, concreteBoundary_single, Fin.sum_univ_two]
        simp only [map_add, map_smul, Finsupp.lsum_single, LinearMap.id_apply]
        simp
      rw [onBasis, aug_inc, ite_eq_right (Nat.succ_ne_zero n)]

theorem incl_mem (n : ℕ) (c : ConcreteChain 𝕜 X n) :
    incl X n c ∈ G (sing X).g n := mem X n c

theorem d_incl (n : ℕ) (c : ConcreteChain 𝕜 X (n + 1)) :
    (sing X).d (incl X (n + 1) c) = incl X n (concreteBoundary 𝕜 X n c) :=
  dinc X n c

theorem incl_proj (n : ℕ) {z : V (SX X)} (h : z ∈ G (sing X).g n) :
    incl X n (proj X n z) = z := by
  refine glin h (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun _ _ ha ↦ by simp [ha]) ?_
  rintro ⟨m, s⟩ (hm : m = n)
  subst m
  rw [← incl_e, proj_incl]

open Convexity

section

variable {X : Type*} [TopologicalSpace X]

private abbrev zeroAug (X : Type*) [TopologicalSpace X] : ConcreteChain 𝕜 X 0 →ₗ[𝕜] 𝕜 :=
  Finsupp.lsum 𝕜 (fun _ ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜))

private lemma path_boundary (x : X) (s : C(StdSimplex ℝ (Fin 1), X)) (r : 𝕜)
    (γ : Path x (s (.single 0))) :
    concreteBoundary 𝕜 X 0 (Finsupp.single (pathToSimplex γ) r) =
      Finsupp.single s r - Finsupp.single (constSimplex 0 x) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 x := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private lemma fill_sub_aug [PathConnectedSpace X] (x : X) (z : ConcreteChain 𝕜 X 0) :
    z - Finsupp.single (constSimplex 0 x) (zeroAug X z) ∈
      LinearMap.range (concreteBoundary 𝕜 X 0) := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ ?_) fun s r ↦ ?_
  · rw [map_add, Finsupp.single_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  · simp only [zeroAug, Finsupp.lsum_single, LinearMap.id_apply]
    obtain ⟨γ⟩ := PathConnectedSpace.joined x (s (.single 0))
    exact ⟨_, path_boundary x s r γ⟩

end

theorem sing_acyclic [ContractibleSpace X] : (sing X).Acyclic := by
  intro n z hz hc
  have h : proj X n z ∈ LinearMap.range (concreteBoundary 𝕜 X n) := by
    cases n with
    | zero =>
      have he := aug_inc X 0 (proj X 0 z)
      rw [ite_eq_left rfl, incl_proj X 0 hz] at he
      have ha : zeroAug X (proj X 0 z) = 0 := he.symm.trans hc.2
      obtain ⟨x⟩ := (inferInstance : Nonempty X)
      simpa only [ha, Finsupp.single_zero, sub_zero] using fill_sub_aug x (proj X 0 z)
    | succ n =>
      have he := d_incl X n (proj X (n + 1) z)
      rw [incl_proj X _ hz, hc.1] at he
      have : Subsingleton (SingularHomology 𝕜 X (n + 1)) :=
        contractible_singularHomology_subsingleton 𝕜 (Nat.succ_pos n)
      apply concrete_boundary_exists
      rw [← proj_incl X n (concreteBoundary 𝕜 X n (proj X (n + 1) z)),
        ← he, map_zero]
  obtain ⟨y, hy⟩ := h
  exact ⟨incl X _ y, incl_mem X _ y, by rw [d_incl, hy, incl_proj X n hz]⟩

end TopologyByExample.CWComplexes.Hopf
