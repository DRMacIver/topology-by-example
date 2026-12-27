/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersionBernstein

/-!
# Countable families and closed separators of Polish biconnected spaces

Two disjoint countable sets with at least two points each cannot both meet every
countable closed separator. If they did, extending them to meet the uncountable
closed separators would give two disjoint nontrivial preconnected sets.

A countable family of infinite sets admits two disjoint countable transversals.
Consequently there is a countable closed separator which contains no member of
the family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.Conj5SeparatorFamily

open Conj5IntersectionDispersion

variable {X : Type*}

/-- Two disjoint nontrivial countable sets cannot both meet every countable closed separator
in a Polish biconnected space. -/
theorem not_disjoint_countable_transversals [TopologicalSpace X] [PolishSpace X]
    [BiconnectedSpace X] {A₀ B₀ : Set X} (hdisj₀ : Disjoint A₀ B₀)
    (hA₀ : A₀.Countable) (hB₀ : B₀.Countable) (hnA₀ : A₀.Nontrivial) (hnB₀ : B₀.Nontrivial) :
    ¬ ∀ S : Set X, ClosedSeparator S → S.Countable →
      (A₀ ∩ S).Nonempty ∧ (B₀ ∩ S).Nonempty := by
  intro hhit₀
  let 𝒢 : Set (Set X) := {S | ClosedSeparator S ∧ ¬S.Countable}
  have h𝒢card : #𝒢 ≤ continuum := by
    let e : 𝒢 → {S : Set X // IsClosed S} := fun S ↦ ⟨S.val, S.property.1.1⟩
    have he : Function.Injective e := fun _ _ h ↦
      Subtype.ext (congrArg (Subtype.val : {S : Set X // IsClosed S} → Set X) h)
    exact (Cardinal.mk_le_of_injective he).trans mk_closed_le_continuum
  have h𝒢size : ∀ S ∈ 𝒢, continuum ≤ #S := fun S hS ↦
    continuum_le_mk_of_isClosed_not_countable hS.1.1 hS.2
  obtain ⟨A, B, hA, hB, hdisj, hhit⟩ :=
    exists_disjoint_transversals_of_continuum_family hdisj₀ hA₀ hB₀ h𝒢card h𝒢size
  have hboth (S : Set X) (hS : ClosedSeparator S) :
      (A ∩ S).Nonempty ∧ (B ∩ S).Nonempty := by
    by_cases hc : S.Countable
    · obtain ⟨ha, hb⟩ := hhit₀ S hS hc
      exact ⟨ha.mono (inter_subset_inter_left S hA), hb.mono (inter_subset_inter_left S hB)⟩
    · exact hhit S ⟨hS, hc⟩
  have hAc := isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ (hboth S hS).1
  have hBc := isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ (hboth S hS).2
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim
    (fun h ↦ hnA₀.not_subsingleton (h.anti hA)) (fun h ↦ hnB₀.not_subsingleton (h.anti hB))

private theorem countable_transversals [Infinite X] {𝓕 : Set (Set X)} (hc : 𝓕.Countable)
    (hi : ∀ F ∈ 𝓕, F.Infinite) :
    ∃ A B : Set X, Disjoint A B ∧ A.Countable ∧ B.Countable ∧ A.Nontrivial ∧ B.Nontrivial ∧
      ∀ F ∈ 𝓕, (A ∩ F).Nonempty ∧ (B ∩ F).Nonempty := by
  classical
  let 𝓕' := insert (univ : Set X) 𝓕
  have : Countable 𝓕' := (hc.insert (Set.univ : Set X)).to_subtype
  let total : 𝓕' := ⟨univ, mem_insert _ _⟩
  let J := 𝓕' × Bool × ℕ
  have : Nonempty J := ⟨total, false, 0⟩
  obtain ⟨e, he⟩ := exists_surjective_nat J
  let F (n : ℕ) : Set X := (e n).1.val
  have hF (n : ℕ) : (F n).Infinite := by
    rcases mem_insert_iff.mp (e n).1.property with h | h
    · change (e n).1.val.Infinite
      rw [h]
      exact infinite_univ
    · exact hi _ h
  have step (n : ℕ) (p : ∀ m, m < n → X) :
      ∃ x ∈ F n, ∀ m (hm : m < n), x ≠ p m hm := by
    have : Finite (Iio n) :=
      Finite.of_injective (fun m : Iio n ↦ (⟨m.val, m.property⟩ : Fin n))
        (fun _ _ h ↦ Subtype.ext (congrArg Fin.val h))
    let used := range (fun m : Iio n ↦ p m m.property)
    obtain ⟨x, hx, hxu⟩ := (hF n).exists_notMem_finite (t := used) (finite_range _)
    exact ⟨x, hx, fun m hm heq ↦ hxu ⟨⟨m, hm⟩, heq.symm⟩⟩
  let q : ℕ → X := wellFounded_lt.fix fun n p ↦ (step n p).choose
  have hq (n : ℕ) : q n ∈ F n ∧ ∀ m < n, q n ≠ q m := by
    have hfix : q n = (step n (fun m _ ↦ q m)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step n (fun m _ ↦ q m)).choose_spec
  have hqi : Function.Injective q := by
    intro m n h
    rcases lt_trichotomy m n with hlt | heq | hgt
    · exact ((hq n).2 m hlt h.symm).elim
    · exact heq
    · exact ((hq m).2 n hgt h).elim
  let E (b : Bool) : Set X := q '' {n | (e n).2.1 = b}
  have hcount (b : Bool) : (E b).Countable := (to_countable _).image q
  have hn (b : Bool) : (E b).Nontrivial := by
    obtain ⟨k, hk⟩ := he (total, b, 0)
    obtain ⟨l, hl⟩ := he (total, b, 1)
    have hkl : k ≠ l := by
      rintro rfl
      exact Nat.zero_ne_one (congrArg (fun j : J ↦ j.2.2) (hk.symm.trans hl))
    exact ⟨q k, ⟨k, by simp [hk], rfl⟩, q l, ⟨l, by simp [hl], rfl⟩, fun h ↦ hkl (hqi h)⟩
  have hhit (b : Bool) (S : Set X) (hS : S ∈ 𝓕) : (E b ∩ S).Nonempty := by
    obtain ⟨k, hk⟩ := he (⟨S, mem_insert_of_mem _ hS⟩, b, 0)
    exact ⟨q k, ⟨k, by simp [hk], rfl⟩, by simpa only [F, hk] using (hq k).1⟩
  refine ⟨E false, E true, ?_, hcount false, hcount true, hn false, hn true,
    fun S hS ↦ ⟨hhit false S hS, hhit true S hS⟩⟩
  apply Set.disjoint_left.mpr
  rintro _ ⟨m, hm, rfl⟩ ⟨n, hn, h⟩
  have heq := hqi h
  subst n
  exact Bool.false_ne_true (hm.symm.trans hn)

/-- A countable family of infinite sets in a nontrivial Polish biconnected space has a countable
closed separator which contains none of its members. -/
theorem escapes [TopologicalSpace X] [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    {𝓕 : Set (Set X)} (hc : 𝓕.Countable) (hi : ∀ F ∈ 𝓕, F.Infinite) :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable ∧ ∀ F ∈ 𝓕, ¬ F ⊆ S := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  obtain ⟨A, B, hdisj, hA, hB, hnA, hnB, hhit⟩ := countable_transversals hc hi
  by_contra! h
  apply not_disjoint_countable_transversals hdisj hA hB hnA hnB
  intro S hsep hcount
  obtain ⟨F, hF, hFS⟩ := h S hsep hcount
  exact ⟨(hhit F hF).1.mono (inter_subset_inter_right A hFS),
    (hhit F hF).2.mono (inter_subset_inter_right B hFS)⟩

end TopologyByExample.Conj5SeparatorFamily
