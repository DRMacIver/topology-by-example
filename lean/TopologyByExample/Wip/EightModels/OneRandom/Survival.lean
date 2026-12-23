/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Examples.RandomCichonBase
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Wip.EightModels.OneRandom.Invariants
import TopologyByExample.Wip.EightModels.OneRandom.QSetStep
import TopologyByExample.Forcing.OneRandom.Reading

/-!
# An extension by one random real

Let the covering number of the ideal of meagre sets be `ℵ₁` in a countable transitive model. The
extension by a suitable random real has the same `ℵ₁`, its covering number, splitting number and
tower number are `ℵ₁`, and the following statements keep their truth: `𝔟 = ℵ₁`, `𝔡 = ℵ₁`, the
failure of Borel's conjecture, `𝔠 = ℵ₂`, and that a given tree is a Souslin tree. If `𝔟 > ℵ₁`, then
the existence of an uncountable `Q`-set is kept as well. For the size of the continuum, each set of
natural numbers in the extension is read from the random real by a set of natural numbers in the
ground model.

The theorem is that of the notes on models with one random real in pull request 1717 of this
repository, by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel MeasureTheory PartitionTight PartitionForcing RandomColumns

variable (M : CTM.{u}) {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
    (pointFilter M omega_mem (fun _ h ↦ h) x))

include hx in
/-- The sets of natural numbers in the extension inject into those of the ground model. -/
private theorem hasInjectionIn_powersetIn :
    HasInjectionIn (model M omega_mem (fun _ h ↦ h) hx).carrier
      (powersetIn (model M omega_mem (fun _ h ↦ h) hx).carrier ZFSet.omega)
      (powersetIn M.carrier ZFSet.omega) := by
  have hs : M.carrier ⊆ (model M omega_mem (fun _ h ↦ h) hx).carrier :=
    subset_genericExtension _ hx.one_mem
  have hω : ZFSet.omega.{u} ∈ (model M omega_mem (fun _ h ↦ h) hx).carrier := omega_mem
  have hY := ones_mem M hx
  have hY' : natSet.{u} {i | point x i = true} ∈ (model M omega_mem (fun _ h ↦ h) hx).carrier := hY
  obtain ⟨P, hP, hPr⟩ := uar_readOff (V := (model M omega_mem (fun _ h ↦ h) hx).carrier)
  let R (z a : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u},
    (n ∈ z ↔ P a (natSet {i | point x i = true}) n)
  have hR : Definable2 (model M omega_mem (fun _ h ↦ h) hx).carrier R := by
    unfold R
    zfdef [hP]
  have hRr (S : Set ℕ) {A : Set ℕ} (hA : A ∈ reals M.carrier) :
      R (natSet S) (natSet A) ↔ S = readOff A {i | point x i = true} := by
    have h1 (n : ℕ) : P (natSet A) (natSet {i | point x i = true}) (zfNat n) ↔
        n ∈ readOff A {i | point x i = true} :=
      (hPr A _ (hs hA) hY n).trans (by simp)
    constructor
    · intro hR
      ext n
      rw [← h1, ← hR _ (zfNat_mem_omega n), zfNat_mem_natSet]
    · rintro rfl n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [h1, zfNat_mem_natSet]
  refine ProperPreservation.hasInjectionIn_of_determined (powersetIn_mem hω)
    (hs (powersetIn_mem omega_mem)) hR (fun z hz ↦ ?_) fun z hz z' hz' a ha h1 h2 ↦ ?_
  · obtain ⟨hz, hzω⟩ := (mem_powersetIn hω).mp hz
    obtain ⟨S, rfl⟩ := exists_natSet hzω
    obtain ⟨A, hA, hSA⟩ := exists_readOff M hx hz
    exact ⟨natSet A, (mem_powersetIn omega_mem).mpr ⟨hA, natSet_subset A⟩, (hRr S hA).mpr hSA⟩
  · obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp hz).2
    obtain ⟨S', rfl⟩ := exists_natSet ((mem_powersetIn hω).mp hz').2
    obtain ⟨haM, haω⟩ := (mem_powersetIn omega_mem).mp ha
    obtain ⟨A, rfl⟩ := exists_natSet haω
    rw [(hRr S haM).mp h1, (hRr S' haM).mp h2]

include hx in
private theorem continuum_eq (h : ContinuumEqAleph2In M.carrier) :
    ContinuumEqAleph2In (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  have hs : M.carrier ⊆ (model M omega_mem (fun _ h ↦ h) hx).carrier :=
    subset_genericExtension _ hx.one_mem
  have hω : ZFSet.omega.{u} ∈ (model M omega_mem (fun _ h ↦ h) hx).carrier := omega_mem
  have h2 : aleph2In (model M omega_mem (fun _ h ↦ h) hx).carrier = aleph2In M.carrier :=
    ccc_aleph2In_eq M _ (randomPoset_hasCCC omega_mem fun _ h ↦ h) hx
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have ha : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨⟨i, hi, hii⟩, ⟨j, hj, hjj⟩⟩ := h
  unfold ContinuumEqAleph2In
  rw [h2]
  refine ⟨hasInjectionIn_trans (hs ha) (hs hP) (powersetIn_mem hω) ⟨i, hs hi, hii⟩
    (hasInjectionIn_of_subset (hs hP) fun z hz ↦ ?_),
    hasInjectionIn_trans (powersetIn_mem hω) (hs hP) (hs ha) (hasInjectionIn_powersetIn M hx)
      ⟨j, hs hj, hjj⟩⟩
  have := (mem_powersetIn (M := M.carrier) omega_mem).mp hz
  exact (mem_powersetIn hω).mpr ⟨hs this.1, this.2⟩

/-- The properties of the extension `N` of `M` by a random real, for a ground model `M` in which the
covering number is `ℵ₁`. -/
structure IsRandomStep (M N : CTM.{u}) : Prop where
  /-- The extension contains the ground model. -/
  subset : M.carrier ⊆ N.carrier
  /-- `ℵ₁` is preserved. -/
  aleph1 : aleph1In N.carrier = aleph1In M.carrier
  /-- `cov(ℳ) = ℵ₁`. -/
  covering : MeagreCoveringEqAleph1In N.carrier
  /-- `𝔰 = ℵ₁`. -/
  splitting : SplittingNumberEqAleph1In N.carrier
  /-- `𝔱 = ℵ₁`. -/
  tower : TowerNumberEqAleph1In N.carrier
  /-- The value of `𝔟`. -/
  bounding : BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier
  /-- The value of `𝔡`. -/
  dominating : DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier
  /-- Borel's conjecture still fails if it fails in the ground model. -/
  not_borel : ¬ BorelIn M.carrier → ¬ BorelIn N.carrier
  /-- The continuum. -/
  continuum : ContinuumEqAleph2In M.carrier → ContinuumEqAleph2In N.carrier
  /-- If `𝔟 > ℵ₁`, there is still an uncountable `Q`-set. -/
  qSet : ¬ BoundingNumberEqAleph1In M.carrier → ExistsQSetIn M.carrier → ExistsQSetIn N.carrier
  /-- Souslin trees of the ground model are Souslin trees in the extension. -/
  souslin : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T → IsBinarySouslinTreeIn N.carrier T

/-- **One random real** over a model with `cov(ℳ) = ℵ₁`. -/
theorem exists_isRandomStep (hcov : MeagreCoveringEqAleph1In M.carrier) :
    ∃ N : CTM.{u}, IsRandomStep M N := by
  obtain ⟨x, hx, hc, hs, ht⟩ := (ae_invariants M hcov).exists
  exact ⟨_, subset_genericExtension _ hx.one_mem,
    ccc_aleph1In_eq M _ (randomPoset_hasCCC omega_mem fun _ h ↦ h) hx, hc, hs, ht,
    randomPoset_boundingNumberEqAleph1In_iff M omega_mem (fun _ h ↦ h) hx,
    randomPoset_dominatingNumberEqAleph1In_iff M omega_mem (fun _ h ↦ h) hx,
    randomPoset_not_borelIn M omega_mem (fun _ h ↦ h) hx, continuum_eq M hx,
    existsQSetIn_model M hx,
    fun _ hT hS ↦ randomPoset_preserves_binarySouslinTree M omega_mem (fun _ h ↦ h) hx hT hS⟩

end TopologyByExample.Forcing.OneRandom
