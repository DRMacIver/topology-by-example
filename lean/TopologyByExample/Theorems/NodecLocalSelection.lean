/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.NodecPart
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Strict Fréchet selection in locally compact nodec spaces

At each point, a compact neighbourhood admits a family of closed sets
missing the point which cover the complement of any smaller neighbourhood
in finitely many pieces. These sets come from closures of hyperconnected
open sets and of singletons. Choosing distinct such sets yields strict
Fréchet selection without a separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem same_closure {H G : Set X} (hh : IsOpen H) (hg : IsOpen G)
    (ph : IsPreirreducible H) (pg : IsPreirreducible G) (hi : (H ∩ G).Nonempty) :
    closure H = closure G := by
  have h : H ⊆ closure G :=
    (subset_closure_inter_of_isPreirreducible_of_isOpen ph hg hi).trans
      (closure_mono inter_subset_right)
  have g : G ⊆ closure H :=
    (subset_closure_inter_of_isPreirreducible_of_isOpen pg hh (by rwa [inter_comm])).trans
      (closure_mono inter_subset_right)
  exact Subset.antisymm (closure_minimal h isClosed_closure) (closure_minimal g isClosed_closure)

private theorem compact_neighbourhood [LocallyCompactSpace X] (h : NodecSpace X) (x : X) :
    ∃ K ∈ 𝓝 x, IsCompact K ∧ ∀ y ∈ K, y ≠ x → y ∈ hyperconnectedPart X := by
  obtain ⟨C, hc, hxc⟩ := exists_compact_mem_nhds x
  let D := (C \ hyperconnectedPart X) \ {x}
  have hf : D.Finite := (h.finite_outside_part hc).sdiff
  have hd : IsClosed D := by
    simpa using hf.isClosed_biUnion (f := fun y ↦ ({y} : Set X))
      fun _ hy ↦ h.singleton_closed hy.1.2
  obtain ⟨K, hk, hm, hs⟩ := exists_compact_subset (isOpen_interior.sdiff hd)
    (show x ∈ interior C \ D from
      ⟨mem_interior_iff_mem_nhds.mpr hxc, fun ha ↦ ha.2 rfl⟩)
  exact ⟨K, mem_interior_iff_mem_nhds.mp hm, hk, fun y hy hn ↦
    Classical.byContradiction fun ha ↦ (hs hy).2 ⟨⟨interior_subset (hs hy).1, ha⟩, hn⟩⟩

/-- Assign to each point outside the generizations of x a closed set containing
it and missing x. Only finitely many of these sets occur outside any neighbourhood. -/
private theorem closed_pieces [LocallyCompactSpace X] (h : NodecSpace X) (x : X) :
    ∃ K ∈ 𝓝 x, ∃ B : X → Set X,
      (∀ y ∈ K, x ∉ closure ({y} : Set X) → y ∈ B y ∧ x ∉ B y ∧ IsClosed (B y)) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → (B '' (K \ U)).Finite := by
  classical
  obtain ⟨K, hxk, hk, hpart⟩ := h.compact_neighbourhood x
  choose! H hH hm hp using fun y hy hn ↦ hpart y hy hn
  let B (y : X) := if x ∈ closure (H y) then closure {y} else closure (H y)
  refine ⟨K, hxk, B, ?_, ?_⟩
  · intro y hy hn
    have hne : y ≠ x := fun e ↦ hn (subset_closure e.symm)
    dsimp [B]
    split
    · exact ⟨subset_closure rfl, hn, isClosed_closure⟩
    · rename_i hx
      exact ⟨subset_closure (hm y hy hne), hx, isClosed_closure⟩
  intro U hu hx
  have hne (y) (hy : y ∈ K \ U) : y ≠ x := fun e ↦ hy.2 (e.symm ▸ hx)
  have hn : IsNowhereDense (frontier U) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hu.isClosed_compl)
  have hf : (K ∩ frontier U).Finite :=
    (hk.inter_right isClosed_frontier).finite
      ((iff_discrete.mp h _ hn).mono inter_subset_right)
  obtain ⟨F, hs, hfin, hcov⟩ := (hk.diff hu).elim_finite_subcover_image
    (b := K \ U) (c := H) (fun y hy ↦ hH y hy.1 (hne y hy))
    (fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, hm y hy.1 (hne y hy)⟩)
  apply ((hf.image (fun y ↦ closure ({y} : Set X))).union
    (hfin.image (fun y ↦ closure (H y)))).subset
  rintro _ ⟨y, hy, rfl⟩
  have hpy := hp y hy.1 (hne y hy)
  have hmy := hm y hy.1 (hne y hy)
  dsimp [B]
  split
  · rename_i hg
    have hi : (H y ∩ U).Nonempty := by
      rw [inter_comm]
      exact mem_closure_iff.mp hg U hu hx
    have ht : H y ⊆ closure U :=
      (subset_closure_inter_of_isPreirreducible_of_isOpen hpy hu hi).trans
        (closure_mono inter_subset_right)
    exact Or.inl ⟨y, ⟨hy.1, hu.frontier_eq.symm ▸ ⟨ht hmy, hy.2⟩⟩, rfl⟩
  · obtain ⟨z, hz, hzy⟩ := mem_iUnion₂.mp (hcov hy)
    have hz' := hs hz
    exact Or.inr ⟨z, hz, same_closure (hH z hz'.1 (hne z hz')) (hH y hy.1 (hne y hy))
      (hp z hz'.1 (hne z hz')) hpy ⟨y, hzy, hmy⟩⟩

/-- Every locally compact nodec space is strictly Fréchet–Urysohn. -/
theorem strictlyFrechet_of_locallyCompact [LocallyCompactSpace X] (h : NodecSpace X) :
    StrictlyFrechetUrysohn X := by
  classical
  intro A x hx
  obtain ⟨K, hk, B, hb, hf⟩ := h.closed_pieces x
  let P (n : ℕ) := ∃ y ∈ A n, x ∈ closure ({y} : Set X)
  have : Nonempty X := ⟨x⟩
  choose! s hs hcl using fun n (hn : P n) ↦ hn
  have hit (U : Set X) (hu : IsOpen U) (hm : x ∈ U) (n) (hn : P n) : s n ∈ U :=
    (specializes_iff_mem_closure.mpr (hcl n hn)).mem_open hu hm
  by_cases hp : ∀ n, P n
  · exact ⟨s, fun n ↦ hs n (hp n), tendsto_nhds.mpr fun U hu hm ↦
      Eventually.of_forall fun n ↦ hit U hu hm n (hp n)⟩
  obtain ⟨k, hnk⟩ := not_forall.mp hp
  have hi (n) (hn : ¬P n) : (B '' (K ∩ A n)).Infinite := by
    intro hfin
    have hpoint (y) (hy : y ∈ K ∩ A n) := hb y hy.1 (fun ht ↦ hn ⟨y, hy.2, ht⟩)
    have hc : IsClosed (⋃₀ (B '' (K ∩ A n))) := by
      apply hfin.isClosed_sUnion
      rintro _ ⟨y, hy, rfl⟩
      exact (hpoint y hy).2.2
    have hm : x ∉ ⋃₀ (B '' (K ∩ A n)) := by
      rintro ⟨_, ⟨y, hy, rfl⟩, hxy⟩
      exact (hpoint y hy).2.1 hxy
    obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp (hx n) _
      (inter_mem hk (hc.isOpen_compl.mem_nhds hm))
    exact hy' (mem_sUnion.mpr ⟨B y, mem_image_of_mem _ ⟨hy, ha⟩, (hpoint y ⟨hy, ha⟩).1⟩)
  let r (n : ℕ) := if P n then k else n
  have hr (n : ℕ) : ¬P (r n) := by
    unfold r
    split <;> assumption
  obtain ⟨D, hd, hm⟩ := Alpha.choose_distinct (fun n ↦ B '' (K ∩ A (r n)))
    (fun n ↦ hi _ (hr n))
  choose y hy he using hm
  refine ⟨fun n ↦ if P n then s n else y n, fun n ↦ ?_,
    tendsto_nhds.mpr fun U hu hxu ↦ ?_⟩
  · dsimp only
    split
    · rename_i hn
      exact hs n hn
    · rename_i hn
      simpa only [r, ite_eq_right hn] using (hy n).2
  have hev : ∀ᶠ n in atTop, D n ∉ B '' (K \ U) := by
    rw [← Nat.cofinite_eq_atTop]
    exact ((hf U hu hxu).preimage hd.injOn).compl_mem_cofinite
  refine hev.mono fun n hn ↦ ?_
  change (if P n then s n else y n) ∈ U
  split
  · exact hit U hu hxu n ‹_›
  · exact Classical.byContradiction fun hny ↦ hn ⟨y n, ⟨(hy n).1, hny⟩, he n⟩

end TopologyByExample.NodecSpace
