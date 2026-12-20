/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
import TopologyByExample.Theorems.UniversalSpaces
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Testing Menger productivity on subsets of the line

Pulling a Cantor surjection onto the Hilbert cube back to a
metrizable Menger space gives a Menger set of reals mapping onto that
space. It therefore suffices to test productivity on subsets of the line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.CoverGames

/-- Open-cover strategies for point targets restrict to closed subspaces,
preserving the size and memory bounds. -/
theorem Wins.closed_subspace {X : Type*} [TopologicalSpace X] {r : Size} {m : Memory}
    (h : Wins .point r m X) {s : Set X} (hs : IsClosed s) : Wins .point r m s := by
  let e (U : Set s) := (Subtype.val '' Uᶜ : Set X)ᶜ
  let t (W : Set X) := (Subtype.val ⁻¹' W : Set s)
  have he (U : Set s) : t (e U) = U := by
    simp only [t, e, preimage_compl, preimage_image_eq _ Subtype.val_injective, compl_compl]
  have hl {U : Set (Set s)} (hu : Legal .point U) : Legal .point (e '' U) := by
    refine ⟨hu.1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact (hs.isClosedEmbedding_subtypeVal.isClosedMap _
        (hu.2.1 V hv).isClosed_compl).isOpen_compl
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ s
    · obtain ⟨V, hv, hV⟩ := hu.2.2.2 {⟨x, hx⟩} ⟨⟨x, hx⟩, rfl⟩
      exact ⟨_, mem_image_of_mem e hv, singleton_subset_iff.mpr
        (show (⟨x, hx⟩ : s) ∈ t (e V) from (he V).symm.subset (hV rfl))⟩
    obtain ⟨V, hv⟩ := hu.1
    refine ⟨_, mem_image_of_mem e hv, singleton_subset_iff.mpr ?_⟩
    rintro ⟨y, -, rfl⟩
    exact hx y.property
  obtain ⟨F, hg, hf⟩ := h.out
  let play (U : ℕ → Set (Set s)) (n : ℕ) := e '' U n
  refine ⟨fun U n ↦ t '' F (play U) n, ?_, ?_⟩
  · intro U V n hUV
    exact congrArg (Set.image t) (hg (play U) (play V) n fun i hi ↦
      congrArg (Set.image e) (hUV i hi))
  intro U hu
  obtain ⟨hsize, hcov⟩ := hf (play U) fun n ↦ hl (hu n)
  refine ⟨fun n ↦ ⟨?_, push_size _ (hsize n).2⟩, ?_⟩
  · rintro _ ⟨W, hw, rfl⟩
    obtain ⟨V, hv, rfl⟩ := (hsize n).1 hw
    exact (he V).symm ▸ hv
  rintro _ ⟨x, rfl⟩
  obtain ⟨W, hw, hx⟩ := hcov {x.val} ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem t hn⟩, singleton_subset_iff.mpr (hx rfl)⟩

/-- Every metrizable Menger space is a continuous image of a
Menger subset of the line. -/
theorem exists_menger_real_surjection {X : Type} [TopologicalSpace X]
    [MetrizableSpace X] (h : Wins .point .fin .sequence X) :
    ∃ D : Set ℝ, Wins .point .fin .sequence D ∧
      ∃ f : D → X, Continuous f ∧ Function.Surjective f := by
  have := menger_lindelof h
  let := metrizableSpaceMetric X
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_hilbertCube (X := X)
  let := PiCountable.metricSpace (F := fun _ : ℕ ↦ unitInterval)
  obtain ⟨p, hp⟩ := Peano.exists_cantor_surjection (X := ℕ → unitInterval)
  have : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let R := {z : X × cantorSet | e z.1 = p z.2}
  have hc : IsClosed R := isClosed_eq (he.continuous.comp continuous_fst)
    (p.continuous.comp continuous_snd)
  have hR := (SatX3.wins_prod_compact h).closed_subspace hc
  let a (z : R) : ℝ := z.val.2.val
  have ha : Continuous a :=
    continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)
  let D := range a
  obtain ⟨r, hr⟩ := (rangeFactorization_surjective (f := a)).hasRightInverse
  let g (d : D) := (r d).val.2
  let f (d : D) := (r d).val.1
  have hg (d : D) : (g d).val = d.val := congrArg Subtype.val (hr d)
  have hgc : Continuous g := IsInducing.subtypeVal.continuous_iff.mpr
    ((funext hg : Subtype.val ∘ g = Subtype.val).symm ▸ continuous_subtypeVal)
  have hfg (d : D) : e (f d) = p (g d) := (r d).property
  refine ⟨D, SatX3.wins_of_surjective ha.rangeFactorization rangeFactorization_surjective hR,
    f, he.isInducing.continuous_iff.mpr ?_, fun x ↦ ?_⟩
  · rw [show e ∘ f = p ∘ g from funext hfg]
    exact p.continuous.comp hgc
  obtain ⟨c, hpc⟩ := hp (e x)
  let d : D := ⟨c.val, ⟨⟨(x, c), hpc.symm⟩, rfl⟩⟩
  refine ⟨d, he.injective ?_⟩
  rw [hfg d, show g d = c from Subtype.ext (hg d), hpc]

/-- Productivity of Menger separable metrizable spaces is equivalent to
productivity for subsets of the real line. -/
theorem mengerProductive_iff_real :
    MengerProductive ↔ ∀ A B : Set ℝ, Wins .point .fin .sequence A →
      Wins .point .fin .sequence B → Wins .point .fin .sequence (↥A × ↥B) := by
  refine ⟨fun hp _ _ ↦ hp _ _, ?_⟩
  intro hr X Y _ _ _ _ _ _ hx hy
  obtain ⟨A, ha, f, hf, hfs⟩ := exists_menger_real_surjection hx
  obtain ⟨B, hb, g, hg, hgs⟩ := exists_menger_real_surjection hy
  exact SatX3.wins_of_surjective (hf.prodMap hg) (hfs.prodMap hgs) (hr A B ha hb)

end TopologyByExample.CoverGames
