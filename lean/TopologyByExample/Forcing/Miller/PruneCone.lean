/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PruneConeTree

/-!
# Preserving a Miller fusion level while pruning a tail of one split

Choose the cutoff at an available child strictly above the fusion parameter.
Every reserved child at the split has index at most the cutoff. No protected
split lies inside a cone where the pruning makes a change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

variable {n : ZFSet.{u}}

omit [TransitiveModel M] in
/-- All protected splits are outside the changed cones. -/
theorem protected_outside (hT : IsMillerTree M T) (hs : s ∈ T) (hsp : MillerSplit T s)
    (hm : m ∈ ZFSet.omega) (hnm : n ∈ m) (hu : MillerProtected n T u) :
    Outside s m u := by
  intro i hi hmi hsub
  have hsu : s ⊆ u := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : s ≠ u := by
    rintro rfl
    exact snoc_not_subset_self _ _ hsub
  obtain ⟨t, -, hb, hst, -, -⟩ := hu.earlier hT hs hsp hsu hne
  have hp := (hb.subset hst).protected hs hsp
  have hc := hT.prefix_mem hu.mem (snoc_mem_finSeqs (hT.2.1 hs) hi) hsub
  have hnot : ¬ MillerBounded n (snoc s i) := fun h ↦
    ZFSet.mem_irrefl i ((isOrdinal_omega.mem hi).isTransitive _ hmi
      ((isOrdinal_omega.mem hm).isTransitive _ hnm h.snoc_index))
  exact (hp.site hi hc hnot).not_below hT hu hsub

/-- The fusion order at n allows this pruning whenever m is an available
index above n. -/
theorem Data.keep (h : Data M T s J F) (hsp : MillerSplit T s)
    (hm : m ∈ ZFSet.omega) (hnm : n ∈ m) (hc : snoc s m ∈ T) :
    MillerLeAt M n (prune T s m J F) T := by
  refine ⟨millerPoset_le_iff.mpr ⟨h.pruned_tree hm, h.tree, ZFSet.sep_subset⟩, ?_⟩
  intro u hu hp
  have ho := protected_outside h.tree h.base hsp hm hnm hp
  refine ⟨h.outside_split ho hu hp.split, fun k hk hr ↦ ?_⟩
  by_cases he : u = s
  · subst u
    refine Outside.mem (s := s) (m := m) ?_ hr.child
    intro i _ hmi hsub
    have heq : i = k := snoc_index_eq_of_subset (h.tree.2.1 hr.child) hsub (fun _ hx ↦ hx)
    subst i
    obtain ⟨p, hpn, hnext⟩ := hr
    have hpm := (isOrdinal_omega.mem hm).isTransitive _ hnm hpn
    exact hnext.2.2 m hmi ((isOrdinal_omega.mem hm).isTransitive _ hpm) hc
  exact (ho.child (h.tree.2.1 h.base) (h.tree.2.1 hu) he hk).mem hr.child

end MillerPruneCone

/-- At a split of a Miller tree, prune all sufficiently large children
to an unbounded family of prescribed refinements while preserving the
fusion order at n. The split itself need not be protected. -/
theorem miller_prune_cone {T n s J F X : ZFSet.{u}} (hT : IsMillerTree M T)
    (hn : n ∈ ZFSet.omega) (hs : s ∈ T) (hsp : MillerSplit T s)
    (hj : J ∈ M) (hi : IsInfiniteSubOmega J) (hc : ∀ i ∈ J, snoc s i ∈ T)
    (hf : F ∈ M) (hF : ZFSet.IsFunc J X F)
    (hle : ∀ i ∈ J, (millerPoset M).Le (apply F i) (millerSubtree T (snoc s i))) :
    ∃ S, MillerLeAt M n S T ∧ ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      m ∈ i → snoc s i ∈ S → i ∈ J ∧ millerSubtree S (snoc s i) ⊆ apply F i := by
  have h : MillerPruneCone.Data M T s J F := ⟨hT, hs, hj, hi, hc, hf, isFunction_of_isFunc hF,
    dom_eq_of_isFunc hF, hle⟩
  obtain ⟨m, hm, hnm, hchild⟩ := hsp _ hn
  exact ⟨_, h.keep hsp hm hnm hchild, m, hm, fun _ hki hmk ↦ h.cone_subset hki hmk⟩

end TopologyByExample.Forcing
