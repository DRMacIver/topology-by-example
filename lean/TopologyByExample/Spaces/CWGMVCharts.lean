/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVAxes
public import TopologyByExample.Spaces.CWGMVEquator
public import TopologyByExample.Spaces.CWGMVNaturality

/-!
# The intersection maps for a bundle over a sphere

Use the northern coordinates to identify the overlap up to homotopy
with the product of the equator and the fibre. In these coordinates
projection to the base forgets the fibre coordinate, the map to the
northern piece forgets the equatorial coordinate, and the map to the
southern piece restricts to the transition function on the first axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set CWGBundle

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)]

/-- The orbit projection as a continuous map. -/
def project : C(G, S E) := ⟨d.proj, d.continuous_proj⟩

/-- Northern piece. -/
abbrev A := project d ⁻¹' d.U

/-- Southern piece. -/
abbrev B := project d ⁻¹' d.V

theorem openA : IsOpen (A d) := isOpen_compl_singleton.preimage d.continuous_proj

theorem openB : IsOpen (B d) := isOpen_compl_singleton.preimage d.continuous_proj

theorem coverAB : A d ∪ B d = univ := by rw [A, B, ← preimage_union, cover, preimage_univ]

variable [IsTopologicalGroup G]

/-- Homotopy equivalence from the northern piece to the fibre. -/
def northern : ContinuousMap.HomotopyEquiv (A d) d.H :=
  have : ContractibleSpace d.U := punctured (-d.pole)
  (d.triv d.U d.north d.continuous_north d.north_spec).toHomotopyEquiv.trans
    (prodContractibleSndHomotopyEquiv _ _)

/-- Homotopy equivalence from the southern piece to the fibre. -/
def southern : ContinuousMap.HomotopyEquiv (B d) d.H :=
  have : ContractibleSpace d.V := punctured d.pole
  (d.triv d.V d.south d.continuous_south d.south_spec).toHomotopyEquiv.trans
    (prodContractibleSndHomotopyEquiv _ _)

/-- The northern trivialization restricted to the equator. -/
def strip : ContinuousMap.HomotopyEquiv (d.Equator × d.H) ↥(A d ∩ B d) :=
  (homotopyEquivProdRight (equatorEquiv d)).trans
    ((d.triv (d.U ∩ d.V) d.north (d.continuous_north.mono inter_subset_left)
      (fun x hx ↦ d.north_spec x hx.1)).symm.toHomotopyEquiv)

theorem pathConnected (x : d.Equator) [PathConnectedSpace d.H] : PathConnectedSpace G := by
  rw [pathConnectedSpace_iff_univ, ← coverAB d]
  have hA := isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnectedSpace_of_homotopyEquiv (northern d))
  have hB := isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnectedSpace_of_homotopyEquiv (southern d))
  exact hA.union hB ⟨_, ((strip d).toFun (x, 1)).property⟩

omit [IsTopologicalGroup G] [ContinuousSMul G (S E)] in
private theorem strip_proj (x : d.Equator) (h : d.H) :
    d.proj (d.north ((equatorEquiv d).toFun x) * h.val) =
    ((equatorEquiv d).toFun x).val :=
  (d.proj_mul _ h).trans (d.north_spec _ ((equatorEquiv d).toFun x).property.1)

theorem strip_project : (restrict (project d) (d.U ∩ d.V)).comp (strip d).toFun =
    (equatorEquiv d).toFun.comp ContinuousMap.fst := by
  apply ContinuousMap.ext
  intro z
  exact Subtype.ext (strip_proj d z.1 z.2)

theorem strip_north : ((northern d).toFun.comp (mvInclUVToU (A d) (B d))).comp
    (strip d).toFun = ContinuousMap.snd := by
  apply ContinuousMap.ext
  rintro ⟨x, h⟩
  apply Subtype.ext
  change (d.north (d.proj (d.north ((equatorEquiv d).toFun x) * h.val)))⁻¹ *
    (d.north ((equatorEquiv d).toFun x) * h.val) = h.val
  rw [strip_proj, inv_mul_cancel_left]

theorem strip_transition : (((southern d).toFun.comp (mvInclUVToV (A d) (B d))).comp
    (strip d).toFun).comp (axis d.Equator (1 : d.H)) = d.transition := by
  apply ContinuousMap.ext
  intro x
  apply Subtype.ext
  change (d.south (d.proj (d.north ((equatorEquiv d).toFun x) * (1 : d.H).val)))⁻¹ *
    (d.north ((equatorEquiv d).toFun x) * (1 : d.H).val) = (d.transition x).val
  rw [strip_proj, equatorEquiv_apply, Subgroup.coe_one, mul_one, d.transition_val]

theorem north_map {n : ℕ} (x : H (d.Equator × d.H) n) :
    push (northern d).toFun n (push (mvInclUVToU (A d) (B d)) n
      (push (strip d).toFun n x)) = push ContinuousMap.snd n x := by
  rw [push_comp, push_comp, strip_north]

theorem south_map {n : ℕ} (x : H d.Equator n) :
    push (southern d).toFun n (push (mvInclUVToV (A d) (B d)) n
      (push (strip d).toFun n (push (axis d.Equator (1 : d.H)) n x))) =
      push d.transition n x := by
  rw [push_comp, push_comp, push_comp, strip_transition]

end TopologyByExample.CWGMV
