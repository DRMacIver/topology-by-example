/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Concentration
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Order.WellFounded

/-!
# Clopen sets of leaves from compactness and the absence of rays

Suppose each nonempty clopen set outside a finite set contains a nonterminal
vertex. Pass to a clopen subset on which the ancestor relation is closed.
The vertices strictly above this subset include a relatively open set.
Iteration and compactness of the product of the vertex spaces then give
one infinite branch, contrary to the hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] {G : RootedGraph V}

private theorem infinite_sequence [CompactSpace V]
    (P : ℕ → Set V) (R : ℕ → Set (V × V))
    (hp : ∀ n, (P n).Nonempty)
    (hr : ∀ n, IsClosed (R n))
    (hs : ∀ n, ∀ y ∈ P (n + 1), ∃ x ∈ P n, (x, y) ∈ R n) :
    ∃ a : ℕ → V, ∀ n, (a n, a (n + 1)) ∈ R n := by
  let T (n : ℕ) := {a : ℕ → V | ∀ k < n, (a k, a (k + 1)) ∈ R k}
  have ht (n : ℕ) : IsClosed (T n) := by
    have he : T n = ⋂ k < n, (fun a : ℕ → V ↦ (a k, a (k + 1))) ⁻¹' R k := by
      ext f
      rw [mem_iInter₂]
      rfl
    rw [he]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      (hr k).preimage ((continuous_apply k).prodMk (continuous_apply (k + 1)))
  have hc (n : ℕ) : ∀ y ∈ P n, ∃ a ∈ T n, a n = y := by
    induction n with
    | zero => exact fun y _ ↦ ⟨fun _ ↦ y, fun _ h ↦ (Nat.not_lt_zero _ h).elim, rfl⟩
    | succ n ih =>
      intro y hy
      obtain ⟨x, hx, he⟩ := hs n y hy
      obtain ⟨a, ha, hax⟩ := ih x hx
      refine ⟨update a (n + 1) y, ?_, update_self _ _ _⟩
      intro k hk
      rw [update_of_ne (show k ≠ n + 1 by omega)]
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hk) with rfl | h
      · rwa [update_self, hax]
      · rw [update_of_ne (show k + 1 ≠ n + 1 by omega)]
        exact ha k h
  have hne (n : ℕ) : (T n).Nonempty := by
    obtain ⟨y, hy⟩ := hp n
    obtain ⟨a, ha, _⟩ := hc n y hy
    exact ⟨a, ha⟩
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun n _ h k hk ↦ h k (by omega)) hne (ht 0).isCompact ht
  exact ⟨a, fun n ↦ mem_iInter.mp ha (n + 1) n (Nat.lt_succ_self _)⟩

variable [CompactSpace V] [T2Space V] [ZeroDimensionalSpace V]

/-- On a smaller nonempty clopen set, one of the closed sets in a countable
cover applies throughout the given compact subspace. -/
theorem clopen_refinement {ι : Type} [Countable ι] {K U : Set V}
    (hK : IsClosed K) (hU : IsOpen U) (hne : (K ∩ U).Nonempty)
    (C : ι → Set V) (hc : ∀ i, IsClosed (C i)) (hcov : K ∩ U ⊆ ⋃ i, C i) :
    ∃ M ⊆ U, IsClopen M ∧ (K ∩ M).Nonempty ∧ ∃ i, K ∩ M ⊆ C i := by
  obtain ⟨x, hx, hxu⟩ := hne
  obtain ⟨A, ha, hxa, hau⟩ := exists_isClopen_mem_of_isOpen hU hxu
  let L := K ∩ A
  let : CompactSpace L := isCompact_iff_compactSpace.mp (hK.inter ha.isClosed).isCompact
  let : Nonempty L := ⟨⟨x, hx, hxa⟩⟩
  have hall : ⋃ i, (Subtype.val : L → V) ⁻¹' C i = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun y ↦ hcov ⟨y.property.1, hau y.property.2⟩
  obtain ⟨i, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hc i).preimage continuous_subtypeVal) hall
  obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : L → V) ⁻¹' C i))
  rw [← he] at hy
  obtain ⟨M, hm, hym, hma⟩ := exists_isClopen_mem_of_isOpen (ha.isOpen.inter hb)
    (show y.val ∈ A ∩ B from ⟨y.property.2, hy⟩)
  refine ⟨M, hma.trans (inter_subset_left.trans hau), hm, ⟨y, y.property.1, hym⟩, i, ?_⟩
  intro z hz
  let w : L := ⟨z, hz.1, (hma hz.2).1⟩
  have hw : w ∈ Subtype.val ⁻¹' B := (hma hz.2).2
  rw [he] at hw
  exact show w ∈ (Subtype.val : L → V) ⁻¹' C i from interior_subset hw

/-- Countably many closed pieces on which the full relation of ancestors to
their descendants is closed in the product. -/
def ClosedLevels (G : RootedGraph V) : Prop :=
  ∃ C : ℕ → Set V, (∀ n, IsClosed (C n)) ∧ (⋃ n, C n) = univ ∧
    (∀ n, IsClosed {p : V × V | p.2 ∈ C n ∧ G.ancestor p.1 p.2}) ∧
    ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, G.ancestor x y → x = y

/-- In the presence of lower semicontinuity of root paths, compactness and
the absence of rays imply the existence of clopen patches of leaves. -/
theorem abundant_of_no_ray
    (hrefl : ∀ x, G.ancestor x x)
    (htrans : ∀ x y z, G.ancestor x y → G.ancestor y z → G.ancestor x z)
    (hfin : ∀ x, {y | G.ancestor y x}.Finite)
    (hanti : ∀ x y, G.ancestor x y → G.ancestor y x → x = y)
    (hwf : WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p)
    (hlevel : G.ClosedLevels)
    (hopen : ∀ U : Set V, IsClopen U → IsOpen {x | ∃ y ∈ U, G.ancestor y x})
    {K : Set V} (hk : IsClosed K) (hd : G.Down K) (hinf : K.Infinite)
    {F : Set V} (hf : F.Finite) : ∃ M, G.Leaves K M ∧ Disjoint F M := by
  classical
  by_contra hn
  obtain ⟨C, hc, hcov, hr, hnc⟩ := hlevel
  let E := ⋃ x ∈ F, {y | G.ancestor y x}
  have he : E.Finite := hf.biUnion fun x _ ↦ hfin x
  have hfe : F ⊆ E := fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hrefl x⟩
  have hed : G.Down E := by
    intro x y hx hxy
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨z, hz, htrans y x z hxy hxz⟩
  let P := {M : Set V | M ⊆ Eᶜ ∧ IsClopen M ∧ (K ∩ M).Nonempty ∧ ∃ i, K ∩ M ⊆ C i}
  obtain ⟨x, hx, hxf⟩ := not_subset.mp (show ¬ K ⊆ E from fun h ↦ hinf (he.subset h))
  obtain ⟨A, ha⟩ : P.Nonempty :=
    clopen_refinement hk he.isClosed.isOpen_compl ⟨x, hx, hxf⟩ C hc
      (by rw [hcov]; exact subset_univ _)
  have step (M : P) : ∃ N : P, Disjoint M.val N.val ∧
      ∀ y ∈ K ∩ N.val, ∃ z ∈ K ∩ M.val, G.ancestor z y := by
    have hdis : Disjoint F M.val := disjoint_left.mpr fun _ h₁ h₂ ↦ M.property.1 h₂ (hfe h₁)
    have hnt : ¬ ∀ u ∈ K ∩ M.val, ∀ v ∈ K, G.ancestor u v → v = u :=
      fun h ↦ hn ⟨M.val, ⟨M.property.2.1, M.property.2.2.1, h⟩, hdis⟩
    push Not at hnt
    obtain ⟨u, hu, v, hv, huv, hne⟩ := hnt
    obtain ⟨i, hi⟩ := M.property.2.2.2
    have hmv : v ∉ M.val := fun h ↦ hne (hnc i u (hi hu) v (hi ⟨hv, h⟩) huv).symm
    have hne' : (K ∩ ({y | ∃ z ∈ M.val, G.ancestor z y} \ M.val)).Nonempty :=
      ⟨v, hv, ⟨u, hu.2, huv⟩, hmv⟩
    obtain ⟨N, hnu, hcl, hnk, hni⟩ := clopen_refinement hk
      ((hopen _ M.property.2.1).sdiff M.property.2.1.isClosed) hne' C hc
      (by rw [hcov]; exact subset_univ _)
    have hnf : N ⊆ Eᶜ := by
      intro y hy
      obtain ⟨z, hz, hzy⟩ := (hnu hy).1
      exact fun e ↦ M.property.1 hz (hed e hzy)
    refine ⟨⟨N, hnf, hcl, hnk, hni⟩,
      disjoint_right.mpr fun _ h ↦ (hnu h).2, ?_⟩
    intro y hy
    obtain ⟨z, hz, hzy⟩ := (hnu hy.2).1
    exact ⟨z, ⟨hd hy.1 hzy, hz⟩, hzy⟩
  choose next hdis hstep using step
  let M : ℕ → P := Nat.rec ⟨A, ha⟩ fun _ a ↦ next a
  let L (n : ℕ) := K ∩ (M n).val
  let R (n : ℕ) := {p : V × V | p.1 ∈ L n ∧ p.2 ∈ L (n+1) ∧ G.ancestor p.1 p.2}
  have hcl (n : ℕ) : IsClosed (L n) := hk.inter (M n).property.2.1.isClosed
  have hrn (n : ℕ) : IsClosed (R n) := by
    obtain ⟨i, hi⟩ := (M (n+1)).property.2.2.2
    have heq : R n = (L n ×ˢ L (n+1)) ∩
        {p : V × V | p.2 ∈ C i ∧ G.ancestor p.1 p.2} := by
      ext p
      exact ⟨fun h ↦ ⟨⟨h.1, h.2.1⟩, hi h.2.1, h.2.2⟩, fun h ↦ ⟨h.1.1, h.1.2, h.2.2⟩⟩
    rw [heq]
    exact ((hcl n).prod (hcl (n+1))).inter (hr i)
  obtain ⟨a, ha'⟩ := infinite_sequence L R (fun n ↦ (M n).property.2.2.1) hrn (by
    intro n y hy
    obtain ⟨z, hz, hzy⟩ := hstep (M n) y hy
    exact ⟨z, hz, hz, hy, hzy⟩)
  refine (wellFounded_iff_isEmpty_descending_chain.mp hwf).elim ?_
  refine ⟨a, fun n ↦ ⟨(ha' n).2.2, ?_⟩⟩
  intro e
  have eq := hanti _ _ (ha' n).2.2 e
  exact disjoint_left.mp (hdis (M n)) (ha' n).1.2 (eq.symm ▸ (ha' n).2.1.2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph
