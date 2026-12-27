/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Product
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Preservation.GroundSubset

/-!
# The product has the countable chain condition

Let `B` be an increasing `ω₁`-tower in `M₀`, and let `c` be a Cohen real over `M₀`. The product of
the posets of all clubs of `M₀` for the tower with members `B(α) ∩ c` has the countable chain
condition in `M₀[c]` (`nsvProdPoset_hasCCC`).

An uncountable antichain in `M₀[c]` contains an uncountable set `X` of `M₀`. We thin `X` so that
the domains form a `Δ`-system with root `R`, the ordinals of the triples at the coordinates in `R`
form a `Δ`-system with root `Δ`, and the triples with ordinals in `Δ` do not depend on the member
of `X`.
Let `q₁ ∈ X`, let `ν` be a member of all clubs in `R` above `Δ` and the ordinals of `q₁`, and let
`q₂ ∈ X` have its other ordinals above `ν`. No triple of `q₂` has only its first ordinal in `Δ`, so
the numbers which could make `q₁` and `q₂` incompatible lie in the bad set of `q₁` or in one of
finitely many finite sets `B(α) \ B(ξ)` with `α < ν < ξ` (`exists_nsvCrossBad_finite`). A Cohen
condition can therefore be extended so that it either puts a number of a bad set into `c`, or keeps
all these numbers out of `c`. In the first case a member of `X` is not a condition, and in the
second `q₁` and `q₂` are compatible.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The triple `t` belongs to the first set of the value of `q` at `i` if `s` is `false`, and to the
second set if `s` is `true`. -/
def NSVSide (s : Bool) (q i t : ZFSet.{u}) : Prop :=
  ∃ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧ t ∈ if s then F₁ else F₀

variable {M : Set ZFSet.{u}} [TransitiveModel M] {B q q₁ q₂ i t t' n : ZFSet.{u}} {s : Bool}

theorem NSVSide.mem_model (h : NSVSide s q i t) (hq : q ∈ M) : i ∈ M ∧ t ∈ M := by
  obtain ⟨F₀, F₁, hF, ht⟩ := h
  have h1 := mem_of_pair_mem (trans hq hF)
  have h2 := mem_of_pair_mem h1.2
  cases s
  exacts [⟨h1.1, trans h2.1 ht⟩, ⟨h1.1, trans h2.2 ht⟩]

theorem definable_nsvSide : Definable3 M (NSVSide s) := by
  have h : Definable3 M fun q i t ↦ ∃ F₀ ∈ M, ∃ F₁ ∈ M, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      t ∈ if s then F₁ else F₀ := by
    cases s <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨F₀, _, F₁, _, h⟩ ↦ ⟨F₀, F₁, h⟩, fun ⟨F₀, F₁, h⟩ ↦ ?_⟩
  have h' := mem_of_pair_mem (mem_of_pair_mem (trans (hρ 0) h.1)).2
  exact ⟨F₀, h'.1, F₁, h'.2, h⟩

theorem NSVSide.triple (hq : q ∈ nsvProdRaw M) (h : NSVSide s q i t) :
    ∃ C ∈ clubsIn M, ∃ n ∈ ZFSet.omega, i = ZFSet.pair C n ∧ t ∈ nsvTriplesIn M C := by
  obtain ⟨F₀, F₁, hF, ht⟩ := h
  obtain ⟨C, hC, n, hn, _, h₀, _, h₁, e⟩ := (mem_nsvProdRaw_iff.mp hq).2.2 _ hF
  obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  have hT := nsvTriplesIn_mem (mem_clubsIn.mp hC).1
  refine ⟨C, hC, n, hn, rfl, ?_⟩
  cases s
  exacts [((mem_finSubsetsIn hT).mp h₀).2.1 ht, ((mem_finSubsetsIn hT).mp h₁).2.1 ht]

/-- A condition has finitely many triples. -/
theorem finite_nsvSide (hq : q ∈ nsvProdRaw M) : Set.Finite {t | ∃ s i, NSVSide s q i t} := by
  obtain ⟨-, hfin, h⟩ := mem_nsvProdRaw_iff.mp hq
  refine (finite_nsvTriples hfin h).subset ?_
  rintro t ⟨s, i, F₀, F₁, hF, ht⟩
  refine ⟨i, F₀, F₁, hF, ?_⟩
  cases s
  exacts [.inl ht, .inr ht]

theorem mem_nsvBadSet_of_side (hq : q ∈ nsvProdRaw M) (hn : n ∈ ZFSet.omega) (h : NSVSide s q i t)
    (h' : NSVSide (!s) q i t') (ht : NSVBasicHit B t n) (ht' : NSVBasicHit B t' n) :
    n ∈ nsvBadSet B q := by
  obtain ⟨F₀, F₁, hF, hs⟩ := h
  obtain ⟨G₀, G₁, hG, hs'⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((mem_nsvProdRaw_iff.mp hq).1.2 _ _ _ hF hG)
  cases s
  exacts [ZFSet.mem_sep.mpr ⟨hn, i, F₀, F₁, hF, t, hs, t', hs', ht, ht'⟩,
    ZFSet.mem_sep.mpr ⟨hn, i, F₀, F₁, hF, t', hs', t, hs, ht', ht⟩]

theorem exists_side_of_mem_nsvCrossBad (hn : n ∈ nsvCrossBad B q₁ q₂) : n ∈ ZFSet.omega ∧
    ∃ s i t t', NSVSide s q₁ i t ∧ NSVSide (!s) q₂ i t' ∧ NSVBasicHit B t n ∧
      NSVBasicHit B t' n := by
  obtain ⟨hn, i, F₀, F₁, G₀, G₁, hF, hG, ⟨t, ht, t', ht', h, h'⟩ | ⟨t, ht, t', ht', h, h'⟩⟩ :=
    ZFSet.mem_sep.mp hn
  exacts [⟨hn, false, i, t, t', ⟨F₀, F₁, hF, ht⟩, ⟨G₀, G₁, hG, ht'⟩, h, h'⟩,
    ⟨hn, true, i, t', t, ⟨F₀, F₁, hF, ht'⟩, ⟨G₀, G₁, hG, ht⟩, h', h⟩]

/-- The ordinals which occur in the triples of `q` at the coordinates in `R`. -/
def nsvOrdinals (M : Set ZFSet.{u}) [TransitiveModel M] (R q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun η ↦ ∃ i ∈ R, ∃ t ∈ nsvAllTriples M, (NSVSide false q i t ∨ NSVSide true q i t) ∧
    ∃ ζ ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      t = ZFSet.pair (ZFSet.pair η ζ) k ∨ t = ZFSet.pair (ZFSet.pair ζ η) k) (aleph1In M)

theorem mem_nsvOrdinals {R ξ α k : ZFSet.{u}} (hi : i ∈ R) (hξ : ξ ∈ aleph1In M)
    (hα : α ∈ aleph1In M) (hk : k ∈ ZFSet.omega)
    (h : NSVSide s q i (ZFSet.pair (ZFSet.pair ξ α) k)) :
    ξ ∈ nsvOrdinals M R q ∧ α ∈ nsvOrdinals M R q := by
  have ht : ZFSet.pair (ZFSet.pair ξ α) k ∈ nsvAllTriples M :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩
  have hs : NSVSide false q i (ZFSet.pair (ZFSet.pair ξ α) k) ∨
      NSVSide true q i (ZFSet.pair (ZFSet.pair ξ α) k) := by cases s <;> tauto
  exact ⟨ZFSet.mem_sep.mpr ⟨hξ, i, hi, _, ht, hs, α, hα, k, hk, .inl rfl⟩,
    ZFSet.mem_sep.mpr ⟨hα, i, hi, _, ht, hs, ξ, hξ, k, hk, .inr rfl⟩⟩

theorem nsvOrdinals_mem {R : ZFSet.{u}} (hR : R ∈ M) (hq : q ∈ M) : nsvOrdinals M R q ∈ M := by
  have h0 := definable_nsvSide (M := M) (s := false)
  have h1 := definable_nsvSide (M := M) (s := true)
  have hT := nsvAllTriples_mem (M := M)
  exact sep_mem_of_definable (by zfdef [h0, h1]) aleph1In_mem

theorem definable_nsvOrdinals {R : ZFSet.{u}} (hR : R ∈ M) :
    Definable2 M fun E q ↦ E = nsvOrdinals M R q := by
  have h0 := definable_nsvSide (M := M) (s := false)
  have h1 := definable_nsvSide (M := M) (s := true)
  have hT := nsvAllTriples_mem (M := M)
  unfold nsvOrdinals
  zfdef [h0, h1]

theorem finite_nsvOrdinals {R : ZFSet.{u}} (hq : q ∈ nsvProdRaw M) :
    Set.Finite {η | η ∈ nsvOrdinals M R q} := by
  refine (Set.Finite.biUnion (finite_nsvSide hq) (t := fun t ↦ {η | ∃ ζ k,
    t = ZFSet.pair (ZFSet.pair η ζ) k} ∪ {η | ∃ ζ k, t = ZFSet.pair (ZFSet.pair ζ η) k})
      fun t _ ↦ .union ?_ ?_).subset ?_
  · refine Set.Subsingleton.finite fun η ⟨_, _, e⟩ η' ⟨_, _, e'⟩ ↦ ?_
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (e.symm.trans e')).1).1
  · refine Set.Subsingleton.finite fun η ⟨_, _, e⟩ η' ⟨_, _, e'⟩ ↦ ?_
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (e.symm.trans e')).1).2
  · intro η hη
    obtain ⟨-, i, -, t, -, hs, ζ, -, k, -, e⟩ := ZFSet.mem_sep.mp hη
    exact Set.mem_biUnion (hs.elim (⟨_, _, ·⟩) (⟨_, _, ·⟩))
      (e.elim (fun e ↦ .inl ⟨ζ, k, e⟩) fun e ↦ .inr ⟨ζ, k, e⟩)

/-- For an increasing tower the sets `B(α) \ B(ξ)` with `α < ξ` are finite. -/
theorem IsIncOmega1TowerIn.finite_sdiff (hB : IsIncOmega1TowerIn M B) {α ξ : ZFSet.{u}}
    (hα : α ∈ aleph1In M) (hξ : ξ ∈ aleph1In M) (h : α ∈ ξ) :
    Set.Finite {n | n ∈ ZFSet.omega ∧ n ∈ apply B α ∧ n ∉ apply B ξ} := by
  obtain ⟨N, hN, h⟩ := (hB.2.2 α hα ξ hξ h).1
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hN
  refine ((Set.finite_Iic d).image zfNat).subset fun n ⟨hn, h1, h2⟩ ↦ ?_
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨m, not_lt.mp fun hdm ↦ h2 (h _ h1 (zfNat_mem_iff.mpr hdm)), rfl⟩

/-- Let `A` be an uncountable set of members of `nsvProdRaw M` and let `D` be a finite set of
numbers. Then there are distinct `q₁, q₂ ∈ A` such that `nsvCrossBad B q₁ q₂` is contained in
`nsvBadSet B q₁` up to a finite set which is disjoint from `D`. -/
theorem exists_nsvCrossBad_finite {A D : ZFSet.{u}} (hBM : B ∈ M) (hB : IsIncOmega1TowerIn M B)
    (hA : A ∈ M) (hAs : A ⊆ nsvProdRaw M) (hAu : ¬ IsCountableIn M A)
    (hD : D ∈ M) (hDf : Set.Finite {n | n ∈ D}) :
    ∃ q₁ ∈ A, ∃ q₂ ∈ A, q₁ ≠ q₂ ∧ (∀ n ∈ nsvCrossBad B q₁ q₂, n ∈ D → n ∈ nsvBadSet B q₁) ∧
      Set.Finite {n | n ∈ nsvCrossBad B q₁ q₂ ∧ n ∉ nsvBadSet B q₁} := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  have hI := nsvProdIdx_mem (M := M)
  have hh := definable_nsvBasicHit hBM
  -- the domains form a `Δ`-system with root `R`
  obtain ⟨A₁, hA₁, hs₁, hu₁, R, hR, hRf, hRI, hRd⟩ := exists_delta_subset_of_definable hA hI hAu
    (E := dom) (by zfdef) fun q hq ↦ by
      have hq := hAs hq
      obtain ⟨-, hfin, h⟩ := mem_nsvProdRaw_iff.mp hq
      have hd := dom_mem (trans nsvProdRaw_mem hq)
      refine (mem_finSubsetsIn hI).mpr
        ⟨hd, fun i hi ↦ ?_, isFiniteIn_of_finite hd (finite_dom hfin)⟩
      obtain ⟨v, hv⟩ := mem_dom.mp hi
      obtain ⟨C, hC, n, hn, _, -, _, -, e⟩ := h _ hv
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp e
      exact ZFSet.pair_mem_prod.mpr ⟨hC, hn⟩
  -- the sets of ordinals at the coordinates in `R` form a `Δ`-system with root `Δ`
  have hE := definable_nsvOrdinals (M := M) hR
  have hEM : ∀ q ∈ M, nsvOrdinals M R q ∈ M := fun q hq ↦ nsvOrdinals_mem hR hq
  obtain ⟨A₂, hA₂, hs₂, hu₂, Δ, hΔ, hΔf, hΔ1, hΔd⟩ := exists_delta_subset_of_definable hA₁ h1M hu₁
    hE fun q hq ↦ by
      have hq := hAs (hs₁ hq)
      have hm := hEM q (trans nsvProdRaw_mem hq)
      exact (mem_finSubsetsIn h1M).mpr
        ⟨hm, ZFSet.sep_subset, isFiniteIn_of_finite hm (finite_nsvOrdinals hq)⟩
  -- the triples with ordinals in `Δ`, and the members of `D` in the basic sets, are constant
  have hconst {A' : ZFSet.{u}} (hA' : A' ∈ M) (hs' : A' ⊆ A₂) (hu' : ¬ IsCountableIn M A')
      (s : Bool) : ∃ A'' ∈ M, A'' ⊆ A' ∧ ¬ IsCountableIn M A'' ∧ ∀ q₁ ∈ A'', ∀ q₂ ∈ A'', ∀ i ∈ R,
        (∀ ξ ∈ Δ, ∀ α ∈ Δ, ∀ k ∈ ZFSet.omega, NSVSide s q₂ i (ZFSet.pair (ZFSet.pair ξ α) k) →
          NSVSide s q₁ i (ZFSet.pair (ZFSet.pair ξ α) k)) ∧
        ∀ n ∈ D, ∀ t, NSVSide s q₂ i t → NSVBasicHit B t n →
          ∃ t, NSVSide s q₁ i t ∧ NSVBasicHit B t n := by
    have hsd := definable_nsvSide (M := M) (s := s)
    have hL : ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∈ M := prod_mem (prod_mem hΔ hΔ) hω
    have hRc := isCountableIn_of_isFiniteIn hR hRf
    have hΔc := isCountableIn_of_isFiniteIn hΔ hΔf
    obtain ⟨A₃, hA₃, hs₃, hu₃, h₃⟩ := exists_uncountable_constant hA' (prod_mem hR hL)
      (isCountableIn_prod hR hL hRc (isCountableIn_prod (prod_mem hΔ hΔ) hω
        (isCountableIn_prod hΔ hΔ hΔc hΔc) isCountableIn_omega)) hu'
      (Φ := fun q y ↦ ∃ i ∈ M, ∃ t ∈ M, y = ZFSet.pair i t ∧ NSVSide s q i t) (by zfdef [hsd])
      fun q hq ↦ by
        have hq := hAs (hs₁ (hs₂ (hs' hq)))
        refine ((hRf.finite.image2 ZFSet.pair (finite_nsvSide hq))).subset ?_
        rintro _ ⟨hy, i, -, t, -, rfl, h⟩
        exact ⟨i, (ZFSet.pair_mem_prod.mp hy).1, t, ⟨s, i, h⟩, rfl⟩
    obtain ⟨A₄, hA₄, hs₄, hu₄, h₄⟩ := exists_uncountable_constant hA₃ (prod_mem hR hD)
      (isCountableIn_prod hR hD hRc (isCountableIn_of_isFiniteIn hD (isFiniteIn_of_finite hD hDf)))
      hu₃ (Φ := fun q y ↦ ∃ i ∈ M, ∃ n ∈ M, y = ZFSet.pair i n ∧
        ∃ t ∈ M, NSVSide s q i t ∧ NSVBasicHit B t n) (by zfdef [hsd, hh]) fun q hq ↦ by
        refine (hRf.finite.image2 ZFSet.pair hDf).subset ?_
        rintro _ ⟨hy, i, -, n, -, rfl, -⟩
        exact ⟨i, (ZFSet.pair_mem_prod.mp hy).1, n, (ZFSet.pair_mem_prod.mp hy).2, rfl⟩
    refine ⟨A₄, hA₄, hs₄.trans hs₃, hu₄, fun q₁ h₁ q₂ h₂ i hi ↦ ⟨fun ξ hξ α hα k hk h ↦ ?_,
      fun n hn t ht htn ↦ ?_⟩⟩
    · have ht : ZFSet.pair (ZFSet.pair ξ α) k ∈ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega :=
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩
      obtain ⟨i', -, t', -, e, h⟩ := h₃ q₂ (hs₄ h₂) q₁ (hs₄ h₁) _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)
        ⟨i, trans hR hi, _, trans hL ht, rfl, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact h
    · have hq₂ := trans nsvProdRaw_mem (hAs (hs₁ (hs₂ (hs' (hs₃ (hs₄ h₂))))))
      obtain ⟨i', -, n', -, e, t', -, h⟩ := h₄ q₂ h₂ q₁ h₁ _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
        ⟨i, trans hR hi, n, trans hD hn, rfl, t, (ht.mem_model hq₂).2, ht, htn⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact ⟨t', h⟩
  obtain ⟨A₃, hA₃, hs₃, hu₃, h₃⟩ := hconst hA₂ subset_rfl hu₂ false
  obtain ⟨A₄, hA₄, hs₄, hu₄, h₄⟩ := hconst hA₃ hs₃ hu₃ true
  have hR4 {q} (hq : q ∈ A₄) : q ∈ nsvProdRaw M := hAs (hs₁ (hs₂ (hs₃ (hs₄ hq))))
  have hconst' (s : Bool) := show ∀ q₁ ∈ A₄, ∀ q₂ ∈ A₄, ∀ i ∈ R,
      (∀ ξ ∈ Δ, ∀ α ∈ Δ, ∀ k ∈ ZFSet.omega, NSVSide s q₂ i (ZFSet.pair (ZFSet.pair ξ α) k) →
        NSVSide s q₁ i (ZFSet.pair (ZFSet.pair ξ α) k)) ∧
      ∀ n ∈ D, ∀ t, NSVSide s q₂ i t → NSVBasicHit B t n →
        ∃ t, NSVSide s q₁ i t ∧ NSVBasicHit B t n from by
    cases s
    exacts [fun q₁ h₁ q₂ h₂ ↦ h₃ q₁ (hs₄ h₁) q₂ (hs₄ h₂), h₄]
  -- a member `ν` of all clubs in `R` which lies above `Δ` and the ordinals of `q₁`
  obtain ⟨C, hC, hCc, hCR⟩ := exists_club_subset_of_finite (M := M) (finite_dom hRf.finite)
    fun C hC ↦ by
      obtain ⟨n, hn⟩ := mem_dom.mp hC
      exact mem_clubsIn.mp (ZFSet.pair_mem_prod.mp (hRI hn)).1
  obtain ⟨q₁, hq₁⟩ : ∃ q₁, q₁ ∈ A₄ := by
    by_contra! h
    exact hu₄ ((ZFSet.eq_empty _).mpr h ▸ isCountableIn_empty)
  have hE₁ := hEM q₁ (trans nsvProdRaw_mem (hR4 hq₁))
  obtain ⟨β, hβ, hβE⟩ := exists_bound_of_isCountableIn_aleph1 (union_mem hΔ hE₁)
    (fun η hη ↦ (ZFSet.mem_union.mp hη).elim (@hΔ1 η) fun h ↦ (ZFSet.mem_sep.mp h).1)
    (isCountableIn_of_isFiniteIn (union_mem hΔ hE₁) (isFiniteIn_union hΔ hE₁ hΔf
      (isFiniteIn_of_finite hE₁ (finite_nsvOrdinals (hR4 hq₁)))))
  obtain ⟨ν, hνC, hβν⟩ := hCc.2.1 β hβ
  have hν1 := hCc.1 hνC
  have hν {η} (hη : η ∈ Δ ∪ nsvOrdinals M R q₁) : η ∈ ν :=
    (ho.mem hν1).isTransitive _ hβν (hβE η hη)
  obtain ⟨hA₅, hu₅⟩ := not_isCountableIn_sep_above hA₄ hΔ hν1 hu₄ hE hEM
    (fun _ _ ↦ ZFSet.sep_subset) fun q hq q' hq' hne ↦
      (hΔd q (hs₃ (hs₄ hq)) q' (hs₃ (hs₄ hq')) hne).subset
  obtain ⟨q₂, hq₂, hne⟩ : ∃ q₂ ∈ ZFSet.sep (fun q ↦ ∀ η ∈ nsvOrdinals M R q, η ∉ Δ → ν ∈ η) A₄,
      q₁ ≠ q₂ := by
    by_contra! h
    exact hu₅ (isCountableIn_of_isFiniteIn hA₅ (isFiniteIn_of_finite hA₅
      ((Set.finite_singleton q₁).subset fun q hq ↦ (h q hq).symm)))
  obtain ⟨hq₂, hνq⟩ := ZFSet.mem_sep.mp hq₂
  have hroot {s s' i t t'} (h : NSVSide s q₁ i t) (h' : NSVSide s' q₂ i t') : i ∈ R := by
    obtain ⟨_, _, h, -⟩ := h
    obtain ⟨_, _, h', -⟩ := h'
    exact hRd q₁ (hs₂ (hs₃ (hs₄ hq₁))) q₂ (hs₂ (hs₃ (hs₄ hq₂))) hne ▸
      ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨_, h⟩, mem_dom.mpr ⟨_, h'⟩⟩
  refine ⟨q₁, hs₁ (hs₂ (hs₃ (hs₄ hq₁))), q₂, hs₁ (hs₂ (hs₃ (hs₄ hq₂))), hne, fun n hn hnD ↦ ?_, ?_⟩
  · obtain ⟨hnω, s, i, t, t', h, h', ht, ht'⟩ := exists_side_of_mem_nsvCrossBad hn
    obtain ⟨t'', h'', ht''⟩ := (hconst' (!s) q₁ hq₁ q₂ hq₂ i (hroot h h')).2 n hnD t' h' ht'
    exact mem_nsvBadSet_of_side (hR4 hq₁) hnω h h'' ht ht''
  -- the other members of the set lie in `B(α) \ B(ξ)` for ordinals `α < ν < ξ` of `q₁` and `q₂`
  refine (Set.Finite.biUnion (finite_nsvOrdinals (R := R) (hR4 hq₁)) (t := fun α ↦
    {n | ∃ ξ ∈ nsvOrdinals M R q₂, α ∈ ξ ∧ n ∈ ZFSet.omega ∧ n ∈ apply B α ∧ n ∉ apply B ξ})
      fun α hα ↦ (Set.Finite.biUnion (finite_nsvOrdinals (R := R) (hR4 hq₂)) (t := fun ξ ↦
        {n | α ∈ ξ ∧ n ∈ ZFSet.omega ∧ n ∈ apply B α ∧ n ∉ apply B ξ}) fun ξ hξ ↦ ?_).subset
          fun n ⟨ξ, hξ, h⟩ ↦ Set.mem_biUnion hξ h).subset ?_
  · by_cases h : α ∈ ξ
    · exact (hB.finite_sdiff (ZFSet.mem_sep.mp hα).1 (ZFSet.mem_sep.mp hξ).1 h).subset
        fun _ h ↦ h.2
    · exact Set.finite_empty.subset fun _ h' ↦ h h'.1
  rintro n ⟨hn, hbad⟩
  obtain ⟨hnω, s, i, t, t', h, h', ht, ht'⟩ := exists_side_of_mem_nsvCrossBad hn
  have hi := hroot h h'
  obtain ⟨_, -, _, -, -, htT⟩ := h.triple (hR4 hq₁)
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, -⟩ := mem_nsvTriplesIn.mp htT
  obtain ⟨C', -, m, -, rfl, htT'⟩ := h'.triple (hR4 hq₂)
  obtain ⟨ξ', hξ', α', hα', k', hk', rfl, -, hno⟩ := mem_nsvTriplesIn.mp htT'
  have hαE := (mem_nsvOrdinals hi hξ hα hk h).2
  obtain ⟨hξE', hαE'⟩ := mem_nsvOrdinals hi hξ' hα' hk' h'
  have hξΔ : ξ' ∉ Δ := fun hξΔ ↦ hbad <| by
    have hαΔ : α' ∈ Δ := by_contra fun hαΔ ↦ hno ν (hCR _ (mem_dom.mpr ⟨m, hi⟩) hνC)
      ⟨hν (ZFSet.mem_union.mpr (.inl hξΔ)), .inl (hνq α' hαE' hαΔ)⟩
    exact mem_nsvBadSet_of_side (hR4 hq₁) hnω h
      ((hconst' (!s) q₁ hq₁ q₂ hq₂ _ hi).1 ξ' hξΔ α' hαΔ k' hk' h') ht ht'
  have hhit {ξ α k} (h : NSVBasicHit B (ZFSet.pair (ZFSet.pair ξ α) k) n) :
      n ∈ apply B α ∧ n ∉ apply B ξ := by
    obtain ⟨_, _, _, e, h⟩ := h
    obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact ⟨(nsvBasicSet_mem_iff.mp h).1, (nsvBasicSet_mem_iff.mp h).2.1⟩
  exact Set.mem_biUnion hαE ⟨ξ', hξE', (ho.mem hξ').isTransitive _ (hνq ξ' hξE' hξΔ)
    (hν (ZFSet.mem_union.mpr (.inr hαE))), hnω, (hhit ht).1, (hhit ht').2⟩

/-- Let `B` be an increasing `ω₁`-tower in `M₀`, and let `c` be the Cohen real added to `M₀` by a
generic filter for `Add(ω, 1)`. Then `nsvProdPoset M₀ M₁` has the countable chain condition in
`M₁ = M₀[c]` (Nyikos–Soukup–Veličković 1995, Lemma 2.2). -/
theorem nsvProdPoset_hasCCC (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM : B ∈ M₀.carrier) (hB : IsIncOmega1TowerIn M₀.carrier B)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    HasCCC
      (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
        hGc).carrier
      (nsvProdPoset M₀.carrier
        (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
          (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
          hGc).carrier
        (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) := by
  have h1 : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h0 : zfNat.{u} 0 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 0)
  intro A hA hAa
  by_contra hAu
  have hAr {q} (hq : q ∈ A) := mem_nsvProdP.mp (hAa.1 hq)
  obtain ⟨X, hX, hXA, hXu⟩ := exists_ground_subset_of_countable M₀ cohenPoset_one_isCountableIn hGc
    hA nsvProdRaw_mem (fun q hq ↦ (hAr hq).1) hAu
  have hb := definable_nsvBadSet hBM
  have hbm : ∀ q ∈ M₀.carrier, nsvBadSet B q ∈ M₀.carrier := fun _ ↦ nsvBadSet_mem hBM
  have hc := definable_nsvCrossBad hBM
  have hcm : ∀ q₁ ∈ M₀.carrier, ∀ q₂ ∈ M₀.carrier, nsvCrossBad B q₁ q₂ ∈ M₀.carrier :=
    fun _ h₁ _ ↦ nsvCrossBad_mem hBM h₁
  have he := empty_mem M₀.carrier
  -- each condition has an extension which refutes that all members of `X` are conditions of the
  -- product, or that they are pairwise incompatible
  obtain ⟨p, hpG, hp⟩ := hGc.meets_dense (ZFSet.sep (fun p ↦
      (∃ q ∈ X, ∃ n ∈ nsvBadSet B q, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p) ∨
      ∃ q₁ ∈ X, ∃ q₂ ∈ X, q₁ ≠ q₂ ∧
        ∀ n ∈ nsvCrossBad B q₁ q₂, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 0) ∈ p) _)
    (sep_mem_of_definable (by zfdef [hb, hbm, hc, hcm]) (cohenPoset _ _ h1).P_mem) fun p hp ↦ by
      obtain ⟨hpM, hps, hpf, hpd⟩ := (mem_cohenPoset_P h1).mp hp
      by_cases hbad : ∃ q ∈ X, ∃ n ∈ nsvBadSet B q, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hbad⟩, (cohenPoset _ _ h1).le_refl _ hp⟩
      have hdM := dom_mem hpM
      have hD : ZFSet.sep (fun n ↦ ZFSet.pair ∅ n ∈ dom p) ZFSet.omega ∈ M₀.carrier :=
        sep_mem_of_definable (by zfdef) omega_mem
      have hDf : Set.Finite {n | n ∈ ZFSet.sep (fun n ↦ ZFSet.pair ∅ n ∈ dom p) ZFSet.omega} :=
        Set.Finite.of_finite_image (hpd.finite.subset (by
          rintro _ ⟨n, hn, rfl⟩
          exact (ZFSet.mem_sep.mp hn).2)) fun n _ n' _ e ↦ (ZFSet.pair_inj.mp e).2
      obtain ⟨q₁, h₁, q₂, h₂, hne, hin, hfin⟩ := exists_nsvCrossBad_finite hBM hB hX
        (fun q hq ↦ (hAr (hXA hq)).1) hXu hD hDf
      by_cases hinf : Set.Finite {n | n ∈ nsvBadSet B q₁}
      · obtain ⟨r, hr, hrp, h⟩ := exists_cohenPoset_one_extension h1 hp
          (zfNat_mem_iff.mpr two_pos : zfNat 0 ∈ zfNat 2) (F := {n | n ∈ nsvCrossBad B q₁ q₂ ∧
            ZFSet.pair ∅ n ∉ dom p}) ((hinf.union hfin).subset fun n hn ↦
              (em (n ∈ nsvBadSet B q₁)).imp id fun h ↦ ⟨hn.1, h⟩)
          fun n hn ↦ ⟨(ZFSet.mem_sep.mp hn.1).1, hn.2⟩
        refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨q₁, h₁, q₂, h₂, hne, fun n hn ↦ ?_⟩⟩, hrp⟩
        by_cases hnd : ZFSet.pair ∅ n ∈ dom p
        · have hnω := (ZFSet.mem_sep.mp hn).1
          obtain ⟨b, hb⟩ := mem_dom.mp hnd
          have hb2 := (ZFSet.pair_mem_prod.mp (hps hb)).2
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _
            (zfNat_mem_omega 2) hb2)
          have hm := zfNat_mem_iff.mp hb2
          have hm1 : m ≠ 1 := by
            rintro rfl
            exact hbad ⟨q₁, h₁, n, hin n hn (ZFSet.mem_sep.mpr ⟨hnω, hnd⟩), hb⟩
          obtain rfl : m = 0 := by omega
          exact ((cohenPoset_le_iff h1).mp hrp).2.2 hb
        · exact h n ⟨hn, hnd⟩
      · obtain ⟨n, hn, hnD⟩ := Set.Infinite.exists_notMem_finite hinf hDf
        have hnω := (ZFSet.mem_sep.mp hn).1
        obtain ⟨r, hr, hrp, h⟩ := exists_cohenPoset_one_extension h1 hp
          (zfNat_mem_iff.mpr one_lt_two : zfNat 1 ∈ zfNat 2) (Set.finite_singleton n) fun n' h ↦ by
            obtain rfl := h
            exact ⟨hnω, fun h ↦ hnD (ZFSet.mem_sep.mpr ⟨hnω, h⟩)⟩
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl ⟨q₁, h₁, n, hn, h n rfl⟩⟩, hrp⟩
  rcases (ZFSet.mem_sep.mp hp).2 with ⟨q, hq, n, hn, h⟩ | ⟨q₁, h₁, q₂, h₂, hne, h⟩
  · exact (hAr (hXA hq)).2 n hn
      ((mem_cohenReal1_iff M₀ hGc).mpr ⟨(ZFSet.mem_sep.mp hn).1, p, hpG, h⟩)
  · exact hAa.2 q₁ (hXA h₁) q₂ (hXA h₂) hne ((nsvProdPoset_compat_iff _ hBM _ (hAa.1 (hXA h₁))
      (hAa.1 (hXA h₂))).mpr fun n hn ↦ not_mem_cohenReal1_of_zero M₀ hGc hpG (h n hn))

end TopologyByExample.Forcing
