/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# A punctured zero-dimensional group that is not homeomorphic to a topological group

We disprove `ArhangelskiiTkachenkoGroups1.At141PuncturedZeroDimGroupHomeoGroup`, Open Problem 1.4.1
of Arhangel'skii and Tkachenko's *Topological Groups and Related Structures*: must the punctured
space `G \ {1}` of a nontrivial zero-dimensional Hausdorff topological group `G` be homeomorphic
to a topological group? The negative answer is Theorem 2.7 of H. Wang and W. He, *Notes on
K-topological groups and homeomorphisms of topological groups*, Bull. Aust. Math. Soc. 87 (2013),
493–502, who use the cube `(ℤ/2)^{ω₁}`. We use the cube `G = (ℤ/2)^ℝ` instead, with a
σ-compactness argument in place of paracompactness.

## Proof

* `G` is a compact, Hausdorff, totally disconnected group, hence zero-dimensional.
* `G` is separable (Hewitt–Marczewski–Pondiczery), so its open subspace `X = G \ {1}` is
  separable; `X` is also locally compact, being open in a compact Hausdorff space.
* If `X` were homeomorphic to a topological group `H`, then `H` would be a separable locally
  compact group, hence σ-compact and so Lindelöf; then `X` would be Lindelöf.
* `X` is not Lindelöf: the open sets `{x | x i ≠ 1}`, `i ∈ ℝ`, cover `X`, and for any countable
  set of indices `r` the point that is nontrivial exactly at one index outside `r` is not covered
  by the corresponding subfamily.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1486

/-- The group of order two, written multiplicatively, with the discrete topology. -/
abbrev Z2 : Type := Multiplicative (ZMod 2)

/-- The cube `(ℤ/2)^ℝ` with the product topology. -/
abbrev Cube : Type := ℝ → Z2

/-- The punctured cube `(ℤ/2)^ℝ \ {1}`. -/
abbrev Punctured : Type := {x : Cube // x ≠ 1}

instance : DiscreteTopology Z2 := inferInstanceAs (DiscreteTopology (ZMod 2))

/-- The generator of `Z2`, which is not the identity. -/
theorem ofAdd_one_ne_one : (Multiplicative.ofAdd (1 : ZMod 2) : Z2) ≠ 1 := by decide

/-- The cube is separable, by transport from the Cantor cube `ℝ → Bool`. -/
theorem separableSpace_cube : SeparableSpace Cube := by
  have e : Bool ≃ Z2 :=
    { toFun := fun b ↦ if b then Multiplicative.ofAdd 1 else 1
      invFun := fun z ↦ decide (z ≠ 1)
      left_inv := by decide
      right_inv := by decide }
  have := TopologyByExample.CantorCubeContinuum.separableSpace
  exact (Homeomorph.piCongrRight fun _ : ℝ ↦ e.toHomeomorphOfDiscrete).surjective.denseRange
    |>.separableSpace (Homeomorph.continuous _)

/-- The inclusion of the punctured cube is an open embedding. -/
theorem isOpenEmbedding_val : IsOpenEmbedding (Subtype.val : Punctured → Cube) :=
  (isOpen_compl_singleton (x := (1 : Cube))).isOpenEmbedding_subtypeVal

/-- The punctured cube is not Lindelöf. -/
theorem not_isLindelof_univ : ¬ IsLindelof (univ : Set Punctured) := by
  classical
  intro h
  obtain ⟨r, hr, hcov⟩ := h.elim_countable_subcover (fun i : ℝ ↦ {x : Punctured | x.val i ≠ 1})
    (fun i ↦ (isOpen_ne_fun (continuous_apply i) continuous_const).preimage continuous_subtypeVal)
    (fun x _ ↦ by
      obtain ⟨i, hi⟩ := Function.ne_iff.1 x.property
      exact mem_iUnion.2 ⟨i, hi⟩)
  obtain ⟨j, hj⟩ : ∃ j, j ∉ r := by
    by_contra! hall
    exact Cardinal.not_countable_real (by rwa [eq_univ_of_forall hall] at hr)
  let g : Z2 := Multiplicative.ofAdd 1
  have hx : (Pi.mulSingle j g : Cube) ≠ 1 := fun h ↦
    ofAdd_one_ne_one (by simpa [g] using congrFun h j)
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.1 (hcov (mem_univ ⟨Pi.mulSingle j g, hx⟩))
  have hij : i ≠ j := fun h ↦ hj (h ▸ hi)
  exact hix (by simp [hij])

/-- The punctured cube `(ℤ/2)^ℝ \ {1}` is not homeomorphic to any topological group. -/
theorem not_homeomorph_group (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    (e : Punctured ≃ₜ H) : False := by
  have : SeparableSpace Cube := separableSpace_cube
  have : SeparableSpace Punctured := isOpenEmbedding_val.separableSpace
  have : LocallyCompactSpace Punctured := isOpenEmbedding_val.locallyCompactSpace
  have : SeparableSpace H := e.surjective.denseRange.separableSpace e.continuous
  have : LocallyCompactSpace H := e.symm.isOpenEmbedding.locallyCompactSpace
  have hH : IsLindelof (univ : Set H) := isLindelof_univ
  apply not_isLindelof_univ
  simpa using hH.image e.symm.continuous

/-- Open Problem 1.4.1 of Arhangel'skii–Tkachenko has a negative answer: the cube `(ℤ/2)^ℝ` is a
nontrivial zero-dimensional Hausdorff topological group whose punctured space is not homeomorphic
to a topological group. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At141PuncturedZeroDimGroupHomeoGroup := by
  intro h
  obtain ⟨H, _, _, hH, -, ⟨e⟩⟩ := h Cube inferInstance inferInstance inferInstance inferInstance
  exact not_homeomorph_group H e

end TopologyByExample.OpenProblems.Solutions.TbeOp1486
