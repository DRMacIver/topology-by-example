/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Tactic

/-!
# A criterion for eventual triviality of pointwise null sequences

Assume a finitely additive group-valued function can always be made
trivial on a subunion of infinitely many disjoint blocks, including on
all subsets of that subunion. For a sequence of such functions converging
pointwise to the identity in a discrete group, successive thinning along
disjoint blocks shows the sequence is eventually trivial.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UltraWords


variable {G : Type} [Group G]

/-- An additive test can be silenced simultaneously on all subsets of
a suitable infinite subunion of any disjoint family. -/
@[expose] public def Thins (f : Set ℕ → G) : Prop :=
  ∀ D : ℕ → Set ℕ, Pairwise (Disjoint on D) →
    ∀ I : Set ℕ, I.Infinite → ∃ J ⊆ I, J.Infinite ∧ ∀ A ⊆ ⋃ i ∈ J, D i, f A = 1

def Active (f : ℕ → Set ℕ → G) (U : Set ℕ) :=
  ∀ b : ℕ, ∃ n ≥ b, ∃ A ⊆ U, f n A ≠ 1

variable {f : ℕ → Set ℕ → G}

theorem split_active (hm : ∀ n A B, Disjoint A B → f n (A ∪ B) = f n A * f n B)
    (hc : ∀ A, ∀ᶠ n in atTop, f n A = 1) (D : {s // Active f s}) (i : ℕ) :
    ∃ (E : {s // Active f s}) (A : Set ℕ) (m : ℕ), E.val ⊆ D.val ∧ A ⊆ D.val ∧
      Disjoint A E.val ∧ i ≤ m ∧ f m A ≠ 1 := by
  obtain ⟨b, hb⟩ := eventually_atTop.1 (hc D.val)
  obtain ⟨m, hm', A, ha, hn⟩ := D.property (max i b)
  have hi := (le_max_left _ _).trans hm'
  have hd : D.val = A ∪ D.val \ A := by
    ext x
    constructor
    · intro h
      exact or_iff_not_imp_left.mpr fun h' => ⟨h, h'⟩
    exact fun h => h.elim (@ha x) And.left
  have hdis : Disjoint A (D.val \ A) := disjoint_sdiff_self_right
  have hg (n) : f n D.val = f n A * f n (D.val \ A) :=
    (congrArg (f n) hd).trans (hm _ _ _ hdis)
  by_cases h : Active f (D.val \ A)
  · exact ⟨⟨_, h⟩, A, m, sdiff_subset, ha, hdis, hi, hn⟩
  have ha' : Active f A := by
    by_contra h'
    unfold Active at h h'
    push Not at h h'
    obtain ⟨r, hr⟩ := h
    obtain ⟨s, hs⟩ := h'
    obtain ⟨n, hn', U, hu, hU⟩ := D.property (max r s)
    apply hU
    have eq : U = U ∩ A ∪ U \ A := by ext; simp
    have sub : U \ A ⊆ D.val \ A := sdiff_subset_sdiff hu Subset.rfl
    have dis : Disjoint (U ∩ A) (U \ A) := disjoint_sdiff_self_right.mono_left inter_subset_right
    exact (congrArg (f n) eq).trans ((hm n _ _ dis).trans (by
      rw [hs n ((le_max_right _ _).trans hn') _ inter_subset_right,
        hr n ((le_max_left _ _).trans hn') _ sub, one_mul]))
  refine ⟨⟨_, ha'⟩, D.val \ A, m, ha, sdiff_subset, hdis.symm, hi, ?_⟩
  intro e
  exact hn (by simpa [e] using (hg m).symm.trans (hb _ ((le_max_right _ _).trans hm')))

theorem blocks (hm : ∀ n A B, Disjoint A B → f n (A ∪ B) = f n A * f n B)
    (hc : ∀ A, ∀ᶠ n in atTop, f n A = 1) (ha : Active f univ) :
    ∃ (D : ℕ → Set ℕ) (m : ℕ → ℕ), Pairwise (Disjoint on D) ∧
      ∀ i, i ≤ m i ∧ f (m i) (D i) ≠ 1 := by
  choose E A m h using split_active hm hc
  let e : ℕ → {s // Active f s} := Nat.rec ⟨univ, ha⟩ fun i t => E t i
  have anti : Antitone fun i => (e i).val :=
    antitone_nat_of_succ_le fun i => (h (e i) i).1
  let D (i : ℕ) := A (e i) i
  have hdis {i j : ℕ} (hij : i < j) : Disjoint (D i) (D j) :=
    (h (e i) i).2.2.1.mono_right ((h (e j) j).2.1.trans (anti hij))
  refine ⟨D, fun i => m (e i) i, ?_, fun i => (h (e i) i).2.2.2⟩
  intro i j hij
  exact hij.lt_or_gt.elim hdis (fun h' => (hdis h').symm)

structure Reservoir (D : ℕ → Set ℕ) where
  U : Set ℕ
  I : Set ℕ
  inf : I.Infinite
  dis : ∀ i ∈ I, Disjoint U (D i)

variable {D : ℕ → Set ℕ} {m : ℕ → ℕ}

def Reservoir.upper (r : Reservoir D) := r.U ∪ ⋃ i ∈ r.I, D i

theorem advance (hm : ∀ n A B, Disjoint A B → f n (A ∪ B) = f n A * f n B)
    (hc : ∀ A, ∀ᶠ n in atTop, f n A = 1) (hs : ∀ n, Thins (f n))
    (hd : Pairwise (Disjoint on D)) (hdet : ∀ i, i ≤ m i ∧ f (m i) (D i) ≠ 1)
    (r : Reservoir D) (b : ℕ) :
    ∃ (r' : Reservoir D) (n : ℕ), r.U ⊆ r'.U ∧ r'.upper ⊆ r.upper ∧ b ≤ n ∧
      ∀ A, r'.U ⊆ A → A ⊆ r'.upper → f n A ≠ 1 := by
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hc r.U)
  obtain ⟨i, hi, h⟩ := r.inf.exists_gt (max k b)
  obtain ⟨J, hj, hj', hz⟩ := hs (m i) D hd _ (r.inf.sdiff (finite_singleton i))
  let r' : Reservoir D :=
    ⟨r.U ∪ D i, J, hj', fun j h' => Disjoint.union_left (r.dis j (hj h').1)
      (hd (Ne.symm (show j ≠ i from (hj h').2)))⟩
  have hmi := (hdet i).1
  refine ⟨r', m i, subset_union_left, ?_, by omega, ?_⟩
  · rintro x ((hx | hx) | hx)
    · exact Or.inl hx
    · exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx⟩)
    obtain ⟨j, hj', hx⟩ := mem_iUnion₂.mp hx
    exact Or.inr (mem_iUnion₂.mpr ⟨j, (hj hj').1, hx⟩)
  · intro A ha hu
    have hz' : f (m i) (A \ r'.U) = 1 := hz _ (fun x hx => (hu hx.1).resolve_left hx.2)
    have he : r'.U ∪ A \ r'.U = A := union_sdiff_cancel ha
    have eq := hm (m i) r'.U (A \ r'.U) disjoint_sdiff_self_right
    rw [he, hz', mul_one] at eq
    rw [eq, show r'.U = r.U ∪ D i from rfl, hm _ _ _ (r.dis i hi), hk _ (by omega), one_mul]
    exact (hdet i).2

/-- Pointwise eventual triviality implies uniform eventual triviality for
a sequence of finitely additive tests with the thinning property. -/
public theorem rigid (hm : ∀ n A B, Disjoint A B → f n (A ∪ B) = f n A * f n B)
    (hc : ∀ A, ∀ᶠ n in atTop, f n A = 1) (hs : ∀ n, Thins (f n)) :
    ∀ᶠ n in atTop, f n = 1 := by
  by_contra h
  have ha : Active f univ := by
    intro b
    by_contra! hn
    exact h (eventually_atTop.mpr ⟨b, fun n hnb => funext fun A => hn n hnb A (subset_univ _)⟩)
  obtain ⟨D, m, hd, hdet⟩ := blocks hm hc ha
  choose next k hnext using advance hm hc hs hd hdet
  let init : Reservoir D := ⟨∅, univ, infinite_univ, fun _ _ => empty_disjoint _⟩
  let r : ℕ → Reservoir D := Nat.rec init fun i t => next t i
  have mono : Monotone fun i => (r i).U :=
    monotone_nat_of_le_succ fun i => (hnext (r i) i).1
  have anti : Antitone fun i => (r i).upper :=
    antitone_nat_of_succ_le fun i => (hnext (r i) i).2.1
  let A := ⋃ i, (r i).U
  have hsub (i) : A ⊆ (r i).upper := by
    refine iUnion_subset fun j => ?_
    rcases le_total j i with h' | h'
    · exact (mono h').trans subset_union_left
    exact subset_union_left.trans (anti h')
  obtain ⟨i, hi⟩ := eventually_atTop.mp (hc A)
  exact (hnext (r i) i).2.2.2 A (subset_iUnion (fun j => (r j).U) (i+1))
    (hsub (i+1)) (hi _ (hnext (r i) i).2.2.1)

end TopologyByExample.OpenProblems.Resolved.UltraWords
