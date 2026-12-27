/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.SuccPred
public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Combinatorics.ListThinning
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Convergence of sequences of finite families of reals

For a definable relation whose rows have at most `n` members there is a subsequence along which all
members of a row are approximated, to arbitrarily high precision, by a single finite family in the
ground model. No ultrafilter is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### An internal convergent subsequence of a sequence of subsets of ω

Thin one bit at a time and take an internal diagonal. Separation then
forms the set of bits eventually present on the diagonal. -/

namespace MillerConvergence

variable {I F : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem monochrome (hq : ∀ x i, Delta0Pred M fun ρ ↦ Q (ρ x) (ρ i))
    (hI : I ∈ M) (hi : IsInfiniteSubOmega I) {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ (∀ i ∈ J, x ∈ i) ∧
      ∀ i ∈ J, ∀ j ∈ J, (Q x i ↔ Q x j) := by
  let L := ZFSet.sep (fun i ↦ x ∈ i ∧ Q x i) I
  have hxm := trans (omega_mem (M := M)) hx
  have hd : Definable1 M (Q x) := ((hq 0 1).spec hxm).toDefinable
  have hm : Definable1 M (fun i ↦ x ∈ i) := (Delta0Pred.const_mem hxm 0).toDefinable
  have hl : L ∈ M :=
    sep_mem_of_definable (P := fun i ↦ x ∈ i ∧ Q x i) (hm.and hd) hI
  by_cases h : ∀ N ∈ ZFSet.omega, ∃ i ∈ L, N ∈ i
  · exact ⟨L, hl, ZFSet.sep_subset, ⟨fun _ hx ↦ hi.1 (ZFSet.mem_sep.mp hx).1, h⟩,
      fun _ hx ↦ (ZFSet.mem_sep.mp hx).2.1, fun _ hx _ hy ↦
        ⟨fun _ ↦ (ZFSet.mem_sep.mp hy).2.2, fun _ ↦ (ZFSet.mem_sep.mp hx).2.2⟩⟩
  obtain ⟨N, hN⟩ := not_forall.mp h
  obtain ⟨hn, hb⟩ := not_imp.mp hN
  let R := ZFSet.sep (fun i ↦ x ∈ i ∧ ¬ Q x i) I
  have hr : R ∈ M :=
    sep_mem_of_definable (P := fun i ↦ x ∈ i ∧ ¬ Q x i) (hm.and hd.not) hI
  refine ⟨R, hr, ZFSet.sep_subset, ⟨fun _ hj ↦ hi.1 (ZFSet.mem_sep.mp hj).1, ?_⟩,
    fun _ hj ↦ (ZFSet.mem_sep.mp hj).2.1, fun _ hj _ hk ↦
      ⟨fun H ↦ ((ZFSet.mem_sep.mp hj).2.2 H).elim,
        fun H ↦ ((ZFSet.mem_sep.mp hk).2.2 H).elim⟩⟩
  intro k hk
  obtain ⟨i, hii, hgt⟩ := hi.2 _ (union_mem_of_isOrdinal isOrdinal_omega hx
    (union_mem_of_isOrdinal isOrdinal_omega hn hk))
  have ho := isOrdinal_omega.mem (hi.1 hii)
  have hxi := (isOrdinal_omega.mem hx).mem_of_subset_of_mem ho
    (fun _ hj ↦ ZFSet.mem_union.mpr (.inl hj)) hgt
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hii, hxi, fun h ↦ hb ⟨_, ZFSet.mem_sep.mpr
    ⟨hii, hxi, h⟩, ?_⟩⟩, ?_⟩
  · exact (isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
      (fun _ hj ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hj)))) hgt
  exact (isOrdinal_omega.mem hk).mem_of_subset_of_mem ho
    (fun _ hj ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hj)))) hgt

/-- An internal diagonal sequence of binary columns converges to an internal real. -/
theorem thin_bits (hI : I ∈ M) (hi : IsInfiniteSubOmega I)
    (hq : ∀ x i, Delta0Pred M fun ρ ↦ Q (ρ x) (ρ i)) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ powersetIn M ZFSet.omega,
      ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i → ∀ x ∈ k, (Q x i ↔ x ∈ B) := by
  let R (x i j) := Q x i ↔ Q x j
  have hr (x i j) : Delta0Pred M fun ρ ↦ R (ρ x) (ρ i) (ρ j) :=
    (hq x i).iff (hq x j)
  obtain ⟨J, hj, hji, hinf, htail⟩ := AgreementThin.diagonal (R := R) hr hI hi
    (fun _ hp _ hpi _ hx ↦ monochrome (Q := Q) hq hp hpi hx)
  let L (x) := ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i → Q x i
  have hl : Definable1 M L := DefinablePred.bex_const trans omega_mem
    (DefinablePred.ball_const trans hj
      ((DefinablePred.mem nonempty 1 0).imp (hq 2 0).toDefinable))
  let B := ZFSet.sep L ZFSet.omega
  have hb : B ∈ powersetIn M ZFSet.omega := (mem_powersetIn omega_mem).mpr
    ⟨sep_mem_of_definable hl omega_mem, ZFSet.sep_subset⟩
  refine ⟨J, hj, hji, hinf, B, hb, fun k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction k with
  | zero => exact ⟨_, ZFSet.omega_zero, fun _ _ _ x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  | succ k ih =>
    obtain ⟨m, hm, hprev⟩ := ih
    obtain ⟨N, hN⟩ := htail k
    have hw := zfNat_mem_omega.{u} N
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hm hw, fun i hii hgt x hx ↦ ?_⟩
    have ho := isOrdinal_omega.mem (hinf.1 hii)
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · have hni := (isOrdinal_omega.mem hw).mem_of_subset_of_mem ho
        (fun _ hj ↦ ZFSet.mem_union.mpr (.inr hj)) hgt
      have he (j) (hj : j ∈ J) (hn : zfNat N ∈ j) : Q (zfNat k) i ↔ Q (zfNat k) j := by
        obtain ⟨p, rfl⟩ := mem_omega_iff.mp (hinf.1 hii)
        obtain ⟨q, rfl⟩ := mem_omega_iff.mp (hinf.1 hj)
        exact hN p (zfNat_mem_iff.mp hni).le hii q (zfNat_mem_iff.mp hn).le hj
      refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, _, hw,
        fun j hj hn ↦ (he j hj hn).mp h⟩, fun h ↦ ?_⟩
      obtain ⟨-, a, ha, hh⟩ := ZFSet.mem_sep.mp h
      obtain ⟨j, hj, hgt'⟩ := hinf.2 _ (union_mem_of_isOrdinal isOrdinal_omega ha hw)
      have ho' := isOrdinal_omega.mem (hinf.1 hj)
      exact (he _ hj ((isOrdinal_omega.mem hw).mem_of_subset_of_mem ho'
        (fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)) hgt')).mpr
        (hh _ hj ((isOrdinal_omega.mem ha).mem_of_subset_of_mem ho'
          (fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)) hgt'))
    exact hprev _ hii ((isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
      (fun _ hj ↦ ZFSet.mem_union.mpr (.inl hj)) hgt) x hx

end MillerConvergence

/-! ### Choosing one real per row of a family of bounded width

After deleting an internally chosen entry from each nonempty row,
the remaining relation is still definable and needs one fewer slot. -/

namespace MillerConvergence

variable {I F : ZFSet.{u}} {n : ℕ} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Select a column and decrease the width bound by one. Empty rows are allowed. -/
theorem remove_one (hI : I ∈ M) (hp : Definable2 M P)
    (hw : ∀ i ∈ I, ∃ f : Fin (n + 1) → ZFSet.{u},
      ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ t, f t = x) :
    ∃ F ∈ M, ZFSet.IsFunc I (powersetIn M ZFSet.omega) F ∧
      Definable2 M (fun i x ↦ P i x ∧ ZFSet.pair i x ∉ F) ∧
      ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u}, ∀ x ∈ powersetIn M ZFSet.omega,
        P i x ∧ ZFSet.pair i x ∉ F → ∃ t, f t = x := by
  let X := powersetIn M ZFSet.omega
  have hx : X ∈ M := powersetIn_mem omega_mem
  let S (i x) := (∃ y ∈ X, P i y) → P i x
  have hs : Definable2 M S := (DefinablePred.bex_const trans hx
    (hp.reindex (fun | 0 => 1 | _ => 0))).imp hp
  have hex : ∀ i ∈ I, ∃ x ∈ X, S i x := by
    intro i _
    by_cases h : ∃ x ∈ X, P i x
    · obtain ⟨x, hxm, hp⟩ := h
      exact ⟨x, hxm, fun _ ↦ hp⟩
    exact ⟨∅, (mem_powersetIn omega_mem).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩,
      fun h' ↦ (h h').elim⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable hI hx hs hex
  refine ⟨F, hf, hF, hp.and (Delta0Pred.pair_mem_const trans nonempty hf 0 1).toDefinable.not,
    fun i hi ↦ ?_⟩
  by_cases h : ∃ x ∈ X, P i x
  · obtain ⟨f, hcov⟩ := hw i hi
    obtain ⟨s, hs⟩ := hcov _ (apply_mem_codomain hF hi) (hsel i hi h)
    refine ⟨f ∘ s.succAbove, fun x hx' hpx ↦ ?_⟩
    obtain ⟨t, ht⟩ := hcov x hx' hpx.1
    have hne : t ≠ s := by
      intro he
      subst t
      rw [hs] at ht
      exact hpx.2 (ht ▸ pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hi))
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
    exact ⟨j, ht⟩
  exact ⟨fun _ ↦ ∅, fun x hx' hpx ↦ (h ⟨x, hx', hpx.1⟩).elim⟩

/-- Read the incidence table of a relation as a table of sets. -/
def Bit (F x i : ZFSet.{u}) : Prop :=
  ∃ y, ZFSet.pair i y ∈ F ∧ x ∈ y

omit [TransitiveModel M] in
theorem bit_iff {Y : ZFSet.{u}} (hf : ZFSet.IsFunc I Y F)
    {x i : ZFSet.{u}} (hi : i ∈ I) : Bit F x i ↔ x ∈ apply F i := by
  refine ⟨fun ⟨y, hp, hy⟩ ↦ ?_, fun hx ↦ ⟨_,
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi), hx⟩⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hp]
  exact hy

theorem delta0_bit (hf : F ∈ M) (x i : ℕ) :
    Delta0Pred M fun ρ ↦ Bit F (ρ x) (ρ i) := by
  refine (Delta0Pred.bex_const trans (ran_mem hf)
    ((Delta0Pred.pair_mem_const trans nonempty hf (i + 1) 0).and
      (Delta0Pred.mem nonempty (x + 1) 0))).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨y, _, hp⟩ ↦ ⟨y, hp⟩, fun ⟨y, hp, hy⟩ ↦ ⟨y, mem_ran.mpr ⟨_, hp⟩, hp, hy⟩⟩

end MillerConvergence

/-! ### Internal convergence for sequences of finite families of reals

For a uniformly bounded definable relation, find a subsequence along which
all members of a row are approximated, to arbitrarily high precision, by a
single finite family in the ground model. No ultrafilter is required. -/

namespace MillerConvergence

variable {I A : ZFSet.{u}} {n : ℕ} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A uniformly bounded relation on an unbounded subset of ω admits
an internal subsequence and a finite nonempty family of approximations.
Each finite bit segment is matched eventually for all entries of a row. -/
theorem thin (hI : I ∈ M) (hi : IsInfiniteSubOmega I) (hp : Definable2 M P)
    (hw : ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u},
      ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ t, f t = x) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ M,
      B ⊆ powersetIn M ZFSet.omega ∧ B ≠ ∅ ∧ IsFiniteIn M B ∧
      ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i →
        ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ y ∈ B, ∀ j ∈ k, (j ∈ x ↔ j ∈ y) := by
  induction n generalizing I P with
  | zero =>
    have h0 := empty_mem M
    refine ⟨I, hI, fun _ h ↦ h, hi, insert ∅ ∅, insert_mem h0 h0, ?_, ?_,
      isFiniteIn_insert h0 h0 isFiniteIn_empty, fun _ _ ↦ ⟨_, ZFSet.omega_zero, ?_⟩⟩
    · intro x hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl | h
      · exact (mem_powersetIn omega_mem).mpr ⟨h0, ZFSet.empty_subset _⟩
      exact (ZFSet.notMem_empty _ h).elim
    · intro he
      have h := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
      rw [he] at h
      exact ZFSet.notMem_empty _ h
    intro i hii _ x hx hpx
    obtain ⟨f, hf⟩ := hw i hii
    obtain ⟨t, -⟩ := hf x hx hpx
    exact Fin.elim0 t
  | succ n ih =>
    obtain ⟨F, hf, hF, hr, hbound⟩ := remove_one hI hp hw
    obtain ⟨K, hk, hki, hinf, Y, hy, hconv⟩ :=
      thin_bits (Q := Bit F) hI hi (delta0_bit hf)
    obtain ⟨J, hj, hjk, hinf', B, hb, hsub, -, hfin, htail⟩ :=
      ih hk hinf hr (fun _ hm ↦ hbound _ (hki hm))
    have hym := ((mem_powersetIn omega_mem).mp hy).1
    refine ⟨J, hj, fun _ hm ↦ hki (hjk hm), hinf', insert Y B, insert_mem hym hb, ?_, ?_,
      isFiniteIn_insert hym hb hfin, fun k hkw ↦ ?_⟩
    · intro x hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hy
      exact hsub hx
    · intro he
      exact ZFSet.notMem_empty Y (he ▸ ZFSet.mem_insert Y B)
    obtain ⟨m, hm, hrow⟩ := htail k hkw
    obtain ⟨p, hp', hsingle⟩ := hconv k hkw
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hm hp', fun i hii hgt x hx hpx ↦ ?_⟩
    have ho := isOrdinal_omega.mem (hinf'.1 hii)
    by_cases hpair : ZFSet.pair i x ∈ F
    · have hpi := (isOrdinal_omega.mem hp').mem_of_subset_of_mem ho
        (fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)) hgt
      refine ⟨Y, ZFSet.mem_insert _ _, fun j hj' ↦ ?_⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hpair]
      exact (bit_iff hF (hki (hjk hii))).symm.trans (hsingle _ (hjk hii) hpi _ hj')
    have hmi := (isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
      (fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)) hgt
    obtain ⟨y, hy', hh⟩ := hrow _ hii hmi x hx ⟨hpx, hpair⟩
    exact ⟨y, ZFSet.mem_insert_iff.mpr (.inr hy'), hh⟩

end MillerConvergence

end TopologyByExample.Forcing
