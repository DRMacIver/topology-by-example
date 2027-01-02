/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Basic
import Mathlib.Topology.Separation.Regular

/-!
# Open splitting with compact promises

At a suitable label no promise contains a tail of the given sequence.
Below a condition protecting the limit, it is dense both to include more
terms in the clopen part and to exclude more terms by singleton promises.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open OpenSplit

/-- The Cantor space. -/
abbrev C := ℕ → Bool

variable {A : Type}

/-- The properties of the promises and their colors used to find a splitting label.
A point has a color consisting of a small set of labels. -/
structure System (A : Type) where
  /-- The sets admissible as promises at each label. -/
  admits : A → Set C → Prop
  /-- Each promise is closed. -/
  closed : ∀ a F, admits a F → IsClosed F
  /-- Promises at a common label can be combined. -/
  union : ∀ a F G, admits a F → admits a G → admits a (F ∪ G)
  /-- The coloring of the points. -/
  color : C → Set A
  /-- Each color omits a label. -/
  small : ∀ x, #(color x) < #A
  /-- Each promise meets only finitely many colors. -/
  few : ∀ a F, admits a F → (color '' F).Finite
  /-- All but finitely many members of a promise have its label in their color. -/
  good : ∀ a F, admits a F → {x ∈ F | a ∉ color x}.Finite

namespace System

variable (S : System A)

/-- A label at which no admissible promise covers a tail of an injective sequence. -/
theorem escapes (f : ℕ → C) (hf : Injective f) :
    ∃ a, ∀ F, S.admits a F → ∃ᶠ k in atTop, f k ∉ F := by
  have miss (x : C) : ∃ a, a ∉ S.color x := by
    by_contra! h
    have he : S.color x = Set.univ := eq_univ_of_forall h
    have hlt := S.small x
    rw [he, mk_univ] at hlt
    exact lt_irrefl _ hlt
  by_contra! hall
  choose F hF ht using hall
  have fiber (x : C) : {n | S.color (f n) = S.color x}.Finite := by
    obtain ⟨a, ha⟩ := miss x
    have he : ∀ᶠ n in atTop, f n ∈ F a := by simpa using ht a
    have hsmall := (S.good a _ (hF a)).preimage hf.injOn
    rw [← Nat.cofinite_eq_atTop] at he
    refine (hsmall.union (show {n | f n ∈ F a}ᶜ.Finite from he)).subset ?_
    intro n hn
    by_cases h : f n ∈ F a
    · exact Or.inl ⟨h, (show S.color (f n) = S.color x from hn).symm ▸ ha⟩
    exact Or.inr h
  obtain ⟨a, _⟩ := miss (f 0)
  have he : ∀ᶠ n in atTop, f n ∈ F a := by simpa using ht a
  rw [← Nat.cofinite_eq_atTop] at he
  let T := {n | f n ∈ F a}
  have hT : T.Finite := by
    apply Set.Finite.of_finite_fibers (S.color ∘ f)
    · exact (S.few a _ (hF a)).subset (by rintro _ ⟨n, hn, rfl⟩; exact ⟨_, hn, rfl⟩)
    rintro _ ⟨n, _, rfl⟩
    exact (fiber (f n)).subset fun _ h ↦ h.2
  exact infinite_univ (α := ℕ) ((hT.union (show Tᶜ.Finite from he)).subset
    (by rw [union_compl_self]))

/-- A single position of a condition at one label. -/
structure Pair (a : A) where
  /-- The region already included. -/
  region : Set C
  /-- The protected set. -/
  keep : Set C
  /-- The included region is clopen. -/
  clopen : IsClopen region
  /-- The protected set is admissible. -/
  ok : S.admits a keep
  /-- The two decisions are compatible. -/
  disjoint : Disjoint region keep

variable {S} {a : A}

namespace Pair

/-- Both entries grow when the condition is strengthened. -/
def Extends (q p : S.Pair a) : Prop := p.region ⊆ q.region ∧ p.keep ⊆ q.keep

/-- A pair is respected by the eventual open set. -/
def Respects (p : S.Pair a) (U : Set C) : Prop := p.region ⊆ U ∧ Disjoint U p.keep

/-- Any point outside the promise can be covered by strengthening the clopen part. -/
theorem cover (p : S.Pair a) {y : C} (hy : y ∉ p.keep) :
    ∃ q, Extends q p ∧ y ∈ q.region := by
  obtain ⟨V, hv, hyV, hsub⟩ :=
    exists_isClopen_mem_of_isOpen (S.closed a _ p.ok).isOpen_compl hy
  have hd : Disjoint V p.keep := disjoint_left.2 fun _ h ↦ hsub h
  exact ⟨⟨_, _, p.clopen.union hv, p.ok, disjoint_union_left.2 ⟨p.disjoint, hd⟩⟩,
    ⟨subset_union_left, Subset.rfl⟩, Or.inr hyV⟩

/-- A singleton promise protects one additional point. -/
theorem protect (p : S.Pair a) {y : C} (hy : y ∉ p.region) (hs : S.admits a {y}) :
    ∃ q, Extends q p ∧ y ∈ q.keep := by
  have hd : Disjoint p.region {y} := disjoint_singleton_right.2 hy
  exact ⟨⟨_, _, p.clopen, S.union a _ _ p.ok hs, disjoint_union_right.2 ⟨p.disjoint, hd⟩⟩,
    ⟨Subset.rfl, subset_union_left⟩, Or.inr rfl⟩

end Pair

/-- Density of a requirement at a position already protecting the given point. -/
def DenseAt (x : C) (D : S.Pair a → Prop) : Prop :=
  ∀ p : S.Pair a, x ∈ p.keep → ∃ q, q.Extends p ∧ D q

/-- Each of the two tail requirements is dense at the chosen label. -/
theorem dense {f : ℕ → C} {x : C} (hf : Tendsto f atTop (𝓝 x))
    (hs : ∀ k, S.admits a {f k})
    (he : ∀ F, S.admits a F → ∃ᶠ k in atTop, f k ∉ F) (m : ℕ) :
    DenseAt (S := S) (a := a) x (fun q ↦ ∃ k ≥ m, f k ∈ q.region) ∧
      DenseAt (S := S) (a := a) x (fun q ↦ ∃ k ≥ m, f k ∈ q.keep) := by
  constructor
  · intro p _
    obtain ⟨k, hk, hk'⟩ := frequently_atTop.1 (he _ p.ok) m
    obtain ⟨q, hq, h⟩ := p.cover hk'
    exact ⟨q, hq, k, hk, h⟩
  intro p hx
  have hn : x ∉ p.region := fun h ↦ disjoint_left.1 p.disjoint h hx
  have hev := hf.eventually (p.clopen.isClosed.isOpen_compl.eventually_mem hn)
  obtain ⟨k, hk, hk'⟩ := (hev.and (eventually_ge_atTop m)).exists
  obtain ⟨q, hq, h⟩ := p.protect hk (hs k)
  exact ⟨q, hq, k, hk', h⟩

/-- A round with a specified collection of requirements from before the forcing.
For a point that can be protected, some position meets every old requirement
dense below its protection. -/
structure Round (S : System A) where
  /-- The old requirements at a position. -/
  old : ∀ a, Set (S.Pair a → Prop)
  /-- The open sets at each label. -/
  opens : A → ℕ → Set C
  /-- Each resulting set is open. -/
  isOpen : ∀ a n, IsOpen (opens a n)
  /-- A protecting position meets the old dense sets. -/
  meets : ∀ a x, S.admits a {x} → ∃ n, ∀ D ∈ old a, DenseAt x D →
    ∃ p, D p ∧ p.Respects (opens a n)

namespace Round

/-- All singleton promises and tail requirements for this sequence were
available before the given round. -/
def Captures (R : S.Round) (f : ℕ → C) (x : C) : Prop :=
  ∀ a, S.admits a {x} ∧ (∀ k, S.admits a {f k}) ∧
    ∀ m : ℕ, (fun q ↦ ∃ k ≥ m, f k ∈ q.region) ∈ R.old a ∧
      (fun q ↦ ∃ k ≥ m, f k ∈ q.keep) ∈ R.old a

/-- A captured sequence is split directly, using the two dense requirements. -/
theorem split (R : S.Round) (f : ℕ → C) (x : C) (hi : Injective f)
    (hf : Tendsto f atTop (𝓝 x)) (hc : R.Captures f x) :
    ∃ a n, (∃ᶠ k in atTop, f k ∈ R.opens a n) ∧ ∃ᶠ k in atTop, f k ∉ R.opens a n := by
  obtain ⟨a, ha⟩ := S.escapes f hi
  obtain ⟨hx, hs, hold⟩ := hc a
  obtain ⟨n, hn⟩ := R.meets a x hx
  refine ⟨a, n, frequently_atTop.2 fun m ↦ ?_, frequently_atTop.2 fun m ↦ ?_⟩
  · obtain ⟨p, ⟨k, hk, h⟩, hp⟩ := hn _ (hold m).1 (dense hf hs ha m).1
    exact ⟨k, hk, hp.1 h⟩
  obtain ⟨p, ⟨k, hk, h⟩, hp⟩ := hn _ (hold m).2 (dense hf hs ha m).2
  exact ⟨k, hk, fun h' ↦ disjoint_left.1 hp.2 h' h⟩

end Round

end System

variable {T : Type} (S : T → System A) (R : ∀ t, (S t).Round)

/-- Capture at an arbitrary round handles every sequence, including
sequences added by previous rounds. -/
def Capture : Prop :=
  ∀ (f : ℕ → C) (x : C), Injective f → Tendsto f atTop (𝓝 x) →
    ∃ t, (R t).Captures f x

/-- All the open sets of a capturing iteration suffice for Cantor splitting. -/
theorem cantor_of_capture (h : Capture S R) : CantorSplit (T × A) := by
  refine ⟨fun p ↦ (R p.1).opens p.2, fun p ↦ (R p.1).isOpen p.2, fun f x hi hf ↦ ?_⟩
  obtain ⟨t, ht⟩ := h f x hi hf
  obtain ⟨a, n, hin, hout⟩ := (R t).split f x hi hf ht
  exact ⟨(t, a), n, hin, hout⟩

/-- A sufficiently long iteration, with quiet one-bit changes against every
smaller family, witnesses the catalogue property. -/
theorem of_rounds [Nonempty T] (hT : #T ≤ #A) (hA : ℵ₀ ≤ #A) (hcf : (#A).ord.cof = ℵ₀)
    (hc : Capture S R) (hq : QuietFlips #A) : OpenSplittingCountableCofinality := by
  have he : #(T × A) = #A := by
    rw [mk_prod, lift_id, lift_id]
    refine le_antisymm ((mul_le_mul' hT le_rfl).trans_eq (mul_eq_self hA)) ?_
    have ht : 1 ≤ #T := Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero_iff.mpr inferInstance)
    exact (one_mul (#A)).symm.trans_le (mul_le_mul' ht le_rfl)
  exact of_cantor (he.symm ▸ hA) (by rwa [he]) (cantor_of_capture S R hc) (by rwa [he])

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
