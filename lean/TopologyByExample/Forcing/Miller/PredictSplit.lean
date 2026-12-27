/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Real
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Definable tests at a split along the Miller real

If a ground-model test accepts all sufficiently large immediate successors
at each split of a condition in the generic, some split of that condition
on the generic branch passes the test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPredict

variable {H : Set ZFSet.{u}} {T : ZFSet.{u}}

/-- Meet a definable condition on the successor index at some split in T. -/
theorem hit_split (hH : IsGeneric (millerPoset M) H) (ht : T ∈ H)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P)
    (hbig : ∀ s ∈ T, MillerSplit T s → ∃ N ∈ ZFSet.omega,
      ∀ i ∈ ZFSet.omega, N ∈ i → P s i) :
    ∃ s ∈ T, MillerSplit T s ∧ ∃ i ∈ ZFSet.omega,
      snoc s i ⊆ val H (millerRealName M) ∧ P s i := by
  let Q (R) := ∃ s ∈ T, MillerSplit T s ∧ ∃ i ∈ ZFSet.omega, P s i ∧
    ∃ v ∈ T, v = snoc s i ∧ ∃ t ∈ R, IsMillerStem R t ∧ v ⊆ t
  have htM := (mem_millerP.mp (hH.subset ht)).1
  have hd : Definable1 M Q := DefinablePred.bex_const trans htM
    (((DefinablePred.millerSplit 0 1).spec htM).and
      (DefinablePred.bex_const trans omega_mem
        ((hp.reindex (fun | 0 => 1 | _ => 0)).and (DefinablePred.bex_const trans htM
          ((PureDelta0.isSnoc 2 1 0).toDefinablePred.and
            (DefinablePred.bex trans 3 ((DefinablePred.millerStem 4 0).and
              (PureDelta0.subset 1 0).toDefinablePred)))))))
  have hdense : ∀ R ∈ (millerPoset M).P, (millerPoset M).Le R T →
      ∃ V ∈ (millerPoset M).P, (millerPoset M).Le V R ∧ Q V := by
    intro R _ hr
    obtain ⟨hR, -, hsub⟩ := millerPoset_le_iff.mp hr
    obtain ⟨s, hs⟩ := hR.exists_stem
    have hsp := hs.2.2.mono hsub
    obtain ⟨N, hn, hh⟩ := hbig _ (hsub hs.1) hsp
    obtain ⟨i, hi, hni, hv⟩ := hs.2.2 _ hn
    obtain ⟨t, ht', hvt, hts⟩ := hR.exists_split hv
    have hstem := hts.stem_subtree ht'
    exact ⟨_, mem_millerP.mpr (hR.subtree ht'), millerSubtree_le hR ht',
      s, hsub hs.1, hsp, i, hi, hh _ hi hni, _, hsub hv, rfl, t, hstem.1, hstem, hvt⟩
  obtain ⟨V, hv, ⟨s, hs, hsp, i, hi, hpi, _, -, rfl, t, -, hstem, hvt⟩, -⟩ :=
    hH.meets_definable_denseBelow ht hd hdense
  exact ⟨s, hs, hsp, i, hi, fun _ hx ↦ hstem.subset_real hH hv (hvt hx), hpi⟩

end MillerPredict

end TopologyByExample.Forcing
