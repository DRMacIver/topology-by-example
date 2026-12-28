/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.LevelSpace
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.OpenProblems.Resolved.RetractionLayers

/-!
# The `i`-weight and the spread do not control `d`-separability of function spaces

Suppose that the continuum `κ` is a regular limit cardinal and that a well-ordered set of type `κ`
has finite matches. Then the space constructed from a generic colouring of pairs has `i`-weight at
most `κ` and spread `κ`, but its function space is not `d`-separable.

On each level the space is discrete, so its spread is `κ`. Fewer than `κ` continuous functions do
not separate the additional point from all other points, because a neighbourhood of that point which
is given by coordinates from a small set contains all points of sufficiently high levels. So a
dense subset of the function space has size at least `κ`. If it were a countable union of discrete
sets, then one of these would have size `κ`, and then some finite power of the space would have a
discrete subspace of size `κ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

public section

namespace TopologyByExample.OpenProblems.Resolved.LevelSpace

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

/-- The size of the well-ordered set is a regular uncountable limit cardinal, and proper initial
segments have smaller sizes. -/
structure IsLimitIndex (I : Type) [LinearOrder I] : Prop where
  /-- The size is regular. -/
  regular : (#I).IsRegular
  /-- The size is uncountable. -/
  aleph0_lt : ℵ₀ < #I
  /-- Initial segments are small. -/
  small : ∀ a : I, level a < #I
  /-- The levels are unbounded. -/
  limit : ∀ a : I, ∃ b : I, level a < level b

namespace IsLimitIndex

variable (h : IsLimitIndex I)
include h

omit [WellFoundedLT I] in
/-- The set of points up to a given level is small. -/
theorem small_levels (i : I) : #{i' : I | level i' ≤ level i} < #I := by
  obtain ⟨b, hb⟩ := h.limit i
  refine (mk_le_mk_of_subset fun i' hi' ↦ ?_).trans_lt (h.small b)
  exact not_le.mp fun (h' : b ≤ i') ↦ ((level_mono h').trans hi').not_gt hb

omit [WellFoundedLT I] in
/-- There are points above all levels of a small set. -/
theorem exists_above {J : Set I} (hJ : #J < #I) : ∃ i : I, ∀ j ∈ J, level j < level i := by
  have h1 := (card_iUnion_lt_iff_forall_of_isRegular
    (t := fun j : J ↦ {i : I | level i ≤ level j.val}) h.regular hJ).mpr
      fun j ↦ h.small_levels j.val
  by_contra! hn
  have h2 : (⋃ j : J, {i : I | level i ≤ level j.val}) = univ := eq_univ_of_forall fun i ↦ by
    obtain ⟨j, hj, hij⟩ := hn i
    exact mem_iUnion.mpr ⟨⟨j, hj⟩, hij⟩
  rw [h2, mk_univ] at h1
  exact h1.false

omit h in
/-- Every smaller cardinal is a level. -/
theorem exists_level {μ : Cardinal.{0}} (hμ : μ < #I) : ∃ a : I, level a = μ := by
  have h1 : μ.ord < Ordinal.type (α := I) (· < ·) :=
    (ord_lt_ord.mpr hμ).trans_le (ord_le.mpr (by rw [Ordinal.card_type]))
  obtain ⟨a, ha⟩ := Ordinal.typein_surj (α := I) (· < ·) h1
  refine ⟨a, ?_⟩
  change (Ordinal.typein (α := I) (· < ·) a).card = μ
  rw [ha, card_ord]

/-- There are levels with many points. -/
theorem exists_large_level {μ : Cardinal.{0}} (hμ : μ < #I) :
    ∃ ν : Cardinal.{0}, μ < #{i : I | level i = ν} := by
  set ν := max μ ℵ₀
  have hν : ν < #I := max_lt hμ h.aleph0_lt
  obtain ⟨a', ha'⟩ := exists_level hν
  obtain ⟨c, hc⟩ := h.limit a'
  have hν' : Order.succ ν < #I := (Order.succ_le_of_lt (ha' ▸ hc)).trans_lt (h.small c)
  obtain ⟨a, ha, hamin⟩ := wellFounded_lt.has_min {i : I | level i = ν} ⟨a', ha'⟩
  obtain ⟨b, hb, hbmin⟩ := wellFounded_lt.has_min {i : I | level i = Order.succ ν}
    (exists_level hν')
  have hsub : Iio b ⊆ Iio a ∪ {i | level i = ν} := fun i hi ↦ by
    by_cases hia : i < a
    · exact .inl hia
    · refine .inr (le_antisymm (Order.lt_succ_iff.mp (lt_of_le_of_ne ?_ fun h' ↦ ?_)) ?_)
      · exact (level_mono (le_of_lt hi)).trans_eq hb
      · exact hbmin i h' hi
      · exact ha.symm.trans_le (level_mono (not_lt.mp hia))
  refine ⟨ν, (le_max_left μ ℵ₀).trans_lt ?_⟩
  by_contra! hle
  have h1 : Order.succ ν ≤ ν + ν := calc
    Order.succ ν = #(Iio b) := hb.symm
    _ ≤ #(Iio a) + #{i : I | level i = ν} := (mk_le_mk_of_subset hsub).trans (mk_union_le _ _)
    _ ≤ ν + ν := add_le_add (le_of_eq ha) hle
  rw [add_eq_self (le_max_right μ ℵ₀)] at h1
  exact h1.not_gt (Order.lt_succ ν)

/-- There are arbitrarily large initial segments. -/
theorem exists_cap (j : I) : ∃ b, j ≤ b ∧ max #(Iio j) ℵ₀ ≤ #(Iio b) := by
  obtain ⟨a, ha⟩ := exists_level (max_lt (h.small j) h.aleph0_lt)
  exact ⟨max j a, le_max_left _ _, ha.symm.trans_le (level_mono (le_max_right j a))⟩

omit [WellFoundedLT I] in
/-- Countable sets are bounded. -/
theorem bddAbove_of_countable {s : Set I} (hs : s.Countable) : BddAbove s := by
  obtain ⟨i, hi⟩ := h.exists_above (hs.le_aleph0.trans_lt h.aleph0_lt)
  exact ⟨i, fun j hj ↦ not_lt.mp fun hlt ↦ (hi j hj).not_ge (level_mono hlt.le)⟩

variable {G : I → I → Bool}

/-- The spread of the space is at least the size of the index set. -/
theorem le_spread : #I ≤ topSpread (Space G) := by
  classical
  refine le_of_forall_lt fun μ hμ ↦ ?_
  obtain ⟨ν, hν⟩ := h.exists_large_level hμ
  let e (i : {i : I | level i = ν}) : Space G := some i.val
  have he : Injective e := fun i i' h ↦ Subtype.ext (Option.some_injective _ h)
  have hd : IsDiscrete (range e) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨{x | code G x i = true}, (isOpen_discrete {true}).preimage
      ((continuous_apply i.val).comp isEmbedding_code.continuous), ?_⟩
    ext x
    constructor
    · rintro ⟨hx, i', rfl⟩
      have h1 : code G (some i'.val) i = true := hx
      rw [code_of_le (i.property.trans i'.property.symm).le, decide_eq_true_iff] at h1
      exact congrArg some h1
    · rintro rfl
      refine ⟨?_, mem_range_self i⟩
      change code G (some i.val) i = true
      rw [code_of_le le_rfl, decide_eq_true rfl]
  refine (hν.trans_eq (mk_range_eq e he).symm).trans_le ?_
  exact le_csSup ⟨#(Space G), by rintro _ ⟨s, -, rfl⟩; exact mk_set_le _⟩ ⟨_, hd, rfl⟩

omit [WellFoundedLT I] in
/-- The `i`-weight of the space is at most the size of the index set. -/
theorem iWeight_le : QagtPartQ2.topIWeight (Space G) ≤ #I := by
  classical
  have : Infinite I := infinite_iff.mpr h.aleph0_lt.le
  let B (q : Finset (I × Bool)) : Set (Space G) := {x | ∀ c ∈ q, code G x c.1 = c.2}
  have hB : IsTopologicalBasis (range B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨q, rfl⟩
      have h1 : B q = ⋂ c ∈ q, {x | code G x c.1 = c.2} := by
        ext x
        simp [B]
      rw [h1]
      exact isOpen_biInter_finset fun c _ ↦ (isOpen_discrete {c.2}).preimage
        ((continuous_apply c.1).comp isEmbedding_code.continuous)
    · obtain ⟨S, hS⟩ := exists_basic hU hx
      refine ⟨_, ⟨S.image fun j ↦ (j, code G x j), rfl⟩, fun c hc ↦ ?_, fun y hy ↦ hS y ?_⟩
      · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hc
        rfl
      · exact fun j hj ↦ hy (j, code G x j) (Finset.mem_image_of_mem _ hj)
  refine csInf_le' ⟨Space G, inferInstance, id, inferInstance, continuous_id, bijective_id, ?_⟩
  refine (csInf_le' ⟨_, hB, rfl⟩ : topWeight (Space G) ≤ _).trans (mk_range_le.trans ?_)
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
  exact mul_le_of_le h.aleph0_lt.le le_rfl (mk_le_aleph0.trans h.aleph0_lt.le)

omit [WellFoundedLT I] in
/-- A dense set of continuous functions is large. -/
theorem le_mk_of_dense {E : Set (CpSpace (Space G))} (hE : Dense E) : #I ≤ #E := by
  by_contra! hlt
  have hU (f : CpSpace (Space G)) (m : ℕ) :
      ∃ S : Finset I, ∀ y, (∀ j ∈ S, code G y j = code G none j) →
        |f.val y - f.val (none : Option I)| < 1 / (m + 1) := by
    refine exists_basic (x := (none : Option I)) (isOpen_lt
      (f.property.sub continuous_const).abs continuous_const) ?_
    change |f.val (none : Option I) - f.val (none : Option I)| < 1 / ((m : ℝ) + 1)
    rw [sub_self, abs_zero]
    positivity
  choose S hS using hU
  have hJ : #(⋃ q : E × ℕ, (S q.1 q.2 : Set I)) < #I := by
    refine (card_iUnion_lt_iff_forall_of_isRegular h.regular ?_).mpr fun q ↦
      (S q.1 q.2).countable_toSet.le_aleph0.trans_lt h.aleph0_lt
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt h.aleph0_lt.le hlt (mk_le_aleph0.trans_lt h.aleph0_lt)
  obtain ⟨i, hi⟩ := h.exists_above hJ
  have heq (f) (hf : f ∈ E) : f.val (some i : Option I) = f.val (none : Option I) := by
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    refine ((hS f m (some i) fun j hj ↦ ?_).trans hm).le
    exact code_of_gt (hi j (mem_iUnion.mpr ⟨(⟨f, hf⟩, m), hj⟩))
  let b : CpSpace (Space G) := ⟨fun x ↦ if code G x i = true then 1 else 0,
    (continuous_of_discreteTopology (f := fun c : Bool ↦ if c = true then (1 : ℝ) else 0)).comp
      ((continuous_apply i).comp isEmbedding_code.continuous)⟩
  obtain ⟨f, hf, hfE⟩ := hE.inter_open_nonempty
    {f | f.val (some i : Option I) ≠ f.val (none : Option I)}
    (isOpen_ne_fun (RetractionSystem.continuous_eval _) (RetractionSystem.continuous_eval _))
    ⟨b, by
      classical
      have h1 : code G (some i) i = true := by rw [code_of_le le_rfl, decide_eq_true rfl]
      change (if code G (some i) i = true then (1 : ℝ) else 0) ≠
        if code G none i = true then 1 else 0
      rw [h1, code_none]
      simp⟩
  exact hf (heq f hfE)

omit [WellFoundedLT I] in
/-- **The function space.** If the colouring is generic, then the function space is not
`d`-separable. -/
theorem not_isDSeparable (hG : ∀ (n : ℕ) (D : ℕ → Fin n → Option I),
      (∀ k k' l l' i, D k l = some i → D k' l' = some i → k = k') →
      ∃ b, (∀ k l i, D k l = some i → i ≤ b) ∧ ∀ L : List (I × Finset ℕ),
        L.Pairwise (fun c c' ↦ c'.1 < c.1) → (∀ c ∈ L, b < c.1 ∧ Consistent D c.2) →
          (Selected G D L).Infinite) :
    ¬ QagtPartQ2.IsDSeparable (CpSpace (Space G)) := by
  classical
  rintro ⟨D, hD, hdense⟩
  obtain ⟨n, hn⟩ : ∃ n, #I ≤ #(D n) := by
    by_contra! hn
    exact (h.le_mk_of_dense hdense).not_gt
      ((card_iUnion_lt_iff_forall_of_isRegular h.regular
        (mk_nat.trans_lt h.aleph0_lt)).mpr hn)
  have key (f : D n) : ∃ c : (m : ℕ) × ℕ × (Fin m → ℚ), ∃ y : Fin c.1 → Space G,
      (∀ l, |f.val.val (y l) - c.2.2 l| < 1 / (c.2.1 + 1)) ∧
        ∀ g : D n, (∀ l, |g.val.val (y l) - f.val.val (y l)| < 2 * (1 / (c.2.1 + 1))) → g = f := by
    obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hD n) f.val f.property
    obtain ⟨F, ε, hε, hF⟩ := RetractionSystem.exists_basic f.val hV
      ((hVD ▸ mem_singleton f.val : f.val ∈ V ∩ D n).1)
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    have hq (l : Fin F.card) : ∃ q : ℚ,
        |f.val.val (F.equivFin.symm l).val - q| < 1 / ((N : ℝ) + 1) := by
      obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show f.val.val (F.equivFin.symm l).val <
        f.val.val (F.equivFin.symm l).val + 1 / ((N : ℝ) + 1) by
          linarith [Nat.one_div_pos_of_nat (α := ℝ) (n := N)])
      exact ⟨q, abs_lt.mpr ⟨by linarith, by
        linarith [Nat.one_div_pos_of_nat (α := ℝ) (n := N)]⟩⟩
    choose q hq using hq
    refine ⟨⟨F.card, N, q⟩, fun l ↦ (F.equivFin.symm l).val, hq, fun g hg ↦ ?_⟩
    have h1 : g.val ∈ V ∩ D n := ⟨hF _ fun x hx ↦ by
      have h2 := hg (F.equivFin ⟨x, hx⟩)
      simp only [Equiv.symm_apply_apply] at h2
      exact h2.trans (by linarith), g.property⟩
    rw [hVD] at h1
    exact Subtype.ext h1
  choose c hc using key
  obtain ⟨⟨m, N, q⟩, hZ⟩ := exists_large_fibre h.regular h.aleph0_lt hn c
  have hZ' (f : {f | c f = ⟨m, N, q⟩}) : ∃ y : Fin m → Space G,
      (∀ l, |f.val.val.val (y l) - q l| < 1 / (N + 1)) ∧
        ∀ g : D n, (∀ l, |g.val.val (y l) - f.val.val.val (y l)| < 2 * (1 / (N + 1))) →
          g = f.val := by
    have h1 := hc f.val
    rwa [show c f.val = ⟨m, N, q⟩ from f.property] at h1
  choose y hy hyg using hZ'
  obtain ⟨f, g, hfg, hmem⟩ := exists_mem_nhds h.regular h.aleph0_lt h.small_levels hG hZ y
    (fun f ↦ {d | ∀ l, |f.val.val.val (d l) - q l| < 1 / (N + 1)}) (fun f ↦ by
      simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun l ↦ isOpen_lt
        ((f.val.val.property.comp (continuous_apply l)).sub continuous_const).abs
          continuous_const) hy
  refine hfg (Subtype.ext (hyg f g.val fun l ↦ ?_)).symm
  have h1 := abs_lt.mp (hmem l)
  have h2 := abs_lt.mp (hy f l)
  exact abs_lt.mpr ⟨by linarith [h1.1, h2.2], by linarith [h1.2, h2.1]⟩

/-- **The counterexample.** If the index set has the size of the continuum and finite matches, then
there is a space whose `i`-weight is at most its spread and whose function space is not
`d`-separable. -/
theorem not_implies (hc : #I = 𝔠) (hI : HasFiniteMatches I) :
    ¬ QagtPartQ2.TkachukIWeightLeSpreadImpliesCpDSeparable := by
  intro hP
  have hcard : #((n : ℕ) × (ℕ → Fin n → Option I)) ≤ #I := by
    have h1 : #(Option I) ≤ 𝔠 := by
      rw [mk_option, hc]
      exact add_le_of_le aleph0_le_continuum le_rfl (one_lt_aleph0.le.trans aleph0_le_continuum)
    have h2 (n : ℕ) : #(ℕ → Fin n → Option I) ≤ 𝔠 := by
      have h3 : #(Fin n → Option I) ≤ 𝔠 := by
        rw [mk_arrow, lift_id, lift_id, mk_fin]
        exact (power_le_power_right h1).trans (power_nat_le aleph0_le_continuum)
      rw [mk_arrow, lift_id, lift_id, mk_nat]
      exact (power_le_power_right h3).trans_eq continuum_power_aleph0
    rw [mk_sigma, hc]
    refine (sum_le_mk_mul_iSup _).trans ?_
    exact mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) (ciSup_le' h2)
  obtain ⟨i⟩ := (le_def _ _).mp hcard
  have : Nonempty ((n : ℕ) × (ℕ → Fin n → Option I)) := ⟨⟨0, fun _ _ ↦ none⟩⟩
  obtain ⟨G, hG⟩ := exists_coloring hI h.exists_cap (fun s hs ↦ h.bddAbove_of_countable hs)
    (invFun_surjective i.injective)
  exact h.not_isDSeparable hG
    (hP (Space G) inferInstance (h.iWeight_le.trans h.le_spread))

end IsLimitIndex

end TopologyByExample.OpenProblems.Resolved.LevelSpace
