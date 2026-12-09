/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KorovinOrbits.Defs
public import TopologyByExample.Theorems.NovakRecursion
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Carrier

/-!
# Existence of Korovin mappings

Let `κ` be an uncountable cardinal with `κ ^ ℵ₀ = κ`, let `G` be a group of cardinality `κ` and
let `X` be a nonempty set of cardinality at most `κ`. Then there is a Korovin mapping
`f : G → X`: every assignment of values on a countable subset of `G` is realised by a translate
of `f` (`exists_isKorovin`).

The existence of Korovin mappings is Korovin's theorem (A. V. Korovin, Comment. Math. Univ.
Carolin. 33 (1992) 335–343), cited as Theorem 2 by Hernández and Tkachenko (Topology Appl. 153
(2006)). Korovin's paper was not read; the proof here is our own reconstruction by transfinite
recursion, and it works with a group of cardinality `2 ^ 𝔠` rather than `𝔠`. It is not claimed
as new.

The proof enumerates all countable patterns `(m, v) : (ℕ → G) × (ℕ → X)` in order type `κ`
and chooses, for the pattern of stage `α`, a translation `a α` such that the countable set
`m α · a α` misses every set `m β · a β` of an earlier stage. The map `f` then takes the value
`v α i` at `m α i * a α`, which is well defined by disjointness.

The group used is the free Boolean group `FreeBoolean α` (`TopologyByExample.FreeBoolean`),
the finitely supported functions `α → ZMod 2` written multiplicatively; for `α` of cardinality
`2 ^ 𝔠` it carries a Korovin mapping into every nonempty set of cardinality at most `2 ^ 𝔠`
(`exists_isKorovin_freeBoolean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

open TopologyByExample.NovakRecursion (Index cardinal_initial)

section Avoid

variable {Y : Type}

/-- One stage of the avoiding recursion: a point outside the bad sets of all earlier stages. -/
theorem exists_avoid_step (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α : Index κ) (old : ∀ β, β < α → Y) :
    ∃ y, ∀ β (hβ : β < α), y ∉ bad α β (old β hβ) := by
  let U := ⋃ β : Iio α, bad α β (old β β.property)
  have hU : #U < κ := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt hκ.le (cardinal_initial κ α) ?_)
    refine lt_of_le_of_lt (ciSup_le' fun β ↦ ?_) hκ
    exact mk_le_aleph0_iff.mpr (hbad _ _ _).to_subtype
  have hn : U ≠ Set.univ := by
    intro h
    have : #Y ≤ #U := by rw [h, mk_univ]
    exact (hU.trans_le hY).not_ge this
  obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem U).mp hn
  exact ⟨y, fun β hβ hm ↦ hy (mem_iUnion.mpr ⟨⟨β, hβ⟩, hm⟩)⟩

/-- The points chosen by the avoiding recursion. -/
def avoid (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable) :
    Index κ → Y :=
  wellFounded_lt.fix fun α old ↦ (exists_avoid_step κ hκ hY bad hbad α old).choose

/-- The recursion equation of `avoid`. -/
theorem avoid_eq (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α : Index κ) : avoid κ hκ hY bad hbad α =
      (exists_avoid_step κ hκ hY bad hbad α fun b _ ↦ avoid κ hκ hY bad hbad b).choose := by
  unfold avoid
  exact WellFounded.fix_eq _ _ _

/-- The point of stage `α` avoids the bad sets determined by every earlier point. -/
theorem avoid_spec (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable)
    (α β : Index κ) (hβ : β < α) :
    avoid κ hκ hY bad hbad α ∉ bad α β (avoid κ hκ hY bad hbad β) := by
  rw [avoid_eq κ hκ hY bad hbad α]
  exact (exists_avoid_step κ hκ hY bad hbad α fun b _ ↦ avoid κ hκ hY bad hbad b).choose_spec β hβ

/-- Transfinite selection avoiding countably many bad points per earlier stage: if
`ℵ₀ < κ ≤ #Y`, there is `p : Index κ → Y` with `p α ∉ bad α β (p β)` whenever `β < α`. -/
theorem exists_avoid (κ : Cardinal.{0}) (hκ : ℵ₀ < κ) (hY : κ ≤ #Y)
    (bad : Index κ → Index κ → Y → Set Y) (hbad : ∀ α β y, (bad α β y).Countable) :
    ∃ p : Index κ → Y, ∀ α β, β < α → p α ∉ bad α β (p β) :=
  ⟨avoid κ hκ hY bad hbad, avoid_spec κ hκ hY bad hbad⟩

end Avoid

section Korovin

variable {G X : Type}

/-- A pattern is *consistent* if equal points receive equal values. -/
def PatternConsistent (p : (ℕ → G) × (ℕ → X)) : Prop :=
  ∀ i j, p.1 i = p.1 j → p.2 i = p.2 j

/-- Countable patterns: there are at most `κ` of them when `#G = κ`, `#X ≤ κ`, `κ ^ ℵ₀ = κ`. -/
theorem mk_pattern_le (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) (hpow : κ ^ ℵ₀ = κ) (hG : #G = κ)
    (hX : #X ≤ κ) : #((ℕ → G) × (ℕ → X)) ≤ κ := by
  have h1 : #(ℕ → G) = κ := by simp [hG, hpow]
  have h2 : #(ℕ → X) ≤ κ := by
    rw [mk_arrow]; simpa [hpow] using power_le_power_right (c := ℵ₀) hX
  rw [mk_prod, lift_id, lift_id, h1]
  exact (mul_le_mul_right h2 κ).trans (mul_eq_self hκ).le

/-- **Korovin's theorem.** If `κ` is uncountable with `κ ^ ℵ₀ = κ`, every group of cardinality
`κ` admits a Korovin mapping onto any nonempty set of cardinality at most `κ`. -/
theorem exists_isKorovin [Group G] [Nonempty X] (κ : Cardinal.{0}) (hκ : ℵ₀ < κ)
    (hpow : κ ^ ℵ₀ = κ) (hG : #G = κ) (hX : #X ≤ κ) : ∃ f : G → X, IsKorovin f := by
  classical
  have hG' : Nonempty G := ⟨1⟩
  -- a surjective enumeration of the countable patterns
  have hP : #((ℕ → G) × (ℕ → X)) ≤ #(Index κ) := by
    rw [mk_ord_toType]; exact mk_pattern_le κ hκ.le hpow hG hX
  obtain ⟨ι⟩ := hP
  let e : Index κ → (ℕ → G) × (ℕ → X) := Function.invFun ι
  have he : Function.Surjective e := Function.invFun_surjective ι.injective
  -- the translations
  let bad : Index κ → Index κ → G → Set G := fun α β y ↦
    range fun ij : ℕ × ℕ ↦ ((e α).1 ij.1)⁻¹ * (e β).1 ij.2 * y
  obtain ⟨a, ha⟩ := exists_avoid κ hκ hG.ge bad (fun _ _ _ ↦ countable_range _)
  have hlt : ∀ α β i j, β < α → (e α).1 i * a α ≠ (e β).1 j * a β := by
    intro α β i j hβ heq
    refine ha α β hβ ⟨(i, j), ?_⟩
    simp only [mul_assoc, ← heq, inv_mul_cancel_left]
  have hdisj : ∀ α β i j, (e α).1 i * a α = (e β).1 j * a β → α = β := by
    intro α β i j heq
    rcases lt_trichotomy α β with h | h | h
    · exact absurd heq.symm (hlt β α j i h)
    · exact h
    · exact absurd heq (hlt α β i j h)
  -- the map
  let S : G → Prop := fun g ↦
    ∃ q : Index κ × ℕ, PatternConsistent (e q.1) ∧ g = (e q.1).1 q.2 * a q.1
  let f : G → X := fun g ↦
    if h : S g then (e h.choose.1).2 h.choose.2 else Classical.arbitrary X
  have hf : ∀ α i, PatternConsistent (e α) → f ((e α).1 i * a α) = (e α).2 i := by
    intro α i hc
    have h : S ((e α).1 i * a α) := ⟨(α, i), hc, rfl⟩
    simp only [f, h, ↓reduceDIte]
    have key : ∀ q : Index κ × ℕ, (e α).1 i * a α = (e q.1).1 q.2 * a q.1 →
        (e q.1).2 q.2 = (e α).2 i := by
      rintro ⟨β, j⟩ hq
      obtain rfl := hdisj _ _ _ _ hq
      exact (hc _ _ (mul_right_cancel hq)).symm
    exact key _ h.choose_spec.2
  refine ⟨f, fun M hM h ↦ ?_⟩
  rcases M.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, fun m hm ↦ absurd hm (notMem_empty m)⟩
  obtain ⟨m, rfl⟩ := hM.exists_eq_range hne
  obtain ⟨α, hα⟩ := he (m, h ∘ m)
  have hc : PatternConsistent (e α) := by
    rw [hα]; intro i j hij; exact congrArg h hij
  refine ⟨a α, ?_⟩
  rintro _ ⟨i, rfl⟩
  have := hf α i hc
  rw [hα] at this
  exact this

end Korovin

/-- The free Boolean group on an infinite type has the cardinality of the type. -/
theorem mk_freeBoolean {α : Type} [Infinite α] : #(FreeBoolean α) = #α := by
  change #(α →₀ ZMod 2) = #α
  rw [mk_finsupp_of_infinite]
  refine max_eq_left (le_trans ?_ (aleph0_le_mk α))
  simp [mk_fintype]

/-- `(2 ^ 𝔠) ^ ℵ₀ = 2 ^ 𝔠`. -/
theorem two_pow_continuum_pow_aleph0 : (2 ^ 𝔠 : Cardinal.{0}) ^ ℵ₀ = 2 ^ 𝔠 := by
  rw [← power_mul, continuum_mul_aleph0]

/-- `2 ^ 𝔠` is uncountable. -/
theorem aleph0_lt_two_pow_continuum : ℵ₀ < (2 ^ 𝔠 : Cardinal.{0}) :=
  aleph0_lt_continuum.trans (cantor _)

/-- The free Boolean group on a set of cardinality `2 ^ 𝔠` carries a Korovin mapping into every
nonempty set of cardinality at most `2 ^ 𝔠`. -/
theorem exists_isKorovin_freeBoolean {X : Type} [Nonempty X] (hX : #X ≤ 2 ^ 𝔠) :
    ∃ f : FreeBoolean (2 ^ 𝔠 : Cardinal.{0}).ord.ToType → X, IsKorovin f := by
  have hmk : #(2 ^ 𝔠 : Cardinal.{0}).ord.ToType = 2 ^ 𝔠 := mk_ord_toType _
  have : Infinite (2 ^ 𝔠 : Cardinal.{0}).ord.ToType :=
    infinite_iff.mpr (hmk.symm ▸ aleph0_lt_two_pow_continuum.le)
  exact exists_isKorovin _ aleph0_lt_two_pow_continuum two_pow_continuum_pow_aleph0
    (mk_freeBoolean.trans hmk) hX

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
