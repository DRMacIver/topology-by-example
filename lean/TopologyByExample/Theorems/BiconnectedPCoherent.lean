/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Biconnected P-spaces are coherent

Call `d ≠ a` a *partner* of `a` if `a` lies in the closure of `{d}`; then `{a, d}` is a
connected set with two points.

* In a biconnected space at most one point has infinitely many partners: two such points `a ≠ b`
  would give disjoint connected pairs `{a, d}` and `{b, d'}`.
* In a P-space, if `D` is a countably infinite subset of a compact set `K`, some `a ∈ K` has
  infinitely many partners in `D`. Otherwise each `a ∈ K` has an open neighbourhood, the
  intersection of the countably many complements of the closures `cl {d}` with `d ∈ D` not a
  partner, which meets `D` in a finite set; finitely many of these cover `K ⊇ D`.

Let `K₁, K₂` be compact. If `K₁ ∩ K₂` is infinite, the two facts give a common point `c` of `K₁`
and `K₂` with infinitely many partners. For each open `U ∋ c` the set `K₁ \ U` is finite: an
infinite countable subset of it would yield a point with infinitely many partners in it, which
must be `c`, whose partners lie in `U`. So every open cover of `K₁ ∩ K₂` has a finite subcover:
one member containing `c` and finitely many more. Hence `K₁ ∩ K₂` is compact, and a biconnected
P-space is coherent.

The declarations are in the namespace `TopologyByExample.BiconnectedPCoherent`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BiconnectedPCoherent

variable {X : Type*} [TopologicalSpace X]

/-- The partners of `a`: the points `d ≠ a` with `a` in the closure of `{d}`. -/
def partners (a : X) : Set X := {d | d ≠ a ∧ a ∈ closure ({d} : Set X)}

/-- A point and one of its partners form a preconnected set. -/
theorem isPreconnected_pair {a d : X} (h : a ∈ closure ({d} : Set X)) :
    IsPreconnected ({a, d} : Set X) :=
  isPreconnected_singleton.subset_closure (by simp)
    (insert_subset h (singleton_subset_iff.mpr (subset_closure rfl)))

/-- In a biconnected space at most one point has infinitely many partners. -/
theorem eq_of_infinite [BiconnectedSpace X] {a b : X} (ha : (partners a).Infinite)
    (hb : (partners b).Infinite) : a = b := by
  by_contra hab
  obtain ⟨d, ⟨hda, hd⟩, hdb⟩ := (ha.sdiff (finite_singleton b)).nonempty
  obtain ⟨d', ⟨hdb', hd'⟩, hd'ad⟩ := (hb.sdiff (toFinite ({a, d} : Set X))).nonempty
  simp only [mem_singleton_iff] at hdb
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hd'ad
  have hdis : Disjoint ({a, d} : Set X) {b, d'} := by
    simp only [disjoint_insert_left, disjoint_singleton_left, mem_insert_iff,
      mem_singleton_iff, not_or]
    exact ⟨⟨hab, Ne.symm hd'ad.1⟩, hdb, Ne.symm hd'ad.2⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_pair hd)
    (isPreconnected_pair hd') hdis with h | h
  · exact hda (h (mem_insert_of_mem _ rfl) (mem_insert _ _))
  · exact hdb' (h (mem_insert_of_mem _ rfl) (mem_insert _ _))

/-- In a P-space a countably infinite subset of a compact set contains infinitely many partners
of some point of the compact set. -/
theorem exists_infinite_partners [PSpace X] {K D : Set X} (hK : IsCompact K) (hDK : D ⊆ K)
    (hDc : D.Countable) (hDi : D.Infinite) : ∃ a ∈ K, (partners a ∩ D).Infinite := by
  by_contra hne
  push Not at hne
  let W : X → Set X := fun a ↦ ⋂ d ∈ {d | d ∈ D ∧ a ∉ closure ({d} : Set X)},
    (closure ({d} : Set X))ᶜ
  have hWo (a : X) : IsOpen (W a) := isOpen_of_isGδ (IsGδ.biInter_of_isOpen
    (hDc.mono (sep_subset D fun d ↦ a ∉ closure ({d} : Set X)))
    fun _ _ ↦ isClosed_closure.isOpen_compl)
  have haW (a : X) : a ∈ W a := by
    simp only [W, mem_iInter₂]
    exact fun _ hd ↦ hd.2
  have hWD (a : X) : W a ∩ D ⊆ insert a (partners a ∩ D) := by
    rintro d ⟨hdW, hdD⟩
    by_cases hda : d = a
    · exact Or.inl hda
    refine Or.inr ⟨⟨hda, ?_⟩, hdD⟩
    by_contra hcl
    exact mem_iInter₂.mp hdW d ⟨hdD, hcl⟩ (subset_closure rfl)
  obtain ⟨t, htK, hcov⟩ := hK.elim_nhds_subcover W fun a _ ↦ (hWo a).mem_nhds (haW a)
  refine hDi ((t.finite_toSet.biUnion fun a ha ↦
    (hne a (htK a ha)).insert a).subset fun d hd ↦ ?_)
  obtain ⟨a, ha, hdW⟩ := mem_iUnion₂.mp (hcov (hDK hd))
  exact mem_biUnion ha (hWD a ⟨hdW, hd⟩)

/-- An infinite set contains a countably infinite subset. -/
theorem exists_countable_infinite {Y : Type*} {s : Set Y} (hs : s.Infinite) :
    ∃ D ⊆ s, D.Countable ∧ D.Infinite := by
  refine ⟨range fun n ↦ (hs.natEmbedding s n : Y), ?_, countable_range _,
    infinite_range_of_injective (Subtype.val_injective.comp (hs.natEmbedding s).injective)⟩
  rintro _ ⟨n, rfl⟩
  exact (hs.natEmbedding s n).property

/-- In a biconnected P-space, a compact set misses only finitely many points of each open set
around the point with infinitely many partners. -/
theorem finite_diff [BiconnectedSpace X] [PSpace X] {K U : Set X} {c : X} (hK : IsCompact K)
    (hc : (partners c).Infinite) (hU : IsOpen U) (hcU : c ∈ U) : (K \ U).Finite := by
  by_contra hinf
  obtain ⟨D, hDs, hDc, hDi⟩ := exists_countable_infinite hinf
  obtain ⟨a, -, ha⟩ := exists_infinite_partners hK (hDs.trans sdiff_subset) hDc hDi
  have hac : a = c := eq_of_infinite (ha.mono inter_subset_left) hc
  obtain ⟨d, ⟨-, hd⟩, hdD⟩ := ha.nonempty
  obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp hd U hU (hac ▸ hcU)
  rw [mem_singleton_iff] at hy
  exact (hDs hdD).2 (hy ▸ hyU)

/-- Every biconnected P-space is coherent. -/
theorem coherentSpace [BiconnectedSpace X] [PSpace X] : CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  by_cases hfin : (K₁ ∩ K₂).Finite
  · exact hfin.isCompact
  obtain ⟨D, hDs, hDc, hDi⟩ := exists_countable_infinite hfin
  obtain ⟨a, haK, ha⟩ := exists_infinite_partners hK₁ (hDs.trans inter_subset_left) hDc hDi
  obtain ⟨b, hbK, hb⟩ := exists_infinite_partners hK₂ (hDs.trans inter_subset_right) hDc hDi
  have hab : a = b := eq_of_infinite (ha.mono inter_subset_left) (hb.mono inter_subset_left)
  have hc : (partners a).Infinite := ha.mono inter_subset_left
  refine isCompact_of_finite_subcover fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ⟨haK, hab ▸ hbK⟩)
  have hF : ((K₁ ∩ K₂) \ U i).Finite :=
    (finite_diff hK₁ hc (hUo i) hi).subset (sdiff_subset_sdiff_left inter_subset_left)
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
  classical
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxU : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self i t) hxU
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨hx, hxU⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

end TopologyByExample.BiconnectedPCoherent
