/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Monotone.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Logic.Equiv.List
import Mathlib.Order.CompleteLattice.Finset
import Mathlib.Order.Interval.Finset.Nat

/-!
# Diagonal selection for an ideal on the natural numbers

A countable cover of an ideal by hereditary families with a finite-subset
membership test allows us to build positive sets from finite witnesses.
Spacing those witnesses gives a diagonal selection from a decreasing
sequence of positive sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CoverGames.Ideals

/-- An ideal with positive selectors, covered by hereditary families whose
membership is determined by finite subsets. -/
structure IdealData (I : Set (Set ℕ)) (K : ℕ → Set (Set ℕ)) : Prop where
  /-- Finite sets are small. -/
  finite : ∀ s : Set ℕ, s.Finite → s ∈ I
  /-- Every subset of a small set is small. -/
  mono : ∀ ⦃s t : Set ℕ⦄, s ⊆ t → t ∈ I → s ∈ I
  /-- A union of two small sets is small. -/
  union : ∀ ⦃s t : Set ℕ⦄, s ∈ I → t ∈ I → s ∪ t ∈ I
  /-- Every sequence of positive sets has a selector with positive range. -/
  select : ∀ U : ℕ → Set ℕ, (∀ n, U n ∉ I) →
    ∃ f : ℕ → ℕ, (∀ n, f n ∈ U n) ∧ Set.range f ∉ I
  /-- Each family consists of small sets. -/
  sub : ∀ n, K n ⊆ I
  /-- The families are hereditary. -/
  her : ∀ n ⦃s t : Set ℕ⦄, s ⊆ t → t ∈ K n → s ∈ K n
  /-- Every small set is in one of the families. -/
  cover : ∀ s ∈ I, ∃ n, s ∈ K n
  /-- Membership in each family can be tested on all finite subsets. -/
  closed : ∀ n (s : Set ℕ), (∀ t ⊆ s, t.Finite → t ∈ K n) → s ∈ K n

namespace IdealData

variable {I : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

/-- A bounded part of any positive tail already witnesses nonmembership in
the prescribed family. -/
private theorem block (h : IdealData I K) {A : Set ℕ} (ha : A ∉ I) (n b : ℕ) :
    ∃ c : ℕ, b < c ∧ {x | b ≤ x ∧ x < c ∧ x ∈ A} ∉ K n := by
  by_contra hn
  apply ha
  refine h.mono (t := {x | x < b} ∪ {x | b ≤ x ∧ x ∈ A}) ?_ (h.union
    (h.finite _ (finite_lt_nat b)) (h.sub n (h.closed n _ ?_)))
  · intro x hx
    exact (lt_or_ge x b).imp_right fun hxb ↦ ⟨hxb, hx⟩
  · intro t ht hf
    obtain ⟨m, hm⟩ := (hf.insert b).bddAbove
    have hbm : b < m + 1 := Nat.lt_succ_of_le (hm (mem_insert _ _))
    have hk : {x | b ≤ x ∧ x < m + 1 ∧ x ∈ A} ∈ K n :=
      by_contra fun hnk ↦ hn ⟨m + 1, hbm, hnk⟩
    refine h.her n ?_ hk
    exact fun x hx ↦ ⟨(ht hx).1, Nat.lt_succ_of_le
      (hm (mem_insert_of_mem _ hx)), (ht hx).2⟩

/-- A decreasing sequence of positive sets has a positive diagonal. Each
point after `x` belongs to the set at stage `x+1`. -/
theorem diagonal (h : IdealData I K) (P : ℕ → Set ℕ) (hmono : Antitone P)
    (hpos : ∀ n, P n ∉ I) :
    ∃ C : Set ℕ, C ∉ I ∧ C ⊆ P 0 ∧ ∀ x ∈ C, ∀ y ∈ C, x < y → y ∈ P (x + 1) := by
  classical
  choose next hlt hout using fun i b : ℕ ↦ h.block (hpos b) (Nat.unpair i).2 b
  let b : ℕ → ℕ := Nat.rec 0 next
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun i ↦ hlt i (b i)
  let W (i : ℕ) := {x | b i ≤ x ∧ x < b (i + 1) ∧ x ∈ P (b i)}
  have hw (i : ℕ) : W i ∉ K (Nat.unpair i).2 := hout i (b i)
  -- Each colour contains a witness outside every family, hence is positive.
  let U (c : ℕ) := ⋃ n, W (Nat.pair c n)
  have hu (c : ℕ) : U c ∉ I := by
    intro hc
    obtain ⟨n, hn⟩ := h.cover _ hc
    apply hw (Nat.pair c n)
    rw [Nat.unpair_pair]
    exact h.her n (subset_iUnion (fun k ↦ W (Nat.pair c k)) n) hn
  obtain ⟨f, hf, hp⟩ := h.select U hu
  refine ⟨range f, hp, ?_, ?_⟩
  · rintro _ ⟨c, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hf c)
    exact hmono (Nat.zero_le _) hn.2.2
  · rintro _ ⟨c, rfl⟩ _ ⟨d, rfl⟩ hcd
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hf c)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hf d)
    have hlt' : Nat.pair c i < Nat.pair d j := by
      rcases lt_trichotomy (Nat.pair c i) (Nat.pair d j) with hh | hh | hh
      · exact hh
      · exact (hcd.ne (congrArg f (Nat.pair_eq_pair.mp hh).1)).elim
      · have hle := hb.monotone (Nat.succ_le_of_lt hh)
        exact (hcd.not_ge (hj.2.1.le.trans (hle.trans hi.1))).elim
    exact hmono ((Nat.succ_le_of_lt hi.2.1).trans
      (hb.monotone (Nat.succ_le_of_lt hlt'))) hj.2.2

end IdealData

end TopologyByExample.CoverGames.Ideals

end

/-!
## Tall ideals and diagonal selection

For each hereditary family of finite character decide whether a given
finite set can be extended to an infinite member after thinning. Diagonal
selection forces a common positive set with no infinite subset in the ideal.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Ideals.IdealData

variable {I : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

private def Accept (L : Set (Set ℕ)) (s : Finset ℕ) (A : Set ℕ) : Prop :=
  ∀ t ⊆ A, t.Infinite → (s : Set ℕ) ∪ t ∉ L

private def Reject (I L : Set (Set ℕ)) (s : Finset ℕ) (A : Set ℕ) : Prop :=
  ∀ t ⊆ A, t ∉ I → ¬ Accept L s t

private def Decides (I L : Set (Set ℕ)) (s : Finset ℕ) (A : Set ℕ) : Prop :=
  Accept L s A ∨ Reject I L s A

private lemma positive_sdiff (h : IdealData I K) {A B : Set ℕ} (ha : A ∉ I) (hb : B ∈ I) :
    A \ B ∉ I := by
  classical
  intro hab
  apply ha
  exact h.mono (fun x hx ↦ if hx' : x ∈ B then Or.inr hx' else Or.inl ⟨hx, hx'⟩)
    (h.union hab hb)

/-- Decisions persist on almost subsets. -/
private lemma decides_sdiff (h : IdealData I K) {n : ℕ} {s : Finset ℕ} {A B : Set ℕ}
    (ha : Decides I (K n) s A) (hb : (B \ A).Finite) : Decides I (K n) s B := by
  rcases ha with ha | ha
  · left
    intro t ht hi hmem
    have hs : t \ (B \ A) ⊆ A := fun _ hx ↦
      by_contra fun h' ↦ hx.2 ⟨ht hx.1, h'⟩
    exact ha _ hs (hi.sdiff hb) (h.her n (union_subset_union_right _ sdiff_subset) hmem)
  · right
    intro t ht hp hacc
    have hs : t \ (B \ A) ⊆ A := fun _ hx ↦
      by_contra fun h' ↦ hx.2 ⟨ht hx.1, h'⟩
    exact ha _ hs (positive_sdiff h hp (h.finite _ hb)) fun u hu ↦
      hacc u (hu.trans sdiff_subset)

/-- Decide all pairs of a family index and a finite set on the same positive set. -/
private lemma decide_all (h : IdealData I K) (hu : (univ : Set ℕ) ∉ I) :
    ∃ A : Set ℕ, A ∉ I ∧ ∀ n s, Decides I (K n) s A := by
  obtain ⟨enum, henum⟩ := exists_surjective_nat (Finset ℕ)
  let e (i : ℕ) := ((Nat.unpair i).1, enum (Nat.unpair i).2)
  let Pos := {A : Set ℕ // A ∉ I}
  have thin (i : ℕ) (A : Pos) :
      ∃ B : Pos, B.val ⊆ A.val ∧ Decides I (K (e i).1) (e i).2 B.val := by
    by_cases ha : ∃ t ⊆ A.val, t ∉ I ∧ Accept (K (e i).1) (e i).2 t
    · obtain ⟨t, ht, hp, hacc⟩ := ha
      exact ⟨⟨t, hp⟩, ht, Or.inl hacc⟩
    exact ⟨A, Subset.rfl, Or.inr fun t ht hp hacc ↦ ha ⟨t, ht, hp, hacc⟩⟩
  choose f hf hd using thin
  let P : ℕ → Pos := Nat.rec ⟨univ, hu⟩ f
  have hm : Antitone fun i ↦ (P i).val := antitone_nat_of_succ_le fun i ↦ hf i (P i)
  obtain ⟨g, hg, hp⟩ := h.select (fun i ↦ (P i).val) (fun i ↦ (P i).property)
  refine ⟨range g, hp, fun n s ↦ ?_⟩
  obtain ⟨j, rfl⟩ := henum s
  let i := Nat.pair n j
  have hi : e i = (n, enum j) := by simp [e, i]
  have hdec : Decides I (K n) (enum j) (P (i + 1)).val := by
    have hd' := hd i (P i)
    rw [hi] at hd'
    exact hd'
  apply decides_sdiff h hdec
  apply ((finite_Iic i).image g).subset
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  exact ⟨k, mem_Iic.mpr (Nat.le_of_not_lt fun hlt ↦ hk (hm hlt (hg k))), rfl⟩

private lemma small_biUnion (h : IdealData I K) (E : Finset ℕ → Set ℕ)
    (hs : ∀ s, E s ∈ I) (S : Finset (Finset ℕ)) : (⋃ s ∈ S, E s) ∈ I := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa using h.finite ∅ finite_empty
  | @insert a S _ ih => simpa only [Finset.set_biUnion_insert] using h.union (hs a) ih

/-- The points selected after any finite part avoid its prescribed small set. -/
private lemma avoid (h : IdealData I K) {A : Set ℕ} (ha : A ∉ I)
    (E : Finset ℕ → Set ℕ) (hs : ∀ s, E s ∈ I) :
    ∃ C : Set ℕ, C ∉ I ∧ C ⊆ A ∧ ∀ s : Finset ℕ, (s : Set ℕ) ⊆ C →
      ∀ x ∈ C, (∀ y ∈ s, y < x) → x ∉ E s := by
  let P (k : ℕ) := A \ ⋃ s ∈ (Finset.range k).powerset, E s
  have hm : Antitone P := by
    intro i j hij x hx
    refine ⟨hx.1, fun hbad ↦ hx.2 ?_⟩
    obtain ⟨s, hs', hx'⟩ := mem_iUnion₂.mp hbad
    exact mem_iUnion₂.mpr ⟨s, Finset.mem_powerset.mpr
      ((Finset.mem_powerset.mp hs').trans (Finset.range_mono hij)), hx'⟩
  have hp (k : ℕ) : P k ∉ I := positive_sdiff h ha (small_biUnion h E hs _)
  obtain ⟨C, hc, hc₀, hd⟩ := h.diagonal P hm hp
  refine ⟨C, hc, hc₀.trans sdiff_subset, fun s hsc x hx hlt he ↦ ?_⟩
  suffices ∃ k, x ∈ P k ∧ s ⊆ Finset.range k by
    obtain ⟨k, hk, hs'⟩ := this
    exact hk.2 (mem_iUnion₂.mpr ⟨s, Finset.mem_powerset.mpr hs', he⟩)
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact ⟨0, hc₀ hx, Finset.empty_subset _⟩
  · have hy := s.max'_mem hne
    exact ⟨s.max' hne + 1, hd _ (hsc hy) x hx (hlt _ hy), fun y hy' ↦
      Finset.mem_range.mpr (Nat.lt_succ_of_le (s.le_max' y hy'))⟩

/-- If a finite set is rejected, only a small set of points can extend it to
an accepted set. -/
private lemma small_extensions {A : Set ℕ} {L : Set (Set ℕ)} {s : Finset ℕ}
    (hr : Reject I L s A) :
    {x ∈ A | Accept L (insert x s) A} ∈ I := by
  by_contra hp
  apply hr {x ∈ A | Accept L (insert x s) A} (fun _ hx ↦ hx.1) hp
  intro t ht hi hmem
  obtain ⟨x, hx⟩ := hi.nonempty
  apply (ht hx).2 t (fun _ hy ↦ (ht hy).1) hi
  simpa [Set.insert_union, Set.insert_eq_of_mem (show x ∈ (s : Set ℕ) ∪ t from Or.inr hx)]
    using hmem

/-- After all decisions have been made, rejection of the empty set would
give a positive set all of whose finite subsets lie in the given family. -/
private lemma accepts_empty (h : IdealData I K) {A : Set ℕ} (ha : A ∉ I)
    (n : ℕ) (hd : ∀ s, Decides I (K n) s A) : Accept (K n) ∅ A := by
  classical
  rcases hd ∅ with hacc | hr
  · exact hacc
  let E (s : Finset ℕ) :=
    if Reject I (K n) s A then {x ∈ A | Accept (K n) (insert x s) A} else ∅
  have hs (s : Finset ℕ) : E s ∈ I := by
    unfold E
    split
    · exact small_extensions ‹_›
    · exact h.finite _ finite_empty
  obtain ⟨C, hc, hca, havoid⟩ := avoid h ha E hs
  have hrej (s : Finset ℕ) (hsc : (s : Set ℕ) ⊆ C) : Reject I (K n) s A := by
    induction s using Finset.induction_on_max with
    | empty => exact hr
    | insert x s hlt ih =>
      have hs' : (s : Set ℕ) ⊆ C := fun _ hy ↦ hsc (Finset.mem_insert_of_mem hy)
      have hx : x ∈ C := hsc (Finset.mem_insert_self _ _)
      refine (hd _).resolve_left fun hacc ↦ havoid _ hs' x hx hlt ?_
      unfold E
      rw [ite_eq_left (ih hs')]
      exact ⟨hca hx, hacc⟩
  exfalso
  apply hc
  apply h.sub n
  apply h.closed n
  intro t ht hf
  have hneg := hrej hf.toFinset (by simpa using ht) A Subset.rfl ha
  by_contra hnot
  apply hneg
  intro u _ _ hmem
  exact hnot (h.her n (by simp) hmem)

/-- A tall ideal with positive selectors and a countable cover by hereditary
families of finite character contains every set. -/
theorem univ (h : IdealData I K)
    (ht : ∀ s : Set ℕ, s.Infinite → ∃ t ⊆ s, t.Infinite ∧ t ∈ I) :
    (Set.univ : Set ℕ) ∈ I := by
  by_contra hu
  obtain ⟨A, ha, hd⟩ := decide_all h hu
  obtain ⟨t, ht', hi, hmem⟩ := ht A fun hf ↦ ha (h.finite _ hf)
  obtain ⟨n, hn⟩ := h.cover t hmem
  exact accepts_empty h ha n (hd n) t ht' hi (by simpa using hn)

end TopologyByExample.CoverGames.Ideals.IdealData
