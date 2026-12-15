/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularRecords

/-!
# Constructing countable codes

For a labelled tuple take the union of all coordinates occurring in the
tuple graph and in the domains of its two partial functions. Record every
relation over that countable support, with a fresh tag for each relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B K : ZFSet.{u}}

/-- All possible coordinates of an entry of a record. -/
def ambient (A K H : ZFSet.{u}) : ZFSet.{u} := (A ∪ K) ∪ H

theorem ambient_mem (ha : A ∈ M) (hk : K ∈ M) : ambient A K (aleph1In M) ∈ M :=
  TransitiveModel.union_mem (TransitiveModel.union_mem ha hk) aleph1In_mem

theorem labels_mem (hb : B ∈ M) : labels B ∈ M :=
  TransitiveModel.prod_mem TransitiveModel.omega_mem (TransitiveModel.prod_mem hb hb)

private theorem support_pair {s a b : ZFSet.{u}} (hs : s ∈ M) (hsub : s ⊆ prod a b)
    (ha : a ⊆ B) (hb : b ⊆ B) (hc : IsCountableIn M (dom s))
    (hr : IsCountableIn M (ran s)) :
    ∃ W ∈ M, W ⊆ B ∧ IsCountableIn M W ∧ s ⊆ prod W W := by
  refine ⟨_, TransitiveModel.union_mem (dom_mem hs) (ran_mem hs), ?_,
    isCountableIn_union (dom_mem hs) (ran_mem hs) hc hr, ?_⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨y, hy⟩ := mem_dom.mp hz
      exact ha (ZFSet.pair_mem_prod.mp (hsub hy)).1
    · obtain ⟨x, hx⟩ := mem_ran.mp hz
      exact hb (ZFSet.pair_mem_prod.mp (hsub hx)).2
  · intro z hz
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨y, hz⟩)),
      ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨x, hz⟩))⟩

private theorem support_bits {p a b : ZFSet.{u}} (hp : p ∈ M)
    (hsub : p ⊆ prod (prod a b) (zfNat 2)) (ha : a ⊆ B) (hb : b ⊆ B)
    (hc : IsCountableIn M (dom p)) :
    ∃ W ∈ M, W ⊆ B ∧ IsCountableIn M W ∧ dom p ⊆ prod W W := by
  have hd : dom p ⊆ prod a b := fun _ hz ↦
    (ZFSet.pair_mem_prod.mp (hsub (mem_dom.mp hz).choose_spec)).1
  obtain ⟨h1, h2⟩ := isCountableIn_fields (dom_mem hp) hd hc
  exact support_pair (dom_mem hp) hd ha hb h1 h2

private theorem enclose {X Y s : ZFSet.{u}} (hs : s ⊆ prod X X) (h : X ⊆ Y) :
    s ⊆ prod Y Y := by
  intro z hz
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h hi, h hj⟩

private theorem support {n x p q : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M)
    (hn : n ∈ omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (cohenPoset M K hk).P) :
    ∃ W ∈ M, W ⊆ ambient A K (aleph1In M) ∧ IsCountableIn M W ∧
      x ⊆ prod W W ∧ dom p ⊆ prod W W ∧ dom q ⊆ prod W W := by
  let B := ambient A K (aleph1In M)
  have hab : A ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))
  have hkb : K ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  have hhb : aleph1In M ⊆ B := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hwb : omega ⊆ B := fun _ h ↦ hhb (omega_subset_aleph1In h)
  have hnb : n ⊆ B := fun _ h ↦ hwb (isOrdinal_omega.isTransitive.mem_trans h hn)
  obtain ⟨hxm, hf⟩ := (TransitiveModel.mem_funsIn
    (TransitiveModel.trans TransitiveModel.omega_mem hn) ha).mp hx
  obtain ⟨X, hX, hxB, hxc, hxX⟩ := support_pair hxm hf.1 hnb hab
    (by rw [dom_eq_of_isFunc hf]; exact isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
    (isCountableIn_ran_of_tuple hn ha hx)
  obtain ⟨hpm, hps, _, hpc⟩ := (mem_addOmega1Poset_P ha).mp hp
  obtain ⟨P, hP, hpB, hpc', hpP⟩ := support_bits hpm hps hab hhb hpc
  obtain ⟨hqm, hqs, _, hqc⟩ := (mem_cohenPoset_P hk).mp hq
  obtain ⟨Q, hQ, hqB, hqc', hqQ⟩ := support_bits hqm hqs hkb hwb
    (isCountableIn_of_isFiniteIn (dom_mem hqm) hqc)
  have hu := TransitiveModel.union_mem hP hQ
  refine ⟨_, TransitiveModel.union_mem hX hu, ?_,
    isCountableIn_union hX hu hxc (isCountableIn_union hP hQ hpc' hqc'),
    enclose hxX (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    enclose hpP (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))),
    enclose hqQ (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h))))⟩
  intro z hz
  rcases ZFSet.mem_union.mp hz with h | h
  · exact hxB h
  · exact (ZFSet.mem_union.mp h).elim (fun h ↦ hpB h) (fun h ↦ hqB h)

theorem exists_records {n x p q : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M)
    (hn : n ∈ omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (cohenPoset M K hk).P) :
    let B := ambient A K (aleph1In M)
    ∃ d ∈ (addOmega1Poset M (labels B) (labels_mem (ambient_mem ha hk))).P,
      ∃ W ∈ M, Records A W x p q d := by
  obtain ⟨W, hw, hwb, hwc, hxw, hpw, hqw⟩ := support ha hk hn hx hp hq
  have ht := TransitiveModel.trans (M := M)
  have hwM := TransitiveModel.omega_mem (M := M)
  have hxM := ht (TransitiveModel.funsIn_mem (ht hwM hn) ha) hx
  have hpM := ht (addOmega1Poset M A ha).P_mem hp
  have hqM := ht (cohenPoset M K hk).P_mem hq
  let T := prod (labels W) {∅}
  have h0 := TransitiveModel.empty_mem M
  have hT : T ∈ M := TransitiveModel.prod_mem (labels_mem hw) (TransitiveModel.singleton_mem h0)
  have hTs : T ⊆ prod (labels (ambient A K (aleph1In M))) (aleph1In M) := by
    intro z hz
    obtain ⟨w, h, e, he, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨t, htt, v, hv, rfl⟩ := ZFSet.mem_prod.mp h
    rw [ZFSet.mem_singleton] at he
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨htt, enclose (s := prod W W) (fun _ h ↦ h) hwb hv⟩,
      he.symm ▸ omega_subset_aleph1In ZFSet.omega_zero⟩
  have hTc : IsCountableIn M T := isCountableIn_prod (labels_mem hw)
    (TransitiveModel.singleton_mem h0) (isCountableIn_prod hwM (TransitiveModel.prod_mem hw hw)
      isCountableIn_omega (isCountableIn_prod hw hw hwc hwc)) (isCountableIn_singleton h0)
  let f (z : ZFSet.{u}) := ∃ t ∈ omega, ∃ i ∈ W, ∃ j ∈ W, z = loc t i j ∧ fact A x p q t i j
  have hd : Definable1 M f :=
    DefinablePred.bex_const ht hwM (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
      ((loc_def 3 2 1 0).and ((((fact_def ha 2 1 0 5 4 3).spec hqM).spec hpM).spec hxM))))
  obtain ⟨d, hd, he, hbits⟩ := exists_bits (labels_mem (ambient_mem ha hk)) hT hTs hTc hd
  refine ⟨_, hd, _, hw, hxw, hpw, hqw, fun t ht i hi j hj ↦ ?_⟩
  have hz : loc t i j ∈ T := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨b, hb⟩ := mem_dom.mp (he.symm ▸ hz : loc t i j ∈ dom d)
  have hb2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P _).mp hd).2.1 hb)).2
  refine ⟨b, hb2, hb, ((hbits _ hz _ hb2).mp hb).trans ⟨?_, fun h ↦ ⟨_, ht, _, hi, _, hj, rfl, h⟩⟩⟩
  rintro ⟨t', _, i', _, j', _, heq, h⟩
  obtain ⟨ht', hij⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heq).1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hij
  exact ht'.symm ▸ h

end TopologyByExample.Forcing.Singular
