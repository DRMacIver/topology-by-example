/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp3286.Strict
public import TopologyByExample.OpenProblems.Solutions.TbeOp3286.Pspace

/-!
# TBE-OP-3286: a non-discrete minimal Hausdorff P-group

Arhangel'skii (*Recent Progress in General Topology II*, p. 46, as indexed in the catalogue) asks
whether there is a non-discrete minimal Hausdorff topological group in which every `G_δ` set is open
(catalogue statement `ArhangelskiiMinimalPGroupExists`). There is: the affine group `K ⋊ K*` over
the hyperreals `K = ℝ^ℕ / 𝒰` with the order topology.

Every sequence of positive hyperreals has a positive lower bound, so the order topology on `K` is a
non-discrete P-space topology, and so is the product `K × K*`
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Pspace`). An ordered field is strictly minimal
(`TopologyByExample.OpenProblems.Solutions.TbeOp3286.Strict`), so the affine group is minimal by
`TopologyByExample.OpenProblems.Solutions.TbeOp4194.proved`. The witness is non-abelian; the
catalogue statement does not ask for an abelian group, and the abelian case is not addressed.

The construction and proof were found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra)
and checked by Claude agents and by Lean. The printed source was not read. No published source
recording this answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

private abbrev K := Hyperreal
private abbrev NZ := {x : K // x ≠ 0}
private def Aff := K × NZ

private def product (x y : Aff) : Aff :=
  (x.1 + x.2.val * y.1, ⟨x.2.val * y.2.val, mul_ne_zero x.2.property y.2.property⟩)

private def inverse (x : Aff) : Aff :=
  (-(x.2.val⁻¹ * x.1), ⟨x.2.val⁻¹, inv_ne_zero x.2.property⟩)

private instance : Group Aff where
  one := (0, ⟨1, one_ne_zero⟩)
  mul := product
  inv := inverse
  mul_assoc x y z := by
    apply Prod.ext
    · change (x.1 + x.2.val * y.1) + (x.2.val * y.2.val) * z.1 =
        x.1 + x.2.val * (y.1 + y.2.val * z.1)
      ring
    · exact Subtype.ext (mul_assoc ..)
  one_mul x := by
    apply Prod.ext
    · change 0 + 1 * x.1 = x.1
      simp
    · exact Subtype.ext (one_mul _)
  mul_one x := by
    apply Prod.ext
    · change x.1 + x.2.val * 0 = x.1
      simp
    · exact Subtype.ext (mul_one _)
  inv_mul_cancel x := by
    apply Prod.ext
    · exact neg_add_cancel _
    · exact Subtype.ext (inv_mul_cancel₀ x.2.property)

private instance : TopologicalSpace Aff := inferInstanceAs (TopologicalSpace (K × NZ))

private def coords : Aff ≃ₜ K × NZ := Homeomorph.refl _

private instance : IsTopologicalGroup Aff where
  continuous_mul := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    exact ((b.comp continuous_fst).add
      ((a.comp continuous_fst).mul (b.comp continuous_snd))).prodMk
        (((a.comp continuous_fst).mul (a.comp continuous_snd)).subtype_mk _)
  continuous_inv := by
    have b : Continuous (fun x : Aff ↦ x.1) := continuous_fst (X := K) (Y := NZ)
    have a : Continuous (fun x : Aff ↦ x.2.val) :=
      continuous_subtypeVal.comp (continuous_snd (X := K) (Y := NZ))
    have ai := a.inv₀ (fun x ↦ x.2.property)
    exact (ai.mul b).neg.prodMk (ai.subtype_mk _)

private theorem nondiscrete : ¬ DiscreteTopology K := by
  intro hd
  have h := (isOpen_discrete ({0} : Set K)).mem_nhds (mem_singleton (0 : K))
  obtain ⟨r, hr, hs⟩ := (nhds_basis_abs_sub_lt (0 : K)).mem_iff.mp h
  have hp : 0 < r / 2 := by positivity
  have bad := hs (a := r / 2) (by
    change |r / 2 - 0| < r
    rw [sub_zero, abs_of_pos hp]
    linarith)
  exact hp.ne' bad

/-- The affine group over the ordered hyperreals is a nondiscrete minimal Hausdorff P-group. -/
theorem proved : RecentProgress2.ArhangelskiiMinimalPGroupExists := by
  have hm : IsMinimalGroup Aff := TbeOp4194.proved K inferInstance nondiscrete
    continuous_add continuous_neg continuous_mul
    (fun _ hx ↦ (continuousAt_inv₀ hx).continuousWithinAt)
    (ordered_strict K) Aff coords inferInstance (fun _ _ ↦ ⟨rfl, rfl⟩)
  refine ⟨Aff, inferInstance, inferInstance, hm.1, hm.2.1, hm, ?_, ?_⟩
  · exact induced_p coords.isInducing
      (prod_p hyperreal_p (induced_p (f := (Subtype.val : NZ → K))
        ⟨rfl⟩ hyperreal_p))
  · intro hd
    let f (x : K) : Aff := (x, ⟨1, one_ne_zero⟩)
    have hf : Continuous f := continuous_id.prodMk continuous_const
    have hopen := (isOpen_discrete ({f 0} : Set Aff)).preimage hf
    have eqn : f ⁻¹' {f 0} = {0} := by
      ext x
      exact ⟨fun h ↦ congrArg (fun a : Aff ↦ a.1) h, fun h ↦ congrArg f h⟩
    rw [eqn] at hopen
    exact nondiscrete (discreteTopology_of_isOpen_singleton_zero hopen)

end TopologyByExample.OpenProblems.Solutions.TbeOp3286
