/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.IterandForm
public import TopologyByExample.Forcing.JointFar.Append
import TopologyByExample.Forcing.FreePoints.Delay
import TopologyByExample.Forcing.FreePoints.IterandPoset
import TopologyByExample.Forcing.NoNewReals.Sequences
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Free sets of points after a totally proper forcing

Every old point family remains a point family after a totally proper forcing
because the forcing adds no countable sequences. Under CH we can therefore
append one step to add an uncountable free set for every old point family.
We use the same formula for the last factor and for the entire composition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.FreeCopy

open TransitiveModel ProperIteration NamedOrder RowHitting PartitionForcing

/-- A formula on the ordering relation alone. -/
@[expose] def Frees (V : Set ZFSet.{u}) (r : ZFSet.{u}) : Prop :=
  FreeingForm V (vars r r fun _ ↦ r)

theorem pure_frees (i : ℕ) : PureFormula fun V (ρ : ℕ → ZFSet.{u}) ↦ Frees V (ρ i) := by
  refine (pure_freeingForm.reindex fun _ ↦ i).of_iff fun _ _ _ _ ↦ ?_
  unfold Frees
  refine Iff.of_eq (congrArg _ ?_)
  funext j
  rcases j with _ | _ | j <;> rfl

/-- The formula applies to any poset with largest element `∅`. -/
theorem frees_iff {N : CTM.{u}} {P : ForcingPoset N.carrier} (ho : P.one = ∅) :
    Frees N.carrier P.le ↔ (IsPicIn N.carrier P ∧ TotallyProper N.carrier P) ∧
      ∀ T ∈ N.carrier, ∀ F ∈ N.carrier, IsPointFamilyIn N.carrier T F →
        ∀ H (hH : IsGeneric P H), HasFreeSubset (N.extend _ hH).carrier T := by
  have hs : IsOrderOn P.P P.le :=
    ⟨P.le_subset, ho ▸ P.le_refl _ P.one_mem_P,
      fun x hx y hy _ ↦ ⟨⟨P.le_refl _ hx, P.le_refl _ hy⟩, ho ▸ P.le_one _ hx⟩,
      fun _ _ _ _ _ _ h k ↦ P.le_trans h k⟩
  have he : P = orderPoset P.P_mem P.le_mem hs :=
    ForcingPoset.ext_fields (ZFSet.ext fun x ↦
      ⟨fun hx ↦ mem_orderPoset.mpr ⟨hx, P.le_refl _ hx⟩, fun hx ↦ (mem_orderPoset.mp hx).1⟩)
      rfl ho
  rw [he]
  exact freeingForm_iff N (a := P.le) (par := fun _ ↦ P.le) P.P_mem P.le_mem hs

/-- A totally proper forcing with the isomorphism condition adds free sets to
all point families at once. -/
theorem exists_frees (N : CTM.{u}) (hc : CHIn N.carrier) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ Frees N.carrier Q.le := by
  have h1 := aleph1In_mem (M := N.carrier)
  have h1s : aleph1In N.carrier ∈ PartitionForcing.Small N.carrier :=
    ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In
  have h : powersetIn N.carrier (aleph1In N.carrier) ⊆ PartitionForcing.Small N.carrier :=
    fun _ h ↦ let ⟨hx, hs⟩ := (mem_powersetIn h1).mp h; small_subset hx h1s hs
  obtain ⟨r, hr, ho, hp, hf⟩ := exists_order_all N hc small_mem (fun _ ha _ hb ↦ small_pair ha hb)
    (hasInjectionIn_of_subset (powersetIn_mem h1) h)
  exact ⟨orderPoset (pairs_mem small_mem) hr ho, rfl,
    (frees_iff rfl).mpr ⟨hp, fun T hT F hF ht H hH ↦ hf H hH T hT F hF ht⟩⟩

/-- Append a step adding uncountable free subsets. -/
theorem append_points {N : CTM.{u}} (hc : CHIn N.carrier) {P : ForcingPoset N.carrier}
    (h0 : P.one = ∅) (hp : IsPicIn N.carrier P) (ht : TotallyProper N.carrier P) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ Frees N.carrier Q.le ∧
      ∀ H (hH : IsGeneric Q H), ∃ G, ∃ hG : IsGeneric P G,
        (N.extend _ hG).carrier ⊆ (N.extend _ hH).carrier := by
  obtain ⟨D, -, -, hD⟩ := exists_forcedPoset (pure_frees 1) P (c := fun _ ↦ ∅)
    (fun _ ↦ empty_mem _) (fun _ ↦ isName_empty _) fun G hG ↦ by
      have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
      apply exists_frees
      rw [CHIn, ht.hasMasters.noNew.reals hG, proper_preserves_aleph1 N P hp.proper hG]
      obtain ⟨e, he, hi⟩ := hc
      exact ⟨e, hsub he, hi⟩
  have hd (G) (hG : IsGeneric P G) := (frees_iff (hD G hG).1).mp (hD G hG).2
  obtain ⟨Q, ho, hp', ht', hQ⟩ := FarRelationRows.Joint.append_poset h0 hp ht D
    (fun G hG ↦ (hd G hG).1.1) (fun G hG ↦ (hd G hG).1.2)
  refine ⟨Q, ho, (frees_iff ho).mpr ⟨⟨hp', ht'⟩, fun T hT F hF hf H hH ↦ ?_⟩, fun H hH ↦ ?_⟩
  · obtain ⟨G, hG, K, hK, he⟩ := hQ H hH
    have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    rw [he]
    exact (hd G hG).2 T (hsub hT) F (hsub hF)
      (hf.mono hT hF (noSequences_of_totallyProper ht G hG)) K hK
  · obtain ⟨G, hG, K, hK, he⟩ := hQ H hH
    exact ⟨G, hG, he ▸ subset_genericExtension _ hK.one_mem⟩

end TopologyByExample.Forcing.PointProduct.FreeCopy
