/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenericCube
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Tactic

/-!
# Finite patterns on the tail of a transposed generic family

We use Deklan Webster's generic-cube lemma on singleton generators.
The finite blocks needed for pointwise compactness tests can be
arbitrarily labelled once we pass to a common tail.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactTests


@[expose] public noncomputable section

local notation "Ω" => OmegaOne
open FinallyDense

open GenericCube Cardinal

/-- Prescribe two labels on each finite block. For all sufficiently late rows one
can realize an arbitrary choice of labels on finitely many rows, using only
countably many of the blocks. -/
def Rich (x : Ω → Cube) : Prop :=
  ∀ (I : Type) [Uncountable I] (F : I → Finset Ω) (a b : I → Cube),
    Pairwise (Disjoint on F) →
    ∃ T : Set I, T.Countable ∧ ∃ β : Ω, ∀ s : Finset Ω, (∀ α ∈ s, β ≤ α) →
      ∀ e : Ω → Bool, ∃ i ∈ T, ∀ α ∈ s,
        EqOn (x α) (if e α then a i else b i) (F i)

/-- Thin an uncountable family to a constant colour. -/
theorem stable {I C : Type} [Uncountable I] [Countable C] (f : I → C) :
    ∃ S : Set I, Uncountable S ∧ ∃ c, ∀ i : S, f i = c := by
  by_contra! h
  have H (c : C) : {i | f i = c}.Countable := by
    rw [← countable_coe_iff, ← not_uncountable_iff]
    exact fun hu ↦ h _ hu c |>.elim fun i hi ↦ hi i.property
  apply not_countable (α := I)
  rw [← countable_univ_iff]
  exact (countable_iUnion H).mono fun i _ ↦ mem_iUnion.mpr ⟨f i, rfl⟩

private abbrev one (i : Ω) : Word Unit := Finsupp.single i (Pi.single () 1)

private def Blocks (n : ℕ) (w : ℕ → ℕ → Word Unit) : Prop :=
  ∃ d : ℕ → Fin n → Ω, Injective (uncurry d) ∧ ∀ k (j : Fin n), w k j = one (d k j)

private theorem split : Splits univ Blocks := by
  classical
  refine splits_of univ_nonempty fun n w ⟨d, hd, hw⟩ T hT a h _ e ↦ ?_
  have small := (a.finite_toSet.preimage hd.injOn).image Prod.fst
  obtain ⟨k, hk, hn⟩ := (hT.sdiff small).nonempty
  have hi : Injective (d k) := fun i j he ↦ congrArg Prod.snd
    (hd (a₁ := (k, i)) (a₂ := (k, j)) he)
  let h' := extend (d k) (fun j _ ↦ e j) h
  refine ⟨k, hk, h', fun _ ↦ mem_univ _, ?_, ?_⟩
  · intro i hi
    exact extend_apply' _ _ _ fun ⟨j, hj⟩ ↦ hn ⟨(k, j), show d k j ∈ a by rwa [hj], rfl⟩
  intro j hj
  rw [hw k ⟨j, hj⟩]
  have he : h' (d k ⟨j, hj⟩) = fun _ ↦ e j := hi.extend_apply _ _ _
  simpa [h', one, value] using congrFun he ()

private theorem rich_of_generic (H : Ω → Ω → Unit → ZMod 2)
    (hH : ∀ n w, Blocks n w → ∃ β, ∀ b : Finset Ω, (∀ ν ∈ b, β ≤ ν) →
        ∀ e : Ω → ℕ → ZMod 2,
          {k | ∀ μ ∈ b, ∀ j < n, total H (w k j) μ = e μ j}.Infinite) :
    Rich (fun α i ↦ H i α ()) := by
  classical
  intro I _ F a b hF
  obtain ⟨S, hS, n, hn⟩ := stable fun i ↦ (F i).card
  let r (i : S) := (Finset.equivFinOfCardEq (hn i)).symm
  obtain ⟨U, hU, ⟨A, B⟩, hAB⟩ := stable fun i : S ↦
    (fun j ↦ a i (r i j), fun j ↦ b i (r i j))
  let u : ℕ ↪ U := Infinite.natEmbedding _
  let c (k : ℕ) : I := (u k).val.val
  let d (k : ℕ) (j : Fin n) : Ω := (r (u k).val j).val
  have hi : Injective (uncurry d) := by
    rintro ⟨k, j⟩ ⟨l, i⟩ he
    change d k j = d l i at he
    have hk : c k = c l := by
      by_contra hc
      have hmem : d k j ∈ F (c k) := (r (u k).val j).property
      rw [he] at hmem
      exact Finset.disjoint_left.mp (hF hc) hmem (r (u l).val i).property
    obtain rfl : k = l := u.injective (Subtype.ext (Subtype.ext hk))
    exact congrArg (Prod.mk k) ((r (u k).val).injective (Subtype.ext he))
  let w (k j : ℕ) : Word Unit := if hj : j < n then one (d k ⟨j, hj⟩) else 0
  obtain ⟨β, hβ⟩ := hH n w ⟨d, hi, fun k j ↦ dite_eq_left j.isLt⟩
  refine ⟨range c, countable_range _, β, fun s hs e ↦ ?_⟩
  let code (μ : Ω) (j : ℕ) := if h : j < n then (if e μ then A else B) ⟨j, h⟩ else 0
  obtain ⟨k, hk⟩ := (hβ s hs code).nonempty
  refine ⟨c k, mem_range_self _, fun α hα t ht ↦ ?_⟩
  obtain ⟨j, hj⟩ := (r (u k).val).surjective ⟨t, ht⟩
  have ht' : d k j = t := congrArg Subtype.val hj
  have hg := hk α hα j j.isLt
  simp only [w, dite_eq_left j.isLt, Fin.eta, one, total_single, ht', code] at hg
  change H t α () = _
  rw [hg]
  split
  · have h := congrFun (congrArg Prod.fst (hAB (u k))) j
    exact (by simpa [hj, c] using h.symm)
  have h := congrFun (congrArg Prod.snd (hAB (u k))) j
  exact (by simpa [hj, c] using h.symm)

/-- Under CH the countable-support cube admits a rich triangular matrix. -/
theorem exists_rich (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ x : Ω → Cube, Rich x ∧ (∀ α, x α α = 1) ∧ ∀ α i, α < i → x α i = 0 := by
  obtain ⟨H, hH, -, hg⟩ := exists_generic h split fun i α _ ↦ if i = α then 1 else 0
  exact ⟨_, rich_of_generic H hg, fun α ↦ by simp [hH α α le_rfl],
    fun α i hi ↦ by simp [hH i α hi.le, hi.ne']⟩

end

end TopologyByExample.OpenProblems.Resolved.CompactTests
