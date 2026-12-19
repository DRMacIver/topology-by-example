/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel

/-!
# Reading successors of the generic Laver branch

The generic real chooses a successor at each level above the stem
of a condition in the filter. The filter contains a stronger tree
lying entirely in the subtree determined by this successor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

/-- In a tree from the generic filter, every coordinate at or past the
stem is witnessed by a successor whose subtree contains a condition
in the filter. -/
theorem generic_successor (hG : IsGeneric (laverPoset M.carrier) G)
    {V u n : ZFSet.{u}} (hV : V ∈ G) (hu : IsLaverStem V u)
    (hn : n ∈ ZFSet.omega) (hun : dom u ⊆ n) :
    ∃ t ∈ V, u ⊆ t ∧ dom t = n ∧
      ∃ k ∈ ZFSet.omega, apply (val G (laverRealName M.carrier)) n = k ∧ snoc t k ∈ V ∧
        ∃ W ∈ G, W ⊆ laverSubtree V (snoc t k) := by
  have hVt := mem_laverP.mp (hG.subset hV)
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hf := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  obtain ⟨n', _, k, hk, hnk, U, hU, s, -, hs, hsk⟩ := (mem_val_laverRealName hG).mp hp
  obtain ⟨rfl, hkf⟩ := ZFSet.pair_inj.mp hnk
  obtain ⟨W, hW, hwv, hwu⟩ := hG.directed hV hU
  have hWt := mem_laverP.mp (hG.subset hW)
  obtain ⟨r, hr⟩ := hWt.2.2.2
  have hrf := hWt.2.1 hr.1
  have hw := (laverPoset_le_iff.mp hwv).2.2
  have hur := hr.subset_of_tree_subset hVt.2.1 hw hu
  have hsr := hr.subset_of_tree_subset (mem_laverP.mp (hG.subset hU)).2.1
    (laverPoset_le_iff.mp hwu).2.2 hs
  have hkr : ZFSet.pair n k ∈ r := hsr hsk
  have hnr := mem_dom.mpr ⟨_, hkr⟩
  have hsub : n ⊆ dom r :=
    (isOrdinal_omega.mem (finSeqs_dom_mem_omega hrf)).isTransitive _ hnr
  let t := restrict r n
  have htf : t ∈ finSeqs ZFSet.omega := restrict_mem_finSeqs hrf hsub hn
  have ht : t ∈ V := hw (hWt.2.2.1 _ hr.1 _ hnr)
  have hut : u ⊆ t := by
    intro p hp
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hVt.2.1 hu.1)).1 p hp
    exact pair_mem_restrict.mpr ⟨hur hp, hun (mem_dom.mpr ⟨_, hp⟩)⟩
  have hd : dom t = n := dom_restrict_of_subset hsub
  have hvr : snoc t k ⊆ r := by
    intro p hp
    rcases mem_snoc.mp hp with rfl | hm
    · rw [hd]
      exact hkr
    exact (mem_restrict.mp hm).1
  have hvf := snoc_mem_finSeqs htf hk
  refine ⟨t, ht, hut, hd, k, hk, hkf, hw (hWt.prefix_mem hr.1 hvf hvr),
    W, hW, fun v hv ↦ ZFSet.mem_sep.mpr ⟨hw hv, ?_⟩⟩
  rcases hr.2.1 v hv with h | h
  · exact finSeqs_prefix_linear (hWt.2.1 hv) hvf hrf h hvr
  exact .inr fun _ hm ↦ h (hvr hm)

end TopologyByExample.Forcing.AgreementNode
