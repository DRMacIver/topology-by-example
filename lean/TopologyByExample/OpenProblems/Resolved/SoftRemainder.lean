/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HigsonCompacta
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.OpenProblems.Resolved.RemainderUniversality
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# Compacta of weight at most `ℵ₁` as 1-soft remainders

Assume `ℵ₁ < 𝔭`, for instance Martin's axiom for `ℵ₁`. Every nonempty compact Hausdorff space `K`
of weight at most `ℵ₁` is the remainder of a compactification `Y` of `ℕ` which is 1-soft: if the
closures of `A` and of `ℕ \ A` meet, then some homeomorphism of `Y` is the identity on the remainder
and moves infinitely many points of `A` out of `A`.

`Y` is the quotient of `βℕ` by a continuous map `q` of `ℕ*` onto `K`. A point in both closures gives
sequences in `A` and in `ℕ \ A` with all limits in the same fibre of `q`, and the homeomorphism
exchanges the two sequences. The result is due to T. Banakh and I. Protasov, *Constructing a coarse
space with a given Higson or binary corona*. The question asks for a proof in ZFC, so this is one
direction only.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SoftRemainder

open RemainderStars SetTheory CardinalCharacteristics

variable {K : Type} [TopologicalSpace K]

/-! ### The involution of `ℕ` -/

/-- Two disjoint injective sequences are exchanged by an involution fixing everything else. -/
private theorem exists_swap {a b : ℕ → ℕ} (ha : Function.Injective a) (hb : Function.Injective b)
    (hab : ∀ m n, a m ≠ b n) :
    ∃ σ : ℕ → ℕ, (∀ n, σ (a n) = b n) ∧ (∀ n, σ (b n) = a n) ∧
      (∀ x, x ∉ range a → x ∉ range b → σ x = x) ∧ ∀ x, σ (σ x) = x := by
  classical
  let σ : ℕ → ℕ := fun x ↦ if h : ∃ n, a n = x then b h.choose else
    if h : ∃ n, b n = x then a h.choose else x
  have h1 (n) : σ (a n) = b n := by
    have h : ∃ m, a m = a n := ⟨n, rfl⟩
    have h' : σ (a n) = b h.choose := dite_eq_left h
    rw [h', ha h.choose_spec]
  have h2 (n) : σ (b n) = a n := by
    have h0 : ¬ ∃ m, a m = b n := fun ⟨m, hm⟩ ↦ hab m n hm
    have h : ∃ m, b m = b n := ⟨n, rfl⟩
    have h' : σ (b n) = a h.choose := (dite_eq_right h0).trans (dite_eq_left h)
    rw [h', hb h.choose_spec]
  have h3 (x) (hx : x ∉ range a) (hx' : x ∉ range b) : σ x = x :=
    (dite_eq_right hx).trans (dite_eq_right hx')
  refine ⟨σ, h1, h2, h3, fun x ↦ ?_⟩
  by_cases hx : x ∈ range a
  · obtain ⟨n, rfl⟩ := hx
    rw [h1, h2]
  by_cases hx' : x ∈ range b
  · obtain ⟨n, rfl⟩ := hx'
    rw [h2, h1]
  rw [h3 x hx hx', h3 x hx hx']

/-! ### The compactification -/

open Classical in
/-- The map of `βℕ` whose range is the compactification. -/
private noncomputable def chart (G : C(K, ℝ) → C(Ultrafilter ℕ, ℝ)) (u : Ultrafilter ℕ) :
    (C(K, ℝ) → ℝ) × (ℕ → Bool) :=
  (fun φ ↦ G φ u, fun n ↦ decide ({n} ∈ u))

private theorem chart_snd {G : C(K, ℝ) → C(Ultrafilter ℕ, ℝ)} {u : Ultrafilter ℕ} {n : ℕ} :
    (chart G u).2 n = true ↔ {n} ∈ u := by
  classical
  exact decide_eq_true_iff

private theorem continuous_chart (G : C(K, ℝ) → C(Ultrafilter ℕ, ℝ)) : Continuous (chart G) :=
  (continuous_pi fun φ ↦ (G φ).continuous).prodMk <| continuous_pi fun n ↦
    (continuous_bool_rng true).2 (by
      have h : (fun u : Ultrafilter ℕ ↦ (chart G u).2 n) ⁻¹' {true} = {u | {n} ∈ u} := by
        ext u
        exact chart_snd
      exact h ▸ ⟨ultrafilter_isClosed_basic {n}, ultrafilter_isOpen_basic {n}⟩)

private theorem eq_pure_of_mem {u : Ultrafilter ℕ} {n : ℕ} (h : {n} ∈ u) : u = pure n :=
  Ultrafilter.eq_of_le fun _ hs ↦ mem_of_superset h (singleton_subset_iff.2 hs)

private theorem free_or_pure (u : Ultrafilter ℕ) :
    (∃ v : BetaNatRemainder, v.val = u) ∨ ∃ n, u = pure n := by
  by_cases h : ∃ n : ℕ, {n} ∈ u
  · exact Or.inr (h.imp fun n ↦ eq_pure_of_mem)
  · refine Or.inl ⟨⟨u, ?_⟩, rfl⟩
    exact le_cofinite_iff_compl_singleton_mem.2 fun n ↦
      Ultrafilter.compl_mem_iff_notMem.2 fun hn ↦ h ⟨n, hn⟩

/-- **TBE-OP-3420**, the positive half, if `ℵ₁ < 𝔭`. -/
theorem op3420_of_lt (hp : (ℵ₁ : Cardinal.{0}) < pseudoIntersectionNumber) :
    BetaNatAndUltrafilters.CompactWeightAleph1OneSoftRemainder := by
  intro K _ _ _ _ hw
  obtain ⟨q, hq, hqs⟩ := HigsonCompacta.exists_surjection hw
  choose G hG using fun φ : C(K, ℝ) ↦ HigsonCompacta.exists_extension hq φ.continuous
  let Y := range (chart G)
  let Ψ : Ultrafilter ℕ → Y := rangeFactorization (chart G)
  have hΨ : Continuous Ψ := (continuous_chart G).subtype_mk _
  have hΨs : Function.Surjective Ψ := rangeFactorization_surjective
  have : CompactSpace Y := isCompact_iff_compactSpace.1 (isCompact_range (continuous_chart G))
  have hsing (v : BetaNatRemainder) (n : ℕ) : {n} ∉ v.val := fun h ↦
    infinite_of_mem h (finite_singleton n)
  -- the values of the map
  have hfree (v : BetaNatRemainder) : (Ψ v.val).val = (fun φ : C(K, ℝ) ↦ φ (q v), fun _ ↦ false) :=
    Prod.ext (funext fun φ ↦ hG φ v)
      (funext fun n ↦ Bool.eq_false_iff.2 fun h ↦ hsing v n (chart_snd.1 h))
  have hpure {u : Ultrafilter ℕ} {n : ℕ} (h : Ψ u = Ψ (pure n)) : u = pure n := by
    have h1 := congrFun (congrArg (fun y : Y ↦ y.val.2) h) n
    exact eq_pure_of_mem (chart_snd.1 (h1.trans (chart_snd.2 (mem_singleton n))))
  have hq' {v w : BetaNatRemainder} (h : q v = q w) : Ψ v.val = Ψ w.val :=
    Subtype.ext (by rw [hfree, hfree, h])
  have hq'' {v w : BetaNatRemainder} (h : Ψ v.val = Ψ w.val) : q v = q w := by
    by_contra hne
    obtain ⟨φ, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := q v)) (isClosed_singleton (x := q w)) (disjoint_singleton.2 hne)
    have h2 := congrArg Subtype.val h
    rw [hfree, hfree] at h2
    have h3 : φ (q v) = φ (q w) := congrFun (congrArg Prod.fst h2) φ
    rw [h0 rfl, h1 rfl] at h3
    exact zero_ne_one h3
  let e : ℕ → Y := fun n ↦ Ψ (pure n)
  have hein : Function.Injective e := fun m n h ↦ Ultrafilter.pure_injective (hpure h)
  have hnot (v : BetaNatRemainder) : Ψ v.val ∉ range e := by
    rintro ⟨n, hn⟩
    exact hsing v n (hpure hn.symm ▸ mem_singleton n)
  have hoff {y : Y} (hy : y ∉ range e) : ∃ v : BetaNatRemainder, Ψ v.val = y := by
    obtain ⟨u, rfl⟩ := hΨs y
    rcases free_or_pure u with ⟨v, rfl⟩ | ⟨n, rfl⟩
    exacts [⟨v, rfl⟩, (hy ⟨n, rfl⟩).elim]
  refine ⟨Y, inferInstance, e, inferInstance, inferInstance, ?_, ?_, ?_, ?_⟩
  · refine ⟨⟨?_⟩, hein⟩
    refine le_antisymm (continuous_of_discreteTopology (f := e)).le_induced ?_
    rw [DiscreteTopology.eq_bot (α := ℕ)]
    refine (eq_bot_of_singletons_open fun n ↦ ?_).le
    refine isOpen_induced_iff.2 ⟨{y : Y | y.val.2 n = true}, ?_, ?_⟩
    · exact (isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply n).comp (continuous_snd.comp (continuous_subtypeVal (p := (· ∈ Y)))))
    · ext m
      exact chart_snd (u := pure m)
  · exact hΨs.denseRange.comp denseRange_pure hΨ
  · have hmem (k : K) : ((fun φ : C(K, ℝ) ↦ φ k, fun _ ↦ false) :
        (C(K, ℝ) → ℝ) × (ℕ → Bool)) ∈ Y := by
      obtain ⟨v, rfl⟩ := hqs k
      exact ⟨v.val, hfree v⟩
    have hi (v : BetaNatRemainder) : (⟨_, hmem (q v)⟩ : Y) = Ψ v.val := Subtype.ext (hfree v).symm
    let i : K → {y : Y // y ∉ range e} := fun k ↦ ⟨⟨_, hmem k⟩, by
      obtain ⟨v, rfl⟩ := hqs k
      rw [hi]
      exact hnot v⟩
    have hic : Continuous i := Continuous.subtype_mk (Continuous.subtype_mk
      ((continuous_pi fun φ ↦ φ.continuous).prodMk continuous_const) _) _
    have hib : Function.Bijective i := by
      refine ⟨fun k l hkl ↦ ?_, fun ⟨y, hy⟩ ↦ ?_⟩
      · obtain ⟨v, rfl⟩ := hqs k
        obtain ⟨w, rfl⟩ := hqs l
        have h1 := congrArg Subtype.val hkl
        exact hq'' ((hi v).symm.trans (h1.trans (hi w)))
      · obtain ⟨v, rfl⟩ := hoff hy
        exact ⟨q v, Subtype.ext (hi v)⟩
    exact ⟨(hic.homeoOfEquivCompactToT2 (f := Equiv.ofBijective i hib)).symm⟩
  · intro A _ _ ⟨y, hyA, hyB⟩
    have hcl {C : Set ℕ} (hC : y ∈ closure (e '' C)) : ∃ u : Ultrafilter ℕ, C ∈ u ∧ Ψ u = y := by
      have h1 : IsClosed (Ψ '' {u | C ∈ u}) :=
        ((ultrafilter_isClosed_basic C).isCompact.image hΨ).isClosed
      refine closure_minimal ?_ h1 hC
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨pure n, hn, rfl⟩
    obtain ⟨u, huA, hu⟩ := hcl hyA
    obtain ⟨u', huB, hu'⟩ := hcl hyB
    have huu : Ψ u = Ψ u' := hu.trans hu'.symm
    rcases free_or_pure u with ⟨v, rfl⟩ | ⟨n, rfl⟩
    swap
    · rw [hpure huu.symm] at huB
      exact (huB huA).elim
    rcases free_or_pure u' with ⟨w, rfl⟩ | ⟨n, rfl⟩
    swap
    · rw [hpure huu] at huA
      exact (huB huA).elim
    obtain ⟨a, b, ha, hb, hab, hlim⟩ := HigsonCompacta.exists_pairs hp hw hq huA huB (hq'' huu)
    have hai : Function.Injective a := (strictMono_nat_of_lt_succ fun n ↦ by
      have := hab n (n + 1) (Nat.lt_succ_self n)
      omega : StrictMono a).injective
    have hbi : Function.Injective b := (strictMono_nat_of_lt_succ fun n ↦ by
      have := hab n (n + 1) (Nat.lt_succ_self n)
      omega : StrictMono b).injective
    obtain ⟨σ, hσa, hσb, hσ, hσσ⟩ := exists_swap hai hbi fun m n h ↦ hb n (h ▸ ha m)
    have hσi : Function.Injective σ := Function.Involutive.injective hσσ
    -- the involution does not change the image of a free ultrafilter
    have hmap (v : BetaNatRemainder) : Ψ (v.val.map σ) = Ψ v.val := by
      let v' : BetaNatRemainder := ⟨v.val.map σ, (Filter.map_mono v.property).trans
        hσi.tendsto_cofinite⟩
      by_cases h1 : range a ∈ v.val
      · have h2 : σ ⁻¹' range b ∈ v.val := mem_of_superset h1 (by
          rintro _ ⟨n, rfl⟩
          exact ⟨n, (hσa n).symm⟩)
        exact hq' (v := v') ((hlim v' (Or.inr h2)).trans (hlim v (Or.inl h1)).symm)
      by_cases h2 : range b ∈ v.val
      · have h3 : σ ⁻¹' range a ∈ v.val := mem_of_superset h2 (by
          rintro _ ⟨n, rfl⟩
          exact ⟨n, (hσb n).symm⟩)
        exact hq' (v := v') ((hlim v' (Or.inl h3)).trans (hlim v (Or.inr h2)).symm)
      · congr 1
        have h3 := inter_mem (Ultrafilter.compl_mem_iff_notMem.2 h1)
          (Ultrafilter.compl_mem_iff_notMem.2 h2)
        refine Ultrafilter.eq_of_le fun s hs ↦ ?_
        change σ ⁻¹' s ∈ v.val
        exact mem_of_superset (inter_mem h3 hs) fun x hx ↦
          show σ x ∈ s from (hσ x hx.1.1 hx.1.2).symm ▸ hx.2
    let h : Y → Y := fun y ↦ Ψ ((hΨs y).choose.map σ)
    have hh (u : Ultrafilter ℕ) : h (Ψ u) = Ψ (u.map σ) := by
      have h1 := (hΨs (Ψ u)).choose_spec
      change Ψ ((hΨs (Ψ u)).choose.map σ) = _
      generalize (hΨs (Ψ u)).choose = w at h1
      rcases free_or_pure u with ⟨v, rfl⟩ | ⟨n, rfl⟩
      · rcases free_or_pure w with ⟨w, rfl⟩ | ⟨n, rfl⟩
        · rw [hmap, hmap, h1]
        · rw [hpure h1.symm]
      · rw [hpure h1]
    have hhc : Continuous h := by
      refine (hΨ.isClosedMap.isQuotientMap hΨ hΨs).continuous_iff.2 ?_
      have h1 : h ∘ Ψ = Ψ ∘ Ultrafilter.map σ := funext hh
      rw [h1]
      refine hΨ.comp (ultrafilterBasis_is_basis.continuous_iff.2 ?_)
      rintro _ ⟨s, rfl⟩
      exact ultrafilter_isOpen_basic (σ ⁻¹' s)
    have hhh (y : Y) : h (h y) = y := by
      obtain ⟨u, rfl⟩ := hΨs y
      refine (congrArg h (hh u)).trans ((hh _).trans ?_)
      rw [Ultrafilter.map_map, show σ ∘ σ = id from funext hσσ, Ultrafilter.map_id]
    refine ⟨⟨⟨h, h, hhh, hhh⟩, hhc, hhc⟩, fun y hy ↦ ?_, ?_⟩
    · obtain ⟨v, rfl⟩ := hoff hy
      exact (hh v.val).trans (hmap v)
    · refine (infinite_range_of_injective hai).mono ?_
      rintro _ ⟨n, rfl⟩
      refine ⟨ha n, ?_⟩
      rintro ⟨m, hm, hmn⟩
      have h1 : h (e (a n)) = e (b n) := (hh _).trans (by
        rw [Ultrafilter.map_pure, hσa])
      have h2 : e m = e (b n) := hmn.trans h1
      exact hb n (hein h2 ▸ hm)

/-- **TBE-OP-3420**, the positive half, under Martin's axiom for `ℵ₁`. -/
theorem op3420_of_ma (h : MartinsAxiomKappa (ℵ₁ : Cardinal.{0})) :
    BetaNatAndUltrafilters.CompactWeightAleph1OneSoftRemainder :=
  op3420_of_lt (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h)

end TopologyByExample.OpenProblems.Resolved.SoftRemainder

end
