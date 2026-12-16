/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart03
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ConsolidatedPart08
public import TopologyByExample.Forcing.ConsolidatedPart09
import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Examples.PFAModel
public import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# `TopologyByExample.Forcing.ConsolidatedPart10`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularCopy
section _Consolidated_001

/-!
# Copying prescribed bits between aligned tuples

Keep all prescribed ones and copy each one at a level below δ to the
corresponding vertex in the opposite tuple. At level δ give value one to
the right tuple alone. The alignment conditions ensure that no prescribed
zero becomes one, that the corresponding vertices agree below δ, and that
distinct corresponding vertices split at δ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {n x y p q s δ : ZFSet.{u}}

/-- A prescribed one on the right gives a one on the left. -/
def CopyBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ∃ i ∈ n, ∃ γ ∈ δ, z = ZFSet.pair (apply x i) γ ∧
    ZFSet.pair (ZFSet.pair (apply y i) γ) (zfNat 1) ∈ s

/-- The new assignment of ones, with special treatment at δ. -/
def MarkBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ZFSet.pair z (zfNat 1) ∈ s ∨ z ∈ ZFSet.prod (ran y) {δ} ∨
    CopyBit n x y s δ z ∨ CopyBit n y x s δ z

theorem definable_copyBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (CopyBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have heq : DefinablePred M (fun ρ ↦ ∃ i ∈ n, ∃ γ ∈ δ, ∃ a ∈ M, ∃ b ∈ M, ∃ t ∈ M,
      ZFSet.pair i a ∈ x ∧ ZFSet.pair i b ∈ y ∧ ρ 0 = ZFSet.pair a γ ∧
      t = ZFSet.pair b γ ∧ ZFSet.pair t (zfNat 1) ∈ s) :=
    DefinablePred.bex_const ht hn (DefinablePred.bex_const ht hd
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.pair_mem_const ht he hx 4 2).toDefinable.and
          ((Delta0Pred.pair_mem_const ht he hy 4 1).toDefinable.and
            ((Delta0Pred.isPair ht he 2 3 5).toDefinable.and
              ((Delta0Pred.isPair ht he 1 3 0).toDefinable.and
                ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable))))))))
  refine heq.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨i, hi, γ, hγ, a, _, b, _, t, _, ha, hb, h, rfl, hm⟩
    refine ⟨i, hi, γ, hγ, ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc fx) ha, apply_eq_of_mem (isFunction_of_isFunc fy) hb]
    exact ⟨h, hm⟩
  · rintro ⟨i, hi, γ, hγ, h, hm⟩
    have hix : i ∈ dom x := (dom_eq_of_isFunc fx).symm ▸ hi
    have hiy : i ∈ dom y := (dom_eq_of_isFunc fy).symm ▸ hi
    have hxm := apply_mem hx (ht hn hi)
    have hym := apply_mem hy (ht hn hi)
    exact ⟨i, hi, γ, hγ, _, hxm, _, hym, _, TransitiveModel.pair_mem hym (ht hd hγ),
      pair_apply_mem (isFunction_of_isFunc fx) hix, pair_apply_mem (isFunction_of_isFunc fy) hiy,
      h, rfl, hm⟩

theorem definable_markBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (MarkBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hp := TransitiveModel.prod_mem (ran_mem hy) (TransitiveModel.singleton_mem hd)
  exact ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable.or
    ((Delta0Pred.mem_const hp 0).toDefinable.or
      ((definable_copyBit hn hx hy hs hd fx fy).or (definable_copyBit hn hy hx hs hd fy fx)))

/-- The prescribed values at corresponding slots are consistent. -/
def AgreesOnSlots (n x y s : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ s →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ s → b = c

theorem Aligned.agreesOnSlots (h : Aligned n x y p q) (hf : IsFunction (p ∪ q)) :
    AgreesOnSlots n x y (p ∪ q) := by
  intro i hi γ b c hb hc
  by_cases he : apply x i = apply y i
  · rw [he] at hb
    exact hf.2 _ _ _ hb hc
  have hx : ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p := by
    rcases ZFSet.mem_union.mp hb with hb | hb
    · exact hb
    exact (h.left i hi he (ZFSet.mem_union.mpr (Or.inr
      (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨b, hb⟩⟩)))).elim
  have hy : ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q := by
    rcases ZFSet.mem_union.mp hc with hc | hc
    · exact (h.right i hi he (ZFSet.mem_union.mpr (Or.inr
        (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨c, hc⟩⟩)))).elim
    exact hc
  exact h.bits _ hi _ _ _ hx hy

theorem markBit_preserves (hf : IsFunction s) (ha : AgreesOnSlots n x y s)
    (hd : δ ∉ ran (dom s)) {z b : ZFSet.{u}} (hb : ZFSet.pair z b ∈ s) :
    b = zfNat 1 ↔ MarkBit n x y s δ z := by
  constructor
  · exact fun he ↦ Or.inl (he ▸ hb)
  rintro (h | h | h | h)
  · exact hf.2 _ _ _ hb h
  · obtain ⟨a, _, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp hγ
    exact (hd (mem_ran.mpr ⟨a, mem_dom.mpr ⟨b, hb⟩⟩)).elim
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact ha i hi γ _ _ hb h
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact (ha i hi γ _ _ h hb).symm

theorem tuple_mem_ran {A i : ZFSet.{u}} (fx : ZFSet.IsFunc n A x) (hi : i ∈ n) :
    apply x i ∈ ran x :=
  mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc fx) ((dom_eq_of_isFunc fx).symm ▸ hi)⟩

theorem Aligned.markBit_below {A i γ : ZFSet.{u}} (h : Aligned n x y p q)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y)
    (hi : i ∈ n) (hne : apply x i ≠ apply y i) (hγ : γ ∈ δ) :
    MarkBit n x y s δ (ZFSet.pair (apply x i) γ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) γ) := by
  have hx := h.left i hi hne
  have hy := h.right i hi hne
  have hne' : γ ≠ δ := fun he ↦ ZFSet.mem_irrefl δ (he ▸ hγ)
  constructor
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inr ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, hb⟩ := ha
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mp he']
      exact Or.inl hb
    · obtain ⟨j, hj, k, _, he, _⟩ := hb
      exact (hx (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fy hj)))).elim
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inl ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, _⟩ := ha
      exact (hy (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fx hj)))).elim
    · obtain ⟨j, hj, k, _, he, ha⟩ := hb
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mpr he']
      exact Or.inl ha

theorem Aligned.markBit_split {A i : ZFSet.{u}} (h : Aligned n x y p q)
    (fy : ZFSet.IsFunc n A y) (hi : i ∈ n) (hne : apply x i ≠ apply y i)
    (hd : δ ∉ ran (dom s)) :
    ¬ (MarkBit n x y s δ (ZFSet.pair (apply x i) δ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) δ)) := by
  intro he
  have hr : MarkBit n x y s δ (ZFSet.pair (apply y i) δ) :=
    Or.inr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨tuple_mem_ran fy hi, ZFSet.mem_singleton.mpr rfl⟩))
  rcases he.mpr hr with h₁ | h₂ | h₃ | h₄
  · exact hd (mem_ran.mpr ⟨_, mem_dom.mpr ⟨_, h₁⟩⟩)
  · exact h.left i hi hne (ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mp h₂).1))
  · obtain ⟨_, _, k, hk, he, _⟩ := h₃
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)
  · obtain ⟨_, _, k, hk, he, _⟩ := h₄
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)

assert_standard_axioms Aligned.markBit_below

end TopologyByExample.Forcing.Singular

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSupport
section _Consolidated_002

/-!
# Countable supports and prescribed bits

Countable sets of ordered pairs have countable projections. A definable
bit pattern on a countable set of indices gives a forcing condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem isCountableIn_ran_of_tuple {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (ha : A ∈ M) (hx : x ∈ TransitiveModel.funsIn M n A) : IsCountableIn M (ran x) := by
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  obtain ⟨hxm, hf⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  refine isCountableIn_of_hasSurjectionIn (ran_mem hxm) hm
    ⟨x, hxm, (isFunction_of_isFunc hf).isFunc_dom_ran |> fun h ↦ ?_, ?_⟩
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
  · rwa [dom_eq_of_isFunc hf] at h
  · intro y hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩

theorem isCountableIn_fields {s A B : ZFSet.{u}} (hs : s ∈ M) (hsb : s ⊆ ZFSet.prod A B)
    (hc : IsCountableIn M s) : IsCountableIn M (dom s) ∧ IsCountableIn M (ran s) := by
  have ht := TransitiveModel.trans (M := M)
  have hu := TransitiveModel.sUnion_mem hs
  have huu := TransitiveModel.sUnion_mem hu
  have huc : IsCountableIn M (ZFSet.sUnion s) := by
    refine isCountableIn_sUnion_of_isCountableIn hs hc (fun z hz ↦ ?_)
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    exact isCountableIn_upair (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inl rfl)⟩)) (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inr rfl)⟩))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion s)) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u h ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    have ha := ht huu (fst_mem_sUnion_sUnion hz)
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton ha
    · exact isCountableIn_upair ha (ht huu (snd_mem_sUnion_sUnion hz))
  exact ⟨isCountableIn_of_subset (dom_mem hs) huu
    (fun _ h ↦ fst_mem_sUnion_sUnion (mem_dom.mp h).choose_spec) hc',
    isCountableIn_of_subset (ran_mem hs) huu
    (fun _ h ↦ snd_mem_sUnion_sUnion (mem_ran.mp h).choose_spec) hc'⟩

theorem bit_eq {b c : ZFSet.{u}} (hb : b ∈ zfNat 2) (hc : c ∈ zfNat 2)
    (h : b = zfNat 1 ↔ c = zfNat 1) : b = c := by
  have h01 (x : ZFSet.{u}) (hx : x ∈ zfNat 2) : x = zfNat 1 ∨ x = zfNat 0 := by
    rcases ZFSet.mem_insert_iff.mp hx with he | he
    · exact Or.inl he
    · exact Or.inr (ZFSet.mem_singleton.mp he)
  rcases h01 b hb with rfl | he
  · exact (h.mp rfl).symm
  · rcases h01 c hc with rfl | rfl
    · exact h.mpr rfl
    · exact he

theorem exists_bits {A T : ZFSet.{u}} (ha : A ∈ M) (ht : T ∈ M)
    (hs : T ⊆ ZFSet.prod A (aleph1In M)) (hc : IsCountableIn M T)
    {f : ZFSet.{u} → Prop} (hd : Definable1 M f) :
    ∃ p ∈ (addOmega1Poset M A ha).P, dom p = T ∧ ∀ z ∈ T, ∀ b ∈ zfNat 2,
      (ZFSet.pair z b ∈ p ↔ (b = zfNat 1 ↔ f z)) := by
  have htr := TransitiveModel.trans (M := M)
  have h1 := htr TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2 := htr TransitiveModel.omega_mem (zfNat_mem_omega 2)
  let p := ZFSet.sep (fun w ↦ ∃ z ∈ T, ∃ b ∈ zfNat 2, w = ZFSet.pair z b ∧
    (b = zfNat 1 ↔ f z)) (ZFSet.prod T (zfNat 2))
  have hp : p ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const htr ht (DefinablePred.bex_const htr h2
      ((Delta0Pred.isPair htr TransitiveModel.nonempty 1 0 2).toDefinable.and
        ((DefinablePred.eq_const h1 0).iff (hd.reindex (fun _ ↦ 1)))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply])
    (TransitiveModel.prod_mem ht h2)
  have hm {z b} : ZFSet.pair z b ∈ p ↔
      z ∈ T ∧ b ∈ zfNat 2 ∧ (b = zfNat 1 ↔ f z) := by
    constructor
    · intro h
      obtain ⟨_, _, hz, _, hb, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, hb, h⟩
    · rintro ⟨hz, hb, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩, _, hz, _, hb, rfl, h⟩
  have he : dom p = T := by
    ext z
    rw [mem_dom]
    constructor
    · rintro ⟨b, h⟩
      exact (hm.mp h).1
    · intro hz
      by_cases h : f z
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 1 < 2 by decide), iff_of_true rfl h⟩⟩
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 0 < 2 by decide),
          iff_of_false (fun e ↦ (Nat.zero_ne_one (zfNat_injective e))) h⟩⟩
  refine ⟨p, (mem_addOmega1Poset_P ha).mpr ⟨hp, ?_, ⟨?_, ?_⟩, he.symm ▸ hc⟩,
    he, fun _ hz _ hb ↦ ⟨fun h ↦ (hm.mp h).2.2, fun h ↦ hm.mpr ⟨hz, hb, h⟩⟩⟩
  · intro w hw
    obtain ⟨z, hz, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ZFSet.pair_mem_prod.mpr ⟨hs hz, hb⟩
  · intro w hw
    obtain ⟨z, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ⟨z, b, rfl⟩
  · intro z b c hb hc
    exact bit_eq (hm.mp hb).2.1 (hm.mp hc).2.1 ((hm.mp hb).2.2.trans (hm.mp hc).2.2.symm)

end TopologyByExample.Forcing.Singular

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularRecords
section _Consolidated_003

/-!
# Coding labelled finite tuples by countable conditions

Use five tags for the two bit assignments, the tuple graph, the
equality pattern and the bits of the branches in the tuple. On any
overlap compatible codes agree on all these relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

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

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)

private theorem bit_def (p i j : ℕ) :
    DefinablePred M (fun ρ ↦ pair (pair (ρ i) (ρ j)) (zfNat 1) ∈ ρ p) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M,
      z = pair (ρ i) (ρ j) ∧ pair z (zfNat 1) ∈ ρ p) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      ((Delta0Pred.pair_mem ht he 1 0 (p+2)).spec (nat_mem 1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, TransitiveModel.pair_mem (hρ i) (hρ j), rfl, h⟩⟩

theorem fact_def {A : ZFSet.{u}} (ha : A ∈ M) (x p q t i j : ℕ) :
    DefinablePred M (fun ρ ↦ fact A (ρ x) (ρ p) (ρ q) (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have tag := fun n ↦ DefinablePred.eq_const (M := M) (nat_mem n) t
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
      (DefinablePred.ball ht (w+2) (DefinablePred.bex_const ht (nat_mem 2)
        ((recorded_def (d+4) 3 2 1 0).and ((DefinablePred.eq_const (nat_mem 1) 0).iff
          (fact_def ha (x+4) (p+4) (q+4) 3 2 1)))))))))

end TopologyByExample.Forcing.Singular

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularEncode
section _Consolidated_004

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

end

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularDecode
section _Consolidated_005

/-!
# Compatibility implies alignment

The equality of the five relations on the common support gives agreement
of both forcing conditions, freshness of changed vertices, the same
repetitions among the slots and agreement of all prescribed slot bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod)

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

private theorem tuple_mem (h : ZFSet.IsFunc n A x) {i} (hi : i ∈ n) :
    pair i (apply x i) ∈ x :=
  pair_apply_mem (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hi)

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
    exact ⟨_, apply_mem_codomain hx hi, tuple_mem hx hi, he.symm ▸ tuple_mem hx hj⟩

private theorem slot_iff (hx : ZFSet.IsFunc n A x) (hp : IsFunction p)
    {i j b} (hi : i ∈ n) (hb : pair (pair (apply x i) j) b ∈ p) :
    fact A x p q (zfNat 4) i j ↔ b = zfNat 1 := by
  simp only [fact, zfNat_injective.eq_iff, OfNat.ofNat_ne_zero, false_and,
    OfNat.ofNat_ne_one, Nat.succ_ne_self, true_and, Nat.reduceEqDiff, false_or]
  constructor
  · rintro ⟨a, _, ha, h⟩
    exact hp.2 _ _ _ hb ((apply_eq_of_mem (isFunction_of_isFunc hx) ha).symm ▸ h)
  · rintro rfl
    exact ⟨_, apply_mem_codomain hx hi, tuple_mem hx hi, hb⟩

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
  have hxu (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (hd.1 (tuple_mem hx hi))
  have hyw (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (he.1 (tuple_mem hy hi))
  have hg (i) (hi : i ∈ n) (a) (hu : a ∈ U) (hw : a ∈ W) :
      pair i a ∈ x ↔ pair i a ∈ y := by
    simpa [fact, zfNat_injective.eq_iff] using hs 2 i (hxu _ hi).1 (hyw _ hi).1 _ hu hw
  refine ⟨⟨agreed hps hps' hpf hpf' hd.2.1 he.2.1 ?_, ?_, ?_, ?_, ?_⟩,
    agreed hqs hqs' hqf hqf' hd.2.2.1 he.2.2.1 ?_⟩
  · simpa [fact, zfNat_injective.eq_iff] using hs 0
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hy)
      ((hg i hi _ (hxu _ hi).2 (vertex_mem he hmem)).mp (tuple_mem hx hi))).symm
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hx)
      ((hg i hi _ (vertex_mem hd hmem) (hyw _ hi).2).mpr (tuple_mem hy hi)))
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

end

end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSplit
section _Consolidated_006

/-!
# A common extension splitting all changed coordinates

First take the union of the two old conditions. Choose a level δ admitting
the desired threshold and strictly above every level used in that union.
The new condition covers the old domain and every tuple vertex through
level δ. Below δ it copies prescribed bits between corresponding vertices.
At δ it gives different bits to every changed pair. The generic branches
therefore match at the required threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A C N n x y p q s δ : ZFSet.{u}}

private theorem union_mem (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Agree p q) : p ∪ q ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨r, hr, hp', hq'⟩ := addOmega1Poset_union_compat ha hp hq h
  have hs : p ∪ q ⊆ r := fun _ hu ↦ (ZFSet.mem_union.mp hu).elim
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hp').2.2 h)
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hq').2.2 h)
  obtain ⟨hrm, hrsub, hrf, hrc⟩ := (mem_addOmega1Poset_P ha).mp hr
  have hm := TransitiveModel.union_mem ((mem_addOmega1Poset_P ha).mp hp).1
    ((mem_addOmega1Poset_P ha).mp hq).1
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨hm, fun _ h ↦ hrsub (hs h), ⟨fun _ h ↦ hrf.1 _ (hs h),
      fun _ _ _ h h' ↦ hrf.2 _ _ _ (hs h) (hs h')⟩,
      isCountableIn_of_subset (dom_mem hm) (dom_mem hrm) ?_ hrc⟩
  intro z hz
  obtain ⟨b, hb⟩ := mem_dom.mp hz
  exact mem_dom.mpr ⟨b, hs hb⟩

private theorem fresh (ha : A ∈ M) (hs : s ∈ (addOmega1Poset M A ha).P)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C) :
    ∃ δ ∈ aleph1In M, δ ∉ ran (dom s) ∧ ZFSet.pair δ N ∈ C := by
  obtain ⟨hm, hsub, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hd : dom s ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    obtain ⟨b, hb⟩ := mem_dom.mp hz
    exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
  have hr : ran (dom s) ⊆ aleph1In M := by
    intro γ hγ
    obtain ⟨a, ha⟩ := mem_ran.mp hγ
    exact (ZFSet.pair_mem_prod.mp (hd ha)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem (dom_mem hm)) hr
    (isCountableIn_fields (dom_mem hm) hd hc).2
  obtain ⟨δ, hδ, hlt, hh⟩ := hcof β hβ
  exact ⟨δ, hδ, fun he ↦ ZFSet.mem_irrefl δ
    ((isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans (hb _ he) hlt), hh⟩

private theorem range_sub (hf : ZFSet.IsFunc n A x) : ran x ⊆ A := by
  intro a ha
  obtain ⟨i, hi⟩ := mem_ran.mp ha
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

private theorem assign (ha : A ∈ M) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ TransitiveModel.funsIn M n A) (hy : y ∈ TransitiveModel.funsIn M n A)
    (hs : s ∈ (addOmega1Poset M A ha).P) (h : AgreesOnSlots n x y s)
    (hδ : δ ∈ aleph1In M) (hd : δ ∉ ran (dom s)) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, s ⊆ r ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      ∀ a ∈ ran x ∪ ran y, ∀ γ ∈ insert δ δ,
        ZFSet.pair a γ ∈ val G (bitsName D (ZFSet.prod A (aleph1In M))) ↔
        MarkBit n x y s δ (ZFSet.pair a γ) := by
  have ht := TransitiveModel.trans (M := M)
  have hm := ht TransitiveModel.omega_mem hn
  obtain ⟨hxm, fx⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  obtain ⟨hym, fy⟩ := (TransitiveModel.mem_funsIn hm ha).mp hy
  obtain ⟨hsm, hsub, hf, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hv := TransitiveModel.union_mem (ran_mem hxm) (ran_mem hym)
  have hdm := ht aleph1In_mem hδ
  have hdm' := TransitiveModel.insert_mem hdm hdm
  let T := dom s ∪ ZFSet.prod (ran x ∪ ran y) (insert δ δ)
  have htm : T ∈ M := TransitiveModel.union_mem (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm')
  have htc : IsCountableIn M T := isCountableIn_union (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm') hc (isCountableIn_prod hv hdm'
      (isCountableIn_union (ran_mem hxm) (ran_mem hym)
        (isCountableIn_ran_of_tuple hn ha hx) (isCountableIn_ran_of_tuple hn ha hy))
      (isCountableIn_insert hdm hdm (isCountableIn_of_mem_aleph1In hδ)))
  have hts : T ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨b, hb⟩ := mem_dom.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
    obtain ⟨a, hA, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.mem_union.mp hA).elim (fun h ↦ range_sub fx h) (fun h ↦ range_sub fy h), ?_⟩
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    · exact hδ
    exact isOrdinal_aleph1In.isTransitive.mem_trans hγ hδ
  obtain ⟨r, hr, hdr, hbit⟩ := exists_bits ha htm hts htc
    (definable_markBit hm hxm hym hsm hdm fx fy)
  refine ⟨r, hr, ?_, fun G hg hrg a hA γ hγ ↦ ?_⟩
  · intro z hz
    obtain ⟨u, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    have hu : u ∈ T := ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨b, hz⟩))
    exact (hbit u hu b hb).mpr (markBit_preserves hf h hd hz)
  have hz : ZFSet.pair a γ ∈ T := ZFSet.mem_union.mpr
    (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hA, hγ⟩))
  obtain ⟨b, hb⟩ := mem_dom.mp (hdr.symm ▸ hz : ZFSet.pair a γ ∈ dom r)
  have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P ha).mp hr).2.1 hb)).2
  exact (mem_bitsName_iff hg hrg hb).trans ((hbit _ hz b hb').mp hb)

/-- A common extension producing simultaneous high splits in all differing slots. -/
theorem split_aligned (ha : A ∈ M)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C)
    (hn : n ∈ ZFSet.omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hy : y ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Aligned n x y p q) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, D.Le r p ∧ D.Le r q ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      Match (aleph1In M) (val G (bitsName D (ZFSet.prod A (aleph1In M)))) C N n x y := by
  have hs := union_mem ha hp hq h.agree
  obtain ⟨δ, hδ, hd, hh⟩ := fresh ha hs hcof
  have hf := ((mem_addOmega1Poset_P ha).mp hs).2.2.1
  obtain ⟨r, hr, hsr, hbit⟩ := assign ha hn hx hy hs (h.agreesOnSlots hf) hδ hd
  refine ⟨r, hr, (addOmega1Poset_le_iff ha).mpr
    ⟨hr, hp, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inl h))⟩,
    (addOmega1Poset_le_iff ha).mpr ⟨hr, hq, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inr h))⟩,
    fun G hg hrg i hi γ hγ he hn' ↦ ?_⟩
  have hne : apply x i ≠ apply y i := fun he ↦ hn' (he ▸ Iff.rfl)
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  have fx := ((TransitiveModel.mem_funsIn hm ha).mp hx).2
  have fy := ((TransitiveModel.mem_funsIn hm ha).mp hy).2
  have hb := hbit G hg hrg
  have h₁ := hb _ (ZFSet.mem_union.mpr (Or.inl (tuple_mem_ran fx hi)))
  have h₂ := hb _ (ZFSet.mem_union.mpr (Or.inr (tuple_mem_ran fy hi)))
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ)
      (isOrdinal_aleph1In.mem hδ) with hlt | rfl | hgt
  · have hγ' : γ ∈ insert δ δ := ZFSet.mem_insert_of_mem _ hlt
    exact (hn' ((h₁ γ hγ').trans
      ((h.markBit_below fx fy hi hne hlt).trans (h₂ γ hγ').symm))).elim
  · exact hh
  · have hδ' : δ ∈ insert δ δ := ZFSet.mem_insert _ _
    exact (h.markBit_split fy hi hne hd ((h₁ δ hδ').symm.trans
      ((he δ hgt).trans (h₂ δ hδ')))).elim

assert_standard_axioms split_aligned

end TopologyByExample.Forcing.Singular

end

end _Consolidated_006

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularRich
section _Consolidated_007

/-!
# Richness with Cohen labels after countably closed forcing

In the ground model take all possible tuples forced to appear with a
Cohen label below one condition forcing badness. Code each witness by a
condition in a larger countably closed Cohen order. Compatible codes give
a simultaneous split, so codes for distinct tuples are incompatible. The
chain condition bounds the whole ground set of possible tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private def Witness (D : ForcingPoset V) (p₀ τ x q p : ZFSet.{u}) : Prop :=
  D.Le p p₀ ∧ ForcesMem D p (check D.one (pair x q)) τ

private theorem witness_def (D : ForcingPoset V) {p₀ τ : ZFSet.{u}}
    (hp : p₀ ∈ D.P) (hτ : τ ∈ V) (x q p : ℕ) :
    DefinablePred V (fun ρ ↦ Witness D p₀ τ (ρ x) (ρ q) (ρ p)) := by
  have ht := TransitiveModel.trans (M := V)
  have hn := TransitiveModel.nonempty (M := V)
  have hl : DefinablePred V (fun ρ ↦ D.Le (ρ p) p₀) :=
    ((Delta0Pred.pair_mem_const ht hn D.le_mem (p+1) 0).spec (ht D.P_mem hp)).toDefinable
  have hx : DefinablePred V (fun ρ ↦ ∃ z ∈ V, z = pair (ρ x) (ρ q) ∧
      ForcesMem D (ρ p) (check D.one z) τ) :=
    DefinablePred.ex ((Delta0Pred.isPair ht hn (x+1) (q+1) 0).toDefinable.and
      ((labelled_definable D hτ).reindex (fun | 0 => p+1 | _ => 0)))
  refine hl.and (hx.of_iff fun ρ hρ ↦ ?_)
  exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
    fun hf ↦ ⟨_, TransitiveModel.pair_mem (hρ x) (hρ q), rfl, hf⟩⟩

/-- Arbitrarily many branches and any set of Cohen labels are allowed. -/
theorem richWith_generic (M : CTM.{u}) (hch : CHIn M.carrier)
    {A K C : ZFSet.{u}} (ha : A ∈ M.carrier) (hk : K ∈ M.carrier)
    (hc : C ∈ M.carrier)
    (hcof : ∀ N ∈ omega, ∀ β ∈ aleph1In M.carrier,
      ∃ γ ∈ aleph1In M.carrier, β ∈ γ ∧ pair γ N ∈ C)
    {G : Set ZFSet.{u}} (hg : IsGeneric (addOmega1Poset M.carrier A ha) G) :
    let D := addOmega1Poset M.carrier A ha
    let Q := cohenPoset M.carrier K hk
    let H := aleph1In M.carrier
    RichWith (M.extend D hg).carrier A H (val G (bitsName D (prod A H))) C Q.P Q.le := by
  intro D Q H n hn N hN S hs hsub hbad
  let E := (M.extend D hg).carrier
  have hME : M.carrier ⊆ E := subset_genericExtension D hg.one_mem
  have ht := TransitiveModel.trans (M := M.carrier)
  have hnm := ht TransitiveModel.omega_mem hn
  have hNm := ht TransitiveModel.omega_mem hN
  have hsE := hs
  obtain ⟨τ, hτ, hname, rfl⟩ := hs
  obtain ⟨p₀, hp₀, hforce⟩ := force_bad M D hg aleph1In_mem
    (bitsName_mem D (TransitiveModel.prod_mem ha aleph1In_mem))
    (isName_bitsName D _) hc Q.P_mem Q.le_mem hNm hnm hτ hname hbad
  have hpD : p₀ ∈ D.P := hg.subset hp₀
  let U := TransitiveModel.funsIn M.carrier n A
  have hu : U ∈ M.carrier := TransitiveModel.funsIn_mem hnm ha
  let X := ZFSet.sep (fun x ↦ ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p) U
  have hdef : Definable1 M.carrier (fun x ↦ ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p) :=
    DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht D.P_mem
      (witness_def D hpD hτ 2 1 0))
  have hX : X ∈ M.carrier := TransitiveModel.sep_mem_of_definable hdef hu
  let R (x d : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ p ∈ D.P, Witness D p₀ τ x q p ∧
    ∃ W ∈ M.carrier, Records A W x p q d
  have hr : Definable2 M.carrier R :=
    DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht D.P_mem
      ((witness_def D hpD hτ 2 1 0).and (DefinablePred.ex (records_def ha 0 3 1 2 4))))
  let F := addOmega1Poset M.carrier _ (labels_mem (ambient_mem ha hk))
  have hcode : ∀ x ∈ X, ∃ d ∈ F.P, R x d := by
    intro x hx
    obtain ⟨hxu, q, hq, p, hp, hw⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨d, hd, hrec⟩ := exists_records ha hk hn hxu hp hq
    exact ⟨d, hd, q, hq, p, hp, hw, hrec⟩
  have hread {x q p : ZFSet.{u}} (hx : x ∈ U) (hq : q ∈ Q.P)
      (hw : Witness D p₀ τ x q p) {J : Set ZFSet.{u}} (hj : IsGeneric D J) (hp : p ∈ J) :
      pair x q ∈ val J τ := by
    have hm := TransitiveModel.pair_mem (ht hu hx) (ht Q.P_mem hq)
    have h := (truth_mem hj (check_mem D.one_mem hm) hτ (isName_check D.one_mem_P _)
      hname).mpr ⟨_, hp, hw.2⟩
    rwa [val_check hj.one_mem] at h
  have hbound : HasInjectionIn M.carrier X H := by
    refine bound_by_cc F (addOmega1Poset_aleph2_cc_of_ch hch _) hX hr hcode ?_
    rintro x hx y hy d _ e _ ⟨q, hq, p, hp, hw, W, _, hd⟩
      ⟨q', hq', p', hp', hw', W', _, he⟩ hcomp
    have hxu : x ∈ U := (ZFSet.mem_sep.mp hx).1
    have hyu : y ∈ U := (ZFSet.mem_sep.mp hy).1
    obtain ⟨hal, hag⟩ := aligned_of_compat ha hk (labels_mem (ambient_mem ha hk))
      ((TransitiveModel.mem_funsIn hnm ha).mp hxu).2
      ((TransitiveModel.mem_funsIn hnm ha).mp hyu).2 hp hp' hq hq' hd he hcomp
    obtain ⟨r, hr, hrp, hrp', hm⟩ := split_aligned ha (hcof N hN) hn hxu hyu hp hp' hal
    obtain ⟨J, hj, hrj⟩ := exists_generic M D hr
    have hpj := hj.upward hrj hp hrp
    have hpj' := hj.upward hrj hp' hrp'
    exact hforce J hj (hj.upward hpj hpD hw.1) x q hq (hread hxu hq hw hj hpj)
      y q' hq' (hread hyu hq' hw' hj hpj') (cohenPoset_union_compat hk hq hq' hag)
      (hm J hj hrj)
  refine hasInjectionIn_trans (dom_mem hsE) (hME hX) (hME aleph1In_mem)
    (hasInjectionIn_of_subset (dom_mem hsE) ?_) (hbound.in_larger_model hME)
  intro x hx
  obtain ⟨q, hq⟩ := mem_dom.mp hx
  obtain ⟨hxE, hqQ⟩ := ZFSet.pair_mem_prod.mp (hsub hq)
  obtain ⟨hxe, hfun⟩ := (TransitiveModel.mem_funsIn (hME hnm) (hME ha)).mp hxE
  have hxm := tuple_ground hn ha hxe hfun
  have hpair := TransitiveModel.pair_mem hxm (ht Q.P_mem hqQ)
  have hv : val G (check D.one (pair x q)) ∈ val G τ := by rwa [val_check hg.one_mem]
  obtain ⟨s, hsg, hf⟩ := (truth_mem hg (check_mem D.one_mem hpair) hτ
    (isName_check D.one_mem_P _) hname).mp hv
  obtain ⟨p, hp, hps, hp₀'⟩ := hg.compat hsg hp₀
  exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_funsIn hnm ha).mpr ⟨hxm, hfun⟩,
    q, hqQ, p, hp, hp₀', hf.mono hps⟩

assert_standard_axioms richWith_generic

end TopologyByExample.Forcing.Singular

end

end _Consolidated_007

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularExtension
section _Consolidated_008

/-!
# High-splitting families in the two forcing extensions

Start with CH and add branches indexed by any set containing the first
singular cardinal. Next add a prescribed number of Cohen reals. In the
last extension restrict to the first ℵ_ω branches. The small prefix
lists from the intermediate model still suffice there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}}

private theorem rich_subset {A B H R C : ZFSet.{u}} (h : Rich M A H R C) (hs : B ⊆ A) :
    Rich M B H R C := by
  intro n hn N hN S hS hf
  refine h n hn N hN S hS (fun x hx ↦ ⟨?_, (hf x hx).2⟩)
  intro z hz
  obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp ((hf x hx).1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hs ha⟩

private theorem levels_subset {N : Set ZFSet.{u}} (hmn : M ⊆ N)
    {A B H R : ZFSet.{u}} (hs : B ⊆ A) (h : SmallLevels M A H R) :
    SmallLevels N B H R := by
  intro β hβ
  obtain ⟨P, hp, hi, ht⟩ := h β hβ
  exact ⟨P, hmn hp, hi.in_larger_model hmn, fun x hx ↦ ht x (hs hx)⟩

/-- The family sentence holds after adding the specified number of reals. -/
def AfterCohen (n : ℕ) (M : CTM.{u}) : Prop :=
  ∀ G : Set ZFSet.{u}, ∀ hG : IsGeneric
    (cohenPoset M.carrier (alephNatIn M.carrier n) (alephNatIn_mem n)) G,
    Satisfies (M.extend _ hG).carrier familySentence

theorem afterCohen_of_generic (n : ℕ) (M : CTM.{u}) (hch : CHIn M.carrier)
    (A : ZFSet.{u}) (ha : A ∈ M.carrier) (hs : alephOmegaIn M.carrier ⊆ A)
    (G : Set ZFSet.{u}) (hg : IsGeneric (addOmega1Poset M.carrier A ha) G) :
    AfterCohen n (M.extend _ hg) := by
  let D := addOmega1Poset M.carrier A ha
  let N := M.extend D hg
  let H := aleph1In M.carrier
  let K := alephNatIn M.carrier n
  have hk : K ∈ M.carrier := alephNatIn_mem n
  have hm : M.carrier ⊆ N.carrier := subset_genericExtension D hg.one_mem
  have hcc : HasAleph2CC M.carrier D := addOmega1Poset_aleph2_cc_of_ch hch ha
  have hcl : IsCountablyClosedIn M.carrier D := addOmega1Poset_isCountablyClosed ha
  have hk' : alephNatIn N.carrier n = K :=
    aleph2CC_and_countablyClosed_preserves_alephNat M D hcl hcc hg n
  have hh : aleph1In N.carrier = H := countablyClosed_aleph1In_eq M D hcl hg
  have hA : alephOmegaIn N.carrier = alephOmegaIn M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M D hcl hcc hg
  let R := val G (bitsName D (ZFSet.prod A H))
  have hr : R ∈ N.carrier := ⟨_, bitsName_mem D (TransitiveModel.prod_mem ha aleph1In_mem),
    isName_bitsName D _, rfl⟩
  obtain ⟨C, hc, hbc, hcof⟩ := exists_colors M.carrier
  have hsep : Separated A H R := separated_of_generic ha hg (fun _ h ↦ mem_bitsName hg h)
  have hl : SmallLevels N.carrier A H R := hh ▸
    smallLevels_of_ch (countablyClosed_preserves_chIn M D hcl hg hch) (hm ha) hr
  let Q := cohenPoset N.carrier (alephNatIn N.carrier n) (alephNatIn_mem n)
  have hw : RichWith N.carrier A H R C Q.P Q.le := by
    have hraw := richWith_generic M hch ha hk hc hcof hg
    obtain ⟨he, he'⟩ := cohen_absolute hm hk
    have hq : Q = cohenPoset N.carrier K (hm hk) := by
      unfold Q
      congr 1
    rw [hq, he, he']
    exact hraw
  intro J hj
  let L := N.extend Q hj
  have hnl : N.carrier ⊆ L.carrier := subset_genericExtension Q hj.one_mem
  have hccc : HasCCC N.carrier Q := cohenPoset_hasCCC (alephNatIn_mem n)
  have hrich := rich_of_richWith N Q hj (hm ha) (hm aleph1In_mem) hr (hm hc) hw
  rw [satisfies_familySentence_iff]
  unfold ExistsFamilyIn
  rw [ccc_alephOmegaIn_eq N Q hccc hj, ccc_aleph1In_eq N Q hccc hj, hA, hh]
  exact ⟨R, hnl hr, C, hnl (hm hc), hbc, fun a h b h' ↦ hsep a (hs h) b (hs h'),
    levels_subset hnl hs hl, rich_subset hrich hs⟩

assert_standard_axioms afterCohen_of_generic

end TopologyByExample.Forcing.Singular

end

end _Consolidated_008

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularModel
section _Consolidated_009

/-!
# A simultaneous model for the branch family and the power inequalities

The countably closed stage which raises the power of ℵ₁ also produces
the family of branches. Its strengthened splitting property survives
the later addition of Cohen reals in the required form. The resulting
model witnesses all four statements together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open TopologyByExample.Cardinals ZFFormula

/-- One model realizes the power comparisons and the splitting family. -/
theorem exists_ctm_singular_peak (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence :=
  exists_ctm_large_power_peak_with n (AfterCohen (n + 3)) (fun E ↦ Satisfies E familySentence)
    (afterCohen_of_generic (n + 3)) (fun _ h _ ↦ h)

/-- The branch family, the continuum and both upper gaps are jointly consistent. -/
def singularFamilyPeakConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω))) where
  sentence := (continuumAtSentence 7).and (powerAleph1GeDoubleSuccSentence.and
    ((.not powerAleph1EqPowerContinuumSentence : ZFFormula).and familySentence))
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      (and_congr satisfies_powerAleph1LtPowerContinuumSentence_univ_iff
        (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)))
  model := exists_ctm_singular_peak.{0} 4

/-- The same model also witnesses the two hypotheses used for the branch construction. -/
def singularFamilyConsistentWithZFC :
    ConsistentWithZFC (Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      (𝔠 : Cardinal.{0}) = Cardinal.aleph 7) where
  sentence := familySentence.and (continuumAtSentence 7)
  isSentence := rfl
  faithful := and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
    (satisfies_continuumAtSentence_univ_iff 7)
  model := by
    obtain ⟨M, hc, _, _, hf⟩ := exists_ctm_singular_peak.{0} 4
    exact ⟨M, hf, hc⟩

assert_standard_axioms singularFamilyPeakConsistentWithZFC
assert_standard_axioms singularFamilyConsistentWithZFC

end TopologyByExample.Forcing.Singular

end

end _Consolidated_009

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularCountablePower
section _Consolidated_010

/-!
# Lower bounds on the countable power of ℵ_ω

A single family of sentences compares the set of ω-sequences in ℵ_ω with any
finite iterate of its cardinal successor. The ambient interpretation uses the
bijection between functions and their graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- In the model, there are at least ℵ_(ω+n) sequences in ℵ_ω. -/
def CountablePowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) : Prop :=
  HasInjectionIn M ((cardSuccIn M)^[n] (alephOmegaIn M))
    (TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M))

theorem iter_cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) (n : ℕ) :
    (cardSuccIn M)^[n] a ∈ M := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact cardSuccIn_mem ih

/-- The zeroth variable is the nth cardinal successor of the ith. -/
def iterSuccF : ℕ → ℕ → ZFFormula
  | 0, i => .eq 0 i
  | n + 1, i => .ex (.and (iterSuccF n (i + 1)) (isCardSuccF 0 1))

theorem iterSuccF_freeBound (n i : ℕ) : (iterSuccF n i).freeBound = i + 1 := by
  induction n generalizing i with
  | zero =>
    rw [iterSuccF, freeBound]
    omega
  | succ n ih =>
    rw [iterSuccF, freeBound, freeBound, ih, show (isCardSuccF 0 1).freeBound = 2 from rfl]
    omega

theorem realize_iterSuccF (n : ℕ) {i : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hi : ρ i ∈ M) (h : ρ 0 ∈ M) :
    Realize M (iterSuccF n i) ρ ↔ ρ 0 = (cardSuccIn M)^[n] (ρ i) := by
  induction n generalizing i ρ with
  | zero => rfl
  | succ n ih =>
    rw [iterSuccF, realize_ex, Function.iterate_succ_apply']
    constructor
    · rintro ⟨k, hk, he, hs⟩
      rw [ih (by simpa using hi) hk] at he
      rw [realize_isCardSuccF hk (by simpa using h)] at hs
      simp only [envCons_zero, envCons_succ] at he hs
      exact hs.trans (congrArg (cardSuccIn M) he)
    · intro he
      have hk := iter_cardSuccIn_mem hi n
      refine ⟨_, hk, (ih (by simpa using hi) hk).mpr rfl, ?_⟩
      exact (realize_isCardSuccF hk (by simpa using h)).mpr he

/-- A sentence comparing the countable power of ℵ_ω with ℵ_(ω+n). -/
def countablePowerSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isAlephOmegaF 1 0)
      (.ex (.and (isFunsInF 2 1 0)
        (.ex (.and (iterSuccF n 2) (hasInjectionF 0 1))))))))

theorem isSentence_countablePowerSentence (n : ℕ) :
    (countablePowerSentence n).IsSentence := by
  simp only [IsSentence, countablePowerSentence, freeBound, iterSuccF_freeBound]
  rfl

theorem satisfies_countablePowerSentence_iff (n : ℕ) :
    Satisfies M (countablePowerSentence n) ↔ CountablePowerIn M n := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hF := TransitiveModel.funsIn_mem hW hA
  have hK := iter_cardSuccIn_mem hA n
  unfold Satisfies countablePowerSentence CountablePowerIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, f, hfM, hf, k, hkM, hk, hinj⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isAlephOmegaF rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isFunsInF (by simpa using hW) (by simpa using hA) hfM] at hf
    simp only [envCons_zero, envCons_succ] at hf
    subst f
    rw [realize_iterSuccF n (by simpa using hA) hkM] at hk
    simp only [envCons_zero, envCons_succ] at hk
    subst k
    rw [realize_hasInjectionF hT hK (by simpa using hF)] at hinj
    exact hinj
  · intro hinj
    refine ⟨_, hW, (realize_isOmega_iff hT hW).mpr rfl,
      _, hA, (realize_isAlephOmegaF rfl hA).mpr rfl,
      _, hF, (realize_isFunsInF (by simpa using hW) (by simpa using hA) hF).mpr rfl,
      _, hK, (realize_iterSuccF n (by simpa using hA) hK).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hK (by simpa using hF)).mpr hinj

/-- The full universe contains the graph of every function between two sets. -/
theorem card_funsIn_univ (a b : ZFSet.{u}) :
    (TransitiveModel.funsIn Set.univ a b).card = b.card ^ a.card := by
  have h {f : ZFSet.{u}} : f ∈ TransitiveModel.funsIn Set.univ a b ↔ ZFSet.IsFunc a b f :=
    (TransitiveModel.mem_funsIn (Set.mem_univ a) (Set.mem_univ b)).trans
      (and_iff_right (Set.mem_univ _))
  let e : TransitiveModel.funsIn Set.univ a b ≃ (a → b) :=
    { toFun := fun f x ↦ ⟨apply f.val x.val, apply_mem_codomain
        (h.mp f.property) x.property⟩
      invFun := fun g ↦ ⟨funGraph a (fun x ↦ (g x).val),
        h.mpr (isFunc_funGraph fun x ↦ (g x).property)⟩
      left_inv := fun f ↦ Subtype.ext (funGraph_apply_eq (h.mp f.property))
      right_inv := fun g ↦ funext fun x ↦ Subtype.ext (apply_funGraph _ x.property) }
  rw [← Cardinal.lift_inj.{u, u + 1}, ← ZFSet.cardinalMk_coe_sort,
    Cardinal.mk_congr e, ← Cardinal.power_def, ZFSet.cardinalMk_coe_sort,
    ZFSet.cardinalMk_coe_sort, Cardinal.lift_power]

theorem card_iter_cardSuccIn_univ (n : ℕ) (a : ZFSet.{u}) :
    ((cardSuccIn Set.univ)^[n] a).card = Order.succ^[n] a.card := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord, ih]

theorem satisfies_countablePowerSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{u}) (countablePowerSentence (n + 1)) ↔
      Order.succ^[n] (Cardinal.aleph.{u} ω) < (Cardinal.aleph.{u} ω) ^ ℵ₀ := by
  rw [satisfies_countablePowerSentence_iff, CountablePowerIn, hasInjectionIn_univ_iff,
    card_funsIn_univ, card_iter_cardSuccIn_univ, card_alephOmegaIn_univ,
    card_omega, Function.iterate_succ_apply', Order.succ_le_iff]

end TopologyByExample.Forcing.Singular

end

end _Consolidated_010

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBoundSentence
section _Consolidated_011

/-!
# A sentence for the countable power bound

For every cardinal strictly above the continuum require an injection
of the set of its countable sequences into a finite iterate of its cardinal successor.
Comparing injections in both directions expresses the strict inequality.
In the full universe, counting function graphs gives the corresponding
cardinal inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- With κ in slot zero and ω in slot two, bound κ to the countable power. -/
def upperAtF (n : ℕ) : ZFFormula :=
  .ex (.and (isFunsInF 3 1 0) (.ex (.and (iterSuccF n 2) (hasInjectionF 1 0))))

private theorem realize_upperAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}} (hκ : ρ 0 ∈ M) (hw : ρ 2 ∈ M) :
    Realize M (upperAtF n) ρ ↔
      HasInjectionIn M (TransitiveModel.funsIn M (ρ 2) (ρ 0)) ((cardSuccIn M)^[n] (ρ 0)) := by
  have hT := TransitiveModel.trans (M := M)
  have hF := TransitiveModel.funsIn_mem hw hκ
  have hs := iter_cardSuccIn_mem hκ n
  unfold upperAtF
  constructor
  · rintro ⟨F, hFM, hfe, s, hsM, hse, h⟩
    rw [realize_isFunsInF (by simpa using hw) (by simpa using hκ) hFM] at hfe
    rw [realize_iterSuccF n (by simpa using hκ) hsM] at hse
    rw [realize_hasInjectionF hT (by simpa using hFM) hsM] at h
    simp only [envCons_zero, envCons_succ] at hfe hse h
    rwa [hfe, hse] at h
  · intro h
    exact ⟨_, hF, (realize_isFunsInF (by simpa using hw) (by simpa using hκ) hF).mpr rfl,
      _, hs, (realize_iterSuccF n (by simpa using hκ) hs).mpr rfl,
      (realize_hasInjectionF hT (by simpa using hF) hs).mpr h⟩

/-- The countable power bound with a finite iterate of the cardinal successor. -/
def IterBound (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) ((cardSuccIn M)^[n] κ)

/-- Quantify over cardinals above the reals in slot zero, with ω in slot one. -/
def aboveContinuumAtF (n : ℕ) : ZFFormula :=
  .all (.imp (isCardinalF 0) (.imp (.mem 2 0) (.imp (hasInjectionF 1 0)
    (.imp (.not (hasInjectionF 0 1)) (upperAtF n)))))

private theorem realize_aboveContinuumAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}}
    (hω : ρ 1 = ZFSet.omega) (hR : ρ 0 = TransitiveModel.powersetIn M ZFSet.omega) :
    Realize M (aboveContinuumAtF n) ρ ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hw : ρ 1 ∈ M := hω.symm ▸ TransitiveModel.omega_mem
  have hr : ρ 0 ∈ M := hR.symm ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  rw [aboveContinuumAtF, realize_all, IterBound]
  refine forall_congr' fun κ ↦ imp_congr_right fun hκ ↦ ?_
  rw [realize_imp, realize_isCardinalF hκ, realize_imp, realize_mem, realize_imp,
    realize_hasInjectionF hT (by simpa using hr) hκ, realize_imp, realize_not,
    realize_hasInjectionF hT hκ (by simpa using hr), realize_upperAtF n hκ (by simpa using hw)]
  simp only [envCons_zero, envCons_succ, hω, hR]

/-- A closed formula for the bound on powers of all cardinals above the continuum. -/
def iterBoundSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0) (aboveContinuumAtF n))))

theorem isSentence_iterBoundSentence (n : ℕ) : (iterBoundSentence n).IsSentence := by
  simp only [IsSentence, iterBoundSentence, aboveContinuumAtF, upperAtF,
    ZFFormula.all, ZFFormula.imp, freeBound, iterSuccF_freeBound]
  rfl

theorem satisfies_iterBoundSentence_iff (n : ℕ) :
    Satisfies M (iterBoundSentence n) ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR := TransitiveModel.powersetIn_mem hW
  unfold Satisfies iterBoundSentence
  constructor
  · rintro ⟨w, hw, he, R, hr, hrw, h⟩
    rw [realize_isOmega_iff hT hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isPowersetF (by simpa using hW) hr] at hrw
    exact (realize_aboveContinuumAtF n rfl hrw).mp h
  · exact fun h ↦ ⟨_, hW, (realize_isOmega_iff hT hW).mpr rfl,
      _, hR, (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      (realize_aboveContinuumAtF n rfl rfl).mpr h⟩

private theorem initial_cardinal (κ : Cardinal.{u}) :
    IsCardinalIn (Set.univ : Set ZFSet.{u}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hi ↦ ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hi
  exact (Cardinal.lt_ord.mp ho).not_ge hi

theorem satisfies_iterBoundSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{u}) (iterBoundSentence n) ↔
      ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ^[n] κ := by
  rw [satisfies_iterBoundSentence_iff]
  constructor
  · intro h κ hk
    have hw : ZFSet.omega ∈ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_mem_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_lt_ord.mpr (Cardinal.aleph0_le_continuum.trans_lt hk)
    have hi := h _ (Set.mem_univ _) (initial_cardinal κ) hw
    simp only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_funsIn_univ,
      card_omega, card_iter_cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord] at hi
    exact hi hk.le hk.not_ge
  · intro h κ _ _ _ _ hn
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega] at hn
    rw [hasInjectionIn_univ_iff, card_funsIn_univ, card_omega, card_iter_cardSuccIn_univ]
    exact h _ (lt_of_not_ge hn)

/-- The one-successor instance of the upper bound on countable sequences. -/
abbrev upperF : ZFFormula := upperAtF 1

/-- Restrict the one-successor bound to cardinals above the reals. -/
abbrev aboveContinuumF : ZFFormula := aboveContinuumAtF 1

/-- The sentence for the one-successor countable power bound. -/
abbrev boundSentence : ZFFormula := iterBoundSentence 1

theorem isSentence_boundSentence : boundSentence.IsSentence := rfl

theorem satisfies_boundSentence_iff : Satisfies M boundSentence ↔ Bound M :=
  satisfies_iterBoundSentence_iff 1

theorem satisfies_boundSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{u}) boundSentence ↔ CountablePowerBound.{u} :=
  satisfies_iterBoundSentence_univ_iff 1

assert_standard_axioms satisfies_iterBoundSentence_univ_iff
assert_standard_axioms satisfies_boundSentence_iff
assert_standard_axioms satisfies_boundSentence_univ_iff

end TopologyByExample.Forcing.Singular

end

end _Consolidated_011

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularExact
section _Consolidated_012

/-!
# The countable power bound holds in the same model as the splitting family

The first two forcings add no countable sequences of ordinals. In the last
extension, each sequence of ordinals is contained in a countable set in the
previous model. This gives the countable power bound above the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

/-- Joint model certificate for the positive hypotheses of the 2822 profiles
and the arithmetic obstruction to every remaining profile. -/
def exactSpectrumConsistentWithZFC :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph ω))) ∧ CountablePowerBound.{0}) where
  sentence := singularFamilyPeakConsistentWithZFC.sentence.and boundSentence
  isSentence := rfl
  faithful := and_congr singularFamilyPeakConsistentWithZFC.faithful
    satisfies_boundSentence_univ_iff
  model := by
    obtain ⟨N, hc, hp, hlt, hf, hb⟩ := exists_ctm_large_power_peak_with.{0} 4 (AfterCohen 7)
      (fun E ↦ Satisfies E familySentence ∧ Satisfies E boundSentence)
      (afterCohen_of_generic 7) (fun M h ho G hG ↦ ⟨h G hG,
        satisfies_boundSentence_iff.mpr
          (bound_ccc M _ (cohenPoset_hasCCC (alephNatIn_mem 7)) hG ho)⟩)
    exact ⟨N, ⟨hc, hp, hlt, hf⟩, hb⟩

assert_standard_axioms exactSpectrumConsistentWithZFC

end TopologyByExample.Forcing.Singular

end

end _Consolidated_012

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularRelative
section _Consolidated_013

/-!
# Preserving a lower bound for the countable power of ℵ_ω

Assume a countable transitive model with CH and enough countable sequences
in ℵ_ω. In the extension adding subsets of ω₁ and then Cohen reals, the old
sequences still furnish the lower bound. This gives a relative consistency
transfer. The existence of the initial model is an explicit hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open TopologyByExample.Cardinals ZFFormula

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- The old functions remain functions on the same sets in a larger model. -/
theorem funsIn_subset (h : M ⊆ N) {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    TransitiveModel.funsIn M a b ⊆ TransitiveModel.funsIn N a b := by
  intro f hf
  obtain ⟨hm, hfun⟩ := (TransitiveModel.mem_funsIn ha hb).mp hf
  exact (TransitiveModel.mem_funsIn (h ha) (h hb)).mpr ⟨h hm, hfun⟩

private theorem succ_chain (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) :
    IsCardinalIn M ((cardSuccIn M)^[n] (alephOmegaIn M)) ∧
      aleph1In M ⊆ (cardSuccIn M)^[n] (alephOmegaIn M) := by
  induction n with
  | zero => exact ⟨isCardinalIn_alephOmegaIn, alephNatIn_subset_alephOmegaIn 1⟩
  | succ n ih =>
    have h := iter_cardSuccIn_mem (M := M) alephOmegaIn_mem n
    rw [Function.iterate_succ_apply']
    exact ⟨isCardinalIn_cardSuccIn h, fun _ hx ↦ (isOrdinal_cardSuccIn h).isTransitive _
      (mem_cardSuccIn_of_isOrdinal h ih.1.1) (ih.2 hx)⟩

/-- A lower bound for the number of countable sequences survives any
extension that preserves ℵ_ω and the relevant successor operation. -/
theorem CountablePowerIn.preserve {n : ℕ} (hp : CountablePowerIn M n)
    (h : M ⊆ N) (ha : alephOmegaIn N = alephOmegaIn M)
    (hs : ∀ {κ}, κ ∈ M → IsCardinalIn M κ → aleph1In M ⊆ κ →
      cardSuccIn N κ = cardSuccIn M κ) :
    CountablePowerIn N n := by
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have he (k : ℕ) : (cardSuccIn N)^[k] (alephOmegaIn M) =
      (cardSuccIn M)^[k] (alephOmegaIn M) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact hs (iter_cardSuccIn_mem hA k) (succ_chain M k).1 (succ_chain M k).2
  unfold CountablePowerIn at hp ⊢
  rw [ha, he]
  have hF := h (TransitiveModel.funsIn_mem hW hA)
  exact hasInjectionIn_trans (h (iter_cardSuccIn_mem hA n)) hF
    (TransitiveModel.funsIn_mem (h hW) (h hA)) (hp.in_larger_model h)
    (hasInjectionIn_of_subset hF (funsIn_subset h hW hA))

/-- Starting with CH and a specified supply of countable sequences, add
a splitting family and raise the continuum to ℵ_(k+1). -/
theorem exists_ctm_singular_gap (k n : ℕ) (M : CTM.{u}) (hch : CHIn M.carrier)
    (hp : CountablePowerIn M.carrier n) :
    ∃ L : CTM.{u}, Satisfies L.carrier familySentence ∧
      Satisfies L.carrier (continuumAtSentence (k + 1)) ∧
      Satisfies L.carrier (countablePowerSentence n) := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let P := addOmega1Poset M.carrier (alephOmegaIn M.carrier) hA
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hch hA
  have hcl : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hA
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hpN : CountablePowerIn N.carrier n := hp.preserve
    (subset_genericExtension P hG.one_mem)
    (aleph2CC_and_countablyClosed_preserves_alephOmega M P hcl hcc hG)
    (aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hcl hcc hG)
  have hchN : CHIn N.carrier := countablyClosed_preserves_chIn M P hcl hG hch
  have hα := alephNatIn_mem (M := N.carrier) (k + 1)
  let Q := cohenPoset N.carrier (alephNatIn N.carrier (k + 1)) hα
  have hccc : HasCCC N.carrier Q := cohenPoset_hasCCC hα
  obtain ⟨J, hJ, _⟩ := exists_generic N Q Q.one_mem_P
  let L := N.extend Q hJ
  have hpL : CountablePowerIn L.carrier n := hpN.preserve
    (subset_genericExtension Q hJ.one_mem) (ccc_alephOmegaIn_eq N Q hccc hJ)
    (fun hm hc _ ↦ ccc_cardSuccIn_eq N Q hccc hJ hm hc)
  exact ⟨L, afterCohen_of_generic (k + 1) M hch _ hA (fun _ h ↦ h) G hG J hJ,
    (satisfies_continuumAtSentence_iff _).mpr
      (cohenPoset_alephNat_continuumEqAlephNat_of_ch N hchN k hJ),
    (satisfies_countablePowerSentence_iff n).mpr hpL⟩

/-- Conditional on an initial model with CH and ℵ_(ω+n+1) many countable
sequences in ℵ_ω, retain that lower bound together with the branch family
and continuum ℵ₇. -/
def singularFamilyGapConsistentWithZFC (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC (Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      (𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ^[n] (Cardinal.aleph.{0} ω) < (Cardinal.aleph.{0} ω) ^ ℵ₀) where
  sentence := familySentence.and ((continuumAtSentence 7).and (countablePowerSentence (n + 1)))
  isSentence := by
    change max 0 (max 0 (countablePowerSentence (n + 1)).freeBound) = 0
    rw [show (countablePowerSentence (n + 1)).freeBound = 0 from
      isSentence_countablePowerSentence (n + 1)]
    rfl
  faithful := and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
    (and_congr (satisfies_continuumAtSentence_univ_iff 7)
      (satisfies_countablePowerSentence_univ_iff n))
  model := by
    obtain ⟨M, hch, hp⟩ := h
    exact exists_ctm_singular_gap 6 (n + 1) M hch hp

assert_standard_axioms singularFamilyGapConsistentWithZFC

end TopologyByExample.Forcing.Singular

end

end _Consolidated_013

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularPeakGap
section _Consolidated_014

/-!
# Simultaneous relative consistency with a high countable power

Assume an initial countable transitive model with CH, 2^ℵ₁ = ℵ₂ and
a prescribed supply of countable sequences in ℵ_ω. Take δ = ℵ_(ω+1),
κ = 2^δ and Λ = κ⁺ in this model. The choice of κ ensures that it absorbs
the ℵ₁ power and is at least ℵ_(ω+2).

Add Λ subsets of ω₂, then κ subsets of ω₁, then ℵ₇ Cohen reals. The final
model has the splitting family, 𝔠 = ℵ₇ and ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠.
The old sequences still give the original lower bound for (ℵ_ω)^ℵ₀.
The initial model is a hypothesis throughout this argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

private theorem reverse_cardIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {A : ZFSet.{u}} (hA : A ∈ M) : HasInjectionIn M (cardIn M A) A := by
  refine hasInjectionIn_of_not_exists_lt_card (cardIn_mem hA) (isCardinalIn_cardIn hA) hA ?_
  exact fun h ↦ ZFSet.mem_irrefl _
    ((cardIn_mem_iff hA (cardIn_mem hA) (isOrdinal_cardIn hA)).mpr h)

private theorem initial_bounds (M : CTM.{u}) :
    ∃ κ ∈ M.carrier, IsCardinalIn M.carrier κ ∧ alephOmegaIn M.carrier ⊆ κ ∧
      cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) ⊆ κ ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd := isCardinalIn_cardSuccIn hA
  have hAδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let κ := cardIn M.carrier (TransitiveModel.powersetIn M.carrier δ)
  have hP := TransitiveModel.powersetIn_mem hδ
  have hκ : κ ∈ M.carrier := cardIn_mem hP
  have hc := isCardinalIn_cardIn hP
  have hi := hasInjectionIn_trans (cardSuccIn_mem hδ) hP hκ
    (hasInjectionIn_cardSuccIn_powersetIn hδ) (hasInjectionIn_cardIn hP)
  have hδκ : cardSuccIn M.carrier δ ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hδ) hc.1 with h | he | h
    · exact hc.1.isTransitive _ h
    · rw [he]
    exact ((isCardinalIn_cardSuccIn hδ).2 _ h hi).elim
  exact ⟨κ, hκ, hc, fun _ hx ↦ hδκ ((isOrdinal_cardSuccIn hδ).isTransitive _
    (mem_cardSuccIn_of_isOrdinal hδ hd.1) (hAδ hx)), hδκ,
    powerSet_absorbs_aleph1 hδ hd (fun _ h ↦ hAδ (alephNatIn_subset_alephOmegaIn 1 h))
      hκ (reverse_cardIn hP) (hasInjectionIn_cardIn hP)⟩

/-- Raise both higher powers and the continuum while retaining the old
lower bound on the number of countable sequences in ℵ_ω. The predicate
U can carry a further assumption through both countably closed steps,
with V its consequence in the last ccc extension. -/
theorem exists_ctm_singular_peak_gap_with (k n : ℕ) (M : CTM.{u})
    (hCH : CHIn M.carrier) (hp : PowerOneLeTwoIn M.carrier) (hs : CountablePowerIn M.carrier n)
    (U : CTM.{u} → Prop) (V : Set ZFSet.{u} → Prop) (hU : U M)
    (hclosed : ∀ (A : CTM.{u}) (P : ForcingPoset A.carrier), IsCountablyClosedIn A.carrier P →
      ∀ {G : Set ZFSet.{u}}, ∀ hG : IsGeneric P G, U A → U (A.extend P hG))
    (hfinal : ∀ (A : CTM.{u}) (P : ForcingPoset A.carrier), HasCCC A.carrier P →
      ∀ {G : Set ZFSet.{u}}, ∀ hG : IsGeneric P G, U A → V (A.extend P hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (k + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence ∧ Satisfies N.carrier (countablePowerSentence n) ∧
      V N.carrier := by
  obtain ⟨κ, hκ, hc, hΩ, hi, hpow⟩ := initial_bounds M
  let Λ := cardSuccIn M.carrier κ
  have hΛ : Λ ∈ M.carrier := cardSuccIn_mem hκ
  have hκΛ : κ ∈ Λ := mem_cardSuccIn_of_isOrdinal hκ hc.1
  obtain ⟨N, hch, ⟨hsN, hUN⟩, hk, hl, hck, hcl, hΩN, he, hpN, hL⟩ :=
    exists_ctm_peak_first_from M hCH hp hκ hc hΛ (isCardinalIn_cardSuccIn hκ) hκΛ hΩ hpow
      (fun N ↦ CountablePowerIn N.carrier n ∧ U N) (fun _ hG ↦ ⟨hs.preserve
        (subset_genericExtension _ hG.one_mem)
        (addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG)
        (addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG),
        hclosed M _ (addOmega2Poset_countablyClosed hΛ) hG hU⟩)
  have hiN : HasInjectionIn N.carrier
      (cardSuccIn N.carrier (cardSuccIn N.carrier (alephOmegaIn N.carrier))) κ := by
    refine hasInjectionIn_of_subset (cardSuccIn_mem (cardSuccIn_mem alephOmegaIn_mem)) ?_
    rw [he]
    exact hi
  let P := addOmega1Poset N.carrier κ hk
  have hcc : HasAleph2CC N.carrier P := addOmega1Poset_aleph2_cc_of_ch hch hk
  have hclo := addOmega1Poset_isCountablyClosed hk
  obtain ⟨L, ⟨hw, hsL, hUL⟩, hchL, _, c, hcm, d, hdm, hccard, hdcard, hcd, ha, hlow, hu, hdl⟩ :=
    exists_ctm_peak_second_from N hch hk hl hck hcl hκΛ hΩN hiN hpN hL
      (fun L ↦ AfterCohen (k + 3) L ∧ CountablePowerIn L.carrier n ∧ U L)
      (fun G hG ↦ ⟨afterCohen_of_generic (k + 3) N hch κ hk hΩN G hG,
        hsN.preserve (subset_genericExtension P hG.one_mem)
          (aleph2CC_and_countablyClosed_preserves_alephOmega N P hclo hcc hG)
          (aleph2CC_and_countablyClosed_preserves_cardSuccIn N P hclo hcc hG),
        hclosed N _ hclo hG hUN⟩)
  refine exists_ctm_peak_final_from k L hchL hcm hdm hccard hdcard hcd ha hlow hu hdl
    (fun E ↦ Satisfies E familySentence ∧ Satisfies E (countablePowerSentence n) ∧ V E) ?_
  intro G hG
  let Q := cohenPoset L.carrier (alephNatIn L.carrier (k + 3)) (alephNatIn_mem (k + 3))
  have hccc : HasCCC L.carrier Q := cohenPoset_hasCCC (alephNatIn_mem _)
  exact ⟨hw G hG, (satisfies_countablePowerSentence_iff n).mpr
    (hsL.preserve (subset_genericExtension Q hG.one_mem) (ccc_alephOmegaIn_eq L Q hccc hG)
      (fun hm hcard _ ↦ ccc_cardSuccIn_eq L Q hccc hG hm hcard)), hfinal L Q hccc hG hUL⟩

/-- Raise both higher powers and the continuum while retaining the old
lower bound on the number of countable sequences in ℵ_ω. -/
theorem exists_ctm_singular_peak_gap (k n : ℕ) (M : CTM.{u})
    (hCH : CHIn M.carrier) (hp : PowerOneLeTwoIn M.carrier) (hs : CountablePowerIn M.carrier n) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (k + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence ∧ Satisfies N.carrier (countablePowerSentence n) := by
  obtain ⟨N, hc, hl, hu, hf, hseq, _⟩ := exists_ctm_singular_peak_gap_with k n M hCH hp hs
    (fun _ ↦ True) (fun _ ↦ True) trivial (by intros; trivial) (by intros; trivial)
  exact ⟨N, hc, hl, hu, hf, hseq⟩

/-- The combined certificate requires an initial model with local cardinal
arithmetic at ℵ₀ and ℵ₁ and a lower bound at ℵ_ω. -/
def singularFamilyPeakGapConsistentWithZFC (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      Order.succ^[n] (Cardinal.aleph.{0} ω) < (Cardinal.aleph.{0} ω) ^ ℵ₀) where
  sentence := (continuumAtSentence 7).and (powerAleph1GeDoubleSuccSentence.and
    ((.not powerAleph1EqPowerContinuumSentence : ZFFormula).and
      (familySentence.and (countablePowerSentence (n + 1)))))
  isSentence := by
    change max 0 (max 0 (max 0 (max 0 (countablePowerSentence (n + 1)).freeBound))) = 0
    rw [show (countablePowerSentence (n + 1)).freeBound = 0 from
      isSentence_countablePowerSentence (n + 1)]
    rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      (and_congr satisfies_powerAleph1LtPowerContinuumSentence_univ_iff
        (and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
          (satisfies_countablePowerSentence_univ_iff n))))
  model := by
    obtain ⟨M, hCH, hp, hs⟩ := h
    exact exists_ctm_singular_peak_gap 4 (n + 1) M hCH hp hs

assert_standard_axioms exists_ctm_singular_peak_gap_with
assert_standard_axioms exists_ctm_singular_peak_gap
assert_standard_axioms singularFamilyPeakGapConsistentWithZFC

end TopologyByExample.Forcing.Singular

end

end _Consolidated_014

-- Source: TopologyByExample.Forcing.Examples.PFAImpliesOCA
section _Consolidated_015

/-!
# `PFA` implies the full Open Coloring Axiom inside a countable transitive model

`pfaIn_implies_ocaAleph1In` (in `PFAModel`) proves Todorčević's theorem `PFA → OCA` inside a
countable transitive model `M` for sets `X ⊆ ω^ω` of size at most `ℵ₁`: it collapses `𝒫(ω)` to
`ω₁` by the `σ`-closed poset `collapsePoset`, builds in the extension (where `CH` holds) a ccc poset
of finite `K₀`-homogeneous subsets of `X`, and applies `PFA` in `M` to the two-step iteration. The
size restriction enters only through a ground-model injection `X → ω₁` used to index the
`ℵ₁` dense sets.

This file removes the restriction. After the collapse, `X ⊆ ω^ω` has size at most `ℵ₁` in every
generic extension, because `CH` holds there; a name `Ė` for an injection `X → ω₁` in the extension
replaces the ground injection. The ccc poset, its density property and the name `Ė` are mixed
along one maximal antichain into a single `ForcedPosetData`. The dense sets ask a condition to
decide that some point of the generic homogeneous set has `Ė`-value at least `γ`, and the
extracted homogeneous set is uncountable because two compatible conditions cannot force different
values of `Ė` at the same point.

## Main results

* `ZFFormula.ocaInjF`, `ZFFormula.ocaGoodPosetNamedF`: the first-order description of the forced
  poset together with the named function `X → ω₁`.
* `collapsePoset_oca_namedForcedPosetData`: the forced poset over `collapsePoset` and the name `Ė`.
* `oca_twoStep_named_dense_family`: the `ℵ₁` dense subsets of the two-step iteration.
* `pfaIn_implies_ocaIn`: `PFAIn M → OCAIn M` for every countable transitive model `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section PFAImpliesOCA

/-! ### Auxiliary facts -/

/-- Every countable subset of `aleph1In M` is bounded below `aleph1In M`. -/
theorem exists_mem_aleph1In_forall_mem_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ aleph1In M) (hSCnt : IsCountableIn M S) :
    ∃ γ ∈ aleph1In M, ∀ α ∈ S, α ∈ γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let u := ZFSet.sUnion S
  have huM : u ∈ M := TransitiveModel.sUnion_mem hSM
  have huOrd : ZFSet.IsOrdinal u :=
    isOrdinal_sUnion fun α hα => isOrdinal_aleph1In.mem (hSSub hα)
  have huCnt : IsCountableIn M u :=
    isCountableIn_sUnion_of_isCountableIn hSM hSCnt
      fun α hα => isCountableIn_of_mem_aleph1In (hSSub hα)
  have hu1 : u ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous huOrd (isOrdinal_aleph1In (M := M)) with
        hlt | hEq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (hEq ▸ huCnt)).elim
    · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1M huM
        (fun _ hz => huOrd.isTransitive.mem_trans hz hgt) huCnt)).elim
  have hSucc : insert u u ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 u hu1
  refine ⟨insert u u, hSucc, fun α hαS => ?_⟩
  have hαLe : α ⊆ u := fun z hz => ZFSet.mem_sUnion.mpr ⟨α, hαS, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous
      ((isOrdinal_aleph1In (M := M)).mem (hSSub hαS)) huOrd with hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl u (hαLe hgt)).elim

/-- Under `CH`, every subset of `ω^ω` in `M` injects into `ω₁` inside `M`. -/
theorem hasInjectionIn_aleph1In_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {X : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    HasInjectionIn M X (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) := fun f hf => by
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hW).mp (hXSub hf)
    refine (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => ?_, hfF.2⟩
    obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, omega_subset_aleph1In hm⟩
  exact hasInjectionIn_trans hXM (TransitiveModel.funsIn_mem hW h1M) h1M
    (hasInjectionIn_of_subset hXM hSub) (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

/-- The singleton of a point of `X` is a finite subset of `X`. -/
theorem singleton_mem_ocaFinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {X x : ZFSet.{u}}
    (hXM : X ∈ M) (hx : x ∈ X) : ({x} : ZFSet.{u}) ∈ ocaFinSubsetsIn M X := by
  have hxM : x ∈ M := TransitiveModel.trans hXM hx
  refine (mem_ocaFinSubsetsIn hXM).mpr ⟨TransitiveModel.singleton_mem hxM,
    fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hx, ?_⟩
  have : ({x} : ZFSet.{u}) = insert x ∅ := by ext z; simp
  rw [this]
  exact isFiniteIn_insert hxM (TransitiveModel.empty_mem M) isFiniteIn_empty

/-- Split a function `f : A → D₁ × D₂` in `M` into its two coordinate functions in `M`. -/
theorem exists_isFunc_fst_snd {M : Set ZFSet.{u}} [TransitiveModel M]
    {A D₁ D₂ f : ZFSet.{u}} (hAM : A ∈ M) (h1M : D₁ ∈ M) (h2M : D₂ ∈ M) (hfM : f ∈ M)
    (hfF : ZFSet.IsFunc A (ZFSet.prod D₁ D₂) f) :
    ∃ f₁ f₂ : ZFSet.{u}, f₁ ∈ M ∧ f₂ ∈ M ∧ ZFSet.IsFunc A D₁ f₁ ∧ ZFSet.IsFunc A D₂ f₂ ∧
      ∀ a ∈ A, ZFSet.pair a (ZFSet.pair (apply f₁ a) (apply f₂ a)) ∈ f := by
  have h12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem h1M h2M
  let f₁ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ x ∈ D₁, pr = ZFSet.pair a x ∧
    ∃ y ∈ D₂, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₁)
  let f₂ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ y ∈ D₂, pr = ZFSet.pair a y ∧
    ∃ x ∈ D₁, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₂)
  have hf₁M : f₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair a x ∧
          ∃ y ∈ ρ 3, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h1M)
  have hf₂M : f₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair a y ∧
          ∃ x ∈ ρ 2, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h2M)
  have hAt : ∀ a ∈ A, ∃ x ∈ D₁, ∃ y ∈ D₂, ZFSet.pair a (ZFSet.pair x y) ∈ f := fun a haA => by
    obtain ⟨t, hat, _⟩ := hfF.2 a haA
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfF.1 hat)).2
    exact ⟨x, hx, y, hy, hat⟩
  have hf₁F : ZFSet.IsFunc A D₁ f₁ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun x' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).1⟩
  have hf₂F : ZFSet.IsFunc A D₂ f₂ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun y' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).2⟩
  refine ⟨f₁, f₂, hf₁M, hf₂M, hf₁F, hf₂F, fun a haA => ?_⟩
  obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
  have h1 : apply f₁ a = x := apply_eq_of_mem (isFunction_of_isFunc hf₁F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  have h2 : apply f₂ a = y := apply_eq_of_mem (isFunction_of_isFunc hf₂F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  rwa [h1, h2]

/-- If `σ^G ⊆ A` for a generic `G`, some condition of `G` forces `σ ⊆ Ǎ`. -/
theorem exists_mem_forces_subset_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ A : ZFSet.{u}} (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ) (hAM : A ∈ M.carrier) (h : val G σ ⊆ A) :
    ∃ r ∈ G, Forces P (ZFFormula.subset 0 1) r
      (envCons σ (envCons (check P.one A) (fun _ => ∅))) := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine (truth_lemma hG (ZFFormula.subset 0 1) hρM hρN).mp ?_
  change Realize (M.extend P hG).carrier _ _
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG).carrier))
    (show (val G ∘ ρ) 0 ∈ (M.extend P hG).carrier from ⟨σ, hσM, hσN, rfl⟩)]
  simpa [ρ, val_check hG.one_mem] using h

/-- A condition forcing `σ ⊆ Ǎ` forces `σ` to equal a nice name for a subset of `A`. -/
theorem exists_subCheckPool_forcesEq_of_forces_subset (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A r σ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hrP : r ∈ P.P) (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ)
    (hF : Forces P (ZFFormula.subset 0 1) r (envCons σ (envCons (check P.one A) (fun _ => ∅)))) :
    ∃ τ ∈ subCheckPool P A, ForcesEq P r τ σ := by
  have : TransitiveModel M.carrier := M.model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine exists_subCheckPool_eq M P hAM hrP hσM hσN fun G' hG' hrG' => ?_
  have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρ) :=
    (truth_lemma hG' (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrG', hF⟩
  have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
    (show (val G' ∘ ρ) 0 ∈ (M.extend P hG').carrier from ⟨σ, hσM, hσN, rfl⟩)] at hR
  simpa [ρ, val_check hG'.one_mem] using hR

/-! ### The formula for the named function -/

/-- First-order formula, in the variables of `ocaGoodPosetF`, saying that `ρ 5 = e` is defined
and single-valued with values in `ρ 6 = ω₁` at every point of every member of `ρ 3 = S`. -/
def ZFFormula.ocaInjF : ZFFormula :=
  .and (ball 3 (ball 0 (bex 8 (pairMemF 1 0 8))))
    (ball 3 (ball 0 (ball 8 (ball 9 ((pairMemF 2 1 9).imp ((pairMemF 2 0 9).imp (.eq 1 0)))))))

theorem realize_ocaInjF {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hSM : ρ 3 ∈ M) (heM : ρ 5 ∈ M) (hw1M : ρ 6 ∈ M) :
    Realize M ZFFormula.ocaInjF ρ ↔
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∃ δ ∈ ρ 6, ZFSet.pair x δ ∈ ρ 5) ∧
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∀ δ₁ ∈ ρ 6, ∀ δ₂ ∈ ρ 6,
        ZFSet.pair x δ₁ ∈ ρ 5 → ZFSet.pair x δ₂ ∈ ρ 5 → δ₁ = δ₂) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.ocaInjF
  rw [realize_and]
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    refine exists_congr fun δ => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using heM)]
    rfl
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa using heM),
      realize_pairMemF (by simpa using heM), realize_eq]
    rfl

/-- `ocaGoodPosetF` together with `ocaInjF`: a proper poset of finite `K₀`-homogeneous subsets
of `X`, ordered by `⊇`, dense sets avoiding initial segments of `ρ 5 = e`, and `e` a function
from `X` into `ω₁`. -/
def ZFFormula.ocaGoodPosetNamedF : ZFFormula :=
  .and ZFFormula.ocaGoodPosetF ZFFormula.ocaInjF

/-! ### The forced poset with a named injection -/

/-- For every `r ∈ collapsePoset M`, some `r' ≤ r` and nice names `τP, τLe, τOne, τe` satisfy:
`r'` forces `ocaGoodPosetNamedF` of these names, where `τe` names a function `X → ω₁`. -/
theorem collapsePoset_oca_named_good_dense (M : CTM.{u})
    {X B r : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B)
    (hrP : r ∈ (collapsePoset M.carrier).P) :
    ∃ r' ∈ (collapsePoset M.carrier).P, (collapsePoset M.carrier).Le r' r ∧
      ∃ τP ∈ subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X),
      ∃ τLe ∈ subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X)),
      ∃ τOne ∈ dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)),
      ∃ τe ∈ subCheckPool (collapsePoset M.carrier) (ZFSet.prod X (aleph1In M.carrier)),
        Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF r'
          (envCons τP (envCons τLe (envCons τOne
            (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
              (envCons (check (collapsePoset M.carrier).one B) (envCons τe
                (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                  (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                    (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hSubM : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have hCH : CHIn MG := collapsePoset_CH M hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hNotMG : ¬ OCASigmaK1HomIn MG X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hXM hXSub hNot
  have hSEq : ocaFinSubsetsIn MG X = S := ocaFinSubsetsIn_eq_of_extension M P hG hXM
  have hXSubMG : X ⊆ TransitiveModel.funsIn MG ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx =>
    (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
      ⟨hSubM (hTrans hXM hx),
       ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
         (hXSub hx)).2⟩
  obtain ⟨e', he'MG, he'Inj⟩ := hasInjectionIn_aleph1In_of_chIn hCH (hSubM hXM) hXSubMG
  rw [h1Eq] at he'Inj
  obtain ⟨Q, hQCCC, hQPSubS, hQOpen, hQLe, hQDense⟩ :=
    oca_exists_ccc_poset_of_ch hCH (hSubM hXM) hXSubMG he'MG (h1Eq.symm ▸ he'Inj)
      (hSubM hBM) hBSymm hNotMG
  have hQProp : IsProperIn MG Q := isProperIn_of_hasCCC Q hQCCC
  have hQRaw : IsRawForcingPoset Q.P Q.le Q.one :=
    ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2,
      Q.le_one⟩
  have hQPSub : Q.P ⊆ S := hSEq ▸ hQPSubS
  have hQLeSub : Q.le ⊆ ZFSet.prod S S := fun pr hpr => by
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hQPSub hq₁, hQPSub hq₂⟩
  have hQOneS : Q.one ∈ S := hQPSub Q.one_mem_P
  obtain ⟨σP, hσPM, hσPN, hσPV⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hσLeV⟩ := Q.le_mem
  obtain ⟨σe, hσeM, hσeN, hσeV⟩ := he'MG
  let τOne := check P.one Q.one
  have hτOneM : τOne ∈ M.carrier := check_mem P.one_mem (hTrans hSM hQOneS)
  have hτOneN : IsName P.P τOne := isName_check P.one_mem_P Q.one
  have hτOneDom : τOne ∈ dom (check P.one S) := mem_dom_check_iff.mpr ⟨Q.one, hQOneS, rfl⟩
  -- Conditions in `G` forcing `σP ⊆ Š`, `σLe ⊆ (S × S)ˇ`, `σe ⊆ (X × ω₁)ˇ`.
  obtain ⟨r₁, hr₁G, hr₁F⟩ := exists_mem_forces_subset_check M P hG hσPM hσPN hSM
    (by rw [hσPV]; exact hQPSub)
  obtain ⟨r₂, hr₂G, hr₂F⟩ := exists_mem_forces_subset_check M P hG hσLeM hσLeN
    (TransitiveModel.prod_mem hSM hSM) (by rw [hσLeV]; exact hQLeSub)
  obtain ⟨r₄, hr₄G, hr₄F⟩ := exists_mem_forces_subset_check M P hG hσeM hσeN hX1M
    (by rw [hσeV]; exact he'Inj.1.1)
  let ρGood := envCons σP (envCons σLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons σe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρGoodM : ∀ i, ρGood i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hσeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρGoodN : ∀ i, IsName P.P (ρGood i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hσeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  have hRealGood : Realize MG ZFFormula.ocaGoodPosetNamedF (fun i => val G (ρGood i)) := by
    have hEnvEq : (fun i => val G (ρGood i)) =
        envCons Q.P (envCons Q.le (envCons Q.one (envCons S (envCons B (envCons e'
          (envCons (aleph1In M.carrier) (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hσPV
      · exact hσLeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hσeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have he'MG : e' ∈ MG := ⟨σe, hσeM, hσeN, hσeV⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hSubM hBM) he'MG (hSubM h1M),
      realize_ocaInjF (by simpa using hSubM hSM) (by simpa using he'MG)
        (by simpa using hSubM h1M)]
    refine ⟨⟨⟨hQRaw, ?_⟩, hQPSub, hQOpen, hQLe, fun γ hγ => hQDense γ (h1Eq.symm ▸ hγ)⟩, ?_, ?_⟩
    · have hQEq : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hQRaw = Q := by
        cases Q; rfl
      rwa [hQEq]
    · intro q hq x hx
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, hxδ, _⟩ := he'Inj.1.2 x hxX
      exact ⟨δ, (ZFSet.pair_mem_prod.mp (he'Inj.1.1 hxδ)).2, hxδ⟩
    · intro q hq x hx δ₁ _ δ₂ _ h₁ h₂
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, _, hUniq⟩ := he'Inj.1.2 x hxX
      exact (hUniq δ₁ h₁).trans (hUniq δ₂ h₂).symm
  obtain ⟨r₃, hr₃G, hr₃F⟩ :=
    (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mp hRealGood
  -- Combine `r, r₁, r₂, r₃, r₄ ∈ G` into a single `r' ∈ G`.
  obtain ⟨r12, hr12G, hr12_1, hr12_2⟩ := hG.directed hr₁G hr₂G
  obtain ⟨r3r, hr3rG, hr3r_3, hr3r_r⟩ := hG.directed hr₃G hrG
  obtain ⟨r124, hr124G, hr124_12, hr124_4⟩ := hG.directed hr12G hr₄G
  obtain ⟨r', hr'G, hr'124, hr'3r⟩ := hG.directed hr124G hr3rG
  have hr'P : r' ∈ P.P := hG.subset hr'G
  have hr'r : P.Le r' r := hr'3r.trans hr3r_r
  have hr'1 : P.Le r' r₁ := hr'124.trans (hr124_12.trans hr12_1)
  have hr'2 : P.Le r' r₂ := hr'124.trans (hr124_12.trans hr12_2)
  have hr'3 : P.Le r' r₃ := hr'3r.trans hr3r_3
  have hr'4 : P.Le r' r₄ := hr'124.trans hr124_4
  obtain ⟨τP, hτPPool, hτPEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hSM hr'P hσPM hσPN (hr₁F.mono hr'1)
  obtain ⟨τLe, hτLePool, hτLeEq⟩ := exists_subCheckPool_forcesEq_of_forces_subset M P
    (TransitiveModel.prod_mem hSM hSM) hr'P hσLeM hσLeN (hr₂F.mono hr'2)
  obtain ⟨τe, hτePool, hτeEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hX1M hr'P hσeM hσeN (hr₄F.mono hr'4)
  have hτPM : τP ∈ M.carrier := hTrans (subCheckPool_mem P hSM) hτPPool
  have hτPN : IsName P.P τP := isName_of_mem_subCheckPool P hSM hτPPool
  have hτLeM : τLe ∈ M.carrier :=
    hTrans (subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)) hτLePool
  have hτLeN : IsName P.P τLe :=
    isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM) hτLePool
  have hτeM : τe ∈ M.carrier := hTrans (subCheckPool_mem P hX1M) hτePool
  have hτeN : IsName P.P τe := isName_of_mem_subCheckPool P hX1M hτePool
  let ρNice := envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons τe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρNiceM : ∀ i, ρNice i ∈ M.carrier := fun
    | 0 => hτPM | 1 => hτLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hτeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρNiceN : ∀ i, IsName P.P (ρNice i) := fun
    | 0 => hτPN | 1 => hτLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hτeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  refine ⟨r', hr'P, hr'r, τP, hτPPool, τLe, hτLePool, τOne, hτOneDom, τe, hτePool, ?_⟩
  rw [forces_iff_forall_generic M P ZFFormula.ocaGoodPosetNamedF hr'P hρNiceM hρNiceN]
  intro G' hG' hr'G'
  have hEqP : val G' τP = val G' σP :=
    (truth_eq hG' hτPM hσPM hτPN hσPN).mpr ⟨r', hr'G', hτPEq⟩
  have hEqLe : val G' τLe = val G' σLe :=
    (truth_eq hG' hτLeM hσLeM hτLeN hσLeN).mpr ⟨r', hr'G', hτLeEq⟩
  have hEqE : val G' τe = val G' σe :=
    (truth_eq hG' hτeM hσeM hτeN hσeN).mpr ⟨r', hr'G', hτeEq⟩
  have hEnv' : (val G' ∘ ρNice) = (val G' ∘ ρGood) := by
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | i
    · exact hEqP
    · exact hEqLe
    · rfl
    · rfl
    · rfl
    · exact hEqE
    · rfl
  rw [hEnv']
  exact (truth_lemma hG' ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mpr
    ⟨r', hr'G', hr₃F.mono hr'3⟩

/-- Definability of "`t` is a quadruple `(((τP, τLe), τOne), τe)` of names from `D₁, …, D₄`
and `p` forces `φ` at the environment `τP, τLe, τOne, cS, cB, τe, c1, cF`". -/
theorem definable2_exists_quadruple_forces {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (φ : ZFFormula) {D₁ D₂ D₃ D₄ cS cB c1 cF : ZFSet.{u}}
    (hD₁M : D₁ ∈ M) (hD₂M : D₂ ∈ M) (hD₃M : D₃ ∈ M) (hD₄M : D₄ ∈ M)
    (hcSM : cS ∈ M) (hcBM : cB ∈ M) (hc1M : c1 ∈ M) (hcFM : cF ∈ M) :
    Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem hD₁M hD₂M
  have hP123M : ZFSet.prod (ZFSet.prod D₁ D₂) D₃ ∈ M := TransitiveModel.prod_mem hP12M hD₃M
  let params : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => cS | 3 => cB | 4 => c1 | 5 => cF | _ => ∅
  have hFDef : DefinablePred M (fun ρ =>
      Forces P φ (ρ 0)
        (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB (envCons (ρ 4)
          (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
    refine ⟨(ZFFormula.forcesF φ).reindex
        (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
             | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13),
      params, fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | i
        · exact P.P_mem
        · exact P.le_mem
        · exact hcSM
        · exact hcBM
        · exact hc1M
        · exact hcFM
        · exact TransitiveModel.empty_mem M,
      fun ρ hρ => ?_⟩
    rw [realize_reindex]
    have hEnv : (interleave ρ params ∘
        fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
            | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13) =
        envCons P.P (envCons P.le (envCons (ρ 0)
          (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB
            (envCons (ρ 4) (envCons c1 (envCons cF (fun _ => ∅))))))))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;>
        simp [interleave, params, envCons]
    rw [hEnv]
    exact (realize_forcesF P φ (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hρ 1
      · exact hρ 2
      · exact hρ 3
      · exact hcSM
      · exact hcBM
      · exact hρ 4
      · exact hc1M
      · exact hcFM
      · exact TransitiveModel.empty_mem M)).symm
  have hGood' : Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        (∃ w ∈ ZFSet.prod D₁ D₂, w = ZFSet.pair τP τLe ∧
          ∃ v ∈ ZFSet.prod (ZFSet.prod D₁ D₂) D₃, v = ZFSet.pair w τOne ∧
            t = ZFSet.pair v τe) ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) :=
    (DefinablePred.bex_const hTrans hD₁M
      (DefinablePred.bex_const hTrans hD₂M
        (DefinablePred.bex_const hTrans hD₃M
          (DefinablePred.bex_const hTrans hD₄M
            ((Delta0Pred.bex_const hTrans hP12M
                ((Delta0Pred.isPair hTrans hNe 4 3 0).and
                  (Delta0Pred.bex_const hTrans hP123M
                    ((Delta0Pred.isPair hTrans hNe 1 3 0).and
                      (Delta0Pred.isPair hTrans hNe 0 2 7))))).toDefinable.and
              (hFDef.reindex
              (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hGood'.of_iff fun ρ _ => ?_
  refine exists_congr fun τP => and_congr_right fun h1 =>
    exists_congr fun τLe => and_congr_right fun h2 =>
    exists_congr fun τOne => and_congr_right fun h3 =>
    exists_congr fun τe => and_congr_right fun _ => and_congr_left fun _ => ?_
  exact ⟨fun ⟨_, _, hW, _, _, hV, hT⟩ => hW ▸ hV ▸ hT,
    fun hT => ⟨ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, rfl,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, hT⟩⟩

/-- A maximal antichain `A` of `collapsePoset M` and four functions in `M` assigning to each
`a ∈ A` nice names `(τP, τLe, τOne, τe)` such that `a` forces `ocaGoodPosetNamedF` of them. -/
theorem collapsePoset_oca_named_antichain_choice (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ A fP fLe fOne fE : ZFSet.{u},
      A ∈ M.carrier ∧ (collapsePoset M.carrier).IsAntichain A ∧
      (∀ r ∈ (collapsePoset M.carrier).P, ∃ a ∈ A, ∃ w ∈ (collapsePoset M.carrier).P,
        (collapsePoset M.carrier).Le w r ∧ (collapsePoset M.carrier).Le w a) ∧
      fP ∈ M.carrier ∧ fLe ∈ M.carrier ∧ fOne ∈ M.carrier ∧ fE ∈ M.carrier ∧
      ZFSet.IsFunc A
        (subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X)) fP ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X))) fLe ∧
      ZFSet.IsFunc A
        (dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))) fOne ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod X (aleph1In M.carrier))) fE ∧
      ∀ a ∈ A, Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF a
        (envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
          (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
            (envCons (check (collapsePoset M.carrier).one B) (envCons (apply fE a)
              (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                  (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  let PoolE := subCheckPool P (ZFSet.prod X (aleph1In M.carrier))
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : PoolE ∈ M.carrier := subCheckPool_mem P hX1M
  have hP12M : ZFSet.prod PoolP PoolLe ∈ M.carrier := TransitiveModel.prod_mem hPoolPM hPoolLeM
  have hP123M : ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne ∈ M.carrier :=
    TransitiveModel.prod_mem hP12M hPoolOneM
  let Pool := ZFSet.prod (ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne) PoolE
  have hPoolM : Pool ∈ M.carrier := TransitiveModel.prod_mem hP123M hPoolEM
  let cS := check P.one S
  let cB := check P.one B
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  let Good (p t : ZFSet.{u}) : Prop :=
    ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne, ∃ τe ∈ PoolE,
      t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
      Forces P ZFFormula.ocaGoodPosetNamedF p
        (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
          (envCons c1 (envCons cF (fun _ => ∅)))))))))
  have hGoodDef : Definable2 M.carrier Good :=
    definable2_exists_quadruple_forces P ZFFormula.ocaGoodPosetNamedF hPoolPM hPoolLeM hPoolOneM
      hPoolEM hcSM hcBM hc1M hcFM
  -- A maximal antichain `A` of conditions admitting some `t ∈ Pool` with `Good p t`.
  let W := ZFSet.sep (fun p => ∃ t ∈ Pool, Good p t) P.P
  have hWM : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hPoolM
      (hGoodDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset P hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hAIn
  have hADense : ∀ r ∈ P.P, ∃ a ∈ A, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a := fun r hrP => by
    obtain ⟨r', hr'P, hr'r, τP, h1, τLe, h2, τOne, h3, τe, h4, hr'F⟩ :=
      collapsePoset_oca_named_good_dense M hXM hXSub hBM hBSymm hNot hrP
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P,
      ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, h4⟩,
      τP, h1, τLe, h2, τOne, h3, τe, h4, rfl, hr'F⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- Well-order `Pool` to pick a canonical tuple for each `a ∈ A`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPoolM
  let Pick (a t : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ Good a t ∧
      ∀ η ∈ ξ, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hPoolM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  let fT := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ t ∈ Pool, pr = ZFSet.pair a t ∧ Pick a t)
    (ZFSet.prod A Pool)
  have hfTM : fT ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hPoolM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPickDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hAM hPoolM)
  have hPickUniq : ∀ a ∈ A, ∃! t, t ∈ Pool ∧ Pick a t := fun a haA => by
    obtain ⟨_, t₁, ht₁P, hG₁⟩ := ZFSet.mem_sep.mp (hASubW haA)
    obtain ⟨ξ₁, hξ₁γ, hξ₁t₁⟩ := heSurj t₁ ht₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ Pool, ZFSet.pair ξ t ∈ e ∧ Good a t }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀P, hξ₀t₀, hG₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, t₁, ht₁P, hξ₁t₁, hG₁⟩
    have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t' :=
      fun η hη t' ht' hηt' hGt' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, t', ht', hηt', hGt'⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨t₀, ⟨ht₀P, ξ₀, hξ₀γ, hξ₀t₀, hG₀, hMin₀⟩,
      fun t' ⟨ht'P, ξ', hξ'γ, hξ't', hGt', hMin'⟩ => ?_⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin₀ ξ' hlt t' ht'P hξ't' hGt').elim
      · exact heq
      · exact (hMin' ξ₀ hgt t₀ ht₀P hξ₀t₀ hG₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ t' t₀ (hξEq ▸ hξ't') hξ₀t₀
  have hfTFunc : ZFSet.IsFunc A Pool fT := by
    refine ⟨ZFSet.sep_subset, fun a haA => ?_⟩
    obtain ⟨t₀, ⟨ht₀P, hP₀⟩, hUniq⟩ := hPickUniq a haA
    refine ⟨t₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, ht₀P⟩, a, haA, t₀, ht₀P, rfl,
      hP₀⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'P, hEq, hP'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hUniq t' ⟨ht'P, hP'⟩
  -- Split `fT` into its four coordinate functions.
  obtain ⟨f123, fE, hf123M, hfEM, hf123F, hfEF, hSplit1⟩ :=
    exists_isFunc_fst_snd hAM hP123M hPoolEM hfTM hfTFunc
  obtain ⟨f12, fOne, hf12M, hfOneM, hf12F, hfOneF, hSplit2⟩ :=
    exists_isFunc_fst_snd hAM hP12M hPoolOneM hf123M hf123F
  obtain ⟨fP, fLe, hfPM, hfLeM, hfPF, hfLeF, hSplit3⟩ :=
    exists_isFunc_fst_snd hAM hPoolPM hPoolLeM hf12M hf12F
  refine ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, fun a haA => ?_⟩
  obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
  obtain ⟨_, _, _, _, _, hEq, _, _, _, ⟨τP, _, τLe, _, τOne, _, τe, _, rfl, hF⟩, _⟩ :=
    ZFSet.mem_sep.mp hat
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have h1 := (isFunction_of_isFunc hfTFunc).2 a _ _ (hSplit1 a haA) hat
  obtain ⟨h123, hE⟩ := ZFSet.pair_inj.mp h1
  have h2 := apply_eq_of_mem (isFunction_of_isFunc hf123F) (hSplit2 a haA)
  rw [h123] at h2
  obtain ⟨h12, hOne⟩ := ZFSet.pair_inj.mp h2.symm
  have h3 := apply_eq_of_mem (isFunction_of_isFunc hf12F) (hSplit3 a haA)
  rw [h12] at h3
  obtain ⟨hP, hLe⟩ := ZFSet.pair_inj.mp h3.symm
  rwa [hP, hLe, hOne, hE]

/-- **The forced OCA poset with a named injection.** Over `collapsePoset M` there are a
`ForcedPosetData` `Q` and a name `Ė ∈ M` such that in every generic extension `M[G]`: `Q^G` is a
proper poset of finite `K₀`-homogeneous subsets of `X` ordered by `⊇`; `Ė^G` is defined and
single-valued with values in `ω₁` at every point of `X`; and below every condition there is one
containing a point whose `Ė^G`-value is at least any given `γ < ω₁`. -/
theorem collapsePoset_oca_namedForcedPosetData (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier), ∃ E ∈ M.carrier,
      IsName (collapsePoset M.carrier).P E ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
          ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
          ∀ δ₂ ∈ aleph1In M.carrier,
            ZFSet.pair x δ₁ ∈ val G E → ZFSet.pair x δ₂ ∈ val G E → δ₁ = δ₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  have hPoolPM : subCheckPool P S ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : subCheckPool P (ZFSet.prod S S) ∈ M.carrier :=
    subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : dom (check P.one S) ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : subCheckPool P (ZFSet.prod X (aleph1In M.carrier)) ∈ M.carrier :=
    subCheckPool_mem P hX1M
  obtain ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, hForceA⟩ :=
    collapsePoset_oca_named_antichain_choice M hXM hXSub hBM hBSymm hNot
  have hRanPNames : ∀ τ ∈ ran fP, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hSM (ZFSet.pair_mem_prod.mp (hfPF.1 haτ)).2
  have hRanLeNames : ∀ τ ∈ ran fLe, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
      (ZFSet.pair_mem_prod.mp (hfLeF.1 haτ)).2
  have hRanOneNames : ∀ τ ∈ ran fOne, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    obtain ⟨q, _, rfl⟩ := mem_dom_check_iff.mp (ZFSet.pair_mem_prod.mp (hfOneF.1 haτ)).2
    exact isName_check P.one_mem_P q
  have hRanENames : ∀ τ ∈ ran fE, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hX1M (ZFSet.pair_mem_prod.mp (hfEF.1 haτ)).2
  let QP := mixOverAntichain P A fP
  let QLe := mixOverAntichain P A fLe
  let QOne := mixOverAntichain P A fOne
  let QE := mixOverAntichain P A fE
  have hQPM : QP ∈ M.carrier := mixOverAntichain_mem P hAM hfPM
  have hQLeM : QLe ∈ M.carrier := mixOverAntichain_mem P hAM hfLeM
  have hQOneM : QOne ∈ M.carrier := mixOverAntichain_mem P hAM hfOneM
  have hQEM : QE ∈ M.carrier := mixOverAntichain_mem P hAM hfEM
  have hQPN : IsName P.P QP := isName_mixOverAntichain P hRanPNames
  have hQLeN : IsName P.P QLe := isName_mixOverAntichain P hRanLeNames
  have hQOneN : IsName P.P QOne := isName_mixOverAntichain P hRanOneNames
  have hQEN : IsName P.P QE := isName_mixOverAntichain P hRanENames
  -- In every generic extension, `G` meets `A`, and the mixed names satisfy the formula.
  have hEvalGood : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let MG := (M.extend P hG).carrier
      haveI : TransitiveModel MG := (M.extend P hG).model
      ((∃ hRaw : IsRawForcingPoset (val G QP) (val G QLe) (val G QOne),
        IsProperIn MG (mkForcingPosetOfRaw ⟨QP, hQPM, hQPN, rfl⟩ ⟨QLe, hQLeM, hQLeN, rfl⟩
          ⟨QOne, hQOneM, hQOneN, rfl⟩ hRaw)) ∧
      val G QP ⊆ S ∧
      (∀ q ∈ val G QP, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ val G QP, ∀ q₂ ∈ val G QP, ZFSet.pair q₁ q₂ ∈ val G QLe ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ val G QP,
        ∃ q ∈ val G QP, ZFSet.pair q p ∈ val G QLe ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G QE)) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G QE) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier, ∀ δ₂ ∈ aleph1In M.carrier,
        ZFSet.pair x δ₁ ∈ val G QE → ZFSet.pair x δ₂ ∈ val G QE → δ₁ = δ₂) := by
    intro G hG
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hSubM := subset_genericExtension P hG.one_mem
    let DA := ZFSet.sep (fun p => ∃ a ∈ A, P.Le p a) P.P
    have hDAM : DA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hDADense : P.IsDense DA := fun p hp => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hADense p hp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense DA hDAM hDADense
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAAnti.1 haA) hpa
    have hVP : val G QP = val G (apply fP a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfPF) haA ((dom_eq_of_isFunc hfPF).symm ▸ haA) haG
    have hVLe : val G QLe = val G (apply fLe a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfLeF) haA ((dom_eq_of_isFunc hfLeF).symm ▸ haA) haG
    have hVOne : val G QOne = val G (apply fOne a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfOneF) haA ((dom_eq_of_isFunc hfOneF).symm ▸ haA) haG
    have hVE : val G QE = val G (apply fE a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfEF) haA ((dom_eq_of_isFunc hfEF).symm ▸ haA) haG
    let ρA := envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
      (envCons (check P.one S) (envCons (check P.one B) (envCons (apply fE a)
        (envCons (check P.one (aleph1In M.carrier))
          (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
    have hρAM : ∀ i, ρA i ∈ M.carrier := fun
      | 0 => hTrans hPoolPM (apply_mem_codomain hfPF haA)
      | 1 => hTrans hPoolLeM (apply_mem_codomain hfLeF haA)
      | 2 => hTrans hPoolOneM (apply_mem_codomain hfOneF haA)
      | 3 => check_mem P.one_mem hSM | 4 => check_mem P.one_mem hBM
      | 5 => hTrans hPoolEM (apply_mem_codomain hfEF haA)
      | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
      | _ + 8 => TransitiveModel.empty_mem M.carrier
    have hρAN : ∀ i, IsName P.P (ρA i) := fun
      | 0 => isName_of_mem_subCheckPool P hSM (apply_mem_codomain hfPF haA)
      | 1 => isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
          (apply_mem_codomain hfLeF haA)
      | 2 => by
          dsimp only [ρA, envCons]
          obtain ⟨q, _, hEq⟩ := mem_dom_check_iff.mp (apply_mem_codomain hfOneF haA)
          exact hEq ▸ isName_check P.one_mem_P q
      | 3 => isName_check P.one_mem_P S | 4 => isName_check P.one_mem_P B
      | 5 => isName_of_mem_subCheckPool P hX1M (apply_mem_codomain hfEF haA)
      | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
      | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
    have hReal : Realize MG ZFFormula.ocaGoodPosetNamedF (val G ∘ ρA) :=
      (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρAM hρAN).mpr ⟨a, haG, hForceA a haA⟩
    have hEnvEq : (val G ∘ ρA) =
        envCons (val G QP) (envCons (val G QLe) (envCons (val G QOne)
          (envCons S (envCons B (envCons (val G QE) (envCons (aleph1In M.carrier)
            (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hVP.symm
      · exact hVLe.symm
      · exact hVOne.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hVE.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
    have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
    have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
    have hVEM : val G QE ∈ MG := ⟨QE, hQEM, hQEN, rfl⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF hVPM hVLeM hVOneM (hSubM hBM) hVEM (hSubM h1M),
      realize_ocaInjF (M := MG) (show S ∈ MG from hSubM hSM) hVEM
        (show aleph1In M.carrier ∈ MG from hSubM h1M)] at hReal
    exact ⟨hReal.1, hReal.2.1, hReal.2.2⟩
  let QData : ForcedPosetData M P := {
    B := insert QOne (niceNamePool M.carrier P.P QP)
    qP := QP
    qLe := QLe
    qOne := QOne
    B_mem := TransitiveModel.insert_mem hQOneM (niceNamePool_mem P.P_mem hQPM)
    Q_P_mem := hQPM
    Q_le_mem := hQLeM
    Q_one_mem := hQOneM
    B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hQOneN)
      (fun h => ((mem_niceNamePool P.P_mem hQPM).mp h).2.2)
    Q_P_name := hQPN
    Q_le_name := hQLeN
    Q_one_name := hQOneN
    Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
      have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
      have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
      obtain ⟨⟨⟨hRaw, _⟩, _⟩, _⟩ := hEvalGood G hG
      exact ⟨mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw, rfl, rfl, rfl⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      obtain ⟨τ, hτPool, hEq⟩ := niceNamePool_full M P hQPM hQPN r hrP σ hσM hσN hrMem
      exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτPool), hEq⟩
  }
  refine ⟨QData, QE, hQEM, hQEN, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
  have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
  have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
  obtain ⟨⟨⟨hRaw, hProp⟩, hSubS, hOpen, hLe, hDense⟩, hTot, hFun⟩ := hEvalGood G hG
  have hQEq : QData.eval hG = mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw := by
    have h1 := QData.eval_P hG
    have h2 := QData.eval_le hG
    have h3 := QData.eval_one hG
    cases hQ : QData.eval hG
    simp only [hQ] at h1 h2 h3
    congr
  rw [hQEq]
  exact ⟨hProp, hSubS, hOpen, hLe, hDense, hTot, hFun⟩

/-! ### The dense sets and the application of `PFA` -/

/-- Definability of "`p` forces `(x, δ)ˇ ∈ E`" for `x ∈ X` and `δ < ω₁`. -/
theorem definable3_forcesMem_check_pair (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X E : ZFSet.{u}} (hXM : X ∈ M.carrier) (hEM : E ∈ M.carrier) :
    Definable3 M.carrier (fun p x δ => x ∈ X ∧ δ ∈ aleph1In M.carrier ∧
      ForcesMem P p (check P.one (ZFSet.pair x δ)) E) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  have hDomM : dom (check P.one (ZFSet.prod X (aleph1In M.carrier))) ∈ M.carrier :=
    dom_mem (check_mem P.one_mem hX1M)
  have hFM : Definable2 M.carrier (fun p π => ForcesMem P p π E) := by
    let params : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | _ => E
    refine ⟨(ZFFormula.forcesMemF 1 3 0 2 5), params, fun i => by
        rcases i with _ | _ | i <;> [exact P.P_mem; exact P.le_mem; exact hEM],
      fun ρ hρ => ?_⟩
    exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
      (iσ := 2) (iτ := 5) P
      (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
      (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hEM)).symm
  refine ((Delta0Pred.mem_const hXM 1).toDefinable.and
    ((Delta0Pred.mem_const h1M 2).toDefinable.and
      (DefinablePred.bex_const hTrans hX1M
        ((Delta0Pred.isPair hTrans hNe 2 3 0).toDefinable.and
          (DefinablePred.bex_const hTrans hDomM
            (((definable2_check P.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (hFM.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => and_congr_right fun hδ => ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, hF⟩
    exact hF
  · intro hF
    exact ⟨ZFSet.pair (ρ 1) (ρ 2), ZFSet.pair_mem_prod.mpr ⟨hxX, hδ⟩, rfl,
      check P.one (ZFSet.pair (ρ 1) (ρ 2)),
      mem_dom_check_iff.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hxX, hδ⟩, rfl⟩, rfl, hF⟩

/-- Definability of "`x ∈ X` and `p` forces `x̌ ∈ τ`". -/
theorem definable3_forcesMem_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    Definable3 M.carrier (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hFM3 : Definable3 M.carrier (fun p c τ => ForcesMem P p c τ) := by
    let params : ℕ → ZFSet.{u} := fun | 0 => P.P | _ => P.le
    refine ⟨ZFFormula.forcesMemF 1 3 0 2 4, params, fun i => by
        cases i <;> [exact P.P_mem; exact P.le_mem], fun ρ hρ => ?_⟩
    exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
      (iσ := 2) (iτ := 4) P
      (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
      (by change interleave ρ params (2 * 2) ∈ _; rw [interleave_even]; exact hρ 2)).symm
  refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
    (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
      (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        (hFM3.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => ?_
  exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
    fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩

/-- The `ℵ₁` dense subsets `E γ` of `collapsePoset M * Q` used in `pfaIn_implies_ocaIn`: a
condition `(p, τ)` is in `E γ` if `p` forces some `x̌ ∈ τ` and `(x, δ)ˇ ∈ Ė` with `δ ≥ γ`. -/
theorem oca_twoStep_named_dense_family (M : CTM.{u})
    {X E : ZFSet.{u}} (hXM : X ∈ M.carrier) (hEM : E ∈ M.carrier)
    (hEN : IsName (collapsePoset M.carrier).P E)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQDense : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
      (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
        ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
      ∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
        ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) :
    ∃ 𝒟 ∈ M.carrier, HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) ∧
      (∀ γ ∈ aleph1In M.carrier,
        ZFSet.sep (fun pr => ∃ p ∈ (collapsePoset M.carrier).P, ∃ τ ∈ Q.B,
          pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one x) τ ∧
          ∃ δ ∈ aleph1In M.carrier, δ ∉ γ ∧ ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one (ZFSet.pair x δ)) E)
          (twoStepPoset M (collapsePoset M.carrier) Q).P ∈ 𝒟) ∧
      (∀ D ∈ 𝒟, (twoStepPoset M (collapsePoset M.carrier) Q).IsDense D) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := twoStepPoset M P Q
  have hFMemCheckDef := definable3_forcesMem_check M P hXM
  have hFPairDef := definable3_forcesMem_check_pair M P hXM hEM
  let Body (γ pr : ZFSet.{u}) : Prop := ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
    ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧
      ∃ δ ∈ aleph1In M.carrier, δ ∉ γ ∧ ForcesMem P p (check P.one (ZFSet.pair x δ)) E
  let E' (γ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Body γ) R.P
  have hEDef : Definable2 M.carrier Body :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
        (DefinablePred.bex_const hTrans hXM
          ((hFMemCheckDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
            (DefinablePred.bex_const hTrans h1M
              ((Delta0Pred.mem hNe 0 4).toDefinable.not.and
                (hFPairDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n))))))))).of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, Body]
        refine exists_congr fun p => and_congr_right fun _ =>
          exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun x => and_congr_right fun hx => ?_
        refine and_congr (and_iff_right hx) (exists_congr fun δ => and_congr_right fun hδ => ?_)
        exact and_congr_right fun _ => ⟨fun ⟨_, _, hF⟩ => hF, fun hF => ⟨hx, hδ, hF⟩⟩
  have hEMem : ∀ γ ∈ aleph1In M.carrier, E' γ ∈ M.carrier := fun γ hγ =>
    TransitiveModel.sep_mem_of_definable ((hEDef.spec (hTrans h1M hγ)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) R.P_mem
  have hEqDef : Definable2 M.carrier (fun γ D => D = E' γ) := by
    have h1 : Definable2 M.carrier (fun γ D => ∀ pr ∈ D, pr ∈ R.P ∧ Body γ pr) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const R.P_mem 0).toDefinable.and
        (hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have h2 : Definable2 M.carrier (fun γ D => ∀ pr ∈ R.P, Body γ pr → pr ∈ D) :=
      (DefinablePred.ball_const hTrans R.P_mem
        ((hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
          (Delta0Pred.mem hNe 0 2).toDefinable)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (h1.and h2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext pr; rw [ZFSet.mem_sep]
      exact ⟨fun h => hf pr h, fun ⟨hR, hB⟩ => hb pr hR hB⟩
    · intro hEq; dsimp only at hEq; rw [hEq]
      exact ⟨fun pr h => ZFSet.mem_sep.mp h, fun pr hR hB => ZFSet.mem_sep.mpr ⟨hR, hB⟩⟩
  let 𝒟 := ZFSet.sep (fun D => ∃ γ ∈ aleph1In M.carrier, D = E' γ)
    (TransitiveModel.powersetIn M.carrier R.P)
  have h𝒟M : 𝒟 ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h1M hEqDef).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem R.P_mem)
  have hEIn : ∀ γ ∈ aleph1In M.carrier, E' γ ∈ 𝒟 := fun γ hγ => ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩, γ, hγ, rfl⟩
  have h𝒟Inj : HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) := by
    let g := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M.carrier, ∃ D ∈ 𝒟,
        pr = ZFSet.pair γ D ∧ D = E' γ) (ZFSet.prod (aleph1In M.carrier) 𝒟)
    have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans h1M (DefinablePred.bex_const hTrans h𝒟M
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hEqDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem h1M h𝒟M)
    refine hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩,
      fun D hD => ?_⟩
    · refine ⟨E' γ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hEIn γ hγ⟩, γ, hγ, E' γ, hEIn γ hγ, rfl, rfl⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
    · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨γ, hγ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hD⟩, γ, hγ, E' γ, hD, rfl, rfl⟩⟩
  refine ⟨𝒟, h𝒟M, h𝒟Inj, hEIn, fun D hD => ?_⟩
  obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
  intro pr hpr
  obtain ⟨_, p, hpP, τ, hτB, rfl, hMem⟩ := ZFSet.mem_sep.mp (show pr ∈ twoStepP M P Q from hpr)
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hpP
  have hτVal : val G τ ∈ (Q.eval hG).P := by
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG, hMem⟩
  obtain ⟨hSubS, hDenseQ, hTot⟩ := hQDense G hG
  obtain ⟨q, hqP, hqLe, x, hxq, hxNo⟩ := hDenseQ γ hγ (val G τ) hτVal
  have hqS : q ∈ S := hSubS hqP
  have hqM : q ∈ M.carrier := hTrans hSM hqS
  have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hqS).2.1 hxq
  have hxM : x ∈ M.carrier := hTrans hXM hxX
  obtain ⟨δ, hδ1, hxδ⟩ := hTot q hqS x hxq
  have hδγ : δ ∉ γ := fun h => hxNo δ h hxδ
  have hxδM : ZFSet.pair x δ ∈ M.carrier :=
    TransitiveModel.pair_mem hxM (hTrans h1M hδ1)
  have hqChkP : val G (check P.one q) ∈ val G Q.qP := by
    rwa [val_check hG.one_mem, ← Q.eval_P hG]
  have hqChkLe : val G (opairName P.one (check P.one q) τ) ∈ val G Q.qLe := by
    rw [val_opairName hG.one_mem, val_check hG.one_mem, ← Q.eval_le hG]; exact hqLe
  have hxδChk : val G (check P.one (ZFSet.pair x δ)) ∈ val G E := by
    rwa [val_check hG.one_mem]
  obtain ⟨p₁, hp₁G, hp₁F⟩ := (truth_mem hG (check_mem P.one_mem hqM) Q.Q_P_mem
    (isName_check P.one_mem_P q) Q.Q_P_name).mp hqChkP
  obtain ⟨p₂, hp₂G, hp₂F⟩ := (truth_mem hG
    (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P q) (Q.B_names τ hτB))
    Q.Q_le_name).mp hqChkLe
  obtain ⟨p₃, hp₃G, hp₃F⟩ := (truth_mem hG (check_mem P.one_mem hxδM) hEM
    (isName_check P.one_mem_P _) hEN).mp hxδChk
  obtain ⟨p12, hp12G, hp12_1, hp12_2⟩ := hG.directed hp₁G hp₂G
  obtain ⟨p123, hp123G, hp123_12, hp123_3⟩ := hG.directed hp12G hp₃G
  obtain ⟨p', hp'G, hp'p, hp'123⟩ := hG.directed hpG hp123G
  have hp'P : p' ∈ P.P := hG.subset hp'G
  have hp'1 : ForcesMem P p' (check P.one q) Q.qP :=
    hp₁F.mono (hp'123.trans (hp123_12.trans hp12_1))
  have hp'2 : ForcesMem P p' (opairName P.one (check P.one q) τ) Q.qLe :=
    hp₂F.mono (hp'123.trans (hp123_12.trans hp12_2))
  have hp'3 : ForcesMem P p' (check P.one (ZFSet.pair x δ)) E := hp₃F.mono (hp'123.trans hp123_3)
  obtain ⟨τ', hτ'B, hτ'Eq⟩ := Q.B_full p' hp'P (check P.one q) (check_mem P.one_mem hqM)
    (isName_check P.one_mem_P q) hp'1
  have hτ'Mem : ForcesMem P p' τ' Q.qP :=
    (forcesMem_iff_forall_generic M P hp'P (hTrans Q.B_mem hτ'B) Q.Q_P_mem
      (Q.B_names τ' hτ'B) Q.Q_P_name).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩]
        exact (truth_mem hG' (check_mem P.one_mem hqM) Q.Q_P_mem
          (isName_check P.one_mem_P q) Q.Q_P_name).mpr ⟨p', hp'G', hp'1⟩
  have hτ'Le : ForcesMem P p' (opairName P.one τ' τ) Q.qLe :=
    (forcesMem_iff_forall_generic M P hp'P
      (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) (hTrans Q.B_mem hτB)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mpr fun G' hG' hp'G' => by
        rw [val_opairName hG'.one_mem,
          (truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
            (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          ← val_opairName hG'.one_mem]
        exact (truth_mem hG'
          (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (isName_check P.one_mem_P q)
            (Q.B_names τ hτB)) Q.Q_le_name).mpr ⟨p', hp'G', hp'2⟩
  have hxInτ' : ForcesMem P p' (check P.one x) τ' :=
    (forcesMem_iff_forall_generic M P hp'P (check_mem P.one_mem hxM) (hTrans Q.B_mem hτ'B)
      (isName_check P.one_mem_P x) (Q.B_names τ' hτ'B)).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          val_check hG'.one_mem, val_check hG'.one_mem]
        exact hxq
  have hp'τ'R : ZFSet.pair p' τ' ∈ R.P := mem_twoStepP.mpr ⟨hp'P, hτ'B, hτ'Mem⟩
  exact ⟨ZFSet.pair p' τ', ZFSet.mem_sep.mpr ⟨hp'τ'R, p', hp'P, τ', hτ'B, rfl,
    x, hxX, hxInτ', δ, hδ1, hδγ, hp'3⟩, twoStepPoset_le_iff.mpr ⟨hp'τ'R, hpr, hp'p, hτ'Le⟩⟩

/-- **`PFA` implies the full Open Coloring Axiom** inside any countable transitive model `M`.
If `X ⊆ ω^ω` is not `σ`-`K₁`-homogeneous, the two-step proper iteration of `collapsePoset M`
with the forced ccc poset of `collapsePoset_oca_namedForcedPosetData` adds an uncountable
`K₀`-homogeneous subset of `X`; applying `PFAIn M` to the `ℵ₁` dense sets of
`oca_twoStep_named_dense_family` gives one inside `M`. -/
theorem pfaIn_implies_ocaIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  intro X hXM hXSub B hBM _ hBSymm
  by_cases hSig : OCASigmaK1HomIn M.carrier X B
  · exact Or.inr hSig
  left
  let P := collapsePoset M.carrier
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨Q, E, hEM, hEN, hQProps⟩ :=
    collapsePoset_oca_namedForcedPosetData M hXM hXSub hBM hBSymm hSig
  let R := twoStepPoset M P Q
  have hRProp : IsProperIn M.carrier R :=
    twoStep_isProper M P Q (isProperIn_of_isSigmaClosed P collapsePoset_isSigmaClosed)
      fun G hG => (hQProps G hG).1
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, hEIn𝒟, h𝒟Dense⟩ :=
    oca_twoStep_named_dense_family M hXM hEM hEN Q fun G hG =>
      ⟨(hQProps G hG).2.1, (hQProps G hG).2.2.2.2.1, (hQProps G hG).2.2.2.2.2.1⟩
  have hFMemCheckDef := definable3_forcesMem_check M P hXM
  have hFPairDef := definable3_forcesMem_check_pair M P hXM hEM
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeets⟩ := hPFA R hRProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let HX := ZFSet.sep (fun x => ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair p τ ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ) X
  have hHXM : HX ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
      (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hFMemCheckDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hXM
  -- Two members of `H` cannot force different values of `Ė` at the same point.
  have hCommon : ∀ pr₁ ∈ H, ∀ pr₂ ∈ H, ∃ r ∈ P.P, ∃ σ ∈ Q.B, ZFSet.pair r σ ∈ H ∧
      ∀ p₁ τ₁ p₂ τ₂, pr₁ = ZFSet.pair p₁ τ₁ → pr₂ = ZFSet.pair p₂ τ₂ →
        P.Le r p₁ ∧ P.Le r p₂ ∧ ForcesMem P r σ Q.qP ∧
        ForcesMem P r (opairName P.one σ τ₁) Q.qLe ∧
        ForcesMem P r (opairName P.one σ τ₂) Q.qLe := by
    intro pr₁ hpr₁H pr₂ hpr₂H
    obtain ⟨pr₃, hpr₃H, h31, h32⟩ := hHDir _ hpr₁H _ hpr₂H
    obtain ⟨_, r, hrP, σ, hσB, rfl, hσMem⟩ :=
      ZFSet.mem_sep.mp (show pr₃ ∈ twoStepP M P Q from hHSub hpr₃H)
    refine ⟨r, hrP, σ, hσB, hpr₃H, fun p₁ τ₁ p₂ τ₂ h₁ h₂ => ?_⟩
    subst h₁ h₂
    obtain ⟨_, _, hrp₁, hσLe₁⟩ := twoStepPoset_le_iff.mp h31
    obtain ⟨_, _, hrp₂, hσLe₂⟩ := twoStepPoset_le_iff.mp h32
    exact ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩
  refine ⟨HX, hHXM, ZFSet.sep_subset, ?_, ?_⟩
  · intro hHXCnt
    let Wit (x δ : ZFSet.{u}) : Prop := ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
      (x ∈ X ∧ δ ∈ aleph1In M.carrier ∧ ForcesMem P p (check P.one (ZFSet.pair x δ)) E)
    have hWitDef : Definable2 M.carrier Wit :=
      (DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.bex_const hTrans Q.B_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hFPairDef.reindex (fun | 0 => 1 | 1 => 3 | 2 => 4 | n => n)))))).of_iff
        fun _ _ => by simp only [Wit, Function.comp_apply, envCons_zero, envCons_succ]
    have hWitUniq : ∀ x δ₁ δ₂, Wit x δ₁ → Wit x δ₂ → δ₁ = δ₂ := by
      rintro x δ₁ δ₂ ⟨pr₁, hpr₁H, p₁, hp₁P, τ₁, _, rfl, hxX, hδ₁, hF₁⟩
        ⟨pr₂, hpr₂H, p₂, hp₂P, τ₂, _, rfl, _, hδ₂, hF₂⟩
      obtain ⟨r, hrP, σ, _, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
      obtain ⟨hrp₁, hrp₂, _⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hxM := hTrans hXM hxX
      have hMemOf : ∀ {p δ}, p ∈ G → δ ∈ aleph1In M.carrier →
          ForcesMem P p (check P.one (ZFSet.pair x δ)) E → ZFSet.pair x δ ∈ val G E :=
        fun {p δ} hpG hδ hF => by
          have := (truth_mem hG (check_mem P.one_mem
            (TransitiveModel.pair_mem hxM (hTrans h1M hδ))) hEM
            (isName_check P.one_mem_P _) hEN).mpr ⟨p, hpG, hF⟩
          rwa [val_check hG.one_mem] at this
      exact (hQProps G hG).2.2.2.2.2.2 {x} (singleton_mem_ocaFinSubsetsIn hXM hxX) x
        (ZFSet.mem_singleton.mpr rfl) δ₁ hδ₁ δ₂ hδ₂
        (hMemOf (hG.upward hrG hp₁P hrp₁) hδ₁ hF₁) (hMemOf (hG.upward hrG hp₂P hrp₂) hδ₂ hF₂)
    let img := ZFSet.sep (fun δ => ∃ x ∈ HX, Wit x δ) (aleph1In M.carrier)
    have himgM : img ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hHXM hWitDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) h1M
    let D := ZFSet.sep (fun x => ∃ δ ∈ img, Wit x δ) HX
    have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans himgM
        (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hHXM
    let gE := ZFSet.sep (fun pr => ∃ x ∈ D, ∃ δ ∈ img, pr = ZFSet.pair x δ ∧ Wit x δ)
      (ZFSet.prod D img)
    have hgEM : gE ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hDM (DefinablePred.bex_const hTrans himgM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hDM himgM)
    have hSurj : HasSurjectionIn M.carrier D img := by
      refine ⟨gE, hgEM, ⟨ZFSet.sep_subset, fun x hxD => ?_⟩, fun δ hδ => ?_⟩
      · obtain ⟨_, δ, hδ, hW⟩ := ZFSet.mem_sep.mp hxD
        refine ⟨δ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hW'⟩ := ZFSet.mem_sep.mp hδ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hWitUniq _ _ _ hW' hW
      · obtain ⟨_, x, hxHX, hW⟩ := ZFSet.mem_sep.mp hδ
        have hxD : x ∈ D := ZFSet.mem_sep.mpr ⟨hxHX, δ, hδ, hW⟩
        exact ⟨x, hxD, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩⟩
    have himgCnt : IsCountableIn M.carrier img := isCountableIn_of_hasSurjectionIn himgM hDM hSurj
      (isCountableIn_of_subset hDM hHXM ZFSet.sep_subset hHXCnt)
    obtain ⟨γ, hγ1, hγGt⟩ :=
      exists_mem_aleph1In_forall_mem_of_isCountableIn himgM ZFSet.sep_subset himgCnt
    obtain ⟨pr, hprH, hprE⟩ := hHMeets _ (hEIn𝒟 γ hγ1)
    obtain ⟨_, p, hpP, τ, hτB, hEq, x, hxX, hxF, δ, hδ1, hδγ, hpF⟩ := ZFSet.mem_sep.mp hprE
    have hxHX : x ∈ HX := ZFSet.mem_sep.mpr ⟨hxX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hxF⟩
    exact hδγ (hγGt δ (ZFSet.mem_sep.mpr
      ⟨hδ1, x, hxHX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hδ1, hpF⟩))
  · intro x hxHX y hyHX hxy
    obtain ⟨hxX, pr₁, hpr₁H, p₁, hp₁P, τ₁, hτ₁B, rfl, _, hxF⟩ := ZFSet.mem_sep.mp hxHX
    obtain ⟨hyX, pr₂, hpr₂H, p₂, hp₂P, τ₂, hτ₂B, rfl, _, hyF⟩ := ZFSet.mem_sep.mp hyHX
    obtain ⟨r, hrP, σ, hσB, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
    obtain ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hp₁G : p₁ ∈ G := hG.upward hrG hp₁P hrp₁
    have hp₂G : p₂ ∈ G := hG.upward hrG hp₂P hrp₂
    obtain ⟨_, _, hOpen, hLeIff, _⟩ := hQProps G hG
    have hValP : ∀ {s τ}, s ∈ G → τ ∈ Q.B → ForcesMem P s τ Q.qP → val G τ ∈ (Q.eval hG).P :=
      fun {s τ} hsG hτB hF => by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
          ⟨s, hsG, hF⟩
    have hσValP := hValP hrG hσB hσMem
    have hSub : ∀ {τ}, τ ∈ Q.B → ForcesMem P r (opairName P.one σ τ) Q.qLe →
        val G τ ∈ (Q.eval hG).P → val G τ ⊆ val G σ := fun {τ} hτB hLe hτP =>
      (hLeIff _ hσValP _ hτP).mp (by
        change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ hτB))
          Q.Q_le_name).mpr ⟨r, hrG, hLe⟩)
    have hSub₁ := hSub hτ₁B hσLe₁ (hValP hp₁G hτ₁B (mem_twoStepP.mp (hHSub hpr₁H)).2.2)
    have hSub₂ := hSub hτ₂B hσLe₂ (hValP hp₂G hτ₂B (mem_twoStepP.mp (hHSub hpr₂H)).2.2)
    have hxτ₁ : x ∈ val G τ₁ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hxX)) (hTrans Q.B_mem hτ₁B)
        (isName_check P.one_mem_P x) (Q.B_names τ₁ hτ₁B)).mpr ⟨p₁, hp₁G, hxF⟩
      rwa [val_check hG.one_mem] at this
    have hyτ₂ : y ∈ val G τ₂ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hyX)) (hTrans Q.B_mem hτ₂B)
        (isName_check P.one_mem_P y) (Q.B_names τ₂ hτ₂B)).mpr ⟨p₂, hp₂G, hyF⟩
      rwa [val_check hG.one_mem] at this
    exact hOpen (val G σ) hσValP x (hSub₁ hxτ₁) y (hSub₂ hyτ₂) hxy

end PFAImpliesOCA

end TopologyByExample.Forcing

end

end _Consolidated_015
