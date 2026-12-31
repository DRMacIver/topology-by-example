/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVSouth

/-!
# Inclusion of the stabilizer in low homology

The stabilizer enters the southern piece after a fixed left translation.
The second coordinate in the trivialization recovers it. Consequently
stabilizer inclusion induces an isomorphism in positive degrees below
the dimension of the equator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set CWGBundle

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)] [IsTopologicalGroup G]

/-- Inclusion of the stabilizer, as a continuous map. -/
def fibre : C(d.H, G) := ⟨Subtype.val, continuous_subtypeVal⟩

omit [ContinuousSMul G (S E)] [IsTopologicalGroup G] in
theorem pole_south (h : d.H) : d.proj (d.south (-d.pole) * h.val) = -d.pole := by
  rw [d.proj_mul]
  exact d.south_spec _ (ne_neg_of_mem_unit_sphere ℝ d.pole).symm

/-- Translation into the fibre over the south pole. -/
def toSouth : C(d.H, B d) :=
  let p : d.V := ⟨-d.pole, (ne_neg_of_mem_unit_sphere ℝ d.pole).symm⟩
  (d.triv d.V d.south d.continuous_south d.south_spec).symm.toContinuousMap.comp
    ⟨fun h ↦ (p, h), continuous_const.prodMk continuous_id⟩

theorem south_section : (southern d).toFun.comp (toSouth d) = ContinuousMap.id _ := by
  apply ContinuousMap.ext
  intro h
  apply Subtype.ext
  change (d.south (d.proj (d.south (-d.pole) * h.val)))⁻¹ *
    (d.south (-d.pole) * h.val) = h.val
  rw [pole_south, inv_mul_cancel_left]

theorem toSouth_bijective (n : ℕ) : Function.Bijective (push (toSouth d) n) := by
  apply ((push_bijective (southern d) n).of_comp_iff' _).mp
  have he : push (southern d).toFun n ∘ push (toSouth d) n = id := by
    funext x
    rw [Function.comp_apply, push_comp, south_section, push_id, id_eq]
  rw [he]
  exact Function.bijective_id

theorem fibre_bijective_low [PathConnectedSpace d.H] {k n : ℕ}
    (s : d.Equator ≃ₜ EuclSphere k) (hn : n + 1 < k) :
    Function.Bijective (push (fibre d) (n + 1)) := by
  let t := (Homeomorph.mulLeft (d.south (-d.pole))).toHomotopyEquiv
  apply ((push_bijective t (n + 1)).of_comp_iff' _).mp
  have he : push t.toFun (n + 1) ∘ push (fibre d) (n + 1) =
      push (mvInclVToX (B d)) (n + 1) ∘ push (toSouth d) (n + 1) := by
    funext x
    rw [Function.comp_apply, Function.comp_apply, push_comp, push_comp]
    rfl
  rw [he]
  exact (south_bijective_low d s hn).comp (toSouth_bijective d _)

end TopologyByExample.CWGMV
