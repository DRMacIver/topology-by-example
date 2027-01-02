/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
import TopologyByExample.Forcing.RandomAutomorphisms.Lifts

/-!
# Two descriptions of automorphisms of the subsets of ω modulo finite sets

The constructions of models use two presentations, one in terms of the Boolean operations and
one in terms of the order. They agree in each transitive model. In the direction from the order
we only take preimages of sets in the model, using surjectivity modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open RandomAutomorphisms TransitiveModel Filter Set

variable {M : Set ZFSet.{u}} [TransitiveZF M]
variable {Φ : Set ℕ → Set ℕ} {A B : Set ℕ}

private structure OrderLift (V : Set (Set ℕ)) (Φ : Set ℕ → Set ℕ) : Prop where
  mem : ∀ A ∈ V, Φ A ∈ V
  order : ∀ A ∈ V, ∀ B ∈ V, A ≤ᶠ[atTop] B ↔ Φ A ≤ᶠ[atTop] Φ B
  surj : ∀ B ∈ V, ∃ A ∈ V, Φ A =ᶠ[atTop] B

private theorem orderLift_of_modLift (h : ModLift (realsIn M) Φ) : OrderLift (realsIn M) Φ := by
  refine ⟨h.mem, fun A hA B hB ↦ ?_, h.surj⟩
  have key (X Y : Set ℕ) : X ≤ᶠ[atTop] Y ↔ X =ᶠ[atTop] (X ∩ Y : Set ℕ) :=
    ⟨fun h ↦ (show X ≤ᶠ[atTop] X ∩ Y from h.mono fun _ h hx ↦ ⟨hx, h hx⟩).antisymm
      (.of_subset inter_subset_left), fun h ↦ h.subset.trans (.of_subset inter_subset_right)⟩
  rw [key, key (Φ A), h.congr_iff hA (inter_mem_realsIn hA hB)]
  exact (h.inter A hA B hB).congr_right

namespace OrderLift

private theorem union (h : OrderLift (realsIn M) Φ) (hA : A ∈ realsIn M)
    (hB : B ∈ realsIn M) : Φ (A ∪ B) =ᶠ[atTop] (Φ A ∪ Φ B : Set ℕ) := by
  have hU := union_mem_realsIn hA hB
  obtain ⟨C, hC, hc⟩ := h.surj _ (union_mem_realsIn (h.mem A hA) (h.mem B hB))
  have h₁ := (h.order A hA C hC).mpr
    ((EventuallySubset.of_subset subset_union_left).trans hc.superset)
  have h₂ := (h.order B hB C hC).mpr
    ((EventuallySubset.of_subset subset_union_right).trans hc.superset)
  have h₃ := (h.order A hA _ hU).mp (.of_subset subset_union_left)
  have h₄ := (h.order B hB _ hU).mp (.of_subset subset_union_right)
  apply EventuallySubset.antisymm
  · exact ((h.order _ hU _ hC).mp (by simpa using h₁.union h₂)).trans hc.subset
  · simpa using h₃.union h₄

private theorem inter (h : OrderLift (realsIn M) Φ) (hA : A ∈ realsIn M)
    (hB : B ∈ realsIn M) : Φ (A ∩ B) =ᶠ[atTop] (Φ A ∩ Φ B : Set ℕ) := by
  have hI := inter_mem_realsIn hA hB
  obtain ⟨C, hC, hc⟩ := h.surj _ (inter_mem_realsIn (h.mem A hA) (h.mem B hB))
  have h₁ := (h.order C hC A hA).mpr (hc.subset.trans (.of_subset inter_subset_left))
  have h₂ := (h.order C hC B hB).mpr (hc.subset.trans (.of_subset inter_subset_right))
  have h₃ := (h.order _ hI A hA).mp (.of_subset inter_subset_left)
  have h₄ := (h.order _ hI B hB).mp (.of_subset inter_subset_right)
  apply EventuallySubset.antisymm
  · simpa using h₃.inter h₄
  · exact hc.superset.trans ((h.order _ hC _ hI).mp (by simpa using h₁.inter h₂))

private theorem toModLift (h : OrderLift (realsIn M) Φ) : ModLift (realsIn M) Φ := by
  have h0 : (∅ : Set ℕ) ∈ realsIn M := by simpa using finset_mem_realsIn (N := M) ∅
  have h1 : univ ∈ realsIn M := by simpa using compl_mem_realsIn h0
  have hbot : Φ ∅ =ᶠ[atTop] (∅ : Set ℕ) := by
    obtain ⟨C, hC, hc⟩ := h.surj _ h0
    exact (((h.order _ h0 _ hC).mp (.of_subset (empty_subset C))).trans hc.subset).antisymm
      (.of_subset (empty_subset _))
  have htop : Φ univ =ᶠ[atTop] (univ : Set ℕ) := by
    obtain ⟨C, hC, hc⟩ := h.surj _ h1
    exact (EventuallySubset.of_subset (subset_univ _)).antisymm (hc.superset.trans
      ((h.order _ hC _ h1).mp (.of_subset (subset_univ _))))
  refine ⟨h.mem, fun _ hA _ hB ↦ h.union hA hB, fun _ hA _ hB ↦ h.inter hA hB,
    fun A hA ↦ ?_, fun A hA ↦ ?_, h.surj⟩
  · have hu : (Φ A ∪ Φ Aᶜ : Set ℕ) =ᶠ[atTop] (univ : Set ℕ) :=
      (h.union hA (compl_mem_realsIn hA)).symm.trans (by simpa using htop)
    have hi : (Φ A ∩ Φ Aᶜ : Set ℕ) =ᶠ[atTop] (∅ : Set ℕ) :=
      (h.inter hA (compl_mem_realsIn hA)).symm.trans (by simpa using hbot)
    apply eventuallyEqSet_iff.mpr
    filter_upwards [hu.mem_iff, hi.mem_iff] with n hn hn'
    exact ⟨fun h' h'' ↦ hn'.mp ⟨h'', h'⟩, fun h' ↦ (hn.mpr trivial).resolve_left h'⟩
  · refine Iff.trans ?_ hbot.congr_right
    rw [eventuallySubset_antisymm_iff, eventuallySubset_antisymm_iff,
      h.order _ hA _ h0, h.order _ h0 _ hA]

end OrderLift

private theorem almost_iff :
    (∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega, k ∈ n →
      n ∈ FilterMiller.st A → n ∈ FilterMiller.st B) ↔ A ≤ᶠ[atTop] B := by
  simp only [eventually_iff_omega, zfNat_mem_st]
  rfl

private theorem agree_iff :
    (∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega, k ∈ n →
      (n ∈ FilterMiller.st A ↔ n ∈ FilterMiller.st B)) ↔ A =ᶠ[atTop] B := by
  simp only [eventually_iff_omega, zfNat_mem_st, eventuallyEqSet_iff]

/-- Lifting a Boolean automorphism and lifting an order automorphism are equivalent inside any
transitive model. -/
theorem liftsOrderAut_iff_liftsAut {F : ZFSet.{u}}
    (hF : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F) :
    LiftsOrderAut ZFSet.omega (powersetIn M ZFSet.omega) F ↔
      LiftsAut (powersetIn M ZFSet.omega) ZFSet.omega F := by
  rw [liftsAut_iff hF]
  have hm {A : Set ℕ} (hA : A ∈ realsIn M) := st_mem_powersetIn (mapOf_mem hF hA)
  have hp {A : Set ℕ} (hA : A ∈ realsIn M) := (pair_mem_iff hF hA (B := mapOf F A)).mpr rfl
  constructor
  · rintro ⟨h, hs⟩
    refine OrderLift.toModLift ⟨fun _ hA ↦ mapOf_mem hF hA, fun A hA B hB ↦ ?_, fun B hB ↦ ?_⟩
    · exact almost_iff.symm.trans ((h _ (st_mem_powersetIn hA) _ (st_mem_powersetIn hB)
        _ (hm hA) _ (hm hB) (hp hA) (hp hB)).trans almost_iff)
    · obtain ⟨x, hx, x', hx', hxF, h'⟩ := hs _ (st_mem_powersetIn hB)
      obtain ⟨A, hA, rfl⟩ := exists_st hx
      obtain ⟨A', _, rfl⟩ := exists_st hx'
      obtain rfl := (pair_mem_iff hF hA).mp hxF
      exact ⟨A, hA, agree_iff.mp h'⟩
  · intro h
    refine ⟨fun x hx y hy x' hx' y' hy' hxF hyF ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨A, hA, rfl⟩ := exists_st hx
      obtain ⟨B, hB, rfl⟩ := exists_st hy
      obtain ⟨A', _, rfl⟩ := exists_st hx'
      obtain ⟨B', _, rfl⟩ := exists_st hy'
      obtain rfl := (pair_mem_iff hF hA).mp hxF
      obtain rfl := (pair_mem_iff hF hB).mp hyF
      exact almost_iff.trans (((orderLift_of_modLift h).order _ hA _ hB).trans almost_iff.symm)
    · obtain ⟨B, hB, rfl⟩ := exists_st hy
      obtain ⟨A, hA, h'⟩ := h.surj _ hB
      exact ⟨_, st_mem_powersetIn hA, _, hm hA, hp hA, agree_iff.mpr h'⟩

end TopologyByExample.Forcing.Internal
