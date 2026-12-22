/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Descriptive.Part02
public import InfinitaryLogic.Lomega1omega.All
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Arithmetic

/-!
# `VaughtConjecture.Layer014`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.CountableLoss
section _Consolidated_001

/-! # Countable successor losses and limit continuity give countable complements

A family of sets `D ξ` indexed by countable ordinals, starting at everything, losing only
countably many points at each successor step, and continuous at countable limits (the
intersection of the earlier sets is contained in the limit set), has a countable complement
at every countable index (`compl_countable_of_loss`).  The proof is transfinite induction:
the complement at `ξ + 1` is contained in the complement at `ξ` together with the successor
loss, and the complement at a limit is contained in the countable union of the earlier
complements (inclusions, not equalities: no monotonicity is assumed).

**Exact cardinality** (`mk_eq_aleph_one_of_domains`) needs more: decreasing domains whose
countable-index complements are countable, all nonempty below `ω₁`, and which every point
eventually leaves, exhaust a space of cardinality exactly `ℵ₁`.  Every point lies in some
countable-index complement (at most `ℵ₁ · ℵ₀` points), and a countable space would leave all
its points before one countable index, emptying that domain.  No rank function and no
canonical representatives are chosen.  Nothing here is construction-specific.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.CountableLoss

open Cardinal Set

universe u

/-- The ordinals below a countable ordinal form a countable set. -/
theorem countable_Iio {l : Ordinal.{0}} (hl : l < (aleph 1).ord) : (Set.Iio l).Countable := by
  apply InfinitaryLogic.setCountable_Iio_of_lt_omega1
  simpa only [Cardinal.ord_aleph] using hl

/-- **Countable successor losses and limit continuity give countable complements.** -/
theorem compl_countable_of_loss {X : Type u} (D : Ordinal.{0} → Set X) (h0 : D 0 = Set.univ)
    (hsucc : ∀ ξ, ξ < (aleph 1).ord → (D ξ \ D (ξ + 1)).Countable)
    (hlim : ∀ l, Order.IsSuccLimit l → l < (aleph 1).ord → (⋂ ξ < l, D ξ) ⊆ D l) :
    ∀ β, β < (aleph 1).ord → (D β)ᶜ.Countable := by
  rw [Cardinal.ord_aleph] at hsucc hlim ⊢
  exact InfinitaryLogic.compl_countable_of_loss D h0 hsucc hlim

/-! ## Exact cardinality from decreasing domains

The space is taken in `Type 1`, where the counted quotients live; the ordinal indices are in
`Ordinal.{0}`.  A universe-polymorphic version would only add cardinal lifts. -/

/-- The ordinals below `ω₁` form a set of cardinality `ℵ₁`. -/
theorem mk_Iio_ord_aleph_one : #(Set.Iio (aleph 1).ord) = aleph 1 := by
  rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, Cardinal.lift_aleph, Ordinal.lift_one]

/-- **At most `ℵ₁` points**: every point lies in the countable complement of some domain of
countable index. -/
theorem mk_le_aleph_one_of_domains {X : Type 1} (D : Ordinal.{0} → Set X)
    (hcompl : ∀ β, β < (aleph 1).ord → (D β)ᶜ.Countable)
    (hleave : ∀ x, ∃ β, β < (aleph 1).ord ∧ x ∉ D β) : #X ≤ aleph 1 := by
  choose β hβ hxβ using hleave
  let f : X → Σ b : Set.Iio (aleph 1).ord, ((D b.1)ᶜ : Set X) :=
    fun x => ⟨⟨β x, hβ x⟩, ⟨x, hxβ x⟩⟩
  have hf : Function.Injective f := fun x y hxy =>
    congrArg (fun z : Σ b : Set.Iio (aleph 1).ord, ((D b.1)ᶜ : Set X) => z.2.1) hxy
  calc #X ≤ #(Σ b : Set.Iio (aleph 1).ord, ((D b.1)ᶜ : Set X)) :=
        Cardinal.mk_le_of_injective hf
    _ = Cardinal.sum fun b : Set.Iio (aleph 1).ord => #((D b.1)ᶜ : Set X) :=
        Cardinal.mk_sigma _
    _ ≤ Cardinal.sum fun _ : Set.Iio (aleph 1).ord => aleph 1 :=
        Cardinal.sum_le_sum _ _ fun b =>
          (Cardinal.le_aleph0_iff_set_countable.mpr (hcompl b.1 b.2)).trans
            aleph0_lt_aleph_one.le
    _ = #(Set.Iio (aleph 1).ord) * aleph 1 := Cardinal.sum_const' _ _
    _ = aleph 1 := by
        rw [mk_Iio_ord_aleph_one]
        simp only [Cardinal.aleph_mul_aleph, max_self]

/-- **At least `ℵ₁` points**: a countable space would leave all its points before one
countable index, emptying that domain. -/
theorem aleph_one_le_of_domains {X : Type 1} (D : Ordinal.{0} → Set X) (hanti : Antitone D)
    (hne : ∀ β, β < (aleph 1).ord → (D β).Nonempty)
    (hleave : ∀ x, ∃ β, β < (aleph 1).ord ∧ x ∉ D β) : aleph 1 ≤ #X := by
  by_contra h
  have hX : #X ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.mp (not_le.mp h)
  have hcount : Countable X := Cardinal.mk_le_aleph0_iff.mp hX
  obtain ⟨x₀, -⟩ := hne 0 (Cardinal.isSuccLimit_ord (aleph0_le_aleph 1)).pos
  have : Nonempty X := ⟨x₀⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose β hβ hxβ using hleave
  have hsup : iSup (β ∘ e) < (aleph 1).ord :=
    Ordinal.iSup_lt_of_lt_cof
      (by rw [Cardinal.mk_nat, Cardinal.isRegular_aleph_one.cof_ord]; exact aleph0_lt_aleph_one)
      fun n => hβ (e n)
  obtain ⟨x, hx⟩ := hne _ hsup
  obtain ⟨n, rfl⟩ := he x
  have hbdd : BddAbove (Set.range (β ∘ e)) :=
    ⟨(aleph 1).ord, by rintro _ ⟨m, rfl⟩; exact (hβ (e m)).le⟩
  exact hxβ (e n) (hanti (le_ciSup hbdd n) hx)

/-- **Exact cardinality `ℵ₁`** from decreasing domains: countable complements at countable
indices, nonempty domains below `ω₁`, and eventual departure of every point.  No rank
function and no canonical representatives are chosen. -/
theorem mk_eq_aleph_one_of_domains {X : Type 1} (D : Ordinal.{0} → Set X) (hanti : Antitone D)
    (hcompl : ∀ β, β < (aleph 1).ord → (D β)ᶜ.Countable)
    (hne : ∀ β, β < (aleph 1).ord → (D β).Nonempty)
    (hleave : ∀ x, ∃ β, β < (aleph 1).ord ∧ x ∉ D β) : #X = aleph 1 := by
  rw [Cardinal.ord_aleph] at hcompl hne hleave
  exact InfinitaryLogic.mk_eq_aleph_one_of_domains D hanti hcompl hne hleave

end VaughtConjecture.CountableLoss

end

end _Consolidated_001

-- Source: VaughtConjecture.CountableQuantifierRank
section _Consolidated_002

/-! # Countable quantifier ranks for countably branching infinitary formulas

This is general logic: no Knight language, model construction, or stopping rank is imported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

open FirstOrder Language Cardinal

universe u v u'

/-- The quantifier rank of an `L_{ω₁ω}` formula (countable branching) is a countable ordinal. -/
theorem qrank_lt_ord_aleph_one {L : Language.{u, v}} {γ : Type u'} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ℕ γ n), φ.qrank < (aleph 1).ord := by
  intro n φ
  simpa only [Cardinal.ord_aleph] using BoundedFormulaω.qrank_lt_omega1 φ

end VaughtConjecture

end

end _Consolidated_002

-- Source: VaughtConjecture.DomainSeparation
section _Consolidated_003

/-! # Separation, point tails, persistent cores, and cardinality with a countable core

Generic set-level results about a family of domains `D i` (any index type `I`) and a family of
observations `holds s : Q → Prop` that are eventually homogeneous on the domains.  The first
four are the reviewer's scratch-compiled generic core (2026-09-28, ported with their proofs
unchanged); the last is the cardinality theorem that tolerates a countable persistent core.

* `point_tail_of_isolation`: isolating observations plus homogeneity give **point tails**: for
  every `q` some domain either misses `q` or is `{q}`.
* `no_persistent_of_point_tails`, `exists_failure_of_point_tails`: point tails and cofinal
  successor losses leave no point in every domain (no continuity, countability, or initial
  condition is used).
* `persistent_subsingleton_of_separation`: pairwise separation alone bounds the persistent core
  by one point; it does not empty it.
* `mk_eq_aleph_one_of_countable_core`: decreasing domains indexed by countable ordinals with
  countable complements at countable indices, a countable persistent core, and cofinally many
  nonempty successor losses exhaust a space of cardinality exactly `ℵ₁`.  Eventual departure of
  every point is **not** assumed; the core may be a singleton.

Nothing here mentions ordinals except the last theorem, and nothing is construction-specific.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.DomainSeparation

open Cardinal Set

universe u v w

section Generic

variable {I : Type u} {Q : Type v} {S : Type w}

/-- Isolation plus homogeneous observations gives the pointwise interface actually consumed by
the extinction argument. -/
theorem point_tail_of_isolation
    (D : I → Q → Prop) (holds : S → Q → Prop)
    (isolates : ∀ q : Q, ∃ s : S, ∀ r : Q, holds s r ↔ r = q)
    (homogeneous : ∀ s : S, ∃ i : I,
      ∀ p : Q, D i p → ∀ q : Q, D i q → (holds s p ↔ holds s q)) :
    ∀ q : Q, ∃ i : I, D i q → ∀ r : Q, D i r → r = q := by
  intro q
  obtain ⟨s, hs⟩ := isolates q
  obtain ⟨i, hi⟩ := homogeneous s
  refine ⟨i, ?_⟩
  intro hq r hr
  exact (hs r).mp ((hi q hq r hr).mp ((hs q).mpr rfl))

/-- Cofinal successor losses exclude any point belonging to every domain.  No continuity,
countability, or initial-domain equation is assumed. -/
theorem no_persistent_of_point_tails
    (below : I → I → Prop) (step : I → I) (D : I → Q → Prop)
    (antitone : ∀ i j : I, below i j → ∀ q : Q, D j q → D i q)
    (point_tails : ∀ q : Q, ∃ i : I, D i q → ∀ r : Q, D i r → r = q)
    (cofinal_losses : ∀ i : I, ∃ j : I, below i j ∧
      ∃ r : Q, D j r ∧ ¬ D (step j) r) :
    ∀ q : Q, ¬ (∀ i : I, D i q) := by
  intro q persistent
  obtain ⟨i, hi⟩ := point_tails q
  obtain ⟨j, hij, r, hr, hgone⟩ := cofinal_losses i
  have hrq : r = q := hi (persistent i) r (antitone i j hij r hr)
  apply hgone
  rw [hrq]
  exact persistent (step j)

/-- Classical existence-of-a-failure form; still no stopping rank is defined. -/
theorem exists_failure_of_point_tails
    (below : I → I → Prop) (step : I → I) (D : I → Q → Prop)
    (antitone : ∀ i j : I, below i j → ∀ q : Q, D j q → D i q)
    (point_tails : ∀ q : Q, ∃ i : I, D i q → ∀ r : Q, D i r → r = q)
    (cofinal_losses : ∀ i : I, ∃ j : I, below i j ∧
      ∃ r : Q, D j r ∧ ¬ D (step j) r) :
    ∀ q : Q, ∃ i : I, ¬ D i q := by
  classical
  intro q
  by_contra h
  apply no_persistent_of_point_tails below step D antitone point_tails cofinal_losses q
  intro i
  by_contra hi
  exact h ⟨i, hi⟩

/-- Pairwise separation alone bounds the persistent core by one point.  It does not imply that
this core is empty. -/
theorem persistent_subsingleton_of_separation
    (D : I → Q → Prop) (holds : S → Q → Prop)
    (separates : ∀ p q : Q, p ≠ q → ∃ s : S, ¬ (holds s p ↔ holds s q))
    (homogeneous : ∀ s : S, ∃ i : I,
      ∀ p : Q, D i p → ∀ q : Q, D i q → (holds s p ↔ holds s q))
    (p q : Q) (hp : ∀ i : I, D i p) (hq : ∀ i : I, D i q) : p = q := by
  classical
  by_contra hne
  obtain ⟨s, hs⟩ := separates p q hne
  obtain ⟨i, hi⟩ := homogeneous s
  exact hs (hi p (hp i) q (hq i))

end Generic

/-! ## Cardinality with a countable persistent core -/

/-- A set of countable ordinals that is cofinal in `ω₁` has cardinality `ℵ₁`. -/
theorem aleph_one_le_mk_of_cofinal (T : Set Ordinal.{0}) (hT : ∀ ξ ∈ T, ξ < (aleph 1).ord)
    (hcof : ∀ η, η < (aleph 1).ord → ∃ ξ ∈ T, η ≤ ξ) : aleph 1 ≤ #T := by
  by_contra h
  have hc : #T ≤ ℵ₀ := Cardinal.lt_aleph_one_iff.mp (not_le.mp h)
  have hcount : Countable T := Cardinal.mk_le_aleph0_iff.mp hc
  obtain ⟨ξ₀, hξ₀, -⟩ := hcof 0 (Cardinal.isSuccLimit_ord (aleph0_le_aleph 1)).pos
  have : Nonempty T := ⟨⟨ξ₀, hξ₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat T
  have hsup : iSup (fun n => (e n).1) < (aleph 1).ord :=
    Ordinal.iSup_lt_of_lt_cof
      (by rw [Cardinal.mk_nat, Cardinal.isRegular_aleph_one.cof_ord]; exact aleph0_lt_aleph_one)
      fun n => hT _ (e n).2
  have hlim := Cardinal.isSuccLimit_ord (aleph0_le_aleph 1)
  obtain ⟨ξ, hξT, hle⟩ := hcof _ (hlim.succ_lt hsup)
  obtain ⟨n, hn⟩ := he ⟨ξ, hξT⟩
  have hbdd : BddAbove (Set.range fun n => (e n).1) :=
    ⟨(aleph 1).ord, by rintro _ ⟨m, rfl⟩; exact (hT _ (e m).2).le⟩
  have : (e n).1 ≤ iSup fun n => (e n).1 := le_ciSup hbdd n
  rw [hn] at this
  exact absurd (hle.trans this) (not_le.mpr (Order.lt_succ _))

/-- **Exact cardinality with a countable persistent core.**  Decreasing domains, countable
complements at countable indices, a countable persistent core, and cofinally many nonempty
successor losses below `ω₁` give `#X = ℵ₁`.  No point is required to leave. -/
theorem mk_eq_aleph_one_of_countable_core {X : Type 1} (D : Ordinal.{0} → Set X)
    (hanti : Antitone D)
    (hcompl : ∀ β, β < (aleph 1).ord → (D β)ᶜ.Countable)
    (hcore : (⋂ β < (aleph 1).ord, D β).Countable)
    (hloss : ∀ η, η < (aleph 1).ord → ∃ ξ, η ≤ ξ ∧ ξ < (aleph 1).ord ∧
      (D ξ \ D (ξ + 1)).Nonempty) :
    #X = aleph 1 := by
  apply le_antisymm
  · -- every point is in the core or leaves some countable-index domain
    have hcov : (Set.univ : Set X) = (⋂ β < (aleph 1).ord, D β) ∪
        ⋃ β ∈ Set.Iio (aleph 1).ord, (D β)ᶜ := by
      ext x
      simp only [Set.mem_univ, true_iff, Set.mem_union, Set.mem_iInter, Set.mem_iUnion,
        Set.mem_compl_iff, Set.mem_Iio]
      by_cases h : ∀ β < (aleph 1).ord, x ∈ D β
      · exact Or.inl h
      · push Not at h
        obtain ⟨β, hβ, hx⟩ := h
        exact Or.inr ⟨β, hβ, hx⟩
    have hcount : (Set.univ : Set X).Countable ∨ True := Or.inr trivial
    calc #X = #(Set.univ : Set X) := Cardinal.mk_univ.symm
      _ ≤ #((⋂ β < (aleph 1).ord, D β) ∪ ⋃ β ∈ Set.Iio (aleph 1).ord, (D β)ᶜ : Set X) := by
          rw [hcov]
      _ ≤ #(⋂ β < (aleph 1).ord, D β : Set X) +
          #(⋃ β ∈ Set.Iio (aleph 1).ord, (D β)ᶜ : Set X) := Cardinal.mk_union_le _ _
      _ ≤ aleph 1 + aleph 1 := by
          gcongr
          · exact (Cardinal.le_aleph0_iff_set_countable.mpr hcore).trans aleph0_lt_aleph_one.le
          · calc #(⋃ β ∈ Set.Iio (aleph 1).ord, (D β)ᶜ : Set X)
                ≤ #(Set.Iio (aleph 1).ord) * ⨆ β : Set.Iio (aleph 1).ord, #((D β.1)ᶜ : Set X) :=
                  Cardinal.mk_biUnion_le _ _
              _ ≤ aleph 1 * aleph 1 := by
                  rw [CountableLoss.mk_Iio_ord_aleph_one]
                  gcongr
                  exact ciSup_le' fun β =>
                    (Cardinal.le_aleph0_iff_set_countable.mpr (hcompl β.1 β.2)).trans
                      aleph0_lt_aleph_one.le
              _ = aleph 1 := by simp only [Cardinal.aleph_mul_aleph, max_self]
      _ = aleph 1 := by simp only [Cardinal.aleph_add_aleph, max_self]
  · -- one point from each nonempty loss; losses are pairwise disjoint by antitonicity
    classical
    let T : Set Ordinal.{0} := {ξ | ξ < (aleph 1).ord ∧ (D ξ \ D (ξ + 1)).Nonempty}
    have hT : ∀ ξ ∈ T, ξ < (aleph 1).ord := fun _ h => h.1
    have hcof : ∀ η, η < (aleph 1).ord → ∃ ξ ∈ T, η ≤ ξ := fun η hη => by
      obtain ⟨ξ, hηξ, hξ, hne⟩ := hloss η hη
      exact ⟨ξ, ⟨hξ, hne⟩, hηξ⟩
    let pick : T → X := fun ξ => ξ.2.2.some
    have hpick : ∀ ξ : T, pick ξ ∈ D ξ.1 \ D (ξ.1 + 1) := fun ξ => ξ.2.2.some_mem
    have hinj : Function.Injective pick := by
      intro ξ ζ hξζ
      by_contra hne
      rcases lt_or_gt_of_ne (Subtype.coe_ne_coe.mpr hne) with hlt | hlt
      · have h1 : ξ.1 + 1 ≤ ζ.1 := Order.add_one_le_iff.mpr hlt
        exact (hpick ξ).2 (hξζ ▸ hanti h1 (hpick ζ).1)
      · have h1 : ζ.1 + 1 ≤ ξ.1 := Order.add_one_le_iff.mpr hlt
        exact (hpick ζ).2 (hξζ.symm ▸ hanti h1 (hpick ξ).1)
    exact (aleph_one_le_mk_of_cofinal T hT hcof).trans (Cardinal.mk_le_of_injective hinj)

end VaughtConjecture.DomainSeparation

end

end _Consolidated_003

-- Source: VaughtConjecture.FiltrationCertificate
section _Consolidated_004

/-! # A filtration certificate for counting and homogeneous observations

The construction supplies decreasing domains, countable successor losses, limit continuity,
cofinally nonempty losses, and homogeneous observations separating points. Standard countable
loss induction and separation then give cardinality `ℵ₁` and a countable truth side for each
observation. No stopping rank, eventual departure, or descriptive-set dichotomy is assumed.

The class presentation is in `Type 1`, matching the existing cardinality theorem. Observations
may live in any universe. The logic/DST application, including actual-satisfaction readback,
is separate in `Spectrum.FiltrationCertificate`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

open Cardinal Set
universe u

/-- Explicit receipts for the generic filtration argument. Homogeneity only needs some
countable threshold per observation; applications may supply its quantifier rank. -/
structure FiltrationCertificate (Q : Type 1) (O : Type u) (truth : O → Q → Prop) where
  domain : Ordinal.{0} → Set Q
  zero : domain 0 = Set.univ
  antitone : Antitone domain
  loss_countable : ∀ ξ, ξ < (aleph 1).ord → (domain ξ \ domain (ξ + 1)).Countable
  limit : ∀ l, Order.IsSuccLimit l → l < (aleph 1).ord → (⋂ ξ < l, domain ξ) ⊆ domain l
  cofinal_losses : ∀ η, η < (aleph 1).ord → ∃ ξ, η ≤ ξ ∧ ξ < (aleph 1).ord ∧
    (domain ξ \ domain (ξ + 1)).Nonempty
  separates : ∀ p q, p ≠ q → ∃ s, ¬ (truth s p ↔ truth s q)
  homogeneous : ∀ s, ∃ ξ, ξ < (aleph 1).ord ∧
    ∀ p ∈ domain ξ, ∀ q ∈ domain ξ, (truth s p ↔ truth s q)

namespace FiltrationCertificate

variable {Q : Type 1} {O : Type u} {truth : O → Q → Prop}
variable (c : FiltrationCertificate Q O truth)

/-- Countable losses accumulate to countable complements below `ω₁`. -/
theorem compl_countable {β : Ordinal.{0}} (hβ : β < (aleph 1).ord) :
    (c.domain β)ᶜ.Countable :=
  CountableLoss.compl_countable_of_loss c.domain c.zero c.loss_countable c.limit β hβ

/-- Separation bounds the persistent core by one point, without proving it empty. -/
theorem persistent_core_countable : (⋂ ξ < (aleph 1).ord, c.domain ξ).Countable := by
  apply Set.Subsingleton.countable
  intro p hp q hq
  exact DomainSeparation.persistent_subsingleton_of_separation
    (fun i : {ξ : Ordinal.{0} // ξ < (aleph 1).ord} => (· ∈ c.domain i.1))
    truth c.separates (fun s => by
      obtain ⟨ξ, hξ, h⟩ := c.homogeneous s
      exact ⟨⟨ξ, hξ⟩, h⟩)
    p q (fun i => Set.mem_iInter₂.mp hp i.1 i.2)
    (fun i => Set.mem_iInter₂.mp hq i.1 i.2)

include c in
/-- Counting uses only the countable persistent core, not eventual departure. -/
theorem cardinality : #Q = aleph 1 :=
  DomainSeparation.mk_eq_aleph_one_of_countable_core c.domain c.antitone
    (fun _ h => c.compl_countable h) c.persistent_core_countable c.cofinal_losses

include c in
/-- Sentence-minimality when observations are sentences: one truth side is countable. -/
theorem countable_truth_side (s : O) :
    ({q | truth s q} : Set Q).Countable ∨ ({q | ¬ truth s q} : Set Q).Countable := by
  obtain ⟨ξ, hξ, hh⟩ := c.homogeneous s
  have hc := c.compl_countable hξ
  by_cases h : ∃ q ∈ c.domain ξ, truth s q
  · obtain ⟨q, hq, ht⟩ := h
    apply Or.inr
    apply hc.mono
    intro p hp hpd
    exact hp ((hh p hpd q hq).mpr ht)
  · apply Or.inl
    apply hc.mono
    intro q hq hqd
    exact h ⟨q, hqd, hq⟩

end FiltrationCertificate
end VaughtConjecture

end

end _Consolidated_004

-- Source: VaughtConjecture.Spectrum.BFBoundednessThinness
section _Consolidated_005

/-! # Thinness from countably many back-and-forth observations

Uniform analytic separation bounds the BF levels needed to distinguish a Cantor
antichain. A countable observation range at that level would then contain an
injection of Cantor space. No sentence recovery, invariant separation, or
measurability of the ambient class or its observation maps is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Spectrum

open FirstOrder Language MeasureTheory Set

universe u v w
variable {L : Language.{u, v}} [L.IsRelational]

/-- Countable observations give countable BF quotients; observations need not descend to
the quotient. Choose one representative per BF class and use observation equality only
in the direction that implies BF equivalence. -/
theorem bfScattered_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
    obs η c = obs η d → CodeBFEquiv η c.1 d.1) : BFScattered C :=
  FirstOrder.Language.bfScattered_of_countable_bfObservations C obs hc hobs

/-- Countably many observations determining empty-tuple BF equivalence at each
countable level rule out a Cantor antichain. The observations need not be measurable. -/
theorem no_cantorAntichain_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
      obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    ¬ HasCantorAntichainOn (structureIsoSetoid L) C :=
  FirstOrder.Language.not_hasCantorAntichainOn_of_countable_bfObservations C obs hc hobs

/-- Thinness follows from countable BF-determining observations. Countability of
the signature is used only to obtain a Cantor antichain from a perfect one. -/
theorem isThinOn_of_countable_bfObservations [Countable (Σ n, L.Relations n)]
    (C : Set (StructureSpace L)) {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
      obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    IsThinOn (structureIsoSetoid L) C :=
  FirstOrder.Language.isThinOn_of_countable_bfObservations C obs hc hobs

end VaughtConjecture.Spectrum

end

end _Consolidated_005
