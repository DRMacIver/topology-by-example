/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# Bases which are σ-disjoint and σ-locally countable

Let a space have a base `⋃ m, D m` with disjoint families `D m` and a base `⋃ n, C n` with locally
countable families `C n`. For a member `d` of `D m` let `d_n` be the union of the members of `C n`
contained in `d`. For fixed `m` and `n` the nonempty sets `d_n` are disjoint. A nonempty member of
`C n` is contained in at most one member of `D m`, so these sets are also a locally countable
family. Together they form a base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DisjointCountableBase

/-- The union of the members of `C` contained in `d`. -/
def shrink {X : Type*} (C : Set (Set X)) (d : Set X) : Set X := ⋃₀ {c ∈ C | c ⊆ d}

theorem shrink_subset {X : Type*} (C : Set (Set X)) (d : Set X) : shrink C d ⊆ d :=
  sUnion_subset fun _ h ↦ h.2

/-- If a space has a `σ`-disjoint base and a `σ`-locally countable base, then it has a base with
both properties. -/
theorem exists_base {X : Type*} [TopologicalSpace X] {D C : ℕ → Set (Set X)}
    (hD : ∀ n, (D n).PairwiseDisjoint id) (hDb : IsTopologicalBasis (⋃ n, D n))
    (hC : ∀ n, IsLocallyCountable (fun U : ↥(C n) ↦ U.val))
    (hCb : IsTopologicalBasis (⋃ n, C n)) :
    ∃ B : ℕ → Set (Set X), (∀ n, (B n).PairwiseDisjoint id ∧
      IsLocallyCountable (fun U : ↥(B n) ↦ U.val)) ∧
      IsTopologicalBasis (⋃ n, B n) := by
  let B (n : ℕ) : Set (Set X) := shrink (C n.unpair.2) '' D n.unpair.1
  refine ⟨B, fun n ↦ ⟨?_, fun x ↦ ?_⟩, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro _ ⟨d, hd, rfl⟩ _ ⟨e, he, rfl⟩ hne
    exact (hD _ hd he fun h ↦ hne (h ▸ rfl)).mono (shrink_subset _ _) (shrink_subset _ _)
  · obtain ⟨U, hU, hxU, hc⟩ := hC n.unpair.2 x
    refine ⟨U, hU, hxU, ?_⟩
    -- a member of `C` determines the member of `D` which contains it
    let F (c : Set X) : Set (Set X) := shrink (C n.unpair.2) '' {d ∈ D n.unpair.1 | c ⊆ d}
    refine ((hc.biUnion (t := fun c _ ↦ F c.val) fun c hc' ↦ ?_).preimage
      (f := Subtype.val) Subtype.val_injective).mono ?_
    · refine Set.Subsingleton.countable (Set.Subsingleton.image ?_ _)
      rintro d ⟨hd, hcd⟩ e ⟨he, hce⟩
      obtain ⟨y, -, hy⟩ := hc'
      by_contra hne
      exact Set.disjoint_left.1 (hD _ hd he hne) (hcd hy) (hce hy)
    · rintro ⟨_, d, hd, rfl⟩ ⟨y, hyU, c, ⟨hc1, hcd⟩, hyc⟩
      exact mem_biUnion (show (⟨c, hc1⟩ : ↥(C n.unpair.2)) ∈ {i | (U ∩ i.val).Nonempty} from
        ⟨y, hyU, hyc⟩) ⟨d, ⟨hd, hcd⟩, rfl⟩
  · intro b hb
    obtain ⟨n, d, -, rfl⟩ := mem_iUnion.1 hb
    exact isOpen_sUnion fun c hc ↦ hCb.isOpen (mem_iUnion.2 ⟨_, hc.1⟩)
  · intro x O hx hO
    obtain ⟨d, hd, hxd, hdO⟩ := hDb.exists_subset_of_mem_open hx hO
    obtain ⟨c, hc, hxc, hcd⟩ :=
      hCb.exists_subset_of_mem_open hxd (hDb.isOpen hd)
    obtain ⟨m, hm⟩ := mem_iUnion.1 hd
    obtain ⟨n, hn⟩ := mem_iUnion.1 hc
    refine ⟨shrink (C n) d, mem_iUnion.2 ⟨Nat.pair m n, ?_⟩, ⟨c, ⟨hn, hcd⟩, hxc⟩,
      (shrink_subset _ _).trans hdO⟩
    simp only [B, Nat.unpair_pair]
    exact ⟨d, hm, rfl⟩

/-- TBE-OP-2467: a space with a `σ`-disjoint base and a `σ`-locally countable base has a base which
is the union of countably many families, each of them disjoint and locally countable. -/
theorem op2467 :
    HoustonAndNadlerContinua.FleissnerReedSigmaDisjointAndSigmaLocallyCountableBase := by
  rintro X _ - - ⟨D, hD, hDb⟩ ⟨C, hC, hCb⟩
  exact exists_base hD hDb hC hCb

end TopologyByExample.OpenProblems.Resolved.DisjointCountableBase
