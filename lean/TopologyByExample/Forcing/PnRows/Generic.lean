/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.FamilyPoset
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An unbounded family of incomparable blocks

Every singleton is a condition. By the countable chain condition there is a generic filter
whose union contains unboundedly many indices. Directedness makes their blocks incomparable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Filling

/-- A generic filter yielding unboundedly many pairwise incomparable blocks. -/
theorem exists_generic_familyPoset {M : CTM.{u}} {R I g : ZFSet.{u}} {m : ℕ}
    {hR : R ∈ M.carrier} {hI : I ∈ M.carrier} {hg : g ∈ M.carrier}
    (h : IsBlocks M.carrier I g m) (hccc : HasCCC M.carrier (familyPoset M.carrier hR hI hg)) :
    ∃ (H : Set ZFSet.{u}) (hH : IsGeneric (familyPoset M.carrier hR hI hg) H),
      ∃ J ∈ (M.extend _ hH).carrier, J ⊆ I ∧ IsCofinalAleph1In M.carrier J ∧
        ∀ k ∈ J, ∀ l ∈ J, k ≠ l → ¬ Link M.carrier R g k l := by
  let P := familyPoset M.carrier hR hI hg
  have hW : ZFSet.pairSep (fun k p ↦ k ∈ p) I P.P ∈ M.carrier :=
    pairSep_mem (by zfdef) hI P.P_mem
  obtain ⟨H, hH, hu⟩ := Filling.exists_generic_unbounded M P hccc hW fun γ hγ ↦ by
    obtain ⟨k, hk, hγk⟩ := h.cofinal γ hγ
    have hs : ({k} : ZFSet.{u}) ∈ P.P := by
      refine mem_familyPoset.mpr ⟨⟨?_, ?_⟩, ?_, ?_⟩
      · exact fun _ hi ↦ (ZFSet.mem_singleton.mp hi).symm ▸ h.sub hk
      · exact (Set.finite_singleton k).subset fun _ hx ↦ ZFSet.mem_singleton.mp hx
      · exact fun _ hi ↦ (ZFSet.mem_singleton.mp hi).symm ▸ hk
      · intro i hi j hj hij
        exact (hij ((ZFSet.mem_singleton.mp hi).trans (ZFSet.mem_singleton.mp hj).symm)).elim
    exact ⟨k, h.sub hk, _, hs, hγk, pair_mem_pairSep.mpr ⟨hk, hs, ZFSet.mem_singleton.mpr rfl⟩⟩
  refine ⟨H, hH, ZFSet.sUnion (genericSet P H),
    sUnion_mem (M := (M.extend _ hH).carrier)
      (genericSet_mem_genericExtension P hH.toIsFilter), ?_, ?_, ?_⟩
  · intro k hk
    obtain ⟨p, hp, hkp⟩ := ZFSet.mem_sUnion.mp hk
    exact (mem_familyPoset.mp (hH.subset ((mem_genericSet hH.subset).mp hp))).2.1 hkp
  · intro γ hγ
    obtain ⟨k, -, p, hp, hγk, hkp⟩ := hu γ hγ
    exact ⟨k, ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hH.subset).mpr hp,
      (pair_mem_pairSep.mp hkp).2.2⟩, hγk⟩
  · intro k hk l hl hkl
    obtain ⟨p, hp, hkp⟩ := ZFSet.mem_sUnion.mp hk
    obtain ⟨q, hq, hlq⟩ := ZFSet.mem_sUnion.mp hl
    obtain ⟨r, hr, hrp, hrq⟩ :=
      hH.directed ((mem_genericSet hH.subset).mp hp) ((mem_genericSet hH.subset).mp hq)
    exact (mem_familyPoset.mp (hH.subset hr)).2.2 k ((familyPoset_le_iff.mp hrp).2.2 hkp)
      l ((familyPoset_le_iff.mp hrq).2.2 hlq) hkl

assert_standard_axioms exists_generic_familyPoset

end TopologyByExample.Forcing.PnRows
