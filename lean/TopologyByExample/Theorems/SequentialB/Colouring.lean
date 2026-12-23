/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.OmegaAxes

/-!
# The open colouring axiom for pairs of sets of integers

Let `(a i, b i)`, for `i` in a set of size at most `ℵ₁`, be pairs of sets of integers, and let `p`
be a map from the indices to the countable ordinals. The open colouring axiom for sets of size `ℵ₁`
gives an alternative. Either `a i ∩ b j` or `a j ∩ b i` is nonempty for all different `i`, `j` in an
uncountable set on which `p` is injective, or the indices are covered by countably many sets in each
of which `a i ∩ b j` is empty whenever `p i ≠ p j`. In the second case there is an ordinal `y` such
that, in each of the countably many sets, one set of integers separates all the `a i` from all the
`b i` with `p i = y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Topology

namespace TopologyByExample

/-- The alternative given by `OCA(ℵ₁)` for at most `ℵ₁` pairs `(a i, b i)` of sets of integers,
with a map `p` from the indices to the countable ordinals. -/
theorem colouring_of_ocaAleph1 (h : SetTheory.OCAAleph1) {I : Type} (hI : #I ≤ ℵ₁)
    (p : I → OmegaOne) (a b : I → Set ℕ) :
    (∃ H : Set I, ¬H.Countable ∧ ∀ i ∈ H, ∀ j ∈ H, i ≠ j →
      p i ≠ p j ∧ ((a i ∩ b j) ∪ (a j ∩ b i)).Nonempty) ∨
    ∃ C : ℕ → Set I, ⋃ n, C n = Set.univ ∧
      ∀ n, ∀ i ∈ C n, ∀ j ∈ C n, p i ≠ p j → Disjoint (a i) (b j) := by
  classical
  let e := Spaces.Incidence.Axes.Omega.code
  let enc : Bool × Bool × Bool → ℕ := Encodable.encode
  let δ : ℕ → Bool × Bool × Bool := Function.invFun enc
  have hδ (z) : δ (enc z) = z := Function.leftInverse_invFun Encodable.encode_injective z
  let c (i : I) (k : ℕ) : ℕ := enc (e (p i) k, decide (k ∈ a i), decide (k ∈ b i))
  let cross (m n : ℕ) : Prop := ((δ m).2.1 ∧ (δ n).2.2) ∨ ((δ n).2.1 ∧ (δ m).2.2)
  let K : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    {q | (∃ k, (δ (q.1 k)).1 ≠ (δ (q.2 k)).1) ∧ ∃ k, cross (q.1 k) (q.2 k)}
  have hopen (R : ℕ → ℕ → Prop) : IsOpen {q : (ℕ → ℕ) × (ℕ → ℕ) | ∃ k, R (q.1 k) (q.2 k)} := by
    rw [ofPred_exists]
    refine isOpen_iUnion fun k ↦ ?_
    exact (isOpen_discrete {r : ℕ × ℕ | R r.1 r.2}).preimage
      (f := fun q : (ℕ → ℕ) × (ℕ → ℕ) ↦ (q.1 k, q.2 k))
      (((continuous_apply k).comp continuous_fst).prodMk
        ((continuous_apply k).comp continuous_snd))
  have hK : IsOpen K := (hopen fun m n ↦ (δ m).1 ≠ (δ n).1).inter (hopen cross)
  have hsymm (x y) : (x, y) ∈ K → (y, x) ∈ K := fun ⟨⟨k, hk⟩, l, hl⟩ ↦
    ⟨⟨k, hk.symm⟩, l, hl.symm⟩
  have hcK (i j : I) : (c i, c j) ∈ K ↔ p i ≠ p j ∧ ((a i ∩ b j) ∪ (a j ∩ b i)).Nonempty := by
    refine and_congr ?_ ?_
    · simp only [c, hδ]
      rw [← Function.ne_iff, e.injective.ne_iff]
    · simp only [c, cross, hδ, decide_eq_true_eq]
      rfl
  rcases h (range c) (mk_range_le.trans hI) K hK hsymm with ⟨H, hHc, hH, hhom⟩ | ⟨C, hC, hhom⟩
  · left
    have hpick (x : H) : ∃ i, c i = x.val := hHc x.property
    choose r hr using hpick
    refine ⟨range r, fun hc ↦ hH ((hc.image c).mono fun x hx ↦
      (mem_image _ _ _).mpr ⟨r ⟨x, hx⟩, mem_range_self _, hr ⟨x, hx⟩⟩), ?_⟩
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    rw [← hcK, hr, hr]
    exact hhom _ x.property _ y.property fun he ↦ hne (congrArg r (Subtype.ext he))
  · right
    refine ⟨fun n ↦ c ⁻¹' C n, ?_, fun n i hi j hj hp ↦ ?_⟩
    · rw [← preimage_iUnion]
      exact eq_univ_of_forall fun i ↦ hC (mem_range_self (f := c) i)
    · have hc : c i ≠ c j := fun he ↦ hp (e.injective (funext fun k ↦ by
        simpa only [c, hδ] using congrArg (fun m ↦ (δ m).1) (congrFun he k)))
      refine disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp fun hn ↦ ?_)
      exact hhom n _ hi _ hj hc ((hcK i j).mpr ⟨hp, hn.mono subset_union_left⟩)

/-- If `a i` and `b j` are disjoint for `i`, `j` in the same set `C n` with `p i ≠ p j`, there is
`y` such that, for each `n`, one set of integers separates `a i` from `b i` for all `i ∈ C n` with
`p i = y`. -/
theorem exists_index_separated {I : Type*} (p : I → OmegaOne) (a b : I → Set ℕ) (C : ℕ → Set I)
    (h : ∀ n, ∀ i ∈ C n, ∀ j ∈ C n, p i ≠ p j → Disjoint (a i) (b j)) :
    ∃ y, ∃ P : ℕ → Set ℕ, ∀ n, ∀ i ∈ C n, p i = y → a i ⊆ P n ∧ Disjoint (b i) (P n) := by
  let bad (q : ℕ × ℕ) : Set OmegaOne :=
    {y | (∃ j ∈ C q.1, q.2 ∈ a j) ∧ ∀ j ∈ C q.1, q.2 ∈ a j → p j = y}
  have hbad (q) : (bad q).Subsingleton := fun y ⟨⟨j, hj, hq⟩, hy⟩ z ⟨_, hz⟩ ↦
    (hy j hj hq).symm.trans (hz j hj hq)
  obtain ⟨u, hu⟩ :=
    OmegaOne.bddAbove_of_countable (countable_iUnion fun q ↦ (hbad q).countable)
  obtain ⟨y, hy⟩ := exists_gt u
  refine ⟨y, fun n ↦ ⋃ j ∈ C n, a j, fun n i hi hiy ↦ ⟨subset_biUnion_of_mem hi, ?_⟩⟩
  refine disjoint_left.mpr fun k hkb hkP ↦ ?_
  obtain ⟨j, hj, hkj⟩ := mem_iUnion₂.mp hkP
  refine (hu (mem_iUnion.mpr ⟨(n, k), ⟨j, hj, hkj⟩, fun j' hj' hk' ↦ ?_⟩)).not_gt hy
  by_contra hne
  exact disjoint_left.mp (h n j' hj' i hi (hiy ▸ hne)) hk' hkb

end TopologyByExample
