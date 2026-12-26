/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRandom.Density
public import TopologyByExample.Wip.HereditaryRandom.Dominated
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Traces of a relation on initial parts of a countable ordinal

Let the conditions of a poset force a relation on `ω₁` by means of a set `E` in the model. For each
countable ordinal `ξ` an enumeration in the model gives an increasing sequence of finite sets which
exhausts `ξ`. The conditions which force that `s` is the set of those points of the `n`-th finite
set which are related to `η` form a regular set, and the union of the sets which represent them is
almost everywhere given by a pattern of the events that `ζ` is related to `η`.

The conditions below which these sets are dominated by those for which `ξ` is related to `η` as
well form a single set in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter
open scoped Topology

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- The set `h` gives an injection from each countable ordinal into `ω`. -/
structure IsEnum (M : Set ZFSet.{u}) [TransitiveModel M] (h : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : h ∈ M
  /-- Each element of a countable ordinal has an index. -/
  exists_index : ∀ ξ ∈ aleph1In M, ∀ ζ ∈ ξ, ∃ k ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair ξ ζ) k ∈ h
  /-- Different elements have different indices. -/
  inj : ∀ ξ ∈ aleph1In M, ∀ ζ ∈ ξ, ∀ ζ' ∈ ξ, ∀ k ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair ξ ζ) k ∈ h → ZFSet.pair (ZFSet.pair ξ ζ') k ∈ h → ζ = ζ'

/-- The model has a uniform family of injections from the countable ordinals into `ω`. -/
theorem exists_isEnum (M : Set ZFSet.{u}) [TransitiveModel M] : ∃ h, IsEnum M h := by
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB := powersetIn_mem (prod_mem hW hω)
  have hR : Definable3 M (fun ξ _ y : ZFSet.{u} ↦ IsInjection ξ ZFSet.omega y) := by
    unfold IsInjection
    zfdef
  obtain ⟨T, hT, hTf, h⟩ := exists_recursion_of_definable hW isOrdinal_aleph1In hB
    ((mem_powersetIn (prod_mem hW hω)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩) hR
  have hinj (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) : IsInjection ξ ZFSet.omega (apply T ξ) := by
    obtain ⟨y, hy, hyi⟩ := isCountableIn_of_mem_aleph1In hξ
    refine h ξ hξ ⟨y, (mem_powersetIn (prod_mem hW hω)).mpr ⟨hy, fun q hq ↦ ?_⟩, hyi⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hyi.1.1 hq)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans ha hξ, hb⟩
  have hTn := isFunction_of_isFunc hTf
  have hpr (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M) : ZFSet.pair ξ (apply T ξ) ∈ T :=
    pair_apply_mem hTn (by rwa [dom_eq_of_isFunc hTf])
  have hWW := prod_mem hW hW
  have hd : Definable2 M (fun q k ↦ ∃ ξ ∈ aleph1In M, ∃ ζ ∈ ξ, q = ZFSet.pair ξ ζ ∧
      ∃ y ∈ powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega), ZFSet.pair ξ y ∈ T ∧
        ZFSet.pair ζ k ∈ y) := by zfdef
  have hiff {ξ ζ k : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (hζ : ζ ∈ ξ) :
      ZFSet.pair (ZFSet.pair ξ ζ) k ∈ ZFSet.pairSep (fun q k ↦ ∃ ξ ∈ aleph1In M, ∃ ζ ∈ ξ,
        q = ZFSet.pair ξ ζ ∧ ∃ y ∈ powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega),
          ZFSet.pair ξ y ∈ T ∧ ZFSet.pair ζ k ∈ y) (ZFSet.prod (aleph1In M) (aleph1In M))
            ZFSet.omega ↔ ZFSet.pair ζ k ∈ apply T ξ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨q, -, k', -, he, ξ', -, ζ', -, he', y, -, hy, hk⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      rwa [apply_eq_of_mem hTn hy]
    · intro h
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hξ, isOrdinal_aleph1In.isTransitive.mem_trans hζ hξ⟩, k,
        (ZFSet.pair_mem_prod.mp ((hinj ξ hξ).1.1 h)).2, rfl, ξ, hξ, ζ, hζ, rfl, _,
        (ZFSet.pair_mem_prod.mp (hTf.1 (hpr ξ hξ))).2, hpr ξ hξ, h⟩
  refine ⟨_, pairSep_mem hd hWW hω, fun ξ hξ ζ hζ ↦ ?_, fun ξ hξ ζ hζ ζ' hζ' k hk h1 h2 ↦ ?_⟩
  · have := pair_apply_mem (isFunction_of_isFunc (hinj ξ hξ).1)
      (by rwa [dom_eq_of_isFunc (hinj ξ hξ).1] : ζ ∈ dom (apply T ξ))
    exact ⟨_, (ZFSet.pair_mem_prod.mp ((hinj ξ hξ).1.1 this)).2, (hiff hξ hζ).mpr this⟩
  · exact (hinj ξ hξ).2 ζ hζ ζ' hζ' k hk ((hiff hξ hζ).mp h1) ((hiff hξ hζ').mp h2)

/-- The elements of `ξ` with an index below `n`. -/
@[expose] def Below (h ξ n ζ : ZFSet.{u}) : Prop :=
  ζ ∈ ξ ∧ ∃ k ∈ n, ZFSet.pair (ZFSet.pair ξ ζ) k ∈ h

/-- Only finitely many elements have an index below a natural number. -/
theorem IsEnum.finite_below {M : Set ZFSet.{u}} [TransitiveModel M] {h : ZFSet.{u}}
    (hh : IsEnum M h) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (n : ℕ) :
    {ζ | Below h ξ (zfNat n) ζ}.Finite := by
  have hex (ζ : ZFSet.{u}) (hζ : ζ ∈ {ζ | Below h ξ (zfNat n) ζ}) :
      ∃ k < n, ZFSet.pair (ZFSet.pair ξ ζ) (zfNat k) ∈ h := by
    obtain ⟨-, k, hk, h⟩ := hζ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hk
      (zfNat_mem_omega n))
    exact ⟨k, (zfNat_mem_zfNat_iff k n).mp hk, h⟩
  choose! k hk hkh using hex
  refine Set.Finite.of_finite_image ((Set.finite_Iio n).subset
    (Set.image_subset_iff.mpr fun ζ hζ ↦ hk ζ hζ)) fun ζ hζ ζ' hζ' he ↦ ?_
  exact hh.inj ξ hξ ζ hζ.1 ζ' hζ'.1 _ (zfNat_mem_omega _) (hkh ζ hζ) (he ▸ hkh ζ' hζ')

section Trace

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {E h U : ZFSet.{u}}

/-- The condition decides which of the elements of `ξ` with an index below `n` are related to `η`,
and `s` contains exactly those which are. -/
@[expose] def Trc (P : ForcingPoset M.carrier) (E h s ξ n η p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ ζ ∈ ξ, (∃ k ∈ n, ZFSet.pair (ZFSet.pair ξ ζ) k ∈ h) →
    (ζ ∈ s → ZFSet.pair p (ZFSet.pair ζ η) ∈ E) ∧
      (ζ ∉ s → ∀ q ∈ P.P, P.Le q p → ZFSet.pair q (ZFSet.pair ζ η) ∉ E)

/-- Moreover `ξ` is related to `η`. -/
@[expose] def TrcIn (P : ForcingPoset M.carrier) (E h s ξ n η p : ZFSet.{u}) : Prop :=
  Trc P E h s ξ n η p ∧ ZFSet.pair p (ZFSet.pair ξ η) ∈ E

theorem isRegularSet_trc (hE : E ∈ M.carrier)
    (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E) (hh : h ∈ M.carrier)
    {s ξ n η : ZFSet.{u}} (hs : s ∈ M.carrier) (hξ : ξ ∈ M.carrier) (hn : n ∈ M.carrier)
    (hη : η ∈ M.carrier) : IsRegularSet P (Trc P E h s ξ n η) where
  definable := by
    have hP := P.P_mem
    have hle := definable_le P
    unfold Trc
    zfdef [hle]
  down p q hqp hp := ⟨hqp.mem_left, fun ζ hζ hb ↦ ⟨fun h ↦ (hr _).down _ _ hqp ((hp.2 ζ hζ hb).1 h),
    fun h r hr hrq ↦ (hp.2 ζ hζ hb).2 h r hr (hrq.trans hqp)⟩⟩
  up p hp h := ⟨hp, fun ζ hζ hb ↦ ⟨fun hs ↦ (hr _).up p hp fun q hq ↦ by
      obtain ⟨r, hrq, hr⟩ := h q hq
      exact ⟨r, hrq, (hr.2 ζ hζ hb).1 hs⟩, fun hs q hqP hq hqE ↦ by
      obtain ⟨r, hrq, hr'⟩ := h q hq
      exact (hr'.2 ζ hζ hb).2 hs r hr'.1 (.refl hr'.1) ((hr _).down _ _ hrq hqE)⟩⟩

/-- The conjunction of two regular properties is regular. -/
theorem IsRegularSet.and {S T : ZFSet.{u} → Prop} (hS : IsRegularSet P S) (hT : IsRegularSet P T) :
    IsRegularSet P fun p ↦ S p ∧ T p where
  definable := (hS.definable.and hT.definable).of_iff fun _ _ ↦ Iff.rfl
  down p q hqp h := ⟨hS.down p q hqp h.1, hT.down p q hqp h.2⟩
  up p hp h := ⟨hS.up p hp fun q hq ↦ let ⟨r, hr, h⟩ := h q hq; ⟨r, hr, h.1⟩,
    hT.up p hp fun q hq ↦ let ⟨r, hr, h⟩ := h q hq; ⟨r, hr, h.2⟩⟩

variable {m}

theorem mem_event_iff {S : ZFSet.{u} → Prop} {x : m.X} :
    x ∈ m.event S ↔ ∃ p ∈ m.pointFilter x, S p := by
  simp only [MeasureRep.event, MeasureRep.pointFilter, Set.mem_iUnion, Set.mem_ofPred, exists_prop]
  exact ⟨fun ⟨p, ⟨h1, h2⟩, h3⟩ ↦ ⟨p, ⟨h1, h3⟩, h2⟩, fun ⟨p, ⟨h1, h3⟩, h2⟩ ↦ ⟨p, ⟨h1, h2⟩, h3⟩⟩

/-- Almost every point lies in the event of a regular set or of the conditions without extensions
in it. -/
theorem ae_or_perp {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) :
    ∀ᵐ x ∂m.μ, x ∈ m.event S ∨ x ∈ m.event (Perp P S) := by
  have := measure_eq_zero_iff_ae_notMem.mp
    ((measureReal_eq_zero_iff (measure_ne_top _ _)).mp (m.null_compl hS))
  filter_upwards [this] with x hx
  exact not_not.mp hx

/-- The event of a conjunction of regular properties is the intersection of the events. -/
theorem ae_event_and {S T : ZFSet.{u} → Prop} (hS : IsRegularSet P S) (hT : IsRegularSet P T) :
    ∀ᵐ x ∂m.μ, x ∈ m.event (fun p ↦ S p ∧ T p) ↔ x ∈ m.event S ∧ x ∈ m.event T := by
  filter_upwards [m.ae_isGeneric] with x hG
  simp only [mem_event_iff]
  constructor
  · exact fun ⟨p, hp, h1, h2⟩ ↦ ⟨⟨p, hp, h1⟩, p, hp, h2⟩
  · rintro ⟨⟨p, hp, h1⟩, q, hq, h2⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨r, hr, hS.down _ _ hrp h1, hT.down _ _ hrq h2⟩

/-- The countable ordinals of the model, as an index type. -/
abbrev Idx (M : Set ZFSet.{u}) [TransitiveModel M] : Type (u + 1) :=
  {ζ : ZFSet.{u} // ζ ∈ aleph1In M}

/-- The event that `ζ` is related to `η`. -/
@[expose] def relEvent (m : MeasureRep.{u, v} M.carrier P) (E : ZFSet.{u}) (ζ : Idx M.carrier)
    (η : ZFSet.{u}) : Set m.X :=
  m.event fun p ↦ ZFSet.pair p (ZFSet.pair ζ.val η) ∈ E

/-- The event of a trace is a pattern of the events of the relation. -/
theorem ae_event_trc (hr : ∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E)
    {s ξ η : ZFSet.{u}} {n : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) {t σ : Finset (Idx M.carrier)}
    (ht : ∀ ζ : Idx M.carrier, ζ ∈ t ↔ Below h ξ n ζ.val) (hs : ∀ ζ ∈ t, ζ ∈ σ ↔ ζ.val ∈ s) :
    ∀ᵐ x ∂m.μ, x ∈ m.event (Trc P E h s ξ n η) ↔ x ∈ Sampling.pat (relEvent m E · η) σ t := by
  classical
  have h1 : ∀ᵐ x ∂m.μ, ∀ ζ ∈ t, x ∈ relEvent m E ζ η ∨
      x ∈ m.event (Perp P fun p ↦ ZFSet.pair p (ZFSet.pair ζ.val η) ∈ E) :=
    (ae_ball_iff (Finset.countable_toSet t)).mpr fun ζ _ ↦ ae_or_perp (hr _)
  filter_upwards [m.ae_isGeneric, h1] with x hG h1
  have hmem {ζ : ZFSet.{u}} (hζ : Below h ξ n ζ) : ∃ hζ' : ζ ∈ aleph1In M.carrier,
      (⟨ζ, hζ'⟩ : Idx M.carrier) ∈ t :=
    ⟨isOrdinal_aleph1In.isTransitive.mem_trans hζ.1 hξ, (ht _).mpr hζ⟩
  rw [mem_event_iff]
  constructor
  · rintro ⟨p, hp, hpP, h2⟩ ζ hζ
    obtain ⟨hζξ, hb⟩ := (ht ζ).mp hζ
    rw [hs ζ hζ]
    refine ⟨fun hx ↦ ?_, fun hx ↦ mem_event_iff.mpr ⟨p, hp, (h2 _ hζξ hb).1 hx⟩⟩
    by_contra hn
    obtain ⟨q, hq, hqE⟩ := mem_event_iff.mp hx
    obtain ⟨r, hr', hrp, hrq⟩ := hG.directed hp hq
    exact (h2 _ hζξ hb).2 hn r (hG.subset hr') hrp ((hr _).down _ _ hrq hqE)
  · intro hx
    -- a condition for each index
    have hex (ζ : Idx M.carrier) (hζ : ζ ∈ t) : ∃ p ∈ m.pointFilter x,
        (ζ.val ∈ s → ZFSet.pair p (ZFSet.pair ζ.val η) ∈ E) ∧
          (ζ.val ∉ s → ∀ q ∈ P.P, P.Le q p → ZFSet.pair q (ZFSet.pair ζ.val η) ∉ E) := by
      by_cases hs' : ζ.val ∈ s
      · obtain ⟨p, hp, hpE⟩ := mem_event_iff.mp ((hx ζ hζ).mpr ((hs ζ hζ).mpr hs'))
        exact ⟨p, hp, fun _ ↦ hpE, fun h ↦ (h hs').elim⟩
      · obtain ⟨p, hp, hpE⟩ := mem_event_iff.mp ((h1 ζ hζ).resolve_left fun h ↦
          hs' ((hs ζ hζ).mp ((hx ζ hζ).mp h)))
        exact ⟨p, hp, fun h ↦ (hs' h).elim, fun _ q hq hqp ↦ hpE.2 q hq hqp⟩
    choose! p hp hp1 hp2 using hex
    have hdir (t' : Finset (Idx M.carrier)) (h : t' ⊆ t) :
        ∃ r ∈ m.pointFilter x, ∀ ζ ∈ t', P.Le r (p ζ) := by
      induction t' using Finset.induction_on with
      | empty => exact ⟨P.one, hG.one_mem, by simp⟩
      | insert ζ t' _ ih =>
        obtain ⟨r, hr, h1⟩ := ih fun _ h' ↦ h (Finset.mem_insert_of_mem h')
        obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr (hp ζ (h (Finset.mem_insert_self _ _)))
        refine ⟨q, hq, fun ζ' h' ↦ ?_⟩
        rcases Finset.mem_insert.mp h' with rfl | h'
        · exact hqp
        · exact hqr.trans (h1 ζ' h')
    obtain ⟨r, hrG, hrp⟩ := hdir t subset_rfl
    refine ⟨r, hrG, hG.subset hrG, fun ζ hζ hb ↦ ?_⟩
    obtain ⟨hζ', hζt⟩ := hmem ⟨hζ, hb⟩
    exact ⟨fun h ↦ (hr _).down _ _ (hrp _ hζt) (hp1 _ hζt h),
      fun h q hq hqr ↦ hp2 _ hζt h q hq (hqr.trans (hrp _ hζt))⟩

variable (m) in
/-- The comparison of the measures of two conditions, as a relation of two pairs. -/
private def Cmp (z w : ZFSet.{u}) : Prop :=
  ∃ r ∈ P.P, ∃ r' ∈ P.P, ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, z = ZFSet.pair r r' ∧
    w = ZFSet.pair a b ∧ (r ∈ P.P ∧ r' ∈ P.P ∧ ∃ i j : ℕ, a = zfNat i ∧ b = zfNat j ∧
      (i : ℝ) * m.μ.real (m.c r) ≤ (1 : ℕ) * j * m.μ.real (m.c r'))

private theorem definable2_cmp : Definable2 M.carrier (Cmp m) := by
  have hP := P.P_mem
  have h4 : DefinablePred M.carrier (fun ρ ↦ ρ 3 ∈ P.P ∧ ρ 2 ∈ P.P ∧ ∃ i j : ℕ, ρ 1 = zfNat i ∧
      ρ 0 = zfNat j ∧ (i : ℝ) * m.μ.real (m.c (ρ 3)) ≤ (1 : ℕ) * j * m.μ.real (m.c (ρ 2))) :=
    ((m.compare 1).reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  unfold Cmp
  zfdef [h4]

private theorem cmp_iff {r r' : ZFSet.{u}} (hr : r ∈ P.P) (hr' : r' ∈ P.P) (a b : ℕ) :
    Cmp m (ZFSet.pair r r') (ZFSet.pair (zfNat a) (zfNat b)) ↔
      a * m.μ.real (m.c r) ≤ b * m.μ.real (m.c r') := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, h1, h2, -, -, i, j, rfl, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := zfNat_injective ha
    obtain rfl := zfNat_injective hb
    simpa using h
  · exact fun h ↦ ⟨r, hr, r', hr', _, zfNat_mem_omega a, _, zfNat_mem_omega b, rfl, rfl, hr, hr',
      a, b, rfl, rfl, by simpa using h⟩

theorem definable2_beats (hE : E ∈ M.carrier) (hh : h ∈ M.carrier) {s ξ n : ZFSet.{u}}
    (hs : s ∈ M.carrier) (hξ : ξ ∈ M.carrier) (hn : n ∈ M.carrier) (a b : ℕ) :
    Definable2 M.carrier (Beats m (Trc P E h s ξ n) (TrcIn P E h s ξ n) a b) := by
  have hP := P.P_mem
  have hle := definable_le P
  have hc := definable2_cmp (m := m)
  have ha : zfNat.{u} a ∈ M.carrier := trans omega_mem (zfNat_mem_omega a)
  have hb : zfNat.{u} b ∈ M.carrier := trans omega_mem (zfNat_mem_omega b)
  have h1 : Definable2 M.carrier (fun p η ↦ ∃ r' ∈ P.P, P.Le r' p ∧ TrcIn P E h s ξ n η r' ∧
      ∀ r ∈ P.P, P.Le r p → Trc P E h s ξ n η r →
        Cmp m (ZFSet.pair r r') (ZFSet.pair (zfNat a) (zfNat b))) := by
    unfold TrcIn Trc
    zfdef [hle, hc]
  refine h1.of_iff fun ρ _ ↦ exists_congr fun r' ↦ and_congr_right fun hr' ↦ ?_
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun r ↦ ?_
  exact forall_congr' fun hr ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    (cmp_iff hr hr' a b)

variable (m) in
/-- The set `T` of the model consists of the conditions below which the traces are dominated,
together with the data of the traces. -/
structure IsDomSet (Q : ForcingPoset M.carrier) (E h U T : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : T ∈ M.carrier
  /-- The members of the set are given by dominated traces. -/
  iff : ∀ p, ∀ s ∈ M.carrier, s ⊆ aleph1In M.carrier → ∀ ξ ∈ aleph1In M.carrier, ∀ n a b : ℕ,
    ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ (ZFSet.pair (zfNat n)
      (ZFSet.pair (zfNat a) (zfNat b))))) ∈ T ↔
        Dominated m Q U (Trc P E h s ξ (zfNat n)) (TrcIn P E h s ξ (zfNat n)) a b p

/-- The conditions below which the traces are dominated form a set in the model. -/
theorem exists_isDomSet (hE : E ∈ M.carrier) (hh : h ∈ M.carrier)
    (hU : U ∈ M.carrier) : ∃ T, IsDomSet m Q E h U T := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  have hQP := Q.P_mem
  have hPw := powersetIn_mem hW
  have hle := definable_le P
  have hleQ := definable_le Q
  have hc := definable2_cmp (m := m)
  let R (t : ZFSet.{u}) : Prop := ∃ p ∈ Q.P, ∃ s ∈ powersetIn M.carrier (aleph1In M.carrier),
    ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
      t = ZFSet.pair p (ZFSet.pair s (ZFSet.pair ξ (ZFSet.pair n (ZFSet.pair a b)))) ∧
        ∀ p' ∈ Q.P, Q.Le p' p → ∃ V ∈ U, ∀ η ∈ V, ∃ r' ∈ P.P, P.Le r' p' ∧
          TrcIn P E h s ξ n η r' ∧ ∀ r ∈ P.P, P.Le r p' → Trc P E h s ξ n η r →
            Cmp m (ZFSet.pair r r') (ZFSet.pair a b)
  have hR : Definable1 M.carrier R := by
    unfold R TrcIn Trc
    zfdef [hle, hleQ, hc]
  have hB := prod_mem hQP (prod_mem hPw (prod_mem hW (prod_mem hω (prod_mem hω hω))))
  refine ⟨_, sep_mem_of_definable hR hB, fun p s hs hsW ξ hξ n a b ↦ ?_⟩
  have hcongr (p' : ZFSet.{u}) (hp' : p' ∈ Q.P) (η : ZFSet.{u}) :
      (∃ r' ∈ P.P, P.Le r' p' ∧ TrcIn P E h s ξ (zfNat n) η r' ∧ ∀ r ∈ P.P, P.Le r p' →
        Trc P E h s ξ (zfNat n) η r → Cmp m (ZFSet.pair r r') (ZFSet.pair (zfNat a) (zfNat b))) ↔
      Beats m (Trc P E h s ξ (zfNat n)) (TrcIn P E h s ξ (zfNat n)) a b p' η := by
    refine exists_congr fun r' ↦ and_congr_right fun hr' ↦ ?_
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun r ↦ ?_
    exact forall_congr' fun hr ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ cmp_iff hr hr' a b
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p', hp', s', -, ξ', -, n', -, a', -, b', -, he, H⟩
    simp only [ZFSet.pair_inj] at he
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := he
    refine ⟨hp', fun q hq hqp ↦ ?_⟩
    obtain ⟨V, hV, H⟩ := H q hq hqp
    exact ⟨V, hV, fun η hη ↦ (hcongr q hq η).mp (H η hη)⟩
  · rintro ⟨hp, H⟩
    have hs' := (mem_powersetIn hW).mpr ⟨hs, hsW⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hs', ZFSet.pair_mem_prod.mpr
      ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩⟩⟩⟩⟩, p, hp, s, hs', ξ, hξ, _, zfNat_mem_omega n, _,
      zfNat_mem_omega a, _, zfNat_mem_omega b, rfl, fun q hq hqp ↦ ?_⟩
    obtain ⟨V, hV, H⟩ := H q hq hqp
    exact ⟨V, hV, fun η hη ↦ (hcongr q hq η).mpr (H η hη)⟩

end Trace

end TopologyByExample.Forcing
