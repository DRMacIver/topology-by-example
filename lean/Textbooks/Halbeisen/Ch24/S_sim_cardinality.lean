/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch24

/-!
# Halbeisen 24.S.sim_cardinality: cardinality of the neighbourhoods p ∼ t

The item is a one-line remark: for a condition `p` of the Silver-like poset and a finite set `t` inside the
domain of `p`, the set of conditions `p ∼ t` (the conditions with the same domain as `p` that agree with `p`
off `t`) has cardinality `2 ^ |t|`. In Lean the set is `simNbhd p t` and its cardinality is `Cardinal.mk`.
The glossary definition `simNbhd` does not carry the book's requirement `t ⊆ dom p`, so that requirement is
restored as the hypothesis `ht`, as the dropped-conditions entry for `simNbhd` asks. The remark is stated
for the Silver-like poset of an arbitrary family of subsets of `ω`; the book's standing assumption that the
family is a P-family is not needed for the count and is not added. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- For a condition `p`, a finite set `t` inside its domain, and a choice `g` of values on `t`, the partial
map that takes the values `g` on `t` and agrees with `p` everywhere else. -/
private def fillNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ) (g : {n // n ∈ t} → Fin 2) :
    ℕ → Option (Fin 2) :=
  fun n => if h : n ∈ t then some (g ⟨n, h⟩) else p.1 n

private lemma optDom_fillNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    optDom (fillNbhd p t g) = optDom p.1 := by
  ext n
  by_cases h : n ∈ t
  · have hn : n ∈ optDom p.1 := ht (Finset.mem_coe.mpr h)
    simp only [optDom, Set.mem_ofPred_eq] at hn ⊢
    simp [fillNbhd, h, hn]
  · simp only [optDom, Set.mem_ofPred_eq]
    simp [fillNbhd, h]

private lemma fillNbhd_mem {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    fillNbhd p t g ∈ silverSet E := by
  rw [mem_silverSet_iff, optDom_fillNbhd p t ht g]
  exact mem_silverSet_iff.mp p.2

private def fillNbhdCond {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) : SilverLike E :=
  ⟨fillNbhd p t g, fillNbhd_mem p t ht g⟩

private lemma fillNbhdCond_mem {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    fillNbhdCond p t ht g ∈ simNbhd p t := by
  rw [mem_simNbhd_iff]
  refine ⟨optDom_fillNbhd p t ht g, fun n hn => ?_⟩
  have hnt : n ∉ t := fun h => hn.2 (Finset.mem_coe.mpr h)
  show fillNbhd p t g n = p.1 n
  simp [fillNbhd, hnt]

/-- Halbeisen 24.S.sim_cardinality. For a condition `p` of the Silver-like poset and a finite set `t`
contained in the domain of `p`, the set of conditions `p ∼ t` has exactly `2 ^ |t|` elements. -/
theorem simNbhd_card {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) :
    Cardinal.mk (simNbhd p t) = (2 : Cardinal.{0}) ^ t.card := by
  let f : ({n // n ∈ t} → Fin 2) → simNbhd p t :=
    fun g => ⟨fillNbhdCond p t ht g, fillNbhdCond_mem p t ht g⟩
  have hf : Function.Bijective f := by
    constructor
    · intro g g' hgg
      funext x
      have h1 : fillNbhd p t g x.1 = fillNbhd p t g' x.1 :=
        congrArg (fun q : simNbhd p t => q.1.1 x.1) hgg
      have hx : x.1 ∈ t := x.2
      simpa [fillNbhd, hx] using h1
    · rintro ⟨q, hq⟩
      obtain ⟨h1, h2⟩ := (mem_simNbhd_iff p q t).mp hq
      refine ⟨fun x => (q.1 x.1).getD 0, ?_⟩
      apply Subtype.ext
      apply Subtype.ext
      funext n
      show fillNbhd p t (fun x : {m // m ∈ t} => (q.1 x.1).getD 0) n = q.1 n
      by_cases hn : n ∈ t
      · have hsome : (q.1 n).isSome := by
          have hmem : n ∈ optDom q.1 := by
            rw [h1]
            exact ht (Finset.mem_coe.mpr hn)
          exact hmem
        obtain ⟨v, hv⟩ := Option.isSome_iff_exists.mp hsome
        simp [fillNbhd, hn, hv]
      · simp only [fillNbhd, hn, dite_false]
        by_cases hd : n ∈ optDom p.1
        · exact (h2 n ⟨hd, fun h => hn (Finset.mem_coe.mp h)⟩).symm
        · have hp : p.1 n = none := by simpa [optDom] using hd
          have hnq : n ∉ optDom q.1 := by
            rw [h1]
            exact hd
          have hq' : q.1 n = none := by simpa [optDom] using hnq
          rw [hp, hq']
  refine (Cardinal.mk_congr (Equiv.ofBijective f hf).symm).trans ?_
  simp [Cardinal.mk_fintype]

end Halbeisen
