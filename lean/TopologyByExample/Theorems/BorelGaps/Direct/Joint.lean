/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import Mathlib.Topology.Constructions

/-!
# A diagonal argument for two families of codes

The first code can be refined by prescribing a new label. We refine
the second code by requiring its remaining sets to cover any member
of the orthogonal on a suitable ground set, together with the labels
already chosen. Each step determines another digit of both codes.
The limit sets would share all the labels, violating orthogonality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation.Direct

/-- A parameter in Baire space. -/
public abbrev Code := ℕ → ℕ

variable {X : Type*} {f g : Code → Set X} {P : Set Code → Set X → Prop}

/-- Restricted codes cover every member of the family on a given
piece, including the specified finite demands at the same time. -/
@[expose] public def Covers (J : Set (Set X)) (g : Code → Set X)
    (K : Set X) (W : Set Code) (L : Set X) : Prop :=
  ∀ B ∈ J, B ⊆ K → ∃ b ∈ W, L ⊆ g b ∧ B ⊆ g b

/-- The counterexamples for all possible next digits would combine to
defeat local cofinality on the original ground set. -/
public theorem Covers.refine {J : Set (Set X)} {K : Set X} {W : Set Code} {L : Set X}
    (h : Covers J g K W L) {d : X} (hd : d ∈ K)
    {D : ℕ → Set X} (hs : ∀ m, D m ⊆ K)
    (hu : ∀ B : ℕ → Set X, (∀ m, B m ∈ J) → (∀ m, B m ⊆ D m) →
      insert d (⋃ m, B m) ∈ J) (n : ℕ) :
    ∃ m, Covers J g (D m) {b ∈ W | b n = m} (insert d L) := by
  by_contra! hbad
  unfold Covers at hbad
  push Not at hbad
  choose B hb hB hn using hbad
  obtain ⟨b, hw, hl, hsub⟩ := h _ (hu B hb hB)
    (insert_subset hd (iUnion_subset fun m ↦ (hB m).trans (hs m)))
  have hdl : insert d L ⊆ g b := insert_subset (hsub (mem_insert _ _)) hl
  exact hn (b n) b ⟨hw, rfl⟩ hdl fun x hx ↦
    hsub (mem_insert_of_mem d (mem_iUnion_of_mem (b n) hx))

private structure Position (f g : Code → Set X) (P : Set Code → Set X → Prop) where
  U : Set Code
  K : Set X
  W : Set Code
  L : Set X
  finite : L.Finite
  large : P U K
  forced : ∀ a ∈ U, L ⊆ f a
  covers : Covers (orth (range f)) g K W L

private structure Step (n : ℕ) (s t : Position f g P) : Prop where
  left : t.U ⊆ s.U
  right : t.W ⊆ s.W
  left_fixed : ∀ a ∈ t.U, ∀ a' ∈ t.U, a n = a' n
  right_fixed : ∀ b ∈ t.W, ∀ b' ∈ t.W, b n = b' n
  more : s.L ⊆ t.L
  fresh : ∃ x ∈ t.L, x ∉ s.L

/-- When the allowed codes decrease and the first digits stabilise,
one limit code witnesses all the labels. -/
public theorem limit_code (hf : ∀ x, IsClosed {a | x ∈ f a})
    {L : ℕ → Set X} (hl : Monotone L) (U : ℕ → Set Code)
    (hu : Antitone U) (hc : ∀ n, ∀ a ∈ U (n + 1), ∀ b ∈ U (n + 1), a n = b n)
    (he : ∀ n, ∃ a ∈ U n, L n ⊆ f a) :
    ∃ a, (⋃ n, L n) ⊆ f a := by
  choose a ha hs using he
  let u : Code := fun n ↦ a (n + 1) n
  have ht : Tendsto a atTop (𝓝 u) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_ge_atTop (n + 1)).mono fun m hm ↦
      hc n _ (ha _) _ (hu hm (ha m))
  refine ⟨u, iUnion_subset fun n x hx ↦ (hf x).mem_of_tendsto ht ?_⟩
  exact (eventually_ge_atTop n).mono fun m hm ↦ hs m (hl hm hx)

private theorem no_sequence (hf : ∀ x, IsClosed {a | x ∈ f a})
    (hg : ∀ x, IsClosed {b | x ∈ g b}) (ho : range g = orth (range f))
    (hn : ∀ U K, P U K → U.Nonempty) (s : ℕ → Position f g P)
    (hstep : ∀ n, Step n (s n) (s (n + 1))) : False := by
  let L : ℕ → Set X := fun n ↦ (s n).L
  have hl : Monotone L := monotone_nat_of_le_succ fun n ↦ (hstep n).more
  obtain ⟨a, ha⟩ := limit_code hf hl (fun n ↦ (s n).U)
    (antitone_nat_of_succ_le fun n ↦ (hstep n).left)
    (fun n ↦ (hstep n).left_fixed) (by
      intro n
      obtain ⟨a, ha⟩ := hn _ _ (s n).large
      exact ⟨a, ha, (s n).forced a ha⟩)
  obtain ⟨b, hb⟩ := limit_code hg hl (fun n ↦ (s n).W)
    (antitone_nat_of_succ_le fun n ↦ (hstep n).right)
    (fun n ↦ (hstep n).right_fixed) (by
      intro n
      have he : ∅ ∈ orth (range f) := fun _ _ ↦ finite_empty.inter_of_left _
      obtain ⟨b, hw, h, _⟩ := (s n).covers ∅ he (empty_subset _)
      exact ⟨b, hw, h⟩)
  have horth : g b ∈ orth (range f) := ho ▸ mem_range_self b
  have hfin := (horth (f a) (mem_range_self a)).subset (subset_inter hb ha)
  choose d hd hnew using fun n ↦ (hstep n).fresh
  have hne : ∀ n m, n < m → d n ≠ d m := by
    intro n m h he
    exact hnew m (he ▸ hl h (hd n) : d m ∈ L m)
  have hi : Function.Injective d := by
    intro n m h
    exact le_antisymm (le_of_not_gt fun h' ↦ hne m n h' h.symm)
      (le_of_not_gt fun h' ↦ hne n m h' h)
  apply infinite_range_of_injective hi
  exact hfin.subset (range_subset_iff.mpr fun n ↦ mem_iUnion_of_mem (n + 1) (hd n))

/-- Suppose each admissible pair `P U K` of a nonempty set of first codes
and a ground set can be refined by fixing the next digit and a fresh
label on the first side. If this leaves a sequence of admissible ground
sets on which the second side admits diagonal unions, then there can be
no initial admissible pair. -/
public theorem no_refinement {X : Type*} {f g : (ℕ → ℕ) → Set X}
    (hf : ∀ x, IsClosed {a | x ∈ f a}) (hg : ∀ x, IsClosed {b | x ∈ g b})
    (ho : range g = orth (range f)) (P : Set (ℕ → ℕ) → Set X → Prop)
    (h₀ : ∃ U K, P U K) (hn : ∀ U K, P U K → U.Nonempty)
    (hs : ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
      ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
        (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
        ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
          insert d (⋃ m, B m) ∈ orth (range f)) : False := by
  obtain ⟨U, K, h⟩ := h₀
  have hc : Covers (orth (range f)) g K univ ∅ := by
    intro B hb _
    rw [← ho] at hb
    obtain ⟨b, rfl⟩ := hb
    exact ⟨b, mem_univ _, empty_subset _, Subset.rfl⟩
  let s₀ : Position f g P :=
    ⟨U, K, univ, ∅, finite_empty, h, fun _ _ ↦ empty_subset _, hc⟩
  have advance (n : ℕ) (s : Position f g P) : ∃ t, Step n s t := by
    obtain ⟨d, hd, hdl, k, D, hp, hu⟩ := hs _ _ s.large _ s.finite n
    obtain ⟨m, hw⟩ := s.covers.refine hd (fun m ↦ (hp m).1) hu n
    let t : Position f g P :=
      ⟨{a ∈ s.U | a n = k ∧ d ∈ f a}, D m, {b ∈ s.W | b n = m}, insert d s.L,
        s.finite.insert d, (hp m).2, fun a ha ↦ insert_subset ha.2.2 (s.forced a ha.1), hw⟩
    exact ⟨t, fun _ h ↦ h.1, fun _ h ↦ h.1,
      fun _ h _ h' ↦ h.2.1.trans h'.2.1.symm, fun _ h _ h' ↦ h.2.trans h'.2.symm,
      subset_insert _ _, d, mem_insert _ _, hdl⟩
  choose next hnext using advance
  exact no_sequence hf hg ho hn (Nat.rec s₀ next) fun n ↦ hnext n _

end TopologyByExample.Alpha.Transversal.Separation.Direct
