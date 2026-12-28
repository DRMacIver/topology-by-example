/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSigned
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic

/-!
# Signed local cochains on ordered tuples

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Cochains of all degrees. -/
abbrev Raw (X : Type) := List X → F

variable {X Y Z : Type}

/-- All entries lie in a given set. -/
def Inside (U : Set X) (l : List X) := ∀ x ∈ l, x ∈ U

/-- Restrict a list beginning with x. -/
theorem inside_cons {U : Set X} {x : X} {l : List X} :
    Inside U (x :: l) ↔ x ∈ U ∧ Inside U l := by simp [Inside]

/-- Local vanishing on tuples of all lengths. -/
def Vanish (a : Raw X) (U : Set X) := ∀ l, Inside U l → a l = 0

/-- Restrict a vanishing cochain. -/
theorem Vanish.mono {a : Raw X} {U V : Set X} (h : Vanish a U) (e : V ⊆ U) : Vanish a V :=
  fun l hl ↦ h l (fun x hx ↦ e (hl x hx))

/-- The alternating face sum. -/
def diff (a : Raw X) : Raw X
  | [] => 0
  | x :: l => a l - diff (fun w ↦ a (x :: w)) l

/-- Linearity. -/
theorem diff_sub (a b : Raw X) : diff (a - b) = diff a - diff b := by
  funext l
  induction l generalizing a b with
  | nil => simp [diff]
  | cons x l ih =>
    erw [diff, ih (fun w ↦ a (x :: w)) (fun w ↦ b (x :: w))]
    simp only [Pi.sub_apply, diff]
    abel

/-- Consecutive alternating face sums cancel. -/
theorem diff_diff (a : Raw X) : diff (diff a) = 0 := by
  funext l
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    have e : (fun w ↦ diff a (x :: w)) = a - diff (fun w ↦ a (x :: w)) := by
      funext w; rw [diff]; rfl
    rw [diff,e,diff_sub,Pi.sub_apply,ih]
    simp

/-- Pullback of raw cochains. -/
def back (f : X → Y) (a : Raw Y) : Raw X := fun l ↦ a (l.map f)

/-- Pullback and alternating deletion commute. -/
theorem diff_back (f : X → Y) (a : Raw Y) : diff (back f a) = back f (diff a) := by
  funext l
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    rw [diff]
    change a (l.map f) - diff (back f (fun w ↦ a (f x :: w))) l = diff a (f x :: l.map f)
    rw [ih,diff]
    rfl

/-- Vanishing is preserved by deletion. -/
theorem Vanish.diff {a : Raw X} {U : Set X} (ha : Vanish a U) : Vanish (GapProduct.diff a) U := by
  intro l hl
  induction l generalizing a with
  | nil => rfl
  | cons x l ih =>
    obtain ⟨hx,hl⟩ := inside_cons.mp hl
    rw [GapProduct.diff, ha _ hl, ih (fun w hw ↦ ha _ (inside_cons.mpr ⟨hx,hw⟩)) hl, sub_zero]

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The subgroup invisible near the diagonal. -/
def small (X : Type) [TopologicalSpace X] : AddSubgroup (Raw X) where
  carrier := {a | ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, Vanish a U}
  zero_mem' := fun _ ↦ Eventually.of_forall fun _ _ _ ↦ rfl
  add_mem' := by
    intro a b ha hb p
    filter_upwards [ha p,hb p] with U hu hv l hl
    rw [Pi.add_apply,hu _ hl,hv _ hl,add_zero]
  neg_mem' := by
    intro a ha p
    filter_upwards [ha p] with U hu l hl
    rw [Pi.neg_apply,hu _ hl,neg_zero]

/-- Local cochains modulo agreement on small tuples. -/
abbrev Q (X : Type) [TopologicalSpace X] := Raw X ⧸ small X

/-- Pass to germs. -/
def germ : Raw X →+ Q X := QuotientAddGroup.mk' _

/-- Every germ has a representative. -/
theorem rep (a : Q X) : ∃ b, germ b = a := QuotientAddGroup.mk'_surjective _ a

/-- Local zero testing. -/
theorem germ_zero {a : Raw X} :
    germ a = 0 ↔ ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, Vanish a U :=
  QuotientAddGroup.eq_zero_iff _

/-- Equality is agreement on small tuples. -/
theorem agree {a b : Raw X} : germ a = germ b ↔
    ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, ∀ l, Inside U l → a l = b l := by
  rw [← sub_eq_zero,← map_sub,germ_zero]
  simp only [Vanish,Pi.sub_apply,sub_eq_zero]

/-- Descend an additive operation to germs. -/
def descend (f : Raw X → Raw Y) (hs : ∀ a b, f (a - b) = f a - f b)
    (h : ∀ a ∈ small X, f a ∈ small Y) : Q X →+ Q Y :=
  QuotientAddGroup.lift (small X) (germ.comp (AddMonoidHom.mk' f (by
    intro a b
    have e := hs (a + b) b
    rw [add_sub_cancel_right] at e
    exact (sub_eq_iff_eq_add.mp e.symm)))) fun a ha ↦ germ_zero.mpr (h a ha)

/-- The coboundary on germs. -/
def D : Q X →+ Q X := descend diff diff_sub fun _ ha p ↦ (ha p).mono fun _ h ↦ h.diff

/-- Coboundary of a representative. -/
theorem D_germ (a : Raw X) : D (germ a) = germ (diff a) := rfl

/-- Coboundaries are closed. -/
@[simp] theorem DD (a : Q X) : D (D a) = 0 := by
  obtain ⟨a,rfl⟩ := rep a
  rw [D_germ,D_germ,diff_diff,map_zero]

/-- Pull back along a continuous map. -/
def P {f : X → Y} (hf : Continuous f) : Q Y →+ Q X :=
  descend (back f) (fun _ _ ↦ rfl) fun a ha p ↦ by
    obtain ⟨U,hu,he⟩ := (ha (f p)).exists_mem_of_smallSets
    filter_upwards [eventually_smallSets_subset.mpr (hf.continuousAt hu)] with V hv l hl
    refine he _ ?_
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    exact hv (hl _ hx)

/-- Pullback on representatives. -/
theorem P_germ {f : X → Y} (hf : Continuous f) (a : Raw Y) :
    P hf (germ a) = germ (back f a) := rfl

/-- Naturality of coboundary. -/
theorem DP {f : X → Y} (hf : Continuous f) (a : Q Y) : D (P hf a) = P hf (D a) := by
  obtain ⟨a,rfl⟩ := rep a
  rw [P_germ,D_germ,diff_back,D_germ,P_germ]

/-- Composition of pullbacks. -/
theorem PP {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g) (a : Q Z) :
    P hf (P hg a) = P (hg.comp hf) a := by
  obtain ⟨a,rfl⟩ := rep a
  rw [P_germ,P_germ,P_germ]
  exact congrArg germ (funext fun l ↦ by simp [back]) 

/-- Pullback by the identity. -/
@[simp] theorem P_id (a : Q X) : P continuous_id a = a := by
  obtain ⟨a,rfl⟩ := rep a
  rw [P_germ]
  exact congrArg germ (funext fun l ↦ by simp [back])

end TopologyByExample.OpenProblems.Resolved.GapProduct
