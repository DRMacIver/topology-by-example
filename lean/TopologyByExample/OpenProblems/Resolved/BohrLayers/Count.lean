/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Finite
public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Cosets

/-!
# Comparing cardinalities of successive quotients

On a finite-index subgroup of a complement, project the centred
image to the corresponding target complement. Points with the
same projection give disjoint local cosets in the next target
layer. Thus the projection has countable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open BohrRank BohrEmbedding
open Cardinal hiding univ

variable {D E I : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ} [NeZero N] {p i : ℕ}
    {C : AddSubgroup D} {B : AddSubgroup E} {e : D ≃ E}

theorem count_fibre (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hg : Matches e.symm) (hc : Split (layer D p i) (layer D p (i + 1)) C)
    (x : I → C) (hx : Injective x) (a : E) (ha : ∀ j, e (x j).val - a ∈ layer E p (i + 1)) :
    Countable I := by
  let L := layer E p (i + 1)
  choose Q hq h using fun j ↦ preserve_layer hE hD hg p (i + 1) (e (x j).val)
  let u (j) : L := ⟨_, ha j⟩
  apply count_cosets (fun j ↦ (Q j).addSubgroupOf L) u (fun _ ↦ inferInstance)
  intro j k v hv w hw he
  have he' : e (x j).val + v.val = e (x k).val + w.val := by
    have eq : e (x j).val - a + v.val = e (x k).val - a + w.val := congrArg Subtype.val he
    rw [sub_add_eq_add_sub, sub_add_eq_add_sub] at eq
    exact sub_left_inj.mp eq
  have hj := h j v.val hv v.property
  have hk := h k w.val hw w.property
  rw [he', e.symm_apply_apply] at hj
  rw [e.symm_apply_apply] at hk
  have hm := (layer D p (i + 1)).sub_mem hk hj
  rw [sub_sub_sub_cancel_left] at hm
  exact hx (Subtype.ext (sub_eq_zero.mp (hc.dis _ (C.sub_mem (x j).property (x k).property) hm)))

theorem index_le_card {A : Type} [AddCommGroup A] [Infinite A]
    (M : AddSubgroup A) [M.FiniteIndex] : #A ≤ #M := by
  let e : A ≃ (A ⧸ M) × M := AddSubgroup.addGroupEquivQuotientProdAddSubgroup
  exact finite_labels e e.injective

theorem complement_le (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches e) (hg : Matches e.symm)
    (hc : Split (layer D p i) (layer D p (i + 1)) C)
    (hb : Split (layer E p i) (layer E p (i + 1)) B) [Infinite C] : #C ≤ #B := by
  have : Infinite B := ⟨fun _ ↦ (not_finite_iff_infinite.mpr
    (inferInstance : Infinite C)) (finite_complement hD hE hf hg hc hb)⟩
  obtain ⟨M, _, hm⟩ := preserve_layer hD hE hf p i 0
  let A := M.addSubgroupOf C
  let y (x : A) : layer E p i := ⟨_, hm x.val.val x.property (hc.le x.val.property)⟩
  let f (x) := (hb.parts (y x)).1
  have h (b : B) : Countable (f ⁻¹' {b}) := by
    apply count_fibre hD hE hg hc (fun x ↦ x.val.val)
      (Subtype.val_injective.comp Subtype.val_injective) (b.val + e 0)
    intro x
    have he : (hb.parts (y x.val)).1 = b := x.property
    have hs := hb.sum (y x.val)
    rw [he] at hs
    change b.val + _ = e (0 + x.val.val.val) - e 0 at hs
    rw [zero_add] at hs
    rw [add_comm b.val, ← sub_sub, ← hs, add_sub_cancel_left]
    exact (hb.parts (y x.val)).2.property
  refine (index_le_card A).trans
    ((mk_le_mk_mul_of_mk_preimage_le (c := ℵ₀) f (fun b ↦ mk_le_aleph0)).trans ?_)
  exact (mul_le_mul' le_rfl (aleph0_le_mk B)).trans (mul_eq_self (aleph0_le_mk B)).le

end TopologyByExample.OpenProblems.Resolved.BohrLayers
