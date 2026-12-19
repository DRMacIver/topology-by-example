/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointFusion
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.Miller.Sites

/-!
# Decisions on a fused Miller tree

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

open PPointLimit

variable {R T C D A v : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Family

variable (h : Family M T C E)

include h

/-- Any split of a subtree of the fusion is the stem of a reachable state. -/
theorem split_state (hs : R ⊆ fusion T C)
    (hv : v ∈ R) (hsp : MillerSplit R v) : ∃ V ∈ C, IsMillerStem V v := by
  obtain ⟨i, hi, -, hvi⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨j, -, hij, hvj⟩ := hsp i hi
  exact h.fork (hs hv) (hs hvi) (hs hvj) (fun he ↦ ZFSet.mem_irrefl j (he ▸ hij))

/-- If each step covers A up to the length of the preceding stem,
positive decisions for all bits in A are dense below the fusion. -/
theorem dense (hd : Table (millerPoset M) D) (ha : A ⊆ ZFSet.omega)
    (hc : ∀ U ∈ C, ∀ k ∈ ZFSet.omega, ∀ V ∈ C, E U k V →
      ∀ u, IsMillerStem U u → Covers D V A (dom u)) :
    ∀ i ∈ A, ∀ R, (millerPoset M).Le R (fusion T C) →
      ∃ W, (millerPoset M).Le W R ∧ ZFSet.pair W i ∈ D := by
  intro i hi R hr
  obtain ⟨hR, -, hs⟩ := millerPoset_le_iff.mp hr
  obtain ⟨u, hu, -, hsp, hl⟩ := hR.long_split hR.2.2.1 (ZFSet.omega_succ (ha hi))
  obtain ⟨U, hU, hsu⟩ := h.split_state hs hu hsp
  obtain ⟨j, -, -, hchild⟩ := hsp _ ZFSet.omega_zero
  obtain ⟨v, hv, hsub, hvsp⟩ := hR.exists_split hchild
  obtain ⟨V, hV, hsv⟩ := h.split_state hs hv hvsp
  have huv : u ⊆ v := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : U ≠ V := by
    rintro rfl
    have he := hsu.unique (h.tree hU).2.1 hsv
    rw [← he] at hsub
    exact snoc_not_subset_self _ _ hsub
  have hv' : (millerPoset M).Le (millerSubtree R v) V :=
    millerPoset_le_iff.mpr ⟨hR.subtree hv, h.tree hV, fun _ hx ↦
      h.cone_subset hV hsv (ZFSet.mem_sep.mpr
        ⟨hs (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩)⟩
  refine ⟨_, millerSubtree_le hR hv, hd.mono hv' ?_⟩
  cases h.follows hU hV hsu hsv huv with
  | nil => exact (hne rfl).elim
  | cons _ hk he tail =>
    exact hd.mono (millerPoset_le_iff.mpr ⟨h.tree hV, h.tree tail.start, h.below tail⟩)
      (hc _ hU _ hk _ tail.start he u hsu i hi (hl (ZFSet.mem_insert _ _)))

end Family

end MillerPPoint

end TopologyByExample.Forcing
