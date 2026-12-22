/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Fusion
public import TopologyByExample.Forcing.RandomGuess.Merge

/-!
# Good conditions and tables at a variable stage

Along a sequence of stages of a countable support iteration we need, as definable relations, that a
condition is good at the stage with a given number, and that a table interprets another one there.
We write these notions with the carrier and the order of the poset as variables.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup PartitionTight

section Raw

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V} {T : TestSystem.{u}}
  {bad : ZFSet.{u} → ZFSet.{u} → Prop} {N R I C W D A L q c Z : ZFSet.{u}}

/-- Being a table, for a poset given by its carrier `A` and its order `L`. -/
def TableR (A L I C W D : ZFSet.{u}) : Prop :=
  (∀ z ∈ D, ∃ p ∈ A, ∃ x ∈ I, ∃ a ∈ C, z = ZFSet.pair p (ZFSet.pair x a)) ∧
  (∀ p ∈ A, ∀ q ∈ A, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair q p ∈ L →
    ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair q (ZFSet.pair x a) ∈ D) ∧
  (∀ p ∈ A, ∀ x ∈ I, ∀ a ∈ C, ∀ b ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D →
    ZFSet.pair p (ZFSet.pair x b) ∈ D → a = b) ∧
  (∀ p ∈ A, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ W) ∧
  ∀ p ∈ A, ∀ x ∈ I, ∃ q ∈ A, ∃ a ∈ C, ZFSet.pair q p ∈ L ∧ ZFSet.pair q (ZFSet.pair x a) ∈ D

/-- The formula describes tables. -/
theorem tableR_iff : TableR Q.P Q.le I C W D ↔ Table Q I C W D := by
  rw [← tableB_iff]
  refine and_congr_left fun _ ↦ forall₂_congr fun z _ ↦ ?_
  constructor
  · rintro ⟨p, hp, x, hx, a, ha, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩⟩
  · intro h
    obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨x, hx, a, ha, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ⟨p, hp, x, hx, a, ha, rfl⟩

/-- Being an interpretation, for posets given by their carriers and orders. -/
def ReadsR (C A L A' L' k E D s r : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ s' ∈ A, ZFSet.pair s' s ∈ L → ∃ r' ∈ A', ZFSet.pair r' r ∈ L' ∧
    ZFSet.pair (restrict r' k) s' ∈ L ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C,
      ZFSet.pair (restrict r' k) (ZFSet.pair (ZFSet.pair e m) a) ∈ E ∧
        ZFSet.pair r' (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-- The set of the sets of small pairs, for all rates. -/
noncomputable def wides (V : Set ZFSet.{u}) [TransitiveModel V] (A R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun W ↦ ∃ ρ ∈ R, W = wide A ρ) (powersetIn V (ZFSet.prod grid A))

/-- Sets of small pairs belong to the model. -/
theorem wide_mem {ρ : ZFSet.{u}} (hA : A ∈ V) (hρ : ρ ∈ V) : wide A ρ ∈ V := by
  have hg : grid ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hg hA)

/-- Elements of the set of sets of small pairs. -/
theorem mem_wides (hA : A ∈ V) (hR : R ∈ V) : W ∈ wides V A R ↔ ∃ ρ ∈ R, W = wide A ρ := by
  have hg : grid ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨ρ, hρ, rfl⟩ := h
  exact (mem_powersetIn (prod_mem hg hA)).mpr ⟨wide_mem hA (trans hR hρ), ZFSet.sep_subset⟩

/-- The set of sets of small pairs belongs to the model. -/
theorem wides_mem (hA : A ∈ V) (hR : R ∈ V) : wides V A R ∈ V := by
  have hg : grid ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  have hB : powersetIn V (ZFSet.prod grid A) ∈ V := powersetIn_mem (prod_mem hg hA)
  have h : wides V A R = ZFSet.sep (fun W ↦ ∃ ρ ∈ R, (∀ z ∈ W, ∃ e ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, ∃ a ∈ A, z = ZFSet.pair (ZFSet.pair e m) a ∧ ZFSet.pair m a ∈ ρ) ∧
      ∀ e ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ a ∈ A, ZFSet.pair m a ∈ ρ →
        ZFSet.pair (ZFSet.pair e m) a ∈ W) (powersetIn V (ZFSet.prod grid A)) := by
    ext W
    unfold wides
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun ρ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro rfl
      refine ⟨fun z hz ↦ ?_, fun e he m hm a ha h ↦ mem_wide.mpr ⟨he, hm, ha, h⟩⟩
      obtain ⟨-, e, he, m, hm, a, ha, x, -, rfl, h⟩ := ZFSet.mem_sep.mp hz
      exact ⟨e, he, m, hm, a, ha, h⟩
    · rintro ⟨h1, h2⟩
      ext z
      constructor
      · intro hz
        obtain ⟨e, he, m, hm, a, ha, rfl, h⟩ := h1 z hz
        exact mem_wide.mpr ⟨he, hm, ha, h⟩
      · intro hz
        obtain ⟨-, e, he, m, hm, a, ha, x, -, rfl, rfl, h⟩ := ZFSet.mem_sep.mp hz
        exact h2 e he m hm a ha h
  rw [h]
  exact sep_mem_of_definable (by zfdef) hB

/-- Being a good condition for bad tests given by names, for a poset given by its carrier and its
order. Here `Ω` is the set of sets of small pairs. -/
def Relative.GoodAtR (T : TestSystem.{u}) (bad : ZFSet.{u} → ZFSet.{u} → Prop)
    (Ω N A L q : ZFSet.{u}) : Prop :=
  (∀ W ∈ Ω, ∀ H ∈ N, TableR A L grid T.A W H → ∀ u ∈ A, ZFSet.pair u q ∈ L →
    ∃ u' ∈ A, ZFSet.pair u' u ∈ L ∧ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k →
      ∀ m ∈ ZFSet.omega, m ∉ i → ∀ w ∈ A, ZFSet.pair w u' ∈ L → ∀ a ∈ T.A,
        ZFSet.pair w (ZFSet.pair (ZFSet.pair i m) a) ∈ H → ¬ bad w a) ∧
  ∀ t ∈ N, TableR A L ZFSet.omega T.B T.U t → ∀ u ∈ A, ZFSet.pair u q ∈ L →
    ∀ k ∈ ZFSet.omega, ∃ u' ∈ A, ZFSet.pair u' u ∈ L ∧ ∃ n ∈ ZFSet.omega, n ∉ k ∧ ∃ b ∈ T.hit,
      ZFSet.pair u' (ZFSet.pair n b) ∈ t

/-- Comparison of natural numbers. -/
theorem zfNat_notMem {m n : ℕ} : zfNat.{u} m ∉ zfNat n ↔ n ≤ m := by
  rw [zfNat_mem_iff, not_lt]

/-- The formula describes good conditions. -/
theorem Relative.goodAtR_iff (hA : T.A ∈ V) (hR : R ∈ V) :
    Relative.GoodAtR T bad (wides V T.A R) N P.P P.le q ↔ Relative.GoodAt T bad R P N q := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun ρ hρ H hH ht u hu ↦ ?_, fun t ht h u hu k ↦ ?_⟩
    · obtain ⟨u', -, hu', k, hk, h⟩ := h1 _ ((mem_wides hA hR).mpr ⟨ρ, hρ, rfl⟩) H hH
        (tableR_iff.mpr ht) u hu.mem_left hu
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨u', hu', k, fun i hi m hm w hw a ha ↦ h _ (zfNat_mem_omega i) (zfNat_notMem.mpr hi) _
        (zfNat_mem_omega m) (zfNat_notMem.mpr hm) w hw.mem_left hw a (ht.mem ha).2.2 ha⟩
    · obtain ⟨u', -, hu', n, hn, hk, h⟩ := h2 t ht (tableR_iff.mpr h) u hu.mem_left hu _
        (zfNat_mem_omega k)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨u', hu', n, zfNat_notMem.mp hk, h⟩
  · intro h
    refine ⟨fun W hW H hH ht u _ hu ↦ ?_, fun t ht h' u _ hu k hk ↦ ?_⟩
    · obtain ⟨ρ, hρ, rfl⟩ := (mem_wides hA hR).mp hW
      obtain ⟨u', hu', k, h1⟩ := h.avoid ρ hρ H hH (tableR_iff.mp ht) u hu
      refine ⟨u', hu'.mem_left, hu', _, zfNat_mem_omega k, fun i hi hik m hm hmi w _ hw a _ ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact h1 i (zfNat_notMem.mp hik) m (zfNat_notMem.mp hmi) w hw a
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨u', hu', n, hn, h1⟩ := h.catch_ t ht (tableR_iff.mp h') u hu k
      exact ⟨u', hu'.mem_left, hu', _, zfNat_mem_omega n, zfNat_notMem.mpr hn, h1⟩

/-- Being a good condition, for a poset given by its carrier and its order. Here `Ω` is the set of
sets of small pairs. -/
def GoodAtR (T : TestSystem.{u}) (Ω N A L q : ZFSet.{u}) : Prop :=
  (∀ W ∈ Ω, ∀ H ∈ N, TableR A L grid T.A W H → ∀ u ∈ A, ZFSet.pair u q ∈ L →
    ∃ u' ∈ A, ZFSet.pair u' u ∈ L ∧ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k →
      ∀ m ∈ ZFSet.omega, m ∉ i → ∀ w ∈ A, ZFSet.pair w u' ∈ L → ∀ a ∈ T.A,
        ZFSet.pair w (ZFSet.pair (ZFSet.pair i m) a) ∈ H → a ∉ T.bad) ∧
  ∀ t ∈ N, TableR A L ZFSet.omega T.B T.U t → ∀ u ∈ A, ZFSet.pair u q ∈ L →
    ∀ k ∈ ZFSet.omega, ∃ u' ∈ A, ZFSet.pair u' u ∈ L ∧ ∃ n ∈ ZFSet.omega, n ∉ k ∧ ∃ b ∈ T.hit,
      ZFSet.pair u' (ZFSet.pair n b) ∈ t

/-- The formula describes good conditions. -/
theorem goodAtR_iff (hA : T.A ∈ V) (hR : R ∈ V) :
    GoodAtR T (wides V T.A R) N P.P P.le q ↔ GoodAt T R P N q :=
  (Relative.goodAtR_iff hA hR).trans goodAt_iff.symm

/-- A condition is good if good conditions are dense below it. -/
theorem Relative.GoodAt.of_dense (hq : ∀ v, P.Le v q → ∃ v' e, P.Le v' v ∧ P.Le v' e ∧
    Relative.GoodAt T bad R P N e) : Relative.GoodAt T bad R P N q := by
  constructor
  · intro ρ hρ H hH ht u hu
    obtain ⟨v, e, h1, h2, h⟩ := hq u hu
    obtain ⟨u', h3, h4⟩ := h.avoid ρ hρ H hH ht v h2
    exact ⟨u', h3.trans h1, h4⟩
  · intro t ht h' u hu k
    obtain ⟨v, e, h1, h2, h⟩ := hq u hu
    obtain ⟨u', h3, h4⟩ := h.catch_ t ht h' v h2 k
    exact ⟨u', h3.trans h1, h4⟩

/-- The demands, as a formula. -/
theorem demand_iff : Demand c Z ↔ (∀ z ∈ Z, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
    z = ZFSet.pair e m ∧ e ∈ c) ∧ ∀ e ∈ c, ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      (ZFSet.pair e m ∈ Z ↔ m ∉ k) := by
  constructor
  · intro h
    refine ⟨fun z hz ↦ ?_, h.bound⟩
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
    exact ⟨e, he, m, hm, rfl, h.row _ _ hz⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun z hz ↦ ?_, fun e m h ↦ ?_, h2⟩
    · obtain ⟨e, he, m, hm, rfl, -⟩ := h1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨he, hm⟩
    · obtain ⟨e', -, m', -, h3, h4⟩ := h1 _ h
      exact (ZFSet.pair_inj.mp h3).1 ▸ h4

end Raw

section Stage

variable {M : CTM.{u}} {κ β k : ZFSet.{u}} {S : CSIterSpec M κ} {T : TestSystem.{u}}
  {bad : ZFSet.{u} → ZFSet.{u} → Prop} {N R w q Ω : ZFSet.{u}}

/-- The stage with number `i` is `k`, with carrier `A` and order `L`. -/
def AtS (S : CSIterSpec M κ) (w i k A L : ZFSet.{u}) : Prop :=
  ZFSet.pair i k ∈ w ∧ ZFSet.pair k (ZFSet.pair A L) ∈ csIterGraph M S

/-- The stage with a given number exists. -/
theorem atS_stage (hw : ZFSet.IsFunc ZFSet.omega β w) {i : ℕ}
    (hi : stage w i ∈ insert κ κ) :
    AtS S w (zfNat i) (stage w i) (P S hi).P (P S hi).le :=
  ⟨pair_apply_mem (isFunction_of_isFunc hw)
    ((dom_eq_of_isFunc hw).symm ▸ zfNat_mem_omega i),
      (pair_mem_wfRecGraph_csIter S).mpr ⟨hi, rfl, rfl⟩⟩

/-- The stage with a given number is unique. -/
theorem AtS.eq (hw : ZFSet.IsFunc ZFSet.omega β w) {i : ℕ}
    (hi : stage w i ∈ insert κ κ) {A L : ZFSet.{u}} (h : AtS S w (zfNat i) k A L) :
    k = stage w i ∧ A = (P S hi).P ∧ L = (P S hi).le := by
  obtain rfl : k = stage w i := (apply_eq_of_mem (isFunction_of_isFunc hw) h.1).symm
  exact ⟨rfl, ((pair_mem_wfRecGraph_csIter S).mp h.2).2⟩

/-- The condition is good at the stage with number `i`. -/
def Relative.GoodS (S : CSIterSpec M κ) (T : TestSystem.{u})
    (bad : ZFSet.{u} → ZFSet.{u} → Prop) (Ω N w i q : ZFSet.{u}) : Prop :=
  ∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k A L ∧ GoodAtR T bad Ω N A L q

/-- The relation describes good conditions. -/
theorem Relative.goodS_iff (hA : T.A ∈ M.carrier) (hR : R ∈ M.carrier)
    (hw : ZFSet.IsFunc ZFSet.omega β w) {i : ℕ} (hi : stage w i ∈ insert κ κ) :
    Relative.GoodS S T bad (wides M.carrier T.A R) N w (zfNat i) q ↔
      Relative.GoodAt T bad R (P S hi) N q := by
  rw [← Relative.goodAtR_iff hA hR]
  constructor
  · rintro ⟨k, -, A, -, L, -, h, h'⟩
    obtain ⟨-, rfl, rfl⟩ := h.eq hw hi
    exact h'
  · exact fun h ↦ ⟨_, csIter_mem_M S hi, _, (P S hi).P_mem, _, (P S hi).le_mem,
      atS_stage hw hi, h⟩

/-- Goodness at a variable stage is definable. -/
theorem Relative.definable_goodS (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad)
    (hΩ : Ω ∈ M.carrier) (hN : N ∈ M.carrier) (hw : w ∈ M.carrier) :
    Definable2 M.carrier (Relative.GoodS S T bad Ω N w) := by
  obtain ⟨hA, -, hbad, hB, hU, hhit, -, -⟩ := hT
  have hg : grid ∈ M.carrier := prod_mem omega_mem omega_mem
  have hG := csIterGraph_mem S
  unfold GoodS AtS GoodAtR TableR
  zfdef [hb]

end Stage

end TopologyByExample.Forcing.RandomGuess
