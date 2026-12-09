/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition

/-!
# Continuity of Jones's set function `T` implies continuity of `K`

For a continuum `X` and `A ⊆ X`, Jones's set function `K(A)` is the intersection of all
subcontinua `W` of `X` with `A ⊆ int W`. We prove:

* `isOpen_jonesK_subset`: on every compact Hausdorff connected space, `K` is upper
  semicontinuous on the Vietoris hyperspace `2^X`;
* `JonesTCont.isOpen_jonesK_inter`: if `T` is continuous, `K` is lower semicontinuous;
* `JonesTCont.continuous_vjonesK`: hence, if `T` is continuous, so is `K`.

The lower semicontinuity uses only two consequences of the continuity of `T`: the symmetry
`y ∈ T({x}) ↔ x ∈ T({y})` and the openness of `{x | T({x}) ∩ U ≠ ∅}` for open `U` (from
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`). Given
`p ∈ K(A) ∩ U`, either `p` lies in `T({a})` for some `a ∈ A`, and then every `A'` near `A` has a
point `a'` with `T({a'}) ⊆ K(A')` meeting `U`; or no `T({a})` contains `p`, and then by symmetry
finitely many subcontinua `C_j` missing `p` have interiors covering `A`. For every `A'` meeting
each `int C_j`, a subcontinuum `W` with `A' ⊆ int W` and `p ∉ W` would give the subcontinuum
`W ∪ ⋃ C_j` with `A` in its interior and `p` outside it, so `p ∈ K(A')`.

This answers Bellamy's Problem 149 in the continuum-theory list of W. Lewis, *Problems from
Topology Proceedings* (2003). The deduction of the continuity of `K` from the symmetry above is
our own argument; no published source recording the answer was found. S. Macías, *A note on the
set functions T and K*, Topology Proc. 46 (2015) 55–65, and his book *Set Function T* (Springer,
2021) were not obtained and may treat the question. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- Jones's set function `K(A)`: the intersection of all compact connected sets `W` with
`A ⊆ interior W`. -/
def jonesK (A : Set X) : Set X :=
  ⋂₀ {W : Set X | IsCompact W ∧ IsConnected W ∧ A ⊆ interior W}

/-- Membership in `K(A)`, unfolded. -/
theorem mem_jonesK {A : Set X} {x : X} :
    x ∈ jonesK A ↔ ∀ W : Set X, IsCompact W → IsConnected W → A ⊆ interior W → x ∈ W :=
  ⟨fun h W hc hn hA => h W ⟨hc, hn, hA⟩, fun h W ⟨hc, hn, hA⟩ => h W hc hn hA⟩

/-- `A ⊆ K(A)`. -/
theorem subset_jonesK (A : Set X) : A ⊆ jonesK A :=
  fun _ ha => mem_jonesK.2 fun _ _ _ hA => interior_subset (hA ha)

/-- `K(A)` is closed in a Hausdorff space. -/
theorem isClosed_jonesK [T2Space X] (A : Set X) : IsClosed (jonesK A) :=
  isClosed_sInter fun _ hW => hW.1.isClosed

/-- `K` as a self-map of `2^X`. -/
def vjonesK [T2Space X] (A : VietorisHyperspace X) : VietorisHyperspace X :=
  ⟨jonesK A.val, isClosed_jonesK _, A.property.2.mono (subset_jonesK _)⟩

/-- The underlying set of `vjonesK A`. -/
theorem vjonesK_val [T2Space X] (A : VietorisHyperspace X) : (vjonesK A).val = jonesK A.val :=
  rfl

/-- **Upper semicontinuity of `K`.** On a compact Hausdorff space, the set of `A ∈ 2^X` with
`K(A) ⊆ U` is open, for open `U`. -/
theorem isOpen_jonesK_subset [T2Space X] [CompactSpace X] {U : Set X} (hU : IsOpen U) :
    IsOpen {A : VietorisHyperspace X | jonesK A.val ⊆ U} := by
  refine isOpen_iff_forall_mem_open.2 fun A hA => ?_
  set 𝒲 := {W : Set X | IsCompact W ∧ IsConnected W ∧ A.val ⊆ interior W}
  have hst : Disjoint Uᶜ (⋂ W : 𝒲, (W : Set X)) := by
    rw [← sInter_eq_iInter]
    exact Set.disjoint_left.2 fun x hxU hxK => hxU (hA hxK)
  obtain ⟨u, hu⟩ := hU.isClosed_compl.isCompact.elim_finite_subfamily_closed
    (fun W : 𝒲 => (W : Set X)) (fun W => W.property.1.isClosed) hst
  refine ⟨{B | B.val ⊆ ⋂ W ∈ u, interior (W : Set X)}, fun B hB x hx => ?_,
    OpenProblems.Solutions.WijsmanBaire.isOpen_upper
      (isOpen_biInter_finset fun _ _ => isOpen_interior),
    subset_iInter₂ fun W _ => W.property.2.2⟩
  by_contra hxU
  refine Set.disjoint_left.1 hu hxU (mem_iInter₂.2 fun W hW => ?_)
  exact mem_jonesK.1 hx W W.property.1 W.property.2.1 (hB.trans (iInter₂_subset W hW))

namespace JonesTCont

variable [T2Space X] [CompactSpace X] [ConnectedSpace X]

/-- If `T` is continuous, `a ∈ A` and `z ∈ T({a})`, then `z ∈ K(A)`. -/
theorem mem_jonesK_of_mem_jonesT (h : JonesTCont X) {A : Set X} {a z : X} (ha : a ∈ A)
    (hz : z ∈ jonesT ({a} : Set X)) : z ∈ jonesK A := by
  refine mem_jonesK.2 fun W hWc hWn hAW => ?_
  obtain ⟨w, hwW, hw⟩ := (h.mem_jonesT_singleton_comm.1 hz) W hWc hWn (hAW ha)
  exact (mem_singleton_iff.1 hw) ▸ hwW

/-- **Lower semicontinuity of `K`.** If `T` is continuous, the set of `A ∈ 2^X` with `K(A)`
meeting `U` is open, for open `U`. -/
theorem isOpen_jonesK_inter (h : JonesTCont X) {U : Set X} (hU : IsOpen U) :
    IsOpen {A : VietorisHyperspace X | (jonesK A.val ∩ U).Nonempty} := by
  refine isOpen_iff_forall_mem_open.2 fun A ⟨p, hpK, hpU⟩ => ?_
  by_cases hT : ∃ a ∈ A.val, p ∈ jonesT ({a} : Set X)
  · -- `p` lies in the block of a point of `A`.
    obtain ⟨a, ha, hpa⟩ := hT
    refine ⟨{B | (B.val ∩ {x | (jonesT ({x} : Set X) ∩ U).Nonempty}).Nonempty},
      fun B ⟨b, hb, z, hz, hzU⟩ => ⟨z, mem_jonesK_of_mem_jonesT h hb hz, hzU⟩,
      OpenProblems.Solutions.WijsmanBaire.isOpen_lower (h.isOpen_singleton_inter hU),
      ⟨a, ha, p, hpa, hpU⟩⟩
  · -- Otherwise every point of `A` has a subcontinuum neighbourhood missing `p`.
    push Not at hT
    have hC : ∀ a ∈ A.val, ∃ C : Set X,
        IsCompact C ∧ IsConnected C ∧ a ∈ interior C ∧ p ∉ C := by
      intro a ha
      have hap : a ∉ jonesT ({p} : Set X) := fun hap => hT a ha (h.mem_jonesT_singleton_comm.1 hap)
      obtain ⟨C, hCc, hCn, haC, hCp⟩ := notMem_jonesT.1 hap
      exact ⟨C, hCc, hCn, haC, fun hpC => Set.disjoint_left.1 hCp hpC rfl⟩
    choose! C hCc hCn hCa hCp using hC
    obtain ⟨t, htA, hcov⟩ := A.property.1.isCompact.elim_nhds_subcover (fun a => interior (C a))
      fun a ha => isOpen_interior.mem_nhds (hCa a ha)
    refine ⟨⋂ a ∈ t, {B | (B.val ∩ interior (C a)).Nonempty}, fun B hB => ⟨p, ?_, hpU⟩,
      isOpen_biInter_finset fun a _ =>
        OpenProblems.Solutions.WijsmanBaire.isOpen_lower isOpen_interior,
      mem_iInter₂.2 fun a ha => ⟨a, htA a ha, hCa a (htA a ha)⟩⟩
    have hB' : ∀ a ∈ t, (B.val ∩ interior (C a)).Nonempty := fun a ha => mem_iInter₂.1 hB a ha
    refine mem_jonesK.2 fun W hWc hWn hBW => ?_
    by_contra hpW
    set W' := W ∪ ⋃ a ∈ t, C a
    have hW'c : IsCompact W' :=
      hWc.union (t.isCompact_biUnion fun a ha => hCc a (htA a ha))
    obtain ⟨w₀, hw₀⟩ := hWn.nonempty
    have hW'n : IsConnected W' := by
      refine ⟨⟨w₀, Or.inl hw₀⟩, isPreconnected_of_forall w₀ fun y hy => ?_⟩
      rcases hy with hyW | hy
      · exact ⟨W, subset_union_left, hw₀, hyW, hWn.isPreconnected⟩
      · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hy
        obtain ⟨b, hbB, hbC⟩ := hB' a ha
        refine ⟨W ∪ C a, union_subset_union_right _ (subset_biUnion_of_mem (u := C) ha),
          Or.inl hw₀, Or.inr hya, ?_⟩
        exact hWn.isPreconnected.union b (interior_subset (hBW hbB)) (interior_subset hbC)
          (hCn a (htA a ha)).isPreconnected
    have hAW' : A.val ⊆ interior W' := fun x hx => by
      obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov hx)
      exact interior_mono (subset_union_right.trans' (subset_biUnion_of_mem (u := C) ha)) hxa
    rcases mem_jonesK.1 hpK W' hW'c hW'n hAW' with hp | hp
    · exact hpW hp
    · obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.1 hp
      exact hCp a (htA a ha) hpa

/-- **Continuity of `K`.** If Jones's set function `T` is continuous on a compact Hausdorff
connected space, so is `K`, as a self-map of the Vietoris hyperspace `2^X`. -/
theorem continuous_vjonesK (h : JonesTCont X) : Continuous (vjonesK (X := X)) :=
  continuous_vietoris_iff.2 ⟨fun _ hU => isOpen_jonesK_subset hU,
    fun _ hU => isOpen_jonesK_inter h hU⟩

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
