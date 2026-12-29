/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.Options
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite

/-!
# Preserving tests under a finite bound on options

First refine the interpreting sequence in the submodel so that the first
few specified rows have few options. Once these rows are safe, properness
gives a generic refinement. For any further row, genericity lets us apply
the same argument to a constant sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight PartitionForcing Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {N θ R p q X : ZFSet.{u}} {T : TestSystem.{u}}

theorem Secure.mono {k : ℕ} (h : Secure Q T X k p) (hq : Q.Le q p) : Secure Q T X k q :=
  fun m hm t ht ↦ h m hm t (ht.trans hq)

private theorem few_many (hQ : FinitelyDecisive V Q) (h : ArithModel V θ N)
    (hn : Has N Q) (hA : T.A ∈ V)
    {X : ℕ → ZFSet.{u}} (hX : ∀ j, X j ∈ N ∧ RatedRow Q T.A R (X j)) (c : ℕ) :
    ∃ D ∈ N, Q.IsDense D ∧ ∀ p ∈ Q.P, p ∈ D ↔ ∀ j < c, FewOptions Q (X j) p := by
  induction c with
  | zero =>
    exact ⟨_, hn.carrier, fun _ hp ↦ ⟨_, hp, .refl hp⟩, fun _ hp ↦ by simp [hp]⟩
  | succ c ih =>
    obtain ⟨D, hd, hD, he⟩ := ih
    have hne := h.nonempty
    have hE := fewOptions_mem h hn (hX c).1
    refine ⟨_, sep_mem_model h.model hd (R := fun p ↦ p ∈ ZFSet.sep (FewOptions Q (X c)) Q.P)
      (by bdef hne), ?_, fun p hp ↦ ?_⟩
    · intro p hp
      obtain ⟨q, hq, hu⟩ := hD p hp
      obtain ⟨t, ht, hv⟩ :=
        dense_fewOptions hQ hA (h.model.trans (hX c).1) (hX c).2 _ hu.mem_left
      exact ⟨t, ZFSet.mem_sep.mpr ⟨(he _ hv.mem_left).mpr
        (fun j hj ↦ ((he _ hu.mem_left).mp hq j hj).mono hv), ht⟩, hv.trans hu⟩
    simp only [ZFSet.mem_sep, he _ hp, and_iff_right hp, Nat.forall_lt_succ_right]

private theorem chosen_const (h : ArithModel V θ N) (hp : Q.P ∈ N)
    (hp' : p ∈ Q.P) (hn : p ∈ N) : Chosen N Q.P (fun _ ↦ p) := by
  have hne := h.nonempty
  have ho := h.omega
  refine ⟨fun _ ↦ hp', _, sep_mem_model h.model (h.model.prod_mem ho hp)
    (R := fun z ↦ ∃ i ∈ ZFSet.omega, z = ZFSet.pair i p) (by bdef hne), fun i v hv ↦ ?_⟩
  simp only [ZFSet.mem_sep, ZFSet.pair_mem_prod, zfNat_mem_omega, hv, true_and, ZFSet.pair_inj]
  exact ⟨fun ⟨_, _, _, h⟩ ↦ h, fun h ↦ ⟨_, zfNat_mem_omega _, rfl, h⟩⟩

/-- It suffices to protect one row along an arbitrary sequence with few options.
All the rows use the same reindexing of the sequence. -/
theorem protectRows_of_fewOptions (hQ : FinitelyDecisive V Q) (h : ArithModel V θ N)
    (hn : Has N Q) (hA : T.A ∈ V) (hpow : powersetIn V Q.P ∈ heredCardLtIn V θ)
    (φ : ℕ → ℕ) (hs : ∀ X ∈ N, RatedRow Q T.A R X → ∀ f, Chosen N Q.P f →
      (∀ i, FewOptions Q X (f i)) → ∀ᶠ i in atTop, Secure Q T X (φ i) (f (φ i))) :
    ProtectRows Q T R N := by
  intro r hr hf X hX c
  have hm := h.model
  obtain ⟨D, hd, hD, he⟩ := few_many hQ h hn hA hX c
  obtain ⟨f, hF, h'⟩ := select_below h hn.carrier hn.order hr hf hd he (fun _ ha hp ↦ by
    obtain ⟨q, hq, hn, ht⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2
      Q hn.carrier hn.order hd hD hp ha
    exact ⟨q, hn, ht, (he _ ht.mem_left).mp hq⟩)
  obtain ⟨i, hi⟩ := ((Filter.eventually_all_finite (Finset.range c).finite_toSet).mpr
    (fun j hj ↦ hs _ (hX j).1 (hX j).2 f hF fun i ↦ (h' i).2.2 j (Finset.mem_range.mp hj))).exists
  obtain ⟨hn', hu, _⟩ := h' (φ i)
  obtain ⟨q, -, hq, hg⟩ := hQ.isProper _ hm.mem hm.regular hm.large hpow _ hm.elem
    hn.carrier hn.order _ hu.mem_left hn'
  refine ⟨_, q, hq.trans hu, hg, fun j hj ↦ (hi j (Finset.mem_range.mpr hj)).mono hq, ?_⟩
  intro Y hy hY u hU
  obtain ⟨v, hv, w, -, hw, hw'⟩ := hg.2 _ (fewOptions_mem h hn hy) ZFSet.sep_subset
    (dense_fewOptions hQ hA (hm.trans hy) hY) u hU
  obtain ⟨hv, hn'⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hp, he⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨j, hj⟩ := (hs _ hy hY _ (chosen_const h hn.carrier hp hn') fun _ ↦ he).exists
  exact ⟨w, hw, φ j, hj.mono hw'⟩

end TopologyByExample.Forcing.RandomGuess
