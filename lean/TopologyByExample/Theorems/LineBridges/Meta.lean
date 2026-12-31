/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.DenseCharts
public import TopologyByExample.Theorems.SparseTwin044

/-!
# Countable metacompactness and closed discrete sets in Baire spaces

Combine the colours in decreasing tails. An open enlargement of
each tail is dense, so the enlargements cannot have empty intersection
if the space is Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace ClosureTests

variable {X : Type*} [TopologicalSpace X]

theorem not_countably_metacompact [Nonempty X] [BaireSpace X] [CountablePiWeight X] {F : Set X}
    (hc : IsClosed F) (hd : IsDiscrete F) (h : Hits F) : ¬ CountablyMetacompactSpace X := by
  obtain ⟨A, ha, hp, hh⟩ := colours h
  let T (n : ℕ) := ⋃ i ≥ n, A i
  have ht (n) : IsClosed (T n) := by
    apply isClosed_of_subset_discrete_closed _ hd hc
    exact iUnion₂_subset fun i _ ↦ ha i
  have hm : Antitone T := by
    intro n m h x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, h.trans hi, hxi⟩
  have he : (⋂ n, T n) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 0)
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx (i + 1))
    exact disjoint_left.mp (hp (show i ≠ j by omega)) hi hj'
  intro hmeta
  obtain ⟨V, ho, hs, hv⟩ := exists_open_supersets_of_countablyMetacompactSpace T ht hm he
  have hdense : Dense (⋂ i, V i) := by
    apply dense_iInter_of_isOpen ho
    intro i
    exact dense (hh i) (ho i) fun _ hx ↦ hs i (mem_iUnion₂.mpr ⟨i, le_rfl, hx⟩)
  exact hdense.nonempty.ne_empty hv

end ClosureTests

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

theorem not_countably_metacompact {i : I} (hd : D.DenseRow i) :
    ¬ CountablyMetacompactSpace D.Space := by
  have := D.pi_weight hd
  have := D.baire hd
  have : Nonempty D.Space := ⟨D.joint (i, 0)⟩
  exact ClosureTests.not_countably_metacompact D.closed D.discrete (D.hits hd)

end Rows

end TopologyByExample.LineBridges
