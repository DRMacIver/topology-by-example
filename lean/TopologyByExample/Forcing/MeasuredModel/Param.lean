/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Bounded
public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.ProperPreservation.Iterate
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.MeasuredModel.Point
import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# Parameters of the one-step property

We show that sets of pairs and triples of numbers which are arithmetical in the reals of an
elementary submodel belong to the submodel. It follows that the one-step property for a point and a
sequence of lengths in the submodel gives the one-step property for the coded system, with a
parameter in the submodel. For posets with the Laver property the parameter can be a pair whose
second component is a set `H(l)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing ProperPreservation RandomGuess
open PointKept Encodable MeasuredQSet

/-! ### Sets of numbers in a submodel -/

section Submodel

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N : ZFSet.{u}}

/-- Arithmetical sets of triples belong to the submodel. -/
theorem triples_mem_submodel (hm : ArithModel W θ N) {P : ℕ → ℕ → ℕ → Prop}
    (h : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ P p.1 p.2.1 p.2.2) : triples.{u} P ∈ N := by
  have h𝒩 := hm.arithClosed
  have hne := hm.nonempty
  have hω := hm.omega
  obtain ⟨F, hF, hFP⟩ := exists_bdef hm (h.comp h𝒩
    (f := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ (p.1, p.2.1, p.2.2.1)) (by arith h𝒩))
  have hF' : BDef N fun ρ ↦ F (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := bdef_reindex hF
    fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0
  have hωω := Model.prod_mem hm.model hω hω
  have h1 := sep_mem_model hm.model (Model.prod_mem hm.model hωω hω)
    (R := fun q ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      (∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, y = ZFSet.pair i j ∧ q = ZFSet.pair y k) ∧
      ∃ c ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
        F i j k c d) (by bdef hne [hF'])
  refine Eq.mp (congrArg (· ∈ N) ?_) h1
  ext z
  rw [mem_triples, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i, hi, j, hj, k, hk, ⟨_, -, rfl, rfl⟩, c, hc, d, hd, h⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    exact ⟨i, j, k, rfl, (hFP _ _ _ _ _).mp h⟩
  · rintro ⟨i, j, k, rfl, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
      zfNat_mem_omega _⟩, _, zfNat_mem_omega i, _, zfNat_mem_omega j, _, zfNat_mem_omega k,
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, rfl, rfl⟩, _,
      zfNat_mem_omega 0, _, zfNat_mem_omega 0, (hFP _ _ _ _ _).mpr h⟩

/-- Arithmetical families of relations belong to the submodel, if the submodel contains the set of
all relations. -/
theorem family_mem_submodel (hm : ArithModel W θ N) {P : ℕ → ℕ → ℕ → Prop}
    (hpow : powersetIn W (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N)
    (h : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ P p.1 p.2.1 p.2.2) : family.{u} P ∈ N := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hT := triples_mem_submodel hm h
  have hωω := Model.prod_mem hm.model hω hω
  have hωωω := Model.prod_mem hm.model hωω hω
  have hsec (e : ℕ) : pairs.{u} (P e) ∈ W := by
    have he := hm.nat e
    have h1 := sep_mem_model hm.model hωω (R := fun z ↦ ∃ m ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, z = ZFSet.pair m a ∧ ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        y = ZFSet.pair (zfNat e) m ∧ ZFSet.pair y a ∈ triples P) (by bdef hne)
    refine Eq.mp (congrArg (· ∈ W) ?_) (hm.model.trans h1)
    ext z
    rw [mem_pairs, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, m, hm, a, ha, rfl, _, -, rfl, h⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact ⟨m, a, rfl, triple_mem.mp h⟩
    · rintro ⟨m, a, rfl, h⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, _, zfNat_mem_omega m,
        _, zfNat_mem_omega a, rfl, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, rfl, triple_mem.mpr h⟩
  have h1 := sep_mem_model hm.model hpow (R := fun ρ ↦ ∃ e ∈ ZFSet.omega.{u},
    ∀ m ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      y = ZFSet.pair e m → (ZFSet.pair m a ∈ ρ → ZFSet.pair y a ∈ triples P) ∧
        (ZFSet.pair y a ∈ triples P → ZFSet.pair m a ∈ ρ)) (by bdef hne)
  have hp (i j : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat j) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
  refine Eq.mp (congrArg (· ∈ N) ?_) h1
  ext ρ
  rw [ZFSet.mem_sep, mem_powersetIn (hm.model.trans hωω), mem_family]
  constructor
  · rintro ⟨⟨-, hρ⟩, e, he, h⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    refine ⟨e, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
    · obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hρ hz)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      have h2 := (h _ hm _ ha _ (hp e m) rfl).1 hz
      exact pair_mem.mpr (triple_mem.mp h2)
    · obtain ⟨m, a, rfl, h2⟩ := mem_pairs.mp hz
      exact (h _ (zfNat_mem_omega m) _ (zfNat_mem_omega a) _ (hp e m) rfl).2 (triple_mem.mpr h2)
  · rintro ⟨e, rfl⟩
    refine ⟨⟨hsec e, ZFSet.sep_subset⟩, _, zfNat_mem_omega e, fun m hm a ha _ _ hy ↦ ?_⟩
    subst hy
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    rw [pair_mem, triple_mem]
    exact ⟨id, id⟩

omit [TransitiveModel W] in
/-- The rates of narrow slaloms as a family of relations. -/
theorem rates_eq_family {l : ℕ → ℕ} : rates.{u} l = family (IsTest l) := by
  have h (e : ℕ) : rate.{u} l e = pairs (IsTest l e) := ZFSet.ext fun z ↦ by
    rw [mem_pairs]
    exact ⟨exists_of_mem_rate, fun ⟨m, a, h, h'⟩ ↦ h ▸ mem_rate.mpr h'⟩
  ext ρ
  rw [mem_rates, mem_family]
  simp only [h]

/-- Finitely many members of a submodel can be coded by one member. -/
theorem exists_pack_submodel (hm : Model W θ N) {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ N)
    (hne : ∃ a, a ∈ N) : ∃ z ∈ N, ∀ θ' N', Model W θ' N' → z ∈ N' → ∀ x ∈ xs, x ∈ N' := by
  induction xs with
  | nil =>
    obtain ⟨a, ha⟩ := hne
    exact ⟨a, ha, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
  | cons y ys ih =>
    obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
    refine ⟨ZFSet.pair y z, elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
      (h y (.head _)) hz, fun θ' N' hm' hN x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm'.mem hm'.regular hm'.elem.2.2 hN
    rcases List.mem_cons.mp hx with rfl | hx
    · exact h₁
    · exact hk θ' N' hm' h₂ x hx

end Submodel

/-! ### One-step properties -/

section Step

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N ζ z₀ l' : ZFSet.{u}} {l : ℕ → ℕ}
  {x : ℕ → Bool}

/-- **The one-step property for the coded system**, with a parameter in a given submodel. -/
theorem exists_oneStepR_coded_mem (hm : ArithModel M.carrier θ N) (hQ : IsProperIn M.carrier Q)
    (hpow : powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N)
    (hl : Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2) (hζ : ζ ∈ N)
    (h : OneStepR M (pointSystem x) (rates l) Q ζ) :
    ∃ ζ' ∈ N, OneStepR M (codedSystem l x) codedRates Q ζ' := by
  have h𝒩 := hm.arithClosed
  have h1 : selection.{u} l ∈ N := triples_mem_submodel hm (ar_selection h𝒩 hl)
  have h2 : placement.{u} ∈ N := triples_mem_submodel hm (ar_placement h𝒩)
  have h3 : (pointSystem.{u} x).A ∈ N := by
    have : Ar (reals N) fun a : ℕ ↦ ∃ t : List Str, encode t = a := by arith h𝒩
    unfold Ar at this
    have : {a : ℕ | ∃ t : List Str, encode t = a} ∈ reals N := by simpa using this
    exact this
  have h4 : rates.{u} l ∈ N := by
    rw [rates_eq_family]
    exact family_mem_submodel hm hpow (ar_isTest_of h𝒩 hl)
  have h5 : (∅ : ZFSet.{u}) ∈ N := hm.nat 0
  obtain ⟨ζ', hζ', hN⟩ := exists_pack_submodel hm.model (xs := [ζ, selection l, placement,
    (pointSystem x).A, ∅, rates l]) (by simp [hζ, h1, h2, h3, h4, h5]) hm.nonempty
  refine ⟨ζ', hζ', h.translate hQ translates_selection translates_placement plain_codedSystem
    plain_pointSystem fun θ' N' hm' hzN ↦ ?_⟩
  have h1 := hN θ' N' hm' hzN
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h1
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h1
  exact ⟨h1, h2, h3, ⟨h4, h5, h5, h5, h5⟩, h6⟩

/-- A submodel which contains `H(l)` contains the power sets of countable products. -/
theorem powerset_prod_mem (hm : Model M.carrier θ N) (hl : l' ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l') (h1 : aleph1In M.carrier ∈ l')
    (hH : heredCardLtIn M.carrier l' ∈ N) {A : ZFSet.{u}} (hA : A ∈ N) (hAω : A ⊆ ZFSet.omega) :
    powersetIn M.carrier (ZFSet.prod ZFSet.omega A) ∈ N := by
  have hω : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hA⟩
  have hωl : ZFSet.omega ∈ l' := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hωH : ZFSet.omega ∈ heredCardLtIn M.carrier l' := omega_mem_heredCardLtIn hl hr.1 hωl
  exact powerset_mem hm hl hr hH (Model.prod_mem hm hω hA) (prod_mem_heredCardLtIn hl hr hωl hωH
    (subset_mem_heredCardLtIn_of_mem hl hr.1 (hm.trans hA) hωH hAω))

/-- **The one-step property for a point** at any width allowing the required unions,
if the parameter
contains a set `H(l)`. -/
theorem ReadsTables.point_pair {d : ℕ → ℕ}
    (hL : ReadsTables Q (pointSystem x).A (rates l) d)
    (hb : ∀ ρ ∈ rates.{u} l, IsBounded (pointSystem x) (rates l) inclusions ρ d)
    (hQ : IsProperIn M.carrier Q)
    (hx : {i | x i = true} ∈ reals M.carrier) (hl : l' ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l') (h1 : aleph1In M.carrier ∈ l') :
    OneStepR M (pointSystem x) (rates l) Q
      (ZFSet.pair (ZFSet.pair z₀ inclusions) (heredCardLtIn M.carrier l')) := by
  refine hL.oneStepR hQ (isIn_pointSystem hx) rfl
    (fun _ _ h ↦ notMem_bad_of_inclusion h) hb fun θ N hm hz hA ↦ ?_
  obtain ⟨hz, hH⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz
  exact ⟨(elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz).2,
    powerset_prod_mem hm hl hr h1 hH hA (natSet_subset _)⟩

/-- **The one-step property of posets with the Laver property for a point**, if the parameter
contains a set `H(l)`. -/
theorem oneStepR_point_pair (hL : HasLaverProperty Q) (hQ : IsProperIn M.carrier Q)
    (hx : {i | x i = true} ∈ reals M.carrier) (hl : l' ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l') (h1 : aleph1In M.carrier ∈ l') :
    OneStepR M (pointSystem x) (rates l) Q
      (ZFSet.pair (ZFSet.pair z₀ inclusions) (heredCardLtIn M.carrier l')) :=
  (ReadsTables.of_laver hL (T := pointSystem x) (R := rates l)
    (O := inclusions) (fun _ ↦ isBounded_rate)).point_pair (fun _ ↦ isBounded_rate) hQ hx hl hr h1

end Step

end TopologyByExample.Forcing.MeasuredModel
