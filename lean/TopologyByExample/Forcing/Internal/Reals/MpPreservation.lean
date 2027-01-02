/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Mp
public import TopologyByExample.Forcing.Internal.Reals.PreserveSubsets

/-!
# Keeping Menger counterexamples in extensions with the same reals

For an old subspace or product, a new sequence of basic open covers would be a new subset
of a countable set. The selections are functions from ω to ω. Consequently the Menger tests
are absolute for cylinders between models with the same reals. In the presence of
countable choice for sets of reals, any old pair witnessing a failure of productivity
still witnesses it, even if the extension has new sets of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
variable {X Y : ZFSet.{u}}

/-- A fixed subspace passes the same Menger tests in the two models. -/
theorem Menger.sameReals_iff (h : SameReals M N) : Menger N X ↔ Menger M X := by
  have hc := isCountableIn_prod (M := M) omega_mem rndBinSeqs_mem
    isCountableIn_omega isCountableIn_rndBinSeqs
  unfold Menger
  rw [powersetIn_eq_of_sameReals h (prod_mem omega_mem rndBinSeqs_mem) hc, h.funs]

/-- Menger selection on a fixed product of two subspaces is absolute as well. -/
theorem MengerProduct.sameReals_iff (h : SameReals M N) :
    MengerProduct N X Y ↔ MengerProduct M X Y := by
  have hp := prod_mem (M := M) rndBinSeqs_mem rndBinSeqs_mem
  have hc := isCountableIn_prod omega_mem hp isCountableIn_omega
    (isCountableIn_prod rndBinSeqs_mem rndBinSeqs_mem
      isCountableIn_rndBinSeqs isCountableIn_rndBinSeqs)
  unfold MengerProduct
  rw [powersetIn_eq_of_sameReals h (prod_mem omega_mem hp) hc, h.funs]

namespace Mp

/-- A concrete pair of Menger subspaces whose product fails to be Menger inside `M`. -/
structure Counterexample (M : Set ZFSet.{u}) [TransitiveZF M] (X Y : ZFSet.{u}) : Prop where
  /-- The first factor belongs to the model. -/
  left : X ∈ powersetIn M (cantorRealsIn M)
  /-- The second factor belongs to the model. -/
  right : Y ∈ powersetIn M (cantorRealsIn M)
  /-- The first factor is Menger. -/
  menger_left : Menger M X
  /-- The second factor is Menger. -/
  menger_right : Menger M Y
  /-- Their product is not Menger. -/
  not_product : ¬ MengerProduct M X Y

/-- Failure of productivity is witnessed by two sets of reals in the model. -/
theorem not_iff_cylinders : ¬ MpCylinders M ↔ ∃ X Y, Counterexample M X Y := by
  constructor
  · unfold MpCylinders
    intro hn
    push Not at hn
    obtain ⟨X, hX, Y, hY, hx, hy, hxy⟩ := hn
    exact ⟨X, Y, hX, hY, hx, hy, hxy⟩
  · rintro ⟨X, Y, h⟩ hp
    exact h.not_product (hp X h.left Y h.right h.menger_left h.menger_right)

theorem not_iff {M : Set ZFSet.{u}} [ModelOf RealChoiceIn M] :
    ¬ Mp M ↔ ∃ X Y, Counterexample M X Y :=
  (not_congr iff_cylinders).trans not_iff_cylinders

/-- The very same two sets still refute productivity in the extension. -/
theorem Counterexample.sameReals (c : Counterexample M X Y) (h : SameReals M N) :
    Counterexample N X Y := by
  have up {A : ZFSet.{u}} (ha : A ∈ powersetIn M (cantorRealsIn M)) :
      A ∈ powersetIn N (cantorRealsIn N) := by
    obtain ⟨hA, hs⟩ := (mem_powersetIn cantorRealsIn_mem).mp ha
    rw [cantor_eq h]
    exact (mem_powersetIn (h.subset cantorRealsIn_mem)).mpr ⟨h.subset hA, hs⟩
  exact ⟨up c.left, up c.right, (Menger.sameReals_iff h).mpr c.menger_left,
    (Menger.sameReals_iff h).mpr c.menger_right,
    mt (MengerProduct.sameReals_iff h).mp c.not_product⟩

/-- If both factors belong to the ground, the same counterexample already existed there. -/
theorem Counterexample.of_sameReals (c : Counterexample N X Y) (h : SameReals M N)
    (hX : X ∈ M) (hY : Y ∈ M) : Counterexample M X Y := by
  have down {A : ZFSet.{u}} (ha : A ∈ powersetIn N (cantorRealsIn N)) (hA : A ∈ M) :
      A ∈ powersetIn M (cantorRealsIn M) := by
    have hs := ((mem_powersetIn cantorRealsIn_mem).mp ha).2
    rw [cantor_eq h] at hs
    exact (mem_powersetIn cantorRealsIn_mem).mpr ⟨hA, hs⟩
  exact ⟨down c.left hX, down c.right hY, (Menger.sameReals_iff h).mp c.menger_left,
    (Menger.sameReals_iff h).mp c.menger_right,
    mt (MengerProduct.sameReals_iff h).mpr c.not_product⟩

/-- For the cylinder tests, an old counterexample always persists. -/
theorem not_cylinders_of_sameReals (h : SameReals M N) (hn : ¬ MpCylinders M) :
    ¬ MpCylinders N :=
  let ⟨X, Y, c⟩ := not_iff_cylinders.mp hn
  not_iff_cylinders.mpr ⟨X, Y, c.sameReals h⟩

/-- The cylinder version is absolute if no sets of reals are added. -/
theorem cylinders_iff (h : SameRealSets M N) : MpCylinders N ↔ MpCylinders M := by
  unfold MpCylinders
  simp only [h.cantor, Menger.sameReals_iff h.toSameReals,
    MengerProduct.sameReals_iff h.toSameReals]

section

variable {M N : Set ZFSet.{u}} [ModelOf RealChoiceIn M] [ModelOf RealChoiceIn N]

/-- Any counterexample to previously true productivity needs at least one new factor. -/
theorem Counterexample.new_factor (c : Counterexample N X Y) (h : SameReals M N) (hp : Mp M) :
    X ∉ M ∨ Y ∉ M :=
  or_iff_not_imp_left.mpr fun hx hy ↦ not_iff.mpr ⟨_, _, c.of_sameReals h (not_not.mp hx) hy⟩ hp

/-- The open-cover statement needs the comparison with cylinders in both models. -/
theorem not_of_sameReals (h : SameReals M N) (hn : ¬ Mp M) : ¬ Mp N :=
  let ⟨X, Y, c⟩ := not_iff.mp hn
  not_iff.mpr ⟨X, Y, c.sameReals h⟩

theorem of_sameReals (h : SameReals M N) (hp : Mp N) : Mp M :=
  by_contra fun hn ↦ not_of_sameReals h hn hp

end

end Mp

end TopologyByExample.Forcing.Internal
