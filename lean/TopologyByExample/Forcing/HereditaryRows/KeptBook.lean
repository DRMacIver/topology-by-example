/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import all TopologyByExample.Forcing.RandomTreeIteration.Step
import all TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Iterations of posets which keep catching families of countable sets

A family of subsets of a countable set `I` is caught by a relation between `ω₁` and `I` if the rows
with indices in each unbounded set cover some member of the family. Suppose that each stage of a
finite support iteration keeps this property for families with spines, or adds no subset of `I`.
Then the property remains true in the last model.

* `Clustered.keepsCatching`: posets with clustered colourings keep catching.
* `Book.catches_extend_kept`: the preservation theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A relation with a clustered colouring keeps catching families with spines. -/
theorem Clustered.keepsCatching {N : Set ZFSet.{u}} [TransitiveModel N] {I r E R c : ZFSet.{u}}
    (hr : r ∈ N) (hR : R ∈ N) (hc : c ∈ N) (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hcol : Clustered N (aleph1In N) R c) (hs : Spined N (aleph1In N) I r E)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) R r E :=
  fun _ hT hTd _ hη ↦ exists_covers_or_bounds hr hR hT hc hrefl htr hTd hcol hs h hη

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If the relation of a stage keeps the rows of `r` catching the family `E`, then they catch it in
the extension by this stage. -/
theorem catches_succ_keeps (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {r E : ZFSet.{u}}
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (h : KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ (B.res G β)) r E) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  obtain ⟨T, hT, hTd, hTY⟩ := exists_succ_table hβ hgood hG hK hW hY
  -- Two coordinates of the generic filter have a common extension.
  have hcommon {p q : ZFSet.{u}} (hp : p ∈ G) (hpd : β ∈ dom p) (hq : q ∈ G) (hqd : β ∈ dom q) :
      ∃ v ∈ G, β ∈ dom v ∧ ZFSet.pair (apply v β) (apply p β) ∈ R ∧
        ZFSet.pair (apply v β) (apply q β) ∈ R := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hsub hG hv
    exact ⟨v, hv, hvd, rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK (sep_mem_of_definable
    (definable_covers_or_bounds (hMN hW) hr hE hR hT) (hMN hW)) fun η hη ↦ by
      obtain ⟨q, hq, hqη, h'⟩ := h T hT hTd η hη
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h'⟩, hq, hqη⟩
  obtain ⟨hqW, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    obtain ⟨p, hp, hpd, hpT⟩ := (hTY ξ (hYW hξ)).mp hξ
    obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hp hpd hqG hqd
    exact (hq _ (mem_fsEvalRel.mp hvq).1 hvq ξ (hYW hξ) (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨e, he, hq⟩ := hq
  refine ⟨e, he, fun i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  let D := ZFSet.sep (fun θ ↦ (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair θ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
    ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R)
      (aleph1In M.carrier)
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 4 5))).or
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 6).and
        (PureDelta0.pair_mem 0 7 6))).not).toDefinable1
      (M := (M.extend _ hK).carrier) [aleph1In M.carrier, T, i, r, R, apply q β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN hW, hT, hiN, hr, hR, hMN (trans hW hqW)⟩) |>.of_iff
          fun _ _ ↦ Iff.rfl) (hMN hW)
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, h2, h3⟩ | h2
  · exact ⟨ξ, (hTY ξ hξ).mpr ⟨p, hpG, hpd, h2⟩, h3⟩
  · obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hpG hpd hqG hqd
    exact (h2 ⟨_, (mem_fsEvalRel.mp hvq).1, hvp, hvq⟩).elim

/-- The relation used at every stage keeps catching families of subsets of `I` with spines, or
settles relations with values in `I`. -/
@[expose] def Kept (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∀ r ∈ (M.extend _ hK).carrier, ∀ E, (∀ e ∈ E, e ⊆ I) →
        Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E →
        Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier →
          KeepsCatching (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) r E) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the extension by the stage `β₀`, then they
do so at all later stages. -/
theorem catches_extend_kept {I r E β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : B.Kept I) (hE : ∀ e ∈ E, e ⊆ I)
    (hβ₀ : B.Index β₀) {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀)
    (hr : r ∈ (M.extend _ hK₀).carrier) (hEm : E ∈ (M.extend _ hK₀).carrier)
    (hs₀ : Spined (M.extend _ hK₀).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hGK
  have hαo := B.index_ordinal hα
  have h0o := B.index_ordinal hβ₀
  by_cases he : β₀ = α
  · subst he
    obtain rfl : G = K₀ := (res_self hα hG).symm.trans hGK
    exact h
  have h0α : β₀ ∈ α := by
    rcases h0o.mem_trichotomous hαo with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  have hW := aleph1In_mem (M := M.carrier)
  -- The model of an intermediate stage contains the one of the stage `β₀`.
  have hle (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      B.res (B.res G β) β₀ = K₀ ∧ (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier := by
    have hβi := B.index_of_mem hα hβ
    have hrr : B.res (B.res G β) β₀ = K₀ := hGK ▸ Set.ext fun _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hβi hβ₀ h0 h.2⟩, h.2⟩⟩
    exact ⟨hrr, fsIter_extend_subset B.mem B.func hβi hβ₀ h0 hK₀ hK hrr⟩
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier :=
    ih β hβ h0 (B.index_of_mem hα hβ) _ hK (hle β hβ h0 hK).1
  -- No new subsets of `I` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ I → C ∈ (M.extend _ hK).carrier) :
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih' β hβ h0 hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW) (hMK hI) ((hle β hβ h0 hK).2 hr) hE hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have h0K := (hle β hm h0β hK).2
      rcases hB β hβ hgood _ hK with h' | hS
      · exact catches_succ_keeps hβ hgood hG hK (h0K hr) (h0K hEm)
          (h' r (h0K hr) E hE (hs₀.mono h0K) (ih' β hm h0β hK))
      · exact hnn β hm h0β hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hI hS hC hCI
    · exact hnn β hm h0β hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hI hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYW hu
      let U := ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I
      have hrG : r ∈ (M.extend _ hG).carrier :=
        fsIter_extend_subset B.mem B.func hα hβ₀ hs hK₀ hG hGK hr
      have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
      have hU : U ∈ (M.extend _ hG).carrier := sep_mem_of_definable
        (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
          (M := (M.extend _ hG).carrier) [Y, r] (by simp [hY, hrG])).of_iff
            fun _ _ ↦ Iff.rfl) (hMG hI)
      obtain ⟨β, hβ, hK, hUK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hI hIc hU
        ZFSet.sep_subset
      obtain ⟨γ, hγ, hβγ, h0γ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ β₀ ⊆ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) h0o with h | rfl | h
        exacts [⟨β₀, h0α, h0o.isTransitive _ h, fun _ h ↦ h⟩,
          ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hαo.mem hβ).isTransitive _ h⟩]
      have hKγ := res_generic hα (B.index_of_mem hα hγ) (B.subset_of_mem hα hγ) hG
      have hMK : M.carrier ⊆ (M.extend _ hKγ).carrier := subset_genericExtension _ hKγ.one_mem
      have hrK := (hle γ hγ h0γ hKγ).2 hr
      have hUγ := extend_res_mono hα (B.index_of_mem hα hγ) (B.index_of_mem hα hβ)
        (B.subset_of_mem hα hγ) hβγ hG hKγ hK hUK
      let Y' := ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) (aleph1In M.carrier)
      have hY' : Y' ∈ (M.extend _ hKγ).carrier := sep_mem_of_definable
        (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
          (M := (M.extend _ hKγ).carrier) [I, r, U] (by simp [hMK hI, hrK, hUγ])).of_iff
            fun _ _ ↦ Iff.rfl) (hMK hW)
      obtain ⟨e, he, hcov⟩ := ih' γ hγ h0γ hKγ Y' hY' ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, hβξ⟩
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨ξ, hξ, hri⟩ := hcov i hi
      exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hξ).2 i (hE e he hi) hri)).2
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catches_limit hα h0 hlim h0α hK hKc hKα hcof hG fun β hβ h0 hK ↦ ih' β hβ h0 hK

end Book

end TopologyByExample.Forcing
