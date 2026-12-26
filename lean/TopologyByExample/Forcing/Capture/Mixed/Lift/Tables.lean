/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Step
import all TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The size of the ground tables

Finite packets labelled by members of a countable model, and the
pairs indexing their entries, use no more space than the power set
of the binary relation space on the first uncountable ordinal.
Consequently the required power set of entries is available in an
outer model of the indicated size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLift

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureStages CaptureNoNew
open NoNewReals (Suits names mem_names)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {A B C D E F H I K L N Q T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}
  {t₀ : Presented R i} {S : CaptureMarks.Scope P C θ θ' K N g}

/-- Natural numbers inject into the possible binary relations. -/
theorem omega_pairs : HasInjectionIn V ZFSet.omega (binPairs V) := by
  have hx : ZFSet.prod (aleph1In V) (zfNat 2) ∈ V :=
    prod_mem aleph1In_mem (TreePoset.zfNat_mem 2)
  refine hasInjectionIn_trans omega_mem hx binPairs_mem ?_ (hasInjectionIn_self_powersetIn hx)
  have h₀ : zfNat 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  have h₀v := TreePoset.zfNat_mem (V := V) 0
  have hd : Definable2 V (fun n p ↦ p = ZFSet.pair n (zfNat 0)) := by zfdef
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable omega_mem hx hd fun _ h ↦
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In h, h₀⟩, rfl⟩
  refine ⟨_, hf, hff, fun x hx y hy z _ he he' ↦ ?_⟩
  have hx' := (apply_eq_of_mem (isFunction_of_isFunc hff) he).symm.trans (hh _ hx)
  have hy' := (apply_eq_of_mem (isFunction_of_isFunc hff) he').symm.trans (hh _ hy)
  exact (ZFSet.pair_inj.mp (hx'.symm.trans hy')).1

/-- Products and finite packets indexed by a countable set use at most
the cardinal of an infinite alphabet. -/
theorem packets_size (ha : A ∈ V) (hi : HasInjectionIn V ZFSet.omega A)
    (hk : K ∈ V) (hc : IsCountableIn V K) :
    HasInjectionIn V (ZFSet.prod K (b3FinSubsetsIn V (ZFSet.prod K A))) A := by
  have hκ := cardIn_mem ha
  have hcard := isCardinalIn_cardIn ha
  have hi' := hasInjectionIn_cardIn ha
  have hw := hasInjectionIn_trans omega_mem ha hκ hi hi'
  have hs : ZFSet.omega ⊆ cardIn V A := by
    rcases isOrdinal_omega.mem_trichotomous hcard.1 with h | h | h
    · exact hcard.1.isTransitive _ h
    · exact h.subset
    · exact ((isCardinalIn_alephNatIn (M := V) 0).2 _ h hw).elim
  have hinv : HasInjectionIn V (cardIn V A) A := by
    by_contra h
    obtain ⟨a, ha', h⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn hκ hcard.1 ha h
    exact ZFSet.mem_irrefl _ (cardIn_le_of_hasInjectionIn ha (trans hκ ha')
      (hcard.1.mem ha') h ha')
  have hsmall := hasInjectionIn_trans hk omega_mem hκ hc hw
  have hp := prod_mem hk ha
  have hf := b3FinSubsetsIn_mem hp
  have he := hasInjectionIn_prod_of_bounds hκ hcard hs hk ha hsmall hi'
  exact hasInjectionIn_trans (prod_mem hk hf) hκ ha
    (hasInjectionIn_prod_of_bounds hκ hcard hs hk hf hsmall
      (b3_hasInjectionIn_finSubsetsIn hp hκ hcard hs he)) hinv

/-- The table set used by the uniform marking argument belongs to
the outer model. -/
theorem tables_mem (hn : Model V θ N) (hk : K ∈ N) (hc : IsCountableIn V K)
    (hb : binPairs V ∈ N) (hh : powersetIn V (binPairs V) ∈ heredCardLtIn V θ) :
    CaptureMarks.tablesIn V K ∈ N :=
  ProperIteration.powerset_mem hn binPairs_mem hh
    (model_prod_mem hn hk (model_finSubsets_mem hn (model_prod_mem hn hk hb)))
    (packets_size binPairs_mem omega_pairs (hn.trans hk) hc)

/-- The power set of a countable member is likewise available. -/
theorem power_mem (hn : Model V θ N) (hk : K ∈ N) (hc : IsCountableIn V K)
    (hh : powersetIn V (binPairs V) ∈ heredCardLtIn V θ) : powersetIn V K ∈ N :=
  ProperIteration.powerset_mem hn binPairs_mem hh hk
    (hasInjectionIn_trans (hn.trans hk) omega_mem binPairs_mem hc omega_pairs)

/-- One-step extension using a single outer model and the ambient size
bound on binary relations. -/
theorem successor (h : Tagged t₀ θ K) (hk : Parameters P θ K) (hn : Parameters P θ' N)
    (hh : powersetIn M.carrier (binPairs M.carrier) ∈ heredCardLtIn M.carrier θ')
    (hkn : K ∈ N) (hN : N ∈ T) (hP : Normal P) (hf : CaptureMarks.Quiet P) (hr : Marking R)
    (ht : Trace P K g) (hm : g ∈ M.carrier) (hpos : Positive P T g)
    (hp : p ∈ t₀.poset.P) (hpk : p ∈ K) (hw : Ready P t₀.poset g p) :
    ∃ f, Extends P t₀.poset K T g p f := by
  have hu := tables_mem hn.model hkn hk.model.elem.2.1 hn.pairs hh
  obtain ⟨C, S, he⟩ := scope h hk hn hf hr hkn hu ht
  exact extend h hP he ht hm hN hpos hp hpk hw

end TopologyByExample.Forcing.CaptureLift
