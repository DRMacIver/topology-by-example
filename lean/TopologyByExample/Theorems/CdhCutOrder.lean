/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhCutSides
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishHomogeneousBijection
import TopologyByExample.Theorems.OrderIntervals
import TopologyByExample.Theorems.SeparableCdhOrbits
import TopologyByExample.Theorems.ExistingCharacterisations

/-!
# Connected Polish CDH spaces with a cut point

The two sides of each cut are the open rays of a linear order. Its order topology is
coarser, connected and locally compact. Every homeomorphism of the original space acts
continuously on this ordered space, because the sides are the components of punctures.
The Baire argument for homogeneous Polish spaces therefore identifies the two topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [t : TopologicalSpace X]

private theorem baire_of_connected_order [LinearOrder X] [OrderTopology X]
    [ConnectedSpace X] [NoMaxOrder X] : BaireSpace X := by
  let := conditionallyCompleteLinearOrderOfExistsIsLUB X fun _ ↦
    BookOrderTopology.exists_isLUB_of_preconnected
  have : WeaklyLocallyCompactSpace X := weaklyLocallyCompactSpace_of_compactIccSpace
  infer_instance

/-- A separation of a puncture is also open in the order topology if both rays are
connected in the original topology. -/
private theorem open_side [LinearOrder X]
    (ho : ∀ p : X, IsOpen[Preorder.topology X] (Iio p) ∧ IsOpen[Preorder.topology X] (Ioi p))
    (hc : ∀ p : X, IsConnected (Iio p) ∧ IsConnected (Ioi p))
    {p : X} {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (he : U ∪ V = {p}ᶜ) : IsOpen[Preorder.topology X] U := by
  apply (@isOpen_iff_forall_mem_open X (Preorder.topology X) U).mpr
  intro x hx
  have hsub (S : Set X) (hS : IsConnected S) (hp : p ∉ S) (h : x ∈ S) : S ⊆ U := by
    have hcov : S ⊆ U ∪ V := by
      rw [he]
      exact fun y hy e ↦ hp ((show y = p from e) ▸ hy)
    have hdisj : S ∩ (U ∩ V) = ∅ := by rw [disjoint_iff_inter_eq_empty.mp hd, inter_empty]
    have hor := isPreconnected_iff_subset_of_disjoint.mp hS.isPreconnected U V hu hv hcov hdisj
    exact hor.resolve_right fun h' ↦ disjoint_left.mp hd hx (h' h)
  have hxp : x ≠ p := he.subset (Or.inl hx)
  rcases hxp.lt_or_gt with h | h
  · exact ⟨Iio p, hsub _ (hc p).1 (lt_irrefl _) h, (ho p).1, h⟩
  · exact ⟨Ioi p, hsub _ (hc p).2 (lt_irrefl _) h, (ho p).2, h⟩

/-- A linear order with nonempty connected open rays induces the topology on a connected
homogeneous Polish space. -/
public theorem orderTopology_of_connected_rays [LinearOrder X] [PolishSpace X]
    [HomogeneousSpace X] [ConnectedSpace X]
    (h : ∀ a : X, IsOpen (Iio a) ∧ IsConnected (Iio a) ∧ IsOpen (Ioi a) ∧ IsConnected (Ioi a)) :
    OrderTopology X := by
  have hOrd := @OrderTopology.mk X (Preorder.topology X) _ rfl
  have he : Continuous[t, Preorder.topology X] (id : X → X) :=
    (@OrderTopology.continuous_iff X X (Preorder.topology X) _ hOrd t id).mpr
      fun a ↦ ⟨(h a).2.2.1, (h a).1⟩
  have ho : ∀ a : X, IsOpen[Preorder.topology X] (Iio a) ∧
      IsOpen[Preorder.topology X] (Ioi a) := by
    let := Preorder.topology X
    exact fun _ ↦ ⟨isOpen_Iio, isOpen_Ioi⟩
  have hc : ∀ a : X, IsConnected (Iio a) ∧ IsConnected (Ioi a) :=
    fun a ↦ ⟨(h a).2.1, (h a).2.2.2⟩
  have hg (g : X ≃ₜ X) : Continuous[Preorder.topology X, Preorder.topology X] g := by
    apply (@OrderTopology.continuous_iff X X (Preorder.topology X) _ hOrd
      (Preorder.topology X) g).mpr
    intro a
    have hd : Disjoint (g ⁻¹' Iio a) (g ⁻¹' Ioi a) :=
      disjoint_left.mpr fun _ hl hr ↦ lt_asymm hl hr
    have hu : g ⁻¹' Iio a ∪ g ⁻¹' Ioi a = {g.symm a}ᶜ := by
      ext x
      change g x < a ∨ a < g x ↔ x ≠ g.symm a
      rw [← ne_iff_lt_or_gt]
      exact not_congr g.eq_symm_apply.symm
    exact ⟨open_side ho hc ((h a).2.2.1.preimage g.continuous) ((h a).1.preimage g.continuous)
      hd.symm ((union_comm _ _).trans hu), open_side ho hc ((h a).1.preimage g.continuous)
        ((h a).2.2.1.preimage g.continuous) hd hu⟩
  have : NoMaxOrder X := ⟨fun x ↦ (hc x).2.nonempty⟩
  have hcon := @Function.Surjective.connectedSpace X X t _ (Preorder.topology X) id
    Function.surjective_id he
  have := @baire_of_connected_order X (Preorder.topology X) _ hOrd hcon inferInstance
  have hi : Continuous[Preorder.topology X, t] (id : X → X) :=
    @continuous_symm_of_homogeneous X X t (Preorder.topology X) _ _ _ _ (Equiv.refl X) he hg
  exact ⟨le_antisymm (continuous_id_iff_le.mp he) (continuous_id_iff_le.mp hi)⟩

/-- A connected Polish CDH space with a cut point is homeomorphic to the real line. -/
public theorem cdh_cutPoint_real [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X] [HasCutPoint X] : Nonempty (X ≃ₜ ℝ) := by
  have : HomogeneousSpace X := SeparableCdhOrbits.homogeneousSpace
  have : CutPointSpace X := HasCutPoint.cutPointSpace
  have hn : ¬Subsingleton X := fun _ ↦
    (CutPointSpace.cut (Classical.arbitrary X)) (Set.Subsingleton.isPreconnected
      Set.subsingleton_of_subsingleton)
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨o, hr, -⟩ := linearOrder_openRays_of_two_sides (CdhCut.two_sides (X := X))
    (CdhCut.not_mutual_branch_of_two_components CdhCut.two_sides)
  exact Characterisations.connected_separable_lots_homogeneous_nontrivial
    ⟨o, orderTopology_of_connected_rays hr⟩ hn

end TopologyByExample.PolishSpaces
