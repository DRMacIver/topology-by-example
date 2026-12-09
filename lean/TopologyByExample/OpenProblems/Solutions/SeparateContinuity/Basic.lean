/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Accumulation of open sets, Baire spaces and `Δ`-nonmeager spaces

A sequence of sets `M n` *accumulates* at a point `p` if every neighbourhood of `p` meets `M n`
for infinitely many `n`. We say that a space has *open accumulation* (`HasOpenAccumulation`) if
every sequence of nonempty open sets accumulates at some point; this is one of the standard
equivalent forms of feeble compactness, and it is all of feeble compactness that the arguments
below use.

A space `X` is `Δ`-nonmeager (`DeltaNonmeager`) if for every assignment `P` of a neighbourhood
`P x` to each point `x` there is a nonempty open set `W` such that any two nonempty open subsets
`A`, `B` of `W` contain points `a ∈ A`, `b ∈ B` with `b ∈ P a`. Equivalently: the set of pairs
`(x, y)` with `y ∈ P x` is dense in `W × W`. This is Reznichenko's definition, in the form used
in his preprint arXiv:2611.04891. His *Continuity of the inverse* uses instead, under the name
`Δ`-Baire, the stronger condition `W × W ⊆ P` for a semi-neighbourhood `P` of the diagonal; he
notes that for homogeneous spaces, in particular for groups, the two classes coincide. Below we
work only with the density form. Its role is that a group which is `Δ`-nonmeager as a space has
much better continuity of its operations.

## Main results

* `HasOpenAccumulation.baireSpace`: a regular space with open accumulation is a Baire space.
* `HasOpenAccumulation.deltaNonmeager`: a nonempty regular space with open accumulation is
  `Δ`-nonmeager.
* `DeltaNonmeager.of_homeomorph`: being `Δ`-nonmeager is a topological property.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Lemmas 2.1, 2.2 and
  Proposition 2.3 (read directly). Our proof of `baireSpace` is that of Lemma 2.2.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203
  (arXiv:2106.01803), Theorem 2 and Proposition 1 (read directly). The proof of
  `deltaNonmeager` adapts the argument of Theorem 2 to the density form of the definition, with
  the game replaced by an explicit sequence; this adaptation was written for this development.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sequence of sets `M` *accumulates* at `p` if every neighbourhood of `p` meets `M n` for
arbitrarily large `n`. -/
def AccumulatesAt (M : ℕ → Set X) (p : X) : Prop :=
  ∀ O ∈ 𝓝 p, ∀ N : ℕ, ∃ n, N ≤ n ∧ (O ∩ M n).Nonempty

/-- A space has *open accumulation* if every sequence of nonempty open sets accumulates at some
point (one of the equivalent forms of feeble compactness). -/
def HasOpenAccumulation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ M : ℕ → Set X, (∀ n, IsOpen (M n)) → (∀ n, (M n).Nonempty) → ∃ p, AccumulatesAt M p

/-- A space is *`Δ`-nonmeager* if for every neighbourhood assignment `P` there is a nonempty open
set `W` such that any two nonempty open subsets `A`, `B` of `W` contain points `a ∈ A` and
`b ∈ B` with `b ∈ P a`. -/
def DeltaNonmeager (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ P : X → Set X, (∀ x, P x ∈ 𝓝 x) → ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
    ∀ A B : Set X, IsOpen A → IsOpen B → A.Nonempty → B.Nonempty → A ⊆ W → B ⊆ W →
      ∃ a ∈ A, ∃ b ∈ B, b ∈ P a

/-- If a sequence accumulates at `p` and its terms from some index on lie in `B`, then `p` lies in
the closure of `B`. -/
theorem AccumulatesAt.mem_closure {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p) {B : Set X}
    {m : ℕ} (hB : ∀ k, m ≤ k → M k ⊆ B) : p ∈ closure B := by
  rw [mem_closure_iff_nhds]
  intro O hO
  obtain ⟨n, hn, x, hxO, hxM⟩ := h O hO m
  exact ⟨x, hxO, hB n hn hxM⟩

/-- In a regular space, every nonempty open set contains a nonempty open set whose closure lies
inside it. -/
theorem exists_open_nonempty_closure_subset [RegularSpace X] {U : Set X} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  refine ⟨interior t, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 ht⟩, ?_⟩
  exact (closure_minimal interior_subset htc).trans htU

/-- The nonempty open subsets of `X`, as a type (used to build sequences by recursion). -/
abbrev NonemptyOpen (X : Type*) [TopologicalSpace X] : Type _ :=
  {U : Set X // IsOpen U ∧ U.Nonempty}

/-- An antitone sequence accumulating at `p` has `p` in the closure of each term. -/
theorem AccumulatesAt.mem_closure_of_antitone {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p)
    (hM : Antitone M) (n : ℕ) : p ∈ closure (M n) :=
  h.mem_closure fun _ hk => hM hk

/-- **Reznichenko, Lemma 2.2.** A regular space with open accumulation is a Baire space. -/
theorem HasOpenAccumulation.baireSpace [RegularSpace X] (h : HasOpenAccumulation X) :
    BaireSpace X := by
  refine ⟨fun E hEo hEd => ?_⟩
  rw [dense_iff_inter_open]
  intro W₀ hW₀ hW₀ne
  -- shrink: from a nonempty open `W` and an index `n` get a nonempty open set whose closure lies
  -- in `W ∩ E n`
  have step : ∀ (W : NonemptyOpen X) (n : ℕ), ∃ W' : NonemptyOpen X,
      closure W'.val ⊆ W.val ∩ E n := by
    intro W n
    obtain ⟨V, hVo, hVne, hV⟩ := exists_open_nonempty_closure_subset
      (W.property.1.inter (hEo n)) ((hEd n).inter_open_nonempty W.val W.property.1 W.property.2)
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose F hF using step
  let S : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨W₀, hW₀, hW₀ne⟩ (fun k W => F W k) n
  have hS : ∀ n, closure (S (n + 1)).val ⊆ (S n).val ∩ E n := fun n => hF (S n) n
  have hanti : Antitone fun n => (S n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hS n).trans inter_subset_left)
  obtain ⟨p, hp⟩ := h (fun n => (S n).val) (fun n => (S n).property.1)
    (fun n => (S n).property.2)
  refine ⟨p, ?_, mem_iInter.2 fun n => ?_⟩
  · have := (hS 0) (hp.mem_closure_of_antitone hanti 1)
    exact this.1
  · exact ((hS n) (hp.mem_closure_of_antitone hanti (n + 1))).2

/-- **Nonempty regular spaces with open accumulation are `Δ`-nonmeager** (after Reznichenko,
*Continuity of the inverse*, Theorem 2 and Proposition 1). -/
theorem HasOpenAccumulation.deltaNonmeager [RegularSpace X] [Nonempty X]
    (h : HasOpenAccumulation X) : DeltaNonmeager X := by
  intro P hP
  by_contra! H
  -- `H`: every nonempty open `W` contains nonempty open `A`, `B` with `b ∉ P a` on `A × B`
  have step : ∀ W : NonemptyOpen X, ∃ A B : NonemptyOpen X, A.val ⊆ W.val ∧ B.val ⊆ W.val ∧
      ∀ a ∈ A.val, ∀ b ∈ B.val, b ∉ P a := by
    intro W
    obtain ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, hAB⟩ := H W.val W.property.1 W.property.2
    exact ⟨⟨A, hA, hAne⟩, ⟨B, hB, hBne⟩, hAW, hBW, hAB⟩
  choose FA FB hFA hFB hFAB using step
  have shrink : ∀ W : NonemptyOpen X, ∃ W' : NonemptyOpen X, closure W'.val ⊆ (FA W).val := by
    intro W
    obtain ⟨V, hVo, hVne, hV⟩ :=
      exists_open_nonempty_closure_subset (FA W).property.1 (FA W).property.2
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose G hG using shrink
  let O : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩
    (fun _ W => G W) n
  have hO : ∀ n, closure (O (n + 1)).val ⊆ (FA (O n)).val := fun n => hG (O n)
  have hanti : Antitone fun n => (O n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hO n).trans (hFA (O n)))
  obtain ⟨p, hp⟩ := h (fun n => (FB (O n)).val) (fun n => (FB (O n)).property.1)
    (fun n => (FB (O n)).property.2)
  have hpA : ∀ n, p ∈ (FA (O n)).val := by
    intro n
    refine hO n (hp.mem_closure (m := n + 1) fun k hk => ?_)
    exact (hFB (O k)).trans (hanti hk)
  obtain ⟨n, -, b, hbP, hbB⟩ := hp (P p) (hP p) 0
  exact hFAB (O n) p (hpA n) b hbB hbP

/-- Being `Δ`-nonmeager is preserved by homeomorphisms. -/
theorem DeltaNonmeager.of_homeomorph (e : X ≃ₜ Y) (h : DeltaNonmeager X) : DeltaNonmeager Y := by
  intro P hP
  obtain ⟨W, hWo, hWne, hW⟩ := h (fun x => e ⁻¹' P (e x)) fun x =>
    e.continuous.continuousAt.preimage_mem_nhds (hP (e x))
  refine ⟨e '' W, e.isOpenMap W hWo, hWne.image e, ?_⟩
  intro A B hA hB hAne hBne hAW hBW
  obtain ⟨a, ha, b, hb, hab⟩ := hW (e ⁻¹' A) (e ⁻¹' B) (hA.preimage e.continuous)
    (hB.preimage e.continuous) (hAne.preimage e.surjective) (hBne.preimage e.surjective)
    (fun x hx => by simpa using hAW hx) (fun x hx => by simpa using hBW hx)
  exact ⟨e a, ha, e b, hb, hab⟩

end TopologyByExample.SeparateContinuity
