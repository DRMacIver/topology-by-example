/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Book
public import TopologyByExample.Forcing.HechlerQSet.Preserve
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import all TopologyByExample.Forcing.Tall.Filters
import TopologyByExample.Forcing.IndependentSplitting.Reals

/-!
# Effects of the long avoiding iteration

All proposals for weak separators are used. Empty proposals are cofinal, so there are
dominating reals and Cohen reals over every initial segment. The initial eventually splitting
family and the binary Souslin tree survive.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

namespace Schedule

variable {M : CTM.{u}} {B : ZFSet.{u}} (s : Schedule M B) {G : Set ZFSet.{u}}
  (hG : IsGeneric s.poset G)

/-- The ground Souslin tree survives since all the iterands are σ-centred. -/
theorem preserves {T : ZFSet.{u}} (hT : T ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT ht
    ((frame M).prod_ccc s.mem s.func _ (souslinTreePoset_hasCCC T hT ht) _ _
      fun _ hα _ ↦ s.stage _ hα) hG

/-- The avoiding posets preserve the eventual splitting property. -/
theorem eventuallySplits {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : Hechler.EventuallySplits M.carrier A (aleph1In M.carrier)) :
    Hechler.EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  let I := frame M
  refine I.eventuallySplits s.policy.all_ccc hA h0 (fun β hβ _ K hK C hC hN ↦ ?_)
    (ZFSet.mem_insert _ _) hG
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hS := I.eval_apply_mem s.mem s.func s.listed hβ hK
  obtain ⟨e, he, hc⟩ := s.copy β hβ K hK
  exact hc.robust (proposalRows_mem (hsub s.rows) hS) hS (hsub I.W_mem) he nameValue_subset hC hN

/-- Every proposal of rows in the extension gives a weak separator. -/
theorem rowSeparators : FSFrame.RowSeparators (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  intro S D hS hSs _ _ hD
  let I := frame M
  have h1 : aleph1In M.carrier ⊆ I.W :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  have hSW : S ⊆ ZFSet.prod I.W I.W := by
    intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hSs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨h1 hx, h1 hy⟩
  obtain ⟨F, hF, β, hβ, hval⟩ := s.policy.eventually_read long hG hS hSW
  obtain ⟨α, hα, hβα, hr⟩ := s.hit F hF β hβ
  have hK := I.isGeneric_stage s.mem s.func hα hG
  have he := hval α hα hβα
  rw [← hr] at he
  have hSK := I.eval_apply_mem s.mem s.func s.listed hα hK
  have hcopy := s.copy α hα _ hK
  dsimp only at hcopy
  rw [he] at hSK hcopy
  obtain ⟨e, heK, hc⟩ := hcopy
  rw [hD] at hc
  have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hKN := I.stage_subset_final s.mem s.func hα hG
  obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.exists_stage_filter s.mem s.func hα (s.good hα) hG rfl
  have hDK : D ∈ (M.extend _ hK).carrier := hD ▸ proposalRows_mem (hsK s.rows) hSK
  have hW := hsK I.W_mem
  refine ⟨_, Avoid.values_mem (hKN (Avoid.small_mem hDK hSK)) (hKN heK) hH, ZFSet.sep_subset,
    fun i hi ↦ Avoid.not_often_values hc hDK hSK hW heK hHO hdir hgen (ZFSet.mem_sep.mp hi).2,
    fun i hi ho hd ↦ ?_⟩
  exact Avoid.often_values hc hDK hSK hW heK (hsK (trans aleph1In_mem hi)) hgen ho fun j hj ↦
    hd j (ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hSs hj)).2, hj⟩)

/-- Empty proposals give Hechler stems and occur cofinally. -/
theorem addsReals {β : ZFSet.{u}} (hβ : β ∈ (frame M).L) :
    ∃ α, ∃ hα : α ∈ (frame M).L, β ∈ α ∧
      (frame M).AddsDominatingAndCohen s.mem s.func hα := by
  let I := frame M
  obtain ⟨α, hα, hβα, hr⟩ := s.hit _ I.empty_nice β hβ
  refine ⟨α, hα, hβα, FSFrame.addsReals_of_stems (s.good hα) ?_⟩
  intro K hK R N X _ hNX H hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hR := I.eval_apply_mem s.mem s.func s.func hα hK
  obtain ⟨e, he, hc⟩ := s.copy α hα K hK
  rw [FSFrame.eval_empty I hr] at hc
  exact IndependentSplitting.exists_stems_copy hc (proposalRows_mem (hsub s.rows) (empty_mem _))
    hR (hsub I.W_mem) he hNX hH

end Schedule

end TopologyByExample.LongHitting
