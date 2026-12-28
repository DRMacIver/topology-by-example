/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HighSplitting.Family
public import TopologyByExample.Forcing.HighSplitting.Support
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Coding a condition by a countable set

A record of finitely many relations describes a condition on its support up to an enumeration of the
support. The file codes these records by subsets of a countable set in the model and recovers the
conditions which are used for amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The ambient set of indices for the controls. -/
def labels (B : ZFSet.{u}) : ZFSet.{u} := prod omega (prod B B)

/-- The level-zero location for one control bit. -/
def loc (t i j : ZFSet.{u}) : ZFSet.{u} := pair (pair t (pair i j)) ∅

/-- Five binary relations on the shared support of each record. -/
def fact (A x p q t i j : ZFSet.{u}) : Prop :=
  (t = zfNat 0 ∧ pair (pair i j) (zfNat 1) ∈ p) ∨
  (t = zfNat 1 ∧ pair (pair i j) (zfNat 1) ∈ q) ∨
  (t = zfNat 2 ∧ pair i j ∈ x) ∨
  (t = zfNat 3 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair j a ∈ x) ∨
  (t = zfNat 4 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair (pair a j) (zfNat 1) ∈ p)

/-- A condition containing a complete record over a support W. -/
def Records (A W x p q d : ZFSet.{u}) : Prop :=
  x ⊆ prod W W ∧ dom p ⊆ prod W W ∧ dom q ⊆ prod W W ∧
  ∀ t ∈ omega, ∀ i ∈ W, ∀ j ∈ W, ∃ b ∈ zfNat 2,
    pair (loc t i j) b ∈ d ∧ (b = zfNat 1 ↔ fact A x p q t i j)

private theorem bit_def (p i j : ℕ) :
    DefinablePred M (fun ρ ↦ pair (pair (ρ i) (ρ j)) (zfNat 1) ∈ ρ p) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M,
      z = pair (ρ i) (ρ j) ∧ pair z (zfNat 1) ∈ ρ p) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      ((Delta0Pred.pair_mem ht he 1 0 (p+2)).spec (TransitiveModel.zfNat_mem 1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, TransitiveModel.pair_mem (hρ i) (hρ j), rfl, h⟩⟩

theorem fact_def {A : ZFSet.{u}} (ha : A ∈ M) (x p q t i j : ℕ) :
    DefinablePred M (fun ρ ↦ fact A (ρ x) (ρ p) (ρ q) (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have tag := fun n ↦ DefinablePred.eq_const (M := M) (TransitiveModel.zfNat_mem n) t
  exact ((tag 0).and (bit_def p i j)).or
    (((tag 1).and (bit_def q i j)).or
      (((tag 2).and (Delta0Pred.pair_mem ht he i j x).toDefinable).or
        (((tag 3).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (Delta0Pred.pair_mem ht he (j+1) 0 (x+1)).toDefinable))).or
        ((tag 4).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (bit_def (p+1) 0 (j+1))))))))

theorem loc_mem {t i j : ZFSet.{u}} (ht : t ∈ M) (hi : i ∈ M) (hj : j ∈ M) :
    loc t i j ∈ M :=
  TransitiveModel.pair_mem (TransitiveModel.pair_mem ht (TransitiveModel.pair_mem hi hj))
    (TransitiveModel.empty_mem M)

theorem loc_def (z t i j : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = loc (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = pair (ρ i) (ρ j) ∧
      ∃ b ∈ M, b = pair (ρ t) a ∧ ρ z = pair b ∅) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair ht he (t+2) 1 0).toDefinable.and
        ((Delta0Pred.isPair ht he 1 0 (z+3)).spec (TransitiveModel.empty_mem M)).toDefinable)))
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  · intro h
    have ha := TransitiveModel.pair_mem (hρ i) (hρ j)
    exact ⟨_, ha, rfl, _, TransitiveModel.pair_mem (hρ t) ha, rfl, h⟩

private theorem recorded_def (d t i j b : ℕ) :
    DefinablePred M (fun ρ ↦ pair (loc (ρ t) (ρ i) (ρ j)) (ρ b) ∈ ρ d) := by
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M, z = loc (ρ t) (ρ i) (ρ j) ∧
      pair z (ρ b) ∈ ρ d) :=
    DefinablePred.ex ((loc_def 0 (t+1) (i+1) (j+1)).and
      (Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty 0 (b+1)
        (d+1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, loc_mem (hρ t) (hρ i) (hρ j), rfl, h⟩⟩

private theorem support_def (x w : ℕ) :
    DefinablePred M (fun ρ ↦ ρ x ⊆ prod (ρ w) (ρ w)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (DefinablePred.ball ht x (DefinablePred.bex ht (w+1)
    (DefinablePred.bex ht (w+2)
      (Delta0Pred.isPair ht TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
      fun _ _ ↦ ⟨fun h _ hz ↦ ZFSet.mem_prod.mpr (h _ hz),
        fun h _ hz ↦ ZFSet.mem_prod.mp (h hz)⟩

private theorem dom_support_def (p w : ℕ) :
    DefinablePred M (fun ρ ↦ dom (ρ p) ⊆ prod (ρ w) (ρ w)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = dom (ρ p) ∧ a ⊆ prod (ρ w) (ρ w)) :=
    DefinablePred.ex ((Delta0Pred.isDom TransitiveModel.trans TransitiveModel.nonempty
      (p+1) 0).toDefinable.and (support_def 0 (w+1)))
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, dom_mem (hρ p), rfl, h⟩⟩

theorem records_def {A : ZFSet.{u}} (ha : A ∈ M) (w x p q d : ℕ) :
    DefinablePred M (fun ρ ↦ Records A (ρ w) (ρ x) (ρ p) (ρ q) (ρ d)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (support_def x w).and ((dom_support_def p w).and ((dom_support_def q w).and
    (DefinablePred.ball_const ht TransitiveModel.omega_mem (DefinablePred.ball ht (w+1)
      (DefinablePred.ball ht (w+2) (DefinablePred.bex_const ht (TransitiveModel.zfNat_mem 2)
        ((recorded_def (d+4) 3 2 1 0).and
        ((DefinablePred.eq_const (TransitiveModel.zfNat_mem 1) 0).iff
          (fact_def ha (x+4) (p+4) (q+4) 3 2 1)))))))))

end

section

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

end

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {A n U W x y p q p' q' d e : ZFSet.{u}}

private def Same (A U W x y p q p' q' : ZFSet.{u}) : Prop :=
  ∀ k : ℕ, ∀ i ∈ U, i ∈ W → ∀ j ∈ U, j ∈ W →
    (fact A x p q (zfNat k) i j ↔ fact A y p' q' (zfNat k) i j)

private theorem same_of_compat {K : ZFSet.{u}} (hk : K ∈ M)
    (hd : Records A U x p q d) (he : Records A W y p' q' e)
    (h : (addOmega1Poset M K hk).Compat d e) : Same A U W x y p q p' q' := by
  obtain ⟨r, hr, hrd, hre⟩ := h
  intro k i hi hi' j hj hj'
  obtain ⟨b, _, hb, hbf⟩ := hd.2.2.2 _ (zfNat_mem_omega k) i hi j hj
  obtain ⟨c, _, hc, hcf⟩ := he.2.2.2 _ (zfNat_mem_omega k) i hi' j hj'
  have hbc := ((mem_addOmega1Poset_P hk).mp hr).2.2.1.2 _ _ _
    (((addOmega1Poset_le_iff hk).mp hrd).2.2 hb) (((addOmega1Poset_le_iff hk).mp hre).2.2 hc)
  exact hbf.symm.trans (hbc.symm ▸ hcf)

private theorem agreed {s t Z : ZFSet.{u}}
    (hs : s ⊆ prod Z (zfNat 2)) (ht : t ⊆ prod Z (zfNat 2))
    (hfs : IsFunction s) (hft : IsFunction t)
    (hsu : dom s ⊆ prod U U) (htw : dom t ⊆ prod W W)
    (h : ∀ i ∈ U, i ∈ W → ∀ j ∈ U, j ∈ W →
      (pair (pair i j) (zfNat 1) ∈ s ↔ pair (pair i j) (zfNat 1) ∈ t)) : Agree s t := by
  intro z b c hb hc
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hsu (mem_dom.mpr ⟨b, hb⟩))
  obtain ⟨hi', hj'⟩ := ZFSet.pair_mem_prod.mp (htw (mem_dom.mpr ⟨c, hc⟩))
  refine bit_eq (ZFSet.pair_mem_prod.mp (hs hb)).2 (ZFSet.pair_mem_prod.mp (ht hc)).2 ?_
  constructor
  · rintro rfl
    exact hft.2 _ _ _ hc ((h _ hi hi' _ hj hj').mp hb)
  · rintro rfl
    exact hfs.2 _ _ _ hb ((h _ hi hi' _ hj hj').mpr hc)

private theorem vertex_mem (h : Records A U x p q d) {a} (ha : a ∈ vertices x p) :
    a ∈ U := by
  rcases ZFSet.mem_union.mp ha with h1 | h1
  · exact (ZFSet.pair_mem_prod.mp (h.1 (mem_ran.mp h1).choose_spec)).2
  · exact (ZFSet.pair_mem_prod.mp (h.2.1 (mem_dom.mp h1).choose_spec)).1

private theorem pattern_iff (hx : ZFSet.IsFunc n A x) {i j} (hi : i ∈ n) (hj : j ∈ n) :
    fact A x p q (zfNat 3) i j ↔ apply x i = apply x j := by
  simp only [fact, zfNat_injective.eq_iff, OfNat.ofNat_ne_zero, false_and,
    OfNat.ofNat_ne_one, Nat.succ_ne_self, true_and, Nat.reduceEqDiff, or_false, false_or]
  constructor
  · rintro ⟨a, _, hi', hj'⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc hx) hi').trans
      (apply_eq_of_mem (isFunction_of_isFunc hx) hj').symm
  · intro he
    exact ⟨_, apply_mem_codomain hx hi, pair_apply_mem_of_isFunc hx hi,
      he.symm ▸ pair_apply_mem_of_isFunc hx hj⟩

private theorem slot_iff (hx : ZFSet.IsFunc n A x) (hp : IsFunction p)
    {i j b} (hi : i ∈ n) (hb : pair (pair (apply x i) j) b ∈ p) :
    fact A x p q (zfNat 4) i j ↔ b = zfNat 1 := by
  simp only [fact, zfNat_injective.eq_iff, OfNat.ofNat_ne_zero, false_and,
    OfNat.ofNat_ne_one, Nat.succ_ne_self, true_and, Nat.reduceEqDiff, false_or]
  constructor
  · rintro ⟨a, _, ha, h⟩
    exact hp.2 _ _ _ hb ((apply_eq_of_mem (isFunction_of_isFunc hx) ha).symm ▸ h)
  · rintro rfl
    exact ⟨_, apply_mem_codomain hx hi, pair_apply_mem_of_isFunc hx hi, hb⟩

theorem aligned_of_compat {K B : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M) (hb : B ∈ M)
    (hx : ZFSet.IsFunc n A x) (hy : ZFSet.IsFunc n A y)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hp' : p' ∈ (addOmega1Poset M A ha).P)
    (hq : q ∈ (cohenPoset M K hk).P) (hq' : q' ∈ (cohenPoset M K hk).P)
    (hd : Records A U x p q d) (he : Records A W y p' q' e)
    (h : (addOmega1Poset M B hb).Compat d e) :
    Aligned n x y p p' ∧ Agree q q' := by
  have hs := same_of_compat hb hd he h
  obtain ⟨_, hps, hpf, _⟩ := (mem_addOmega1Poset_P ha).mp hp
  obtain ⟨_, hps', hpf', _⟩ := (mem_addOmega1Poset_P ha).mp hp'
  obtain ⟨_, hqs, hqf, _⟩ := (mem_cohenPoset_P hk).mp hq
  obtain ⟨_, hqs', hqf', _⟩ := (mem_cohenPoset_P hk).mp hq'
  have hxu (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (hd.1 (pair_apply_mem_of_isFunc hx hi))
  have hyw (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (he.1 (pair_apply_mem_of_isFunc hy hi))
  have hg (i) (hi : i ∈ n) (a) (hu : a ∈ U) (hw : a ∈ W) :
      pair i a ∈ x ↔ pair i a ∈ y := by
    simpa [fact, zfNat_injective.eq_iff] using hs 2 i (hxu _ hi).1 (hyw _ hi).1 _ hu hw
  refine ⟨⟨agreed hps hps' hpf hpf' hd.2.1 he.2.1 ?_, ?_, ?_, ?_, ?_⟩,
    agreed hqs hqs' hqf hqf' hd.2.2.1 he.2.2.1 ?_⟩
  · simpa [fact, zfNat_injective.eq_iff] using hs 0
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hy)
      ((hg i hi _ (hxu _ hi).2 (vertex_mem he hmem)).mp (pair_apply_mem_of_isFunc hx hi))).symm
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hx)
      ((hg i hi _ (vertex_mem hd hmem) (hyw _ hi).2).mpr (pair_apply_mem_of_isFunc hy hi)))
  · intro i hi j hj
    have ht := hs 3 i (hxu _ hi).1 (hyw _ hi).1 j (hxu _ hj).1 (hyw _ hj).1
    rwa [pattern_iff hx hi hj, pattern_iff hy hi hj] at ht
  · intro i hi j b c h1 h2
    have hj := (ZFSet.pair_mem_prod.mp (hd.2.1 (mem_dom.mpr ⟨b, h1⟩))).2
    have hj' := (ZFSet.pair_mem_prod.mp (he.2.1 (mem_dom.mpr ⟨c, h2⟩))).2
    have ht := hs 4 i (hxu _ hi).1 (hyw _ hi).1 j hj hj'
    rw [slot_iff hx hpf hi h1, slot_iff hy hpf' hi h2] at ht
    exact bit_eq (ZFSet.pair_mem_prod.mp (hps h1)).2 (ZFSet.pair_mem_prod.mp (hps' h2)).2 ht
  · simpa [fact, zfNat_injective.eq_iff] using hs 1

end TopologyByExample.Forcing.Singular
