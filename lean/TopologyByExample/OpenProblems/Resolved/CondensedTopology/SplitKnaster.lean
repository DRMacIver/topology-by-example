/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Extension.Decisions
public import TopologyByExample.Forcing.Preservation.PropertyK
public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Separation by new reals over an initial segment of a tower

A Knaster tail cannot add a real with cofinally many ground-model infinite
witnesses on each side of a tower which decides all ground-model reals.
The selector of forcing conditions and the separating union are both
constructed inside the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Every internal list of conditions indexed by the cut has an internal
cofinal sublist of pairwise compatible conditions. -/
def CofinalKnaster (P : ForcingPoset V) (δ : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, ZFSet.IsFunc δ P.P f →
    ∃ I ∈ V, I ⊆ δ ∧ (∀ i ∈ δ, ∃ j ∈ I, i ∈ j) ∧
      ∀ i ∈ I, ∀ j ∈ I, P.Compat (apply f i) (apply f j)

/-- At the first uncountable ordinal this follows from ordinary property K. -/
theorem of_propertyK {P : ForcingPoset V} (hk : HasPropertyKIn V P) :
    CofinalKnaster P (aleph1In V) := by
  intro f hf hff
  obtain ⟨I, hI, hs, hu, hc⟩ := hk f hf hff
  refine ⟨I, hI, hs, fun i hi ↦ ?_, hc⟩
  by_contra! h
  have hb := (isLimitOrdinal_aleph1In (M := V)).2.2 i hi
  refine hu (isCountableIn_of_subset hI (trans aleph1In_mem hb) ?_
    (isCountableIn_of_mem_aleph1In hb))
  intro j hj
  rcases (isOrdinal_aleph1In.mem (hs hj)).mem_trichotomous (isOrdinal_aleph1In.mem hi) with
    hji | rfl | hij
  · exact ZFSet.mem_insert_of_mem _ hji
  · exact ZFSet.mem_insert _ _
  · exact (h j hj hij).elim

/-- At the cut, every ground real is eventually decided by all tower terms. -/
def DecidesAt (V : Set ZFSet.{u}) (δ T : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ ZFSet.omega → ∃ i ∈ δ,
    (∀ j ∈ δ, i ∈ j → AlmostSubset (apply T j) A) ∨
    (∀ j ∈ δ, i ∈ j → AlmostSubset (apply T j) (ZFSet.omega \ A))

/-- A real contains old witnesses cofinally in the cut. -/
def CofinalOld (V : Set ZFSet.{u}) (δ T A : ZFSet.{u}) : Prop :=
  ∀ i ∈ δ, ∃ j ∈ δ, i ∈ j ∧
    ∃ a ∈ V, IsInfiniteSubOmega a ∧ a ⊆ apply T j ∧ a ⊆ A

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

private def Yes (P : ForcingPoset V) (E p n : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ ZFSet.pair r n ∈ E

private def No (P : ForcingPoset V) (E p n : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ZFSet.pair q n ∉ E

private theorem incompatible_decisions {p q E n : ZFSet.{u}} (hc : P.Compat p q)
    (hy : Yes P E p n) (hn : No P E q n) : False := by
  obtain ⟨r, hr, hrp, hrq⟩ := hc
  obtain ⟨s, hs, hsr, he⟩ := hy r hr hrp
  exact hn s hs (hsr.trans hrq) he

private theorem joint_decision (hG : IsGeneric P G) {A E a b : ZFSet.{u}}
    (hE : E ∈ M.carrier)
    (hm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
    (hd : ∀ n ∈ ZFSet.omega, n ∈ A ↔ ∃ p ∈ G, ZFSet.pair p n ∈ E)
    (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hwa : a ⊆ ZFSet.omega) (hsa : a ⊆ A) (hsb : b ⊆ ZFSet.omega \ A) :
    ∃ p ∈ P.P, (∀ n ∈ a, Yes P E p n) ∧ ∀ n ∈ b, No P E p n := by
  have := M.model
  have hP := P.P_mem
  have hle := P.le_mem
  obtain ⟨p, hp, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ((∀ n ∈ a, Yes P E p n) ∧ ∀ n ∈ b, No P E p n) ∨
      (∃ n ∈ a, No P E p n) ∨ ∃ n ∈ b, ZFSet.pair p n ∈ E)
    (by unfold Yes No ForcingPoset.Le; zfdef) fun p hp _ ↦ by
      by_cases hy : ∀ n ∈ a, Yes P E p n
      · by_cases hn : ∀ n ∈ b, No P E p n
        · exact ⟨p, hp, P.le_refl _ hp, .inl ⟨hy, hn⟩⟩
        unfold No at hn
        push Not at hn
        obtain ⟨n, hn, q, hq, hqp, he⟩ := hn
        exact ⟨q, hq, hqp, .inr (.inr ⟨n, hn, he⟩)⟩
      unfold Yes at hy
      push Not at hy
      obtain ⟨n, hn, q, hq, hqp, he⟩ := hy
      exact ⟨q, hq, hqp, .inr (.inl ⟨n, hn, he⟩)⟩
  refine ⟨p, hG.subset hp, h.resolve_right ?_⟩
  rintro (⟨n, hn, hno⟩ | ⟨n, hn, he⟩)
  · obtain ⟨q, hq, he⟩ := (hd n (hwa hn)).1 (hsa hn)
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact hno r (hG.subset hr) hrp (hm _ _ _ hrq he)
  · obtain ⟨hw, hnot⟩ := ZFSet.mem_sdiff.1 (hsb hn)
    exact hnot ((hd n hw).2 ⟨p, hp, he⟩)

/-- The old-witness separation lemma for arbitrary Knaster tails over a
countable transitive model. The new subset may split all the tower terms. -/
theorem no_separation {δ T A : ZFSet.{u}} (hδ : δ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal δ) (hT : T ∈ M.carrier) (ht : DecidesAt M.carrier δ T)
    (hk : CofinalKnaster P δ) (hG : IsGeneric P G) (hA : A ∈ (M.extend P hG).carrier)
    (hl : CofinalOld M.carrier δ T A) :
    ¬ CofinalOld M.carrier δ T (ZFSet.omega \ A) := by
  intro hr
  have := M.model
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hw' := powersetIn_mem hw
  have hP := P.P_mem
  have hle := P.le_mem
  obtain ⟨E, hE, hmono, hd⟩ := exists_decisions M P hG hA hw
  let R (i p : ZFSet.{u}) :=
    (∃ j ∈ δ, i ∈ j ∧ ∃ a ∈ powersetIn M.carrier ZFSet.omega,
      IsInfiniteSubOmega a ∧ a ⊆ apply T j ∧ ∀ n ∈ a, Yes P E p n) ∧
    (∃ k ∈ δ, i ∈ k ∧ ∃ b ∈ powersetIn M.carrier ZFSet.omega,
      IsInfiniteSubOmega b ∧ b ⊆ apply T k ∧ ∀ n ∈ b, No P E p n)
  have hR : Definable2 M.carrier R := by
    unfold R Yes No ForcingPoset.Le IsInfiniteSubOmega
    zfdef
  obtain ⟨f, hf, hff, hfp⟩ := exists_selector_of_definable hδ hP hR fun i hi ↦ by
    obtain ⟨j, hj, hij, a, ha, hai, has, haa⟩ := hl i hi
    obtain ⟨k, hK, hik, b, hb, hbi, hbs, hba⟩ := hr i hi
    obtain ⟨p, hp, hyes, hno⟩ := joint_decision hG hE hmono hd ha hb hai.1 haa hba
    exact ⟨p, hp, ⟨j, hj, hij, a, (mem_powersetIn hw).2 ⟨ha, hai.1⟩, hai, has, hyes⟩,
      k, hK, hik, b, (mem_powersetIn hw).2 ⟨hb, hbi.1⟩, hbi, hbs, hno⟩
  obtain ⟨I, hI, hIs, hcof, hcompat⟩ := hk f hf hff
  let S := ZFSet.sep (fun n ↦ ∃ i ∈ I, Yes P E (apply f i) n) ZFSet.omega
  have hS : S ∈ M.carrier := sep_mem_of_definable
    (by unfold Yes ForcingPoset.Le; zfdef) hw
  obtain ⟨d, hd, hside⟩ := ht S hS ZFSet.sep_subset
  obtain ⟨i, hi, hdi⟩ := hcof d hd
  rcases hside with hside | hside
  · obtain ⟨k, hK, hik, b, -, hbi, hbs, hno⟩ := (hfp i (hIs hi)).2
    obtain ⟨N, hN, htail⟩ := hside k hK ((ho.mem hK).mem_trans hdi hik)
    obtain ⟨n, hn, hNn⟩ := hbi.2 N hN
    obtain ⟨-, j, hj, hyes⟩ := ZFSet.mem_sep.1 (htail n (hbs hn) hNn)
    exact incompatible_decisions (hcompat j hj i hi) hyes (hno n hn)
  · obtain ⟨j, hj, hij, a, -, hai, has, hyes⟩ := (hfp i (hIs hi)).1
    obtain ⟨N, hN, htail⟩ := hside j hj ((ho.mem hj).mem_trans hdi hij)
    obtain ⟨n, hn, hNn⟩ := hai.2 N hN
    exact (ZFSet.mem_sdiff.1 (htail n (has hn) hNn)).2
      (ZFSet.mem_sep.2 ⟨hai.1 hn, i, hi, hyes n hn⟩)

end TopologyByExample.Forcing.OpenSplit
