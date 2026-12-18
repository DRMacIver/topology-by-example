/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.GridProperties

/-!
# Coding points and regular open sets by small families

If a space has a network of size at most continuum, each Gδ point can be singled
out by countably many network members. In a regular space of countable tightness,
closures of countable subsets of a dense set give a network. Countable local
π-bases on a dense set give a different coding for regular open sets under ccc.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SmallNetworks

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A network of size at most continuum suffices to code Gδ points by sequences. -/
public theorem of_network {ι : Type u} (F : ι → Set X) (hc : #ι ≤ 𝔠)
    (hF : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ i, x ∈ F i ∧ F i ⊆ V)
    (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  obtain ⟨U, ho, hx, hs⟩ := PiBounds.open_sequence h
  choose f hf hsub using fun x n ↦ hF x (U x n) (ho x n) (hx x n)
  have hi : Function.Injective f := by
    intro x y he
    by_contra hxy
    obtain ⟨n, hn⟩ := hs x y hxy
    exact hn (hsub x n (he.symm ▸ hf y n))
  exact (mk_le_of_injective hi).trans (PiBounds.seq_size hc)

/-- A basis of size at most continuum suffices to code Gδ points. -/
public theorem weight [WeightAtMostContinuum X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := WeightAtMostContinuum.out (X := X)
  refine of_network (fun i : B ↦ i.val) hc ?_ h
  intro x V ho hx
  obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hx ho
  exact ⟨⟨W, hw⟩, hxw, hwv⟩

/-- A regular space of countable tightness and density at most continuum admits
a network of size at most continuum. This controls its cardinality at Gδ points. -/
public theorem tight [RegularSpace X] [CountablyTightSpace X]
    (hd : Cardinals.density X ≤ 𝔠) (h : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  obtain ⟨D, hD, hsize⟩ := Cardinals.exists_dense_mk_le_density X
  let F (p : ℕ → D) := closure (range (fun n ↦ (p n).val))
  refine of_network F (PiBounds.seq_size (hsize.trans hd)) ?_ h
  intro x V ho hx
  obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  have hi := hD.open_subset_closure_inter isOpen_interior (mem_interior_iff_mem_nhds.mpr hk)
  obtain ⟨C, hc, hcnt, hcx⟩ := CountablyTightSpace.out _ x hi
  obtain ⟨g, rfl⟩ := hcnt.exists_eq_range (closure_nonempty_iff.mp ⟨x, hcx⟩)
  let p (n : ℕ) : D := ⟨g n, (hc (mem_range_self n)).2⟩
  exact ⟨p, hcx,
    (closure_minimal (hc.trans (inter_subset_left.trans interior_subset)) hcl).trans hs⟩

/-- Local π-bases on a small dense set suffice to code all regular open sets under ccc. -/
public theorem semiregular [SemiregularSpace X] [CountablePiCharacter X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hd : Cardinals.density X ≤ 𝔠) : WeightAtMostContinuum X := by
  obtain ⟨D, hD, hsize⟩ := Cardinals.exists_dense_mk_le_density X
  choose B hb using PiBounds.local_family (X := X)
  let W (p : ℕ → D × ℕ) := interior (closure (⋃ n, B (p n).1 (p n).2))
  refine ⟨range W, ?_, mk_range_le.trans (PiBounds.seq_size ?_)⟩
  · refine SemiregularSpace.isTopologicalBasis.isTopologicalBasis_of_exists_subset ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_interior
    intro U hu x hx
    have hreg : interior (closure U) = U := hu
    have ho : IsOpen U := hreg ▸ isOpen_interior
    obtain ⟨p, hp, hcov⟩ := PiBounds.thin B hb hccc D U ho
      (hD.inter_open_nonempty _ ho ⟨x, hx⟩)
    refine ⟨W p, mem_range_self _, ?_, (interior_mono (closure_mono hp)).trans hreg.subset⟩
    exact interior_maximal (fun y hy ↦ closure_minimal hcov isClosed_closure
      (hD.open_subset_closure_inter ho hy)) ho hx
  · rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
    exact (mul_le_mul' (hsize.trans hd) aleph0_le_continuum).trans_eq
      (mul_eq_self aleph0_le_continuum)

end TopologyByExample.SmallNetworks
