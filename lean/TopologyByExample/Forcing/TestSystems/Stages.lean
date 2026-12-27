/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitSetup
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Selection

/-!
# Good conditions at the stages of an iteration

A good generic condition `q` at the stage `β` of a countable support iteration is extended to a good
generic condition at the stage `α`, such that demands on a table of names, which are met by an
interpretation of the table at the stage `β`, are met at the stage `α`. We state this property. The
set of bad tests may be given by a name for a stage `β₀`. Then `β₀ ⊆ β ⊆ α`, and the notions are in
the namespace `Relative`.

For the limit step we need that a condition is good at the stage with a given number, and that a
table interprets another one there, as definable relations. A generic set determines a sequence of
conditions, tables and demands, each refining its predecessor. The demands made at some step are met
by the generic interpretation of the table of this step, since the conditions decide more and more
good values and earlier rows are not changed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

/-! ## The sequence of labels given by a generic set -/

section Threads

namespace Relative

/-- A sequence of conditions `s i` in the generic set `G`, tables `D i` and demands `Z i` on their
first `d i` rows, in which the step `i` fulfils the task `t i`. -/
structure Thread {M : CTM.{u}} (T : TestSystem.{u}) (bad : ZFSet.{u} → ZFSet.{u} → Prop)
    (R : ZFSet.{u}) (Q : ForcingPoset M.carrier) (G : Set ZFSet.{u})
    (s W D Z t : ℕ → ZFSet.{u}) (d : ℕ → ℕ) : Prop where
  mem : ∀ i, s i ∈ G
  table : ∀ i, Table Q natPairs T.A (W i) (D i)
  demand : ∀ i, Demand (zfNat (d i)) (Z i)
  succ : ∀ i, d (i + 1) = d i + 1
  sub : ∀ i, Z i ⊆ Z (i + 1)
  rows : ∀ i, SameRows (zfNat (d i)) (D i) (D (i + 1))
  safe : ∀ i : ℕ, ∀ e < i, ∀ m < i, ZFSet.pair (zfNat e) (zfNat m) ∈ Z i →
    ∃ a, ZFSet.pair (s (i + 1)) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D (i + 1) ∧
      ∀ w ∈ G, ¬ bad w a
  done : ∀ i, Done T R Q (t i) (zfNat i) (zfNat (d i)) (D (i + 1)) (s (i + 1))

namespace Thread

variable {M : CTM.{u}} {T : TestSystem.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {bad : ZFSet.{u} → ZFSet.{u} → Prop} {s W D Z t : ℕ → ZFSet.{u}} {d : ℕ → ℕ}
  {R K ρ w a z : ZFSet.{u}}
  (H : Thread T bad R Q G s W D Z t d)

include H

theorem sub_of_le {i j : ℕ} (h : i ≤ j) : Z i ⊆ Z j := by
  induction h with
  | refl => exact fun _ h ↦ h
  | step _ ih => exact fun _ h ↦ H.sub _ (ih h)

theorem le_of_le {i j : ℕ} (h : i ≤ j) : d i ≤ d j := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans ((H.succ _).symm ▸ Nat.le_succ _)

theorem rows_of_le {i j : ℕ} (h : i ≤ j) : SameRows (zfNat (d i)) (D i) (D j) := by
  induction h with
  | refl => exact fun _ _ _ _ _ ↦ Iff.rfl
  | @step j hij ih =>
    refine fun r e he m a ↦ (ih r e he m a).trans (H.rows j r e ?_ m a)
    obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp he
    exact zfNat_mem_iff.mpr (hn.trans_le (H.le_of_le hij))

/-- The demands are met in the generic extension. -/
theorem free (hG : IsGeneric Q G) (i : ℕ) (hz : z ∈ Z i) (hw : w ∈ G)
    (ha : ZFSet.pair w (ZFSet.pair z a) ∈ D i) : ¬ bad w a := by
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp ((H.demand i).sub hz)
  obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  let l := max i (max (e + 1) (m + 1))
  have hil : i ≤ l := le_max_left _ _
  have hel : e < l := lt_of_lt_of_le (Nat.lt_succ_self e)
    ((le_max_left _ _).trans (le_max_right _ _))
  have hml : m < l := lt_of_lt_of_le (Nat.lt_succ_self m)
    ((le_max_right _ _).trans (le_max_right _ _))
  obtain ⟨b, h1, hb⟩ := H.safe l e hel m hml (H.sub_of_le hil hz)
  have h2 := (H.rows_of_le (hil.trans (Nat.le_succ l)) w _ ((H.demand i).row _ _ hz) _ a).mp ha
  obtain ⟨v, -, hv, hv'⟩ := hG.directed hw (H.mem (l + 1))
  obtain rfl := (H.table (l + 1)).unique ((H.table _).down hv h2) ((H.table _).down hv' h1)
  exact hb w hw

/-- Names of sequences which occur as tasks are avoided. -/
theorem avoid (hG : IsGeneric Q G) {i : ℕ} (hi : t i = K) (hρ : ρ ∈ R)
    (hK : Table Q ZFSet.omega T.A ρ K) : ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a,
      ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → ¬ bad w a := by
  subst hi
  have hc : zfNat.{u} (d i) ∈ zfNat (d (i + 1)) :=
    zfNat_mem_iff.mpr ((H.succ i).symm ▸ Nat.lt_succ_self _)
  obtain ⟨k, hk, h⟩ := (H.demand (i + 1)).bound _ hc
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨k, fun m hm w hw a ha ↦ H.free hG (i + 1) ((h _ (zfNat_mem_omega m)).mpr
    fun h ↦ (zfNat_mem_iff.mp h).not_ge hm) hw (((H.done i).row ⟨ρ, hρ, hK⟩ w _ a).mpr ha)⟩

/-- Names of sequences which occur as tasks are caught. -/
theorem catch_ {i k : ℕ} (hi : t i = K) (hik : k ≤ i) (hK : Table Q ZFSet.omega T.B T.U K) :
    ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ K := by
  subst hi
  obtain ⟨n, hn, h1, b, hb, h2⟩ := (H.done i).catch_ hK
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, hik.trans (not_lt.mp fun h ↦ h1 (zfNat_mem_iff.mpr h)), b, hb, _, H.mem _, h2⟩

end Thread

end Relative

/-- A condition is generic over the submodel if in every generic extension given by it each dense
set of the submodel has a member above a condition which lies in the submodel and in the generic
set. -/
theorem isNGeneric_of_generic {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N r : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hQN : Has N Q) (hr : r ∈ Q.P)
    (h : ∀ G, IsGeneric Q G → r ∈ G → ∀ X ∈ N, (∀ r ∈ Q.P, ∃ d ∈ X, Q.Le d r) →
      ∃ p ∈ N, p ∈ G ∧ ∃ d ∈ X, Q.Le p d) : IsNGenericIn M.carrier Q N r := by
  refine ⟨hr, fun X hX _ hd v hv ↦ ?_⟩
  obtain ⟨G, hG, hvG⟩ := exists_generic M Q hv.mem_left
  obtain ⟨p, hpN, hp, hpd⟩ := h G hG (hG.upward hvG hr hv) X hX hd
  have hne : ∃ a, a ∈ N := ⟨_, hpN⟩
  have hQo := hQN.order
  obtain ⟨d, hdN, hd⟩ := hm.pick (sep_mem_model hm hX (R := fun d ↦ ZFSet.pair p d ∈ Q.le)
    (by bdef hne)) (by
      obtain ⟨d, h1, h2⟩ := hpd
      exact ⟨d, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
  obtain ⟨hdX, hpd⟩ := ZFSet.mem_sep.mp hd
  obtain ⟨u, -, h1, h2⟩ := hG.directed hvG hp
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdX, hdN⟩, u, h1.mem_left, h1, h2.trans hpd⟩

end Threads

/-! ## Good conditions and tables at a variable stage -/

section Formulas

open PPointLimit.Setup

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
  ZFSet.sep (fun W ↦ ∃ ρ ∈ R, W = wide A ρ) (powersetIn V (ZFSet.prod natPairs A))

/-- Sets of small pairs belong to the model. -/
theorem wide_mem {ρ : ZFSet.{u}} (hA : A ∈ V) (hρ : ρ ∈ V) : wide A ρ ∈ V := by
  have hg : natPairs ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem hg hA)

/-- Elements of the set of sets of small pairs. -/
theorem mem_wides (hA : A ∈ V) (hR : R ∈ V) : W ∈ wides V A R ↔ ∃ ρ ∈ R, W = wide A ρ := by
  have hg : natPairs ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨ρ, hρ, rfl⟩ := h
  exact (mem_powersetIn (prod_mem hg hA)).mpr ⟨wide_mem hA (trans hR hρ), ZFSet.sep_subset⟩

/-- The set of sets of small pairs belongs to the model. -/
theorem wides_mem (hA : A ∈ V) (hR : R ∈ V) : wides V A R ∈ V := by
  have hg : natPairs ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  have hB : powersetIn V (ZFSet.prod natPairs A) ∈ V := powersetIn_mem (prod_mem hg hA)
  have h : wides V A R = ZFSet.sep (fun W ↦ ∃ ρ ∈ R, (∀ z ∈ W, ∃ e ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, ∃ a ∈ A, z = ZFSet.pair (ZFSet.pair e m) a ∧ ZFSet.pair m a ∈ ρ) ∧
      ∀ e ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ a ∈ A, ZFSet.pair m a ∈ ρ →
        ZFSet.pair (ZFSet.pair e m) a ∈ W) (powersetIn V (ZFSet.prod natPairs A)) := by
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
  (∀ W ∈ Ω, ∀ H ∈ N, TableR A L natPairs T.A W H → ∀ u ∈ A, ZFSet.pair u q ∈ L →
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
  have hg : natPairs ∈ M.carrier := prod_mem omega_mem omega_mem
  have hG := csIterGraph_mem S
  unfold GoodS AtS GoodAtR TableR
  zfdef [hb]

end Stage

end Formulas

/-! ## Extending good conditions -/

section Extending

open PPointLimit.Setup

/-- The parameters of the preservation theorem belong to the elementary submodel `N`. -/
structure Ctx {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (hα : α ∈ insert κ κ)
    (T : TestSystem.{u}) (R O J z θ N : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ
  has : Has N (P S hα)
  sys : T.Mem N
  rates : R ∈ N
  up : O ∈ N
  index : J ∈ N
  param : z ∈ N
  trace : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K

/-- Demands on the table `D` for `Q` below the condition `p`, together with an interpretation `E` of
the table for `P`, in the submodel `N`. -/
structure Problem {V : Set ZFSet.{u}} [TransitiveModel V] (T : TestSystem.{u}) (R N : ZFSet.{u})
    (P Q : ForcingPoset V) (k p W D E Z : ZFSet.{u}) (c : ℕ) : Prop where
  cond : p ∈ Q.P
  cond_mem : p ∈ N
  rated : Rated R W
  small_mem : W ∈ N
  table : Table Q natPairs T.A W D
  table_mem : D ∈ N
  values : Table P natPairs T.A W E
  values_mem : E ∈ N
  demand : Demand (zfNat c) Z
  demand_mem : Z ∈ N
  reads : Reads T.A P Q k E D (restrict p k) p

/-- **Extension of good conditions** from earlier stages to the stage `α`. -/
def ExtendsAt {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (T : TestSystem.{u})
    (R O J z : ZFSet.{u}) (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p W D E Z : ZFSet.{u}} {c : ℕ}, Ctx S hα T R O J z θ N → ∀ hβ : β ∈ insert κ κ,
    β ⊆ α → β ∈ N → IsNGenericIn M.carrier (P S hβ) N q → GoodAt T R (P S hβ) N q →
    Problem T R N (P S hβ) (P S hα) β p W D E Z c →
    ∃ r, Master (P S hα) N β q p r ∧ GoodAt T R (P S hα) N r ∧ ∀ v, (P S hα).Le v r →
      (P S hβ).Le (restrict v β) (restrict p β) → FreeOn (P S hβ) T.bad E Z (restrict v β) →
        FreeOn (P S hα) T.bad D Z v

/-- The set of bad tests is given at the stage `β₀` by the set `Bd` of pairs of a condition and a
test. The condition `w` of a later stage makes the test `a` bad if its restriction to `β₀` does. -/
def BadAt (β₀ Bd w a : ZFSet.{u}) : Prop := ZFSet.pair (restrict w β₀) a ∈ Bd

/-- The set `Bd` of pairs of a condition at the stage `β₀` and a test belongs to the model and is
closed under strengthening of conditions. If `(a, b)` is in `O`, then `b` is bad whenever `a` is
bad. -/
structure BadName {M : CTM.{u}} {κ β₀ : ZFSet.{u}} (S : CSIterSpec M κ) (h₀ : β₀ ∈ insert κ κ)
    (O Bd : ZFSet.{u}) : Prop where
  mem : Bd ∈ M.carrier
  down : ∀ t t' a, (P S h₀).Le t' t → ZFSet.pair t a ∈ Bd → ZFSet.pair t' a ∈ Bd
  up : ∀ t a b, ZFSet.pair a b ∈ O → ZFSet.pair t a ∈ Bd → ZFSet.pair t b ∈ Bd

/-- The test system in the extension by the generic set `K` for a stage after `β₀`. -/
noncomputable def systemAt (T : TestSystem.{u}) (β₀ Bd : ZFSet.{u}) (K : Set ZFSet.{u}) :
    TestSystem.{u} :=
  { T with bad := ZFSet.sep (fun a ↦ ∃ t ∈ K, BadAt β₀ Bd t a) (ZFSet.sUnion (ZFSet.sUnion Bd)) }

/-- The bad tests of this system. -/
theorem mem_systemAt_bad {T : TestSystem.{u}} {β₀ Bd a : ZFSet.{u}} {K : Set ZFSet.{u}} :
    a ∈ (systemAt T β₀ Bd K).bad ↔ ∃ t ∈ K, BadAt β₀ Bd t a := by
  unfold systemAt
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ h.2, fun ⟨t, ht, h⟩ ↦ ⟨?_, t, ht, h⟩⟩
  exact ZFSet.mem_sUnion.mpr ⟨{restrict t β₀, a}, ZFSet.mem_sUnion.mpr
    ⟨_, h, by simp [ZFSet.pair]⟩, by simp⟩

/-- **Extension of good conditions** from earlier stages to the stage `α`, for a set of bad tests
which is given at the stage `β₀`. -/
def Relative.ExtendsAt {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (T : TestSystem.{u})
    (β₀ Bd R O J z : ZFSet.{u}) (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p W D E Z : ZFSet.{u}} {c : ℕ}, Ctx S hα T R O J z θ N → ∀ hβ : β ∈ insert κ κ,
    β₀ ⊆ β → β ⊆ α → β ∈ N → IsNGenericIn M.carrier (P S hβ) N q →
    GoodAt T (BadAt β₀ Bd) R (P S hβ) N q → Problem T R N (P S hβ) (P S hα) β p W D E Z c →
    ∃ r, Master (P S hα) N β q p r ∧ GoodAt T (BadAt β₀ Bd) R (P S hα) N r ∧
      ∀ v, (P S hα).Le v r → (P S hβ).Le (restrict v β) (restrict p β) →
        FreeOn (P S hβ) (BadAt β₀ Bd) E Z (restrict v β) → FreeOn (P S hα) (BadAt β₀ Bd) D Z v

section Stage

variable {M : CTM.{u}} {κ k l β : ZFSet.{u}} {S : CSIterSpec M κ} {T : TestSystem.{u}}
  {hβ : β ∈ insert κ κ} {R O J z θ N C W E Z t : ZFSet.{u}}

/-- The parameters belong to the submodel at earlier stages. -/
theorem Ctx.stage (h : Ctx S hβ T R O J z θ N) (hk : k ∈ insert κ κ) (hkβ : k ⊆ β) (hkN : k ∈ N) :
    Ctx S hk T R O J z θ N := by
  obtain ⟨h1, h2, h3⟩ := csIter_reflect_stage S h.model.mem h.model.regular hβ h.power h.model.elem
    h.has.carrier h.has.order hk hkβ hkN
  exact { h with power := h3, has := ⟨h1, h2⟩ }

section Bad

variable {β₀ O₁ Bd w w' a : ZFSet.{u}} {h₀ : β₀ ∈ insert κ κ}

/-- Being bad is definable. -/
theorem BadName.definable (h : BadName S h₀ O₁ Bd) : Definable2 M.carrier (BadAt β₀ Bd) := by
  have h1 := h.mem
  have h2 := csIter_mem_M S h₀
  unfold BadAt
  zfdef

/-- Stronger conditions make more tests bad. -/
theorem BadName.mono (h : BadName S h₀ O₁ Bd) (hle : (P S hβ).Le w' w) (ha : BadAt β₀ Bd w a) :
    BadAt β₀ Bd w' a := h.down _ _ _ (csIter_le_restrict S h₀ hβ hle) ha

/-- Only the restriction of the condition matters. -/
theorem badAt_restrict (h : β₀ ⊆ k) : BadAt β₀ Bd (restrict w k) a ↔ BadAt β₀ Bd w a := by
  unfold BadAt
  rw [restrict_restrict_of_subset h]

end Bad

/-- Freeness for tables at an earlier stage does not depend on the stage. -/
theorem Relative.freeOn_iff (hk : k ∈ insert κ κ) (hkβ : k ⊆ β) (hE : Table (P S hk) natPairs C W E)
    {bad : ZFSet.{u} → ZFSet.{u} → Prop} (ht : t ∈ (P S hk).P) :
    FreeOn (P S hβ) bad E Z t ↔ FreeOn (P S hk) bad E Z t := by
  refine ⟨fun h w hw ↦ h w (lift_le hβ hkβ hw), fun h w hw z hz a ha ↦ h w ?_ z hz a ha⟩
  exact (csIter_le_iff_of_mem S hk hβ hkβ (hE.mem ha).1 ht).mp hw

end Stage

/-! ### Labels -/

namespace Relative

/-- A label consists of a condition `s`, the number `c` of rows in use, the set `W` of small pairs,
the table `D`, the demands `Z`, and two interpretations of the table. -/
noncomputable def labelSet (s c W D Z F E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair s (ZFSet.pair c (ZFSet.pair W (ZFSet.pair D (ZFSet.pair Z (ZFSet.pair F E)))))

/-- The components of a label are determined by the label. -/
theorem lab_inj {s c W D Z F E s' c' W' D' Z' F' E' : ZFSet.{u}} :
    labelSet s c W D Z F E = labelSet s' c' W' D' Z' F' E' ↔
      s = s' ∧ c = c' ∧ W = W' ∧ D = D' ∧ Z = Z' ∧ F = F' ∧ E = E' := by
  simp only [labelSet, ZFSet.pair_inj]

section Labels

variable {M : CTM.{u}} {κ β : ZFSet.{u}} (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
  (T : TestSystem.{u}) (bad : ZFSet.{u} → ZFSet.{u} → Prop) (R N w e : ZFSet.{u})

/-- Freeness, by a formula relativised to the model. -/
def FreeV (E Z u : ZFSet.{u}) : Prop := ∀ w ∈ (P S hβ).P, (P S hβ).Le w u → ∀ z ∈ Z,
  ∀ a ∈ M.carrier, ZFSet.pair w (ZFSet.pair z a) ∈ E → ¬ bad w a

/-- The condition `t` meets the demands of the label in the interpretation at the stage `i`. -/
def Sup (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
    (∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k A L ∧
      TableR A L natPairs T.A W E ∧
      ReadsR T.A A L (P S hβ).P (P S hβ).le k E D (restrict s k) s) ∧ FreeV S hβ bad E Z t

/-- The condition `t` meets the demands of the label in the first interpretation at the stage `i`,
and the second interpretation lies between this one and the table. -/
def PreAt (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
    (∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, ∃ k' ∈ M.carrier, ∃ A' ∈ M.carrier,
      ∃ L' ∈ M.carrier, AtS S w i k A L ∧ AtS S w (insert i i) k' A' L' ∧
      TableR A L natPairs T.A W F ∧ TableR A' L' natPairs T.A W E ∧
      ReadsR T.A A' L' (P S hβ).P (P S hβ).le k' E D (restrict s k') s ∧
      ReadsR T.A A L A' L' k F E (restrict s k) (restrict s k')) ∧ FreeV S hβ bad F Z t

/-- The label `x'` refines `x` and fulfils the task with number `i`. -/
def Ref (i x' x : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ c ∈ M.carrier, ∃ W ∈ M.carrier, ∃ D ∈ M.carrier, ∃ Z ∈ M.carrier,
    ∃ F ∈ M.carrier, ∃ E ∈ M.carrier, x = labelSet s c W D Z F E ∧
  ∃ s' ∈ M.carrier, ∃ W' ∈ M.carrier, ∃ D' ∈ M.carrier, ∃ Z' ∈ M.carrier,
    ∃ F' ∈ M.carrier, ∃ E' ∈ M.carrier, x' = labelSet s' (insert c c) W' D' Z' F' E' ∧
    (∀ z ∈ Z, z ∈ Z') ∧
    (∀ r ∈ M.carrier, ∀ e ∈ c, ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
      (ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D ↔
        ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D')) ∧
    (∀ e ∈ i, ∀ m ∈ i, ZFSet.pair e m ∈ Z →
      ∃ a ∈ M.carrier, ZFSet.pair s' (ZFSet.pair (ZFSet.pair e m) a) ∈ D') ∧
    ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair i (ZFSet.pair t j) ∈ e) ∧
      ((∀ r ∈ (P S hβ).P, ∃ d ∈ t, (P S hβ).Le d r) → ∃ d ∈ t, (P S hβ).Le s' d) ∧
      (TableR (P S hβ).P (P S hβ).le ZFSet.omega T.B T.U t → ∃ n ∈ ZFSet.omega, n ∉ i ∧
        ∃ b ∈ T.hit, ZFSet.pair s' (ZFSet.pair n b) ∈ t) ∧
      ((∃ ρ ∈ R, TableR (P S hβ).P (P S hβ).le ZFSet.omega T.A ρ t) → ∀ r ∈ M.carrier,
        ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
          (ZFSet.pair r (ZFSet.pair (ZFSet.pair c m) a) ∈ D' ↔
            ZFSet.pair r (ZFSet.pair m a) ∈ t))

/-- The set of labels. -/
noncomputable def labels : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ s ∈ N, ∃ c ∈ ZFSet.omega, ∃ W ∈ N,
  ∃ D ∈ N, ∃ Z ∈ N, ∃ F ∈ N, ∃ E ∈ N, x = labelSet s c W D Z F E ∧ s ∈ (P S hβ).P ∧
    (∀ e ∈ ZFSet.omega, ∃ ρ ∈ R, ∀ m ∈ M.carrier, ∀ a ∈ M.carrier,
      ZFSet.pair (ZFSet.pair e m) a ∈ W → ZFSet.pair m a ∈ ρ) ∧
    TableR (P S hβ).P (P S hβ).le natPairs T.A W D ∧ (∀ z ∈ Z, ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      z = ZFSet.pair e m ∧ e ∈ c) ∧ ∀ e ∈ c, ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        (ZFSet.pair e m ∈ Z ↔ m ∉ k)) N

variable {S hβ T bad R N w e}

/-- The set of labels belongs to the model. -/
theorem labels_mem (hT : T.IsIn M.carrier) (hR : R ∈ M.carrier) (hN : N ∈ M.carrier) :
    labels S hβ T R N ∈ M.carrier := by
  obtain ⟨hA, -⟩ := hT
  have hg : natPairs ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  unfold labels TableR labelSet
  exact sep_mem_of_definable (by zfdef) hN

theorem definable_sup (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (Sup S hβ T bad w) := by
  obtain ⟨hA, -, hbad, -⟩ := hT
  have hg : natPairs ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold Sup FreeV AtS TableR ReadsR labelSet
  zfdef [hle, hb]

theorem definable_pre (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (PreAt S hβ T bad w) := by
  obtain ⟨hA, -, hbad, -⟩ := hT
  have hg : natPairs ∈ M.carrier := prod_mem omega_mem omega_mem
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold PreAt FreeV AtS TableR ReadsR labelSet
  zfdef [hle, hb]

theorem definable_ref (hT : T.IsIn M.carrier) (hR : R ∈ M.carrier) (hN : N ∈ M.carrier)
    (he : e ∈ M.carrier) : Definable3 M.carrier (Ref S hβ T R N e) := by
  obtain ⟨hA, -, hbad, hB, hU, hhit, -⟩ := hT
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  unfold Ref TableR labelSet
  zfdef [hle]

end Labels

end Relative

end Extending

end TopologyByExample.Forcing.RandomGuess
