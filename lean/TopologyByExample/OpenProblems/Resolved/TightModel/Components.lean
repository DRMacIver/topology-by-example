/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Regular

/-!
# Grouping overlapping clopen pieces

Components of the intersection graph of a cover are clopen relative to the
union. A uniform infinite bound on the degrees bounds the size of each
component. This is useful at singular cardinals because each σ-compact
piece meets only countably many members of each earlier partition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Relation

variable {I X : Type} {μ κ : Cardinal.{0}}

/-- The union bound for an infinite cardinal. -/
theorem family_bound (hm : ℵ₀ ≤ μ) (hi : #I ≤ μ) {F : I → Set X} (hf : ∀ i, #(F i) ≤ μ) :
    #(⋃ i, F i) ≤ μ := by
  refine mk_iUnion_le_sum_mk.trans ((sum_le_sum _ (fun _ ↦ μ) hf).trans ?_)
  rw [sum_const']
  exact (mul_le_mul' hi le_rfl).trans_eq (mul_eq_self hm)

private theorem degree_bound (hm : ℵ₀ ≤ μ) (R : I → I → Prop)
    (hd : ∀ i, #{j | R i j} ≤ μ) (i : I) : #{j | ReflTransGen R i j} ≤ μ := by
  let D : ℕ → Set I := Nat.rec (motive := fun _ ↦ Set I) {i} (fun _ s ↦ ⋃ j : s, {k | R j.val k})
  have hD (n : ℕ) : #↥(D n) ≤ μ := by
    induction n with
    | zero => exact (mk_singleton i).trans_le (one_lt_aleph0.le.trans hm)
    | succ n ih => exact family_bound hm ih (F := fun j : D n ↦ {k | R j.val k}) fun j ↦ hd _
  refine (mk_le_mk_of_subset ?_).trans (family_bound hm (mk_nat.trans_le hm) hD)
  intro j h
  change ReflTransGen R i j at h
  induction h with
  | refl => exact mem_iUnion.mpr ⟨0, rfl⟩
  | tail h hr ih =>
    obtain ⟨n, hn⟩ := mem_iUnion.mp ih
    exact mem_iUnion.mpr ⟨n+1, mem_iUnion.mpr ⟨⟨_, hn⟩, hr⟩⟩

variable [TopologicalSpace X] {Y Z : Set X}

/-- If the overlap degrees of a cover by Lindelöf open sets are uniformly
bounded below κ, the induction hypothesis partitions the covered patch. -/
theorem divide_by_degree (ih : Below Y κ) (hz : Patch Y Z)
    (hm : ℵ₁ ≤ μ) (hmk : μ < κ) (hi : #I ≤ κ) {Q : I → Set X}
    (ho : ∀ i, IsOpen (Q i)) (hl : ∀ i, IsLindelof (Q i)) (he : ⋃ i, Q i = Z)
    (hd : ∀ i, #{j | (Q i ∩ Q j).Nonempty} ≤ μ) : Divided Y κ Z := by
  let R (i j : I) := (Q i ∩ Q j).Nonempty
  have hr {i j} (h : R i j) : R j i := by
    obtain ⟨x, hx, hy⟩ := h
    exact ⟨x, hy, hx⟩
  have rev {i j} (h : ReflTransGen R i j) : ReflTransGen R j i := by
    induction h with
    | refl => exact .refl
    | tail _ h ih => exact .head (hr h) ih
  let D (i : I) := {j | ReflTransGen R i j}
  let U (i : I) := ⋃ j : D i, Q j.val
  have hq (i) : Q i ⊆ Z := (subset_iUnion Q i).trans he.subset
  have hu (i) : Q i ⊆ U i := subset_iUnion (fun j : D i ↦ Q j.val) ⟨i, ReflTransGen.refl⟩
  have hsub (i) : U i ⊆ Z := iUnion_subset fun j ↦ hq j
  have hpart (i) : Patch Y (U i) := by
    refine ⟨isOpen_iUnion fun j ↦ ho j, (hsub i).trans hz.sub, ?_⟩
    rintro x ⟨hx, hc⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ hz.closed ⟨hx, closure_mono (hsub i) hc⟩)
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ (ho j) hj
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy'
    have hk' : ReflTransGen R i k.val := k.property
    exact mem_iUnion.mpr ⟨⟨j, hk'.tail ⟨y, hk, hy⟩⟩, hj⟩
  have hmono {i j} (h : ReflTransGen R i j) : U j ⊆ U i := by
    refine iUnion_subset fun k ↦ ?_
    exact subset_iUnion (fun l : D i ↦ Q l.val) ⟨k, h.trans k.property⟩
  have hunion : (⋃ a : range U, a.val) = Z := by
    refine Subset.antisymm (iUnion_subset ?_) ?_
    · rintro ⟨_, i, rfl⟩
      exact hsub _
    rw [← he]
    exact iUnion_subset fun i ↦ (hu i).trans (subset_iUnion
      (fun a : range U ↦ a.val) ⟨U i, mem_range_self i⟩)
  have hm' := aleph0_lt_aleph_one.le.trans hm
  refine combine (hm'.trans hmk.le) (mk_range_le.trans hi) ?_ ?_ hz hunion
  · rintro ⟨_, i, rfl⟩
    have hc : Covered Y μ (U i) :=
      ⟨D i, degree_bound hm' R hd i, fun j ↦ Q j.val,
        fun j ↦ ⟨hl _, (hq j).trans hz.sub⟩, Subset.rfl⟩
    obtain ⟨V, hv, hs⟩ := ih μ hm hmk _ hc
    exact (hv.restrict (hpart i) hs).raise hmk.le
  · rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ hn
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    have h : ReflTransGen R i j :=
      (ReflTransGen.tail a.property (show R a.val b.val from ⟨x, ha, hb⟩)).trans
        (rev b.property)
    exact hn (Subtype.ext (Subset.antisymm (hmono (rev h)) (hmono h)))

end TopologyByExample.TightReflection
