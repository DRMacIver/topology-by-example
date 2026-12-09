/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.UnionH2

/-!
# From σ-continuous to continuous liftings: Proposition A.2 of De Bondt–Farah–Vignati

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` and pairwise disjoint sets `A n` whose union lies in
`Jsigma Φ` (the graph of a lifting of `Φ` on the power set of the union is covered by countably
many continuous functions), all but finitely many of the `A n` lie in `Jcont Φ`:
`mem_Jcont_of_Jsigma_partition`. This is Proposition A.2 of B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint), Appendix A, in the
setting where the covering functions are continuous.

The proof first shows that some `A n` lies in `Jcont Φ` (`UnionH.exists_mem_Jcont_of_Jsigma`).
If none does, the step of `UnionH2` is iterated: the stage-`n` sets of completions are nested,
nonempty and compact, so they have a common point `y ⊆ ⋃ n, A n`; for every `j` the trace
`y ∩ A j` is the chosen `a j` and `F j y ∩ Φ (A j)` differs from `Φ (y ∩ A j)` beyond every bound,
so no `F j` lifts `Φ` at `y`, which contradicts the choice of the `F j`. Then the set of bad
indices is finite, since otherwise the union of the bad pieces, which lies in `Jsigma Φ` by
heredity, would contain no piece of `Jcont Φ`.

The recursion and the reduction to "some `n`" follow De Bondt–Farah–Vignati. Our own parts are the
continuous Lemma A.3′ (via the light Kuratowski–Ulam theorem instead of Novikov's theorem and the
Jankov–von Neumann uniformization theorem, file `UnionH1`), and the explicit bookkeeping of the
recursion (open conditions forced on shrinking pieces, and a compactness argument for the limit);
nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-- A sequence built by dependent recursion from an initial point satisfying `P 0` and a step
taking a point satisfying `P n` to one satisfying `P (n + 1)`. -/
def recSeq {α : Type*} {P : ℕ → α → Prop} (x0 : α) (h0 : P 0 x0)
    (next : ∀ n, {x // P n x} → {x // P (n + 1) x}) : ∀ n, {x // P n x}
  | 0 => ⟨x0, h0⟩
  | n + 1 => next n (recSeq x0 h0 next n)

/-- **Proposition A.2, "some `n`" form.** If the union of the pairwise disjoint sets `A n` lies
in `Jsigma Φ`, then some `A n` lies in `Jcont Φ`. -/
theorem exists_mem_Jcont_of_Jsigma {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) (A : ℕ → Set ℕ)
    (hdisj : Pairwise (Disjoint on A)) (hX : (⋃ n, A n) ∈ Jsigma Φ) : ∃ n, A n ∈ Jcont Φ := by
  by_contra! hbad
  obtain ⟨F, hF, hcov⟩ := hX
  have hstep : ∀ n (s : {s : Set ℕ × Set ℕ × Set ℕ // Inv Φ A F n s.1 s.2.1 s.2.2}),
      ∃ s' : {s : Set ℕ × Set ℕ × Set ℕ // Inv Φ A F (n + 1) s.1 s.2.1 s.2.2},
        Lset A (n + 1) s'.val.1 s'.val.2.1 s'.val.2.2 ⊆ Lset A n s.val.1 s.val.2.1 s.val.2.2 := by
    rintro n ⟨⟨p, d, t⟩, h⟩
    obtain ⟨p', d', t', h', hsub⟩ := step hΦ hdisj hF (hbad n) h
    exact ⟨⟨(p', d', t'), h'⟩, hsub⟩
  choose next hnext using hstep
  set s := recSeq (P := fun n (s : Set ℕ × Set ℕ × Set ℕ) => Inv Φ A F n s.1 s.2.1 s.2.2)
    (∅, ∅, ∅) inv_zero next with hs
  set L : ℕ → Set (Set ℕ) := fun n => Lset A n (s n).val.1 (s n).val.2.1 (s n).val.2.2 with hL
  have hL_anti : ∀ n, L (n + 1) ⊆ L n := fun n => hnext n (s n)
  have hL_ne : ∀ n, (L n).Nonempty := fun n =>
    (Cyl_nonempty_iff.2 (s n).property.nonempty).image _
  have hL_cpt : ∀ n, IsCompact (L n) := fun n =>
    (isClosed_Cyl _ _ _).isCompact.image (continuous_union_left _)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed L hL_anti
    hL_ne (hL_cpt 0) fun n => (hL_cpt n).isClosed
  have hyL : ∀ n, y ∈ L n := mem_iInter.1 hy
  have key : ∀ N, ∀ j < N, ∀ k < N, y ∈ Oset Φ A F j (Φ (y ∩ A j)) k := by
    intro N j hj k hk
    obtain ⟨b, hb, rfl⟩ := hyL N
    have e : ((s N).val.1 ∪ b) ∩ A j = (s N).val.1 ∩ A j := by
      rw [union_inter_distrib_right, Hi_inter_A hdisj hj hb.1, union_empty]
    rw [e]
    exact (s N).property.forced b hb j hj k hk
  have hyX : y ⊆ ⋃ n, A n := by
    obtain ⟨b, hb, rfl⟩ := hyL 0
    rintro m (hm | hm)
    · obtain ⟨j, hj, -⟩ := (s 0).property.sub hm
      omega
    · obtain ⟨j, -, hj⟩ := hb.1 hm
      exact mem_iUnion.2 ⟨j, hj⟩
  obtain ⟨j, hj⟩ := hcov y hyX
  have h1 : F j y ∩ Φ (A j) =* Φ (y ∩ A j) :=
    (hj.inter (AlmostEq.refl _)).trans (hΦ.inter y (A j)).symm
  exact not_almostEq_iff.2 (fun k => key (max j k + 1) j (by omega) k (by omega)) h1

end UnionH

/-- **Proposition A.2 of De Bondt–Farah–Vignati (continuous version).** If the union of the
pairwise disjoint sets `A n` lies in `Jsigma Φ`, then all but finitely many `A n` lie in
`Jcont Φ`. -/
theorem mem_Jcont_of_Jsigma_partition {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) (A : ℕ → Set ℕ)
    (hdisj : Pairwise (Disjoint on A)) (hX : (⋃ n, A n) ∈ Jsigma Φ) :
    {n | A n ∉ Jcont Φ}.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  obtain ⟨k, hk⟩ := UnionH.exists_mem_Jcont_of_Jsigma hΦ (fun k => A (e k))
    (fun i j hij => hdisj fun h => hij (e.injective (Subtype.ext h)))
    (UnionH.Jsigma_mono (iUnion_subset fun k => subset_iUnion A (e k)) hX)
  exact (e k).property hk

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
