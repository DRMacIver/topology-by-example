/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.NodecPart
import Mathlib.Data.Nat.Pairing

/-!
# Disjoint closed sets in compact-bounded nodec spaces

A compact set meeting disjoint open sets in a closed subspace must
contain a point of that subspace without a hyperconnected ambient open
neighbourhood. The finiteness of such points obstructs an infinite
array with disjoint closed supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem outside_of_disjoint {K F : Set X} (hk : IsCompact K) (hf : IsClosed F)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hd : Pairwise (Disjoint on U))
    (hs : ∀ n, U n ⊆ F) (hm : ∀ n, (U n ∩ K).Nonempty) :
    ∃ x ∈ K \ hyperconnectedPart X, x ∈ F := by
  choose u hu using hm
  have hc := hk.inter_right hf
  obtain ⟨x, hx, hcl⟩ := hc.isCountablyCompact.seq_clusterPt u
    (Eventually.of_forall fun n ↦ ⟨(hu n).2, hs n (hu n).1⟩)
  refine ⟨x, ⟨hx.1, ?_⟩, hx.2⟩
  rintro ⟨V, hv, hxv, hi⟩
  have hfreq := mapClusterPt_iff_frequently.mp hcl V (hv.mem_nhds hxv)
  obtain ⟨i, hvi⟩ := hfreq.exists
  obtain ⟨j, hvj, hij⟩ := (hfreq.and_eventually (eventually_gt_atTop i)).exists
  obtain ⟨z, -, hzi, hzj⟩ := hi (U i) (U j) (ho i) (ho j)
    ⟨u i, hvi, (hu i).1⟩ ⟨u j, hvj, (hu j).1⟩
  exact disjoint_left.mp (hd hij.ne) hzi hzj

/-- In a compact-bounded nodec space a sequence of disjoint closed sets
cannot each contain infinitely many disjoint nonempty ambient open sets. -/
theorem no_disjoint_array (h : NodecSpace X) (hb : CompactBoundedSpace X)
    (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n)) (hd : Pairwise (Disjoint on F))
    (hrow : ∀ n, ∃ U : ℕ → Set X, (∀ i, IsOpen (U i) ∧ (U i).Nonempty ∧ U i ⊆ F n) ∧
      Pairwise (Disjoint on U)) : False := by
  choose U ho hu using hrow
  obtain ⟨K, hk, hm⟩ := hb (fun m ↦ U (Nat.unpair m).1 (Nat.unpair m).2)
    (fun _ ↦ (ho _ _).1) (fun _ ↦ (ho _ _).2.1)
  have hits (n i : ℕ) : (U n i ∩ K).Nonempty := by
    simpa only [Nat.unpair_pair] using hm (Nat.pair n i)
  choose x hx hF using fun n ↦ outside_of_disjoint hk (hc n) (U n)
    (fun _ ↦ (ho _ _).1) (hu n) (fun _ ↦ (ho _ _).2.2) (hits n)
  have hinj : Injective x := by
    intro n m he
    exact by_contra fun hn ↦ disjoint_left.mp (hd hn) (hF n) (he.symm ▸ hF m)
  exact (infinite_range_of_injective hinj).not_finite
    ((h.finite_outside_part hk).subset (range_subset_iff.mpr hx))

end TopologyByExample.NodecSpace
