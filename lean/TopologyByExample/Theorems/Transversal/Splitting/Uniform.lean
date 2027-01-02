/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network

/-!
# Convergence on a homogeneous thinning

It suffices to test neighbourhoods which together recognise convergence
on the given support. These can be the cylinders on individual coordinates
of a product. For each member of the testing family assume that almost
every thinned row lies wholly on one side of that member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
  {D : Set X} {L : Set (Set X)}

/-- A family tests a neighbourhood if each infinite converging set in the
support meets some member inside the neighbourhood infinitely. The tested
neighbourhoods together suffice to recognise convergence on the support. -/
@[expose] def TestsConvergenceOn (x : X) (D : Set X) (L : Set (Set X)) : Prop :=
  ∀ B ⊆ D, (∀ U ∈ 𝓝 x, (∀ A ⊆ D, A.Infinite → Converges x A →
    ∃ W ∈ L, W ⊆ U ∧ (W ∩ A).Infinite) → (B \ U).Finite) → Converges x B

/-- A cs*-network tests every open neighbourhood. -/
theorem NetworkOn.tests (hw : NetworkOn x D L) : TestsConvergenceOn x D L := by
  intro B _ h U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  exact (h V (hv.mem_nhds hx) (hw V hv hx)).subset (sdiff_subset_sdiff_right hvu)

/-- On a thinning eventually homogeneous for each test, a convergent
transversal through any subfamily forces convergence of its union. -/
theorem TestsConvergenceOn.uniform_of_homogeneous (hw : TestsConvergenceOn x D L)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D)
    {t : ℕ → Set X} (ht : ∀ i, t i ⊆ s i)
    (hh : ∀ W ∈ L, ∀ᶠ i in atTop, t i ⊆ W ∨ Disjoint (t i) W) :
    ∀ I ∈ rowIdeal .hit x t, Converges x (⋃ i ∈ I, t i) := by
  rintro I ⟨A, ha, hm⟩
  apply hw _ (iUnion_subset fun i ↦ iUnion_subset fun _ ↦ (ht i).trans (her i))
  intro U hu hU
  let J := {i ∈ I | ¬ t i ⊆ U}
  suffices J.Finite by
    refine (this.biUnion (t := fun i ↦ s i \ U) fun i _ ↦ (hs i).2.2 _ hu).subset ?_
    rintro z ⟨hz, hn⟩
    obtain ⟨i, him, hzi⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, ⟨him, fun h ↦ hn (h hzi)⟩, ht i hzi, hn⟩
  by_contra hin
  have : Infinite J := Set.Infinite.to_subtype hin
  choose a hat haa using fun i : J ↦ show (t i ∩ A).Nonempty from hm i i.property.1
  have hai : Injective a := by
    intro i j hij
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd hn) (ht i (hat i)) (hij.symm ▸ ht j (hat j))
  obtain ⟨W, hW, hwu, hit⟩ := hU (range a)
    (range_subset_iff.mpr fun i ↦ her i (ht i (hat i))) (infinite_range_of_injective hai)
    (ha.subset (range_subset_iff.mpr haa))
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hh W hW)
  have hinj : Injective (Subtype.val : J → ℕ) := Subtype.val_injective
  refine hit ((((finite_Iio n).preimage hinj.injOn).image a).subset ?_)
  rintro _ ⟨hz, i, rfl⟩
  refine ⟨i, show i.val < n from lt_of_not_ge fun hle ↦ ?_, rfl⟩
  exact (hn i hle).elim (fun h ↦ i.property.2 (h.trans hwu))
    fun h ↦ disjoint_left.mp h (hat i) hz

/-- When each subfamily with a convergent transversal has convergent
union, its three row ideals agree. -/
theorem coincide_of_uniform (hs : Rows x s)
    (hu : ∀ I ∈ rowIdeal .hit x s, Converges x (⋃ i ∈ I, s i)) :
    ∀ q, rowIdeal q x s = rowIdeal .hit x s := by
  intro q
  refine Subset.antisymm ?_ ?_
  · cases q with
    | cofinite => exact (rowIdeal.cofinite_subset hs).trans rowIdeal.infinite_subset
    | infinite => exact rowIdeal.infinite_subset
    | hit => exact Subset.rfl
  exact fun I hI ↦ ⟨_, hu I hI, fun i him ↦ (q.takes_self (hs i).2.1).mono
    fun _ hz ↦ mem_iUnion₂.mpr ⟨i, him, hz⟩⟩

end TopologyByExample.Alpha.Transversal
