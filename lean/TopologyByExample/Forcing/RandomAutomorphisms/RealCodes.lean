/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.ClopenEvents
public import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.RandomAutomorphisms.Reading
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Real codes for sequences of clopen events

A real codes a sequence of finite truth tables. Together with one sequence of coordinates
it gives a sequence of events. We relate this coding to the level codes of random forcing,
and provide definability lemmas allowing the real to vary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns

variable {N : Set ZFSet.{u}} [TransitiveModel N] {α : Type} [Coded α]

/-- The set coding a function on the natural numbers. -/
def writeFun (f : ℕ → α) : ZFSet.{u} := st {p : ℕ × α | p.2 = f p.1}

/-- Read a function from a real, with a default for missing values. -/
def readFun (α : Type) [Coded α] (r : ZFSet.{u}) (n : ℕ) : α :=
  least {a | (n, a) ∈ rd (ℕ × α) r}

theorem read_write (f : ℕ → α) : readFun α (writeFun.{u} f) = f := by
  funext n
  simp only [readFun, writeFun, rd_st, Set.mem_ofPred_eq]
  exact least_mem (S := {a | a = f n}) ⟨_, rfl⟩

theorem writeFun_mem {f : ℕ → α} (hf : RealFun N f) : writeFun f ∈ powersetIn N ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hf, st_subset _⟩

theorem defTerm_en {f : (ℕ → ZFSet.{u}) → α} (hf : Term N f) :
    DefTerm N fun ρ ↦ en (f ρ) := by
  refine ⟨fun _ _ ↦ trans omega_mem (en_mem_omega _),
    ((DefinablePred.mem' (.var 0) (.const omega_mem)).and hf).of_iff fun ρ _ ↦ ?_⟩
  constructor
  · rintro ⟨h, he⟩
    rw [← he, en_de h]
  · intro h
    exact ⟨h ▸ en_mem_omega _, by rw [h, de_en]⟩

theorem defTerm_st {T : (ℕ → ZFSet.{u}) → Set α} (hT : STerm N T) :
    DefTerm N fun ρ ↦ st (T ρ) :=
  .sep (.const omega_mem) hT

theorem defTerm_writeFun {f : (ℕ → ZFSet.{u}) → ℕ → α}
    (hf : ∀ {n : (ℕ → ZFSet.{u}) → ℕ}, Term N n →
      Term N (fun ρ ↦ f (fun i ↦ ρ (i + 1)) (n ρ))) :
    DefTerm N fun ρ ↦ writeFun (f ρ) := by
  have hp : Term N (fun ρ ↦ de (ℕ × α) (ρ 0)) := .ofDef (.var 0)
  exact defTerm_st (.setOf (hp.snd.eq (hf hp.fst)))

theorem term_readFun {r : (ℕ → ZFSet.{u}) → ZFSet.{u}} {n : (ℕ → ZFSet.{u}) → ℕ}
    (α : Type) [Coded α] (hr : DefTerm N r) (hn : Term N n) :
    Term N fun ρ ↦ readFun α (r ρ) (n ρ) :=
  Term.least (.setOf (Term.mem (hn.shift.prodMk (.ofDef (.var 0))) (.ofDef hr.shift)))

theorem realFun_readFun (α : Type) [Coded α] {r : ZFSet.{u}} (hr : r ∈ N) :
    RealFun N (readFun α r) := by
  have hp : Term N (fun ρ ↦ de (ℕ × α) (ρ 0)) := .ofDef (.var 0)
  exact STerm.real (.setOf (hp.snd.eq (term_readFun α (.const hr) hp.fst)))

/-- A length and the codes of the accepted subsets of the initial segment of that length. -/
abbrev Test := ℕ × Finset ℕ

/-- The events given by a sequence of finite truth tables. -/
def events (a : ℕ → ZFSet.{u}) (r : ZFSet.{u}) (n : ℕ) : Set (ZFSet.{u} → Bool) :=
  combo (cyl a) (readFun Test r n)

theorem events_mem_gen {r : ZFSet.{u}} (hr : r ∈ N) (a : ℕ → ZFSet.{u}) :
    events a r ∈ gen N (cyl a) :=
  combo_mem_gen self_mem_gen (realFun_readFun Test hr)

theorem exists_events {a : ℕ → ZFSet.{u}} {A : ℕ → Set (ZFSet.{u} → Bool)}
    (h : A ∈ gen N (cyl a)) :
    ∃ r ∈ powersetIn N ZFSet.omega, A = events a r := by
  obtain ⟨t, ht, rfl⟩ := h
  exact ⟨_, writeFun_mem ht, by funext n; rw [events, read_write]⟩

/-- Every level code gives a sequence of truth tables. -/
theorem exists_events_value {c : ZFSet.{u}} (hcM : c ∈ N) (hc : IsLevelCode c) :
    ∃ r ∈ powersetIn N ZFSet.omega, ∀ (a : ℕ → ZFSet.{u}) x n,
      x ∈ events a r n ↔ n ∈ value c (fun i ↦ x (a i)) := by
  classical
  obtain ⟨l, K, hl, hK, hv⟩ := exists_code hcM hc
  let t : ℕ → Test := fun n ↦ (l n, (codes (l n)).filter fun m ↦ Coded.dec m ∈ K n)
  have ht : RealFun N t := by
    have hp : Term N (fun ρ ↦ de (ℕ × Test) (ρ 0)) := .ofDef (.var 0)
    refine STerm.real (.setOf (hp.snd.eq ((Term.app hl hp.fst).prodMk (.finset ?_))))
    simp only [Finset.mem_filter]
    have hi : Term N (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
    exact (Term.finMem hi (Term.codes (Term.app hl hp.shift.fst))).and
      ((Term.mem (hp.shift.fst.prodMk (Term.dec hi)) (.const hK)).of_iff fun _ _ ↦ Iff.rfl)
  refine ⟨_, writeFun_mem ht, fun a x n ↦ ?_⟩
  rw [events, read_write, combo, Set.mem_ofPred_eq, hv]
  have he : (Finset.range (l n)).filter (fun i ↦ x (a i) = true) =
      trace (cyl a) (l n) x := by
    ext i
    rw [Finset.mem_filter, Finset.mem_range, mem_trace]
    rfl
  rw [he]
  simp only [t, Finset.mem_filter, and_iff_right (trace_mem_codes _ _ _), Coded.dec_enc]

open scoped Classical in
/-- The places of the ones of a finite binary word. -/
def headPositions (t : ZFSet.{u}) : Finset ℕ :=
  (Finset.range (de ℕ (dom t))).filter fun i ↦ ZFSet.pair (zfNat i) (zfNat 1) ∈ t

theorem term_headPositions {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) :
    Term N (fun ρ ↦ headPositions (t ρ)) := by
  refine .finset ?_
  simp only [headPositions, Finset.mem_filter, Finset.mem_range]
  have hi : Term N (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  exact (Term.lt hi (.ofDef ht.shift.dom)).and
    (.mem' ((defTerm_en hi).pair (.const (trans omega_mem (zfNat_mem_omega 1)))) ht.shift)

theorem headPositions_word (a : ℕ → ZFSet.{u}) (x : ZFSet.{u} → Bool) (l : ℕ) :
    headPositions (word.{u} (fun i ↦ x (a i)) l) = trace (cyl a) l x := by
  classical
  ext i
  rw [headPositions, dom_word, show de ℕ (zfNat.{u} l) = l from nt_zfNat l, Finset.mem_filter,
    Finset.mem_range, mem_trace]
  refine and_congr_right fun hi ↦ ?_
  constructor
  · intro h
    obtain ⟨j, -, hij, hb⟩ := pair_mem_word.mp h
    obtain rfl := zfNat_injective hij
    exact (bit_injective (show bit.{u} true = bit (x (a i)) from hb)).symm
  · exact fun h ↦ pair_mem_word.mpr ⟨i, hi, rfl, by rw [show x (a i) = true from h]; rfl⟩

/-- A level code for the sequence of finite truth tables. -/
def level (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ t ∈ rndBinSeqs,
    z = ZFSet.pair n t ∧ de ℕ (dom t) = (readFun Test r (de ℕ n)).1 ∧
      Coded.enc (headPositions t) ∈ (readFun Test r (de ℕ n)).2) (ZFSet.prod ZFSet.omega rndBinSeqs)

theorem defTerm_level {r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hr : DefTerm N r) :
    DefTerm N (fun ρ ↦ level (r ρ)) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hn := term_readFun Test hr.shift.shift.shift (.ofDef (.var 1))
  refine .sep (.const (prod_mem hw hB)) (.bex' (.const hw) (.bex' (.const hB) (.and ?_ ?_)))
  · zfdef
  · exact (Term.eq (.ofDef (DefTerm.var 0).dom) hn.fst).and
      (Term.finMem (term_headPositions (.var 0)).enc hn.snd)

theorem level_mem {r : ZFSet.{u}} (hr : r ∈ N) : level r ∈ N :=
  (defTerm_level (.const hr)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem N

theorem value_level (r : ZFSet.{u}) (a : ℕ → ZFSet.{u}) (x : ZFSet.{u} → Bool) :
    value (level r) (fun i ↦ x (a i)) = {n | x ∈ events a r n} := by
  ext n
  have hv (l : ℕ) :
      ZFSet.pair (zfNat n) (word (fun i ↦ x (a i)) l) ∈ level r ↔
        l = (readFun Test r n).1 ∧ Coded.enc (trace (cyl a) l x) ∈ (readFun Test r n).2 := by
    rw [level, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, word_mem _ _⟩)]
    have he (i : ℕ) : de ℕ (zfNat.{u} i) = i := nt_zfNat i
    constructor
    · rintro ⟨n', -, t, -, heq, hl, ht⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [dom_word, he, he] at hl
      rw [headPositions_word, he] at ht
      exact ⟨hl, ht⟩
    · rintro ⟨hl, ht⟩
      exact ⟨_, zfNat_mem_omega _, _, word_mem _ _, rfl, by rw [dom_word, he, he, hl],
        by rw [headPositions_word, he]; exact ht⟩
  simp only [value, Set.mem_ofPred_eq, hv, exists_eq_left, events, combo]

end TopologyByExample.RandomAutomorphisms
