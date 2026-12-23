/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Orders on `ω₁` which keep an approximation system tight

An order on `ω₁` keeps an approximation system if for each set `D` of pairs of a condition and an
object there is a countable ordinal `β` with the following property. If `(ξ, o)` belongs to `D` and
`o` passes through `(β, t)`, then `D` has a member `(ξ', o')` such that `ξ'` is compatible with `ξ`
and `o'` approximates `(β, t)`. This is a first-order property which passes to smaller models.

* `Book.isTight_succ`: the system is tight after forcing with such an order.
* `keeps_of_linked`: if the conditions have a countable colouring with compatible conditions in each
  colour, then the order keeps each tight system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs Approximation

/-- For each set `D` in `T` of pairs of a condition in `W` and an object in `O` there is `β ∈ W`
such that the following holds. If `(ξ, o) ∈ D` and `o` passes through `(β, t)`, then `ξ` is
compatible with some `ξ'` for which `(ξ', o') ∈ D`, where `o'` approximates `(β, t)`. -/
@[expose] def KeepsSequences (T : Set ZFSet.{u}) (W r J O L R : ZFSet.{u}) : Prop :=
  ∀ D ∈ T, ∃ β ∈ W, ∀ ξ ∈ W, ∀ o ∈ O, ∀ t ∈ J, ZFSet.pair ξ o ∈ D → Tr R o β t →
    ∃ ξ' ∈ W, ∃ o' ∈ O, ZFSet.pair ξ' o' ∈ D ∧ Tr L o' β t ∧ Meets W r ξ ξ'

/-- The property passes to smaller models. -/
theorem KeepsSequences.anti {T T' : Set ZFSet.{u}} {W r J O L R : ZFSet.{u}}
    (h : KeepsSequences T' W r J O L R)
    (hT : T ⊆ T') : KeepsSequences T W r J O L R := fun D hD ↦ h D (hT hD)

section Linked

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J O C L R r c : ZFSet.{u}}

/-- If two conditions of one colour always have a common extension, for a colouring with countably
many colours, then the order keeps each tight system. -/
theorem keeps_of_linked (h : IsApprox N J O C L R) (ht : IsTight N J O L R) (hc : c ∈ N)
    (hcf : ZFSet.IsFunc (aleph1In N) ZFSet.omega c)
    (hcl : ∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ n ∈ c →
      ZFSet.pair η n ∈ c → Meets (aleph1In N) r ξ η) : KeepsSequences N (aleph1In N) r J O L R := by
  intro D hD
  have hW := aleph1In_mem (M := N)
  have hO := h.obj_mem
  have hJ := h.label_mem
  let E (n : ZFSet.{u}) := ZFSet.sep (fun o ↦ ∃ ξ ∈ aleph1In N, ZFSet.pair ξ n ∈ c ∧
    ZFSet.pair ξ o ∈ D) O
  have hE {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : E n ∈ N := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))).toDefinable1
      (M := N) [aleph1In N, n, c, D] (by simp [hW, trans omega_mem hn, hc, hD])).of_iff
        fun _ _ ↦ Iff.rfl) hO
  -- the ordinal `β` is good for the objects given by the colour `n`
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  let Q (n β : ZFSet.{u}) : Prop := ∀ t ∈ J, (∃ o ∈ O, ∃ ξ ∈ aleph1In N, ZFSet.pair ξ n ∈ c ∧
    ZFSet.pair ξ o ∈ D ∧ Tr R o β t) → ∃ o ∈ O, ∃ ξ ∈ aleph1In N, ZFSet.pair ξ n ∈ c ∧
      ZFSet.pair ξ o ∈ D ∧ Tr L o β t
  have hQ : Definable2 N Q := by unfold Q; zfdef [hL, hR]
  have hQg {n β : ZFSet.{u}} : Q n β ↔ IsGood J L R (E n) β := by
    refine forall₂_congr fun t _ ↦ imp_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
    all_goals
      first
      | exact fun ⟨o, ho, ξ, hξ, h1, h2, h3⟩ ↦ ⟨o, ZFSet.mem_sep.mpr ⟨ho, ξ, hξ, h1, h2⟩, h3⟩
      | exact fun ⟨o, ho, h3⟩ ↦ by
          obtain ⟨ho, ξ, hξ, h1, h2⟩ := ZFSet.mem_sep.mp ho
          exact ⟨o, ho, ξ, hξ, h1, h2, h3⟩
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound (N := N) omega_mem isCountableIn_omega hQ
    fun n hn ↦ by
      obtain ⟨β, hβ, hg⟩ := ht (E n) (hE hn) ZFSet.sep_subset
      exact ⟨β, hβ, hQg.mpr hg⟩
  refine ⟨β, hβ, fun ξ hξ o ho t htJ hoD hoR ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hcf.2 ξ hξ
  have hnω := (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
  obtain ⟨γ, hγ, hg⟩ := hb n hnω
  obtain ⟨o', ho', hL'⟩ := h.isGood_mono ZFSet.sep_subset hβ hγ (hQg.mp hg) t htJ
    ⟨o, ZFSet.mem_sep.mpr ⟨ho, ξ, hξ, hn, hoD⟩, hoR⟩
  obtain ⟨ho', ξ', hξ', h1, h2⟩ := ZFSet.mem_sep.mp ho'
  exact ⟨ξ', hξ', o', ho', h2, hL', hcl n hnω ξ hξ ξ' hξ' hn h1⟩

end Linked

namespace Book

variable {M : CTM.{u}} {B : Book M} {β J O C L R : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- **Successor stages.** If the order used at a good stage keeps the system, then the system is
tight at the next stage. -/
theorem isTight_succ (h : IsApprox M.carrier J O C L R) (hβ : β ∈ aleph2In M.carrier)
    (hgood : B.Good β) (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hk : KeepsSequences (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ (B.res G β))
      J O L R) :
    IsTight (M.extend _ hG).carrier J O L R := by
  intro E hE hEO
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hi) hG
  let r := B.rel hβ (B.res G β)
  have hr : r ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  obtain ⟨T, hT, hTd, hTE⟩ := exists_succ_table hβ hgood hG hK h.obj_mem hE
  obtain ⟨γ, hγ, hk⟩ := hk T hT
  refine ⟨γ, h1 ▸ hγ, fun t ht ⟨o, ho, hoR⟩ ↦ ?_⟩
  obtain ⟨q, hqG, hqd, hqT⟩ := (hTE o (hEO ho)).mp ho
  have hqW := (dom_apply hi (hG.subset hqG) hqd).1
  let D := ZFSet.sep (fun ζ ↦ (∃ o' ∈ O, ZFSet.pair ζ o' ∈ T ∧ Tr L o' γ t) ∨
    ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ r ∧ ZFSet.pair ρ (apply q β) ∈ r)
      (aleph1In M.carrier)
  have hWK := hMN hW
  have hOK := hMN h.obj_mem
  have hγK := trans hWK hγ
  have htK := trans (hMN h.label_mem) ht
  have hqK := trans hWK hqW
  have hL := definable_tr (hMN h.left_mem)
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef [hL]) hWK
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ r ∧ ZFSet.pair ρ (apply q β) ∈ r
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨ξ, hξ, o', ho', hξT, hoL, σ, hσ, hσρ, hσξ⟩ := hk ρ hρ o (hEO ho) t ht
        (hTd _ _ _ hρq hqT) hoR
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl ⟨o', ho', hTd _ _ _ hσξ hξT, hoL⟩⟩, hσ,
        htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨o', ho', h2, h3⟩ | h2
  · exact ⟨o', (hTE o' ho').mpr ⟨p, hpG, hpd, h2⟩, h3⟩
  · obtain ⟨u, hu, hup, huq⟩ := hG.directed hpG hqG
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hsub hG hv
    have hvp := rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK
    exact (h2 ⟨_, (mem_fsEvalRel.mp hvp).1, hvp,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩).elim

end Book

end TopologyByExample.Forcing
