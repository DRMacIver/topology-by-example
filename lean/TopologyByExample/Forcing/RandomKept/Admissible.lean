/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.RandomGuess.Rates
public import TopologyByExample.Forcing.RandomKept.Capture
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.MeasuredQSet.Arith
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List

/-!
# Admissible values

A list of values at the level `q` is admissible for the exponent `e` if its members are smaller than
`P q` and its length is narrow. The union of the values of finitely many rows of small tests is
given by an admissible list, at almost all levels.

If a countable submodel is good for a system of tests with values, then the point of the system is
random over the reals of the submodel, and the sequence of sets of the system catches the double
sequences of tests with admissible values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight CreatureQSet MeasuredQSet RandomGuess Encodable Filter
open scoped ENNReal

/-- The list consists of values at the level `q`, and its length is narrow. -/
def Adm (e q : ℕ) (l : List ℕ) : Prop := (∀ v ∈ l, v < Num.P q) ∧ NarrowAt e q l.length

/-- There are finitely many admissible lists at each level. -/
theorem finite_adm (e q : ℕ) : {l | Adm e q l}.Finite := by
  have h1 : {l : List (Fin (Num.P q)) | l.length < width e q + 1}.Finite :=
    List.finite_length_lt _ _
  refine (h1.image (List.map Fin.val)).subset ?_
  rintro l ⟨h2, h3⟩
  refine ⟨l.pmap Fin.mk h2, ?_, ?_⟩
  · simpa using Nat.lt_succ_of_le (narrowAt_iff.mp h3)
  · simp [List.map_pmap]

private theorem primrec_pow₂ : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

/-- Being admissible is arithmetical. -/
theorem ar_adm {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ Adm p.1 p.2.1 p.2.2 := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hk : Primrec Num.k := Num.primrec_k'
  simp only [Adm, NarrowAt]
  arith h𝒩 [hP, hk, primrec_pow₂]

/-- Being admissible is arithmetical, uniformly in two sets. -/
theorem uar_adm (V : Set ZFSet.{u}) [TransitiveModel V] :
    UAr V fun _ _ (p : ℕ × ℕ × List ℕ) ↦ Adm p.1 p.2.1 p.2.2 := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hk : Primrec Num.k := Num.primrec_k'
  simp only [Adm, NarrowAt]
  uarith [hP, hk, primrec_pow₂]

/-! ### The values of finitely many rows -/

/-- Each row consists of small tests, for exponents which are given by the function `r`. -/
def SmallRows (r : ℕ → ℕ) (dec : ℕ → ℕ → Test → Prop) : Prop :=
  ∀ e m t, dec e m t → Small (r e) m t

/-- **The values of finitely many rows are given by admissible lists.** -/
theorem exists_adm (r : ℕ → ℕ) (κ e₀ : ℕ) : ∃ ε ≥ e₀, ∀ (dec : ℕ → ℕ → Test → Prop), Unique dec →
    SmallRows r dec → ∀ ν : List ℕ, ν.length ≤ κ → ∀ q ≥ ε, ∀ w, ∃ l, Adm ε q l ∧
      ∀ v, v ∈ l ↔ v ∈ Vals dec ν q w := by
  classical
  let R := (Finset.range κ).sup r
  have hR {e : ℕ} (he : e < κ) : r e ≤ R := Finset.le_sup (Finset.mem_range.mpr he)
  have h1 : Narrow fun q ↦ κ * (q + 1) * width R q := by
    refine Narrow.mul ((narrow_two_pow 2).mono ?_) (narrow_width R)
    filter_upwards [eventually_ge_atTop κ] with q hq
    calc κ * (q + 1) ≤ (q + 2) ^ 2 := by nlinarith
      _ ≤ 2 ^ (q + 2) ^ 2 := Nat.lt_two_pow_self.le
  obtain ⟨ε, hε, h2⟩ := h1.exists_le_width (max e₀ R)
  refine ⟨ε, (le_max_left _ _).trans hε, fun dec hu hs ν hν q hq w ↦ ?_⟩
  let l := (List.range (Num.P q)).filter (· ∈ Vals dec ν q w)
  have hl (v : ℕ) : v ∈ l ↔ v ∈ Vals dec ν q w := by
    simp only [l, List.mem_filter, List.mem_range, decide_eq_true_eq, and_iff_right_iff_imp]
    rintro ⟨e, n, m, t, -, -, -, h3, s, h4, -⟩
    exact ((hs e m t h3).level q s v h4).2
  refine ⟨l, ⟨fun v hv ↦ by simpa using (List.mem_filter.mp hv).1, narrowAt_iff.mpr ?_⟩, hl⟩
  let F (p : ℕ × ℕ) : Set ℕ := {v | ∃ t, dec p.1 p.2 t ∧ v ∈ fib t q w}
  have hF : ∀ p ∈ Finset.range κ ×ˢ Finset.range (q + 1), (F p).encard ≤ width R q := by
    intro p hp
    have hpκ := Finset.mem_range.mp (Finset.mem_product.mp hp).1
    by_cases h : ∃ t, dec p.1 p.2 t
    · obtain ⟨t, ht⟩ := h
      have : F p ⊆ fib t q w := by
        rintro v ⟨t', ht', hv⟩
        exact hu _ _ _ _ ht' ht ▸ hv
      refine (Set.encard_le_encard this).trans (((hs _ _ _ ht).width q ?_ w).trans ?_)
      · exact (hR hpκ).trans ((le_max_right _ _).trans (hε.trans hq))
      · exact Nat.cast_le.mpr (narrowAt_iff.mp ((narrowAt_iff.mpr le_rfl).mono (hR hpκ)))
    · have : F p = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun v ⟨t, ht, _⟩ ↦ h ⟨t, ht⟩
      simp [this]
  have h3 : {v | v ∈ l} ⊆ ⋃ p ∈ Finset.range κ ×ˢ Finset.range (q + 1), F p := by
    intro v hv
    obtain ⟨e, n, m, t, h4, -, h5, h6, h7⟩ := (hl v).mp hv
    have he := (List.getElem?_eq_some_iff.mp h4).1
    exact Set.mem_biUnion (x := (e, m)) (Finset.mem_coe.mpr (Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr (by simp only; omega), Finset.mem_range.mpr (by simp only; omega)⟩))
      ⟨t, h6, h7⟩
  have h4 : ({v | v ∈ l} : Set ℕ).encard = l.length := by
    have : l.Nodup := List.nodup_range.filter _
    rw [← List.coe_toFinset, Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup this]
  have h5 : (l.length : ℕ∞) ≤ (κ * (q + 1) * width R q : ℕ) := by
    rw [← h4]
    refine (Set.encard_le_encard h3).trans ((Finset.set_encard_biUnion_le _ _).trans
      ((Finset.sum_le_sum hF).trans (le_of_eq ?_)))
    simp
  exact (Nat.cast_le.mp h5).trans (h2 q hq)

/-! ### Good submodels -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a : ℕ → Bool} {S : ℕ → Set ℕ}
  {d θ N : ZFSet.{u}}

/-- Arithmetical double sequences of small tests are almost avoided. -/
theorem free_of_good (hm : ArithModel V θ N) (hT : (valueTests V a S d).Mem N)
    (hG : GoodR (valueTests V a S d) rates N) {g : ℕ → ℕ → Test}
    (hg : Ar (reals N) fun p : (ℕ × ℕ) × Test ↦ g p.1.1 p.1.2 = p.2) {e : ℕ}
    (hs : ∀ i m, Small e m (g i m)) : ∃ k, ∀ i ≥ k, ∀ m ≥ i, ¬ Bad a S (g i m) := by
  have h𝒩 := hm.arithClosed
  obtain ⟨f, hf, hff, hfa⟩ := exists_double_mem hm hT.A (natSet_subset _)
    (a := fun i m ↦ encode (g i m)) (by
      obtain ⟨P, hP, h⟩ : ∃ P : (ℕ × ℕ) × Test → Prop, Ar (reals N) P ∧
        ∀ i m t, g i m = t ↔ P ((i, m), t) := ⟨_, hg, fun _ _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ ∃ t : Test, P (p.1, t) ∧ encode t = p.2 := by
        arith h𝒩 [hP]
      exact this.of_iff fun p ↦ by simp [← h]) fun i m ↦ mem_valueTests_A.mpr ⟨g i m, rfl⟩
  obtain ⟨k, hk⟩ := hG.avoid (rate e) (mem_rates.mpr ⟨e, rfl⟩) f hf hff fun i m ↦ by
    rw [hfa]
    exact mem_rate.mpr (hs i m)
  refine ⟨k, fun i hi m hm' h ↦ hk i hi m hm' ?_⟩
  rw [hfa]
  exact mem_valueTests_bad.mpr h

/-- **The point of a good submodel is random over its reals.** -/
theorem randomOver_of_good (hm : ArithModel V θ N) (hT : (valueTests V a S d).Mem N)
    (hG : GoodR (valueTests V a S d) rates N) : RandomOver (reals N) a := by
  intro E hE hw
  have h𝒩 := hm.arithClosed
  obtain ⟨b, hb, hbl, hbw, hbp⟩ := exists_pieces h𝒩 hE hw
  choose L hL using hbl
  have hLs (m : ℕ) : listSet (b m) = {s | s ∈ L m} := by
    ext s
    exact ⟨fun ⟨l, hl, hs⟩ ↦ encode_injective (hl.trans (hL m).symm) ▸ hs, fun h ↦ ⟨_, hL m, h⟩⟩
  obtain ⟨k, hk⟩ := free_of_good hm hT hG (g := fun _ m ↦ (L m, [])) (e := 0) (by
      obtain ⟨P, hP, h⟩ : ∃ P : ℕ × ℕ → Prop, Ar (reals N) P ∧ ∀ m c, b m = c ↔ P (m, c) :=
        ⟨_, hb, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun p : (ℕ × ℕ) × Test ↦ p.2.2 = [] ∧ P (p.1.2, encode p.2.1) := by
        arith h𝒩 [hP]
      refine this.of_iff fun ⟨p, l, l'⟩ ↦ ?_
      rw [← h, ← hL, encode_inj, Prod.mk.injEq]
      exact ⟨fun h ↦ ⟨h.2, h.1.symm⟩, fun h ↦ ⟨h.2.symm, h.1⟩⟩) fun i m ↦
    ⟨by have := hbw m; rwa [hLs] at this, by simp, fun q _ w ↦ by simp [fib]⟩
  refine hbp a ⟨k, fun m hm' ⟨s, hs, h⟩ ↦ hk k le_rfl m hm' (.inl ⟨s, ?_, h⟩)⟩
  rw [hLs] at hs
  exact hs

/-- **The sequence of sets of a good submodel catches admissible values.** -/
theorem catches_of_good (hm : ArithModel V θ N) (hT : (valueTests V a S d).Mem N)
    (hG : GoodR (valueTests V a S d) rates N) (e : ℕ) : Catches (reals N) a S (Adm e) := by
  intro g hg hv
  have hval {r m q : ℕ} {s : Str} {v : ℕ} (h : (q, s, v) ∈ (g r m).2) : q = m ∧ v < Num.P q := by
    obtain ⟨-, h1, h2⟩ := hv r m
    obtain rfl : q = m := h1 _ h
    refine ⟨rfl, ?_⟩
    have h3 : v ∈ fib (g r q) q s := ⟨s, h, List.prefix_rfl⟩
    rcases h2 s with h4 | ⟨l, h4, h5⟩
    · exact (Set.notMem_empty _ (h4 ▸ h3)).elim
    · exact h4.1 v (h5 v h3)
  obtain ⟨k, hk⟩ := free_of_good hm hT hG hg (e := e) fun r m ↦ by
    refine ⟨by simp [(hv r m).1, RandomGuess.weight], fun q s v h ↦ ⟨(hval h).1.ge, (hval h).2⟩,
      fun q hq w ↦ ?_⟩
    by_cases hqm : q = m
    · subst hqm
      rcases (hv r q).2.2 w with h4 | ⟨l, h4, h5⟩
      · simp [h4]
      · classical
        have h6 : fib (g r q) q w ⊆ (l.toFinset : Set ℕ) := fun v hv ↦ by simpa using h5 v hv
        refine (Set.encard_le_encard h6).trans ?_
        rw [Set.encard_coe_eq_coe_finsetCard]
        exact Nat.cast_le.mpr ((List.toFinset_card_le l).trans (narrowAt_iff.mp h4.2))
    · have : fib (g r m) q w = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun v ⟨s, hs, _⟩ ↦
        hqm (hval hs).1
      simp [this]
  refine ⟨k, fun r hr m hm' s v h1 h2 ↦ ?_⟩
  by_contra h3
  exact hk r hr m hm' (.inr ⟨m, s, v, h1, h2, h3⟩)

end TopologyByExample.Forcing.RandomKept
