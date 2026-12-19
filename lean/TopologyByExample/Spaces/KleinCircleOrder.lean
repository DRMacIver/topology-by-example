/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KleinOrder
public import TopologyByExample.Spaces.IcosahedralComplexCW
public import TopologyByExample.Theorems.CWSphereGadgets

/-!
# An aspherical complex with torsion in homology and Euler characteristic −1

Glue the sixteen-point quotient to a four-point circle at a common maximal
point. The two suborders are open, so the open wedge theorem gives
asphericity. Positive homology splits across this wedge, retaining the
torsion of the quotient. McCord's comparison transfers the calculation to
the compact order complex.

The order embeddings and Euler characteristic argument follow `AbelianOrderBases`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.KleinCircleOrder

open CWComplexes FinitePoset FinitePoset.Pi1Cert.Examples

/-- Point 18 is both the last point of the quotient and the last point of the circle. -/
def code : Code :=
  ⟨[1, 2, 4, 8, 19, 35, 76, 140, 261, 522, 1029, 2058, 4959, 9135, 19567,
    32768, 65536, 229376, 363679], by decide +kernel⟩

private theorem summand {k : Code} {m : ℕ} {e : List ℕ} (h : code.embedCheck k e m = true) :
    Nonempty ((↑(code.maskSet m) : Set code.Space) ≃ₜ k.Space) := by
  obtain ⟨f, hf⟩ := Code.exists_equiv_of_embedCheck h
  exact ⟨(finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm⟩

/-- Both open summands are aspherical, and the first contributes torsion. -/
theorem wedge : PathConnectedSpace code.Space ∧ AsphericalSpace code.Space ∧
    ¬TorsionFreeHomologySpace code.Space := by
  let p : code.Space := ⟨18, by decide⟩
  have h := Code.wedge_of_masks (c := code) (m := 294911) (n := 491520) p (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl
  obtain ⟨a⟩ := summand (show code.embedCheck KleinOrder.code
    [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 18] 294911 = true by decide +kernel)
  obtain ⟨b⟩ := summand (show code.embedCheck circle4Code [15, 16, 17, 18] 491520 = true by
    decide +kernel)
  have := KleinOrder.pathConnected
  have := circle4_pathConnectedSpace
  have := a.symm.surjective.pathConnectedSpace a.symm.continuous
  have := b.symm.surjective.pathConnectedSpace b.symm.continuous
  have hj (x : code.Space) : Joined p x := ⟨(h.route x).choose⟩
  have ht : PathConnectedSpace code.Space := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  refine ⟨ht, h.asphericalSpace_iff_finite.mpr ⟨?_, ?_⟩, ?_⟩
  · exact (asphericalSpace_iff_of_homotopyEquiv a.toHomotopyEquiv).mpr KleinOrder.asph
  · exact (asphericalSpace_iff_of_homotopyEquiv b.toHomotopyEquiv).mpr
      (asphericalSpace_of_heightAtMostOne (by decide +kernel))
  · exact fun hf ↦ KleinOrder.homology ((PerfectWedge.torsion h a b).mp hf).1

/-- The nineteen-point wedge has 52 strict comparable pairs and 32 three-point chains. -/
theorem number : FiniteT0.eulerNumber code.Space = -1 := by
  rw [Code.eulerNumber_space]
  decide +kernel

/-- The geometric realization of the chains in the wedge order. -/
abbrev Space := FiniteT0.OrderRealization code.Space

/-- The open simplices form a finite cell structure. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- The finitely many closed simplices cover the realization. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- Each point joins the common vertex by a path. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := wedge.1
  exact FiniteT0.orderRealization_pathConnected code.Space

/-- McCord's comparison preserves the higher homotopy groups. -/
theorem asph : AsphericalSpace Space := by
  let : PartialOrder code.Space := specializationOrder code.Space
  let : Fintype code.Space := Fintype.ofFinite code.Space
  let : Topology.IsUpperSet code.Space := FiniteT0.isUpperSet_specializationOrder code.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := code.Space)
  exact (@McCord.Realization.asphericalSpace_iff code.Space (specializationOrder code.Space)
    (Fintype.ofFinite code.Space)).mpr
      ((asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mpr wedge.2.1)

/-- Torsion in integral homology survives realization. -/
theorem homology : ¬TorsionFreeHomologySpace Space := by
  intro h
  refine wedge.2.2 ⟨fun n x k hk hx ↦ ?_⟩
  let e := (FiniteT0.singularHomologyOrderRealizationEquiv code.Space ℤ n).symm
  apply e.injective
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- A point cannot have torsion in its integral homology. -/
theorem nontrivial : Nontrivial Space := by
  have := pathConnected
  by_contra hn
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace Space := nonempty_subsingleton_contractible
  have : AcyclicSpace Space := contractible_acyclic
  exact homology acyclic_torsionFreeHomology

/-- The rational Betti numbers of the realization are those of the finite space. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space := by
  rintro ⟨N, hvan, hfin, hsum⟩
  have hn : ¬EulerCharacteristicZeroSpace code.Space := by
    rw [FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, number]
    decide
  let e := FiniteT0.singularHomologyOrderRealizationEquiv code.Space ℚ
  refine hn ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  · convert hsum using 2 with n _
    rw [(e n).finrank_eq]

/-- One point per open simplex gives finitely many representatives up to isotopy. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

end TopologyByExample.KleinCircleOrder
