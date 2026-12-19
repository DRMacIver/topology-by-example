/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGTwo
public import Mathlib.GroupTheory.GroupAction.Transitive
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# The space of Cayley frames and two sphere actions of compact G₂

Evaluation on three reference vectors gives a homeomorphism from G₂
to the compact space of Cayley frames. The first coordinate runs through
a six-sphere and, when fixed, leaves the second to range over a five-sphere.
Fixing both identifies their common stabilizer with a three-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace
open Submodule Metric

namespace TopologyByExample.CWGTwo

open CWOct

/-- The space of Cayley frames in the imaginary octonions. -/
abbrev Frames := {p : O × O × O // Frame p.1 p.2.1 p.2.2}

/-- G₂ acts simply transitively on the space of Cayley frames. -/
def frameHomeo : G ≃ₜ Frames where
  toFun u := ⟨(u.val e1, u.val e2, u.val e3), frame u⟩
  invFun p := g p.val.1 p.val.2.1 p.val.2.2 p.property
  left_inv u := g_frame u
  right_inv _ := Subtype.ext (Prod.ext (g_e1 _ _ _ _)
    (Prod.ext (g_e2 _ _ _ _) (g_e3 _ _ _ _)))
  continuous_toFun := ((continuous_eval e1).prodMk
    ((continuous_eval e2).prodMk (continuous_eval e3))).subtype_mk _
  continuous_invFun := continuous_g continuous_subtypeVal.fst continuous_subtypeVal.snd.fst
    continuous_subtypeVal.snd.snd (fun p ↦ p.property)

instance : CompactSpace Frames := by
  let S := Metric.sphere (0 : O) 1
  let P : Set (O × O × O) := {p | ⟪e, p.1⟫_ℝ = 0 ∧ ⟪e, p.2.1⟫_ℝ = 0 ∧ ⟪e, p.2.2⟫_ℝ = 0 ∧
    ⟪p.1, p.2.1⟫_ℝ = 0 ∧ ⟪p.1, p.2.2⟫_ℝ = 0 ∧ ⟪p.2.1, p.2.2⟫_ℝ = 0 ∧
    ⟪mul p.1 p.2.1, p.2.2⟫_ℝ = 0}
  have hP : IsClosed P := by
    have hc : ∀ f g : O × O × O → O, Continuous f → Continuous g →
        IsClosed {p | ⟪f p, g p⟫_ℝ = 0} := fun _ _ hf hg ↦
      isClosed_eq (hf.inner hg) continuous_const
    have hi : Continuous (fun p : O × O × O ↦ p.1) := continuous_fst
    have hj : Continuous (fun p : O × O × O ↦ p.2.1) := continuous_snd.fst
    have hk : Continuous (fun p : O × O × O ↦ p.2.2) := continuous_snd.snd
    exact (hc _ _ continuous_const hi).inter
      ((hc _ _ continuous_const hj).inter ((hc _ _ continuous_const hk).inter
      ((hc _ _ hi hj).inter ((hc _ _ hi hk).inter ((hc _ _ hj hk).inter
      (hc _ _ (CWOct.continuous_mul.comp (hi.prodMk hj)) hk))))))
  have h : {p : O × O × O | Frame p.1 p.2.1 p.2.2} = (S ×ˢ S ×ˢ S) ∩ P := by
    ext p
    change Frame p.1 p.2.1 p.2.2 ↔ (p.1 ∈ S ∧ p.2.1 ∈ S ∧ p.2.2 ∈ S) ∧ p ∈ P
    simp only [S, mem_sphere_zero_iff_norm]
    exact ⟨fun f ↦ ⟨⟨f.ni, f.nj, f.nk⟩, f.ei, f.ej, f.ek, f.ij, f.ik, f.jk, f.ijk⟩,
      fun ⟨⟨a, b, c⟩, d, e', f, l, m, n, q⟩ ↦ ⟨d, e', f, l, m, n, q, a, b, c⟩⟩
  have hS : IsCompact S := isCompact_sphere _ _
  refine (isCompact_iff_compactSpace (s := {p : O × O × O | Frame p.1 p.2.1 p.2.2})).mp ?_
  rw [h]
  exact (hS.prod (hS.prod hS)).inter_right hP

instance : CompactSpace G := frameHomeo.symm.compactSpace

instance : CompactSpace H :=
  (isCompact_iff_compactSpace (s := {u : G | u • p6 = p6})).mp
    (isClosed_eq (continuous_id.smul continuous_const) continuous_const).isCompact

/-- The possible third entries of a frame with first two entries fixed lie in this subspace. -/
def normal (i j : O) : Submodule ℝ O :=
  V6 ⊓ (ℝ ∙ i)ᗮ ⊓ (ℝ ∙ j)ᗮ ⊓ (ℝ ∙ mul i j)ᗮ

theorem finrank_normal {i j : O} (hi : i ∈ V6) (hj : j ∈ V6 ⊓ (ℝ ∙ i)ᗮ)
    (ni : ‖i‖ = 1) (nj : ‖j‖ = 1) : Module.finrank ℝ (normal i j) = 4 := by
  obtain ⟨nd, ed, id', jd⟩ := CWOct.pair ni nj
    (mem_orthogonal_singleton_iff_inner_right.mp hi)
    (mem_orthogonal_singleton_iff_inner_right.mp hj.1)
    (mem_orthogonal_singleton_iff_inner_right.mp hj.2)
  exact finrank_inter ⟨⟨mem_orthogonal_singleton_iff_inner_right.mpr ed,
    mem_orthogonal_singleton_iff_inner_right.mpr id'⟩,
    mem_orthogonal_singleton_iff_inner_right.mpr jd⟩ nd
    (finrank_inter hj nj (finrank_inter hi ni finrank_V6))

/-- The orthogonal complement of the standard quaternion subalgebra. -/
abbrev V3 := normal e1 e2

/-- The sphere of choices of the third member of the reference frame. -/
abbrev S3 := Metric.sphere (0 : V3) 1

theorem finrank_V3 : Module.finrank ℝ V3 = 4 :=
  finrank_normal e1_mem e2_mem refFrame.ni refFrame.nj

theorem frame_normal {i j k : O} (hi : i ∈ V6) (hj : j ∈ V6 ⊓ (ℝ ∙ i)ᗮ)
    (hk : k ∈ normal i j) (ni : ‖i‖ = 1) (nj : ‖j‖ = 1) (nk : ‖k‖ = 1) :
    Frame i j k :=
  ⟨mem_orthogonal_singleton_iff_inner_right.mp hi,
    mem_orthogonal_singleton_iff_inner_right.mp hj.1,
    mem_orthogonal_singleton_iff_inner_right.mp hk.1.1.1,
    mem_orthogonal_singleton_iff_inner_right.mp hj.2,
    mem_orthogonal_singleton_iff_inner_right.mp hk.1.1.2,
    mem_orthogonal_singleton_iff_inner_right.mp hk.1.2,
    mem_orthogonal_singleton_iff_inner_right.mp hk.2, ni, nj, nk⟩

theorem frame3 (x : S3) : Frame e1 e2 x.val.val :=
  frame_normal e1_mem e2_mem x.val.property refFrame.ni refFrame.nj
    (mem_sphere_zero_iff_norm.mp x.property)

theorem fixed_frame (u : K) : Frame e1 e2 (u.val.val.val e3) := by
  have h := frame u.val.val
  rwa [map_e1 u.val, map_e2 u] at h

/-- The third member of the frame of a stabilizer element. -/
def eval3 (u : K) : S3 :=
  ⟨⟨u.val.val.val e3, ⟨⟨⟨mem_orthogonal_singleton_iff_inner_right.mpr (fixed_frame u).ek,
    mem_orthogonal_singleton_iff_inner_right.mpr (fixed_frame u).ik⟩,
    mem_orthogonal_singleton_iff_inner_right.mpr (fixed_frame u).jk⟩,
    mem_orthogonal_singleton_iff_inner_right.mpr (fixed_frame u).ijk⟩⟩,
    mem_sphere_zero_iff_norm.mpr (fixed_frame u).nk⟩

/-- An automorphism in the first stabilizer with given second and third entries. -/
def gH (j k : O) (h : Frame e1 j k) : H :=
  ⟨g e1 j k h, show g e1 j k h • p6 = p6 from
    Subtype.ext (Subtype.ext (g_e1 _ _ _ h))⟩

/-- An automorphism in the second stabilizer with given last entry. -/
def gK (x : S3) : K :=
  ⟨gH e2 x.val.val (frame3 x), show gH e2 x.val.val (frame3 x) • p5 = p5 from
    Subtype.ext (Subtype.ext (g_e2 _ _ _ (frame3 x)))⟩

/-- The common stabilizer of two reference units is homeomorphic to the three-sphere. -/
def KHomeo : K ≃ₜ S3 where
  toFun := eval3
  invFun := gK
  left_inv u := Subtype.ext (Subtype.ext (ext
    ((g_e1 _ _ _ (frame3 (eval3 u))).trans (map_e1 u.val).symm)
    ((g_e2 _ _ _ (frame3 (eval3 u))).trans (map_e2 u).symm)
    (g_e3 _ _ _ (frame3 (eval3 u)))))
  right_inv x := Subtype.ext (Subtype.ext (g_e3 _ _ _ (frame3 x)))
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact (continuous_eval e3).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_g continuous_const continuous_const
      (continuous_subtypeVal.comp continuous_subtypeVal) frame3

instance : CompactSpace K := KHomeo.symm.compactSpace

private theorem unit_mem {V : Submodule ℝ O} (hd : 0 < Module.finrank ℝ V) :
    ∃ x ∈ V, ‖x‖ = 1 := by
  let : Nontrivial V := Module.finrank_pos_iff.mp hd
  obtain ⟨x, hx⟩ : (Metric.sphere (0 : V) 1).Nonempty :=
    NormedSpace.sphere_nonempty.mpr zero_le_one
  exact ⟨x.val, x.property, mem_sphere_zero_iff_norm.mp hx⟩

theorem exists_frame {i j : O} (hi : i ∈ V6) (hj : j ∈ V6 ⊓ (ℝ ∙ i)ᗮ)
    (ni : ‖i‖ = 1) (nj : ‖j‖ = 1) : ∃ k, Frame i j k := by
  obtain ⟨k, hk, nk⟩ := unit_mem (V := normal i j) (by rw [finrank_normal hi hj ni nj]; decide)
  exact ⟨k, frame_normal hi hj hk ni nj nk⟩

instance : MulAction.IsPretransitive G S6 := by
  refine (MulAction.isPretransitive_iff_base p6).mpr fun x ↦ ?_
  have nx : ‖x.val.val‖ = 1 := mem_sphere_zero_iff_norm.mp x.property
  have hd : Module.finrank ℝ ↥(V6 ⊓ (ℝ ∙ x.val.val)ᗮ : Submodule ℝ O) = 6 :=
    finrank_inter x.val.property nx finrank_V6
  obtain ⟨j, hj, nj⟩ := unit_mem (V := V6 ⊓ (ℝ ∙ x.val.val)ᗮ) (by rw [hd]; decide)
  obtain ⟨k, hk⟩ := exists_frame x.val.property hj nx nj
  exact ⟨g x.val.val j k hk, Subtype.ext (Subtype.ext (g_e1 _ _ _ hk))⟩

instance : MulAction.IsPretransitive H S5 := by
  refine (MulAction.isPretransitive_iff_base p5).mpr fun y ↦ ?_
  have ny : ‖y.val.val‖ = 1 := mem_sphere_zero_iff_norm.mp y.property
  obtain ⟨k, hk⟩ := exists_frame e1_mem y.val.property refFrame.ni ny
  exact ⟨gH y.val.val k hk, Subtype.ext (Subtype.ext (g_e2 _ _ _ hk))⟩

end TopologyByExample.CWGTwo
