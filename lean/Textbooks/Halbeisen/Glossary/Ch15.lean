/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen glossary, Chapter 15: The Notion of Forcing

This file gives the glossary of Chapter 15. It defines the notion of a forcing notion (a preorder with
a smallest element in which every condition has two incompatible extensions), the particular forcing
notions of the chapter (the Cohen posets `C_κ` and `C`, the ultrafilter forcing `U`, and the posets
`K_α`), the notions of open and dense sets, dense sets above a condition, dense embeddings, and the
closure and chain conditions `σ`-closed, `κ`-closed and `κ`-cc.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A finite partial function from `I` to `J` is `Halbeisen.FnPoset I J` from Chapter 14,
  and `Fn(I, J)` is that poset. Colourings and functions are total.
* A forcing notion is a type `P` with a `Preorder` instance; the order is not required to be
  antisymmetric. The order is the forcing order: `p ≤ q` says that `q` is stronger than `p`, and `p`
  is weaker than `q`. Mathlib's `≤` is used unchanged, so no declaration is made for "weaker" and
  "stronger".
* Incompatibility, compatibility and antichains are those of Chapter 6, applied to the forcing order
  (`Halbeisen.Compatible`, `Halbeisen.Incompatible`, `Halbeisen.IsForcingAntichain`). An antichain
  is a set whose distinct members are pairwise incompatible; this is not Mathlib's `IsAntichain`.
* Open means upwards closed (`IsUpperSet`). Dense means cofinal (`IsCofinal`). Dense above a
  condition `p` means dense in the cone of conditions at least `p`.
* A filter on a forcing notion (`Halbeisen.IsPosetFilter`, from Chapter 14) is a non-empty,
  downwards closed and upwards directed set. This is the Chapter 14 poset filter, not Mathlib's
  `Filter`, and it is not the Chapter 6 filter, which uses the opposite order.
* "Countable" means `Set.Countable`, which includes finite sets.
* The cardinal `κ` used as an index is realised by the type `κ.out`, which has cardinality `κ`. The
  ordinal indices `γ` of sequences range over `Ordinal.{u}`; a sequence is a total function on the
  ordinals, and only its values below `γ` matter.
* Forcing notions live in the universe of the statement: posets in `Type u`, cardinal invariants in
  `Cardinal.{u}`, with ω-based objects in universe 0. `C_κ` (for `κ : Cardinal.{u}`) and `K_α` (for
  `α : Ordinal.{u}`) are universe-polymorphic; `C` and `U` are in `Type`.
* The order-theoretic notions of the chapter (open dense, dense above, dense embedding, σ-closed,
  κ-closed, κ-cc, ccc) are defined for every preorder, not only for forcing notions; a statement about
  a forcing notion adds the hypothesis `IsForcingNotion P`.
* Named objects: `C_κ` is `Halbeisen.CohenPoset κ`, `C` is `Halbeisen.CohenForcing`, `U` is
  `Halbeisen.UltrafilterForcing`, `K_α` (written `𝕂_α` in the book) is `Halbeisen.KPoset α`.

Notions whose Lean definition drops a condition of the book (the regularity of `κ` in `κ`-cc, the
infinitude of `κ` in `κ`-closed, the positivity of `κ` in `C_κ`, and the requirement that the poset be
a forcing notion) are listed in the dropped-conditions
file `ch15.dropped.json`. Statements restore the condition wherever the book relies on it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

-- Halbeisen 15.D.weaker_stronger: mathlib. No declaration: `p ≤ q` in a forcing order reads as
-- "`p` is weaker than `q`, and `q` is stronger than `p`".

/-- Halbeisen 15.D.forcing_notion. New: a forcing notion is a preorder with a smallest element, in
which every condition has two incompatible extensions. The order need not be antisymmetric. Mathlib
has no combined notion of this shape. -/
def IsForcingNotion (P : Type u) [Preorder P] : Prop :=
  (∃ p₀ : P, ∀ q : P, p₀ ≤ q) ∧
    ∀ p : P, ∃ q₁ q₂ : P, p ≤ q₁ ∧ p ≤ q₂ ∧ Incompatible (· ≤ ·) q₁ q₂

/-- Halbeisen 15.D.cohen_forcing_notions. Variant of Chapter 14's `FnPoset`: the Cohen poset `C_κ` is
the poset `Fn(κ × ω, 2)` of finite partial functions from `κ.out × ℕ` to `Fin 2`, with the order of
`FnPoset` (`p ≤ q` when `q` extends `p`). The book takes `κ > 0`; this definition does not, see the
dropped-conditions file. The bridge is `CohenPoset.toFn_le_iff`. -/
def CohenPoset (κ : Cardinal.{u}) : Type u :=
  FnPoset (κ.out × ℕ) (Fin 2)

/-- Halbeisen 15.D.cohen_forcing_notions. Variant: the order on `C_κ` is the order of `Fn(κ × ω, 2)`. -/
instance CohenPoset.instPreorder (κ : Cardinal.{u}) : Preorder (CohenPoset κ) :=
  inferInstanceAs (Preorder (FnPoset (κ.out × ℕ) (Fin 2)))

/-- Halbeisen 15.D.cohen_forcing_notions. Variant: the empty finite partial function is a condition
of `C_κ`. -/
instance CohenPoset.instInhabited (κ : Cardinal.{u}) : Inhabited (CohenPoset κ) :=
  inferInstanceAs (Inhabited (FnPoset (κ.out × ℕ) (Fin 2)))

/-- Halbeisen 15.D.cohen_forcing_notions. Typed map from `C_κ` to the poset `Fn(κ × ω, 2)` it is
made of. -/
def CohenPoset.toFn {κ : Cardinal.{u}} (p : CohenPoset κ) : FnPoset (κ.out × ℕ) (Fin 2) :=
  p

/-- Halbeisen 15.D.cohen_forcing_notions. Bridge: `p` is weaker than `q` in `C_κ` exactly when it is
so in `Fn(κ × ω, 2)`, that is, when `q` extends `p` as a function. -/
theorem CohenPoset.toFn_le_iff {κ : Cardinal.{u}} (p q : CohenPoset κ) :
    p ≤ q ↔ p.toFn ≤ q.toFn :=
  Iff.rfl

/-- Halbeisen 15.D.cohen_forcing. New: Cohen forcing `C` is the poset `C_1`. The cardinal `1` gives
the index type `1.out`, which has one element, so `C` is the poset of finite partial functions from
`ℕ` to `Fin 2`. -/
abbrev CohenForcing : Type :=
  CohenPoset.{0} 1

/-- Halbeisen 15.D.ultrafilter_forcing. New: the underlying type of the ultrafilter forcing `U`, the
infinite subsets of `ω`. The order is given on it by `UltrafilterForcing.instPreorder`. -/
def UltrafilterForcing : Type :=
  {x : Set ℕ // x.Infinite}

/-- Halbeisen 15.D.ultrafilter_forcing. New: `x ≤ y` in `U` iff `y ⊆* x`, that is, `y \ x` is
finite. Reflexivity holds because `x \ x` is empty, and transitivity because `z \ x` is contained in
`(z \ y) ∪ (y \ x)`. -/
instance UltrafilterForcing.instPreorder : Preorder UltrafilterForcing where
  le x y := AlmostSubset y.1 x.1
  le_refl x := by
    show (x.1 \ x.1).Finite
    simp
  le_trans x y z hxy hyz := by
    have h1 : (y.1 \ x.1).Finite := hxy
    have h2 : (z.1 \ y.1).Finite := hyz
    show (z.1 \ x.1).Finite
    refine (h2.union h1).subset ?_
    intro a ha
    by_cases h : a ∈ y.1
    · exact Or.inr ⟨h, ha.2⟩
    · exact Or.inl ⟨ha.1, h⟩

/-- Halbeisen 15.D.ultrafilter_forcing. Bridge: `x ≤ y` in `U` exactly when `y \ x` is finite. -/
theorem UltrafilterForcing.le_iff (x y : UltrafilterForcing) :
    x ≤ y ↔ (y.1 \ x.1).Finite :=
  Iff.rfl

-- Halbeisen 15.D.ultrafilter_forcing_name: the name "ultrafilter forcing" for `U` (no separate
-- declaration; see `UltrafilterForcing`).

/-- Halbeisen 15.D.open_dense. Variant of Mathlib's `IsUpperSet` and `IsCofinal`: a set of conditions
is open dense when it is upwards closed and cofinal. The bridge is `isOpenDense_iff`. -/
def IsOpenDense {P : Type u} [Preorder P] (D : Set P) : Prop :=
  IsUpperSet D ∧ IsCofinal D

/-- Halbeisen 15.D.open_dense. Bridge: a set is open dense exactly when it is an upper set and
cofinal. -/
theorem isOpenDense_iff {P : Type u} [Preorder P] (D : Set P) :
    IsOpenDense D ↔ IsUpperSet D ∧ IsCofinal D :=
  Iff.rfl

-- Halbeisen 15.D.antichain: new (defined in Chapter 6 for an arbitrary relation, reused). Use
-- `Halbeisen.IsForcingAntichain (· ≤ ·) A` and `Halbeisen.IsMaximalForcingAntichain (· ≤ ·) A`.
-- Mathlib's `IsAntichain` is pairwise incomparability and is a different notion, so there is no bridge.

-- Halbeisen 15.D.filter: variant (defined in Chapter 14, reused). Use `Halbeisen.IsPosetFilter`
-- with the bridge `Halbeisen.isPosetFilter_iff_isIdeal` to Mathlib's `Order.IsIdeal`.

/-- Halbeisen 15.D.dense_above. Variant of Mathlib's `IsCofinalFor`: `D` is dense above `p` when every
condition `p'` at least `p` has an extension in `D`. The bridge is `isDenseAbove_iff_isCofinalFor`. -/
def IsDenseAbove {P : Type u} [Preorder P] (p : P) (D : Set P) : Prop :=
  ∀ p' : P, p ≤ p' → ∃ q ∈ D, p' ≤ q

/-- Halbeisen 15.D.dense_above. Bridge: `D` is dense above `p` exactly when `D` is cofinal for the
upper cone `Set.Ici p`. -/
theorem isDenseAbove_iff_isCofinalFor {P : Type u} [Preorder P] (p : P) (D : Set P) :
    IsDenseAbove p D ↔ IsCofinalFor (Set.Ici p) D := by
  constructor
  · intro h a ha
    exact h a (Set.mem_Ici.mp ha)
  · intro h a ha
    exact h (Set.mem_Ici.mpr ha)

/-- Halbeisen 15.D.dense_embedding. New: a dense embedding from `P` to `Q` is a map `h` which
reflects and preserves the order, and whose image is dense in `Q`: each `q` has some `p` with
`q ≤ h p`. The map need not be injective or surjective. Mathlib's `Topology.DenseEmbedding` is a
topological notion and is not used. -/
def IsDenseEmbedding {P : Type u} {Q : Type v} [Preorder P] [Preorder Q] (h : P → Q) : Prop :=
  (∀ p₀ p₁ : P, p₀ ≤ p₁ ↔ h p₀ ≤ h p₁) ∧ ∀ q : Q, ∃ p : P, q ≤ h p

/-- Halbeisen 15.D.sigma_closed. New: `P` is σ-closed when every increasing sequence of conditions
`⟨p_n : n ∈ ω⟩` has an upper bound in `P`. Increasing means `m < k` implies `p_m ≤ p_k`. -/
def IsSigmaClosed (P : Type u) [Preorder P] : Prop :=
  ∀ p : ℕ → P, (∀ m k : ℕ, m < k → p m ≤ p k) → ∃ q : P, ∀ n : ℕ, p n ≤ q

-- Halbeisen 15.D.ccc: new, defined in Chapter 14 as `Halbeisen.CCC`, reused. Every antichain in `P`
-- is countable. The bridge to `IsKappaCC` at `ℵ₁` is `isKappaCC_aleph_one_iff`.

/-- Halbeisen 15.D.kappa_cc. New: `P` satisfies the κ-chain condition when every antichain of `P`
has cardinality strictly less than `κ`. The book takes `κ` regular; this definition does not, see the
dropped-conditions file. -/
def IsKappaCC (κ : Cardinal.{u}) (P : Type u) [Preorder P] : Prop :=
  ∀ A : Set P, IsForcingAntichain (· ≤ ·) A → Cardinal.mk A < κ

/-- Halbeisen 15.D.ccc and 15.D.kappa_cc. Bridge: `ℵ₁`-chain condition is the ccc. An antichain has
cardinality below `ℵ₁` exactly when it is countable. -/
theorem isKappaCC_aleph_one_iff (P : Type u) [Preorder P] :
    IsKappaCC (Cardinal.aleph 1) P ↔ CCC P := by
  constructor
  · intro h A hA
    exact Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (h A hA))
  · intro h A hA
    exact Cardinal.lt_aleph_one_iff.mpr (Cardinal.le_aleph0_iff_set_countable.mpr (h A hA))

/-- Halbeisen 15.D.kappa_closed. New: `P` is κ-closed when for every ordinal `γ < κ` and every family
of conditions indexed by the ordinals below `γ` which is increasing, there is a common upper bound.
The family is a total function on the ordinals, and only its values below `γ` matter. The book takes
`κ` infinite; this definition does not, see the dropped-conditions file. -/
def IsKappaClosed (κ : Cardinal.{u}) (P : Type u) [Preorder P] : Prop :=
  ∀ γ : Ordinal.{u}, γ < κ.ord → ∀ p : Ordinal.{u} → P,
    (∀ ξ η : Ordinal.{u}, ξ < γ → η < γ → ξ < η → p ξ ≤ p η) →
      ∃ q : P, ∀ ξ : Ordinal.{u}, ξ < γ → p ξ ≤ q

/-- Halbeisen 15.D.k_alpha. New: for an ordinal `α`, the poset `K_α` consists of the partial functions
from `ω_{α+1}` to the subsets of `ω_α` whose domain has cardinality below `ω_{α+1}`. A partial function
is a total map with `none` marking points outside its domain. The order is inclusion of graphs, as
in the book. Both ω-cardinals are realised as the types `(ℵ α).ord.ToType`, in the universe of
`α`. -/
def KPoset (α : Ordinal.{u}) : Type u :=
  {p : (Cardinal.aleph (α + 1)).ord.ToType → Option (Set (Cardinal.aleph α).ord.ToType) //
    Cardinal.mk {ξ // (p ξ).isSome} < Cardinal.aleph (α + 1)}

/-- Halbeisen 15.D.k_alpha. New: the order on `K_α` is inclusion of partial functions. `p ≤ q` holds
exactly when `q` agrees with `p` on the points where `p` is defined. -/
instance KPoset.instPreorder (α : Ordinal.{u}) : Preorder (KPoset α) where
  le p q := ∀ ξ, p.1 ξ ≠ none → q.1 ξ = p.1 ξ
  le_refl _ _ _ := rfl
  le_trans p q r hpq hqr ξ hξ :=
    (hqr ξ (by rw [hpq ξ hξ]; exact hξ)).trans (hpq ξ hξ)

/-- Halbeisen 15.D.k_alpha. Bridge: the order on `K_α` is the inclusion of the graphs of the partial
functions. -/
theorem KPoset.le_iff {α : Ordinal.{u}} (p q : KPoset α) :
    p ≤ q ↔ ∀ ξ, p.1 ξ ≠ none → q.1 ξ = p.1 ξ :=
  Iff.rfl

end Halbeisen
