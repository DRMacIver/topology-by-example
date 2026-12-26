/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CompactCpImages

/-!
# Images of pointwise function spaces in countably tight compacta

If such an image has no countable network, the finite interpolation
argument in `CompactCpImages` gives an uncountable independent family of
closed pairs in the target. Consider points taking the first side of
every pair with finitely many exceptions. By compactness their closure
contains a point taking the second side of every pair. No countable
subset can witness this closure.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactCpImages

private theorem countable_index {I K : Type} [TopologicalSpace K] [CompactSpace K]
    [CountablyTightSpace K] (D : I → Bool → Set K) (hc : ∀ i b, IsClosed (D i b))
    (hd : ∀ i, Disjoint (D i false) (D i true))
    (hr : ∀ a : I → Bool, ∃ y, ∀ i, y ∈ D i (a i)) : Countable I := by
  classical
  let E (x : K) := {i | x ∉ D i false}
  let A := {x : K | (E x).Finite}
  have hfin (s : Finset I) : (closure A ∩ ⋂ i ∈ s, D i true).Nonempty := by
    obtain ⟨y, hy⟩ := hr (fun i ↦ if i ∈ s then true else false)
    refine ⟨y, subset_closure (show y ∈ A from s.finite_toSet.subset ?_), mem_iInter₂.mpr ?_⟩
    · intro i hi
      by_contra hn
      exact hi (by simpa only [ite_eq_right (show i ∉ s from hn)] using hy i)
    · intro i hi
      simpa only [ite_eq_left hi] using hy i
  obtain ⟨x, hxa, hx⟩ := isClosed_closure.isCompact.inter_iInter_nonempty
    (fun i ↦ D i true) (fun i ↦ hc i true) hfin
  obtain ⟨B, hba, hb, hxb⟩ := CountablyTightSpace.out A x hxa
  have : Countable B := hb.to_subtype
  have hsmall : (⋃ y : B, E y.val).Countable :=
    countable_iUnion fun y ↦ (show (E y.val).Finite from hba y.property).countable
  apply countable_univ_iff.mp
  refine hsmall.mono fun i _ ↦ ?_
  by_contra hn
  have hsub : B ⊆ D i false := by
    intro y hy
    by_contra hn'
    exact hn (mem_iUnion.mpr ⟨⟨y, hy⟩, hn'⟩)
  exact Set.disjoint_left.mp (hd i) (closure_minimal hsub (hc i false) hxb) (mem_iInter.mp hx i)

/-- TBE-OP-1457, affirmative in ZFC. -/
public theorem op1457 : TkachukCpOpenProblems.CpImageInCountablyTightCompactIsCosmic := by
  intro X K _ _ f hX hK hT ht hf
  have hn : CountableNetwork (range f) := by
    by_contra h
    obtain ⟨I, D, hI, hc, hd, hr⟩ := patterns hf h
    exact aleph0_lt_aleph_one.not_ge
      (hI.trans (mk_le_aleph0_iff.mpr (countable_index D hc hd hr)))
  obtain ⟨N, hN, hnet⟩ := hn.out
  exact ⟨inferInstance, inferInstance, N, hN, fun U hU x hx ↦ hnet x U hU hx⟩

end TopologyByExample.OpenProblems.Resolved.CompactCpImages
