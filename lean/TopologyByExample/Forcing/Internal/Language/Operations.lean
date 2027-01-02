/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Sequences
public import TopologyByExample.Forcing.Logic.Operations

/-!
# Evaluation rules for internal families and sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem subsets : Subsets (view M) X Y f ↔ (view M).Maps X (power Y) f := by
  unfold Subsets
  simp only [power_iff, exists_eq_left]

theorem all_subsets {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ f, (view M).Maps X (power Y) f → (P f ↔ Q f.val)) :
    (∀ f, Subsets (view M) X Y f → P f) ↔
      ∀ f ∈ funsIn M X.val (powersetIn M Y.val), Q f :=
  all_in (funsIn_mem X.property (power Y).property) (fun _ ↦ subsets.trans fun_iff)
    fun f hf ↦ h f (subsets.mp hf)

theorem ex_subsets {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ f, (view M).Maps X (power Y) f → (P f ↔ Q f.val)) :
    (∃ f, Subsets (view M) X Y f ∧ P f) ↔
      ∃ f ∈ funsIn M X.val (powersetIn M Y.val), Q f :=
  ex_in (funsIn_mem X.property (power Y).property) (fun _ ↦ subsets.trans fun_iff)
    fun f hf ↦ h f (subsets.mp hf)

/-- Relative complement computed in the model. -/
abbrev difference (X Y : Obj M) : Obj M := ⟨X.val \ Y.val, sdiff_mem X.property Y.property⟩

/-- Intersection computed in the model. -/
abbrev intersection (X Y : Obj M) : Obj M := ⟨X.val ∩ Y.val, inter_mem X.property Y.property⟩

theorem ext (h : ∀ x : Obj M, x ∈ A ↔ x ∈ B) : A = B := by
  refine Subtype.ext (ZFSet.ext fun y ↦ ?_)
  exact ⟨fun hy ↦ (h ⟨_, trans A.property hy⟩).mp hy,
    fun hy ↦ (h ⟨_, trans B.property hy⟩).mpr hy⟩

theorem difference_iff : Difference (view M) X Y D ↔ D = difference X Y :=
  ⟨fun h ↦ ext fun x ↦ (h x).trans ZFSet.mem_sdiff.symm, by
    rintro rfl
    exact fun _ ↦ ZFSet.mem_sdiff⟩

theorem intersection_iff : Intersection (view M) X Y D ↔ D = intersection X Y :=
  ⟨fun h ↦ ext fun x ↦ (h x).trans ZFSet.mem_inter.symm, by
    rintro rfl
    exact fun _ ↦ ZFSet.mem_inter⟩

theorem finiteDifference :
    FiniteDifference (view M) (omega M) X Y ↔ IsFiniteIn M (X.val \ Y.val) := by
  unfold FiniteDifference
  simp only [difference_iff, exists_eq_left]
  exact finite

theorem finiteIntersection :
    FiniteIntersection (view M) (omega M) X Y ↔ IsFiniteIn M (X.val ∩ Y.val) := by
  unfold FiniteIntersection
  simp only [intersection_iff, exists_eq_left]
  exact finite

end TopologyByExample.Forcing.Language
