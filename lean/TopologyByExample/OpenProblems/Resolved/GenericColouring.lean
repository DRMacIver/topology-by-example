/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-!
# A generic colouring of the pairs of countable ordinals

Under the continuum hypothesis there is a colouring `c` of the pairs of countable ordinals such that
for all finite sets `I ξ ⊆ F ξ ⊆ [ξ, ω₁)` there are `ξ` and `η` with `F ξ < F η` such that, for `α`
in `F ξ` and `β` in `F η`, we have `c α β = 1` if and only if `α ∈ I ξ` and `β ∈ I η`. This is a
form of a well-known property of a sequence of `ℵ₁` Cohen reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericColouring

open OrdinalCombinatorics

/-- Countably many sequences of disjoint finite sets have disjoint infinite subsequences. -/
theorem exists_choice {ι X : Type} [Countable ι] {S : ι → ℕ → Finset X}
    {N : ι → Set ℕ} (hN : ∀ i, (N i).Infinite)
    (hS : ∀ i m n, m ≠ n → Disjoint (S i m) (S i n)) :
    ∃ g : ι × ℕ → ℕ, (∀ p, g p ∈ N p.1 ∧ p.2 ≤ g p) ∧
      ∀ p q, p ≠ q → Disjoint (S p.1 (g p)) (S q.1 (g q)) := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat (ι × ℕ)
  obtain ⟨f, hf⟩ := CoherentFinite.exists_rec (I := ℕ) (T := ℕ)
    (fun j f ↦ ∀ p, e p = j → f j ∈ N p.1 ∧ p.2 ≤ f j ∧
      ∀ q, e q < j → Disjoint (S q.1 (f (e q))) (S p.1 (f j)))
    (fun j f g hfg h p hp ↦ by
      obtain ⟨h1, h2, h3⟩ := h p hp
      rw [← hfg j le_rfl]
      exact ⟨h1, h2, fun q hq ↦ by rw [← hfg _ hq.le]; exact h3 q hq⟩)
    (fun j f _ ↦ by
      by_cases hj : ∃ p, e p = j
      · obtain ⟨p, rfl⟩ := hj
        have hfin : {q | e q < e p}.Finite :=
          (finite_lt_nat (e p)).preimage he.injOn
        let U : Set X := ⋃ q ∈ {q | e q < e p}, (S q.1 (f (e q)) : Set X)
        have hU : U.Finite := hfin.biUnion fun q _ ↦ Finset.finite_toSet _
        have hB : {n | ∃ x ∈ U, x ∈ S p.1 n}.Finite := by
          have h1 : {n | ∃ x ∈ U, x ∈ S p.1 n} = ⋃ x ∈ U, {n | x ∈ S p.1 n} := by
            ext n
            simp
          rw [h1]
          refine hU.biUnion fun x _ ↦ Set.Subsingleton.finite fun m hm n hn ↦ ?_
          by_contra hmn
          exact Finset.disjoint_left.1 (hS p.1 m n hmn) hm hn
        obtain ⟨n, ⟨hn, hnB⟩, hpn⟩ := ((hN p.1).sdiff hB).exists_gt p.2
        refine ⟨n, fun p' hp' ↦ ?_⟩
        obtain rfl := he hp'
        rw [Function.update_self]
        refine ⟨hn, hpn.le, fun q hq ↦ ?_⟩
        rw [Function.update_of_ne hq.ne]
        exact Finset.disjoint_left.2 fun x hx hx' ↦ hnB ⟨x, mem_biUnion hq hx, hx'⟩
      · exact ⟨0, fun p hp ↦ (hj ⟨p, hp⟩).elim⟩)
  refine ⟨fun p ↦ f (e p), fun p ↦ ⟨(hf _ p rfl).1, (hf _ p rfl).2.1⟩, fun p q hpq ↦ ?_⟩
  rcases (he.ne hpq).lt_or_gt with h | h
  · exact (hf _ q rfl).2.2 p h
  · exact ((hf _ p rfl).2.2 q h).symm

/-- A function which follows given patterns infinitely often. -/
theorem exists_generic {ι X : Type} [Countable ι] {S : ι → ℕ → Finset X}
    {N : ι → Set ℕ} (hN : ∀ i, (N i).Infinite)
    (hS : ∀ i m n, m ≠ n → Disjoint (S i m) (S i n)) (P : ι → ℕ → X → Bool) :
    ∃ f : X → Bool, ∀ i, {n ∈ N i | ∀ x ∈ S i n, f x = P i n x}.Infinite := by
  classical
  obtain ⟨g, hg, hd⟩ := exists_choice hN hS
  let f : X → Bool := fun x ↦
    if h : ∃ p : ι × ℕ, x ∈ S p.1 (g p) then P h.choose.1 (g h.choose) x else false
  refine ⟨f, fun i ↦ infinite_of_forall_exists_gt fun k ↦ ⟨g (i, k + 1), ⟨(hg (i, k + 1)).1, ?_⟩,
    (hg (i, k + 1)).2⟩⟩
  intro x hx
  have h : ∃ p : ι × ℕ, x ∈ S p.1 (g p) := ⟨(i, k + 1), hx⟩
  have h1 : h.choose = (i, k + 1) := by
    by_contra h2
    exact Finset.disjoint_left.1 (hd _ _ h2) h.choose_spec hx
  change (if h : ∃ p : ι × ℕ, x ∈ S p.1 (g p) then P h.choose.1 (g h.choose) x else false) = _
  rw [dite_eq_left h, h1]

private theorem mk_seq (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    #(ℕ → Finset OmegaOne × Finset OmegaOne) = #OmegaOne := by
  have h : #OmegaOne = 𝔠 := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add, hCH]
  have : Infinite OmegaOne := Cardinal.aleph0_le_mk_iff.1 (h ▸ Cardinal.aleph0_le_continuum)
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.mk_finset_of_infinite, h, Cardinal.continuum_mul_self,
    Cardinal.mk_nat, Cardinal.continuum_power_aleph0]

/-- The generic colouring. -/
theorem exists_colouring (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ c : OmegaOne → OmegaOne → Bool, ∀ F I : OmegaOne → Finset OmegaOne,
      (∀ ξ, ∀ α ∈ F ξ, ξ ≤ α) → ∃ ξ η, ∀ α ∈ F ξ, ∀ β ∈ F η,
        α < β ∧ (c α β = true ↔ α ∈ I ξ ∧ β ∈ I η) := by
  classical
  obtain ⟨D⟩ := Cardinal.eq.1 (mk_seq hCH).symm
  let N (β : OmegaOne) (f : OmegaOne → OmegaOne → Bool) (ξ : OmegaOne)
    (G : Finset (Iio β × Bool)) : Set ℕ :=
    {n | ∀ p ∈ G, ∀ α ∈ (D ξ n).1, f p.1.val α = (p.2 && decide (α ∈ (D ξ n).2))}
  obtain ⟨f, hf⟩ := CoherentFinite.exists_rec (I := OmegaOne) (T := OmegaOne → Bool)
    (fun β f ↦ ∀ ξ : Iio β, (∀ m n, m ≠ n → Disjoint (D ξ m).1 (D ξ n).1) →
      ∀ G, (N β f ξ G).Infinite → ∀ t : Bool,
        {n ∈ N β f ξ G | ∀ α ∈ (D ξ n).1, f β α = (t && decide (α ∈ (D ξ n).2))}.Infinite)
    (fun β f g hfg h ξ hξ G hG t ↦ by
      have h1 : N β g ξ G = N β f ξ G := by
        ext n
        refine forall₂_congr fun p _ ↦ ?_
        rw [hfg p.1.val (mem_Iio.1 p.1.property).le]
      rw [h1] at hG ⊢
      rw [← hfg β le_rfl]
      exact h ξ hξ G hG t)
    (fun β f _ ↦ by
      let ι := {i : Iio β × Finset (Iio β × Bool) × Bool //
        (∀ m n, m ≠ n → Disjoint (D i.1 m).1 (D i.1 n).1) ∧ (N β f i.1 i.2.1).Infinite}
      obtain ⟨g, hg⟩ := exists_generic (ι := ι) (S := fun i n ↦ (D i.val.1 n).1)
        (N := fun i ↦ N β f i.val.1 i.val.2.1) (fun i ↦ i.property.2) (fun i ↦ i.property.1)
        (fun i n α ↦ i.val.2.2 && decide (α ∈ (D i.val.1 n).2))
      refine ⟨g, fun ξ hξ G hG t ↦ ?_⟩
      have h1 : N β (Function.update f β g) ξ G = N β f ξ G := by
        ext n
        refine forall₂_congr fun p _ ↦ ?_
        rw [Function.update_of_ne (mem_Iio.1 p.1.property).ne]
      rw [h1] at hG ⊢
      rw [Function.update_self]
      exact hg ⟨(ξ, G, t), hξ, hG⟩)
  refine ⟨fun α β ↦ f β α, fun F I hF ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := exists_seq_of_forall_finset_exists (fun _ : OmegaOne ↦ True)
    (fun ξ η ↦ ∀ α ∈ F ξ, α < η) fun s _ ↦ by
      obtain ⟨b, hb⟩ := exists_bound_of_countable (s.biUnion F).countable_toSet
      exact ⟨b, trivial, fun ξ hξ α hα ↦ hb (Finset.mem_biUnion.2 ⟨ξ, hξ, hα⟩)⟩
  obtain ⟨ρ, hρ⟩ := D.surjective fun n ↦ (F (x n), I (x n))
  obtain ⟨η, hη⟩ := exists_bound_of_countable (A := insert ρ (⋃ n, (F (x n) : Set OmegaOne)))
    ((countable_iUnion fun n ↦ (F (x n)).countable_toSet).insert _)
  have hdis (m n) (hmn : m ≠ n) : Disjoint (D ρ m).1 (D ρ n).1 := by
    rw [hρ]
    refine Finset.disjoint_left.2 fun α h1 h2 ↦ ?_
    rcases hmn.lt_or_gt with h | h
    · exact not_le.2 (hx m n h α h1) (hF _ α h2)
    · exact not_le.2 (hx n m h α h2) (hF _ α h1)
  have key (s : Finset OmegaOne) : (∀ β ∈ s, η ≤ β) → {n | ∀ β ∈ s, ∀ α ∈ (D ρ n).1,
      f β α = (decide (β ∈ I η) && decide (α ∈ (D ρ n).2))}.Infinite := by
    induction s using Finset.induction_on_max with
    | empty => exact fun _ ↦ by simpa using infinite_univ
    | insert β s hs ih =>
      intro h
      have hρβ : ρ < β := (hη (mem_insert _ _)).trans_le (h β (Finset.mem_insert_self _ _))
      let G : Finset (Iio β × Bool) := s.attach.image fun b ↦ (⟨b.val, hs _ b.property⟩,
        decide (b.val ∈ I η))
      have hG : N β f ρ G = {n | ∀ β ∈ s, ∀ α ∈ (D ρ n).1,
          f β α = (decide (β ∈ I η) && decide (α ∈ (D ρ n).2))} := by
        ext n
        refine ⟨fun h b hb ↦ h (⟨b, hs b hb⟩, decide (b ∈ I η)) (Finset.mem_image.2
          ⟨⟨b, hb⟩, Finset.mem_attach _ _, rfl⟩), fun h p hp ↦ ?_⟩
        obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 hp
        exact h b.val b.property
      refine (hf β ⟨ρ, hρβ⟩ hdis G (hG ▸ ih fun b hb ↦ h b (Finset.mem_insert_of_mem hb))
        (decide (β ∈ I η))).mono fun n hn b hb ↦ ?_
      rcases Finset.mem_insert.1 hb with rfl | hb
      · exact hn.2
      · exact (hG.subset hn.1) b hb
  obtain ⟨n, hn⟩ := (key (F η) (hF η)).nonempty
  refine ⟨x n, η, fun α hα β hβ ↦ ⟨?_, ?_⟩⟩
  · exact (hη (mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hα⟩))).trans_le (hF η β hβ)
  · have h1 := hn β hβ α (by rw [hρ]; exact hα)
    rw [hρ] at h1
    simp [h1, and_comm]

end TopologyByExample.OpenProblems.Resolved.GenericColouring
