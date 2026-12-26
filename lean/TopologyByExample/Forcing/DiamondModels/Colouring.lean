/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.DiamondModels.SamePart
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.DiamondModels.Flip

/-!
# The colouring given by the coordinates of a generic filter

A relation `Sh` of the ground model says which value a finite sequence shows at a number. A filter
of trees gives a number the value `l` if some tree in the filter shows no other value. We give a
name for the colouring which reads the value at `(δ, n)` from the coordinate `e(δ)` of the generic
filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs

/-- Some set in `H` shows at `n` no value apart from `l`. -/
@[expose] def Reads (Sh : ZFSet.{u}) (H : Set ZFSet.{u}) (n l : ZFSet.{u}) : Prop :=
  ∃ T ∈ H, ∀ t ∈ T, ∀ k ∈ ZFSet.omega, Tr Sh t n k → k = l

section Name

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {Z : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A definable relation between elements of the ground model and conditions gives a name. -/
theorem exists_name_of_relation (hZ : Z ∈ M.carrier) (hR : Definable2 M.carrier R) :
    ∃ ν ∈ M.carrier, IsName Q.P ν ∧ ∀ A, IsGeneric Q A → ∀ z, z ∈ val A ν ↔
      z ∈ Z ∧ ∃ p ∈ A, R z p := by
  let o := Q.one
  have ho : o ∈ M.carrier := Q.one_mem
  have hP := Q.P_mem
  have hc := dom_mem (check_mem ho hZ)
  have h3 := definable2_check ho
  have hd : Definable2 M.carrier fun c q ↦ ∃ z ∈ Z, c = check o z ∧ R z q :=
    DefinablePred.bex_const trans hZ ((h3.reindex (fun | 0 => 0 | _ => 1)).and
      (hR.reindex (fun | 0 => 0 | _ => 2)))
  have hm {w : ZFSet.{u}} : w ∈ ZFSet.pairSep (fun c q ↦ ∃ z ∈ Z, c = check o z ∧ R z q)
      (dom (check o Z)) Q.P ↔ ∃ z ∈ Z, ∃ q ∈ Q.P, w = ZFSet.pair (check o z) q ∧ R z q := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, q, hq, rfl, z, hz, rfl, h⟩
      exact ⟨z, hz, q, hq, rfl, h⟩
    · rintro ⟨z, hz, q, hq, rfl, h⟩
      exact ⟨_, mem_dom.mpr ⟨o, mem_check.mpr ⟨z, hz, rfl⟩⟩, q, hq, rfl, z, hz, rfl, h⟩
  refine ⟨_, pairSep_mem hd hc hP, isName_iff.mpr fun w hw ↦ ?_, fun A hA z ↦ ?_⟩
  · obtain ⟨z, -, q, hq, rfl, -⟩ := hm.mp hw
    exact ⟨_, _, rfl, hq, isName_check Q.one_mem_P z⟩
  · rw [mem_val]
    constructor
    · rintro ⟨c, q, h, hq, rfl⟩
      obtain ⟨z, hz, q', -, he, hr⟩ := hm.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hA.one_mem]
      exact ⟨hz, q, hq, hr⟩
    · rintro ⟨hz, q, hq, hr⟩
      exact ⟨_, q, hm.mpr ⟨z, hz, q, hA.subset hq, rfl, hr⟩, hq, val_check hA.one_mem z⟩

end Name

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {B Sh W e : ZFSet.{u}}

/-- A set which contains all values of conditions. -/
noncomputable def values (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion Q))

theorem values_mem {Q : ZFSet.{u}} (h : Q ∈ M.carrier) : values Q ∈ M.carrier :=
  sUnion_mem (sUnion_mem (sUnion_mem h))

theorem mem_values {Q p d T : ZFSet.{u}} (hp : p ∈ Q) (h : ZFSet.pair d T ∈ p) : T ∈ values Q :=
  ZFSet.mem_sUnion.mpr ⟨{d, T}, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩,
    by simp [ZFSet.pair]⟩, by simp⟩

/-- The condition `q` never puts a set which shows another value than `l` into the name `τ`. -/
private def Avoids (Q : ForcingPoset M.carrier) (B Sh q n l τ : ZFSet.{u}) : Prop :=
  ∀ t ∈ B, ∀ k ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n k) ∈ Sh → k ≠ l →
    ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ¬ PutsIn Q r t τ

/-- The condition `q` gives the value `l` to `(δ, n)`. -/
private def Gives (Q : ForcingPoset M.carrier) (b B Sh e z q : ZFSet.{u}) : Prop :=
  ∃ d ∈ b, ∃ τ ∈ values Q.P, ∃ p ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧ ZFSet.pair d τ ∈ p ∧
    ∃ δ ∈ dom e, ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, z = ZFSet.pair δ (ZFSet.pair n l) ∧
      ZFSet.pair δ d ∈ e ∧ Avoids Q B Sh q n l τ

/-- **The colouring read from the coordinates `e(δ)` has a name.** -/
theorem exists_colouring_name (hS : SubsetsOf S B) (hB : B ∈ M.carrier) (hSh : Sh ∈ M.carrier)
    (he : e ∈ M.carrier) (heb : ZFSet.IsFunc W b e) : ∃ ν ∈ M.carrier, IsName (P S hb).P ν ∧
      ∀ A, IsGeneric (P S hb) A → ∀ δ d, ZFSet.pair δ d ∈ e → ∀ n ∈ ZFSet.omega,
        ∀ l ∈ ZFSet.omega, (Tr (val A ν) δ n l ↔ Reads Sh (coord A d) n l) := by
  have hP := (P S hb).P_mem
  have hL := (P S hb).le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hU := values_mem hP
  have hbM := csIter_mem_M S hb
  have hD := dom_mem he
  have hput := definable_putsIn (P S hb)
  have hR : Definable2 M.carrier (Gives (P S hb) b B Sh e) := by
    unfold Gives Avoids
    zfdef [hput]
  have hZ : ZFSet.prod (dom e) (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ M.carrier :=
    prod_mem hD (prod_mem hw hw)
  obtain ⟨ν, hν, hn, h⟩ := exists_name_of_relation (Q := P S hb) hZ hR
  refine ⟨ν, hν, hn, fun A hA δ d hδ n hnw l hl ↦ ?_⟩
  have hδe : δ ∈ dom e := mem_dom.mpr ⟨d, hδ⟩
  have hdb : d ∈ b := (ZFSet.pair_mem_prod.mp (heb.1 hδ)).2
  have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
  have hdt := (csIter_isOrdinal S hb).isTransitive d hdb
  have hname {p : ZFSet.{u}} (hp : p ∈ (P S hb).P) (hd : d ∈ dom p) :
      apply p d ∈ M.carrier ∧ IsName (P S hb).P (apply p d) :=
    ⟨(coord_name hb hdb hp hd hdi).1,
      isName_of_subset (fun _ h ↦ mem_mono hb hdt h) (coord_name hb hdb hp hd hdi).2⟩
  have hsub {p : ZFSet.{u}} (hp : p ∈ A) (hd : d ∈ dom p) : val A (apply p d) ⊆ B :=
    val_apply_subset hS hA (hA.subset hp) hdb hd (restrict_mem_generic hdi hdt hA hp).2
  refine (h A hA _).trans ⟨?_, ?_⟩
  · rintro ⟨-, q, hq, d', -, τ, -, p, hp, hqp, hdp, δ', -, n', -, l', -, hz, hδ', hav⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := heb.2 δ (ZFSet.pair_mem_prod.mp (heb.1 hδ)).1 |>.unique hδ hδ'
    have hpA := hA.upward hq hp hqp
    have hd := mem_dom.mpr ⟨τ, hdp⟩
    obtain rfl := apply_eq_of_mem ((mem_csIterP S hb).mp hp).2.1 hdp
    refine ⟨_, ⟨p, hpA, hd, rfl⟩, fun t ht k hk hs ↦ by_contra fun hkl ↦ ?_⟩
    have htB := hsub hpA hd ht
    obtain ⟨r, hr, hrf⟩ := exists_putsIn hA (trans hB htB) (hname hp hd).1 (hname hp hd).2 ht
    obtain ⟨w, hw, hwr, hwq⟩ := hA.directed hr hq
    exact hav t htB k hk hs hkl w (hA.subset hw) hwq (hrf.mono hwr)
  · rintro ⟨_, ⟨p, hp, hd, rfl⟩, hT⟩
    have hpP := hA.subset hp
    have hτ := hname hpP hd
    have hτM := hτ.1
    have hnM := trans hw hnw
    have hlM := trans hw hl
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hδe, ZFSet.pair_mem_prod.mpr ⟨hnw, hl⟩⟩, ?_⟩
    obtain ⟨q, hq, h1, -⟩ := hA.meets_definable_denseBelow hA.one_mem
      (Q := fun q ↦ (∃ t ∈ B, ∃ k ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n k) ∈ Sh ∧ k ≠ l ∧
        PutsIn (P S hb) q t (apply p d)) ∨ Avoids (P S hb) B Sh q n l (apply p d))
      (by unfold Avoids; generalize apply p d = τ at hτM; zfdef [hput]) fun q hq _ ↦ by
        by_cases h : Avoids (P S hb) B Sh q n l (apply p d)
        · exact ⟨q, hq, .refl hq, .inr h⟩
        · unfold Avoids at h
          push Not at h
          obtain ⟨t, ht, k, hk, hs, hkl, r, hr, hrq, hf⟩ := h
          exact ⟨r, hr, hrq, .inl ⟨t, ht, k, hk, hs, hkl, hf⟩⟩
    rcases h1 with ⟨t, ht, k, hk, hs, hkl, hf⟩ | h1
    · exact (hkl (hT t (hf.mem_val hA hq (trans hB ht) hτ.1 hτ.2) k hk hs)).elim
    · obtain ⟨w, hw, hwp, hwq⟩ := hA.directed hp hq
      have hpr := pair_apply_mem ((mem_csIterP S hb).mp hpP).2.1 hd
      exact ⟨w, hw, d, hdb, _, mem_values hpP hpr, p, hpP, hwp, hpr, δ, hδe, n, hnw, l, hl, rfl,
        hδ, fun t ht k hk hs hkl r hr hrw ↦ h1 t ht k hk hs hkl r hr
          (ForcingPoset.Le.trans (show (P S hb).Le r w from hrw) hwq)⟩

end TopologyByExample.Forcing.DiamondModels
