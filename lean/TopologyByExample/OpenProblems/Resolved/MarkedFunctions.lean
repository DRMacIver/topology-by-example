/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.RetractionLayers
import Mathlib.Topology.NatEmbedding

/-!
# Dense σ-discrete sets of marked functions

Let `X` be a Tychonoff space and let `g e` be bounded functions which form a dense subset of
`C_p(X)`. For each `e` we change `g e` on small neighbourhoods of two points `p` and `q`, where it
gets a large negative and a large positive value, in infinitely many ways with disjoint
neighbourhoods. The changed functions form a dense set as well. If the pair of points can be
recovered from the change, then those functions for which the bound of `g e` is a given number form
a discrete set, and `C_p(X)` is `d`-separable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function

public section

namespace TopologyByExample.OpenProblems.Resolved.SpreadDSeparable

variable {X : Type} [TopologicalSpace X] [T35Space X]

/-- A sequence of distinct points has a subsequence with pairwise disjoint neighbourhoods. -/
private theorem exists_expansion {x : ℕ → X} (hx : Injective x) : ∃ (φ : ℕ → ℕ) (W : ℕ → Set X),
    Injective φ ∧ (∀ i, IsOpen (W i)) ∧ (∀ i, x (φ i) ∈ W i) ∧ Pairwise (Disjoint on W) := by
  have : Infinite (range x) := (infinite_range_of_injective hx).to_subtype
  obtain ⟨U, hUi, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint (range x)
  choose y hy using fun i ↦ (hUi i).nonempty
  choose φ hφ using fun i ↦ (y i).property
  choose O hO hOU using fun i ↦ isOpen_induced_iff.mp (hUo i)
  have hmem (i j) : x (φ i) ∈ O j → i = j := fun h ↦ by
    by_contra hne
    have h1 : y i ∈ U j := by
      rw [← hOU j, mem_preimage, ← hφ i]
      exact h
    exact disjoint_left.mp (hUd hne) (hy i) h1
  have hself (i) : x (φ i) ∈ O i := by
    have h1 := hy i
    rwa [← hOU i, mem_preimage, ← hφ i] at h1
  choose V hV hVc hVO using fun i ↦
    exists_mem_nhds_isClosed_subset ((hO i).mem_nhds (hself i))
  refine ⟨φ, fun i ↦ interior (V i) \ ⋃ j ∈ Finset.range i, V j, fun i j h ↦ ?_, fun i ↦ ?_,
    fun i ↦ ⟨mem_interior_iff_mem_nhds.mpr (hV i), ?_⟩, ?_⟩
  · exact hmem i j (h ▸ hself j)
  · exact isOpen_interior.sdiff ((Finset.range i).finite_toSet.isClosed_biUnion fun j _ ↦ hVc j)
  · simp only [mem_iUnion, not_exists]
    intro j hj h
    exact (Finset.mem_range.mp hj).ne' (hmem i j (hVO j h))
  · refine (pairwise_disjoint_on _).mpr fun i j hij ↦ disjoint_left.mpr fun z hz hz' ↦ hz'.2 ?_
    exact mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr hij)) (interior_subset hz.1)

/-- A bump function at a point. -/
private theorem exists_bump {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) : ∃ u : X → ℝ,
    Continuous u ∧ u x = 1 ∧ (∀ y, 0 ≤ u y ∧ u y ≤ 1) ∧ ∀ y ∉ U, u y = 0 := by
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x _ hU.isClosed_compl
    (not_not.mpr hx)
  refine ⟨fun y ↦ 1 - (f y : ℝ), by fun_prop, by simp [h0], fun y ↦ ?_, fun y hy ↦ ?_⟩
  · constructor <;> linarith [(f y).property.1, (f y).property.2]
  · have h2 : f y = 1 := h1 hy
    simp [h2]

/-- A function is changed near two points. -/
private theorem exists_marked (g : CpSpace X) {n : ℕ} (hg : ∀ x, |g.val x| ≤ n) {P Q : Set X}
    (hP : IsOpen P) (hQ : IsOpen Q) (hPQ : Disjoint P Q) {p q : X} (hp : p ∈ P) (hq : q ∈ Q) :
    ∃ m : CpSpace X, m.val p < -(n + 1) ∧ n + 1 < m.val q ∧ (∀ x ∉ P, -n ≤ m.val x) ∧
      ∀ x, x ∉ P → x ∉ Q → m.val x = g.val x := by
  obtain ⟨u, hu, hup, hu01, hu0⟩ := exists_bump hP hp
  obtain ⟨v, hv, hvq, hv01, hv0⟩ := exists_bump hQ hq
  have hn : (0 : ℝ) ≤ n := n.cast_nonneg
  refine ⟨⟨fun x ↦ (1 - u x - v x) * g.val x - 3 * (n + 1) * u x + 3 * (n + 1) * v x,
    (((continuous_const.sub hu).sub hv).mul g.property |>.sub (continuous_const.mul hu)).add
      (continuous_const.mul hv)⟩, ?_, ?_, fun x hx ↦ ?_, fun x hx hx' ↦ ?_⟩
  · change (1 - u p - v p) * g.val p - 3 * (n + 1) * u p + 3 * (n + 1) * v p < -(n + 1)
    rw [hup, hv0 p (disjoint_left.mp hPQ hp)]
    linarith
  · change n + 1 < (1 - u q - v q) * g.val q - 3 * (n + 1) * u q + 3 * (n + 1) * v q
    rw [hvq, hu0 q (disjoint_right.mp hPQ hq)]
    linarith
  · change -n ≤ (1 - u x - v x) * g.val x - 3 * (n + 1) * u x + 3 * (n + 1) * v x
    rw [hu0 x hx]
    nlinarith [(abs_le.mp (hg x)).1, (hv01 x).1, (hv01 x).2, mul_nonneg hn (hv01 x).1,
      mul_nonneg (sub_nonneg.mpr (hv01 x).2) (neg_le_iff_add_nonneg.mp (abs_le.mp (hg x)).1)]
  · change (1 - u x - v x) * g.val x - 3 * (n + 1) * u x + 3 * (n + 1) * v x = g.val x
    rw [hu0 x hx, hv0 x hx']
    ring

/-- **Marked functions.** The space `C_p(X)` is `d`-separable if there are a dense set of bounded
functions `g e` and pairs of points `p (s (e, i))` and `q (e, i)` such that the points `p a` form
a discrete set, the points `q (e, i)` are distinct, and those with `s (e, i) = a` form a discrete
set which does not meet some neighbourhood of `p a`. -/
theorem isDSeparable_of_marks {ι S : Type} {g : ι → CpSpace X} (hg : DenseRange g)
    (hb : ∀ e, ∃ n : ℕ, ∀ x, |(g e).val x| ≤ n) {p : S → X} {U : S → Set X}
    (hU : ∀ a, IsOpen (U a)) (hpU : ∀ a, p a ∈ U a) (hUp : ∀ a b, p b ∈ U a → b = a)
    {D : S → Set X} (hD : ∀ a, IsDiscrete (D a)) (hUD : ∀ a, Disjoint (U a) (D a))
    {s : ι × ℕ → S} (hs : ∀ e, Injective fun i ↦ s (e, i)) {q : ι × ℕ → X} (hq : Injective q)
    (hqD : ∀ c, q c ∈ D (s c)) : QagtPartQ2.IsDSeparable (CpSpace X) := by
  have hp : Injective p := fun a b h ↦ (hUp a b (h ▸ hpU a)).symm
  choose V hV hVD using fun c ↦
    isDiscrete_iff_forall_mem_exists_isOpen.mp (hD (s c)) (q c) (hqD c)
  have hqV (c) : q c ∈ V c := (hVD c ▸ mem_singleton (q c) : q c ∈ V c ∩ D (s c)).1
  choose n hn using hb
  have key (e : ι) : ∃ (φ : ℕ → ℕ) (P Q : ℕ → Set X), Injective φ ∧
      (∀ i, IsOpen (P i) ∧ IsOpen (Q i) ∧ Disjoint (P i) (Q i)) ∧
      (∀ i, p (s (e, φ i)) ∈ P i ∧ q (e, φ i) ∈ Q i) ∧
      (∀ i, P i ⊆ U (s (e, φ i)) ∧ Q i ⊆ V (e, φ i)) ∧
      Pairwise (Disjoint on P) ∧ Pairwise (Disjoint on Q) := by
    obtain ⟨φ, Q, hφ, hQ, hqQ, hQd⟩ := exists_expansion (x := fun i ↦ q (e, i))
      fun i j h ↦ congrArg Prod.snd (hq h)
    obtain ⟨ψ, P, hψ, hP, hpP, hPd⟩ := exists_expansion (x := fun i ↦ p (s (e, φ i)))
      ((hp.comp (hs e)).comp hφ)
    have hne (i) : p (s (e, φ (ψ i))) ≠ q (e, φ (ψ i)) := fun h ↦
      disjoint_left.mp (hUD _) (hpU _) (h ▸ hqD _)
    choose A B hA hB hpA hqB hAB using fun i ↦ t2_separation (hne i)
    refine ⟨φ ∘ ψ, fun i ↦ P i ∩ U (s (e, φ (ψ i))) ∩ A i, fun i ↦ Q (ψ i) ∩ V (e, φ (ψ i)) ∩ B i,
      hφ.comp hψ, fun i ↦ ⟨((hP i).inter (hU _)).inter (hA i), ((hQ _).inter (hV _)).inter (hB i),
        (hAB i).mono inter_subset_right inter_subset_right⟩,
      fun i ↦ ⟨⟨⟨hpP i, hpU _⟩, hpA i⟩, ⟨⟨hqQ _, hqV _⟩, hqB i⟩⟩,
      fun i ↦ ⟨fun _ h ↦ h.1.2, fun _ h ↦ h.1.2⟩, fun i j hij ↦ (hPd hij).mono ?_ ?_,
      fun i j hij ↦ (hQd (hψ.ne hij)).mono ?_ ?_⟩
    all_goals exact fun _ h ↦ h.1.1
  choose φ P Q hφ hPQ hpq hsub hPd hQd using key
  choose M hMp hMq hMge hMg using fun e i ↦ exists_marked (g e) (hn e) (hPQ e i).1 (hPQ e i).2.1
    (hPQ e i).2.2 (hpq e i).1 (hpq e i).2
  refine ⟨fun k ↦ {m | ∃ e i, n e = k ∧ M e i = m}, fun k ↦ ?_, ?_⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨e, i, rfl, rfl⟩
    refine ⟨{f | f.val (p (s (e, φ e i))) < -(n e + 1)} ∩ {f | n e + 1 < f.val (q (e, φ e i))},
      (isOpen_lt (RetractionSystem.continuous_eval _) continuous_const).inter
        (isOpen_lt continuous_const (RetractionSystem.continuous_eval _)), ?_⟩
    refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨⟨hMp e i, hMq e i⟩, e, i, rfl, rfl⟩)
    rintro _ ⟨⟨h1, h2⟩, e', i', hk, rfl⟩
    have h1 : (M e' i').val (p (s (e, φ e i))) < -(n e + 1) := h1
    have h2 : n e + 1 < (M e' i').val (q (e, φ e i)) := h2
    have hc : (e', φ e' i') = (e, φ e i) := by
      by_cases ha : s (e, φ e i) = s (e', φ e' i')
      · by_contra hne
        have hqd : q (e, φ e i) ∈ D (s (e', φ e' i')) := ha ▸ hqD _
        have h3 : q (e, φ e i) ∉ P e' i' := fun h ↦
          disjoint_left.mp (hUD _) ((hsub e' i').1 h) hqd
        have h4 : q (e, φ e i) ∉ Q e' i' := fun h ↦ by
          have h5 : q (e, φ e i) ∈ V (e', φ e' i') ∩ D (s (e', φ e' i')) :=
            ⟨(hsub e' i').2 h, hqd⟩
          rw [hVD] at h5
          exact hne (hq h5).symm
        rw [hMg e' i' _ h3 h4] at h2
        have h5 := (abs_le.mp (hn e' (q (e, φ e i)))).2
        rw [hk] at h5
        linarith
      · have h3 : p (s (e, φ e i)) ∉ P e' i' := fun h ↦ ha (hUp _ _ ((hsub e' i').1 h))
        have h4 := hMge e' i' _ h3
        rw [hk] at h4
        linarith
    obtain ⟨rfl, h5⟩ := Prod.ext_iff.mp hc
    rw [hφ e' h5]
    rfl
  · rw [dense_iff_inter_open]
    intro O hO hne
    obtain ⟨e, he⟩ := hg.exists_mem_open hO hne
    obtain ⟨F, ε, hε, hF⟩ := RetractionSystem.exists_basic (g e) hO he
    have hfin (R : ℕ → Set X) (hR : Pairwise (Disjoint on R)) :
        (⋃ x ∈ F, {i | x ∈ R i}).Finite := by
      refine F.finite_toSet.biUnion fun x _ ↦ Set.Subsingleton.finite fun i hi j hj ↦ ?_
      exact hR.eq (not_disjoint_iff.mpr ⟨x, hi, hj⟩)
    obtain ⟨i, hi⟩ := ((hfin _ (hPd e)).union (hfin _ (hQd e))).exists_notMem
    simp only [mem_union, mem_iUnion, not_or, not_exists, mem_ofPred_eq] at hi
    refine ⟨M e i, hF _ fun x hx ↦ ?_, mem_iUnion.mpr ⟨n e, e, i, rfl, rfl⟩⟩
    rw [hMg e i x (hi.1 x hx) (hi.2 x hx), sub_self, abs_zero]
    exact hε

end TopologyByExample.OpenProblems.Resolved.SpreadDSeparable
