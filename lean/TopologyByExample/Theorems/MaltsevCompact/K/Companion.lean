/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Polynomial

/-!
# One step in companion linearization

Add a copy of the source with one twist. The new second recurrence
forces its sequence to be the original sequence shifted by one. The
first recurrence may therefore read all positive times a step earlier,
reducing the degree by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Poly

variable (T : Poly χ E F)

/-- Reconstruct the original input from an input and its successor. -/
def unpack {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] :
    (ℕ → V × V) →ₗ[ℂ] (ℕ → V) where
  toFun u
    | 0 => (u 0).1
    | i + 1 => (u i).2
  map_add' _ _ := funext fun i ↦ by cases i <;> rfl
  map_smul' _ _ := funext fun i ↦ by cases i <;> rfl

theorem unpack_zero (u : ℕ → E.V × E.V) : unpack u 0 = (u 0).1 := rfl

theorem unpack_succ (u : ℕ → E.V × E.V) (i : ℕ) : unpack u (i + 1) = (u i).2 := rfl

theorem unpack_fixed (x : X) (u : ℕ → E.V × E.V)
    (h : ∀ i, (E.add (E.twist χ)).p x (u i) = u i) :
    ∀ i, E.p x (unpack u i) = unpack u i
  | 0 => Bundle.left (h 0)
  | i + 1 => Bundle.right (h i)

/-- Companion polynomial of one lower degree. -/
def step : Poly χ (E.add (E.twist χ)) (F.add (E.twist χ)) where
  a x := {
    toFun := fun u ↦ (T.a x (unpack u), (u 0).2 - (u 1).1)
    map_add' := by
      intro u v
      refine Prod.ext ((congrArg (T.a x) (map_add unpack u v)).trans (map_add _ _ _)) ?_
      exact add_sub_add_comm _ _ _ _
    map_smul' := by
      intro c v
      refine Prod.ext ((congrArg (T.a x) (map_smul unpack c v)).trans (map_smul _ _ _)) ?_
      exact (smul_sub _ _ _).symm }
  cont := by
    have h : Continuous (unpack (V := E.V)) := continuous_pi fun i ↦ by
      cases i with
      | zero => exact (continuous_apply 0).fst
      | succ j => exact (continuous_apply j).snd
    exact (T.cont.comp (continuous_fst.prodMk (h.comp continuous_snd))).prodMk
      (((continuous_apply 0).comp continuous_snd).snd.sub
        ((continuous_apply 1).comp continuous_snd).fst)
  maps x u h := Prod.ext (T.maps _ _ (unpack_fixed x u h))
    ((map_sub (E.p x) _ _).trans
      (congrArg₂ (· - ·) (Bundle.right (h 0)) (Bundle.left (h 1))))
  equiv g x u h := by
    let v := fun i ↦ (χ g : ℂ) ^ i • (E.add (E.twist χ)).V.act g (u i)
    have e : unpack v = fun i ↦ (χ g : ℂ) ^ i • E.V.act g (unpack u i) := by
      funext i
      cases i with
      | zero => rfl
      | succ i =>
        change (χ g : ℂ) ^ i • (χ g : ℂ) • E.V.act g (u i).2 =
          (χ g : ℂ) ^ (i+1) • E.V.act g (u i).2
        rw [pow_succ, mul_smul]
    refine Prod.ext ((congrArg (T.a (X.act g x)) e).trans
      (T.equiv _ _ _ (unpack_fixed x u h))) ?_
    change (χ g : ℂ) ^ 0 • (χ g : ℂ) • E.V.act g (u 0).2 -
      (χ g : ℂ) ^ 1 • E.V.act g (u 1).1 = (χ g : ℂ) • E.V.act g ((u 0).2 - (u 1).1)
    rw [pow_zero, one_smul, pow_one, map_sub, smul_sub]

theorem step_apply (x : X) (u : ℕ → E.V × E.V) :
    T.step.a x u = (T.a x (unpack u), (u 0).2 - (u 1).1) := rfl

theorem step_degree {d : ℕ} (h : T.Degree (d + 2)) : T.step.Degree (d + 1) := by
  intro x u v e
  change (T.a x (unpack u), (u 0).2 - (u 1).1) =
    (T.a x (unpack v), (v 0).2 - (v 1).1)
  refine Prod.ext (h x _ _ ?_) (congrArg₂ (· - ·)
    (congrArg Prod.snd (e 0 (by omega))) (congrArg Prod.fst (e 1 (by omega))))
  rintro (_|i) hi
  · exact congrArg Prod.fst (e _ (by omega))
  · exact congrArg Prod.snd (e i (by omega))

end Poly

end TopologyByExample.MaltsevCompact.K
