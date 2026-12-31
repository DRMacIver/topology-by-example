/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.GroundMap
import TopologyByExample.Forcing.RandomAutomorphisms.Spare
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Definability of bad blocks

For a proposed family of liftings, the inequality which makes a block bad is definable
in the model, uniformly in its input sequence. The fixed data are put on one sequence of
coordinates and all other coordinates of the image are moved to a single spare block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.FSFrame MeasureTheory Filter Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ a F r d : ZFSet.{u}}
  {J : ℕ → Finset ℕ} {l : ℕ → ℕ}

open scoped Classical in
/-- The truth table on digit `k` prescribed by the real `r`. -/
def levTest (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (r : ZFSet.{u}) (k : ℕ) : Test :=
  (l k, (codes (l k)).filter fun u ↦
    ∃ j, k ∈ J j ∧ Nat.pair k u ∈ readFun (Finset ℕ) r j)

/-- A code for the input sequence of a block lifting. -/
def levCode (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (r : ZFSet.{u}) := writeFun.{u} (levTest J l r)

theorem events_levCode (a : ZFSet.{u}) (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (r : ZFSet.{u}) :
    events (place a) (levCode J l r) = lev (cyl (place a)) J l (readFun (Finset ℕ) r) := by
  ext k x
  classical
  simp only [events, levCode, read_write, combo, levTest, Set.mem_ofPred_eq, Finset.mem_filter,
    trace_mem_codes, true_and, lev]

theorem defTerm_levCode (hJ : RealFun V J) (hl : RealFun V l)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ levCode J l (t ρ) := by
  classical
  refine defTerm_writeFun ?_
  intro k hk
  refine (Term.app hl hk).prodMk (.finset ?_)
  simp only [Finset.mem_filter]
  have hm (i : ℕ) : Term V fun ρ ↦ de ℕ (ρ i) := .ofDef (.var i)
  exact (Term.finMem (hm 0) (Term.codes (Term.app hl hk.shift))).and
    (ex_coded (.and (Term.finMem hk.shift.shift (Term.app hJ (hm 0)))
      (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk hk.shift.shift (hm 1)))
        (term_readFun _ ht.shift.shift.shift (hm 0)))))

theorem levCode_mem (hJ : RealFun V J) (hl : RealFun V l) (hr : r ∈ V) :
    levCode J l r ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr
    ⟨(defTerm_levCode hJ hl (.const hr)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem V, st_subset _⟩

theorem GroundMap.transform_lev (h : GroundMap V κ a F) (hJ : RealFun V J) (hl : RealFun V l)
    (hr : r ∈ V) :
    transform V a F (lev (cyl (place a)) J l (readFun (Finset ℕ) r)) =
      seqOf (apply F (levCode J l r)) := by
  rw [← events_levCode, h.transform_events (levCode_mem hJ hl hr)]

/-- The indices of a countable family of proposed liftings. -/
abbrev TestIndex := ℕ × ℕ × Finset ℕ × ℕ

/-- The block has error greater than `2 / q`. -/
def BadBlock (μ : Measure (ZFSet.{u} → Bool)) (J : ℕ → Finset ℕ) (l : ℕ → ℕ)
    (F : ZFSet.{u}) (D : TestIndex → Set (ZFSet.{u} → Bool)) (q i : ℕ) (r : ZFSet.{u}) (j : ℕ) :
    Prop :=
  2 < q * μ.real (differ (J j) (fun k ↦ D (i, j, readFun (Finset ℕ) r j, k))
    (seqOf (apply F (levCode J l r))))

variable {D : TestIndex → Set (ZFSet.{u} → Bool)} {K : Set (ZFSet.{u} → Bool)}

private theorem family_gen {Y : ℕ → Set (ZFSet.{u} → Bool)}
    (hD : (fun n ↦ D (Coded.dec n)) ∈ gen V Y)
    {p : (ℕ → ZFSet.{u}) → TestIndex} (hp : Term V p) :
    EvTerm V Y (fun ρ ↦ D (p ρ)) :=
  (evTerm_of_gen hD hp.enc).congr fun ρ ↦ by rw [Coded.dec_enc]

/-- The bad block test is definable with a variable real parameter. -/
theorem GroundMap.definable_badBlock (h : GroundMap V κ a F)
    (hc : {ξ | ξ ∈ κ}.Countable) (hκ : κ ∈ V) (hκc : IsCardinalIn V κ)
    (hw : ZFSet.omega ∈ κ) (hω : ZFSet.omega ⊆ κ)
    (hK : ClosedIn V κ K) (hpos : coinMeasure K ≠ 0)
    (hJ : RealFun V J) (hl : RealFun V l)
    (hD : (clopenEvents hκ hω hK hpos).Fam D) (q : ℕ)
    {i j : (ℕ → ZFSet.{u}) → ℕ} {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hi : Term V i) (ht : DefTerm V t) (hj : Term V j) :
    DefinablePred V fun ρ ↦ BadBlock (ProbabilityTheory.cond coinMeasure K) J l F D q
      (i ρ) (t ρ) (j ρ) := by
  let E := clopenEvents hκ hω hK hpos
  obtain ⟨v, hv, hDv⟩ := show (fun n ↦ D (Coded.dec n)) ∈ clopenSeqs V κ from hD
  obtain ⟨w, hw', B, hB, hKB⟩ := hK
  obtain ⟨d', hd', hvd, hwd⟩ := hv.exists_cover hκ hω hw'
  have hDd := gen_trans (hv.cyl_mem_gen hκ hd' hvd) hDv
  have hBd := gen_trans (hw'.cyl_mem_gen hκ hd' hwd) hB
  obtain ⟨d, hd, hdi, heq⟩ := hd'
  obtain rfl : d' = place d := funext heq
  have hcoord : Coord V κ (place d) := ⟨_, hd, hdi, fun _ ↦ rfl⟩
  obtain ⟨b, hb, hbf⟩ := exists_coord_notMem (μ := ZFSet.omega) omega_mem
    isCardinalIn_omega (fun _ h ↦ h) hκ hκc hw
    ⟨ran_mem hd, isCountableIn_ran_of_isFunc_omega hd hdi.1⟩
  have hdb (i j) : place d i ≠ b j := fun he ↦
    hbf j ((mem_range_place hdi).mp ⟨i, he⟩)
  let e := interleave (place d) b
  have he : Coord V κ e := hcoord.interleave hκ hb hdb
  have hE : cyl e ∈ E.seqs := ⟨e, he, self_mem_gen⟩
  have hDe := gen_trans (hcoord.cyl_mem_gen hκ he (by
    rw [show e = interleave (place d) b from rfl, range_interleave]
    exact subset_union_left)) hDd
  let A (ρ : ℕ → ZFSet.{u}) (k : ℕ) := D (i ρ, j ρ, readFun (Finset ℕ) (t ρ) (j ρ), k)
  let z (ρ : ℕ → ZFSet.{u}) := apply F (levCode J l (t ρ))
  have hz : DefTerm V z := (DefTerm.const h.mem).apply (defTerm_levCode hJ hl ht)
  have hA : EvTerm V (cyl e) (fun ρ ↦ A (fun n ↦ ρ (n + 1)) (de ℕ (ρ 0))) :=
    family_gen hDe (hi.shift.prodMk (hj.shift.prodMk
      ((term_readFun _ ht.shift hj.shift).prodMk (.ofDef (.var 0)))))
  have htest : EvTerm V (cyl e) (fun ρ ↦ differ (J (j ρ)) (A ρ) (spare d b (z ρ))) :=
    EvTerm.exists_mem (A := fun k ρ ↦ {x | x ∈ A ρ k ↔ x ∈ spare d b (z ρ) k}ᶜ)
      (Term.app hJ hj) (hA.iff (evTerm_spare hd hz.shift (.ofDef (.var 0)))).compl
  refine (E.lt_measure hE htest (.const 2) (.const q)).of_iff fun ρ hρ ↦ ?_
  have ha : A ρ ∈ gen V (cyl (place d)) := gen_of_evTerm (family_gen hDd
    ((Term.const _).prodMk ((Term.const _).prodMk ((Term.const _).prodMk (.ofDef (.var 0))))))
  have hs := apply_mem_codomain h.func (levCode_mem hJ hl (ht.mem _ hρ))
  unfold BadBlock
  rw [measure_differ_spare hc hκ hdi hb hdb ha hBd hKB hs]
  norm_num [z]

/-- Sequences witnessing failure of lifting, as well as their infinite sets of bad
blocks, can be chosen simultaneously in the model. -/
theorem GroundMap.selects (h : GroundMap V κ a F)
    (hc : {ξ | ξ ∈ κ}.Countable) (hκ : κ ∈ V) (hκc : IsCardinalIn V κ)
    (hw : ZFSet.omega ∈ κ) (hω : ZFSet.omega ⊆ κ)
    (hK : ClosedIn V κ K) (hpos : coinMeasure K ≠ 0)
    (hJ : RealFun V J) (hl : RealFun V l) (q : ℕ) :
    Selects (clopenEvents hκ hω hK hpos) J
      (fun b ↦ transform V a F (lev (cyl (place a)) J l b)) q := by
  intro D hD hbad
  let μ := ProbabilityTheory.cond coinMeasure K
  let R (i r : ZFSet.{u}) := ∀ n : ℕ, ∃ j ≥ n, BadBlock μ J l F D q (de ℕ i) r j
  have hR : Definable2 V R := all_coded (ex_coded (.and
    (Term.le (.ofDef (.var 1)) (.ofDef (.var 0)))
    (h.definable_badBlock hc hκ hκc hw hω hK hpos hJ hl hD q
      (.ofDef (.var 2)) (.var 3) (.ofDef (.var 0)))))
  obtain ⟨S, hs, hsf, hv⟩ := exists_selector_of_definable omega_mem (powersetIn_mem omega_mem)
    hR fun i _ ↦ by
      obtain ⟨b, hb, hfr⟩ := hbad (de ℕ i)
      refine ⟨_, writeFun_mem hb, fun n ↦ ?_⟩
      obtain ⟨j, hj, he⟩ := frequently_atTop.mp hfr n
      refine ⟨j, hj, ?_⟩
      unfold BadBlock
      rw [← h.transform_lev hJ hl (show writeFun b ∈ V from hb), read_write]
      exact he
  let B (p : ℕ × ℕ) := readFun (Finset ℕ) (place S p.1) p.2
  let T := {p : ℕ × ℕ | BadBlock μ J l F D q p.1 (place S p.1) p.2}
  refine ⟨B, T, ?_, ?_, fun i ↦ frequently_atTop.mpr ?_, fun i j hij ↦ ?_⟩
  · have hp : Term V fun ρ ↦ de ((ℕ × ℕ) × Finset ℕ) (ρ 0) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq
      (term_readFun _ (defTerm_place (.const hs) hp.fst.fst) hp.fst.snd)))
  · have hp : Term V fun ρ ↦ de (ℕ × ℕ) (ρ 0) := .ofDef (.var 0)
    exact STerm.real (.setOf (h.definable_badBlock hc hκ hκc hw hω hK hpos hJ hl hD q
      hp.fst (defTerm_place (.const hs) hp.fst) hp.snd))
  · have h := hv _ (zfNat_mem_omega i)
    unfold R at h
    rw [show de ℕ (zfNat.{u} i) = i from nt_zfNat i] at h
    exact h
  · have hr : place S i ∈ V := ((mem_powersetIn omega_mem).mp
      (apply_mem_codomain hsf (zfNat_mem_omega i))).1
    change BadBlock μ J l F D q i (place S i) j at hij
    unfold BadBlock at hij
    rw [← h.transform_lev hJ hl hr] at hij
    exact hij

end TopologyByExample.RandomAutomorphisms
