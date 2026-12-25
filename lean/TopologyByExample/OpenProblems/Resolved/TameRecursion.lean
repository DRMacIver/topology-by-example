/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.CharP.Two
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Generic sequences in the Cantor group

For a family of fewer than `𝔠` earlier injective self-maps of the Cantor group with earlier
sequences, and for one more injective self-map `f`, there is a sequence `z` with prescribed
initial segments that avoids all small coincidences: sums of two of its terms, and sums of two
values of `f` on it, differ from all such sums formed earlier, and there are no nontrivial
relations between four terms and values of the new sequence. A transfinite recursion of length `𝔠`
gives such sequences for `𝔠` maps simultaneously.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

/-- The Cantor group. -/
@[expose] public def C : Type := ℕ → ZMod 2

public noncomputable instance : AddCommGroup C := inferInstanceAs (AddCommGroup (ℕ → ZMod 2))

public instance : TopologicalSpace C := inferInstanceAs (TopologicalSpace (ℕ → ZMod 2))

public instance : T2Space C := inferInstanceAs (T2Space (ℕ → ZMod 2))

public instance : CompactSpace C := inferInstanceAs (CompactSpace (ℕ → ZMod 2))

public instance : IsTopologicalAddGroup C :=
  inferInstanceAs (IsTopologicalAddGroup (ℕ → ZMod 2))

public instance : SecondCountableTopology C :=
  inferInstanceAs (SecondCountableTopology (ℕ → ZMod 2))

public noncomputable instance : Module (ZMod 2) C := inferInstanceAs (Module (ZMod 2) (ℕ → ZMod 2))

public theorem add_self (x : C) : x + x = 0 := by
  funext n
  exact CharTwo.add_self_eq_zero (x n)

public theorem add_eq_iff {x y z : C} : x + y = z ↔ x = z + y := by
  constructor
  · rintro rfl; rw [add_assoc, add_self, add_zero]
  · rintro rfl; rw [add_assoc, add_self, add_zero]

public theorem mk_C : #C = 𝔠 := by
  change #(ℕ → ZMod 2) = 𝔠
  simp

/-- A recursion principle: every value may depend on the restriction to the earlier indices. -/
private theorem exists_rec {ι α : Type*} [LinearOrder ι] [WellFoundedLT ι] (d : α)
    {R : ι → (ι → α) → α → Prop} (h : ∀ i p, ∃ x, R i p x) :
    ∃ z : ι → α, ∀ i, R i (fun k ↦ if k < i then z k else d) (z i) := by
  classical
  choose f hf using h
  let F : ∀ i, (∀ k, k < i → α) → α := fun i r ↦ f i fun k ↦ if h : k < i then r k h else d
  refine ⟨WellFounded.fix (r := (· < ·)) wellFounded_lt F, fun i ↦ ?_⟩
  have h1 : WellFounded.fix (r := (· < ·)) wellFounded_lt F i =
      f i fun k ↦ if k < i then WellFounded.fix (r := (· < ·)) wellFounded_lt F k else d := by
    rw [WellFounded.fix_eq]
    simp only [F, dite_eq_ite]
  rw [h1]
  exact hf _ _

/-- A set with fewer than `𝔠` elements misses a point of each cylinder. -/
private theorem exists_avoid {I : Type} (hI : #I < 𝔠) (g : I → C) (a : C) (n : ℕ) :
    ∃ x : C, (∀ k < n, x k = a k) ∧ ∀ i, x ≠ g i := by
  by_contra hcon
  push Not at hcon
  let e : C → C := fun w k ↦ if k < n then a k else w (k - n)
  have he : Injective e := by
    intro v w h
    funext k
    have := congrFun h (k + n)
    simpa [e] using this
  have h1 : ∀ w, ∃ i, e w = g i := fun w ↦ hcon (e w) fun k hk ↦ by simp [e, hk]
  choose j hj using h1
  have hinj : Injective j := fun v w h ↦ he (by rw [hj, hj, h])
  have := mk_le_of_injective hinj
  rw [mk_C] at this
  exact (this.trans_lt hI).false

/-- One step of the inner recursion: the new point avoids the earlier data. -/
private theorem exists_point {J : Type} (hJ : #J < 𝔠) (u v : J → ℕ → C) {f : C → C}
    (hf : Injective f) (a : C) (n : ℕ) (p : ℕ → C) :
    ∃ x : C, (∀ k < n, x k = a k) ∧ (∀ k, x ≠ p k) ∧
      (∀ j i i' k, x + p k ≠ v j i + v j i' ∧ f x + f (p k) ≠ u j i + u j i') ∧
      ∀ i j k, f x ≠ p i + f (p j) + p k ∧ x ≠ f (p i) + f (p j) + p k := by
  let I := (J × ℕ × ℕ × ℕ × Bool) ⊕ (ℕ × ℕ × ℕ × Bool) ⊕ ℕ
  have hI : #I < 𝔠 := by
    have h1 : #(J × ℕ × ℕ × ℕ × Bool) < 𝔠 := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt aleph0_le_continuum hJ
        ((mk_le_aleph0 (α := ℕ × ℕ × ℕ × Bool)).trans_lt aleph0_lt_continuum)
    have h2 : #((ℕ × ℕ × ℕ × Bool) ⊕ ℕ) < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum
    simp only [I, mk_sum, lift_id] at h2 ⊢
    exact add_lt_of_lt aleph0_le_continuum h1 h2
  let g : I → C := fun s ↦ match s with
    | .inl (j, i, i', k, true) => v j i + v j i' + p k
    | .inl (j, i, i', k, false) => invFun f (u j i + u j i' + f (p k))
    | .inr (.inl (i, j, k, true)) => invFun f (p i + f (p j) + p k)
    | .inr (.inl (i, j, k, false)) => f (p i) + f (p j) + p k
    | .inr (.inr k) => p k
  obtain ⟨x, hx, hg⟩ := exists_avoid hI g a n
  refine ⟨x, hx, fun k ↦ hg (.inr (.inr k)), fun j i i' k ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun i j k ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · exact hg (.inl (j, i, i', k, true)) (add_eq_iff.1 h)
  · refine hg (.inl (j, i, i', k, false)) ?_
    change x = invFun f _
    rw [← add_eq_iff.1 h, leftInverse_invFun hf]
  · refine hg (.inr (.inl (i, j, k, true))) ?_
    change x = invFun f _
    rw [← h, leftInverse_invFun hf]
  · exact hg (.inr (.inl (i, j, k, false))) h

/-- The properties of the sequence constructed for the map `f`, with earlier data `u` and `v`. -/
public structure Generic {J : Type} (u v : J → ℕ → C) (f : C → C) (a : ℕ → C) (z : ℕ → C) :
    Prop where
  /-- Initial segments are prescribed. -/
  init : ∀ i, ∀ k < i, z i k = a i k
  /-- The terms are distinct. -/
  inj : ∀ i, ∀ k < i, z i ≠ z k
  /-- Sums of two terms are new. -/
  sum : ∀ i, ∀ k < i, ∀ j l l', z i + z k ≠ v j l + v j l'
  /-- Sums of two values are new. -/
  sum' : ∀ i, ∀ k < i, ∀ j l l', f (z i) + f (z k) ≠ u j l + u j l'
  /-- A value is not a combination of earlier data. -/
  rel : ∀ n, ∀ i < n, ∀ j < n, ∀ k < n, f (z n) ≠ z i + f (z j) + z k
  /-- A term is not a combination of earlier data. -/
  rel' : ∀ n, ∀ i < n, ∀ j < n, ∀ k < n, z n ≠ f (z i) + f (z j) + z k

private theorem exists_generic {J : Type} (hJ : #J < 𝔠) (u v : J → ℕ → C) {f : C → C}
    (hf : Injective f) (a : ℕ → C) : ∃ z, Generic u v f a z := by
  obtain ⟨z, hz⟩ := exists_rec (ι := ℕ) (α := C) 0
    (R := fun n p x ↦ (∀ k < n, x k = a n k) ∧ (∀ k, x ≠ p k) ∧
      (∀ j i i' k, x + p k ≠ v j i + v j i' ∧ f x + f (p k) ≠ u j i + u j i') ∧
      ∀ i j k, f x ≠ p i + f (p j) + p k ∧ x ≠ f (p i) + f (p j) + p k)
    fun n p ↦ exists_point hJ u v hf (a n) n p
  refine ⟨z, fun i ↦ (hz i).1, fun i k hk ↦ ?_, fun i k hk j l l' ↦ ?_, fun i k hk j l l' ↦ ?_,
    fun n i hi j hj k hk ↦ ?_, fun n i hi j hj k hk ↦ ?_⟩
  · simpa [hk] using (hz i).2.1 k
  · simpa [hk] using ((hz i).2.2.1 j l l' k).1
  · simpa [hk] using ((hz i).2.2.1 j l l' k).2
  · simpa [hi, hj, hk] using ((hz n).2.2.2 i j k).1
  · simpa [hi, hj, hk] using ((hz n).2.2.2 i j k).2

/-- Generic sequences for all members of a family of at most `𝔠` injective maps. The two last
statements say that sequences for different indices do not interfere. -/
public theorem exists_family {S : Type} (hS : #S ≤ 𝔠) (f : S → C → C)
    (hf : ∀ s, Injective (f s)) (a : S → ℕ → C) :
    ∃ z : S → ℕ → C,
      (∀ s i, ∀ k < i, z s i k = a s i k) ∧ (∀ s, Injective (z s)) ∧
      (∀ s n, ∀ i < n, ∀ j < n, ∀ k < n, f s (z s n) ≠ z s i + f s (z s j) + z s k ∧
        z s n ≠ f s (z s i) + f s (z s j) + z s k) ∧
      ∀ s s', s ≠ s' → (∀ i k l l', i ≠ k → z s i + z s k ≠ f s' (z s' l) + f s' (z s' l')) ∨
        ∀ i k l l', i ≠ k → f s' (z s' i) + f s' (z s' k) ≠ z s l + z s l' := by
  classical
  obtain ⟨_, _, hord⟩ := Cardinal.exists_ord_eq_type_lt S
  have hseg : ∀ s : S, #(Iio s) < 𝔠 := fun s ↦ (Cardinal.mk_Iio_lt s hord).trans_le hS
  obtain ⟨z, hz⟩ := exists_rec (ι := S) (α := ℕ → C) 0
    (R := fun s p x ↦ Generic (J := Iio s) (fun j ↦ p j) (fun j i ↦ f j (p j i)) (f s) (a s) x)
    fun s p ↦ exists_generic (hseg s) _ _ (hf s) (a s)
  have hz1 : ∀ s, ∀ s' < s, ∀ i k l l', i ≠ k → z s i + z s k ≠ f s' (z s' l) + f s' (z s' l') := by
    intro s s' h i k l l' hik
    have key : ∀ i, ∀ k < i, z s i + z s k ≠ f s' (z s' l) + f s' (z s' l') := fun i k hk ↦ by
      simpa [show s' < s from h] using (hz s).sum i k hk ⟨s', h⟩ l l'
    rcases lt_or_gt_of_ne hik with h' | h'
    · rw [add_comm (z s i)]; exact key k i h'
    · exact key i k h'
  have hz2 : ∀ s, ∀ s' < s, ∀ i k l l', i ≠ k → f s (z s i) + f s (z s k) ≠ z s' l + z s' l' := by
    intro s s' h i k l l' hik
    have key : ∀ i, ∀ k < i, f s (z s i) + f s (z s k) ≠ z s' l + z s' l' := fun i k hk ↦ by
      simpa [show s' < s from h] using (hz s).sum' i k hk ⟨s', h⟩ l l'
    rcases lt_or_gt_of_ne hik with h' | h'
    · rw [add_comm (f s (z s i))]; exact key k i h'
    · exact key i k h'
  refine ⟨z, fun s ↦ (hz s).init, fun s i k h ↦ ?_, fun s n i hi j hj k hk ↦
    ⟨(hz s).rel n i hi j hj k hk, (hz s).rel' n i hi j hj k hk⟩, fun s s' h ↦ ?_⟩
  · by_contra hik
    rcases lt_or_gt_of_ne hik with h' | h'
    · exact (hz s).inj k i h' h.symm
    · exact (hz s).inj i k h' h
  · rcases lt_or_gt_of_ne h with h' | h'
    · exact .inr fun i k l l' hik ↦ hz2 s' s h' i k l l' hik
    · exact .inl fun i k l l' hik ↦ hz1 s s' h' i k l l' hik

end TopologyByExample.OpenProblems.Resolved.TamePieces
