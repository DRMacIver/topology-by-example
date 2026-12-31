/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedRows
public import TopologyByExample.Theorems.AlphaPsiFrechet
public import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Compact Fréchet spaces with incompatible selections

Use the two parts of the labelled family as the branches of two
Ψ-spaces. Rows of isolated points tend to infinity on both sides.
Convergence in both compactifications along a diagonal would produce
a simultaneous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology OnePoint TopologicalSpace

namespace TopologyByExample.Alpha.Crossed.Labels

open MADSlicing TopologyByExample.Alpha.Matrix

/-- The two compactified Ψ-spaces. -/
abbrev CompactSide (i : Bool) := OnePoint (PsiSpace (side i))

theorem ad (i : Bool) : IsAlmostDisjointFamily (side i) where
  infinite_members a ha := labelledFamily.maximal.infinite_members a ha.1
  finite_inter _ ha _ hb := labelledFamily.maximal.finite_inter ha.1 hb.1

theorem t2 (i : Bool) : T2Space (CompactSide i) := by
  have : T2Space (PsiSpace (side i)) := PsiSpace.t2Space (ad i).finite_inter
  infer_instance

theorem separable (i : Bool) : SeparableSpace (CompactSide i) := by
  have : SeparableSpace (PsiSpace (side i)) := PsiSpace.separableSpace (ad i).infinite_members
  infer_instance

theorem frechet (i : Bool) : FrechetUrysohnSpace (CompactSide i) :=
  Psi.frechet_pair (ad i) (pair i)

theorem four (i : Bool) : Space .four (CompactSide i) :=
  (Psi.space_iff (ad i)).mpr (Orthogonal.four (pair i))

private def point (i : Bool) (z : D) : CompactSide i := Psi.ground (side i) (code z)

private theorem row_limit (i : Bool) (n : ℕ) :
    Tendsto (fun k ↦ point i (n, k)) atTop (𝓝 ∞) := by
  have hc : Converges ∞ (Psi.ground (side i) '' (code '' row n)) := by
    rw [Psi.converges (ad i), preimage_image_eq _ (Psi.injective _)]
    exact avoids_iff.mp (rows i n)
  refine tendsto_def.mpr fun U hu ↦ ?_
  rw [← Nat.cofinite_eq_atTop, mem_cofinite]
  have hj : Injective (fun k ↦ point i (n, k)) :=
    (Psi.injective _).comp (code_inj.comp (Prod.mk_right_injective n))
  exact ((hc U hu).preimage hj.injOn).subset fun k hk ↦
    ⟨⟨code (n, k), ⟨(n, k), rfl, rfl⟩, rfl⟩, hk⟩

private theorem passes (i : Bool) {d : ℕ → D} (h : Tendsto (point i ∘ d) atTop (𝓝 ∞)) :
    Avoids (tests i) (range d) := by
  have hu := (Psi.converges (ad i) _).mp (WeakLimits.range_converges h)
  refine avoids_iff.mpr fun a ha ↦ (hu a ha).subset ?_
  rintro _ ⟨⟨_, ⟨n, rfl⟩, rfl⟩, hm⟩
  exact ⟨⟨n, rfl⟩, hm⟩

/-- There is no diagonal selection converging to the pair of points at infinity. -/
theorem product_failure : ¬Space .four (CompactSide false × CompactSide true) := by
  intro h
  let f (n k : ℕ) := (point false (n, k), point true (n, k))
  have ht (n : ℕ) : Tendsto (f n) atTop (𝓝 (∞, ∞)) :=
    (row_limit false n).prodMk_nhds (row_limit true n)
  obtain ⟨r, c, hr, hd⟩ := sequence_diagonal ht
  let d (n : ℕ) : D := (r n, c n)
  have hi : Injective d := fun _ _ e ↦ hr.injective (Prod.mk.inj e).1
  have hf : RowFinite (range d) := by
    intro k
    apply ((finite_Iic k).image d).subset
    rintro _ ⟨hk, n, rfl⟩
    exact ⟨n, (hr.id_le n).trans_eq (show r n = k from hk), rfl⟩
  exact infinite_range_of_injective hi (separate _ hf
    (passes false (d := d) hd.fst_nhds) (passes true (d := d) hd.snd_nhds))

end TopologyByExample.Alpha.Crossed.Labels
