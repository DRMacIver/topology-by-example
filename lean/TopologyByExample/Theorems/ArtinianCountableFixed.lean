/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianUnitFixed
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.ArtinianDeformation
import TopologyByExample.Slices.FiniteT0.BundlePart03
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Tactic.TypeStar

/-!
# Fixed points of homeomorphisms via countably compact upper bounds

Relative finite deformation retracts give approximate fixed points
on every finite set of tests. Extract a sequence increasing in the
specialization order and use coherence to take its least upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

private theorem upper_bound {u : ℕ → X} (hu : ∀ m n, m ≤ n → u m ⤳ u n)
    {K : Set X} (hk : IsCountablyCompact K) (hm : ∀ n, u n ∈ K) :
    ∃ p ∈ K, ∀ n, u n ⤳ p := by
  let V (n : ℕ) := (closure {u n})ᶜ
  have mono (m n : ℕ) (h : m ≤ n) : V m ⊆ V n := compl_subset_compl.mpr
    (closure_minimal (singleton_subset_iff.mpr
      (specializes_iff_mem_closure.mp (hu _ _ h))) isClosed_closure)
  by_contra hn
  have cover : K ⊆ ⋃ n, V n := by
    intro p hp
    by_contra h
    exact hn ⟨p, hp, fun n ↦ specializes_iff_mem_closure.mpr
      (by_contra fun he ↦ h (mem_iUnion.mpr ⟨n, he⟩))⟩
  obtain ⟨n, h⟩ := hk.elim_directed_cover V (fun _ ↦ isClosed_closure.isOpen_compl)
    cover (fun m n ↦ ⟨max m n, mono _ _ (le_max_left _ _), mono _ _ (le_max_right _ _)⟩)
  exact h (hm n) (subset_closure rfl)

/-- Increasing sequences for specialization have least upper bounds in
countably compact coherent Artinian spaces. -/
theorem least_bound [h : ArtinianSpace X] [CoherentSpace X] [CountablyCompactSpace X]
    {u : ℕ → X} (hu : ∀ m n, m ≤ n → u m ⤳ u n) :
    ∃ p : X, (∀ n, u n ⤳ p) ∧ ∀ q, (∀ n, u n ⤳ q) → p ⤳ q := by
  have : AlexandrovDiscrete X := alexandrov
  let U (x : X) : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  obtain ⟨z, -, hz⟩ := upper_bound hu CountablyCompactSpace.isCountablyCompact_univ
    (fun _ ↦ mem_univ _)
  obtain ⟨_, ⟨p, hp, rfl⟩, hmin⟩ :=
    h.exists_minimal (U '' {x | ∀ n, u n ⤳ x}) ⟨_, z, hz, rfl⟩
  refine ⟨p, hp, fun q hq ↦ ?_⟩
  have hk : IsCompact (nhdsKer {p} ∩ nhdsKer {q}) :=
    CoherentSpace.isCompact_inter _ _ isCompact_singleton.nhdsKer
      (IsOpen.isSaturated isOpen_nhdsKer) isCompact_singleton.nhdsKer
      (IsOpen.isSaturated isOpen_nhdsKer)
  obtain ⟨a, ⟨ha, hb⟩, hbound⟩ := upper_bound hu hk.isCountablyCompact
    (fun n ↦ ⟨mem_nhdsKer_singleton.mpr (hp n), mem_nhdsKer_singleton.mpr (hq n)⟩)
  have hle : U a ≤ U p := specializes_iff_nhdsKer_subset.mp (mem_nhdsKer_singleton.mp ha)
  have hrev : U p ≤ U a := hmin ⟨a, hbound, rfl⟩ hle
  exact (specializes_iff_nhdsKer_subset.mpr hrev).trans (mem_nhdsKer_singleton.mp hb)

variable [ArtinianSpace X] [T0Space X]

private theorem finite_test [h : RationallyAcyclicSpace X] (f : X ≃ₜ X)
    (D : Set X) (hd : D.Finite) : ∃ x : X, ∀ y ∈ D, y ⤳ x → f y ⤳ x := by
  obtain ⟨S, hs, hsub, r, hr, -, hh⟩ := finite_deformation (hd.image f)
  have : Finite S := hs
  let i := ContinuousMap.subtypeVal S
  have he : r.comp i = ContinuousMap.id S := ContinuousMap.ext hr
  let e : ContinuousMap.HomotopyEquiv X S :=
    ⟨r, i, hh.homotopic.symm, he ▸ ContinuousMap.Homotopic.refl _⟩
  have : RationallyAcyclicSpace S :=
    (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h
  obtain ⟨x, hx⟩ := (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace S).out
    (fun x : S ↦ r (f x.val)) (r.continuous.comp (f.continuous.comp continuous_subtypeVal))
  change r (f x.val) = x at hx
  refine ⟨x.val, fun y hy hxy ↦ ?_⟩
  have hy' : r (f y) = ⟨f y, hsub (mem_image_of_mem f hy)⟩ :=
    hr ⟨f y, hsub (mem_image_of_mem f hy)⟩
  have hs' := (hxy.map f.continuous).map r.continuous
  rw [hx, hy'] at hs'
  exact (subtype_specializes_iff _ _).mp hs'

private theorem increasing_tests [RationallyAcyclicSpace X] (f : X ≃ₜ X) :
    ∃ u : ℕ → X, (∀ m n, m ≤ n → u m ⤳ u n) ∧ ∀ n, f (u n) ⤳ u (n + 1) := by
  let A := {D : Set X // D.Finite}
  choose x hx using fun D : A ↦ finite_test f D.val D.property
  let D : ℕ → A := Nat.rec ⟨∅, finite_empty⟩ (fun _ s ↦ ⟨insert (x s) s.val,
    s.property.insert (x s)⟩)
  have step (n : ℕ) : (D (n + 1)).val = insert (x (D n)) (D n).val := rfl
  have mono : Monotone (fun n ↦ (D n).val) := monotone_nat_of_le_succ fun n ↦
    (step n).symm ▸ subset_insert _ _
  obtain ⟨g, hg⟩ := (iff_wellQuasiOrdered.mp ‹ArtinianSpace X›).exists_monotone_subseq
    (fun n ↦ x (D n))
  refine ⟨fun n ↦ x (D (g n)), hg, fun n ↦ hx _ _ ?_ (hg _ _ (Nat.le_succ n))⟩
  apply mono (show g n + 1 ≤ g (n + 1) from g.strictMono (Nat.lt_succ_self n))
  change x (D (g n)) ∈ (D (g n + 1)).val
  rw [step]
  exact mem_insert _ _

/-- Rational acyclicity forces a fixed point for every homeomorphism
of a countably compact coherent Artinian T₀ space. -/
theorem homeomorphism_fixed [CoherentSpace X] [CountablyCompactSpace X]
    [RationallyAcyclicSpace X] : HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨u, hu, hf⟩ := increasing_tests f
  obtain ⟨p, hp, hleast⟩ := least_bound hu
  have hle : p ⤳ f.symm p := hleast _ fun n ↦ by
    simpa using ((hf n).trans (hp (n + 1))).map f.symm.continuous
  exact fixed_of_specializes f.continuous (by simpa using hle.map f.continuous : f p ⤳ p)

end TopologyByExample.ArtinianSpace
