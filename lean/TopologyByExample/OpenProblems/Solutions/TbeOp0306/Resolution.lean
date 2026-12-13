/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0306.Oscillation

/-!
# Obtaining a bounded resolution from an arbitrary embedding

Each cutoff is used to convert oscillation of a scalar function into incompatible
values of the ambient tests. Its code in Baire space certifies that all tests
covering the box below the code have bounded image under the function to dominate.
We combine the codes and the bounds using countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

/-- A monotone family of pointwise bounds cofinal for all continuous real functions. -/
@[expose] public def HasResolution (X : Type) [TopologicalSpace X] : Prop :=
  ∃ B : (ℕ → ℕ) → X → ℕ, Monotone B ∧
    ∀ h : X → ℝ, Continuous h → ∃ a, ∀ x, h x ≤ (B a x : ℝ)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem combine (D : ℕ → Test → Set X)
    (hcover : ∀ (x : X) (p : ℕ → ℕ → ℕ), ∃ j T, x ∈ D j T ∧ covers T (p j))
    (hbound : ∀ h : X → ℝ, Continuous h → ∀ j, ∃ p : ℕ → ℕ,
      ∀ T, covers T p → BddAbove (h '' D j T)) : HasResolution X := by
  have := countable_test
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (ℕ × (ℕ ⊕ Test))
  let param := fun (a : ℕ → ℕ) j k ↦ a (c (j, .inl k))
  let num := fun (a : ℕ → ℕ) j T ↦ a (c (j, .inr T))
  let bounds := fun (a : ℕ → ℕ) x ↦
    {m | ∃ j T, x ∈ D j T ∧ covers T (param a j) ∧ num a j T = m}
  have hne (a : ℕ → ℕ) (x : X) : (bounds a x).Nonempty := by
    obtain ⟨j, T, hx, ht⟩ := hcover x (param a)
    exact ⟨_, j, T, hx, ht, rfl⟩
  refine ⟨fun a x ↦ sInf (bounds a x), ?_, fun h hh ↦ ?_⟩
  · intro a b hab x
    apply le_csInf (hne b x)
    rintro _ ⟨j, T, hx, ht, rfl⟩
    have hp : param a j ≤ param b j := fun k ↦ hab _
    have ha : num a j T ∈ bounds a x := ⟨j, T, hx, fun p h ↦ ht p (h.trans hp), rfl⟩
    exact (Nat.sInf_le ha).trans (hab _)
  · choose p hp using hbound h hh
    have hb (j : ℕ) (T : Test) : ∃ n : ℕ, covers T (p j) → ∀ x ∈ D j T, h x ≤ (n : ℝ) := by
      by_cases ht : covers T (p j)
      · obtain ⟨r, hr⟩ := hp j T ht
        obtain ⟨n, hn⟩ := exists_nat_gt r
        exact ⟨n, fun _ x hx ↦ (hr (mem_image_of_mem h hx)).trans hn.le⟩
      · exact ⟨0, fun h' ↦ (ht h').elim⟩
    choose n hn using hb
    let data : ℕ × (ℕ ⊕ Test) → ℕ := fun t ↦ Sum.elim (p t.1) (n t.1) t.2
    let a := extend c data (fun _ ↦ 0)
    have ha (j : ℕ) : param a j = p j := funext fun k ↦ hc.extend_apply data _ (j, .inl k)
    have hb' (j : ℕ) (T : Test) : num a j T = n j T := hc.extend_apply data _ (j, .inr T)
    refine ⟨a, fun x ↦ ?_⟩
    obtain ⟨j, T, hx, ht, he⟩ := Nat.sInf_mem (hne a x)
    rw [ha] at ht
    rw [hb'] at he
    exact (hn j T ht x hx).trans_eq (congrArg Nat.cast he)

/-- Construct a bounded resolution using host separators, without extending the
evaluation functions through the embedding. -/
public theorem resolution [T35Space Y] {q : (ℕ → ℕ) → Y} (hq : Continuous q)
    (hs : Surjective q) {e : CpSpace X → Y} (he : IsEmbedding e)
    {v : ℕ → X → ℝ} (hv : ∀ j, Continuous (v j)) (hsep : Separates v) :
    HasResolution X := by
  choose u F hu hlow hhigh using evaluation_test he
  let D := fun j T ↦ {x | (1 ≤ v j x ∧ ∀ y ∈ F x, y ≠ x → v j y = 0) ∧
    passes (u x ∘ q) T}
  refine combine D ?_ ?_
  · intro x p
    obtain ⟨j, hj⟩ := hsep x (F x)
    obtain ⟨T, ht, hp⟩ := exists_test ((hu x).comp hq) (p j)
    exact ⟨j, T, ⟨hj, hp⟩, ht⟩
  · intro h hh j
    have := countable_test
    obtain ⟨g, hg⟩ := oscillate (D j) h
    let f : CpSpace X := ⟨fun x ↦ v j x * g (h x), (hv j).mul (g.continuous.comp hh)⟩
    obtain ⟨p, hp⟩ := hs (e f)
    refine ⟨p, fun T ht ↦ ?_⟩
    by_contra hnb
    obtain ⟨⟨x, ⟨⟨-, hcut⟩, hx⟩, h₀⟩, y, ⟨⟨hy, -⟩, hy'⟩, h₁⟩ := hg T hnb
    have hhi : 3 / 4 < u x (e f) := by
      refine hhigh x f fun z hz ↦ ?_
      by_cases hzx : z = x
      · subst z
        simp [f, h₀]
      · simp [f, hcut z hz hzx]
    have hlo := hlow y f (by simpa [f, h₁] using hy)
    obtain ⟨t, hT, hpt⟩ := ht p le_rfl
    have hx' := hx t hT p hpt
    have hy'' := hy' t hT p hpt
    cases hd : t.2
    · norm_num [mark, hd, hp, hlo] at hy''
    · exact hhi.not_gt (by simpa [mark, hd, hp] using hx')

end TopologyByExample.OpenProblems.AnalyticHost
