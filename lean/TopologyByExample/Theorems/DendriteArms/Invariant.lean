/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Order.Zorn

/-!
# Finite invariant sets in countable compact spaces

For a countably infinite closed subset of a compact metrizable space,
minimize a nonempty closed invariant subset of the derived set. If it were
infinite, its derivative would make it perfect.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.DendriteArms

variable {X : Type*} [TopologicalSpace X] {A B : Set X}

/-- B is preserved by all continuous injections taking A into itself. -/
def Invariant (A B : Set X) : Prop :=
  ∀ f : X → X, Continuous f → Injective f → MapsTo f A A → MapsTo f B B

/-- Derived sets retain this invariance. -/
theorem Invariant.derived (h : Invariant A B) : Invariant A (derivedSet B) := by
  intro f hf hi hm x hx
  exact derivedSet_mono _ _ (h _ hf hi hm).image_subset
    (hf.image_derivedSet hi (mem_image_of_mem f hx))

private theorem no_perfect [MetrizableSpace X] [CompactSpace X] (hc : B.Countable)
    (hne : B.Nonempty) : ¬Perfect B := by
  let _ := metrizableSpaceMetric X
  intro hp
  obtain ⟨f, hr, -, hi⟩ := hp.exists_nat_bool_injection hne
  have : Countable (range f) := hc.mono hr
  have : Countable (ℕ → Bool) := Injective.countable (f := rangeFactorization f)
    fun _ _ he ↦ hi (congrArg Subtype.val he)
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg fun n ↦ !(g n n)
  have ht := congrFun hn n
  cases h : g n n <;> simp [h] at ht

/-- The accumulation points of a closed countably infinite set contain a
nonempty finite subset invariant under all continuous injections preserving
the given set. -/
theorem exists_invariant [MetrizableSpace X] [CompactSpace X]
    (hA : IsClosed A) (hc : A.Countable) (hi : A.Infinite) :
    ∃ F : Set X, F ⊆ derivedSet A ∧ F.Nonempty ∧ F.Finite ∧ Invariant A F := by
  let S := {D : Set X | D.Nonempty ∧ IsClosed D ∧ Invariant A D}
  have h₀ : derivedSet A ∈ S :=
    ⟨hi.exists_accPt_principal, isClosed_derivedSet _,
      Invariant.derived (show Invariant A A from fun _ _ _ h ↦ h)⟩
  obtain ⟨F, hs, hmin⟩ := zorn_superset_nonempty S (fun c hcs hch hn ↦ by
    have : Nonempty c := hn.to_subtype
    have hcl (D) (hd : D ∈ c) := (hcs hd).2.1
    have hne := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      (S := c) (fun D hd E he ↦ (hch.total hd he).elim
        (fun h ↦ ⟨D, hd, Subset.refl _, h⟩) (fun h ↦ ⟨E, he, h, Subset.refl _⟩))
      (fun _ h ↦ (hcs h).1) (fun _ h ↦ (hcl _ h).isCompact) hcl
    refine ⟨⋂₀ c, ⟨hne, isClosed_sInter hcl, ?_⟩, fun _ h ↦ sInter_subset_of_mem h⟩
    intro f hf hfi hm x hx
    exact mem_sInter.mpr fun D hd ↦ (hcs hd).2.2 _ hf hfi hm (mem_sInter.mp hx D hd))
    _ h₀
  obtain ⟨hne, hclosed, hinv⟩ := hmin.prop
  refine ⟨F, hs, hne, ?_, hinv⟩
  by_contra hinf
  have hd : derivedSet F ∈ S :=
    ⟨Set.Infinite.exists_accPt_principal hinf, isClosed_derivedSet _, hinv.derived⟩
  have hle := (isClosed_iff_derivedSet_subset F).mp hclosed
  have hp : Perfect F := perfect_iff_eq_derivedSet.mpr
    (Subset.antisymm (hmin.2 hd hle) hle)
  exact no_perfect (hc.mono (hs.trans ((isClosed_iff_derivedSet_subset _).mp hA))) hne hp

end TopologyByExample.DendriteArms
