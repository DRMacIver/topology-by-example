/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp4715.Bridge

/-!
# Šapirovskiĭ's dense-subspace bound on `π`-weight holds without `2 ^ τ = τ⁺`

Problem TBE-OP-2546 asks whether a compact Hausdorff space `X` in which every dense subspace has
density at most `τ` must have `π`-weight at most `τ`, without the hypothesis `2 ^ τ = τ⁺` of
Šapirovskiĭ's theorem. It does: Juhász and Shelah, *`π(X) = δ(X)` for compact `X`*, Topology
Appl. 32 (1989), proved in ZFC that the supremum of the densities of dense subspaces of a compact
Hausdorff space equals its `π`-weight.

For infinite `τ < πw(X)`, the compression lemma
(`TopologyByExample.OpenProblems.Solutions.TbeOp4715.exists_not_isSmall_of_lt`) gives a regular
`κ > τ` and a `κ`-sequence of nonempty open sets whose index set is not small, and the dense
witness construction (`exists_dense_forall_not_dense`) turns it into a dense subspace of density
at least `κ`. For finite `τ`, a dense subspace of finitely many points of a `T₁` space is the whole
space, which is then discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2546

open Set Cardinal TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp4715

/-- **TBE-OP-2546** holds: in a compact Hausdorff space whose dense subspaces all have density at
most `τ`, the `π`-weight is at most `τ` (Juhász–Shelah). -/
theorem proved :
    PearlTopologyProceedings2.ArhangelskiiS22ShapirovskiiDenseDensityBoundsPiWeight := by
  intro X _ τ _ _ hτ
  by_contra hlt
  push Not at hlt
  rcases lt_or_ge τ ℵ₀ with hfin | hinf
  · -- finite `τ`: the space is finite and discrete
    obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity (Set.univ : Set X)
    have hDτ : #D ≤ τ := hDc ▸ hτ Set.univ dense_univ
    have hZd := Dense.dense_image_subtypeVal dense_univ hD
    have hZfin : (Subtype.val '' D).Finite :=
      lt_aleph0_iff_set_finite.1 (mk_image_le.trans_lt (hDτ.trans_lt hfin))
    have hZ : Subtype.val '' D = Set.univ :=
      hZfin.isClosed.closure_eq.symm.trans hZd.closure_eq
    have hX : #X ≤ τ := by
      rw [← mk_univ, ← hZ]
      exact mk_image_le.trans hDτ
    have : Finite X := lt_aleph0_iff_finite.1 (hX.trans_lt hfin)
    have hP : IsPiBase (range fun x : X ↦ ({x} : Set X)) := by
      refine ⟨?_, fun V _ ⟨x, hx⟩ ↦ ⟨{x}, mem_range_self x, singleton_subset_iff.2 hx⟩⟩
      rintro _ ⟨x, rfl⟩
      exact ⟨isOpen_discrete _, singleton_nonempty x⟩
    exact (topPiWeight_le_mk hP).trans (mk_range_le.trans hX) |>.not_gt hlt
  · obtain ⟨P, hP, -⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
    obtain ⟨κ, hκreg, hτκ, -, p, hp, hprop⟩ := exists_not_isSmall_of_lt hinf hP
      fun Q hQ ↦ hlt.trans_le (topPiWeight_le_mk hQ)
    obtain ⟨Y, hYd, hY⟩ := exists_dense_forall_not_dense (ι := Unit) (fun _ ↦ κ)
      (fun _ ↦ hinf.trans_lt hτκ) (fun _ ↦ hκreg) (fun _ ↦ p) (fun _ ↦ hp) (fun _ ↦ hprop)
      fun i ↦ by
        rw [mk_eq_zero_iff.2 ⟨fun x ↦ (Subsingleton.elim x.val.fst i ▸ x.property).false⟩]
        exact hκreg.pos
    obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity Y
    exact hY _ image_val_subset () (mk_image_le.trans_lt (hDc ▸ (hτ Y hYd).trans_lt hτκ))
      (Dense.dense_image_subtypeVal hYd hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp2546
