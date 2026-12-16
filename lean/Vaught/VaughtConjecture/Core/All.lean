/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Lomega1omega.All
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Nat.Cast.Order.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.Logic.Function.Defs
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import PalomarProof.Infinitary.All

/-!
# `VaughtConjecture.Core.All`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.CapCompatibleExtension
section _Consolidated_001

/-! # Simultaneous compatibility of unique extensions

An injective restriction commuting with a family of operations reflects compatibility with
each operation. Surjectivity supplies one extension before any operation or ambient is chosen.
The types may be lawful-section spaces; closure under permitted operations then belongs in the
operations' types. No order, idempotence, or existence from uniqueness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.CapCompatibleExtension

variable {X Y Γ : Type*} (restrict : X → Y)
  (capX : Γ → X → X) (capY : Γ → Y → Y)

/-- Any extension preserves all compatible caps against all ambients. -/
theorem preserves_all (hinj : Function.Injective restrict)
    (hcomm : ∀ γ x, restrict (capX γ x) = capY γ (restrict x))
    {p : Y} {z : X} (hz : restrict z = p) :
    ∀ γ q, capY γ p = capY γ (restrict q) → capX γ z = capX γ q := by
  intro γ q hq
  apply hinj
  rw [hcomm, hcomm, hz]
  exact hq

/-- Choose the extension once, independently of both the cap and the ambient. -/
theorem exists_extension (hr : Function.Bijective restrict)
    (hcomm : ∀ γ x, restrict (capX γ x) = capY γ (restrict x)) (p : Y) :
    ∃ z : X, restrict z = p ∧
      ∀ γ q, capY γ p = capY γ (restrict q) → capX γ z = capX γ q := by
  obtain ⟨z, hz⟩ := hr.2 p
  exact ⟨z, hz, preserves_all restrict capX capY hr.1 hcomm hz⟩

end VaughtConjecture.CapCompatibleExtension

end

end _Consolidated_001

-- Source: VaughtConjecture.CountableCover
section _Consolidated_002

/-! # Countability from an overlapping cover by subsingleton conditions

The descriptions need not form a partition or a canonical invariant. Choosing any covering
description gives an injection into the countable index type. No model theory is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.CountableCover

/-- Countably many conditions, each met by at most one member of a family and jointly
covering it, make the family countable. -/
theorem countable_of_cover {ι κ : Type*} [Countable κ] (P : κ → ι → Prop)
    (hsub : ∀ c i j, P c i → P c j → i = j) (hcover : ∀ i, ∃ c, P c i) : Countable ι := by
  choose c hc using hcover
  refine Function.Injective.countable (f := c) fun i j h => hsub (c i) i j (hc i) ?_
  rw [h]
  exact hc j

end VaughtConjecture.CountableCover

end

end _Consolidated_002

-- Source: VaughtConjecture.CountableLoss
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.CountableQuantifierRank
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.DirectedNat
section _Consolidated_005

/-! # Stabilization of directed natural-valued observations

These elementary order/filter facts have no model-theoretic hypotheses. A monotone
natural-valued observation on a nonempty directed preorder either attains a maximum and
is eventually constant, or tends to infinity. Finite synchronization is filter intersection.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.DirectedNat

open Filter

variable {D : Type*} [Preorder D] [Nonempty D] [IsDirectedOrder D]
  {f : D → ℕ}

/-- A bounded monotone observation attains its eventual constant value. -/
theorem eventually_eq_of_bddAbove (hf : Monotone f) (hb : BddAbove (Set.range f)) :
    ∃ i : D, ∀ᶠ j in atTop, f j = f i := by
  obtain ⟨i, hi⟩ := Nat.sSup_mem (Set.range_nonempty f) hb
  refine ⟨i, eventually_atTop.mpr ⟨i, fun j hij => ?_⟩⟩
  exact le_antisymm ((le_csSup hb ⟨j, rfl⟩).trans_eq hi.symm) (hf hij)

/-- Cofinal occurrences of one value of a monotone observation are eventual constancy. -/
theorem frequently_eq_iff_eventually_eq (hf : Monotone f) (k : ℕ) :
    (∃ᶠ i in atTop, f i = k) ↔ ∀ᶠ i in atTop, f i = k := by
  constructor
  · intro h
    obtain ⟨i, _, hi⟩ := frequently_atTop.mp h (Classical.arbitrary D)
    refine eventually_atTop.mpr ⟨i, fun j hij => ?_⟩
    obtain ⟨l, hjl, hl⟩ := frequently_atTop.mp h j
    exact le_antisymm (hl ▸ hf hjl) (hi ▸ hf hij)
  · exact Eventually.frequently

/-- The bounded/unbounded dichotomy for monotone natural-valued observations. -/
theorem eventually_constant_or_tendsto (hf : Monotone f) :
    (∃ k : ℕ, ∀ᶠ i in atTop, f i = k) ∨ Tendsto f atTop atTop := by
  by_cases hb : BddAbove (Set.range f)
  · obtain ⟨i, hi⟩ := eventually_eq_of_bddAbove hf hb
    exact Or.inl ⟨f i, hi⟩
  · right
    apply hf.tendsto_atTop_atTop_iff.mpr
    intro k
    by_contra h
    push Not at h
    exact hb ⟨k, by rintro _ ⟨i, rfl⟩; exact (h i).le⟩

/-- Finitely many eventual requirements hold on a common tail above any chosen base. -/
theorem synchronize {ι : Type*} [Finite ι] (P : ι → D → Prop)
    (hP : ∀ i, ∀ᶠ d in atTop, P i d) (base : D) :
    ∃ d, base ≤ d ∧ ∀ e, d ≤ e → ∀ i, P i e := by
  obtain ⟨d, hd⟩ := eventually_atTop.mp (Filter.eventually_all.mpr hP)
  obtain ⟨e, hbe, hde⟩ := exists_ge_ge base d
  exact ⟨e, hbe, fun e' he' => hd e' (hde.trans he')⟩

end VaughtConjecture.DirectedNat

end

end _Consolidated_005

-- Source: VaughtConjecture.DomainSeparation
section _Consolidated_006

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

end _Consolidated_006

-- Source: VaughtConjecture.FiltrationCertificate
section _Consolidated_007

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

end _Consolidated_007

-- Source: VaughtConjecture.InfinitaryRelabel
section _Consolidated_008

/-! # Relabelling free variables in infinitary formulas

General syntax, satisfaction, and quantifier-rank transport, independent of the
Knight comparison construction. Extracted unchanged from `Knight/SentenceAgreement`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language.BoundedFormulaInf

universe u v u' u'' uι w

variable {L : Language.{u, v}} {ι : Type uι} {α : Type u'} {β : Type u''}

/-- Relabelling the free variables of an infinitary formula along `g : α → β`. -/
def relabelFree (g : α → β) : ∀ {n : ℕ}, L.BoundedFormulaInf ι α n → L.BoundedFormulaInf ι β n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal (t₁.relabel (Sum.map g id)) (t₂.relabel (Sum.map g id))
  | _, .rel R ts => .rel R fun i => (ts i).relabel (Sum.map g id)
  | _, .imp φ ψ => .imp (relabelFree g φ) (relabelFree g ψ)
  | _, .all φ => .all (relabelFree g φ)
  | _, .iSup φs => .iSup fun i => relabelFree g (φs i)
  | _, .iInf φs => .iInf fun i => relabelFree g (φs i)

variable {M : Type w} [L.Structure M]

/-- Relabelling free variables is realized along the composite valuation. -/
theorem realize_relabelFree (g : α → β) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ι α n) (v : β → M) (xs : Fin n → M),
      (relabelFree g φ).Realize v xs ↔ φ.Realize (v ∘ g) xs := by
  intro n φ
  induction φ with
  | falsum => intro v xs; exact Iff.rfl
  | equal t₁ t₂ =>
    intro v xs
    change (t₁.relabel (Sum.map g id)).realize (Sum.elim v xs) =
        (t₂.relabel (Sum.map g id)).realize (Sum.elim v xs) ↔
      t₁.realize (Sum.elim (v ∘ g) xs) = t₂.realize (Sum.elim (v ∘ g) xs)
    rw [Term.realize_relabel, Term.realize_relabel, Sum.elim_comp_map]
    rfl
  | rel R ts =>
    intro v xs
    change Structure.RelMap R (fun i => ((ts i).relabel (Sum.map g id)).realize (Sum.elim v xs)) ↔
      Structure.RelMap R fun i => (ts i).realize (Sum.elim (v ∘ g) xs)
    simp only [Term.realize_relabel, Sum.elim_comp_map]
    rfl
  | imp φ ψ ihφ ihψ =>
    intro v xs
    exact imp_congr (ihφ v xs) (ihψ v xs)
  | all φ ih =>
    intro v xs
    exact forall_congr' fun y => ih v (Fin.snoc xs y)
  | iSup φs ih =>
    intro v xs
    exact exists_congr fun i => ih i v xs
  | iInf φs ih =>
    intro v xs
    exact forall_congr' fun i => ih i v xs

/-- Relabelling free variables preserves the quantifier rank. -/
theorem qrank_relabelFree (g : α → β) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ι α n), (relabelFree g φ).qrank = φ.qrank := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ =>
    change max (relabelFree g φ).qrank (relabelFree g ψ).qrank = max φ.qrank ψ.qrank
    rw [ihφ, ihψ]
  | all φ ih =>
    change Order.succ (relabelFree g φ).qrank = Order.succ φ.qrank
    rw [ih]
  | iSup φs ih =>
    change (⨆ i, (relabelFree g (φs i)).qrank) = ⨆ i, (φs i).qrank
    exact iSup_congr ih
  | iInf φs ih =>
    change (⨆ i, (relabelFree g (φs i)).qrank) = ⨆ i, (φs i).qrank
    exact iSup_congr ih

end FirstOrder.Language.BoundedFormulaInf

end

end _Consolidated_008

-- Source: VaughtConjecture.JumpClosedCore
section _Consolidated_009

/-! # The topology-free combinatorial core of finite-vector jumps

A jump keeps coordinates at most its natural cutoff and sends the others to
top. Finite-coordinate agreement and escape above one cutoff suffice to
reconstruct a completed vector. These APIs retain their original namespace,
statements, and proofs from `JumpClosed`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.JumpClosed

open Filter

variable {I : Type*}

/-- The jump at `K` of a band vector: coordinates at most `K` stay, the others escape to `⊤`. -/
def jump (K : ℕ) (u : I → ℕ∞) : I → ℕ∞ := fun i => if u i ≤ K then u i else ⊤

/-- A vector is `K`-approximated by `u` when `u` agrees with it at its finite coordinates and
strictly exceeds `K` at its infinite ones. -/
def Approximates (K : ℕ) (u r : I → ℕ∞) : Prop :=
  ∀ i, (r i ≠ ⊤ → u i = r i) ∧ (r i = ⊤ → (K : ℕ∞) < u i)

/-- The jump at `K` of a `K`-approximation is the vector itself, once `K` bounds its finite
coordinates. -/
theorem jump_eq_of_approximates {K : ℕ} {u r : I → ℕ∞} (h : Approximates K u r)
    (hK : ∀ i, r i ≠ ⊤ → r i ≤ K) : jump K u = r := by
  funext i
  obtain ⟨h1, h2⟩ := h i
  by_cases hr : r i = ⊤
  · exact (ite_eq_right (not_le.mpr (h2 hr))).trans hr.symm
  · exact (ite_eq_left ((h1 hr).symm ▸ hK i hr)).trans (h1 hr)

variable [Finite I] {A : Set (I → ℕ∞)}

/-- **The combinatorial core**: if a set is closed under the jump at every sufficiently large
threshold, it contains every vector that has a `K`-approximation in it for every `K`. -/
theorem mem_of_approximates (hA : ∀ᶠ K : ℕ in atTop, ∀ u ∈ A, jump K u ∈ A) {r : I → ℕ∞}
    (hr : ∀ K : ℕ, ∃ u ∈ A, Approximates K u r) : r ∈ A := by
  have := Fintype.ofFinite I
  let B : ℕ := Finset.univ.sup fun i => (r i).toNat
  obtain ⟨K, hjump, hBK⟩ := (hA.and (eventually_ge_atTop B)).exists
  obtain ⟨u, hu, hur⟩ := hr K
  refine jump_eq_of_approximates hur (fun i hi => ?_) ▸ hjump u hu
  rw [← ENat.natCast_toNat hi]
  exact Nat.cast_le.mpr ((Finset.le_sup (f := fun i => (r i).toNat) (Finset.mem_univ i)).trans hBK)

omit [Finite I] in
/-- Every vector `K`-approximates itself. -/
theorem approximates_self (K : ℕ) (r : I → ℕ∞) : Approximates K r r :=
  fun _ => ⟨fun _ => rfl, fun h => h ▸ ENat.natCast_lt_top K⟩

end VaughtConjecture.JumpClosed

end

end _Consolidated_009

-- Source: VaughtConjecture.DirectedFiniteJump
section _Consolidated_010

/-! # Finite jumps reconstruct directed natural-vector suprema

Monotone natural observations on a nonempty directed preorder attain each
finite completed coordinate on a tail and escape every finite cutoff at each
infinite coordinate. Finitely many such requirements synchronize. One cutoff
beyond every finite completed coordinate therefore reconstructs the whole
completed vector by jumping observations on a common tail.

Coordinates may be empty; index and coordinate universes are independent.
There is no countability hypothesis, topology, or project stable machinery.
The cutoff is fixed before the base index is chosen, but the witness index
may depend on that base. An arbitrary jump-preserved predicate consequently
passes from all finite observations to their completed vector.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.DirectedFiniteJump

open Filter JumpClosed

universe u v

variable {I : Type u} [Preorder I] [Nonempty I] [IsDirectedOrder I]
  {J : Type v} [Finite J]

omit [IsDirectedOrder I] in
private theorem eventually_approximates_coordinate (f : I → ℕ) (hf : Monotone f) (K : ℕ) :
    ∀ᶠ i in atTop,
      ((⨆ a, (f a : ℕ∞)) ≠ ⊤ → (f i : ℕ∞) = ⨆ a, (f a : ℕ∞)) ∧
      ((⨆ a, (f a : ℕ∞)) = ⊤ → (K : ℕ∞) < f i) := by
  by_cases hr : (⨆ a, (f a : ℕ∞)) = ⊤
  · obtain ⟨a, ha⟩ := lt_iSup_iff.mp (hr ▸ ENat.natCast_lt_top K)
    filter_upwards [eventually_ge_atTop a] with i hai
    exact ⟨fun h => (h hr).elim,
      fun _ => ha.trans_le (ENat.natCast_le_natCast.mpr (hf hai))⟩
  · obtain ⟨a, ha⟩ := ENat.exists_eq_iSup_of_lt_top (lt_top_iff_ne_top.mpr hr)
    filter_upwards [eventually_ge_atTop a] with i hai
    exact ⟨fun _ => le_antisymm (le_iSup (fun a => (f a : ℕ∞)) i)
      (ha ▸ ENat.natCast_le_natCast.mpr (hf hai)), fun h => (hr h).elim⟩

/-- Above any base, all finite-coordinate attainments and infinite-coordinate
escapes hold together on one common tail. -/
theorem exists_approximates_iSup_above (f : J → I → ℕ) (hf : ∀ j, Monotone (f j))
    (K : ℕ) (base : I) :
    ∃ i : I, base ≤ i ∧ ∀ a, i ≤ a →
      Approximates K (fun j => (f j a : ℕ∞)) (fun j => ⨆ b, (f j b : ℕ∞)) :=
  DirectedNat.synchronize _ (fun j => eventually_approximates_coordinate (f j) (hf j) K) base

/-- One sufficiently large cutoff reconstructs the completed vector on a
tail. The cutoff bounds every finite completed coordinate simultaneously. -/
theorem exists_eventually_jump_eq_iSup (f : J → I → ℕ) (hf : ∀ j, Monotone (f j))
    (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ᶠ i in atTop,
      jump K (fun j => (f j i : ℕ∞)) = (fun j => ⨆ a, (f j a : ℕ∞)) := by
  classical
  let := Fintype.ofFinite J
  let r : J → ℕ∞ := fun j => ⨆ a, (f j a : ℕ∞)
  let B : ℕ := Finset.univ.sup fun j => (r j).toNat
  let K : ℕ := max K0 B
  have hK : ∀ j, r j ≠ ⊤ → r j ≤ K := by
    intro j hj
    rw [← ENat.natCast_toNat hj]
    exact ENat.natCast_le_natCast.mpr
      ((Finset.le_sup (f := fun j => (r j).toNat) (Finset.mem_univ j)).trans (le_max_right K0 B))
  obtain ⟨i, _, hi⟩ := exists_approximates_iSup_above f hf K (Classical.arbitrary I)
  exact ⟨K, le_max_left K0 B,
    eventually_atTop.mpr ⟨i, fun a hia => jump_eq_of_approximates (hi a hia) hK⟩⟩

/-- The cutoff is independent of the requested base index; the reconstructing
finite observation can always be chosen above that base. -/
theorem exists_jump_eq_iSup_above (f : J → I → ℕ) (hf : ∀ j, Monotone (f j)) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ i0 : I, ∃ i : I, i0 ≤ i ∧
      jump K (fun j => (f j i : ℕ∞)) = (fun j => ⨆ a, (f j a : ℕ∞)) := by
  obtain ⟨K, hK, h⟩ := exists_eventually_jump_eq_iSup f hf K0
  obtain ⟨base, hbase⟩ := eventually_atTop.mp h
  refine ⟨K, hK, fun i0 => ?_⟩
  obtain ⟨i, hi0, hi⟩ := exists_ge_ge i0 base
  exact ⟨i, hi0, hbase i hi⟩

/-- A predicate preserved by every jump above `K0` passes from all finite
observations to the completed vector. No topological closedness is assumed. -/
theorem predicate_iSup_of_jump (f : J → I → ℕ) (hf : ∀ j, Monotone (f j)) (K0 : ℕ)
    (P : (J → ℕ∞) → Prop)
    (hjump : ∀ K : ℕ, K0 ≤ K → ∀ z : J → ℕ∞, P z → P (jump K z))
    (hfinite : ∀ i : I, P (fun j => (f j i : ℕ∞))) :
    P (fun j => ⨆ i, (f j i : ℕ∞)) := by
  obtain ⟨K, hK, h⟩ := exists_jump_eq_iSup_above f hf K0
  obtain ⟨i, _, hi⟩ := h (Classical.arbitrary I)
  rw [← hi]
  exact hjump K hK _ (hfinite i)

end VaughtConjecture.DirectedFiniteJump

end

end _Consolidated_010
