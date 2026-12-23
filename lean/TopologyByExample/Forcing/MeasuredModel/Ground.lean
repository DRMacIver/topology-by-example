/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
public import TopologyByExample.Forcing.MeasuredModel.Stage
public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.PartitionTight.Closure
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PointKept.Cover
import TopologyByExample.Forcing.PPoint.LimitCofinal
import TopologyByExample.Forcing.RandomGuess.RealChoice
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The ground model for the measured poset

Assume the continuum hypothesis. A recursion on the countable ordinals gives points `a δ` of the
Cantor space, slaloms `S δ` and functions `x δ` such that

* the functions form a family which avoids all slaloms of a large width,
* the function `x l` avoids the slalom `S δ` if `δ ≤ l`, and
* each countable elementary submodel `N` with `N ∩ ω₁ = δ` which contains the parameters is good
  for the system of tests given by `a δ` and `S δ`: the point avoids all small sets in `N`, and the
  slalom contains almost all values at the point of the sequences in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit RandomGuess
open MeasuredQSet RandomKept Encodable Filter
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N ι r l δ : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The sequence `r` of codes of stages, in which all earlier stages and all sets of natural numbers
with an earlier number are taken into account. -/
structure IsBase (V : Set ZFSet.{u}) [TransitiveModel V] (ι r : ZFSet.{u})
    (U : ZFSet.{u} → Set ℕ) : Prop where
  memι : ι ∈ V
  inj : IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι
  mem : r ∈ V
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r
  real : ∀ α ∈ aleph1In V, U α ∈ reals V ∧ apply r α = natSet (U α)
  stage : ∀ α ∈ aleph1In V, ∃ G ∈ reals V, IsStage G (U α) ∧ (∀ β ∈ α, ∃ n, row G n = U β) ∧
    ∀ S ∈ reals V, ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S

/-- **The construction under the continuum hypothesis.** -/
theorem exists_isBase (hCH : CHIn V) : ∃ ι r U, IsBase V ι r U := by
  obtain ⟨P, hP, hPi⟩ := definable_isStage (V := V)
  obtain ⟨ι, hι, hi, r, hr, hf, U, hU, hs⟩ := exists_recursion hCH hP hPi
    fun G hG ↦ exists_isStage hG
  exact ⟨ι, r, U, hι, hi, hr, hf, hU, hs⟩

/-- The set of triples `(α, (q, v))` such that the function of the stage `α` has the value `v`
at `q`. -/
@[expose] def functions (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ (α : ZFSet.{u}) (q v : ℕ),
    z = ZFSet.pair α (ZFSet.pair (zfNat q) (zfNat v)) ∧ v ∈ slot (row (U α) 2) q)
    (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The slalom of a stage. -/
@[expose] def slalom (U : Set ℕ) (q : ℕ) : Set ℕ := slot (row U 1) q

/-- The system of tests at a countable ordinal. -/
@[expose] def baseSystem (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (δ : ZFSet.{u}) : TestSystem.{u} := valueTests V (ptY (U δ)) (slalom (U δ)) δ

/-- Members of the set of functions. -/
theorem mem_functions {α : ZFSet.{u}} {q : ℕ} {b : ZFSet.{u}} :
    ZFSet.pair α (ZFSet.pair (zfNat q) b) ∈ functions V U ↔
      α ∈ aleph1In V ∧ ∃ v ∈ slot (row (U α) 2) q, b = zfNat v := by
  refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
  · rintro ⟨h, α', q', v, he, hv⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain rfl := zfNat_injective h1
    exact ⟨(ZFSet.pair_mem_prod.mp h).1, v, hv, rfl⟩
  · rintro ⟨hα, v, hv, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _,
      zfNat_mem_omega _⟩⟩, α, q, v, rfl, hv⟩

namespace IsBase

private theorem ar_slot {S : Set ℕ} (hS : S ∈ reals V) (k : ℕ) :
    Ar (reals V) fun p : ℕ × ℕ ↦ p.2 ∈ slot (row S k) p.1 := by
  have hA := arithClosed_reals (V := V)
  have h := ar_mem hS
  simp only [slot, row, Set.mem_ofPred_eq]
  arith hA [h, Primrec₂.natPair]

/-- The functions form a set in the model. -/
theorem functions_mem (h : IsBase V ι r U) : functions V U ∈ V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hPω := powersetIn_mem hω
  have hr := h.mem
  obtain ⟨π, hπ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have h2 : zfNat.{u} 2 ∈ V := nat_mem 2
  have hS := sep_mem_of_definable (P := fun z ↦ ∃ α ∈ aleph1In V, ∃ q ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, z = ZFSet.pair α (ZFSet.pair q v) ∧
      ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair α w ∈ r ∧ ∃ i ∈ ZFSet.omega.{u},
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair q v) i ∈ π ∧
          ZFSet.pair (ZFSet.pair (zfNat 2) i) j ∈ π ∧ j ∈ w) (by zfdef)
    (prod_mem h1 (prod_mem hω hω))
  refine Eq.mp (congrArg (· ∈ V) (ZFSet.ext fun z ↦ ?_)) hS
  rw [functions, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  have key {α : ZFSet.{u}} (hα : α ∈ aleph1In V) (q v : ℕ) :
      (∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair α w ∈ r ∧ ∃ i ∈ ZFSet.omega.{u},
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair (zfNat q) (zfNat v)) i ∈ π ∧
          ZFSet.pair (ZFSet.pair (zfNat 2) i) j ∈ π ∧ j ∈ w) ↔ v ∈ slot (row (U α) 2) q := by
    have hf := isFunction_of_isFunc h.func
    have hpr := pair_apply_mem hf ((dom_eq_of_isFunc h.func).symm ▸ hα)
    rw [(h.real α hα).2] at hpr
    constructor
    · rintro ⟨w, -, hw, i, hi, j, hj, h3, h4, h5⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      rw [hp] at h3
      subst h3
      rw [hp] at h4
      subst h4
      rw [hf.2 _ _ _ hw hpr] at h5
      exact (zfNat_mem_natSet (S := U α)).mp h5
    · exact fun hv ↦ ⟨_, (ZFSet.pair_mem_prod.mp (h.func.1 hpr)).2, hpr, _, zfNat_mem_omega _, _,
        zfNat_mem_omega _, (hp _ _ _).mpr rfl, (hp _ _ _).mpr rfl, zfNat_mem_natSet.mpr hv⟩
  constructor
  · rintro ⟨α, hα, q, hq, v, hv, rfl, h3⟩
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact ⟨α, q, v, rfl, (key hα q v).mp h3⟩
  · rintro ⟨α, q, v, rfl, h3⟩
    have hα := (ZFSet.pair_mem_prod.mp hz).1
    exact ⟨α, hα, _, zfNat_mem_omega q, _, zfNat_mem_omega v, rfl, (key hα q v).mpr h3⟩

/-- **The functions form a family** of eventually different functions. -/
theorem isFamily (h : IsBase V ι r U) : IsFamily V Num.P (functions V U) where
  mem := h.functions_mem
  sub := ZFSet.sep_subset
  val l hl q := by
    obtain ⟨G, -, hG, -⟩ := h.stage l hl
    obtain ⟨v, hv, hw⟩ := hG.value q
    refine ⟨v, hv, fun b ↦ mem_functions.trans ⟨?_, ?_⟩⟩
    · rintro ⟨-, w, h1, rfl⟩
      rw [(hw w).mp h1]
    · rintro rfl
      exact ⟨hl, v, (hw v).mpr rfl, rfl⟩
  diff l hl l' hl' := by
    obtain ⟨G, -, hG, hGe, -⟩ := h.stage l hl
    obtain ⟨n, hn⟩ := hGe l' hl'
    have hg (q : ℕ) : goals G (row (U l) 1) (Nat.pair 2 n) q = slot (row (U l') 2) q := by
      ext v
      simp [goals, hn]
    obtain ⟨G', -, hG', -⟩ := h.stage l' (isOrdinal_aleph1In.isTransitive _ hl hl')
    obtain ⟨m, hm⟩ := hG.avoid (Nat.pair 2 n) 0 fun q _ ↦ by
      obtain ⟨v, -, hv⟩ := hG'.value q
      rw [hg, few_iff, show slot (row (U l') 2) q = {v} from Set.ext fun w ↦ hv w,
        Set.encard_singleton]
      exact_mod_cast Nat.one_le_two_pow
    filter_upwards [eventually_ge_atTop m] with q hq a ha ha'
    obtain ⟨-, v, hv, rfl⟩ := mem_functions.mp ha
    obtain ⟨-, w, hw, he⟩ := mem_functions.mp ha'
    obtain rfl := zfNat_injective he
    exact hm q hq v hv (hg q ▸ hw)

/-- **Late functions avoid the slaloms of all earlier stages**, and the slalom of their stage. -/
theorem misses_slalom (h : IsBase V ι r U) (hδ : δ ∈ aleph1In V) (hl : l ∈ aleph1In V)
    (hδl : l ∉ δ) : ∀ᶠ q : ℕ in atTop, ∀ v ∈ slot (row (U l) 2) q, v ∉ slalom (U δ) q := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨G, -, hG, hGe, -⟩ := h.stage l hl
  rcases (ho.mem hl).mem_trichotomous (ho.mem hδ) with hlt | rfl | hlt
  · exact (hδl hlt).elim
  · have hg (q : ℕ) : goals G (row (U l) 1) (Nat.pair 3 0) q = slalom (U l) q := by
      ext v
      simp [goals, slalom]
    obtain ⟨m, hm⟩ := hG.avoid (Nat.pair 3 0) 0 fun q _ ↦ hg q ▸ hG.few q
    exact eventually_atTop.mpr ⟨m, fun q hq v hv hv' ↦ hm q hq v hv (hg q ▸ hv')⟩
  · obtain ⟨n, hn⟩ := hGe δ hlt
    obtain ⟨G', -, hG', -⟩ := h.stage δ hδ
    have hg (q : ℕ) : goals G (row (U l) 1) (Nat.pair 1 n) q = slalom (U δ) q := by
      ext v
      simp [goals, slalom, hn]
    obtain ⟨m, hm⟩ := hG.avoid (Nat.pair 1 n) 0 fun q _ ↦ hg q ▸ hG'.few q
    exact eventually_atTop.mpr ⟨m, fun q hq v hv hv' ↦ hm q hq v hv (hg q ▸ hv')⟩

/-- **The family avoids all slaloms** of the width for the ground model. -/
theorem avoiding (h : IsBase V ι r U) : Avoiding V Num.s (functions V U) := by
  intro S hS
  have hω := omega_mem (M := V)
  have hSV := hS.mem
  obtain ⟨π, hπ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  let T : Set ℕ := {n | ∃ q v : ℕ, n = Nat.pair q v ∧ ZFSet.pair (zfNat q) (zfNat v) ∈ S}
  have hT : T ∈ reals V := by
    refine mem_reals (P := fun n ↦ ∃ q ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair q v) n ∈ π ∧ ZFSet.pair q v ∈ S) (by zfdef) fun n ↦ ?_
    simp only [exists_nat, hp]
    exact Iff.rfl
  have hTs {q v : ℕ} : v ∈ slot T q ↔ ZFSet.pair (zfNat q) (zfNat v) ∈ S := by
    constructor
    · rintro ⟨q', v', he, h1⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      exact h1
    · exact fun h1 ↦ ⟨q, v, rfl, h1⟩
  have hTP : natSet.{u} T ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hT, natSet_subset _⟩
  obtain ⟨ξ, hξ, -⟩ := h.inj.1.2 _ hTP
  have hξ1 := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hξ)).2
  refine ⟨insert ξ ξ, isLimitOrdinal_aleph1In.2.2 _ hξ1, fun l hl hξl ↦ ?_⟩
  obtain ⟨G, -, hG, -, hGr⟩ := h.stage l hl
  obtain ⟨n, hn⟩ := hGr T hT ξ (hξl (ZFSet.mem_insert _ _)) hξ
  have hg (q : ℕ) : goals G (row (U l) 1) (Nat.pair 0 n) q = slot T q := by
    ext v
    simp [goals, hn]
  obtain ⟨m, hm⟩ := hG.avoid (Nat.pair 0 n) 0 fun q _ ↦ by
    rw [hg, few_iff]
    refine le_trans ?_ (hS.bound q)
    exact Set.encard_le_encard_of_injOn (f := zfNat) (fun v hv ↦ hTs.mp hv) zfNat_injective.injOn
  refine eventually_atTop.mpr ⟨m, fun q hq a ha haS ↦ ?_⟩
  obtain ⟨-, v, hv, rfl⟩ := mem_functions.mp ha
  exact hm q hq v hv (hg q ▸ hTs.mpr haS)

/-! ### The systems of tests -/

/-- The systems belong to the model. -/
theorem isIn (h : IsBase V ι r U) (hδ : δ ∈ aleph1In V) : (baseSystem V U δ).IsIn V := by
  have hA := arithClosed_reals (V := V)
  have h0 := empty_mem V
  have hU := (h.real δ hδ).1
  have hS := ar_slot hU 1
  have hUA := ar_mem hU
  have hW : rate 0 ∈ V := trans (rates_mem V) (mem_rates.mpr ⟨0, rfl⟩)
  refine ⟨PointKept.natSet_mem (by simp only [Set.mem_ofPred_eq]; arith hA), hW,
    PointKept.natSet_mem ?_, h0, h0, h0, aleph1In_mem, trans aleph1In_mem hδ⟩
  have hp : Ar (reals V) fun s : Str ↦ s = seg (ptY (U δ)) s.length := by
    have : Ar (reals V) fun s : Str ↦ ∀ i : ℕ, i < s.length →
        (s[i]? = some true → Nat.pair 0 i ∈ U δ) ∧ (Nat.pair 0 i ∈ U δ → s[i]? = some true) := by
      arith hA [hUA, Primrec₂.natPair]
    refine this.of_iff fun s ↦ Iff.trans ?_ pre_iff
    exact forall₂_congr fun i _ ↦ iff_def.symm
  obtain ⟨Q, hQ, h1⟩ : ∃ Q : Str → Prop, Ar (reals V) Q ∧
    ∀ s : Str, s = seg (ptY (U δ)) s.length ↔ Q s := ⟨_, hp, fun _ ↦ Iff.rfl⟩
  obtain ⟨Q', hQ', h2⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧
    ∀ q v, v ∈ slalom (U δ) q ↔ Q (q, v) := ⟨_, hS, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals V) fun n : ℕ ↦ ∃ t : Test, encode t = n ∧ ((∃ s : Str, s ∈ t.1 ∧ Q s) ∨
      ∃ (q : ℕ) (s : Str) (v : ℕ), (q, s, v) ∈ t.2 ∧ Q s ∧ ¬ Q' (q, v)) := by arith hA [hQ, hQ']
  refine this.of_iff fun n ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ ?_
  simp only [Bad, h1, h2]

end IsBase

/-- Double sequences of codes in a submodel are arithmetical. -/
theorem exists_double_values (hm : ArithModel V θ N) {A : Set ℕ} {g : ZFSet.{u}} (hg : g ∈ N)
    (hgf : ZFSet.IsFunc grid (natSet A) g) : ∃ c : ℕ → ℕ → ℕ,
      (∀ i m : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (c i m) ∧ c i m ∈ A) ∧
        Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ c p.1.1 p.1.2 = p.2 := by
  have h𝒩 := hm.arithClosed
  have hval (i m : ℕ) : ∃ a : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat a ∧ a ∈ A := by
    have h1 := apply_mem_codomain hgf (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ h1)
    exact ⟨a, ha, zfNat_mem_natSet.mp (ha ▸ h1)⟩
  choose c hc hcA using hval
  refine ⟨c, fun i m ↦ ⟨hc i m, hcA i m⟩, ?_⟩
  have hgn := isFunction_of_isFunc hgf
  have hgm (i m b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b) ∈ g ↔
      c i m = b := by
    have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat i) (zfNat m)) (by
      rw [dom_eq_of_isFunc hgf]
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
    rw [hc i m] at hp
    exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
  have hne := hm.nonempty
  have h1 := ar_of_bdef hm (R := fun i m b _ _ ↦ ∃ v ∈ g, ∃ c ∈ v, ∃ p ∈ c,
    v = ZFSet.pair p b ∧ p = ZFSet.pair i m) (by bdef hne)
  refine (h1.comp h𝒩 (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.1.2, p.2, 0, 0))
    (by arith h𝒩)).of_iff fun p ↦ ?_
  rw [← hgm]
  constructor
  · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
    exact hv
  · exact fun h ↦ ⟨_, h, {ZFSet.pair (zfNat p.1.1) (zfNat p.1.2)}, by simp [ZFSet.pair], _,
      by simp, rfl, rfl⟩

private theorem tsum_two_pow : ∑' i : ℕ, (2⁻¹ : ℝ≥0∞) ^ i = 2 := by
  rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]

/-- A union of light sets has finite weight. -/
private theorem weight_triangle {F : ℕ → ℕ → Set Str} (h : ∀ i m, weight (F i m) ≤ 2⁻¹ ^ m) :
    weight {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ F i m} ≠ ∞ := by
  have h1 : {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ F i m} ⊆ ⋃ i, ⋃ k, F i (i + k) := by
    rintro s ⟨i, m, him, hs⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le him
    exact Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨k, hs⟩⟩
  have h2 (i : ℕ) : weight (⋃ k, F i (i + k)) ≤ 2⁻¹ ^ i * 2 := by
    refine (weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ h i (i + k)).trans ?_)
    simp only [pow_add]
    rw [ENNReal.tsum_mul_left, tsum_two_pow]
  refine ne_top_of_le_ne_top ?_ ((weight_mono h1).trans
    ((weight_iUnion_le _).trans (tsum_le_tsum h2)))
  rw [ENNReal.tsum_mul_right, tsum_two_pow]
  norm_num

/-- The codes of all values which are given by the tests in the upper triangle. -/
def codes (t : ℕ → ℕ → Test) : Set ℕ :=
  {n | ∃ p : ℕ × Str × ℕ, encode p = n ∧ ∃ i m : ℕ, i ≤ m ∧ p ∈ (t i m).2}

private theorem mem_vals_codes {t : ℕ → ℕ → Test} {y : ℕ → Bool} {q v : ℕ} :
    v ∈ vals (codes t) y q ↔ ∃ k, ∃ i m : ℕ, i ≤ m ∧ (q, seg y k, v) ∈ (t i m).2 := by
  refine exists_congr fun k ↦ ⟨?_, fun h ↦ ⟨_, rfl, h⟩⟩
  rintro ⟨p, hp, h⟩
  obtain rfl := encode_injective hp
  exact h

/-- Arithmetical sets in the upper triangle. -/
private theorem image_triangle_mem {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type}
    [Primcodable α] {R : (ℕ × ℕ) × α → Prop} (hR : Ar 𝒩 R) :
    {n | ∃ p : α, encode p = n ∧ ∃ i m : ℕ, i ≤ m ∧ R ((i, m), p)} ∈ 𝒩 := by
  have : Ar 𝒩 fun n : ℕ ↦ ∃ p : α, encode p = n ∧ ∃ i m : ℕ, i ≤ m ∧ R ((i, m), p) := by
    arith h𝒩 [hR, Primrec.encode]
  exact mem_of_ar this

/-- The strings of an arithmetical double sequence of tests are arithmetical. -/
private theorem ar_strings {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {t : ℕ → ℕ → Test}
    {Q : (ℕ × ℕ) × ℕ → Prop} (hQ : Ar 𝒩 Q)
    (hQc : ∀ (i m : ℕ) (t' : Test), t i m = t' ↔ Q ((i, m), encode t')) :
    Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ (t p.1.1 p.1.2).1 := by
  have : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ ∃ t' : Test, Q (p.1, encode t') ∧ p.2 ∈ t'.1 := by
    arith h𝒩 [hQ, Primrec.encode]
  exact this.of_iff fun p ↦ by simp only [← hQc, exists_eq_left']

/-- The values of an arithmetical double sequence of tests are arithmetical. -/
private theorem ar_values {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {t : ℕ → ℕ → Test}
    {Q : (ℕ × ℕ) × ℕ → Prop} (hQ : Ar 𝒩 Q)
    (hQc : ∀ (i m : ℕ) (t' : Test), t i m = t' ↔ Q ((i, m), encode t')) :
    Ar 𝒩 fun p : (ℕ × ℕ) × ℕ × Str × ℕ ↦ p.2 ∈ (t p.1.1 p.1.2).2 := by
  have : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ × Str × ℕ ↦ ∃ t' : Test, Q (p.1, encode t') ∧ p.2 ∈ t'.2 := by
    arith h𝒩 [hQ, Primrec.encode]
  exact this.of_iff fun p ↦ by simp only [← hQc, exists_eq_left']

/-- **The values of small tests at a point are together narrow.** -/
private theorem exists_slender {t : ℕ → ℕ → Test} {e : ℕ} (y : ℕ → Bool)
    (hts : ∀ i m, Small e m (t i m)) : ∃ e', Slender (codes t) y e' := by
  obtain ⟨e', hee, he'⟩ := Narrow.exists_le_width
    ((narrow_two_pow 1).mul ((narrow_two_pow 1).mul (narrow_width e))) e
  refine ⟨e', fun q hq L hL hLv ↦ ?_⟩
  refine narrowAt_iff.mpr (le_trans ?_ (he' q hq))
  refine (few_iff (A := vals (codes t) y q)).mpr ?_ L hL hLv
  -- each test contributes a narrow set
  have h1 (i m : ℕ) : {v | ∃ k, (q, seg y k, v) ∈ (t i m).2}.encard ≤ width e q := by
    have hfin : {v | ∃ k, (q, seg y k, v) ∈ (t i m).2}.Finite := by
      refine ((t i m).2.finite_toSet.image fun p ↦ p.2.2).subset ?_
      rintro v ⟨k, h⟩
      exact ⟨_, h, rfl⟩
    have h2 : ∃ K, ∀ v ∈ {v | ∃ k, (q, seg y k, v) ∈ (t i m).2}, ∃ k ≤ K,
        (q, seg y k, v) ∈ (t i m).2 := by
      choose! f hf using fun v (hv : v ∈ {v | ∃ k, (q, seg y k, v) ∈ (t i m).2}) ↦ hv
      obtain ⟨K, hK⟩ := (hfin.image f).bddAbove
      exact ⟨K, fun v hv ↦ ⟨f v, hK ⟨v, hv, rfl⟩, hf v hv⟩⟩
    obtain ⟨K, hK⟩ := h2
    refine (Set.encard_le_encard fun v hv ↦ ?_).trans
      ((hts i m).width q (hee.trans hq) (seg y K))
    obtain ⟨k, hk, h3⟩ := hK v hv
    exact ⟨_, h3, seg_prefix y hk⟩
  have h3 : vals (codes t) y q ⊆ ⋃ p ∈ (Finset.range (q + 1) ×ˢ Finset.range (q + 1)),
      {v | ∃ k, (q, seg y k, v) ∈ (t p.1 p.2).2} := by
    intro v hvq
    obtain ⟨k, i, m, him, h4⟩ := mem_vals_codes.mp hvq
    have h5 := ((hts i m).level _ _ _ h4).1
    simp only [Set.mem_iUnion, Finset.mem_product, Finset.mem_range]
    exact ⟨(i, m), ⟨by dsimp only; omega, by dsimp only; omega⟩, k, h4⟩
  have h4 (F : Finset (ℕ × ℕ)) : (⋃ p ∈ F, {v | ∃ k, (q, seg y k, v) ∈ (t p.1 p.2).2}).encard ≤
      (F.card * width e q : ℕ) := by
    induction F using Finset.induction_on with
    | empty => simp
    | insert p F hp ih =>
      rw [Finset.set_biUnion_insert, Finset.card_insert_of_notMem hp, Nat.succ_mul,
        Set.union_comm, Nat.cast_add]
      exact (Set.encard_union_le _ _).trans (add_le_add ih (h1 _ _))
  refine (Set.encard_le_encard h3).trans ((h4 _).trans (Nat.cast_le.mpr ?_))
  rw [Finset.card_product, Finset.card_range, mul_assoc]
  have h5 : q + 1 ≤ 2 ^ (q + 2) ^ 1 := by
    rw [pow_one]
    exact (Nat.le_succ _).trans Nat.lt_two_pow_self.le
  exact Nat.mul_le_mul h5 (Nat.mul_le_mul_right _ h5)

namespace IsBase

/-- **Submodels are good for the system at their height.** -/
theorem good (h : IsBase V ι r U) (hm : ArithModel V θ N) (hι : ι ∈ N) (h1 : aleph1In V ∈ N) :
    GoodR (baseSystem V U (N ∩ aleph1In V)) rates N := by
  classical
  have hδ : N ∩ aleph1In V ∈ aleph1In V := hm.model.height_mem
  obtain ⟨G, -, hG, -, hGr⟩ := h.stage _ hδ
  have hrow {S : Set ℕ} (hS : S ∈ reals N) : ∃ n, row G n = S := by
    have hSN : natSet.{u} S ∈ N := hS
    obtain ⟨ξ', hξ', -⟩ := h.inj.1.2 _
      ((mem_powersetIn omega_mem).mpr ⟨hm.model.trans hSN, natSet_subset.{u} _⟩)
    obtain ⟨ξ, hξN, hξ⟩ := hm.model.pick (hm.model.section_mem h1 hι hSN)
      ⟨ξ', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.inj.1.1 hξ')).2, hξ'⟩⟩
    obtain ⟨hξ1, hξ⟩ := ZFSet.mem_sep.mp hξ
    exact hGr S (hm.model.trans hSN) ξ (ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩) hξ
  have hA := hm.arithClosed
  refine ⟨fun ρ hρ g hg hgf hgρ ↦ ?_, fun t _ ht ↦ (not_single ht).elim, fun x hx ↦
    ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, hx⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩⟩
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  obtain ⟨c, hc, hcA⟩ := exists_double_values hm hg hgf
  choose t ht using fun i m ↦ (hc i m).2
  have hts (i m : ℕ) : Small e m (t i m) := by
    have := hgρ i m
    rw [(hc i m).1, ← ht i m] at this
    exact mem_rate.mp this
  obtain ⟨Q, hQ, hQc⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar (reals N) Q ∧
      ∀ (i m : ℕ) (t' : Test), t i m = t' ↔ Q ((i, m), encode t') :=
    ⟨_, hcA, fun i m t' ↦ by
      rw [← ht i m]
      exact ⟨fun h ↦ congrArg encode h, fun h ↦ encode_injective h⟩⟩
  -- the lists of strings together have finite weight
  let E : Set Str := {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ {s | s ∈ (t i m).1}}
  have hE := image_triangle_mem hA (ar_strings hA hQ hQc)
  have hT := image_triangle_mem hA (ar_values hA hQ hQc)
  obtain ⟨n, hn⟩ := hrow hE
  have hs : strings (row G n) = E := by
    ext s
    simp [strings, hn, E]
  obtain ⟨k, hk⟩ := hG.pass n (hs ▸ weight_triangle fun i m ↦ (hts i m).weight)
  rw [hs] at hk
  -- the values together are narrow
  obtain ⟨n', hn'⟩ : ∃ n', row G n' = codes t := hrow hT
  obtain ⟨e', hsl⟩ := exists_slender (ptY (U (N ∩ aleph1In V))) hts
  obtain ⟨m₀, hm₀⟩ := hG.catch_ n' e' (by rw [hn']; exact hsl)
  rw [hn'] at hm₀
  refine ⟨max k m₀, fun i hi m hm hb ↦ ?_⟩
  rw [(hc i m).1, ← ht i m] at hb
  rcases mem_valueTests_bad.mp hb with ⟨s, hs, hsy⟩ | ⟨q, s, v, hs, hsy, hvS⟩
  · have hl : m ≤ s.length := by
      have h1 := (le_weight (T := {s | s ∈ (t i m).1}) hs).trans (hts i m).weight
      by_contra! hlt
      have h2 : (2⁻¹ : ℝ≥0∞) ^ m < 2⁻¹ ^ s.length := by
        simp only [← ENNReal.inv_pow]
        exact ENNReal.inv_lt_inv.mpr (by exact_mod_cast Nat.pow_lt_pow_right (by omega) hlt)
      exact absurd h1 (not_le.mpr h2)
    exact hk s.length (by omega) (hsy ▸ ⟨i, m, hm, hs⟩)
  · have h1 := ((hts i m).level _ _ _ hs).1
    exact hvS (hm₀ q (by omega) v (mem_vals_codes.mpr ⟨s.length, i, m, hm, hsy ▸ hs⟩))

/-- **The ground model.** There is a parameter such that every countable elementary submodel which
contains it is good for the system at its height, and contains the parameters of this system. -/
theorem exists_param (h : IsBase V ι r U) (Z : ZFSet.{u}) (hZ : Z ∈ V) : ∃ z ∈ V,
    ∀ θ N, Model V θ N → z ∈ N → ArithModel V θ N ∧ Z ∈ N ∧ functions V U ∈ N ∧ aleph1In V ∈ N ∧
      rates ∈ N ∧ (baseSystem V U (N ∩ aleph1In V)).Mem N ∧
        GoodR (baseSystem V U (N ∩ aleph1In V)) rates N := by
  have h1 := aleph1In_mem (M := V)
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hi := h.isIn h0
  obtain ⟨z, hz, hN⟩ := exists_pack (V := V) (xs := [primSet, ι, Z, functions V U, aleph1In V,
    rates, (baseSystem V U ∅).A, (baseSystem V U ∅).W, ∅]) (by
      simp [primSet_mem, h.memι, hZ, h.functions_mem, h1, rates_mem, hi.A, hi.W, empty_mem])
  refine ⟨z, hz, fun θ N hm hzN ↦ ?_⟩
  have h2 := hN θ N hm hzN
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h2
  obtain ⟨hp, hι, hZN, hx, h1N, hR, hAN, hWN, h0N⟩ := h2
  have hm' : ArithModel V θ N := ⟨hm, hp⟩
  exact ⟨hm', hZN, hx, h1N, hR, ⟨hAN, hWN, h0N, h0N, h1N⟩, h.good hm' hι h1N⟩

end IsBase

end TopologyByExample.Forcing.MeasuredModel
