/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Columns
public import TopologyByExample.Forcing.Capture.Signs.Small.Events
import TopologyByExample.Forcing.CreatureModel.Covering
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MixedIteration.Basic
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Preservation of small meagre covers

In a probability algebra extension a name for an integer at position `n` has at most `2 ^ n`
values of probability greater than `2 ^ (-n)`. A ground-model column eventually avoiding those
values is almost surely eventually different from the name. We apply this simultaneously to
all ground-model names and use the covering theorem for families avoiding singleton slaloms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open PartitionForcing CreatureQSet

/-- Bound an extended cardinal by bounding all finite subfamilies. -/
theorem encard_le_of_finsets {α : Type*} {s : Set α} {k : ℕ}
    (h : ∀ t : Finset α, (∀ i ∈ t, i ∈ s) → t.card ≤ k) : s.encard ≤ k := by
  by_contra! hlt
  have hl : ((k + 1 : ℕ) : ℕ∞) ≤ s.encard := by
    generalize s.encard = c at hlt ⊢
    cases c with
    | top => exact le_top
    | coe c =>
      have : k < c := by exact_mod_cast hlt
      exact_mod_cast this
  obtain ⟨t, hts, ht⟩ := Set.exists_subset_encard_eq hl
  have hf := Set.finite_of_encard_eq_coe ht
  have hb := h hf.toFinset (fun i hi ↦ hts (hf.mem_toFinset.mp hi))
  rw [hf.encard_eq_coe_toFinset_card] at ht
  exact Nat.not_succ_le_self _ ((ENat.natCast_inj.mp ht) ▸ hb)

/-- Geometrically small probabilities imply almost sure eventual avoidance. -/
theorem ae_misses {α : Type*} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {A : ℕ → Set α} (h : ∀ᶠ n : ℕ in atTop, μ.real (A n) ≤ (2⁻¹ : ℝ) ^ n) :
    ∀ᵐ x ∂μ, ∀ᶠ n : ℕ in atTop, x ∉ A n := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  have hs : Summable fun n : ℕ ↦ μ.real (A n) := by
    rw [← summable_nat_add_iff N]
    have hg : Summable fun n : ℕ ↦ (2⁻¹ : ℝ) ^ n :=
      summable_geometric_of_lt_one (by norm_num) (by norm_num)
    exact Summable.of_nonneg_of_le (fun _ ↦ measureReal_nonneg)
      (fun n ↦ hN _ (Nat.le_add_left N n)) ((summable_nat_add_iff N).mpr hg)
  apply ae_eventually_notMem
  simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _)] using
    hs.tsum_ofReal_ne_top

/-- The geometric width is represented in every transitive model. -/
theorem exists_two_pow (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ σ, Width V (fun n ↦ 2 ^ n) σ :=
  exists_width_of_primrec (Primrec.nat_iff.mp
    ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {A : ZFSet.{u} → Set m.X} {E x : ZFSet.{u}}

/-- The heavy entries of a pairwise disjoint family form a small slalom. -/
private theorem heavy_slalom (hA : IsEvent m A) (hm : ∀ z, MeasurableSet (A z))
    (hd : ∀ n : ℕ, ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, a ≠ b →
      Disjoint (A (ZFSet.pair (zfNat n) a)) (A (ZFSet.pair (zfNat n) b))) :
    ∃ S, Slim M.carrier ZFSet.omega (fun n ↦ 2 ^ n) S ∧
      ∀ n : ℕ, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat n) a ∉ S →
        m.μ.real (A (ZFSet.pair (zfNat n) a)) ≤ (2⁻¹ : ℝ) ^ n := by
  have hω := omega_mem (M := M.carrier)
  obtain ⟨σ, hw⟩ := exists_two_pow M.carrier
  have hσ := hw.mem
  have hc := hA.above 1
  have h1 := nat_mem (V := M.carrier) 1
  let R (n a : ZFSet.{u}) := ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ σ ∧
    MeasureAbove m A 1 (ZFSet.pair n a) k (zfNat 1)
  let S := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hs : S ∈ M.carrier := pairSep_mem (by unfold R; zfdef [hc]) hω hω
  have he {n : ℕ} {a : ZFSet.{u}} : ZFSet.pair (zfNat n) a ∈ S ↔
      a ∈ ZFSet.omega ∧ 1 < (2 : ℝ) ^ n * m.μ.real (A (ZFSet.pair (zfNat n) a)) := by
    rw [Filling.pair_mem_pairSep, and_iff_right (zfNat_mem_omega n)]
    refine and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨k, -, hk, h⟩
      obtain rfl := hw.eq hk
      simpa only [above_iff, Nat.cast_one, Nat.cast_pow, Nat.cast_ofNat, one_mul] using h
    · intro h
      refine ⟨_, zfNat_mem_omega _, hw.val n, above_iff.mpr ?_⟩
      simpa using h
  refine ⟨S, ⟨hs, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun n a ha h ↦ ?_⟩
  · obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
  · let B (a : ZFSet.{u}) := A (ZFSet.pair (zfNat n) a)
    refine encard_le_of_finsets fun t ht ↦ ?_
    have hp : Set.PairwiseDisjoint (t : Set ZFSet.{u}) B :=
      fun a ha b hb ↦ hd n a (he.mp (ht a ha)).1 b (he.mp (ht b hb)).1
    have h₁ : (t.card : ℝ) ≤ ∑ a ∈ t, (2 : ℝ) ^ n * m.μ.real (B a) := by
      simpa using Finset.sum_le_sum (s := t) (f := fun _ ↦ (1 : ℝ))
        (g := fun a ↦ (2 : ℝ) ^ n * m.μ.real (B a)) fun a ha ↦ (he.mp (ht a ha)).2.le
    rw [← Finset.mul_sum, ← measureReal_biUnion_finset hp (fun _ _ ↦ hm _)] at h₁
    exact_mod_cast h₁.trans (mul_le_of_le_one_right (by positivity) measureReal_le_one)
  · rw [inv_pow, ← one_div, le_div_iff₀' (by positivity)]
    exact not_lt.mp fun h' ↦ h (he.mpr ⟨ha, h'⟩)

/-- Refine membership events to the case where the given value is the only one in the
section. This makes the events disjoint without restricting the name. -/
private theorem exists_disjoint (hA : IsEvent m A) (hm : ∀ z, MeasurableSet (A z)) :
    ∃ B, IsEvent m B ∧ (∀ z, MeasurableSet (B z)) ∧
      (∀ n : ℕ, ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, a ≠ b →
        Disjoint (B (ZFSet.pair (zfNat n) a)) (B (ZFSet.pair (zfNat n) b))) ∧
      ∀ n : ℕ, ∀ a ∈ ZFSet.omega.{u}, ∀ r, r ∈ A (ZFSet.pair (zfNat n) a) →
        (∀ b ∈ ZFSet.omega.{u}, r ∈ A (ZFSet.pair (zfNat n) b) → b = a) →
        r ∈ B (ZFSet.pair (zfNat n) a) := by
  let R (z i : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair n a ∧ i = ZFSet.pair n b ∧ ¬ b = a
  have hR : Definable2 M.carrier R := by unfold R; zfdef
  refine ⟨_, hA.inter (hA.pull hR).compl, fun z ↦ (hm z).inter (measurableSet_pull hm z).compl,
    ?_, fun n a _ r h hu ↦ ⟨h, ?_⟩⟩
  · intro n a ha b hb hne
    refine Set.disjoint_left.mpr fun r hr hr' ↦ hr.2 ⟨_, pair_mem (nat_mem n)
      (trans omega_mem hb), ?_, hr'.1⟩
    exact ⟨_, zfNat_mem_omega n, a, ha, b, hb, rfl, rfl, hne.symm⟩
  · rintro ⟨i, -, ⟨n', -, a', -, b, hb, he, rfl, hne⟩, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hne (hu b hb hr)

/-- For a fixed family of mutually exclusive events, every sufficiently late column almost
surely misses the selected value eventually. -/
private theorem ae_avoid (hx : RandomColumns M.carrier x)
    (h : Avoiding M.carrier (fun n ↦ 2 ^ n) x)
    (hA : IsEvent m A) (hm : ∀ z, MeasurableSet (A z))
    (hd : ∀ n : ℕ, ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, a ≠ b →
      Disjoint (A (ZFSet.pair (zfNat n) a)) (A (ZFSet.pair (zfNat n) b))) :
    ∀ᵐ r ∂m.μ, ∃ ξ ∈ aleph1In M.carrier, ∀ l ∈ aleph1In M.carrier, ξ ⊆ l →
      ∀ᶠ n : ℕ in atTop, ∀ a, ZFSet.pair l (ZFSet.pair (zfNat n) a) ∈ x →
        r ∉ A (ZFSet.pair (zfNat n) a) := by
  obtain ⟨S, hS, hs⟩ := heavy_slalom hA hm hd
  obtain ⟨ξ, hξ, hmiss⟩ := h S hS
  have hc : {l | l ∈ aleph1In M.carrier}.Countable :=
    M.countable.mono fun _ hl ↦ trans aleph1In_mem hl
  refine Eventually.mono ((ae_ball_iff hc).mpr ?_) (fun _ h ↦ ⟨ξ, hξ, h⟩)
  intro l hl
  by_cases hξl : ξ ⊆ l
  · choose a ha using hx.val l hl
    have hm : ∀ᶠ n : ℕ in atTop, m.μ.real (A (ZFSet.pair (zfNat n) (zfNat (a n)))) ≤
        (2⁻¹ : ℝ) ^ n := (hmiss l hl hξl).mono fun n hn ↦
      hs n _ (zfNat_mem_omega _) (hn _ ((ha n _).mpr rfl))
    filter_upwards [ae_misses hm] with r hr _
    filter_upwards [hr] with n hn b hb
    rwa [(ha n b).mp hb]
  · exact .of_forall fun _ h ↦ (hξl h).elim

/-- A definable relation is read as a slalom of width one only on points at which the
disjoint refinement gives the same values. -/
private theorem ae_avoid_read (m : MeasureRep.{u, v} M.carrier P)
    (hx : RandomColumns M.carrier x) (h : Avoiding M.carrier (fun n ↦ 2 ^ n) x) :
    ∀ᵐ r ∂m.μ, ∀ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) →
      ∃ ξ ∈ aleph1In M.carrier, ∀ l ∈ aleph1In M.carrier, ξ ⊆ l →
        ∀ᶠ n : ℕ in atTop, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair (zfNat n) a) ∈ x →
          r ∈ read m E (ZFSet.pair (zfNat n) a) →
          ¬ ∀ b ∈ ZFSet.omega.{u}, r ∈ read m E (ZFSet.pair (zfNat n) b) → b = a := by
  refine (ae_ball_iff M.countable).mpr fun E hE ↦ ?_
  by_cases hd : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E
  · obtain ⟨B, hB, hm, hd', huq⟩ := exists_disjoint (isEvent_read m hE hd)
      (fun _ ↦ m.measurableSet_event _)
    filter_upwards [ae_avoid hx h hB hm hd'] with r hr _
    obtain ⟨ξ, hξ, hs⟩ := hr
    refine ⟨ξ, hξ, fun l hl hξl ↦ (hs l hl hξl).mono fun n hn a ha hxa hr hu ↦ ?_⟩
    exact hn a hxa (huq n a ha r hr hu)
  · exact .of_forall fun _ h ↦ (hd h).elim

/-- A ccc forcing with a probability representation preserves a small meagre cover whenever
the ground model has a large bounding number, at almost every generic point. -/
theorem ae_meagreCovering (m : MeasureRep.{u, v} M.carrier P) (hp : HasCCC M.carrier P)
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      MeagreCoveringEqAleph1In (M.extend P hG).carrier := by
  obtain ⟨σ, hw⟩ := exists_two_pow M.carrier
  obtain ⟨x, hx, h⟩ := columns_of_meagreCovering hc hb hw
  filter_upwards [ae_avoid_read m hx h] with r hr hG
  have h1 := ccc_aleph1In_eq M P hp hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine Avoiding.meagreCoveringEqAleph1In (s := fun _ ↦ 1) ?_ (fun _ ↦ le_rfl)
    (hsub hx.mem) ?_
  · intro S hS
    obtain ⟨E, hE, hd, he⟩ := exists_read hG (prod_mem omega_mem omega_mem) hS.mem
    obtain ⟨ξ, hξ, hξs⟩ := hr E hE hd
    rw [h1]
    refine ⟨ξ, hξ, fun l hl hξl ↦ (hξs l hl hξl).mono fun n hn a ha hsa ↦ ?_⟩
    have hsa' := ZFSet.pair_mem_prod.mp (hS.sub hsa)
    refine hn _ hsa'.2 ha ((he _ (hS.sub hsa)).mp hsa) fun b hb hsb ↦ ?_
    have hle : (slice S n).encard ≤ 1 := by simpa using hS.bound n
    exact Set.encard_le_one_iff.mp hle b a
      ((he _ (ZFSet.pair_mem_prod.mpr ⟨hsa'.1, hb⟩)).mpr hsb) hsa
  · rw [h1]
    intro l hl n
    obtain ⟨a, ha⟩ := hx.val l hl n
    exact ⟨a, (ha _).mpr rfl⟩

end TopologyByExample.Forcing.CaptureSmall
