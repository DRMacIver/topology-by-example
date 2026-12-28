/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.FreeAlgebra.Cardinality
import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/-!
# Discrete families in Lindelöf spaces of functions under Martin's axiom

Let `K` be a separable compact Hausdorff space and let `L` be a Lindelöf space of continuous real
functions on `K` with the topology of pointwise convergence. Assume Martin's axiom for `ℵ₁`. Let
`y i`, `i ∈ I`, be members of `L`, where `I` has cardinality at most `ℵ₁`, and suppose that for each
`i` there are points `a i` and `b i` of `K` at which `y i` takes values at a distance at least `ε`,
while all other `y j` take values at less than half the distance. Then `I` is countable. This is
the main step of the theorem that such a space `L` is hereditarily Lindelöf.

Let `F` be the set of members `f` of `L` such that `f (a i)` and `f (b i)` are close for each `i`.
Members of `F` have a distance at least `ε / 4` from each `y i` in the norm. By the
Stone–Weierstrass theorem, `ℵ₁` functions are enough to approximate those members of `L` which are
constant on the sets on which all `y i` are constant. Since `K` has a countable dense set, Martin's
axiom gives countably many closed sets in `L` which cover all `y i` and are disjoint from `F`. Each
of these closed sets is Lindelöf and contains only countably many `y i`.

## References

* A. V. Arhangel'skii, *Topological function spaces*, Kluwer (1992), Chapter IV.
* O. Okunev and E. Reznichenko, *A note on surlindelöf spaces*, Topology Proc. 31 (2007), 667–675.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.LindelofDiscrete

section Coding

variable {T I : Type} (R : T → I → Prop)

/-- Finite sets of tests and of indices for each natural number, where the tests have to accept
the indices with the same number. -/
private structure Cond where
  /-- The numbered tests. -/
  tests : Finset (ℕ × T)
  /-- The numbered indices. -/
  points : Finset (ℕ × I)
  /-- The tests accept the indices with the same number. -/
  ok : ∀ t ∈ tests, ∀ i ∈ points, t.1 = i.1 → R t.2 i.2

private instance instPreorderCond : Preorder (Cond R) where
  le p q := p.tests ⊆ q.tests ∧ p.points ⊆ q.points
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, h.2.trans h'.2⟩

private instance instNonemptyCond : Nonempty (Cond R) := ⟨⟨∅, ∅, by simp⟩⟩

private theorem ccc [Countable T] : SetTheory.CCC (Cond R) := by
  classical
  intro A hA
  refine countable_of_injective_of_countable_image (f := Cond.tests) (fun p hp q hq h ↦ ?_)
    (to_countable _)
  by_contra hne
  refine hA p hp q hq hne ⟨⟨p.tests, p.points ∪ q.points, fun t ht i hi hti ↦ ?_⟩,
    ⟨Subset.rfl, Finset.subset_union_left⟩, ⟨h.symm.subset, Finset.subset_union_right⟩⟩
  rcases Finset.mem_union.mp hi with hi | hi
  · exact p.ok t ht i hi hti
  · exact q.ok t (h ▸ ht) i hi hti

/-- Under Martin's axiom for `ℵ₁`, if each of `ℵ₁` sets `C j` of tests contains for each finite set
of indices a test which accepts them, then there are countably many sets of tests, each of which
meets all `C j`, such that each index is accepted by all tests in one of them. -/
theorem exists_tests [Countable T] {J : Type} (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hI : #I ≤ ℵ₁) (hJ : #J ≤ ℵ₁) (C : J → Set T)
    (hC : ∀ j, ∀ s : Finset I, ∃ t ∈ C j, ∀ i ∈ s, R t i) :
    ∃ A : ℕ → Set T, (∀ i, ∃ m, ∀ t ∈ A m, R t i) ∧ ∀ j m, (C j ∩ A m).Nonempty := by
  classical
  let D₁ (i : I) : Set (Cond R) := {p | ∃ m, (m, i) ∈ p.points}
  let D₂ (q : J × ℕ) : Set (Cond R) := {p | ∃ t ∈ C q.1, (q.2, t) ∈ p.tests}
  obtain ⟨G, ⟨-, hdir, -⟩, hG⟩ := hMA (Cond R) (ccc R) (range D₁ ∪ range D₂) (by
    rintro d (⟨i, rfl⟩ | ⟨⟨j, m⟩, rfl⟩)
    · refine ⟨fun p q hpq ⟨m, hm⟩ ↦ ⟨m, hpq.2 hm⟩, fun p ↦ ?_⟩
      obtain ⟨m, hm⟩ := (p.tests.image Prod.fst).exists_notMem
      refine ⟨⟨p.tests, insert (m, i) p.points, fun t ht k hk htk ↦ ?_⟩,
        ⟨m, Finset.mem_insert_self _ _⟩, Subset.rfl, Finset.subset_insert _ _⟩
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact (hm (Finset.mem_image.mpr ⟨t, ht, htk⟩)).elim
      · exact p.ok t ht k hk htk
    · refine ⟨fun p q hpq ⟨t, ht, hm⟩ ↦ ⟨t, ht, hpq.1 hm⟩, fun p ↦ ?_⟩
      obtain ⟨t, ht, hts⟩ := hC j (p.points.image Prod.snd)
      refine ⟨⟨insert (m, t) p.tests, p.points, fun u hu k hk huk ↦ ?_⟩,
        ⟨t, ht, Finset.mem_insert_self _ _⟩, Finset.subset_insert _ _, Subset.rfl⟩
      rcases Finset.mem_insert.mp hu with rfl | hu
      · exact hts _ (Finset.mem_image_of_mem _ hk)
      · exact p.ok u hu k hk huk) (by
    refine (mk_union_le _ _).trans (add_le_of_le (aleph0_le_aleph 1)
      (mk_range_le.trans hI) (mk_range_le.trans ?_))
    rw [mk_prod, lift_uzero, lift_uzero, mk_nat]
    exact mul_le_of_le (aleph0_le_aleph 1) hJ (aleph0_le_aleph 1))
  refine ⟨fun m ↦ {t | ∃ p ∈ G, (m, t) ∈ p.tests}, fun i ↦ ?_, fun j m ↦ ?_⟩
  · obtain ⟨p, hp, m, hm⟩ := hG _ (.inl (mem_range_self i))
    refine ⟨m, fun t ⟨q, hq, ht⟩ ↦ ?_⟩
    obtain ⟨r, -, hpr, hqr⟩ := hdir p hp q hq
    exact r.ok _ (hqr.1 ht) _ (hpr.2 hm) rfl
  · obtain ⟨p, hp, t, ht, hm⟩ := hG _ (.inr (mem_range_self (j, m)))
    exact ⟨t, ht, p, hp, hm⟩

end Coding

section Approximation

variable {K I : Type} [TopologicalSpace K] [CompactSpace K]

/-- At most `ℵ₁` functions generate a set of at most `ℵ₁` functions which approximates each
continuous function that is constant wherever all the given functions are. -/
theorem exists_dense (hI : #I ≤ ℵ₁) (y : I → C(K, ℝ)) :
    ∃ N : Set C(K, ℝ), #N ≤ ℵ₁ ∧
      ∀ f : C(K, ℝ), (∀ a b, (∀ i, y i a = y i b) → f a = f b) → f ∈ closure N := by
  let Q : Subalgebra ℚ C(K, ℝ) := Algebra.adjoin ℚ (range y)
  refine ⟨Q, ?_, fun f hf ↦ ?_⟩
  · refine (Algebra.cardinalMk_adjoin_le ℚ (range y)).trans (max_le (max_le ?_ ?_) ?_)
    · exact (mk_le_aleph0 (α := ℚ)).trans (aleph0_le_aleph 1)
    · exact mk_range_le.trans hI
    · exact aleph0_le_aleph 1
  let e (k : K) (i : I) : ℝ := y i k
  have he : Continuous e := continuous_pi fun i ↦ (y i).continuous
  have : CompactSpace (range e) := isCompact_iff_compactSpace.mp (isCompact_range he)
  let q : C(K, range e) := ⟨rangeFactorization e, he.subtype_mk _⟩
  have hq : IsQuotientMap q :=
    q.continuous.isClosedMap.isQuotientMap q.continuous rangeFactorization_surjective
  have hle : (Q : Set C(K, ℝ)) ⊆ Q.topologicalClosure := Q.le_topologicalClosure
  let A : Subalgebra ℝ C(range e, ℝ) :=
    { carrier := {g | g.comp q ∈ Q.topologicalClosure}
      mul_mem' := fun ha hb ↦ Q.topologicalClosure.mul_mem ha hb
      add_mem' := fun ha hb ↦ Q.topologicalClosure.add_mem ha hb
      algebraMap_mem' := fun r ↦ by
        have hc : Continuous fun r : ℝ ↦ algebraMap ℝ C(K, ℝ) r := continuous_algebraMap ℝ _
        have h := map_mem_closure (t := (Q : Set C(K, ℝ))) hc (Rat.denseRange_cast (𝕜 := ℝ) r) (by
          rintro _ ⟨x, rfl⟩
          have hx : algebraMap ℝ C(K, ℝ) (x : ℝ) = algebraMap ℚ C(K, ℝ) x := by
            ext k
            simp
          exact hx.symm.subst (motive := (· ∈ Q)) (Q.algebraMap_mem x))
        exact h }
  have hAc : IsClosed (A : Set C(range e, ℝ)) :=
    Q.isClosed_topologicalClosure.preimage (ContinuousMap.continuous_precomp q)
  have hAs : A.SeparatesPoints := by
    intro a b hab
    obtain ⟨i, hi⟩ : ∃ i, a.val i ≠ b.val i := by
      by_contra! h
      exact hab (Subtype.ext (funext h))
    refine ⟨_, ⟨⟨fun x : range e ↦ x.val i, (continuous_apply i).comp continuous_subtypeVal⟩,
      hle (Algebra.subset_adjoin (mem_range_self i)), rfl⟩, hi⟩
  have hA : A = ⊤ := by
    rw [← ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints A hAs]
    exact SetLike.coe_injective (hAc.closure_eq.symm.trans (A.topologicalClosure_coe).symm)
  let g : C(range e, ℝ) := hq.lift f fun a b h ↦ hf a b fun i ↦ congrFun (congrArg Subtype.val h) i
  have hg : g ∈ A := hA ▸ Algebra.mem_top
  have hgq : g.comp q = f := hq.lift_comp f _
  rw [← hgq]
  exact hg

end Approximation

/-- Under Martin's axiom for `ℵ₁` a family of at most `ℵ₁` functions in a Lindelöf space of
continuous functions on a separable compact space is countable if each function takes values at a
distance at least `ε` at two points at which the values of the other functions differ by at most
half this distance. -/
theorem countable_of_separated {K L I : Type} [TopologicalSpace K] [CompactSpace K]
    [SeparableSpace K] [TopologicalSpace L] [LindelofSpace L]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hI : #I ≤ ℵ₁) (φ : L → K → ℝ)
    (hφ : ∀ l, Continuous (φ l)) (hφ' : ∀ k, Continuous fun l ↦ φ l k) (y : I → L) (a b : I → K)
    {ε : ℝ} (hε : 0 < ε) (hd : ∀ i, ε ≤ |φ (y i) (a i) - φ (y i) (b i)|)
    (hs : ∀ i j, i ≠ j →
      |φ (y j) (a i) - φ (y j) (b i)| ≤ |φ (y i) (a i) - φ (y i) (b i)| / 2) : Countable I := by
  classical
  obtain ⟨c, hc, hcε⟩ : ∃ c : ℝ, 0 < c ∧ 16 * c = ε := ⟨ε / 16, by positivity, by ring⟩
  let Φ (l : L) : C(K, ℝ) := ⟨φ l, hφ l⟩
  let O (i : I) : Set L := {l | |φ (y i) (a i) - φ (y i) (b i)| / 2 < |φ l (a i) - φ l (b i)|}
  have hO (i : I) : IsOpen (O i) := isOpen_lt continuous_const ((hφ' _).sub (hφ' _)).abs
  obtain ⟨N, hN, hNd⟩ := exists_dense hI (Φ ∘ y)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense K
  have : Countable D := hDc.to_subtype
  let R (t : Finset (D × ℚ)) (i : I) : Prop := ∃ p ∈ t, 2 * c ≤ |φ (y i) p.1 - p.2|
  let J := {n : N // ∀ i, 3 * c < dist n.val (Φ (y i))}
  have hpick (n : J) (i : I) : ∃ p : D × ℚ, |n.val.val p.1 - p.2| < c ∧
      2 * c ≤ |φ (y i) p.1 - p.2| := by
    obtain ⟨d, hd⟩ : ∃ d : D, 3 * c < |n.val.val d - φ (y i) d| := by
      by_contra! h
      refine (n.property i).not_ge ((ContinuousMap.dist_le (by positivity)).mpr fun k ↦ ?_)
      refine hDd.induction (P := fun k ↦ dist (n.val.val k) (Φ (y i) k) ≤ 3 * c)
        (fun d hd ↦ h ⟨d, hd⟩) ?_ k
      exact isClosed_le (n.val.val.continuous.dist (Φ (y i)).continuous) continuous_const
    obtain ⟨r, hr⟩ := exists_rat_btwn (show n.val.val d - c < n.val.val d + c by linarith)
    have h1 : |n.val.val d - r| < c := abs_lt.mpr ⟨by linarith, by linarith⟩
    refine ⟨(d, r), h1, ?_⟩
    have h2 := abs_sub_le (n.val.val d) r (φ (y i) d)
    rw [abs_sub_comm (r : ℝ)] at h2
    change 2 * c ≤ |φ (y i) d - r|
    linarith
  obtain ⟨A, hA, hAC⟩ := exists_tests R hMA hI ((mk_subtype_le _).trans hN)
    (fun n : J ↦ {t | ∀ p ∈ t, |n.val.val p.1 - p.2| < c}) (fun n s ↦ by
      choose p hp hp' using hpick n
      refine ⟨s.image p, fun q hq ↦ ?_, fun i hi ↦ ⟨p i, Finset.mem_image_of_mem p hi, hp' i⟩⟩
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hq
      exact hp i)
  let P (m : ℕ) : Set L := {l | (∀ u v, (∀ i, φ (y i) u = φ (y i) v) → φ l u = φ l v) ∧
    ∀ t ∈ A m, ∃ p ∈ t, 2 * c ≤ |φ l p.1 - p.2|}
  have hP (m : ℕ) : IsClosed (P m) := by
    simp only [P, ofPred_and, ofPred_forall]
    refine (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hφ' u) (hφ' v)).inter (isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ ?_)
    have h : {l | ∃ p ∈ t, 2 * c ≤ |φ l p.1 - p.2|} =
        ⋃ p ∈ t, {l | 2 * c ≤ |φ l p.1 - (p.2 : ℝ)|} := by
      ext l
      simp
    rw [h]
    exact isClosed_biUnion_finset fun p _ ↦
      isClosed_le continuous_const ((hφ' _).sub continuous_const).abs
  have hPO (m : ℕ) : P m ⊆ ⋃ i, O i := by
    intro f hf
    by_contra hn
    have hn' (i : I) : |φ f (a i) - φ f (b i)| ≤ |φ (y i) (a i) - φ (y i) (b i)| / 2 :=
      not_lt.mp fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)
    obtain ⟨n, hnN, hfn⟩ := Metric.mem_closure_iff.mp (hNd (Φ f) hf.1) c hc
    have hfar (i : I) : 4 * c ≤ dist (Φ f) (Φ (y i)) := by
      have h1 := ContinuousMap.dist_apply_le_dist (f := Φ f) (g := Φ (y i)) (a i)
      have h2 := ContinuousMap.dist_apply_le_dist (f := Φ f) (g := Φ (y i)) (b i)
      change |φ f (a i) - φ (y i) (a i)| ≤ _ at h1
      change |φ f (b i) - φ (y i) (b i)| ≤ _ at h2
      have h3 : |φ (y i) (a i) - φ (y i) (b i)| ≤ |φ f (a i) - φ (y i) (a i)| +
          |φ f (a i) - φ f (b i)| + |φ f (b i) - φ (y i) (b i)| := by
        have h := abs_add_three (-(φ f (a i) - φ (y i) (a i))) (φ f (a i) - φ f (b i))
          (φ f (b i) - φ (y i) (b i))
        rw [abs_neg] at h
        refine le_trans (le_of_eq ?_) h
        congr 1
        ring
      linarith [hd i, hn' i]
    let j : J := ⟨⟨n, hnN⟩, fun i ↦ by
      have := dist_triangle (Φ f) n (Φ (y i))
      linarith [hfar i]⟩
    obtain ⟨t, htC, htA⟩ := hAC j m
    obtain ⟨p, hp, hpf⟩ := hf.2 t htA
    have h1 : |n p.1 - p.2| < c := htC p hp
    have h2 : |φ f p.1 - n p.1| ≤ dist (Φ f) n :=
      ContinuousMap.dist_apply_le_dist (f := Φ f) (g := n) p.1.val
    have h3 := abs_sub_le (φ f p.1) (n p.1) p.2
    linarith
  choose r hr hrP using fun m ↦ (hP m).isLindelof.elim_countable_subcover O hO (hPO m)
  refine countable_univ_iff.mp ((countable_iUnion hr).mono fun i _ ↦ ?_)
  obtain ⟨m, hm⟩ := hA i
  obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hrP m ⟨fun u v h ↦ h i, hm⟩)
  by_cases h : j = i
  · exact mem_iUnion.mpr ⟨m, h ▸ hj⟩
  · exact absurd (hs j i h) (not_le.mpr hij)

end TopologyByExample.OpenProblems.Resolved.LindelofDiscrete
