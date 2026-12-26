/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CantorMatching
import TopologyByExample.OpenProblems.Resolved.LadderPoints
import Mathlib.Topology.Compactness.Lindelof

/-!
# A countable colouring of Cantor space with simultaneous avoidance

Given countably many continuous injections of Cantor space into itself,
every prescribed colour occurs simultaneously along all the maps. Reserve
the countably many required values at one stage of a recursion of length
continuum. The order of the continuum suffices even when it is singular.

With the fibre dichotomy in CantorMatching, this colouring forces certain
closed sets of parameters to be covered by countably many coordinate fibres.
The recursion is set up as in Deklan Webster's MixedLines.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Cardinal Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.CpBranches

/-- Cantor space, used to index the branches. -/
abbrev Branch := ℕ → Bool

/-- Every countable sequence of continuous injections can be made
simultaneously monochromatic at a point, with prescribed colour. -/
@[expose] def Good (c : Branch → ℕ) : Prop :=
  ∀ k : ℕ, ∀ u : ℕ → Branch → Branch,
    (∀ i, Continuous (u i)) → (∀ i, Injective (u i)) → ∃ a, ∀ i, c (u i a) = k

private abbrev Task := ℕ × {u : ℕ → Branch → Branch //
  (∀ i, Continuous (u i)) ∧ ∀ i, Injective (u i)}

private theorem small : #Task ≤ 𝔠 := by
  let code (p : Task) := (p.1, fun i n : ℕ ↦ p.2.val i (denseSeq Branch n))
  have hi : Injective code := by
    intro p q h
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
    exact Prod.ext h₁ (Subtype.ext (funext fun i ↦
      (denseRange_denseSeq Branch).equalizer (p.2.property.1 i) (q.2.property.1 i) (congrFun h₂ i)))
  exact (mk_le_of_injective hi).trans (by simp [Branch, continuum_power_aleph0])

/-- A simultaneous colouring exists in ZFC. -/
theorem exists_good : ∃ c : Branch → ℕ, Good c := by
  classical
  let I : Type := continuum.{0}.ord.ToType
  have hI : #I = 𝔠 := by simp [I]
  have hseg (a : I) : #(Iio a) < 𝔠 := (mk_Iio_lt a (by simp [I])).trans_eq hI
  have : Nonempty Task := ⟨0, fun _ ↦ id, fun _ ↦ continuous_id, fun _ ↦ injective_id⟩
  obtain ⟨e⟩ := (le_def _ _).mp (small.trans hI.ge)
  let f : I → Task := invFun e
  have hf : Surjective f := invFun_surjective e.injective
  let u (a : I) := (f a).2.val
  let P (x : I → Branch) (a : I) (t : Branch) :=
    ∀ b < a, ∀ i j, u a i t ≠ u b j (x b)
  obtain ⟨x, hx⟩ := LadderPoints.exists_recursive P
    (fun x y a t he h b hb i j ↦ by rw [← he b hb]; exact h b hb i j) fun x a _ ↦ by
      by_contra h
      have hbad (t : Branch) : ∃ i, ∃ b : Iio a, ∃ j, u a i t = u b.val j (x b.val) := by
        have hh : ¬ P x a t := fun h' ↦ h ⟨t, h'⟩
        unfold P at hh
        push Not at hh
        obtain ⟨b, hb, i, j, he⟩ := hh
        exact ⟨i, ⟨b, hb⟩, j, he⟩
      choose i b j he using hbad
      let v (t : Branch) := (i t, b t, j t)
      have hi : Injective v := by
        intro s t hst
        obtain ⟨hi, hj⟩ := Prod.mk.inj hst
        obtain ⟨hb, hj⟩ := Prod.mk.inj hj
        apply (f a).2.property.2 (i s)
        change u a (i s) s = u a (i s) t
        rw [he s, hi, he t, hb, hj]
      have hs := mk_le_of_injective hi
      rw [show #Branch = 𝔠 by simp [Branch], ← mul_def, ← mul_def, mk_nat] at hs
      exact hs.not_gt (mul_lt_of_lt aleph0_le_continuum aleph0_lt_continuum
        (mul_lt_of_lt aleph0_le_continuum (hseg a) aleph0_lt_continuum))
  have uniq {a b : I} {i j : ℕ} (he : u a i (x a) = u b j (x b)) : a = b := by
    rcases lt_trichotomy a b with h | h | h
    · exact (hx b a h j i he.symm).elim
    · exact h
    · exact (hx a b h i j he).elim
  let c (t : Branch) := if h : ∃ a, ∃ i, u a i (x a) = t then (f h.choose).1 else 0
  refine ⟨c, fun k g hc hi ↦ ?_⟩
  obtain ⟨a, ha⟩ := hf (k, ⟨g, hc, hi⟩)
  refine ⟨x a, fun i ↦ ?_⟩
  have he : u a i (x a) = g i (x a) := by simp [u, ha]
  have h : ∃ b, ∃ j, u b j (x b) = g i (x a) := ⟨a, i, he⟩
  obtain ⟨j, hj⟩ := h.choose_spec
  unfold c
  rw [dite_eq_left h, uniq (hj.trans he.symm), ha]

/-- If a closed set in a Polish parameter space always uses at least one
prescribed colour, it can be covered by countably many coordinate fibres. -/
theorem fibres {c : Branch → ℕ} (hc : Good c) {P : Type} [TopologicalSpace P] [PolishSpace P]
    {ι : Type} [Finite ι] (v : ι → P → Branch) (hv : ∀ i, Continuous (v i)) (k : ι → ℕ)
    {K : Set P} (hK : IsClosed K) (hbad : ∀ p ∈ K, ∃ i, c (v i p) = k i) :
    ∃ S : ι → Set Branch, (∀ i, (S i).Countable) ∧ ∀ p ∈ K, ∃ i, v i p ∈ S i := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl he => exact ⟨fun _ ↦ ∅, fun _ ↦ countable_empty, fun p hp ↦
      (hbad p hp).elim fun i _ ↦ isEmptyElim i⟩
  | inr he =>
    have : PolishSpace K := hK.polishSpace
    rcases SharpGraphs.fibres_or_cantor (fun i (p : K) ↦ v i p.val)
        (fun i ↦ (hv i).comp continuous_subtypeVal) with ⟨S, hS, hs⟩ | ⟨F, hF, hi⟩
    · exact ⟨S, hS, fun p hp ↦ hs ⟨p, hp⟩⟩
    obtain ⟨d, hd⟩ := exists_surjective_nat ι
    obtain ⟨m, hm⟩ := (finite_range k).exists_notMem
    obtain ⟨a, ha⟩ := hc m (fun n t ↦ v (d n) (F t).val)
      (fun n ↦ (hv _).comp (continuous_subtypeVal.comp hF)) (fun n ↦ hi _)
    obtain ⟨i, h⟩ := hbad _ (F a).property
    obtain ⟨n, rfl⟩ := hd i
    exact (hm ⟨d n, h.symm.trans (ha n)⟩).elim

end TopologyByExample.OpenProblems.Resolved.CpBranches
