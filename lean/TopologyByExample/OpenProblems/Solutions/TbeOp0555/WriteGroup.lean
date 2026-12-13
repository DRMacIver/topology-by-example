/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.ReadGroup

/-!
# Coding an arbitrary topological group

Use the group multiplication graph and an index for each open set. At points
outside that open set the index specifies the entire space as a neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X : ZFSet.{0}}

private theorem product_code [Group G] (l : G ≃ X) :
    ∃ P, Represents l (l 1).val P := by
  let P := ZFSet.range fun p : G × G ↦
    ZFSet.pair (l p.1).val (ZFSet.pair (l p.2).val (l (p.1 * p.2)).val)
  refine ⟨P, rfl, ?_⟩
  intro x y z
  rw [Trip, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨a, b⟩, he⟩
    obtain ⟨ha, hb, hz⟩ := (show (l a).val = (l x).val ∧ (l b).val = (l y).val ∧
        (l (a * b)).val = (l z).val from by simpa only [ZFSet.pair_inj] using he)
    rw [← label_inj l ha, ← label_inj l hb]
    exact label_inj l hz
  · rintro rfl
    exact ⟨(x, y), rfl⟩

variable [TopologicalSpace G]

private theorem basis_code (l : G ≃ X) : ∃ U R, BasisData X U R ∧ Presents l U R := by
  classical
  let get (a : ZFSet.{0}) : Set G := {y | (l y).val ∈ a}
  let U := ZFSet.sep (fun a ↦ IsOpen (get a)) X.powerset
  let R := ZFSet.sep (fun p ↦ ∃ a x y, p = ZFSet.pair a (ZFSet.pair x y) ∧ (x ∈ a → y ∈ a))
    (U.prod (X.prod X))
  have mem (a x y : ZFSet.{0}) (ha : a ∈ U) (hx : x ∈ X) (hy : y ∈ X) :
      Trip R a x y ↔ (x ∈ a → y ∈ a) := by
    rw [Trip, ZFSet.mem_sep]
    simp only [ZFSet.pair_mem_prod, ha, hx, hy, ZFSet.pair_inj]
    simp
  have code (A : Set G) (hA : IsOpen A) : ∃ a ∈ U, get a = A := by
    let a := ZFSet.range fun x : A ↦ (l x).val
    have he : get a = A := by
      ext x
      change (l x).val ∈ a ↔ _
      rw [ZFSet.mem_range]
      exact ⟨fun ⟨y, hy⟩ ↦ label_inj l hy ▸ y.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr ?_, he.symm ▸ hA⟩, he⟩
    intro z hz
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
    exact (l x).property
  have cyc (a) (ha : a ∈ U) (x : G) :
      IsOpen (patch l R a x) ∧ x ∈ patch l R a x := by
    refine ⟨?_, (mem a _ _ ha (l x).property (l x).property).mpr id⟩
    by_cases h : (l x).val ∈ a
    · have eq : patch l R a x = get a := Set.ext fun y ↦ by
        rw [patch, mem_ofPred_eq, mem _ _ _ ha (l x).property (l y).property]
        exact ⟨fun f ↦ f h, fun hy _ ↦ hy⟩
      rw [eq]
      exact (ZFSet.mem_sep.mp ha).2
    · have eq : patch l R a x = univ := eq_univ_of_forall fun y ↦
        (mem _ _ _ ha (l x).property (l y).property).mpr fun hx ↦ (h hx).elim
      rw [eq]
      exact isOpen_univ
  have inside (x : G) (A : Set G) (hA : IsOpen A) (hx : x ∈ A) :
      ∃ a ∈ U, patch l R a x ⊆ A := by
    obtain ⟨a, ha, rfl⟩ := code A hA
    exact ⟨a, ha, fun y hy ↦ (mem _ _ _ ha (l x).property (l y).property).mp hy hx⟩
  refine ⟨U, R, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨a, ha, _⟩ := code _ isOpen_univ
    exact ⟨a, ha, rfl⟩
  · exact fun a ha x hx ↦ (mem _ _ _ ha hx hx).mpr id
  · intro a ha b hb x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨oa, xa⟩ := cyc a ha x
    obtain ⟨ob, xb⟩ := cyc b hb x
    obtain ⟨c, hc, ec⟩ := inside x _ (oa.inter ob) ⟨xa, xb⟩
    refine ⟨c, hc, ?_⟩
    intro y hy
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact fun e ↦ ec e
  · intro a ha x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    intro hxy
    obtain ⟨b, hb, eb⟩ := inside y _ (cyc a ha x).1 hxy
    refine ⟨b, hb, ?_⟩
    intro z hz
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact fun e ↦ eb e
  · intro A
    refine ⟨fun hA x hx ↦ inside x _ hA hx, fun h ↦ isOpen_iff_forall_mem_open.mpr ?_⟩
    intro x hx
    obtain ⟨a, ha, ea⟩ := h x hx
    exact ⟨_, ea, cyc a ha x⟩

/-- Code both the algebraic and the topological structure on a given set of labels. -/
theorem write [Group G] (l : G ≃ X) :
    ∃ P U R, Represents l (l 1).val P ∧ BasisData X U R ∧ Presents l U R := by
  obtain ⟨P, hp⟩ := product_code l
  obtain ⟨U, R, hb, hu⟩ := basis_code l
  exact ⟨P, U, R, hp, hb, hu⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
