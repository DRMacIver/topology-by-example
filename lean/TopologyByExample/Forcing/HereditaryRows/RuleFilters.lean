/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageRule
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.Apply
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Free or bounded sets after an iteration given by a rule

In the last model of an iteration given by a rule each relation on `ω₁` has an uncountable set which
is free or all of whose finite subsets have upper bounds.

* `StageRule.Governs.freeOrBoundedIn`: this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageRule

open TransitiveModel FreePoset
open FilteredBook (exists_max)

variable {M : CTM.{u}} {B : Book M} {r : StageRule.{u}} {G : Set ZFSet.{u}}

/-- Each relation `S` on `ω₁` in the last model is used at some stage whose model contains `S` and a
given set `X` of pairs of countable ordinals. -/
private theorem Governs.exists_late (hB : r.Governs B) (hG : IsGeneric (B.poset B.index_top) G)
    {S X : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∃ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
      S ∈ (M.extend _ hK).carrier ∧ X ∈ (M.extend _ hK).carrier ∧
        r.Companion (M.extend _ hK).carrier (B.rel hα (B.res G α)) S := by
  have hW := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  obtain ⟨F, hF, -, hFS⟩ := b3_exists_fsNicePreorder_of_subset M B.mem B.func B.index_top hG hS hSs
  obtain ⟨β, hβ, hFs⟩ := fsNicePreorder_support_bound hF
  have hWW : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) :=
    hasInjectionIn_card_prod_self hW isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [S, X] fun Y hY ↦ by
    rcases List.mem_cons.mp hY with rfl | hY
    · exact ⟨hS, _, prod_mem hW hW, hWW, hSs⟩
    · obtain rfl := List.mem_singleton.mp hY
      exact ⟨hX, _, prod_mem hW hW, hWW, hXs⟩
  obtain ⟨δ, hδ, hβδ, hγδ⟩ := exists_max hβ hγ
  obtain ⟨α, hα, hδα, hc⟩ := hB.late F hF δ hδ
  have hδα' := (ho.mem hα).isTransitive _ hδα
  have hK {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (ho.isTransitive _ hγ) hG
  have hm {Y : ZFSet.{u}} (hY : Y ∈ [S, X]) : Y ∈ (M.extend _ (hK hα)).carrier :=
    Book.stage_mono (B.index_lt hα) (B.index_lt hγ) (fun _ h ↦ hδα' (hγδ h)) (hK hα) (hK hγ)
      (h (hK hγ) Y hY)
  have he : B.listed (B.index_lt hα) F (B.res G α) = S :=
    (FilteredBook.evalRel_eq B.mem B.func hα hβ (fun _ h ↦ hδα' (hβδ h)) hFs hG (hK hα)
      rfl).trans hFS
  exact ⟨α, hα, hK hα, hm (.head _), hm (.tail _ (.head _)), he ▸ hc _ (hK hα)⟩

/-- **Free or bounded sets.** The generic filter for the poset of finite free sets of a thin
relation gives an uncountable free set. -/
theorem Governs.freeOrBoundedIn (hB : r.Governs B) (hr : r.In M.carrier)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hG : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have h1 : aleph1In N = aleph1In M.carrier := B.aleph1_stage B.index_top hG
  have hW := aleph1In_mem (M := N)
  refine freeOrBoundedIn_of_thin fun S hS h0 ↦ ?_
  have hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := hS.sub p hp
    exact h1 ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨α, hα, hK, hSK, -, hc⟩ := hB.exists_late hG hS.mem hSs hS.mem hSs
  have hKN := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have h1K := B.aleph1_stage (B.index_lt hα) hK
  have hT : Thin (M.extend _ hK).carrier S := hS.anti hKN (h1.trans h1K.symm) hSK
  obtain ⟨e, he, hc⟩ := hc.exists_isCopy (hr.index.trans (h1K.symm)) h0 hT
  obtain ⟨H, hH, hHW, -, hHd, hHm⟩ := Book.exists_stage_filter hG hα (hgood α hα) hK
  rw [← h1K] at hHW hHm
  have hWK := aleph1In_mem (M := (M.extend _ hK).carrier)
  have hFr := freeParts_mem hSK
  have hPm := promises_mem hSK
  let A := ZFSet.sep (fun x ↦ ∃ ξ ∈ H, ∃ s ∈ freeParts (M.extend _ hK).carrier S,
    ∃ F ∈ promises (M.extend _ hK).carrier S, ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧ x ∈ s)
      (aleph1In N)
  have hA : A ∈ N := members_mem hW hH (hKN hFr) (hKN hPm) (hKN he)
  refine ⟨A, hA, ZFSet.sep_subset, SubOstaszewski.not_isCountableIn_of_unbounded hA
    ZFSet.sep_subset fun γ hγ ↦ ?_,
    fun a ha b hb hab h ↦ ?_⟩
  · have hγ' : γ ∈ aleph1In (M.extend _ hK).carrier := h1K.symm ▸ h1 ▸ hγ
    have hγK := TransitiveModel.trans (M := (M.extend _ hK).carrier) hWK hγ'
    obtain ⟨ξ, hξ, hξD⟩ := hHm (ZFSet.sep (fun q ↦ ∃ s ∈ freeParts (M.extend _ hK).carrier S,
      ∃ F ∈ promises (M.extend _ hK).carrier S, ZFSet.pair q (ZFSet.pair s F) ∈ e ∧
        ∃ a ∈ s, γ ∈ a) (aleph1In (M.extend _ hK).carrier)) (by
          generalize freeParts (M.extend _ hK).carrier S = Fr at hFr
          generalize promises (M.extend _ hK).carrier S = Pm at hPm
          exact sep_mem_of_definable (by zfdef) hWK) fun ζ hζ ↦ by
            obtain ⟨q, hq, hle, h⟩ := hc.exists_above hT hγ' hζ
            exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hq, hle⟩
    obtain ⟨-, s, hs, F, hF, hξe, a, ha, hγa⟩ := ZFSet.mem_sep.mp hξD
    have haW : a ∈ aleph1In N := h1.symm ▸ h1K ▸ (mem_freeParts.mp hs).2.1 ha
    exact ⟨a, ZFSet.mem_sep.mpr ⟨haW, ξ, hξ, s, hs, F, hF, hξe, ha⟩, hγa⟩
  · obtain ⟨-, ξ, hξ, s, hs, F, hF, hξe, ha⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, η, hη, t, ht, P, hP, hηe, hb⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨ζ, hζ, h2, h3⟩ := hHd ξ hξ η hη
    obtain ⟨r, hr, E, hE, hζe⟩ := hc.total ζ (hHW hζ)
    have hs' := ((hc.le_iff ζ (hHW hζ) ξ (hHW hξ) r hr s hs E hE F hF hζe hξe).mp h2).1
    have ht' := ((hc.le_iff ζ (hHW hζ) η (hHW hη) r hr t ht E hE P hP hζe hηe).mp h3).1
    exact (mem_freeParts.mp hr).2.2.2 a (hs' ha) b (ht' hb) hab h

end TopologyByExample.Forcing.StageRule
