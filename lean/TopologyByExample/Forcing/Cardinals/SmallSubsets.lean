/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.Cardinals.FunctionsGCH
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The number of small subsets and of functions

* `hasInjectionIn_of_definable`: a definable relation in which each `x` has a value, and each value
  determines `x`, gives an injection.
* `hasInjectionIn_finPartialFunsIn`: there are at most `κ` finite partial functions between sets of
  size at most `κ`.
* `hasInjectionIn_cntSubsetsIn`: there are at most `κ` countable subsets of a set of size at most
  `κ` if `κ ^ ω = κ`.
* `hasInjectionIn_funsIn_of_domain_inj`: the functions from `a` inject into the functions from `b`
  if `a` injects into `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- A definable relation in which each member of `X` has a value in `Y`, and each value determines
the member of `X`, gives an injection. -/
theorem hasInjectionIn_of_definable {X Y : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ M) (hY : Y ∈ M) (hP : Definable2 M P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn M X Y := by
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hX hY hP h
  refine ⟨f, hf, hff, fun x hx x' hx' y hy h1 h2 ↦ hi x hx x' hx' y hy ?_ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hff) h1 ▸ hfP x hx
  · exact apply_eq_of_mem (isFunction_of_isFunc hff) h2 ▸ hfP x' hx'

private theorem subset_of_apply_eq {a c c' f g : ZFSet.{u}} (hf : ZFSet.IsFunc a c f)
    (hg : ZFSet.IsFunc a c' g) (h : ∀ x ∈ a, apply f x = apply g x) : f ⊆ g := fun z hz ↦ by
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz, h x hx]
  exact pair_apply_mem (isFunction_of_isFunc hg) (dom_eq_of_isFunc hg ▸ hx)

/-- There are at most `κ` finite partial functions between sets of size at most `κ`. -/
theorem hasInjectionIn_finPartialFunsIn {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M) (hκ : κ ∈ M)
    (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ) (hAκ : HasInjectionIn M A κ)
    (hBκ : HasInjectionIn M B κ) : HasInjectionIn M (finPartialFunsIn M A B) κ := by
  have hAB := prod_mem hA hB
  have hP := finPartialFunsIn_mem hA hB
  have hF := finSeqs_mem_of_mem hAB
  refine hasInjectionIn_trans hP hF hκ (hasInjectionIn_of_definable (P := fun p s ↦ ran s = p) hP hF
    (by zfdef) (fun p hp ↦ ?_) fun p _ q _ s _ h h' ↦ h.symm.trans h') (hasInjectionIn_trans hF
      (finSeqs_mem_of_mem hκ) hκ (hasInjectionIn_finSeqs_map hAB hκ
        (hasInjectionIn_prod_of_bounds hκ hκc hωκ hA hB hAκ hBκ))
      (hasInjectionIn_finSeqs_card hκ hκc hωκ (finSeqs_mem_of_mem hκ)))
  obtain ⟨-, hps, hpf, k, f, -, hfI, hfS⟩ := (mem_finPartialFunsIn hA hB).mp hp
  -- list the domain, and compose the list with `x ↦ (x, p x)`
  have he : ZFSet.IsFunc (dom p) (ZFSet.prod A B) (ZFSet.pairSep (fun x z ↦ z ∈ p ∧ ∃ y,
      z = ZFSet.pair x y) (dom p) (ZFSet.prod A B)) := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      refine ⟨_, ZFSet.mem_pairSep.mpr ⟨x, hx, _, hps hy, rfl, hy, y, rfl⟩, fun z hz ↦ ?_⟩
      obtain ⟨a, -, b, -, he, hb, y', rfl⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hpf.2 _ _ _ hb hy]
  refine ⟨_, mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc hfI.1 he⟩, ?_⟩
  ext z
  rw [mem_ran]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨-, -, x, -, -, h⟩ := pair_mem_compFunc.mp hi
    obtain ⟨a, -, b, -, he, h, -⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.pair_inj.mp he).2 ▸ h
  · intro hz
    obtain ⟨x, y, rfl⟩ := hpf.1 z hz
    have hx : x ∈ dom p := mem_dom.mpr ⟨y, hz⟩
    obtain ⟨i, hi, hix⟩ := hfS.2 x hx
    exact ⟨i, pair_mem_compFunc.mpr ⟨hi, hps hz, x, hx, hix, ZFSet.mem_pairSep.mpr ⟨x, hx, _,
      hps hz, rfl, hz, y, rfl⟩⟩⟩

/-- There are at most `κ` countable subsets of a set of size at most `κ` if `κ ^ ω = κ`. -/
theorem hasInjectionIn_cntSubsetsIn (hκ : κ ∈ M) (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hκω : HasInjectionIn M (funsIn M ZFSet.omega κ) κ) {P : ZFSet.{u}} (hP : P ∈ M)
    (hPκ : HasInjectionIn M P κ) : HasInjectionIn M (cntSubsetsIn M P) κ := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hC := cntSubsetsIn_mem hP
  have hP' := insert_mem hP hP
  have hF := funsIn_mem hW hP'
  have hP1 : HasInjectionIn M (insert P P) κ := by
    rw [ZFSet.insert_eq]
    exact hasInjectionIn_union_of_card hκ hκc hωκ (singleton_mem hP) hP (hasInjectionIn_trans
      (singleton_mem hP) hW hκ (isCountableIn_singleton hP) (hasInjectionIn_of_subset hW hωκ)) hPκ
  -- a countable set `A` is given by a sequence with the range `A ∪ {P}`
  refine hasInjectionIn_trans hC hF hκ (hasInjectionIn_of_definable
    (P := fun A f ↦ ran f = insert P A) hC hF (by zfdef) (fun A hA ↦ ?_)
      fun A hA B hB f _ h h' ↦ ?_)
    (hasInjectionIn_trans hF (funsIn_mem hW hκ) hκ (hasInjectionIn_funsIn_of_codomain hW hP' hκ
      hP1) hκω)
  · obtain ⟨hAM, hAP, hAc⟩ := (mem_cntSubsetsIn hP).mp hA
    exact exists_funsIn_ran_eq_of_isCountableIn (insert_mem hP hAM) hP'
      (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ ZFSet.mem_insert _ _) fun h ↦
        ZFSet.mem_insert_of_mem _ (hAP h)) (isCountableIn_insert hP hAM hAc) (ZFSet.mem_insert _ _)
  · have hn {A : ZFSet.{u}} (hA : A ∈ cntSubsetsIn M P) : P ∉ A := fun h ↦
      ZFSet.mem_irrefl _ (((mem_cntSubsetsIn hP).mp hA).2.1 h)
    have he := h.symm.trans h'
    ext x
    constructor <;> intro hx
    · exact (ZFSet.mem_insert_iff.mp (he ▸ ZFSet.mem_insert_of_mem P hx)).resolve_left
        fun (e : x = P) ↦ hn hA (e ▸ hx)
    · exact (ZFSet.mem_insert_iff.mp (he.symm ▸ ZFSet.mem_insert_of_mem P hx)).resolve_left
        fun (e : x = P) ↦ hn hB (e ▸ hx)

/-- If `a` injects into `b`, then the functions from `a` inject into the functions from `b`. -/
theorem hasInjectionIn_funsIn_of_domain_inj {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hc : c ∈ M) (h0 : ∅ ∈ c) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (funsIn M a c) (funsIn M b c) := by
  obtain ⟨e, he, hef, hei⟩ := hinj
  have hen := isFunction_of_isFunc hef
  have h0M := empty_mem M
  refine hasInjectionIn_of_definable (P := fun f g ↦ ∀ x ∈ a, apply g (apply e x) = apply f x)
    (funsIn_mem ha hc) (funsIn_mem hb hc) (by zfdef) (fun f hf ↦ ?_) fun f hf g hg k _ h h' ↦ ?_
  · obtain ⟨hfM, hff⟩ := (mem_funsIn ha hc).mp hf
    obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable hb hc (P := fun y z ↦
      ∀ x ∈ a, apply e x = y → z = apply f x) (by zfdef) fun y _ ↦ by
        by_cases h : ∃ x ∈ a, apply e x = y
        · obtain ⟨x, hx, rfl⟩ := h
          refine ⟨_, apply_mem_codomain hff hx, fun x' hx' he' ↦ ?_⟩
          rw [hei x hx x' hx' _ (apply_mem_codomain hef hx)
            (pair_apply_mem hen (dom_eq_of_isFunc hef ▸ hx))
            (he' ▸ pair_apply_mem hen (dom_eq_of_isFunc hef ▸ hx'))]
        · exact ⟨∅, h0, fun x hx he' ↦ (h ⟨x, hx, he'⟩).elim⟩
    exact ⟨g, (mem_funsIn hb hc).mpr ⟨hg, hgf⟩, fun x hx ↦
      h _ (apply_mem_codomain hef hx) x hx rfl⟩
  · have hff := ((mem_funsIn ha hc).mp hf).2
    have hgf := ((mem_funsIn ha hc).mp hg).2
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ subset_of_apply_eq hff hgf (fun x hx ↦ (h x hx).symm.trans
      (h' x hx)) hz, fun hz ↦ subset_of_apply_eq hgf hff (fun x hx ↦ (h' x hx).symm.trans
        (h x hx)) hz⟩

end TopologyByExample.Forcing
