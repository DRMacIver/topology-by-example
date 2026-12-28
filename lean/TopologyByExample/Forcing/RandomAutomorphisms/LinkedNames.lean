/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.NaturalNames
public import TopologyByExample.Forcing.RandomAutomorphisms.LinkedIteration

/-!
# Approximating a name in a σ-linked extension

Let a relation, depending on the argument, say when two natural numbers are close.
For a function in a σ-linked extension we find a countable family of ground model
functions. Whenever a ground model test succeeds eventually on the given function,
one member of the family eventually comes close to a successful value at each argument
where all successful values are close.

We choose one function per linked set. At each argument, if possible, choose a value
such that some member of the linked set puts the name close to that value.
The same argument allows prescribing one row of a Cohen real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller IndependentSplitting Filter

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {P R Y c : ZFSet.{u}} {H : Set ZFSet.{u}} {L : Set (ℕ × ℕ × ℕ)}


/-- Each condition leaves all but finitely many rows free. A pair of compatible
conditions leaving a row free can be extended to prescribe any admissible value there. -/
structure Rows (U : Set ZFSet.{u}) [TransitiveModel U] (P R : ZFSet.{u})
    (H : Set ZFSet.{u}) (x : ℕ → Finset ℕ) (A : Set (Finset ℕ)) where
  /-- The row is available for a common extension to prescribe its value. -/
  free : ZFSet.{u} → ℕ → Prop
  def_free : ∀ {p j}, DefTerm U p → Term U j → DefinablePred U fun ρ ↦ free (p ρ) (j ρ)
  free_late : ∀ p ∈ P, ∀ᶠ j in atTop, free p j
  /-- The condition prescribes the indicated finite set as the value of the row. -/
  sets : ZFSet.{u} → ℕ → Finset ℕ → Prop
  def_sets : ∀ {p j b}, DefTerm U p → Term U j → Term U b →
    DefinablePred U fun ρ ↦ sets (p ρ) (j ρ) (b ρ)
  agrees : ∀ p ∈ H, ∀ j b, sets p j b → x j = b
  mono : ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair q p ∈ R → ∀ j b, sets p j b → sets q j b
  extend : ∀ p ∈ P, ∀ q ∈ P, (∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R) →
    ∀ j, free p j → free q j → ∀ b ∈ A, ∃ r ∈ P,
      ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R ∧ sets r j b

/-- The trivial case, where there is just one admissible value. -/
def Rows.trivial (U : Set ZFSet.{u}) [TransitiveModel U] (P R : ZFSet.{u})
    (H : Set ZFSet.{u}) : Rows U P R H (fun _ ↦ ∅) {∅} where
  free _ _ := True
  def_free _ _ := by zfdef
  free_late _ _ := Eventually.of_forall fun _ ↦ True.intro
  sets _ _ b := ∅ = b
  def_sets _ _ hb := Term.eq (.const ∅) hb
  agrees _ _ _ _ h := h
  mono _ _ _ _ _ _ _ h := h
  extend p hp q hq h j _ _ b hb := by
    obtain ⟨r, hr, hrp, hrq⟩ := h
    exact ⟨r, hr, hrp, hrq, (Set.mem_singleton_iff.mp hb).symm⟩

variable {x : ℕ → Finset ℕ} {A : Set (Finset ℕ)}

private def candidates (S : Rows U P R H x A) (Y c : ZFSet.{u}) (L : Set (ℕ × ℕ × ℕ))
    (i n j : ℕ) (b : Finset ℕ) : Set ℕ :=
  {w | ∃ p ∈ P, ZFSet.pair (zfNat n) p ∈ c ∧ S.free p j ∧
    ∀ q ∈ P, ZFSet.pair q p ∈ R → S.sets q j b →
      ∀ v, Decides Y q (i, j) v → (j, v, w) ∈ L}

private theorem term_candidates (S : Rows U P R H x A) (hP : P ∈ U) (hR : R ∈ U)
    (hY : Y ∈ U) (hc : c ∈ U) (hL : Real U L)
    {i n j : (ℕ → ZFSet.{u}) → ℕ} {b : (ℕ → ZFSet.{u}) → Finset ℕ}
    (hi : Term U i) (hn : Term U n) (hj : Term U j) (hb : Term U b) :
    STerm U fun ρ ↦ candidates S Y c L (i ρ) (n ρ) (j ρ) (b ρ) := by
  refine .setOf (.bex' (.const hP) (.and
    (.mem' ((defTerm_en hn.shift.shift).pair (.var 0)) (.const hc)) (.and
      (S.def_free (.var 0) hj.shift.shift) (.ball' (.const hP) (.imp (by zfdef) (.imp
        (S.def_sets (.var 0) hj.shift.shift.shift hb.shift.shift.shift)
        (all_coded (.imp ?_ ?_))))))))
  · exact definable_decides hY (.var 1) (hi.prodMk hj).shift.shift.shift.shift (.ofDef (.var 0))
  · exact Term.mem (hj.shift.shift.shift.shift.prodMk
      (Term.prodMk (.ofDef (.var 0)) (.ofDef (.var 3)))) (.const hL)

/-- A countable family approximating a sequence of functions for every ground model
test with small sets of successful values, allowing the value of a row to be prescribed. -/
theorem exists_linked_family (hX : IsGenExt U V P R H) (hc : c ∈ U) (hLk : IsLinked P R c)
    (S : Rows U P R H x A) {u : ℕ × ℕ → ℕ} (hu : Real V {p : (ℕ × ℕ) × ℕ | p.2 = u p.1})
    (hL : Real U L) :
    ∃ f : (ℕ × ℕ) × ℕ × Finset ℕ → ℕ,
      Real U {p : ((ℕ × ℕ) × ℕ × Finset ℕ) × ℕ | p.2 = f p.1} ∧
      ∀ i b, RealFun U b → (∀ j, b j ∈ A) →
        ∀ T : Set (ℕ × ℕ), Real U T → (∀ᶠ j in atTop, x j = b j → (j, u (i, j)) ∈ T) →
        ∃ n, ∀ᶠ j in atTop, (∀ v w, (j, v) ∈ T → (j, w) ∈ T → (j, v, w) ∈ L) →
          ∃ v, (j, v) ∈ T ∧ (j, v, f ((i, n), j, b j)) ∈ L := by
  obtain ⟨Y, hY, hT, p₀, hp₀, hd⟩ := exists_table_dense hX hu
  let f (p : (ℕ × ℕ) × ℕ × Finset ℕ) := least (candidates S Y c L p.1.1 p.1.2 p.2.1 p.2.2)
  have hf : Real U {p : ((ℕ × ℕ) × ℕ × Finset ℕ) × ℕ | p.2 = f p.1} := by
    have hp : Term U (fun ρ ↦ de (((ℕ × ℕ) × ℕ × Finset ℕ) × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hp.snd.eq (Term.least (term_candidates S hX.P_mem hX.R_mem
      hY hc hL hp.fst.fst.fst hp.fst.fst.snd hp.fst.snd.fst hp.fst.snd.snd))))
  refine ⟨f, hf, ?_⟩
  intro i b hb hbA T hTest hs
  obtain ⟨m, hm⟩ := eventually_atTop.mp hs
  let B (q : ZFSet.{u}) (a : ℕ × ℕ) (v : ℕ) :=
    a.1 = i → m ≤ a.2 → S.sets q a.2 (b a.2) → (a.2, v) ∈ T
  have hB : DefinablePred U fun ρ ↦ B (ρ 2) (de (ℕ × ℕ) (ρ 1)) (de ℕ (ρ 0)) := by
    have ha : Term U (fun ρ ↦ de (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
    exact .imp (ha.fst.eq (.const i)) (.imp (Term.le (.const m) ha.snd)
      (.imp (S.def_sets (.var 2) ha.snd (Term.app hb ha.snd))
        (Term.mem (ha.snd.prodMk (.ofDef (.var 0))) (.const hTest))))
  have hpass : ∀ q ∈ H, ∀ a, B q a (u a) := by
    rintro q hq ⟨k, j⟩ (rfl : k = i) hj hset
    exact hm j hj (S.agrees q hq j _ hset)
  obtain ⟨p, hp, hpp₀, hpB⟩ := exists_below_passing hX hY hT hB hpass hp₀
  have hpP := hX.subset p hp
  obtain ⟨l, hl, hlp⟩ := hLk.1 p hpP
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  refine ⟨n, ?_⟩
  filter_upwards [eventually_ge_atTop m, S.free_late p hpP] with j hj hfree hsmall
  have haux (r : ZFSet.{u}) (hr : r ∈ P) (hnr : ZFSet.pair (zfNat n) r ∈ c)
      (hfr : S.free r j) :
      ∃ t ∈ P, ZFSet.pair t r ∈ R ∧ S.sets t j (b j) ∧
        ∃ v, Decides Y t (i, j) v ∧ (j, v) ∈ T := by
    obtain ⟨q, hq, hqp, hqr, hset⟩ := S.extend p hpP r hr (hLk.2 _ hl p hpP r hr hlp hnr)
      j hfree hfr _ (hbA j)
    obtain ⟨t, ht, htq, v, hv⟩ :=
      hd q hq (hX.le_trans q hq p hpP p₀ (hX.subset p₀ hp₀) hqp hpp₀) (i, j)
    have hset' := S.mono q hq t ht htq _ _ hset
    exact ⟨t, ht, hX.le_trans t ht q hq r hr htq hqr, hset', v, hv,
      hpB t ht (hX.le_trans t ht q hq p hpP htq hqp) (i, j) v hv rfl hj hset'⟩
  obtain ⟨-, -, -, -, w, -, hw⟩ := haux p hpP hlp hfree
  have hwC : w ∈ candidates S Y c L i n j (b j) := ⟨p, hpP, hlp, hfree,
    fun q hq hqp hset v hv ↦ hsmall v w (hpB q hq hqp (i, j) v hv rfl hj hset) hw⟩
  obtain ⟨r, hr, hnr, hfr, hrL⟩ := least_mem (S := candidates S Y c L i n j (b j)) ⟨w, hwC⟩
  obtain ⟨t, ht, htr, hset, v, hv, hvT⟩ := haux r hr hnr hfr
  exact ⟨v, hvT, hrL t ht htr hset v hv⟩

end TopologyByExample.RandomAutomorphisms
