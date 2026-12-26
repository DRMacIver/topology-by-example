/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.Scheme
public import TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Forcing.Boolean.Joint.Names
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.RandomSouslin.QSet

/-!
# No partition into closed sets after adding random reals

Let every point-countable family of `ℵ₁` closed sets, nowhere dense in some perfect set, omit a
point of the model `M`. We show that Cantor space is not a union of `ℵ₁` disjoint nonempty closed
sets in the extensions of `M` by random reals. A partition would give a spread in the extension. A
condition forces this, as the points of `M`, the countable ordinals and the finite binary sequences
form sets of `M`. This was refuted in the first file.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

/-- The generic set `Γ` contains a condition which is related by `E` to the pair `(i, t)`. -/
private def InRow (Γ Z E i t : ZFSet.{u}) : Prop :=
  ∃ p ∈ Γ, ∃ z ∈ Z, z = ZFSet.pair i t ∧ ZFSet.pair p z ∈ E

private theorem pureDelta0_inRow (g Z E i t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    InRow (ρ g) (ρ Z) (ρ E) (ρ i) (ρ t)) :=
  PureDelta0.bex g (PureDelta0.bex (Z + 1)
    ((PureDelta0.isPair (i + 2) (t + 2) 0).and (PureDelta0.pair_mem 1 0 (E + 2))))

/-- The rows read off from `Γ` form a spread. -/
private def SpreadOn (Γ W B C w L Z E : ZFSet.{u}) : Prop :=
  (∀ i ∈ W, ∀ t ∈ B, ∀ s ∈ B, s ⊆ t → InRow Γ Z E i t → InRow Γ Z E i s) ∧
  (∀ y ∈ C, ∀ i ∈ W, ∀ j ∈ W, (∀ t ∈ B, t ⊆ y → InRow Γ Z E i t) →
    (∀ t ∈ B, t ⊆ y → InRow Γ Z E j t) → i = j) ∧
  (∀ y ∈ C, ∃ i ∈ W, ∀ t ∈ B, t ⊆ y → InRow Γ Z E i t) ∧
  ∀ i ∈ W, ∀ s ∈ B, ∃ N ∈ w, ∀ t ∈ B, ZFSet.pair s t ∈ L → N ∈ dom t → ¬InRow Γ Z E i t

private theorem pureDelta0_spreadOn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    SpreadOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)) :=
  (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.ball 4 ((PureDelta0.subset 0 1).imp
    ((pureDelta0_inRow 3 9 10 2 1).imp (pureDelta0_inRow 3 9 10 2 0)))))).and
  ((PureDelta0.ball 3 (PureDelta0.ball 2 (PureDelta0.ball 3
    ((PureDelta0.ball 5 ((PureDelta0.subset 0 3).imp (pureDelta0_inRow 4 10 11 2 0))).imp
      ((PureDelta0.ball 5 ((PureDelta0.subset 0 3).imp (pureDelta0_inRow 4 10 11 1 0))).imp
        (PureDelta0.eq 1 0)))))).and
  ((PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.ball 4
    ((PureDelta0.subset 0 2).imp (pureDelta0_inRow 3 9 10 1 0))))).and
  (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.bex 6 (PureDelta0.ball 5
    ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.mem_dom 1 0).imp
      (pureDelta0_inRow 4 10 11 3 0).not))))))))

private theorem spreadOn_iff {M : Set ZFSet.{u}} [TransitiveModel M] {Γ L Z E : ZFSet.{u}} :
    SpreadOn Γ (aleph1In M) rndBinSeqs (cantorRealsIn M) ZFSet.omega L Z E ↔
      IsSpread M L (InRow Γ Z E) :=
  ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩⟩

/-- **No partition into closed sets.** Let a ccc poset be represented by sets of positive measure.
If point-countable families of `ℵ₁` closed sets, nowhere dense in a perfect set, omit points of the
ground model, then Cantor space of the extension is not a union of `ℵ₁` disjoint nonempty closed
sets. -/
theorem MeasureRep.not_closedPartitionIn_of_avoiding {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (m : MeasureRep M.carrier P) (hP : HasCCC M.carrier P) (hA : Avoiding M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ¬ClosedPartitionIn (M.extend P hG).carrier := by
  intro h
  obtain ⟨Y, hY, hYs⟩ := exists_isSpread h
  have hW := aleph1In_mem (M := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hC := cantorRealsIn_mem (M := M.carrier)
  have hL := spikes_mem (K := M.carrier)
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_alephNatIn_eq M P hP hG 1
  let Z := ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u}
  have hZ : Z ∈ M.carrier := prod_mem hW hB
  obtain ⟨E, hE, hmono, hYE⟩ := exists_decisions M P hG hY hZ
  have hrow (G' : Set ZFSet.{u}) (hG' : G' ⊆ {p | p ∈ P.P}) {i t : ZFSet.{u}}
      (hi : i ∈ aleph1In M.carrier) (ht : t ∈ rndBinSeqs.{u}) :
      InRow (genericSet P G') Z E i t ↔ ∃ p ∈ G', ZFSet.pair p (ZFSet.pair i t) ∈ E := by
    constructor
    · rintro ⟨p, hp, z, -, rfl, h⟩
      exact ⟨p, (mem_genericSet hG').mp hp, h⟩
    · rintro ⟨p, hp, h⟩
      exact ⟨p, (mem_genericSet hG').mpr hp, _, ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩, rfl, h⟩
  have hS : IsSpread M.carrier spikes (InRow (genericSet P G) Z E) := by
    have hY' : IsSpread M.carrier spikes fun i t ↦ ZFSet.pair i t ∈ Y := by
      obtain ⟨h2, h3, h4, h5⟩ := hYs
      rw [h1] at h2 h3 h4 h5
      have hsub {y} (hy : y ∈ cantorRealsIn M.carrier) :
          y ∈ cantorRealsIn (M.extend P hG).carrier :=
        mem_cantorRealsIn.mpr ((mem_cantorRealsIn.mp hy).imp_left
          fun h ↦ subset_genericExtension _ hG.one_mem h)
      exact ⟨h2, fun y hy ↦ h3 y (hsub hy), fun y hy ↦ h4 y (hsub hy), h5⟩
    exact hY'.congr fun i hi t ht ↦ (hYE _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).trans
      (hrow G hG.subset hi ht).symm
  obtain ⟨p₀, hp₀, hforce⟩ := pureDelta0_spreadOn.exists_condition hG
    (l := [aleph1In M.carrier, rndBinSeqs, cantorRealsIn M.carrier, ZFSet.omega, spikes, Z, E])
    (by simp [hW, hB, hC, omega_mem (M := M.carrier), hL, hZ, hE]) (spreadOn_iff.mpr hS)
  exact m.not_forces_isSpread hA hE (fun p q z ↦ hmono p q z) (hG.subset hp₀)
    (fun s hs N hN ↦ exists_spike hs hN) fun G' hG' hp ↦
      (spreadOn_iff.mp (hforce G' hG' hp)).congr fun i hi t ht ↦ hrow G' hG'.subset hi ht

/-- **Random reals.** If point-countable families of `ℵ₁` closed sets, nowhere dense in a perfect
set, omit points of the ground model, then Cantor space is not a union of `ℵ₁` disjoint nonempty
closed sets after adding any infinite number of random reals. -/
theorem randomPoset_not_closedPartitionIn_of_avoiding (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hA : Avoiding M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ¬ClosedPartitionIn (M.extend _ hG).carrier :=
  (randomMeasureRep hκ hω).not_closedPartitionIn_of_avoiding (randomPoset_hasCCC hκ hω) hA hG

end TopologyByExample.Forcing
