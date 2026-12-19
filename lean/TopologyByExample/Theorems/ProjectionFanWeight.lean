/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanSize
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Spaces.Sphere

/-!
# Weight of stars with finite exceptions

A basic neighbourhood of the centre is given by a single neighbourhood
of the root and a finite list of exceptional arms. In addition to
these data it suffices to take local bases on the punctured arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Fan

open Space CompactHausdorff WedgeAt

variable {ι X : Type} {P : Set X} {o : X}

local notation "Y" => Space (cofinite : Filter ι) P o

private def basic (V : Set X) (D : Finset ι) : Set Y := {z | match z with
  | hub => True
  | pt i y => y.val ∈ V ∨ i ∉ D ∧ y.val ∈ P}

private theorem basic_arm (i : ι) {V : Set X} (h : o ∈ V) (D : Finset ι) (x : X) :
    (arm i x : Y) ∈ basic V D ↔ x ∈ V ∨ i ∉ D ∧ x ∈ P := by
  by_cases he : x = o
  · subst x
    simp [basic, h]
  rw [arm_ne _ he]
  rfl

variable [TopologicalSpace X]

private theorem basic_open (hp : IsOpen P) {V : Set X} (hv : IsOpen V)
    (h : o ∈ V) (D : Finset ι) : IsOpen (basic V D : Set Y) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨⟨V, hv.mem_nhds h, fun i x hx ↦
    (basic_arm i h D x).mpr (.inl hx)⟩, ?_⟩⟩
  · by_cases hi : i ∈ D
    · convert hv using 1
      ext x
      simp [basic_arm i h, hi]
    convert hv.union hp using 1
    ext x
    simp [basic_arm i h, hi]
  filter_upwards [D.eventually_cofinite_notMem] with i hi x hx
  exact (basic_arm i h D x).mpr (.inr ⟨hi, hx⟩)

private theorem finite_lists (hi : #ι ≤ 𝔠) : #(Finset ι) ≤ 𝔠 := by
  rcases finite_or_infinite ι with h | h
  · exact mk_le_aleph0.trans aleph0_le_continuum
  rwa [mk_finset_of_infinite]

variable [SecondCountableTopology X] [T2Space X]

/-- Stars with at most continuum many second countable Hausdorff arms
and an open marked set have weight at most continuum. -/
theorem cofinite_weight (hp : IsOpen P) (hi : #ι ≤ 𝔠) : WeightAtMostContinuum Y := by
  classical
  choose V hv hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let a (p : ℕ × Finset ι) : Set Y := basic (V o p.1) p.2
  let b (p : ι × X × ℕ) : Set Y := arm p.1 '' (V p.2.1 p.2.2 \ {o})
  refine ⟨range a ∪ range b, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨⟨n, D⟩, rfl⟩ | ⟨⟨i, x, n⟩, rfl⟩)
    · exact basic_open hp (hv o n).2 (hv o n).1 D
    exact open_arm i ((hv x n).2.sdiff isClosed_singleton) (by simp)
  · rintro (_ | ⟨i, y⟩) U hz hu
    · obtain ⟨⟨W, hw, hm⟩, he⟩ := hu.2 hz
      obtain ⟨n, hn⟩ := (hb o).mem_iff.mp hw
      have hd := eventually_cofinite.mp he
      refine ⟨_, .inl (mem_range_self (f := a) (n, hd.toFinset)), trivial, ?_⟩
      rintro (_ | ⟨j, x⟩) hx
      · exact hz
      rw [← arm_ne j x.prop]
      rcases hx with h | ⟨hj, h⟩
      · exact hm j (hn h)
      have : MapsTo (arm j) P U := by simpa using hj
      exact this h
    obtain ⟨n, hn⟩ := (hb y.val).mem_iff.mp
      ((hu.1 i).mem_nhds (show y.val ∈ arm i ⁻¹' U by rwa [mem_preimage, arm_ne i y.prop]))
    exact ⟨_, .inr (mem_range_self (f := b) (i, y.val, n)),
      ⟨y.val, ⟨(hv _ _).1, y.prop⟩, arm_ne _ y.prop⟩, image_subset_iff.mpr
        (sdiff_subset.trans hn)⟩
  have hx : #X ≤ 𝔠 := secondCountable_t0_cardinalityAtMostContinuum
  refine (mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans ?_) (mk_range_le.trans ?_)).trans_eq
      (Cardinal.add_eq_self aleph0_le_continuum))
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' aleph0_le_continuum (finite_lists hi)).trans_eq continuum_mul_self
  rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hi ((mul_le_mul' hx aleph0_le_continuum).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

/-- The weight bound persists after attaching the sphere. -/
theorem cofinite_tagged_weight {s : Tag.S} (hp : IsOpen P) (hi : #ι ≤ 𝔠) :
    WeightAtMostContinuum (Tagged (cofinite : Filter ι) P o s) := by
  have : T2Space Y := hausdorff le_rfl
  have : WeightAtMostContinuum Y := cofinite_weight hp hi
  have : WeightAtMostContinuum Tag.S := secondCountable_weightAtMostContinuum
  have : WeightAtMostContinuum (Tag.S × Y) := weightAtMostContinuum_prod
  exact GapTransfers.weightAtMostContinuum_of_isEmbedding Tag.axes.isEmbedding

end TopologyByExample.IndependentProjection.Fan
