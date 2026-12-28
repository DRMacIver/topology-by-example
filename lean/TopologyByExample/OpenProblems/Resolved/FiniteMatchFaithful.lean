/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InaccessibleFaithful
public import TopologyByExample.OpenProblems.Resolved.FiniteMatchModel
import all TopologyByExample.OpenProblems.Resolved.InaccessibleFaithful

/-!
# The regular limit continuum with finite matches, in the universe

In the universe of all sets the internal principle says that the continuum has a well-order whose
initial segments are small, of unbounded sizes, and admit no cofinal functions, and that every
family of sequences of pairwise disjoint finite partial functions on an initial segment, indexed by
this segment, has a common match.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FiniteMatch

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry InaccessibleContinuum

/-- Every family of sequences of pairwise disjoint finite partial functions from `A` to two
elements, indexed by `A`, has a common match. The sets `P x k` and `Q x k` contain the places where
the `k`-th function in the sequence of `x` has the value one or zero. -/
@[expose] def FamiliesMatch (A : Type) : Prop :=
  ∀ P Q : A → ℕ → Set A, (∀ x k, (P x k ∪ Q x k).Finite) → (∀ x k, Disjoint (P x k) (Q x k)) →
    (∀ x k k', k ≠ k' → Disjoint (P x k ∪ Q x k) (P x k' ∪ Q x k')) →
      ∃ g : Set A, ∀ x, ∃ k, P x k ⊆ g ∧ Disjoint (Q x k) g

/-- Some well-ordered set of the size of the continuum has small initial segments of unbounded
sizes, no function from an initial segment is cofinal, and families of sequences of pairwise
disjoint finite partial functions on initial segments have common matches. -/
@[expose] def RegularLimitMatching : Prop :=
  ∃ (I : Type) (r : I → I → Prop), IsWellOrder I r ∧ #I = 𝔠 ∧ (∀ a, #(Below r a) < 𝔠) ∧
    (∀ a, ∃ b, #(Below r a) < #(Below r b)) ∧
    (∀ a, ∀ f : Below r a → I, ∃ b, ∀ x, r (f x) b) ∧ ∀ a, FamiliesMatch (Below r a)

variable {L : Type} {l : ZFSet.{0}} (e : Coding L l)

/-- A family of sets has a code. -/
private theorem exists_relation {A : Set L} (P : A → ℕ → Set A) : ∃ R : ZFSet.{0}, ∀ x k y,
    Bit R (e.enc x.val) (zfNat k) (e.enc y.val) ↔ y ∈ P x k := by
  let T := {p : A × ℕ × A // p.2.2 ∈ P p.1 p.2.1}
  refine ⟨ZFSet.range fun p : T ↦ ZFSet.pair (ZFSet.pair (e.enc p.val.1.val) (zfNat p.val.2.1))
    (e.enc p.val.2.2.val), fun x k y ↦ ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(x, k, y), h⟩, rfl⟩⟩⟩
  rintro ⟨⟨⟨x', k', y'⟩, h⟩, he⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h1, h3⟩ := ZFSet.pair_inj.mp h1
  obtain rfl := Subtype.ext (e.inj h1)
  obtain rfl := Subtype.ext (e.inj h2)
  obtain rfl := zfNat_injective h3
  exact h

/-- Common matches of finite partial functions, read in the universe. -/
private theorem finiteMatch_iff (hl : l.IsTransitive) : FiniteMatchIn Set.univ l ↔
    ∀ a, FamiliesMatch (Below (fun x y ↦ e.enc x ∈ e.enc y) a) := by
  constructor
  · intro h a P Q hfin hPQ hdisj
    obtain ⟨R, hR⟩ := exists_relation e P
    obtain ⟨S, hS⟩ := exists_relation e Q
    have honto {η : ZFSet.{0}} (hη : η ∈ e.enc a) :
        ∃ x : Below (fun x y ↦ e.enc x ∈ e.enc y) a, e.enc x.val = η := by
      obtain ⟨x, rfl⟩ := e.onto η (hl _ (e.mem a) hη)
      exact ⟨⟨x, hη⟩, rfl⟩
    obtain ⟨g, -, hg⟩ := h _ (e.mem a) R (Set.mem_univ _) S (Set.mem_univ _) (by
      refine ⟨fun ξ hξ k hk ↦ ?_, fun ξ hξ k hk k' hk' η hη h1 h2 ↦ ?_,
        fun ξ hξ k hk η hη h1 h2 ↦ ?_⟩
      · obtain ⟨x, rfl⟩ := honto hξ
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        refine ((hfin x k).image fun y ↦ e.enc y.val).subset ?_
        rintro η ⟨hη, h⟩
        obtain ⟨y, rfl⟩ := honto hη
        rw [hR, hS] at h
        exact ⟨y, h, rfl⟩
      · obtain ⟨x, rfl⟩ := honto hξ
        obtain ⟨y, rfl⟩ := honto hη
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk'
        rw [hR, hS] at h1 h2
        by_contra hne
        exact Set.disjoint_left.mp (hdisj x k k' fun h ↦ hne (congrArg _ h)) h1 h2
      · obtain ⟨x, rfl⟩ := honto hξ
        obtain ⟨y, rfl⟩ := honto hη
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        rw [hR] at h1
        rw [hS] at h2
        exact Set.disjoint_left.mp (hPQ x k) h1 h2)
    refine ⟨{y | e.enc y.val ∈ g}, fun x ↦ ?_⟩
    obtain ⟨k, hk, hkg⟩ := hg _ x.property
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, fun y hy ↦ (hkg _ y.property).1 ((hR x k y).mpr hy),
      Set.disjoint_left.mpr fun y hy ↦ (hkg _ y.property).2 ((hS x k y).mpr hy)⟩
  · intro h α hα R _ S _ hRS
    obtain ⟨a, rfl⟩ := e.onto α hα
    let A := Below (fun x y ↦ e.enc x ∈ e.enc y) a
    let sec (T : ZFSet.{0}) (x : A) (k : ℕ) : Set A :=
      {y | Bit T (e.enc x.val) (zfNat k) (e.enc y.val)}
    obtain ⟨g, hg⟩ := h a (sec R) (sec S) (fun x k ↦ by
        refine Set.Finite.subset ((hRS.finite _ x.property _ (zfNat_mem_omega k)).preimage
          (f := fun y : A ↦ e.enc y.val) (e.inj.comp Subtype.val_injective).injOn) fun y hy ↦ ?_
        exact ⟨y.property, hy⟩)
      (fun x k ↦ Set.disjoint_left.mpr fun y ↦
        hRS.consistent _ x.property _ (zfNat_mem_omega k) _ y.property)
      (fun x k k' hne ↦ Set.disjoint_left.mpr fun y hy hy' ↦ hne (zfNat_injective
        (hRS.disjoint _ x.property _ (zfNat_mem_omega k) _ (zfNat_mem_omega k') _ y.property
          hy hy')))
    refine ⟨ZFSet.range fun y : g ↦ e.enc y.val.val, Set.mem_univ _, fun ξ hξ ↦ ?_⟩
    obtain ⟨x, rfl⟩ := e.onto ξ (hl _ (e.mem a) hξ)
    obtain ⟨k, h1, h2⟩ := hg ⟨x, hξ⟩
    refine ⟨_, zfNat_mem_omega k, fun η hη ↦ ?_⟩
    obtain ⟨y, rfl⟩ := e.onto η (hl _ (e.mem a) hη)
    refine ⟨fun hy ↦ ZFSet.mem_range.mpr ⟨⟨⟨y, hη⟩, h1 hy⟩, rfl⟩, fun hy hy' ↦ ?_⟩
    obtain ⟨z, hz⟩ := ZFSet.mem_range.mp hy'
    have h3 : z.val = ⟨y, hη⟩ := Subtype.ext (e.inj hz)
    exact Set.disjoint_left.mp h2 (show (⟨y, hη⟩ : A) ∈ sec S ⟨x, hξ⟩ k from hy) (h3 ▸ z.property)

/-- The internal principle, read in the universe, is the ordinary one. -/
theorem faithful : HypothesisIn (Set.univ : Set ZFSet.{0}) ↔ RegularLimitMatching := by
  constructor
  · rintro ⟨κ, _, hκ, h1, h2, h3, h4, h5, h6⟩
    let e := Coding.small κ
    have hl := hκ.isTransitive
    rw [hasInjectionIn_univ_iff, card_reals] at h1 h2
    have hc := h1.antisymm h2
    refine ⟨_, fun x y ↦ e.enc x ∈ e.enc y, ?_, (card_coding e).symm.trans hc, fun a ↦ ?_,
      fun a ↦ ?_, (bounded_iff e hl).mp h5, (finiteMatch_iff e hl).mp h6⟩
    · have h1 : Std.Trichotomous fun x y ↦ e.enc x ∈ e.enc y := ⟨fun x y h h' ↦ by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκ.mem (e.mem x)) (hκ.mem (e.mem y))
          with h1 | h1 | h1
        · exact (h h1).elim
        · exact e.inj h1
        · exact (h' h1).elim⟩
      exact { wf := InvImage.wf e.enc ZFSet.mem_wf }
    · rw [← card_segment e hl, ← hc, ← not_le, ← hasInjectionIn_univ_iff]
      exact h3 _ (e.mem a)
    · obtain ⟨β, hβ, hb⟩ := h4 _ (e.mem a)
      obtain ⟨b, rfl⟩ := e.onto β hβ
      refine ⟨b, ?_⟩
      rwa [← card_segment e hl, ← card_segment e hl, ← not_le, ← hasInjectionIn_univ_iff]
  · rintro ⟨I, r, hr, hI, h3, h4, h5, h6⟩
    let e : Coding I (Ordinal.type r).toZFSet :=
      { enc x := (Ordinal.typein r x).toZFSet
        inj := Ordinal.toZFSet_injective.comp (Ordinal.typein_injective r)
        mem x := Ordinal.toZFSet_mem_toZFSet_iff.mpr (Ordinal.typein_lt_type r x)
        onto z hz := by
          obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hz
          obtain ⟨x, rfl⟩ := Ordinal.typein_surj r ho
          exact ⟨x, rfl⟩ }
    have he : (fun x y ↦ e.enc x ∈ e.enc y) = r := by
      ext x y
      exact Ordinal.toZFSet_mem_toZFSet_iff.trans (Ordinal.typein_lt_typein r)
    have hκ := ZFSet.isOrdinal_toZFSet (Ordinal.type r)
    have hl := hκ.isTransitive
    have hc := (card_coding e).trans hI
    have hb (s : I → I → Prop) (hs : (fun x y ↦ e.enc x ∈ e.enc y) = s) :
        BoundedIn Set.univ (Ordinal.type r).toZFSet ↔
          ∀ a, ∀ f : Below s a → I, ∃ b, ∀ x, s (f x) b := by
      subst hs
      exact bounded_iff e hl
    have hm (s : I → I → Prop) (hs : (fun x y ↦ e.enc x ∈ e.enc y) = s) :
        FiniteMatchIn Set.univ (Ordinal.type r).toZFSet ↔ ∀ a, FamiliesMatch (Below s a) := by
      subst hs
      exact finiteMatch_iff e hl
    have hs := card_segment e hl
    simp only [he] at hs
    refine ⟨_, Set.mem_univ _, hκ, ?_, ?_, fun α hα ↦ ?_, fun α hα ↦ ?_, (hb r he).mpr h5,
      (hm r he).mpr h6⟩
    · rw [hasInjectionIn_univ_iff, card_reals, hc]
    · rw [hasInjectionIn_univ_iff, card_reals, hc]
    · obtain ⟨a, rfl⟩ := e.onto α hα
      rw [hasInjectionIn_univ_iff, hc, hs, not_le]
      exact h3 a
    · obtain ⟨a, rfl⟩ := e.onto α hα
      obtain ⟨b, h⟩ := h4 a
      refine ⟨_, e.mem b, ?_⟩
      rwa [hasInjectionIn_univ_iff, hs, hs, not_le]

end TopologyByExample.OpenProblems.Resolved.FiniteMatch
