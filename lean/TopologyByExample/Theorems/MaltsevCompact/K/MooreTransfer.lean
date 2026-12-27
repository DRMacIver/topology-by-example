/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreFourier
public import TopologyByExample.Theorems.MaltsevCompact.K.Copies
public import TopologyByExample.Theorems.MaltsevCompact.K.MooreDescent

/-!
# Adding the seven rotated bundles

The sum of pullbacks over rotations by seventh roots has class
seven times the input. It carries a permutation symmetry at each
radius and acts diagonally by a common projector on either end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

variable {G : Type} [Group G] {X : Base G} {V : Rep G}

/-- Rotate the Moore space, leaving the first parameter fixed. -/
def turn (X : Base G) (z : Circle) : Base.Map (X.prod (base G)) (X.prod (base G)) :=
  ⟨fun p ↦ (p.1,rotate z p.2),
    continuous_fst.prodMk (continuous_rotate.comp (continuous_const.prodMk continuous_snd)),
    fun _ _ ↦ rfl⟩

theorem turn_one (X : Base G) : turn X 1 = Base.ident _ :=
  Base.Map.ext fun p ↦ Prod.ext rfl (rotate_one p.2)

theorem turn_k (E : Bundle (X.prod (base G))) (z : Circle) : k (E.pull (turn X z)) = k E := by
  have h : Continuous fun p : Circle × (X.prod (base G)) ↦ turn X p.1 p.2 :=
    continuous_snd.fst.prodMk (continuous_rotate.comp (continuous_fst.prodMk continuous_snd.snd))
  have e := (E.family_iso (turn X) h z 1).eq
  rw [turn_one] at e
  exact e

/-- The block projector over all seven rotations. -/
def transfer (E : Bundle (X.prod (base G))) : Projector (X.prod (base G)) (E.V.copies D) :=
  Projector.block fun d ↦ Projector.ofBundle (E.pull (turn X (phase d)))

variable (E : Bundle (X.prod (base G)))

theorem transfer_k : k (transfer E).bundle = 7 • k E := by
  rw [transfer, Projector.block_k]
  refine (Finset.sum_congr rfl fun d _ ↦ turn_k E (phase d)).trans ?_
  simp [D,Cyc,ZMod.card]

theorem transfer_apply (x : X) (r : I) (z : Circle) (v : D → E.V) (d : D) :
    (transfer E).p (x, point r z) v d = E.p (x, point r (phase d * z)) (v d) := by
  change E.p (x, rotate (phase d) (point r z)) (v d) = _
  rw [rotate_point]

theorem transfer_zero (x : X) (z : Circle) (v : D → E.V) :
    (transfer E).p (x, point 0 z) v = E.p (x,bottom) ∘ v := by
  funext d
  rw [transfer_apply,zero _ 1]
  rfl

theorem transfer_top (x : X) (z : Circle) (v : D → E.V) :
    (transfer E).p (x, point 1 z) v = E.p (x,point 1 z) ∘ v := by
  funext d
  rw [transfer_apply,top]
  rfl

theorem transfer_shift (x : X) (r : I) (z : Circle) (d : D) (v : D → E.V) :
    (transfer E).p (x, point r (phase d * z)) (shift d v) =
      shift d ((transfer E).p (x, point r z) v) := by
  funext e
  rw [transfer_apply]
  change E.p _ (v (e * d)) = (transfer E).p (x, point r z) v (e * d)
  rw [transfer_apply,map_mul,mul_assoc]

end Moore

end TopologyByExample.MaltsevCompact.K
