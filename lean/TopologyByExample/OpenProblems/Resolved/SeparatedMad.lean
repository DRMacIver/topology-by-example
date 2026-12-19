/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Set.Countable
import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Rat.Denumerable

/-!
# An almost disjoint family separating matchings on the real line

Take a maximal almost disjoint family of countably infinite sets, each of which has only
finitely many points on one side of any cut. Since every infinite set contains a strictly
monotone sequence, the family meets every infinite set in an infinite set. In an uncountable
matching, a single rational cut separates infinitely many pairs. Apply maximality to each
coordinate in turn. The two resulting members are distinct by the cut condition.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.PuncturedMad

private def Thin (s : Set ℝ) : Prop :=
  s.Countable ∧ s.Infinite ∧ ∀ q : ℝ, (s ∩ Iio q).Finite ∨ (s ∩ Ioi q).Finite

private theorem thin_subset {s : Set ℝ} (hs : s.Infinite) :
    ∃ t ⊆ s, Thin t := by
  have := hs.to_subtype
  obtain ⟨u, hu⟩ := Infinite.exists_strictMono_or_strictAnti s
  let v : ℕ → ℝ := fun n ↦ u n
  have hv : StrictMono v ∨ StrictAnti v := hu.imp
    (fun h _ _ hlt ↦ h hlt) (fun h _ _ hlt ↦ h hlt)
  refine ⟨range v, range_subset_iff.mpr (fun n ↦ (u n).property), countable_range _,
    (infinite_range_iff (hv.elim StrictMono.injective StrictAnti.injective)).mpr inferInstance,
    fun q ↦ ?_⟩
  rcases hv with h | h
  · by_cases hq : ∃ n, q ≤ v n
    · obtain ⟨n, hn⟩ := hq
      left
      apply ((finite_Iic n).image v).subset
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, le_of_not_gt fun he ↦ (not_lt_of_ge (hn.trans (h.monotone he.le))) hm, rfl⟩
    right
    apply finite_empty.subset
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact (hq ⟨m, le_of_lt hm⟩).elim
  · by_cases hq : ∃ n, v n ≤ q
    · obtain ⟨n, hn⟩ := hq
      right
      apply ((finite_Iic n).image v).subset
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, le_of_not_gt fun he ↦ (not_lt_of_ge ((h.antitone he.le).trans hn)) hm, rfl⟩
    left
    apply finite_empty.subset
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact (hq ⟨m, le_of_lt hm⟩).elim

private def Good (A : Set (Set ℝ)) : Prop :=
  (∀ a ∈ A, Thin a) ∧ (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite)

private theorem exists_good : ∃ A, Maximal Good A := by
  apply zorn_subset {A | Good A}
  intro c hc hchain
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro a ⟨A, hA, ha⟩
    exact (show Good A from hc hA).1 _ ha
  · rintro a ⟨A, hA, ha⟩ b ⟨B, hB, hb⟩ hne
    obtain ⟨C, hC, h₁, h₂⟩ := hchain.directedOn A hA B hB
    exact (show Good C from hc hC).2 _ (h₁ ha) _ (h₂ hb) hne

private theorem meet {A : Set (Set ℝ)} (hm : Maximal Good A)
    {ι : Type} {s : Set ι} (hs : s.Infinite) {f : ι → ℝ} (hf : Injective f) :
    ∃ a : A, (s ∩ (f ⁻¹' a.val)).Infinite := by
  obtain ⟨t, ht, ht'⟩ := thin_subset (hs.image hf.injOn)
  by_contra hn
  have hfin (a : Set ℝ) (ha : a ∈ A) : (t ∩ a).Finite := by
    have h : (s ∩ (f ⁻¹' a)).Finite := not_not.mp (fun hi ↦ hn ⟨⟨a, ha⟩, hi⟩)
    apply (h.image f).subset
    rintro y ⟨hy, hya⟩
    obtain ⟨x, hx, rfl⟩ := ht hy
    exact ⟨x, ⟨hx, hya⟩, rfl⟩
  have hgood : Good (insert t A) := by
    constructor
    · rintro a (rfl | ha)
      · exact ht'
      · exact hm.1.1 a ha
    · rintro a (rfl | ha) b (rfl | hb) hne
      · exact (hne rfl).elim
      · exact hfin _ hb
      · rw [inter_comm]
        exact hfin _ ha
      · exact hm.1.2 _ ha _ hb hne
  have htA : t ∈ A := hm.2 hgood (subset_insert _ _) (mem_insert _ _)
  exact ht'.2.1 (by simpa using hfin _ htA)

/-- An almost disjoint family of countably infinite sets which separates an infinite part
of every uncountable matching into two different members. -/
public theorem exists_family :
    ∃ A : Set (Set ℝ), (∀ a ∈ A, a.Countable ∧ a.Infinite) ∧
      (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite) ∧
      (∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ),
        Injective x → Injective y → (∀ i, x i ≠ y i) →
        ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) := by
  obtain ⟨A, hA⟩ := exists_good
  refine ⟨A, fun a ha ↦ ⟨(hA.1.1 a ha).1, (hA.1.1 a ha).2.1⟩, hA.1.2, ?_⟩
  intro ι _ x y hx hy hne
  let S (q : ℚ) := {i | x i < q ∧ (q : ℝ) < y i ∨ y i < q ∧ (q : ℝ) < x i}
  have : ∃ q, (S q).Infinite := by
    by_contra hn
    have h : ∀ q, (S q).Countable := fun q ↦
      (show (S q).Finite from not_not.mp fun hi ↦ hn ⟨q, hi⟩).countable
    apply (not_countable_univ (α := ι)) ((countable_iUnion h).mono ?_)
    intro i _
    rcases lt_or_gt_of_ne (hne i) with hi | hi
    · obtain ⟨q, hq⟩ := exists_rat_btwn hi
      exact mem_iUnion.mpr ⟨q, Or.inl hq⟩
    · obtain ⟨q, hq⟩ := exists_rat_btwn hi
      exact mem_iUnion.mpr ⟨q, Or.inr hq⟩
  obtain ⟨q, hq⟩ := this
  obtain ⟨a, ha⟩ := meet hA hq hx
  obtain ⟨b, hb⟩ := meet hA ha hy
  refine ⟨a, b, ?_, hb.mono (by rintro i ⟨⟨_, hi⟩, hj⟩; exact ⟨hi, hj⟩)⟩
  rintro rfl
  apply hb
  rcases (hA.1.1 a.val a.property).2.2 q with h | h
  · apply ((h.preimage hx.injOn).union (h.preimage hy.injOn)).subset
    rintro i ⟨⟨hi, hi'⟩, hi''⟩
    exact hi.elim (fun t ↦ Or.inl ⟨hi', t.1⟩) (fun t ↦ Or.inr ⟨hi'', t.1⟩)
  · apply ((h.preimage hx.injOn).union (h.preimage hy.injOn)).subset
    rintro i ⟨⟨hi, hi'⟩, hi''⟩
    exact hi.elim (fun t ↦ Or.inr ⟨hi'', t.2⟩) (fun t ↦ Or.inl ⟨hi', t.2⟩)

/-! ## Covering the exceptions

Fix a threshold for the deviation of an entry from the usual value of its row. Choose a
maximal matching of exceptional entries with an extra condition. Given any two matched
entries, one of the two opposite corners of their rectangle must have the usual row value.
An uncountable matching would have infinitely many entries in one rectangle where each
row has small oscillation outside finitely many rows and columns. Two surviving entries
then give a contradiction. The countably many matched rows and columns, together with
the exceptional columns of the matched rows, cover all the exceptions at this threshold.
-/

/-- Off the diagonal, the exceptional entries lie in countably many rows and columns. -/
public theorem countable_cover (A : Set (Set ℝ))
    (hit : ∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ),
      Function.Injective x → Function.Injective y → (∀ i, x i ≠ y i) →
      ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite)
    (f : ℝ → ℝ → ℝ) (h : ℝ → ℝ)
    (hr : ∀ x, {y | f x y ≠ h x}.Countable)
    (hrect : ∀ a b : A, a ≠ b → ∀ ε : ℝ, 0 < ε →
      ∃ s t : Set ℝ, s.Finite ∧ t.Finite ∧
      ∀ x ∈ a.val \ s, ∀ y ∈ b.val \ t, ∀ z ∈ b.val \ t, |f x y - f x z| < ε) :
    ∃ s t : Set ℝ, s.Countable ∧ t.Countable ∧
      ∀ x ∉ s, ∀ y ∉ t, x ≠ y → f x y = h x := by
  have small (ε : ℝ) (hε : 0 < ε) :
      ∃ s t : Set ℝ, s.Countable ∧ t.Countable ∧
        ∀ x ∉ s, ∀ y ∉ t, x ≠ y → |f x y - h x| < ε := by
    let E := {p : ℝ × ℝ // p.1 ≠ p.2 ∧ ε ≤ |f p.1 p.2 - h p.1|}
    let R (p q : E) := p.val.1 ≠ q.val.1 ∧ p.val.2 ≠ q.val.2 ∧
      (f p.val.1 q.val.2 = h p.val.1 ∨ f q.val.1 p.val.2 = h q.val.1)
    obtain ⟨M, hM⟩ := zorn_subset {M : Set E | M.Pairwise R} fun c hc hchain ↦
      ⟨⋃₀ c, (pairwise_sUnion hchain.directedOn).2 (fun _ hu ↦ hc hu),
        fun _ hu ↦ subset_sUnion_of_mem hu⟩
    have pair : M.Pairwise R := hM.1
    let x : M → ℝ := fun i ↦ i.val.val.1
    let y : M → ℝ := fun i ↦ i.val.val.2
    have rel (i j : M) (hne : i ≠ j) : R i.val j.val :=
      pair i.property j.property (mt Subtype.ext hne)
    have count : Countable M := by
      by_contra hunc
      let : Uncountable M := ⟨hunc⟩
      have hx : Function.Injective x := fun i j he ↦
        by_contra fun hn ↦ (rel i j hn).1 he
      have hy : Function.Injective y := fun i j he ↦
        by_contra fun hn ↦ (rel i j hn).2.1 he
      obtain ⟨a, b, hab, hi⟩ := hit M x y hx hy fun i ↦ i.val.property.1
      obtain ⟨s, t, hs, ht, osc⟩ := hrect a b hab ε hε
      have good := hi.sdiff ((hs.preimage hx.injOn).union (ht.preimage hy.injOn))
      obtain ⟨i, hi, j, hj, hne⟩ := good.nontrivial
      have bad (p q : M) (hp : x p ∈ a.val ∧ y p ∈ b.val)
          (hn : p ∉ x ⁻¹' s ∪ y ⁻¹' t) (hq : y q ∈ b.val) (hnq : q ∉ x ⁻¹' s ∪ y ⁻¹' t)
          (he : f (x p) (y q) = h (x p)) : False := by
        have lt := osc (x p) ⟨hp.1, fun h ↦ hn (.inl h)⟩
          (y p) ⟨hp.2, fun h ↦ hn (.inr h)⟩ (y q) ⟨hq, fun h ↦ hnq (.inr h)⟩
        rw [he] at lt
        exact (not_lt_of_ge p.val.property.2) lt
      exact (rel i j hne).2.2.elim (bad i j hi.1 hi.2 hj.1.2 hj.2)
        (bad j i hj.1 hj.2 hi.1.2 hi.2)
    refine ⟨range x, range y ∪ ⋃ i, {z | f (x i) z ≠ h (x i)}, countable_range x,
      (countable_range y).union (countable_iUnion fun i ↦ hr (x i)), ?_⟩
    intro u hu v hv huv
    by_contra! hlarge
    let p : E := ⟨(u, v), huv, hlarge⟩
    have hp : p ∈ M := hM.mem_of_prop_insert (pair.insert fun q hq _ ↦ by
      let j : M := ⟨q, hq⟩
      have h₁ : u ≠ x j := fun he ↦ hu ⟨j, he.symm⟩
      have h₂ : v ≠ y j := fun he ↦ hv (.inl ⟨j, he.symm⟩)
      have he : f (x j) v = h (x j) := by_contra fun hn ↦ hv (.inr (mem_iUnion.2 ⟨j, hn⟩))
      exact ⟨⟨h₁, h₂, .inr he⟩, h₁.symm, h₂.symm, .inl he⟩)
    exact hu ⟨⟨p, hp⟩, rfl⟩
  choose s t hs ht he using fun n : ℕ ↦ small (1 / (n + 1)) (by positivity)
  refine ⟨⋃ n, s n, ⋃ n, t n, countable_iUnion hs, countable_iUnion ht, ?_⟩
  intro x hx y hy hxy
  by_contra hn
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hn))
  exact lt_asymm hlt (he n x (fun h ↦ hx (mem_iUnion.2 ⟨n, h⟩))
    y (fun h ↦ hy (mem_iUnion.2 ⟨n, h⟩)) hxy)

end TopologyByExample.OpenProblems.Resolved.PuncturedMad
