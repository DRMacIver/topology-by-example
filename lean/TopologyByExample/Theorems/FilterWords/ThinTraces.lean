/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraces.Traces
public import TopologyByExample.Theorems.FilterWords.GridWords

/-!
# Locally finite thinnings in Lindelöf Σ-spaces

The same thinning argument that rules out 2-Markov strategies also
excludes Lindelöf Σ-spaces. A compact set can meet only finitely
many members of a locally finite family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

/-- Each compact set meets only finitely many members of a
family admitting locally finite thinnings. -/
theorem HasLocallyFiniteThinnings.finite_hits {X ι : Type*} [TopologicalSpace X]
    {S : ι → Set X} (hs : HasLocallyFiniteThinnings S) {K : Set X} (hk : IsCompact K) :
    {i | (K ∩ S i).Nonempty}.Finite := by
  by_contra hn
  obtain ⟨J,hj,hj',h⟩ := hs _ hn
  choose U ho hx hu using h
  obtain ⟨E,he⟩ := hk.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x,hx x⟩)
  refine hj' ((E.finite_toSet.biUnion fun x _ ↦ hu x).subset fun i hi ↦ ?_)
  obtain ⟨x,hx',hm⟩ := hj hi
  obtain ⟨y,hy,hxy⟩ := mem_iUnion₂.mp (he hx')
  exact mem_iUnion₂.mpr ⟨y,hy,hi,x,hxy,hm⟩

/-- In a Lindelöf Σ-space only countably many indices can have
nonempty sets in such a family. -/
theorem HasLocallyFiniteThinnings.countable_index {X ι : Type*} [TopologicalSpace X]
    {S : ι → Set X} (hs : HasLocallyFiniteThinnings S) (hne : ∀ i, (S i).Nonempty)
    (hl : LindelofSigma X) : Countable ι := by
  choose f hf using hne
  have hc : (range f).Countable := by
    refine hl.countable_of_finite_compact_traces fun K hk ↦
      ((hs.finite_hits hk).image f).subset ?_
    rintro _ ⟨⟨i,rfl⟩,hi⟩
    exact mem_image_of_mem _ ⟨_,hi,hf i⟩
  refine countable_univ_iff.mp ((hc.biUnion fun x _ ↦
    (hs.finite_hits (isCompact_singleton (x := x))).countable).mono ?_)
  exact fun i _ ↦ mem_iUnion₂.mpr ⟨f i,mem_range_self i,_,mem_singleton _,hf i⟩

end TopologyByExample.CoverGames

namespace TopologyByExample.FilterTree

variable {ι κ : Type} {F : Filter ι} {e : κ ↪ ι}

/-- An uncountable subalphabet with no sequence approaching
the filter precludes the Lindelöf Σ property. -/
theorem not_lindelof_sigma [Uncountable κ] (ho : OmitsPoints F)
    (h : ∀ g : ℕ → κ, ¬ Tendsto (e ∘ g) atTop F) : ¬ LindelofSigma (Tree F) := by
  let s : Tree F := []
  have ht := thin_cones ho h s (fun _ ↦ Subset.rfl)
  exact fun hl ↦ not_countable (ht.countable_index (fun _ ↦ ⟨_,self_mem_cone _⟩) hl)

end TopologyByExample.FilterTree
