/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Outputs
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Reading variable clopen names on a fixed sequence of coordinates

If one sequence covers all the coordinates in use, testing a clopen name is definable
uniformly in the name. The same holds for checking a condition through any given level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns Forcing.FSFrame Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d e z q : ZFSet.{u}}

/-- An index of the coordinate in a covering sequence, with default zero. -/
def whereAt (d e : ZFSet.{u}) (i : ℕ) : ℕ := least {j | place d j = place e i}

/-- Use the index of every coordinate of `e` in the sequence `d`. -/
def redirect (d e : ZFSet.{u}) (i : ℕ) := place d (whereAt d e i)

theorem redirect_eq (h : Set.range (place e) ⊆ Set.range (place d)) : redirect d e = place e := by
  funext i
  exact least_mem (S := {j | place d j = place e i}) (h (Set.mem_range_self i))

variable {t u : (ℕ → ZFSet.{u}) → ZFSet.{u}} {n : (ℕ → ZFSet.{u}) → ℕ}

theorem defTerm_place (ht : DefTerm V t) (hn : Term V n) :
    DefTerm V fun ρ ↦ place (t ρ) (n ρ) := ht.apply (defTerm_en hn)

theorem term_whereAt (hd : d ∈ V) (ht : DefTerm V t) (hn : Term V n) :
    Term V fun ρ ↦ whereAt d (t ρ) (n ρ) :=
  Term.least (.setOf (.eq' (defTerm_place (.const hd) (.ofDef (.var 0)))
    (defTerm_place ht.shift hn.shift)))

private def pullTrace (idx : ZFSet.{u} → ℕ → ℕ) (e : ZFSet.{u}) (n : ℕ) (s : Finset ℕ) :=
  (Finset.range n).filter fun i ↦ idx e i ∈ s

variable {idx : ZFSet.{u} → ℕ → ℕ}

private theorem term_pullTrace
    (hidx : ∀ {t i}, DefTerm V t → Term V i → Term V fun ρ ↦ idx (t ρ) (i ρ))
    (ht : DefTerm V t) (hn : Term V n)
    {s : (ℕ → ZFSet.{u}) → Finset ℕ} (hs : Term V s) :
    Term V fun ρ ↦ pullTrace idx (t ρ) (n ρ) (s ρ) := by
  refine .finset ?_
  simp only [pullTrace, Finset.mem_filter, Finset.mem_range]
  exact (Term.lt (.ofDef (.var 0)) hn.shift).and
    (Term.finMem (hidx ht.shift (.ofDef (.var 0))) hs.shift)

omit [TransitiveModel V] in
open scoped Classical in
private theorem evTerm_redirect {D : ℕ → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Finset ℕ → Prop}
    (hP : DefinablePred V (fun ρ ↦ P (fun i ↦ ρ (i + 2))
      (pullTrace idx (t fun i ↦ ρ (i + 2)) (n fun i ↦ ρ (i + 2)) (de (Finset ℕ) (ρ 1))))) :
    EvTerm V (cyl D) fun ρ ↦
      {x | P ρ (trace (cyl (D ∘ idx (t ρ))) (n ρ) x)} := by
  refine ⟨fun ρ X ↦ P ρ ((Finset.range (n ρ)).filter fun i ↦ idx (t ρ) i ∈ X),
    fun ρ _ s ↦ P ρ (pullTrace idx (t ρ) (n ρ) s), hP, fun ρ ↦ ?_, fun ρ ↦ ?_⟩
  · have h (i) (_ : i ∈ Finset.range (n ρ)) : ∀ᶠ m in atTop, idx (t ρ) i < m :=
      eventually_gt_atTop _
    filter_upwards [(eventually_all_finset _).mpr h] with m hm X
    refine iff_of_eq (congrArg (P ρ) (Finset.ext fun i ↦ ?_))
    rw [pullTrace, Finset.mem_filter, Finset.mem_filter, mem_cut]
    exact and_congr_right fun hi ↦ (and_iff_right (hm i hi)).symm
  · ext x
    refine iff_of_eq (congrArg (P ρ) (Finset.ext fun i ↦ ?_))
    rw [mem_trace, Finset.mem_filter, Finset.mem_range]
    rfl

/-- Definability of the clopen test, with both the injection and truth table varying. -/
theorem evTerm_indexed (D : ℕ → ZFSet.{u})
    (hidx : ∀ {t i}, DefTerm V t → Term V i → Term V fun ρ ↦ idx (t ρ) (i ρ))
    (ht : DefTerm V t) (hu : DefTerm V u) (hn : Term V n) :
    EvTerm V (cyl D) (fun ρ ↦ events (D ∘ idx (t ρ)) (u ρ) (n ρ)) := by
  let s := fun ρ ↦ readFun Test (u ρ) (n ρ)
  have hs : Term V s := term_readFun Test hu hn
  exact evTerm_redirect (n := fun ρ ↦ (s ρ).1) (t := t)
    (P := fun ρ v ↦ Coded.enc v ∈ (s ρ).2)
    (Term.finMem (term_pullTrace hidx ht.shift.shift hs.shift.shift.fst
      (.ofDef (.var 1))).enc hs.shift.shift.snd)

theorem evTerm_events (hd : d ∈ V) (ht : DefTerm V t) (hu : DefTerm V u) (hn : Term V n) :
    EvTerm V (cyl (place d)) (fun ρ ↦ events (redirect d (t ρ)) (u ρ) (n ρ)) :=
  evTerm_indexed (idx := whereAt d) (place d) (term_whereAt hd) ht hu hn

/-- A finite binary word in a given set, specified by length and places of its ones. -/
def TestWord (T : ZFSet.{u}) (n : ℕ) (v : Finset ℕ) : Prop :=
  ∃ t ∈ T, de ℕ (dom t) = n ∧ headPositions t = v

private theorem testWord_iff {T : ZFSet.{u}} (hT : T ⊆ rndBinSeqs)
    (a : ℕ → ZFSet.{u}) (x : ZFSet.{u} → Bool) (n : ℕ) :
    TestWord T n (trace (cyl a) n x) ↔ word (fun i ↦ x (a i)) n ∈ T := by
  have he (m : ℕ) : de ℕ (zfNat.{u} m) = m := nt_zfNat m
  constructor
  · rintro ⟨t, ht, hl, hv⟩
    obtain ⟨y, m, rfl⟩ := exists_word (hT ht)
    rw [dom_word, he] at hl
    subst m
    have hh : word.{u} y n = word (fun i ↦ x (a i)) n := by
      refine word_eq_iff.mpr fun i hi ↦ ?_
      have h : i ∈ headPositions (word.{u} y n) ↔ y i = true := by
        classical
        rw [headPositions, dom_word, he, Finset.mem_filter, Finset.mem_range,
          and_iff_right hi, pair_mem_word]
        constructor
        · rintro ⟨j, -, hij, hb⟩
          obtain rfl := zfNat_injective hij
          exact (bit_injective (show bit.{u} true = bit (y i) from hb)).symm
        · exact fun hh ↦ ⟨i, hi, rfl, by rw [hh]; rfl⟩
      rw [hv, mem_trace, and_iff_right hi] at h
      exact Bool.eq_iff_iff.mpr h.symm
    rwa [hh] at ht
  · exact fun h ↦ ⟨_, h, by rw [dom_word, he], headPositions_word _ _ _⟩

/-- The test on a single level of the tree of a condition, read via `d`. -/
def passed (d q : ZFSet.{u}) (n : ℕ) : Set (ZFSet.{u} → Bool) :=
  {x | TestWord (pairSnd q) n (trace (cyl (redirect d (pairFst q))) n x)}

theorem evTerm_passed (hd : d ∈ V) (ht : DefTerm V t) (hn : Term V n) :
    EvTerm V (cyl (place d)) (fun ρ ↦ passed d (t ρ) (n ρ)) := by
  refine evTerm_redirect (D := place d) (idx := whereAt d)
    (t := fun ρ ↦ pairFst (t ρ)) (n := n)
    (P := fun ρ ↦ TestWord (pairSnd (t ρ)) (n ρ)) ?_
  have hs := term_pullTrace (idx := whereAt d) (term_whereAt hd)
    (defTerm_fst ht.shift.shift) hn.shift.shift (.ofDef (.var 1))
  exact .bex' (defTerm_snd ht.shift.shift)
    (.and (Term.eq (.ofDef (DefTerm.var 0).dom) hn.shift.shift.shift)
      ((term_headPositions (.var 0)).eq hs.shift))

theorem mem_randomSet_iff_passed {κ : ZFSet.{u}} (hκ : κ ∈ V) (hω : ZFSet.omega ⊆ κ)
    (hq : q ∈ (randomPoset V κ hκ hω).P)
    (hd : Set.range (place (pairFst q)) ⊆ Set.range (place d)) (x : ZFSet.{u} → Bool) :
    x ∈ randomSet q ↔ ∀ n, x ∈ passed d q n := by
  obtain ⟨e, -, T, hT, rfl, -⟩ := (mem_randomPoset_P hκ hω).mp hq
  simp only [pairFst_pair] at hd
  simp only [randomSet_pair, branches, Set.mem_ofPred_eq, passed, pairFst_pair, pairSnd_pair,
    redirect_eq hd, testWord_iff ((mem_powersetIn rndBinSeqs_mem).mp hT).2]
  rfl

end TopologyByExample.RandomAutomorphisms
