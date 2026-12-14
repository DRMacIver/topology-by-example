/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfMorphism
public import TopologyByExample.Theorems.CWHopfTotal
public import TopologyByExample.Theorems.CWHopfSplit

/-!
# Projection onto representative cycles in total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- A graded deformation retraction onto a complex with zero differential. -/
structure Retraction (A : Chains) where
  /-- Projection. -/
  R : Morphism A A
  /-- The image consists of cycles. -/
  closed : ∀ x, A.d (R.app x) = 0
  /-- Homotopy operator. -/
  h : V A.B →ₗ[𝕜] V A.B
  /-- The operator raises degree by one. -/
  hg : ∀ {n x}, x ∈ G A.g n → h x ∈ G A.g (n + 1)
  /-- The projection is chain homotopic to the identity. -/
  dh : ∀ x, A.d (h x) + h (A.d x) = x - R.app x

namespace Split

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Totalize a family of homogeneous maps. -/
def total {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) : V (SX X) →ₗ[𝕜] Y :=
  extend fun z ↦ f z.1 (e z.2)

theorem total_incl {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) (n) (c) :
    total f (incl X n c) = f n c := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, total, extend_e]

/-- Projection in all degrees. -/
def P := total (X := X) fun n ↦ (incl X n).comp ((s.i n).comp (s.p n))

/-- Chain homotopy in all degrees. -/
def H := total (X := X) fun n ↦ (incl X (n + 1)).comp (s.h n)

theorem P_incl (n) (c) : s.P (incl X n c) = incl X n (s.i n (s.p n c)) :=
  total_incl _ _ _

theorem H_incl (n) (c) : s.H (incl X n c) = incl X (n + 1) (s.h n c) :=
  total_incl _ _ _

theorem closed (x) : (sing X).d (s.P x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl]
    · exact (sing X).d_zero (incl_mem X 0 _)
    rw [d_incl, s.di, map_zero]

theorem kills (x) : s.P ((sing X).d x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero]
    rw [d_incl, P_incl, s.pd, map_zero, map_zero]

theorem identity_h (x) :
    (sing X).d (s.H x) + s.H ((sing X).d x) = x - s.P x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl, H_incl, d_incl]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, s.dh_zero, map_sub]
    rw [d_incl, H_incl, ← map_add, s.dh, map_sub]

theorem aug_P (x) : aug (sing X).g (s.P x) = aug (sing X).g x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e]
    cases n with
    | zero =>
      have he := congrArg (aug (sing X).g) (s.identity_h (incl X 0 (e t)))
      rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, (sing X).ad, map_sub] at he
      exact (sub_eq_zero.mp he.symm).symm
    | succ n =>
      rw [P_incl, (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n),
        (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n)]

/-- The splitting in homogeneous degrees gives a retraction of the total complex. -/
def retraction : Retraction (sing X) where
  R := {
    app := s.P
    d := fun x ↦ (s.closed x).trans (s.kills x).symm
    g := by
      intro n x hx
      rw [← incl_proj X n hx, P_incl]
      exact incl_mem X _ _
    a := s.aug_P }
  closed := s.closed
  h := s.H
  hg := by
    intro n x hx
    rw [← incl_proj X n hx, H_incl]
    exact incl_mem X _ _
  dh := s.identity_h

theorem retraction_incl (n) (c) :
    s.retraction.R.app (incl X n c) = incl X n (s.i n (s.p n c)) :=
  s.P_incl n c

end Split

end TopologyByExample.CWComplexes.Hopf
