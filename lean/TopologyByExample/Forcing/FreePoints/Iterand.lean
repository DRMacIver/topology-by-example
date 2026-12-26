/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreePoints.IterandForm
public import TopologyByExample.Forcing.FreePoints.IterandPoset
public import TopologyByExample.Forcing.FreePoints.Partners
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import all TopologyByExample.Forcing.FreePoints.LimitStages

/-!
# Existence of freeing iterands

Over each countable transitive model there is a freeing iterand. At each stage it is an order on
pairs of small sets of the ground model which satisfies the isomorphism condition, is totally
proper, and adds an uncountable free set of points to each point family of the stage. We take the
least name for such an order. Under CH such an order exists: the poset for all point families has a
copy of this kind. We need no assumption on the size of the power set of `ω₁`.

* `freeingChoice`: the iterand.
* `exists_isFreeing`: it is a freeing iterand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration NamedOrder RowHitting PointProduct PointProduct.FreeCopy
open PartitionForcing (small_of_subset small_pair small_empty small_trans small_mem)

/-- In an extension which preserves `ω₁`, by a poset with the `ℵ₂`-chain condition and small
conditions, the power set of `ω₁` injects into the set of small sets of the ground model. -/
theorem powerset_inject_small {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier
      (aleph1In (M.extend P hG).carrier)) (PartitionForcing.Small M.carrier) := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hA := antichainsIn_mem P
  have hF := funsIn_mem h1M hA
  have hS := small_mem (V := M.carrier)
  have h1S : aleph1In M.carrier ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In
  rw [h1]
  refine hasInjectionIn_trans (powersetIn_mem (hsub h1M)) (hsub hF) (hsub hS)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1M)
      (hasInjectionIn_of_subset (hsub hF) fun f hf ↦ ?_)
  obtain ⟨hfM, hff⟩ := (mem_funsIn h1M hA).mp hf
  refine small_of_subset hfM (fun z hz ↦ ?_) ?_
  · obtain ⟨α, hα, A, hA', rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨hAM, hA'⟩ := (mem_antichainsIn P).mp hA'
    exact small_pair (small_trans h1S hα) (small_of_subset hAM (hA'.1.trans hs) (hcc _ hAM hA'))
  · obtain ⟨e, he, hei⟩ : ∃ e ∈ M.carrier, ZFSet.IsFunc f (aleph1In M.carrier) e ∧
        ∀ z ∈ f, ∃ A ∈ antichainsIn M.carrier P, z = ZFSet.pair (apply e z) A :=
      exists_selector_of_definable (P := fun z α ↦ ∃ A ∈ antichainsIn M.carrier P,
        z = ZFSet.pair α A) hfM h1M (by zfdef) fun z hz ↦ by
          obtain ⟨α, hα, A, hA', rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ⟨α, hα, A, hA', rfl⟩
    refine ⟨e, he, hei.1, fun z hz z' hz' α _ h h' ↦ ?_⟩
    have hen := isFunction_of_isFunc hei.1
    obtain ⟨A, -, hzA⟩ := hei.2 z hz
    obtain ⟨A', -, hzA'⟩ := hei.2 z' hz'
    rw [apply_eq_of_mem hen h] at hzA
    rw [apply_eq_of_mem hen h'] at hzA'
    have hfn := isFunction_of_isFunc hff
    have h2 := (apply_eq_of_mem hfn (hzA ▸ hz)).symm.trans (apply_eq_of_mem hfn (hzA' ▸ hz'))
    rw [hzA, hzA', h2]

variable (M : CTM.{u})

/-- **The iterand which adds free sets to all point families.** -/
noncomputable def freeingChoice : Choice M (pairs (PartitionForcing.Small M.carrier)) where
  form := FreeingForm
  par := fun _ ↦ ∅
  aux _ _ _ := ∅
  pure := pure_freeingForm
  par_mem := fun _ ↦ empty_mem _
  X_mem := pairs_mem small_mem
  X_small := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact small_empty
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      exact small_pair ha hb
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem _ _ _ := empty_mem _
  definable_aux := by
    have h0 := empty_mem M.carrier
    zfdef
  isName_aux _ _ _ := isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim

/-- **Existence of freeing iterands.** -/
theorem isFreeing_freeingChoice : IsFreeing (freeingChoice M).orders.spec where
  pic := FarRelationRows.supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ by
    rcases h with h | h
    · exact ((freeingForm_iff _ hX hr hor).mp h).1.1
    · exact FarRelationRows.isPicIn_trivial h
  total := FarRelationRows.supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ by
    rcases h with h | h
    · exact ((freeingForm_iff _ hX hr hor).mp h).1.2
    · exact FarRelationRows.totallyProper_trivial h
  free β hβ P ho hcc hs Q h₁ h₂ h₃ K hK h1 := by
    have hβM := trans aleph2In_mem hβ
    have hsub : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
    rw [(freeingChoice M).orders.eval_eq hβM P ho Q h₁ h₂ h₃ hK]
    intro hCH T hT F hF hTF H hH
    obtain ⟨r, hr, hor, h2, h3⟩ := exists_order_all (M.extend P hK) hCH (hsub small_mem)
      (fun a ha b hb ↦ small_pair ha hb) (powerset_inject_small P hcc hs hK h1)
    have h := FarRelationRows.form_of_exists (freeingChoice M) hβM P ho hcc hs hK
      ⟨r, hr, hor, (freeingForm_iff _ (pairs_mem (hsub small_mem)) hr hor).mpr
        ⟨h2, fun T hT F hF hTF H hH ↦ h3 H hH T hT F hF hTF⟩⟩
    exact ((freeingForm_iff _ _ _ _).mp h).2 T hT F hF hTF H hH
  small γ P _ _ := ZFSet.sep_subset

/-- Over each countable transitive model there is a freeing iterand. -/
theorem exists_isFreeing : ∃ J : CSIterSpec M (aleph2In M.carrier), IsFreeing J :=
  ⟨_, isFreeing_freeingChoice M⟩

assert_standard_axioms exists_isFreeing

end TopologyByExample.Forcing
