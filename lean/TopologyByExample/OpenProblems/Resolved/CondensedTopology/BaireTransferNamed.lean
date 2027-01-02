/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsFilter
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Poset.Product
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Poset.OnePoint
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tables of a generic extension as tables of the ground model

Let `Q` be a forcing poset of the ground model, and let a table of digits on `Q` belong to a
generic extension by `P`. The conditions of `P` that force entries of the table give a table of
digits on `P × Q` in the ground model. In particular every real of the extension is read by the
generic filter from a table on `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel TreePoset

/-- The set `S` is a table of digits on the order with points `P` and relation `R`. -/
@[expose] def IsTable (P R S : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega.{u}, ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ R ∧ ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair q (ZFSet.pair n i) ∈ S) ∧
  ∀ p ∈ P, ∀ n ∈ ZFSet.omega.{u}, ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair p (ZFSet.pair n i) ∈ S → ZFSet.pair p (ZFSet.pair n j) ∈ S → i = j

theorem DigitTable.isTable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {S : ZFSet.{u}} (h : DigitTable Q S) : IsTable Q.P Q.le S := ⟨h.dense, h.unique⟩

/-- The entries of `S` if it is a table, and otherwise a trivial table. -/
private def Entry (P R S w : ZFSet.{u}) : Prop :=
  IsTable P R S ∧ w ∈ S ∨ ¬ IsTable P R S ∧ ∃ q ∈ P, ∃ n ∈ ZFSet.omega.{u},
    ∃ o ∈ ZFSet.omega.{u}, (∀ x ∈ o, x ∉ o) ∧ w = ZFSet.pair q (ZFSet.pair n o)

private theorem uniform_entry : Uniform.{u} fun _ _ ρ ↦ Entry (ρ 3) (ρ 4) (ρ 2) (ρ 0) := by
  unfold Entry IsTable
  uform_auto

private theorem Entry.dense {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (S : ZFSet.{u}) {n q : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hq : q ∈ Q.P) :
    ∃ s ∈ Q.P, Q.Le s q ∧ ∃ i ∈ ZFSet.omega.{u},
      Entry Q.P Q.le S (ZFSet.pair s (ZFSet.pair n i)) := by
  by_cases hS : IsTable Q.P Q.le S
  · obtain ⟨s, hs, hle, i, hi, h⟩ := hS.1 n hn q hq
    exact ⟨s, hs, hle, i, hi, .inl ⟨hS, h⟩⟩
  exact ⟨q, hq, .refl hq, ∅, ZFSet.omega_zero, .inr ⟨hS, q, hq, n, hn, ∅, ZFSet.omega_zero,
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim, rfl⟩⟩

private theorem Entry.unique {P R S q n i j : ZFSet.{u}} (hq : q ∈ P) (hn : n ∈ ZFSet.omega.{u})
    (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u})
    (h : Entry P R S (ZFSet.pair q (ZFSet.pair n i)))
    (h' : Entry P R S (ZFSet.pair q (ZFSet.pair n j))) : i = j := by
  have key {o : ZFSet.{u}} (ho : o ∈ ZFSet.omega.{u}) (h : ∀ x ∈ o, x ∉ o) : o = ∅ := by
    refine ZFSet.eq_empty o |>.mpr fun x hx ↦ ?_
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp ho
    cases m with
    | zero => exact ZFSet.notMem_empty x hx
    | succ m => exact h _ (zfNat_mem_iff.mpr m.succ_pos) (zfNat_mem_iff.mpr m.succ_pos)
  rcases h with ⟨hS, h⟩ | ⟨hS, _, -, _, -, o, ho, ho', he⟩
  · rcases h' with ⟨-, h'⟩ | ⟨hS', -⟩
    · exact hS.2 q hq n hn i hi j hj h h'
    exact (hS' hS).elim
  rcases h' with ⟨hS', -⟩ | ⟨-, _, -, _, -, o', ho₁, ho₁', he'⟩
  · exact (hS hS').elim
  rw [(ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2, (ZFSet.pair_inj.mp
    (ZFSet.pair_inj.mp he').2).2, key ho ho', key ho₁ ho₁']

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {S r : ZFSet.{u}}

/-- **Tables on products.** A table on `Q` in a generic extension by `P` comes from a table on
`P × Q` in the ground model. -/
theorem exists_product_table (hG : IsGeneric P G) (hS : S ∈ (M.extend P hG).carrier)
    (ht : IsTable Q.P Q.le S) : ∃ T, DigitTable (prodPoset P Q) T ∧
      ∀ p ∈ G, ∀ s n i, ZFSet.pair (ZFSet.pair p s) (ZFSet.pair n i) ∈ T →
        ZFSet.pair s (ZFSet.pair n i) ∈ S := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hS
  obtain ⟨φ, hφ⟩ := uniform_entry.{u}
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let Z := ZFSet.prod Q.P (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hZ : Z ∈ M.carrier := prod_mem hQ (prod_mem hw hw)
  obtain ⟨E, hE, hE1, hE2⟩ := exists_forcing_relation M P
    (T := fun V ρ ↦ Realize V φ ρ) (names := [σ]) (consts := [Q.P, Q.le])
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩ hZ (by simpa using ⟨hσ, hσn⟩) (by simpa using ⟨hQ, Q.le_mem⟩)
  have key (K) (hK : IsGeneric P K) (w) (hz : w ∈ Z) :
      Realize (M.extend P hK).carrier φ (genericEnv P.P K w [σ] [Q.P, Q.le]) ↔
        Entry Q.P Q.le (val K σ) w := by
    have hm := (M.extend P hK).model
    have hsub : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
    refine hφ _ _ fun j ↦ ?_
    match j with
    | 0 => exact hsub (trans hZ hz)
    | 1 => exact genericSet_mem_genericExtension P hK.toIsFilter
    | 2 => exact ⟨σ, hσ, hσn, rfl⟩
    | 3 => exact hsub hQ
    | 4 => exact hsub Q.le_mem
    | _ + 5 => exact empty_mem _
  have hZm {s n i : ZFSet.{u}} (hs : s ∈ Q.P) (hn : n ∈ ZFSet.omega.{u})
      (hi : i ∈ ZFSet.omega.{u}) : ZFSet.pair s (ZFSet.pair n i) ∈ Z :=
    ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩
  have hEv {p w : ZFSet.{u}} (h : ZFSet.pair p w ∈ E) (K) (hK : IsGeneric P K) (hp : p ∈ K) :
      Entry Q.P Q.le (val K σ) w :=
    (key K hK w ((hE1 p w).mp h).2.1).mp (((hE1 p w).mp h).2.2 K hK hp)
  let T := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ s ∈ Q.P, ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    z = ZFSet.pair (ZFSet.pair p s) (ZFSet.pair n i) ∧
      ZFSet.pair p (ZFSet.pair s (ZFSet.pair n i)) ∈ E)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hT : T ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hP hQ) (prod_mem hw hw))
  have hTE {p s n i : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair p s) (ZFSet.pair n i) ∈ T) :
      ZFSet.pair p (ZFSet.pair s (ZFSet.pair n i)) ∈ E := by
    obtain ⟨-, _, -, _, -, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h2
    subst h3 h4 h5 h6
    exact h
  refine ⟨T, ⟨hT, fun n hn x hx ↦ ?_, fun x hx n hn i hi j hj h1 h2 ↦ ?_⟩, fun p hp s n i h ↦ ?_⟩
  · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    obtain ⟨s, hs, hsq, i, hi, he⟩ := Entry.dense Q (val K σ) hn hq
    obtain ⟨p₁, hp₁, h₁⟩ := (hE2 K hK _ (hZm hs hn hi)).mp ((key K hK _ (hZm hs hn hi)).mpr he)
    obtain ⟨p₂, hp₂, hle, hle₁⟩ := hK.directed hpK hp₁
    have hP₂ := hK.subset hp₂
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hP₂, hs⟩, prodPoset_le_iff.mpr ⟨hle, hsq⟩, i, hi,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hP₂, hs⟩,
        ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩, p₂, hP₂, s, hs, n, hn, i, hi, rfl,
          (hE1 _ _).mpr ⟨hP₂, hZm hs hn hi, fun K' hK' hp' ↦ (key K' hK' _ (hZm hs hn hi)).mpr
            (hEv h₁ K' hK' (hK'.upward hp' hle₁.mem_right hle₁))⟩⟩⟩
  · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    exact (hEv (hTE h1) K hK hpK).unique hq hn hi hj (hEv (hTE h2) K hK hpK)
  · rcases hEv (hTE h) G hG hp with ⟨-, h⟩ | ⟨h, -⟩
    · exact h
    exact (h ht).elim

/-- Every real of a generic extension is read by the generic filter from a table of the ground
model. -/
theorem exists_real_table (hG : IsGeneric P G) (hr : r ∈ omegaFunsIn (M.extend P hG).carrier) :
    ∃ T, DigitTable P T ∧ Reads T G r := by
  obtain ⟨hr, hrf⟩ := mem_omegaFunsIn.mp hr
  have hm := (M.extend P hG).model
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let Q := ForcingPoset.onePoint (V := M.carrier) ∅ h0
  have hS : ZFSet.prod {∅} r ∈ (M.extend P hG).carrier :=
    prod_mem (singleton_mem (empty_mem _)) hr
  have h1 : (∅ : ZFSet.{u}) ∈ Q.P := Q.one_mem_P
  obtain ⟨T', hT', h⟩ := exists_product_table (Q := Q) hG hS
    ⟨fun n hn q hq ↦ ⟨q, hq, Q.le_refl q hq, _, apply_mem_codomain hrf hn, ZFSet.pair_mem_prod.mpr
      ⟨hq, (pair_mem_iff_eq_apply hrf hn).mpr rfl⟩⟩, fun q _ n hn i _ j _ h h' ↦
        ((pair_mem_iff_eq_apply hrf hn).mp (ZFSet.pair_mem_prod.mp h).2).trans
          ((pair_mem_iff_eq_apply hrf hn).mp (ZFSet.pair_mem_prod.mp h').2).symm⟩
  have hTM := hT'.mem
  have hP := P.P_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let T := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ w ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
    z = ZFSet.pair p w ∧ ZFSet.pair (ZFSet.pair p ∅) w ∈ T')
      (ZFSet.prod P.P (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hww := prod_mem hw hw
  have hT : T ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hP hww)
  have hTm {p w : ZFSet.{u}} : ZFSet.pair p w ∈ T ↔ p ∈ P.P ∧
      w ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∧ ZFSet.pair (ZFSet.pair p ∅) w ∈ T' := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, p, h1, w, h2, rfl, h3⟩⟩
    rintro ⟨-, p', h1, w', h2, he, h3⟩
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp he
    subst h4 h5
    exact ⟨h1, h2, h3⟩
  refine ⟨T, ⟨hT, fun n hn p hp ↦ ?_, fun p hp n hn i hi j hj h2 h3 ↦ hT'.unique _
    (ZFSet.pair_mem_prod.mpr ⟨hp, h1⟩) n hn i hi j hj (hTm.mp h2).2.2 (hTm.mp h3).2.2⟩,
    fun p hp i hi d _ hd ↦ ?_⟩
  · obtain ⟨x, hx, hle, i, hi, hxi⟩ := hT'.dense n hn _ (ZFSet.pair_mem_prod.mpr ⟨hp, h1⟩)
    obtain ⟨q, hq, o, ho, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [ZFSet.mem_singleton.mp ho] at hxi hle
    exact ⟨q, hq, (prodPoset_le_iff.mp hle).1, i, hi,
      hTm.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩, hxi⟩⟩
  exact (pair_mem_iff_eq_apply hrf hi).mp
    (ZFSet.pair_mem_prod.mp (h p hp ∅ i d (hTm.mp hd).2.2)).2

assert_standard_axioms exists_real_table

end TopologyByExample.Forcing.UniversalBaire
