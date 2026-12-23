/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Book
public import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Destroying Souslin trees by posets with countable traces

A slim order is a preorder on `ω₁` with greatest element `∅`, the countable chain condition and
countable traces. This is a first-order property which passes to smaller models. If a finite support
iteration of length `ω₂` uses each name for a slim order, then in the final model each poset of size
`ℵ₁` which is ccc and has countable traces has a filter that meets `ℵ₁` given dense sets. A Souslin
tree is such a poset, so there are no Souslin trees in the final model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Avoid

/-- In each family of members of `O` whose index set is unbounded in `O` there are members with
different indices and a common lower bound. -/
@[expose] def Linked (T : Set ZFSet.{u}) (O R : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ γ ∈ O, ∃ ξ ∈ O, γ ∈ ξ ∧ ∃ η ∈ O, ZFSet.pair ξ η ∈ W) →
    ∃ ξ ∈ O, ∃ ξ' ∈ O, ξ ≠ ξ' ∧ ∃ η ∈ O, ∃ η' ∈ O,
      ZFSet.pair ξ η ∈ W ∧ ZFSet.pair ξ' η' ∈ W ∧ Meets O R η η'

/-- A preorder on `O` with greatest element `∅`, countable traces, and the countable chain
condition. -/
structure Slim (T : Set ZFSet.{u}) (O R : ZFSet.{u}) : Prop where
  nonempty : ∃ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ O, ∀ e ∈ O, e = ∅ → ZFSet.pair ξ e ∈ R
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  linked : Linked T O R
  traces : CountableTraces O R

/-- The property of being slim, for assignments of the relation and its field. When `s` is false the
property never holds. -/
@[expose] def SlimIf (s : Prop) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  s ∧ Slim T (ρ 1) (ρ 0)

/-- To be slim is a first-order property. -/
theorem pureFormula_slimIf (s : Prop) : PureFormula (SlimIf.{u} s) := by
  have h1 := PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 0 0 1)
  have h2 := PureDelta0.ball.{u} 1 (PureDelta0.pair_mem 0 0 1)
  have h3 := PureDelta0.ball.{u} 1 (PureDelta0.ball 2 ((PureDelta0.isEmpty 0).imp
    (PureDelta0.pair_mem 1 0 2)))
  have h4 := PureDelta0.ball.{u} 1 (PureDelta0.ball 2 (PureDelta0.ball 3
    ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.pair_mem 2 0 3)))))
  -- `W` is `0`, then `R, O`
  have h5 := (PureDelta0.ball.{u} 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.pair_mem 1 0 3))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 3 1 4).and ((PureDelta0.pair_mem 2 0 4).and
          (pureDelta0_meets 6 5 1 0))))))))
  by_cases hs : s
  · exact (h1.toPureFormula.and (h2.toPureFormula.and (h3.toPureFormula.and (h4.toPureFormula.and
      (h5.toPureFormula.all.and (pureDelta0_countableTraces 1 0).toPureFormula))))).of_iff
        fun _ _ _ _ ↦ ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨hs, a, b, c, d, e, f⟩,
          fun ⟨_, a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩⟩
  · exact ((PureDelta0.eq 0 0).not.toPureFormula).of_iff
      fun _ _ _ _ ↦ iff_of_false (fun h ↦ h rfl) fun h ↦ hs h.1

/-- The property passes to smaller models. -/
theorem Slim.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {O R : ZFSet.{u}} (h : Slim T' O R) :
    Slim T O R :=
  ⟨h.nonempty, h.refl, h.top, h.trans, fun W hW ↦ h.linked W (hs hW), h.traces⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A linked order on `ω₁` is ccc. -/
theorem Linked.hasCCC {Q : ForcingPoset N} (hQP : Q.P = aleph1In N)
    (h : Linked N (aleph1In N) Q.le) : HasCCC N Q := by
  intro A hA hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', h1, h2, ρ, hρ, h3, h4⟩ := h i hi fun γ hγ ↦ by
    have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
    obtain ⟨a, ha, -⟩ := hif.2 _ hs
    exact ⟨_, hs, ZFSet.mem_insert _ _, a, hQP ▸ hAa.1 (ZFSet.pair_mem_prod.mp (hif.1 ha)).2, ha⟩
  have ha := (ZFSet.pair_mem_prod.mp (hif.1 h1)).2
  have ha' := (ZFSet.pair_mem_prod.mp (hif.1 h2)).2
  exact hAa.2 _ ha _ ha' (fun he ↦ hne (hii ξ hξ ξ' hξ' _ ha h1 (he ▸ h2)))
    ⟨ρ, hQP ▸ hρ, h3, h4⟩

/-- The order on `ω₁` induced by a map onto a ccc poset is linked. -/
theorem linked_of_hasCCC {Q : ForcingPoset N} (hQ : HasCCC N Q) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : Linked N (aleph1In N) l := by
  intro W hW hu
  by_contra hno
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  let U := ZFSet.sep (fun ξ ↦ ∃ η ∈ aleph1In N, ZFSet.pair ξ η ∈ W) (aleph1In N)
  have hU : U ∈ N := sep_mem_of_definable ((Delta0Pred.bex_const TransitiveModel.trans h1
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hW 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ Iff.rfl) h1
  have hR : Definable2 N (fun ξ p ↦ ∃ η ∈ aleph1In N, ZFSet.pair ξ η ∈ W ∧ ZFSet.pair η p ∈ π) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 0 2 5))).toDefinable2
      (M := N) [aleph1In N, W, π] (by simp [h1, hW, hπ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hU Q.P_mem hR fun ξ hξ ↦ by
    obtain ⟨hξ, η, hη, h⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨_, apply_mem_codomain hπf hη, η, hη, h,
      pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hη)⟩
  have hfi := isFunction_of_isFunc hff
  -- values with different indices are incompatible
  have hinc {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ U) (hξ' : ξ' ∈ U) (hne : ξ ≠ ξ') :
      ¬ Q.Compat (apply f ξ) (apply f ξ') := by
    rintro ⟨r, hr, h2, h3⟩
    obtain ⟨η, hη, hWη, hηp⟩ := hfs ξ hξ
    obtain ⟨η', hη', hWη', hηp'⟩ := hfs ξ' hξ'
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    refine hno ⟨ξ, (ZFSet.mem_sep.mp hξ).1, ξ', (ZFSet.mem_sep.mp hξ').1, hne, η, hη, η', hη',
      hWη, hWη', ρ, hρ, (hl ρ hρ η hη).mpr ?_, (hl ρ hρ η' hη').mpr ?_⟩
    · rwa [apply_eq_of_mem hπi hηp]
    · rwa [apply_eq_of_mem hπi hηp']
  have hA : ran f ∈ N := ran_mem hf
  have hUc : ¬ IsCountableIn N U := fun hc ↦ by
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hU ZFSet.sep_subset hc
    obtain ⟨ξ, hξ, hβξ, η, hη, h⟩ := hu β hβ
    exact ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, η, hη, h⟩))
  refine hUc (isCountableIn_of_hasInjectionIn hU hA ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩,
    fun ξ hξ ξ' hξ' a _ h h' ↦ ?_⟩ (hQ (ran f) hA ⟨fun a ha ↦ ?_, fun a ha a' ha' hne hcomp ↦ ?_⟩))
  · obtain ⟨x, hx, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · by_contra hne
    have haP : apply f ξ ∈ Q.P := apply_mem_codomain hff hξ
    refine hinc hξ hξ' hne ⟨apply f ξ, haP, Q.le_refl _ haP, ?_⟩
    rw [apply_eq_of_mem hfi h', apply_eq_of_mem hfi h]
    exact Q.le_refl _ (apply_eq_of_mem hfi h ▸ haP)
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    obtain ⟨x', hx'⟩ := mem_ran.mp ha'
    have hxU := (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
    have hxU' := (ZFSet.pair_mem_prod.mp (hff.1 hx')).1
    refine hinc hxU hxU' (fun he ↦ hne ?_) ?_
    · subst he
      exact hfi.2 _ _ _ hx hx'
    · rwa [apply_eq_of_mem hfi hx, apply_eq_of_mem hfi hx']

/-- The order on `ω₁` induced by a map onto a ccc poset with countable traces is slim. -/
theorem slim_of_poset {Q : ForcingPoset N} (hQ : HasCCC N Q) (hQt : HasCountableTraces N Q)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : Slim N (aleph1In N) l := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hr (ξ) (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ ξ ∈ l :=
    (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ))
  refine ⟨⟨∅, h0, hr ∅ h0⟩, hr, fun ξ hξ e _ he ↦ ?_, fun ξ hξ η hη ζ hζ h h' ↦
    (hl ξ hξ ζ hζ).mpr (Q.le_trans ((hl ξ hξ η hη).mp h) ((hl η hη ζ hζ).mp h')),
      linked_of_hasCCC hQ hπ hπf hπs hl, hQt.pullback hπ hπf hπs hl⟩
  subst he
  exact (hl ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (apply_mem_codomain hπf hξ))

/-- The full relation is slim. -/
theorem slim_full : Slim N (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩⟩, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    fun ξ hξ e he _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, he⟩, fun ξ hξ η _ ζ hζ _ _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, fun W _ hu ↦ ?_, countableTraces_full⟩
  obtain ⟨ξ, hξ, -, η, hη, h1⟩ := hu ∅ h0
  obtain ⟨ξ', hξ', hlt, η', hη', h2⟩ := hu ξ hξ
  exact ⟨ξ, hξ, ξ', hξ', fun he ↦ ZFSet.mem_irrefl _ (he ▸ hlt), η, hη, η', hη', h1, h2, ∅, h0,
    ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩, ZFSet.pair_mem_prod.mpr ⟨h0, hη'⟩⟩

/-- A Souslin tree has countable traces. -/
theorem hasCountableTraces_souslinTree {T : ZFSet.{u}} (hT : T ∈ N)
    (hST : IsBinarySouslinTreeIn N T) :
    HasCountableTraces N (b3SouslinTreePoset T hT hST) := by
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hT hST
  have ho := isOrdinal_aleph1In (M := N)
  intro A hA hAT hAc
  replace hAT : A ⊆ T := hAT
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hA hAc (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hST.isOrdinal_dom (hAT ha), rfl⟩
  have hδ' := isLimitOrdinal_aleph1In.2.2 δ hδ
  have hδM := trans aleph1In_mem hδ'
  refine ⟨ZFSet.sep (fun t ↦ dom t ∈ insert δ δ) T, sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)))).toDefinable1 (M := N) [insert δ δ]
        (by simp [hδM])).of_iff fun ρ _ ↦ ?_) hT, ZFSet.sep_subset,
          isCountableIn_treeBelow hT hST hδ', fun p hp ↦ ?_⟩
  · refine ⟨fun ⟨α, hα, h1, h2⟩ ↦ ?_, fun h ↦ ⟨_, h, fun _ h ↦ h, fun _ h ↦ h⟩⟩
    have : dom (ρ 0) = α := ZFSet.ext fun x ↦ ⟨fun h ↦ h1 x h, fun h ↦ h2 x h⟩
    exact this ▸ hα
  · replace hp : p ∈ T := hp
    by_cases hd : dom p ∈ insert δ δ
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, hd⟩, fun _ _ ↦ Iff.rfl⟩
    have hδp : δ ∈ dom p := by
      rcases (ho.mem hδ).mem_trichotomous (ho.mem (hST.isOrdinal_dom hp)) with h | h | h
      · exact h
      · exact (hd (h ▸ ZFSet.mem_insert _ _)).elim
      · exact (hd (ZFSet.mem_insert_of_mem _ h)).elim
    let q := ZFSet.sep (fun z ↦ ∃ γ ∈ δ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) p
    have hq : q ∈ T := hST.2.2.1 p hp δ hδp
    obtain ⟨γ, hγ, hpf⟩ := hST.1 p hp
    have hqm {α b : ZFSet.{u}} (hα : α ∈ δ) (h : ZFSet.pair α b ∈ p) : ZFSet.pair α b ∈ q :=
      ZFSet.mem_sep.mpr ⟨h, α, hα, b, (ZFSet.pair_mem_prod.mp (hpf.1 h)).2, rfl⟩
    have hqd : dom q = δ := by
      ext α
      rw [mem_dom]
      constructor
      · rintro ⟨b, hb⟩
        obtain ⟨-, γ, hγ, c, -, he⟩ := ZFSet.mem_sep.mp hb
        exact (ZFSet.pair_inj.mp he).1 ▸ hγ
      · intro hα
        obtain ⟨b, hb⟩ := mem_dom.mp ((ho.mem (hST.isOrdinal_dom hp)).isTransitive _ hδp hα)
        exact ⟨b, hqm hα hb⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqd ▸ ZFSet.mem_insert _ _⟩, fun a ha ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      exact ⟨r, hr, h1, hle.mpr ⟨hr, hq, ZFSet.sep_subset.trans (hle.mp h2).2.2⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      replace hr : r ∈ T := hr
      obtain ⟨_, hda, rfl⟩ := hb a ha
      obtain ⟨_, -, hrf⟩ := hST.1 r hr
      obtain ⟨_, -, haf⟩ := hST.1 a (hAT ha)
      refine ⟨p, hp, hle.mpr ⟨hp, hAT ha, fun z hz ↦ ?_⟩, hle.mpr ⟨hp, hp, fun _ h ↦ h⟩⟩
      obtain ⟨α, hα, b, -, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
      have hαδ := (ho.mem hδ).isTransitive _ hda (mem_dom.mpr ⟨b, hz⟩)
      obtain ⟨c, hc⟩ := mem_dom.mp (hqd.symm ▸ hαδ : α ∈ dom q)
      rw [(isFunction_of_isFunc hrf).2 _ _ _ ((hle.mp h1).2.2 hz) ((hle.mp h2).2.2 hc)]
      exact (ZFSet.mem_sep.mp hc).1

section Iteration

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A name for a slim order gives a ccc poset. -/
theorem stageGood_of_always {s : Prop} {p α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (h : FSBook.Always M hb hbf (SlimIf s) p F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hs (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      Slim (M.extend _ hK).carrier (aleph1In M.carrier)
        (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) := (h K hK).2
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hA := hs K hK
    refine ⟨hA.refl, fun ξ hξ ↦ hA.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hA.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hccc := fsIter_hasCCC M hb hbf α hα'
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre hccc).mpr fun K hK ↦ ?_⟩
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hl := (hs K hK).linked
  rw [← h1] at hl
  exact Linked.hasCCC (Q := fsStagePoset M hb hbf hα' hF hpre hK) h1.symm hl

/-- Suppose that the book uses each name for a slim order. In the final model a ccc poset of size at
most `ℵ₁` with countable traces has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter {s : Prop} (hs : s)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf (SlimIf s) ∅ F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQc : HasCCC (M.extend _ hG).carrier Q) (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have hw := aleph1In_mem (M := M.carrier)
  rw [h1] at hQ h𝒟i
  refine FilteredBook.exists_filter hb hbf
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier, FSBook.Always M hb hbf (SlimIf s) ∅ F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 h𝒟i h𝒟d
  rw [← h1] at hπf hπs hlπ
  have hadm := slim_of_poset hQc hQt hπ hπf hπ0 hπs hlπ
  rw [h1] at hadm
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name hb hbf (Φ := SlimIf s)
    (σ := envCons (aleph1In M.carrier) fun _ ↦ ∅) (pureFormula_slimIf s)
    (fun | 0 => hw | _ + 1 => empty_mem M.carrier)
    (fun N N' hN X _ h ↦ ⟨h.1, Slim.anti hN h.2⟩)
    (fun α hα K hK ↦ by
      have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      have h := slim_full (N := (M.extend _ hK).carrier)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ hα') hK] at h
      exact ⟨hs, h⟩) hG hl hls ⟨hs, hadm⟩
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
    stageGood_of_always hb hbf hα hF (hFα α hα h0).1, (hFα α hα h0).2⟩⟩

/-- Suppose that the book uses each name for a slim order. Then there are no Souslin trees in the
final model. -/
theorem not_existsBinarySouslinTreeIn {s : Prop} (hs : s)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf (SlimIf s) ∅ F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hT, hST⟩
  let N := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := N)
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hT hST
  -- the family of the sets of nodes above a level
  have hR : Definable2 N (fun α A ↦ ∀ t ∈ T, t ∈ A ↔ α ∈ dom t) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.mem_dom 1 0))).toDefinable2
      (M := N) [T] (by simpa using hT)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 (powersetIn_mem hT) hR fun α hα ↦
    ⟨ZFSet.sep (fun t ↦ α ∈ dom t) T, (mem_powersetIn hT).mpr ⟨sep_mem_of_definable
      (((PureDelta0.mem_dom 1 0).toDefinable1 (M := N) [α] (by simpa using trans h1 hα)).of_iff
        fun _ _ ↦ Iff.rfl) hT, ZFSet.sep_subset⟩, fun t ht ↦ by simp [ZFSet.mem_sep, ht]⟩
  have hgi := isFunction_of_isFunc hgf
  have hinj : HasInjectionIn N T (aleph1In N) := (souslinTree_empty_and_inj hT hST).2
  obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := exists_filter hb hbf hs hhit hG
    (Q := b3SouslinTreePoset T hT hST) hinj (b3SouslinTreePoset_hasCCC T hT hST)
    (hasCountableTraces_souslinTree hT hST) (ran_mem hg) (hasInjectionIn_ran_of_func h1 hg hgf)
    fun D hD t ht ↦ by
      obtain ⟨α, hα⟩ := mem_ran.mp hD
      obtain ⟨hα1, -⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hα)
      have hDα := hgs α hα1
      rw [apply_eq_of_mem hgi hα] at hDα
      replace ht : t ∈ T := ht
      have hs1 := isLimitOrdinal_aleph1In.2.2 α hα1
      have ho := isOrdinal_aleph1In (M := N)
      have hd := hST.isOrdinal_dom ht
      obtain ⟨r, hr, hrd, htr⟩ := hST.2.2.2.2.1 t ht (insert α α ∪ dom t)
        (union_mem_of_isOrdinal ho hs1 hd) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨r, (hDα r hr).mpr (hrd ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
        hle.mpr ⟨hr, ht, htr⟩⟩
  refine souslinTree_no_filter hT hST hH hHT (fun r hr t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨w, hw, h, h'⟩ := hHd r hr t ht
    exact ⟨w, hw, (hle.mp h).2.2, (hle.mp h').2.2⟩
  · have hα' := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hα)
    obtain ⟨t, ht, hD⟩ := hHm _ (mem_ran.mpr ⟨α, hα'⟩)
    exact ⟨t, ht, (hgs α hα t (hHT ht)).mp hD⟩

end Iteration

end Avoid

end TopologyByExample.Forcing
