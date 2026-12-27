/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AcyclicProduct
public import TopologyByExample.Theorems.CellLike.BasedValues
public import TopologyByExample.Theorems.CellLike.Horn
public import TopologyByExample.Theorems.CellLike.CellSphere

/-!
# Acyclicity of products and their relative horns

A homotopy retraction preserves the reduced lifting property.
Acyclicity passes to a nonempty subcomplex if the relative
cohomology vanishes. Apply both facts to the products used
in the suspension argument.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {e : X ⟶ Y} {r : Y ⟶ X}

theorem ScalarZero.retract (hy : ScalarZero Y)
    (he : ∀ x, act e (act r x) = x) : ScalarZero X := by
  constructor
  · intro h
    exact hy.nonzero (by rw [← act_one r, h, map_zero])
  intro x hx
  rw [← he x]
  rcases hy.scalar (pure_act r hx) with h | h
  · left; rw [h, map_zero]
  · right; rw [h, act_one]

theorem Resolves.retract (hy : Resolves Y) (he : ∀ x, act e (act r x) = x) :
    Resolves X := by
  intro D hd i A ha hk
  obtain ⟨B, hb, h⟩ := hy D hd i (A.pull r)
    (fun x ↦ by rw [A.pull_val, ha x, map_zero]) (fun n x ↦ by rw [A.pull_val, hk, map_zero])
  refine ⟨B.pull e, fun x ↦ by rw [B.pull_val, hb x, map_zero], fun n x ↦ ?_⟩
  rw [B.pull_val, h, A.pull_val, he]

theorem Acyclic.retract (hy : Acyclic Y) (he : ∀ x, act e (act r x) = x) :
    Acyclic X := by
  refine ⟨⟨hy.point.some ≫ r⟩, hy.scalar.retract he, ?_⟩
  rw [positiveAcyclic_iff]
  intro n a ha _
  rw [← he (cl a), hy.zero (pure_act r ha.on_cl) (Nat.succ_pos _), map_zero]

theorem Acyclic.simplex (hx : Acyclic X) (p : ℕ) : Acyclic (Simplex p ⊗ X) := by
  apply hx.retract (e := snd _ _) (r := along (0 : Fin (p + 1)) X)
  intro x
  have he := act_homotopy (Cell.sweep p X) x
  rw [← act_comp, ← Cell.sweep_zero, he, Cell.sweep_one, act_id]

theorem Acyclic.relative (hy : Acyclic Y) {A : Y.Subcomplex}
    (z : Simplex 0 ⟶ (A : SSet.{0})) (h : ∀ a, Rel A a → d a = 0 →
      ∃ u, Rel A u ∧ d u = a) : Acyclic A := by
  have surj {n : ℕ} {x : H A} (hx : Pure n x.val) :
      ∃ y : H Y, Pure n y.val ∧ act A.ι y = x := by
    obtain ⟨b, hb, he⟩ := (Normal.from_class hx).extend A.ι
    obtain ⟨u, hu, hd⟩ := h (d b) (by unfold Rel; rw [← d_pull, he, x.d_val]) (d_d _)
    have hc : d (b + part n u) = 0 := by
      rw [map_add, ← part_d, hd, hb.diff.pure.part_eq, twice_zero]
    refine ⟨_, (hb.pure.add (pure_part n u)).on_cl, ?_⟩
    rw [act_cl A.ι hc, map_add, he, ← part_pull, show pull A.ι u = 0 from hu, map_zero,
      add_zero, H.cl_val_eq]
  refine ⟨⟨z⟩, ⟨H.one_ne_zero (SSet.yonedaEquiv z), ?_⟩, ?_⟩
  · intro x hx
    obtain ⟨y, hn, rfl⟩ := surj hx
    rcases hy.scalar.scalar hn with e | e
    · left; rw [e, map_zero]
    · right; rw [e, act_one]
  · rw [positiveAcyclic_iff]
    intro n a ha _
    obtain ⟨y, hn, he⟩ := surj ha.on_cl
    rw [← he, hy.zero hn (Nat.succ_pos _), map_zero]

end TopologyByExample.CellLike
