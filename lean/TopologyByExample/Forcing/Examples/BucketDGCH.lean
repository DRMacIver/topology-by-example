/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion
import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# Consistency of Bucket D Witnesses with `ZFC + GCH`

This module formalizes the relative consistency with `ZFC + GCH` of the combinatorial witnesses
`BucketD1Witness` and `BucketD2Witness` (realizing the two Bucket D profiles `(1, 2, 2, 1, 0, 2)`
and `(1, 2, 2, 2, 0, 2)` of the Classic Six cardinal-function classification under `CH`).

Starting from a countable transitive model `M₀` of `V = L` (which satisfies `GCH`), we force with
a single unified countably closed, `ℵ₂`-cc forcing poset `bucketDPoset M₀` of cardinality `≤ ℵ₂`:

* **Part 1 — Internal Bucket D Predicates and Closed First-Order Sentences:**
  - `IsFirstCountableOmegaTwoBaseIn M B`, `HasBasicCellularityAleph1In M B`,
    `HasBasicLindelofAleph1In M B`, `HasClosedDiscreteAleph2In M B`,
    `IsBucketD1WitnessIn M B`, `ExistsBucketD1WitnessIn M`,
    `IsBucketD2WitnessIn M B`, `ExistsBucketD2WitnessIn M`.
  - Closed first-order sentences `existsBucketD1Sentence` and `existsBucketD2Sentence` with
    satisfaction equivalences in every transitive model `M`.
* **Part 2 — General `GCH` Preservation for Small Countably Closed `ℵ₂`-cc Forcing:**
  - `countablyClosed_aleph2CC_small_preserves_gchIn`: any countably closed, `ℵ₂`-cc poset of size
    `≤ ℵ₂` preserves `GCHIn`.
* **Part 3 — Unified Left-Separated Clopen-Base Forcing `bucketDPoset M`:**
  - Conditions `(D, B₁, B₂)` on a common countable `D ⊆ ω₂^M` with strictly decreasing, Hausdorff,
    left-separated clopen neighborhood bases `B₁` (unconstrained) and `B₂` (discrete on the set
    `limitOrdsOmega2 M` of limit ordinals below `ω₂^M`).
  - Countable closure, size `≤ ℵ₂` under `GCH`, density of every `γ ∈ ω₂^M`, simple and targeted
    amalgamation over order-isomorphic conditions, and a unified canonical-code reflection lemma
    yielding `HasAleph2CC`, `c(X₁) ≤ ℵ₁`, `L(X₁) ≤ ℵ₁`, and `c(X₂) ≤ ℵ₁`.
* **Part 4 — Single CTM Theorem:**
  - `exists_ctm_gch_bucketD` and `exists_ctm_satisfies_gch_and_bucketD`: a single CTM `M` of
    `ZFC + GCH` simultaneously containing both `BucketD1Witness` and `BucketD2Witness`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Part 1: Internal Bucket D Predicates and Closed First-Order Sentences -/

section InternalPredicates

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A countable clopen neighborhood-base system `B : (ω₂^M × ω) → 𝒫^M(ω₂^M)` inside `M`. -/
def IsFirstCountableOmegaTwoBaseIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
    (TransitiveModel.powersetIn M (aleph2In M)) B ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, α ∈ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
    apply B (ZFSet.pair α (zfSucc n)) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n),
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, ∀ β ∈ aleph2In M,
    β ∉ apply B (ZFSet.pair α n) →
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ∩ apply B (ZFSet.pair α n) = ∅) ∧
  (∀ α ∈ aleph2In M, ∀ β ∈ aleph2In M, α ≠ β →
    ∃ n ∈ ZFSet.omega, β ∉ apply B (ZFSet.pair α n))

/-- Every pairwise disjoint family of basic neighborhoods from `B` has size `≤ ℵ₁^M`. -/
def HasBasicCellularityAleph1In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega →
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply B p ∩ apply B q = ∅) →
    HasInjectionIn M A (aleph1In M)

/-- Every basic open cover `{ B(α, f(α)) : α ∈ ω₂^M }` in `M` has a subcover of size `≤ ℵ₁^M`. -/
def HasBasicLindelofAleph1In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∀ f ∈ TransitiveModel.funsIn M (aleph2In M) ZFSet.omega,
    ∃ S ∈ M, S ⊆ aleph2In M ∧ HasInjectionIn M S (aleph1In M) ∧
      ∀ β ∈ aleph2In M, ∃ α ∈ S, β ∈ apply B (ZFSet.pair α (apply f α))

/-- There exists a closed discrete subset `E ⊆ ω₂^M` of size `ℵ₂^M` for `B`. -/
def HasClosedDiscreteAleph2In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∃ E ∈ M, E ⊆ aleph2In M ∧ HasInjectionIn M (aleph2In M) E ∧
    ∀ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega, ∀ β ∈ E, β ∈ apply B (ZFSet.pair α n) → β = α

/-- Internal witness to Bucket D Profile 1 (`(1, 2, 2, 1, 0, 2)` under `CH`). -/
def IsBucketD1WitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop :=
  IsFirstCountableOmegaTwoBaseIn M B ∧
  HasBasicCellularityAleph1In M B ∧
  HasBasicLindelofAleph1In M B

/-- Internal existence of a Bucket D Profile 1 witness. -/
def ExistsBucketD1WitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, IsBucketD1WitnessIn M B

/-- Internal witness to Bucket D Profile 2 (`(1, 2, 2, 2, 0, 2)` under `CH`). -/
def IsBucketD2WitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop :=
  IsFirstCountableOmegaTwoBaseIn M B ∧
  HasBasicCellularityAleph1In M B ∧
  HasClosedDiscreteAleph2In M B

/-- Internal existence of a Bucket D Profile 2 witness. -/
def ExistsBucketD2WitnessIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, IsBucketD2WitnessIn M B

/-! ### Closed First-Order Formulas for Bucket D1 and Bucket D2 -/

/-- Helper: `zfSucc n ∈ ZFSet.omega` whenever `n ∈ ZFSet.omega`. -/
private lemma zfSucc_mem_omega {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
    zfSucc n ∈ ZFSet.omega.{u} := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_omega (k + 1)

/-- Helper: `x ∈ zfNat 2 ↔ x = ∅ ∨ x = zfNat 1`. -/
private lemma mem_zfNat_two_iff {x : ZFSet.{u}} :
    x ∈ zfNat.{u} 2 ↔ x = ∅ ∨ x = zfNat.{u} 1 := by
  simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]
  exact or_comm

/-- Helper: if `x ∈ M` and `∀ n, ρ n ∈ M`, then `∀ n, envCons x ρ n ∈ M`. -/
private lemma envCons_mem_M {M : Set ZFSet.{u}} {x : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hx : x ∈ M) (hρ : ∀ n, ρ n ∈ M) : ∀ n, envCons x ρ n ∈ M
  | 0 => hx
  | _ + 1 => hρ _

/-- Formula asserting `v_c = zfSucc v_a` (i.e. `∀ z, z ∈ v_c ↔ z = v_a ∨ z ∈ v_a`). -/
def isZfSuccF (a c : ℕ) : ZFFormula :=
  .all (.iff (.mem 0 (c + 1)) (.or (.eq 0 (a + 1)) (.mem 0 (a + 1))))

private theorem realize_isZfSuccF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (a c : ℕ) :
    Realize M (isZfSuccF a c) ρ ↔ ρ c = zfSucc (ρ a) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isZfSuccF, realize_all]
  constructor
  · intro h; ext z
    rw [mem_zfSucc]
    constructor
    · intro hz
      have h1 := h z (hT (hρ c) hz)
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h1
      simpa only [envCons_zero, envCons_succ] using h1.mp hz
    · intro hz
      have hzM : z ∈ M := by
        rcases hz with rfl | hz
        · exact hρ a
        · exact hT (hρ a) hz
      have h1 := h z hzM
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h1
      exact h1.mpr (by simpa only [envCons_zero, envCons_succ] using hz)
  · intro h z _
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem]
    simp only [envCons_zero, envCons_succ, h, mem_zfSucc]

/-- Formula asserting `∃ pr, isPair(v_α, v_n, pr) ∧ pairMemF(pr, v_U, v_B)`. -/
def baseTripleF (α n U B : ℕ) : ZFFormula :=
  .ex (.and (.isPair (α + 1) (n + 1) 0) (pairMemF 0 (U + 1) (B + 1)))

private theorem realize_baseTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (α n U B : ℕ) :
    Realize M (baseTripleF α n U B) ρ ↔ ZFSet.pair (ZFSet.pair (ρ α) (ρ n)) (ρ U) ∈ ρ B := by
  rw [baseTripleF, realize_ex]
  constructor
  · rintro ⟨pr, hprM, hAnd⟩
    rw [realize_and, realize_isPair (TransitiveModel.trans (M := M)) hprM,
      realize_pairMemF (M := M) (by simpa only [envCons_succ] using hρ B)] at hAnd
    simp only [envCons_zero, envCons_succ] at hAnd
    exact hAnd.1 ▸ hAnd.2
  · intro h
    have hprM := TransitiveModel.pair_mem (hρ α) (hρ n)
    refine ⟨ZFSet.pair (ρ α) (ρ n), hprM, ?_⟩
    rw [realize_and, realize_isPair (TransitiveModel.trans (M := M)) hprM,
      realize_pairMemF (M := M) (by simpa only [envCons_succ] using hρ B)]
    simp only [envCons_zero, envCons_succ]
    exact ⟨trivial, h⟩

/-- Formula asserting `v_U ∩ v_V = ∅` (i.e. `∀ z ∈ v_U, z ∉ v_V`). -/
def disjointF (U V : ℕ) : ZFFormula :=
  .all (.imp (.mem 0 (U + 1)) (.not (.mem 0 (V + 1))))

private theorem realize_disjointF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (U V : ℕ) :
    Realize M (disjointF U V) ρ ↔ ρ U ∩ ρ V = ∅ := by
  have hT := TransitiveModel.trans (M := M)
  rw [disjointF, realize_all]
  constructor
  · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hzU hzV
    have h1 := h z (hT (hρ U) hzU)
    rw [realize_imp, realize_mem, realize_not, realize_mem] at h1
    exact h1 hzU hzV
  · intro h z _
    rw [realize_imp, realize_mem, realize_not, realize_mem]
    intro hzU hzV
    exact ZFSet.notMem_empty z (h ▸ ZFSet.mem_inter.mpr ⟨hzU, hzV⟩)

/-- Formula asserting `ZFSet.IsFunc (ZFSet.prod v_{w2} v_w) (𝒫^M(v_{w2})) v_B`. -/
def isBaseFuncF (w2 w B : ℕ) : ZFFormula :=
  .and
    (.all (.imp (.mem 0 (B + 1))
      (.ex (.ex (.ex (.and (.mem 2 (w2 + 4))
        (.and (.mem 1 (w + 4))
          (.and (.subset 0 (w2 + 4))
            (.ex (.and (.isPair 3 2 0) (.isPair 0 1 4)))))))))))
    (.all (.imp (.mem 0 (w2 + 1))
      (.all (.imp (.mem 0 (w + 2))
        (.ex (.and (.subset 0 (w2 + 3))
          (.and (baseTripleF 2 1 0 (B + 3))
            (.all (.imp (baseTripleF 3 2 0 (B + 4)) (.eq 0 1))))))))))

private theorem realize_isBaseFuncF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) (w2 w B : ℕ) :
    Realize M (isBaseFuncF w2 w B) ρ ↔
      ZFSet.IsFunc (ZFSet.prod (ρ w2) (ρ w))
        (TransitiveModel.powersetIn M (ρ w2)) (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hPow := fun {y} => TransitiveModel.mem_powersetIn (hρ w2) (y := y)
  rw [isBaseFuncF, realize_and, realize_all, realize_all]
  constructor
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · have hzM := hT (hρ B) hz
      have h1 := hSub z hzM
      rw [realize_imp, realize_mem] at h1
      obtain ⟨α, hαM, h2⟩ := (realize_ex _ _ _).mp (h1 hz)
      obtain ⟨n, hnM, h3⟩ := (realize_ex _ _ _).mp h2
      obtain ⟨U, hUM, h4⟩ := (realize_ex _ _ _).mp h3
      rw [realize_and, realize_mem, realize_and, realize_mem, realize_and,
        realize_subset hT (by simpa using hUM), realize_ex] at h4
      obtain ⟨hαw2, hnw, hUSub, pr, hprM, h5⟩ := h4
      rw [realize_and, realize_isPair hT (by simpa using hprM),
        realize_isPair hT (by simpa using hzM)] at h5
      simp only [envCons_zero, envCons_succ] at hαw2 hnw hUSub h5
      rw [h5.2, h5.1]
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hαw2, hnw⟩, hPow.mpr ⟨hUM, hUSub⟩⟩
    · obtain ⟨α, hαw2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp hp
      have hαM := hT (hρ w2) hαw2
      have hnM := hT (hρ w) hnw
      have h1 := hTot α hαM
      rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 hαw2 n hnM
      rw [realize_imp, realize_mem, realize_ex] at h2
      obtain ⟨U, hUM, h3⟩ := h2 hnw
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_and, realize_subset hT (by simpa using hUM), realize_and,
        realize_baseTripleF hρ3, realize_all] at h3
      obtain ⟨hUSub, hTrip, hUniq⟩ := h3
      simp only [envCons_zero, envCons_succ] at hUSub hTrip
      refine ⟨U, hTrip, fun U' hU' => ?_⟩
      have hU'M : U' ∈ M :=
        hT (hT (hT (hρ B) hU') (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hU'R := hUniq U' hU'M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU'M hρ3), realize_eq] at hU'R
      exact hU'R (by simpa only [envCons_zero, envCons_succ] using hU')
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun z hzM => ?_, fun α hαM => ?_⟩
    · rw [realize_imp, realize_mem]
      intro hz
      obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hSub hz)
      obtain ⟨α, hαw2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp hpr
      obtain ⟨hUM, hUSub⟩ := hPow.mp hUPow
      have hαM := hT (hρ w2) hαw2
      have hnM := hT (hρ w) hnw
      rw [realize_ex]; refine ⟨α, hαM, ?_⟩
      rw [realize_ex]; refine ⟨n, hnM, ?_⟩
      rw [realize_ex]; refine ⟨U, hUM, ?_⟩
      rw [realize_and, realize_mem, realize_and, realize_mem, realize_and,
        realize_subset hT (by simpa using hUM), realize_ex]
      refine ⟨hαw2, hnw, hUSub, ZFSet.pair α n, TransitiveModel.pair_mem hαM hnM, ?_⟩
      rw [realize_and, realize_isPair hT (by simpa using TransitiveModel.pair_mem hαM hnM),
        realize_isPair hT (by simpa using hzM)]
      exact ⟨rfl, rfl⟩
    · rw [realize_imp, realize_mem, realize_all]
      intro hαw2 n hnM
      rw [realize_imp, realize_mem, realize_ex]
      intro hnw
      obtain ⟨U, hUMem, hUUniq⟩ := hTot (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hαw2, hnw⟩)
      obtain ⟨hUM, hUSub⟩ := hPow.mp (ZFSet.pair_mem_prod.mp (hSub hUMem)).2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      refine ⟨U, hUM, ?_⟩
      rw [realize_and, realize_subset hT (by simpa using hUM), realize_and,
        realize_baseTripleF hρ3, realize_all]
      refine ⟨hUSub, by simpa only [envCons_zero, envCons_succ] using hUMem, fun U' hU'M => ?_⟩
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU'M hρ3), realize_eq]
      intro hU'Trip
      exact hUUniq U' (by simpa only [envCons_zero, envCons_succ] using hU'Trip)

/-- Formula asserting `IsFirstCountableOmegaTwoBaseIn M (ρ B)` given `ρ w2 = aleph2In M` and
`ρ w = ZFSet.omega`. -/
def isFirstCountableBaseF (w2 w B : ℕ) : ZFFormula :=
  .and (isBaseFuncF w2 w B)
  (.and
    -- mem_self
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3)) (.mem 2 0)))))))
  (.and
    -- antitone
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (isZfSuccF 1 0)
        (.all (.imp (baseTripleF 3 2 0 (B + 4))
          (.all (.imp (baseTripleF 4 2 0 (B + 5)) (.subset 0 1)))))))))))
  (.and
    -- open_base
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3))
        (.all (.imp (.mem 0 1)
          (.ex (.and (.mem 0 (w + 5))
            (.ex (.and (baseTripleF 2 1 0 (B + 6)) (.subset 0 3)))))))))))))
  (.and
    -- closed_base
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w + 2))
      (.all (.imp (baseTripleF 2 1 0 (B + 3))
        (.all (.imp (.mem 0 (w2 + 4))
          (.imp (.not (.mem 0 1))
            (.ex (.and (.mem 0 (w + 5))
              (.ex (.and (baseTripleF 2 1 0 (B + 6)) (disjointF 0 3))))))))))))))
    -- separates
    (.all (.imp (.mem 0 (w2 + 1)) (.all (.imp (.mem 0 (w2 + 2))
      (.imp (.not (.eq 1 0))
        (.ex (.and (.mem 0 (w + 3))
          (.ex (.and (baseTripleF 3 1 0 (B + 4)) (.not (.mem 2 0)))))))))))))))

private theorem realize_isFirstCountableBaseF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w2 w B : ℕ}
    (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega) :
    Realize M (isFirstCountableBaseF w2 w B) ρ ↔
      IsFirstCountableOmegaTwoBaseIn M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hApp : ∀ {f : ZFSet.{u}}, ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) f →
      ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair α n) (apply f (ZFSet.pair α n)) ∈ f ∧
        apply f (ZFSet.pair α n) ∈ M ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ f ↔ U = apply f (ZFSet.pair α n) := by
    intro f hf α hα n hn
    have hp : ZFSet.pair α n ∈ dom f := by
      rw [dom_eq_of_isFunc hf]; exact ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hf) hp
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hf.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hf).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [isFirstCountableBaseF, IsFirstCountableOmegaTwoBaseIn, realize_and,
    realize_isBaseFuncF hρ w2 w B, hw2, hw]
  refine and_congr_right fun hFunc => ?_
  have hAppB := hApp hFunc
  rw [realize_and, realize_and, realize_and, realize_and]
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))
  · rw [realize_all]; constructor
    · intro h α hα n hn
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp,
        realize_baseTripleF (envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))),
        realize_mem] at h3
      exact h3 (by simpa only [envCons_zero, envCons_succ] using hMem)
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      rw [realize_imp,
        realize_baseTripleF (envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))),
        realize_mem]
      intro hTrip
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip ⊢
      rw [((hAppB α hα n hn).2.2 U).mp hTrip]; exact h α hα n hn
  · rw [realize_all]; constructor
    · intro h α hα n hn
      have hsn := zfSucc_mem_omega hn
      obtain ⟨hMem1, hU1M, _⟩ := hAppB α hα n hn
      obtain ⟨hMem2, hU2M, _⟩ := hAppB α hα (zfSucc n) hsn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hsnM := hT TransitiveModel.omega_mem hsn
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) (zfSucc n) hsnM
      have hρ3 := envCons_mem_M hsnM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_isZfSuccF hρ3, realize_all] at h3
      have h4 := h3 rfl _ hU1M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU1M hρ3), realize_all] at h4
      have h5 := h4 (by simpa only [envCons_zero, envCons_succ] using hMem1) _ hU2M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU2M (envCons_mem_M hU1M hρ3)),
        realize_subset hT (by simpa using hU2M)] at h5
      exact h5 (by simpa only [envCons_zero, envCons_succ] using hMem2)
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn sn hsnM
      have hρ3 := envCons_mem_M hsnM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_isZfSuccF hρ3, realize_all]; intro hsnEq U1 hU1M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU1M hρ3), realize_all]; intro hT1 U2 hU2M
      rw [realize_imp, realize_baseTripleF (envCons_mem_M hU2M (envCons_mem_M hU1M hρ3)),
        realize_subset hT (by simpa using hU2M)]
      intro hT2
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hsnEq hT1 hT2 ⊢
      rw [((hAppB α hα n hn).2.2 U1).mp hT1,
        ((hAppB α hα (zfSucc n) (zfSucc_mem_omega hn)).2.2 U2).mp (hsnEq ▸ hT2)]
      exact h α hα n hn
  · rw [realize_all]; constructor
    · intro h α hα n hn β hβU
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hβ2 : β ∈ aleph2In M :=
        ((TransitiveModel.mem_powersetIn aleph2In_mem).mp
          (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2).2 hβU
      have hβM := hT aleph2In_mem hβ2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp, realize_baseTripleF hρ3, realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hMem) β hβM
      rw [realize_imp, realize_mem, realize_ex] at h4
      obtain ⟨m, hmM, h5⟩ := h4 hβU
      rw [realize_and, realize_mem, realize_ex] at h5
      obtain ⟨hmW, V, hVM, h6⟩ := h5
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_subset hT (by simpa using hVM)] at h6
      simp only [envCons_zero, envCons_succ, hw] at hmW h6
      exact ⟨m, hmW, ((hAppB β hβ2 m hmW).2.2 V).mp h6.1 ▸ h6.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_baseTripleF hρ3, realize_all]; intro hTrip β hβM
      rw [realize_imp, realize_mem, realize_ex]; intro hβU
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip hβU
      have hUEq := ((hAppB α hα n hn).2.2 U).mp hTrip
      subst hUEq
      obtain ⟨m, hmW, hSub⟩ := h α hα n hn β hβU
      have hβ2 : β ∈ aleph2In M :=
        ((TransitiveModel.mem_powersetIn aleph2In_mem).mp
          (ZFSet.pair_mem_prod.mp (hFunc.1 hTrip)).2).2 hβU
      obtain ⟨hVMem, hVM, _⟩ := hAppB β hβ2 m hmW
      have hmM := hT TransitiveModel.omega_mem hmW
      refine ⟨m, hmM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hmW,
        apply (ρ B) (ZFSet.pair β m), hVM, ?_⟩
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_subset hT (by simpa using hVM)]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hVMem, hSub⟩
  · rw [realize_all]; constructor
    · intro h α hα n hn β hβ2 hβNot
      obtain ⟨hMem, hUM, _⟩ := hAppB α hα n hn
      have hαM := hT aleph2In_mem hα; have hnM := hT TransitiveModel.omega_mem hn
      have hβM := hT aleph2In_mem hβ2
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) n hnM
      rw [realize_imp, realize_mem, realize_all] at h2
      have h3 := h2 (by simpa only [envCons_zero, envCons_succ, hw] using hn) _ hUM
      rw [realize_imp, realize_baseTripleF hρ3, realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hMem) β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_mem, realize_ex] at h4
      obtain ⟨m, hmM, h5⟩ := h4 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ2) hβNot
      rw [realize_and, realize_mem, realize_ex] at h5
      obtain ⟨hmW, V, hVM, h6⟩ := h5
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_disjointF hρ6] at h6
      simp only [envCons_zero, envCons_succ, hw] at hmW h6
      exact ⟨m, hmW, ((hAppB β hβ2 m hmW).2.2 V).mp h6.1 ▸ h6.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα n hnM
      rw [realize_imp, realize_mem, realize_all]; intro hn U hUM
      have hρ3 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM hρ))
      rw [realize_imp, realize_baseTripleF hρ3, realize_all]; intro hTrip β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_mem, realize_ex]
      intro hβ2 hβNot
      simp only [envCons_zero, envCons_succ, hw2, hw] at hα hn hTrip hβ2 hβNot
      have hUEq := ((hAppB α hα n hn).2.2 U).mp hTrip
      subst hUEq
      obtain ⟨m, hmW, hDisj⟩ := h α hα n hn β hβ2 hβNot
      obtain ⟨hVMem, hVM, _⟩ := hAppB β hβ2 m hmW
      have hmM := hT TransitiveModel.omega_mem hmW
      refine ⟨m, hmM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hmW,
        apply (ρ B) (ZFSet.pair β m), hVM, ?_⟩
      have hρ6 := envCons_mem_M hVM (envCons_mem_M hmM (envCons_mem_M hβM hρ3))
      rw [realize_and, realize_baseTripleF hρ6, realize_disjointF hρ6]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hVMem, hDisj⟩
  · rw [realize_all]; constructor
    · intro h α hα β hβ hne
      have hαM := hT aleph2In_mem hα; have hβM := hT aleph2In_mem hβ
      have h1 := h α hαM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα) β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_ex] at h2
      obtain ⟨n, hnM, h3⟩ := h2 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ) hne
      rw [realize_and, realize_mem, realize_ex] at h3
      obtain ⟨hnW, U, hUM, h4⟩ := h3
      have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hβM (envCons_mem_M hαM hρ)))
      rw [realize_and, realize_baseTripleF hρ4, realize_not, realize_mem] at h4
      simp only [envCons_zero, envCons_succ, hw] at hnW h4
      exact ⟨n, hnW, ((hAppB α hα n hnW).2.2 U).mp h4.1 ▸ h4.2⟩
    · intro h α hαM; rw [realize_imp, realize_mem, realize_all]; intro hα β hβM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_ex]
      intro hβ hne
      simp only [envCons_zero, envCons_succ, hw2] at hα hβ hne
      obtain ⟨n, hnW, hNot⟩ := h α hα β hβ hne
      obtain ⟨hUMem, hUM, _⟩ := hAppB α hα n hnW
      have hnM := hT TransitiveModel.omega_mem hnW
      refine ⟨n, hnM, ?_⟩
      rw [realize_and, realize_mem, realize_ex]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW,
        apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
      have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hβM (envCons_mem_M hαM hρ)))
      rw [realize_and, realize_baseTripleF hρ4, realize_not, realize_mem]
      exact ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, hNot⟩

/-- Formula asserting `HasBasicCellularityAleph1In M (ρ B)`. -/
def hasBasicCellularityF (w1 w2 w B : ℕ) : ZFFormula :=
  .all (.imp
    (.all (.imp (.mem 0 1)
      (.ex (.ex (.and (.mem 1 (w2 + 4)) (.and (.mem 0 (w + 4)) (.isPair 1 0 2)))))))
    (.imp
      (.all (.imp (.mem 0 1) (.all (.imp (.mem 0 2) (.imp (.not (.eq 1 0))
        (.all (.imp (pairMemF 2 0 (B + 4))
          (.all (.imp (pairMemF 2 0 (B + 5)) (disjointF 1 0))))))))))
      (hasInjectionF 0 (w1 + 1))))

private theorem realize_hasBasicCellularityF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w1 w2 w B : ℕ}
    (hw1 : ρ w1 = aleph1In M) (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasBasicCellularityF w1 w2 w B) ρ ↔
      HasBasicCellularityAleph1In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hApp : ∀ {p : ZFSet.{u}}, p ∈ ZFSet.prod (aleph2In M) ZFSet.omega →
      ZFSet.pair p (apply (ρ B) p) ∈ ρ B ∧ apply (ρ B) p ∈ M ∧
      ∀ U, ZFSet.pair p U ∈ ρ B ↔ U = apply (ρ B) p := by
    intro p hp
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 p U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasBasicCellularityF, HasBasicCellularityAleph1In, realize_all]
  refine forall_congr' fun A => forall_congr' fun hAM => ?_
  rw [realize_imp, realize_imp,
    realize_hasInjectionF hT (by simpa using hAM) (by simpa using hρ w1)]
  simp only [envCons_zero, envCons_succ, hw1]
  have hSubIff : Realize M (.all (.imp (.mem 0 1)
      (.ex (.ex (.and (.mem 1 (w2 + 4)) (.and (.mem 0 (w + 4)) (.isPair 1 0 2)))))))
      (envCons A ρ) ↔ A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega := by
    rw [realize_all]; constructor
    · intro h z hz
      have hzM := hT hAM hz
      have h1 := h z hzM; rw [realize_imp, realize_mem, realize_ex] at h1
      obtain ⟨α, hαM, h2⟩ := h1 hz
      obtain ⟨n, hnM, h3⟩ := (realize_ex _ _ _).mp h2
      rw [realize_and, realize_mem, realize_and, realize_mem,
        realize_isPair hT (by simpa using hzM)] at h3
      simp only [envCons_zero, envCons_succ, hw2, hw] at h3
      exact h3.2.2 ▸ ZFSet.pair_mem_prod.mpr ⟨h3.1, h3.2.1⟩
    · intro h z hzM
      rw [realize_imp, realize_mem, realize_ex]; intro hz
      obtain ⟨α, hα2, n, hnw, rfl⟩ := ZFSet.mem_prod.mp (h hz)
      refine ⟨α, hT aleph2In_mem hα2, ?_⟩
      rw [realize_ex]; refine ⟨n, hT TransitiveModel.omega_mem hnw, ?_⟩
      rw [realize_and, realize_mem, realize_and, realize_mem,
        realize_isPair hT (by simpa using hzM)]
      refine ⟨by simpa only [envCons_zero, envCons_succ, hw2] using hα2,
        by simpa only [envCons_zero, envCons_succ, hw] using hnw, rfl⟩
  have hDisjIff : A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega →
      (Realize M (.all (.imp (.mem 0 1) (.all (.imp (.mem 0 2) (.imp (.not (.eq 1 0))
        (.all (.imp (pairMemF 2 0 (B + 4))
          (.all (.imp (pairMemF 2 0 (B + 5)) (disjointF 1 0)))))))))) (envCons A ρ) ↔
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply (ρ B) p ∩ apply (ρ B) q = ∅)) := by
    intro hASub
    rw [realize_all]; constructor
    · intro h p hpA q hqA hne
      obtain ⟨hUp, hUpM, _⟩ := hApp (hASub hpA)
      obtain ⟨hVq, hVqM, _⟩ := hApp (hASub hqA)
      have hpM := hT hAM hpA; have hqM := hT hAM hqA
      have h1 := h p hpM; rw [realize_imp, realize_mem, realize_all] at h1
      have h2 := h1 hpA q hqM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_all] at h2
      have h3 := h2 hqA hne _ hUpM
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_all] at h3
      have h4 := h3 (by simpa only [envCons_zero, envCons_succ] using hUp) _ hVqM
      have hρ5 := envCons_mem_M hVqM (envCons_mem_M hUpM
        (envCons_mem_M hqM (envCons_mem_M hpM (envCons_mem_M hAM hρ))))
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_disjointF hρ5] at h4
      exact h4 (by simpa only [envCons_zero, envCons_succ] using hVq)
    · intro h p hpM; rw [realize_imp, realize_mem, realize_all]; intro hpA q hqM
      rw [realize_imp, realize_mem, realize_imp, realize_not, realize_eq, realize_all]
      intro hqA hne U hUM
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_all]
      intro hUT V hVM
      have hρ5 := envCons_mem_M hVM (envCons_mem_M hUM
        (envCons_mem_M hqM (envCons_mem_M hpM (envCons_mem_M hAM hρ))))
      rw [realize_imp, realize_pairMemF (M := M) (by simpa using hρ B), realize_disjointF hρ5]
      intro hVT
      simp only [envCons_zero, envCons_succ] at hne hUT hVT ⊢
      rw [((hApp (hASub hpA)).2.2 U).mp hUT, ((hApp (hASub hqA)).2.2 V).mp hVT]
      exact h p hpA q hqA hne
  exact ⟨fun h hASub hD => h (hSubIff.mpr hASub) ((hDisjIff hASub).mpr hD),
    fun h hSubR hDR => h (hSubIff.mp hSubR) ((hDisjIff (hSubIff.mp hSubR)).mp hDR)⟩

/-- Formula asserting `HasBasicLindelofAleph1In M (ρ B)`. -/
def hasBasicLindelofF (w1 w2 w B : ℕ) : ZFFormula :=
  .all (.imp (isFunc (w2 + 1) (w + 1) 0)
    (.ex (.and (.subset 0 (w2 + 2))
      (.and (hasInjectionF 0 (w1 + 2))
        (.all (.imp (.mem 0 (w2 + 3))
          (.ex (.and (.mem 0 2)
            (.ex (.and (.mem 0 (w + 5))
              (.and (pairMemF 1 0 4)
                (.ex (.and (baseTripleF 2 1 0 (B + 6)) (.mem 3 0))))))))))))))

private theorem realize_hasBasicLindelofF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w1 w2 w B : ℕ}
    (hw1 : ρ w1 = aleph1In M) (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasBasicLindelofF w1 w2 w B) ρ ↔
      HasBasicLindelofAleph1In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hAppB : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (apply (ρ B) (ZFSet.pair α n)) ∈ ρ B ∧
      apply (ρ B) (ZFSet.pair α n) ∈ M ∧
      ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ ρ B ↔ U = apply (ρ B) (ZFSet.pair α n) := by
    intro α hα n hn
    have hp := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasBasicLindelofF, HasBasicLindelofAleph1In, realize_all]
  constructor
  · intro h f hfFuns
    obtain ⟨hfM, hfFunc⟩ :=
      (TransitiveModel.mem_funsIn (aleph2In_mem (M := M)) TransitiveModel.omega_mem).mp hfFuns
    have h1 := h f hfM
    rw [realize_imp, realize_isFunc hT (by simpa using hρ w2) (by simpa using hρ w)
      (by simpa using hfM), realize_ex] at h1
    obtain ⟨S, hSM, h2⟩ := h1 (by simpa only [envCons_zero, envCons_succ, hw2, hw] using hfFunc)
    rw [realize_and, realize_subset hT (by simpa using hSM), realize_and,
      realize_hasInjectionF hT (by simpa using hSM) (by simpa using hρ w1), realize_all] at h2
    obtain ⟨hSSub, hSInj, hSCov⟩ := h2
    simp only [envCons_zero, envCons_succ, hw1, hw2] at hSSub hSInj
    refine ⟨S, hSM, hSSub, hSInj, fun β hβ2 => ?_⟩
    have hβM := hT aleph2In_mem hβ2
    have h3 := hSCov β hβM; rw [realize_imp, realize_mem, realize_ex] at h3
    obtain ⟨α, hαM, h4⟩ := h3 (by simpa only [envCons_zero, envCons_succ, hw2] using hβ2)
    rw [realize_and, realize_mem, realize_ex] at h4
    obtain ⟨hαS, n, hnM, h5⟩ := h4
    rw [realize_and, realize_mem, realize_and,
      realize_pairMemF (M := M) (by simpa using hfM), realize_ex] at h5
    obtain ⟨hnW, hPair, U, hUM, h6⟩ := h5
    have hρ6 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM
      (envCons_mem_M hβM (envCons_mem_M hSM (envCons_mem_M hfM hρ)))))
    rw [realize_and, realize_baseTripleF hρ6, realize_mem] at h6
    simp only [envCons_zero, envCons_succ, hw] at hnW hPair h6
    have hnEq : n = apply f α := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hPair).symm
    have hUEq : U = apply (ρ B) (ZFSet.pair α n) := ((hAppB α (hSSub hαS) n hnW).2.2 U).mp h6.1
    exact ⟨α, hαS, by rw [← hnEq, ← hUEq]; exact h6.2⟩
  · intro h f hfM
    rw [realize_imp, realize_isFunc hT (by simpa using hρ w2) (by simpa using hρ w)
      (by simpa using hfM), realize_ex]
    intro hfR
    simp only [envCons_zero, envCons_succ, hw2, hw] at hfR
    have hfFuns : f ∈ TransitiveModel.funsIn M (aleph2In M) ZFSet.omega :=
      (TransitiveModel.mem_funsIn aleph2In_mem TransitiveModel.omega_mem).mpr ⟨hfM, hfR⟩
    obtain ⟨S, hSM, hSSub, hSInj, hSCov⟩ := h f hfFuns
    refine ⟨S, hSM, ?_⟩
    rw [realize_and, realize_subset hT (by simpa using hSM), realize_and,
      realize_hasInjectionF hT (by simpa using hSM) (by simpa using hρ w1), realize_all]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw2] using hSSub,
      by simpa only [envCons_zero, envCons_succ, hw1] using hSInj, fun β hβM => ?_⟩
    rw [realize_imp, realize_mem, realize_ex]; intro hβ2
    simp only [envCons_zero, envCons_succ, hw2] at hβ2
    obtain ⟨α, hαS, hβB⟩ := hSCov β hβ2
    have hα2 := hSSub hαS; have hαM := hT aleph2In_mem hα2
    let n := apply f α
    have hnW : n ∈ ZFSet.omega := apply_mem_codomain hfR hα2
    have hnM := hT TransitiveModel.omega_mem hnW
    obtain ⟨hUMem, hUM, _⟩ := hAppB α hα2 n hnW
    refine ⟨α, hαM, ?_⟩
    rw [realize_and, realize_mem, realize_ex]
    refine ⟨hαS, n, hnM, ?_⟩
    rw [realize_and, realize_mem, realize_and,
      realize_pairMemF (M := M) (by simpa using hfM), realize_ex]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW, by
        simpa only [envCons_zero, envCons_succ] using
          pair_apply_mem (isFunction_of_isFunc hfR) (dom_eq_of_isFunc hfR ▸ hα2),
      apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
    have hρ6 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM
      (envCons_mem_M hβM (envCons_mem_M hSM (envCons_mem_M hfM hρ)))))
    rw [realize_and, realize_baseTripleF hρ6, realize_mem]
    exact ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, hβB⟩

/-- Formula asserting `HasClosedDiscreteAleph2In M (ρ B)`. -/
def hasClosedDiscreteF (w2 w B : ℕ) : ZFFormula :=
  .ex (.and (.subset 0 (w2 + 1))
    (.and (hasInjectionF (w2 + 1) 0)
      (.all (.imp (.mem 0 (w2 + 2))
        (.ex (.and (.mem 0 (w + 3))
          (.ex (.and (baseTripleF 2 1 0 (B + 4))
            (.all (.imp (.mem 0 4) (.imp (.mem 0 1) (.eq 0 3))))))))))))

private theorem realize_hasClosedDiscreteF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ n, ρ n ∈ M) {w2 w B : ℕ}
    (hw2 : ρ w2 = aleph2In M) (hw : ρ w = ZFSet.omega)
    (hFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
      (TransitiveModel.powersetIn M (aleph2In M)) (ρ B)) :
    Realize M (hasClosedDiscreteF w2 w B) ρ ↔
      HasClosedDiscreteAleph2In M (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hAppB : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (apply (ρ B) (ZFSet.pair α n)) ∈ ρ B ∧
      apply (ρ B) (ZFSet.pair α n) ∈ M ∧
      ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ ρ B ↔ U = apply (ρ B) (ZFSet.pair α n) := by
    intro α hα n hn
    have hp := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) (dom_eq_of_isFunc hFunc ▸ hp)
    have hUM := (TransitiveModel.mem_powersetIn (aleph2In_mem (M := M))).mp
      (ZFSet.pair_mem_prod.mp (hFunc.1 hMem)).2
    exact ⟨hMem, hUM.1, fun U =>
      ⟨fun h => (isFunction_of_isFunc hFunc).2 _ U _ h hMem, fun h => h ▸ hMem⟩⟩
  rw [hasClosedDiscreteF, HasClosedDiscreteAleph2In, realize_ex]
  refine exists_congr fun E => and_congr_right fun hEM => ?_
  rw [realize_and, realize_subset hT (by simpa using hEM), realize_and,
    realize_hasInjectionF hT (by simpa using hρ w2) (by simpa using hEM), realize_all]
  simp only [envCons_zero, envCons_succ, hw2]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · intro h α hα
    have hαM := hT aleph2In_mem hα
    have h1 := h α hαM; rw [realize_imp, realize_mem, realize_ex] at h1
    obtain ⟨n, hnM, h2⟩ := h1 (by simpa only [envCons_zero, envCons_succ, hw2] using hα)
    rw [realize_and, realize_mem, realize_ex] at h2
    obtain ⟨hnW, U, hUM, h3⟩ := h2
    have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM (envCons_mem_M hEM hρ)))
    rw [realize_and, realize_baseTripleF hρ4, realize_all] at h3
    simp only [envCons_zero, envCons_succ, hw] at hnW h3
    have hUEq := ((hAppB α hα n hnW).2.2 U).mp h3.1
    refine ⟨n, hnW, fun β hβE hβU => ?_⟩
    have h4 := h3.2 β (hT hEM hβE)
    rw [realize_imp, realize_mem, realize_imp, realize_mem, realize_eq] at h4
    exact h4 hβE (hUEq.symm ▸ hβU)
  · intro h α hαM
    rw [realize_imp, realize_mem, realize_ex]; intro hα
    simp only [envCons_zero, envCons_succ, hw2] at hα
    obtain ⟨n, hnW, hDisc⟩ := h α hα
    obtain ⟨hUMem, hUM, _⟩ := hAppB α hα n hnW
    have hnM := hT TransitiveModel.omega_mem hnW
    refine ⟨n, hnM, ?_⟩
    rw [realize_and, realize_mem, realize_ex]
    refine ⟨by simpa only [envCons_zero, envCons_succ, hw] using hnW,
      apply (ρ B) (ZFSet.pair α n), hUM, ?_⟩
    have hρ4 := envCons_mem_M hUM (envCons_mem_M hnM (envCons_mem_M hαM (envCons_mem_M hEM hρ)))
    rw [realize_and, realize_baseTripleF hρ4, realize_all]
    refine ⟨by simpa only [envCons_zero, envCons_succ] using hUMem, fun β _ => ?_⟩
    rw [realize_imp, realize_mem, realize_imp, realize_mem, realize_eq]
    exact fun hβE hβU => hDisc β hβE hβU

/-- Closed first-order sentence asserting `ExistsBucketD1WitnessIn M`: there exists a
first-countable clopen base on `ω₂` with cellularity `≤ ℵ₁` and Lindelöf degree `≤ ℵ₁`. -/
def existsBucketD1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isFirstCountableBaseF 1 3 0)
          (.and (hasBasicCellularityF 2 1 3 0)
            (hasBasicLindelofF 2 1 3 0)))))))))

/-- Closed first-order sentence asserting `ExistsBucketD2WitnessIn M`: there exists a
first-countable clopen base on `ω₂` with cellularity `≤ ℵ₁` and a closed discrete subset of size
`ℵ₂`. -/
def existsBucketD2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isFirstCountableBaseF 1 3 0)
          (.and (hasBasicCellularityF 2 1 3 0)
            (hasClosedDiscreteF 1 3 0)))))))))

theorem isSentence_existsBucketD1Sentence : existsBucketD1Sentence.IsSentence := rfl

theorem isSentence_existsBucketD2Sentence : existsBucketD2Sentence.IsSentence := rfl

theorem satisfies_existsBucketD1Sentence_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Satisfies M existsBucketD1Sentence ↔ ExistsBucketD1WitnessIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  rw [Satisfies, existsBucketD1Sentence, ExistsBucketD1WitnessIn, realize_ex]
  constructor
  · rintro ⟨w, hwM, h1'⟩
    rw [realize_and, realize_isOmega_iff hT hwM, realize_ex] at h1'
    obtain ⟨hwO, w1, hw1M, h2'⟩ := h1'
    rw [realize_and, realize_isCardSuccF_omega (by simpa using hwO) hw1M, realize_ex] at h2'
    obtain ⟨hw1A, w2, hw2M, h3'⟩ := h2'
    rw [realize_and, realize_isCardSuccF_aleph1 (by simpa using hw1A) hw2M, realize_ex] at h3'
    obtain ⟨hw2Eq, B, hBM, h4'⟩ := h3'
    let ρ := envCons B (envCons w2 (envCons w1 (envCons w (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M hw2M (envCons_mem_M hw1M
      (envCons_mem_M hwM (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := by simpa [ρ] using hw1A
    have hρ2 : ρ 1 = aleph2In M := by simpa [ρ] using hw2Eq
    have hρw : ρ 3 = ZFSet.omega := by simpa [ρ] using hwO
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw] at h4'
    obtain ⟨hB, hCell, hLind⟩ := h4'
    rw [realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB.1] at hCell
    rw [realize_hasBasicLindelofF hρ hρ1 hρ2 hρw hB.1] at hLind
    exact ⟨B, hBM, hB, hCell, hLind⟩
  · rintro ⟨B, hBM, hB, hC, hL⟩
    refine ⟨ZFSet.omega, hW, ?_⟩
    rw [realize_and, realize_isOmega_iff hT hW, realize_ex]
    refine ⟨rfl, aleph1In M, h1, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl h1, realize_ex]
    refine ⟨rfl, aleph2In M, h2, ?_⟩
    rw [realize_and, realize_isCardSuccF_aleph1 rfl h2, realize_ex]
    refine ⟨rfl, B, hBM, ?_⟩
    let ρ := envCons B (envCons (aleph2In M) (envCons (aleph1In M)
      (envCons ZFSet.omega (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M h2 (envCons_mem_M h1
      (envCons_mem_M hW (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := rfl
    have hρ2 : ρ 1 = aleph2In M := rfl
    have hρw : ρ 3 = ZFSet.omega := rfl
    have hB0 : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
        (TransitiveModel.powersetIn M (aleph2In M)) (ρ 0) := hB.1
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw (B := 0),
      realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB0,
      realize_hasBasicLindelofF hρ hρ1 hρ2 hρw hB0]
    exact ⟨hB, hC, hL⟩

theorem satisfies_existsBucketD2Sentence_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Satisfies M existsBucketD2Sentence ↔ ExistsBucketD2WitnessIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  rw [Satisfies, existsBucketD2Sentence, ExistsBucketD2WitnessIn, realize_ex]
  constructor
  · rintro ⟨w, hwM, h1'⟩
    rw [realize_and, realize_isOmega_iff hT hwM, realize_ex] at h1'
    obtain ⟨hwO, w1, hw1M, h2'⟩ := h1'
    rw [realize_and, realize_isCardSuccF_omega (by simpa using hwO) hw1M, realize_ex] at h2'
    obtain ⟨hw1A, w2, hw2M, h3'⟩ := h2'
    rw [realize_and, realize_isCardSuccF_aleph1 (by simpa using hw1A) hw2M, realize_ex] at h3'
    obtain ⟨hw2Eq, B, hBM, h4'⟩ := h3'
    let ρ := envCons B (envCons w2 (envCons w1 (envCons w (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M hw2M (envCons_mem_M hw1M
      (envCons_mem_M hwM (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := by simpa [ρ] using hw1A
    have hρ2 : ρ 1 = aleph2In M := by simpa [ρ] using hw2Eq
    have hρw : ρ 3 = ZFSet.omega := by simpa [ρ] using hwO
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw] at h4'
    obtain ⟨hB, hCell, hDisc⟩ := h4'
    rw [realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB.1] at hCell
    rw [realize_hasClosedDiscreteF hρ hρ2 hρw hB.1] at hDisc
    exact ⟨B, hBM, hB, hCell, hDisc⟩
  · rintro ⟨B, hBM, hB, hC, hD⟩
    refine ⟨ZFSet.omega, hW, ?_⟩
    rw [realize_and, realize_isOmega_iff hT hW, realize_ex]
    refine ⟨rfl, aleph1In M, h1, ?_⟩
    rw [realize_and, realize_isCardSuccF_omega rfl h1, realize_ex]
    refine ⟨rfl, aleph2In M, h2, ?_⟩
    rw [realize_and, realize_isCardSuccF_aleph1 rfl h2, realize_ex]
    refine ⟨rfl, B, hBM, ?_⟩
    let ρ := envCons B (envCons (aleph2In M) (envCons (aleph1In M)
      (envCons ZFSet.omega (fun _ => (∅ : ZFSet.{u})))))
    have hρ : ∀ n, ρ n ∈ M := envCons_mem_M hBM (envCons_mem_M h2 (envCons_mem_M h1
      (envCons_mem_M hW (fun _ => h0M))))
    have hρ1 : ρ 2 = aleph1In M := rfl
    have hρ2 : ρ 1 = aleph2In M := rfl
    have hρw : ρ 3 = ZFSet.omega := rfl
    have hB0 : ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
        (TransitiveModel.powersetIn M (aleph2In M)) (ρ 0) := hB.1
    rw [realize_and, realize_and, realize_isFirstCountableBaseF hρ hρ2 hρw (B := 0),
      realize_hasBasicCellularityF hρ hρ1 hρ2 hρw hB0,
      realize_hasClosedDiscreteF hρ hρ2 hρw hB0]
    exact ⟨hB, hC, hD⟩

end InternalPredicates

/-! ## Part 2: `GCH` Preservation for Small Countably Closed `ℵ₂`-cc Forcing -/

section GchPreservation

/-- Helper: in any transitive model `M`, every subset `S ⊆ poset.P` contains a maximal antichain
`A ⊆ S` (by transfinite recursion along a well-ordering of `S`). -/
lemma exists_maximal_antichain_in_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ poset.P) :
    ∃ A ∈ M, A ⊆ S ∧ poset.IsAntichain A ∧
      ∀ p ∈ S, ∃ q ∈ A, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hSM
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  let two := zfNat.{u} 2
  have h2M : two ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  -- `f : θ → 2`: `f(ξ) = 1` iff `W(ξ)` is incompatible with all `W(η)` for `η < ξ` with `f(η) = 1`.
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ r y =>
    (y = zfNat.{u} 1 ∧ ∀ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r →
      ∀ p ∈ S, ZFSet.pair ξ p ∈ W → ∀ q ∈ S, ZFSet.pair η q ∈ W →
        ∀ t ∈ poset.P, poset.Le t p → ¬ poset.Le t q) ∨
    (y = ∅ ∧ ∃ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r ∧
      ∃ p ∈ S, ZFSet.pair ξ p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
        ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q)
  have hStepDef : Definable3 M Step := by
    have hOneM : zfNat.{u} 1 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 1)
    have hIncomp : Delta0Pred M (fun ρ =>
        ∀ η ∈ ρ 0, ZFSet.pair η (zfNat.{u} 1) ∈ ρ 1 →
          ∀ p ∈ S, ZFSet.pair (ρ 0) p ∈ W → ∀ q ∈ S, ZFSet.pair η q ∈ W →
            ∀ t ∈ poset.P, poset.Le t p → ¬ poset.Le t q) :=
      (Delta0Pred.ball hT 0
        (((Delta0Pred.pair_mem hT hNe 1 0 3).spec hOneM).reindex
          (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)
          |>.imp (Delta0Pred.ball_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).imp
              (Delta0Pred.ball_const hT hSM
                ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).imp
                  (Delta0Pred.ball_const hT poset.P_mem
                    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 2).imp
                      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).not)))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hEq1 : Delta0Pred M (fun ρ => ρ 2 = zfNat.{u} 1) :=
      ((Delta0Pred.eq hNe 3 0).spec hOneM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hEq0 : Delta0Pred M (fun ρ => ρ 2 = ∅) :=
      ((Delta0Pred.eq hNe 3 0).spec h0M).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hCompat : Delta0Pred M (fun ρ =>
        ∃ η ∈ ρ 0, ZFSet.pair η (zfNat.{u} 1) ∈ ρ 1 ∧
          ∃ p ∈ S, ZFSet.pair (ρ 0) p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
            ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q) :=
      (Delta0Pred.bex hT 0
        ((((Delta0Pred.pair_mem hT hNe 1 0 3).spec hOneM).reindex
          (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
          (Delta0Pred.bex_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).and
              (Delta0Pred.bex_const hT hSM
                ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).and
                  (Delta0Pred.bex_const hT poset.P_mem
                    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 2).and
                      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact ((hEq1.and hIncomp).or (hEq0.and hCompat)).toDefinable
  have hStepEx : ∀ ξ ∈ θ, ∀ r ∈ M, ZFSet.IsFunc ξ two r →
      (∀ η ∈ ξ, Step η (restrict r η) (apply r η)) → ∃ y ∈ two, Step ξ r y := by
    intro ξ hξ r _ _ _
    by_cases hC : ∃ η ∈ ξ, ZFSet.pair η (zfNat.{u} 1) ∈ r ∧
        ∃ p ∈ S, ZFSet.pair ξ p ∈ W ∧ ∃ q ∈ S, ZFSet.pair η q ∈ W ∧
          ∃ t ∈ poset.P, poset.Le t p ∧ poset.Le t q
    · exact ⟨∅, mem_zfNat_two_iff.mpr (Or.inl rfl), Or.inr ⟨rfl, hC⟩⟩
    · push Not at hC
      exact ⟨zfNat.{u} 1, mem_zfNat_two_iff.mpr (Or.inr rfl), Or.inl ⟨rfl, hC⟩⟩
  obtain ⟨f, hfFuns, hfStep⟩ :=
    exists_ord_seq_of_step hθM hθOrd h2M (mem_zfNat_two_iff.mpr (Or.inl rfl)) hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM h2M).mp hfFuns
  let A := ZFSet.sep (fun p => ∃ ξ ∈ θ, ZFSet.pair ξ p ∈ W ∧ ZFSet.pair ξ (zfNat.{u} 1) ∈ f) S
  have hAM : A ∈ M := by
    have hOneM : zfNat.{u} 1 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 1)
    have hD : Definable1 M (fun p =>
        ∃ ξ ∈ θ, ZFSet.pair ξ p ∈ W ∧ ZFSet.pair ξ (zfNat.{u} 1) ∈ f) :=
      (Delta0Pred.bex_const hT hθM
        ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
          (((Delta0Pred.pair_mem_const hT hNe hfM 1 0).spec hOneM).reindex
            (fun | 0 => 0 | n => n)))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hSM
  have hPairF : ∀ ξ ∈ θ, ZFSet.pair ξ (apply f ξ) ∈ f := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hξ)
  have hPairW : ∀ ξ ∈ θ, ZFSet.pair ξ (apply W ξ) ∈ W := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξ)
  have hNot01 : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := fun h => by
    have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_singleton.mpr rfl
    rw [← h] at h0; exact ZFSet.notMem_empty ∅ h0
  refine ⟨A, hAM, ZFSet.sep_subset, ⟨fun p hp => hSSub (ZFSet.sep_subset hp), ?_⟩, ?_⟩
  · intro p hp q hq hpq ⟨t, htP, htp, htq⟩
    obtain ⟨hpS, ξp, hξpθ, hξpW, hξp1⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hqS, ξq, hξqθ, hξqW, hξq1⟩ := ZFSet.mem_sep.mp hq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξpθ) (hθOrd.mem hξqθ) with
      hlt | rfl | hgt
    · rcases hfStep ξq hξqθ with ⟨_, hInc⟩ | ⟨h0, _⟩
      · exact hInc ξp hlt (pair_mem_restrict.mpr ⟨hξp1, hlt⟩) q hqS hξqW p hpS hξpW t htP htq htp
      · exact hNot01 (h0.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξq1))
    · exact hpq ((isFunction_of_isFunc hWFunc).2 ξp p q hξpW hξqW)
    · rcases hfStep ξp hξpθ with ⟨_, hInc⟩ | ⟨h0, _⟩
      · exact hInc ξq hgt (pair_mem_restrict.mpr ⟨hξq1, hgt⟩) p hpS hξpW q hqS hξqW t htP htp htq
      · exact hNot01 (h0.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξp1))
  · intro p hpS
    obtain ⟨ξ, hξθ, hξW⟩ := hWSurj p hpS
    rcases hfStep ξ hξθ with ⟨h1, _⟩ | ⟨_, η, hηξ, hη1, p', _, hξW', q, hqS, hηW, t, htP, htp', htq⟩
    · refine ⟨p, ZFSet.mem_sep.mpr ⟨hpS, ξ, hξθ, hξW, h1 ▸ hPairF ξ hξθ⟩,
        p, hSSub hpS, poset.le_refl p (hSSub hpS), poset.le_refl p (hSSub hpS)⟩
    · have hpEq : p' = p := (isFunction_of_isFunc hWFunc).2 ξ p' p hξW' hξW
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqS, η, hθOrd.isTransitive _ hξθ hηξ, hηW,
        (mem_restrict.mp hη1).1⟩, t, htP, hpEq ▸ htp', htq⟩

/-- Helper: under `GCHIn M`, `funsIn M (ω₁ × ω₁) PPlus` injects into `ω₂^M` whenever `PPlus`
injects into `ω₂^M`. -/
private lemma hasInjectionIn_funsIn_w1w1_aleph2 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAInj2 : HasInjectionIn M A (aleph2In M)) :
    HasInjectionIn M
      (TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) A) (aleph2In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let W11 := ZFSet.prod (aleph1In M) (aleph1In M)
  have hW11M : W11 ∈ M := TransitiveModel.prod_mem h1M h1M
  have hCodesM : TransitiveModel.funsIn M W11 A ∈ M := TransitiveModel.funsIn_mem hW11M hAM
  have hFW11M := TransitiveModel.funsIn_mem hW11M h2M
  have hF1M := TransitiveModel.funsIn_mem h1M h2M
  have hW11Inj1 : HasInjectionIn M W11 (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M (isCardinalIn_aleph1In (M := M))
      (omega_subset_alephNatIn (M := M) 1)
  have h1Reg : IsRegularCardinalIn M (aleph1In M) :=
    (isRegularCardinalIn_cardSuccIn (M := M) TransitiveModel.omega_mem
      (isCardinalIn_alephNatIn 0) (fun _ h => h)).1
  have hF12 : HasInjectionIn M
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_funsIn_cardSucc hGCH h1M h1Reg.1 (omega_subset_alephNatIn (M := M) 1)
  have hStep1 : HasInjectionIn M (TransitiveModel.funsIn M W11 A)
      (TransitiveModel.funsIn M W11 (aleph2In M)) :=
    hasInjectionIn_funsIn_right hW11M hAM h2M hAInj2
  obtain ⟨e, heM, heInj⟩ := hW11Inj1
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M :=
    omega_subset_alephNatIn (M := M) 2 ZFSet.omega_zero
  let Φ := ZFSet.sep (fun pr =>
      ∃ g ∈ TransitiveModel.funsIn M W11 (aleph2In M),
      ∃ h ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
        pr = ZFSet.pair g h ∧
        (∀ x ∈ W11, ∀ ξ ∈ aleph1In M, ZFSet.pair x ξ ∈ e →
          ∀ y ∈ aleph2In M, ZFSet.pair x y ∈ g ↔ ZFSet.pair ξ y ∈ h) ∧
        (∀ ξ ∈ aleph1In M, (∀ x ∈ W11, ZFSet.pair x ξ ∉ e) → ZFSet.pair ξ ∅ ∈ h))
    (ZFSet.prod (TransitiveModel.funsIn M W11 (aleph2In M))
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)))
  have hΦM : Φ ∈ M := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ g ∈ ρ 1, ∃ h ∈ ρ 2, ρ 0 = ZFSet.pair g h ∧
          (∀ x ∈ ρ 3, ∀ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 5 →
            ∀ y ∈ ρ 6, (ZFSet.pair x y ∈ g ↔ ZFSet.pair ξ y ∈ h)) ∧
          (∀ ξ ∈ ρ 4, (∀ x ∈ ρ 3, ZFSet.pair x ξ ∉ ρ 5) → ZFSet.pair ξ (ρ 7) ∈ h)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.ball 10
            ((PureDelta0.pair_mem 2 0 4).iff (PureDelta0.pair_mem 1 0 3)))))).and
         (PureDelta0.ball 6 ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 1 9).not).imp
           (PureDelta0.pair_mem 0 10 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M W11 (aleph2In M),
       TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
       W11, aleph1In M, e, aleph2In M, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFW11M hF1M)
  have hStep2 : HasInjectionIn M
      (TransitiveModel.funsIn M W11 (aleph2In M))
      (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun g hg => ?_⟩, fun g₁ hg₁ g₂ hg₂ h _ h1 h2 => ?_⟩
    · obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg
      let h := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ y ∈ aleph2In M,
          z = ZFSet.pair ξ y ∧
          ((∃ x ∈ W11, ZFSet.pair x ξ ∈ e ∧ ZFSet.pair x y ∈ g) ∨
           ((∀ x ∈ W11, ZFSet.pair x ξ ∉ e) ∧ y = ∅))) (ZFSet.prod (aleph1In M) (aleph2In M))
      have hhM : h ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair ξ y ∧
              ((∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ ZFSet.pair x y ∈ ρ 5) ∨
               ((∀ x ∈ ρ 3, ZFSet.pair x ξ ∉ ρ 4) ∧ y = ρ 6))) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8))).or
             ((PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not).and (PureDelta0.eq 0 8)))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [aleph1In M, aleph2In M, W11, e, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
            · exact h1M
            · exact h2M
            · exact hW11M
            · exact heM
            · exact hgM
            · exact TransitiveModel.empty_mem M)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M h2M)
      have hhFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) h := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        by_cases hex : ∃ x ∈ W11, ZFSet.pair x ξ ∈ e
        · obtain ⟨x, hx, hxe⟩ := hex
          obtain ⟨y, hxy, hyu⟩ := hgFunc.2 x hx
          have hy2 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hxy)).2
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩,
            ξ, hξ, y, hy2, rfl, Or.inl ⟨x, hx, hxe, hxy⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hCase with ⟨x', hx', hx'e, hx'y'⟩ | ⟨hNo, _⟩
          · exact hyu y' (heInj.2 x' hx' x hx ξ hξ hx'e hxe ▸ hx'y')
          · exact (hNo x hx hxe).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
            ξ, hξ, ∅, h02, rfl, Or.inr ⟨hex, rfl⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hCase with ⟨x, hx, hxe, _⟩ | ⟨_, rfl⟩
          · exact (hex x hx hxe).elim
          · rfl
      have hhIn : h ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M) :=
        (TransitiveModel.mem_funsIn h1M h2M).mpr ⟨hhM, hhFunc⟩
      refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hhIn⟩, g, hg, h, hhIn, rfl,
        fun x hx ξ hξ hxe y hy2 => ⟨fun hxy => ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩, ξ, hξ, y, hy2, rfl, Or.inl ⟨x, hx, hxe, hxy⟩⟩,
          fun hξy => by
            obtain ⟨_, _, _, _, _, hEq, hCase⟩ := ZFSet.mem_sep.mp hξy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            rcases hCase with ⟨x', hx', hx'e, hx'y⟩ | ⟨hNo, _⟩
            · exact heInj.2 x' hx' x hx ξ hξ hx'e hxe ▸ hx'y
            · exact (hNo x hx hxe).elim⟩,
        fun ξ hξ hNo => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
          ξ, hξ, ∅, h02, rfl, Or.inr ⟨hNo, rfl⟩⟩⟩, fun h' hh' => ?_⟩
      obtain ⟨_, _, _, _, hh'In, hEq, hA1, hA2⟩ := ZFSet.mem_sep.mp hh'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨_, hh'Func⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hh'In
      ext z; constructor
      · intro hz
        obtain ⟨ξ, hξ, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hh'Func.1 hz)
        by_cases hex : ∃ x ∈ W11, ZFSet.pair x ξ ∈ e
        · obtain ⟨x, hx, hxe⟩ := hex
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy2⟩, ξ, hξ, y, hy2, rfl,
            Or.inl ⟨x, hx, hxe, (hA1 x hx ξ hξ hxe y hy2).mpr hz⟩⟩
        · push Not at hex
          have hy0 := (isFunction_of_isFunc hh'Func).2 ξ y ∅ hz (hA2 ξ hξ hex)
          exact hy0 ▸ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
            ξ, hξ, ∅, h02, rfl, Or.inr ⟨hex, rfl⟩⟩
      · intro hz
        obtain ⟨_, ξ, hξ, y, hy2, rfl, hCase⟩ := ZFSet.mem_sep.mp hz
        rcases hCase with ⟨x, hx, hxe, hxy⟩ | ⟨hNo, rfl⟩
        · exact (hA1 x hx ξ hξ hxe y hy2).mp hxy
        · exact hA2 ξ hξ hNo
    · obtain ⟨_, _, _, _, _, hE1, hA1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hE2, hA2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨_, hg1F⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg₁
      obtain ⟨_, hg2F⟩ := (TransitiveModel.mem_funsIn hW11M h2M).mp hg₂
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hg1F.1 hz)
        obtain ⟨ξ, hxe, _⟩ := heInj.1.2 x hx
        have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
        exact (hA2 x hx ξ hξ1 hxe y hy2).mpr ((hA1 x hx ξ hξ1 hxe y hy2).mp hz)
      · intro hz
        obtain ⟨x, hx, y, hy2, rfl⟩ := ZFSet.mem_prod.mp (hg2F.1 hz)
        obtain ⟨ξ, hxe, _⟩ := heInj.1.2 x hx
        have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
        exact (hA1 x hx ξ hξ1 hxe y hy2).mpr ((hA2 x hx ξ hξ1 hxe y hy2).mp hz)
  exact hasInjectionIn_trans hCodesM hFW11M h2M hStep1
    (hasInjectionIn_trans hFW11M hF1M h2M hStep2 hF12)

/-- Auxiliary helper for `aleph2CC_exists_code_for_subset_aleph1`: given an `ℵ₂`-cc poset and a
subset `Sα ⊆ poset.P`, produces `g : ω₁ → insert P P` whose range intersected with `P` is a maximal
antichain of `Sα`. -/
private lemma aleph2CC_exists_antichain_enum {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hcc : HasAleph2CC M poset) {Sα : ZFSet.{u}}
    (hSαM : Sα ∈ M) (hSαSub : Sα ⊆ poset.P) :
    ∃ g ∈ TransitiveModel.funsIn M (aleph1In M) (insert poset.P poset.P),
      (∀ p ∈ ran g ∩ poset.P, p ∈ Sα) ∧
      ∀ p ∈ Sα, ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M := TransitiveModel.insert_mem hPM hPM
  obtain ⟨A, hAM, hASub, hAAnti, hAMax⟩ := exists_maximal_antichain_in_subset poset hSαM hSαSub
  obtain ⟨e, heM, heInj⟩ := hcc A hAM hAAnti
  let g := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M, ∃ y ∈ PPlus,
      pr = ZFSet.pair β y ∧
      ((y ∈ A ∧ ZFSet.pair y β ∈ e) ∨ ((∀ a ∈ A, ZFSet.pair a β ∉ e) ∧ y = poset.P)))
    (ZFSet.prod (aleph1In M) PPlus)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair β y ∧
          ((y ∈ ρ 3 ∧ ZFSet.pair y β ∈ ρ 4) ∨
           ((∀ a ∈ ρ 3, ZFSet.pair a β ∉ ρ 4) ∧ y = ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.mem 0 5).and (PureDelta0.pair_mem 0 1 6)).or
         ((PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not).and (PureDelta0.eq 0 7)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, PPlus, A, e, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPPlusM)
  have hgFunc : ZFSet.IsFunc (aleph1In M) PPlus g := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    by_cases hex : ∃ a ∈ A, ZFSet.pair a β ∈ e
    · obtain ⟨a, haA, hae⟩ := hex
      have haPP : a ∈ PPlus := ZFSet.mem_insert_of_mem _ (hSαSub (hASub haA))
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, haPP⟩,
        β, hβ, a, haPP, rfl, Or.inl ⟨haA, hae⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hyA, hye⟩ | ⟨hNo, _⟩
      · exact heInj.2 y hyA a haA β hβ hye hae
      · exact (hNo a haA hae).elim
    · push Not at hex
      have hPPP : poset.P ∈ PPlus := ZFSet.mem_insert _ _
      refine ⟨poset.P, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPPP⟩,
        β, hβ, poset.P, hPPP, rfl, Or.inr ⟨hex, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hyA, hye⟩ | ⟨_, rfl⟩
      · exact (hex y hyA hye).elim
      · rfl
  have hgIn : g ∈ TransitiveModel.funsIn M (aleph1In M) PPlus :=
    (TransitiveModel.mem_funsIn h1M hPPlusM).mpr ⟨hgM, hgFunc⟩
  have hRanEq : ran g ∩ poset.P = A := by
    ext p; rw [ZFSet.mem_inter, mem_ran]; constructor
    · rintro ⟨⟨β, hβp⟩, hpP⟩
      obtain ⟨_, _, _, _, _, hEq, hC⟩ := ZFSet.mem_sep.mp hβp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases hC with ⟨hpA, _⟩ | ⟨_, rfl⟩
      · exact hpA
      · exact (ZFSet.mem_irrefl poset.P hpP).elim
    · intro hpA
      obtain ⟨β, hpe, _⟩ := heInj.1.2 p hpA
      have hβ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hpe)).2
      have hpP := hSαSub (hASub hpA)
      have hpPP : p ∈ PPlus := ZFSet.mem_insert_of_mem _ hpP
      exact ⟨⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ1, hpPP⟩,
        β, hβ1, p, hpPP, rfl, Or.inl ⟨hpA, hpe⟩⟩⟩, hpP⟩
  refine ⟨g, hgIn, fun p hp => hASub (hRanEq ▸ hp), fun p hpS => ?_⟩
  obtain ⟨q, hqA, r, hrP, hrp, hrq⟩ := hAMax p hpS
  exact ⟨q, hRanEq.symm ▸ hqA, r, hrP, hrp, hrq⟩

/-- Helper for `aleph2CC_exists_code_for_subset_aleph1`: definability of `Sset` and `Good`. -/
private lemma aleph2CC_good_def {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    let PPlus := insert poset.P poset.P
    let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
        pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
      (ZFSet.prod (aleph1In M) poset.P)
    Sset ∈ M ∧
    Definable2 M (fun α g =>
      g ∈ TransitiveModel.funsIn M (aleph1In M) PPlus ∧
      (∀ p ∈ ran g ∩ poset.P, ZFSet.pair α p ∈ Sset) ∧
      (∀ p ∈ poset.P, ZFSet.pair α p ∈ Sset →
        ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M := TransitiveModel.insert_mem hPM hPM
  have hF1PPM := TransitiveModel.funsIn_mem h1M hPPlusM
  have hFM : Definable2 M (fun p α => ForcesMem poset p (check poset.one α) τ) := by
    have hC := definable2_check (M := M) poset.one_mem
    have hF := definable3_forcesMem poset
    have hFτ : Definable2 M (fun p c => ForcesMem poset p c τ) :=
      ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, h1, hF⟩ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ] at h1 hF ⊢
            rw [← h1]; exact hF,
         fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
  let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
      pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
    (ZFSet.prod (aleph1In M) poset.P)
  have hSsetM : Sset ∈ M := by
    have hD : Definable1 M (fun pr => ∃ α ∈ aleph1In M, ∃ p ∈ poset.P,
        pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ) :=
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hPM
        ((Delta0Pred.isPair hT (TransitiveModel.nonempty (M := M)) 1 0 2).toDefinable.and
          (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem h1M hPM)
  refine ⟨hSsetM, ?_⟩
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 2 ∧
      (∀ p ∈ ran (ρ 1), p ∈ ρ 3 → ZFSet.pair (ρ 0) p ∈ ρ 4) ∧
      (∀ p ∈ ρ 3, ZFSet.pair (ρ 0) p ∈ ρ 4 →
        ∃ q ∈ ran (ρ 1), q ∈ ρ 3 ∧ ∃ r ∈ ρ 3,
          ZFSet.pair r p ∈ ρ 5 ∧ ZFSet.pair r q ∈ ρ 5)) :=
    (PureDelta0.mem 1 2).and
    ((PureDelta0.ball_ran 1 ((PureDelta0.mem 0 4).imp (PureDelta0.pair_mem 1 0 5))).and
     (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
       (PureDelta0.bex_ran 2 ((PureDelta0.mem 0 5).and
         (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 8).and (PureDelta0.pair_mem 0 1 8))))))))
  have hD2 := hRaw.toDefinable2 (M := M)
    [TransitiveModel.funsIn M (aleph1In M) PPlus, poset.P, Sset, poset.le]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hF1PPM
      · exact hPM
      · exact hSsetM
      · exact poset.le_mem)
  refine hD2.of_iff fun ρ _ => ?_
  simp only [ForcingPoset.Le, ZFSet.mem_inter, and_imp, envCons_zero, envCons_succ,
    envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun p => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun q => by tauto

/-- Helper: given a `poset`-name `τ` for a subset `X ⊆ ω₁^M` and `HasAleph2CC M poset`, there is
a ground-model code `c ∈ funsIn M (ω₁ × ω₁) (insert poset.P poset.P)` realizing `X` via `G`. -/
private lemma aleph2CC_exists_code_for_subset_aleph1 (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {X : ZFSet.{u}}
    (hXPow : X ∈ TransitiveModel.powersetIn (M.extend poset hG).carrier (aleph1In M.carrier)) :
    ∃ c ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (insert poset.P poset.P),
      (∀ α ∈ X, ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) ∧
      (∀ α ∈ aleph1In M.carrier, (∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) → α ∈ X) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M.carrier := TransitiveModel.insert_mem hPM hPM
  let W11 := ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  have hW11M : W11 ∈ M.carrier := TransitiveModel.prod_mem h1M h1M
  obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (hSub h1M)).mp hXPow
  obtain ⟨τ, hτM, hτName, hValτ⟩ := hXMG
  let Sset := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ p ∈ poset.P,
      pr = ZFSet.pair α p ∧ ForcesMem poset p (check poset.one α) τ)
    (ZFSet.prod (aleph1In M.carrier) poset.P)
  let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun α g =>
    g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus ∧
    (∀ p ∈ ran g ∩ poset.P, ZFSet.pair α p ∈ Sset) ∧
    (∀ p ∈ poset.P, ZFSet.pair α p ∈ Sset →
      ∃ q ∈ ran g ∩ poset.P, ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q)
  have hSsetM : Sset ∈ M.carrier := (aleph2CC_good_def poset hτM).1
  have hGoodDef : Definable2 M.carrier Good := (aleph2CC_good_def poset hτM).2
  have hF1PPM := TransitiveModel.funsIn_mem h1M hPPlusM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hF1PPM
  have hGoodEx : ∀ α ∈ aleph1In M.carrier,
      ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus, Good α g := by
    intro α hα1
    have hαM := hT h1M hα1
    let Sα := ZFSet.sep (fun p => ZFSet.pair α p ∈ Sset) poset.P
    have hSαM : Sα ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.pair_mem_const hT (TransitiveModel.nonempty (M := M.carrier)) hSsetM 0 1).spec
        hαM |>.toDefinable.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hPM
    obtain ⟨g, hgIn, hgSub, hgMax⟩ := aleph2CC_exists_antichain_enum poset hcc hSαM ZFSet.sep_subset
    exact ⟨g, hgIn, hgIn, fun p hp => (ZFSet.mem_sep.mp (hgSub p hp)).2,
      fun p hpP hS => hgMax p (ZFSet.mem_sep.mpr ⟨hpP, hS⟩)⟩
  -- Pick the `W`-least `g_α` satisfying `Good α g_α` for each `α ∈ ω₁`.
  let c := ZFSet.sep (fun pr => ∃ ab ∈ W11, ∃ α ∈ aleph1In M.carrier, ∃ β ∈ aleph1In M.carrier,
      ab = ZFSet.pair α β ∧ ∃ y ∈ PPlus, pr = ZFSet.pair ab y ∧
        ∃ ι ∈ θ, ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
          ZFSet.pair ι g ∈ W ∧ Good α g ∧
          (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
            ZFSet.pair ι' g' ∈ W → ¬ Good α g') ∧
          ZFSet.pair β y ∈ g) (ZFSet.prod W11 PPlus)
  have hcM : c ∈ M.carrier := by
    have hNeM := TransitiveModel.nonempty (M := M.carrier)
    have hD1 : Definable1 M.carrier (fun pr =>
        ∃ ab ∈ W11, ∃ α ∈ aleph1In M.carrier, ∃ β ∈ aleph1In M.carrier,
          ab = ZFSet.pair α β ∧ ∃ y ∈ PPlus, pr = ZFSet.pair ab y ∧
            ∃ ι ∈ θ, ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
              ZFSet.pair ι g ∈ W ∧ Good α g ∧
              (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
                ZFSet.pair ι' g' ∈ W → ¬ Good α g') ∧
              ZFSet.pair β y ∈ g) :=
      (DefinablePred.bex_const hT hW11M (DefinablePred.bex_const hT h1M
        (DefinablePred.bex_const hT h1M
          ((Delta0Pred.isPair hT hNeM 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hPPlusM
              ((Delta0Pred.isPair hT hNeM 3 0 4).toDefinable.and
                (DefinablePred.bex_const hT hθM (DefinablePred.bex_const hT hF1PPM
                  ((Delta0Pred.pair_mem_const hT hNeM hWM 1 0).toDefinable.and
                    ((hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
                      ((DefinablePred.ball hT 1 (DefinablePred.ball_const hT hF1PPM
                        ((Delta0Pred.pair_mem_const hT hNeM hWM 1 0).toDefinable.imp
                          (hGoodDef.reindex (fun | 0 => 6 | 1 => 0 | n => n)).not))).and
                        (Delta0Pred.pair_mem hT hNeM 3 2 0).toDefinable))))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hW11M hPPlusM)
  have hMinG : ∀ α ∈ aleph1In M.carrier, ∃ ι ∈ θ,
      ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι g ∈ W ∧ Good α g ∧
        (∀ ι' ∈ ι, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
          ZFSet.pair ι' g' ∈ W → ¬ Good α g') := by
    intro α hα1
    obtain ⟨g₀, hg₀In, hg₀Good⟩ := hGoodEx α hα1
    obtain ⟨ι₀, hι₀θ, hι₀W⟩ := hWSurj g₀ hg₀In
    let S : Set ZFSet.{u} :=
      {ι | ι ∈ θ ∧ ∃ g ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι g ∈ W ∧ Good α g}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, g₀, hg₀In, hι₀W, hg₀Good⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, g, hgIn, hιW, hgGood⟩ := ZFSet.mem_wf.min_mem S hSne
    exact ⟨ι, hιθ, g, hgIn, hιW, hgGood, fun ι' hι' g' hg'In hι'W hg'Good =>
      ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', g', hg'In, hι'W, hg'Good⟩ hι'⟩
  have hMinUniq : ∀ {α ι₁ g₁ ι₂ g₂}, ι₁ ∈ θ → ι₂ ∈ θ →
      g₁ ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus →
      g₂ ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus →
      ZFSet.pair ι₁ g₁ ∈ W → ZFSet.pair ι₂ g₂ ∈ W → Good α g₁ → Good α g₂ →
      (∀ ι' ∈ ι₁, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι' g' ∈ W → ¬ Good α g') →
      (∀ ι' ∈ ι₂, ∀ g' ∈ TransitiveModel.funsIn M.carrier (aleph1In M.carrier) PPlus,
        ZFSet.pair ι' g' ∈ W → ¬ Good α g') → g₁ = g₂ := by
    intro α ι₁ g₁ ι₂ g₂ h1 h2 hg1 hg2 hW1 hW2 hG1 hG2 hM1 hM2
    have hEq : ι₁ = ι₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem h1) (hθOrd.mem h2) with hlt | heq | hgt
      · exact (hM2 ι₁ hlt g₁ hg1 hW1 hG1).elim
      · exact heq
      · exact (hM1 ι₂ hgt g₂ hg2 hW2 hG2).elim
    exact (isFunction_of_isFunc hWFunc).2 ι₁ g₁ g₂ hW1 (hEq ▸ hW2)
  have hcFunc : ZFSet.IsFunc W11 PPlus c := by
    refine ⟨ZFSet.sep_subset, fun ab hab => ?_⟩
    obtain ⟨α, hα1, β, hβ1, rfl⟩ := ZFSet.mem_prod.mp hab
    obtain ⟨ι, hιθ, g, hgIn, hιW, hgGood, hMin⟩ := hMinG α hα1
    obtain ⟨_, hgFunc⟩ := (TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn
    obtain ⟨y, hβy, hyu⟩ := hgFunc.2 β hβ1
    have hyPP := (ZFSet.pair_mem_prod.mp (hgFunc.1 hβy)).2
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hab, hyPP⟩,
      ZFSet.pair α β, hab, α, hα1, β, hβ1, rfl, y, hyPP, rfl,
      ι, hιθ, g, hgIn, hιW, hgGood, hMin, hβy⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, α', _, β', _, h1', _, _, h2', ι', hι'θ, g', hg'In, hι'W, hg'G, hMin', hβ'y'⟩ :=
      ZFSet.mem_sep.mp hy'
    obtain ⟨hAbEq, rfl⟩ := ZFSet.pair_inj.mp h2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAbEq.trans h1')
    have hgEq := hMinUniq hι'θ hιθ hg'In hgIn hι'W hιW hg'G hgGood hMin' hMin
    exact hyu y' (hgEq ▸ hβ'y')
  refine ⟨c, (TransitiveModel.mem_funsIn hW11M hPPlusM).mpr ⟨hcM, hcFunc⟩, ?_, ?_⟩
  · intro α hαX
    have hα1 := hXSub hαX
    have hαM := hT h1M hα1
    obtain ⟨ι, hιθ, g, hgIn, hιW, hgGood, hMin⟩ := hMinG α hα1
    have hαVal : val G (check poset.one α) ∈ val G τ := by
      rw [val_check hG.one_mem, hValτ]; exact hαX
    obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P _) hτName).mp hαVal
    -- Dense below `p`: meet `ran g ∩ P`!
    let D := ZFSet.sep (fun r => (∀ t ∈ poset.P, poset.Le t r → ¬ poset.Le t p) ∨
        ∃ q ∈ ran g ∩ poset.P, poset.Le r q) poset.P
    have hDM : D ∈ M.carrier := by
      have hpM := hT hPM (hG.subset hpG)
      have hgM := ((TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn).1
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ t ∈ ρ 1, ZFSet.pair t (ρ 0) ∈ ρ 2 → ZFSet.pair t (ρ 3) ∉ ρ 2) ∨
          ∃ q ∈ ran (ρ 4), q ∈ ρ 1 ∧ ZFSet.pair (ρ 0) q ∈ ρ 2) :=
        (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.pair_mem 0 4 3).not)).or
        (PureDelta0.bex_ran 4 ((PureDelta0.mem 0 2).and (PureDelta0.pair_mem 1 0 3)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [poset.P, poset.le, p, g] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPM
        · exact poset.le_mem
        · exact hpM
        · exact hgM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [ForcingPoset.Le, ZFSet.mem_inter, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, and_assoc]) hPM
    have hDDense : poset.IsDense D := by
      intro s hsP
      by_cases hC : ∃ t ∈ poset.P, poset.Le t s ∧ poset.Le t p
      · obtain ⟨t, htP, hts, htp⟩ := hC
        have htS : ZFSet.pair α t ∈ Sset := ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, htP⟩, α, hα1, t, htP, rfl, hpF.mono htp⟩
        obtain ⟨q, hqRg, r, hrP, hrt, hrq⟩ := hgGood.2.2 t htP htS
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr ⟨q, hqRg, hrq⟩⟩, poset.le_trans hrt hts⟩
      · push Not at hC
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hC⟩, poset.le_refl s hsP⟩
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with hInc | ⟨q, hqRg, hrq⟩
    · obtain ⟨t, htP, htr, htp⟩ := hG.compat hrG hpG
      exact (hInc t htP htr htp).elim
    · obtain ⟨hqRan, hqP⟩ := ZFSet.mem_inter.mp hqRg
      have hqG : q ∈ G := hG.upward hrG hqP hrq
      obtain ⟨β, hβq⟩ := mem_ran.mp hqRan
      obtain ⟨_, hgFunc⟩ := (TransitiveModel.mem_funsIn h1M hPPlusM).mp hgIn
      have hβ1 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hβq)).1
      have hqPP : q ∈ PPlus := ZFSet.mem_insert_of_mem _ hqP
      refine ⟨β, hβ1, q, (mem_genericSet hG.subset).mpr hqG,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩, hqPP⟩,
          ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩, α, hα1, β, hβ1, rfl, q, hqPP, rfl,
          ι, hιθ, g, hgIn, hιW, hgGood, hMin, hβq⟩⟩
  · rintro α hα1 ⟨β, _, p, hpGSet, hMem⟩
    have hpG : p ∈ G := (mem_genericSet hG.subset).mp hpGSet
    obtain ⟨_, _, _, α', _, β', _, h1', _, _, h2', _, _, g, _, _, hgGood, _, hβ'p⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨hAbEq, rfl⟩ := ZFSet.pair_inj.mp h2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAbEq.trans h1')
    have hpRg : p ∈ ran g ∩ poset.P := ZFSet.mem_inter.mpr ⟨mem_ran.mpr ⟨β, hβ'p⟩, hG.subset hpG⟩
    obtain ⟨_, _, _, _, _, hSEq, hpF⟩ := ZFSet.mem_sep.mp (hgGood.2.1 p hpRg)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hSEq
    have hαM := hT h1M hα1
    rw [← hValτ, ← val_check hG.one_mem (x := α)]
    exact (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG, hpF⟩

/-- Helper: under `GCHIn M`, if `poset` has the `ℵ₂`-cc and `|poset.P| ≤ ℵ₂^M`, then
`𝒫^{M[G]}(ω₁^M)` injects into `ω₂^M` inside `M[G]`. -/
private lemma aleph2CC_small_powerset_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hGCH : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier poset)
    (hSize : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG
      (TransitiveModel.powersetIn MG (aleph1In M.carrier)) (aleph2In M.carrier) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h1MG : aleph1In M.carrier ∈ MG := hSub h1M
  have h2MG : aleph2In M.carrier ∈ MG := hSub h2M
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let PPlus := insert poset.P poset.P
  have hPPlusM : PPlus ∈ M.carrier := TransitiveModel.insert_mem hPM hPM
  have hPPlusInj2 : HasInjectionIn M.carrier PPlus (aleph2In M.carrier) := by
    have hSingM : ({poset.P} : ZFSet.{u}) ∈ M.carrier := TransitiveModel.singleton_mem hPM
    have hSingInj : HasInjectionIn M.carrier ({poset.P} : ZFSet.{u}) (aleph2In M.carrier) := by
      have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
        omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
      let f : ZFSet.{u} := {ZFSet.pair poset.P ∅}
      have hfM : f ∈ M.carrier :=
        TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem hPM (TransitiveModel.empty_mem M.carrier))
      refine ⟨f, hfM, ⟨fun z hz => by
        rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h02⟩,
        fun x hx => by
          rw [ZFSet.mem_singleton.mp hx]
          exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
            fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
        fun x₁ hx₁ x₂ hx₂ _ _ _ _ =>
          (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
    have hEq : PPlus = poset.P ∪ {poset.P} := by
      ext z; simp only [PPlus, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton, or_comm]
    rw [hEq]
    exact hasInjectionIn_union_of_card h2M (isCardinalIn_alephNatIn 2)
      (omega_subset_alephNatIn (M := M.carrier) 2) hPM hSingM hSize hSingInj
  let W11 := ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  have hW11M : W11 ∈ M.carrier := TransitiveModel.prod_mem h1M h1M
  let Codes := TransitiveModel.funsIn M.carrier W11 PPlus
  have hCodesM : Codes ∈ M.carrier := TransitiveModel.funsIn_mem hW11M hPPlusM
  have hCodesInj2 : HasInjectionIn M.carrier Codes (aleph2In M.carrier) :=
    hasInjectionIn_funsIn_w1w1_aleph2 hGCH hPPlusM hPPlusInj2
  let Pow1 := TransitiveModel.powersetIn MG (aleph1In M.carrier)
  have hPow1MG : Pow1 ∈ MG := TransitiveModel.powersetIn_mem h1MG
  let Ψ := ZFSet.sep (fun pr => ∃ c ∈ Codes, ∃ X ∈ Pow1, pr = ZFSet.pair c X ∧
      (∀ α ∈ X, ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) ∧
      (∀ α ∈ aleph1In M.carrier, (∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
        ZFSet.pair (ZFSet.pair α β) p ∈ c) → α ∈ X)) (ZFSet.prod Codes Pow1)
  have hΨMG : Ψ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair c X ∧
          (∀ α ∈ X, ∃ β ∈ ρ 3, ∃ p ∈ ρ 4, ∃ ab ∈ ρ 5,
            ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) ∧
          (∀ α ∈ ρ 3, (∃ β ∈ ρ 3, ∃ p ∈ ρ 4, ∃ ab ∈ ρ 5,
            ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) → α ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
           ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5))))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [Codes, Pow1, aleph1In M.carrier, genericSet poset G, W11]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hSub hCodesM
        · exact hPow1MG
        · exact h1MG
        · exact hGSetM
        · exact hSub hW11M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (hSub hCodesM) hPow1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun c => and_congr_right fun _ => exists_congr fun X =>
      and_congr_right fun hXPow => and_congr_right fun _ => ?_
    have hXSub := ((TransitiveModel.mem_powersetIn h1MG).mp hXPow).2
    have hAux : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ p,
        (∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) ↔
          ZFSet.pair (ZFSet.pair α β) p ∈ c := fun α hα β hβ p =>
      ⟨fun ⟨_, _, rfl, hm⟩ => hm,
       fun hm => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, rfl, hm⟩⟩
    exact and_congr
      (forall_congr' fun α => imp_congr_right fun hαX => exists_congr fun β =>
        and_congr_right fun hβ => exists_congr fun p => and_congr_right fun _ =>
          hAux α (hXSub hαX) β hβ p)
      (forall_congr' fun α => imp_congr_right fun hα => imp_congr
        (exists_congr fun β => and_congr_right fun hβ => exists_congr fun p =>
          and_congr_right fun _ => hAux α hα β hβ p) Iff.rfl)
  have hSurj : HasSurjectionIn MG Codes Pow1 := by
    refine ⟨Ψ, hΨMG, ⟨ZFSet.sep_subset, fun c hc => ?_⟩, fun X hXPow => ?_⟩
    · let X := ZFSet.sep (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
          ZFSet.pair (ZFSet.pair α β) p ∈ c) (aleph1In M.carrier)
      have hcMG := hTMG (hSub hCodesM) hc
      have hXMG : X ∈ MG := by
        have hD : Definable1 MG (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
            ∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) :=
          (Delta0Pred.bex_const hTMG h1MG (Delta0Pred.bex_const hTMG hGSetM
            (Delta0Pred.bex_const hTMG (hSub hW11M)
              ((Delta0Pred.isPair hTMG hNeMG 3 2 0).and
                (Delta0Pred.pair_mem_const hTMG hNeMG hcMG 0 1))))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        have hEq : X = ZFSet.sep (fun α => ∃ β ∈ aleph1In M.carrier, ∃ p ∈ genericSet poset G,
            ∃ ab ∈ W11, ab = ZFSet.pair α β ∧ ZFSet.pair ab p ∈ c) (aleph1In M.carrier) := by
          ext α; simp only [X, ZFSet.mem_sep]
          refine and_congr_right fun hα => exists_congr fun β => and_congr_right fun hβ =>
            exists_congr fun p => and_congr_right fun _ =>
              ⟨fun hm => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, rfl, hm⟩,
               fun ⟨_, _, rfl, hm⟩ => hm⟩
        rw [hEq]; exact TransitiveModel.sep_mem_of_definable hD h1MG
      have hXPow : X ∈ Pow1 := (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hXMG, ZFSet.sep_subset⟩
      refine ⟨X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hXPow⟩, c, hc, X, hXPow, rfl,
        fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα hEx => ZFSet.mem_sep.mpr ⟨hα, hEx⟩⟩,
        fun X' hX' => ?_⟩
      obtain ⟨_, _, _, _, hX'Pow, hEq, hF, hB⟩ := ZFSet.mem_sep.mp hX'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hX'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hX'Pow).2
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨hX'Sub hα, hF α hα⟩, fun ⟨hα1, hEx⟩ => hB α hα1 hEx⟩
    · obtain ⟨c, hcCodes, hF, hB⟩ := aleph2CC_exists_code_for_subset_aleph1 M poset hcc hG hXPow
      exact ⟨c, hcCodes, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcCodes, hXPow⟩,
        c, hcCodes, X, hXPow, rfl, hF, hB⟩⟩
  have hPowInjCodes := hasInjectionIn_of_hasSurjectionIn hPow1MG (hSub hCodesM) hSurj
  obtain ⟨f, hfM, hfInj⟩ := hCodesInj2
  exact hasInjectionIn_trans hPow1MG (hSub hCodesM) h2MG hPowInjCodes ⟨f, hSub hfM, hfInj⟩

/-- **Main Part 2 Theorem:** Any countably closed, `ℵ₂`-cc forcing poset of size `≤ ℵ₂^M` over a
CTM `M` satisfying `GCHIn M` preserves `GCHIn`. -/
theorem countablyClosed_aleph2CC_small_preserves_gchIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hGCH : GCHIn M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    (hSize : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    GCHIn (M.extend poset hG).carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M poset hClosed hG
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hcc hG 2
  intro κ hκMG hκCardMG hWκ
  -- `κ` is an ordinal in `MG`, hence in `M` (forcing adds no new ordinals), and a cardinal in `M`.
  have hκM : κ ∈ M.carrier :=
    (isOrdinal_mem_genericExtension_iff hG hκCardMG.1).mp hκMG
  have hκCardM : IsCardinalIn M.carrier κ :=
    ⟨hκCardMG.1, fun α hακ ⟨f, hfM, hfInj⟩ => hκCardMG.2 α hακ ⟨f, hSub hfM, hfInj⟩⟩
  -- Case split on `κ = ω`, `κ = ω₁^M`, or `ω₂^M ⊆ κ`.
  rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 (isOrdinal_aleph2In (M := M.carrier)) with
    hLt2 | hEq2 | hGt2
  · rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 (isOrdinal_aleph1In (M := M.carrier)) with
      hLt1 | hEq1 | hGt1
    · -- `κ ∈ ω₁^M` and `ω ⊆ κ` → `κ = ω`!
      have hEqW : κ = ZFSet.omega.{u} := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hκCardM.1 isOrdinal_omega with hLtW | hEqW | hGtW
        · exact (ZFSet.mem_irrefl _ (hWκ hLtW)).elim
        · exact hEqW
        · exfalso
          exact hκCardM.2 ZFSet.omega hGtW (hasInjectionIn_of_mem_cardSuccIn (M := M.carrier)
            TransitiveModel.omega_mem hLt1)
      rw [hEqW, countablyClosed_powersetIn_omega_eq M poset hClosed hG]
      have hSuccW : cardSuccIn MG ZFSet.omega = aleph1In M.carrier := h1Eq
      rw [hSuccW]
      obtain ⟨f, hfM, hfInj⟩ := hGCH ZFSet.omega TransitiveModel.omega_mem
        (isCardinalIn_alephNatIn 0) (fun _ h => h)
      exact ⟨f, hSub hfM, hfInj⟩
    · -- `κ = ω₁^M`: use `aleph2CC_small_powerset_aleph1`!
      rw [hEq1]
      have hSucc1 : cardSuccIn MG (aleph1In M.carrier) = aleph2In M.carrier := by
        rw [← h1Eq]; exact h2Eq
      rw [hSucc1]
      exact aleph2CC_small_powerset_aleph1 M poset hGCH hcc hSize hG
    · -- `ω₁^M ∈ κ ∈ ω₂^M` contradicts `IsCardinalIn M κ`!
      exact (hκCardM.2 (aleph1In M.carrier) hGt1
        (hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hLt2)).elim
  · -- `κ ≥ ω₂^M`: `forcing_powersetIn_bound` + `|P × κ| ≤ κ` + `GCHIn M`!
    have h2Sub : aleph2In M.carrier ⊆ κ := by rw [hEq2]
    have h1Sub : aleph1In M.carrier ⊆ κ := fun z hz =>
      h2Sub (isOrdinal_aleph2In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal (aleph1In_mem (M := M.carrier)) isOrdinal_aleph1In) hz)
    have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG hκM hκCardM h1Sub
    rw [hSuccEq]
    have hBound := forcing_powersetIn_bound M poset hG hκM
    have hPκInjκ : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
        (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
          (hasInjectionIn_trans poset.P_mem aleph2In_mem hκM hSize
            (hasInjectionIn_of_subset aleph2In_mem h2Sub))
          (hasInjectionIn_refl hκM))
        (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
    have hPowM : HasInjectionIn M.carrier
        (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
        (cardSuccIn M.carrier κ) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
        (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM)
        (hasInjectionIn_powersetIn (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInjκ)
        (hGCH κ hκM hκCardM hWκ)
    obtain ⟨f, hfM, hfInj⟩ := hPowM
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
      (hSub (cardSuccIn_mem hκM)) hBound ⟨f, hSub hfM, hfInj⟩
  · have h2Sub : aleph2In M.carrier ⊆ κ := hκCardM.1.isTransitive _ hGt2
    have h1Sub : aleph1In M.carrier ⊆ κ := fun z hz =>
      h2Sub (isOrdinal_aleph2In.isTransitive _
        (mem_cardSuccIn_of_isOrdinal (aleph1In_mem (M := M.carrier)) isOrdinal_aleph1In) hz)
    have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG hκM hκCardM h1Sub
    rw [hSuccEq]
    have hBound := forcing_powersetIn_bound M poset hG hκM
    have hPκInjκ : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
        (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
          (hasInjectionIn_trans poset.P_mem aleph2In_mem hκM hSize
            (hasInjectionIn_of_subset aleph2In_mem h2Sub))
          (hasInjectionIn_refl hκM))
        (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
    have hPowM : HasInjectionIn M.carrier
        (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
        (cardSuccIn M.carrier κ) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
        (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM)
        (hasInjectionIn_powersetIn (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInjκ)
        (hGCH κ hκM hκCardM hWκ)
    obtain ⟨f, hfM, hfInj⟩ := hPowM
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
      (hSub (cardSuccIn_mem hκM)) hBound ⟨f, hSub hfM, hfInj⟩

end GchPreservation

/-! ## Part 3: Unified Left-Separated Clopen-Base Forcing `bucketDPoset M` -/

section BucketDPosetDefs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Limit Ordinals in `ω₂^M` (the Closed Discrete Set `E` for Bucket D2) -/

/-- The set of limit ordinals below `ω₂^M`. Every successor ordinal `zfSucc α` lies outside
`limitOrdsOmega2 M`, while `limitOrdsOmega2 M` is unbounded in `ω₂^M` (hence has size `ℵ₂^M`). -/
def limitOrdsOmega2 (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep IsLimitOrd (aleph2In M)

lemma mem_limitOrdsOmega2 {α : ZFSet.{u}} :
    α ∈ limitOrdsOmega2 M ↔ α ∈ aleph2In M ∧ IsLimitOrd α :=
  ZFSet.mem_sep

lemma limitOrdsOmega2_mem : limitOrdsOmega2 M ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable1 M IsLimitOrd :=
    ((Delta0Pred.isOrdinal hT hNe 0).and
      ((Delta0Pred.bex hT 0 (Delta0Pred.eq hNe 0 0)).and
        (Delta0Pred.ball hT 0 (Delta0Pred.bex hT 1
          ((Delta0Pred.ball hT 0 ((Delta0Pred.eq hNe 0 2).or (Delta0Pred.mem hNe 0 2))).and
            ((Delta0Pred.mem hNe 1 0).and
              (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)))))))).toDefinable.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, IsLimitOrd]
      refine and_congr_right fun hOrd => and_congr ?_ ?_
      · constructor
        · rintro ⟨x, hx, _⟩ h0; exact ZFSet.notMem_empty x (h0 ▸ hx)
        · intro hne
          by_contra hAll; push Not at hAll
          exact hne (ZFSet.ext fun x => ⟨fun hx => (hAll x hx).elim,
            fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      · refine forall_congr' fun β => imp_congr_right fun hβ => ?_
        constructor
        · rintro ⟨s, hs, hSub, hβs, hTrans⟩
          have hsEq : s = zfSucc β := by
            ext z; rw [mem_zfSucc]
            exact ⟨fun hz => hSub z hz, fun hz =>
              hz.elim (fun h => h ▸ hβs) (hTrans z)⟩
          exact hsEq ▸ hs
        · intro hs
          refine ⟨zfSucc β, hs, fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self β,
            fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
  exact TransitiveModel.sep_mem_of_definable hD aleph2In_mem

lemma zfSucc_notMem_limitOrdsOmega2 (α : ZFSet.{u}) :
    zfSucc α ∉ limitOrdsOmega2 M := fun h =>
  ZFSet.mem_irrefl (zfSucc α) ((mem_limitOrdsOmega2.mp h).2.2.2 α (mem_zfSucc_self α))

/-- Every `β ∈ ω₂^M` is strictly below some limit ordinal `λ ∈ limitOrdsOmega2 M`. -/
lemma exists_limitOrd_above {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) :
    ∃ lam ∈ limitOrdsOmega2 M, β ∈ lam := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hβM : β ∈ M := hT h2M hβ
  have hSucc2 : ∀ x ∈ aleph2In M, zfSucc x ∈ aleph2In M := fun x hx =>
    zfSucc_mem_of_isCard h2M (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2) hx
  -- Build `f : ω → ω₂^M` by `f(0) = zfSucc β`, `f(n+1) = zfSucc (f n)`.
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r y =>
    (n = ∅ ∧ y = zfSucc β) ∨
    (∃ k ∈ n, n = zfSucc k ∧ ∃ x ∈ aleph2In M, ZFSet.pair k x ∈ r ∧ y = zfSucc x)
  have hStepDef : Definable3 M Step := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hSβM : zfSucc β ∈ M := TransitiveModel.insert_mem hβM hβM
    have hIsSucc : Delta0Pred M (fun ρ => ρ 0 = zfSucc (ρ 1)) :=
      ((Delta0Pred.ball hT 0 ((Delta0Pred.eq hNe 0 2).or (Delta0Pred.mem hNe 0 2))).and
        ((Delta0Pred.mem hNe 1 0).and
          (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
          exact ⟨fun hz => h1 z hz, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩
        · intro h; rw [h]
          exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self _, fun z hz =>
            mem_zfSucc.mpr (Or.inr hz)⟩
    have hC1 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = zfSucc β) :=
      (((Delta0Pred.eq hNe 1 0).spec h0M).and
        (((Delta0Pred.eq hNe 3 0).spec hSβM))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hC2 : Delta0Pred M (fun ρ =>
        ∃ k ∈ ρ 0, ρ 0 = zfSucc k ∧ ∃ x ∈ aleph2In M, ZFSet.pair k x ∈ ρ 1 ∧ ρ 2 = zfSucc x) :=
      (Delta0Pred.bex hT 0
        ((hIsSucc.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (Delta0Pred.bex_const hT h2M
            ((Delta0Pred.pair_mem hT hNe 1 0 3).and
              (hIsSucc.reindex (fun | 0 => 4 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (hC1.or hC2).toDefinable
  have hStepEx : ∀ n ∈ ZFSet.omega, ∀ r ∈ M, ZFSet.IsFunc n (aleph2In M) r →
      (∀ k ∈ n, Step k (restrict r k) (apply r k)) → ∃ y ∈ aleph2In M, Step n r y := by
    intro n hnW r _ hrFunc _
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    cases m with
    | zero => exact ⟨zfSucc β, hSucc2 β hβ, Or.inl ⟨rfl, rfl⟩⟩
    | succ k =>
      have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := mem_zfSucc_self _
      have hx2 : apply r (zfNat k) ∈ aleph2In M := apply_mem_codomain hrFunc hkMem
      exact ⟨zfSucc (apply r (zfNat k)), hSucc2 _ hx2, Or.inr ⟨zfNat k, hkMem, rfl,
        apply r (zfNat k), hx2,
        pair_apply_mem (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc ▸ hkMem), rfl⟩⟩
  obtain ⟨f, hfFuns, hfStep⟩ :=
    exists_ord_seq_of_step hW isOrdinal_omega h2M (hSucc2 β hβ) hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hfFuns
  have hf0 : apply f ∅ = zfSucc β := by
    rcases hfStep ∅ ZFSet.omega_zero with ⟨_, h⟩ | ⟨k, hk, _⟩
    · exact h
    · exact (ZFSet.notMem_empty k hk).elim
  have hfSucc : ∀ k ∈ ZFSet.omega, apply f (zfSucc k) = zfSucc (apply f k) := by
    intro k hk
    rcases hfStep (zfSucc k) (zfSucc_mem_omega hk) with ⟨h0, _⟩ | ⟨k', hk', hEq, x, _, hkx, hy⟩
    · exact (ZFSet.notMem_empty k (h0 ▸ mem_zfSucc_self k)).elim
    · have hkEq : k' = k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
          (zfSucc_mem_omega hk) hk')) (isOrdinal_omega.mem hk) with hlt | rfl | hgt
        · exfalso
          have h1 : k ∈ zfSucc k' := hEq ▸ mem_zfSucc_self k
          rcases mem_zfSucc.mp h1 with heq | h2
          · exact ZFSet.mem_irrefl k (heq ▸ hlt)
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ hlt h2)
        · rfl
        · exfalso
          have h1 : k' ∈ zfSucc k := hk'
          rcases mem_zfSucc.mp h1 with heq | h2
          · exact ZFSet.mem_irrefl k (heq ▸ hgt)
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ h2 hgt)
      subst hkEq
      have hxEq : x = apply f k' :=
        (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hkx).1).symm
      rw [hy, hxEq]
  let lam := ZFSet.sUnion (ran f)
  have hRanSub : ran f ⊆ aleph2In M := fun y hy =>
    let ⟨_, hxy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfFunc.1 hxy)).2
  have hRanInj1 : HasInjectionIn M (ran f) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hfM) hW aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW
        ⟨f, hfM, ⟨fun z hz => by
          obtain ⟨k, hk, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hz⟩⟩, hfFunc.2⟩,
         fun y hy => let ⟨k, hky⟩ := mem_ran.mp hy
           ⟨k, (ZFSet.pair_mem_prod.mp (hfFunc.1 hky)).1, hky⟩⟩)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hLamOrd : ZFSet.IsOrdinal lam := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨a, ha,
        (isOrdinal_aleph2In.mem (hRanSub ha)).isTransitive _ hxa hy⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem (hRanSub ha)).mem hxa
  have hLam2 : lam ∈ aleph2In M := by
    obtain ⟨δ, hδ2, hδB⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hfM) hRanSub hRanInj1
    have hSub : lam ⊆ δ := fun x hx => by
      obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδB ha) hxa
    rcases ZFSet.IsOrdinal.mem_trichotomous hLamOrd
      (isOrdinal_aleph2In.mem hδ2) with hlt | rfl | hgt
    · exact isOrdinal_aleph2In.isTransitive _ hδ2 hlt
    · exact hδ2
    · exact (ZFSet.mem_irrefl _ (hSub hgt)).elim
  have hβLam : β ∈ lam := ZFSet.mem_sUnion.mpr ⟨apply f ∅,
    mem_ran.mpr ⟨∅, pair_apply_mem (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc ▸ ZFSet.omega_zero)⟩, hf0 ▸ mem_zfSucc_self β⟩
  refine ⟨lam, mem_limitOrdsOmega2.mpr ⟨hLam2, hLamOrd, fun h0 => ZFSet.notMem_empty β (h0 ▸ hβLam),
    fun γ hγ => ?_⟩, hβLam⟩
  obtain ⟨a, haRan, hγa⟩ := ZFSet.mem_sUnion.mp hγ
  obtain ⟨k, hka⟩ := mem_ran.mp haRan
  have hkW : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfFunc.1 hka)).1
  have haEq : a = apply f k := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hka).symm
  have hSkIn : apply f (zfSucc k) ∈ ran f :=
    mem_ran.mpr ⟨zfSucc k, pair_apply_mem (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc ▸ zfSucc_mem_omega hkW)⟩
  refine ZFSet.mem_sUnion.mpr ⟨apply f (zfSucc k), hSkIn, ?_⟩
  rw [hfSucc k hkW, ← haEq]
  have haOrd : ZFSet.IsOrdinal a := isOrdinal_aleph2In.mem (hRanSub haRan)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (haOrd.mem hγa)) haOrd with
    hlt | heq | hgt
  · exact mem_zfSucc.mpr (Or.inr hlt)
  · exact heq ▸ mem_zfSucc_self a
  · exfalso
    rcases mem_zfSucc.mp hgt with heq' | hlt'
    · exact ZFSet.mem_irrefl γ (heq' ▸ hγa)
    · exact ZFSet.mem_irrefl γ ((haOrd.mem hγa).isTransitive _ hlt' hγa)

/-- `limitOrdsOmega2 M` has cardinality `ℵ₂^M`. -/
lemma hasInjectionIn_aleph2_limitOrdsOmega2 :
    HasInjectionIn M (aleph2In M) (limitOrdsOmega2 M) := by
  have hNotInj1 : ¬ HasInjectionIn M (limitOrdsOmega2 M) (aleph1In M) := by
    intro hInj
    obtain ⟨δ, hδ2, hδB⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 limitOrdsOmega2_mem ZFSet.sep_subset hInj
    obtain ⟨lam, hlamE, hδlam⟩ := exists_limitOrd_above hδ2
    exact ZFSet.mem_irrefl δ ((isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδB hlamE) hδlam)
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn limitOrdsOmega2_mem aleph1In_mem hNotInj1

/-! ### Countable Subsets and Size Bounds under `GCH` -/

/-- Under `GCHIn M`, for any regular uncountable cardinal `κ ∈ M` and `A ∈ M` with
`HasInjectionIn M A κ`, the set `cntSubsetsIn M A` of countable subsets of `A` injects into `κ`. -/
lemma hasInjectionIn_cntSubsetsIn_of_gch_regular (hGCH : GCHIn M) {κ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hAM : A ∈ M) (hAInj : HasInjectionIn M A κ) :
    HasInjectionIn M (cntSubsetsIn M A) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hCM : cntSubsetsIn M A ∈ M := cntSubsetsIn_mem hAM
  have hFWAM : TransitiveModel.funsIn M ZFSet.omega A ∈ M := TransitiveModel.funsIn_mem hW hAM
  -- Split `cntSubsetsIn M A` into `{∅}` and nonempty countable subsets (`= ran f` for `f : ω → A`).
  let NE := ZFSet.sep (fun S => ∃ x ∈ S, x = x) (cntSubsetsIn M A)
  have hNEM : NE ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex (TransitiveModel.trans (M := M)) 0
      (Delta0Pred.eq (TransitiveModel.nonempty (M := M)) 0 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero]) hCM
  have hSurjNE : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega A) NE := by
    let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
        ∃ S ∈ NE, pr = ZFSet.pair f S ∧ (∀ x ∈ S, x ∈ ran f) ∧ (∀ x ∈ ran f, x ∈ S))
      (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega A) NE)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair f S ∧
            (∀ x ∈ S, x ∈ ran f) ∧ (∀ x ∈ ran f, x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
            (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.funsIn M ZFSet.omega A, NE]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hFWAM hNEM)
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun S hS => ?_⟩
    · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hAM).mp hf
      have hRanM : ran f ∈ M := ran_mem hfM
      have hRanSub : ran f ⊆ A := fun x hx =>
        let ⟨_, hnx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).2
      have hRanCnt : IsCountableIn M (ran f) :=
        isCountableIn_of_hasSurjectionIn hRanM hW
          ⟨f, hfM, ⟨fun z hz => by
            obtain ⟨n, hn, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hfFunc.2⟩,
           fun x hx => let ⟨n, hnx⟩ := mem_ran.mp hx
             ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).1, hnx⟩⟩ isCountableIn_omega
      obtain ⟨x₀, hx₀, _⟩ := hfFunc.2 ∅ ZFSet.omega_zero
      have hRanNE : ran f ∈ NE := ZFSet.mem_sep.mpr
        ⟨(mem_cntSubsetsIn hAM).mpr ⟨hRanM, hRanSub, hRanCnt⟩, x₀, mem_ran.mpr ⟨∅, hx₀⟩, rfl⟩
      refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hRanNE⟩,
        f, hf, ran f, hRanNE, rfl, fun _ h => h, fun _ h => h⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    · obtain ⟨hSCnt, x₀, hx₀S, _⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨hSM, hSSub, hSC⟩ := (mem_cntSubsetsIn hAM).mp hSCnt
      rcases (isCountableIn_iff_empty_or_surj hSM).mp hSC with rfl | ⟨f, hfM, hfFunc, hfSurj⟩
      · exact (ZFSet.notMem_empty x₀ hx₀S).elim
      · have hfSubA : f ⊆ ZFSet.prod ZFSet.omega A := fun z hz => by
          obtain ⟨n, hn, x, hxS, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hSSub hxS⟩
        have hfIn : f ∈ TransitiveModel.funsIn M ZFSet.omega A :=
          (TransitiveModel.mem_funsIn hW hAM).mpr ⟨hfM, hfSubA, hfFunc.2⟩
        exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hS⟩, f, hfIn, S, hS, rfl,
          fun x hx => let ⟨n, _, hnx⟩ := hfSurj x hx; mem_ran.mpr ⟨n, hnx⟩,
          fun x hx => let ⟨_, hnx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).2⟩⟩
  have hFWAκ : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega A) κ :=
    hasInjectionIn_funsIn_of_gch_regular hGCH hκM hκReg hWκLt hWκLt hAM hAInj
  have hNEInj : HasInjectionIn M NE κ :=
    hasInjectionIn_trans hNEM hFWAM hκM (hasInjectionIn_of_hasSurjectionIn hNEM hFWAM hSurjNE) hFWAκ
  have hSingM : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ M :=
    TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingInj : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ := by
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ ZFSet.omega_zero
    let f : ZFSet.{u} := {ZFSet.pair ∅ ∅}
    have hfM : f ∈ M := TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))
    refine ⟨f, hfM, ⟨fun z hz => by
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0κ⟩,
      fun x hx => by
        rw [ZFSet.mem_singleton.mp hx]
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
          fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ =>
        (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
  have hSubUnion : cntSubsetsIn M A ⊆ NE ∪ {(∅ : ZFSet.{u})} := fun S hS => by
    by_cases h0 : S = ∅
    · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr h0))
    · have hne : ∃ x, x ∈ S := by
        by_contra hAll; push Not at hAll
        exact h0 (ZFSet.ext fun x => ⟨fun hx => (hAll x hx).elim,
          fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      obtain ⟨x, hx⟩ := hne
      exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hS, x, hx, rfl⟩))
  exact hasInjectionIn_trans hCM (TransitiveModel.union_mem hNEM hSingM) hκM
    (hasInjectionIn_of_subset hCM hSubUnion)
    (hasInjectionIn_union_of_card hκM hκReg.1 hWκ hNEM hSingM hNEInj hSingInj)

/-! ### Left-Separated Strictly Decreasing Clopen Bases and `bucketDPoset M` -/

/-- A countable left-separated, strictly decreasing, Hausdorff, clopen neighborhood base `B` on a
domain `D ⊆ ω₂^M`, discrete on `E ⊆ ω₂^M`. -/
def IsLeftSepBase (M : Set ZFSet.{u}) [TransitiveModel M] (E D B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, α ∈ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n), β = α ∨ α ∈ β) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega,
    apply B (ZFSet.pair α (zfSucc n)) ⊆ apply B (ZFSet.pair α n) ∧
    ∃ z ∈ apply B (ZFSet.pair α n), z ∉ apply B (ZFSet.pair α (zfSucc n))) ∧
  (∀ α ∈ D, ∀ β ∈ D, α ≠ β → ∃ n ∈ ZFSet.omega, β ∉ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n),
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, β ∉ apply B (ZFSet.pair α n) →
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ∩ apply B (ZFSet.pair α n) = ∅) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n), β ∈ E → β = α)

/-- Extension relation `LeftSepLe Dp Bp Dq Bq` meaning `(Dq, Bq)` extends `(Dp,
  Bp)` while preserving
traces on `Dp`, basic inclusions, and basic disjointness. -/
def LeftSepLe (Dp Bp Dq Bq : ZFSet.{u}) : Prop :=
  Dp ⊆ Dq ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ∩ Dp = apply Bp (ZFSet.pair α n)) ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
    apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
    apply Bq (ZFSet.pair β m) ⊆ apply Bq (ZFSet.pair α n)) ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
    apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
    apply Bq (ZFSet.pair β m) ∩ apply Bq (ZFSet.pair α n) = ∅)

lemma leftSepLe_refl {E D B : ZFSet.{u}} (hB : IsLeftSepBase M E D B) (hDM : D ∈ M) :
    LeftSepLe D B D B := by
  refine ⟨fun _ h => h, fun α hα n hn => ?_, fun _ _ _ _ _ _ _ _ h => h,
    fun _ _ _ _ _ _ _ _ h => h⟩
  have hSub : apply B (ZFSet.pair α n) ⊆ D :=
    ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hB.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  ext x; rw [ZFSet.mem_inter]
  exact ⟨fun h => h.1, fun h => ⟨h, hSub h⟩⟩

lemma leftSepLe_trans {D1 B1 D2 B2 D3 B3 : ZFSet.{u}}
    (h32 : LeftSepLe D2 B2 D3 B3) (h21 : LeftSepLe D1 B1 D2 B2) :
    LeftSepLe D1 B1 D3 B3 := by
  refine ⟨fun x hx => h32.1 (h21.1 hx), fun α hα n hn => ?_,
    fun α hα n hn β hβ m hm h => h32.2.2.1 α (h21.1 hα) n hn β (h21.1 hβ) m hm
      (h21.2.2.1 α hα n hn β hβ m hm h),
    fun α hα n hn β hβ m hm h => h32.2.2.2 α (h21.1 hα) n hn β (h21.1 hβ) m hm
      (h21.2.2.2 α hα n hn β hβ m hm h)⟩
  ext x; rw [ZFSet.mem_inter, ← h21.2.1 α hα n hn, ZFSet.mem_inter, ← h32.2.1 α (h21.1 hα) n hn,
    ZFSet.mem_inter]
  exact ⟨fun ⟨h3, h1⟩ => ⟨⟨h3, h21.1 h1⟩, h1⟩, fun ⟨⟨h3, _⟩, h1⟩ => ⟨h3, h1⟩⟩

/-- Antitone monotonicity along `n ∈ ω` for `IsLeftSepBase`. -/
lemma isLeftSepBase_antitone_le {E D B : ZFSet.{u}} (hB : IsLeftSepBase M E D B)
    {α : ZFSet.{u}} (hα : α ∈ D) {m n : ℕ} (hmn : m ≤ n) :
    apply B (ZFSet.pair α (zfNat.{u} n)) ⊆ apply B (ZFSet.pair α (zfNat.{u} m)) := by
  induction hmn with
  | refl => exact fun _ h => h
  | step _ ih =>
    intro x hx
    exact ih ((hB.2.2.2.1 α hα (zfNat _) (zfNat_mem_omega _)).1 hx)

/-- A condition `(D, (B₁, B₂))` in `bucketDPoset M`: common countable `D ⊆ ω₂^M`, `B₁` an
unconstrained left-separated base on `D`, and `B₂` a left-separated base on `D` discrete on
`limitOrdsOmega2 M`. -/
def IsBucketDCond (M : Set ZFSet.{u}) [TransitiveModel M] (D B₁ B₂ : ZFSet.{u}) : Prop :=
  D ∈ cntSubsetsIn M (aleph2In M) ∧
  B₁ ∈ M ∧ B₂ ∈ M ∧
  IsLeftSepBase M ∅ D B₁ ∧
  IsLeftSepBase M (limitOrdsOmega2 M) D B₂

/-- Ambient ground-model set containing all base functions on countable subsets of `ω₂^M`. -/
def bucketDBaseSpace (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cntSubsetsIn M (ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)))

lemma bucketDBaseSpace_mem : bucketDBaseSpace M ∈ M :=
  cntSubsetsIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem aleph2In_mem TransitiveModel.omega_mem)
    (cntSubsetsIn_mem aleph2In_mem))

lemma mem_bucketDBaseSpace_of_isLeftSepBase {E D B : ZFSet.{u}}
    (hDCnt : D ∈ cntSubsetsIn M (aleph2In M)) (hBM : B ∈ M) (hB : IsLeftSepBase M E D B) :
    B ∈ bucketDBaseSpace M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  obtain ⟨hDM, hDSub, hDC⟩ := (mem_cntSubsetsIn h2M).mp hDCnt
  refine (mem_cntSubsetsIn (TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hCM)).mpr
    ⟨hBM, fun z hz => ?_, ?_⟩
  · obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hz)
    obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hDM).mp hUPow
    have hUCnt : U ∈ cntSubsetsIn M (aleph2In M) :=
      (mem_cntSubsetsIn h2M).mpr ⟨hUM, fun x hx => hDSub (hUSub hx),
        isCountableIn_of_subset hUM hDM hUSub hDC⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDSub hαD, hnW⟩, hUCnt⟩
  · -- `B` is countable since `dom B = D × ω` is countable and `B` is a function!
    have hDWCnt : IsCountableIn M (ZFSet.prod D ZFSet.omega) := by
      refine hasInjectionIn_trans (TransitiveModel.prod_mem hDM hW)
        (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hDM hW hW hW hDC (hasInjectionIn_refl hW))
        (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
    let Φ := ZFSet.sep (fun pr => ∃ x ∈ ZFSet.prod D ZFSet.omega, ∃ z ∈ B,
        pr = ZFSet.pair x z ∧ ∃ U ∈ TransitiveModel.powersetIn M D, z = ZFSet.pair x U)
      (ZFSet.prod (ZFSet.prod D ZFSet.omega) B)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair x z ∧
            ∃ U ∈ ρ 3, z = ZFSet.pair x U) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.prod D ZFSet.omega, B, TransitiveModel.powersetIn M D] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact TransitiveModel.prod_mem hDM hW
          · exact hBM
          · exact TransitiveModel.powersetIn_mem hDM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDM hW) hBM)
    refine isCountableIn_of_hasSurjectionIn hBM (TransitiveModel.prod_mem hDM hW)
      ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun z hz => ?_⟩ hDWCnt
    · obtain ⟨U, hxU, hUniq⟩ := hB.1.2 x hx
      have hUPow := (ZFSet.pair_mem_prod.mp (hB.1.1 hxU)).2
      refine ⟨ZFSet.pair x U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxU⟩,
        x, hx, ZFSet.pair x U, hxU, rfl, U, hUPow, rfl⟩, fun z' hz' => ?_⟩
      obtain ⟨_, _, _, _, hz'B, hEq, U', _, rfl⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rw [hUniq U' hz'B]
    · obtain ⟨x, hx, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hz)
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩,
        x, hx, ZFSet.pair x U, hz, rfl, U, hUPow, rfl⟩⟩

/-- Definability of `IsLeftSepBase M E` as a `Definable2 M` predicate in `(D, B)`. -/
private lemma definable2_isLeftSepBase {E : ZFSet.{u}} (hEM : E ∈ M) :
    Definable2 M (fun D B => IsLeftSepBase M E D B) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0 = D`, `1 = B`, `2 = ω`, `3 = E`
      -- (1) `B` is a function `(D × ω) → 𝒫(D)`
      (∀ z ∈ ρ 1, ∃ α ∈ ρ 0, ∃ n ∈ ρ 2, ∃ U ∈ ran (ρ 1), (∀ x ∈ U, x ∈ ρ 0) ∧
        ∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ z = ZFSet.pair pr U) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∃ U ∈ ran (ρ 1), (∀ x ∈ U, x ∈ ρ 0) ∧
        (∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ ZFSet.pair pr U ∈ ρ 1) ∧
        ∀ U' ∈ ran (ρ 1), (∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ ZFSet.pair pr U' ∈ ρ 1) →
          U' = U) ∧
      -- (2)+(3)+(8) `mem_self`, `left_sep`, `E_discrete`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 →
          α ∈ U ∧ (∀ β ∈ U, β = α ∨ α ∈ β) ∧ (∀ β ∈ U, β ∈ ρ 3 → β = α)) ∧
      -- (4) `strict_antitone`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ sn ∈ ρ 2, (∀ z ∈ sn, z = n ∨ z ∈ n) ∧ n ∈ sn ∧ (∀ z ∈ n, z ∈ sn) →
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair α sn → ∀ U2 ∈ ran (ρ 1), ZFSet.pair p2 U2 ∈ ρ 1 →
          (∀ z ∈ U2, z ∈ U1) ∧ ∃ z ∈ U1, z ∉ U2) ∧
      -- (5) `separates`
      (∀ α ∈ ρ 0, ∀ β ∈ ρ 0, α ≠ β →
        ∃ n ∈ ρ 2, ∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧
          ∃ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 ∧ β ∉ U) ∧
      -- (6) `open_base`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 → ∀ β ∈ U,
          ∃ m ∈ ρ 2, ∃ pr2 ∈ dom (ρ 1), pr2 = ZFSet.pair β m ∧
            ∃ V ∈ ran (ρ 1), ZFSet.pair pr2 V ∈ ρ 1 ∧ ∀ z ∈ V, z ∈ U) ∧
      -- (7) `closed_base`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 → ∀ β ∈ ρ 0, β ∉ U →
          ∃ m ∈ ρ 2, ∃ pr2 ∈ dom (ρ 1), pr2 = ZFSet.pair β m ∧
            ∃ V ∈ ran (ρ 1), ZFSet.pair pr2 V ∈ ρ 1 ∧ ∀ z ∈ V, z ∉ U)) := by
    refine PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_
      (PureDelta0.and ?_ (PureDelta0.and ?_ ?_)))))
    · exact PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4 (PureDelta0.bex_ran 4
        ((PureDelta0.ball 0 (PureDelta0.mem 0 5)).and
          (PureDelta0.bex_dom 5 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.bex_ran 3
        ((PureDelta0.ball 0 (PureDelta0.mem 0 4)).and
          ((PureDelta0.bex_dom 4 ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5))).and
           (PureDelta0.ball_ran 4 ((PureDelta0.bex_dom 5 ((PureDelta0.isPair 4 3 0).and
             (PureDelta0.pair_mem 0 1 6))).imp (PureDelta0.eq 0 1)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          ((PureDelta0.mem 3 0).and
            ((PureDelta0.ball 0 ((PureDelta0.eq 0 4).or (PureDelta0.mem 4 0))).and
             (PureDelta0.ball 0 ((PureDelta0.mem 0 8).imp (PureDelta0.eq 0 4))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball 4
        ((((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1))))).imp
          (PureDelta0.ball_dom 4 ((PureDelta0.isPair 3 2 0).imp
            (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
              (PureDelta0.ball_dom 6 ((PureDelta0.isPair 5 3 0).imp
                (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
                  ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
                    (PureDelta0.bex 2 (PureDelta0.mem 0 1).not)))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 4 (PureDelta0.bex_dom 4 ((PureDelta0.isPair 3 1 0).and
          (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 3 0).not)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex_dom 7
            ((PureDelta0.isPair 2 1 0).and (PureDelta0.bex_ran 8
              ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.ball 0 (PureDelta0.mem 0 5)))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 1).not.imp
            (PureDelta0.bex 7 (PureDelta0.bex_dom 7 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 1 0 9).and
                (PureDelta0.ball 0 (PureDelta0.mem 0 5).not)))))))))))))
  have hD2 := hRaw.toDefinable2 (M := M) [ZFSet.omega, E] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  refine hD2.of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    IsLeftSepBase]
  let D := ρ 0; let B := ρ 1
  have hDM : D ∈ M := hρ 0; have hBM : B ∈ M := hρ 1
  have hFuncIff : ((∀ z ∈ B, ∃ α ∈ D, ∃ n ∈ ZFSet.omega, ∃ U ∈ ran B, (∀ x ∈ U, x ∈ D) ∧
        ∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ z = ZFSet.pair pr U) ∧
      (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∃ U ∈ ran B, (∀ x ∈ U, x ∈ D) ∧
        (∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ ZFSet.pair pr U ∈ B) ∧
        ∀ U' ∈ ran B, (∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ ZFSet.pair pr U' ∈ B) → U' = U)) ↔
      ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B := by
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun z hz => ?_, fun pr hpr => ?_⟩
      · obtain ⟨α, hαD, n, hnW, U, hURan, hUSub, p, _, rfl, rfl⟩ := h1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr ⟨hT (ran_mem hBM) hURan, hUSub⟩⟩
      · obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
        obtain ⟨U, _, _, ⟨_, _, rfl, hMem⟩, hUniq⟩ := h2 α hαD n hnW
        exact ⟨U, hMem, fun U' hU' =>
          hUniq U' (mem_ran.mpr ⟨_, hU'⟩) ⟨_, mem_dom.mpr ⟨U', hU'⟩, rfl, hU'⟩⟩
    · intro hF
      refine ⟨fun z hz => ?_, fun α hαD n hnW => ?_⟩
      · obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
        obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
        exact ⟨α, hαD, n, hnW, U, mem_ran.mpr ⟨_, hz⟩,
          ((TransitiveModel.mem_powersetIn hDM).mp hUPow).2,
          ZFSet.pair α n, mem_dom.mpr ⟨U, hz⟩, rfl, rfl⟩
      · obtain ⟨U, hMem, hUniq⟩ := hF.2 (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩)
        exact ⟨U, mem_ran.mpr ⟨_, hMem⟩,
          ((TransitiveModel.mem_powersetIn hDM).mp (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2,
          ⟨_, mem_dom.mpr ⟨U, hMem⟩, rfl, hMem⟩,
          fun U' _ ⟨_, _, rfl, hU'⟩ => hUniq U' hU'⟩
  have hSuccIff : ∀ n sn : ZFSet.{u},
      ((∀ z ∈ sn, z = n ∨ z ∈ n) ∧ n ∈ sn ∧ ∀ z ∈ n, z ∈ sn) ↔ sn = zfSucc n := by
    intro n sn; constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
      refine ⟨fun hz => h1 z hz, fun hz => ?_⟩
      rcases hz with rfl | hz
      · exact h2
      · exact h3 z hz
    · intro h; rw [h]
      exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self n, fun z hz =>
        mem_zfSucc.mpr (Or.inr hz)⟩
  have hApp : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ZFSet.pair α n ∈ dom B ∧ apply B (ZFSet.pair α n) ∈ ran B ∧
        ZFSet.pair (ZFSet.pair α n) (apply B (ZFSet.pair α n)) ∈ B ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ B ↔ U = apply B (ZFSet.pair α n) := by
    intro hF α hα n hn
    have hp : ZFSet.pair α n ∈ dom B := dom_eq_of_isFunc hF ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hm := pair_apply_mem (isFunction_of_isFunc hF) hp
    exact ⟨hp, mem_ran.mpr ⟨_, hm⟩, hm,
      fun U => ⟨fun h => (isFunction_of_isFunc hF).2 _ U _ h hm, fun h => h ▸ hm⟩⟩
  rw [← and_assoc]
  constructor
  · rintro ⟨hFraw, h238, h4, h5, h6, h7⟩
    have hF := hFuncIff.mp hFraw
    have hA := hApp hF
    refine ⟨hF, fun α hα n hn => ?_, fun α hα n hn => ?_, fun α hα n hn => ?_,
      fun α hα β hβ hne => ?_, fun α hα n hn β hβU => ?_, fun α hα n hn β hβD hβNot => ?_,
      fun α hα n hn => ?_⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).1
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).2.1
    · obtain ⟨hp1, hU1, hM1, _⟩ := hA α hα n hn
      obtain ⟨hp2, hU2, hM2, _⟩ := hA α hα (zfSucc n) (zfSucc_mem_omega hn)
      exact h4 α hα n hn (zfSucc n) (zfSucc_mem_omega hn) ((hSuccIff n _).mpr rfl)
        _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hU2 hM2
    · obtain ⟨n, hnW, _, _, rfl, U, _, hMem, hNot⟩ := h5 α hα β hβ hne
      exact ⟨n, hnW, ((hA α hα n hnW).2.2.2 U).mp hMem ▸ hNot⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
        (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2 hβU
      obtain ⟨m, hmW, _, _, rfl, V, _, hVMem, hVSub⟩ := h6 α hα n hn _ hp rfl _ hU hMem β hβU
      exact ⟨m, hmW, ((hA β hβD m hmW).2.2.2 V).mp hVMem ▸ hVSub⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      obtain ⟨m, hmW, _, _, rfl, V, _, hVMem, hVDisj⟩ := h7 α hα n hn _ hp rfl _ hU hMem β hβD hβNot
      refine ⟨m, hmW, ZFSet.ext fun z => ?_⟩
      simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      rw [← ((hA β hβD m hmW).2.2.2 V).mp hVMem]
      exact hVDisj z
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).2.2
  · rintro ⟨hF, hSelf, hLeft, hStrict, hSep, hOpen, hClosed, hDisc⟩
    have hA := hApp hF
    refine ⟨hFuncIff.mpr hF, ?_, ?_, ?_, ?_, ?_⟩
    · intro α hα n hn _ _ rfl U _ hMem
      rw [((hA α hα n hn).2.2.2 U).mp hMem]
      exact ⟨hSelf α hα n hn, hLeft α hα n hn, hDisc α hα n hn⟩
    · intro α hα n hn sn hsn hSucc _ _ rfl U1 _ hM1 _ _ rfl U2 _ hM2
      have hsnEq := (hSuccIff n sn).mp hSucc
      subst hsnEq
      rw [((hA α hα n hn).2.2.2 U1).mp hM1, ((hA α hα (zfSucc n) hsn).2.2.2 U2).mp hM2]
      exact hStrict α hα n hn
    · intro α hα β hβ hne
      obtain ⟨n, hnW, hNot⟩ := hSep α hα β hβ hne
      obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hnW
      exact ⟨n, hnW, _, hp, rfl, _, hU, hMem, hNot⟩
    · intro α hα n hn _ _ rfl U _ hMem β hβU
      have hUEq := ((hA α hα n hn).2.2.2 U).mp hMem
      subst hUEq
      have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
        (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2 hβU
      obtain ⟨m, hmW, hSub⟩ := hOpen α hα n hn β hβU
      obtain ⟨hp, hV, hVMem, _⟩ := hA β hβD m hmW
      exact ⟨m, hmW, _, hp, rfl, _, hV, hVMem, hSub⟩
    · intro α hα n hn _ _ rfl U _ hMem β hβD hβNot
      have hUEq := ((hA α hα n hn).2.2.2 U).mp hMem
      subst hUEq
      obtain ⟨m, hmW, hDisj⟩ := hClosed α hα n hn β hβD hβNot
      obtain ⟨hp, hV, hVMem, _⟩ := hA β hβD m hmW
      exact ⟨m, hmW, _, hp, rfl, _, hV, hVMem, fun z hzV hzU =>
        ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨hzV, hzU⟩)⟩

/-- Helper for `definable4_leftSepLe_pair`: `PureDelta0`-definability of the expanded
`LeftSepLe` predicate on `(Dp, Bp, Dq, Bq)`. -/
private lemma definable4_leftSepLe_pred :
    DefinablePred M (fun ρ =>
      (∀ x ∈ ρ 0, x ∈ ρ 2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 1), ZFSet.pair pr Up ∈ ρ 1 →
        ∀ Uq ∈ ran (ρ 3), ZFSet.pair pr Uq ∈ ρ 3 →
          (∀ z ∈ Uq, z ∈ ρ 0 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 0)) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ β ∈ ρ 0, ∀ m ∈ ZFSet.omega,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ β ∈ ρ 0, ∀ m ∈ ZFSet.omega,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∉ U2)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLeRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ x ∈ ρ 0, x ∈ ρ 2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 1), ZFSet.pair pr Up ∈ ρ 1 →
        ∀ Uq ∈ ran (ρ 3), ZFSet.pair pr Uq ∈ ρ 3 →
          (∀ z ∈ Uq, z ∈ ρ 0 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 0)) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ β ∈ ρ 0, ∀ m ∈ ρ 4,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ β ∈ ρ 0, ∀ m ∈ ρ 4,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∉ U2)) := by
    refine PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_ ?_))
    · exact PureDelta0.ball 0 (PureDelta0.mem 0 3)
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 2 0 8).imp
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 2))).and
             (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 6)))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 2 (PureDelta0.ball 7
        (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
          (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
              (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
                ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).imp
                  (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 4 0 12).imp
                    (PureDelta0.ball_ran 12 ((PureDelta0.pair_mem 3 0 13).imp
                      (PureDelta0.ball 0 (PureDelta0.mem 0 2))))))))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 2 (PureDelta0.ball 7
        (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
          (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
              (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
                ((PureDelta0.ball 0 (PureDelta0.mem 0 3).not).imp
                  (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 4 0 12).imp
                    (PureDelta0.ball_ran 12 ((PureDelta0.pair_mem 3 0 13).imp
                      (PureDelta0.ball 0 (PureDelta0.mem 0 2).not)))))))))))))))))
  have hD0 : DefinablePred M (fun ρ =>
      (∀ x ∈ ρ 1, x ∈ ρ 3) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ pr ∈ dom (ρ 2), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 2), ZFSet.pair pr Up ∈ ρ 2 →
        ∀ Uq ∈ ran (ρ 4), ZFSet.pair pr Uq ∈ ρ 4 →
          (∀ z ∈ Uq, z ∈ ρ 1 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 1)) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ β ∈ ρ 1, ∀ m ∈ ρ 0,
        ∀ p1 ∈ dom (ρ 2), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 2), ZFSet.pair p1 U1 ∈ ρ 2 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 2), ZFSet.pair p2 V1 ∈ ρ 2 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 4), ZFSet.pair p1 U2 ∈ ρ 4 →
        ∀ V2 ∈ ran (ρ 4), ZFSet.pair p2 V2 ∈ ρ 4 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ β ∈ ρ 1, ∀ m ∈ ρ 0,
        ∀ p1 ∈ dom (ρ 2), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 2), ZFSet.pair p1 U1 ∈ ρ 2 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 2), ZFSet.pair p2 V1 ∈ ρ 2 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 4), ZFSet.pair p1 U2 ∈ ρ 4 →
        ∀ V2 ∈ ran (ρ 4), ZFSet.pair p2 V2 ∈ ρ 4 → ∀ z ∈ V2, z ∉ U2)) :=
    (hLeRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n)
  exact (hD0.spec hW).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]

/-- Definability of `LeftSepLe` as a `Definable2 M` predicate on pairs `(D, B)` (encoded via
`(Dp, Bp)` and `(Dq, Bq)` when `Bp, Bq` are functions). -/
private lemma definable4_leftSepLe_pair :
    Definable2 M (fun q p =>
      ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ bucketDBaseSpace M, ∃ Bq2 ∈ bucketDBaseSpace M,
      ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ bucketDBaseSpace M, ∃ Bp2 ∈ bucketDBaseSpace M,
        q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
        IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
        IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
        LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) (limitOrdsOmega2_mem (M := M))
  have hLePred := definable4_leftSepLe_pred (M := M)
  have hLeIff : ∀ {E Dp Bp Dq Bq : ZFSet.{u}},
      IsLeftSepBase M E Dp Bp → IsLeftSepBase M E Dq Bq →
      (((∀ x ∈ Dp, x ∈ Dq) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ pr ∈ dom Bp, pr = ZFSet.pair α n →
         ∀ Up ∈ ran Bp, ZFSet.pair pr Up ∈ Bp → ∀ Uq ∈ ran Bq, ZFSet.pair pr Uq ∈ Bq →
           (∀ z ∈ Uq, z ∈ Dp → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ Dp)) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
         ∀ p1 ∈ dom Bp, p1 = ZFSet.pair α n → ∀ U1 ∈ ran Bp, ZFSet.pair p1 U1 ∈ Bp →
         ∀ p2 ∈ dom Bp, p2 = ZFSet.pair β m → ∀ V1 ∈ ran Bp, ZFSet.pair p2 V1 ∈ Bp →
         (∀ z ∈ V1, z ∈ U1) →
         ∀ U2 ∈ ran Bq, ZFSet.pair p1 U2 ∈ Bq →
         ∀ V2 ∈ ran Bq, ZFSet.pair p2 V2 ∈ Bq → ∀ z ∈ V2, z ∈ U2) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
         ∀ p1 ∈ dom Bp, p1 = ZFSet.pair α n → ∀ U1 ∈ ran Bp, ZFSet.pair p1 U1 ∈ Bp →
         ∀ p2 ∈ dom Bp, p2 = ZFSet.pair β m → ∀ V1 ∈ ran Bp, ZFSet.pair p2 V1 ∈ Bp →
         (∀ z ∈ V1, z ∉ U1) →
         ∀ U2 ∈ ran Bq, ZFSet.pair p1 U2 ∈ Bq →
         ∀ V2 ∈ ran Bq, ZFSet.pair p2 V2 ∈ Bq → ∀ z ∈ V2, z ∉ U2)) ↔
      LeftSepLe Dp Bp Dq Bq) := by
    intro E Dp Bp Dq Bq hBp hBq
    have hApp : ∀ {D B : ZFSet.{u}}, IsLeftSepBase M E D B → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ZFSet.pair α n ∈ dom B ∧ apply B (ZFSet.pair α n) ∈ ran B ∧
        ZFSet.pair (ZFSet.pair α n) (apply B (ZFSet.pair α n)) ∈ B ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ B ↔ U = apply B (ZFSet.pair α n) := by
      intro D B hB α hα n hn
      have hp : ZFSet.pair α n ∈ dom B := dom_eq_of_isFunc hB.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
      have hm := pair_apply_mem (isFunction_of_isFunc hB.1) hp
      exact ⟨hp, mem_ran.mpr ⟨_, hm⟩, hm,
        fun U => ⟨fun h => (isFunction_of_isFunc hB.1).2 _ U _ h hm, fun h => h ▸ hm⟩⟩
    unfold LeftSepLe
    rw [ZFSet.subset_def]
    refine and_congr_right fun hSub => ?_
    refine and_congr ?_ (and_congr ?_ ?_)
    · constructor
      · intro h α hα n hn
        obtain ⟨hp, hUp, hMp, _⟩ := hApp hBp α hα n hn
        obtain ⟨_, hUq, hMq, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨h1, h2⟩ := h α hα n hn _ hp rfl _ hUp hMp _ hUq hMq
        ext z; rw [ZFSet.mem_inter]
        exact ⟨fun ⟨hz1, hz2⟩ => h1 z hz1 hz2, fun hz => h2 z hz⟩
      · intro h α hα n hn _ _ rfl Up _ hMp Uq _ hMq
        rw [((hApp hBp α hα n hn).2.2.2 Up).mp hMp,
          ((hApp hBq α (hSub α hα) n hn).2.2.2 Uq).mp hMq, ← h α hα n hn]
        exact ⟨fun z hz1 hz2 => ZFSet.mem_inter.mpr ⟨hz1, hz2⟩, fun z hz => ZFSet.mem_inter.mp hz⟩
    · constructor
      · intro h α hα n hn β hβ m hm hInc
        obtain ⟨hp1, hU1, hM1, _⟩ := hApp hBp α hα n hn
        obtain ⟨hp2, hV1, hN1, _⟩ := hApp hBp β hβ m hm
        obtain ⟨_, hU2, hM2, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨_, hV2, hN2, _⟩ := hApp hBq β (hSub β hβ) m hm
        exact h α hα n hn β hβ m hm _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hV1 hN1 hInc _ hU2 hM2 _ hV2 hN2
      · intro h α hα n hn β hβ m hm _ _ rfl U1 _ hM1 _ _ rfl V1 _ hN1 hInc U2 _ hM2 V2 _ hN2
        rw [((hApp hBp α hα n hn).2.2.2 U1).mp hM1,
          ((hApp hBp β hβ m hm).2.2.2 V1).mp hN1] at hInc
        rw [((hApp hBq α (hSub α hα) n hn).2.2.2 U2).mp hM2,
          ((hApp hBq β (hSub β hβ) m hm).2.2.2 V2).mp hN2]
        exact h α hα n hn β hβ m hm hInc
    · constructor
      · intro h α hα n hn β hβ m hm hDisj
        obtain ⟨hp1, hU1, hM1, _⟩ := hApp hBp α hα n hn
        obtain ⟨hp2, hV1, hN1, _⟩ := hApp hBp β hβ m hm
        obtain ⟨_, hU2, hM2, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨_, hV2, hN2, _⟩ := hApp hBq β (hSub β hβ) m hm
        ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        exact h α hα n hn β hβ m hm _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hV1 hN1
          (fun w hw1 hw2 => ZFSet.notMem_empty w (hDisj ▸ ZFSet.mem_inter.mpr ⟨hw1, hw2⟩))
          _ hU2 hM2 _ hV2 hN2 z
      · intro h α hα n hn β hβ m hm _ _ rfl U1 _ hM1 _ _ rfl V1 _ hN1 hDisj
          U2 _ hM2 V2 _ hN2 z hzV hzU
        have hD : apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ := by
          ext w; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
          rw [← ((hApp hBp α hα n hn).2.2.2 U1).mp hM1,
            ← ((hApp hBp β hβ m hm).2.2.2 V1).mp hN1]
          exact hDisj w
        have hD2 := h α hα n hn β hβ m hm hD
        rw [((hApp hBq α (hSub α hα) n hn).2.2.2 U2).mp hM2] at hzU
        rw [((hApp hBq β (hSub β hβ) m hm).2.2.2 V2).mp hN2] at hzV
        exact ZFSet.notMem_empty z (hD2 ▸ ZFSet.mem_inter.mpr ⟨hzV, hzU⟩)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  -- Indices inside 6 binders `Dq(5), Bq1(4), Bq2(3), Dp(2), Bp1(1), Bp2(0), q(6), p(7)`:
  refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCM
      (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 6 | 1 => 5 | 2 => 4 | 3 => 3 | n => n)).and
        ((hTriple.reindex (fun | 0 => 7 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
        ((hL0.reindex (fun | 0 => 5 | 1 => 4 | n => n)).and
        ((hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        ((hLE.reindex (fun | 0 => 5 | 1 => 3 | n => n)).and
        ((hLePred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 5 | 3 => 4 | n => n)).and
         (hLePred.reindex (fun | 0 => 2 | 1 => 0 | 2 => 5 | 3 => 3 | n => n))))))))))))))).of_iff
    fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine exists_congr fun Dq => and_congr_right fun _ =>
    exists_congr fun Bq1 => and_congr_right fun _ =>
    exists_congr fun Bq2 => and_congr_right fun _ =>
    exists_congr fun Dp => and_congr_right fun _ =>
    exists_congr fun Bp1 => and_congr_right fun _ =>
    exists_congr fun Bp2 => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun hBp1 => and_congr_right fun hBq1 =>
    and_congr_right fun hBp2 => and_congr_right fun hBq2 =>
    and_congr (hLeIff hBp1 hBq1) (hLeIff hBp2 hBq2)

/-- The empty base condition `(∅, (∅, ∅))` satisfies `IsBucketDCond`. -/
lemma isBucketDCond_empty : IsBucketDCond M ∅ ∅ ∅ := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn aleph2In_mem).mpr ⟨h0M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      isCountableIn_empty⟩
  have hEmptyBase : ∀ E : ZFSet.{u}, IsLeftSepBase M E ∅ ∅ := fun E =>
    ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun pr hpr =>
        (ZFSet.notMem_empty _ (ZFSet.mem_prod.mp hpr).choose_spec.1).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  exact ⟨h0Cnt, h0M, h0M, hEmptyBase ∅, hEmptyBase (limitOrdsOmega2 M)⟩

/-- **The Unified Bucket D Forcing Poset `bucketDPoset M`:** conditions are `(D, (B₁, B₂))` where
`D ⊆ ω₂^M` is countable, `B₁` is a left-separated clopen base on `D`, and `B₂` is a left-separated
clopen base on `D` discrete on `limitOrdsOmega2 M`. -/
def bucketDPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := ZFSet.sep (fun p => ∃ D ∈ cntSubsetsIn M (aleph2In M),
      ∃ B₁ ∈ bucketDBaseSpace M, ∃ B₂ ∈ bucketDBaseSpace M,
        p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
        IsLeftSepBase M ∅ D B₁ ∧ IsLeftSepBase M (limitOrdsOmega2 M) D B₂)
    (ZFSet.prod (cntSubsetsIn M (aleph2In M))
      (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)))
  le := ZFSet.sep (fun pr => ∃ q ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)),
      ∃ p ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)),
        pr = ZFSet.pair q p ∧
        ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ bucketDBaseSpace M, ∃ Bq2 ∈ bucketDBaseSpace M,
        ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ bucketDBaseSpace M, ∃ Bp2 ∈ bucketDBaseSpace M,
          q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
          IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
          IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
          LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2)
    (ZFSet.prod
      (ZFSet.prod (cntSubsetsIn M (aleph2In M)) (ZFSet.prod (bucketDBaseSpace M)
        (bucketDBaseSpace M)))
      (ZFSet.prod (cntSubsetsIn M (aleph2In M)) (ZFSet.prod (bucketDBaseSpace M)
        (bucketDBaseSpace M))))
  one := ZFSet.pair ∅ (ZFSet.pair ∅ ∅)
  P_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
    have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
    have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
    have hLE := definable2_isLeftSepBase (M := M) (limitOrdsOmega2_mem (M := M))
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD1 : Definable1 M (fun p => ∃ D ∈ cntSubsetsIn M (aleph2In M),
        ∃ B₁ ∈ bucketDBaseSpace M, ∃ B₂ ∈ bucketDBaseSpace M,
          p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
          IsLeftSepBase M ∅ D B₁ ∧ IsLeftSepBase M (limitOrdsOmega2 M) D B₂) :=
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1
      (TransitiveModel.prod_mem hCM (TransitiveModel.prod_mem hBM hBM))
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hAmbM := TransitiveModel.prod_mem (cntSubsetsIn_mem (M := M) aleph2In_mem)
      (TransitiveModel.prod_mem (bucketDBaseSpace_mem (M := M)) (bucketDBaseSpace_mem (M := M)))
    have hLe2 := definable4_leftSepLe_pair (M := M)
    have hD1 : Definable1 M (fun pr =>
        ∃ q ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
          (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)),
        ∃ p ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
          (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)),
          pr = ZFSet.pair q p ∧
          ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ bucketDBaseSpace M,
            ∃ Bq2 ∈ bucketDBaseSpace M,
          ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ bucketDBaseSpace M,
            ∃ Bp2 ∈ bucketDBaseSpace M,
            q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
            IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
            IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧
              IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
            LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2) :=
      (DefinablePred.bex_const hT hAmbM (DefinablePred.bex_const hT hAmbM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (hLe2.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hAmbM hAmbM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))
  one_mem_P := by
    obtain ⟨h0C, h0M, _, hB1, hB2⟩ := isBucketDCond_empty (M := M)
    have h0B : (∅ : ZFSet.{u}) ∈ bucketDBaseSpace M :=
      mem_bucketDBaseSpace_of_isLeftSepBase h0C h0M hB1
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0C, ZFSet.pair_mem_prod.mpr ⟨h0B, h0B⟩⟩,
      ∅, h0C, ∅, h0B, ∅, h0B, rfl, hB1, hB2⟩
  le_subset := by
    intro pr hpr
    obtain ⟨_, q, hqA, p, hpA, rfl, Dq, hDq, Bq1, hBq1, Bq2, hBq2,
      Dp, hDp, Bp1, hBp1, Bp2, hBp2, hqEq, hpEq, hL1p, hL1q, hL2p, hL2q, _, _⟩ :=
        ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hqA, Dq, hDq, Bq1, hBq1, Bq2, hBq2, hqEq, hL1q, hL2q⟩,
       ZFSet.mem_sep.mpr ⟨hpA, Dp, hDp, Bp1, hBp1, Bp2, hBp2, hpEq, hL1p, hL2p⟩⟩
  le_refl := by
    intro p hp
    obtain ⟨hpA, D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩ := ZFSet.mem_sep.mp hp
    have hDM := ((mem_cntSubsetsIn aleph2In_mem).mp hDC).1
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpA, hpA⟩,
      _, hpA, _, hpA, rfl, D, hDC, B1, hB1, B2, hB2, D, hDC, B1, hB1, B2, hB2,
      rfl, rfl, hL1, hL1, hL2, hL2, leftSepLe_refl hL1 hDM, leftSepLe_refl hL2 hDM⟩
  le_trans := by
    intro r q p hrq hqp
    obtain ⟨_, _, hrA, _, hqA, hE1, Dr, hDr, Br1, hBr1, Br2, hBr2,
      Dq, hDq, Bq1, hBq1, Bq2, hBq2, hrEq, hqEq, hL1q, hL1r, hL2q, hL2r, hLe1rq, hLe2rq⟩ :=
      ZFSet.mem_sep.mp hrq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, hpA, hE2, Dq', _, Bq1', _, Bq2', _,
      Dp, hDp, Bp1, hBp1, Bp2, hBp2, hqEq', hpEq, hL1p, _, hL2p, _, hLe1qp, hLe2qp⟩ :=
      ZFSet.mem_sep.mp hqp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, hBB⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hqEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hBB
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrA, hpA⟩,
      _, hrA, _, hpA, rfl, Dr, hDr, Br1, hBr1, Br2, hBr2, Dp, hDp, Bp1, hBp1, Bp2, hBp2,
      hrEq, hpEq, hL1p, hL1r, hL2p, hL2r,
      leftSepLe_trans hLe1rq hLe1qp, leftSepLe_trans hLe2rq hLe2qp⟩
  le_one := by
    intro q hq
    obtain ⟨hqA, Dq, hDq, Bq1, hBq1, Bq2, hBq2, rfl, hL1q, hL2q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨h0C, h0M, _, hL10, hL20⟩ := isBucketDCond_empty (M := M)
    have h0B : (∅ : ZFSet.{u}) ∈ bucketDBaseSpace M :=
      mem_bucketDBaseSpace_of_isLeftSepBase h0C h0M hL10
    have h0A := ZFSet.pair_mem_prod.mpr ⟨h0C, ZFSet.pair_mem_prod.mpr ⟨h0B, h0B⟩⟩
    have hLeEmpty : ∀ Bq, LeftSepLe ∅ ∅ Dq Bq := fun Bq =>
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqA, h0A⟩,
      _, hqA, _, h0A, rfl, Dq, hDq, Bq1, hBq1, Bq2, hBq2, ∅, h0C, ∅, h0B, ∅, h0B,
      rfl, rfl, hL10, hL1q, hL20, hL2q, hLeEmpty Bq1, hLeEmpty Bq2⟩

lemma mem_bucketDPoset_P {p : ZFSet.{u}} :
    p ∈ (bucketDPoset M).P ↔ ∃ D B₁ B₂, p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
      IsBucketDCond M D B₁ B₂ := by
  have hT := TransitiveModel.trans (M := M)
  unfold bucketDPoset; dsimp only
  constructor
  · intro hp
    obtain ⟨_, D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩ := ZFSet.mem_sep.mp hp
    exact ⟨D, B1, B2, rfl, hDC, hT bucketDBaseSpace_mem hB1, hT bucketDBaseSpace_mem hB2, hL1, hL2⟩
  · rintro ⟨D, B1, B2, rfl, hDC, hB1M, hB2M, hL1, hL2⟩
    have hB1 := mem_bucketDBaseSpace_of_isLeftSepBase hDC hB1M hL1
    have hB2 := mem_bucketDBaseSpace_of_isLeftSepBase hDC hB2M hL2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDC, ZFSet.pair_mem_prod.mpr ⟨hB1, hB2⟩⟩,
      D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩

lemma le_bucketDPoset_iff {Dq Bq1 Bq2 Dp Bp1 Bp2 : ZFSet.{u}} :
    (bucketDPoset M).Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2))
      (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) ↔
    IsBucketDCond M Dp Bp1 Bp2 ∧ IsBucketDCond M Dq Bq1 Bq2 ∧
    LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2 := by
  have hT := TransitiveModel.trans (M := M)
  unfold ForcingPoset.Le bucketDPoset
  dsimp only
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, _, _, _, _, hEq, Dq', hDq', Bq1', hBq1', Bq2', hBq2',
      Dp', hDp', Bp1', hBp1', Bp2', hBp2', hqEq, hpEq, hL1p, hL1q, hL2p, hL2q, hLe1, hLe2⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, hqB⟩ := ZFSet.pair_inj.mp (h1.trans hqEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqB
    obtain ⟨rfl, hpB⟩ := ZFSet.pair_inj.mp (h2.trans hpEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpB
    exact ⟨⟨hDp', hT bucketDBaseSpace_mem hBp1', hT bucketDBaseSpace_mem hBp2', hL1p, hL2p⟩,
      ⟨hDq', hT bucketDBaseSpace_mem hBq1', hT bucketDBaseSpace_mem hBq2', hL1q, hL2q⟩,
      hLe1, hLe2⟩
  · rintro ⟨⟨hDp, hBp1M, hBp2M, hL1p, hL2p⟩, ⟨hDq, hBq1M, hBq2M, hL1q, hL2q⟩, hLe1, hLe2⟩
    have hBp1 := mem_bucketDBaseSpace_of_isLeftSepBase hDp hBp1M hL1p
    have hBp2 := mem_bucketDBaseSpace_of_isLeftSepBase hDp hBp2M hL2p
    have hBq1 := mem_bucketDBaseSpace_of_isLeftSepBase hDq hBq1M hL1q
    have hBq2 := mem_bucketDBaseSpace_of_isLeftSepBase hDq hBq2M hL2q
    have hqA := ZFSet.pair_mem_prod.mpr ⟨hDq, ZFSet.pair_mem_prod.mpr ⟨hBq1, hBq2⟩⟩
    have hpA := ZFSet.pair_mem_prod.mpr ⟨hDp, ZFSet.pair_mem_prod.mpr ⟨hBp1, hBp2⟩⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hqA, hpA⟩, _, hqA, _, hpA, rfl,
      Dq, hDq, Bq1, hBq1, Bq2, hBq2, Dp, hDp, Bp1, hBp1, Bp2, hBp2,
      rfl, rfl, hL1p, hL1q, hL2p, hL2q, hLe1, hLe2⟩

/-- Under `GCHIn M`, `bucketDPoset M` has cardinality at most `ℵ₂^M`. -/
lemma bucketDPoset_P_size (hGCH : GCHIn M) :
    HasInjectionIn M (bucketDPoset M).P (aleph2In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_alephNatIn 1
  have ⟨h2Reg, hW2Lt⟩ := isRegularCardinalIn_cardSuccIn h1M (isCardinalIn_alephNatIn 1) hW1
  have hW2 : ZFSet.omega.{u} ⊆ aleph2In M := h2Reg.1.1.isTransitive _ hW2Lt
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hCInj2 : HasInjectionIn M (cntSubsetsIn M (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h2M h2Reg hW2Lt h2M (hasInjectionIn_refl h2M)
  have h22Inj2 : HasInjectionIn M (ZFSet.prod (aleph2In M) (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_card_prod_self h2M h2Reg.1 hW2
  have hProd1 : HasInjectionIn M (ZFSet.prod (aleph2In M) ZFSet.omega) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h2M hW) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M hW h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_of_subset hW hW2)) h22Inj2
  have hX := ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M))
  have hXM : ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)) ∈ M :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hCM
  have hXInj2 : HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)))
      (aleph2In M) :=
    hasInjectionIn_trans hXM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h2M hW) hCM h2M h2M hProd1 hCInj2) h22Inj2
  have hBInj2 : HasInjectionIn M (bucketDBaseSpace M) (aleph2In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h2M h2Reg hW2Lt hXM hXInj2
  have hBBInj2 : HasInjectionIn M
      (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem bucketDBaseSpace_mem bucketDBaseSpace_mem)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map bucketDBaseSpace_mem bucketDBaseSpace_mem h2M h2M hBInj2 hBInj2)
      h22Inj2
  have hAmbInj2 : HasInjectionIn M
      (ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (bucketDBaseSpace M) (bucketDBaseSpace M))) (aleph2In M) :=
    hasInjectionIn_trans
      (TransitiveModel.prod_mem hCM
        (TransitiveModel.prod_mem bucketDBaseSpace_mem bucketDBaseSpace_mem))
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hCM
        (TransitiveModel.prod_mem bucketDBaseSpace_mem bucketDBaseSpace_mem) h2M h2M hCInj2 hBBInj2)
      h22Inj2
  exact hasInjectionIn_trans (bucketDPoset M).P_mem
    (TransitiveModel.prod_mem hCM
      (TransitiveModel.prod_mem bucketDBaseSpace_mem bucketDBaseSpace_mem))
    h2M (hasInjectionIn_of_subset (bucketDPoset M).P_mem
      (by unfold bucketDPoset; dsimp only; exact ZFSet.sep_subset)) hAmbInj2

/-! ### Countable Closure of `bucketDPoset M` -/

/-- The union of an `ω`-indexed family of countable sets in `M` is countable in `M`. -/
lemma isCountableIn_sUnion_omega {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFn : IsFunction F) (hFdom : dom F = ZFSet.omega)
    (hFCnt : ∀ n ∈ ZFSet.omega, IsCountableIn M (apply F n)) :
    IsCountableIn M (ZFSet.sUnion (ran F)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  -- For each `n ∈ ω`, pick an injection `e_n : apply F n ↪ ω` using `TransitiveModel.choice`!
  let InjSet := ZFSet.sep (fun e => ∃ a ∈ ran F, IsInjection a ZFSet.omega e)
    (TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.sUnion (ran F)) ZFSet.omega))
  have hInjSetM : InjSet ∈ M := by
    have hD : Definable1 M (fun e => ∃ a ∈ ran F, IsInjection a ZFSet.omega e) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ran (ρ 1),
            (∀ z ∈ ρ 0, ∃ x ∈ a, ∃ y ∈ ρ 2, z = ZFSet.pair x y) ∧
            (∀ x ∈ a, ∃ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 0 ∧
              ∀ y' ∈ ρ 2, ZFSet.pair x y' ∈ ρ 0 → y' = y) ∧
            (∀ x1 ∈ a, ∀ x2 ∈ a, ∀ y ∈ ρ 2,
              ZFSet.pair x1 y ∈ ρ 0 → ZFSet.pair x2 y ∈ ρ 0 → x1 = x2)) :=
        PureDelta0.bex_ran 1
          ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and
           ((PureDelta0.ball 0 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
              (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
            (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 5
              ((PureDelta0.pair_mem 2 0 4).imp
                ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [F, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      refine hD1.of_iff fun ρ _ => ?_
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsInjection, ZFSet.IsFunc]
      refine exists_congr fun a => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨fun z hz => let ⟨x, hx, y, hy, hE⟩ := h1 z hz
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun x hx => ?_⟩, h3⟩
        obtain ⟨y, hy, hxy, hu⟩ := h2 x hx
        exact ⟨y, hxy, fun y' hy' => hu y' (by
          obtain ⟨_, _, _, hy', hE⟩ := h1 _ hy'
          exact (ZFSet.pair_inj.mp hE).2 ▸ hy') hy'⟩
      · rintro ⟨⟨h1, h2⟩, h3⟩
        refine ⟨fun z hz => ZFSet.mem_prod.mp (h1 hz), fun x hx => ?_, h3⟩
        obtain ⟨y, hxy, hu⟩ := h2 x hx
        exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hxy)).2, hxy, fun y' _ hy' => hu y' hy'⟩
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hW))
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hInjSetM
  have hExInj : ∀ n ∈ ZFSet.omega, ∃ e ∈ InjSet, IsInjection (apply F n) ZFSet.omega e := by
    intro n hnW
    obtain ⟨e, heM, heInj⟩ := hFCnt n hnW
    have haRan : apply F n ∈ ran F :=
      mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnW)⟩
    have heSub : e ⊆ ZFSet.prod (ZFSet.sUnion (ran F)) ZFSet.omega := fun z hz => by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨apply F n, haRan, hx⟩, hy⟩
    exact ⟨e, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hUM hW)).mpr ⟨heM, heSub⟩, apply F n, haRan, heInj⟩, heInj⟩
  -- Map `x ∈ ⋃ ran F` to `(n, e_n(x)) ∈ ω × ω` where `n` is least with `x ∈ apply F n`!
  let Φ := ZFSet.sep (fun pr => ∃ x ∈ ZFSet.sUnion (ran F),
      ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, pr = ZFSet.pair x (ZFSet.pair n k) ∧
        (∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a ∧
          (∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a') ∧
          ∃ ι ∈ θ, ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e ∧
            (∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e') ∧
            ZFSet.pair x k ∈ e))
    (ZFSet.prod (ZFSet.sUnion (ran F)) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hΦM : Φ ∈ M := by
    have hInj2 : Definable2 M (fun a e => IsInjection a ZFSet.omega e) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ ρ 2, z = ZFSet.pair x y) ∧
          (∀ x ∈ ρ 0, ∃ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 1 ∧
            ∀ y' ∈ ρ 2, ZFSet.pair x y' ∈ ρ 1 → y' = y) ∧
          (∀ x1 ∈ ρ 0, ∀ x2 ∈ ρ 0, ∀ y ∈ ρ 2,
            ZFSet.pair x1 y ∈ ρ 1 → ZFSet.pair x2 y ∈ ρ 1 → x1 = x2)) :=
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
         (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 4
           ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp
             (PureDelta0.eq 2 1)))))))
      have hD2 := hRaw.toDefinable2 (M := M) [ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
      refine hD2.of_iff fun ρ _ => ?_
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, IsInjection,
        ZFSet.IsFunc]
      constructor
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨fun z hz => let ⟨x, hx, y, hy, hE⟩ := h1 z hz
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun x hx => ?_⟩, h3⟩
        obtain ⟨y, hy, hxy, hu⟩ := h2 x hx
        exact ⟨y, hxy, fun y' hy' => hu y' (by
          obtain ⟨_, _, _, hy', hE⟩ := h1 _ hy'
          exact (ZFSet.pair_inj.mp hE).2 ▸ hy') hy'⟩
      · rintro ⟨⟨h1, h2⟩, h3⟩
        refine ⟨fun z hz => ZFSet.mem_prod.mp (h1 hz), fun x hx => ?_, h3⟩
        obtain ⟨y, hxy, hu⟩ := h2 x hx
        exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hxy)).2, hxy, fun y' _ hy' => hu y' hy'⟩
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD1 : Definable1 M (fun pr => ∃ x ∈ ZFSet.sUnion (ran F),
        ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, pr = ZFSet.pair x (ZFSet.pair n k) ∧
          (∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a ∧
            (∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a') ∧
            ∃ ι ∈ θ, ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e ∧
              (∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e') ∧
              ZFSet.pair x k ∈ e)) :=
      (DefinablePred.bex_const hT hUM (DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hW
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          (DefinablePred.bex_const hT (ran_mem hFM)
            ((Delta0Pred.pair_mem_const hT hNe hFM 2 0).toDefinable.and
              ((Delta0Pred.mem hNe 3 0).toDefinable.and
                ((DefinablePred.ball hT 2 (DefinablePred.ball_const hT (ran_mem hFM)
                  ((Delta0Pred.pair_mem_const hT hNe hFM 1 0).toDefinable.imp
                    (Delta0Pred.mem hNe 5 0).toDefinable.not))).and
                  (DefinablePred.bex_const hT hθM (DefinablePred.bex_const hT hInjSetM
                    ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.and
                      ((hInj2.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                        ((DefinablePred.ball hT 1 (DefinablePred.ball_const hT hInjSetM
                          ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                            (hInj2.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))).and
                          (Delta0Pred.pair_mem hT hNe 5 3 0).toDefinable))))))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hW hW))
  have hΦInj : IsInjection (ZFSet.sUnion (ran F)) (ZFSet.prod ZFSet.omega ZFSet.omega) Φ := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x1 _ x2 _ nk _ h1 h2 => ?_⟩
    · obtain ⟨a₀, ha₀Ran, hxa₀⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨n₀, hn₀a₀⟩ := mem_ran.mp ha₀Ran
      have hn₀W : n₀ ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨a₀, hn₀a₀⟩
      let Sn : Set ZFSet.{u} := {n | n ∈ ZFSet.omega ∧ ∃ a ∈ ran F, ZFSet.pair n a ∈ F ∧ x ∈ a}
      have hSnNe : Sn.Nonempty := ⟨n₀, hn₀W, a₀, ha₀Ran, hn₀a₀, hxa₀⟩
      let n := ZFSet.mem_wf.min Sn hSnNe
      obtain ⟨hnW, a, haRan, hna, hxa⟩ := ZFSet.mem_wf.min_mem Sn hSnNe
      have hMinN : ∀ n' ∈ n, ∀ a' ∈ ran F, ZFSet.pair n' a' ∈ F → x ∉ a' :=
        fun n' hn' a' ha' hn'a' hxa' =>
          ZFSet.mem_wf.not_lt_min Sn ⟨isOrdinal_omega.isTransitive _ hnW hn', a', ha', hn'a',
            hxa'⟩ hn'
      have haEq : a = apply F n := (apply_eq_of_mem hFFn hna).symm
      obtain ⟨e₀, he₀In, he₀Inj⟩ := hExInj n hnW
      obtain ⟨ι₀, hι₀θ, hι₀W⟩ := hWSurj e₀ he₀In
      let Sι : Set ZFSet.{u} :=
        {ι | ι ∈ θ ∧ ∃ e ∈ InjSet, ZFSet.pair ι e ∈ W ∧ IsInjection a ZFSet.omega e}
      have hSιNe : Sι.Nonempty := ⟨ι₀, hι₀θ, e₀, he₀In, hι₀W, haEq.symm ▸ he₀Inj⟩
      let ι := ZFSet.mem_wf.min Sι hSιNe
      obtain ⟨hιθ, e, heIn, hιW, heInj⟩ := ZFSet.mem_wf.min_mem Sι hSιNe
      have hMinι : ∀ ι' ∈ ι, ∀ e' ∈ InjSet, ZFSet.pair ι' e' ∈ W → ¬ IsInjection a ZFSet.omega e' :=
        fun ι' hι' e' he' hW' hI' =>
          ZFSet.mem_wf.not_lt_min Sι ⟨hθOrd.isTransitive _ hιθ hι', e', he', hW', hI'⟩ hι'
      obtain ⟨k, hxk, hku⟩ := heInj.1.2 x hxa
      have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxk)).2
      refine ⟨ZFSet.pair n k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩⟩, x, hx, n, hnW, k, hkW, rfl,
        a, haRan, hna, hxa, hMinN, ι, hιθ, e, heIn, hιW, heInj, hMinι, hxk⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, n', hn'W, k', _, hEq, a', ha'Ran, hn'a', hxa', hMinN',
        ι', hι'θ, e', he'In, hι'W, he'Inj, hMinι', hxk'⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hnEq : n' = n := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
          (isOrdinal_omega.mem hnW) with
          hlt | heq | hgt
        · exact (hMinN n' hlt a' ha'Ran hn'a' hxa').elim
        · exact heq
        · exact (hMinN' n hgt a haRan hna hxa).elim
      subst hnEq
      have ha'Eq : a' = a := hFFn.2 n a' a hn'a' hna
      subst ha'Eq
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ)
          (hθOrd.mem hιθ) with hlt | heq | hgt
        · exact (hMinι ι' hlt e' he'In hι'W he'Inj).elim
        · exact heq
        · exact (hMinι' ι hgt e heIn hιW heInj).elim
      have he'Eq : e' = e := (isFunction_of_isFunc hWFunc).2 ι' e' e hι'W (hιEq ▸ hιW)
      rw [hku k' (he'Eq ▸ hxk')]
    · obtain ⟨_, _, _, n1, _, k1, _, hE1, a1, _, hn1a1, hx1a1, _,
        ι1, hι1θ, e1, he1In, hι1W, he1Inj, hM1, hx1k1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, n2, _, k2, _, hE2, a2, _, hn2a2, hx2a2, _,
        ι2, hι2θ, e2, he2In, hι2W, he2Inj, hM2, hx2k2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, hnk1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hnk2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hnk1.symm.trans hnk2)
      have haEq : a1 = a2 := hFFn.2 n1 a1 a2 hn1a1 hn2a2
      subst haEq
      have hιEq : ι1 = ι2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι1θ)
          (hθOrd.mem hι2θ) with hlt | heq | hgt
        · exact (hM2 ι1 hlt e1 he1In hι1W he1Inj).elim
        · exact heq
        · exact (hM1 ι2 hgt e2 he2In hι2W he2Inj).elim
      have heEq : e1 = e2 := (isFunction_of_isFunc hWFunc).2 ι1 e1 e2 hι1W (hιEq ▸ hι2W)
      subst heEq
      exact he1Inj.2 x1 hx1a1 x2 hx2a2 k1 (ZFSet.pair_mem_prod.mp (he1Inj.1.1 hx1k1)).2 hx1k1 hx2k2
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem hW hW) hW ⟨Φ, hΦM, hΦInj⟩
    (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))

/-- Helper for `leftSep_union`: constructs the union base function `B ∈ M` on `D = ⋃ D_k`. -/
private lemma leftSep_union_mk {E Dseq Bseq : ZFSet.{u}} (hDM : Dseq ∈ M) (hBM : Bseq ∈ M)
    (hDFn : IsFunction Dseq) (hDdom : dom Dseq = ZFSet.omega)
    (hBFn : IsFunction Bseq) (hBdom : dom Bseq = ZFSet.omega)
    (hDCnt : ∀ k ∈ ZFSet.omega, apply Dseq k ∈ cntSubsetsIn M (aleph2In M))
    (hBase : ∀ k ∈ ZFSet.omega, IsLeftSepBase M E (apply Dseq k) (apply Bseq k)) :
    let D := ZFSet.sUnion (ran Dseq)
    ∃ B ∈ M, ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B ∧
      (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ z,
        z ∈ apply B (ZFSet.pair α n) ↔
          ∃ k ∈ ZFSet.omega, α ∈ apply Dseq k ∧ z ∈ apply (apply Bseq k) (ZFSet.pair α n)) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let D := ZFSet.sUnion (ran Dseq)
  have hDMem : D ∈ M := TransitiveModel.sUnion_mem (ran_mem hDM)
  have hSubD : ∀ k ∈ ZFSet.omega, apply Dseq k ⊆ D := fun k hk x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply Dseq k, mem_ran.mpr ⟨k, pair_apply_mem hDFn (hDdom ▸ hk)⟩, hx⟩
  let B := ZFSet.sep (fun pr => ∃ p ∈ ZFSet.prod D ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M D,
      pr = ZFSet.pair p U ∧
      (∀ z ∈ U, ∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) ∧
      (∀ z ∈ D, (∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) → z ∈ U))
    (ZFSet.prod (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D))
  have hPowDM := TransitiveModel.powersetIn_mem hDMem
  have hBMem : B ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ U ∈ ρ 2, ρ 0 = ZFSet.pair p U ∧
          (∀ z ∈ U, ∃ k ∈ ρ 3, ∃ Bk ∈ ran (ρ 4), ZFSet.pair k Bk ∈ ρ 4 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) ∧
          (∀ z ∈ ρ 5, (∃ k ∈ ρ 3, ∃ Bk ∈ ran (ρ 4), ZFSet.pair k Bk ∈ ρ 4 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) → z ∈ U)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex_ran 8
            ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex_ran 0
              ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.mem 3 0))))))).and
         (PureDelta0.ball 7 ((PureDelta0.bex 6 (PureDelta0.bex_ran 8
            ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex_ran 0
              ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.mem 3 0)))))).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod D ZFSet.omega, TransitiveModel.powersetIn M D, ZFSet.omega, Bseq, D]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem hDMem hW
        · exact hPowDM
        · exact hW
        · exact hBM
        · exact hDMem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDMem hW) hPowDM)
  have hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    have hpM := hT (TransitiveModel.prod_mem hDMem hW) hp
    let U := ZFSet.sep (fun z => ∃ k ∈ ZFSet.omega, ∃ Bk ∈ ran Bseq, ZFSet.pair k Bk ∈ Bseq ∧
        ∃ Uk ∈ ran Bk, ZFSet.pair p Uk ∈ Bk ∧ z ∈ Uk) D
    have hUM : U ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ Bk ∈ ran (ρ 2), ZFSet.pair k Bk ∈ ρ 2 ∧
            ∃ Uk ∈ ran Bk, ZFSet.pair (ρ 3) Uk ∈ Bk ∧ ρ 0 ∈ Uk) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 6 0 1).and (PureDelta0.mem 3 0)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, Bseq, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hDMem
    have hUPow : U ∈ TransitiveModel.powersetIn M D :=
      (TransitiveModel.mem_powersetIn hDMem).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hUPow⟩,
      p, hp, U, hUPow, rfl, fun z hz => (ZFSet.mem_sep.mp hz).2,
      fun z hzD hEx => ZFSet.mem_sep.mpr ⟨hzD, hEx⟩⟩, fun U' hU' => ?_⟩
    obtain ⟨_, _, _, _, hU'Pow, hEq, hF, hB'⟩ := ZFSet.mem_sep.mp hU'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hU'Sub := ((TransitiveModel.mem_powersetIn hDMem).mp hU'Pow).2
    ext z; rw [ZFSet.mem_sep]
    exact ⟨fun hz => ⟨hU'Sub hz, hF z hz⟩, fun ⟨hzD, hEx⟩ => hB' z hzD hEx⟩
  refine ⟨B, hBMem, hBFunc, fun α hαD n hnW z => ?_⟩
  have hp := ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩
  have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc) (dom_eq_of_isFunc hBFunc ▸ hp)
  obtain ⟨_, _, _, _, _, hEq, hF, hB'⟩ := ZFSet.mem_sep.mp hPairB
  obtain ⟨rfl, hUEq⟩ := ZFSet.pair_inj.mp hEq
  rw [← hUEq] at hF hB'
  constructor
  · intro hz
    obtain ⟨k, hkW, Bk, _, hkBk, Uk, _, hpUk, hzUk⟩ := hF z hz
    have hBkEq : Bk = apply Bseq k := (apply_eq_of_mem hBFn hkBk).symm
    subst hBkEq
    have hBaseK := hBase k hkW
    have hαDk : α ∈ apply Dseq k :=
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBaseK.1.1 hpUk)).1).1
    have hUkEq : Uk = apply (apply Bseq k) (ZFSet.pair α n) :=
      (apply_eq_of_mem (isFunction_of_isFunc hBaseK.1) hpUk).symm
    exact ⟨k, hkW, hαDk, hUkEq ▸ hzUk⟩
  · rintro ⟨k, hkW, hαDk, hzUk⟩
    have hBaseK := hBase k hkW
    have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
    have hPairBk := pair_apply_mem hBFn (hBdom ▸ hkW)
    have hpK := ZFSet.pair_mem_prod.mpr ⟨hαDk, hnW⟩
    have hpUk := pair_apply_mem (isFunction_of_isFunc hBaseK.1) (dom_eq_of_isFunc hBaseK.1 ▸ hpK)
    have hzDk : z ∈ apply Dseq k :=
      ((TransitiveModel.mem_powersetIn hDkM).mp
        (ZFSet.pair_mem_prod.mp (hBaseK.1.1 hpUk)).2).2 hzUk
    exact hB' z (hSubD k hkW hzDk) ⟨k, hkW, apply Bseq k, mem_ran.mpr ⟨k, hPairBk⟩, hPairBk,
      apply (apply Bseq k) (ZFSet.pair α n), mem_ran.mpr ⟨_, hpUk⟩, hpUk, hzUk⟩

/-- **Union of a Descending `ω`-Chain of Left-Separated Bases:** given `D_k, B_k` (`k ∈ ω`) in `M`
with `IsLeftSepBase M E D_k B_k` and `LeftSepLe D_k B_k D_{k+1} B_{k+1}`, their union `(D, B)`
satisfies `IsLeftSepBase M E D B` and `LeftSepLe D_k B_k D B` for all `k ∈ ω`. -/
private lemma leftSep_union {E Dseq Bseq : ZFSet.{u}} (hDM : Dseq ∈ M) (hBM : Bseq ∈ M)
    (hDFn : IsFunction Dseq) (hDdom : dom Dseq = ZFSet.omega)
    (hBFn : IsFunction Bseq) (hBdom : dom Bseq = ZFSet.omega)
    (hDCnt : ∀ k ∈ ZFSet.omega, apply Dseq k ∈ cntSubsetsIn M (aleph2In M))
    (hBase : ∀ k ∈ ZFSet.omega, IsLeftSepBase M E (apply Dseq k) (apply Bseq k))
    (hStep : ∀ k ∈ ZFSet.omega,
      LeftSepLe (apply Dseq k) (apply Bseq k) (apply Dseq (zfSucc k)) (apply Bseq (zfSucc k))) :
    let D := ZFSet.sUnion (ran Dseq)
    D ∈ cntSubsetsIn M (aleph2In M) ∧ ∃ B ∈ M, IsLeftSepBase M E D B ∧
      ∀ k ∈ ZFSet.omega, LeftSepLe (apply Dseq k) (apply Bseq k) D B := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let D := ZFSet.sUnion (ran Dseq)
  have hDMem : D ∈ M := TransitiveModel.sUnion_mem (ran_mem hDM)
  have hDSub2 : D ⊆ aleph2In M := fun x hx => by
    obtain ⟨a, haRan, hxa⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨k, hka⟩ := mem_ran.mp haRan
    have hkW : k ∈ ZFSet.omega := hDdom ▸ mem_dom.mpr ⟨a, hka⟩
    have haEq : a = apply Dseq k := (apply_eq_of_mem hDFn hka).symm
    exact ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).2.1 (haEq ▸ hxa)
  have hDCntU : IsCountableIn M D :=
    isCountableIn_sUnion_omega hDM hDFn hDdom fun k hk =>
      ((mem_cntSubsetsIn h2M).mp (hDCnt k hk)).2.2
  have hDCntIn : D ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨hDMem, hDSub2, hDCntU⟩
  have hLeNat : ∀ j k : ℕ, j ≤ k →
      LeftSepLe (apply Dseq (zfNat j)) (apply Bseq (zfNat j))
        (apply Dseq (zfNat k)) (apply Bseq (zfNat k)) := by
    intro j k hjk
    induction hjk with
    | refl =>
      exact leftSepLe_refl (hBase _ (zfNat_mem_omega j))
        ((mem_cntSubsetsIn h2M).mp (hDCnt _ (zfNat_mem_omega j))).1
    | @step m _ ih => exact leftSepLe_trans (hStep (zfNat m) (zfNat_mem_omega m)) ih
  have hLeOrd : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, (j = k ∨ j ∈ k) →
      LeftSepLe (apply Dseq j) (apply Bseq j) (apply Dseq k) (apply Bseq k) := by
    intro j hj k hk hjk
    obtain ⟨nj, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨nk, rfl⟩ := mem_omega_iff.mp hk
    refine hLeNat nj nk ?_
    rcases hjk with hEq | hlt
    · exact (zfNat_injective hEq).le
    · have hLtNat : ∀ a b : ℕ, zfNat.{u} a ∈ zfNat.{u} b → a < b := by
        intro a b; induction b with
        | zero => intro h; exact (ZFSet.notMem_empty _ h).elim
        | succ b ih =>
          intro h
          rcases mem_zfSucc.mp h with heq | hmem
          · rw [zfNat_injective heq]; exact Nat.lt_succ_self b
          · exact Nat.lt_succ_of_lt (ih hmem)
      exact (hLtNat nj nk hlt).le
  have hSubD : ∀ k ∈ ZFSet.omega, apply Dseq k ⊆ D := fun k hk x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply Dseq k, mem_ran.mpr ⟨k, pair_apply_mem hDFn (hDdom ▸ hk)⟩, hx⟩
  obtain ⟨B, hBMem, hBFunc, hMemB⟩ := leftSep_union_mk hDM hBM hDFn hDdom hBFn hBdom hDCnt hBase
  -- Helper: given `k1, k2 ∈ ω`, there is `m ∈ ω` with `k1 ≤ m` and `k2 ≤ m`!
  have hMaxW : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, (j = m ∨ j ∈ m) ∧ (k = m ∨ k ∈ m) := by
    intro j hj k hk
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hj) (isOrdinal_omega.mem hk) with
      hlt | rfl | hgt
    · exact ⟨k, hk, Or.inr hlt, Or.inl rfl⟩
    · exact ⟨j, hj, Or.inl rfl, Or.inl rfl⟩
    · exact ⟨j, hj, Or.inl rfl, Or.inr hgt⟩
  -- Prove `LeftSepLe D_k B_k D B` for all `k ∈ ω` first (it makes `IsLeftSepBase` 1-liners)!
  have hLeAll : ∀ k ∈ ZFSet.omega, LeftSepLe (apply Dseq k) (apply Bseq k) D B := by
    intro k hkW
    refine ⟨hSubD k hkW, fun α hαk n hnW => ?_, fun α hαk n hnW β hβk m hmW hInc => ?_,
      fun α hαk n hnW β hβk m hmW hDisj => ?_⟩
    · ext z; rw [ZFSet.mem_inter, hMemB α (hSubD k hkW hαk) n hnW z]; constructor
      · rintro ⟨⟨j, hjW, hαj, hzj⟩, hzk⟩
        obtain ⟨r, hrW, hjr, hkr⟩ := hMaxW j hjW k hkW
        have hLe1 := hLeOrd j hjW r hrW hjr
        have hLe2 := hLeOrd k hkW r hrW hkr
        have hzr : z ∈ apply (apply Bseq r) (ZFSet.pair α n) := by
          have hT1 := hLe1.2.1 α hαj n hnW
          have : z ∈ apply (apply Bseq r) (ZFSet.pair α n) ∩ apply Dseq j := hT1.symm ▸ hzj
          exact (ZFSet.mem_inter.mp this).1
        rw [← hLe2.2.1 α hαk n hnW]
        exact ZFSet.mem_inter.mpr ⟨hzr, hzk⟩
      · intro hzk
        have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
        have hzDk : z ∈ apply Dseq k := ((TransitiveModel.mem_powersetIn hDkM).mp
          (apply_mem_codomain (hBase k hkW).1 (ZFSet.pair_mem_prod.mpr ⟨hαk, hnW⟩))).2 hzk
        exact ⟨⟨k, hkW, hαk, hzk⟩, hzDk⟩
    · intro z hz
      obtain ⟨j, hjW, hβj, hzj⟩ := (hMemB β (hSubD k hkW hβk) m hmW z).mp hz
      obtain ⟨r, hrW, hjr, hkr⟩ := hMaxW j hjW k hkW
      have hLe1 := hLeOrd j hjW r hrW hjr
      have hLe2 := hLeOrd k hkW r hrW hkr
      have hzr : z ∈ apply (apply Bseq r) (ZFSet.pair β m) := by
        have : z ∈ apply (apply Bseq r) (ZFSet.pair β m) ∩ apply Dseq j :=
          (hLe1.2.1 β hβj m hmW).symm ▸ hzj
        exact (ZFSet.mem_inter.mp this).1
      exact (hMemB α (hSubD k hkW hαk) n hnW z).mpr
        ⟨r, hrW, hLe2.1 hαk, hLe2.2.2.1 α hαk n hnW β hβk m hmW hInc hzr⟩
    · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hzβ hzα
      obtain ⟨j1, hj1, hβj1, hzj1⟩ := (hMemB β (hSubD k hkW hβk) m hmW z).mp hzβ
      obtain ⟨j2, hj2, hαj2, hzj2⟩ := (hMemB α (hSubD k hkW hαk) n hnW z).mp hzα
      obtain ⟨r1, hr1, hj1r, hj2r⟩ := hMaxW j1 hj1 j2 hj2
      obtain ⟨r, hrW, hr1r, hkr⟩ := hMaxW r1 hr1 k hkW
      have hLe1 := leftSepLe_trans (hLeOrd r1 hr1 r hrW hr1r) (hLeOrd j1 hj1 r1 hr1 hj1r)
      have hLe2 := leftSepLe_trans (hLeOrd r1 hr1 r hrW hr1r) (hLeOrd j2 hj2 r1 hr1 hj2r)
      have hLeK := hLeOrd k hkW r hrW hkr
      have hz1 : z ∈ apply (apply Bseq r) (ZFSet.pair β m) :=
        (ZFSet.mem_inter.mp ((hLe1.2.1 β hβj1 m hmW).symm ▸ hzj1)).1
      have hz2 : z ∈ apply (apply Bseq r) (ZFSet.pair α n) :=
        (ZFSet.mem_inter.mp ((hLe2.2.1 α hαj2 n hnW).symm ▸ hzj2)).1
      exact ZFSet.notMem_empty z
        (hLeK.2.2.2 α hαk n hnW β hβk m hmW hDisj ▸ ZFSet.mem_inter.mpr ⟨hz1, hz2⟩)
  have hPickK : ∀ α ∈ D, ∃ k ∈ ZFSet.omega, α ∈ apply Dseq k := fun α hα => by
    obtain ⟨a, haRan, hαa⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨k, hka⟩ := mem_ran.mp haRan
    exact ⟨k, hDdom ▸ mem_dom.mpr ⟨a, hka⟩, (apply_eq_of_mem hDFn hka).symm ▸ hαa⟩
  refine ⟨hDCntIn, B, hBMem, ⟨hBFunc, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, hLeAll⟩
  · intro α hα n hn
    obtain ⟨k, hkW, hαk⟩ := hPickK α hα
    exact (hMemB α hα n hn α).mpr ⟨k, hkW, hαk, (hBase k hkW).2.1 α hαk n hn⟩
  · intro α hα n hn β hβ
    obtain ⟨k, hkW, hαk, hβk⟩ := (hMemB α hα n hn β).mp hβ
    exact (hBase k hkW).2.2.1 α hαk n hn β hβk
  · intro α hα n hn
    obtain ⟨k, hkW, hαk⟩ := hPickK α hα
    obtain ⟨hSub, z, hz1, hz2⟩ := (hBase k hkW).2.2.2.1 α hαk n hn
    refine ⟨(hLeAll k hkW).2.2.1 α hαk n hn α hαk (zfSucc n) (zfSucc_mem_omega hn) hSub,
      z, (hMemB α hα n hn z).mpr ⟨k, hkW, hαk, hz1⟩, fun hzIn => ?_⟩
    have hDkM := ((mem_cntSubsetsIn h2M).mp (hDCnt k hkW)).1
    have hzDk : z ∈ apply Dseq k := ((TransitiveModel.mem_powersetIn hDkM).mp
      (apply_mem_codomain (hBase k hkW).1 (ZFSet.pair_mem_prod.mpr ⟨hαk, hn⟩))).2 hz1
    exact hz2 ((hLeAll k hkW).2.1 α hαk (zfSucc n) (zfSucc_mem_omega hn) ▸
      ZFSet.mem_inter.mpr ⟨hzIn, hzDk⟩)
  · intro α hα β hβ hne
    obtain ⟨k1, hk1, hα1⟩ := hPickK α hα
    obtain ⟨k2, hk2, hβ2⟩ := hPickK β hβ
    obtain ⟨k, hkW, h1k, h2k⟩ := hMaxW k1 hk1 k2 hk2
    have hαk := (hLeOrd k1 hk1 k hkW h1k).1 hα1
    have hβk := (hLeOrd k2 hk2 k hkW h2k).1 hβ2
    obtain ⟨n, hnW, hNot⟩ := (hBase k hkW).2.2.2.2.1 α hαk β hβk hne
    exact ⟨n, hnW, fun hIn =>
      hNot ((hLeAll k hkW).2.1 α hαk n hnW ▸ ZFSet.mem_inter.mpr ⟨hIn, hβk⟩)⟩
  · intro α hα n hn β hβU
    obtain ⟨k1, hk1, hα1, hβ1⟩ := (hMemB α hα n hn β).mp hβU
    obtain ⟨m, hmW, hSub⟩ := (hBase k1 hk1).2.2.2.2.2.1 α hα1 n hn β hβ1
    have hD1M := ((mem_cntSubsetsIn h2M).mp (hDCnt k1 hk1)).1
    have hβD1 : β ∈ apply Dseq k1 := ((TransitiveModel.mem_powersetIn hD1M).mp
      (apply_mem_codomain (hBase k1 hk1).1 (ZFSet.pair_mem_prod.mpr ⟨hα1, hn⟩))).2 hβ1
    exact ⟨m, hmW, (hLeAll k1 hk1).2.2.1 α hα1 n hn β hβD1 m hmW hSub⟩
  · intro α hα n hn β hβD hβNot
    obtain ⟨k1, hk1, hα1⟩ := hPickK α hα
    obtain ⟨k2, hk2, hβ2⟩ := hPickK β hβD
    obtain ⟨k, hkW, h1k, h2k⟩ := hMaxW k1 hk1 k2 hk2
    have hαk := (hLeOrd k1 hk1 k hkW h1k).1 hα1
    have hβk := (hLeOrd k2 hk2 k hkW h2k).1 hβ2
    have hNotK : β ∉ apply (apply Bseq k) (ZFSet.pair α n) :=
      fun h => hβNot ((hMemB α hα n hn β).mpr ⟨k, hkW, hαk, h⟩)
    obtain ⟨m, hmW, hDisj⟩ := (hBase k hkW).2.2.2.2.2.2.1 α hαk n hn β hβk hNotK
    exact ⟨m, hmW, (hLeAll k hkW).2.2.2 α hαk n hn β hβk m hmW hDisj⟩
  · intro α hα n hn β hβU hβE
    obtain ⟨k, hkW, hαk, hβk⟩ := (hMemB α hα n hn β).mp hβU
    exact (hBase k hkW).2.2.2.2.2.2.2 α hαk n hn β hβk hβE

/-- **`bucketDPoset M` is Countably Closed!** -/
theorem bucketDPoset_countablyClosed : IsCountablyClosedIn M (bucketDPoset M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  intro f hfFuns hDesc
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW (bucketDPoset M).P_mem).mp hfFuns
  -- Extract the 3 coordinate `ω`-sequences `Dseq, B1seq, B2seq ∈ M`!
  let Dseq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ D ∈ cntSubsetsIn M (aleph2In M),
      pr = ZFSet.pair k D ∧ ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (cntSubsetsIn M (aleph2In M)))
  let B1seq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ B1 ∈ bucketDBaseSpace M,
      pr = ZFSet.pair k B1 ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B2 ∈ bucketDBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (bucketDBaseSpace M))
  let B2seq := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ B2 ∈ bucketDBaseSpace M,
      pr = ZFSet.pair k B2 ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
        ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f)
    (ZFSet.prod ZFSet.omega (bucketDBaseSpace M))
  have hQuad : DefinablePred M
      (fun ρ => ZFSet.pair (ρ 0) (ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) ∈ f) :=
    (DefinablePred.ex (DefinablePred.ex (((Delta0Pred.isPair hT hNe 4 5 0).and
      ((Delta0Pred.isPair hT hNe 3 0 1).and
        (Delta0Pred.pair_mem_const hT hNe hfM 2 1))).toDefinable))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr1, _, pr2, _, h1, h2, h3⟩ => by rw [← h1, ← h2]; exact h3,
        fun h => ⟨ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3)),
          TransitiveModel.pair_mem (hρ 1) (TransitiveModel.pair_mem (hρ 2) (hρ 3)),
          ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, rfl, h⟩⟩
  have hDM : Dseq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hCM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hCM)
  have hB1M : B1seq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hBM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 1 | 2 => 2 | 3 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hBM)
  have hB2M : B2seq ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hBM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (hQuad.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | 3 => 2 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hW hBM)
  have hUnpack : ∀ k ∈ ZFSet.omega, ∃ D B1 B2,
      apply f k = ZFSet.pair D (ZFSet.pair B1 B2) ∧ IsBucketDCond M D B1 B2 := fun k hk =>
    mem_bucketDPoset_P.mp (apply_mem_codomain hfFunc hk)
  have hDFunc : ZFSet.IsFunc ZFSet.omega (cntSubsetsIn M (aleph2In M)) Dseq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hC.1⟩, k, hk, D, hC.1, rfl,
      B1, mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1,
      B2, mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2, hMem⟩, fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', B1', _, B2', _, hM'⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).1
  have hB1Func : ZFSet.IsFunc ZFSet.omega (bucketDBaseSpace M) B1seq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB1In := mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1
    refine ⟨B1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB1In⟩, k, hk, B1, hB1In, rfl,
      D, hC.1, B2, mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2, hMem⟩,
      fun B1' hB1' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', D', _, B2', _, hM'⟩ := ZFSet.mem_sep.mp hB1'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
      ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).2).1
  have hB2Func : ZFSet.IsFunc ZFSet.omega (bucketDBaseSpace M) B2seq := by
    refine ⟨ZFSet.sep_subset, fun k hk => ?_⟩
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB2In := mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2
    refine ⟨B2, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB2In⟩, k, hk, B2, hB2In, rfl,
      D, hC.1, B1, mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1, hMem⟩,
      fun B2' hB2' => ?_⟩
    obtain ⟨_, _, _, _, _, hE', D', _, B1', _, hM'⟩ := ZFSet.mem_sep.mp hB2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE'
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp
      ((isFunction_of_isFunc hfFunc).2 k _ _ hM' hMem)).2).2
  have hAppEq : ∀ k ∈ ZFSet.omega,
      apply f k = ZFSet.pair (apply Dseq k) (ZFSet.pair (apply B1seq k) (apply B2seq k)) ∧
      IsBucketDCond M (apply Dseq k) (apply B1seq k) (apply B2seq k) := by
    intro k hk
    obtain ⟨D, B1, B2, hEq, hC⟩ := hUnpack k hk
    have hMem : ZFSet.pair k (ZFSet.pair D (ZFSet.pair B1 B2)) ∈ f :=
      hEq ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hk)
    have hB1In := mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.1 hC.2.2.2.1
    have hB2In := mem_bucketDBaseSpace_of_isLeftSepBase hC.1 hC.2.2.1 hC.2.2.2.2
    have hDApp : apply Dseq k = D := apply_eq_of_mem (isFunction_of_isFunc hDFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hC.1⟩, k, hk, D, hC.1, rfl,
        B1, hB1In, B2, hB2In, hMem⟩)
    have hB1App : apply B1seq k = B1 := apply_eq_of_mem (isFunction_of_isFunc hB1Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB1In⟩, k, hk, B1, hB1In, rfl,
        D, hC.1, B2, hB2In, hMem⟩)
    have hB2App : apply B2seq k = B2 := apply_eq_of_mem (isFunction_of_isFunc hB2Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hB2In⟩, k, hk, B2, hB2In, rfl,
        D, hC.1, B1, hB1In, hMem⟩)
    rw [hDApp, hB1App, hB2App]; exact ⟨hEq, hC⟩
  have hStepLe : ∀ k ∈ ZFSet.omega,
      LeftSepLe (apply Dseq k) (apply B1seq k) (apply Dseq (zfSucc k)) (apply B1seq (zfSucc k)) ∧
      LeftSepLe (apply Dseq k) (apply B2seq k) (apply Dseq (zfSucc k)) (apply B2seq (zfSucc k)) :=
        by
    intro k hk
    have hD := hDesc k hk
    change (bucketDPoset M).Le (apply f (zfSucc k)) (apply f k) at hD
    rw [(hAppEq (zfSucc k) (zfSucc_mem_omega hk)).1, (hAppEq k hk).1, le_bucketDPoset_iff] at hD
    exact ⟨hD.2.2.1, hD.2.2.2⟩
  obtain ⟨hDCntU, B1, hB1Mem, hB1Base, hB1Le⟩ := leftSep_union hDM hB1M
    (isFunction_of_isFunc hDFunc) (dom_eq_of_isFunc hDFunc)
    (isFunction_of_isFunc hB1Func) (dom_eq_of_isFunc hB1Func)
    (fun k hk => (hAppEq k hk).2.1) (fun k hk => (hAppEq k hk).2.2.2.2.1)
    (fun k hk => (hStepLe k hk).1)
  obtain ⟨_, B2, hB2Mem, hB2Base, hB2Le⟩ := leftSep_union hDM hB2M
    (isFunction_of_isFunc hDFunc) (dom_eq_of_isFunc hDFunc)
    (isFunction_of_isFunc hB2Func) (dom_eq_of_isFunc hB2Func)
    (fun k hk => (hAppEq k hk).2.1) (fun k hk => (hAppEq k hk).2.2.2.2.2)
    (fun k hk => (hStepLe k hk).2)
  have hCondU : IsBucketDCond M (ZFSet.sUnion (ran Dseq)) B1 B2 :=
    ⟨hDCntU, hB1Mem, hB2Mem, hB1Base, hB2Base⟩
  refine ⟨ZFSet.pair (ZFSet.sUnion (ran Dseq)) (ZFSet.pair B1 B2),
    mem_bucketDPoset_P.mpr ⟨_, _, _, rfl, hCondU⟩, fun k hk => ?_⟩
  rw [(hAppEq k hk).1, le_bucketDPoset_iff]
  exact ⟨(hAppEq k hk).2, hCondU, hB1Le k hk, hB2Le k hk⟩

/-! ### Part 3B: Domain-Extension Density and Unified Simple/Targeted Amalgamation -/

/-- Disjoint union of two countable left-separated bases on disjoint domains `D1, D2 ⊆ ω₂^M`. -/
private lemma leftSep_disjoint_union {E D1 B1 D2 B2 : ZFSet.{u}}
    (hD1 : D1 ∈ cntSubsetsIn M (aleph2In M)) (hD2 : D2 ∈ cntSubsetsIn M (aleph2In M))
    (hB1M : B1 ∈ M) (hB2M : B2 ∈ M) (hDisj : D1 ∩ D2 = ∅)
    (hBase1 : IsLeftSepBase M E D1 B1) (hBase2 : IsLeftSepBase M E D2 B2) :
    D1 ∪ D2 ∈ cntSubsetsIn M (aleph2In M) ∧ B1 ∪ B2 ∈ M ∧
      IsLeftSepBase M E (D1 ∪ D2) (B1 ∪ B2) ∧ LeftSepLe D1 B1 (D1 ∪ D2) (B1 ∪ B2) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hD1M, hD1Sub, hD1Cnt⟩ := (mem_cntSubsetsIn h2M).mp hD1
  obtain ⟨hD2M, hD2Sub, hD2Cnt⟩ := (mem_cntSubsetsIn h2M).mp hD2
  have hDM : D1 ∪ D2 ∈ M := TransitiveModel.union_mem hD1M hD2M
  have hBM : B1 ∪ B2 ∈ M := TransitiveModel.union_mem hB1M hB2M
  have hDCnt : D1 ∪ D2 ∈ cntSubsetsIn M (aleph2In M) := by
    refine (mem_cntSubsetsIn h2M).mpr ⟨hDM, fun x hx => ?_, ?_⟩
    · rcases ZFSet.mem_union.mp hx with h | h
      · exact hD1Sub h
      · exact hD2Sub h
    · exact isCountableIn_union hD1M hD2M hD1Cnt hD2Cnt
  have hDisjPt : ∀ x, x ∈ D1 → x ∈ D2 → False := fun x h1 h2 =>
    ZFSet.notMem_empty x (hDisj ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
  have hBFunc : ZFSet.IsFunc (ZFSet.prod (D1 ∪ D2) ZFSet.omega)
      (TransitiveModel.powersetIn M (D1 ∪ D2)) (B1 ∪ B2) := by
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · rcases ZFSet.mem_union.mp hpr with h1 | h2
      · obtain ⟨p, hp, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBase1.1.1 h1)
        obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hD1M).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl hα), hn⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr
            ⟨hUM, fun z hz => ZFSet.mem_union.mpr (Or.inl (hUSub hz))⟩⟩
      · obtain ⟨p, hp, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBase2.1.1 h2)
        obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hD2M).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr hα), hn⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr
            ⟨hUM, fun z hz => ZFSet.mem_union.mpr (Or.inr (hUSub hz))⟩⟩
    · obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
      rcases ZFSet.mem_union.mp hα with hα1 | hα2
      · obtain ⟨U, hU, hUniq⟩ := hBase1.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hn⟩)
        refine ⟨U, ZFSet.mem_union.mpr (Or.inl hU), fun U' hU' => ?_⟩
        rcases ZFSet.mem_union.mp hU' with h1 | h2
        · exact hUniq U' h1
        · exact (hDisjPt α hα1
            (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase2.1.1 h2)).1).1).elim
      · obtain ⟨U, hU, hUniq⟩ := hBase2.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα2, hn⟩)
        refine ⟨U, ZFSet.mem_union.mpr (Or.inr hU), fun U' hU' => ?_⟩
        rcases ZFSet.mem_union.mp hU' with h1 | h2
        · exact (hDisjPt α
            (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase1.1.1 h1)).1).1 hα2).elim
        · exact hUniq U' h2
  have hApp1 : ∀ α ∈ D1, ∀ n ∈ ZFSet.omega,
      apply (B1 ∪ B2) (ZFSet.pair α n) = apply B1 (ZFSet.pair α n) := fun α hα n hn =>
    apply_eq_of_mem (isFunction_of_isFunc hBFunc) (ZFSet.mem_union.mpr (Or.inl
      (pair_apply_mem (isFunction_of_isFunc hBase1.1)
        (dom_eq_of_isFunc hBase1.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))))
  have hApp2 : ∀ α ∈ D2, ∀ n ∈ ZFSet.omega,
      apply (B1 ∪ B2) (ZFSet.pair α n) = apply B2 (ZFSet.pair α n) := fun α hα n hn =>
    apply_eq_of_mem (isFunction_of_isFunc hBFunc) (ZFSet.mem_union.mpr (Or.inr
      (pair_apply_mem (isFunction_of_isFunc hBase2.1)
        (dom_eq_of_isFunc hBase2.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))))
  have hSub1 : ∀ α ∈ D1, ∀ n ∈ ZFSet.omega, apply B1 (ZFSet.pair α n) ⊆ D1 := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hD1M).mp
      (apply_mem_codomain hBase1.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hSub2 : ∀ α ∈ D2, ∀ n ∈ ZFSet.omega, apply B2 (ZFSet.pair α n) ⊆ D2 := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hD2M).mp
      (apply_mem_codomain hBase2.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  refine ⟨hDCnt, hBM, ⟨hBFunc, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro α hα n hn
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn]; exact hBase1.2.1 α h1 n hn
    · rw [hApp2 α h2 n hn]; exact hBase2.2.1 α h2 n hn
  · intro α hα n hn β hβ
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn] at hβ; exact hBase1.2.2.1 α h1 n hn β hβ
    · rw [hApp2 α h2 n hn] at hβ; exact hBase2.2.2.1 α h2 n hn β hβ
  · intro α hα n hn
    rcases ZFSet.mem_union.mp hα with h1 | h2
    · rw [hApp1 α h1 n hn, hApp1 α h1 _ (zfSucc_mem_omega hn)]
      exact hBase1.2.2.2.1 α h1 n hn
    · rw [hApp2 α h2 n hn, hApp2 α h2 _ (zfSucc_mem_omega hn)]
      exact hBase2.2.2.2.1 α h2 n hn
  · intro α hα β hβ hne
    rcases ZFSet.mem_union.mp hα with hα1 | hα2 <;> rcases ZFSet.mem_union.mp hβ with hβ1 | hβ2
    · obtain ⟨n, hn, hN⟩ := hBase1.2.2.2.2.1 α hα1 β hβ1 hne
      exact ⟨n, hn, by rw [hApp1 α hα1 n hn]; exact hN⟩
    · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
      rw [hApp1 α hα1 ∅ ZFSet.omega_zero] at hIn
      exact hDisjPt β (hSub1 α hα1 ∅ ZFSet.omega_zero hIn) hβ2
    · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
      rw [hApp2 α hα2 ∅ ZFSet.omega_zero] at hIn
      exact hDisjPt β hβ1 (hSub2 α hα2 ∅ ZFSet.omega_zero hIn)
    · obtain ⟨n, hn, hN⟩ := hBase2.2.2.2.2.1 α hα2 β hβ2 hne
      exact ⟨n, hn, by rw [hApp2 α hα2 n hn]; exact hN⟩
  · intro α hα n hn β hβ
    rcases ZFSet.mem_union.mp hα with hα1 | hα2
    · rw [hApp1 α hα1 n hn] at hβ
      have hβ1 := hSub1 α hα1 n hn hβ
      obtain ⟨m, hm, hS⟩ := hBase1.2.2.2.2.2.1 α hα1 n hn β hβ
      exact ⟨m, hm, by rw [hApp1 β hβ1 m hm, hApp1 α hα1 n hn]; exact hS⟩
    · rw [hApp2 α hα2 n hn] at hβ
      have hβ2 := hSub2 α hα2 n hn hβ
      obtain ⟨m, hm, hS⟩ := hBase2.2.2.2.2.2.1 α hα2 n hn β hβ
      exact ⟨m, hm, by rw [hApp2 β hβ2 m hm, hApp2 α hα2 n hn]; exact hS⟩
  · intro α hα n hn β hβ hβNot
    rcases ZFSet.mem_union.mp hα with hα1 | hα2 <;> rcases ZFSet.mem_union.mp hβ with hβ1 | hβ2
    · rw [hApp1 α hα1 n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBase1.2.2.2.2.2.2.1 α hα1 n hn β hβ1 hβNot
      exact ⟨m, hm, by rw [hApp1 β hβ1 m hm, hApp1 α hα1 n hn]; exact hD⟩
    · refine ⟨∅, ZFSet.omega_zero, ?_⟩
      rw [hApp2 β hβ2 ∅ ZFSet.omega_zero, hApp1 α hα1 n hn]
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      exact fun hz2 hz1 => hDisjPt z (hSub1 α hα1 n hn hz1) (hSub2 β hβ2 ∅ ZFSet.omega_zero hz2)
    · refine ⟨∅, ZFSet.omega_zero, ?_⟩
      rw [hApp1 β hβ1 ∅ ZFSet.omega_zero, hApp2 α hα2 n hn]
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      exact fun hz1 hz2 => hDisjPt z (hSub1 β hβ1 ∅ ZFSet.omega_zero hz1) (hSub2 α hα2 n hn hz2)
    · rw [hApp2 α hα2 n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBase2.2.2.2.2.2.2.1 α hα2 n hn β hβ2 hβNot
      exact ⟨m, hm, by rw [hApp2 β hβ2 m hm, hApp2 α hα2 n hn]; exact hD⟩
  · intro α hα n hn β hβ hβE
    rcases ZFSet.mem_union.mp hα with hα1 | hα2
    · rw [hApp1 α hα1 n hn] at hβ; exact hBase1.2.2.2.2.2.2.2 α hα1 n hn β hβ hβE
    · rw [hApp2 α hα2 n hn] at hβ; exact hBase2.2.2.2.2.2.2.2 α hα2 n hn β hβ hβE
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inl hx), fun α hα n hn => ?_,
      fun α hα n hn β hβ m hm hInc => ?_, fun α hα n hn β hβ m hm hD => ?_⟩
    · rw [hApp1 α hα n hn]
      ext z; rw [ZFSet.mem_inter]
      exact ⟨And.left, fun hz => ⟨hz, hSub1 α hα n hn hz⟩⟩
    · rw [hApp1 β hβ m hm, hApp1 α hα n hn]; exact hInc
    · rw [hApp1 β hβ m hm, hApp1 α hα n hn]; exact hD

/-- Any countable subset of `ω₂^M` is strictly bounded below some ordinal in `ω₂^M`. -/
private lemma exists_bound_of_cntSubset_aleph2 {C : ZFSet.{u}}
    (hC : C ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ d ∈ aleph2In M, ∀ x ∈ C, x ∈ d := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hCM, hCSub, hCCnt⟩ := (mem_cntSubsetsIn h2M).mp hC
  by_cases hEmpty : C = ∅
  · exact ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero,
      fun x hx => (ZFSet.notMem_empty x (hEmpty ▸ hx)).elim⟩
  · have hNe : ∃ c0, c0 ∈ C := by
      by_contra h; push Not at h; apply hEmpty; ext x
      simp only [ZFSet.notMem_empty, iff_false]; exact h x
    obtain ⟨c0, hc0⟩ := hNe
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hCM hW hc0 hCCnt
    have hg2 : ZFSet.IsFunc ZFSet.omega (aleph2In M) g :=
      ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hgSurj.1.1 hpr);
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hCSub hb⟩, hgSurj.1.2⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    obtain ⟨d, hd2, hdBound⟩ := hReg.1.2.2 ZFSet.omega hReg.2 g hgM hg2
    refine ⟨d, hd2, fun x hx => ?_⟩
    obtain ⟨n, hn, hnx⟩ := hgSurj.2 x hx
    exact (apply_eq_of_mem (isFunction_of_isFunc hg2) hnx) ▸ hdBound n hn

/-- Given `d ∈ ω₂^M`, build `b : ω → ω₂^M` with `b(0) = zfSucc d` and `b(k+1) = zfSucc (b k)`. -/
private lemma exists_succ_block_above {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    ∃ b ∈ TransitiveModel.funsIn M ZFSet.omega (aleph2In M),
      (∀ k ∈ ZFSet.omega, ∃ α ∈ aleph2In M, apply b k = zfSucc α) ∧
      (∀ k ∈ ZFSet.omega, d ∈ apply b k) ∧
      (∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, j ∈ k → apply b j ∈ apply b k) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Step1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun k r y =>
    (k = ∅ ∧ y = zfSucc d) ∨
    (∃ j ∈ k, k = zfSucc j ∧ ∀ prev ∈ ran r, ZFSet.pair j prev ∈ r → y = zfSucc prev)
  have hStep1Def : Definable3 M Step1 := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((∀ z ∈ ρ 0, z ≠ z) ∧
          (∀ z ∈ ρ 2, z = ρ 3 ∨ z ∈ ρ 3) ∧ ρ 3 ∈ ρ 2 ∧ ∀ z ∈ ρ 3, z ∈ ρ 2) ∨
        (∃ j ∈ ρ 0, ((∀ z ∈ ρ 0, z = j ∨ z ∈ j) ∧ j ∈ ρ 0 ∧ ∀ z ∈ j, z ∈ ρ 0) ∧
          ∀ prev ∈ ran (ρ 1), ZFSet.pair j prev ∈ ρ 1 →
            (∀ z ∈ ρ 2, z = prev ∨ z ∈ prev) ∧ prev ∈ ρ 2 ∧ ∀ z ∈ prev, z ∈ ρ 2)) :=
      ((PureDelta0.ball 0 (PureDelta0.eq 0 0).not).and
        ((PureDelta0.ball 2 ((PureDelta0.eq 0 4).or (PureDelta0.mem 0 4))).and
          ((PureDelta0.mem 3 2).and (PureDelta0.ball 3 (PureDelta0.mem 0 3))))).or
      (PureDelta0.bex 0
        (((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).and
        (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
          ((PureDelta0.ball 4 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
            ((PureDelta0.mem 0 4).and (PureDelta0.ball 0 (PureDelta0.mem 0 5))))))))
    have hD := ((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n => n)).spec (hT h2M hd2)
    refine hD.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, Step1]
    have hZ : ∀ x y : ZFSet.{u},
        ((∀ z ∈ y, z = x ∨ z ∈ x) ∧ x ∈ y ∧ ∀ z ∈ x, z ∈ y) ↔ y = zfSucc x := fun x y => by
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
        exact ⟨fun hz => h1 z hz, fun h => h.elim (fun e => e ▸ h2) (h3 z)⟩
      · rintro rfl
        exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self x,
          fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
    have hE : ∀ x : ZFSet.{u}, (∀ z ∈ x, z ≠ z) ↔ x = ∅ := fun x =>
      ⟨fun h => by ext z; simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h z hz rfl,
       fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩
    rw [hE, hZ]
    refine or_congr_right (exists_congr fun j => and_congr_right fun _ =>
      and_congr (hZ j (ρ 0)) (forall_congr' fun prev =>
        imp_congr_right fun _ => imp_congr_right fun _ => hZ prev (ρ 2)))
  have hStep1Ex : ∀ k ∈ ZFSet.omega, ∀ r ∈ M, ZFSet.IsFunc k (aleph2In M) r →
      (∀ j ∈ k, Step1 j (restrict r j) (apply r j)) → ∃ y ∈ aleph2In M, Step1 k r y := by
    intro k hk r _ hrFunc _
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero =>
      exact ⟨zfSucc d, zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hd2, Or.inl ⟨rfl, rfl⟩⟩
    | succ m =>
      have hmIn : zfNat m ∈ zfNat (m + 1) :=
        (zfNat_mem_zfNat_iff m (m + 1)).mpr (Nat.lt_succ_self m)
      have hPrev : apply r (zfNat m) ∈ aleph2In M := apply_mem_codomain hrFunc hmIn
      refine ⟨zfSucc (apply r (zfNat m)),
        zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hPrev,
        Or.inr ⟨zfNat m, hmIn, rfl, fun prev _ hMem => ?_⟩⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hrFunc) hMem]
  obtain ⟨b, hbFuns, hbStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega h2M
    (zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hd2)
    hStep1Def hStep1Ex
  obtain ⟨_, hbFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hbFuns
  have hb0 : apply b (zfNat 0) = zfSucc d := by
    rcases hbStep ∅ ZFSet.omega_zero with ⟨_, h⟩ | ⟨j, hj, _⟩
    · exact h
    · exact (ZFSet.notMem_empty j hj).elim
  have hbSucc : ∀ m : ℕ, apply b (zfNat (m + 1)) = zfSucc (apply b (zfNat m)) := by
    intro m
    rcases hbStep (zfNat (m + 1)) (zfNat_mem_omega (m + 1)) with ⟨h0, _⟩ | ⟨j, hj, hEq, hPrev⟩
    · exact (ZFSet.notMem_empty (zfNat m)
        (h0 ▸ (zfNat_mem_zfNat_iff m (m + 1)).mpr (Nat.lt_succ_self m))).elim
    · have hjW : j ∈ ZFSet.omega :=
        isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hjW
      have hmn : n = m := Nat.succ.inj (zfNat_injective hEq.symm)
      subst hmn
      have hP := pair_apply_mem (isFunction_of_isFunc hbFunc)
        (dom_eq_of_isFunc hbFunc ▸ zfNat_mem_omega n)
      have hR : ZFSet.pair (zfNat n) (apply b (zfNat n)) ∈ restrict b (zfNat (n + 1)) :=
        pair_mem_restrict.mpr ⟨hP, (zfNat_mem_zfNat_iff n (n + 1)).mpr (Nat.lt_succ_self n)⟩
      exact hPrev _ (mem_ran.mpr ⟨_, hR⟩) hR
  have hMono : ∀ m n : ℕ, m < n → apply b (zfNat m) ∈ apply b (zfNat n) := by
    intro m n hlt
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hbSucc n]
      by_cases h : m = n
      · subst h; exact mem_zfSucc_self _
      · exact mem_zfSucc.mpr (Or.inr (ih (by omega)))
  refine ⟨b, hbFuns, fun k hk => ?_, fun k hk => ?_, fun j hj k hk hjk => ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero => exact ⟨d, hd2, hb0⟩
    | succ m => exact ⟨apply b (zfNat m), apply_mem_codomain hbFunc (zfNat_mem_omega m), hbSucc m⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    cases m with
    | zero => rw [hb0]; exact mem_zfSucc_self d
    | succ m =>
      have hOrd : ZFSet.IsOrdinal (apply b (zfNat (m + 1))) :=
        isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc (zfNat_mem_omega (m + 1)))
      exact hOrd.isTransitive.mem_trans (hb0 ▸ mem_zfSucc_self d)
        (hMono 0 (m + 1) (Nat.zero_lt_succ m))
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact hMono m n ((zfNat_mem_zfNat_iff m n).mp hjk)

/-- Build an `ω`-sequence of strictly increasing `ω`-blocks of successor ordinals in `ω₂^M`,
all strictly above a given countable set `S ⊆ ω₂^M`. -/
private lemma exists_succ_blocks_above {S : ZFSet.{u}}
    (hS : S ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ B ∈ TransitiveModel.funsIn M ZFSet.omega
        (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)),
      (∀ L ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
        ∃ α ∈ aleph2In M, apply (apply B L) k = zfSucc α) ∧
      (∀ L ∈ ZFSet.omega, ∀ x ∈ S, ∀ k ∈ ZFSet.omega, x ∈ apply (apply B L) k) ∧
      (∀ L ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
        j ∈ k → apply (apply B L) j ∈ apply (apply B L) k) ∧
      (∀ L1 ∈ ZFSet.omega, ∀ L2 ∈ ZFSet.omega, L1 ∈ L2 →
        ∀ k1 ∈ ZFSet.omega, ∀ k2 ∈ ZFSet.omega,
          apply (apply B L1) k1 ∈ apply (apply B L2) k2) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : TransitiveModel.funsIn M ZFSet.omega (aleph2In M) ∈ M :=
    TransitiveModel.funsIn_mem hW h2M
  obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn h2M).mp hS
  let StepB : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun L r b =>
    (∀ k ∈ ZFSet.omega, ∀ y ∈ ran b, ZFSet.pair k y ∈ b →
      ∃ α ∈ aleph2In M, (∀ z ∈ y, z = α ∨ z ∈ α) ∧ α ∈ y ∧ ∀ z ∈ α, z ∈ y) ∧
    (∀ x ∈ S, ∀ k ∈ ZFSet.omega, ∀ y ∈ ran b, ZFSet.pair k y ∈ b → x ∈ y) ∧
    (∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, j ∈ k →
      ∀ y1 ∈ ran b, ZFSet.pair j y1 ∈ b →
      ∀ y2 ∈ ran b, ZFSet.pair k y2 ∈ b → y1 ∈ y2) ∧
    (∀ L' ∈ L, ∀ b' ∈ ran r, ZFSet.pair L' b' ∈ r →
      ∀ k1 ∈ ZFSet.omega, ∀ y1 ∈ ran b', ZFSet.pair k1 y1 ∈ b' →
      ∀ k2 ∈ ZFSet.omega, ∀ y2 ∈ ran b, ZFSet.pair k2 y2 ∈ b → y1 ∈ y2)
  have hStepBDef : Definable3 M StepB := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ k ∈ ρ 3, ∀ y ∈ ran (ρ 2), ZFSet.pair k y ∈ ρ 2 →
          ∃ α ∈ ρ 4, (∀ z ∈ y, z = α ∨ z ∈ α) ∧ α ∈ y ∧ ∀ z ∈ α, z ∈ y) ∧
        (∀ x ∈ ρ 5, ∀ k ∈ ρ 3, ∀ y ∈ ran (ρ 2), ZFSet.pair k y ∈ ρ 2 → x ∈ y) ∧
        (∀ j ∈ ρ 3, ∀ k ∈ ρ 3, j ∈ k →
          ∀ y1 ∈ ran (ρ 2), ZFSet.pair j y1 ∈ ρ 2 →
          ∀ y2 ∈ ran (ρ 2), ZFSet.pair k y2 ∈ ρ 2 → y1 ∈ y2) ∧
        (∀ L' ∈ ρ 0, ∀ b' ∈ ran (ρ 1), ZFSet.pair L' b' ∈ ρ 1 →
          ∀ k1 ∈ ρ 3, ∀ y1 ∈ ran b', ZFSet.pair k1 y1 ∈ b' →
          ∀ k2 ∈ ρ 3, ∀ y2 ∈ ran (ρ 2), ZFSet.pair k2 y2 ∈ ρ 2 → y1 ∈ y2)) :=
      (PureDelta0.ball 3 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.bex 6 ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))).and
      ((PureDelta0.ball 5 (PureDelta0.ball 4 (PureDelta0.ball_ran 4
        ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0))))).and
      ((PureDelta0.ball 3 (PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp
          (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.mem 1 0)))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 5 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.ball 7 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
            (PureDelta0.mem 2 0))))))))))))
    have hD := ((((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | 5 => 2 | n => n)).spec hW).spec h2M).spec
      hSM
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, StepB]
  obtain ⟨b0, hb0Funs, _, _, _⟩ :=
    exists_succ_block_above (M := M) (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  have hStepBEx : ∀ L ∈ ZFSet.omega, ∀ r ∈ M,
      ZFSet.IsFunc L (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) r →
      (∀ L' ∈ L, StepB L' (restrict r L') (apply r L')) →
      ∃ b ∈ TransitiveModel.funsIn M ZFSet.omega (aleph2In M), StepB L r b := by
    intro L hLW r hrM hrFunc _
    -- `U := S ∪ ⋃_{b' ∈ ran r} ran b'` is a countable subset of `ω₂^M`!
    let Rels := ZFSet.sep (fun z => ∃ b' ∈ ran r, z ∈ ran b') (aleph2In M)
    have hRelsM : Rels ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ b' ∈ ran (ρ 1), ∃ k ∈ ρ 2, ZFSet.pair k (ρ 0) ∈ b') :=
        PureDelta0.bex_ran 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 2 1))
      have hD1 := hRaw.toDefinable1 (M := M) [r, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h2M
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun b' => and_congr_right fun hb' => ⟨fun ⟨k, _, hkb⟩ =>
        mem_ran.mpr ⟨k, hkb⟩, fun hz => ?_⟩
      obtain ⟨k, hkb⟩ := mem_ran.mp hz
      obtain ⟨L', hL'⟩ := mem_ran.mp hb'
      have hb'F :=
        ((TransitiveModel.mem_funsIn hW h2M).mp (ZFSet.pair_mem_prod.mp (hrFunc.1 hL')).2).2
      exact ⟨k, (ZFSet.pair_mem_prod.mp (hb'F.1 hkb)).1, hkb⟩
    have hRelsCnt : IsCountableIn M Rels := by
      -- Map `(L', k) ∈ L × ω` to `apply (apply r L') k`, surjecting onto `Rels`!
      have hLM : L ∈ M := hT hW hLW
      have hLWM : ZFSet.prod L ZFSet.omega ∈ M := TransitiveModel.prod_mem hLM hW
      have hLWCnt : IsCountableIn M (ZFSet.prod L ZFSet.omega) :=
        hasInjectionIn_trans hLWM (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hLM hW hW hW
            (hasInjectionIn_of_subset hLM (fun x hx =>
              isOrdinal_omega.isTransitive.mem_trans hx hLW))
            (hasInjectionIn_refl hW))
          hasInjectionIn_omega_prod_omega
      let g := ZFSet.sep (fun pr => ∃ L' ∈ L, ∃ k ∈ ZFSet.omega, ∃ b' ∈ ran r,
          ZFSet.pair L' b' ∈ r ∧ ∃ z ∈ Rels, ZFSet.pair k z ∈ b' ∧
          pr = ZFSet.pair (ZFSet.pair L' k) z) (ZFSet.prod (ZFSet.prod L ZFSet.omega) Rels)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ L' ∈ ρ 1, ∃ k ∈ ρ 2, ∃ b' ∈ ran (ρ 3), ZFSet.pair L' b' ∈ ρ 3 ∧
              ∃ z ∈ ρ 4, ZFSet.pair k z ∈ b' ∧
              ∃ p ∈ ρ 5, p = ZFSet.pair L' k ∧ ρ 0 = ZFSet.pair p z) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
            (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 1).and
              (PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and (PureDelta0.isPair 0 1 5))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [L, ZFSet.omega, r, Rels, ZFSet.prod L ZFSet.omega]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hLWM hRelsM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun L' => and_congr_right fun hL' =>
          exists_congr fun k => and_congr_right fun hk =>
          exists_congr fun b' => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun z => and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
            ⟨ZFSet.pair L' k, ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, rfl, h0⟩⟩
      have hgSurj : IsSurjection (ZFSet.prod L ZFSet.omega) Rels g := by
        refine ⟨⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun z hz => ?_⟩
        · obtain ⟨L', hL', k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
          have hP1 := pair_apply_mem (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc ▸ hL')
          have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hrFunc hL')).2
          have hP2 := pair_apply_mem (isFunction_of_isFunc hb'F) (dom_eq_of_isFunc hb'F ▸ hk)
          have hzR : apply (apply r L') k ∈ Rels := ZFSet.mem_sep.mpr
            ⟨apply_mem_codomain hb'F hk, apply r L', mem_ran.mpr ⟨L', hP1⟩, mem_ran.mpr ⟨k, hP2⟩⟩
          refine ⟨apply (apply r L') k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hzR⟩,
            L', hL', k, hk, apply r L', mem_ran.mpr ⟨L', hP1⟩, hP1, _, hzR, hP2, rfl⟩,
            fun z' hz' => ?_⟩
          obtain ⟨_, L1, _, k1, _, b1, _, h1, z1, _, h2, hEq⟩ := ZFSet.mem_sep.mp hz'
          obtain ⟨hLk, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hLk
          have hb1 : b1 = apply r L' := (isFunction_of_isFunc hrFunc).2 L' b1 _ h1 hP1
          subst hb1
          exact (isFunction_of_isFunc hb'F).2 k z' _ h2 hP2
        · obtain ⟨_, b', hb', hzRan⟩ := ZFSet.mem_sep.mp hz
          obtain ⟨L', hL'b'⟩ := mem_ran.mp hb'
          have hL' : L' ∈ L := (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).1
          have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp
            (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).2).2
          obtain ⟨k, hkz⟩ := mem_ran.mp hzRan
          have hk : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hb'F.1 hkz)).1
          exact ⟨ZFSet.pair L' k, ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hL', hk⟩, hz⟩,
              L', hL', k, hk, b', hb', hL'b', z, hz, hkz, rfl⟩⟩
      exact isCountableIn_of_hasSurjectionIn hRelsM hLWM ⟨g, hgM, hgSurj⟩ hLWCnt
    have hUCnt : S ∪ Rels ∈ cntSubsetsIn M (aleph2In M) :=
      (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.union_mem hSM hRelsM,
        fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hSSub h) (fun h =>
          (ZFSet.mem_sep.mp h).1),
        isCountableIn_union hSM hRelsM hSCnt hRelsCnt⟩
    obtain ⟨d, hd2, hdBound⟩ := exists_bound_of_cntSubset_aleph2 hUCnt
    obtain ⟨b, hbFuns, hbSucc, hbGt, hbMono⟩ := exists_succ_block_above hd2
    obtain ⟨_, hbFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hbFuns
    refine ⟨b, hbFuns, ?_, ?_, ?_, ?_⟩
    · intro k hk y _ hky
      have hyEq : y = apply b k := (apply_eq_of_mem (isFunction_of_isFunc hbFunc) hky).symm
      obtain ⟨α, hα2, hEq⟩ := hbSucc k hk
      refine ⟨α, hα2, ?_⟩
      rw [hyEq, hEq]
      exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self α,
        fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
    · intro x hx k hk y _ hky
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hky]
      exact (isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc hk)).isTransitive.mem_trans
        (hdBound x (ZFSet.mem_union.mpr (Or.inl hx))) (hbGt k hk)
    · intro j hj k hk hjk y1 _ hj1 y2 _ hk2
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hj1,
        ← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hk2]
      exact hbMono j hj k hk hjk
    · intro L' _ b' hb' hL'b' k1 _ y1 _ hk1 k2 hk2 y2 _ hk2y
      have hb'F := ((TransitiveModel.mem_funsIn hW h2M).mp
        (ZFSet.pair_mem_prod.mp (hrFunc.1 hL'b')).2).2
      have hy1R : y1 ∈ Rels := ZFSet.mem_sep.mpr
        ⟨(ZFSet.pair_mem_prod.mp (hb'F.1 hk1)).2, b', hb', mem_ran.mpr ⟨k1, hk1⟩⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hbFunc) hk2y]
      exact (isOrdinal_aleph2In.mem (apply_mem_codomain hbFunc hk2)).isTransitive.mem_trans
        (hdBound y1 (ZFSet.mem_union.mpr (Or.inr hy1R))) (hbGt k2 hk2)
  obtain ⟨B, hBFuns, hBStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega hFM hb0Funs hStepBDef
    hStepBEx
  obtain ⟨_, hBFunc⟩ := (TransitiveModel.mem_funsIn hW hFM).mp hBFuns
  have hPairB : ∀ L ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
      ZFSet.pair k (apply (apply B L) k) ∈ apply B L := fun L hL k hk => by
    have hLF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBFunc hL)).2
    exact pair_apply_mem (isFunction_of_isFunc hLF) (dom_eq_of_isFunc hLF ▸ hk)
  refine ⟨B, hBFuns, fun L hL k hk => ?_, fun L hL x hx k hk => ?_,
    fun L hL j hj k hk hjk => ?_, fun L1 hL1 L2 hL2 h12 k1 hk1 k2 hk2 => ?_⟩
  · have hP := hPairB L hL k hk
    obtain ⟨α, hα2, h1, h2, h3⟩ := (hBStep L hL).1 k hk _ (mem_ran.mpr ⟨k, hP⟩) hP
    refine ⟨α, hα2, ?_⟩
    ext z; rw [mem_zfSucc]
    exact ⟨fun hz => h1 z hz, fun h => h.elim (fun e => e ▸ h2) (h3 z)⟩
  · have hP := hPairB L hL k hk
    exact (hBStep L hL).2.1 x hx k hk _ (mem_ran.mpr ⟨k, hP⟩) hP
  · have hP1 := hPairB L hL j hj
    have hP2 := hPairB L hL k hk
    exact (hBStep L hL).2.2.1 j hj k hk hjk _ (mem_ran.mpr ⟨j, hP1⟩) hP1 _ (mem_ran.mpr ⟨k,
      hP2⟩) hP2
  · have hPB1 := pair_apply_mem (isFunction_of_isFunc hBFunc) (dom_eq_of_isFunc hBFunc ▸ hL1)
    have hRes : ZFSet.pair L1 (apply B L1) ∈ restrict B L2 := pair_mem_restrict.mpr ⟨hPB1, h12⟩
    have hP1 := hPairB L1 hL1 k1 hk1
    have hP2 := hPairB L2 hL2 k2 hk2
    exact (hBStep L2 hL2).2.2.2 L1 h12 _ (mem_ran.mpr ⟨L1, hRes⟩) hRes
      k1 hk1 _ (mem_ran.mpr ⟨k1, hP1⟩) hP1 k2 hk2 _ (mem_ran.mpr ⟨k2, hP2⟩) hP2

/-- Helper for `fresh_leftSep_embed`: proves membership of the embedding graph `ι ∈ M`. -/
private lemma fresh_leftSep_embed_mem {γ h Blk : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M) (hhM : h ∈ M) (hBlkM : Blk ∈ M) :
    ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega,
      (s = ∅ ∧ pr = ZFSet.pair s γ) ∨
      (s ≠ ∅ ∧ ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair s k ∈ h ∧
        ∃ b ∈ ran Blk, ZFSet.pair L b ∈ Blk ∧ ∃ y ∈ aleph2In M, ZFSet.pair k y ∈ b ∧
          pr = ZFSet.pair s y))
    (ZFSet.prod (finSeqs ZFSet.omega) (aleph2In M)) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s ∈ ρ 1,
        ((∀ z ∈ s, z ≠ z) ∧ ρ 0 = ZFSet.pair s (ρ 2)) ∨
        ((∃ z ∈ s, z = z) ∧ ∃ L ∈ ρ 3, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧
          (∀ x ∈ dom s, x ∈ L) ∧ ∃ k ∈ ρ 3, ZFSet.pair s k ∈ ρ 4 ∧
          ∃ b ∈ ran (ρ 5), ZFSet.pair L b ∈ ρ 5 ∧ ∃ y ∈ ρ 6, ZFSet.pair k y ∈ b ∧
            ρ 0 = ZFSet.pair s y)) :=
    PureDelta0.bex 1
      (((PureDelta0.ball 0 (PureDelta0.eq 0 0).not).and (PureDelta0.isPair 0 3 1)).or
      ((PureDelta0.bex 0 (PureDelta0.eq 0 0)).and
        (PureDelta0.bex 4
          ((PureDelta0.ball 0 (PureDelta0.bex_ran 2 (PureDelta0.pair_mem 1 0 3))).and
          ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
              (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 2 0 9).and
                (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 1).and
                  (PureDelta0.isPair 4 0 5))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, γ, ZFSet.omega, h, Blk, aleph2In M]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hFM
      · exact hT h2M hγ
      · exact hW
      · exact hhM
      · exact hBlkM
      · exact h2M)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hFM h2M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun s => and_congr_right fun _ => or_congr ?_ ?_
  · refine and_congr_left fun _ => ⟨fun h0 => by
      ext z; simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h0 z hz rfl,
      fun h0 z hz => (ZFSet.notMem_empty z (h0 ▸ hz)).elim⟩
  · refine and_congr ⟨fun ⟨z, hz, _⟩ h0 => ZFSet.notMem_empty z (h0 ▸ hz), fun hne => by
      by_contra h; push Not at h; apply hne; ext z
      simp only [ZFSet.notMem_empty, iff_false]; exact fun hz => h z hz⟩ ?_
    refine exists_congr fun L => and_congr_right fun _ => ?_
    have hDomEq : ((∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ ∀ x ∈ dom s, x ∈ L) ↔
        L = dom s := by
      constructor
      · rintro ⟨h1, h2⟩; ext x
        exact ⟨fun hx => let ⟨v, _, hxv⟩ := h1 x hx; mem_dom.mpr ⟨v, hxv⟩, h2 x⟩
      · rintro rfl
        exact ⟨fun x hx => let ⟨v, hxv⟩ := mem_dom.mp hx; ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩,
          fun _ h => h⟩
    rw [← and_assoc, hDomEq]

/-- Helper for `exists_fresh_leftSepBase`: builds an order-respecting embedding
`ι : finSeqs ω ↪ ω₂^M` with `ι(∅) = γ`, range disjoint from `Dp`, and all nonempty images
outside `limitOrdsOmega2 M`. -/
private lemma fresh_leftSep_embed {Dp γ : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hγ : γ ∈ aleph2In M) (hγNot : γ ∉ Dp) :
    ∃ ι ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι ∧
      apply ι ∅ = γ ∧
      (∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
        apply ι s1 = apply ι s2 → s1 = s2) ∧
      (∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
        dom s1 ∈ dom s2 → apply ι s1 ∈ apply ι s2) ∧
      ran ι ∈ cntSubsetsIn M (aleph2In M) ∧ γ ∈ ran ι ∧ Dp ∩ ran ι = ∅ ∧
      (∀ t ∈ finSeqs ZFSet.omega, t ≠ ∅ → apply ι t ∉ limitOrdsOmega2 M) := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  obtain ⟨hDpM, hDpSub, hDpCnt⟩ := (mem_cntSubsetsIn h2M).mp hDp
  have hS : insert γ Dp ∈ cntSubsetsIn M (aleph2In M) := by
    have hEqIns : insert γ Dp = {γ} ∪ Dp := by
      ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
    have hInsM : insert γ Dp ∈ M := hEqIns ▸
      TransitiveModel.union_mem (TransitiveModel.singleton_mem (hT h2M hγ)) hDpM
    refine (mem_cntSubsetsIn h2M).mpr ⟨hInsM, fun x hx => ?_, ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxD
      · exact hγ
      · exact hDpSub hxD
    · rw [hEqIns]
      exact isCountableIn_union (TransitiveModel.singleton_mem (hT h2M hγ)) hDpM
        (isCountableIn_singleton (hT h2M hγ)) hDpCnt
  obtain ⟨Blk, hBlkFuns, hBlkSucc, hBlkGt, hBlkMonoK, hBlkMonoL⟩ := exists_succ_blocks_above hS
  obtain ⟨hBlkM, hBlkFunc⟩ :=
    (TransitiveModel.mem_funsIn hW (TransitiveModel.funsIn_mem hW h2M)).mp hBlkFuns
  obtain ⟨h, hhM, hhInj⟩ :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ hx => hx) hFM
  let ι := ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega,
      (s = ∅ ∧ pr = ZFSet.pair s γ) ∨
      (s ≠ ∅ ∧ ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair s k ∈ h ∧
        ∃ b ∈ ran Blk, ZFSet.pair L b ∈ Blk ∧ ∃ y ∈ aleph2In M, ZFSet.pair k y ∈ b ∧
          pr = ZFSet.pair s y))
    (ZFSet.prod (finSeqs ZFSet.omega) (aleph2In M))
  have hιM : ι ∈ M := fresh_leftSep_embed_mem hγ hhM hBlkM
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  have hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι := by
    refine ⟨ZFSet.sep_subset, fun s hs => ?_⟩
    by_cases hs0 : s = ∅
    · refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hγ⟩,
        s, hs, Or.inl ⟨hs0, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, s', _, ⟨_, hEq⟩ | ⟨hne, _, _, _, _, _, _, _, _, _, _, _, _, hEq⟩⟩ :=
        ZFSet.mem_sep.mp hy
      · exact (ZFSet.pair_inj.mp hEq).2
      · exact (hne ((ZFSet.pair_inj.mp hEq).1.symm.trans hs0)).elim
    · have hLW := (hDomFin s hs).1
      have hkP := pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs)
      have hkW := apply_mem_codomain hhInj.1 hs
      have hBlkP := pair_apply_mem (isFunction_of_isFunc hBlkFunc) (dom_eq_of_isFunc hBlkFunc ▸ hLW)
      have hbF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBlkFunc hLW)).2
      have hyP := pair_apply_mem (isFunction_of_isFunc hbF) (dom_eq_of_isFunc hbF ▸ hkW)
      have hy2 := apply_mem_codomain hbF hkW
      refine ⟨apply (apply Blk (dom s)) (apply h s), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hy2⟩, s, hs, Or.inr ⟨hs0, dom s, hLW, rfl,
          apply h s, hkW, hkP, apply Blk (dom s), mem_ran.mpr ⟨_, hBlkP⟩, hBlkP,
          _, hy2, hyP, rfl⟩⟩, fun y' hy' => ?_⟩
      obtain ⟨_, s', _, ⟨hs'0, hEq⟩ | ⟨_, L', _, hL', k', _, hk', b', _, hb', y1, _, hy1, hEq⟩⟩ :=
        ZFSet.mem_sep.mp hy'
      · exact (hs0 ((ZFSet.pair_inj.mp hEq).1.trans hs'0)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        subst hL'
        have hkEq : k' = apply h s := (isFunction_of_isFunc hhInj.1).2 s k' _ hk' hkP
        subst hkEq
        have hbEq : b' = apply Blk (dom s) :=
          (isFunction_of_isFunc hBlkFunc).2 (dom s) b' _ hb' hBlkP
        subst hbEq
        exact (isFunction_of_isFunc hbF).2 (apply h s) y' _ hy1 hyP
  have hι0 : apply ι ∅ = γ := by
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hιFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0FS, hγ⟩, ∅, h0FS, Or.inl ⟨rfl, rfl⟩⟩)
  have hιNe : ∀ s ∈ finSeqs ZFSet.omega, s ≠ ∅ →
      apply ι s = apply (apply Blk (dom s)) (apply h s) := by
    intro s hs hs0
    have hLW := (hDomFin s hs).1
    have hkP := pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs)
    have hkW := apply_mem_codomain hhInj.1 hs
    have hBlkP := pair_apply_mem (isFunction_of_isFunc hBlkFunc) (dom_eq_of_isFunc hBlkFunc ▸ hLW)
    have hbF := ((TransitiveModel.mem_funsIn hW h2M).mp (apply_mem_codomain hBlkFunc hLW)).2
    have hyP := pair_apply_mem (isFunction_of_isFunc hbF) (dom_eq_of_isFunc hbF ▸ hkW)
    exact apply_eq_of_mem (isFunction_of_isFunc hιFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, apply_mem_codomain hbF hkW⟩, s, hs,
        Or.inr ⟨hs0, dom s, hLW, rfl, apply h s, hkW, hkP,
          apply Blk (dom s), mem_ran.mpr ⟨_, hBlkP⟩, hBlkP, _,
          apply_mem_codomain hbF hkW, hyP, rfl⟩⟩)
  have hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2 := by
    intro s1 hs1 s2 hs2 hEq
    by_cases h1 : s1 = ∅ <;> by_cases h2 : s2 = ∅
    · rw [h1, h2]
    · rw [h1, hι0, hιNe s2 hs2 h2] at hEq
      have hGt := hBlkGt (dom s2) (hDomFin s2 hs2).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        (apply h s2) (apply_mem_codomain hhInj.1 hs2)
      exact (ZFSet.mem_irrefl γ (hEq ▸ hGt)).elim
    · rw [h2, hι0, hιNe s1 hs1 h1] at hEq
      have hGt := hBlkGt (dom s1) (hDomFin s1 hs1).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        (apply h s1) (apply_mem_codomain hhInj.1 hs1)
      exact (ZFSet.mem_irrefl γ (hEq.symm ▸ hGt)).elim
    · rw [hιNe s1 hs1 h1, hιNe s2 hs2 h2] at hEq
      have hL1 := (hDomFin s1 hs1).1; have hL2 := (hDomFin s2 hs2).1
      have hk1 := apply_mem_codomain hhInj.1 hs1; have hk2 := apply_mem_codomain hhInj.1 hs2
      have hLEq : dom s1 = dom s2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hL1)
            (isOrdinal_omega.mem hL2) with hlt | heq | hgt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hBlkMonoL _ hL1 _ hL2 hlt _ hk1 _ hk2)).elim
        · exact heq
        · exact (ZFSet.mem_irrefl _ (hEq.symm ▸ hBlkMonoL _ hL2 _ hL1 hgt _ hk2 _ hk1)).elim
      rw [hLEq] at hEq
      have hkEq : apply h s1 = apply h s2 := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk1)
            (isOrdinal_omega.mem hk2) with hlt | heq | hgt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hBlkMonoK _ hL2 _ hk1 _ hk2 hlt)).elim
        · exact heq
        · exact (ZFSet.mem_irrefl _ (hEq.symm ▸ hBlkMonoK _ hL2 _ hk2 _ hk1 hgt)).elim
      exact hhInj.2 s1 hs1 s2 hs2 (apply h s1) hk1
        (pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs1))
        (hkEq ▸ pair_apply_mem (isFunction_of_isFunc hhInj.1) (dom_eq_of_isFunc hhInj.1 ▸ hs2))
  have hιDomMono : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      dom s1 ∈ dom s2 → apply ι s1 ∈ apply ι s2 := by
    intro s1 hs1 s2 hs2 hlt
    have hs2Ne : s2 ≠ ∅ := fun h0 => by
      have : dom s2 = ∅ := by ext x; simp [h0, mem_dom, ZFSet.notMem_empty]
      exact ZFSet.notMem_empty (dom s1) (this ▸ hlt)
    by_cases hs10 : s1 = ∅
    · rw [hs10, hι0, hιNe s2 hs2 hs2Ne]
      exact hBlkGt _ (hDomFin s2 hs2).1 γ (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
        _ (apply_mem_codomain hhInj.1 hs2)
    · rw [hιNe s1 hs1 hs10, hιNe s2 hs2 hs2Ne]
      exact hBlkMonoL _ (hDomFin s1 hs1).1 _ (hDomFin s2 hs2).1 hlt
        _ (apply_mem_codomain hhInj.1 hs1) _ (apply_mem_codomain hhInj.1 hs2)
  let D2 := ran ι
  have hD2M : D2 ∈ M := ran_mem hιM
  have hD2Sub : D2 ⊆ aleph2In M := fun y hy => by
    obtain ⟨s, hsy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hιFunc.1 hsy)).2
  have hD2Cnt : D2 ∈ cntSubsetsIn M (aleph2In M) := by
    refine (mem_cntSubsetsIn h2M).mpr ⟨hD2M, hD2Sub, ?_⟩
    have hιSurj : IsSurjection (finSeqs ZFSet.omega) D2 ι :=
      ⟨⟨fun pr hpr => let ⟨s, hs, y, _, hEq⟩ := ZFSet.mem_prod.mp (hιFunc.1 hpr);
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hEq ▸ hpr⟩⟩, hιFunc.2⟩,
        fun y hy => let ⟨s, hsy⟩ := mem_ran.mp hy;
          ⟨s, (ZFSet.pair_mem_prod.mp (hιFunc.1 hsy)).1, hsy⟩⟩
    exact isCountableIn_of_hasSurjectionIn hD2M hFM ⟨ι, hιM, hιSurj⟩
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ hx => hx) hFM)
  have hγD2 : γ ∈ D2 := by
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact mem_ran.mpr ⟨∅, hι0 ▸ pair_apply_mem (isFunction_of_isFunc hιFunc)
      (dom_eq_of_isFunc hιFunc ▸ h0FS)⟩
  have hDisjD : Dp ∩ D2 = ∅ := by
    ext x; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hxDp hxD2
    obtain ⟨s, hsx⟩ := mem_ran.mp hxD2
    have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsx)).1
    have hxEq : x = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsx).symm
    by_cases hs0 : s = ∅
    · rw [hxEq, hs0, hι0] at hxDp; exact hγNot hxDp
    · have hGt := hBlkGt _ (hDomFin s hs).1 x (ZFSet.mem_insert_iff.mpr (Or.inr hxDp))
        _ (apply_mem_codomain hhInj.1 hs)
      rw [← hιNe s hs hs0, ← hxEq] at hGt
      exact ZFSet.mem_irrefl x hGt
  refine ⟨ι, hιM, hιFunc, hι0, hιInj, hιDomMono, hD2Cnt, hγD2, hDisjD, fun t ht htNe hLim => ?_⟩
  obtain ⟨δ, _, hSucc⟩ := hBlkSucc _ (hDomFin t ht).1 _ (apply_mem_codomain hhInj.1 ht)
  exact zfSucc_notMem_limitOrdsOmega2 δ (((hιNe t ht htNe).trans hSucc) ▸ hLim)

/-- Helper for `exists_fresh_leftSepBase`: transports the `ω^{<ω}` neighborhood base along `ι`. -/
private lemma fresh_leftSep_base_mk {ι : ZFSet.{u}} (hιM : ι ∈ M)
    (hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι)
    (hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2) :
    let D2 := ran ι
    ∃ B2 ∈ M, ZFSet.IsFunc (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2) B2 ∧
      (∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ y,
        y ∈ apply B2 (ZFSet.pair (apply ι s) n) ↔
          y = apply ι s ∨ ∃ t ∈ finSeqs ZFSet.omega, y = apply ι t ∧ (∀ p ∈ s, p ∈ t) ∧
            ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  let D2 := ran ι
  have hD2M : D2 ∈ M := ran_mem hιM
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  let B2 := ZFSet.sep (fun pr => ∃ α ∈ D2, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M D2,
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair s α ∈ ι ∧
      (∀ y ∈ U, y = α ∨ ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair t y ∈ ι ∧ (∀ p ∈ s, p ∈ t) ∧
        ∃ L ∈ ZFSet.omega, L = dom s ∧ ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair L k ∈ t) ∧
      (α ∈ U ∧ ∀ t ∈ finSeqs ZFSet.omega, ∀ y ∈ D2, ZFSet.pair t y ∈ ι → (∀ p ∈ s, p ∈ t) →
        ∀ L ∈ ZFSet.omega, L = dom s → ∀ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) →
          ZFSet.pair L k ∈ t → y ∈ U))
    (ZFSet.prod (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2))
  have hB2M : B2 ∈ M := by
    have hPD2M := TransitiveModel.powersetIn_mem hD2M
    have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ y ∈ ρ 1, y = ρ 3 ∨ ∃ t ∈ ρ 8, ZFSet.pair t y ∈ ρ 9 ∧ (∀ q ∈ ρ 0, q ∈ t) ∧
          ∃ L ∈ ρ 6, (∀ x ∈ L, ∃ v ∈ ran (ρ 0), ZFSet.pair x v ∈ ρ 0) ∧ (∀ x ∈ dom (ρ 0), x ∈ L) ∧
          ∃ k ∈ ρ 6, (ρ 2 = k ∨ ρ 2 ∈ k) ∧ ZFSet.pair L k ∈ t) :=
      PureDelta0.ball 1 ((PureDelta0.eq 0 4).or
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 1 11).and
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 8
              ((PureDelta0.ball 0 (PureDelta0.bex_ran 4 (PureDelta0.pair_mem 1 0 5))).and
              ((PureDelta0.ball_dom 3 (PureDelta0.mem 0 1)).and
                (PureDelta0.bex 9 (((PureDelta0.eq 6 0).or (PureDelta0.mem 6 0)).and
                  (PureDelta0.pair_mem 1 0 2))))))))))
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 3 ∈ ρ 1 ∧ ∀ t ∈ ρ 8, ∀ y ∈ ρ 5, ZFSet.pair t y ∈ ρ 9 → (∀ q ∈ ρ 0, q ∈ t) →
          ∀ L ∈ ρ 6, (∀ x ∈ L, ∃ v ∈ ran (ρ 0), ZFSet.pair x v ∈ ρ 0) →
            (∀ x ∈ dom (ρ 0), x ∈ L) →
          ∀ k ∈ ρ 6, (ρ 2 = k ∨ ρ 2 ∈ k) → ZFSet.pair L k ∈ t → y ∈ ρ 1) :=
      (PureDelta0.mem 3 1).and
        (PureDelta0.ball 8 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.ball 2 (PureDelta0.mem 0 2)).imp
            (PureDelta0.ball 8
              ((PureDelta0.ball 0 (PureDelta0.bex_ran 4 (PureDelta0.pair_mem 1 0 5))).imp
              ((PureDelta0.ball_dom 3 (PureDelta0.mem 0 1)).imp
                (PureDelta0.ball 9 (((PureDelta0.eq 6 0).or (PureDelta0.mem 6 0)).imp
                  ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 2 5)))))))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
          (∃ p ∈ ρ 6, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U) ∧
          ∃ s ∈ ρ 4, ZFSet.pair s α ∈ ρ 5 ∧
          (∀ y ∈ U, y = α ∨ ∃ t ∈ ρ 4, ZFSet.pair t y ∈ ρ 5 ∧ (∀ q ∈ s, q ∈ t) ∧
            ∃ L ∈ ρ 2, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ (∀ x ∈ dom s, x ∈ L) ∧
            ∃ k ∈ ρ 2, (n = k ∨ n ∈ k) ∧ ZFSet.pair L k ∈ t) ∧
          (α ∈ U ∧ ∀ t ∈ ρ 4, ∀ y ∈ ρ 1, ZFSet.pair t y ∈ ρ 5 → (∀ q ∈ s, q ∈ t) →
            ∀ L ∈ ρ 2, (∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) → (∀ x ∈ dom s, x ∈ L) →
            ∀ k ∈ ρ 2, (n = k ∨ n ∈ k) → ZFSet.pair L k ∈ t → y ∈ U)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 9 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and (hRaw1.and hRaw2))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D2, ZFSet.omega, TransitiveModel.powersetIn M D2, finSeqs ZFSet.omega, ι,
        ZFSet.prod D2 ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hD2M
        · exact hW
        · exact hPD2M
        · exact hFM
        · exact hιM
        · exact TransitiveModel.prod_mem hD2M hW)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hD2M hW) hPD2M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun hα =>
      exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun U => and_congr_right fun _ => ?_
    have hPEq : (∃ p ∈ ZFSet.prod D2 ZFSet.omega, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U) ↔
        ρ 0 = ZFSet.pair (ZFSet.pair α n) U :=
      ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0⟩⟩
    rw [hPEq]
    refine and_congr_right fun _ => exists_congr fun s => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
    have hDomEq : ∀ L, ((∀ x ∈ L, ∃ v ∈ ran s, ZFSet.pair x v ∈ s) ∧ ∀ x ∈ dom s, x ∈ L) ↔
        L = dom s := fun L => by
      constructor
      · rintro ⟨h1, h2⟩; ext x
        exact ⟨fun hx => let ⟨v, _, hxv⟩ := h1 x hx; mem_dom.mpr ⟨v, hxv⟩, h2 x⟩
      · rintro rfl
        exact ⟨fun x hx => let ⟨v, hxv⟩ := mem_dom.mp hx; ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩,
          fun _ h => h⟩
    refine and_congr (forall_congr' fun y => imp_congr_right fun _ =>
      or_congr_right (exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun L => and_congr_right fun _ => by
          rw [← and_assoc, hDomEq L]))
      (and_congr_right fun _ => forall_congr' fun t => imp_congr_right fun _ =>
        forall_congr' fun y => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => forall_congr' fun L => imp_congr_right fun _ => by
          rw [← and_imp, hDomEq L])
  have hB2Func : ZFSet.IsFunc (ZFSet.prod D2 ZFSet.omega) (TransitiveModel.powersetIn M D2) B2 := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨s, hsα⟩ := mem_ran.mp hα
    have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
    let U := ZFSet.sep (fun y => y = α ∨ ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair t y ∈ ι ∧
        (∀ p ∈ s, p ∈ t) ∧ ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t) D2
    have hUM : U ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 = ρ 1 ∨ ∃ t ∈ ρ 2, ZFSet.pair t (ρ 0) ∈ ρ 3 ∧ (∀ p ∈ ρ 4, p ∈ t) ∧
            ∃ k ∈ ρ 5, (ρ 6 = k ∨ ρ 6 ∈ k) ∧ ZFSet.pair (ρ 7) k ∈ t) :=
        (PureDelta0.eq 0 1).or (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
          ((PureDelta0.ball 5 (PureDelta0.mem 0 1)).and
            (PureDelta0.bex 6 (((PureDelta0.eq 8 0).or (PureDelta0.mem 8 0)).and
              (PureDelta0.pair_mem 9 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [α, finSeqs ZFSet.omega, ι, s, ZFSet.omega, n, dom s]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hT hD2M hα
          · exact hFM
          · exact hιM
          · exact hT hFM hs
          · exact hW
          · exact hT hW hn
          · exact hT hW (hDomFin s hs).1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hD2M
    have hUPow : U ∈ TransitiveModel.powersetIn M D2 :=
      (TransitiveModel.mem_powersetIn hD2M).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hUPow⟩,
      α, hα, n, hn, U, hUPow, rfl, s, hs, hsα,
      fun y hy => by
        rcases (ZFSet.mem_sep.mp hy).2 with rfl | ⟨t, ht, hty, hst, k, hk, hnk, hLk⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨t, ht, hty, hst, dom s, (hDomFin s hs).1, rfl, k, hk, hnk, hLk⟩,
      ZFSet.mem_sep.mpr ⟨hα, Or.inl rfl⟩, fun t ht y hyD hty hst L _ hL k hk hnk hLk =>
        ZFSet.mem_sep.mpr ⟨hyD, Or.inr ⟨t, ht, hty, hst, k, hk, hnk, hL ▸ hLk⟩⟩⟩, fun U' hU' => ?_⟩
    obtain ⟨_, α', _, n', _, U1, hU1Pow, hEq, s', hs', hs'α, hF, hαU1, hB⟩ := ZFSet.mem_sep.mp hU'
    obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    have hsEq : s' = s := hιInj s' hs' s hs
      ((apply_eq_of_mem (isFunction_of_isFunc hιFunc) hs'α).trans
        (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm)
    rw [hsEq] at hF hB
    have hU1Sub := ((TransitiveModel.mem_powersetIn hD2M).mp hU1Pow).2
    ext y; rw [ZFSet.mem_sep]
    constructor
    · intro hy
      refine ⟨hU1Sub hy, ?_⟩
      rcases hF y hy with rfl | ⟨t, ht, hty, hst, L, _, hL, k, hk, hnk, hLk⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨t, ht, hty, hst, k, hk, hnk, hL ▸ hLk⟩
    · rintro ⟨hyD, rfl | ⟨t, ht, hty, hst, k, hk, hnk, hLk⟩⟩
      · exact hαU1
      · exact hB t ht y hyD hty hst (dom s) (hDomFin s hs).1 rfl k hk hnk hLk
  refine ⟨B2, hB2M, hB2Func, fun s hs n hn y => ?_⟩
  have hαP := pair_apply_mem (isFunction_of_isFunc hιFunc) (dom_eq_of_isFunc hιFunc ▸ hs)
  have hαD : apply ι s ∈ D2 := mem_ran.mpr ⟨s, hαP⟩
  have hBP := pair_apply_mem (isFunction_of_isFunc hB2Func)
    (dom_eq_of_isFunc hB2Func ▸ ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩)
  obtain ⟨_, _, _, _, _, U, _, hEq, s', hs', hs'α, hF, hαU, hB⟩ := ZFSet.mem_sep.mp hBP
  obtain ⟨hP, hUEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
  rw [← hUEq] at hF hαU hB
  have hsEq : s' = s := hιInj s' hs' s hs (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hs'α)
  rw [hsEq] at hF hB
  constructor
  · intro hy
    rcases hF y hy with rfl | ⟨t, ht, hty, hst, L, _, hL, k, hk, hnk, hLk⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨t, ht, (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hty).symm,
        hst, k, hk, hnk, hL ▸ hLk⟩
  · rintro (rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩)
    · exact hαU
    · have htP := pair_apply_mem (isFunction_of_isFunc hιFunc) (dom_eq_of_isFunc hιFunc ▸ ht)
      exact hB t ht _ (mem_ran.mpr ⟨t, htP⟩) htP hst (dom s) (hDomFin s hs).1 rfl k hk hnk hLk

/-- Helper for `exists_fresh_leftSepBase`: closedness of basic neighborhoods in `B2`. -/
private lemma fresh_leftSep_closed {ι B2 : ZFSet.{u}}
    (hιFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) (aleph2In M) ι)
    (hιInj : ∀ s1 ∈ finSeqs ZFSet.omega, ∀ s2 ∈ finSeqs ZFSet.omega,
      apply ι s1 = apply ι s2 → s1 = s2)
    (hMemB2 : ∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ y,
      y ∈ apply B2 (ZFSet.pair (apply ι s) n) ↔
        y = apply ι s ∨ ∃ t ∈ finSeqs ZFSet.omega, y = apply ι t ∧ (∀ p ∈ s, p ∈ t) ∧
          ∃ k ∈ ZFSet.omega, (n = k ∨ n ∈ k) ∧ ZFSet.pair (dom s) k ∈ t)
    {α n β : ZFSet.{u}} (hα : α ∈ ran ι) (hn : n ∈ ZFSet.omega)
    (hβD : β ∈ ran ι) (hβNot : β ∉ apply B2 (ZFSet.pair α n)) :
    ∃ m ∈ ZFSet.omega, apply B2 (ZFSet.pair β m) ∩ apply B2 (ZFSet.pair α n) = ∅ := by
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  obtain ⟨s, hsα⟩ := mem_ran.mp hα
  obtain ⟨t, htβ⟩ := mem_ran.mp hβD
  have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
  have ht := (ZFSet.pair_mem_prod.mp (hιFunc.1 htβ)).1
  have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
  have hβEq : β = apply ι t := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) htβ).symm
  rw [hαEq, hβEq] at hβNot ⊢
  by_cases hPrefix : (∀ p ∈ t, p ∈ s) ∧ dom t ∈ dom s
  · have hkW := apply_mem_codomain (hDomFin s hs).2 hPrefix.2
    refine ⟨zfSucc (apply s (dom t)), zfSucc_mem_omega hkW, ?_⟩
    ext y; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hy1 hy2
    rw [hMemB2 t ht _ (zfSucc_mem_omega hkW)] at hy1
    rw [hMemB2 s hs n hn] at hy2
    have hStPair := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2)
      (dom_eq_of_isFunc (hDomFin s hs).2 ▸ hPrefix.2)
    rcases hy1 with rfl | ⟨w, hw, rfl, _, k, hk, hnk, hLk⟩
    · rcases hy2 with hEq | ⟨w, hw, hEq, hsw, _, _, _, _⟩
      · have hts := hιInj t ht s hs hEq
        exact ZFSet.mem_irrefl (dom t) (hts ▸ hPrefix.2)
      · have htw := hιInj t ht w hw hEq
        have hMemW := hsw _ hStPair
        rw [← htw] at hMemW
        exact ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨_, hMemW⟩)
    · rcases hy2 with hEq | ⟨w', hw', hEq, hsw', _, _, _, _⟩
      · have hws := hιInj w hw s hs hEq; rw [hws] at hLk
        have hkEq : k = apply s (dom t) :=
          (apply_eq_of_mem (isFunction_of_isFunc (hDomFin s hs).2) hLk).symm
        rw [← hkEq] at hnk
        rcases hnk with hE | hlt
        · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
          rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
        · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
            (mem_zfSucc_self k) hlt)
      · have hww := hιInj w hw w' hw' hEq; rw [← hww] at hsw'
        have hkEq : k = apply s (dom t) :=
          (isFunction_of_isFunc (hDomFin w hw).2).2 (dom t) k _ hLk (hsw' _ hStPair)
        rw [← hkEq] at hnk
        rcases hnk with hE | hlt
        · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
          rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
        · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
            (mem_zfSucc_self k) hlt)
  · refine ⟨∅, ZFSet.omega_zero, ?_⟩
    ext y; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hy1 hy2
    rw [hMemB2 t ht ∅ ZFSet.omega_zero] at hy1
    rw [hMemB2 s hs n hn] at hy2
    have hY1 : ∃ w ∈ finSeqs ZFSet.omega, y = apply ι w ∧ ∀ p ∈ t, p ∈ w := by
      rcases hy1 with rfl | ⟨w, hw, rfl, htw, _⟩
      · exact ⟨t, ht, rfl, fun _ h => h⟩
      · exact ⟨w, hw, rfl, htw⟩
    obtain ⟨w, hw, rfl, htw⟩ := hY1
    have hDt := (hDomFin t ht).1; have hDs := (hDomFin s hs).1
    rcases hy2 with hEq | ⟨w', hw', hEq, hsw', k, hk, hnk, hLk⟩
    · have hws := hιInj w hw s hs hEq; rw [hws] at htw
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hDt)
          (isOrdinal_omega.mem hDs) with hlt | hEqD | hgt
      · exact hPrefix ⟨htw, hlt⟩
      · have hts : t = s := by
          ext p; constructor
          · exact htw p
          · intro hp
            obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
            have hiT : i ∈ dom t := hEqD.symm ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
            exact ((isFunction_of_isFunc (hDomFin s hs).2).2 i v _ hp (htw _ hP)) ▸ hP
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inl (hts ▸ rfl)))
      · have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hgt
        exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨_, htw _ hP⟩)
    · have hww := hιInj w hw w' hw' hEq; rw [← hww] at hsw' hLk
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hDt)
          (isOrdinal_omega.mem hDs) with hlt | hEqD | hgt
      · refine hPrefix ⟨fun p hp => ?_, hlt⟩
        obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin t ht).2.1 hp)
        have hiS : i ∈ dom s := (isOrdinal_omega.mem hDs).isTransitive.mem_trans hi hlt
        have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2) hiS
        exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (htw _ hp) (hsw' _ hP)) ▸ hP
      · have hts : t = s := by
          ext p; constructor <;> intro hp
          · obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin t ht).2.1 hp)
            have hiS : i ∈ dom s := hEqD ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin s hs).2) hiS
            exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (htw _ hp) (hsw' _ hP)) ▸ hP
          · obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
            have hiT : i ∈ dom t := hEqD.symm ▸ hi
            have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
            exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (hsw' _ hp) (htw _ hP)) ▸ hP
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inl (hts ▸ rfl)))
      · have hst : ∀ p ∈ s, p ∈ t := fun p hp => by
          obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp ((hDomFin s hs).2.1 hp)
          have hiT : i ∈ dom t := (isOrdinal_omega.mem hDt).isTransitive.mem_trans hi hgt
          have hP := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hiT
          exact ((isFunction_of_isFunc (hDomFin w hw).2).2 i v _ (hsw' _ hp) (htw _ hP)) ▸ hP
        have hPT := pair_apply_mem (isFunction_of_isFunc (hDomFin t ht).2) hgt
        have hkEq : k = apply t (dom s) :=
          (isFunction_of_isFunc (hDomFin w hw).2).2 (dom s) k _ hLk (htw _ hPT)
        exact hβNot ((hMemB2 s hs n hn _).mpr (Or.inr ⟨t, ht, rfl, hst, k, hk, hnk, hkEq ▸ hPT⟩))

/-- Build a fresh countable left-separated base on a domain `D2 ⊆ ω₂^M` containing `γ`, disjoint
from `Dp`, with every element of `D2 \ {γ}` a successor ordinal (hence outside `limitOrdsOmega2 M`).
Therefore the same `(D2, B2)` satisfies `IsLeftSepBase M E D2 B2` for BOTH `E = ∅` and
`E = limitOrdsOmega2 M`! -/
private lemma exists_fresh_leftSepBase {Dp γ : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hγ : γ ∈ aleph2In M) (hγNot : γ ∉ Dp) :
    ∃ D2 ∈ cntSubsetsIn M (aleph2In M), ∃ B2 ∈ M,
      γ ∈ D2 ∧ Dp ∩ D2 = ∅ ∧
      IsLeftSepBase M ∅ D2 B2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) D2 B2 := by
  obtain ⟨ι, hιM, hιFunc, _, hιInj, hιDomMono, hD2Cnt, hγD2, hDisjD, hNotLim⟩ :=
    fresh_leftSep_embed hDp hγ hγNot
  obtain ⟨B2, hB2M, hB2Func, hMemB2⟩ := fresh_leftSep_base_mk hιM hιFunc hιInj
  let D2 := ran ι
  have hDomFin : ∀ s ∈ finSeqs ZFSet.omega,
      dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) ZFSet.omega s := by
    intro s hs; obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    rw [dom_eq_of_isFunc hsF]; exact ⟨hnW, hsF⟩
  have hSubDom : ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ finSeqs ZFSet.omega, ∀ k,
      ZFSet.pair (dom s) k ∈ t → dom s ∈ dom t := fun _ _ _ _ k hLk => mem_dom.mpr ⟨k, hLk⟩
  have hSnoc : ∀ s ∈ finSeqs ZFSet.omega, ∀ n ∈ ZFSet.omega,
      insert (ZFSet.pair (dom s) n) s ∈ finSeqs ZFSet.omega := by
    intro s hs n hn
    obtain ⟨hLW, hsF⟩ := hDomFin s hs
    refine mem_finSeqs.mpr ⟨zfSucc (dom s), zfSucc_mem_omega hLW, ⟨fun p hp => ?_, fun j hj => ?_⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hps
      · exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self _, hn⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
        exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr ha), hb⟩
    · rcases mem_zfSucc.mp hj with rfl | hjD
      · refine ⟨n, ZFSet.mem_insert_iff.mpr (Or.inl rfl), fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
        · exact (ZFSet.pair_inj.mp hEq).2
        · exact (ZFSet.mem_irrefl (dom s) (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
      · obtain ⟨v, hv, hUniq⟩ := hsF.2 j hjD
        refine ⟨v, ZFSet.mem_insert_iff.mpr (Or.inr hv), fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
        · exact (ZFSet.mem_irrefl (dom s) ((ZFSet.pair_inj.mp hEq).1 ▸ hjD)).elim
        · exact hUniq y hIn
  have hBaseE : IsLeftSepBase M (limitOrdsOmega2 M) D2 B2 := by
    refine ⟨hB2Func, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro α hα n hn
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn]; exact Or.inl rfl
    · intro α hα n hn β hβ
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq] at hβ ⊢; rw [hMemB2 s hs n hn] at hβ
      rcases hβ with rfl | ⟨t, ht, rfl, _, k, _, _, hLk⟩
      · exact Or.inl rfl
      · exact Or.inr (hιDomMono s hs t ht (hSubDom s hs t ht k hLk))
    · intro α hα n hn
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq]
      refine ⟨fun y hy => ?_, apply ι (insert (ZFSet.pair (dom s) n) s), ?_, ?_⟩
      · rw [hMemB2 s hs (zfSucc n) (zfSucc_mem_omega hn)] at hy
        rw [hMemB2 s hs n hn]
        rcases hy with rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
        · exact Or.inl rfl
        · refine Or.inr ⟨t, ht, rfl, hst, k, hk, Or.inr ?_, hLk⟩
          rcases hnk with rfl | hlt
          · exact mem_zfSucc_self n
          · exact (isOrdinal_omega.mem hk).isTransitive.mem_trans (mem_zfSucc_self n) hlt
      · rw [hMemB2 s hs n hn]
        exact Or.inr ⟨insert (ZFSet.pair (dom s) n) s, hSnoc s hs n hn, rfl,
          fun p hp => ZFSet.mem_insert_iff.mpr (Or.inr hp),
          n, hn, Or.inl rfl, ZFSet.mem_insert_iff.mpr (Or.inl rfl)⟩
      · intro hIn
        rw [hMemB2 s hs (zfSucc n) (zfSucc_mem_omega hn)] at hIn
        have hSnocIn := hSnoc s hs n hn
        rcases hIn with hEq | ⟨t, ht, hEq, _, k, hk, hnk, hLk⟩
        · have hS := hιInj _ hSnocIn s hs hEq
          have hPairIn : ZFSet.pair (dom s) n ∈ insert (ZFSet.pair (dom s) n) s :=
            ZFSet.mem_insert_iff.mpr (Or.inl rfl)
          rw [hS] at hPairIn
          exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨n, hPairIn⟩)
        · have hT := hιInj _ hSnocIn t ht hEq; rw [← hT] at hLk
          have hkEq : k = n := (isFunction_of_isFunc (hDomFin _ hSnocIn).2).2 (dom s) k n hLk
            (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
          rw [hkEq] at hnk
          rcases hnk with hEq' | hlt
          · have hSelf : n ∈ zfSucc n := mem_zfSucc_self n
            rw [hEq'] at hSelf; exact ZFSet.mem_irrefl n hSelf
          · exact ZFSet.mem_irrefl n ((isOrdinal_omega.mem hn).isTransitive.mem_trans
              (mem_zfSucc_self n) hlt)
    · intro α hα β hβ hne
      obtain ⟨s, hsα⟩ := mem_ran.mp hα; obtain ⟨t, htβ⟩ := mem_ran.mp hβ
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have ht := (ZFSet.pair_mem_prod.mp (hιFunc.1 htβ)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      have hβEq : β = apply ι t := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) htβ).symm
      rw [hαEq, hβEq] at hne ⊢
      by_cases hDom : dom s ∈ dom t
      · have hkW := apply_mem_codomain (hDomFin t ht).2 hDom
        refine ⟨zfSucc (apply t (dom s)), zfSucc_mem_omega hkW, fun hIn => ?_⟩
        rw [hMemB2 s hs _ (zfSucc_mem_omega hkW)] at hIn
        rcases hIn with hEq | ⟨t', ht', hEq, _, k, hk, hnk, hLk⟩
        · exact hne hEq.symm
        · have htEq := hιInj t ht t' ht' hEq; rw [← htEq] at hLk
          have hkEq : k = apply t (dom s) :=
            (apply_eq_of_mem (isFunction_of_isFunc (hDomFin t ht).2) hLk).symm
          rw [← hkEq] at hnk
          rcases hnk with hE | hlt
          · have hSelf : k ∈ zfSucc k := mem_zfSucc_self k
            rw [hE] at hSelf; exact ZFSet.mem_irrefl k hSelf
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
              (mem_zfSucc_self k) hlt)
      · refine ⟨∅, ZFSet.omega_zero, fun hIn => ?_⟩
        rw [hMemB2 s hs ∅ ZFSet.omega_zero] at hIn
        rcases hIn with hEq | ⟨t', ht', hEq, _, k, _, _, hLk⟩
        · exact hne hEq.symm
        · have htEq := hιInj t ht t' ht' hEq; subst htEq
          exact hDom (mem_dom.mpr ⟨k, hLk⟩)
    · intro α hα n hn β hβU
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn] at hβU
      rcases hβU with rfl | ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
      · exact ⟨n, hn, fun z hz => hαEq ▸ hz⟩
      · refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
        rw [hMemB2 t ht ∅ ZFSet.omega_zero] at hy
        rw [hαEq, hMemB2 s hs n hn]
        rcases hy with rfl | ⟨w, hw, rfl, htw, _, _, _, _⟩
        · exact Or.inr ⟨t, ht, rfl, hst, k, hk, hnk, hLk⟩
        · exact Or.inr ⟨w, hw, rfl, fun p hp => htw p (hst p hp), k, hk, hnk, htw _ hLk⟩
    · intro α hα n hn β hβD hβNot
      exact fresh_leftSep_closed hιFunc hιInj hMemB2 hα hn hβD hβNot
    · intro α hα n hn β hβU hβE
      obtain ⟨s, hsα⟩ := mem_ran.mp hα
      have hs := (ZFSet.pair_mem_prod.mp (hιFunc.1 hsα)).1
      have hαEq : α = apply ι s := (apply_eq_of_mem (isFunction_of_isFunc hιFunc) hsα).symm
      rw [hαEq, hMemB2 s hs n hn] at hβU
      rcases hβU with rfl | ⟨t, ht, rfl, _, k, _, _, hLk⟩
      · exact hαEq.symm
      · exact (hNotLim t ht (fun h0 => ZFSet.notMem_empty _ (h0 ▸ hLk)) hβE).elim
  have hBase0 : IsLeftSepBase M ∅ D2 B2 :=
    ⟨hBaseE.1, hBaseE.2.1, hBaseE.2.2.1, hBaseE.2.2.2.1, hBaseE.2.2.2.2.1,
      hBaseE.2.2.2.2.2.1, hBaseE.2.2.2.2.2.2.1, fun _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩
  exact ⟨D2, hD2Cnt, B2, hB2M, hγD2, hDisjD, hBase0, hBaseE⟩

/-- **Domain-extension density:** every condition in `bucketDPoset M` extends to one whose
domain contains any prescribed `γ ∈ ω₂^M`. -/
private lemma exists_bucketD_extend_domain {p γ : ZFSet.{u}}
    (hp : p ∈ (bucketDPoset M).P) (hγ : γ ∈ aleph2In M) :
    ∃ q ∈ (bucketDPoset M).P, (bucketDPoset M).Le q p ∧
      ∃ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ γ ∈ Dq := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCondP⟩ := mem_bucketDPoset_P.mp hp
  by_cases hIn : γ ∈ Dp
  · exact ⟨ZFSet.pair Dp (ZFSet.pair Bp1 Bp2), hp, (bucketDPoset M).le_refl _ hp,
      Dp, Bp1, Bp2, rfl, hIn⟩
  · obtain ⟨D2, hD2, B2, hB2M, hγD2, hDisj, hBase0, hBaseE⟩ :=
      exists_fresh_leftSepBase hCondP.1 hγ hIn
    obtain ⟨hDU, hB1U, hBase1U, hLe1⟩ :=
      leftSep_disjoint_union hCondP.1 hD2 hCondP.2.1 hB2M hDisj hCondP.2.2.2.1 hBase0
    obtain ⟨_, hB2U, hBase2U, hLe2⟩ :=
      leftSep_disjoint_union hCondP.1 hD2 hCondP.2.2.1 hB2M hDisj hCondP.2.2.2.2 hBaseE
    have hCondQ : IsBucketDCond M (Dp ∪ D2) (Bp1 ∪ B2) (Bp2 ∪ B2) :=
      ⟨hDU, hB1U, hB2U, hBase1U, hBase2U⟩
    refine ⟨ZFSet.pair (Dp ∪ D2) (ZFSet.pair (Bp1 ∪ B2) (Bp2 ∪ B2)),
      mem_bucketDPoset_P.mpr ⟨_, _, _, rfl, hCondQ⟩, ?_,
      Dp ∪ D2, Bp1 ∪ B2, Bp2 ∪ B2, rfl, ZFSet.mem_union.mpr (Or.inr hγD2)⟩
    rw [le_bucketDPoset_iff]
    exact ⟨hCondP, hCondQ, hLe1, hLe2⟩

/-- Helper for `leftSep_amalgamate_mk`: proves membership of the amalgamated graph `Br ∈ M`. -/
private lemma leftSep_amalgamate_mem {Dp Bp Dq Bq U0 V0 : ZFSet.{u}}
    (hDpM : Dp ∈ M) (hDqM : Dq ∈ M)
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M) :
    ZFSet.sep (fun pr => ∃ α ∈ Dp ∪ Dq, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M (Dp ∪ Dq), pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ((α ∈ Dp ∧ α ∈ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
       (α ∈ Dp ∧ α ∉ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          (((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up ∨ z ∈ V0) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ V0, z ∈ U)) ∧
          (¬ ((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
       (α ∉ Dp ∧ α ∈ Dq ∧ ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U))))
    (ZFSet.prod (ZFSet.prod (Dp ∪ Dq) ZFSet.omega) (TransitiveModel.powersetIn M (Dp ∪ Dq)))
      ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDrM : Dp ∪ Dq ∈ M := TransitiveModel.union_mem hDpM hDqM
  have hPDrM := TransitiveModel.powersetIn_mem hDrM
  have hDisj1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 8 ∧ ρ 3 ∈ ρ 9 ∧ ∃ Up ∈ ran (ρ 10), ZFSet.pair (ρ 0) Up ∈ ρ 10 ∧
        ∃ Uq ∈ ran (ρ 11), ZFSet.pair (ρ 0) Uq ∈ ρ 11 ∧
        (∀ z ∈ ρ 1, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ ρ 1) ∧ (∀ z ∈ Uq, z ∈ ρ 1)) :=
    (PureDelta0.mem 3 8).and ((PureDelta0.mem 3 9).and
      (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
        (PureDelta0.bex_ran 12 ((PureDelta0.pair_mem 2 0 13).and
          ((PureDelta0.ball 3 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 1))).and
          ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
            (PureDelta0.ball 0 (PureDelta0.mem 0 4)))))))))
  have hDisj2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∈ ρ 8 ∧ ρ 3 ∉ ρ 9 ∧ ∃ Up ∈ ran (ρ 10), ZFSet.pair (ρ 0) Up ∈ ρ 10 ∧
        (((∃ u ∈ ρ 12, u = u) ∧ ∀ u ∈ ρ 12, u ∈ Up) →
          (∀ z ∈ ρ 1, z ∈ Up ∨ z ∈ ρ 13) ∧ (∀ z ∈ Up, z ∈ ρ 1) ∧ (∀ z ∈ ρ 13, z ∈ ρ 1)) ∧
        (¬ ((∃ u ∈ ρ 12, u = u) ∧ ∀ u ∈ ρ 12, u ∈ Up) →
          (∀ z ∈ ρ 1, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ ρ 1))) :=
    (PureDelta0.mem 3 8).and ((PureDelta0.mem 3 9).not.and
      (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
        ((((PureDelta0.bex 13 (PureDelta0.eq 0 0)).and
            (PureDelta0.ball 13 (PureDelta0.mem 0 1))).imp
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 15))).and
          ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 14 (PureDelta0.mem 0 3))))).and
         (((PureDelta0.bex 13 (PureDelta0.eq 0 0)).and
            (PureDelta0.ball 13 (PureDelta0.mem 0 1))).not.imp
          ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
            (PureDelta0.ball 0 (PureDelta0.mem 0 3))))))))
  have hDisj3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ∉ ρ 8 ∧ ρ 3 ∈ ρ 9 ∧ ∃ Uq ∈ ran (ρ 11), ZFSet.pair (ρ 0) Uq ∈ ρ 11 ∧
        (∀ z ∈ ρ 1, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ ρ 1)) :=
    (PureDelta0.mem 3 8).not.and ((PureDelta0.mem 3 9).and
      (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 1 0 12).and
        ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 3))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
        ∃ p ∈ ρ 10, p = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair p U ∧
        ((α ∈ ρ 4 ∧ α ∈ ρ 5 ∧ ∃ Up ∈ ran (ρ 6), ZFSet.pair p Up ∈ ρ 6 ∧
            ∃ Uq ∈ ran (ρ 7), ZFSet.pair p Uq ∈ ρ 7 ∧
            (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
         (α ∈ ρ 4 ∧ α ∉ ρ 5 ∧ ∃ Up ∈ ran (ρ 6), ZFSet.pair p Up ∈ ρ 6 ∧
            (((∃ u ∈ ρ 8, u = u) ∧ ∀ u ∈ ρ 8, u ∈ Up) →
              (∀ z ∈ U, z ∈ Up ∨ z ∈ ρ 9) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ ρ 9, z ∈ U)) ∧
            (¬ ((∃ u ∈ ρ 8, u = u) ∧ ∀ u ∈ ρ 8, u ∈ Up) →
              (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
         (α ∉ ρ 4 ∧ α ∈ ρ 5 ∧ ∃ Uq ∈ ran (ρ 7), ZFSet.pair p Uq ∈ ρ 7 ∧
            (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U)))) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 13
      ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
        (hDisj1.or (hDisj2.or hDisj3)))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [Dp ∪ Dq, ZFSet.omega, TransitiveModel.powersetIn M (Dp ∪ Dq), Dp, Dq, Bp, Bq, U0, V0,
      ZFSet.prod (Dp ∪ Dq) ZFSet.omega]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hDrM
      · exact hW
      · exact hPDrM
      · exact hDpM
      · exact hDqM
      · exact hBpM
      · exact hBqM
      · exact hU0M
      · exact hV0M
      · exact TransitiveModel.prod_mem hDrM hW)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDrM hW) hPDrM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun n => and_congr_right fun hn =>
    exists_congr fun U => and_congr_right fun _ =>
    ⟨fun ⟨p, _, hp, h0, hBody⟩ => ⟨hp ▸ h0, hp ▸ hBody⟩,
     fun ⟨h0, hBody⟩ => ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0, hBody⟩⟩

/-- Helper for `leftSep_amalgamate`: constructs the amalgamated base function `Br ∈ M` on
`Dr := Dp ∪ Dq` given `U₀, V₀ ∈ M` (either both `∅` or a targeted pair). -/
private lemma leftSep_amalgamate_mk {E Dp Bp Dq Bq U0 V0 : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hDq : Dq ∈ cntSubsetsIn M (aleph2In M))
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M)
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hV0Sub : V0 ⊆ Dq) :
    ∃ Br ∈ M, ZFSet.IsFunc (ZFSet.prod (Dp ∪ Dq) ZFSet.omega)
        (TransitiveModel.powersetIn M (Dp ∪ Dq)) Br ∧
      (∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
        apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
        z ∈ apply Br (ZFSet.pair α n) ↔
          z ∈ apply Bp (ZFSet.pair α n) ∨
            (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0)) ∧
      (∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
        apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn h2M).mp hDp
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn h2M).mp hDq
  have hDrM : Dp ∪ Dq ∈ M := TransitiveModel.union_mem hDpM hDqM
  let Br := ZFSet.sep (fun pr => ∃ α ∈ Dp ∪ Dq, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn M (Dp ∪ Dq), pr = ZFSet.pair (ZFSet.pair α n) U ∧
      ((α ∈ Dp ∧ α ∈ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Up ∨ z ∈ Uq) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ Uq, z ∈ U)) ∨
       (α ∈ Dp ∧ α ∉ Dq ∧ ∃ Up ∈ ran Bp, ZFSet.pair (ZFSet.pair α n) Up ∈ Bp ∧
          (((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up ∨ z ∈ V0) ∧ (∀ z ∈ Up, z ∈ U) ∧ (∀ z ∈ V0, z ∈ U)) ∧
          (¬ ((∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ Up) →
            (∀ z ∈ U, z ∈ Up) ∧ (∀ z ∈ Up, z ∈ U))) ∨
       (α ∉ Dp ∧ α ∈ Dq ∧ ∃ Uq ∈ ran Bq, ZFSet.pair (ZFSet.pair α n) Uq ∈ Bq ∧
          (∀ z ∈ U, z ∈ Uq) ∧ (∀ z ∈ Uq, z ∈ U))))
    (ZFSet.prod (ZFSet.prod (Dp ∪ Dq) ZFSet.omega) (TransitiveModel.powersetIn M (Dp ∪ Dq)))
  have hBrM : Br ∈ M := leftSep_amalgamate_mem hDpM hDqM hBpM hBqM hU0M hV0M
  have hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      apply Bp (ZFSet.pair α n) ∈ M ∧ apply Bp (ZFSet.pair α n) ⊆ Dp := fun α hα n hn =>
    (TransitiveModel.mem_powersetIn hDpM).mp
      (apply_mem_codomain hBaseP.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega,
      apply Bq (ZFSet.pair α n) ∈ M ∧ apply Bq (ZFSet.pair α n) ⊆ Dq := fun α hα n hn =>
    (TransitiveModel.mem_powersetIn hDqM).mp
      (apply_mem_codomain hBaseQ.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hNeIff : (∃ u ∈ U0, u = u) ↔ U0 ≠ ∅ :=
    ⟨fun ⟨u, hu, _⟩ h0 => ZFSet.notMem_empty u (h0 ▸ hu), fun hne => by
      by_contra h; push Not at h; apply hne; ext u
      simp only [ZFSet.notMem_empty, iff_false]; exact fun hu => h u hu rfl⟩
  have hBrFunc : ZFSet.IsFunc (ZFSet.prod (Dp ∪ Dq) ZFSet.omega)
      (TransitiveModel.powersetIn M (Dp ∪ Dq)) Br := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · have hPp := pair_apply_mem (isFunction_of_isFunc hBaseP.1)
        (dom_eq_of_isFunc hBaseP.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαP, hn⟩)
      have hPq := pair_apply_mem (isFunction_of_isFunc hBaseQ.1)
        (dom_eq_of_isFunc hBaseQ.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαQ, hn⟩)
      have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
        ⟨TransitiveModel.union_mem (hSubP α hαP n hn).1 (hSubQ α hαQ n hn).1,
          fun z hz => (ZFSet.mem_union.mp hz).elim
            (fun h => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 h)))
            (fun h => ZFSet.mem_union.mpr (Or.inr ((hSubQ α hαQ n hn).2 h)))⟩
      refine ⟨apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
          Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp, _, mem_ran.mpr ⟨_, hPq⟩, hPq,
            fun z hz => ZFSet.mem_union.mp hz,
            fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
            fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩, fun U' hU' => ?_⟩
      obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hC with ⟨_, _, Up, _, hUp, Uq, _, hUq, hF, h1, h2⟩ | ⟨_, hNQ, _⟩ | ⟨hNP, _⟩
      · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
        have hE2 := (isFunction_of_isFunc hBaseQ.1).2 _ Uq _ hUq hPq
        rw [hE1] at hF h1
        rw [hE2] at hF h2
        ext z; rw [ZFSet.mem_union]
        exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
      · exact (hNQ hαQ).elim
      · exact (hNP hαP).elim
    · have hPp := pair_apply_mem (isFunction_of_isFunc hBaseP.1)
        (dom_eq_of_isFunc hBaseP.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαP, hn⟩)
      by_cases hTrig : (∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ apply Bp (ZFSet.pair α n)
      · have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
          ⟨TransitiveModel.union_mem (hSubP α hαP n hn).1 hV0M,
            fun z hz => (ZFSet.mem_union.mp hz).elim
              (fun h => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 h)))
              (fun h => ZFSet.mem_union.mpr (Or.inr (hV0Sub h)))⟩
        refine ⟨apply Bp (ZFSet.pair α n) ∪ V0,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
            Or.inr (Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp,
              fun _ => ⟨fun z hz => ZFSet.mem_union.mp hz,
                fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
                fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩,
              fun hN => (hN hTrig).elim⟩)⟩, fun U' hU' => ?_⟩
        obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
        obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, hYes, _⟩ | ⟨hNP, _⟩
        · exact (hαQ hQ).elim
        · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
          rw [hE1] at hYes
          obtain ⟨hF, h1, h2⟩ := hYes hTrig
          ext z; rw [ZFSet.mem_union]
          exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
        · exact (hNP hαP).elim
      · have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
          ⟨(hSubP α hαP n hn).1, fun z hz => ZFSet.mem_union.mpr (Or.inl ((hSubP α hαP n hn).2 hz))⟩
        refine ⟨apply Bp (ZFSet.pair α n),
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
            Or.inr (Or.inl ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPp⟩, hPp,
              fun hY => (hTrig hY).elim, fun _ => ⟨fun _ h => h, fun _ h => h⟩⟩)⟩, fun U' hU' => ?_⟩
        obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
        obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, _, hNo⟩ | ⟨hNP, _⟩
        · exact (hαQ hQ).elim
        · have hE1 := (isFunction_of_isFunc hBaseP.1).2 _ Up _ hUp hPp
          rw [hE1] at hNo
          obtain ⟨hF, hB⟩ := hNo hTrig
          ext z; exact ⟨hF z, hB z⟩
        · exact (hNP hαP).elim
    · have hPq := pair_apply_mem (isFunction_of_isFunc hBaseQ.1)
        (dom_eq_of_isFunc hBaseQ.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαQ, hn⟩)
      have hU := (TransitiveModel.mem_powersetIn hDrM).mpr
        ⟨(hSubQ α hαQ n hn).1, fun z hz => ZFSet.mem_union.mpr (Or.inr ((hSubQ α hαQ n hn).2 hz))⟩
      refine ⟨apply Bq (ZFSet.pair α n),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hU⟩, α, hα, n, hn, _, hU, rfl,
          Or.inr (Or.inr ⟨hαP, hαQ, _, mem_ran.mpr ⟨_, hPq⟩, hPq,
            fun _ h => h, fun _ h => h⟩)⟩, fun U' hU' => ?_⟩
      obtain ⟨_, α', _, n', _, U1, _, hEq, hC⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hC with ⟨hP', _⟩ | ⟨hP', _⟩ | ⟨_, _, Uq, _, hUq, hF, hB⟩
      · exact (hαP hP').elim
      · exact (hαP hP').elim
      · have hE2 := (isFunction_of_isFunc hBaseQ.1).2 _ Uq _ hUq hPq
        rw [hE2] at hF hB
        ext z; exact ⟨hF z, hB z⟩
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  refine ⟨Br, hBrM, hBrFunc, ?_, ?_, ?_⟩
  · intro α hαP hαQ n hn
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hαP), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨_, _, Up, _, hUp, Uq, _, hUq, hF, h1, h2⟩ | ⟨_, hNQ, _⟩ | ⟨hNP, _⟩
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseP.1) hUp] at hF h1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseQ.1) hUq] at hF h2
      rw [← hUEq] at hF h1 h2
      ext z; rw [ZFSet.mem_union]; exact ⟨hF z, fun h => h.elim (h1 z) (h2 z)⟩
    · exact (hNQ hαQ).elim
    · exact (hNP hαP).elim
  · intro α hαP hαQ n hn z
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hαP), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨_, hQ, _⟩ | ⟨_, _, Up, _, hUp, hYes, hNo⟩ | ⟨hNP, _⟩
    · exact (hαQ hQ).elim
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseP.1) hUp, ← hUEq] at hYes hNo
      by_cases hTrig : (∃ u ∈ U0, u = u) ∧ ∀ u ∈ U0, u ∈ apply Bp (ZFSet.pair α n)
      · obtain ⟨hF, h1, h2⟩ := hYes hTrig
        exact ⟨fun hz => (hF z hz).imp_right fun hzV => ⟨hNeIff.mp hTrig.1, hTrig.2, hzV⟩,
          fun h => h.elim (h1 z) (fun ⟨_, _, hzV⟩ => h2 z hzV)⟩
      · obtain ⟨hF, hB⟩ := hNo hTrig
        exact ⟨fun hz => Or.inl (hF z hz), fun h => h.elim (hB z) fun ⟨hNe, hSub, _⟩ =>
          (hTrig ⟨hNeIff.mpr hNe, hSub⟩).elim⟩
    · exact (hNP hαP).elim
  · intro α hαQ hαP n hn
    have hP := pair_apply_mem (isFunction_of_isFunc hBrFunc)
      (dom_eq_of_isFunc hBrFunc ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr hαQ), hn⟩)
    obtain ⟨_, _, _, _, _, U, _, hEq, hC⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases hC with ⟨hP', _⟩ | ⟨hP', _⟩ | ⟨_, _, Uq, _, hUq, hF, hB⟩
    · exact (hαP hP').elim
    · exact (hαP hP').elim
    · rw [← apply_eq_of_mem (isFunction_of_isFunc hBaseQ.1) hUq, ← hUEq] at hF hB
      ext z; exact ⟨hF z, hB z⟩

/-- Helper for `leftSep_amalgamate`: inclusion and disjointness preservation from `(Dp, Bp)` to
`(Dp ∪ Dq, Br)`. -/
private lemma leftSep_amalgamate_pres {Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hBaseP1 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, α ∈ apply Bp (ZFSet.pair α n))
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hTailP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bp (ZFSet.pair α n), z ∉ Dq)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hSubV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      (∀ z ∈ U0, z ∉ apply Bp (ZFSet.pair α n)) →
      ∀ z ∈ V0, z ∉ apply Bq (ZFSet.pair (apply φ α) n))
    (hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0)) :
    (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) ∧
    (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅) := by
  constructor
  · intro α hαP n hn β hβP m hm hInc z hz
    by_cases hαQ : α ∈ Dq <;> by_cases hβQ : β ∈ Dq
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      rcases hz with h1 | h2
      · exact Or.inl (hInc h1)
      · have hIncQ := (hIncIso α hαP n hn β hβP m hm).mp hInc
        rw [hφFix β hβP hβQ, hφFix α hαP hαQ] at hIncQ
        exact Or.inr (hIncQ h2)
    · rw [hBrP β hβP hβQ m hm] at hz
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      rcases hz with h1 | ⟨_, hSub, hzV⟩
      · exact Or.inl (hInc h1)
      · have hVSub := hSubV0 α hαP n hn (fun u hu => hInc (hSub hu))
        rw [hφFix α hαP hαQ] at hVSub
        exact Or.inr (hVSub hzV)
    · exact (hTailP α hαP hαQ n hn β (hInc (hBaseP1 β hβP m hm)) hβQ).elim
    · rw [hBrP β hβP hβQ m hm] at hz
      rw [hBrP α hαP hαQ n hn]
      rcases hz with h1 | ⟨hNe, hSub, hzV⟩
      · exact Or.inl (hInc h1)
      · exact Or.inr ⟨hNe, fun u hu => hInc (hSub hu), hzV⟩
  · intro α hαP n hn β hβP m hm hDisj
    have hDpt : ∀ z, z ∈ apply Bp (ZFSet.pair β m) → z ∈ apply Bp (ZFSet.pair α n) → False :=
      fun z h1 h2 => ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    by_cases hαQ : α ∈ Dq <;> by_cases hβQ : β ∈ Dq
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      have hDisjQ := (hDisjIso α hαP n hn β hβP m hm).mp hDisj
      rw [hφFix β hβP hβQ, hφFix α hαP hαQ] at hDisjQ
      rcases hz1 with h1 | h1 <;> rcases hz2 with h2 | h2
      · exact hDpt z h1 h2
      · exact hDpt z h1
          ((hAgreeR α hαP hαQ n hn z (hSubP β hβP m hm h1) (hSubQ α hαQ n hn h2)).mpr h2)
      · exact hDpt z
          ((hAgreeR β hβP hβQ m hm z (hSubP α hαP n hn h2) (hSubQ β hβQ m hm h1)).mpr h1) h2
      · exact ZFSet.notMem_empty z (hDisjQ ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)
    · rw [hBrP β hβP hβQ m hm] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      rcases hz1 with h1 | ⟨_, hSub, hzV⟩ <;> rcases hz2 with h2 | h2
      · exact hDpt z h1 h2
      · exact hTailP β hβP hβQ m hm z h1 (hSubQ α hαQ n hn h2)
      · exact hV0DisjP z hzV (hSubP α hαP n hn h2)
      · have hDV := hDisjV0 α hαP n hn (fun u hu hIn => hDpt u (hSub hu) hIn)
        rw [hφFix α hαP hαQ] at hDV
        exact hDV z hzV h2
    · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
      rw [hBrP α hαP hαQ n hn] at hz2
      rcases hz1 with h1 | h1 <;> rcases hz2 with h2 | ⟨_, hSub, hzV⟩
      · exact hDpt z h1 h2
      · exact hV0DisjP z hzV (hSubP β hβP m hm h1)
      · exact hTailP α hαP hαQ n hn z h2 (hSubQ β hβQ m hm h1)
      · have hDV := hDisjV0 β hβP m hm (fun u hu hIn => hDpt u hIn (hSub hu))
        rw [hφFix β hβP hβQ] at hDV
        exact hDV z hzV h1
    · rw [hBrP β hβP hβQ m hm] at hz1
      rw [hBrP α hαP hαQ n hn] at hz2
      rcases hz1 with h1 | ⟨hNe, hSub1, hzV⟩ <;> rcases hz2 with h2 | ⟨_, hSub2, hzV2⟩
      · exact hDpt z h1 h2
      · exact hV0DisjP z hzV2 (hSubP β hβP m hm h1)
      · exact hV0DisjP z hzV (hSubP α hαP n hn h2)
      · have hEx : ∃ u, u ∈ U0 := by
          by_contra h; push Not at h; apply hNe; ext u
          simp only [ZFSet.notMem_empty, iff_false]; exact h u
        obtain ⟨u, hu⟩ := hEx
        exact hDpt u (hSub1 hu) (hSub2 hu)

/-- Helper for `leftSep_amalgamate`: closedness of basic neighborhoods in `Br`. -/
private lemma leftSep_amalgamate_closed {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq)
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresDisjP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅)
    {α n β : ZFSet.{u}} (hα : α ∈ Dp ∪ Dq) (hn : n ∈ ZFSet.omega)
    (hβD : β ∈ Dp ∪ Dq) (hβNot : β ∉ apply Br (ZFSet.pair α n)) :
    ∃ m ∈ ZFSet.omega, apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅ := by
  by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
  · by_cases hβP : β ∈ Dp
    · have hNotP : β ∉ apply Bp (ZFSet.pair α n) := fun h =>
        hβNot (by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl h)
      obtain ⟨m, hm, hD⟩ := hBaseP.2.2.2.2.2.2.1 α hαP n hn β hβP hNotP
      exact ⟨m, hm, hPresDisjP α hαP n hn β hβP m hm hD⟩
    · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβD).elim (fun h => (hβP h).elim) id
      have hNotQ : β ∉ apply Bq (ZFSet.pair α n) := fun h =>
        hβNot (by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inr h)
      obtain ⟨m, hm, hD⟩ := hBaseQ.2.2.2.2.2.2.1 α hαQ n hn β hβQ hNotQ
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ β hβQ hβP m hm] at hz1
      rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
      rcases hz2 with h1 | h2
      · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
      · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
  · by_cases hβP : β ∈ Dp
    · have hNotP : β ∉ apply Bp (ZFSet.pair α n) := fun h =>
        hβNot ((hBrP α hαP hαQ n hn β).mpr (Or.inl h))
      obtain ⟨m, hm, hD⟩ := hBaseP.2.2.2.2.2.2.1 α hαP n hn β hβP hNotP
      exact ⟨m, hm, hPresDisjP α hαP n hn β hβP m hm hD⟩
    · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβD).elim (fun h => (hβP h).elim) id
      by_cases hTrig : U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)
      · rcases hTarget with ⟨h0, _⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, rfl, _⟩
        · exact (hTrig.1 h0).elim
        · have hNotV : β ∉ apply Bq (ZFSet.pair (apply φ β0) m0) := fun h =>
            hβNot ((hBrP α hαP hαQ n hn β).mpr (Or.inr ⟨hTrig.1, hTrig.2, h⟩))
          obtain ⟨m, hm, hD⟩ :=
            hBaseQ.2.2.2.2.2.2.1 (apply φ β0) (hφMemQ β0 hβ0P) m0 hm0 β hβQ hNotV
          refine ⟨m, hm, ?_⟩
          ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
          intro hz1 hz2
          rw [hBrQ β hβQ hβP m hm] at hz1
          rcases (hBrP α hαP hαQ n hn z).mp hz2 with h1 | ⟨_, _, h2⟩
          · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
          · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
      · refine ⟨∅, ZFSet.omega_zero, ?_⟩
        ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrQ β hβQ hβP ∅ ZFSet.omega_zero] at hz1
        rcases (hBrP α hαP hαQ n hn z).mp hz2 with h1 | ⟨hNe, hSub, _⟩
        · exact hTailQ β hβQ hβP ∅ ZFSet.omega_zero z hz1 (hSubP α hαP n hn h1)
        · exact hTrig ⟨hNe, hSub⟩
  · by_cases hβQ : β ∈ Dq
    · have hNotQ : β ∉ apply Bq (ZFSet.pair α n) := by rwa [hBrQ α hαQ hαP n hn] at hβNot
      obtain ⟨m, hm, hD⟩ := hBaseQ.2.2.2.2.2.2.1 α hαQ n hn β hβQ hNotQ
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ α hαQ hαP n hn] at hz2
      by_cases hβP : β ∈ Dp
      · rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
        rcases hz1 with h1 | h2
        · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
        · exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨h2, hz2⟩)
      · rw [hBrQ β hβQ hβP m hm] at hz1
        exact ZFSet.notMem_empty z (hD ▸ ZFSet.mem_inter.mpr ⟨hz1, hz2⟩)
    · have hβP : β ∈ Dp := (ZFSet.mem_union.mp hβD).elim id (fun h => (hβQ h).elim)
      obtain ⟨m, hm, hAv⟩ := hAvoidU0 β hβP
      refine ⟨m, hm, ?_⟩
      ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      rw [hBrQ α hαQ hαP n hn] at hz2
      rcases (hBrP β hβP hβQ m hm z).mp hz1 with h1 | ⟨hNe, hSub, _⟩
      · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
      · exact hAv ⟨hNe, hSub⟩
  · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim

/-- Helper for `leftSep_amalgamate`: Hausdorff separation and openness of `Br`. -/
private lemma leftSep_amalgamate_open_t2 {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hV0SubQ : V0 ⊆ Dq) (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresIncP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) :
    (∀ α ∈ Dp ∪ Dq, ∀ β ∈ Dp ∪ Dq, α ≠ β →
      ∃ n ∈ ZFSet.omega, β ∉ apply Br (ZFSet.pair α n)) ∧
    (∀ α ∈ Dp ∪ Dq, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply Br (ZFSet.pair α n),
      ∃ m ∈ ZFSet.omega, apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n)) := by
  constructor
  · intro α hα β hβ hne
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · by_cases hβP : β ∈ Dp
      · obtain ⟨n, hn, hN⟩ := hBaseP.2.2.2.2.1 α hαP β hβP hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hIn
        rcases hIn with h1 | h2
        · exact hN h1
        · exact hN ((hAgreeR α hαP hαQ n hn β hβP (hSubQ α hαQ n hn h2)).mpr h2)
      · have hβQ : β ∈ Dq := (ZFSet.mem_union.mp hβ).elim (fun h => (hβP h).elim) id
        obtain ⟨n, hn, hN⟩ := hBaseQ.2.2.2.2.1 α hαQ β hβQ hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hIn
        rcases hIn with h1 | h2
        · exact hβP (hSubP α hαP n hn h1)
        · exact hN h2
    · by_cases hβP : β ∈ Dp
      · obtain ⟨n, hn, hN⟩ := hBaseP.2.2.2.2.1 α hαP β hβP hne
        refine ⟨n, hn, fun hIn => ?_⟩
        rcases (hBrP α hαP hαQ n hn β).mp hIn with h1 | ⟨_, _, hV⟩
        · exact hN h1
        · exact hV0DisjP β hV hβP
      · obtain ⟨n, hn, hAv⟩ := hAvoidU0 α hαP
        refine ⟨n, hn, fun hIn => ?_⟩
        rcases (hBrP α hαP hαQ n hn β).mp hIn with h1 | ⟨hNe, hSub, _⟩
        · exact hβP (hSubP α hαP n hn h1)
        · exact hAv ⟨hNe, hSub⟩
    · by_cases hβQ : β ∈ Dq
      · obtain ⟨n, hn, hN⟩ := hBaseQ.2.2.2.2.1 α hαQ β hβQ hne
        exact ⟨n, hn, by rw [hBrQ α hαQ hαP n hn]; exact hN⟩
      · exact ⟨∅, ZFSet.omega_zero, fun hIn => by
          rw [hBrQ α hαQ hαP ∅ ZFSet.omega_zero] at hIn
          exact hβQ (hSubQ α hαQ ∅ ZFSet.omega_zero hIn)⟩
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβU
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβU
      rcases hβU with h1 | h2
      · obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
        exact ⟨m, hm, hPresIncP α hαP n hn β (hSubP α hαP n hn h1) m hm hInc⟩
      · by_cases hβP : β ∈ Dp
        · have h1 := (hAgreeR α hαP hαQ n hn β hβP (hSubQ α hαQ n hn h2)).mpr h2
          obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
          exact ⟨m, hm, hPresIncP α hαP n hn β hβP m hm hInc⟩
        · obtain ⟨m, hm, hInc⟩ := hBaseQ.2.2.2.2.2.1 α hαQ n hn β h2
          refine ⟨m, hm, fun z hz => ?_⟩
          rw [hBrQ β (hSubQ α hαQ n hn h2) hβP m hm] at hz
          rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
          exact Or.inr (hInc hz)
    · rcases (hBrP α hαP hαQ n hn β).mp hβU with h1 | ⟨hNe, hSub, hβV⟩
      · obtain ⟨m, hm, hInc⟩ := hBaseP.2.2.2.2.2.1 α hαP n hn β h1
        exact ⟨m, hm, hPresIncP α hαP n hn β (hSubP α hαP n hn h1) m hm hInc⟩
      · rcases hTarget with ⟨h0, _⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, rfl, _⟩
        · exact (hNe h0).elim
        · obtain ⟨m, hm, hInc⟩ :=
            hBaseQ.2.2.2.2.2.1 (apply φ β0) (hφMemQ β0 hβ0P) m0 hm0 β hβV
          refine ⟨m, hm, fun z hz => ?_⟩
          rw [hBrQ β (hV0SubQ hβV) (hV0DisjP β hβV) m hm] at hz
          exact (hBrP α hαP hαQ n hn z).mpr (Or.inr ⟨hNe, hSub, hInc hz⟩)
    · rw [hBrQ α hαQ hαP n hn] at hβU
      obtain ⟨m, hm, hInc⟩ := hBaseQ.2.2.2.2.2.1 α hαQ n hn β hβU
      refine ⟨m, hm, fun z hz => ?_⟩
      rw [hBrQ β (hSubQ α hαQ n hn hβU) (hTailQ α hαQ hαP n hn β hβU) m hm] at hz
      rw [hBrQ α hαQ hαP n hn]; exact hInc hz
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim

/-- Helper for `leftSep_amalgamate`: verifies `LeftSepLe Dp Bp (Dp ∪ Dq) Br` and
`LeftSepLe Dq Bq (Dp ∪ Dq) Br`. -/
private lemma leftSep_amalgamate_le {E Dp Bp Dq Bq Br φ U0 V0 : ZFSet.{u}}
    (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp)
    (hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)))
    (hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp)
    (hV0DisjP : ∀ z ∈ V0, z ∉ Dp)
    (hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n))
    (hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅)
    (hBrR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bp (ZFSet.pair α n) ∪ apply Bq (ZFSet.pair α n))
    (hBrP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z,
      z ∈ apply Br (ZFSet.pair α n) ↔
        z ∈ apply Bp (ZFSet.pair α n) ∨
          (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n) ∧ z ∈ V0))
    (hBrQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega,
      apply Br (ZFSet.pair α n) = apply Bq (ZFSet.pair α n))
    (hPresIncP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
      apply Br (ZFSet.pair β m) ⊆ apply Br (ZFSet.pair α n))
    (hPresDisjP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
      apply Br (ZFSet.pair β m) ∩ apply Br (ZFSet.pair α n) = ∅) :
    LeftSepLe Dp Bp (Dp ∪ Dq) Br ∧ LeftSepLe Dq Bq (Dp ∪ Dq) Br := by
  constructor
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inl hx), fun α hαP n hn => ?_,
      hPresIncP, hPresDisjP⟩
    ext z; rw [ZFSet.mem_inter]
    by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
      exact ⟨fun ⟨h, hzP⟩ => h.elim id
          (fun h2 => (hAgreeR α hαP hαQ n hn z hzP (hSubQ α hαQ n hn h2)).mpr h2),
        fun hz => ⟨Or.inl hz, hSubP α hαP n hn hz⟩⟩
    · rw [hBrP α hαP hαQ n hn]
      exact ⟨fun ⟨h, hzP⟩ => h.elim id (fun ⟨_, _, hV⟩ => (hV0DisjP z hV hzP).elim),
        fun hz => ⟨Or.inl hz, hSubP α hαP n hn hz⟩⟩
  · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inr hx), fun α hαQ n hn => ?_,
      fun α hαQ n hn β hβQ m hm hInc => ?_, fun α hαQ n hn β hβQ m hm hDisj => ?_⟩
    · ext z; rw [ZFSet.mem_inter]
      by_cases hαP : α ∈ Dp
      · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
        exact ⟨fun ⟨h, hzQ⟩ => h.elim
            (fun h1 => (hAgreeR α hαP hαQ n hn z (hSubP α hαP n hn h1) hzQ).mp h1) id,
          fun hz => ⟨Or.inr hz, hSubQ α hαQ n hn hz⟩⟩
      · rw [hBrQ α hαQ hαP n hn]
        exact ⟨And.left, fun hz => ⟨hz, hSubQ α hαQ n hn hz⟩⟩
    · by_cases hαP : α ∈ Dp <;> by_cases hβP : β ∈ Dp
      · have hIncP : apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) :=
          (hIncIso α hαP n hn β hβP m hm).mpr (by rwa [hφFix β hβP hβQ, hφFix α hαP hαQ])
        exact hPresIncP α hαP n hn β hβP m hm hIncP
      · intro z hz
        rw [hBrQ β hβQ hβP m hm] at hz
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]
        exact Or.inr (hInc hz)
      · exact (hTailQ α hαQ hαP n hn β (hInc (hBaseQ.2.1 β hβQ m hm)) hβP).elim
      · rw [hBrQ β hβQ hβP m hm, hBrQ α hαQ hαP n hn]; exact hInc
    · by_cases hαP : α ∈ Dp <;> by_cases hβP : β ∈ Dp
      · have hDisjP : apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ :=
          (hDisjIso α hαP n hn β hβP m hm).mpr (by rwa [hφFix β hβP hβQ, hφFix α hαP hαQ])
        exact hPresDisjP α hαP n hn β hβP m hm hDisjP
      · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrQ β hβQ hβP m hm] at hz1
        rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hz2
        rcases hz2 with h1 | h2
        · exact hTailQ β hβQ hβP m hm z hz1 (hSubP α hαP n hn h1)
        · exact ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨hz1, h2⟩)
      · ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hz1 hz2
        rw [hBrR β hβP hβQ m hm, ZFSet.mem_union] at hz1
        rw [hBrQ α hαQ hαP n hn] at hz2
        rcases hz1 with h1 | h2
        · exact hTailQ α hαQ hαP n hn z hz2 (hSubP β hβP m hm h1)
        · exact ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨h2, hz2⟩)
      · rw [hBrQ β hβQ hβP m hm, hBrQ α hαQ hαP n hn]; exact hDisj

/-- **Unified Simple and Targeted Amalgamation for a single left-separated base.**
Given isomorphic bases `(Dp, Bp)` and `(Dq, Bq)` with root `R = Dp ∩ Dq` an initial segment
of both (`R < Dp \ R < Dq \ R`), and either `(U0, V0) = (∅, ∅)` (simple) or
`(U0, V0) = (Bp(β₀, m₀), Bq(φ(β₀), m₀))` with `β₀ ∈ Dp \ R` and `U0 ∩ E = ∅` (targeted),
constructs `Br ∈ M` on `Dp ∪ Dq` satisfying `IsLeftSepBase M E (Dp ∪ Dq) Br`,
`LeftSepLe Dp Bp (Dp ∪ Dq) Br`, and `LeftSepLe Dq Bq (Dp ∪ Dq) Br`. -/
private lemma leftSep_amalgamate {E Dp Bp Dq Bq φ U0 V0 : ZFSet.{u}}
    (hDp : Dp ∈ cntSubsetsIn M (aleph2In M)) (hDq : Dq ∈ cntSubsetsIn M (aleph2In M))
    (hBpM : Bp ∈ M) (hBqM : Bq ∈ M) (hU0M : U0 ∈ M) (hV0M : V0 ∈ M)
    (hBaseP : IsLeftSepBase M E Dp Bp) (hBaseQ : IsLeftSepBase M E Dq Bq)
    (hInitP : ∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x)
    (hInitQ : ∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y)
    (hOrder : ∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y)
    (hφBij : IsBijection Dp Dq φ)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hφE : ∀ x ∈ Dp, x ∈ E ↔ apply φ x ∈ E)
    (hφB : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq (ZFSet.pair (apply φ x) n))
    (hTarget : (U0 = ∅ ∧ V0 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U0 = apply Bp (ZFSet.pair β0 m0) ∧ V0 = apply Bq (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U0, z ∉ E) :
    ∃ Br ∈ M, IsLeftSepBase M E (Dp ∪ Dq) Br ∧
      LeftSepLe Dp Bp (Dp ∪ Dq) Br ∧ LeftSepLe Dq Bq (Dp ∪ Dq) Br ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U0 ≠ ∅ → U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Br (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, hDpSub, _⟩ := (mem_cntSubsetsIn h2M).mp hDp
  obtain ⟨hDqM, hDqSub, _⟩ := (mem_cntSubsetsIn h2M).mp hDq
  have hSubP : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bp (ZFSet.pair α n) ⊆ Dp := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hDpM).mp
      (apply_mem_codomain hBaseP.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hSubQ : ∀ α ∈ Dq, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ⊆ Dq := fun α hα n hn =>
    ((TransitiveModel.mem_powersetIn hDqM).mp
      (apply_mem_codomain hBaseQ.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  have hφMemQ : ∀ x ∈ Dp, apply φ x ∈ Dq := fun x hx => apply_mem_codomain hφBij.1.1 hx
  have hφInj : ∀ x1 ∈ Dp, ∀ x2 ∈ Dp, apply φ x1 = apply φ x2 → x1 = x2 := fun x1 h1 x2 h2 hEq =>
    hφBij.1.2 x1 h1 x2 h2 (apply φ x1) (hφMemQ x1 h1)
      (pair_apply_mem (isFunction_of_isFunc hφBij.1.1) (dom_eq_of_isFunc hφBij.1.1 ▸ h1))
      (hEq ▸ pair_apply_mem (isFunction_of_isFunc hφBij.1.1) (dom_eq_of_isFunc hφBij.1.1 ▸ h2))
  have hφSurj : ∀ y ∈ Dq, ∃ x ∈ Dp, apply φ x = y := fun y hy => by
    obtain ⟨x, hx, hxy⟩ := hφBij.2.2 y hy
    exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hφBij.1.1) hxy⟩
  have hTailP : ∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bp (ZFSet.pair α n), z ∉ Dq := by
    intro α hαP hαNQ n hn z hz hzQ
    rcases hBaseP.2.2.1 α hαP n hn z hz with rfl | hlt
    · exact hαNQ hzQ
    · have hlt2 := hInitP z (hSubP α hαP n hn hz) hzQ α hαP hαNQ
      exact ZFSet.mem_irrefl α
        ((isOrdinal_aleph2In.mem (hDpSub hαP)).isTransitive.mem_trans hlt hlt2)
  have hTailQ : ∀ α ∈ Dq, α ∉ Dp → ∀ n ∈ ZFSet.omega, ∀ z ∈ apply Bq (ZFSet.pair α n), z ∉ Dp := by
    intro α hαQ hαNP n hn z hz hzP
    rcases hBaseQ.2.2.1 α hαQ n hn z hz with rfl | hlt
    · exact hαNP hzP
    · have hlt2 := hInitQ z hzP (hSubQ α hαQ n hn hz) α hαQ hαNP
      exact ZFSet.mem_irrefl α
        ((isOrdinal_aleph2In.mem (hDqSub hαQ)).isTransitive.mem_trans hlt hlt2)
  have hAgreeR : ∀ α ∈ Dp, α ∈ Dq → ∀ n ∈ ZFSet.omega, ∀ r ∈ Dp, r ∈ Dq →
      (r ∈ apply Bp (ZFSet.pair α n) ↔ r ∈ apply Bq (ZFSet.pair α n)) := by
    intro α hαP hαQ n hn r hrP hrQ
    have h := hφB α hαP n hn r hrP
    rwa [hφFix r hrP hrQ, hφFix α hαP hαQ] at h
  have hU0V0Props : U0 ⊆ Dp ∧ V0 ⊆ Dq ∧ (∀ z ∈ V0, z ∉ Dp) ∧ (∀ z ∈ V0, z ∉ E) ∧
      (∀ x ∈ Dp, x ∈ U0 ↔ apply φ x ∈ V0) := by
    rcases hTarget with ⟨rfl, rfl⟩ | ⟨β0, hβ0P, hβ0NQ, m0, hm0, rfl, rfl, hU0E⟩
    · exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ _ => ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩⟩
    · have hφβ0Q : apply φ β0 ∈ Dq := hφMemQ β0 hβ0P
      have hφβ0NP : apply φ β0 ∉ Dp := fun hInP =>
        hβ0NQ (by
          have hEq := hφInj β0 hβ0P (apply φ β0) hInP (hφFix _ hInP hφβ0Q).symm
          exact hEq ▸ hφβ0Q)
      refine ⟨hSubP β0 hβ0P m0 hm0, hSubQ _ hφβ0Q m0 hm0,
        hTailQ _ hφβ0Q hφβ0NP m0 hm0, fun z hz hzE => ?_, hφB β0 hβ0P m0 hm0⟩
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ hφβ0Q m0 hm0 hz)
      exact hU0E x ((hφB β0 hβ0P m0 hm0 x hxP).mpr hz) ((hφE x hxP).mpr hzE)
  obtain ⟨_, hV0SubQ, hV0DisjP, hV0E, hU0V0Iso⟩ := hU0V0Props
  have hAvoidU0 : ∀ α ∈ Dp, ∃ n ∈ ZFSet.omega, ¬ (U0 ≠ ∅ ∧ U0 ⊆ apply Bp (ZFSet.pair α n)) := by
    intro α hαP
    rcases hTarget with ⟨rfl, rfl⟩ | ⟨β0, hβ0P, _, m0, hm0, rfl, _, _⟩
    · exact ⟨∅, ZFSet.omega_zero, fun ⟨hNe, _⟩ => hNe rfl⟩
    · obtain ⟨_, γ0, hγ0U, hγ0Not⟩ := hBaseP.2.2.2.1 β0 hβ0P m0 hm0
      have hγ0Ne : γ0 ≠ β0 := fun hEq =>
        hγ0Not (hEq ▸ hBaseP.2.1 β0 hβ0P (zfSucc m0) (zfSucc_mem_omega hm0))
      have hγ0P : γ0 ∈ Dp := hSubP β0 hβ0P m0 hm0 hγ0U
      by_cases hαβ : α = β0
      · obtain ⟨n, hn, hNot⟩ := hBaseP.2.2.2.2.1 α hαP γ0 hγ0P (hαβ ▸ hγ0Ne.symm)
        exact ⟨n, hn, fun ⟨_, hSub⟩ => hNot (hSub hγ0U)⟩
      · obtain ⟨n, hn, hNot⟩ := hBaseP.2.2.2.2.1 α hαP β0 hβ0P hαβ
        exact ⟨n, hn, fun ⟨_, hSub⟩ => hNot (hSub (hBaseP.2.1 β0 hβ0P m0 hm0))⟩
  obtain ⟨Br, hBrM, hBrFunc, hBrR, hBrP, hBrQ⟩ :=
    leftSep_amalgamate_mk hDp hDq hBpM hBqM hU0M hV0M hBaseP hBaseQ hV0SubQ
  have hSubV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      U0 ⊆ apply Bp (ZFSet.pair α n) → V0 ⊆ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn hSub z hz
    obtain ⟨x, hxP, rfl⟩ := hφSurj z (hV0SubQ hz)
    exact (hφB α hαP n hn x hxP).mp (hSub ((hU0V0Iso x hxP).mpr hz))
  have hDisjV0 : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega,
      (∀ z ∈ U0, z ∉ apply Bp (ZFSet.pair α n)) →
      ∀ z ∈ V0, z ∉ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn hD z hz hzQ
    obtain ⟨x, hxP, rfl⟩ := hφSurj z (hV0SubQ hz)
    exact hD x ((hU0V0Iso x hxP).mpr hz) ((hφB α hαP n hn x hxP).mpr hzQ)
  have hIncIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) ↔
      apply Bq (ZFSet.pair (apply φ β) m) ⊆ apply Bq (ZFSet.pair (apply φ α) n) := by
    intro α hαP n hn β hβP m hm
    constructor
    · intro h z hz
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ (hφMemQ β hβP) m hm hz)
      exact (hφB α hαP n hn x hxP).mp (h ((hφB β hβP m hm x hxP).mpr hz))
    · intro h z hz
      exact (hφB α hαP n hn z (hSubP β hβP m hm hz)).mpr
        (h ((hφB β hβP m hm z (hSubP β hβP m hm hz)).mp hz))
  have hDisjIso : ∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
      apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ ↔
      apply Bq (ZFSet.pair (apply φ β) m) ∩ apply Bq (ZFSet.pair (apply φ α) n) = ∅ := by
    intro α hαP n hn β hβP m hm
    constructor
    · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      obtain ⟨x, hxP, rfl⟩ := hφSurj z (hSubQ _ (hφMemQ β hβP) m hm hz1)
      exact ZFSet.notMem_empty x (h ▸ ZFSet.mem_inter.mpr
        ⟨(hφB β hβP m hm x hxP).mpr hz1, (hφB α hαP n hn x hxP).mpr hz2⟩)
    · intro h; ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      intro hz1 hz2
      have hzP := hSubP β hβP m hm hz1
      exact ZFSet.notMem_empty (apply φ z) (h ▸ ZFSet.mem_inter.mpr
        ⟨(hφB β hβP m hm z hzP).mp hz1, (hφB α hαP n hn z hzP).mp hz2⟩)
  obtain ⟨hPresIncP, hPresDisjP⟩ := leftSep_amalgamate_pres hSubP hSubQ hBaseP.2.1 hφFix hTailP
    hAgreeR hV0DisjP hSubV0 hDisjV0 hIncIso hDisjIso hBrR hBrP
  obtain ⟨hBrT2, hBrOpen⟩ := leftSep_amalgamate_open_t2 hBaseP hBaseQ hSubP hSubQ hφMemQ
    hAgreeR hTailQ hV0SubQ hV0DisjP hAvoidU0 hTarget hBrR hBrP hBrQ hPresIncP
  refine ⟨Br, hBrM, ⟨hBrFunc, ?_, ?_, ?_, hBrT2, hBrOpen, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro α hα n hn
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl (hBaseP.2.1 α hαP n hn)
    · rw [hBrP α hαP hαQ n hn]; exact Or.inl (hBaseP.2.1 α hαP n hn)
    · rw [hBrQ α hαQ hαP n hn]; exact hBaseQ.2.1 α hαQ n hn
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβ
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβ
      exact hβ.elim (hBaseP.2.2.1 α hαP n hn β) (hBaseQ.2.2.1 α hαQ n hn β)
    · rw [hBrP α hαP hαQ n hn] at hβ
      rcases hβ with h1 | ⟨_, _, hβV⟩
      · exact hBaseP.2.2.1 α hαP n hn β h1
      · exact Or.inr (hOrder α hαP hαQ β (hV0SubQ hβV) (hV0DisjP β hβV))
    · rw [hBrQ α hαQ hαP n hn] at hβ; exact hBaseQ.2.2.1 α hαQ n hn β hβ
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · obtain ⟨hInc, z, hz1, hz2⟩ := hBaseP.2.2.2.1 α hαP n hn
      refine ⟨hPresIncP α hαP n hn α hαP (zfSucc n) (zfSucc_mem_omega hn) hInc, z,
        by rw [hBrR α hαP hαQ n hn, ZFSet.mem_union]; exact Or.inl hz1, fun hIn => ?_⟩
      rw [hBrR α hαP hαQ _ (zfSucc_mem_omega hn), ZFSet.mem_union] at hIn
      rcases hIn with h1 | h2
      · exact hz2 h1
      · exact hz2 ((hAgreeR α hαP hαQ _ (zfSucc_mem_omega hn) z (hSubP α hαP n hn hz1)
          (hSubQ α hαQ _ (zfSucc_mem_omega hn) h2)).mpr h2)
    · obtain ⟨hInc, z, hz1, hz2⟩ := hBaseP.2.2.2.1 α hαP n hn
      refine ⟨hPresIncP α hαP n hn α hαP (zfSucc n) (zfSucc_mem_omega hn) hInc, z,
        (hBrP α hαP hαQ n hn z).mpr (Or.inl hz1), fun hIn => ?_⟩
      rcases (hBrP α hαP hαQ _ (zfSucc_mem_omega hn) z).mp hIn with h1 | ⟨_, _, hzV⟩
      · exact hz2 h1
      · exact hV0DisjP z hzV (hSubP α hαP n hn hz1)
    · rw [hBrQ α hαQ hαP n hn, hBrQ α hαQ hαP _ (zfSucc_mem_omega hn)]
      exact hBaseQ.2.2.2.1 α hαQ n hn
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · intro α hα n hn β hβD hβNot
    exact leftSep_amalgamate_closed hBaseP hBaseQ hSubP hφMemQ hTailQ hAvoidU0 hTarget
      hBrR hBrP hBrQ hPresDisjP hα hn hβD hβNot
  · intro α hα n hn β hβU hβE
    by_cases hαP : α ∈ Dp <;> by_cases hαQ : α ∈ Dq
    · rw [hBrR α hαP hαQ n hn, ZFSet.mem_union] at hβU
      exact hβU.elim (fun h => hBaseP.2.2.2.2.2.2.2 α hαP n hn β h hβE)
        (fun h => hBaseQ.2.2.2.2.2.2.2 α hαQ n hn β h hβE)
    · rcases (hBrP α hαP hαQ n hn β).mp hβU with h1 | ⟨_, _, hβV⟩
      · exact hBaseP.2.2.2.2.2.2.2 α hαP n hn β h1 hβE
      · exact (hV0E β hβV hβE).elim
    · rw [hBrQ α hαQ hαP n hn] at hβU
      exact hBaseQ.2.2.2.2.2.2.2 α hαQ n hn β hβU hβE
    · exact ((ZFSet.mem_union.mp hα).elim hαP hαQ).elim
  · exact (leftSep_amalgamate_le hBaseQ hSubP hSubQ hφFix hAgreeR hTailQ hV0DisjP hIncIso hDisjIso
      hBrR hBrP hBrQ hPresIncP hPresDisjP).1
  · exact (leftSep_amalgamate_le hBaseQ hSubP hSubQ hφFix hAgreeR hTailQ hV0DisjP hIncIso hDisjIso
      hBrR hBrP hBrQ hPresIncP hPresDisjP).2
  · intro α hαP hαQ n hn hNe hSub z hzV
    exact (hBrP α hαP hαQ n hn z).mpr (Or.inr ⟨hNe, hSub, hzV⟩)

/-- **Two-coordinate amalgamation for `bucketDPoset M`.**
Amalgamates isomorphic conditions `p = (Dp, (Bp1, Bp2))` and `q = (Dq, (Bq1, Bq2))` with
independent simple/targeted parameters `(U1, V1)` on coordinate 1 and `(U2, V2)` on coordinate 2. -/
private lemma bucketD_amalgamate {Dp Bp1 Bp2 Dq Bq1 Bq2 φ U1 V1 U2 V2 : ZFSet.{u}}
    (hCondP : IsBucketDCond M Dp Bp1 Bp2) (hCondQ : IsBucketDCond M Dq Bq1 Bq2)
    (hU1M : U1 ∈ M) (hV1M : V1 ∈ M) (hU2M : U2 ∈ M) (hV2M : V2 ∈ M)
    (hInitP : ∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x)
    (hInitQ : ∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y)
    (hOrder : ∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y)
    (hφBij : IsBijection Dp Dq φ)
    (hφFix : ∀ r ∈ Dp, r ∈ Dq → apply φ r = r)
    (hφE : ∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M)
    (hφB1 : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp1 (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) n))
    (hφB2 : ∀ x ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp2 (ZFSet.pair x n) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) n))
    (hT1 : (U1 = ∅ ∧ V1 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U1 = apply Bp1 (ZFSet.pair β0 m0) ∧ V1 = apply Bq1 (ZFSet.pair (apply φ β0) m0))
    (hT2 : (U2 = ∅ ∧ V2 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U2 = apply Bp2 (ZFSet.pair β0 m0) ∧ V2 = apply Bq2 (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U2, z ∉ limitOrdsOmega2 M) :
    ∃ Br1 Br2,
      let r := ZFSet.pair (Dp ∪ Dq) (ZFSet.pair Br1 Br2)
      r ∈ (bucketDPoset M).P ∧
      (bucketDPoset M).Le r (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) ∧
      (bucketDPoset M).Le r (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U1 ≠ ∅ → U1 ⊆ apply Bp1 (ZFSet.pair α n) → V1 ⊆ apply Br1 (ZFSet.pair α n)) ∧
      (∀ α ∈ Dp, α ∉ Dq → ∀ n ∈ ZFSet.omega,
        U2 ≠ ∅ → U2 ⊆ apply Bp2 (ZFSet.pair α n) → V2 ⊆ apply Br2 (ZFSet.pair α n)) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hDpM, hDpSub, hDpCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondP.1
  obtain ⟨hDqM, hDqSub, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondQ.1
  have hDrCnt : Dp ∪ Dq ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.union_mem hDpM hDqM,
      fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hDpSub h) (fun h => hDqSub h),
      isCountableIn_union hDpM hDqM hDpCnt hDqCnt⟩
  have hT1' : (U1 = ∅ ∧ V1 = ∅) ∨
      ∃ β0 ∈ Dp, β0 ∉ Dq ∧ ∃ m0 ∈ ZFSet.omega,
        U1 = apply Bp1 (ZFSet.pair β0 m0) ∧ V1 = apply Bq1 (ZFSet.pair (apply φ β0) m0) ∧
        ∀ z ∈ U1, z ∉ (∅ : ZFSet.{u}) :=
    hT1.imp_right fun ⟨β0, h1, h2, m0, h3, h4, h5⟩ =>
      ⟨β0, h1, h2, m0, h3, h4, h5, fun z _ => ZFSet.notMem_empty z⟩
  obtain ⟨Br1, hBr1M, hBase1, hLe1P, hLe1Q, hInc1⟩ := leftSep_amalgamate hCondP.1 hCondQ.1
    hCondP.2.1 hCondQ.2.1 hU1M hV1M hCondP.2.2.2.1 hCondQ.2.2.2.1
    hInitP hInitQ hOrder hφBij hφFix
    (fun _ _ => ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
    hφB1 hT1'
  obtain ⟨Br2, hBr2M, hBase2, hLe2P, hLe2Q, hInc2⟩ := leftSep_amalgamate hCondP.1 hCondQ.1
    hCondP.2.2.1 hCondQ.2.2.1 hU2M hV2M hCondP.2.2.2.2 hCondQ.2.2.2.2
    hInitP hInitQ hOrder hφBij hφFix hφE hφB2 hT2
  have hCondR : IsBucketDCond M (Dp ∪ Dq) Br1 Br2 := ⟨hDrCnt, hBr1M, hBr2M, hBase1, hBase2⟩
  refine ⟨Br1, Br2, mem_bucketDPoset_P.mpr ⟨_, _, _, rfl, hCondR⟩, ?_, ?_, hInc1, hInc2⟩
  · rw [le_bucketDPoset_iff]; exact ⟨hCondP, hCondR, hLe1P, hLe2P⟩
  · rw [le_bucketDPoset_iff]; exact ⟨hCondQ, hCondR, hLe1Q, hLe2Q⟩

/-! ### Part 3C: Canonical-Code Reflection and the `ℵ₂`-Chain Condition -/

/-- Uniqueness of an `∈`-order-preserving bijection from a set of ordinals `T` onto an
ordinal `θ`. -/
private lemma ordIso_unique {T θ1 θ2 g1 g2 : ZFSet.{u}}
    (_hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x)
    (hθ1 : ZFSet.IsOrdinal θ1) (hθ2 : ZFSet.IsOrdinal θ2)
    (hg1 : IsBijection T θ1 g1) (hg2 : IsBijection T θ2 g2)
    (hOrd1 : ∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g1 a ∈ apply g1 b)
    (hOrd2 : ∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g2 a ∈ apply g2 b) :
    θ1 = θ2 ∧ ∀ x ∈ T, apply g1 x = apply g2 x := by
  have hEqOn : ∀ a ∈ θ1, ∀ x ∈ T, apply g1 x = a → apply g2 x = a := by
    intro a
    induction a using ZFSet.inductionOn with
    | h a ih =>
      intro ha1 x hxT hx1
      have hSub1 : apply g2 x ⊆ a := by
        intro b hb
        have hb2 : b ∈ θ2 := hθ2.isTransitive.mem_trans hb (apply_mem_codomain hg2.1.1 hxT)
        obtain ⟨y, hyT, hyb⟩ := hg2.2.2 b hb2
        have hy2 : apply g2 y = b := apply_eq_of_mem (isFunction_of_isFunc hg2.1.1) hyb
        have hyx : y ∈ x := (hOrd2 y hyT x hxT).mpr (hy2.symm ▸ hb)
        have h1lt : apply g1 y ∈ a := hx1 ▸ (hOrd1 y hyT x hxT).mp hyx
        have h1In : apply g1 y ∈ θ1 := hθ1.isTransitive.mem_trans h1lt ha1
        have hEqY : apply g2 y = apply g1 y := ih (apply g1 y) h1lt h1In y hyT rfl
        exact (hy2.symm.trans hEqY) ▸ h1lt
      have hSub2 : a ⊆ apply g2 x := by
        intro b hb
        have hb1 : b ∈ θ1 := hθ1.isTransitive.mem_trans hb ha1
        obtain ⟨y, hyT, hyb⟩ := hg1.2.2 b hb1
        have hy1 : apply g1 y = b := apply_eq_of_mem (isFunction_of_isFunc hg1.1.1) hyb
        have hyx : y ∈ x := (hOrd1 y hyT x hxT).mpr (hx1.symm ▸ hy1.symm ▸ hb)
        have hEqY : apply g2 y = b := ih b hb hb1 y hyT hy1
        exact hEqY ▸ (hOrd2 y hyT x hxT).mp hyx
      ext b; exact ⟨fun h => hSub1 h, fun h => hSub2 h⟩
  have hEqF : ∀ x ∈ T, apply g1 x = apply g2 x := fun x hxT =>
    (hEqOn (apply g1 x) (apply_mem_codomain hg1.1.1 hxT) x hxT rfl).symm
  refine ⟨?_, hEqF⟩
  ext a; constructor
  · intro ha
    obtain ⟨x, hxT, hxa⟩ := hg1.2.2 a ha
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hg1.1.1) hxa
    rw [← h1, hEqF x hxT]
    exact apply_mem_codomain hg2.1.1 hxT
  · intro ha
    obtain ⟨x, hxT, hxa⟩ := hg2.2.2 a ha
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hg2.1.1) hxa
    rw [← h2, ← hEqF x hxT]
    exact apply_mem_codomain hg1.1.1 hxT

/-- Ambient space of canonical codes over `d ∈ ω₂^M`, having cardinality `≤ ℵ₁` under `GCHIn M`. -/
private def bucketDCodeSpace (M : Set ZFSet.{u}) [TransitiveModel M] (d : ZFSet.{u}) : ZFSet.{u} :=
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  let CS := cntSubsetsIn M S
  let A := ZFSet.prod (ZFSet.prod S ZFSet.omega) CS
  let CA := cntSubsetsIn M A
  ZFSet.prod (cntSubsetsIn M d)
    (ZFSet.prod (aleph1In M)
      (ZFSet.prod CA (ZFSet.prod CA (ZFSet.prod CS (ZFSet.prod (aleph1In M) ZFSet.omega)))))

private lemma bucketDCodeSpace_mem_and_size (hGCH : GCHIn M) {d : ZFSet.{u}}
    (hd2 : d ∈ aleph2In M) :
    bucketDCodeSpace M d ∈ M ∧ HasInjectionIn M (bucketDCodeSpace M d) (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hReg1 := isRegularCardinalIn_cardSuccIn hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
  have hW1Lt : ZFSet.omega.{u} ∈ aleph1In M := hReg1.2
  have h1Prod : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hd1 : HasInjectionIn M d (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hd2
  have hW1 : HasInjectionIn M ZFSet.omega (aleph1In M) :=
    hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)
  have h2Inj1 : HasInjectionIn M (zfNat.{u} 2) (aleph1In M) :=
    hasInjectionIn_trans h2NatM hW h1M
      (hasInjectionIn_of_subset h2NatM (fun x hx => isOrdinal_omega.isTransitive.mem_trans hx
        (zfNat_mem_omega 2))) hW1
  have hComb : ∀ {X Y : ZFSet.{u}}, X ∈ M → Y ∈ M →
      HasInjectionIn M X (aleph1In M) → HasInjectionIn M Y (aleph1In M) →
      HasInjectionIn M (ZFSet.prod X Y) (aleph1In M) := fun {X Y} hXM hYM hX hY =>
    hasInjectionIn_trans (TransitiveModel.prod_mem hXM hYM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hXM hYM h1M h1M hX hY) h1Prod
  have hCnt1 : ∀ {X : ZFSet.{u}}, X ∈ M → HasInjectionIn M X (aleph1In M) →
      HasInjectionIn M (cntSubsetsIn M X) (aleph1In M) := fun {X} hXM hX =>
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hW1Lt hXM hX
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hUM : d ∪ aleph1In M ∈ M := TransitiveModel.union_mem hdM h1M
  have hU1 : HasInjectionIn M (d ∪ aleph1In M) (aleph1In M) :=
    hasInjectionIn_union_of_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hdM h1M hd1 (hasInjectionIn_refl h1M)
  have hSM : S ∈ M := TransitiveModel.prod_mem hUM h2NatM
  have hS1 : HasInjectionIn M S (aleph1In M) := hComb hUM h2NatM hU1 h2Inj1
  let CS := cntSubsetsIn M S
  have hCSM : CS ∈ M := cntSubsetsIn_mem hSM
  have hCS1 : HasInjectionIn M CS (aleph1In M) := hCnt1 hSM hS1
  let A := ZFSet.prod (ZFSet.prod S ZFSet.omega) CS
  have hAM : A ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) hCSM
  have hA1 : HasInjectionIn M A (aleph1In M) :=
    hComb (TransitiveModel.prod_mem hSM hW) hCSM (hComb hSM hW hS1 hW1) hCS1
  let CA := cntSubsetsIn M A
  have hCAM : CA ∈ M := cntSubsetsIn_mem hAM
  have hCA1 : HasInjectionIn M CA (aleph1In M) := hCnt1 hAM hA1
  have hCdM : cntSubsetsIn M d ∈ M := cntSubsetsIn_mem hdM
  have hCd1 : HasInjectionIn M (cntSubsetsIn M d) (aleph1In M) := hCnt1 hdM hd1
  unfold bucketDCodeSpace
  dsimp only
  have hP1M := TransitiveModel.prod_mem h1M hW
  have hP2M := TransitiveModel.prod_mem hCSM hP1M
  have hP3M := TransitiveModel.prod_mem hCAM hP2M
  have hP4M := TransitiveModel.prod_mem hCAM hP3M
  have hP5M := TransitiveModel.prod_mem h1M hP4M
  refine ⟨TransitiveModel.prod_mem hCdM hP5M,
    hComb hCdM hP5M hCd1 (hComb h1M hP4M (hasInjectionIn_refl h1M)
      (hComb hCAM hP3M hCA1 (hComb hCAM hP2M hCA1
        (hComb hCSM hP1M hCS1 (hComb h1M hW (hasInjectionIn_refl h1M) hW1)))))⟩

/-- Two `bucketDPoset M` conditions with distinguished points `(p, α)` and `(q, β)` are isomorphic
over `d` (fixing `D ∩ d` pointwise, preserving `limitOrdsOmega2 M`, `B1`, `B2`, and sending
`α ↦ β`). -/
private def BucketDIsomOver (M : Set ZFSet.{u}) [TransitiveModel M]
    (d p α q β : ZFSet.{u}) : Prop :=
  ∃ Dp Bp1 Bp2, p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧ IsBucketDCond M Dp Bp1 Bp2 ∧
  ∃ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ IsBucketDCond M Dq Bq1 Bq2 ∧
  ∃ φ ∈ M, IsBijection Dp Dq φ ∧
    (∀ r ∈ Dp, r ∈ d → r ∈ Dq ∧ apply φ r = r) ∧
    (∀ r ∈ Dq, r ∈ d → r ∈ Dp) ∧
    (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
    (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
    (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
      z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
    ZFSet.pair α β ∈ φ

private lemma bucketDIsomOver_refl {d p α : ZFSet.{u}}
    (hp : p ∈ (bucketDPoset M).P)
    (hα : ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ α ∈ D) :
    BucketDIsomOver M d p α p α := by
  obtain ⟨D, B1, B2, rfl, hCond⟩ := mem_bucketDPoset_P.mp hp
  obtain ⟨D', B1', B2', hEq, hαD'⟩ := hα
  obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨hDM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCond.1
  let idD := ZFSet.sep (fun pr => ∃ x ∈ D, pr = ZFSet.pair x x) (ZFSet.prod D D)
  have hidM : idD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair x x) :=
      PureDelta0.bex 1 (PureDelta0.isPair 0 0 1)
    have hD1 := hRaw.toDefinable1 (M := M) [D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hDM hDM)
  have hidFunc : ZFSet.IsFunc D D idD := ⟨ZFSet.sep_subset, fun x hx =>
    ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩, fun y hy => by
      obtain ⟨_, x', _, hE⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl⟩⟩
  have hidApp : ∀ x ∈ D, apply idD x = x := fun x hx =>
    apply_eq_of_mem (isFunction_of_isFunc hidFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, x, hx, rfl⟩)
  have hidBij : IsBijection D D idD :=
    ⟨⟨hidFunc, fun x1 _ x2 _ y _ h1 h2 => by
      obtain ⟨_, a1, _, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, a2, _, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE2; exact hY⟩,
     ⟨hidFunc, fun y hy =>
       ⟨y, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hy⟩, y, hy, rfl⟩⟩⟩⟩
  refine ⟨D, B1, B2, rfl, hCond, D, B1, B2, rfl, hCond, idD, hidM, hidBij,
    fun r hr _ => ⟨hr, hidApp r hr⟩, fun _ hr _ => hr,
    fun x hx => by rw [hidApp x hx],
    fun x hx k _ z hz => by rw [hidApp x hx, hidApp z hz],
    fun x hx k _ z hz => by rw [hidApp x hx, hidApp z hz],
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαD', hαD'⟩, α, hαD', rfl⟩⟩

private lemma bucketDIsomOver_symm {d p α q β : ZFSet.{u}}
    (h : BucketDIsomOver M d p α q β) : BucketDIsomOver M d q β p α := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCP, Dq, Bq1, Bq2, rfl, hCQ, φ, hφM, hBij, hF1, hF2, hE, hB1, hB2,
    hαβ⟩ := h
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCP.1
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCQ.1
  let ψ := ZFSet.sep (fun pr => ∃ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ ∧ pr = ZFSet.pair y x)
    (ZFSet.prod Dq Dp)
  have hψM : ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ x ∈ ρ 2, ZFSet.pair x y ∈ ρ 3 ∧ ρ 0 = ZFSet.pair y x) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.isPair 1 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [Dq, Dp, φ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDqM hDpM)
  have hψMem : ∀ y ∈ Dq, ∀ x ∈ Dp, ZFSet.pair y x ∈ ψ ↔ ZFSet.pair x y ∈ φ := fun y hy x hx => by
    rw [ZFSet.mem_sep]
    refine ⟨fun ⟨_, y', _, x', _, hxy, hEq⟩ => ?_, fun hxy =>
      ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, y, hy, x, hx, hxy, rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hxy
  have hψFunc : ZFSet.IsFunc Dq Dp ψ := ⟨ZFSet.sep_subset, fun y hy => by
    obtain ⟨x, hx, hxy⟩ := hBij.2.2 y hy
    refine ⟨x, (hψMem y hy x hx).mpr hxy, fun x' hx' => ?_⟩
    have hx'P := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hx')).2
    exact hBij.1.2 x' hx'P x hx y hy ((hψMem y hy x' hx'P).mp hx') hxy⟩
  have hψBij : IsBijection Dq Dp ψ :=
    ⟨⟨hψFunc, fun y1 hy1 y2 hy2 x hx h1 h2 =>
      (isFunction_of_isFunc hBij.1.1).2 x y1 y2 ((hψMem y1 hy1 x hx).mp h1)
        ((hψMem y2 hy2 x hx).mp h2)⟩,
     ⟨hψFunc, fun x hx =>
      ⟨apply φ x, apply_mem_codomain hBij.1.1 hx,
        (hψMem _ (apply_mem_codomain hBij.1.1 hx) x hx).mpr
        (pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx))⟩⟩⟩
  have hφψ : ∀ y ∈ Dq, apply φ (apply ψ y) = y := fun y hy => by
    have hP := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hy)
    exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1)
      ((hψMem y hy _ (apply_mem_codomain hψFunc hy)).mp hP)
  have hαP : α ∈ Dp := (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hαβ)).1
  have hβQ : β ∈ Dq := (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hαβ)).2
  refine ⟨Dq, Bq1, Bq2, rfl, hCQ, Dp, Bp1, Bp2, rfl, hCP, ψ, hψM, hψBij,
    fun r hr hd => ⟨hF2 r hr hd, apply_eq_of_mem (isFunction_of_isFunc hψFunc)
      ((hψMem r hr r (hF2 r hr hd)).mpr (by
        have hP := pair_apply_mem (isFunction_of_isFunc hBij.1.1)
          (dom_eq_of_isFunc hBij.1.1 ▸ hF2 r hr hd)
        rwa [(hF1 r (hF2 r hr hd) hd).2] at hP))⟩,
    fun r hr hd => (hF1 r hr hd).1,
    fun y hy => by
      have := hE (apply ψ y) (apply_mem_codomain hψFunc hy)
      rw [hφψ y hy] at this; exact this.symm,
    fun y hy k hk w hw => by
      have := hB1 (apply ψ y) (apply_mem_codomain hψFunc hy) k hk (apply ψ w)
        (apply_mem_codomain hψFunc hw)
      rw [hφψ y hy, hφψ w hw] at this; exact this.symm,
    fun y hy k hk w hw => by
      have := hB2 (apply ψ y) (apply_mem_codomain hψFunc hy) k hk (apply ψ w)
        (apply_mem_codomain hψFunc hw)
      rw [hφψ y hy, hφψ w hw] at this; exact this.symm,
    (hψMem β hβQ α hαP).mpr hαβ⟩

private lemma bucketDIsomOver_trans {d p α q β r γ : ZFSet.{u}}
    (h1 : BucketDIsomOver M d p α q β) (h2 : BucketDIsomOver M d q β r γ) :
    BucketDIsomOver M d p α r γ := by
  obtain ⟨Dp, Bp1, Bp2, rfl, hCP, Dq, Bq1, Bq2, rfl, hCQ, φ1, hφ1M, hBij1, hF1a, hF1b, hE1, hB1a,
    hB2a, hαβ⟩ := h1
  obtain ⟨Dq', Bq1', Bq2', hEqQ, _, Dr, Br1, Br2, rfl, hCR, φ2, hφ2M, hBij2, hF2a, hF2b, hE2, hB1b,
    hB2b, hβγ⟩ := h2
  obtain ⟨rfl, hEqB⟩ := ZFSet.pair_inj.mp hEqQ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqB
  obtain ⟨hDpM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCP.1
  obtain ⟨hDqM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCQ.1
  obtain ⟨hDrM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCR.1
  let φ := ZFSet.sep (fun pr => ∃ x ∈ Dp, ∃ y ∈ Dq, ∃ z ∈ Dr,
      ZFSet.pair x y ∈ φ1 ∧ ZFSet.pair y z ∈ φ2 ∧ pr = ZFSet.pair x z) (ZFSet.prod Dp Dr)
  have hφM : φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
          ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5 ∧ ρ 0 = ZFSet.pair x z) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 2 1 7).and ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.isPair 2 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Dp, Dq, Dr, φ1, φ2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hDpM hDrM)
  have hφFunc : ZFSet.IsFunc Dp Dr φ := ⟨ZFSet.sep_subset, fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hyQ := apply_mem_codomain hBij1.1.1 hx
    have h2P := pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hyQ)
    have hzR := apply_mem_codomain hBij2.1.1 hyQ
    refine ⟨apply φ2 (apply φ1 x), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzR⟩,
      x, hx, apply φ1 x, hyQ, _, hzR, h1P, h2P, rfl⟩, fun z' hz' => ?_⟩
    obtain ⟨_, x', _, y', _, z1, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hyEq : y' = apply φ1 x := (isFunction_of_isFunc hBij1.1.1).2 x y' _ h1' h1P
    rw [hyEq] at h2'
    exact (isFunction_of_isFunc hBij2.1.1).2 (apply φ1 x) z' _ h2' h2P⟩
  have hφApp : ∀ x ∈ Dp, apply φ x = apply φ2 (apply φ1 x) := fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hyQ := apply_mem_codomain hBij1.1.1 hx
    have h2P := pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hyQ)
    exact apply_eq_of_mem (isFunction_of_isFunc hφFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, apply_mem_codomain hBij2.1.1 hyQ⟩,
        x, hx, apply φ1 x, hyQ, _, apply_mem_codomain hBij2.1.1 hyQ, h1P, h2P, rfl⟩)
  have hφBij : IsBijection Dp Dr φ :=
    ⟨⟨hφFunc, fun x1 hx1 x2 hx2 z hz h1' h2' => by
      obtain ⟨_, _, _, y1, hy1, _, _, ha1, hb1, hE1'⟩ := ZFSet.mem_sep.mp h1'
      obtain ⟨_, _, _, y2, hy2, _, _, ha2, hb2, hE2'⟩ := ZFSet.mem_sep.mp h2'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1'
      obtain ⟨rfl, hZ⟩ := ZFSet.pair_inj.mp hE2'
      have hyEq := hBij2.1.2 y1 hy1 y2 hy2 z hz hb1 (hZ ▸ hb2)
      exact hBij1.1.2 x1 hx1 x2 hx2 y1 hy1 ha1 (hyEq ▸ ha2)⟩,
     ⟨hφFunc, fun z hz => by
      obtain ⟨y, hy, hyz⟩ := hBij2.2.2 z hz
      obtain ⟨x, hx, hxy⟩ := hBij1.2.2 y hy
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, x, hx, y, hy, z, hz, hxy,
        hyz, rfl⟩⟩⟩⟩
  have hαP := (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hαβ)).1
  have hβQ := (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hαβ)).2
  have hγR := (ZFSet.pair_mem_prod.mp (hBij2.1.1.1 hβγ)).2
  refine ⟨Dp, Bp1, Bp2, rfl, hCP, Dr, Br1, Br2, rfl, hCR, φ, hφM, hφBij,
    fun x hx hd => by
      obtain ⟨hxQ, hEq1⟩ := hF1a x hx hd
      obtain ⟨hxR, hEq2⟩ := hF2a x hxQ hd
      exact ⟨hxR, by rw [hφApp x hx, hEq1, hEq2]⟩,
    fun x hx hd => hF1b x (hF2b x hx hd) hd,
    fun x hx =>
      by rw [hφApp x hx]; exact (hE1 x hx).trans (hE2 (apply φ1 x)
      (apply_mem_codomain hBij1.1.1 hx)),
    fun x hx k hk z hz => by
      rw [hφApp x hx, hφApp z hz]
      exact (hB1a x hx k hk z hz).trans
        (hB1b (apply φ1 x) (apply_mem_codomain hBij1.1.1 hx) k hk (apply φ1 z)
          (apply_mem_codomain hBij1.1.1 hz)),
    fun x hx k hk z hz => by
      rw [hφApp x hx, hφApp z hz]
      exact (hB2a x hx k hk z hz).trans
        (hB2b (apply φ1 x) (apply_mem_codomain hBij1.1.1 hx) k hk (apply φ1 z)
          (apply_mem_codomain hBij1.1.1 hz)),
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαP, hγR⟩, α, hαP, β, hβQ, γ, hγR, hαβ, hβγ, rfl⟩⟩

private lemma definable_bucketDIsomOver :
    DefinablePred M (fun ρ => BucketDIsomOver M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) hEM
  -- Vars of `hBodyRaw`:
  -- 0=φ, 1=Bq2, 2=Bq1, 3=Dq, 4=Bp2, 5=Bp1, 6=Dp, 7=d, 8=p, 9=α, 10=q, 11=β, 12=ω, 13=E.
  have hBodyRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ pr ∈ ρ 0, ∃ x ∈ ρ 6, ∃ y ∈ ρ 3, pr = ZFSet.pair x y) ∧
       (∀ x ∈ ρ 6, ∃ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 ∧
         ∀ y' ∈ ρ 3, ZFSet.pair x y' ∈ ρ 0 → y' = y) ∧
       (∀ x1 ∈ ρ 6, ∀ x2 ∈ ρ 6, ∀ y ∈ ρ 3,
         ZFSet.pair x1 y ∈ ρ 0 → ZFSet.pair x2 y ∈ ρ 0 → x1 = x2) ∧
       (∀ y ∈ ρ 3, ∃ x ∈ ρ 6, ZFSet.pair x y ∈ ρ 0)) ∧
      (∀ r ∈ ρ 6, r ∈ ρ 7 → r ∈ ρ 3 ∧ ZFSet.pair r r ∈ ρ 0) ∧
      (∀ r ∈ ρ 3, r ∈ ρ 7 → r ∈ ρ 6) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 →
        (x ∈ ρ 13 → y ∈ ρ 13) ∧ (y ∈ ρ 13 → x ∈ ρ 13)) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 → ∀ k ∈ ρ 12,
        ∀ p1 ∈ dom (ρ 5), p1 = ZFSet.pair x k → ∀ U1 ∈ ran (ρ 5), ZFSet.pair p1 U1 ∈ ρ 5 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair y k → ∀ U2 ∈ ran (ρ 2), ZFSet.pair p2 U2 ∈ ρ 2 →
        ∀ z ∈ ρ 6, ∀ w ∈ ρ 3, ZFSet.pair z w ∈ ρ 0 → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
      (∀ x ∈ ρ 6, ∀ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 0 → ∀ k ∈ ρ 12,
        ∀ p1 ∈ dom (ρ 4), p1 = ZFSet.pair x k → ∀ U1 ∈ ran (ρ 4), ZFSet.pair p1 U1 ∈ ρ 4 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair y k → ∀ U2 ∈ ran (ρ 1), ZFSet.pair p2 U2 ∈ ρ 1 →
        ∀ z ∈ ρ 6, ∀ w ∈ ρ 3, ZFSet.pair z w ∈ ρ 0 → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
      ZFSet.pair (ρ 9) (ρ 11) ∈ ρ 0) :=
    (((PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and
      ((PureDelta0.ball 6 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))))).and
      ((PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.eq 2 1)))))).and
      (PureDelta0.ball 3 (PureDelta0.bex 7 (PureDelta0.pair_mem 0 1 2)))))).and
    ((PureDelta0.ball 6 ((PureDelta0.mem 0 8).imp
      ((PureDelta0.mem 0 4).and (PureDelta0.pair_mem 0 0 1)))).and
    ((PureDelta0.ball 3 ((PureDelta0.mem 0 8).imp (PureDelta0.mem 0 7))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (((PureDelta0.mem 1 15).imp (PureDelta0.mem 0 15)).and
       ((PureDelta0.mem 0 15).imp (PureDelta0.mem 1 15)))))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 14 (PureDelta0.ball_dom 8 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 9 ((PureDelta0.pair_mem 1 0 10).imp
          (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
              (PureDelta0.ball 13 (PureDelta0.ball 11 ((PureDelta0.pair_mem 1 0 9).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4)))))))))))))))))).and
    ((PureDelta0.ball 6 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 14 (PureDelta0.ball_dom 7 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.ball_dom 6 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.ball 13 (PureDelta0.ball 11 ((PureDelta0.pair_mem 1 0 9).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4)))))))))))))))))).and
    (PureDelta0.pair_mem 9 11 0)))))))
  have hBodyDef := (((hBodyRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8
         | 7 => 9 | 8 => 10 | 9 => 11 | 10 => 12 | 11 => 13 | 12 => 0 | 13 => 1 | n => n)).spec
    hW).spec hEM
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCM
      (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 7 | 1 => 5 | 2 => 4 | 3 => 3 | n => n)).and
        ((hTriple.reindex (fun | 0 => 9 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hL0.reindex (fun | 0 => 5 | 1 => 4 | n => n)).and
        ((hLE.reindex (fun | 0 => 5 | 1 => 3 | n => n)).and
        ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
        ((hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex hBodyDef))))))))))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, BucketDIsomOver]
  have hIffBody : ∀ {Dp Bp1 Bp2 Dq Bq1 Bq2 φ : ZFSet.{u}},
      IsBucketDCond M Dp Bp1 Bp2 → IsBucketDCond M Dq Bq1 Bq2 →
      ((((∀ pr ∈ φ, ∃ x ∈ Dp, ∃ y ∈ Dq, pr = ZFSet.pair x y) ∧
         (∀ x ∈ Dp, ∃ y ∈ Dq, ZFSet.pair x y ∈ φ ∧ ∀ y' ∈ Dq, ZFSet.pair x y' ∈ φ → y' = y) ∧
         (∀ x1 ∈ Dp, ∀ x2 ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x1 y ∈ φ → ZFSet.pair x2 y ∈ φ → x1 = x2) ∧
         (∀ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ)) ∧
        (∀ r ∈ Dp, r ∈ ρ 0 → r ∈ Dq ∧ ZFSet.pair r r ∈ φ) ∧
        (∀ r ∈ Dq, r ∈ ρ 0 → r ∈ Dp) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ →
          (x ∈ limitOrdsOmega2 M → y ∈ limitOrdsOmega2 M) ∧
          (y ∈ limitOrdsOmega2 M → x ∈ limitOrdsOmega2 M)) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ → ∀ k ∈ ZFSet.omega,
          ∀ p1 ∈ dom Bp1, p1 = ZFSet.pair x k → ∀ U1 ∈ ran Bp1, ZFSet.pair p1 U1 ∈ Bp1 →
          ∀ p2 ∈ dom Bq1, p2 = ZFSet.pair y k → ∀ U2 ∈ ran Bq1, ZFSet.pair p2 U2 ∈ Bq1 →
          ∀ z ∈ Dp, ∀ w ∈ Dq, ZFSet.pair z w ∈ φ → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
        (∀ x ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x y ∈ φ → ∀ k ∈ ZFSet.omega,
          ∀ p1 ∈ dom Bp2, p1 = ZFSet.pair x k → ∀ U1 ∈ ran Bp2, ZFSet.pair p1 U1 ∈ Bp2 →
          ∀ p2 ∈ dom Bq2, p2 = ZFSet.pair y k → ∀ U2 ∈ ran Bq2, ZFSet.pair p2 U2 ∈ Bq2 →
          ∀ z ∈ Dp, ∀ w ∈ Dq, ZFSet.pair z w ∈ φ → (z ∈ U1 → w ∈ U2) ∧ (w ∈ U2 → z ∈ U1)) ∧
        ZFSet.pair (ρ 2) (ρ 4) ∈ φ) ↔
       (IsBijection Dp Dq φ ∧
        (∀ r ∈ Dp, r ∈ ρ 0 → r ∈ Dq ∧ apply φ r = r) ∧
        (∀ r ∈ Dq, r ∈ ρ 0 → r ∈ Dp) ∧
        (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
        (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
          z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
        (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
          z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
        ZFSet.pair (ρ 2) (ρ 4) ∈ φ)) := by
    intro Dp Bp1 Bp2 Dq Bq1 Bq2 φ hCP hCQ
    have hBijIff : ((∀ pr ∈ φ, ∃ x ∈ Dp, ∃ y ∈ Dq, pr = ZFSet.pair x y) ∧
        (∀ x ∈ Dp, ∃ y ∈ Dq, ZFSet.pair x y ∈ φ ∧ ∀ y' ∈ Dq, ZFSet.pair x y' ∈ φ → y' = y) ∧
        (∀ x1 ∈ Dp, ∀ x2 ∈ Dp, ∀ y ∈ Dq, ZFSet.pair x1 y ∈ φ → ZFSet.pair x2 y ∈ φ → x1 = x2) ∧
        (∀ y ∈ Dq, ∃ x ∈ Dp, ZFSet.pair x y ∈ φ)) ↔ IsBijection Dp Dq φ := by
      constructor
      · rintro ⟨h1, h2, h3, h4⟩
        have hF : ZFSet.IsFunc Dp Dq φ := ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := h1 pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
          fun x hx => let ⟨y, hy, hxy, hU⟩ := h2 x hx; ⟨y, hxy, fun y' hy' =>
            hU y' (ZFSet.pair_mem_prod.mp (let ⟨a, ha, b, hb, hE⟩ := h1 _ hy';
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)).2 hy'⟩⟩
        exact ⟨⟨hF, h3⟩, ⟨hF, h4⟩⟩
      · intro hB
        exact ⟨fun pr hpr => ZFSet.mem_prod.mp (hB.1.1.1 hpr),
          fun x hx => let ⟨y, hxy, hU⟩ := hB.1.1.2 x hx;
            ⟨y, (ZFSet.pair_mem_prod.mp (hB.1.1.1 hxy)).2, hxy, fun y' _ hy' => hU y' hy'⟩,
          hB.1.2, hB.2.2⟩
    constructor
    · rintro ⟨hB, hF1, hF2, hE, hB1, hB2, hαβ⟩
      have hBij := hBijIff.mp hB
      have hAppP : ∀ x ∈ Dp, ZFSet.pair x (apply φ x) ∈ φ := fun x hx =>
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
      refine ⟨hBij, fun r hr hd => ⟨(hF1 r hr hd).1,
          apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) (hF1 r hr hd).2⟩,
        hF2, fun x hx =>
          let h := hE x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx); ⟨h.1, h.2⟩,
        fun x hx k hk z hz => ?_, fun x hx k hk z hz => ?_, hαβ⟩
      · have h1 := pair_apply_mem (isFunction_of_isFunc hCP.2.2.2.1.1)
          (dom_eq_of_isFunc hCP.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
        have h2 := pair_apply_mem (isFunction_of_isFunc hCQ.2.2.2.1.1)
          (dom_eq_of_isFunc hCQ.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
        have h := hB1 x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx) k hk
          _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
          _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
          z hz _ (apply_mem_codomain hBij.1.1 hz) (hAppP z hz)
        exact ⟨h.1, h.2⟩
      · have h1 := pair_apply_mem (isFunction_of_isFunc hCP.2.2.2.2.1)
          (dom_eq_of_isFunc hCP.2.2.2.2.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
        have h2 := pair_apply_mem (isFunction_of_isFunc hCQ.2.2.2.2.1)
          (dom_eq_of_isFunc hCQ.2.2.2.2.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
        have h := hB2 x hx _ (apply_mem_codomain hBij.1.1 hx) (hAppP x hx) k hk
          _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
          _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
          z hz _ (apply_mem_codomain hBij.1.1 hz) (hAppP z hz)
        exact ⟨h.1, h.2⟩
    · rintro ⟨hBij, hF1, hF2, hE, hB1, hB2, hαβ⟩
      refine ⟨hBijIff.mpr hBij, fun r hr hd => ⟨(hF1 r hr hd).1, by
          have hP := pair_apply_mem (isFunction_of_isFunc hBij.1.1)
            (dom_eq_of_isFunc hBij.1.1 ▸ hr)
          rwa [(hF1 r hr hd).2] at hP⟩,
        hF2, fun x hx y _ hxy => by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy]
          exact ⟨(hE x hx).mp, (hE x hx).mpr⟩,
        fun x hx y _ hxy k hk p1 _ hp1 U1 _ hU1 p2 _ hp2 U2 _ hU2 z hz w _ hzw => by
          rw [hp1] at hU1; rw [hp2] at hU2
          have hyEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy
          have hwEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw
          rw [← apply_eq_of_mem (isFunction_of_isFunc hCP.2.2.2.1.1) hU1,
            ← apply_eq_of_mem (isFunction_of_isFunc hCQ.2.2.2.1.1) hU2, ← hyEq, ← hwEq]
          exact ⟨(hB1 x hx k hk z hz).mp, (hB1 x hx k hk z hz).mpr⟩,
        fun x hx y _ hxy k hk p1 _ hp1 U1 _ hU1 p2 _ hp2 U2 _ hU2 z hz w _ hzw => by
          rw [hp1] at hU1; rw [hp2] at hU2
          have hyEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxy
          have hwEq := apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw
          rw [← apply_eq_of_mem (isFunction_of_isFunc hCP.2.2.2.2.1) hU1,
            ← apply_eq_of_mem (isFunction_of_isFunc hCQ.2.2.2.2.1) hU2, ← hyEq, ← hwEq]
          exact ⟨(hB2 x hx k hk z hz).mp, (hB2 x hx k hk z hz).mpr⟩, hαβ⟩
  constructor
  · rintro ⟨Dp, hDp, Bp1, hBp1, Bp2, hBp2, Dq, hDq, Bq1, hBq1, Bq2, hBq2,
      hpEq, hqEq, hL1, hL2, hL3, hL4, φ, hφM, hBody⟩
    have hCP : IsBucketDCond M Dp Bp1 Bp2 := ⟨hDp, hT hBM hBp1, hT hBM hBp2, hL1, hL2⟩
    have hCQ : IsBucketDCond M Dq Bq1 Bq2 := ⟨hDq, hT hBM hBq1, hT hBM hBq2, hL3, hL4⟩
    exact ⟨Dp, Bp1, Bp2, hpEq, hCP, Dq, Bq1, Bq2, hqEq, hCQ, φ, hφM, (hIffBody hCP hCQ).mp hBody⟩
  · rintro ⟨Dp, Bp1, Bp2, hpEq, hCP, Dq, Bq1, Bq2, hqEq, hCQ, φ, hφM, hBody⟩
    exact ⟨Dp, hCP.1, Bp1, mem_bucketDBaseSpace_of_isLeftSepBase hCP.1 hCP.2.1 hCP.2.2.2.1,
      Bp2, mem_bucketDBaseSpace_of_isLeftSepBase hCP.1 hCP.2.2.1 hCP.2.2.2.2,
      Dq, hCQ.1, Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2,
      hpEq, hqEq, hCP.2.2.2.1, hCP.2.2.2.2, hCQ.2.2.2.1, hCQ.2.2.2.2,
      φ, hφM, (hIffBody hCP hCQ).mpr hBody⟩

/-- Canonical code relation `BucketDHasCode M d p α n c`: `c ∈ bucketDCodeSpace M d` is the unique
order-collapsed code of `(p, α, n)` over `d` (with `p = (D, (B1, B2))` and `α ∈ D \ d`). -/
private def BucketDHasCode (M : Set ZFSet.{u}) [TransitiveModel M]
    (d p α n c : ZFSet.{u}) : Prop :=
  ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ IsBucketDCond M D B1 B2 ∧
  α ∈ D ∧ α ∉ d ∧ n ∈ ZFSet.omega ∧
  ∃ R θ B1c B2c Ec αc,
    c = ZFSet.pair R (ZFSet.pair θ (ZFSet.pair B1c (ZFSet.pair B2c
      (ZFSet.pair Ec (ZFSet.pair αc n))))) ∧
    c ∈ bucketDCodeSpace M d ∧
    R = D ∩ d ∧
    ∃ ψ ∈ M,
      let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
      IsBijection D C ψ ∧
      (∀ r ∈ R, apply ψ r = ZFSet.pair r (zfNat.{u} 0)) ∧
      (∀ x ∈ D, x ∉ d → ∃ ξ ∈ θ, apply ψ x = ZFSet.pair ξ (zfNat.{u} 1)) ∧
      (∀ x ∈ D, x ∉ d → ∀ y ∈ D, y ∉ d → ∀ ξ1 ∈ θ, ∀ ξ2 ∈ θ,
        apply ψ x = ZFSet.pair ξ1 (zfNat.{u} 1) →
        apply ψ y = ZFSet.pair ξ2 (zfNat.{u} 1) → (x ∈ y ↔ ξ1 ∈ ξ2)) ∧
      (apply ψ α = ZFSet.pair αc (zfNat.{u} 1)) ∧
      (∀ z, z ∈ Ec ↔ ∃ x ∈ D, x ∈ limitOrdsOmega2 M ∧ z = apply ψ x) ∧
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) B1c ∧
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B1 (ZFSet.pair x k) ↔ apply ψ z ∈ apply B1c (ZFSet.pair (apply ψ x) k)) ∧
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) B2c ∧
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B2 (ZFSet.pair x k) ↔ apply ψ z ∈ apply B2c (ZFSet.pair (apply ψ x) k))

/-- Helper for `exists_bucketD_code`: pushes any base `B : (D × ω) → 𝒫^M(D)` forward along a
bijection `ψ : D ↔ C` where `C ⊆ S` is countable. -/
private lemma push_bucketD_base_along_bij {D C S ψ B : ZFSet.{u}}
    (hDM : D ∈ M) (hCM : C ∈ M) (hSM : S ∈ M) (hψM : ψ ∈ M) (hBM : B ∈ M)
    (hCSubS : C ⊆ S) (hCCnt : IsCountableIn M C)
    (hψBij : IsBijection D C ψ)
    (hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B) :
    ∃ Bc ∈ cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) (cntSubsetsIn M S)),
      ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc ∧
      ∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ z ∈ apply Bc (ZFSet.pair (apply ψ x) k) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPCM := TransitiveModel.powersetIn_mem hCM
  have hψFunc := hψBij.1.1
  let Bc := ZFSet.sep (fun pr => ∃ a ∈ C, ∃ k ∈ ZFSet.omega,
      ∃ V ∈ TransitiveModel.powersetIn M C,
      pr = ZFSet.pair (ZFSet.pair a k) V ∧
      ∃ x ∈ D, ZFSet.pair x a ∈ ψ ∧ ∃ U ∈ ran B, ZFSet.pair (ZFSet.pair x k) U ∈ B ∧
      (∀ w ∈ V, ∃ z ∈ U, ZFSet.pair z w ∈ ψ) ∧
      (∀ z ∈ U, ∀ w ∈ C, ZFSet.pair z w ∈ ψ → w ∈ V))
    (ZFSet.prod (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C))
  have hBcM : Bc ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ k ∈ ρ 2, ∃ V ∈ ρ 3,
          (∃ p1 ∈ ρ 7, p1 = ZFSet.pair a k ∧ ρ 0 = ZFSet.pair p1 V) ∧
          ∃ x ∈ ρ 4, ZFSet.pair x a ∈ ρ 5 ∧
          ∃ p2 ∈ ρ 8, p2 = ZFSet.pair x k ∧ ∃ U ∈ ran (ρ 6), ZFSet.pair p2 U ∈ ρ 6 ∧
          (∀ w ∈ V, ∃ z ∈ U, ZFSet.pair z w ∈ ρ 5) ∧
          (∀ z ∈ U, ∀ w ∈ ρ 1, ZFSet.pair z w ∈ ρ 5 → w ∈ V)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
          (PureDelta0.bex 12 ((PureDelta0.isPair 1 3 0).and
            (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 1 0 12).and
              ((PureDelta0.ball 3 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 13))).and
               (PureDelta0.ball 0 (PureDelta0.ball 8
                 ((PureDelta0.pair_mem 1 0 13).imp (PureDelta0.mem 0 5))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [C, ZFSet.omega, TransitiveModel.powersetIn M C, D, ψ, B,
        ZFSet.prod C ZFSet.omega, ZFSet.prod D ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hCM
      · exact hW
      · exact hPCM
      · exact hDM
      · exact hψM
      · exact hBM
      · exact TransitiveModel.prod_mem hCM hW
      · exact TransitiveModel.prod_mem hDM hW)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hCM hW) hPCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun a => and_congr_right fun ha =>
      exists_congr fun k => and_congr_right fun hk =>
      exists_congr fun V => and_congr_right fun _ => ?_
    have hP1 : (∃ p1 ∈ ZFSet.prod C ZFSet.omega, p1 = ZFSet.pair a k ∧ ρ 0 = ZFSet.pair p1 V) ↔
        ρ 0 = ZFSet.pair (ZFSet.pair a k) V :=
      ⟨fun ⟨p1, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair a k, ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩, rfl, h0⟩⟩
    rw [hP1]
    refine and_congr_right fun _ => exists_congr fun x => and_congr_right fun hx =>
      and_congr_right fun _ =>
      ⟨fun ⟨p2, _, hp, U, hU, hPU, h1, h2⟩ => ⟨U, hU, hp ▸ hPU, h1, h2⟩,
       fun ⟨U, hU, hPU, h1, h2⟩ =>
        ⟨ZFSet.pair x k, ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩, rfl, U, hU, hPU, h1, h2⟩⟩
  have hBcFunc : ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨x, hx, hxa⟩ := hψBij.2.2 a ha
    have hU := pair_apply_mem (isFunction_of_isFunc hBFunc)
      (dom_eq_of_isFunc hBFunc ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
    have hUM := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBFunc (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩))).1
    let V := ZFSet.sep (fun w => ∃ z ∈ apply B (ZFSet.pair x k), ZFSet.pair z w ∈ ψ) C
    have hVM : V ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M) [apply B (ZFSet.pair x k), ψ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hCM
    have hVPow : V ∈ TransitiveModel.powersetIn M C :=
      (TransitiveModel.mem_powersetIn hCM).mpr ⟨hVM, ZFSet.sep_subset⟩
    refine ⟨V, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hVPow⟩,
      a, ha, k, hk, V, hVPow, rfl, x, hx, hxa, _, mem_ran.mpr ⟨_, hU⟩, hU,
      fun w hw => (ZFSet.mem_sep.mp hw).2,
      fun z hz w hw hzw => ZFSet.mem_sep.mpr ⟨hw, z, hz, hzw⟩⟩, fun V' hV' => ?_⟩
    obtain ⟨_, a', _, k', _, V1, hV1Pow, hEq, x', hx', hx'a, U', _, hU', hF, hB'⟩ :=
      ZFSet.mem_sep.mp hV'
    obtain ⟨hP, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    have hxEq : x' = x := hψBij.1.2 x' hx' x hx a ha hx'a hxa
    rw [hxEq] at hU'
    have hUEq : U' = apply B (ZFSet.pair x k) := (isFunction_of_isFunc hBFunc).2 _ U' _ hU' hU
    rw [hUEq] at hF hB'
    have hV1Sub := ((TransitiveModel.mem_powersetIn hCM).mp hV1Pow).2
    ext w; rw [ZFSet.mem_sep]
    exact ⟨fun hw => ⟨hV1Sub hw, hF w hw⟩, fun ⟨hwC, z, hz, hzw⟩ => hB' z hz w hwC hzw⟩
  have hBcCnt :
      Bc ∈ cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) (cntSubsetsIn M S)) := by
    have hAM := TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) (cntSubsetsIn_mem hSM)
    refine (mem_cntSubsetsIn hAM).mpr ⟨hBcM, fun pr hpr => ?_, ?_⟩
    · obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcFunc.1 hpr)
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨hVM, hVSub⟩ := (TransitiveModel.mem_powersetIn hCM).mp hV
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hCSubS ha, hk⟩,
        (mem_cntSubsetsIn hSM).mpr ⟨hVM, fun z hz => hCSubS (hVSub hz),
          isCountableIn_of_subset hVM hCM hVSub hCCnt⟩⟩
    · have hCWM := TransitiveModel.prod_mem hCM hW
      have hCWCnt : IsCountableIn M (ZFSet.prod C ZFSet.omega) :=
        hasInjectionIn_trans hCWM (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hCM hW hW hW hCCnt (hasInjectionIn_refl hW))
          hasInjectionIn_omega_prod_omega
      let proj := ZFSet.sep (fun q => ∃ p1 ∈ ZFSet.prod C ZFSet.omega,
          ∃ V ∈ TransitiveModel.powersetIn M C, ZFSet.pair p1 V ∈ Bc ∧
          q = ZFSet.pair (ZFSet.pair p1 V) p1) (ZFSet.prod Bc (ZFSet.prod C ZFSet.omega))
      have hProjM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p1 ∈ ρ 1, ∃ V ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair p1 V ∧ ρ 0 = ZFSet.pair pr p1) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [ZFSet.prod C ZFSet.omega, TransitiveModel.powersetIn M C, Bc] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hBcM hCWM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p1 => and_congr_right fun _ => exists_congr fun V =>
          and_congr_right fun _ => ⟨fun ⟨pr, hpr, hE, h0⟩ => ⟨hE ▸ hpr, hE ▸ h0⟩,
            fun ⟨hpr, h0⟩ => ⟨ZFSet.pair p1 V, hpr, rfl, h0⟩⟩
      have hProjInj : IsInjection Bc (ZFSet.prod C ZFSet.omega) proj :=
        ⟨⟨ZFSet.sep_subset, fun pr hpr => by
          obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcFunc.1 hpr)
          refine ⟨p1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hp1⟩,
            p1, hp1, V, hV, hpr, rfl⟩, fun p' hp' => ?_⟩
          obtain ⟨_, p2, _, V2, _, _, hE⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
          exact (ZFSet.pair_inj.mp hPr).1.symm⟩,
         fun pr1 _ pr2 _ p1 _ h1 h2 => by
          obtain ⟨_, a1, _, V1, _, hIn1, hE1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, a2, _, V2, _, hIn2, hE2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          rw [(isFunction_of_isFunc hBcFunc).2 p1 V1 V2 hIn1 hIn2]⟩
      exact isCountableIn_of_hasInjectionIn hBcM hCWM ⟨proj, hProjM, hProjInj⟩ hCWCnt
  refine ⟨Bc, hBcCnt, hBcFunc, fun x hx k hk z hz => ?_⟩
  have hxa := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hx)
  have hzw := pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hz)
  have hP := pair_apply_mem (isFunction_of_isFunc hBcFunc)
    (dom_eq_of_isFunc hBcFunc ▸ ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hψFunc hx, hk⟩)
  obtain ⟨_, _, _, _, _, V, _, hEq, x', hx', hx'a, U, _, hU, hF, hB'⟩ := ZFSet.mem_sep.mp hP
  obtain ⟨hPr, hVEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  have hxEq : x' = x := hψBij.1.2 x' hx' x hx _ (apply_mem_codomain hψFunc hx) hx'a hxa
  rw [hxEq] at hU
  have hUEq : U = apply B (ZFSet.pair x k) :=
    (apply_eq_of_mem (isFunction_of_isFunc hBFunc) hU).symm
  rw [hUEq, ← hVEq] at hF hB'
  constructor
  · intro hzU; exact hB' z hzU _ (apply_mem_codomain hψFunc hz) hzw
  · intro hwV
    obtain ⟨z', hz'U, hz'w⟩ := hF _ hwV
    have hz'D := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBFunc (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩))).2 hz'U
    have hEqZ : z' = z := hψBij.1.2 z' hz'D z hz _ (apply_mem_codomain hψFunc hz) hz'w hzw
    exact hEqZ ▸ hz'U

/-- Every `(p, α, n)` with `p = (D, (B1, B2)) ∈ P`, `α ∈ D \ d`, `n ∈ ω` has a canonical code
`c ∈ bucketDCodeSpace M d`. -/
private lemma exists_bucketD_code {d D B1 B2 α n : ZFSet.{u}}
    (hd2 : d ∈ aleph2In M) (hCond : IsBucketDCond M D B1 B2)
    (hαD : α ∈ D) (hαNd : α ∉ d) (hnW : n ∈ ZFSet.omega) :
    ∃ c ∈ bucketDCodeSpace M d, BucketDHasCode M d (ZFSet.pair D (ZFSet.pair B1 B2)) α n c := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  obtain ⟨hDM, hDSub, hDCnt⟩ := (mem_cntSubsetsIn h2M).mp hCond.1
  let R := D ∩ d
  have hRM : R ∈ M := TransitiveModel.inter_mem hDM hdM
  have hRCnt : R ∈ cntSubsetsIn M d := (mem_cntSubsetsIn hdM).mpr
    ⟨hRM, fun _ h => (ZFSet.mem_inter.mp h).2,
      isCountableIn_of_subset hRM hDM (fun _ h => (ZFSet.mem_inter.mp h).1) hDCnt⟩
  let T := ZFSet.sep (fun x => x ∉ d) D
  have hTM : T ∈ M := by
    have hD1 := (PureDelta0.mem 0 1).not.toDefinable1 (M := M) [d] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hdM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hDM
  have hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x := fun x hx =>
    isOrdinal_aleph2In.mem (hDSub (ZFSet.mem_sep.mp hx).1)
  obtain ⟨hθM, g, hgM, hgBij, hgApp⟩ := ordCollapse_graph_mem hTM hTOrd
  let θ := ordType T
  have hθOrd : ZFSet.IsOrdinal θ := isOrdinal_ordType hTOrd
  have hTCnt : IsCountableIn M T := isCountableIn_of_subset hTM hDM ZFSet.sep_subset hDCnt
  have hθCnt : IsCountableIn M θ :=
    isCountableIn_of_hasSurjectionIn hθM hTM ⟨g, hgM, hgBij.2⟩ hTCnt
  have hθ1 : θ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_aleph1In (M := M)) with hlt | hEq | hgt
    · exact hlt
    · have hC : HasInjectionIn M (aleph1In M) ZFSet.omega := hEq ▸ hθCnt
      exact (not_hasInjectionIn_cardSuccIn (M := M) hW hC).elim
    · exact (not_hasInjectionIn_cardSuccIn (M := M) hW
        (hasInjectionIn_trans h1M hθM hW
          (hasInjectionIn_of_subset h1M (hθOrd.isTransitive _ hgt)) hθCnt)).elim
  have hαT : α ∈ T := ZFSet.mem_sep.mpr ⟨hαD, hαNd⟩
  let αc := ordCollapse T α
  have hαcθ : αc ∈ θ := mem_ordType.mpr ⟨α, hαT, rfl⟩
  have hαc1 : αc ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hαcθ hθ1
  -- Build `C := (R × {0}) ∪ (θ × {1}) ⊆ S := (d ∪ ω₁) × 2` and `ψ : D ↔ C` in `M`!
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
  have hCM : C ∈ M := TransitiveModel.union_mem
    (TransitiveModel.prod_mem hRM (TransitiveModel.singleton_mem h0M))
    (TransitiveModel.prod_mem hθM (TransitiveModel.singleton_mem h1NatM))
  have hCSubS : C ⊆ S := fun z hz => by
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h1
      rw [ZFSet.mem_singleton.mp hb]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_inter.mp ha).2),
        (zfNat_mem_zfNat_iff 0 2).mpr (by omega)⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h2
      rw [ZFSet.mem_singleton.mp hb]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
        (isOrdinal_aleph1In.isTransitive.mem_trans ha hθ1)),
        (zfNat_mem_zfNat_iff 1 2).mpr (by omega)⟩
  let ψ := ZFSet.sep (fun pr =>
      (∃ r ∈ R, pr = ZFSet.pair r (ZFSet.pair r (zfNat.{u} 0))) ∨
      (∃ x ∈ T, ∃ ξ ∈ θ, ZFSet.pair x ξ ∈ g ∧ pr = ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1))))
    (ZFSet.prod D C)
  have hψM : ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ∃ q ∈ ρ 6, q = ZFSet.pair r (ρ 4) ∧ ρ 0 = ZFSet.pair r q) ∨
        (∃ x ∈ ρ 2, ∃ ξ ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 7 ∧
          ∃ q ∈ ρ 6, q = ZFSet.pair ξ (ρ 5) ∧ ρ 0 = ZFSet.pair x q)) :=
      (PureDelta0.bex 1 (PureDelta0.bex 7
        ((PureDelta0.isPair 1 6 0).and (PureDelta0.isPair 1 0 2)))).or
      (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 9).and
        (PureDelta0.bex 8 ((PureDelta0.isPair 1 8 0).and (PureDelta0.isPair 2 0 3))))))
    have hD1 := hRaw.toDefinable1 (M := M) [R, T, θ, zfNat.{u} 0, zfNat.{u} 1, C, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hDM hCM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine or_congr (exists_congr fun r => and_congr_right fun hr =>
      ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
        ⟨ZFSet.pair r (zfNat 0), ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr
          ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)), rfl, h0⟩⟩)
      (exists_congr fun x => and_congr_right fun _ => exists_congr fun ξ =>
        and_congr_right fun hξ => and_congr_right fun _ =>
        ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
          ⟨ZFSet.pair ξ (zfNat 1), ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
            ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)), rfl, h0⟩⟩)
  have hψFunc : ZFSet.IsFunc D C ψ := ⟨ZFSet.sep_subset, fun x hx => by
    by_cases hxd : x ∈ d
    · have hxR : x ∈ R := ZFSet.mem_inter.mpr ⟨hx, hxd⟩
      have hqC : ZFSet.pair x (zfNat 0) ∈ C :=
        ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hxR, ZFSet.mem_singleton.mpr rfl⟩))
      refine ⟨ZFSet.pair x (zfNat 0), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqC⟩,
        Or.inl ⟨x, hxR, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, ⟨r, _, hE⟩ | ⟨x', hx'T, _, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; rfl
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact ((ZFSet.mem_sep.mp hx'T).2 hxd).elim
    · have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hx, hxd⟩
      have hP := pair_apply_mem (isFunction_of_isFunc hgBij.1.1) (dom_eq_of_isFunc hgBij.1.1 ▸ hxT)
      have hξθ := apply_mem_codomain hgBij.1.1 hxT
      have hqC : ZFSet.pair (apply g x) (zfNat 1) ∈ C :=
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξθ, ZFSet.mem_singleton.mpr rfl⟩))
      refine ⟨ZFSet.pair (apply g x) (zfNat 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx,
        hqC⟩,
        Or.inr ⟨x, hxT, _, hξθ, hP, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, ⟨r, hrR, hE⟩ | ⟨x', _, ξ', _, hP', hE⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hxd (ZFSet.mem_inter.mp hrR).2).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
        rw [(isFunction_of_isFunc hgBij.1.1).2 x ξ' _ hP' hP]⟩
  have hψR : ∀ r ∈ R, apply ψ r = ZFSet.pair r (zfNat 0) := fun r hr =>
    apply_eq_of_mem (isFunction_of_isFunc hψFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_inter.mp hr).1,
        ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩))⟩,
        Or.inl ⟨r, hr, rfl⟩⟩)
  have hψT : ∀ x ∈ T, apply ψ x = ZFSet.pair (ordCollapse T x) (zfNat 1) := fun x hx => by
    have hP := pair_apply_mem (isFunction_of_isFunc hgBij.1.1) (dom_eq_of_isFunc hgBij.1.1 ▸ hx)
    rw [hgApp x hx] at hP
    have hξθ : ordCollapse T x ∈ θ := mem_ordType.mpr ⟨x, hx, rfl⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hψFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1,
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξθ, ZFSet.mem_singleton.mpr rfl⟩))⟩,
        Or.inr ⟨x, hx, _, hξθ, hP, rfl⟩⟩)
  have h01Ne : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have hψBij : IsBijection D C ψ :=
    ⟨⟨hψFunc, fun x1 hx1 x2 hx2 z _ h1 h2 => by
      have hEq : apply ψ x1 = apply ψ x2 :=
        (apply_eq_of_mem (isFunction_of_isFunc hψFunc) h1).trans
          (apply_eq_of_mem (isFunction_of_isFunc hψFunc) h2).symm
      by_cases h1d : x1 ∈ d <;> by_cases h2d : x2 ∈ d
      · rw [hψR x1 (ZFSet.mem_inter.mpr ⟨hx1, h1d⟩), hψR x2 (ZFSet.mem_inter.mpr ⟨hx2, h2d⟩)] at hEq
        exact (ZFSet.pair_inj.mp hEq).1
      · rw [hψR x1 (ZFSet.mem_inter.mpr ⟨hx1, h1d⟩), hψT x2 (ZFSet.mem_sep.mpr ⟨hx2, h2d⟩)] at hEq
        exact (h01Ne (ZFSet.pair_inj.mp hEq).2).elim
      · rw [hψT x1 (ZFSet.mem_sep.mpr ⟨hx1, h1d⟩), hψR x2 (ZFSet.mem_inter.mpr ⟨hx2, h2d⟩)] at hEq
        exact (h01Ne (ZFSet.pair_inj.mp hEq).2.symm).elim
      · have hx1T : x1 ∈ T := ZFSet.mem_sep.mpr ⟨hx1, h1d⟩
        have hx2T : x2 ∈ T := ZFSet.mem_sep.mpr ⟨hx2, h2d⟩
        rw [hψT x1 hx1T, hψT x2 hx2T] at hEq
        exact ordCollapse_inj_of_ordinals hTOrd hx1T hx2T (ZFSet.pair_inj.mp hEq).1⟩,
     ⟨hψFunc, fun z hz => by
      rcases ZFSet.mem_union.mp hz with h1 | h2
      · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h1
        rw [ZFSet.mem_singleton.mp hb]
        exact ⟨r, (ZFSet.mem_inter.mp hr).1, hψR r hr ▸
          pair_apply_mem (isFunction_of_isFunc hψFunc)
            (dom_eq_of_isFunc hψFunc ▸ (ZFSet.mem_inter.mp hr).1)⟩
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h2
        rw [ZFSet.mem_singleton.mp hb]
        obtain ⟨x, hxT, hEq⟩ := mem_ordType.mp hξ
        exact ⟨x, (ZFSet.mem_sep.mp hxT).1, hEq ▸ hψT x hxT ▸
          pair_apply_mem (isFunction_of_isFunc hψFunc)
            (dom_eq_of_isFunc hψFunc ▸ (ZFSet.mem_sep.mp hxT).1)⟩⟩⟩
  have hCCnt : IsCountableIn M C := isCountableIn_of_hasSurjectionIn hCM hDM ⟨ψ, hψM, hψBij.2⟩ hDCnt
  obtain ⟨B1c, hB1cIn, hB1cFunc, hB1cIso⟩ :=
    push_bucketD_base_along_bij hDM hCM hSM hψM hCond.2.1 hCSubS hCCnt hψBij hCond.2.2.2.1.1
  obtain ⟨B2c, hB2cIn, hB2cFunc, hB2cIso⟩ :=
    push_bucketD_base_along_bij hDM hCM hSM hψM hCond.2.2.1 hCSubS hCCnt hψBij hCond.2.2.2.2.1
  let Ec := ZFSet.sep (fun z => ∃ x ∈ D, x ∈ limitOrdsOmega2 M ∧ ZFSet.pair x z ∈ ψ) C
  have hEcM : Ec ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, x ∈ ρ 2 ∧ ZFSet.pair x (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 1 4))
    have hD1 := hRaw.toDefinable1 (M := M) [D, limitOrdsOmega2 M, ψ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hDM
      · exact limitOrdsOmega2_mem
      · exact hψM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hCM
  have hEcIn : Ec ∈ cntSubsetsIn M S := (mem_cntSubsetsIn hSM).mpr
    ⟨hEcM, fun z hz => hCSubS (ZFSet.mem_sep.mp hz).1,
      isCountableIn_of_subset hEcM hCM ZFSet.sep_subset hCCnt⟩
  let c := ZFSet.pair R (ZFSet.pair θ (ZFSet.pair B1c (ZFSet.pair B2c
    (ZFSet.pair Ec (ZFSet.pair αc n)))))
  have hcIn : c ∈ bucketDCodeSpace M d := ZFSet.pair_mem_prod.mpr ⟨hRCnt,
    ZFSet.pair_mem_prod.mpr ⟨hθ1, ZFSet.pair_mem_prod.mpr ⟨hB1cIn,
      ZFSet.pair_mem_prod.mpr ⟨hB2cIn, ZFSet.pair_mem_prod.mpr ⟨hEcIn,
        ZFSet.pair_mem_prod.mpr ⟨hαc1, hnW⟩⟩⟩⟩⟩⟩
  refine ⟨c, hcIn, D, B1, B2, rfl, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, rfl, hcIn, rfl,
    ψ, hψM, hψBij, hψR, fun x hx hxd =>
      ⟨ordCollapse T x, mem_ordType.mpr ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxd⟩, rfl⟩,
      hψT x (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)⟩,
    fun x hx hxd y hy hyd ξ1 _ ξ2 _ h1 h2 => by
      rw [hψT x (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)] at h1
      rw [hψT y (ZFSet.mem_sep.mpr ⟨hy, hyd⟩)] at h2
      rw [← (ZFSet.pair_inj.mp h1).1, ← (ZFSet.pair_inj.mp h2).1]
      exact (ordCollapse_mem_iff_of_ordinals hTOrd (ZFSet.mem_sep.mpr ⟨hx, hxd⟩)
        (ZFSet.mem_sep.mpr ⟨hy, hyd⟩)).symm,
    hψT α hαT, fun z => by
      rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, x, hxD, hxE, hxz⟩
        exact ⟨x, hxD, hxE, (apply_eq_of_mem (isFunction_of_isFunc hψFunc) hxz).symm⟩
      · rintro ⟨x, hxD, hxE, rfl⟩
        exact ⟨apply_mem_codomain hψFunc hxD, x, hxD, hxE,
          pair_apply_mem (isFunction_of_isFunc hψFunc) (dom_eq_of_isFunc hψFunc ▸ hxD)⟩,
    hB1cFunc, hB1cIso, hB2cFunc, hB2cIso⟩

/-- Uniqueness of the canonical code of `(p, α, n)` over `d`. -/
private lemma bucketDHasCode_unique {d p α n c1 c2 : ZFSet.{u}}
    (h1 : BucketDHasCode M d p α n c1) (h2 : BucketDHasCode M d p α n c2) : c1 = c2 := by
  obtain ⟨D, B1, B2, rfl, hCond, _, _, _, R1, θ1, B1c1, B2c1, Ec1, αc1, rfl, hc1In, hR1,
    ψ1, hψ1M, hBij1, hFix1, hTail1, hOrd1, hα1, hEc1, hF1a, hIso1a, hF1b, hIso1b⟩ := h1
  obtain ⟨D', B1', B2', hEqP, _, _, _, _, R2, θ2, B1c2, B2c2, Ec2, αc2, rfl, hc2In, hR2,
    ψ2, hψ2M, hBij2, hFix2, hTail2, hOrd2, hα2, hEc2, hF2a, hIso2a, hF2b, hIso2b⟩ := h2
  obtain ⟨rfl, hEqB⟩ := ZFSet.pair_inj.mp hEqP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqB
  have hREq : R1 = R2 := hR1.trans hR2.symm
  subst hREq
  have hθ1Ord : ZFSet.IsOrdinal θ1 :=
    isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hc1In).2).1
  have hθ2Ord : ZFSet.IsOrdinal θ2 :=
    isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hc2In).2).1
  obtain ⟨hDM, hDSub, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hCond.1
  let T := ZFSet.sep (fun x => x ∉ d) D
  have hTOrd : ∀ x ∈ T, ZFSet.IsOrdinal x := fun x hx =>
    isOrdinal_aleph2In.mem (hDSub (ZFSet.mem_sep.mp hx).1)
  have h01Ne : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  -- Extract the order-isomorphisms `g1 : T ↔ θ1` and `g2 : T ↔ θ2` from `ψ1, ψ2`!
  let g1 := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ1,
      ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ1 ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ1)
  let g2 := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ2,
      ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ2 ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ2)
  have hMkG : ∀ {θ ψ : ZFSet.{u}},
      let C := ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
      IsBijection D C ψ →
      (∀ r ∈ R1, apply ψ r = ZFSet.pair r (zfNat.{u} 0)) →
      (∀ x ∈ D, x ∉ d → ∃ ξ ∈ θ, apply ψ x = ZFSet.pair ξ (zfNat.{u} 1)) →
      (∀ x ∈ D, x ∉ d → ∀ y ∈ D, y ∉ d → ∀ ξ1 ∈ θ, ∀ ξ2 ∈ θ,
        apply ψ x = ZFSet.pair ξ1 (zfNat.{u} 1) →
        apply ψ y = ZFSet.pair ξ2 (zfNat.{u} 1) → (x ∈ y ↔ ξ1 ∈ ξ2)) →
      let g := ZFSet.sep (fun pr => ∃ x ∈ T, ∃ ξ ∈ θ,
        ZFSet.pair x (ZFSet.pair ξ (zfNat.{u} 1)) ∈ ψ ∧ pr = ZFSet.pair x ξ) (ZFSet.prod T θ)
      IsBijection T θ g ∧
        (∀ x ∈ T, apply ψ x = ZFSet.pair (apply g x) (zfNat.{u} 1)) ∧
        (∀ a ∈ T, ∀ b ∈ T, a ∈ b ↔ apply g a ∈ apply g b) := by
    intro θ ψ C hBij hFix hTail hOrd g
    have hGF : ZFSet.IsFunc T θ g := ⟨ZFSet.sep_subset, fun x hxT => by
      obtain ⟨hxD, hxd⟩ := ZFSet.mem_sep.mp hxT
      obtain ⟨ξ, hξ, hEq⟩ := hTail x hxD hxd
      have hP : ZFSet.pair x (ZFSet.pair ξ (zfNat 1)) ∈ ψ := hEq ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hxD)
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hP, rfl⟩,
        fun ξ' hξ' => ?_⟩
      obtain ⟨_, x', _, ξ1, _, hP', hE⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hBij.1.1).2 x _ _ hP' hP)).1⟩
    have hGApp : ∀ x ∈ T, apply ψ x = ZFSet.pair (apply g x) (zfNat 1) := fun x hxT => by
      obtain ⟨hxD, hxd⟩ := ZFSet.mem_sep.mp hxT
      obtain ⟨ξ, hξ, hEq⟩ := hTail x hxD hxd
      have hP : ZFSet.pair x (ZFSet.pair ξ (zfNat 1)) ∈ ψ := hEq ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hxD)
      have hEqG : apply g x = ξ := apply_eq_of_mem (isFunction_of_isFunc hGF)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hP, rfl⟩)
      rw [hEqG]; exact hEq
    refine ⟨⟨⟨hGF, fun x1 hx1 x2 hx2 ξ hξ hP1 hP2 => by
      obtain ⟨_, _, _, _, _, h1', hE1⟩ := ZFSet.mem_sep.mp hP1
      obtain ⟨_, _, _, _, _, h2', hE2⟩ := ZFSet.mem_sep.mp hP2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact hBij.1.2 x1 (ZFSet.mem_sep.mp hx1).1 x2 (ZFSet.mem_sep.mp hx2).1 _
        (ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)))
        h1' h2'⟩,
      ⟨hGF, fun ξ hξ => by
        obtain ⟨x, hxD, hxP⟩ := hBij.2.2 (ZFSet.pair ξ (zfNat 1))
          (ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)))
        have hxd : x ∉ d := fun hIn => by
          have hR := hFix x (hR1 ▸ ZFSet.mem_inter.mpr ⟨hxD, hIn⟩)
          have hEq := hR.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxP)
          exact h01Ne (ZFSet.pair_inj.mp hEq).2
        have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hxD, hxd⟩
        exact ⟨x, hxT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hξ⟩, x, hxT, ξ, hξ, hxP,
          rfl⟩⟩⟩⟩,
      hGApp, fun a ha b hb => hOrd a (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp ha).2
        b (ZFSet.mem_sep.mp hb).1 (ZFSet.mem_sep.mp hb).2
        (apply g a) (apply_mem_codomain hGF ha) (apply g b) (apply_mem_codomain hGF hb)
        (hGApp a ha) (hGApp b hb)⟩
  obtain ⟨hg1Bij, hg1App, hg1Ord⟩ := hMkG hBij1 hFix1 hTail1 hOrd1
  obtain ⟨hg2Bij, hg2App, hg2Ord⟩ := hMkG hBij2 hFix2 hTail2 hOrd2
  obtain ⟨hθEq, hgEq⟩ := ordIso_unique hTOrd hθ1Ord hθ2Ord hg1Bij hg2Bij hg1Ord hg2Ord
  subst hθEq
  have hψEq : ∀ x ∈ D, apply ψ1 x = apply ψ2 x := fun x hxD => by
    by_cases hxd : x ∈ d
    · have hxR : x ∈ R1 := hR1 ▸ ZFSet.mem_inter.mpr ⟨hxD, hxd⟩
      rw [hFix1 x hxR, hFix2 x hxR]
    · have hxT : x ∈ T := ZFSet.mem_sep.mpr ⟨hxD, hxd⟩
      rw [hg1App x hxT, hg2App x hxT, hgEq x hxT]
  have hαcEq : αc1 = αc2 :=
    (ZFSet.pair_inj.mp (hα1.symm.trans ((hψEq α (by assumption)).trans hα2))).1
  have hEcEq : Ec1 = Ec2 := by
    ext z; rw [hEc1 z, hEc2 z]
    exact exists_congr fun x => and_congr_right fun hxD => and_congr_right fun _ =>
      by rw [hψEq x hxD]
  have hCM : ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1} ∈ M := by
    have hEq : ran ψ1 = ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1} := by
      ext z; rw [mem_ran]; constructor
      · rintro ⟨x, hxz⟩; exact (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hxz)).2
      · intro hz; obtain ⟨x, _, hxz⟩ := hBij1.2.2 z hz; exact ⟨x, hxz⟩
    exact hEq ▸ ran_mem hψ1M
  have hEqBase : ∀ {Bc1 Bc2 B : ZFSet.{u}},
      ZFSet.IsFunc (ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega) (TransitiveModel.powersetIn M
        (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})) Bc1 →
      ZFSet.IsFunc (ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega) (TransitiveModel.powersetIn M
        (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})) Bc2 →
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ1 z ∈ apply Bc1 (ZFSet.pair (apply ψ1 x) k)) →
      (∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ2 z ∈ apply Bc2 (ZFSet.pair (apply ψ2 x) k)) →
      Bc1 = Bc2 := by
    intro Bc1 Bc2 B hF1 hF2 hI1 hI2
    have hVal : ∀ p ∈ ZFSet.prod (ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1})
        ZFSet.omega, apply Bc1 p = apply Bc2 p := by
      intro p hp
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨x, hxD, hxa⟩ := hBij1.2.2 a ha
      have haEq : a = apply ψ1 x := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hxa).symm
      ext w; constructor <;> intro hw
      · have hwC := ((TransitiveModel.mem_powersetIn hCM).mp (apply_mem_codomain hF1 hp)).2 hw
        obtain ⟨z, hzD, hzw⟩ := hBij1.2.2 w hwC
        have hwEq : w = apply ψ1 z := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hzw).symm
        rw [haEq, hwEq] at hw ⊢
        rw [hψEq x hxD, hψEq z hzD]
        exact (hI2 x hxD k hk z hzD).mp ((hI1 x hxD k hk z hzD).mpr hw)
      · have hwC := ((TransitiveModel.mem_powersetIn hCM).mp (apply_mem_codomain hF2 hp)).2 hw
        obtain ⟨z, hzD, hzw⟩ := hBij1.2.2 w hwC
        have hwEq : w = apply ψ1 z := (apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) hzw).symm
        rw [haEq, hwEq] at hw ⊢
        rw [hψEq x hxD, hψEq z hzD] at hw
        exact (hI1 x hxD k hk z hzD).mp ((hI2 x hxD k hk z hzD).mpr hw)
    ext pr; constructor <;> intro hpr
    · obtain ⟨p, hp, V, _, rfl⟩ := ZFSet.mem_prod.mp (hF1.1 hpr)
      have hVEq := apply_eq_of_mem (isFunction_of_isFunc hF1) hpr
      rw [← hVEq, hVal p hp]
      exact pair_apply_mem (isFunction_of_isFunc hF2) (dom_eq_of_isFunc hF2 ▸ hp)
    · obtain ⟨p, hp, V, _, rfl⟩ := ZFSet.mem_prod.mp (hF2.1 hpr)
      have hVEq := apply_eq_of_mem (isFunction_of_isFunc hF2) hpr
      rw [← hVEq, ← hVal p hp]
      exact pair_apply_mem (isFunction_of_isFunc hF1) (dom_eq_of_isFunc hF1 ▸ hp)
  rw [hαcEq, hEcEq, hEqBase hF1a hF2a hIso1a hIso2a, hEqBase hF1b hF2b hIso1b hIso2b]

/-- Two triples `(p1, α1, n1)` and `(p2, α2, n2)` sharing the same canonical code `c` over `d`
have `n1 = n2` and `BucketDIsomOver M d p1 α1 p2 α2`. -/
private lemma bucketDIsomOver_of_same_code {d p1 α1 n1 p2 α2 n2 c : ZFSet.{u}}
    (h1 : BucketDHasCode M d p1 α1 n1 c) (h2 : BucketDHasCode M d p2 α2 n2 c) :
    n1 = n2 ∧ BucketDIsomOver M d p1 α1 p2 α2 := by
  obtain ⟨D1, B1a, B1b, rfl, hC1, hα1D, _, _, R1, θ1, B1c, B2c, Ec, αc, rfl, _, hR1,
    ψ1, hψ1M, hBij1, hFix1, _, _, hα1, hEc1, _, hIso1a, _, hIso1b⟩ := h1
  obtain ⟨D2, B2a, B2b, rfl, hC2, hα2D, _, _, R2, θ2, B1c', B2c', Ec', αc', hEqC, _, hR2,
    ψ2, hψ2M, hBij2, hFix2, _, _, hα2, hEc2, _, hIso2a, _, hIso2b⟩ := h2
  obtain ⟨rfl, hE1⟩ := ZFSet.pair_inj.mp hEqC
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨rfl, hE3⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, hE4⟩ := ZFSet.pair_inj.mp hE3
  obtain ⟨rfl, hE5⟩ := ZFSet.pair_inj.mp hE4
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE5
  obtain ⟨hD1M, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC1.1
  obtain ⟨hD2M, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC2.1
  let C := ZFSet.prod R1 {zfNat.{u} 0} ∪ ZFSet.prod θ1 {zfNat.{u} 1}
  have hCM : C ∈ M := by
    have hRan := ran_mem hψ1M
    have hEq : ran ψ1 = C := by
      ext z; rw [mem_ran]; constructor
      · rintro ⟨x, hxz⟩; exact (ZFSet.pair_mem_prod.mp (hBij1.1.1.1 hxz)).2
      · intro hz; obtain ⟨x, _, hxz⟩ := hBij1.2.2 z hz; exact ⟨x, hxz⟩
    exact hEq ▸ hRan
  let φ := ZFSet.sep (fun pr => ∃ x ∈ D1, ∃ y ∈ D2, ∃ z ∈ C,
      ZFSet.pair x z ∈ ψ1 ∧ ZFSet.pair y z ∈ ψ2 ∧ pr = ZFSet.pair x y) (ZFSet.prod D1 D2)
  have hφM : φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
          ZFSet.pair x z ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5 ∧ ρ 0 = ZFSet.pair x y) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 2 0 7).and ((PureDelta0.pair_mem 1 0 8).and
          (PureDelta0.isPair 2 1 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [D1, D2, C, ψ1, ψ2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hD1M hD2M)
  have hφFunc : ZFSet.IsFunc D1 D2 φ := ⟨ZFSet.sep_subset, fun x hx => by
    have h1P := pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx)
    have hzC := apply_mem_codomain hBij1.1.1 hx
    obtain ⟨y, hy, hyz⟩ := hBij2.2.2 _ hzC
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, _, hzC, h1P, hyz,
      rfl⟩,
      fun y' hy' => ?_⟩
    obtain ⟨_, _, _, y1, hy1, z1, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hzEq : z1 = apply ψ1 x := (isFunction_of_isFunc hBij1.1.1).2 x z1 _ h1' h1P
    rw [hzEq] at h2'
    exact hBij2.1.2 y' hy1 y hy _ hzC h2' hyz⟩
  have hψ2φ : ∀ x ∈ D1, apply ψ2 (apply φ x) = apply ψ1 x := fun x hx => by
    have hP := pair_apply_mem (isFunction_of_isFunc hφFunc) (dom_eq_of_isFunc hφFunc ▸ hx)
    obtain ⟨_, _, _, _, _, z, _, h1', h2', hE⟩ := ZFSet.mem_sep.mp hP
    obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
    rw [hY, apply_eq_of_mem (isFunction_of_isFunc hBij2.1.1) h2',
      apply_eq_of_mem (isFunction_of_isFunc hBij1.1.1) h1']
  have hφBij : IsBijection D1 D2 φ :=
    ⟨⟨hφFunc, fun x1 hx1 x2 hx2 y hy h1' h2' => by
      have hEq : apply ψ1 x1 = apply ψ1 x2 := by
        rw [← hψ2φ x1 hx1, ← hψ2φ x2 hx2, apply_eq_of_mem (isFunction_of_isFunc hφFunc) h1',
          apply_eq_of_mem (isFunction_of_isFunc hφFunc) h2']
      exact hBij1.1.2 x1 hx1 x2 hx2 _ (apply_mem_codomain hBij1.1.1 hx1)
        (pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx1))
        (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx2))⟩,
     ⟨hφFunc, fun y hy => by
      have hzC := apply_mem_codomain hBij2.1.1 hy
      obtain ⟨x, hx, hxz⟩ := hBij1.2.2 _ hzC
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, _, hzC, hxz,
        pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hy), rfl⟩⟩⟩⟩
  refine ⟨rfl, D1, B1a, B1b, rfl, hC1, D2, B2a, B2b, rfl, hC2, φ, hφM, hφBij,
    fun r hr hd => by
      have hrR : r ∈ R1 := hR1 ▸ ZFSet.mem_inter.mpr ⟨hr, hd⟩
      have hrD2 : r ∈ D2 := (ZFSet.mem_inter.mp (hR2 ▸ hrR)).1
      refine ⟨hrD2, hBij2.1.2 (apply φ r) (apply_mem_codomain hφFunc hr) r hrD2 _
        (apply_mem_codomain hBij1.1.1 hr) ?_ ?_⟩
      · rw [← hψ2φ r hr]
        exact pair_apply_mem (isFunction_of_isFunc hBij2.1.1)
          (dom_eq_of_isFunc hBij2.1.1 ▸ apply_mem_codomain hφFunc hr)
      · rw [hFix1 r hrR, ← hFix2 r hrR]
        exact pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hrD2),
    fun r hr hd => (ZFSet.mem_inter.mp (hR1 ▸ (hR2 ▸ ZFSet.mem_inter.mpr ⟨hr, hd⟩))).1,
    fun x hx => by
      have h1E : x ∈ limitOrdsOmega2 M ↔ apply ψ1 x ∈ Ec := ⟨fun h => (hEc1 _).mpr ⟨x, hx, h, rfl⟩,
        fun h => by
          obtain ⟨x', hx', hx'E, hEq⟩ := (hEc1 _).mp h
          have hxx' := hBij1.1.2 x hx x' hx' _ (apply_mem_codomain hBij1.1.1 hx)
            (pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hx))
            (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸
              hx'))
          exact hxx' ▸ hx'E⟩
      have h2E : apply φ x ∈ limitOrdsOmega2 M ↔ apply ψ2 (apply φ x) ∈ Ec :=
        ⟨fun h => (hEc2 _).mpr ⟨apply φ x, apply_mem_codomain hφFunc hx, h, rfl⟩,
         fun h => by
          obtain ⟨y', hy', hy'E, hEq⟩ := (hEc2 _).mp h
          have hyy' := hBij2.1.2 (apply φ x) (apply_mem_codomain hφFunc hx) y' hy' _
            (apply_mem_codomain hBij2.1.1 (apply_mem_codomain hφFunc hx))
            (pair_apply_mem (isFunction_of_isFunc hBij2.1.1)
              (dom_eq_of_isFunc hBij2.1.1 ▸ apply_mem_codomain hφFunc hx))
            (hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸
              hy'))
          exact hyy' ▸ hy'E⟩
      rw [h1E, h2E, hψ2φ x hx],
    fun x hx k hk z hz => by
      rw [hIso1a x hx k hk z hz,
        hIso2a _ (apply_mem_codomain hφFunc hx) k hk _ (apply_mem_codomain hφFunc hz),
        hψ2φ x hx, hψ2φ z hz],
    fun x hx k hk z hz => by
      rw [hIso1b x hx k hk z hz,
        hIso2b _ (apply_mem_codomain hφFunc hx) k hk _ (apply_mem_codomain hφFunc hz),
        hψ2φ x hx, hψ2φ z hz],
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1D, hα2D⟩, α1, hα1D, α2, hα2D,
      ZFSet.pair αc (zfNat 1), hα1 ▸ apply_mem_codomain hBij1.1.1 hα1D,
      hα1 ▸ pair_apply_mem (isFunction_of_isFunc hBij1.1.1) (dom_eq_of_isFunc hBij1.1.1 ▸ hα1D),
      hα2 ▸ pair_apply_mem (isFunction_of_isFunc hBij2.1.1) (dom_eq_of_isFunc hBij2.1.1 ▸ hα2D),
        rfl⟩⟩

/-- Helper: any subset of `ω₂^M` of size `≤ ℵ₁` is strictly bounded below some ordinal in `ω₂^M`. -/
private lemma exists_bound_of_aleph1_subset_aleph2 {U : ZFSet.{u}}
    (hUM : U ∈ M) (hUSub : U ⊆ aleph2In M) (hUInj : HasInjectionIn M U (aleph1In M)) :
    ∃ y ∈ aleph2In M, ∀ x ∈ U, x ∈ y := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  by_cases h0 : U = ∅
  · exact ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero,
      fun x hx => (ZFSet.notMem_empty x (h0 ▸ hx)).elim⟩
  · have hNe : ∃ u0, u0 ∈ U := by
      by_contra h; push Not at h; apply h0; ext x
      simp only [ZFSet.notMem_empty, iff_false]; exact h x
    obtain ⟨u0, hu0⟩ := hNe
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hUM h1M hu0 hUInj
    have hg2 : ZFSet.IsFunc (aleph1In M) (aleph2In M) g :=
      ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hgSurj.1.1 hpr);
        hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hUSub hb⟩, hgSurj.1.2⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have h1Lt2 : aleph1In M ∈ aleph2In M := mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In
    obtain ⟨y, hy2, hyB⟩ := hReg.1.2.2 (aleph1In M) h1Lt2 g hgM hg2
    refine ⟨y, hy2, fun x hx => ?_⟩
    obtain ⟨ξ, hξ, hξx⟩ := hgSurj.2 x hx
    exact (apply_eq_of_mem (isFunction_of_isFunc hg2) hξx) ▸ hyB ξ hξ

/-- Helper for `definable_bucketDHasCode`: inner `PureDelta0` body definability. -/
private lemma definable_bucketDHasCode_body {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
    let CS := cntSubsetsIn M S
    DefinablePred M (fun ρ =>
      (((∀ r ∈ ρ 7, r ∈ ρ 10 ∧ r ∈ d) ∧ (∀ r ∈ ρ 10, r ∈ d → r ∈ ρ 7)) ∧
       ((∀ z ∈ ρ 0, (∃ r ∈ ρ 7, z = ZFSet.pair r (zfNat 0)) ∨
          (∃ ξ ∈ ρ 6, z = ZFSet.pair ξ (zfNat 1))) ∧
        (∀ r ∈ ρ 7, ∃ z ∈ ρ 0, z = ZFSet.pair r (zfNat 0)) ∧
        (∀ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (zfNat 1))) ∧
       ((∀ pr ∈ ρ 1, ∃ x ∈ ρ 10, ∃ z ∈ ρ 0, pr = ZFSet.pair x z) ∧
        (∀ x ∈ ρ 10, ∃ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 ∧
          ∀ z' ∈ ρ 0, ZFSet.pair x z' ∈ ρ 1 → z' = z) ∧
        (∀ x1 ∈ ρ 10, ∀ x2 ∈ ρ 10, ∀ z ∈ ρ 0,
          ZFSet.pair x1 z ∈ ρ 1 → ZFSet.pair x2 z ∈ ρ 1 → x1 = x2) ∧
        (∀ z ∈ ρ 0, ∃ x ∈ ρ 10, ZFSet.pair x z ∈ ρ 1))) ∧
      ((∀ r ∈ ρ 7, ∀ z ∈ ρ 0, z = ZFSet.pair r (zfNat 0) → ZFSet.pair r z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∉ d → ∃ ξ ∈ ρ 6, ∃ z ∈ ρ 0,
          z = ZFSet.pair ξ (zfNat 1) ∧ ZFSet.pair x z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∉ d → ∀ y ∈ ρ 10, y ∉ d → ∀ ξ1 ∈ ρ 6, ∀ ξ2 ∈ ρ 6,
         ∀ z1 ∈ ρ 0, z1 = ZFSet.pair ξ1 (zfNat 1) → ZFSet.pair x z1 ∈ ρ 1 →
         ∀ z2 ∈ ρ 0, z2 = ZFSet.pair ξ2 (zfNat 1) → ZFSet.pair y z2 ∈ ρ 1 →
           (x ∈ y → ξ1 ∈ ξ2) ∧ (ξ1 ∈ ξ2 → x ∈ y)) ∧
       (∃ z ∈ ρ 0, z = ZFSet.pair (ρ 2) (zfNat 1) ∧ ZFSet.pair (ρ 12) z ∈ ρ 1) ∧
       ((∀ z ∈ ρ 3, ∃ x ∈ ρ 10, x ∈ limitOrdsOmega2 M ∧ ZFSet.pair x z ∈ ρ 1) ∧
        (∀ x ∈ ρ 10, x ∈ limitOrdsOmega2 M → ∀ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 → z ∈ ρ 3))) ∧
      (((∀ pr ∈ ρ 5, ∃ p1 ∈ dom (ρ 5), ∃ V ∈ CS, (∀ w ∈ V, w ∈ ρ 0) ∧ pr = ZFSet.pair p1 V ∧
           ∃ a ∈ ρ 0, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
        (∀ a ∈ ρ 0, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom (ρ 5), p1 = ZFSet.pair a k ∧
           ∃ V ∈ ran (ρ 5), ZFSet.pair p1 V ∈ ρ 5 ∧
           ∀ V' ∈ ran (ρ 5), ZFSet.pair p1 V' ∈ ρ 5 → V' = V)) ∧
       (∀ x ∈ ρ 10, ∀ a ∈ ρ 0, ZFSet.pair x a ∈ ρ 1 → ∀ k ∈ ZFSet.omega,
         ∀ p1 ∈ dom (ρ 9), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 9), ZFSet.pair p1 U ∈ ρ 9 →
         ∀ p2 ∈ dom (ρ 5), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 5), ZFSet.pair p2 V ∈ ρ 5 →
         ∀ z ∈ ρ 10, ∀ w ∈ ρ 0, ZFSet.pair z w ∈ ρ 1 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) ∧
      (((∀ pr ∈ ρ 4, ∃ p1 ∈ dom (ρ 4), ∃ V ∈ CS, (∀ w ∈ V, w ∈ ρ 0) ∧ pr = ZFSet.pair p1 V ∧
           ∃ a ∈ ρ 0, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
        (∀ a ∈ ρ 0, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom (ρ 4), p1 = ZFSet.pair a k ∧
           ∃ V ∈ ran (ρ 4), ZFSet.pair p1 V ∈ ρ 4 ∧
           ∀ V' ∈ ran (ρ 4), ZFSet.pair p1 V' ∈ ρ 4 → V' = V)) ∧
       (∀ x ∈ ρ 10, ∀ a ∈ ρ 0, ZFSet.pair x a ∈ ρ 1 → ∀ k ∈ ZFSet.omega,
         ∀ p1 ∈ dom (ρ 8), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 8), ZFSet.pair p1 U ∈ ρ 8 →
         ∀ p2 ∈ dom (ρ 4), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 4), ZFSet.pair p2 V ∈ ρ 4 →
         ∀ z ∈ ρ 10, ∀ w ∈ ρ 0, ZFSet.pair z w ∈ ρ 1 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U)))) := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  have hCSM : cntSubsetsIn M S ∈ M := cntSubsetsIn_mem hSM
  have hP1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ r ∈ ρ 7, r ∈ ρ 10 ∧ r ∈ ρ 15) ∧ (∀ r ∈ ρ 10, r ∈ ρ 15 → r ∈ ρ 7)) ∧
      ((∀ z ∈ ρ 0, (∃ r ∈ ρ 7, z = ZFSet.pair r (ρ 17)) ∨ (∃ ξ ∈ ρ 6, z = ZFSet.pair ξ (ρ 18))) ∧
       (∀ r ∈ ρ 7, ∃ z ∈ ρ 0, z = ZFSet.pair r (ρ 17)) ∧
       (∀ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (ρ 18))) ∧
      ((∀ pr ∈ ρ 1, ∃ x ∈ ρ 10, ∃ z ∈ ρ 0, pr = ZFSet.pair x z) ∧
       (∀ x ∈ ρ 10, ∃ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 ∧ ∀ z' ∈ ρ 0, ZFSet.pair x z' ∈ ρ 1 → z' = z) ∧
       (∀ x1 ∈ ρ 10, ∀ x2 ∈ ρ 10, ∀ z ∈ ρ 0,
         ZFSet.pair x1 z ∈ ρ 1 → ZFSet.pair x2 z ∈ ρ 1 → x1 = x2) ∧
       (∀ z ∈ ρ 0, ∃ x ∈ ρ 10, ZFSet.pair x z ∈ ρ 1))) :=
    (((PureDelta0.ball 7 ((PureDelta0.mem 0 11).and (PureDelta0.mem 0 16))).and
      (PureDelta0.ball 10 ((PureDelta0.mem 0 16).imp (PureDelta0.mem 0 8)))).and
    (((PureDelta0.ball 0 ((PureDelta0.bex 8 (PureDelta0.isPair 0 19 1)).or
        (PureDelta0.bex 7 (PureDelta0.isPair 0 20 1)))).and
      ((PureDelta0.ball 7 (PureDelta0.bex 1 (PureDelta0.isPair 1 19 0))).and
       (PureDelta0.ball 6 (PureDelta0.bex 1 (PureDelta0.isPair 1 20 0))))).and
    ((PureDelta0.ball 1 (PureDelta0.bex 11 (PureDelta0.bex 2 (PureDelta0.isPair 1 0 2)))).and
    ((PureDelta0.ball 10 (PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
      (PureDelta0.ball 2 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))).and
    ((PureDelta0.ball 10 (PureDelta0.ball 11 (PureDelta0.ball 2
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1)))))).and
    (PureDelta0.ball 0 (PureDelta0.bex 11 (PureDelta0.pair_mem 0 1 3))))))))
  have hP2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ r ∈ ρ 7, ∀ z ∈ ρ 0, z = ZFSet.pair r (ρ 17) → ZFSet.pair r z ∈ ρ 1) ∧
      (∀ x ∈ ρ 10, x ∉ ρ 15 → ∃ ξ ∈ ρ 6, ∃ z ∈ ρ 0, z = ZFSet.pair ξ (ρ 18) ∧
        ZFSet.pair x z ∈ ρ 1) ∧
      (∀ x ∈ ρ 10, x ∉ ρ 15 → ∀ y ∈ ρ 10, y ∉ ρ 15 → ∀ ξ1 ∈ ρ 6, ∀ ξ2 ∈ ρ 6,
        ∀ z1 ∈ ρ 0, z1 = ZFSet.pair ξ1 (ρ 18) → ZFSet.pair x z1 ∈ ρ 1 →
        ∀ z2 ∈ ρ 0, z2 = ZFSet.pair ξ2 (ρ 18) → ZFSet.pair y z2 ∈ ρ 1 →
          (x ∈ y → ξ1 ∈ ξ2) ∧ (ξ1 ∈ ξ2 → x ∈ y)) ∧
      (∃ z ∈ ρ 0, z = ZFSet.pair (ρ 2) (ρ 18) ∧ ZFSet.pair (ρ 12) z ∈ ρ 1) ∧
      ((∀ z ∈ ρ 3, ∃ x ∈ ρ 10, x ∈ ρ 19 ∧ ZFSet.pair x z ∈ ρ 1) ∧
       (∀ x ∈ ρ 10, x ∈ ρ 19 → ∀ z ∈ ρ 0, ZFSet.pair x z ∈ ρ 1 → z ∈ ρ 3))) :=
    ((PureDelta0.ball 7 (PureDelta0.ball 1 ((PureDelta0.isPair 1 19 0).imp
      (PureDelta0.pair_mem 1 0 3)))).and
    ((PureDelta0.ball 10 ((PureDelta0.mem 0 16).not.imp
      (PureDelta0.bex 7 (PureDelta0.bex 2 ((PureDelta0.isPair 1 21 0).and
        (PureDelta0.pair_mem 2 0 4)))))).and
    ((PureDelta0.ball 10 ((PureDelta0.mem 0 16).not.imp
      (PureDelta0.ball 11 ((PureDelta0.mem 0 17).not.imp
        (PureDelta0.ball 8 (PureDelta0.ball 9
          (PureDelta0.ball 4 ((PureDelta0.isPair 2 23 0).imp ((PureDelta0.pair_mem 4 0 6).imp
            (PureDelta0.ball 5 ((PureDelta0.isPair 2 24 0).imp ((PureDelta0.pair_mem 4 0 7).imp
              (((PureDelta0.mem 5 4).imp (PureDelta0.mem 3 2)).and
               ((PureDelta0.mem 3 2).imp (PureDelta0.mem 5 4))))))))))))))).and
    ((PureDelta0.bex 0 ((PureDelta0.isPair 3 19 0).and (PureDelta0.pair_mem 13 0 2))).and
    ((PureDelta0.ball 3 (PureDelta0.bex 11 ((PureDelta0.mem 0 21).and
      (PureDelta0.pair_mem 0 1 3)))).and
     (PureDelta0.ball 10 ((PureDelta0.mem 0 20).imp
       (PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 5))))))))))
  have hP3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ pr ∈ ρ 0, ∃ p1 ∈ dom (ρ 0), ∃ V ∈ ρ 6, (∀ w ∈ V, w ∈ ρ 2) ∧ pr = ZFSet.pair p1 V ∧
          ∃ a ∈ ρ 2, ∃ k ∈ ρ 5, p1 = ZFSet.pair a k) ∧
       (∀ a ∈ ρ 2, ∀ k ∈ ρ 5, ∃ p1 ∈ dom (ρ 0), p1 = ZFSet.pair a k ∧
          ∃ V ∈ ran (ρ 0), ZFSet.pair p1 V ∈ ρ 0 ∧
          ∀ V' ∈ ran (ρ 0), ZFSet.pair p1 V' ∈ ρ 0 → V' = V)) ∧
      (∀ x ∈ ρ 4, ∀ a ∈ ρ 2, ZFSet.pair x a ∈ ρ 3 → ∀ k ∈ ρ 5,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair x k → ∀ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 0), p2 = ZFSet.pair a k → ∀ V ∈ ran (ρ 0), ZFSet.pair p2 V ∈ ρ 0 →
        ∀ z ∈ ρ 4, ∀ w ∈ ρ 2, ZFSet.pair z w ∈ ρ 3 → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) :=
    ((PureDelta0.ball 0 (PureDelta0.bex_dom 1 (PureDelta0.bex 8
        ((PureDelta0.ball 0 (PureDelta0.mem 0 6)).and ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 3)))))))).and
      (PureDelta0.ball 2 (PureDelta0.ball 6 (PureDelta0.bex_dom 2 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))))))).and
    (PureDelta0.ball 4 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.ball 7 (PureDelta0.ball_dom 4 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
            (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 11 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 12).imp
                (((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 2)).and
                 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 1 4))))))))))))))))))
  have hD12 := (((((((hP1.and hP2).toDefinablePred (M := M)).reindex
    (fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 11 | 6 => 12 | 7 => 13
         | 8 => 14 | 9 => 15 | 10 => 16 | 11 => 17 | 12 => 18 | 13 => 19 | 14 => 20
         | 15 => 0 | 16 => 1 | 17 => 2 | 18 => 3 | 19 => 4 | 20 => 5 | n => n)).spec
    hdM).spec hW).spec h0M).spec h1NatM).spec hEM
  have hD12' := hD12.spec hCSM
  have hD3a := (((hP3.toDefinablePred (M := M)).reindex
    (fun | 0 => 7 | 1 => 11 | 2 => 2 | 3 => 3 | 4 => 12 | 5 => 0 | 6 => 1 | n => n)).spec
    hW).spec hCSM
  have hD3b := (((hP3.toDefinablePred (M := M)).reindex
    (fun | 0 => 6 | 1 => 10 | 2 => 2 | 3 => 3 | 4 => 12 | 5 => 0 | 6 => 1 | n => n)).spec
    hW).spec hCSM
  dsimp only
  exact (hD12'.and (hD3a.and hD3b)).of_iff fun _ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc, S]

/-- Helper for `definable_bucketDHasCode`: equivalence between expanded `PureDelta0` function
transport clause and `IsFunc` + `apply`-transport. -/
private lemma bucketDHasCode_func_iff {S D B C ψ Bc : ZFSet.{u}}
    (hSM : S ∈ M) (hCM' : C ∈ M) (hCSubS : C ⊆ S) (hCCnt : IsCountableIn M C)
    (hBFunc : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B)
    (hBij : IsBijection D C ψ) :
    let CS := cntSubsetsIn M S
    (((∀ pr ∈ Bc, ∃ p1 ∈ dom Bc, ∃ V ∈ CS, (∀ w ∈ V, w ∈ C) ∧ pr = ZFSet.pair p1 V ∧
          ∃ a ∈ C, ∃ k ∈ ZFSet.omega, p1 = ZFSet.pair a k) ∧
       (∀ a ∈ C, ∀ k ∈ ZFSet.omega, ∃ p1 ∈ dom Bc, p1 = ZFSet.pair a k ∧
          ∃ V ∈ ran Bc, ZFSet.pair p1 V ∈ Bc ∧
          ∀ V' ∈ ran Bc, ZFSet.pair p1 V' ∈ Bc → V' = V)) ∧
      (∀ x ∈ D, ∀ a ∈ C, ZFSet.pair x a ∈ ψ → ∀ k ∈ ZFSet.omega,
        ∀ p1 ∈ dom B, p1 = ZFSet.pair x k → ∀ U ∈ ran B, ZFSet.pair p1 U ∈ B →
        ∀ p2 ∈ dom Bc, p2 = ZFSet.pair a k → ∀ V ∈ ran Bc, ZFSet.pair p2 V ∈ Bc →
        ∀ z ∈ D, ∀ w ∈ C, ZFSet.pair z w ∈ ψ → (z ∈ U → w ∈ V) ∧ (w ∈ V → z ∈ U))) ↔
     (ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc ∧
      ∀ x ∈ D, ∀ k ∈ ZFSet.omega, ∀ z ∈ D,
        z ∈ apply B (ZFSet.pair x k) ↔ apply ψ z ∈ apply Bc (ZFSet.pair (apply ψ x) k)) := by
  constructor
  · rintro ⟨⟨hSub, hTot⟩, hIso⟩
    have hBcF : ZFSet.IsFunc (ZFSet.prod C ZFSet.omega) (TransitiveModel.powersetIn M C) Bc :=
      ⟨fun pr hpr => by
        obtain ⟨p1, _, V, hVCS, hVSub, rfl, a, ha, k, hk, rfl⟩ := hSub pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩,
          (TransitiveModel.mem_powersetIn hCM').mpr ⟨((mem_cntSubsetsIn hSM).mp hVCS).1, hVSub⟩⟩,
       fun p1 hp1 => by
        obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
        obtain ⟨_, _, hEq, V, _, hV, hU⟩ := hTot a ha k hk
        rw [hEq] at hV hU
        exact ⟨V, hV, fun V' hV' => hU V' (mem_ran.mpr ⟨_, hV'⟩) hV'⟩⟩
    refine ⟨hBcF, fun x hx k hk z hz => ?_⟩
    have hxa := pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
    have hzw := pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hz)
    have h1 := pair_apply_mem (isFunction_of_isFunc hBFunc)
      (dom_eq_of_isFunc hBFunc ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
    have h2 := pair_apply_mem (isFunction_of_isFunc hBcF)
      (dom_eq_of_isFunc hBcF ▸ ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hBij.1.1 hx, hk⟩)
    have h := hIso x hx _ (apply_mem_codomain hBij.1.1 hx) hxa k hk
      _ (mem_dom.mpr ⟨_, h1⟩) rfl _ (mem_ran.mpr ⟨_, h1⟩) h1
      _ (mem_dom.mpr ⟨_, h2⟩) rfl _ (mem_ran.mpr ⟨_, h2⟩) h2
      z hz _ (apply_mem_codomain hBij.1.1 hz) hzw
    exact ⟨h.1, h.2⟩
  · rintro ⟨hBcF, hIso⟩
    refine ⟨⟨fun pr hpr => ?_, fun a ha k hk => ?_⟩,
      fun x hx a _ hxa k hk p1 _ hp1 U _ hU p2 _ hp2 V _ hV z hz w _ hzw => ?_⟩
    · obtain ⟨p1, hp1, V, hV, rfl⟩ := ZFSet.mem_prod.mp (hBcF.1 hpr)
      obtain ⟨a, ha, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨hVM, hVSub⟩ := (TransitiveModel.mem_powersetIn hCM').mp hV
      exact ⟨ZFSet.pair a k, mem_dom.mpr ⟨V, hpr⟩, V,
        (mem_cntSubsetsIn hSM).mpr ⟨hVM, fun w hw => hCSubS (hVSub hw),
          isCountableIn_of_subset hVM hCM' hVSub hCCnt⟩,
        hVSub, rfl, a, ha, k, hk, rfl⟩
    · have hP := pair_apply_mem (isFunction_of_isFunc hBcF)
        (dom_eq_of_isFunc hBcF ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
      exact ⟨ZFSet.pair a k, mem_dom.mpr ⟨_, hP⟩, rfl, _, mem_ran.mpr ⟨_, hP⟩, hP,
        fun V' _ hV' => (isFunction_of_isFunc hBcF).2 _ V' _ hV' hP⟩
    · rw [hp1] at hU; rw [hp2] at hV
      rw [← apply_eq_of_mem (isFunction_of_isFunc hBFunc) hU,
        ← apply_eq_of_mem (isFunction_of_isFunc hBcF) hV,
        ← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxa,
        ← apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hzw]
      exact ⟨(hIso x hx k hk z hz).mp, (hIso x hx k hk z hz).mpr⟩

/-- Helper for `definable_bucketDHasCode`: definability of nested 7-tuple equality. -/
private lemma definable_codeTuple :
    DefinablePred M (fun ρ =>
      ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 3) (ZFSet.pair (ρ 4)
        (ZFSet.pair (ρ 5) (ZFSet.pair (ρ 6) (ρ 7))))))) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    (((Delta0Pred.isPair hT hNe 11 12 0).and
    ((Delta0Pred.isPair hT hNe 10 0 1).and
    ((Delta0Pred.isPair hT hNe 9 1 2).and
    ((Delta0Pred.isPair hT hNe 8 2 3).and
    ((Delta0Pred.isPair hT hNe 7 3 4).and
     (Delta0Pred.isPair hT hNe 6 4 5)))))).toDefinable)))))).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨a, _, b, _, c', _, d', _, e, _, h1, h2, h3, h4, h5, h6⟩
      rw [h6, h5, h4, h3, h2, h1]
    · intro h
      have h1M' := TransitiveModel.pair_mem (hρ 6) (hρ 7)
      have h2M' := TransitiveModel.pair_mem (hρ 5) h1M'
      have h3M' := TransitiveModel.pair_mem (hρ 4) h2M'
      have h4M' := TransitiveModel.pair_mem (hρ 3) h3M'
      have h5M' := TransitiveModel.pair_mem (hρ 2) h4M'
      exact ⟨_, h5M', _, h4M', _, h3M', _, h2M', _, h1M', rfl, rfl, rfl, rfl, rfl, h⟩

/-- Definability of `BucketDHasCode M d p α n c` for fixed `d ∈ ω₂^M`. -/
private lemma definable_bucketDHasCode {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    DefinablePred M (fun ρ => BucketDHasCode M d (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have h0M : zfNat.{u} 0 ∈ M := hT hW (zfNat_mem_omega 0)
  have h1NatM : zfNat.{u} 1 ∈ M := hT hW (zfNat_mem_omega 1)
  have h2NatM : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  have hEM : limitOrdsOmega2 M ∈ M := limitOrdsOmega2_mem
  have hCdM : cntSubsetsIn M d ∈ M := cntSubsetsIn_mem hdM
  let S := ZFSet.prod (d ∪ aleph1In M) (zfNat.{u} 2)
  have hSM : S ∈ M := TransitiveModel.prod_mem (TransitiveModel.union_mem hdM h1M) h2NatM
  let CS := cntSubsetsIn M S
  have hCSM : CS ∈ M := cntSubsetsIn_mem hSM
  let CA := cntSubsetsIn M (ZFSet.prod (ZFSet.prod S ZFSet.omega) CS)
  have hCAM : CA ∈ M :=
    cntSubsetsIn_mem (TransitiveModel.prod_mem (TransitiveModel.prod_mem hSM hW) hCSM)
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) hEM
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hCodeTuple := definable_codeTuple (M := M)
  have hBodyDef := definable_bucketDHasCode_body hd2
  have hCore := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCdM
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hCAM
        (DefinablePred.bex_const hT hCAM (DefinablePred.bex_const hT hCSM
          (DefinablePred.bex_const hT h1M
            ((hTriple.reindex (fun | 0 => 9 | 1 => 8 | 2 => 7 | 3 => 6 | n => n)).and
            ((hL0.reindex (fun | 0 => 8 | 1 => 7 | n => n)).and
            ((hLE.reindex (fun | 0 => 8 | 1 => 6 | n => n)).and
            (((PureDelta0.mem 10 8).toDefinablePred (M := M)).and
            ((Delta0Pred.mem_const hdM 10).not.toDefinable.and
            ((Delta0Pred.mem_const hW 11).toDefinable.and
            ((hCodeTuple.reindex
              (fun | 0 => 12 | 1 => 5 | 2 => 4 | 3 => 3 | 4 => 2
                   | 5 => 1 | 6 => 0 | 7 => 11 | n => n)).and
            (DefinablePred.ex (DefinablePred.ex hBodyDef)))))))))))))))))
  refine hCore.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, BucketDHasCode]
  have hFuncIff := fun {D B C ψ Bc} hCM' hCSubS hCCnt hBFunc hBij =>
    bucketDHasCode_func_iff (S := S) (D := D) (B := B) (C := C) (ψ := ψ) (Bc := Bc)
      hSM hCM' hCSubS hCCnt hBFunc hBij
  constructor
  · rintro ⟨D, hD, B1, hB1, B2, hB2, R, hR, θ, hθ, B1c, hB1c, B2c, hB2c, Ec, hEc, αc, hαc,
      hpEq, hL1, hL2, hαD, hαNd, hnW, hcEq, ψ, hψM, C, hCM', h1, h2, h3a, h3b⟩
    have hCond : IsBucketDCond M D B1 B2 := ⟨hD, hT hBM hB1, hT hBM hB2, hL1, hL2⟩
    have hREq : R = D ∩ d := by
      ext r; rw [ZFSet.mem_inter]; exact ⟨h1.1.1 r, fun ⟨h1', h2'⟩ => h1.1.2 r h1' h2'⟩
    have hCEq : C = ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1} := by
      ext z; rw [ZFSet.mem_union]; constructor
      · intro hz
        rcases h1.2.1.1 z hz with ⟨r, hr, rfl⟩ | ⟨ξ, hξ, rfl⟩
        · exact Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)
        · exact Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)
      · rintro (h | h)
        · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
          rw [ZFSet.mem_singleton.mp hb]
          obtain ⟨z', hz', hE⟩ := h1.2.1.2.1 r hr; exact hE ▸ hz'
        · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
          rw [ZFSet.mem_singleton.mp hb]
          obtain ⟨z', hz', hE⟩ := h1.2.1.2.2 ξ hξ; exact hE ▸ hz'
    have hBij : IsBijection D C ψ := by
      have hF : ZFSet.IsFunc D C ψ := ⟨fun pr hpr => by
        obtain ⟨x, hx, z, hz, rfl⟩ := h1.2.2.1 pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩,
        fun x hx => let ⟨z, _, hxz, hU⟩ := h1.2.2.2.1 x hx; ⟨z, hxz, fun z' hz' =>
          hU z' (let ⟨_, _, w, hw, hE⟩ := h1.2.2.1 _ hz'; (ZFSet.pair_inj.mp hE).2 ▸ hw) hz'⟩⟩
      exact ⟨⟨hF, h1.2.2.2.2.1⟩, ⟨hF, h1.2.2.2.2.2⟩⟩
    have hCSubS : C ⊆ S := fun z hz => by
      rcases h1.2.1.1 z hz with ⟨r, hr, rfl⟩ | ⟨ξ, hξ, rfl⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl
        (((mem_cntSubsetsIn hdM).mp hR).2.1 hr)),
          (zfNat_mem_zfNat_iff 0 2).mpr (by omega)⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
          (isOrdinal_aleph1In.isTransitive.mem_trans hξ hθ)),
          (zfNat_mem_zfNat_iff 1 2).mpr (by omega)⟩
    have hCCnt : IsCountableIn M C :=
      isCountableIn_of_hasSurjectionIn hCM' ((mem_cntSubsetsIn h2M).mp hD).1 ⟨ψ, hψM, hBij.2⟩
        ((mem_cntSubsetsIn h2M).mp hD).2.2
    obtain ⟨hB1cF, hB1cIso⟩ := (hFuncIff hCM' hCSubS hCCnt hL1.1 hBij).mp h3a
    obtain ⟨hB2cF, hB2cIso⟩ := (hFuncIff hCM' hCSubS hCCnt hL2.1 hBij).mp h3b
    have hcIn : ρ 3 ∈ bucketDCodeSpace M d := hcEq ▸ ZFSet.pair_mem_prod.mpr ⟨hR,
      ZFSet.pair_mem_prod.mpr ⟨hθ, ZFSet.pair_mem_prod.mpr ⟨hB1c,
        ZFSet.pair_mem_prod.mpr ⟨hB2c, ZFSet.pair_mem_prod.mpr ⟨hEc,
          ZFSet.pair_mem_prod.mpr ⟨hαc, hnW⟩⟩⟩⟩⟩⟩
    refine ⟨D, B1, B2, hpEq, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, hcEq, hcIn, hREq,
      ψ, hψM, hCEq ▸ hBij, ?_, ?_, ?_, ?_, ?_, hCEq ▸ hB1cF, hB1cIso, hCEq ▸ hB2cF, hB2cIso⟩
    · intro r hr
      have hzC : ZFSet.pair r (zfNat 0) ∈ C :=
        hCEq ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr,
          ZFSet.mem_singleton.mpr rfl⟩))
      exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) (h2.1 r hr _ hzC rfl)
    · intro x hx hxd
      obtain ⟨ξ, hξ, z, _, rfl, hxz⟩ := h2.2.1 x hx hxd
      exact ⟨ξ, hξ, apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz⟩
    · intro x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 h1' h2'
      have hP1 : ZFSet.pair x (ZFSet.pair ξ1 (zfNat 1)) ∈ ψ := h1' ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)
      have hP2 : ZFSet.pair y (ZFSet.pair ξ2 (zfNat 1)) ∈ ψ := h2' ▸
        pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hy)
      have h := h2.2.2.1 x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2
        _ (h1' ▸ apply_mem_codomain hBij.1.1 hx) rfl hP1
        _ (h2' ▸ apply_mem_codomain hBij.1.1 hy) rfl hP2
      exact ⟨h.1, h.2⟩
    · obtain ⟨z, _, rfl, hαz⟩ := h2.2.2.2.1
      exact apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hαz
    · intro z; constructor
      · intro hz
        obtain ⟨x, hx, hxE, hxz⟩ := h2.2.2.2.2.1 z hz
        exact ⟨x, hx, hxE, (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz).symm⟩
      · rintro ⟨x, hx, hxE, rfl⟩
        exact h2.2.2.2.2.2 x hx hxE _ (apply_mem_codomain hBij.1.1 hx)
          (pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx))
  · rintro ⟨D, B1, B2, hpEq, hCond, hαD, hαNd, hnW, R, θ, B1c, B2c, Ec, αc, hcEq, hcIn, hREq,
      ψ, hψM, hBij, hFix, hTail, hOrd, hα, hEc, hB1cF, hB1cIso, hB2cF, hB2cIso⟩
    rw [hcEq] at hcIn
    have hR := (ZFSet.pair_mem_prod.mp hcIn).1
    have hRest1 := (ZFSet.pair_mem_prod.mp hcIn).2
    have hθ := (ZFSet.pair_mem_prod.mp hRest1).1
    have hRest2 := (ZFSet.pair_mem_prod.mp hRest1).2
    have hB1c := (ZFSet.pair_mem_prod.mp hRest2).1
    have hRest3 := (ZFSet.pair_mem_prod.mp hRest2).2
    have hB2c := (ZFSet.pair_mem_prod.mp hRest3).1
    have hRest4 := (ZFSet.pair_mem_prod.mp hRest3).2
    have hEcIn := (ZFSet.pair_mem_prod.mp hRest4).1
    have hαc := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hRest4).2).1
    let C := ZFSet.prod R {zfNat.{u} 0} ∪ ZFSet.prod θ {zfNat.{u} 1}
    have hCM' : C ∈ M := TransitiveModel.union_mem
      (TransitiveModel.prod_mem ((mem_cntSubsetsIn hdM).mp hR).1
        (TransitiveModel.singleton_mem h0M))
      (TransitiveModel.prod_mem (hT h1M hθ) (TransitiveModel.singleton_mem h1NatM))
    have hCSubS : C ⊆ S := fun z hz => by
      rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
        rw [ZFSet.mem_singleton.mp hb]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl
          (((mem_cntSubsetsIn hdM).mp hR).2.1 hr)),
          (zfNat_mem_zfNat_iff 0 2).mpr (by omega)⟩
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
        rw [ZFSet.mem_singleton.mp hb]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr
          (isOrdinal_aleph1In.isTransitive.mem_trans hξ hθ)),
          (zfNat_mem_zfNat_iff 1 2).mpr (by omega)⟩
    have hCCnt : IsCountableIn M C :=
      isCountableIn_of_hasSurjectionIn hCM' ((mem_cntSubsetsIn h2M).mp hCond.1).1 ⟨ψ, hψM, hBij.2⟩
        ((mem_cntSubsetsIn h2M).mp hCond.1).2.2
    refine ⟨D, hCond.1, B1, mem_bucketDBaseSpace_of_isLeftSepBase hCond.1 hCond.2.1 hCond.2.2.2.1,
      B2, mem_bucketDBaseSpace_of_isLeftSepBase hCond.1 hCond.2.2.1 hCond.2.2.2.2,
      R, hR, θ, hθ, B1c, hB1c, B2c, hB2c, Ec, hEcIn, αc, hαc,
      hpEq, hCond.2.2.2.1, hCond.2.2.2.2, hαD, hαNd, hnW, hcEq, ψ, hψM, C, hCM', ?_, ?_,
      (hFuncIff hCM' hCSubS hCCnt hCond.2.2.2.1.1 hBij).mpr ⟨hB1cF, hB1cIso⟩,
      (hFuncIff hCM' hCSubS hCCnt hCond.2.2.2.2.1 hBij).mpr ⟨hB2cF, hB2cIso⟩⟩
    · refine ⟨⟨fun r hr => ZFSet.mem_inter.mp (hREq ▸ hr),
          fun r hrD hrd => hREq.symm ▸ ZFSet.mem_inter.mpr ⟨hrD, hrd⟩⟩,
        ⟨fun z hz => by
          rcases ZFSet.mem_union.mp hz with h | h
          · obtain ⟨r, hr, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
            exact Or.inl ⟨r, hr, by rw [ZFSet.mem_singleton.mp hb]⟩
          · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
            exact Or.inr ⟨ξ, hξ, by rw [ZFSet.mem_singleton.mp hb]⟩,
         fun r hr => ⟨ZFSet.pair r (zfNat 0),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩)),
            rfl⟩,
         fun ξ hξ => ⟨ZFSet.pair ξ (zfNat 1),
          ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩)),
            rfl⟩⟩,
        ⟨fun pr hpr => ZFSet.mem_prod.mp (hBij.1.1.1 hpr),
         fun x hx => let ⟨z, hxz, hU⟩ := hBij.1.1.2 x hx;
          ⟨z, (ZFSet.pair_mem_prod.mp (hBij.1.1.1 hxz)).2, hxz, fun z' _ hz' => hU z' hz'⟩,
         hBij.1.2, hBij.2.2⟩⟩
    · refine ⟨fun r hr z _ hEq => by
        rw [hEq, ← hFix r hr]
        exact pair_apply_mem (isFunction_of_isFunc hBij.1.1)
          (dom_eq_of_isFunc hBij.1.1 ▸ (ZFSet.mem_inter.mp (hREq ▸ hr)).1),
        fun x hx hxd => by
          obtain ⟨ξ, hξ, hEq⟩ := hTail x hx hxd
          exact ⟨ξ, hξ, ZFSet.pair ξ (zfNat 1), hEq ▸ apply_mem_codomain hBij.1.1 hx, rfl,
            hEq ▸ pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)⟩,
        fun x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 z1 _ h1' hP1 z2 _ h2' hP2 => by
          have hE1 := (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hP1).trans h1'
          have hE2 := (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hP2).trans h2'
          have h := hOrd x hx hxd y hy hyd ξ1 hξ1 ξ2 hξ2 hE1 hE2
          exact ⟨h.mp, h.mpr⟩,
        ⟨ZFSet.pair αc (zfNat 1), hα ▸ apply_mem_codomain hBij.1.1 hαD, rfl,
          hα ▸ pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hαD)⟩,
        ⟨fun z hz => by
          obtain ⟨x, hx, hxE, rfl⟩ := (hEc z).mp hz
          exact ⟨x, hx, hxE,
            pair_apply_mem (isFunction_of_isFunc hBij.1.1) (dom_eq_of_isFunc hBij.1.1 ▸ hx)⟩,
         fun x hx hxE z _ hxz => (hEc z).mpr ⟨x, hx, hxE,
          (apply_eq_of_mem (isFunction_of_isFunc hBij.1.1) hxz).symm⟩⟩⟩

/-- Helper for `exists_bucketD_reps_bound`: union of `≤ ℵ₁`-many countable subsets of `ω₂^M`
injects into `ω₁^M`. -/
private lemma hasInjectionIn_sUnion_cnt_of_reps {RepsIdx F : ZFSet.{u}}
    (hRepsM : RepsIdx ∈ M) (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc RepsIdx (cntSubsetsIn M (aleph2In M)) F)
    (hRepsInj1 : HasInjectionIn M RepsIdx (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have h1ProdW : HasInjectionIn M (ZFSet.prod (aleph1In M) ZFSet.omega) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h1M hW) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨ι, hιM, hιInj⟩ := hRepsInj1
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn h2M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_empty⟩
  let F1 := ZFSet.sep (fun pr =>
      (∃ ξ ∈ RepsIdx, ∃ ζ ∈ aleph1In M, ZFSet.pair ξ ζ ∈ ι ∧
        ∃ D ∈ cntSubsetsIn M (aleph2In M), ZFSet.pair ξ D ∈ F ∧ pr = ZFSet.pair ζ D) ∨
      (∃ ζ ∈ aleph1In M, (∀ ξ ∈ RepsIdx, ZFSet.pair ξ ζ ∉ ι) ∧ pr = ZFSet.pair ζ ∅))
    (ZFSet.prod (aleph1In M) (cntSubsetsIn M (aleph2In M)))
  have hF1M : F1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ ξ ∈ ρ 1, ∃ ζ ∈ ρ 2, ZFSet.pair ξ ζ ∈ ρ 3 ∧
          ∃ D ∈ ρ 4, ZFSet.pair ξ D ∈ ρ 5 ∧ ρ 0 = ZFSet.pair ζ D) ∨
        (∃ ζ ∈ ρ 2, (∀ ξ ∈ ρ 1, ZFSet.pair ξ ζ ∉ ρ 3) ∧ ρ 0 = ZFSet.pair ζ (ρ 6))) :=
      (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))).or
      (PureDelta0.bex 2 ((PureDelta0.ball 2 (PureDelta0.pair_mem 0 1 5).not).and
        (PureDelta0.isPair 0 7 1)))
    have hD1 := hRaw.toDefinable1 (M := M)
      [RepsIdx, aleph1In M, ι, cntSubsetsIn M (aleph2In M), F, (∅ : ZFSet.{u})]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hRepsM
        · exact h1M
        · exact hιM
        · exact hCM
        · exact hFM
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hCM)
  have hF1Func : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (aleph2In M)) F1 :=
    ⟨ZFSet.sep_subset, fun ζ hζ => by
      by_cases hHit : ∃ ξ ∈ RepsIdx, ZFSet.pair ξ ζ ∈ ι
      · obtain ⟨ξ, hξR, hξι⟩ := hHit
        have hP := pair_apply_mem (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc ▸ hξR)
        have hDC := apply_mem_codomain hFFunc hξR
        refine ⟨apply F ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hDC⟩,
          Or.inl ⟨ξ, hξR, ζ, hζ, hξι, _, hDC, hP, rfl⟩⟩, fun D' hD' => ?_⟩
        obtain ⟨_, ⟨ξ', hξ', _, _, hξ'ι, _, _, hP', hE⟩ | ⟨_, _, hNo, hE⟩⟩ := ZFSet.mem_sep.mp hD'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
          have hξEq := hιInj.2 ξ' hξ' ξ hξR ζ hζ hξ'ι hξι
          exact (isFunction_of_isFunc hFFunc).2 ξ D' _ (hξEq ▸ hP') hP
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hNo ξ hξR hξι).elim
      · push Not at hHit
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, h0Cnt⟩,
          Or.inr ⟨ζ, hζ, hHit, rfl⟩⟩, fun D' hD' => ?_⟩
        obtain ⟨_, ⟨ξ', hξ', _, _, hξ'ι, _, _, _, hE⟩ | ⟨_, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hD'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (hHit ξ' hξ' hξ'ι).elim
        · exact (ZFSet.pair_inj.mp hE).2⟩
  have hU0Eq : ZFSet.sUnion (ran F) = ZFSet.sUnion (ran F1) := by
    ext z; simp only [ZFSet.mem_sUnion, mem_ran]; constructor
    · rintro ⟨D, ⟨ξ, hξD⟩, hzD⟩
      have hξR := (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).1
      have hDC := (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).2
      have hζ1 := apply_mem_codomain hιInj.1 hξR
      have hιP := pair_apply_mem (isFunction_of_isFunc hιInj.1) (dom_eq_of_isFunc hιInj.1 ▸ hξR)
      exact ⟨D, ⟨apply ι ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ1, hDC⟩,
        Or.inl ⟨ξ, hξR, _, hζ1, hιP, D, hDC, hξD, rfl⟩⟩⟩, hzD⟩
    · rintro ⟨D, ⟨ζ, hζD⟩, hzD⟩
      obtain ⟨_, ⟨ξ, _, _, _, _, _, _, hξD, hE⟩ | ⟨_, _, _, hE⟩⟩ := ZFSet.mem_sep.mp hζD
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE; exact ⟨D, ⟨ξ, hξD⟩, hzD⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.notMem_empty z hzD).elim
  have hAllCnt : ∀ ζ ∈ aleph1In M, IsCountableIn M (apply F1 ζ) := fun ζ hζ =>
    ((mem_cntSubsetsIn h2M).mp (apply_mem_codomain hF1Func hζ)).2.2
  rw [hU0Eq]
  exact hasInjectionIn_sUnion_of_indexed_countable h1M h1ProdW hF1M
    (isFunction_of_isFunc hF1Func) (dom_eq_of_isFunc hF1Func) hAllCnt

/-- Helper for `exists_bucketD_reps_bound`: maps `ξ ∈ RepsIdx` to its canonical code,
establishing `HasInjectionIn M RepsIdx (aleph1In M)` under `GCHIn M`. -/
private lemma reps_hasInjectionIn_aleph1 (hGCH : GCHIn M) {d S θS W RepsIdx : ZFSet.{u}}
    (hd2 : d ∈ aleph2In M) (hSM : S ∈ M) (hθSOrd : ZFSet.IsOrdinal θS) (hWM : W ∈ M)
    (hRepsM : RepsIdx ∈ M) (hWFunc : ZFSet.IsFunc θS S W)
    (hUnpackS : ∀ x ∈ S, ∃ q β n, x = ZFSet.pair q (ZFSet.pair β n) ∧
      q ∈ (bucketDPoset M).P ∧ β ∈ aleph2In M ∧ n ∈ ZFSet.omega ∧
      ∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d)
    (hRepsSub : ∀ ξ ∈ RepsIdx, ξ ∈ θS)
    (hRepsMin : ∀ ξ ∈ RepsIdx, ∀ ξ' ∈ ξ, ∀ x' ∈ S, ZFSet.pair ξ' x' ∈ W →
      ∀ x ∈ S, ZFSet.pair ξ x ∈ W →
      ∀ q' ∈ (bucketDPoset M).P, ∀ β' ∈ aleph2In M, ∀ n' ∈ ZFSet.omega,
        x' = ZFSet.pair q' (ZFSet.pair β' n') →
      ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        x = ZFSet.pair q (ZFSet.pair β n) →
      ¬ (n' = n ∧ BucketDIsomOver M d q' β' q β)) :
    HasInjectionIn M RepsIdx (aleph1In M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (bucketDPoset M).P ∈ M := (bucketDPoset M).P_mem
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  obtain ⟨hCSM', hCSInj⟩ := bucketDCodeSpace_mem_and_size hGCH hd2
  have hCodeDef := definable_bucketDHasCode hd2
  let codeMap := ZFSet.sep (fun pr => ∃ ξ ∈ RepsIdx, ∃ c ∈ bucketDCodeSpace M d,
      pr = ZFSet.pair ξ c ∧ ∃ x ∈ S, ZFSet.pair ξ x ∈ W ∧
      ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
        x = ZFSet.pair p (ZFSet.pair α n) ∧ BucketDHasCode M d p α n c)
    (ZFSet.prod RepsIdx (bucketDCodeSpace M d))
  have hCodeMapM : codeMap ∈ M := by
    have hD := DefinablePred.bex_const hT hRepsM (DefinablePred.bex_const hT hCSM'
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hSM ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).toDefinable.and
          (DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
            (DefinablePred.bex_const hT hW
              ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
               (hCodeDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 4 | n => n))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hRepsM hCSM')
  have hCodeInj : IsInjection RepsIdx (bucketDCodeSpace M d) codeMap := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ1 hξ1 ξ2 hξ2 c _ h1 h2 => ?_⟩
    · have hξθ : ξ ∈ θS := hRepsSub ξ hξ
      have hP := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξθ)
      have hxS := apply_mem_codomain hWFunc hξθ
      obtain ⟨p, α, n, hxEq, hpP, hα2, hnW, D, B1, B2, hpEq, hαD, hαNd⟩ := hUnpackS _ hxS
      have hCond : IsBucketDCond M D B1 B2 := by
        obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hpP
        obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC'
      obtain ⟨c, hcIn, hcCode⟩ := exists_bucketD_code hd2 hCond hαD hαNd hnW
      rw [← hpEq] at hcCode
      refine ⟨c, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hcIn⟩, ξ, hξ, c, hcIn, rfl,
        apply W ξ, hxS, hP, p, hpP, α, hα2, n, hnW, hxEq, hcCode⟩, fun c' hc' => ?_⟩
      obtain ⟨_, _, _, _, _, hE, x', _, hP', p', _, α', _, n', _, hx'Eq, hc'Code⟩ :=
        ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      have hxEq' : x' = apply W ξ := (isFunction_of_isFunc hWFunc).2 ξ x' _ hP' hP
      have hTri := hx'Eq.symm.trans (hxEq'.trans hxEq)
      obtain ⟨rfl, hTri2⟩ := ZFSet.pair_inj.mp hTri
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hTri2
      exact bucketDHasCode_unique hc'Code hcCode
    · obtain ⟨_, _, _, c1, _, hE1, x1, hx1S, hP1, p1, hp1, α1, hα1, n1, hn1, hx1E, hC1⟩ :=
        ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, c2, _, hE2, x2, hx2S, hP2, p2, hp2, α2, hα2, n2, hn2, hx2E, hC2⟩ :=
        ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨rfl, hCE⟩ := ZFSet.pair_inj.mp hE2
      rw [← hCE] at hC2
      obtain ⟨hnEq, hIso⟩ := bucketDIsomOver_of_same_code hC1 hC2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθSOrd.mem (hRepsSub ξ1 hξ1))
          (hθSOrd.mem (hRepsSub ξ2 hξ2)) with hlt | hEq | hgt
      · exact (hRepsMin ξ2 hξ2 ξ1 hlt x1 hx1S hP1 x2 hx2S hP2
          p1 hp1 α1 hα1 n1 hn1 hx1E p2 hp2 α2 hα2 n2 hn2 hx2E ⟨hnEq, hIso⟩).elim
      · exact hEq
      · exact (hRepsMin ξ1 hξ1 ξ2 hgt x2 hx2S hP2 x1 hx1S hP1
          p2 hp2 α2 hα2 n2 hn2 hx2E p1 hp1 α1 hα1 n1 hn1 hx1E
          ⟨hnEq.symm, bucketDIsomOver_symm hIso⟩).elim
  exact hasInjectionIn_trans hRepsM hCSM' h1M ⟨codeMap, hCodeMapM, hCodeInj⟩ hCSInj

/-- **Single-step representative bound under `GCHIn M`:** given any `Definable3 M Pred` and
`d ∈ ω₂^M`, there exists `y ∈ ω₂^M` with `d ∈ y` such that every `(q, β, n)` with `q ∈ P`,
`β ∈ Dom(q) \ d`, `n ∈ ω`, `Pred q β n` is `BucketDIsomOver M d`-isomorphic to some `(p, α, n)`
with `Pred p α n` and `Dom(p) ⊆ y`. -/
private lemma exists_bucketD_reps_bound (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred)
    {d : ZFSet.{u}} (hd2 : d ∈ aleph2In M) :
    ∃ y ∈ aleph2In M, d ∈ y ∧
      ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
        (∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
        ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
          (∃ Dp B1 B2, p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ Dp ⊆ y) ∧
          BucketDIsomOver M d p α q β := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hdM : d ∈ M := hT h2M hd2
  have hPM : (bucketDPoset M).P ∈ M := (bucketDPoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  -- 1. Form the set `S ∈ M` of all valid triples `(q, (β, n))`.
  let Amb := ZFSet.prod (bucketDPoset M).P (ZFSet.prod (aleph2In M) ZFSet.omega)
  have hAmbM : Amb ∈ M := TransitiveModel.prod_mem hPM (TransitiveModel.prod_mem h2M hW)
  let S := ZFSet.sep (fun x => ∃ q ∈ (bucketDPoset M).P, ∃ β ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
      x = ZFSet.pair q (ZFSet.pair β n) ∧ Pred q β n ∧
      ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
        q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) Amb
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hSM : S ∈ M := by
    have hD := DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
      (DefinablePred.bex_const hT hW
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hPred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 5 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            (((PureDelta0.mem 4 2).toDefinablePred (M := M)).and
             (Delta0Pred.mem_const hdM 4).not.toDefinable)))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hAmbM
  -- 2. Well-order `S` via `TransitiveModel.choice hSM` → surjection `W : θS ↠ S`!
  obtain ⟨θS, hθSM, hθSOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hSM
  have hUnpackS : ∀ x ∈ S, ∃ q β n, x = ZFSet.pair q (ZFSet.pair β n) ∧
      q ∈ (bucketDPoset M).P ∧ β ∈ aleph2In M ∧ n ∈ ZFSet.omega ∧ Pred q β n ∧
      ∃ Dq B1 B2, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d := by
    intro x hx
    obtain ⟨_, q, hq, β, hβ, n, hn, rfl, hPr, Dq, _, B1, _, B2, _, hqE, hβD, hβNd⟩ :=
      ZFSet.mem_sep.mp hx
    exact ⟨q, β, n, rfl, hq, hβ, hn, hPr, Dq, B1, B2, hqE, hβD, hβNd⟩
  -- 3. Define `RepsIdx := { ξ ∈ θS | ∀ ξ' ∈ ξ, ¬ SameIso (W ξ') (W ξ) }`!
  have hIsoDef := definable_bucketDIsomOver (M := M)
  let RepsIdx := ZFSet.sep (fun ξ => ∀ ξ' ∈ ξ, ∀ x' ∈ S, ZFSet.pair ξ' x' ∈ W →
      ∀ x ∈ S, ZFSet.pair ξ x ∈ W →
      ∀ q' ∈ (bucketDPoset M).P, ∀ β' ∈ aleph2In M, ∀ n' ∈ ZFSet.omega,
        x' = ZFSet.pair q' (ZFSet.pair β' n') →
      ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
        x = ZFSet.pair q (ZFSet.pair β n) →
      ¬ (n' = n ∧ BucketDIsomOver M d q' β' q β)) θS
  have hRepsM : RepsIdx ∈ M := by
    -- Inside 9 binders `ξ'(8), x'(7), x(6), q'(5), β'(4), n'(3), q(2), β(1), n(0)` over `ξ(9)`:
    have hNeg := (((PureDelta0.eq 3 0).toDefinablePred (M := M)).and
      ((hIsoDef.reindex (fun | 0 => 0 | 1 => 6 | 2 => 5 | 3 => 3 | 4 => 2 | n => n)).spec hdM)).not
    have hInner := DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M)).imp
      (DefinablePred.ball_const hT hSM
        ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
          (DefinablePred.ball_const hT hSM
            ((Delta0Pred.pair_mem_const hT hNe hWM 3 0).toDefinable.imp
              (DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
                (DefinablePred.ball_const hT hW
                  ((hTriple.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).imp
                    (DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
                      (DefinablePred.ball_const hT hW
                        ((hTriple.reindex (fun | 0 => 6 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).imp
                          hNeg)))))))))))))
    refine TransitiveModel.sep_mem_of_definable (hInner.of_iff fun ρ hρ => ?_) hθSM
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact forall_congr' fun ξ' => ⟨fun h hMem => h (hT (hρ 0) hMem) hMem, fun h _ hMem => h hMem⟩
  have hRepsInj1 : HasInjectionIn M RepsIdx (aleph1In M) :=
    reps_hasInjectionIn_aleph1 hGCH hd2 hSM hθSOrd hWM hRepsM hWFunc
      (fun x hx => by
        obtain ⟨q, β, n, h1, h2, h3, h4, _, h6⟩ := hUnpackS x hx
        exact ⟨q, β, n, h1, h2, h3, h4, h6⟩)
      (fun _ h => (ZFSet.mem_sep.mp h).1) (fun _ h => (ZFSet.mem_sep.mp h).2)
  -- 5. Bound `U := {d} ∪ ⋃_{ξ ∈ RepsIdx} Dom(W ξ)` below some `y ∈ ω₂^M`!
  -- Map `ξ ∈ RepsIdx` to `Dom(W ξ)` (`F : RepsIdx → cntSubsetsIn M ω₂^M`):
  let F := ZFSet.sep (fun pr => ∃ ξ ∈ RepsIdx, ∃ D ∈ cntSubsetsIn M (aleph2In M),
      pr = ZFSet.pair ξ D ∧ ∃ x ∈ S, ZFSet.pair ξ x ∈ W ∧
      ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega,
        x = ZFSet.pair p (ZFSet.pair α n) ∧
        ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
          p = ZFSet.pair D (ZFSet.pair B1 B2))
    (ZFSet.prod RepsIdx (cntSubsetsIn M (aleph2In M)))
  have hFM : F ∈ M := by
    have hD := DefinablePred.bex_const hT hRepsM (DefinablePred.bex_const hT hCM
      ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hSM ((Delta0Pred.pair_mem_const hT hNe hWM 2 0).toDefinable.and
          (DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
            (DefinablePred.bex_const hT hW
              ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
                (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
                  (hTriple.reindex (fun | 0 => 4 | 1 => 6 | 2 => 1 | 3 => 0 | n => n))))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hRepsM hCM)
  have hFFunc : ZFSet.IsFunc RepsIdx (cntSubsetsIn M (aleph2In M)) F :=
    ⟨ZFSet.sep_subset, fun ξ hξ => by
    have hξθ := (ZFSet.mem_sep.mp hξ).1
    have hP := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξθ)
    have hxS := apply_mem_codomain hWFunc hξθ
    obtain ⟨p, α, n, hxEq, hpP, hα2, hnW, _, D, B1, B2, hpEq, _, _⟩ := hUnpackS _ hxS
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hpP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hC'.1⟩, ξ, hξ, D, hC'.1, rfl,
      _, hxS, hP, p, hpP, α, hα2, n, hnW, hxEq,
      B1, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
      B2, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2, hpEq⟩, fun D2 hD2 =>
        ?_⟩
    obtain ⟨_, _, _, _, _, hE, x', _, hP', p', _, α', _, n', _, hx'E, B1', _, B2', _, hp'E⟩ :=
      ZFSet.mem_sep.mp hD2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hxEq' : x' = apply W ξ := (isFunction_of_isFunc hWFunc).2 ξ x' _ hP' hP
    have hpEq' : p' = p := (ZFSet.pair_inj.mp (hx'E.symm.trans (hxEq'.trans hxEq))).1
    exact (ZFSet.pair_inj.mp (hp'E.symm.trans (hpEq' ▸ hpEq))).1⟩
  let U0 := ZFSet.sUnion (ran F)
  have hU0M : U0 ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hU0Inj1 : HasInjectionIn M U0 (aleph1In M) :=
    hasInjectionIn_sUnion_cnt_of_reps hRepsM hFM hFFunc hRepsInj1
  let U := {d} ∪ U0
  have hUM : U ∈ M := TransitiveModel.union_mem (TransitiveModel.singleton_mem hdM) hU0M
  have hUSub : U ⊆ aleph2In M := fun x hx => by
    rcases ZFSet.mem_union.mp hx with h1 | h2
    · rw [ZFSet.mem_singleton.mp h1]; exact hd2
    · obtain ⟨D, hDRan, hxD⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨ξ, hξD⟩ := mem_ran.mp hDRan
      exact ((mem_cntSubsetsIn h2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξD)).2).2.1 hxD
  have hUInj1 : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_union_of_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      (TransitiveModel.singleton_mem hdM) hU0M
      (hasInjectionIn_trans (TransitiveModel.singleton_mem hdM) hW h1M (isCountableIn_singleton hdM)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))) hU0Inj1
  obtain ⟨y, hy2, hyBound⟩ := exists_bound_of_aleph1_subset_aleph2 hUM hUSub hUInj1
  refine ⟨y, hy2, hyBound d (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))), ?_⟩
  -- 6. Given any `(q, β, n)` in `S`, pick the least `ξ0 ∈ θS` equivalent to `(q, β, n)`!
  intro q hqP β hβ2 n hnW hPr ⟨Dq, B1q, B2q, hqEq, hβDq, hβNd⟩
  have hCondQ : IsBucketDCond M Dq B1q B2q := by
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hqP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC'
  let x := ZFSet.pair q (ZFSet.pair β n)
  have hxS : x ∈ S := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hqP, ZFSet.pair_mem_prod.mpr ⟨hβ2, hnW⟩⟩, q, hqP, β, hβ2, n, hnW, rfl, hPr,
    Dq, hCondQ.1, B1q, mem_bucketDBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.1 hCondQ.2.2.2.1,
    B2q, mem_bucketDBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.2.1 hCondQ.2.2.2.2,
    hqEq, hβDq, hβNd⟩
  let EqSet : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ θS, γ = ξ.rank ∧ ∃ p α, apply W ξ = ZFSet.pair p (ZFSet.pair α n) ∧
        BucketDIsomOver M d p α q β }
  have hEqNe : EqSet.Nonempty := by
    obtain ⟨ξ, hξθ, hξx⟩ := hWSurj x hxS
    refine ⟨ξ.rank, ξ, hξθ, rfl, q, β, apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξx,
      bucketDIsomOver_refl hqP ⟨Dq, B1q, B2q, hqEq, hβDq⟩⟩
  obtain ⟨ξ0, hξ0θ, hξ0Rank, p, α, hWξ0, hIso0⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) EqSet hEqNe
  have hξ0Reps : ξ0 ∈ RepsIdx := by
    refine ZFSet.mem_sep.mpr ⟨hξ0θ, fun ξ' hξ' x' hx'S hP' x0 hx0S hP0 p' _ α' _ n' _ hx'E
      p0 _ α0 _ n0 _ hx0E ⟨hnEq, hIso'⟩ => ?_⟩
    have hx0Eq : x0 = ZFSet.pair p (ZFSet.pair α n) :=
      (apply_eq_of_mem (isFunction_of_isFunc hWFunc) hP0).symm.trans hWξ0
    obtain ⟨rfl, hT2⟩ := ZFSet.pair_inj.mp (hx0E.symm.trans hx0Eq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hT2
    subst hnEq
    have hξ'θ : ξ' ∈ θS := hθSOrd.isTransitive.mem_trans hξ' hξ0θ
    have hMemEq : ξ'.rank ∈ EqSet := ⟨ξ', hξ'θ, rfl, p', α',
      (apply_eq_of_mem (isFunction_of_isFunc hWFunc) hP').trans hx'E,
      bucketDIsomOver_trans hIso' hIso0⟩
    have hLt : ξ'.rank < ξ0.rank := ZFSet.rank_lt_of_mem hξ'
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) EqSet hMemEq
      (hξ0Rank ▸ hLt)
  have hx0S := apply_mem_codomain hWFunc hξ0θ
  obtain ⟨p1, α1, n1, hx1E, hp1P, hα12, hn1W, hPr1, Dp, B1p, B2p, hp1Eq, _, _⟩ := hUnpackS _ hx0S
  obtain ⟨rfl, hT2⟩ := ZFSet.pair_inj.mp (hWξ0.symm.trans hx1E)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hT2
  have hDpRan : Dp ∈ ran F := by
    have hP0 := pair_apply_mem (isFunction_of_isFunc hWFunc) (dom_eq_of_isFunc hWFunc ▸ hξ0θ)
    obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hp1P
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hp1Eq.symm.trans hE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    exact mem_ran.mpr ⟨ξ0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ0Reps, hC'.1⟩,
      ξ0, hξ0Reps, Dp, hC'.1, rfl, apply W ξ0, hx0S, hP0, p, hp1P, α, hα12, n, hn1W, hx1E,
      B1p, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
      B2p, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2, hp1Eq⟩⟩
  refine ⟨p, hp1P, α, hα12, hPr1, ⟨Dp, B1p, B2p, hp1Eq, fun z hz =>
    hyBound z (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨Dp, hDpRan, hz⟩)))⟩, hIso0⟩

/-- Helper for `exists_bucketD_reflection_seq`: definability of the one-step closure predicate. -/
private lemma reflection_step_def {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hPred : Definable3 M Pred) :
    Definable3 M (fun i r y =>
      ∀ j ∈ i, ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
        d ∈ y ∧
        ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
            ∃ B2 ∈ bucketDBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
              ∃ B2 ∈ bucketDBaseSpace M,
              p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
            BucketDIsomOver M d p α q β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (bucketDPoset M).P ∈ M := (bucketDPoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  have hIsoDef := definable_bucketDIsomOver (M := M)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  have hPSubY : DefinablePred M (fun ρ => ∃ Dp ∈ cntSubsetsIn M (aleph2In M),
      ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
      ρ 0 = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ ρ 1) :=
    (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
         ((PureDelta0.ball 2 (PureDelta0.mem 0 5)).toDefinablePred (M := M)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hQOutD : DefinablePred M (fun ρ => ∃ Dq ∈ cntSubsetsIn M (aleph2In M),
      ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
      ρ 0 = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ ρ 1 ∈ Dq ∧ ρ 1 ∉ ρ 2) :=
    (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        (((PureDelta0.mem 4 2).toDefinablePred (M := M)).and
         ((PureDelta0.mem 4 5).not.toDefinablePred (M := M))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hExP := DefinablePred.bex_const hT hPM (DefinablePred.bex_const hT h2M
    ((hPred.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).and
    ((hPSubY.reindex (fun | 0 => 1 | 1 => 9 | n => n)).and
     (hIsoDef.reindex (fun | 0 => 5 | 1 => 1 | 2 => 0 | 3 => 4 | 4 => 3 | n => n)))))
  have hAllQ := DefinablePred.ball_const hT hPM (DefinablePred.ball_const hT h2M
    (DefinablePred.ball_const hT hW
      ((hPred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).imp
        ((hQOutD.reindex (fun | 0 => 2 | 1 => 1 | 2 => 3 | n => n)).imp hExP))))
  have hOuter := DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M)).imp
    (DefinablePred.all ((Delta0Pred.pair_mem hT hNe 1 0 3).toDefinable.imp
      (((PureDelta0.mem 0 4).toDefinablePred (M := M)).and hAllQ))))
  refine hOuter.of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine forall_congr' fun j => ⟨fun h hj d _ hjd =>
    h (hT (hρ 0) hj) hj d (hT (ran_mem (hρ 1)) (mem_ran.mpr ⟨j, hjd⟩)) hjd,
    fun h _ hj d _ hjd => h hj d (mem_ran.mpr ⟨j, hjd⟩) hjd⟩

/-- Helper for `exists_bucketD_reflection_chain`: builds a strictly increasing `ω₁^M`-chain
`γ : ω₁^M → ω₂^M` in `M` closed under `BucketDIsomOver`-reflection for `Pred`. -/
private lemma exists_bucketD_reflection_seq (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred) :
    ∃ γ ∈ M, ZFSet.IsFunc (aleph1In M) (aleph2In M) γ ∧
      ∀ i ∈ aleph1In M, ∀ j ∈ i, ∀ d ∈ ran (restrict γ i), ZFSet.pair j d ∈ restrict γ i →
        d ∈ apply γ i ∧
        ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
            ∃ B2 ∈ bucketDBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
              ∃ B2 ∈ bucketDBaseSpace M,
              p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ apply γ i) ∧
            BucketDIsomOver M d p α q β := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPM : (bucketDPoset M).P ∈ M := (bucketDPoset M).P_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  have hIsoDef := definable_bucketDIsomOver (M := M)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let StepClose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun i r y =>
    ∀ j ∈ i, ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
      d ∈ y ∧
      ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
        (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
          q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
        ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
          (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M, ∃ B2 ∈ bucketDBaseSpace M,
            p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
          BucketDIsomOver M d p α q β
  have hStepDef : Definable3 M StepClose := reflection_step_def hPred
  have hStepEx : ∀ i ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc i (aleph2In M) r →
      (∀ j ∈ i, StepClose j (restrict r j) (apply r j)) → ∃ y ∈ aleph2In M, StepClose i r y := by
    intro i hi1 r hrM hrFunc _
    have hCloseOne : ∀ d ∈ aleph2In M, ∃ y ∈ aleph2In M, d ∈ y ∧
        ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
          (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
            ∃ B2 ∈ bucketDBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
          ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
            (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
              ∃ B2 ∈ bucketDBaseSpace M, p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
            BucketDIsomOver M d p α q β := by
      intro d hd2
      obtain ⟨y, hy2, hdy, hAll⟩ := exists_bucketD_reps_bound hGCH hPred hd2
      refine ⟨y, hy2, hdy, fun q hq β hβ n hn hPr ⟨Dq, _, B1, _, B2, _, hqE, hβD, hβNd⟩ => ?_⟩
      obtain ⟨p, hp, α, hα, hPrP, ⟨Dp, B1p, B2p, hpE, hDpY⟩, hIso⟩ :=
        hAll q hq β hβ n hn hPr ⟨Dq, B1, B2, hqE, hβD, hβNd⟩
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hp
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact ⟨p, hp, α, hα, hPrP, ⟨Dp, hC'.1,
        B1p, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1,
        B2p, mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2,
        hpE, fun z hz => hDpY hz⟩, hIso⟩
    let CloseRel := ZFSet.sep (fun pr => ∃ j ∈ i, ∃ y ∈ aleph2In M, pr = ZFSet.pair j y ∧
        ∀ d ∈ ran r, ZFSet.pair j d ∈ r →
          d ∈ y ∧
          ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
            (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
              ∃ B2 ∈ bucketDBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
            ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
              (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
                ∃ B2 ∈ bucketDBaseSpace M,
                p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ y) ∧
              BucketDIsomOver M d p α q β) (ZFSet.prod i (aleph2In M))
    have hCRelM : CloseRel ∈ M := by
      have hiM : i ∈ M := hT h1M hi1
      have hSingle : DefinablePred M (fun ρ =>
          ∀ d ∈ ran r, ZFSet.pair (ρ 0) d ∈ r →
            d ∈ ρ 1 ∧
            ∀ q ∈ (bucketDPoset M).P, ∀ β ∈ aleph2In M, ∀ n ∈ ZFSet.omega, Pred q β n →
              (∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
                ∃ B2 ∈ bucketDBaseSpace M, q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ β ∈ Dq ∧ β ∉ d) →
              ∃ p ∈ (bucketDPoset M).P, ∃ α ∈ aleph2In M, Pred p α n ∧
                (∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
                  ∃ B2 ∈ bucketDBaseSpace M,
                  p = ZFSet.pair Dp (ZFSet.pair B1 B2) ∧ ∀ z ∈ Dp, z ∈ ρ 1) ∧
                BucketDIsomOver M d p α q β) := by
        have hIsSing : DefinablePred M (fun ρ => ρ 0 = {ρ 1}) :=
          (((PureDelta0.ball 0 (PureDelta0.eq 0 2)).and (PureDelta0.mem 1 0)).toDefinablePred
            (M := M)).of_iff fun ρ _ => by
            constructor
            · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_singleton]
              exact ⟨h1 z, fun e => e ▸ h2⟩
            · intro h; rw [h]
              exact ⟨fun z hz => ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mpr rfl⟩
        have hSing : DefinablePred M (fun ρ => StepClose {ρ 0} r (ρ 1)) :=
          (DefinablePred.ex ((hIsSing.and
            ((hStepDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)).spec hrM)))).of_iff
            fun ρ hρ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
              exact ⟨fun ⟨s, _, hs, hSt⟩ => hs ▸ hSt,
                fun hSt => ⟨{ρ 0}, TransitiveModel.singleton_mem (hρ 0), rfl, hSt⟩⟩
        exact hSing.of_iff fun ρ _ => by
          simp only [StepClose, ZFSet.mem_singleton, forall_eq]
      have hD := DefinablePred.bex_const hT hiM (DefinablePred.bex_const hT h2M
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (hSingle.reindex (fun | 0 => 1 | 1 => 0 | n => n))))
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hiM h2M)
    let f := ZFSet.sep (fun pr => ∃ j ∈ i, ∃ y ∈ aleph2In M, pr = ZFSet.pair j y ∧
        ZFSet.pair j y ∈ CloseRel ∧ ∀ y' ∈ y,
          ZFSet.pair j y' ∉ CloseRel) (ZFSet.prod i (aleph2In M))
    have hfM : f ∈ M := by
      have hiM : i ∈ M := hT h1M hi1
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair j y ∧ ZFSet.pair j y ∈ ρ 3 ∧
            ∀ y' ∈ y, ZFSet.pair j y' ∉ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6).not))))
      have hD1 := hRaw.toDefinable1 (M := M) [i, aleph2In M, CloseRel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hiM h2M)
    have hfFunc : ZFSet.IsFunc i (aleph2In M) f := ⟨ZFSet.sep_subset, fun j hj => by
      let YSet : Set Ordinal.{u} := { γ | ∃ y ∈ aleph2In M, γ = y.rank ∧ ZFSet.pair j y ∈ CloseRel }
      have hYNe : YSet.Nonempty := by
        obtain ⟨y, hy2, hdy, hAll⟩ := hCloseOne (apply r j) (apply_mem_codomain hrFunc hj)
        refine ⟨y.rank, y, hy2, rfl, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy2⟩,
          j, hj, y, hy2, rfl, fun d _ hjd => ?_⟩⟩
        rw [← apply_eq_of_mem (isFunction_of_isFunc hrFunc) hjd]
        exact ⟨hdy, hAll⟩
      obtain ⟨y0, hy02, hy0R, hy0In⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) YSet hYNe
      have hMin : ∀ y' ∈ y0, ZFSet.pair j y' ∉ CloseRel := fun y' hy' hIn =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) YSet
          ⟨y', isOrdinal_aleph2In.isTransitive.mem_trans hy' hy02, rfl, hIn⟩
          (hy0R ▸ ZFSet.rank_lt_of_mem hy')
      refine ⟨y0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hy02⟩, j, hj, y0, hy02, rfl,
        hy0In, hMin⟩, fun y1 hy1 => ?_⟩
      obtain ⟨_, _, _, _, hy12, hE, hy1In, hy1Min⟩ := ZFSet.mem_sep.mp hy1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hy12)
          (isOrdinal_aleph2In.mem hy02) with hlt | hEq | hgt
      · exact (hMin y1 hlt hy1In).elim
      · exact hEq
      · exact (hy1Min y0 hgt hy0In).elim⟩
    have hReg := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have hi2 : i ∈ aleph2In M := isOrdinal_aleph2In.isTransitive.mem_trans hi1
      (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In)
    obtain ⟨y, hy2, hyBound⟩ := hReg.1.2.2 i hi2 f hfM hfFunc
    refine ⟨y, hy2, fun j hj d _ hjd => ?_⟩
    have hP := pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hj)
    have hInCR : ZFSet.pair j (apply f j) ∈ CloseRel := by
      obtain ⟨_, _, _, _, _, hE, hCR, _⟩ := ZFSet.mem_sep.mp hP
      obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE; exact hY ▸ hCR
    have hfjLt : apply f j ∈ y := hyBound j hj
    obtain ⟨_, _, _, _, _, hE, hBody⟩ := ZFSet.mem_sep.mp hInCR
    obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨hdLt, hAll⟩ := hBody d (mem_ran.mpr ⟨j, hjd⟩) hjd
    refine ⟨(isOrdinal_aleph2In.mem hy2).isTransitive.mem_trans (hY ▸ hdLt) hfjLt,
      fun q hq β hβ n hn hPr hOut => ?_⟩
    obtain ⟨p, hp, α, hα, hPrP, ⟨Dp, hDp, B1p, hB1p, B2p, hB2p, hpE, hDpSub⟩, hIso⟩ :=
      hAll q hq β hβ n hn hPr hOut
    exact ⟨p, hp, α, hα, hPrP, ⟨Dp, hDp, B1p, hB1p, B2p, hB2p, hpE, fun z hz =>
      (isOrdinal_aleph2In.mem hy2).isTransitive.mem_trans (hY ▸ hDpSub z hz) hfjLt⟩, hIso⟩
  obtain ⟨γ, hγFuns, hγStep⟩ := exists_ord_seq_of_step h1M isOrdinal_aleph1In h2M
    (omega_subset_alephNatIn 2 ZFSet.omega_zero) hStepDef hStepEx
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  exact ⟨γ, hγM, hγFunc, hγStep⟩

/-- Helper for `exists_bucketD_reflection_chain`: any countable subset `Rstar ⊆ ⋃_{i < ω₁} γ(i)`
is bounded inside `apply γ i` for some `i ∈ ω₁^M`. -/
private lemma reflection_chain_bound_root {γ Rstar : ZFSet.{u}}
    (hγM : γ ∈ M) (hγFunc : ZFSet.IsFunc (aleph1In M) (aleph2In M) γ)
    (hγMono : ∀ i1 ∈ aleph1In M, ∀ i2 ∈ aleph1In M, i1 ∈ i2 → apply γ i1 ∈ apply γ i2)
    (hRstarM : Rstar ∈ M) (hRstarSub : Rstar ⊆ ZFSet.sUnion (ran γ))
    (hRstarCnt : IsCountableIn M Rstar) :
    ∃ i ∈ aleph1In M, ∀ z ∈ Rstar, z ∈ apply γ i := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let idxF := ZFSet.sep (fun pr => ∃ z ∈ Rstar, ∃ j ∈ aleph1In M, pr = ZFSet.pair z j ∧
      (∀ d ∈ ran γ, ZFSet.pair j d ∈ γ → z ∈ d) ∧
      ∀ j' ∈ j, ∀ d' ∈ ran γ, ZFSet.pair j' d' ∈ γ → z ∉ d') (ZFSet.prod Rstar (aleph1In M))
  have hIdxM : idxF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair z j ∧
          (∀ d ∈ ran (ρ 3), ZFSet.pair j d ∈ ρ 3 → z ∈ d) ∧
          ∀ j' ∈ j, ∀ d' ∈ ran (ρ 3), ZFSet.pair j' d' ∈ ρ 3 → z ∉ d') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
           (PureDelta0.mem 3 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Rstar, aleph1In M, γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hRstarM h1M)
  have hIdxFunc : ZFSet.IsFunc Rstar (aleph1In M) idxF := ⟨ZFSet.sep_subset, fun z hz => by
    let JSet : Set Ordinal.{u} := { α | ∃ j ∈ aleph1In M, α = j.rank ∧ z ∈ apply γ j }
    have hJNe : JSet.Nonempty := by
      obtain ⟨d, hdRan, hzd⟩ := ZFSet.mem_sUnion.mp (hRstarSub hz)
      obtain ⟨j, hjd⟩ := mem_ran.mp hdRan
      have hj1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hjd)).1
      exact ⟨j.rank, j, hj1, rfl, (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hjd).symm ▸ hzd⟩
    obtain ⟨j0, hj01, hj0R, hzj0⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) JSet hJNe
    refine ⟨j0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hj01⟩, z, hz, j0, hj01, rfl,
      fun d _ hjd => (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hjd) ▸ hzj0,
      fun j' hj' d' _ hj'd hIn =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) JSet
          ⟨j', isOrdinal_aleph1In.isTransitive.mem_trans hj' hj01, rfl,
            (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hj'd).symm ▸ hIn⟩
          (hj0R ▸ ZFSet.rank_lt_of_mem hj')⟩, fun j1 hj1 => ?_⟩
    obtain ⟨_, _, _, _, hj11, hE, hIn1, hMin1⟩ := ZFSet.mem_sep.mp hj1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hP0 := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj01)
    have hP1 := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj11)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hj11)
        (isOrdinal_aleph1In.mem hj01) with hlt | hEq | hgt
    · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) JSet
        ⟨j1, hj11, rfl, hIn1 _ (mem_ran.mpr ⟨j1, hP1⟩) hP1⟩ (hj0R ▸ ZFSet.rank_lt_of_mem hlt)).elim
    · exact hEq
    · exact (hMin1 j0 hgt _ (mem_ran.mpr ⟨j0, hP0⟩) hP0 hzj0).elim⟩
  by_cases hR0 : Rstar = ∅
  · exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero,
      fun z hz => (ZFSet.notMem_empty z (hR0 ▸ hz)).elim⟩
  · have hNeR : ∃ z0, z0 ∈ Rstar := by
      by_contra h; push Not at h; apply hR0; ext z
      simp only [ZFSet.notMem_empty, iff_false]; exact h z
    obtain ⟨z0, hz0⟩ := hNeR
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hRstarM hW hz0 hRstarCnt
    let comp := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega, ∃ j ∈ aleph1In M, pr = ZFSet.pair k j ∧
        ∃ z ∈ Rstar, ZFSet.pair k z ∈ g ∧
          ZFSet.pair z j ∈ idxF) (ZFSet.prod ZFSet.omega (aleph1In M))
    have hCompM : comp ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair k j ∧
            ∃ z ∈ ρ 3, ZFSet.pair k z ∈ ρ 4 ∧ ZFSet.pair z j ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, Rstar, g, idxF] (fun z hz =>
        by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW h1M)
    have hCompF : ZFSet.IsFunc ZFSet.omega (aleph1In M) comp := ⟨ZFSet.sep_subset, fun k hk => by
      have hP1 := pair_apply_mem (isFunction_of_isFunc hgSurj.1) (dom_eq_of_isFunc hgSurj.1 ▸ hk)
      have hzR := apply_mem_codomain hgSurj.1 hk
      have hP2 := pair_apply_mem (isFunction_of_isFunc hIdxFunc) (dom_eq_of_isFunc hIdxFunc ▸ hzR)
      have hj1 := apply_mem_codomain hIdxFunc hzR
      refine ⟨apply idxF (apply g k), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hj1⟩,
        k, hk, _, hj1, rfl, _, hzR, hP1, hP2⟩, fun j' hj' => ?_⟩
      obtain ⟨_, _, _, _, _, hE, z', _, h1', h2'⟩ := ZFSet.mem_sep.mp hj'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      have hzEq := (isFunction_of_isFunc hgSurj.1).2 k z' _ h1' hP1
      exact (isFunction_of_isFunc hIdxFunc).2 (apply g k) j' _ (hzEq ▸ h2') hP2⟩
    have hReg1 := isRegularCardinalIn_cardSuccIn (M := M) hW (isCardinalIn_alephNatIn 0) (fun _ h =>
      h)
    obtain ⟨i, hi1, hiB⟩ := hReg1.1.2.2 ZFSet.omega hReg1.2 comp hCompM hCompF
    refine ⟨i, hi1, fun z hz => ?_⟩
    obtain ⟨k, hkW, hkz⟩ := hgSurj.2 z hz
    have hP2 := pair_apply_mem (isFunction_of_isFunc hIdxFunc) (dom_eq_of_isFunc hIdxFunc ▸ hz)
    have hj1 := apply_mem_codomain hIdxFunc hz
    have hCompEq : apply comp k = apply idxF z :=
      apply_eq_of_mem (isFunction_of_isFunc hCompF) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hj1⟩, k, hkW, _, hj1, rfl, z, hz, hkz, hP2⟩)
    have hjLt : apply idxF z ∈ i := hCompEq ▸ hiB k hkW
    have hInGam : z ∈ apply γ (apply idxF z) := by
      obtain ⟨_, _, _, _, _, hE, hIn, _⟩ := ZFSet.mem_sep.mp hP2
      obtain ⟨rfl, hJ⟩ := ZFSet.pair_inj.mp hE
      have hPg := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hj1)
      exact hIn _ (mem_ran.mpr ⟨_, hPg⟩) (hJ.symm ▸ hPg)
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hi1)).isTransitive.mem_trans
      hInGam (hγMono (apply idxF z) hj1 i hi1 hjLt)

/-- **General Canonical-Code Reflection Theorem under `GCHIn M`:**
For any `Definable3 M Pred`, there exists a reflecting bound `γStar ∈ ω₂^M` such that EVERY
`(q, β, n)` with `q = (Dq, (Bq1, Bq2)) ∈ P`, `β ∈ Dq \ γStar`, `n ∈ ω`, and `Pred q β n`
reflects to an isomorphic `(p, α, n)` with `p = (Dp, (Bp1, Bp2)) ∈ P`, `Dp ⊆ γStar`, `Pred p α n`,
and an isomorphism `φ ∈ M` satisfying ALL hypotheses of `bucketD_amalgamate` plus `apply φ α = β`
and `α ∈ Dp \ Dq`! -/
private lemma exists_bucketD_reflection_chain (hGCH : GCHIn M)
    {Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hPred : Definable3 M Pred) :
    ∃ γStar ∈ aleph2In M,
      ∀ Dq Bq1 Bq2 β n,
        let q := ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)
        IsBucketDCond M Dq Bq1 Bq2 → β ∈ Dq → β ∉ γStar → n ∈ ZFSet.omega → Pred q β n →
        ∃ Dp Bp1 Bp2 α φ,
          let p := ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)
          IsBucketDCond M Dp Bp1 Bp2 ∧ Dp ⊆ γStar ∧ Pred p α n ∧ α ∈ Dp ∧ α ∉ Dq ∧
          φ ∈ M ∧ IsBijection Dp Dq φ ∧
          (∀ r ∈ Dp, r ∈ Dq → ∀ x ∈ Dp, x ∉ Dq → r ∈ x) ∧
          (∀ r ∈ Dp, r ∈ Dq → ∀ y ∈ Dq, y ∉ Dp → r ∈ y) ∧
          (∀ x ∈ Dp, x ∉ Dq → ∀ y ∈ Dq, y ∉ Dp → x ∈ y) ∧
          (∀ r ∈ Dp, r ∈ Dq → apply φ r = r) ∧
          (∀ x ∈ Dp, x ∈ limitOrdsOmega2 M ↔ apply φ x ∈ limitOrdsOmega2 M) ∧
          (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
            z ∈ apply Bp1 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq1 (ZFSet.pair (apply φ x) k)) ∧
          (∀ x ∈ Dp, ∀ k ∈ ZFSet.omega, ∀ z ∈ Dp,
            z ∈ apply Bp2 (ZFSet.pair x k) ↔ apply φ z ∈ apply Bq2 (ZFSet.pair (apply φ x) k)) ∧
          apply φ α = β := by
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨γ, hγM, hγFunc, hγStep⟩ := exists_bucketD_reflection_seq hGCH hPred
  -- `γ` is strictly increasing on `ω₁^M`!
  have hγMono : ∀ i1 ∈ aleph1In M, ∀ i2 ∈ aleph1In M, i1 ∈ i2 → apply γ i1 ∈ apply γ i2 := by
    intro i1 hi1 i2 hi2 h12
    have hP := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hi1)
    have hRes : ZFSet.pair i1 (apply γ i1) ∈ restrict γ i2 := pair_mem_restrict.mpr ⟨hP, h12⟩
    exact (hγStep i2 hi2 i1 h12 (apply γ i1) (mem_ran.mpr ⟨i1, hRes⟩) hRes).1
  -- `γStar := sUnion (ran γ) ∈ ω₂^M`!
  let γStar := ZFSet.sUnion (ran γ)
  have hReg2 := isRegularCardinalIn_cardSuccIn (M := M) h1M isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  obtain ⟨b, hb2, hbBound⟩ := hReg2.1.2.2 (aleph1In M)
    (mem_cardSuccIn_of_isOrdinal h1M isOrdinal_aleph1In) γ hγM hγFunc
  have hγStarSub : γStar ⊆ b := fun z hz => by
    obtain ⟨d, hdRan, hzd⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨i, hid⟩ := mem_ran.mp hdRan
    have hi1 : i ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hγFunc.1 hid)).1
    have hdLt : d ∈ b := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hid) ▸ hbBound i hi1
    exact (isOrdinal_aleph2In.mem hb2).isTransitive.mem_trans hzd hdLt
  have hγStarOrd : ZFSet.IsOrdinal γStar := isOrdinal_sUnion (fun d hd => by
    obtain ⟨i, hid⟩ := mem_ran.mp hd
    exact isOrdinal_aleph2In.mem (ZFSet.pair_mem_prod.mp (hγFunc.1 hid)).2)
  have hγStar2 : γStar ∈ aleph2In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd
      (isOrdinal_aleph2In.mem hb2) with hlt | hEq | hgt
    · exact isOrdinal_aleph2In.isTransitive.mem_trans hlt hb2
    · exact hEq ▸ hb2
    · exact (ZFSet.mem_irrefl b (hγStarSub hgt)).elim
  have hγInStar : ∀ i ∈ aleph1In M, apply γ i ∈ γStar := fun i hi => by
    have hsi : zfSucc i ∈ aleph1In M :=
      zfSucc_mem_of_isCard h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hi
    exact ZFSet.mem_sUnion.mpr ⟨apply γ (zfSucc i), mem_ran.mpr ⟨zfSucc i,
      pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hsi)⟩,
      hγMono i hi (zfSucc i) hsi (mem_zfSucc_self i)⟩
  -- Prove reflection at `γStar`!
  refine ⟨γStar, hγStar2, fun Dq Bq1 Bq2 β n hCondQ hβDq hβNStar hnW hPrQ => ?_⟩
  -- `Dq ∩ γStar` is countable, so `∃ i ∈ ω₁^M, Dq ∩ γStar ⊆ apply γ i`!
  obtain ⟨hDqM, hDqSub, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCondQ.1
  have hγStarM : γStar ∈ M := hT h2M hγStar2
  let Rstar := Dq ∩ γStar
  have hRstarM : Rstar ∈ M := TransitiveModel.inter_mem hDqM hγStarM
  have hRstarCnt : IsCountableIn M Rstar :=
    isCountableIn_of_subset hRstarM hDqM (fun _ h => (ZFSet.mem_inter.mp h).1) hDqCnt
  have hExI : ∃ i ∈ aleph1In M, ∀ z ∈ Rstar, z ∈ apply γ i :=
    reflection_chain_bound_root hγM hγFunc hγMono hRstarM
      (fun _ h => (ZFSet.mem_inter.mp h).2) hRstarCnt
  obtain ⟨i, hi1, hSubI⟩ := hExI
  have hsi1 : zfSucc i ∈ aleph1In M :=
    zfSucc_mem_of_isCard h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hi1
  have hPgi := pair_apply_mem (isFunction_of_isFunc hγFunc) (dom_eq_of_isFunc hγFunc ▸ hi1)
  have hRes := pair_mem_restrict.mpr ⟨hPgi, mem_zfSucc_self i⟩
  have hStepI :=
    (hγStep (zfSucc i) hsi1 i (mem_zfSucc_self i) (apply γ i) (mem_ran.mpr ⟨i, hRes⟩) hRes).2
  have hβNgi : β ∉ apply γ i := fun hIn =>
    hβNStar (hγStarOrd.isTransitive.mem_trans hIn (hγInStar i hi1))
  have hqP : ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∈ (bucketDPoset M).P :=
    mem_bucketDPoset_P.mpr ⟨Dq, Bq1, Bq2, rfl, hCondQ⟩
  obtain ⟨p, hpP, α, hα2, hPrP, ⟨Dp, hDp, Bp1, hBp1, Bp2, hBp2, hpEq, hDpSub⟩, hIso⟩ :=
    hStepI (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) hqP β (hDqSub hβDq) n hnW hPrQ
      ⟨Dq, hCondQ.1, Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.1 hCondQ.2.2.2.1,
        Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCondQ.1 hCondQ.2.2.1 hCondQ.2.2.2.2,
        rfl, hβDq, hβNgi⟩
  obtain ⟨Dp', Bp1', Bp2', hE1, hCondP, Dq', Bq1', Bq2', hE2, _, φ, hφM, hφBij,
    hFix1, hFix2, hφE, hφB1, hφB2, hαβ⟩ := hIso
  obtain ⟨rfl, hE1b⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hE1)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1b
  obtain ⟨rfl, hE2b⟩ := ZFSet.pair_inj.mp hE2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2b
  have hDpSubStar : Dp ⊆ γStar := fun z hz =>
    hγStarOrd.isTransitive.mem_trans (hDpSub z hz) (hγInStar (zfSucc i) hsi1)
  have hInterEq : ∀ r, r ∈ Dp ∧ r ∈ Dq ↔ r ∈ Dp ∧ r ∈ apply γ i := fun r =>
    ⟨fun ⟨h1, h2⟩ => ⟨h1, hSubI r (ZFSet.mem_inter.mpr ⟨h2, hDpSubStar h1⟩)⟩,
     fun ⟨h1, h2⟩ => ⟨h1, (hFix1 r h1 h2).1⟩⟩
  have hOrdRel : ∀ {a b : ZFSet.{u}}, a ∈ aleph2In M → b ∈ aleph2In M →
      ∀ γ0 ∈ aleph2In M, a ∈ γ0 → b ∉ γ0 → a ∈ b := by
    intro a b ha hb γ0 hγ0 ha0 hb0
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
        (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact hlt
    · exact (hb0 ha0).elim
    · exact (hb0 ((isOrdinal_aleph2In.mem hγ0).isTransitive.mem_trans hgt ha0)).elim
  have hDpSub2 := ((mem_cntSubsetsIn h2M).mp hCondP.1).2.1
  have hαDp : α ∈ Dp := (ZFSet.pair_mem_prod.mp (hφBij.1.1.1 hαβ)).1
  have hαApp : apply φ α = β := apply_eq_of_mem (isFunction_of_isFunc hφBij.1.1) hαβ
  have hαNDq : α ∉ Dq := fun hInQ => by
    have hαgi := ((hInterEq α).mp ⟨hαDp, hInQ⟩).2
    have hEq := (hFix1 α hαDp hαgi).2.symm.trans hαApp
    exact hβNgi (hEq ▸ hαgi)
  refine ⟨Dp, Bp1, Bp2, α, φ, hCondP, hDpSubStar, hpEq ▸ hPrP, hαDp, hαNDq, hφM, hφBij,
    fun r hrP hrQ x hxP hxNQ => hOrdRel (hDpSub2 hrP) (hDpSub2 hxP) (apply γ i)
      (apply_mem_codomain hγFunc hi1) ((hInterEq r).mp ⟨hrP, hrQ⟩).2
      (fun h => hxNQ ((hInterEq x).mpr ⟨hxP, h⟩).2),
    fun r hrP hrQ y hyQ hyNP => hOrdRel (hDpSub2 hrP) (hDqSub hyQ) (apply γ i)
      (apply_mem_codomain hγFunc hi1) ((hInterEq r).mp ⟨hrP, hrQ⟩).2
      (fun h => hyNP (hFix2 y hyQ h)),
    fun x hxP hxNQ y hyQ hyNP => hOrdRel (hDpSub2 hxP) (hDqSub hyQ) γStar hγStar2
      (hDpSubStar hxP) (fun h => hyNP (hFix2 y hyQ (hSubI y (ZFSet.mem_inter.mpr ⟨hyQ, h⟩)))),
    fun r hrP hrQ => (hFix1 r hrP ((hInterEq r).mp ⟨hrP, hrQ⟩).2).2,
    hφE, hφB1, hφB2, hαApp⟩

/-- **`bucketDPoset M` satisfies the `ℵ₂`-chain condition under `GCHIn M`!** -/
theorem bucketDPoset_aleph2_cc (hGCH : GCHIn M) : HasAleph2CC M (bucketDPoset M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M ∈ M := bucketDBaseSpace_mem
  intro A hAM hAnti
  have hASub := hAnti.1
  have hAntichain := hAnti.2
  -- Apply `exists_bucketD_reflection_chain` to `Pred p α n := p ∈ A ∧ α ∈ Dom(p) ∧ n = ∅`!
  let Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun p α n =>
    p ∈ A ∧ n = ∅ ∧ ∃ D ∈ cntSubsetsIn M (aleph2In M), ∃ B1 ∈ bucketDBaseSpace M,
      ∃ B2 ∈ bucketDBaseSpace M, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ α ∈ D
  have hPredDef : Definable3 M Pred := by
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD := (Delta0Pred.mem_const hAM 0).toDefinable.and
      ((Delta0Pred.eq_const (TransitiveModel.empty_mem M) 2).toDefinable.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
             ((PureDelta0.mem 4 2).toDefinablePred (M := M)))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred]
  obtain ⟨γStar, hγStar2, hRefl⟩ := exists_bucketD_reflection_chain hGCH hPredDef
  -- Only `≤ ℵ₁` conditions in `P` have `Dom(p) ⊆ γStar`, and `A` CANNOT contain any `q` with
  -- `∃ β ∈ Dq, β ∉ γStar` (by reflection + simple amalgamation)!
  have hγStarM : γStar ∈ M := hT h2M hγStar2
  have hReg1 := isRegularCardinalIn_cardSuccIn (M := M) hW (isCardinalIn_alephNatIn 0) (fun _ h =>
    h)
  have hγStar1 : HasInjectionIn M γStar (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hγStar2
  have h1Prod : HasInjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hComb : ∀ {X Y : ZFSet.{u}}, X ∈ M → Y ∈ M →
      HasInjectionIn M X (aleph1In M) → HasInjectionIn M Y (aleph1In M) →
      HasInjectionIn M (ZFSet.prod X Y) (aleph1In M) := fun {X Y} hXM hYM hX hY =>
    hasInjectionIn_trans (TransitiveModel.prod_mem hXM hYM) (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hXM hYM h1M h1M hX hY) h1Prod
  have hCntγM : cntSubsetsIn M γStar ∈ M := cntSubsetsIn_mem hγStarM
  have hCntγ1 : HasInjectionIn M (cntSubsetsIn M γStar) (aleph1In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hReg1.2 hγStarM hγStar1
  let BAmb := cntSubsetsIn M (ZFSet.prod (ZFSet.prod γStar ZFSet.omega) (cntSubsetsIn M γStar))
  have hBAmbM : BAmb ∈ M := cntSubsetsIn_mem
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hγStarM hW) hCntγM)
  have hBAmb1 : HasInjectionIn M BAmb (aleph1In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h1M hReg1.1 hReg1.2
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hγStarM hW) hCntγM)
      (hComb (TransitiveModel.prod_mem hγStarM hW) hCntγM
        (hComb hγStarM hW hγStar1 (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))) hCntγ1)
  let SmallP := ZFSet.prod (cntSubsetsIn M γStar) (ZFSet.prod BAmb BAmb)
  have hSmallPM : SmallP ∈ M :=
    TransitiveModel.prod_mem hCntγM (TransitiveModel.prod_mem hBAmbM hBAmbM)
  have hSmallP1 : HasInjectionIn M SmallP (aleph1In M) :=
    hComb hCntγM (TransitiveModel.prod_mem hBAmbM hBAmbM) hCntγ1 (hComb hBAmbM hBAmbM hBAmb1 hBAmb1)
  have hNoOut : ∀ q ∈ A, ∀ Dq Bq1 Bq2, q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) →
      IsBucketDCond M Dq Bq1 Bq2 → ∀ β ∈ Dq, β ∈ γStar := by
    intro q hqA Dq Bq1 Bq2 hqEq hCQ β hβDq
    by_contra hβNStar
    subst hqEq
    have hPrQ : Pred (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) β ∅ :=
      ⟨hqA, rfl, Dq, hCQ.1,
        Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
        Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hβDq⟩
    obtain ⟨Dp, Bp1, Bp2, α, φ, hCP, hDpStar, hPrP, _, _, _, hφBij,
      hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, _⟩ :=
      hRefl Dq Bq1 Bq2 β ∅ hCQ hβDq hβNStar ZFSet.omega_zero hPrQ
    have hpA : ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∈ A := hPrP.1
    have hpNeq : ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ≠ ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) :=
      fun hEq => by
      have hDEq := (ZFSet.pair_inj.mp hEq).1
      exact hβNStar (hDpStar (hDEq ▸ hβDq))
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, _⟩ := bucketD_amalgamate hCP hCQ h0M h0M h0M h0M
      hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2 (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩)
    exact hAntichain _ hpA _ hqA hpNeq ⟨_, hrP, hrLeP, hrLeQ⟩
  have hASubSmall : A ⊆ SmallP := fun q hqA => by
    obtain ⟨Dq, Bq1, Bq2, rfl, hCQ⟩ := mem_bucketDPoset_P.mp (hASub hqA)
    have hDqSubγ : Dq ⊆ γStar := fun β hβ => hNoOut _ hqA Dq Bq1 Bq2 rfl hCQ β hβ
    obtain ⟨hDqM, _, hDqCnt⟩ := (mem_cntSubsetsIn h2M).mp hCQ.1
    have hDqIn : Dq ∈ cntSubsetsIn M γStar := (mem_cntSubsetsIn hγStarM).mpr ⟨hDqM, hDqSubγ, hDqCnt⟩
    have hBaseIn : ∀ {B : ZFSet.{u}}, B ∈ M →
        ZFSet.IsFunc (ZFSet.prod Dq ZFSet.omega) (TransitiveModel.powersetIn M Dq) B → B ∈ BAmb :=
          by
      intro B hBM' hBF
      refine (mem_cntSubsetsIn (TransitiveModel.prod_mem
        (TransitiveModel.prod_mem hγStarM hW) hCntγM)).mpr
        ⟨hBM', fun pr hpr => ?_, ?_⟩
      · obtain ⟨p1, hp1, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBF.1 hpr)
        obtain ⟨α, hα, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp1
        obtain ⟨hUM', hUSub⟩ := (TransitiveModel.mem_powersetIn hDqM).mp hU
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDqSubγ hα, hk⟩,
          (mem_cntSubsetsIn hγStarM).mpr ⟨hUM', fun z hz => hDqSubγ (hUSub hz),
            isCountableIn_of_subset hUM' hDqM hUSub hDqCnt⟩⟩
      · have hDWM := TransitiveModel.prod_mem hDqM hW
        have hDWCnt : IsCountableIn M (ZFSet.prod Dq ZFSet.omega) :=
          hasInjectionIn_trans hDWM (TransitiveModel.prod_mem hW hW) hW
            (hasInjectionIn_prod_map hDqM hW hW hW hDqCnt (hasInjectionIn_refl hW))
            hasInjectionIn_omega_prod_omega
        let proj := ZFSet.sep (fun z => ∃ p1 ∈ ZFSet.prod Dq ZFSet.omega,
            ∃ U ∈ TransitiveModel.powersetIn M Dq, ZFSet.pair p1 U ∈ B ∧
            z = ZFSet.pair (ZFSet.pair p1 U) p1) (ZFSet.prod B (ZFSet.prod Dq ZFSet.omega))
        have hProjM : proj ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ p1 ∈ ρ 1, ∃ U ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair p1 U ∧ ρ 0 = ZFSet.pair pr p1) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
              ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3))))
          have hD1 := hRaw.toDefinable1 (M := M)
            [ZFSet.prod Dq ZFSet.omega, TransitiveModel.powersetIn M Dq, B] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl
            · exact hDWM
            · exact TransitiveModel.powersetIn_mem hDqM
            · exact hBM')
          refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
            (TransitiveModel.prod_mem hBM' hDWM)
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun p1 => and_congr_right fun _ => exists_congr fun U =>
            and_congr_right fun _ => ⟨fun ⟨pr, hpr, hE, h0⟩ => ⟨hE ▸ hpr, hE ▸ h0⟩,
              fun ⟨hpr, h0⟩ => ⟨ZFSet.pair p1 U, hpr, rfl, h0⟩⟩
        have hProjInj : IsInjection B (ZFSet.prod Dq ZFSet.omega) proj :=
          ⟨⟨ZFSet.sep_subset, fun pr hpr => by
            obtain ⟨p1, hp1, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hBF.1 hpr)
            refine ⟨p1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hp1⟩,
              p1, hp1, U, hU, hpr, rfl⟩, fun p' hp' => ?_⟩
            obtain ⟨_, p2, _, U2, _, _, hE⟩ := ZFSet.mem_sep.mp hp'
            obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
            exact (ZFSet.pair_inj.mp hPr).1.symm⟩,
           fun pr1 _ pr2 _ p1 _ h1 h2 => by
            obtain ⟨_, a1, _, U1, _, hIn1, hE1⟩ := ZFSet.mem_sep.mp h1
            obtain ⟨_, a2, _, U2, _, hIn2, hE2⟩ := ZFSet.mem_sep.mp h2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
            rw [(isFunction_of_isFunc hBF).2 p1 U1 U2 hIn1 hIn2]⟩
        exact isCountableIn_of_hasInjectionIn hBM' hDWM ⟨proj, hProjM, hProjInj⟩ hDWCnt
    exact ZFSet.pair_mem_prod.mpr ⟨hDqIn, ZFSet.pair_mem_prod.mpr
      ⟨hBaseIn hCQ.2.1 hCQ.2.2.2.1.1, hBaseIn hCQ.2.2.1 hCQ.2.2.2.2.1⟩⟩
  exact hasInjectionIn_trans hAM hSmallPM h1M (hasInjectionIn_of_subset hAM hASubSmall) hSmallP1

end BucketDPosetDefs

/-!
## Part 3D: Generic Bases `B₁, B₂` in `M[G]` and Bucket D Witness Verification
-/

section GenericBases

/-- Helper: given a condition `p₀ ∈ G` forcing `val G τ` to be a function `A → B` (with `A, B ∈ M`),
find `p₀ ∈ G` such that for EVERY `M`-generic `G'` containing `p₀`,
  `ZFSet.IsFunc A B (val G' τ)`. -/
private lemma exists_cond_forcing_isFunc (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A B τ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hBM : B ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hFunc : ZFSet.IsFunc A B (val G τ)) :
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc A B (val G' τ) := by
  have : TransitiveModel M.carrier := M.model
  let φ := ZFFormula.isFunc 0 1 2
  let σ : ℕ → ZFSet.{u} := fun | 0 => check poset.one A | 1 => check poset.one B | 2 => τ | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hAM | exact check_mem poset.one_mem hBM
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
  have hVal : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      val G' ∘ σ = (fun | 0 => A | 1 => B | 2 => val G' τ | _ => ∅) := by
    intro G' hG'; funext i
    rcases i with _ | _ | _ | _ <;> simp [σ, val_check hG'.one_mem, val_empty]
  have hEval : Realize (M.extend poset hG).carrier φ (val G ∘ σ) := by
    rw [hVal hG]
    have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
    exact (realize_isFunc (M := (M.extend poset hG).carrier) TransitiveModel.trans
      (subset_genericExtension poset hG.one_mem hAM)
      (subset_genericExtension poset hG.one_mem hBM)
      ⟨τ, hτM, hτName, rfl⟩).mpr hFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  rw [hVal hG'] at hEval'
  have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
  exact (realize_isFunc (M := (M.extend poset hG').carrier) TransitiveModel.trans
    (subset_genericExtension poset hG'.one_mem hAM)
    (subset_genericExtension poset hG'.one_mem hBM)
    ⟨τ, hτM, hτName, rfl⟩).mp hEval'

/-- Generic filter meets any dense set below `p₀ ∈ G`. -/
private lemma generic_meets_dense_below {M : CTM.{u}} {poset : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {p₀ D : ZFSet.{u}}
    (hp₀G : p₀ ∈ G) (hDM : D ∈ M.carrier) (hDSub : D ⊆ poset.P)
    (hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ D, poset.Le r s) :
    ∃ r ∈ G, r ∈ D := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  let D' := ZFSet.sep (fun r => r ∈ D ∨ poset.Incompat r p₀) poset.P
  have hD'M : D' ∈ M.carrier := by
    have hInc : Definable1 M.carrier (fun r => poset.Incompat r p₀) := by
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ s ∈ poset.P, poset.Le s (ρ 0) ∧ poset.Le s p₀) :=
        DefinablePred.bex_const hT poset.P_mem
          ((hLeDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
           ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec
             (hT poset.P_mem (hG.subset hp₀G))))
      exact hEx.not.of_iff fun ρ _ => by
        simp only [ForcingPoset.Incompat, ForcingPoset.Compat]
    have hD1 := (Delta0Pred.mem_const hDM 0).toDefinable.or hInc
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by rfl) poset.P_mem
  have hD'Dense : poset.IsDense D' := fun q hq => by
    by_cases hComp : poset.Compat q p₀
    · obtain ⟨s, hsP, hsq, hsp₀⟩ := hComp
      obtain ⟨r, hrD, hrs⟩ := hDense s hsP hsp₀
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hDSub hrD, Or.inl hrD⟩, poset.le_trans hrs hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hComp⟩, poset.le_refl q hq⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'M hD'Dense
  rcases (ZFSet.mem_sep.mp hrD').2 with hrD | hInc
  · exact ⟨r, hrG, hrD⟩
  · obtain ⟨s, hsG, hsr, hsp₀⟩ := hG.directed hrG hp₀G
    exact (hInc ⟨s, hG.subset hsG, hsr, hsp₀⟩).elim

/-- Every `γ ∈ ω₂^M` belongs to the domain of some condition in an `M`-generic filter `G`
for `bucketDPoset M`. -/
private lemma generic_exists_cond_with_dom (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
    ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ IsBucketDCond M.carrier D B1 B2 ∧ γ ∈ D := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M.carrier ∈ M.carrier := bucketDBaseSpace_mem
  let Dγ := ZFSet.sep (fun p => ∃ D ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ B1 ∈ bucketDBaseSpace M.carrier, ∃ B2 ∈ bucketDBaseSpace M.carrier,
        p = ZFSet.pair D (ZFSet.pair B1 B2) ∧ γ ∈ D) (bucketDPoset M.carrier).P
  have hDγM : Dγ ∈ M.carrier := by
    have hTriple : DefinablePred M.carrier (fun ρ =>
      ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hMemγ : DefinablePred M.carrier (fun ρ => γ ∈ ρ 2) :=
      ((PureDelta0.mem 0 3).toDefinablePred (M := M.carrier)).spec (hT h2M hγ)
    have hD := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
      (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and hMemγ)))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) (bucketDPoset M.carrier).P_mem
  have hDγDense : (bucketDPoset M.carrier).IsDense Dγ := fun p hp => by
    obtain ⟨q, hqP, hqp, Dq, Bq1, Bq2, rfl, hγDq⟩ := exists_bucketD_extend_domain hp hγ
    obtain ⟨D', B1', B2', hE, hCQ⟩ := mem_bucketDPoset_P.mp hqP
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hqP, Dq, hCQ.1,
      Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hγDq⟩, hqp⟩
  obtain ⟨p, hpG, hpDγ⟩ := hG.meets_dense Dγ hDγM hDγDense
  obtain ⟨hpP, D, _, B1, _, B2, _, rfl, hγD⟩ := ZFSet.mem_sep.mp hpDγ
  obtain ⟨D', B1', B2', hE, hC⟩ := mem_bucketDPoset_P.mp hpP
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
  exact ⟨D, B1, B2, hpG, hC, hγD⟩

/-- Helper for `genericBucketDBase_mk`: proves membership of the generic base graph `BG' ∈ MG`. -/
private lemma genericBucketDBase_mem (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G) (useB1 : Bool) :
    let poset := bucketDPoset M.carrier
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    let GSet := genericSet poset G
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ZFSet.sep (fun pr => ∃ α ∈ aleph2In MG, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn MG (aleph2In MG),
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      (∀ z ∈ U, ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) ∧
      (∀ p ∈ GSet, ∀ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) →
        ∀ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 → ∀ z ∈ V, z ∈ U))
    (ZFSet.prod (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG))) ∈ MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h2M : aleph2In MG ∈ MG := aleph2In_mem
  have hP2M := TransitiveModel.powersetIn_mem h2M
  let GSet := genericSet poset G
  have hGSetM : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hCM' : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ MG :=
    hSub (cntSubsetsIn_mem aleph2In_mem)
  have hBM' : bucketDBaseSpace M.carrier ∈ MG := hSub bucketDBaseSpace_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α ∈ ρ 1, ∃ n ∈ ρ 2, ∃ U ∈ ρ 3,
        (∃ q ∈ ρ 7, q = ZFSet.pair α n ∧ ρ 0 = ZFSet.pair q U) ∧
        (∀ z ∈ U, ∃ p ∈ ρ 4, ∃ D ∈ ρ 5, ∃ B1 ∈ ρ 6, ∃ B2 ∈ ρ 6,
          (∃ pr2 ∈ ρ 8, pr2 = ZFSet.pair B1 B2 ∧ p = ZFSet.pair D pr2) ∧
          ∃ V ∈ ran (if useB1 then B1 else B2),
            ∃ q ∈ ρ 7, q = ZFSet.pair α n ∧ ZFSet.pair q V ∈ (if useB1 then B1 else B2) ∧ z ∈ V) ∧
        (∀ p ∈ ρ 4, ∀ D ∈ ρ 5, ∀ B1 ∈ ρ 6, ∀ B2 ∈ ρ 6,
          ∀ pr2 ∈ ρ 8, pr2 = ZFSet.pair B1 B2 → p = ZFSet.pair D pr2 →
          ∀ V ∈ ran (if useB1 then B1 else B2),
            ∀ q ∈ ρ 7, q = ZFSet.pair α n → ZFSet.pair q V ∈ (if useB1 then B1 else B2) →
              ∀ z ∈ V, z ∈ U)) := by
    cases useB1
    · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
          (PureDelta0.bex 13
          ((PureDelta0.bex 16 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
          (PureDelta0.bex_ran 0 (PureDelta0.bex 16 ((PureDelta0.isPair 9 8 0).and
            ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.mem 6 1))))))))))).and
        (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 12
          (PureDelta0.ball 15 ((PureDelta0.isPair 2 1 0).imp ((PureDelta0.isPair 3 0 4).imp
            (PureDelta0.ball_ran 1 (PureDelta0.ball 16 ((PureDelta0.isPair 9 8 0).imp
              ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.ball 1
                (PureDelta0.mem 0 8)))))))))))))))))
    · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.bex 10 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
          (PureDelta0.bex 13
          ((PureDelta0.bex 16 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
          (PureDelta0.bex_ran 1 (PureDelta0.bex 16 ((PureDelta0.isPair 9 8 0).and
            ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.mem 6 1))))))))))).and
        (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 12
          (PureDelta0.ball 15 ((PureDelta0.isPair 2 1 0).imp ((PureDelta0.isPair 3 0 4).imp
            (PureDelta0.ball_ran 2 (PureDelta0.ball 16 ((PureDelta0.isPair 9 8 0).imp
              ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.ball 1
                (PureDelta0.mem 0 8)))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := MG)
    [aleph2In MG, ZFSet.omega, TransitiveModel.powersetIn MG (aleph2In MG), GSet,
      cntSubsetsIn M.carrier (aleph2In M.carrier), bucketDBaseSpace M.carrier,
      ZFSet.prod (aleph2In MG) ZFSet.omega,
      ZFSet.prod (bucketDBaseSpace M.carrier) (bucketDBaseSpace M.carrier)] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact h2M
    · exact hW
    · exact hP2M
    · exact hGSetM
    · exact hCM'
    · exact hBM'
    · exact TransitiveModel.prod_mem h2M hW
    · exact TransitiveModel.prod_mem hBM' hBM')
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hP2M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun n => and_congr_right fun hn =>
    exists_congr fun U => and_congr_right fun _ => ?_
  have hEqP : (∃ q ∈ ZFSet.prod (aleph2In MG) ZFSet.omega, q = ZFSet.pair α n ∧
    ρ 0 = ZFSet.pair q U) ↔
      ρ 0 = ZFSet.pair (ZFSet.pair α n) U :=
    ⟨fun ⟨q, _, hq, h0⟩ => hq ▸ h0, fun h0 =>
      ⟨ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, h0⟩⟩
  rw [hEqP]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun z => imp_congr_right fun _ => exists_congr fun p =>
      and_congr_right fun hpGSet => ?_
    have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
    constructor
    · rintro ⟨D, _, B1, _, B2, _, ⟨pr2, _, hpr2, hpE⟩, V, hVR, q, _, hq, hqV, hzV⟩
      exact ⟨D, B1, B2, hpr2 ▸ hpE, V, hVR, hq ▸ hqV, hzV⟩
    · rintro ⟨D, B1, B2, hpE, V, hVR, hqV, hzV⟩
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hpP
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hB1In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
      have hB2In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
      exact ⟨D, hC'.1, B1, hB1In, B2, hB2In,
        ⟨ZFSet.pair B1 B2, ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩, rfl, hpE⟩,
        V, hVR, ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, rfl, hqV, hzV⟩
  · refine forall_congr' fun p => imp_congr_right fun hpGSet => ?_
    have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
    constructor
    · intro h D B1 B2 hpE V hVR hqV z hzV
      obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hpP
      obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      have hB1In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
      have hB2In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
      exact h D hC'.1 B1 hB1In B2 hB2In (ZFSet.pair B1 B2)
        (ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩) rfl hpE V hVR
        (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩) rfl hqV z hzV
    · intro h D _ B1 _ B2 _ pr2 _ hpr2 hpE V hVR q _ hq hqV z hzV
      exact h D B1 B2 (hpr2 ▸ hpE) V hVR (hq ▸ hqV) z hzV

/-- Helper for `genericBucketDBase_spec`: builds the generic base function `BG' ∈ MG` and
characterizes membership in `apply BG' (α, n)`. -/
private lemma genericBucketDBase_mk (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G) (useB1 : Bool) :
    let MG := (M.extend (bucketDPoset M.carrier) hG).carrier
    letI : TransitiveModel MG := (M.extend (bucketDPoset M.carrier) hG).model
    ∃ BG' ∈ MG,
      ZFSet.IsFunc (ZFSet.prod (aleph2In MG) ZFSet.omega)
        (TransitiveModel.powersetIn MG (aleph2In MG)) BG' ∧
      (∀ α ∈ aleph2In MG, ∀ n ∈ ZFSet.omega, ∀ z, z ∈ apply BG' (ZFSet.pair α n) ↔
        ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ α ∈ D ∧
          z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n)) := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hClosed := bucketDPoset_countablyClosed (M := M.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  have h2M : aleph2In MG ∈ MG := aleph2In_mem
  have hP2M := TransitiveModel.powersetIn_mem h2M
  let GSet := genericSet poset G
  have hGSetM : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  let BG' := ZFSet.sep (fun pr => ∃ α ∈ aleph2In MG, ∃ n ∈ ZFSet.omega,
      ∃ U ∈ TransitiveModel.powersetIn MG (aleph2In MG),
      pr = ZFSet.pair (ZFSet.pair α n) U ∧
      (∀ z ∈ U, ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) ∧
      (∀ p ∈ GSet, ∀ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) →
        ∀ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 → ∀ z ∈ V, z ∈ U))
    (ZFSet.prod (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG)))
  have hBG'M : BG' ∈ MG := genericBucketDBase_mem M hG useB1
  have hCondOfG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      IsBucketDCond M.carrier D B1 B2 := by
    intro D B1 B2 hpG
    obtain ⟨D', B1', B2', hE, hC⟩ := mem_bucketDPoset_P.mp (hG.subset hpG)
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC
  have hSelBase : ∀ D B1 B2, IsBucketDCond M.carrier D B1 B2 →
      IsLeftSepBase M.carrier (if useB1 then ∅ else limitOrdsOmega2 M.carrier) D (Sel B1 B2) := by
    intro D B1 B2 hC; cases useB1 <;> dsimp only [Sel]
    · exact hC.2.2.2.2
    · exact hC.2.2.2.1
  have hBG'Func : ZFSet.IsFunc (ZFSet.prod (aleph2In MG) ZFSet.omega)
      (TransitiveModel.powersetIn MG (aleph2In MG)) BG' := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    let U := ZFSet.sep (fun z => ∃ p ∈ GSet, ∃ D B1 B2, p = ZFSet.pair D (ZFSet.pair B1 B2) ∧
        ∃ V ∈ ran (Sel B1 B2), ZFSet.pair (ZFSet.pair α n) V ∈ Sel B1 B2 ∧ z ∈ V) (aleph2In MG)
    have hUM : U ∈ MG := by
      have hCM' : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ MG :=
        hSub (cntSubsetsIn_mem aleph2In_mem)
      have hBM' : bucketDBaseSpace M.carrier ∈ MG := hSub bucketDBaseSpace_mem
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ∃ B1 ∈ ρ 3, ∃ B2 ∈ ρ 3,
            (∃ pr2 ∈ ρ 5, pr2 = ZFSet.pair B1 B2 ∧ p = ZFSet.pair D pr2) ∧
            ∃ V ∈ ran (if useB1 then B1 else B2),
              ZFSet.pair (ρ 4) V ∈ (if useB1 then B1 else B2) ∧ ρ 0 ∈ V) := by
        cases useB1
        · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
            (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 9 0 1).and (PureDelta0.mem 5 0)))))))
        · exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 3 0 4))).and
            (PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 9 0 2).and (PureDelta0.mem 5 0)))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [GSet, cntSubsetsIn M.carrier (aleph2In M.carrier), bucketDBaseSpace M.carrier,
          ZFSet.pair α n, ZFSet.prod (bucketDBaseSpace M.carrier) (bucketDBaseSpace M.carrier)]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hGSetM
          · exact hCM'
          · exact hBM'
          · exact TransitiveModel.pair_mem (hT h2M hα) (hT hW hn)
          · exact TransitiveModel.prod_mem hBM' hBM')
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h2M
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Sel]
      refine exists_congr fun p => and_congr_right fun hpGSet => ?_
      have hpP : p ∈ poset.P := hG.subset ((mem_genericSet hG.subset).mp hpGSet)
      constructor
      · rintro ⟨D, _, B1, _, B2, _, ⟨pr2, _, hpr2, hpE⟩, V, hVR, hqV, hzV⟩
        exact ⟨D, B1, B2, hpr2 ▸ hpE, V, hVR, hqV, hzV⟩
      · rintro ⟨D, B1, B2, hpE, V, hVR, hqV, hzV⟩
        obtain ⟨D', B1', B2', hE', hC'⟩ := mem_bucketDPoset_P.mp hpP
        obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp (hpE.symm.trans hE')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hB1In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.1 hC'.2.2.2.1
        have hB2In := mem_bucketDBaseSpace_of_isLeftSepBase hC'.1 hC'.2.2.1 hC'.2.2.2.2
        exact ⟨D, hC'.1, B1, hB1In, B2, hB2In,
          ⟨ZFSet.pair B1 B2, ZFSet.pair_mem_prod.mpr ⟨hB1In, hB2In⟩, rfl, hpE⟩, V, hVR, hqV, hzV⟩
    have hUPow : U ∈ TransitiveModel.powersetIn MG (aleph2In MG) :=
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨hUM, ZFSet.sep_subset⟩
    refine ⟨U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hUPow⟩, α, hα, n, hn, U, hUPow, rfl,
      fun z hz => (ZFSet.mem_sep.mp hz).2, fun p hpGSet D B1 B2 hpE V hVR hqV z hzV => ?_⟩,
      fun U' hU' => ?_⟩
    · have hC := hCondOfG D B1 B2 (hpE ▸ (mem_genericSet hG.subset).mp hpGSet)
      have hBase := hSelBase D B1 B2 hC
      obtain ⟨hDM, hDSub, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC.1
      have hVSub :=
        ((TransitiveModel.mem_powersetIn hDM).mp (ZFSet.pair_mem_prod.mp (hBase.1.1 hqV)).2).2
      exact ZFSet.mem_sep.mpr ⟨hAleph2Eq.symm ▸ hDSub (hVSub hzV), p, hpGSet, D, B1, B2, hpE, V,
        hVR, hqV, hzV⟩
    · obtain ⟨_, _, _, _, _, U1, hU1Pow, hE, hF, hB⟩ := ZFSet.mem_sep.mp hU'
      obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
      have hU1Sub := ((TransitiveModel.mem_powersetIn h2M).mp hU1Pow).2
      ext z; rw [ZFSet.mem_sep]
      exact ⟨fun hz => ⟨hU1Sub hz, hF z hz⟩,
        fun ⟨_, p, hpGSet, D, B1, B2, hpE, V, hVR, hqV, hzV⟩ =>
          hB p hpGSet D B1 B2 hpE V hVR hqV z hzV⟩
  refine ⟨BG', hBG'M, hBG'Func, fun α hα n hn z => ?_⟩
  have hP := pair_apply_mem (isFunction_of_isFunc hBG'Func)
    (dom_eq_of_isFunc hBG'Func ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩)
  obtain ⟨_, _, _, _, _, U, _, hE, hF, hB⟩ := ZFSet.mem_sep.mp hP
  obtain ⟨hPr, hUEq⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  rw [← hUEq] at hF hB
  constructor
  · intro hz
    obtain ⟨p, hpGSet, D, B1, B2, hpE, V, _, hqV, hzV⟩ := hF z hz
    have hpG : ZFSet.pair D (ZFSet.pair B1 B2) ∈ G := hpE ▸ (mem_genericSet hG.subset).mp hpGSet
    have hBase := hSelBase D B1 B2 (hCondOfG D B1 B2 hpG)
    have hαD : α ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hBase.1.1 hqV)).1).1
    have hVEq := apply_eq_of_mem (isFunction_of_isFunc hBase.1) hqV
    exact ⟨D, B1, B2, hpG, hαD, hVEq ▸ hzV⟩
  · rintro ⟨D, B1, B2, hpG, hαD, hzV⟩
    have hBase := hSelBase D B1 B2 (hCondOfG D B1 B2 hpG)
    have hqV := pair_apply_mem (isFunction_of_isFunc hBase.1)
      (dom_eq_of_isFunc hBase.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩)
    exact hB _ ((mem_genericSet hG.subset).mpr hpG) D B1 B2 rfl _ (mem_ran.mpr ⟨_, hqV⟩) hqV z hzV

/-- Construct the generic base `B1G` (when `useB1 = true`) or `B2G`
  (when `useB1 = false`) in `M[G]`,
and prove `IsFirstCountableOmegaTwoBaseIn MG BkG` plus the exact
  restriction/monotonicity/disjointness
bridges to conditions in `G` (and `HasClosedDiscreteAleph2In MG B2G` when `useB1 = false`). -/
private lemma genericBucketDBase_spec (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G) (useB1 : Bool) :
    let MG := (M.extend (bucketDPoset M.carrier) hG).carrier
    letI : TransitiveModel MG := (M.extend (bucketDPoset M.carrier) hG).model
    ∃ BG ∈ MG,
      IsFirstCountableOmegaTwoBaseIn MG BG ∧
      (∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ∀ z, z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n) →
          z ∈ apply BG (ZFSet.pair α n)) ∧
      (∀ α ∈ aleph2In MG, ∀ n ∈ ZFSet.omega, ∀ z, z ∈ apply BG (ZFSet.pair α n) ↔
        ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ α ∈ D ∧
          z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n)) ∧
      (useB1 = false → HasClosedDiscreteAleph2In MG BG) := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed := bucketDPoset_countablyClosed (M := M.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  obtain ⟨BG', hBG'M, hBG'Func, hMemBG⟩ := genericBucketDBase_mk M hGCH hG useB1
  have hCondOfG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      IsBucketDCond M.carrier D B1 B2 := by
    intro D B1 B2 hpG
    obtain ⟨D', B1', B2', hE, hC⟩ := mem_bucketDPoset_P.mp (hG.subset hpG)
    obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hC
  have hSelBase : ∀ D B1 B2, IsBucketDCond M.carrier D B1 B2 →
      IsLeftSepBase M.carrier (if useB1 then ∅ else limitOrdsOmega2 M.carrier) D (Sel B1 B2) := by
    intro D B1 B2 hC; cases useB1 <;> dsimp only [Sel]
    · exact hC.2.2.2.2
    · exact hC.2.2.2.1
  have hSelLe : ∀ Dp Bp1 Bp2 Dq Bq1 Bq2,
      poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) →
      LeftSepLe Dp (Sel Bp1 Bp2) Dq (Sel Bq1 Bq2) := by
    intro Dp Bp1 Bp2 Dq Bq1 Bq2 hLe
    rw [le_bucketDPoset_iff] at hLe
    cases useB1 <;> dsimp only [Sel]
    · exact hLe.2.2.2
    · exact hLe.2.2.1
  -- Helper: restriction, inclusion, and disjointness lift from any `p ∈ G` to `BG'`!
  have hRestr : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z ∈ D, z ∈ apply BG' (ZFSet.pair α n) ↔ z ∈ apply (Sel B1 B2) (ZFSet.pair α n) := by
    intro D B1 B2 hpG α hαD n hn z hzD
    have hα2 : α ∈ aleph2In MG := hAleph2Eq.symm ▸
      ((mem_cntSubsetsIn aleph2In_mem).mp (hCondOfG D B1 B2 hpG).1).2.1 hαD
    rw [hMemBG α hα2 n hn z]
    refine ⟨?_, fun hz => ⟨D, B1, B2, hpG, hαD, hz⟩⟩
    rintro ⟨Dq, Bq1, Bq2, hqG, hαDq, hzQ⟩
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_bucketDPoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 hrp
    have hLq := hSelLe Dq Bq1 Bq2 Dr Br1 Br2 hrq
    have hzR : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α n) :=
      (ZFSet.mem_inter.mp ((hLq.2.1 α hαDq n hn).symm ▸ hzQ)).1
    exact (hLp.2.1 α hαD n hn) ▸ ZFSet.mem_inter.mpr ⟨hzR, hzD⟩
  have hLiftInc : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, ∀ m ∈ ZFSet.omega,
      apply (Sel B1 B2) (ZFSet.pair β m) ⊆ apply (Sel B1 B2) (ZFSet.pair α n) →
      apply BG' (ZFSet.pair β m) ⊆ apply BG' (ZFSet.pair α n) := by
    intro D B1 B2 hpG α hαD n hn β hβD m hm hInc z hz
    have hC := hCondOfG D B1 B2 hpG
    have hSub2 := ((mem_cntSubsetsIn aleph2In_mem).mp hC.1).2.1
    obtain ⟨Dq, Bq1, Bq2, hqG, hβDq, hzQ⟩ := (hMemBG β (hAleph2Eq.symm ▸ hSub2 hβD) m hm z).mp hz
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_bucketDPoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 hrp
    have hLq := hSelLe Dq Bq1 Bq2 Dr Br1 Br2 hrq
    have hzR : z ∈ apply (Sel Br1 Br2) (ZFSet.pair β m) :=
      (ZFSet.mem_inter.mp ((hLq.2.1 β hβDq m hm).symm ▸ hzQ)).1
    exact (hMemBG α (hAleph2Eq.symm ▸ hSub2 hαD) n hn z).mpr
      ⟨Dr, Br1, Br2, hrG, hLp.1 hαD, hLp.2.2.1 α hαD n hn β hβD m hm hInc hzR⟩
  have hLiftDisj : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, ∀ m ∈ ZFSet.omega,
      apply (Sel B1 B2) (ZFSet.pair β m) ∩ apply (Sel B1 B2) (ZFSet.pair α n) = ∅ →
      apply BG' (ZFSet.pair β m) ∩ apply BG' (ZFSet.pair α n) = ∅ := by
    intro D B1 B2 hpG α hαD n hn β hβD m hm hDisj
    have hC := hCondOfG D B1 B2 hpG
    have hSub2 := ((mem_cntSubsetsIn aleph2In_mem).mp hC.1).2.1
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    intro hz1 hz2
    obtain ⟨D1, B1a, B1b, h1G, hβ1, hzm⟩ := (hMemBG β (hAleph2Eq.symm ▸ hSub2 hβD) m hm z).mp hz1
    obtain ⟨D2, B2a, B2b, h2G, hα2, hzn⟩ := (hMemBG α (hAleph2Eq.symm ▸ hSub2 hαD) n hn z).mp hz2
    obtain ⟨r1, hr1G, hr1p, hr11⟩ := hG.directed hpG h1G
    obtain ⟨r, hrG, hrr1, hrr2⟩ := hG.directed hr1G h2G
    obtain ⟨Dr, Br1, Br2, rfl, _⟩ := mem_bucketDPoset_P.mp (hG.subset hrG)
    have hLp := hSelLe D B1 B2 Dr Br1 Br2 (poset.le_trans hrr1 hr1p)
    have hL1 := hSelLe D1 B1a B1b Dr Br1 Br2 (poset.le_trans hrr1 hr11)
    have hL2 := hSelLe D2 B2a B2b Dr Br1 Br2 hrr2
    have h1r : z ∈ apply (Sel Br1 Br2) (ZFSet.pair β m) :=
      (ZFSet.mem_inter.mp ((hL1.2.1 β hβ1 m hm).symm ▸ hzm)).1
    have h2r : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α n) :=
      (ZFSet.mem_inter.mp ((hL2.2.1 α hα2 n hn).symm ▸ hzn)).1
    exact ZFSet.notMem_empty z (hLp.2.2.2 α hαD n hn β hβD m hm hDisj ▸ ZFSet.mem_inter.mpr ⟨h1r,
      h2r⟩)
  -- Helper: given any two points `α, β ∈ ω₂^MG`, find a single `p ∈ G` with `α, β ∈ D_p`!
  have hPairInG : ∀ α ∈ aleph2In MG, ∀ β ∈ aleph2In MG,
      ∃ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G ∧ IsBucketDCond M.carrier D B1 B2 ∧ α ∈ D ∧
        β ∈ D := by
    intro α hα β hβ
    obtain ⟨D1, B1a, B1b, h1G, _, hα1⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    obtain ⟨D2, B2a, B2b, h2G, _, hβ2⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hβ)
    obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed h1G h2G
    obtain ⟨Dr, Br1, Br2, rfl, hCR⟩ := mem_bucketDPoset_P.mp (hG.subset hrG)
    exact ⟨Dr, Br1, Br2, hrG, hCR, (hSelLe D1 B1a B1b Dr Br1 Br2 hr1).1 hα1,
      (hSelLe D2 B2a B2b Dr Br1 Br2 hr2).1 hβ2⟩
  refine ⟨BG', hBG'M, ⟨hBG'Func, ?_, ?_, ?_, ?_, ?_⟩, ?_, hMemBG, ?_⟩
  · -- `α ∈ BG'(α, n)`
    intro α hα n hn
    obtain ⟨D, B1, B2, hpG, hC, hαD⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    exact (hMemBG α hα n hn α).mpr ⟨D, B1, B2, hpG, hαD, (hSelBase D B1 B2 hC).2.1 α hαD n hn⟩
  · -- `BG'(α, n+1) ⊆ BG'(α, n)`
    intro α hα n hn
    obtain ⟨D, B1, B2, hpG, hC, hαD⟩ := generic_exists_cond_with_dom M hG (hAleph2Eq ▸ hα)
    exact hLiftInc D B1 B2 hpG α hαD n hn α hαD (zfSucc n) (zfSucc_mem_omega hn)
      ((hSelBase D B1 B2 hC).2.2.2.1 α hαD n hn).1
  · -- Openness
    intro α hα n hn β hβU
    obtain ⟨D, B1, B2, hpG, hαD, hβP⟩ := (hMemBG α hα n hn β).mp hβU
    have hC := hCondOfG D B1 B2 hpG
    have hBase := hSelBase D B1 B2 hC
    obtain ⟨hDM, _, _⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hC.1
    have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hBase.1 (ZFSet.pair_mem_prod.mpr ⟨hαD, hn⟩))).2 hβP
    obtain ⟨m, hm, hInc⟩ := hBase.2.2.2.2.2.1 α hαD n hn β hβP
    exact ⟨m, hm, hLiftInc D B1 B2 hpG α hαD n hn β hβD m hm hInc⟩
  · -- Closedness
    intro α hα n hn β hβ2 hβNot
    obtain ⟨D, B1, B2, hpG, hC, hαD, hβD⟩ := hPairInG α hα β hβ2
    have hNotP : β ∉ apply (Sel B1 B2) (ZFSet.pair α n) := fun h =>
      hβNot ((hMemBG α hα n hn β).mpr ⟨D, B1, B2, hpG, hαD, h⟩)
    obtain ⟨m, hm, hDisj⟩ := (hSelBase D B1 B2 hC).2.2.2.2.2.2.1 α hαD n hn β hβD hNotP
    exact ⟨m, hm, hLiftDisj D B1 B2 hpG α hαD n hn β hβD m hm hDisj⟩
  · -- Hausdorff
    intro α hα β hβ hne
    obtain ⟨D, B1, B2, hpG, hC, hαD, hβD⟩ := hPairInG α hα β hβ
    obtain ⟨n, hn, hNot⟩ := (hSelBase D B1 B2 hC).2.2.2.2.1 α hαD β hβD hne
    exact ⟨n, hn, fun hIn => hNot ((hRestr D B1 B2 hpG α hαD n hn β hβD).mp hIn)⟩
  · -- Inclusion from `p ∈ G`
    intro D B1 B2 hpG α hαD n hn z hz
    have hα2 : α ∈ aleph2In MG := hAleph2Eq.symm ▸
      ((mem_cntSubsetsIn aleph2In_mem).mp (hCondOfG D B1 B2 hpG).1).2.1 hαD
    exact (hMemBG α hα2 n hn z).mpr ⟨D, B1, B2, hpG, hαD, hz⟩
  · -- `HasClosedDiscreteAleph2In MG BG'` when `useB1 = false`!
    intro hFalse; subst hFalse
    refine ⟨limitOrdsOmega2 M.carrier, hSub limitOrdsOmega2_mem,
      fun x hx => hAleph2Eq.symm ▸ (ZFSet.mem_sep.mp hx).1, ?_, ?_⟩
    · obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_aleph2_limitOrdsOmega2 (M := M.carrier)
      exact ⟨f, hSub hfM, hAleph2Eq.symm ▸ hfInj⟩
    · intro α hα
      refine ⟨∅, ZFSet.omega_zero, fun β hβE hβU => ?_⟩
      obtain ⟨D, B1, B2, hpG, hαD, hβP⟩ := (hMemBG α hα ∅ ZFSet.omega_zero β).mp hβU
      exact (hCondOfG D B1 B2 hpG).2.2.2.2.2.2.2.2.2.2.2 α hαD ∅ ZFSet.omega_zero β hβP hβE

/-- Helper for `genericBucketDBase_cellularity`: in Case 2 (every `(α, n)` is forced below a
bound `b ∈ ω₂^M`), computes a uniform bound `B ∈ ω₂^M` over `γStar × ω`. -/
private lemma genericBucketDBase_cellularity_bound (M : CTM.{u})
    {τ s γStar : ZFSet.{u}} (hτM : τ ∈ M.carrier) (hsP : s ∈ (bucketDPoset M.carrier).P)
    (hγStar2 : γStar ∈ aleph2In M.carrier)
    (hUnb : ∀ α ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      ∃ b ∈ aleph2In M.carrier, ∀ ξ ∈ aleph2In M.carrier, b ∈ ξ →
        ∀ q ∈ (bucketDPoset M.carrier).P, (bucketDPoset M.carrier).Le q s →
          ¬ ForcesMem (bucketDPoset M.carrier) q
              (check (bucketDPoset M.carrier).one (ZFSet.pair ξ (ZFSet.pair α n))) τ) :
    ∃ B ∈ aleph2In M.carrier, ∀ α ∈ γStar, ∀ n ∈ ZFSet.omega,
      ∀ q ∈ (bucketDPoset M.carrier).P, (bucketDPoset M.carrier).Le q s →
        ¬ ForcesMem (bucketDPoset M.carrier) q
            (check (bucketDPoset M.carrier).one (ZFSet.pair (zfSucc B) (ZFSet.pair α n))) τ := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hsM : s ∈ M.carrier := hT hPM hsP
  have hγStarM : γStar ∈ M.carrier := hT h2M hγStar2
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let GW := ZFSet.prod γStar ZFSet.omega
  have hGWM : GW ∈ M.carrier := TransitiveModel.prod_mem hγStarM hW
  have hBoundDef : DefinablePred M.carrier (fun ρ =>
      ∀ ξ ∈ aleph2In M.carrier, ρ 2 ∈ ξ →
        ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ (ρ 0) (ρ 1)) := by
    have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hExQ := (DefinablePred.bex_const hT hPM
      (hLeS.and (hFValDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))).not
    have hAll := DefinablePred.ball_const hT h2M
      (((PureDelta0.mem 3 0).toDefinablePred (M := M.carrier)).imp hExQ)
    exact hAll.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let bFunc := ZFSet.sep (fun pr => ∃ α ∈ γStar, ∃ n ∈ ZFSet.omega, ∃ b ∈ aleph2In M.carrier,
      pr = ZFSet.pair (ZFSet.pair α n) b ∧
      (∀ ξ ∈ aleph2In M.carrier, b ∈ ξ → ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n) ∧
      ∀ b' ∈ b, ∃ ξ ∈ aleph2In M.carrier, b' ∈ ξ ∧ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n)
    (ZFSet.prod GW (aleph2In M.carrier))
  have hbFuncM : bFunc ∈ M.carrier := by
    have hNotMin : DefinablePred M.carrier (fun ρ =>
        ∀ b' ∈ M.carrier, b' ∈ ρ 0 → ¬ (∀ ξ ∈ aleph2In M.carrier, b' ∈ ξ →
          ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ (ρ 2) (ρ 1))) :=
      (DefinablePred.all (((PureDelta0.mem 0 1).toDefinablePred (M := M.carrier)).imp
        (hBoundDef.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).not)).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := DefinablePred.bex_const hT hγStarM (DefinablePred.bex_const hT hW
      (DefinablePred.bex_const hT h2M
        ((DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 2 0).and
          (Delta0Pred.isPair hT hNe 0 1 4)).toDefinable)).and
        ((hBoundDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and hNotMin))))
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hGWM h2M)
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun α => and_congr_right fun hα => exists_congr fun n =>
      and_congr_right fun hn => exists_congr fun b => and_congr_right fun hb => and_congr ?_
        (and_congr_right fun _ => ?_)
    · exact ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0, fun h0 =>
        ⟨ZFSet.pair α n, TransitiveModel.pair_mem (hT hγStarM hα) (hT hW hn), rfl, h0⟩⟩
    · refine forall_congr' fun b' => ⟨fun h hb' => ?_, fun h _ hb' hAll => ?_⟩
      · have hNeg := h (hT (hT h2M hb) hb') hb'
        push Not at hNeg; exact hNeg
      · obtain ⟨ξ, hξ2, hb'ξ, q, hqP, hqs, hqF⟩ := h hb'
        exact hAll ξ hξ2 hb'ξ ⟨q, hqP, hqs, hqF⟩
  have hbFuncF : ZFSet.IsFunc GW (aleph2In M.carrier) bFunc := ⟨ZFSet.sep_subset, fun pr hpr => by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hα2 : α ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive.mem_trans hα hγStar2
    let BSet : Set Ordinal.{u} := { γ | ∃ b ∈ aleph2In M.carrier, γ = b.rank ∧
      ∀ ξ ∈ aleph2In M.carrier, b ∈ ξ → ¬ ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n }
    have hBNe : BSet.Nonempty := by
      obtain ⟨b, hb2, hbAll⟩ := hUnb α hα2 n hn
      exact ⟨b.rank, b, hb2, rfl, fun ξ hξ hbξ ⟨q, hqP, hqs, hqF⟩ => hbAll ξ hξ hbξ q hqP hqs hqF⟩
    obtain ⟨b0, hb02, hb0R, hb0All⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) BSet hBNe
    have hb0Min : ∀ b' ∈ b0, ∃ ξ ∈ aleph2In M.carrier, b' ∈ ξ ∧
        ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ α n := fun b' hb' => by
      by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) BSet
        ⟨b', isOrdinal_aleph2In.isTransitive.mem_trans hb' hb02, rfl,
          fun ξ hξ hb'ξ ⟨q, hqP, hqs, hqF⟩ => hNo ξ hξ hb'ξ q hqP hqs hqF⟩
        (hb0R ▸ ZFSet.rank_lt_of_mem hb')
    refine ⟨b0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hb02⟩, α, hα, n, hn, b0, hb02,
      rfl, hb0All, hb0Min⟩, fun b1 hb1 => ?_⟩
    obtain ⟨_, _, _, _, _, _, hb12, hE, hb1All, hb1Min⟩ := ZFSet.mem_sep.mp hb1
    obtain ⟨hPr, rfl⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hb12)
        (isOrdinal_aleph2In.mem hb02) with hlt | hEq | hgt
    · obtain ⟨ξ, hξ, hb1ξ, hEx⟩ := hb0Min b1 hlt; exact (hb1All ξ hξ hb1ξ hEx).elim
    · exact hEq
    · obtain ⟨ξ, hξ, hb0ξ, hEx⟩ := hb1Min b0 hgt; exact (hb0All ξ hξ hb0ξ hEx).elim⟩
  have hGWInj1 : HasInjectionIn M.carrier GW (aleph1In M.carrier) :=
    hasInjectionIn_trans hGWM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hγStarM hW h1M h1M (hasInjectionIn_of_mem_cardSuccIn h1M hγStar2)
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hRanInj1 : HasInjectionIn M.carrier (ran bFunc) (aleph1In M.carrier) :=
    hasInjectionIn_trans (ran_mem hbFuncM) hGWM h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hbFuncM) hGWM
        ⟨bFunc, hbFuncM, ⟨⟨fun pr hpr =>
          let ⟨a, ha, b, _, hE⟩ := ZFSet.mem_prod.mp (hbFuncF.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hE ▸ hpr⟩⟩, hbFuncF.2⟩,
          fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
            ⟨a, (ZFSet.pair_mem_prod.mp (hbFuncF.1 hab)).1, hab⟩⟩⟩)
      hGWInj1
  have hRanSub2 : ran bFunc ⊆ aleph2In M.carrier := fun b hb => by
    obtain ⟨a, hab⟩ := mem_ran.mp hb; exact (ZFSet.pair_mem_prod.mp (hbFuncF.1 hab)).2
  obtain ⟨B, hB2, hBBound⟩ :=
    exists_bound_of_aleph1_subset_aleph2 (ran_mem hbFuncM) hRanSub2 hRanInj1
  refine ⟨B, hB2, fun α hα n hn q hqP hqs hqF => ?_⟩
  have hξ22 : zfSucc B ∈ aleph2In M.carrier :=
    zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hB2
  have hpGW : ZFSet.pair α n ∈ GW := ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
  have hPb := pair_apply_mem (isFunction_of_isFunc hbFuncF) (dom_eq_of_isFunc hbFuncF ▸ hpGW)
  have hbLtξ2 : apply bFunc (ZFSet.pair α n) ∈ zfSucc B :=
    mem_zfSucc.mpr (Or.inr (hBBound _ (mem_ran.mpr ⟨_, hPb⟩)))
  obtain ⟨_, _, _, _, _, _, _, hE, hbAll, _⟩ := ZFSet.mem_sep.mp hPb
  obtain ⟨hPr, hBE⟩ := ZFSet.pair_inj.mp hE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
  exact hbAll (zfSucc B) hξ22 (hBE ▸ hbLtξ2) ⟨q, hqP, hqs, hqF⟩

/-- Helper for `genericBucketDBase_cellularity_dense`: Case 1 where some `(α*, n*)` occurs for
unboundedly many `ξ ∈ ω₂^M` below `s`. -/
private lemma genericBucketDBase_cellularity_case1 (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (useB1 : Bool) {τ s αs ns : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hsP : s ∈ (bucketDPoset M.carrier).P)
    (hαs2 : αs ∈ aleph2In M.carrier) (hnsW : ns ∈ ZFSet.omega)
    (hUnbS : ∀ b ∈ aleph2In M.carrier, ∃ ξ ∈ aleph2In M.carrier, b ∈ ξ ∧
      ∃ q ∈ (bucketDPoset M.carrier).P, (bucketDPoset M.carrier).Le q s ∧
        ForcesMem (bucketDPoset M.carrier) q
          (check (bucketDPoset M.carrier).one (ZFSet.pair ξ (ZFSet.pair αs ns))) τ) :
    let poset := bucketDPoset M.carrier
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ∃ Dr Br1 Br2, IsBucketDCond M.carrier Dr Br1 Br2 ∧
      poset.Le (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) s ∧
      ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ Dr, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ Dr, ∃ n2 ∈ ZFSet.omega,
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ1 (ZFSet.pair α1 n1))) τ ∧
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ2 (ZFSet.pair α2 n2))) τ ∧
        ∃ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) ∧
          z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M.carrier ∈ M.carrier := bucketDBaseSpace_mem
  have hsM : s ∈ M.carrier := hT poset.P_mem hsP
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let Pred1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ n =>
    poset.Le q s ∧ FVal q ξ αs ns ∧ n = ∅ ∧
    ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
    ∃ B1 ∈ bucketDBaseSpace M.carrier, ∃ B2 ∈ bucketDBaseSpace M.carrier,
      q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ αs ∈ Dq ∧ ξ ∈ Dq
  have hPred1Def : Definable3 M.carrier Pred1 := by
    have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hFValS : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) αs ns) :=
      (((hFValDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec
        (hT h2M hαs2)).spec (hT hW hnsW)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := hLeS.and (hFValS.and
      ((Delta0Pred.eq_const (TransitiveModel.empty_mem M.carrier) 2).toDefinable.and
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          ((((PureDelta0.mem 0 3).toDefinablePred (M := M.carrier)).spec (hT h2M hαs2)).and
           ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred1]
  obtain ⟨γStar, hγStar2, hRefl1⟩ := exists_bucketD_reflection_chain hGCH hPred1Def
  obtain ⟨ξ2, hξ22, hStarLt, q0, hq0P, hq0s, hq0F⟩ := hUnbS γStar hγStar2
  obtain ⟨q1, hq1P, hq1q0, D1, B1a, B1b, hq1Eq, hαsD1⟩ := exists_bucketD_extend_domain hq0P hαs2
  obtain ⟨q2, hq2P, hq2q1, Dq, Bq1, Bq2, rfl, hξ2Dq⟩ := exists_bucketD_extend_domain hq1P hξ22
  have hq2s : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s :=
    poset.le_trans hq2q1 (poset.le_trans hq1q0 hq0s)
  have hq2F : FVal (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 αs ns :=
    ForcesMem.mono hq0F (poset.le_trans hq2q1 hq1q0)
  obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_bucketDPoset_P.mp hq2P
  obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
  have hαsDq : αs ∈ Dq := by
    rw [hq1Eq, le_bucketDPoset_iff] at hq2q1; exact hq2q1.2.2.1.1 hαsD1
  have hξ2NStar : ξ2 ∉ γStar := fun hIn =>
    ZFSet.mem_irrefl γStar ((isOrdinal_aleph2In.mem hγStar2).isTransitive.mem_trans hStarLt hIn)
  have hPrQ : Pred1 (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 ∅ :=
    ⟨hq2s, hq2F, rfl, Dq, hCQ.1,
      Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
      Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hαsDq, hξ2Dq⟩
  obtain ⟨Dp, Bp1, Bp2, ξ1, φ, hCP, hDpStar, hPrP, hξ1Dp, _, _, hφBij,
    hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, _⟩ :=
    hRefl1 Dq Bq1 Bq2 ξ2 ∅ hCQ hξ2Dq hξ2NStar ZFSet.omega_zero hPrQ
  have hξ1Ne : ξ1 ≠ ξ2 := fun hEq => hξ2NStar (hDpStar (hEq ▸ hξ1Dp))
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, _⟩ := bucketD_amalgamate hCP hCQ h0M h0M h0M h0M
    hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2 (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩)
  obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
  obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
  have hαsDr : αs ∈ Dp ∪ Dq := ZFSet.mem_union.mpr (Or.inr hαsDq)
  have hαsInU : αs ∈ apply (if useB1 then Br1 else Br2) (ZFSet.pair αs ns) := by
    cases useB1
    · exact hCR.2.2.2.2.2.1 αs hαsDr ns hnsW
    · exact hCR.2.2.2.1.2.1 αs hαsDr ns hnsW
  exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hq2s,
    ξ1, ((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hξ1Dp, ξ2, hξ22, hξ1Ne,
    αs, hαsDr, ns, hnsW, αs, hαsDr, ns, hnsW,
    ForcesMem.mono hPrP.2.1 hrLeP, ForcesMem.mono hq2F hrLeQ, αs, hαsDr, hαsInU, hαsInU⟩

/-- Helper for `genericBucketDBase_cellularity`: proves density of `Dhit` below `p₀` by splitting
into Case 1 (repeated pair `(α*, n*)`) and Case 2 (bounded pairs, targeted amalgamation). -/
private lemma genericBucketDBase_cellularity_dense (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (useB1 : Bool) {τ p₀ s : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (bucketDPoset M.carrier).P τ)
    (hp₀P : p₀ ∈ (bucketDPoset M.carrier).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}}, IsGeneric (bucketDPoset M.carrier) G' → p₀ ∈ G' →
      ZFSet.IsFunc (aleph2In M.carrier) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (val G' τ))
    (hsP : s ∈ (bucketDPoset M.carrier).P) (hsp₀ : (bucketDPoset M.carrier).Le s p₀) :
    let poset := bucketDPoset M.carrier
    let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
    ∃ Dr Br1 Br2, IsBucketDCond M.carrier Dr Br1 Br2 ∧
      poset.Le (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) s ∧
      ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ Dr, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ Dr, ∃ n2 ∈ ZFSet.omega,
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ1 (ZFSet.pair α1 n1))) τ ∧
        ForcesMem poset (ZFSet.pair Dr (ZFSet.pair Br1 Br2))
          (check poset.one (ZFSet.pair ξ2 (ZFSet.pair α2 n2))) τ ∧
        ∃ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) ∧
          z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M.carrier ∈ M.carrier := bucketDBaseSpace_mem
  have hsM : s ∈ M.carrier := hT hPM hsP
  have hLeDef : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) (ρ 1)) :=
    (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  have hLeS : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) s) :=
    ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hsM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  by_cases hUnb : ∃ αs ∈ aleph2In M.carrier, ∃ ns ∈ ZFSet.omega,
      ∀ b ∈ aleph2In M.carrier, ∃ ξ ∈ aleph2In M.carrier, b ∈ ξ ∧
        ∃ q ∈ poset.P, poset.Le q s ∧ FVal q ξ αs ns
  · obtain ⟨αs, hαs2, ns, hnsW, hUnbS⟩ := hUnb
    exact genericBucketDBase_cellularity_case1 M hGCH useB1 hτM hsP hαs2 hnsW hUnbS
  · push Not at hUnb
    let Pred2 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q α n =>
      poset.Le q s ∧ (∃ ξ ∈ aleph2In M.carrier, FVal q ξ α n) ∧
      ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ B1 ∈ bucketDBaseSpace M.carrier, ∃ B2 ∈ bucketDBaseSpace M.carrier,
        q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ α ∈ Dq
    have hPred2Def : Definable3 M.carrier Pred2 := by
      have hExξ : DefinablePred M.carrier (fun ρ =>
        ∃ ξ ∈ aleph2In M.carrier, FVal (ρ 0) ξ (ρ 1) (ρ 2)) :=
        (DefinablePred.bex_const hT h2M
          (hFValDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | n => n))).of_iff fun _ _ =>
            by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hD := hLeS.and (hExξ.and
        (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
             ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))
      exact hD.of_iff fun _ _ =>
        by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred2]
    obtain ⟨γStar, hγStar2, hRefl2⟩ := exists_bucketD_reflection_chain hGCH hPred2Def
    obtain ⟨B, hB2, hBNot⟩ := genericBucketDBase_cellularity_bound M hτM hsP hγStar2 hUnb
    let ξ2 := zfSucc B
    have hξ22 : ξ2 ∈ aleph2In M.carrier :=
      zfSucc_mem_of_isCard h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hB2
    -- Decide `τ(ξ2̌) = (α2̌, n2̌)` below `s`!
    obtain ⟨q0, hq0P, hq0s, α2, hα22, n2, hn2W, hq0F⟩ :
        ∃ q ∈ poset.P, poset.Le q s ∧ ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega, FVal q ξ2 α n :=
          by
      obtain ⟨G', hG', hsG'⟩ := exists_generic M poset hsP
      have hFunc' := hp₀Spec hG' (hG'.upward hsG' hp₀P hsp₀)
      obtain ⟨α, hα2, n, hnW, hAppEq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hFunc' hξ22)
      have hPairIn : ZFSet.pair ξ2 (ZFSet.pair α n) ∈ val G' τ :=
        hAppEq ▸ pair_apply_mem (isFunction_of_isFunc hFunc') (dom_eq_of_isFunc hFunc' ▸ hξ22)
      have hPairM : ZFSet.pair ξ2 (ZFSet.pair α n) ∈ M.carrier :=
        TransitiveModel.pair_mem (hT h2M hξ22) (TransitiveModel.pair_mem (hT h2M hα2) (hT hW hnW))
      obtain ⟨t, htG', htF⟩ := (truth_mem hG' (check_mem poset.one_mem hPairM) hτM
        (isName_check poset.one_mem_P _) hτName).mp (by rwa [val_check hG'.one_mem])
      obtain ⟨q, hqG', hqs, hqt⟩ := hG'.directed hsG' htG'
      exact ⟨q, hG'.subset hqG', hqs, α, hα2, n, hnW, ForcesMem.mono htF hqt⟩
    obtain ⟨q, hqP, hqq0, Dq, Bq1, Bq2, rfl, hα2Dq⟩ := exists_bucketD_extend_domain hq0P hα22
    have hqs : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s := poset.le_trans hqq0 hq0s
    have hqF : FVal (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) ξ2 α2 n2 := ForcesMem.mono hq0F hqq0
    obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_bucketDPoset_P.mp hqP
    obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hα2NStar : α2 ∉ γStar := fun hIn => hBNot α2 hIn n2 hn2W _ hqP hqs hqF
    have hPrQ : Pred2 (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) α2 n2 :=
      ⟨hqs, ⟨ξ2, hξ22, hqF⟩, Dq, hCQ.1,
        Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
        Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hα2Dq⟩
    obtain ⟨Dp, Bp1, Bp2, α1, φ, hCP, hDpStar, hPrP, hα1Dp, hα1NDq, _, hφBij,
      hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, hφα1⟩ :=
      hRefl2 Dq Bq1 Bq2 α2 n2 hCQ hα2Dq hα2NStar hn2W hPrQ
    obtain ⟨ξ1, hξ12, hpF⟩ := hPrP.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    have hDpM := ((mem_cntSubsetsIn h2M).mp hCP.1).1
    have hDqM := ((mem_cntSubsetsIn h2M).mp hCQ.1).1
    have hNeOfCompat : ∀ r ∈ poset.P,
        poset.Le r (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) →
        poset.Le r (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) → ξ1 ≠ ξ2 := by
      intro r hrP hrp hrq hEq; subst hEq
      obtain ⟨G', hG', hrG'⟩ := exists_generic M poset hrP
      have hFunc' :=
        hp₀Spec hG' (hG'.upward hrG' hp₀P (poset.le_trans hrq (poset.le_trans hqs hsp₀)))
      have hP1M := TransitiveModel.pair_mem (hT h2M hξ12)
        (TransitiveModel.pair_mem (hT h2M (((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hα1Dp))
          (hT hW hn2W))
      have hP2M := TransitiveModel.pair_mem (hT h2M hξ12)
        (TransitiveModel.pair_mem (hT h2M hα22) (hT hW hn2W))
      have hIn1 : ZFSet.pair ξ2 (ZFSet.pair α1 n2) ∈ val G' τ := by
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP1M) hτM
          (isName_check poset.one_mem_P _) hτName).mp (ForcesMem.mono hpF hrp) G' hG' hrG'
        rwa [val_check hG'.one_mem] at this
      have hIn2 : ZFSet.pair ξ2 (ZFSet.pair α2 n2) ∈ val G' τ := by
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP2M) hτM
          (isName_check poset.one_mem_P _) hτName).mp (ForcesMem.mono hqF hrq) G' hG' hrG'
        rwa [val_check hG'.one_mem] at this
      have hαEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc hFunc').2 ξ2 _ _ hIn1 hIn2)).1
      exact hα2NStar (hαEq ▸ hDpStar hα1Dp)
    cases useB1 with
    | true =>
      let U1 := apply Bp1 (ZFSet.pair α1 n2); let V1 := apply Bq1 (ZFSet.pair α2 n2)
      have hU1M : U1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hα1Dp, hn2W⟩))).1
      have hV1M : V1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
        (apply_mem_codomain hCQ.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hα2Dq, hn2W⟩))).1
      obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, hInc1, _⟩ := bucketD_amalgamate hCP hCQ
        hU1M hV1M h0M h0M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
        (Or.inr ⟨α1, hα1Dp, hα1NDq, n2, hn2W, rfl, by rw [hφα1]⟩) (Or.inl ⟨rfl, rfl⟩)
      obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hU1Ne : U1 ≠ ∅ := fun h0 => ZFSet.notMem_empty α1 (h0 ▸ hCP.2.2.2.1.2.1 α1 hα1Dp n2 hn2W)
      exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hqs,
        ξ1, hξ12, ξ2, hξ22, hNeOfCompat _ hrP hrLeP hrLeQ,
        α1, ZFSet.mem_union.mpr (Or.inl hα1Dp), n2, hn2W,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq), n2, hn2W,
        ForcesMem.mono hpF hrLeP, ForcesMem.mono hqF hrLeQ,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq),
        hInc1 α1 hα1Dp hα1NDq n2 hn2W hU1Ne (fun _ h => h) (hCQ.2.2.2.1.2.1 α2 hα2Dq n2 hn2W),
        hCR.2.2.2.1.2.1 α2 (ZFSet.mem_union.mpr (Or.inr hα2Dq)) n2 hn2W⟩
    | false =>
      obtain ⟨_, β0, hβ0U, hβ0Not⟩ := hCP.2.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W
      have hβ0Ne : β0 ≠ α1 := fun hE =>
        hβ0Not (hE ▸ hCP.2.2.2.2.2.1 α1 hα1Dp (zfSucc n2) (zfSucc_mem_omega hn2W))
      have hβ0Dp : β0 ∈ Dp := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hα1Dp, hn2W⟩))).2 hβ0U
      have hβ0NDq : β0 ∉ Dq := fun hInQ => by
        rcases hCP.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W β0 hβ0U with rfl | hlt
        · exact hα1NDq hInQ
        · have hlt2 := hInitP β0 hβ0Dp hInQ α1 hα1Dp hα1NDq
          have hα12 := ((mem_cntSubsetsIn h2M).mp hCP.1).2.1 hα1Dp
          exact ZFSet.mem_irrefl α1 ((isOrdinal_aleph2In.mem hα12).isTransitive.mem_trans hlt hlt2)
      have hβ0NE : β0 ∉ limitOrdsOmega2 M.carrier := fun hE =>
        hβ0Ne (hCP.2.2.2.2.2.2.2.2.2.2.2 α1 hα1Dp n2 hn2W β0 hβ0U hE)
      obtain ⟨m0, hm0W, hSub0⟩ := hCP.2.2.2.2.2.2.2.2.2.1 α1 hα1Dp n2 hn2W β0 hβ0U
      let U2 := apply Bp2 (ZFSet.pair β0 m0); let V2 := apply Bq2 (ZFSet.pair (apply φ β0) m0)
      have hU2NE : ∀ z ∈ U2, z ∉ limitOrdsOmega2 M.carrier := fun z hz hzE =>
        hβ0NE ((hCP.2.2.2.2.2.2.2.2.2.2.2 β0 hβ0Dp m0 hm0W z hz hzE) ▸ hzE)
      have hU2M : U2 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
        (apply_mem_codomain hCP.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hβ0Dp, hm0W⟩))).1
      have hφβ0Dq : apply φ β0 ∈ Dq := apply_mem_codomain hφBij.1.1 hβ0Dp
      have hV2M : V2 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
        (apply_mem_codomain hCQ.2.2.2.2.1 (ZFSet.pair_mem_prod.mpr ⟨hφβ0Dq, hm0W⟩))).1
      obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, _, hInc2⟩ := bucketD_amalgamate hCP hCQ
        h0M h0M hU2M hV2M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
        (Or.inl ⟨rfl, rfl⟩) (Or.inr ⟨β0, hβ0Dp, hβ0NDq, m0, hm0W, rfl, rfl, hU2NE⟩)
      obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hU2Ne : U2 ≠ ∅ := fun h0 => ZFSet.notMem_empty β0 (h0 ▸ hCP.2.2.2.2.2.1 β0 hβ0Dp m0 hm0W)
      have hzInQ : apply φ β0 ∈ apply Bq2 (ZFSet.pair α2 n2) :=
        hφα1 ▸ (hφB2 α1 hα1Dp n2 hn2W β0 hβ0Dp).mp hβ0U
      have hzIn2 : apply φ β0 ∈ apply Br2 (ZFSet.pair α2 n2) := by
        rw [le_bucketDPoset_iff] at hrLeQ
        exact (ZFSet.mem_inter.mp ((hrLeQ.2.2.2.2.1 α2 hα2Dq n2 hn2W).symm ▸ hzInQ)).1
      exact ⟨Dp ∪ Dq, Br1, Br2, hCR, poset.le_trans hrLeQ hqs,
        ξ1, hξ12, ξ2, hξ22, hNeOfCompat _ hrP hrLeP hrLeQ,
        α1, ZFSet.mem_union.mpr (Or.inl hα1Dp), n2, hn2W,
        α2, ZFSet.mem_union.mpr (Or.inr hα2Dq), n2, hn2W,
        ForcesMem.mono hpF hrLeP, ForcesMem.mono hqF hrLeQ,
        apply φ β0, ZFSet.mem_union.mpr (Or.inr hφβ0Dq),
        hInc2 α1 hα1Dp hα1NDq n2 hn2W hU2Ne hSub0 (hCQ.2.2.2.2.2.1 _ hφβ0Dq m0 hm0W), hzIn2⟩

/-- **Cellularity `≤ ℵ₁` for BOTH generic bases `B1G` (`useB1 = true`) and `B2G`
  (`useB1 = false`)!** -/
private lemma genericBucketDBase_cellularity (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G) (useB1 : Bool)
    {BG : ZFSet.{u}}
    (hIncG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z, z ∈ apply (if useB1 then B1 else B2) (ZFSet.pair α n) → z ∈ apply BG (ZFSet.pair α n)) :
    let MG := (M.extend (bucketDPoset M.carrier) hG).carrier
    HasBasicCellularityAleph1In MG BG := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M.carrier ∈ M.carrier := bucketDBaseSpace_mem
  have hClosed := bucketDPoset_countablyClosed (M := M.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  let Sel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun B1 B2 => if useB1 then B1 else B2
  dsimp only
  intro A hAM hASub hDisj
  by_contra hNotInj
  have hInj2A : HasInjectionIn MG (aleph2In MG) A := by
    by_contra hNo
    obtain ⟨γ, hγ2, hAγ⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (M := MG)
      aleph2In_mem isOrdinal_aleph2In hAM hNo
    exact hNotInj (hasInjectionIn_trans (M := MG) hAM
      (TransitiveModel.trans (M := MG) aleph2In_mem hγ2) aleph1In_mem hAγ
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) aleph1In_mem hγ2))
  obtain ⟨F, hFM, hFInj⟩ := hInj2A
  have hFFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) F := by
    rw [← hAleph2Eq]
    exact ⟨fun pr hpr =>
      let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hFInj.1.1 hpr)
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hASub hb⟩, hFInj.1.2⟩
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hFM
  rw [← hτVal] at hFFunc
  have h2WM : ZFSet.prod (aleph2In M.carrier) ZFSet.omega ∈ M.carrier :=
    TransitiveModel.prod_mem h2M hW
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_cond_forcing_isFunc M poset hG h2M h2WM hτM hτName hFFunc
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  -- Helper: `ForcesVal q ξ α n := ForcesMem poset q (check poset.one (pair ξ (pair α n))) τ`!
  let FVal : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q ξ α n =>
    ForcesMem poset q (check poset.one (ZFSet.pair ξ (ZFSet.pair α n))) τ
  have hFValDef : DefinablePred M.carrier (fun ρ => FVal (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).toDefinable.and
      (hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, FVal]
      exact ⟨fun ⟨pr, _, hpr, hF⟩ => hpr ▸ hF,
        fun hF => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, hF⟩⟩
  let Dhit := ZFSet.sep (fun r => ∃ ξ1 ∈ aleph2In M.carrier, ∃ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 ∧
      ∃ α1 ∈ aleph2In M.carrier, ∃ n1 ∈ ZFSet.omega, ∃ α2 ∈ aleph2In M.carrier, ∃ n2 ∈ ZFSet.omega,
      FVal r ξ1 α1 n1 ∧ FVal r ξ2 α2 n2 ∧
      ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
      ∃ Br1 ∈ bucketDBaseSpace M.carrier, ∃ Br2 ∈ bucketDBaseSpace M.carrier,
        r = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ α1 ∈ Dr ∧ α2 ∈ Dr ∧
        ∃ z ∈ Dr,
          (∃ U1 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair α1 n1) U1 ∈ Sel Br1 Br2 ∧ z ∈ U1) ∧
          (∃ U2 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair α2 n2) U2 ∈ Sel Br1 Br2 ∧ z ∈ U2))
    poset.P
  have hDhitM : Dhit ∈ M.carrier := by
    have hInBase : DefinablePred M.carrier (fun ρ =>
        ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
        ∃ Br1 ∈ bucketDBaseSpace M.carrier, ∃ Br2 ∈ bucketDBaseSpace M.carrier,
          ρ 0 = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ ρ 1 ∈ Dr ∧ ρ 3 ∈ Dr ∧
          ∃ z ∈ Dr,
            (∃ U1 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) U1 ∈ Sel Br1 Br2 ∧
              z ∈ U1) ∧
            (∃ U2 ∈ ran (Sel Br1 Br2), ZFSet.pair (ZFSet.pair (ρ 3) (ρ 4)) U2 ∈ Sel Br1 Br2 ∧
              z ∈ U2)) := by
      have hRawZ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 2,
            (∃ p1 ∈ dom (if useB1 then ρ 1 else ρ 0), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U1 ∈ ran (if useB1 then ρ 1 else ρ 0),
                ZFSet.pair p1 U1 ∈ (if useB1 then ρ 1 else ρ 0) ∧ z ∈ U1) ∧
            (∃ p2 ∈ dom (if useB1 then ρ 1 else ρ 0), p2 = ZFSet.pair (ρ 6) (ρ 7) ∧
              ∃ U2 ∈ ran (if useB1 then ρ 1 else ρ 0),
                ZFSet.pair p2 U2 ∈ (if useB1 then ρ 1 else ρ 0) ∧ z ∈ U2)) := by
        cases useB1
        · exact PureDelta0.bex 2
            ((PureDelta0.bex_dom 1 ((PureDelta0.isPair 6 7 0).and
              (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0))))).and
             (PureDelta0.bex_dom 1 ((PureDelta0.isPair 8 9 0).and
              (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0))))))
        · exact PureDelta0.bex 2
            ((PureDelta0.bex_dom 2 ((PureDelta0.isPair 6 7 0).and
              (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.mem 2 0))))).and
             (PureDelta0.bex_dom 2 ((PureDelta0.isPair 8 9 0).and
              (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.mem 2 0))))))
      refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
          (((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)).and
          (((PureDelta0.mem 6 2).toDefinablePred (M := M.carrier)).and
            (hRawZ.toDefinablePred (M := M.carrier)))))))).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Sel]
      refine exists_congr fun Dr => and_congr_right fun _ => exists_congr fun Br1 =>
        and_congr_right fun _ => exists_congr fun Br2 => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun z => and_congr_right fun _ => and_congr ?_ ?_
      · exact ⟨fun ⟨p1, _, hp1, U1, hU1R, hU1M, hz⟩ => ⟨U1, hU1R, hp1 ▸ hU1M, hz⟩,
          fun ⟨U1, hU1R, hU1M, hz⟩ =>
            ⟨ZFSet.pair (ρ 1) (ρ 2), mem_dom.mpr ⟨U1, hU1M⟩, rfl, U1, hU1R, hU1M, hz⟩⟩
      · exact ⟨fun ⟨p2, _, hp2, U2, hU2R, hU2M, hz⟩ => ⟨U2, hU2R, hp2 ▸ hU2M, hz⟩,
          fun ⟨U2, hU2R, hU2M, hz⟩ =>
            ⟨ZFSet.pair (ρ 3) (ρ 4), mem_dom.mpr ⟨U2, hU2M⟩, rfl, U2, hU2R, hU2M, hz⟩⟩
    have hD := DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT h2M
      (((PureDelta0.eq 1 0).not.toDefinablePred (M := M.carrier)).and
      (DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT hW
        (DefinablePred.bex_const hT h2M (DefinablePred.bex_const hT hW
          ((hFValDef.reindex (fun | 0 => 6 | 1 => 5 | 2 => 3 | 3 => 2 | n => n)).and
          ((hFValDef.reindex (fun | 0 => 6 | 1 => 4 | 2 => 1 | 3 => 0 | n => n)).and
           (hInBase.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | n => n))))))))))
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]) hPM
  -- Helper to pack `r ∈ Dhit` from concrete witnesses!
  have hMkDhit : ∀ Dr Br1 Br2, IsBucketDCond M.carrier Dr Br1 Br2 →
      ∀ ξ1 ∈ aleph2In M.carrier, ∀ ξ2 ∈ aleph2In M.carrier, ξ1 ≠ ξ2 →
      ∀ α1 ∈ Dr, ∀ n1 ∈ ZFSet.omega, ∀ α2 ∈ Dr, ∀ n2 ∈ ZFSet.omega,
      FVal (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) ξ1 α1 n1 →
      FVal (ZFSet.pair Dr (ZFSet.pair Br1 Br2)) ξ2 α2 n2 →
      ∀ z ∈ Dr, z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) →
        z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) →
      ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∈ Dhit := by
    intro Dr Br1 Br2 hCR ξ1 hξ1 ξ2 hξ2 hne α1 hα1D n1 hn1 α2 hα2D n2 hn2 hF1 hF2 z hzD hz1 hz2
    have hSub2 := ((mem_cntSubsetsIn h2M).mp hCR.1).2.1
    have hSF : ZFSet.IsFunc (ZFSet.prod Dr ZFSet.omega) (TransitiveModel.powersetIn M.carrier Dr)
      (Sel Br1 Br2) := by
      cases useB1 <;> dsimp only [Sel]
      · exact hCR.2.2.2.2.1
      · exact hCR.2.2.2.1.1
    have hU1 :=
      pair_apply_mem (isFunction_of_isFunc hSF) (dom_eq_of_isFunc hSF ▸
      ZFSet.pair_mem_prod.mpr ⟨hα1D, hn1⟩)
    have hU2 :=
      pair_apply_mem (isFunction_of_isFunc hSF) (dom_eq_of_isFunc hSF ▸
      ZFSet.pair_mem_prod.mpr ⟨hα2D, hn2⟩)
    exact ZFSet.mem_sep.mpr ⟨mem_bucketDPoset_P.mpr ⟨Dr, Br1, Br2, rfl, hCR⟩,
      ξ1, hξ1, ξ2, hξ2, hne, α1, hSub2 hα1D, n1, hn1, α2, hSub2 hα2D, n2, hn2, hF1, hF2,
      Dr, hCR.1, Br1, mem_bucketDBaseSpace_of_isLeftSepBase hCR.1 hCR.2.1 hCR.2.2.2.1,
      Br2, mem_bucketDBaseSpace_of_isLeftSepBase hCR.1 hCR.2.2.1 hCR.2.2.2.2,
      rfl, hα1D, hα2D, z, hzD, ⟨_, mem_ran.mpr ⟨_, hU1⟩, hU1, hz1⟩, ⟨_, mem_ran.mpr ⟨_, hU2⟩, hU2,
        hz2⟩⟩
  have hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ Dhit, poset.Le r s := by
    intro s hsP hsp₀
    obtain ⟨Dr, Br1, Br2, hCR, hrLe, ξ1, hξ1, ξ2, hξ2, hne, α1, hα1D, n1, hn1,
      α2, hα2D, n2, hn2, hF1, hF2, z, hzD, hz1, hz2⟩ :=
      genericBucketDBase_cellularity_dense M hGCH useB1 hτM hτName hp₀P hp₀Spec hsP hsp₀
    exact ⟨_, hMkDhit Dr Br1 Br2 hCR ξ1 hξ1 ξ2 hξ2 hne α1 hα1D n1 hn1 α2 hα2D n2 hn2
      hF1 hF2 z hzD hz1 hz2, hrLe⟩
  -- Meet `Dhit` below `p₀ ∈ G`!
  obtain ⟨r, hrG, hrDhit⟩ := generic_meets_dense_below hG hp₀G hDhitM ZFSet.sep_subset hDense
  obtain ⟨hrP, ξ1, hξ1, ξ2, hξ2, hne, α1, hα1, n1, hn1, α2, hα2, n2, hn2, hF1, hF2,
    Dr, _, Br1, _, Br2, _, rfl, hα1D, hα2D, z, hzD, ⟨U1, _, hU1M, hzU1⟩, ⟨U2, _, hU2M, hzU2⟩⟩ :=
    ZFSet.mem_sep.mp hrDhit
  have hP1M :=
    TransitiveModel.pair_mem (hT h2M hξ1) (TransitiveModel.pair_mem (hT h2M hα1) (hT hW hn1))
  have hP2M :=
    TransitiveModel.pair_mem (hT h2M hξ2) (TransitiveModel.pair_mem (hT h2M hα2) (hT hW hn2))
  have hEv1 : ZFSet.pair ξ1 (ZFSet.pair α1 n1) ∈ F := by
    rw [← hτVal]
    have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP1M) hτM
      (isName_check poset.one_mem_P _) hτName).mp hF1 G hG hrG
    rwa [val_check hG.one_mem] at this
  have hEv2 : ZFSet.pair ξ2 (ZFSet.pair α2 n2) ∈ F := by
    rw [← hτVal]
    have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hP2M) hτM
      (isName_check poset.one_mem_P _) hτName).mp hF2 G hG hrG
    rwa [val_check hG.one_mem] at this
  obtain ⟨D', B1', B2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
  obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
  have hSF : ZFSet.IsFunc (ZFSet.prod Dr ZFSet.omega) (TransitiveModel.powersetIn M.carrier Dr)
    (Sel Br1 Br2) := by
    cases useB1 <;> dsimp only [Sel]
    · exact hCR.2.2.2.2.1
    · exact hCR.2.2.2.1.1
  have hz1 : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α1 n1) :=
    (apply_eq_of_mem (isFunction_of_isFunc hSF) hU1M) ▸ hzU1
  have hz2 : z ∈ apply (Sel Br1 Br2) (ZFSet.pair α2 n2) :=
    (apply_eq_of_mem (isFunction_of_isFunc hSF) hU2M) ▸ hzU2
  have hp1A : ZFSet.pair α1 n1 ∈ A := (ZFSet.pair_mem_prod.mp (hFInj.1.1 hEv1)).2
  have hp2A : ZFSet.pair α2 n2 ∈ A := (ZFSet.pair_mem_prod.mp (hFInj.1.1 hEv2)).2
  have hpNe : ZFSet.pair α1 n1 ≠ ZFSet.pair α2 n2 := fun hEq =>
    hne (hFInj.2 ξ1 (hAleph2Eq.symm ▸ hξ1) ξ2 (hAleph2Eq.symm ▸ hξ2) _ hp1A hEv1 (hEq ▸ hEv2))
  exact ZFSet.notMem_empty z (hDisj _ hp1A _ hp2A hpNe ▸
    ZFSet.mem_inter.mpr ⟨hIncG Dr Br1 Br2 hrG α1 hα1D n1 hn1 z hz1,
      hIncG Dr Br1 Br2 hrG α2 hα2D n2 hn2 z hz2⟩)

/-- **Lindelöf number `≤ ℵ₁` for the first generic base `B1G`!** -/
private lemma genericBucketDBase1_lindelof (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (bucketDPoset M.carrier) G)
    {B1G : ZFSet.{u}}
    (hSelf : ∀ α ∈ aleph2In (M.extend (bucketDPoset M.carrier) hG).carrier, ∀ n ∈ ZFSet.omega,
      α ∈ apply B1G (ZFSet.pair α n))
    (hIncG : ∀ D B1 B2, ZFSet.pair D (ZFSet.pair B1 B2) ∈ G → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
      ∀ z, z ∈ apply B1 (ZFSet.pair α n) → z ∈ apply B1G (ZFSet.pair α n)) :
    let MG := (M.extend (bucketDPoset M.carrier) hG).carrier
    HasBasicLindelofAleph1In MG B1G := by
  have : TransitiveModel M.carrier := M.model
  let poset := bucketDPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hPM : poset.P ∈ M.carrier := poset.P_mem
  have hCM : cntSubsetsIn M.carrier (aleph2In M.carrier) ∈ M.carrier := cntSubsetsIn_mem h2M
  have hBM : bucketDBaseSpace M.carrier ∈ M.carrier := bucketDBaseSpace_mem
  have hClosed := bucketDPoset_countablyClosed (M := M.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M.carrier) hGCH
  have hAleph1Eq : aleph1In MG = aleph1In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 1
  have hAleph2Eq : aleph2In MG = aleph2In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hCC hG 2
  dsimp only
  intro f hfFuns
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := MG)
    aleph2In_mem TransitiveModel.omega_mem).mp hfFuns
  rw [hAleph2Eq] at hfFunc
  rw [hAleph1Eq, hAleph2Eq]
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hfM
  rw [← hτVal] at hfFunc
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_cond_forcing_isFunc M poset hG h2M hW hτM hτName hfFunc
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT hPM hp₀P
  have hFMDef := definable3_forcesCheckPairMem poset hτM
  have hTriple : DefinablePred M.carrier (fun ρ =>
    ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  let Pred : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun q α n =>
    poset.Le q p₀ ∧ ForcesMem poset q (check poset.one (ZFSet.pair α n)) τ ∧
    ∃ Dq ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
    ∃ B1 ∈ bucketDBaseSpace M.carrier, ∃ B2 ∈ bucketDBaseSpace M.carrier,
      q = ZFSet.pair Dq (ZFSet.pair B1 B2) ∧ α ∈ Dq
  have hPredDef : Definable3 M.carrier Pred := by
    have hLeDef : Definable2 M.carrier poset.Le :=
      (Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      ((hLeDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hp₀M).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD := hLeP0.and (hFMDef.and
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
           ((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)))))))
    exact hD.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Pred]
  obtain ⟨γStar, hγStar2, hRefl⟩ := exists_bucketD_reflection_chain hGCH hPredDef
  have hγStarM : γStar ∈ M.carrier := hT h2M hγStar2
  -- `C := γStar` covers all of `ω₂^M`!
  refine ⟨γStar, hSub hγStarM, fun z hz =>
    isOrdinal_aleph2In.isTransitive.mem_trans hz hγStar2, ?_, ?_⟩
  · obtain ⟨g, hgM, hgInj⟩ := hasInjectionIn_of_mem_cardSuccIn h1M hγStar2
    exact ⟨g, hSub hgM, hgInj⟩
  · intro β hβ2
    by_cases hIn : β ∈ γStar
    · have hApp := apply_mem_codomain hfFunc hβ2
      exact ⟨β, hIn, hτVal ▸ hSelf β (hAleph2Eq.symm ▸ hβ2) _ hApp⟩
    · -- Define `Dcov(β) ⊆ poset.P`!
      let Dcov := ZFSet.sep (fun r => ∃ α ∈ γStar, ∃ n ∈ ZFSet.omega,
          ForcesMem poset r (check poset.one (ZFSet.pair α n)) τ ∧
          ∃ Dr ∈ cntSubsetsIn M.carrier (aleph2In M.carrier),
          ∃ Br1 ∈ bucketDBaseSpace M.carrier, ∃ Br2 ∈ bucketDBaseSpace M.carrier,
            r = ZFSet.pair Dr (ZFSet.pair Br1 Br2) ∧ α ∈ Dr ∧
            ∃ U ∈ ran Br1, ZFSet.pair (ZFSet.pair α n) U ∈ Br1 ∧ β ∈ U) poset.P
      have hDcovM : Dcov ∈ M.carrier := by
        have hβM : β ∈ M.carrier := hT h2M hβ2
        have hRawβ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p1 ∈ dom (ρ 1), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 ∧ ρ 6 ∈ U) :=
          PureDelta0.bex_dom 1 ((PureDelta0.isPair 5 6 0).and
            (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 8 0))))
        have hInB1 : DefinablePred M.carrier (fun ρ =>
            ∃ p1 ∈ dom (ρ 1), p1 = ZFSet.pair (ρ 4) (ρ 5) ∧
              ∃ U ∈ ran (ρ 1), ZFSet.pair p1 U ∈ ρ 1 ∧ β ∈ U) :=
          (((hRawβ.toDefinablePred (M := M.carrier)).reindex
            (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 0 | n => n)).spec
            hβM).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        -- Bind `α(1), n(0)` over `r(2)`, then `Dr(2), Br1(1), Br2(0)` over `n(3), α(4), r(5)`:
        have hInner := DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
          (DefinablePred.bex_const hT hBM
            ((hTriple.reindex (fun | 0 => 5 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            (((PureDelta0.mem 4 2).toDefinablePred (M := M.carrier)).and
             (hInB1.reindex
               (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 5 | 4 => 4 | 5 => 3 | n => n))))))
        have hD := DefinablePred.bex_const hT hγStarM (DefinablePred.bex_const hT hW
          ((hFMDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and hInner))
        refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_) hPM
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine exists_congr fun α => and_congr_right fun _ => exists_congr fun n =>
          and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun Dr => and_congr_right fun _ => exists_congr fun Br1 =>
          and_congr_right fun _ => exists_congr fun Br2 => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨p1, _, hp1, U, hUR, hUM, hβU⟩ => ⟨U, hUR, hp1 ▸ hUM, hβU⟩,
           fun ⟨U, hUR, hUM, hβU⟩ => ⟨ZFSet.pair α n, mem_dom.mpr ⟨U, hUM⟩, rfl, U, hUR, hUM, hβU⟩⟩
      have hDense : ∀ s ∈ poset.P, poset.Le s p₀ → ∃ r ∈ Dcov, poset.Le r s := by
        intro s hsP hsp₀
        obtain ⟨G', hG', hsG'⟩ := exists_generic M poset hsP
        have hFunc' := hp₀Spec hG' (hG'.upward hsG' hp₀P hsp₀)
        have hnW := apply_mem_codomain hFunc' hβ2
        let n := apply (val G' τ) β
        have hPM' := TransitiveModel.pair_mem (hT h2M hβ2) (hT hW hnW)
        have hIn' : ZFSet.pair β n ∈ val G' τ :=
          pair_apply_mem (isFunction_of_isFunc hFunc') (dom_eq_of_isFunc hFunc' ▸ hβ2)
        obtain ⟨t, htG', htF⟩ := (truth_mem hG' (check_mem poset.one_mem hPM') hτM
          (isName_check poset.one_mem_P _) hτName).mp (by rwa [val_check hG'.one_mem])
        obtain ⟨q0, hq0G', hq0s, hq0t⟩ := hG'.directed hsG' htG'
        obtain ⟨q, hqP, hqq0, Dq, Bq1, Bq2, rfl, hβDq⟩ :=
          exists_bucketD_extend_domain (hG'.subset hq0G') hβ2
        have hqs : poset.Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) s := poset.le_trans hqq0 hq0s
        have hqF : ForcesMem poset (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2))
            (check poset.one (ZFSet.pair β n)) τ :=
          ForcesMem.mono htF (poset.le_trans hqq0 hq0t)
        obtain ⟨Dq', Bq1', Bq2', hEq', hCQ⟩ := mem_bucketDPoset_P.mp hqP
        obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        have hPrQ : Pred (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2)) β n :=
          ⟨poset.le_trans hqs hsp₀, hqF, Dq, hCQ.1,
            Bq1, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.1 hCQ.2.2.2.1,
            Bq2, mem_bucketDBaseSpace_of_isLeftSepBase hCQ.1 hCQ.2.2.1 hCQ.2.2.2.2, rfl, hβDq⟩
        obtain ⟨Dp, Bp1, Bp2, α, φ, hCP, hDpStar, hPrP, hαDp, hαNDq, _, hφBij,
          hInitP, hInitQ, hOrder, hφFix, hφE, hφB1, hφB2, hφα⟩ :=
          hRefl Dq Bq1 Bq2 β n hCQ hβDq hIn hnW hPrQ
        have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
        have hDpM := ((mem_cntSubsetsIn h2M).mp hCP.1).1
        have hDqM := ((mem_cntSubsetsIn h2M).mp hCQ.1).1
        let U1 := apply Bp1 (ZFSet.pair α n)
        let V1 := apply Bq1 (ZFSet.pair β n)
        have hU1M : U1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDpM).mp
          (apply_mem_codomain hCP.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hαDp, hnW⟩))).1
        have hV1M : V1 ∈ M.carrier := ((TransitiveModel.mem_powersetIn hDqM).mp
          (apply_mem_codomain hCQ.2.2.2.1.1 (ZFSet.pair_mem_prod.mpr ⟨hβDq, hnW⟩))).1
        obtain ⟨Br1, Br2, hrP, hrLeP, hrLeQ, hInc1, _⟩ := bucketD_amalgamate hCP hCQ
          hU1M hV1M h0M h0M hInitP hInitQ hOrder hφBij hφFix hφE hφB1 hφB2
          (Or.inr ⟨α, hαDp, hαNDq, n, hnW, rfl, by rw [hφα]⟩) (Or.inl ⟨rfl, rfl⟩)
        obtain ⟨Dr', Br1', Br2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
        obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
        have hU1Ne : U1 ≠ ∅ := fun h0 => ZFSet.notMem_empty α (h0 ▸ hCP.2.2.2.1.2.1 α hαDp n hnW)
        have hβInBr1 : β ∈ apply Br1 (ZFSet.pair α n) :=
          hInc1 α hαDp hαNDq n hnW hU1Ne (fun _ h => h) (hCQ.2.2.2.1.2.1 β hβDq n hnW)
        have hP1 := pair_apply_mem (isFunction_of_isFunc hCR.2.2.2.1.1)
          (dom_eq_of_isFunc hCR.2.2.2.1.1 ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_union.mpr (Or.inl hαDp), hnW⟩)
        refine ⟨_, ZFSet.mem_sep.mpr ⟨hrP, α, hDpStar hαDp, n, hnW,
          ForcesMem.mono hPrP.2.1 hrLeP, Dp ∪ Dq, hCR.1,
          Br1, mem_bucketDBaseSpace_of_isLeftSepBase hCR.1 hCR.2.1 hCR.2.2.2.1,
          Br2, mem_bucketDBaseSpace_of_isLeftSepBase hCR.1 hCR.2.2.1 hCR.2.2.2.2,
          rfl, ZFSet.mem_union.mpr (Or.inl hαDp), _, mem_ran.mpr ⟨_, hP1⟩, hP1, hβInBr1⟩,
          poset.le_trans hrLeQ hqs⟩
      obtain ⟨r, hrG, hrDcov⟩ := generic_meets_dense_below hG hp₀G hDcovM ZFSet.sep_subset hDense
      obtain ⟨hrP, α, hαStar, n, hnW, hrF, Dr, _, Br1, _, Br2, _, rfl, hαDr, U, _, hUM, hβU⟩ :=
        ZFSet.mem_sep.mp hrDcov
      have hα2 := isOrdinal_aleph2In.isTransitive.mem_trans hαStar hγStar2
      have hPM' := TransitiveModel.pair_mem (hT h2M hα2) (hT hW hnW)
      have hEv : ZFSet.pair α n ∈ f := by
        rw [← hτVal]
        have := (forcesMem_iff_forall_generic M poset hrP (check_mem poset.one_mem hPM') hτM
          (isName_check poset.one_mem_P _) hτName).mp hrF G hG hrG
        rwa [val_check hG.one_mem] at this
      obtain ⟨D', B1', B2', hEr, hCR⟩ := mem_bucketDPoset_P.mp hrP
      obtain ⟨rfl, hEr2⟩ := ZFSet.pair_inj.mp hEr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEr2
      have hβApp : β ∈ apply Br1 (ZFSet.pair α n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hCR.2.2.2.1.1) hUM) ▸ hβU
      have hAppEq : apply f α = n :=
        apply_eq_of_mem (isFunction_of_isFunc (hτVal ▸ hfFunc)) hEv
      exact ⟨α, hαStar, hAppEq.symm ▸ hIncG Dr Br1 Br2 hrG α hαDr n hnW β hβApp⟩

end GenericBases

/-!
## Part 4: Single-CTM Relative Consistency of `ZFC + GCH + Bucket D Witnesses`
-/

section BucketDConsistency

/-- **Main Bucket D Consistency Theorem (CTM level):** There exists a countable transitive model
`M` of `ZFC + GCH` simultaneously containing both a `BucketD1Witness` and a `BucketD2Witness`. -/
theorem exists_ctm_gch_bucketD :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsBucketD1WitnessIn M.carrier ∧
      ExistsBucketD2WitnessIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := bucketDPoset M₀.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M₁ := M₀.extend poset hG
  have : TransitiveModel M₁.carrier := M₁.model
  have hClosed := bucketDPoset_countablyClosed (M := M₀.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M₀.carrier) hGCH₀
  have hSize := bucketDPoset_P_size (M := M₀.carrier) hGCH₀
  have hGCH₁ : GCHIn M₁.carrier :=
    countablyClosed_aleph2CC_small_preserves_gchIn M₀ poset hGCH₀ hClosed hCC hSize hG
  obtain ⟨B1G, hB1M, hB1Base, hB1Inc, _, _⟩ := genericBucketDBase_spec M₀ hGCH₀ hG true
  obtain ⟨B2G, hB2M, hB2Base, hB2Inc, _, hB2CD⟩ := genericBucketDBase_spec M₀ hGCH₀ hG false
  have hB1Cell : HasBasicCellularityAleph1In M₁.carrier B1G :=
    genericBucketDBase_cellularity M₀ hGCH₀ hG true hB1Inc
  have hB2Cell : HasBasicCellularityAleph1In M₁.carrier B2G :=
    genericBucketDBase_cellularity M₀ hGCH₀ hG false hB2Inc
  have hB1Lind : HasBasicLindelofAleph1In M₁.carrier B1G :=
    genericBucketDBase1_lindelof M₀ hGCH₀ hG hB1Base.2.1 hB1Inc
  exact ⟨M₁, hGCH₁, ⟨B1G, hB1M, hB1Base, hB1Cell, hB1Lind⟩,
    ⟨B2G, hB2M, hB2Base, hB2Cell, hB2CD rfl⟩⟩

/-- **First-order sentence form:** there exists a countable transitive model `M` of `ZFC`
satisfying the closed sentence `gchSentence ∧ (existsBucketD1Sentence ∧ existsBucketD2Sentence)`. -/
theorem exists_ctm_satisfies_gch_and_bucketD :
    ∃ M : CTM.{u}, Satisfies M.carrier
      (gchSentence.and (existsBucketD1Sentence.and existsBucketD2Sentence)) := by
  obtain ⟨M, hGCH, hD1, hD2⟩ := exists_ctm_gch_bucketD.{u}
  have : TransitiveModel M.carrier := M.model
  refine ⟨M, ?_⟩
  simp only [Satisfies, Realize]
  exact ⟨(satisfies_gchSentence_iff (M := M.carrier)).mpr hGCH,
    (satisfies_existsBucketD1Sentence_iff (M := M.carrier)).mpr hD1,
    (satisfies_existsBucketD2Sentence_iff (M := M.carrier)).mpr hD2⟩

end BucketDConsistency

end TopologyByExample.Forcing
