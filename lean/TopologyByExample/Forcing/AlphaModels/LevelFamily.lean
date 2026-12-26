/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelStep
public import TopologyByExample.Forcing.ProperPreservation.Decided
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.SouslinFree.Countable.Preserved
import all TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Families of hitting sets for a sequence of relations

Let `L` be a sequence of relations between natural numbers in the ground model, and let `F` be a
family in the ground model such that, for every countable set `N` of the ground model, a member of
`F` meets every set in `N` which meets all rows of some relation of the sequence. A countable
support iteration of proper posets keeps this property of `F` if every iterand keeps the members of
`F` hitting sets for all relations together.

The argument follows the file on families of closed sets in `ProperPreservation`, which adapts the
proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open TransitiveModel RowHitting PPointLimit PartitionForcing ProperPreservation
open LaverHitting (exists_parameters)
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ α L c F : ZFSet.{u}} {S : CSIterSpec M κ}

/-- All generic sets for stage zero are the same. -/
private theorem generic_zero (h : ∅ ∈ insert κ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (P S h) K) : K = {∅} := by
  ext p
  refine ⟨fun hp ↦ stage_zero (hK.subset hp), ?_⟩
  rintro rfl
  exact hK.one_mem

/-- For each sequence `D` in `V` of sets each of which meets all rows of some relation of `L`, some
member of `F` meets every set of the sequence. -/
@[expose] def CatchesLevels (V : Set ZFSet.{u}) (L F : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    ZFSet.pair b (ZFSet.pair m i) ∈ L ∧ ZFSet.pair n i ∈ D) → ∃ B ∈ F, MeetsAll ZFSet.omega D B

private theorem def_hyp (w L D : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ n ∈ ρ w, ∃ b ∈ ρ w, ∀ m ∈ ρ w, ∃ i ∈ ρ w,
      ZFSet.pair b (ZFSet.pair m i) ∈ ρ L ∧ ZFSet.pair n i ∈ ρ D) :=
  .ball w (.bex (w + 1) (.ball (w + 2) (.bex (w + 3)
    ((IndexedRows.pureDelta0_triple 2 1 0 (L + 4)).and (PureDelta0.pair_mem 3 0 (D + 4))))))

/-- **Families of hitting sets.** A countable support iteration of proper posets which keep the
members of `F` hitting sets for all relations of the sequence `L` together keeps the property that
countably many suitable sets are met by one member of `F`. -/
theorem catchesLevels_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (he : L ∈ M.carrier) (hr : c ∈ M.carrier) (hne : Levels L)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K), ∀ B ∈ F,
      RowsPreservingAt (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) L c B)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (hF : F ∈ M.carrier)
    (hh : ∀ N ∈ M.carrier, IsCountableIn M.carrier N → ∃ B ∈ F, ∀ b ∈ ZFSet.omega,
      ∀ W ∈ N, MeetsSet (level L b) W → ∃ i ∈ W, i ∈ B) :
    CatchesLevels (M.extend _ hG).carrier L F := by
  have h0 := zero_mem_stages S
  have h0α : (∅ : ZFSet.{u}) ⊆ α := ZFSet.empty_subset _
  let P := csIterPoset M S h0
  let Q := csIterPoset M S hα
  have hσ : check Q.one F ∈ M.carrier := check_mem Q.one_mem hF
  have hnσ : IsName Q.P (check Q.one F) := isName_check Q.one_mem_P _
  have hvσ {K : Set ZFSet.{u}} (hK : IsGeneric Q K) : val K (check Q.one F) = F :=
    val_check hK.one_mem F
  intro D hD htests
  obtain ⟨δ, hd, hnd, rfl⟩ := hD
  by_contra hfail
  obtain ⟨p, hpG, hbad⟩ := localize
    (R := fun _ w e F D _ ↦ (∀ n ∈ w, ∃ b ∈ w, ∀ m ∈ w, ∃ i ∈ w,
      ZFSet.pair b (ZFSet.pair m i) ∈ e ∧ ZFSet.pair n i ∈ D) ∧ ¬ ∃ B ∈ F, MeetsAll w D B) hG he hσ
    hnσ hd hnd hσ hnσ
      ((def_hyp 3 4 1).and (PureDelta0.bex 0 (IndexedRows.def_meetsAll 4 2 0)).not).toPureFormula
      ⟨htests, by rwa [hvσ hG]⟩
  -- Put the relations into the submodel together with the name for the sequence.
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S h0) (hG.subset hpG)
    (pair_mem hd (pair_mem he hr))
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  obtain ⟨hdN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 h.name
  obtain ⟨hEN, hrN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hEN
  have hP := csIter_isProper_of_shelahIH S h0 (csIter_shelah_extension S hproper h0)
  obtain ⟨q, hq, hqp, hgen⟩ := hP θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ (res_mem h0 (hG.subset hpG)) h.restriction
  -- A member of the family meets all suitable sets of the submodel.
  obtain ⟨J, hL, hqL⟩ := exists_generic M P hq
  have hZ := extend_zero h0 hL
  obtain ⟨B, hB, hit⟩ := hh (genericSubmodel P N J)
    (hZ.subset (genericSubmodel_mem P h.elem.1 hL))
    (by
      obtain ⟨g, hg, hi⟩ := genericSubmodel_isCountableIn P h.elem.1 h.elem.2.1 hL
      exact ⟨g, hZ.subset hg, hi⟩)
  have hBM := trans hF hB
  have hτ : check (∅ : ZFSet.{u}) B ∈ M.carrier := check_mem (empty_mem _) hBM
  have hext : Extends M S L c (check ∅ B) hα :=
    extends_of_rows S hproper hlim hne (fun γ hγ K hK ↦ by
      rw [val_check (show ∅ ∈ K from hK.one_mem)]
      exact hrow γ hγ K hK B hB) hα
  obtain ⟨s, ⟨hsq, hng, hs⟩, hkeep⟩ := hext h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hrN hEN h0 h0α h.index hq hgen hτ (isName_check P.one_mem_P _)
    (fun b hb K hK hk W hW hWm ↦ by
      obtain rfl : K = J := (generic_zero h0 hK).trans (generic_zero h0 hL).symm
      rw [val_check (show ∅ ∈ K from hK.one_mem)]
      exact hit b hb W hW ((meetsRows_constTable hK.one_mem).mp hWm)) h.cond (hG.subset hpG)
  have hss := csIter_le_restrict_self S h0 hα h0α hng.1
  rw [hsq] at hss
  have hsp := hs s hng.1 (.refl hng.1) (hss.trans (lift_le hα h0α hqp))
  obtain ⟨K, hK, hsK⟩ := exists_generic M Q hng.1
  obtain ⟨htests', hnone⟩ := hbad _ hK (hK.upward hsK (hG.subset hpG) hsp)
  rw [hvσ hK] at hnone
  refine hnone ⟨B, hB, fun n hn ↦ ?_⟩
  -- The rows of the sequence belong to the generic submodel.
  have hel := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hng hK hsK
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hK
  obtain ⟨b, hb, htest⟩ := htests' n hn
  obtain ⟨i, hi, hiB⟩ := hkeep b hb K hK hsK _ (IndexedRows.row_mem (V := (M.extend Q hK).carrier)
    (subset_genericExtension Q hK.one_mem h.mem) hreg hw hel
    ((mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨_, hdN, hnd, rfl⟩) hn)
    ((meetsRows_constTable hK.one_mem).mpr ⟨ZFSet.sep_subset, fun m hm ↦ by
      obtain ⟨i, hi, hie, hiD⟩ := htest m hm
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hiD⟩, pair_level.mpr ⟨⟨hm, hi⟩, hie⟩⟩⟩)
  rw [val_check (show ∅ ∈ K from hK.one_mem)] at hiB
  obtain ⟨hi, hiD⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, hi, hiD, hiB⟩

end TopologyByExample.Forcing.LevelHitting
