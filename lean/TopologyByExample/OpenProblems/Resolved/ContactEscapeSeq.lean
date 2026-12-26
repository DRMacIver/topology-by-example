/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactEscape
public import TopologyByExample.OpenProblems.Resolved.ContactBase
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Escaping sequences and an independent ultrafilter

For each point the forward images along our sequence eventually become injective.
An ultrafilter on the indices can thus be recovered from any one of its images.
Choose one which is not a pushforward of the marked ultrafilter.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X G : Type} [Group G] [MulAction G X]

private theorem pure_image (p : Ultrafilter X) {Y : Type} (x : Y) :
    p.map (fun _ ↦ x) = pure x :=
  Ultrafilter.coe_injective Filter.map_const

/-- Every image along a map injective on a tail stays free and cannot be
a pushforward of the marked ultrafilter. -/
public theorem independent [Countable X] [Infinite X] (p : Ultrafilter X) :
    ∃ q : Ultrafilter ℕ, (q : Filter ℕ) ≤ atTop ∧
      ∀ f : ℕ → X, (∃ N, InjOn f (Ici N)) →
        (q.map f : Filter X) ≤ cofinite ∧ ∀ g : X → X, q.map f ≠ p.map g := by
  have hlt : #(X → ℕ) < #(Ultrafilter ℕ) := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_eq_aleph0 X, aleph0_power_aleph0,
      mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
    exact cantor _
  have hns : ¬Function.Surjective (fun f : X → ℕ ↦ p.map f) :=
    fun h ↦ hlt.not_ge (mk_le_of_surjective h)
  obtain ⟨q, hq⟩ := not_forall.mp hns
  have hfree : (q : Filter ℕ) ≤ atTop := by
    rw [← Nat.cofinite_eq_atTop]
    rcases q.le_cofinite_or_eq_pure with h | ⟨n, rfl⟩
    · exact h
    exact (hq ⟨_, pure_image p n⟩).elim
  refine ⟨q, hfree, ?_⟩
  rintro f ⟨N, hN⟩
  let k := Function.invFunOn f (Ici N)
  have hk : (q.map f).map k = q := by
    rw [Ultrafilter.map_map]
    have he : (k ∘ f) =ᶠ[(q : Filter ℕ)] id :=
      mem_of_superset (hfree (Ici_mem_atTop N)) fun _ hn ↦ hN.leftInvOn_invFunOn hn
    exact Ultrafilter.coe_injective ((Filter.map_congr he).trans Filter.map_id)
  have sep (g : X → X) (he : q.map f = p.map g) : False := by
    rw [he, Ultrafilter.map_map] at hk
    exact hq ⟨k ∘ g, hk⟩
  refine ⟨?_, sep⟩
  rcases (q.map f).le_cofinite_or_eq_pure with h | ⟨x, hx⟩
  · exact h
  exact (sep _ (hx.trans (pure_image p x).symm)).elim

/-- The prescribed finite arrays can be realised along an escaping sequence of
permutations tending pointwise to the identity in the coarse topology. -/
public theorem sequence_of_arrays [Countable G] [Countable X] [Infinite X]
    {c : X → Color} {z : X}
    (he : ∀ (A : Finset G) (E F : Finset X),
        ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧ ∀ a ∈ A, ∀ x ∈ E, a • g • x ∉ F ∧
          c (a • g • x) = ((c (a • x)).1, 0)) :
    ∃ u : ℕ → G,
      (∀ n, c ((u n)⁻¹ • z) = (2, 2)) ∧
      (∀ x : X, ∃ N, InjOn (fun n ↦ u n • x) (Ici N)) ∧
      (∀ x : X, Tendsto (fun n ↦ u n • x) atTop (@nhds X (coarse G c) x)) ∧
      ∀ (a : G) (x : X), ∀ᶠ n in atTop, (c (a • u n • x)).2 = 0 := by
  classical
  obtain ⟨i, hi⟩ := exists_surjective_nat G
  obtain ⟨j, hj⟩ := exists_surjective_nat X
  let A (n : ℕ) := insert 1 ((Finset.range n).image i)
  let E (n : ℕ) := (Finset.range n).image j
  have step (n : ℕ) (v : ∀ m : ℕ, m < n → G) :
      ∃ g : G, c (g⁻¹ • z) = (2, 2) ∧
        (∀ x ∈ E n, ∀ m (hm : m < n), g • x ≠ v m hm • x) ∧
        ∀ a ∈ A n, ∀ x ∈ E n, c (a • g • x) = ((c (a • x)).1, 0) := by
    let f (p : Fin n × ↥(E n)) := v p.1.val p.1.isLt • p.2.val
    have hf : (range f).Finite := finite_range _
    obtain ⟨g, hg, h⟩ := he (A n) (E n) hf.toFinset
    refine ⟨g, hg, fun x hx m hm heq ↦ ?_, fun a ha x hx ↦ (h a ha x hx).2⟩
    apply (h 1 (Finset.mem_insert_self _ _) x hx).1
    rw [one_smul, heq]
    exact hf.mem_toFinset.mpr ⟨(⟨m, hm⟩, ⟨x, hx⟩), rfl⟩
  choose pick hp using step
  let u := WellFoundedLT.fix (motive := fun _ ↦ G) pick
  have h (n : ℕ) : c ((u n)⁻¹ • z) = (2, 2) ∧
      (∀ x ∈ E n, ∀ m < n, u n • x ≠ u m • x) ∧
      ∀ a ∈ A n, ∀ x ∈ E n, c (a • u n • x) = ((c (a • x)).1, 0) := by
    rw [show u n = pick n (fun m _ ↦ u m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ u m)
  have hE (x : X) : ∀ᶠ n in atTop, x ∈ E n := by
    obtain ⟨m, rfl⟩ := hj x
    exact (eventually_gt_atTop m).mono fun _ hn ↦
      Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn)
  have matchC (a : G) (x : X) :
      ∀ᶠ n in atTop, c (a • u n • x) = ((c (a • x)).1, 0) := by
    obtain ⟨m, rfl⟩ := hi a
    filter_upwards [eventually_gt_atTop m, hE x] with n hn hx
    exact (h n).2.2 _ (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn))) _ hx
  refine ⟨u, fun n ↦ (h n).1, ?_, ?_, fun a x ↦ ?_⟩
  · intro x
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hE x)
    refine ⟨N, fun m hm n hn heq ↦ ?_⟩
    rcases lt_trichotomy m n with l | hmn | l
    · exact ((h n).2.1 x (hN n hn) m l heq.symm).elim
    · exact hmn
    exact ((h m).2.1 x (hN m hm) n l heq).elim
  · intro x
    let := coarse G c
    rw [tendsto_nhds]
    intro U hu hx
    obtain ⟨s, hs⟩ := coarse_open.mp hu x hx
    filter_upwards [(eventually_all_finite s.finite_toSet).mpr (fun a _ ↦ matchC a x)] with n hn
    exact hs fun a ha _ ↦ by rw [hn a ha]
  filter_upwards [matchC a x] with n hn
  rw [hn]

/-- Colour and choose the sequence witnessing discontinuity of inversion. -/
public theorem escape_sequence [Countable G] [Countable X] [Infinite X]
    {D : Set X} (hd : D.Infinite)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    {z : X} (esc : Escape G z) :
    ∃ (c : X → Color) (u : ℕ → G), Rich G c D ∧ Separates G c ∧ c z = (0, 0) ∧
      (∀ n, c ((u n)⁻¹ • z) = (2, 2)) ∧
      (∀ x : X, ∃ N, InjOn (fun n ↦ u n • x) (Ici N)) ∧
      (∀ x : X, Tendsto (fun n ↦ u n • x) atTop (@nhds X (coarse G c) x)) ∧
      ∀ (a : G) (x : X), ∀ᶠ n in atTop, (c (a • u n • x)).2 = 0 := by
  obtain ⟨c, r, sep, hz, he⟩ := escape_color hd trans fin esc
  obtain ⟨u, hu⟩ := sequence_of_arrays he
  exact ⟨c, u, r, sep, hz, hu⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
