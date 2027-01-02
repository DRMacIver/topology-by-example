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

abbrev value (hf : (view M).Maps X Y f) (hn : n ∈ X) : Obj M :=
  ⟨apply f.val n.val, trans Y.property (apply_mem_codomain (maps.mp hf) hn)⟩

theorem value_mem (hf : (view M).Maps X Y f) (hn : n ∈ X) :
    value hf hn ∈ Y := apply_mem_codomain (maps.mp hf) hn

theorem at_iff (hf : (view M).Maps X Y f) (hn : n ∈ X) {P : Obj M → Prop} :
    At (view M) f n P ↔ P (value hf hn) := by
  constructor
  · rintro ⟨y, hy, hp⟩
    have e : value hf hn = y := Subtype.ext
      (apply_eq_of_mem (isFunction_of_isFunc (maps.mp hf)) (edge_iff.mp hy))
    exact e.symm ▸ hp
  exact fun h ↦ ⟨value hf hn, edge_iff.mpr (pair_apply_mem_of_isFunc (maps.mp hf) hn), h⟩

abbrev difference (X Y : Obj M) : Obj M := ⟨X.val \ Y.val, sdiff_mem X.property Y.property⟩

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

theorem finitePart : FinitePart (view M) (omega M) X D ↔ D.val ∈ finSubsetsIn M X.val :=
  (and_congr included finite).trans ((mem_finSubsetsIn X.property).trans
    (and_iff_right D.property)).symm

theorem ex_finite {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ D, FinitePart (view M) (omega M) X D → (P D ↔ Q D.val)) :
    (∃ D, FinitePart (view M) (omega M) X D ∧ P D) ↔ ∃ D ∈ finSubsetsIn M X.val, Q D :=
  ex_in (finSubsetsIn_mem X.property) (fun _ ↦ finitePart) h

theorem nonempty : (∃ x, x ∈ X) ↔ X.val ≠ ∅ := by
  constructor
  · rintro ⟨x, hx⟩ he
    exact ZFSet.notMem_empty _ (he ▸ mem.mp hx)
  intro h
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left h
  exact ⟨⟨_, trans X.property hx⟩, hx⟩

end TopologyByExample.Forcing.Language
