/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoDiscreteCodes
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Sequences

/-!
# Obstructions to compact-valued representations of a diagonal set

Close the graph of a purported representation in the square of Baire
space. No sequence in the graph can converge to a point with second
coordinate outside the set, because the complements of its tails give
an increasing open cover of the space. Thus its projection would be
the diagonal set, which is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoDiscreteCodes

open Space CoverGames

/-- No upper semicontinuous cover can have each piece contained in one
member of every increasing countable open cover. -/
theorem no_representation (K : B → Set Space) (hc : ∀ x, ∃ p, x ∈ K p)
    (hu : ∀ p U, IsOpen U → K p ⊆ U → ∀ᶠ q in 𝓝 p, K q ⊆ U)
    (hk : ∀ p (V : ℕ → Set Space), (∀ m, IsOpen (V m)) → Monotone V →
      (∀ x, ∃ m, x ∈ V m) → ∃ m, K p ⊆ V m) : False := by
  let G := {t : B × B | ∃ x ∈ K t.1, x.val = t.2}
  apply not_projection (isClosed_closure (s := G))
  refine subset_antisymm ?_ fun y hy ↦ ?_
  · rintro _ ⟨⟨p, y⟩, hp, rfl⟩
    change y ∈ diagonalSet
    by_contra hy
    obtain ⟨u, hg, ht⟩ := mem_closure_iff_seq_limit.mp hp
    choose x hx he using hg
    have hs : Tendsto (val ∘ x) atTop (𝓝 y) := ht.snd_nhds.congr fun n ↦ (he n).symm
    let V (m : ℕ) := (x '' Ici m)ᶜ
    have ho (m : ℕ) : IsOpen (V m) :=
      ((escaping hy hs).mono (image_subset_range _ _)).isClosed.isOpen_compl
    have hm : Monotone V := fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Ici_subset_Ici.mpr h))
    have hh (z : Space) : ∃ m, z ∈ V m := by
      have hz : y ≠ val z := fun h ↦ hy (h.symm ▸ z.property)
      obtain ⟨m, hm⟩ := eventually_atTop.mp (hs.eventually
        (isClosed_singleton.isOpen_compl.eventually_mem
          (show y ∈ ({val z} : Set B)ᶜ from hz)))
      refine ⟨m, ?_⟩
      rintro ⟨n, hn, he⟩
      exact hm n hn (congrArg val he)
    obtain ⟨m, hkm⟩ := hk p V ho hm hh
    obtain ⟨n, hn, hmn⟩ := ((ht.fst_nhds.eventually (hu p _ (ho m) hkm)).and
      (eventually_ge_atTop m)).exists
    exact hn (hx n) (mem_image_of_mem x hmn)
  obtain ⟨p, hp⟩ := hc ⟨y, hy⟩
  exact ⟨(p, y), subset_closure (show (p, y) ∈ G from ⟨_, hp, rfl⟩), rfl⟩

theorem not_compactlyAnalytic : ¬ CompactlyAnalytic Space := by
  rintro ⟨K, hk, hu, hc⟩
  refine no_representation K hc hu fun p V ho hm hh ↦ ?_
  exact (hk p).elim_directed_cover V ho (fun x _ ↦ mem_iUnion.mpr (hh x)) hm.directed_le

theorem not_sigmaRelative : ¬ SigmaRelative Space := by
  intro h
  obtain ⟨A, hA, h⟩ := h.out
  refine no_representation (fun p ↦ A (p 0)) ?_ ?_ ?_
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm.subset (mem_univ x))
    exact ⟨fun _ ↦ n, hn⟩
  · intro p U _ hp
    filter_upwards [(continuous_apply 0).continuousAt.preimage_mem_nhds
      ((isOpen_discrete {p 0}).mem_nhds rfl)] with q hq
    exact (show p 0 = q 0 from Eq.symm hq) ▸ hp
  intro p V ho hm hh
  have hl : Legal .point (range V) := by
    refine ⟨range_nonempty V, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨m, hm⟩ := hh x
    exact ⟨_, mem_range_self m, singleton_subset_iff.mpr hm⟩
  obtain ⟨T, hT, hf, hs⟩ := h (p 0) _ hl
  have := hf.to_subtype
  choose i hi using fun t : T ↦ hT t.property
  obtain ⟨m, hm'⟩ := (finite_range i).bddAbove
  refine ⟨m, fun x hx ↦ ?_⟩
  obtain ⟨t, ht, htx⟩ := mem_sUnion.mp (hs hx)
  exact hm (hm' (mem_range_self (i := ⟨t, ht⟩))) ((hi ⟨t, ht⟩).symm.subset htx)

instance : Uncountable Space := by
  constructor
  intro h
  have : SigmaCompactSpace Space := SigmaCompactSpace.of_countable
    (range fun x ↦ ({x} : Set Space)) (countable_range _)
    (forall_mem_range.mpr fun _ ↦ isCompact_singleton)
    (eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, rfl⟩)
  exact not_compactlyAnalytic .of_sigmaCompact

end TopologyByExample.CoDiscreteCodes
