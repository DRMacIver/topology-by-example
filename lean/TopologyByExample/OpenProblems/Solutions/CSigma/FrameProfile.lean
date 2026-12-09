/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.Restriction
public import Mathlib.Order.CompactlyGenerated.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Equiv.List

/-!
# The profile lattice of Chen–He

Fix a complete lattice `A` (the coordinate lattice). A *profile* is a function `ℕ → A` taking
the value `⊤` at all but finitely many coordinates; profiles are ordered coordinatewise. They
have all nonempty joins (computed coordinatewise) but no least element, so we adjoin a new
bottom: `WithBot (Profile A)` is a complete lattice. This is the frame `F = {⊥} ∪ F₀` of Chen and
He (*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191,
preprint, Section 6.2 and Theorem 6.3), there built over the countable coordinate lattice
`Down(R)` of lower sets of the Rado order; here the coordinate lattice is arbitrary. We prove
only what the counterexample needs: the complete-lattice structure, the coordinatewise formula
for joins of sets containing a profile, and (for countable `A`) an injective choice of *private
coordinates* `priv k` for keys `k = (q, H)`, avoiding `H` and the support of `q` (Chen–He's
`h_F`, equation (34); there the key also records an upper bound `a` of `q`).

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

variable {A : Type} [CompleteLattice A]

/-- The support of a function into `A`: the coordinates where it is not `⊤`. -/
def supp (f : ℕ → A) : Set ℕ := {s | f s ≠ ⊤}

theorem mem_supp {f : ℕ → A} {s : ℕ} : s ∈ supp f ↔ f s ≠ ⊤ := Iff.rfl

/-- Profiles: functions `ℕ → A` of finite support. -/
def Profile (A : Type) [CompleteLattice A] : Type := {f : ℕ → A // (supp f).Finite}

namespace Profile

instance : PartialOrder (Profile A) :=
  inferInstanceAs (PartialOrder {f : ℕ → A // (supp f).Finite})

theorem le_iff {f g : Profile A} : f ≤ g ↔ ∀ s, f.val s ≤ g.val s := Iff.rfl

theorem ext' {f g : Profile A} (h : ∀ s, f.val s = g.val s) : f = g := Subtype.ext (funext h)

/-- A larger profile has a smaller support. -/
theorem supp_anti {f g : Profile A} (h : f ≤ g) : supp g.val ⊆ supp f.val := by
  intro s hs hf
  apply hs
  rw [← top_le_iff, ← hf]
  exact le_iff.1 h s

/-- A function equal to `⊤` outside a finite set is a profile. -/
def mk (f : ℕ → A) (K : Set ℕ) (hK : K.Finite) (h : ∀ s, f s ≠ ⊤ → s ∈ K) : Profile A :=
  ⟨f, hK.subset h⟩

/-- The coordinatewise join of a set `T` of profiles containing `f₀`. -/
def sup (T : Set (Profile A)) (f₀ : Profile A) (h₀ : f₀ ∈ T) : Profile A :=
  mk (fun s ↦ ⨆ f ∈ T, f.val s) _ f₀.property fun s hs h ↦ hs (by
    rw [← top_le_iff, ← h]
    exact le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ T) ↦ f.val s) f₀ h₀)

end Profile

open Profile

/-- The profiles in a subset of `WithBot (Profile A)`. -/
def profs (S : Set (WithBot (Profile A))) : Set (Profile A) := {f | (f : WithBot (Profile A)) ∈ S}

/-- A set containing a profile has the coordinatewise join of its profiles as least upper
bound. -/
theorem isLUB_coe_sup (S : Set (WithBot (Profile A))) (f₀ : Profile A) (h₀ : f₀ ∈ profs S) :
    IsLUB S ((Profile.sup (profs S) f₀ h₀ : Profile A) : WithBot (Profile A)) := by
  constructor
  · intro x hx
    induction x using WithBot.recBotCoe with
    | bot => exact bot_le
    | coe f =>
      exact WithBot.coe_le_coe.2 fun i ↦
        le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ profs S) ↦ f.val i) f hx
  · intro u hu
    induction u using WithBot.recBotCoe with
    | bot => exact absurd (hu h₀) (WithBot.not_coe_le_bot f₀)
    | coe v =>
      exact WithBot.coe_le_coe.2 fun i ↦ iSup₂_le fun f hf ↦
        le_iff.1 (WithBot.coe_le_coe.1 (hu hf)) i

/-- A set containing no profile has least upper bound `⊥`. -/
theorem isLUB_bot_of_profs_eq (S : Set (WithBot (Profile A))) (h : profs S = ∅) :
    IsLUB S ⊥ := by
  refine ⟨fun x hx ↦ ?_, fun _ _ ↦ bot_le⟩
  induction x using WithBot.recBotCoe with
  | bot => exact le_rfl
  | coe f => exact absurd (show f ∈ profs S from hx) (by rw [h]; exact notMem_empty f)

/-- Every subset of `WithBot (Profile A)` has a least upper bound. -/
theorem exists_isLUB (S : Set (WithBot (Profile A))) : ∃ x, IsLUB S x := by
  by_cases h : (profs S).Nonempty
  · obtain ⟨f₀, h₀⟩ := h
    exact ⟨_, isLUB_coe_sup S f₀ h₀⟩
  · exact ⟨⊥, isLUB_bot_of_profs_eq S (not_nonempty_iff_eq_empty.1 h)⟩

noncomputable instance : SupSet (WithBot (Profile A)) :=
  ⟨fun S ↦ Classical.choose (exists_isLUB S)⟩

/-- `WithBot (Profile A)`, with its `WithBot` order, is a complete lattice. -/
noncomputable instance : CompleteLattice (WithBot (Profile A)) :=
  completeLatticeOfSup _ fun S ↦ Classical.choose_spec (exists_isLUB S)

/-- A set whose least upper bound is a profile contains a profile. -/
theorem profs_nonempty_of_isLUB {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) : (profs S).Nonempty := by
  by_contra hS
  have := h.unique (isLUB_bot_of_profs_eq S (not_nonempty_iff_eq_empty.1 hS))
  exact WithBot.coe_ne_bot this

/-- If the least upper bound of `S` is a profile `a`, then `a` is the coordinatewise join of the
profiles of `S`. -/
theorem eq_iSup_of_isLUB {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) (i : ℕ) : a.val i = ⨆ f ∈ profs S, f.val i := by
  obtain ⟨f₀, h₀⟩ := profs_nonempty_of_isLUB h
  have := WithBot.coe_inj.1 (h.unique (isLUB_coe_sup S f₀ h₀))
  rw [this]
  rfl

/-- If the least upper bound of `S` is a profile `a`, then each coordinate of `a` is the least
upper bound of the corresponding coordinates of the profiles of `S`. -/
theorem isLUB_coord {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) (i : ℕ) :
    IsLUB ((fun f : Profile A ↦ f.val i) '' profs S) (a.val i) := by
  rw [eq_iSup_of_isLUB h i, ← sSup_image]
  exact isLUB_sSup _

/-- A set of profiles whose coordinates have least upper bounds those of `a` has least upper
bound `a`. -/
theorem isLUB_of_coord {S : Set (WithBot (Profile A))} {a : Profile A}
    (hne : (profs S).Nonempty) (h : ∀ i, a.val i = ⨆ f ∈ profs S, f.val i) :
    IsLUB S (a : WithBot (Profile A)) := by
  obtain ⟨f₀, h₀⟩ := hne
  convert isLUB_coe_sup S f₀ h₀ using 2
  exact Profile.ext' h

/-- Profiles form a countable set when the coordinate lattice is countable. -/
instance [Countable A] : Countable (Profile A) := by
  classical
  let φ : Profile A → Finset (ℕ × A) :=
    fun f ↦ f.property.toFinset.image fun s ↦ (s, f.val s)
  have key : ∀ f g : Profile A, φ f = φ g → ∀ s, f.val s ≠ ⊤ → f.val s = g.val s := by
    intro f g hfg s hs
    have hmem : (s, f.val s) ∈ φ g := by
      rw [← hfg]
      exact Finset.mem_image.2 ⟨s, f.property.mem_toFinset.2 hs, rfl⟩
    obtain ⟨s', -, hs'⟩ := Finset.mem_image.1 hmem
    obtain ⟨rfl, h⟩ := Prod.mk.inj hs'
    exact h.symm
  refine Function.Injective.countable (f := φ) fun f g hfg ↦ Profile.ext' fun s ↦ ?_
  by_cases hf : f.val s = ⊤
  · by_cases hg : g.val s = ⊤
    · rw [hf, hg]
    · exact (key g f hfg.symm s hg).symm
  · exact key f g hfg s hf

/-! ### Private coordinates -/

/-- Keys of private rows: an endpoint profile and a finite set of coordinates. -/
abbrev Key (A : Type) [CompleteLattice A] : Type := Profile A × Finset ℕ

variable [Countable A]

/-- An injective coding of keys by natural numbers. -/
noncomputable def enc : Key A → ℕ := Classical.choose (Countable.exists_injective_nat (Key A))

theorem enc_injective : Injective (enc (A := A)) :=
  Classical.choose_spec (Countable.exists_injective_nat (Key A))

/-- The private coordinate of a key `(q, H)`: injective in the key, and outside `H` and the
support of `q`. -/
noncomputable def priv (k : Key A) : ℕ :=
  Nat.pair (enc k) ((k.2 ∪ k.1.property.toFinset).sup id + 1)

theorem priv_injective : Injective (priv (A := A)) := fun _ _ h ↦
  enc_injective (Nat.pair_eq_pair.1 h).1

theorem lt_priv (k : Key A) {x : ℕ} (hx : x ∈ k.2 ∪ k.1.property.toFinset) : x < priv k :=
  (Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)).trans_le (Nat.right_le_pair _ _)

theorem priv_notMem (k : Key A) : priv k ∉ k.2 := fun h ↦
  (lt_priv k (Finset.mem_union_left _ h)).false

theorem val_priv (k : Key A) : k.1.val (priv k) = ⊤ := by
  by_contra h
  exact (lt_priv k (Finset.mem_union_right _ (k.1.property.mem_toFinset.2 h))).false

end TopologyByExample.OpenProblems.Solutions.CSigma
