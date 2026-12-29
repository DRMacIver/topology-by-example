/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Transfer
public import TopologyByExample.Forcing.HechlerSouslin.Lift
public import TopologyByExample.Forcing.Sorted.TreeWitness
public import TopologyByExample.Forcing.EfimovSpace.PairedBook
import TopologyByExample.Forcing.Sorted.Colour
import TopologyByExample.Forcing.EfimovSpace.PairLift

/-!
# A sorted iteration on either side of a branch

Before adding the branch, the product test ensures preservation of the
tree and bookkeeping gives filters for colourings. With the branch added
first, sortings and centrings transfer, and the Cohen stages are unchanged.
At the other stages we can reuse the original avoiding orders and, in the
iteration with large splitting number, the original Laver-Prikry orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book IndependentSplitting CoherentTree HechlerSouslin Sorted

variable {M : CTM.{u}} {E : Setup M} {S α : ZFSet.{u}} {B : Book M} {small : Bool}

/-- Forget the product test for explicitly sorted stages. -/
theorem SortedSteps.of_admitsSort {L : Book.Rule M} {s : Bool}
    (h : SortedSteps E s B L (SomeSet AdmitsSort) S) :
    SortedSteps E s B L (SomeSet WithSort) ZFSet.omega :=
  ⟨h.lim, fun α hα hl ↦ (h.succ α hα hl).imp_left fun ⟨e, h⟩ ↦
    ⟨e, fun K hK ↦ withSort_of_admitsSort (h K hK)⟩⟩

/-- Forgetting the product test preserves the reserved pairs. -/
theorem PairedSteps.of_admitsSort {s : Bool} (h : PairedSteps E s B (SomeSet AdmitsSort) S) :
    PairedSteps E s B (SomeSet WithSort) ZFSet.omega :=
  ⟨h.toSortedSteps.of_admitsSort, h.next⟩

/-- Use admissible sorting stages in either iteration, reserving the successors
of limits for Laver-Prikry forcing if the splitting number is to be large. -/
abbrev TreeSteps (E : Setup M) (S : ZFSet.{u}) (B : Book M) (small : Bool) : Prop :=
  (small ∧ SortedSteps E true B (avoiding E) (SomeSet AdmitsSort) S) ∨
    (¬small ∧ PairedSteps E true B (SomeSet AdmitsSort) S)

variable (h : TreeSteps E S B small)

include h

/-- Both schedules give ccc orders at every stage. -/
theorem TreeSteps.good (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  h.elim (fun hs ↦ hs.2.of_admitsSort.good hα) (fun hp ↦ hp.2.of_admitsSort.good hα)

/-- At each stage there is either an admissible sorting or a centring. -/
theorem TreeSteps.sort_or_centring (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    FSBook.Always M B.mem B.func (SomeSet AdmitsSort) S (apply B.f α) hα ∨ ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W :=
  (h.elim (fun hs ↦ hs.2.sort_or_centring hα hK)
    (fun hp ↦ hp.2.sort_or_centring hα hK)).imp_left And.right

/-- The explicitly sorted stages pass the product test and the rest are σ-centred. -/
theorem TreeSteps.stages : Stages B S := by
  intro α hα _
  refine or_iff_not_imp_left.mpr fun hn K hK Q hP hR ↦ ?_
  rcases h.sort_or_centring hα hK with hs | ⟨_, _, hc⟩
  · exact (hn fun J hJ ↦ let ⟨_, _, ha⟩ := hs J hJ; ha.1).elim
  exact hc.isSigmaCentredIn hP hR

/-- The only filters required by the coherent tree proof are for sorted orders. -/
theorem TreeSteps.noTree (hS : S ∈ M.carrier) (ht : IsBinarySouslinTreeIn M.carrier S)
    (hc : Coherent S) (hu : B.SchedulesNames (SomeSet AdmitsSort) S)
    {G b} (hG : IsGeneric (B.poset B.index_top) G)
    (hb : IsGeneric ((souslinTreePoset S hS ht).after hG) b) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hb).carrier := by
  have hN : S ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hS
  have ht' := stage_souslin B.mem B.func h.stages hS ht B.index_top hG
  refine noTree_of_colour (M.extend _ hG) hN ht' hc (fun X D hx hd ho hi hp htr ↦ ?_) hb
  exact hasFiltersFor_tree hu hS
    (fun _ hα _ hK ↦ stage_souslin B.mem B.func h.stages hS ht (B.index_lt hα) hK)
    hG (hasInjectionIn_colourPoset hi) hp htr (exists_isSorted_colourPoset hx hd ho hi)

variable {G b : Set ZFSet.{u}} {hS : S ∈ M.carrier} {ht : IsBinarySouslinTreeIn M.carrier S}
  {hb : IsGeneric (souslinTreePoset S hS ht) b} {C : Book (M.extend _ hb)}
  (hl : B.IsLift hb C) (hG : IsGeneric (B.poset B.index_top) G)
  (hC : IsGeneric (C.poset C.index_top) G)

local notation "E'" => E.over (subset_genericExtension _ hb.one_mem) hl.one hl.two

include hl

/-- The codes of the finite partial functions do not change. -/
theorem TreeSteps.cohenAt_lift (hα : α ∈ aleph2In (M.extend _ hb).carrier) (ha : IsLim α) :
    CohenAt C E.c hα := by
  intro K hK
  obtain ⟨hK', -, -, hr⟩ := hl.stage hα hK
  have hw : (BookFrame.standard (M.extend _ hb)).frame.W = aleph1In M.carrier := hl.one
  rw [hr, hw, cohen_eq hl.one]
  exact h.elim (fun hs ↦ hs.2.cohenAt _ ha K hK') (fun hp ↦ hp.2.cohenAt _ ha K hK')

include hC

/-- Sortings remain valid when the order stays ccc. Centring witnesses lift directly. -/
theorem TreeSteps.sortedAt_lift (hα : α ∈ aleph2In (M.extend _ hb).carrier) (hg : C.Good α) :
    SortedAt hC hα := by
  refine SortedSteps.sortedAt_of hC hα hg ?_
  obtain ⟨hK', hb', he, hr⟩ := hl.stage hα (res_gen hC _)
  rcases h.sort_or_centring _ hK' with hs | ⟨I, W, hc⟩
  · refine .inl fun K hK ↦ ?_
    obtain ⟨hK₀, hb₀, he₀, hr₀⟩ := hl.stage hα hK
    have hcc := (C.good_iff hα).mp hg K hK
    change SomeSet WithSort ((M.extend _ hb).extend (C.poset (C.index_lt hα)) hK).carrier
      (FSBook.env (C.rel hα K) (aleph1In (M.extend _ hb).carrier) _)
    have h1 := ccc_aleph1In_eq _ _ (C.hasCCC (C.index_lt hα)) hK
    rw [he₀, hl.one] at h1
    rw [he₀, hr₀, hl.one] at hcc ⊢
    exact withSort_over (subset_genericExtension _ hb₀.one_mem)
      (subset_genericExtension _ hK₀.one_mem aleph1In_mem) h1 hcc
      (withSort_of_admitsSort (hs K hK₀))
  have hc' : IsCentring (St hC (C.index_lt hα)) (aleph1In (M.extend _ hb).carrier)
      (C.rel hα (C.res G α)) I W := by
    unfold St
    rw [he, hr, hl.one]
    exact hc.up (subset_genericExtension _ hb'.one_mem)
  exact .inr (hc'.exists_map (ground_subset hC _ aleph1In_mem))

include hG

/-- The two sorts of ordinary stages still preserve all column covers. The dual order
at a reserved pair preserves covers of the generated matrices by recovery. -/
theorem TreeSteps.preservesGenerated_lift (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hα : α ∈ aleph2In (M.extend _ hb).carrier) (hg : C.Good α) (hn : ¬ IsLim α) :
    PreservesGenerated E' hC hα := by
  have ha : α ∈ aleph2In M.carrier := hl.two ▸ hα
  have hi := B.index_lt ha
  have hK := res_gen hG hi
  have keep (hstage : TracesOrAvoiding (St hG hi) (aleph1In M.carrier)
      (B.rel ha (B.res G α)) E.fam) : PreservesGenerated E' hC hα := by
    refine fun _ _ _ _ _ W _ ↦ SortedSteps.preservesColumns_of hC hα hg (E').codes.B_mem ?_ W
    obtain ⟨hb', he, hr⟩ := hl.stage_res hG hC ha
    unfold St
    rw [he, hr, hl.one]
    refine hstage.imp_right fun ⟨X, hX, e, he', hcp⟩ ↦
      ⟨X, subset_genericExtension _ hb'.one_mem hX, e,
        subset_genericExtension _ hb'.one_mem he', ?_⟩
    have ht' := stage_souslin B.mem B.func h.stages hS ht hi hK
    erw [Avoid.small_souslinTree _ (ground_subset hG hi hS) ht' hb']
    exact hcp
  have hst := h.stages
  rcases h with ⟨-, hs⟩ | ⟨-, hp⟩
  · exact keep (hs.of_admitsSort.traces_or_avoiding ha hK)
  have hp' := hp.of_admitsSort
  rcases hp'.pair_or_traces_or_avoiding ha hn hK with ⟨a, ha', haL, rfl⟩ | hstage
  · have hnb := SortedAt.noBranchAt hG ha' (hp'.sortedAt hG ha')
    exact hp'.limitPairs.preservesGenerated_lift hG hC hl hst hCH hdia ha' haL hg hnb
  exact keep hstage

/-- The lifted iteration produces a system of nodes with refinements. -/
theorem TreeSteps.refinedSplittingIn (hg : ∀ α ∈ aleph2In (M.extend _ hb).carrier, C.Good α)
    (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hCH' : CHIn (M.extend _ hb).carrier) :
    RefinedSplittingIn ((M.extend _ hb).extend _ hC).carrier := by
  obtain ⟨I, hM, -, hc⟩ := exists_branchCovers hC hCH' E' hg
    (fun α hα ↦ h.sortedAt_lift hl hC hα (hg α hα)) (fun _ ↦ h.cohenAt_lift hl)
    fun α hα ↦ h.preservesGenerated_lift hl hG hC hCH hdia hα (hg α hα)
  exact refinedSplittingIn_of_separates hC hM (separates_of_columnCover hC hc)

end TopologyByExample.Forcing.EfimovSpace
