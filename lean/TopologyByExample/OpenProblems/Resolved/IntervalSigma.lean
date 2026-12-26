/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.UnitInterval

/-!
# Products with the unit interval and strong `Σ*`-spaces

If `X` is a Hausdorff space such that `X × [0, 1]` is a strong `Σ*`-space, then `X` is a strong
`Σ`-space. This answers Question 10 of Chapter 68 (S. Lin) of *Open Problems in Topology II*.

Let `P n` be hereditarily closure-preserving families of closed sets whose union is a
`(mod k)`-network of `X × [0, 1]`. For each point `x` and each `n` there are only finitely many `t`
such that `P n` is not locally finite at `(x, t)`, because otherwise a convergent sequence of such
`t` would give a closed set that is not closed. So every interval `J'` contains a rational interval
`J` such that `P n` is locally finite at all points of `{x} × J`. The open cover of `X` obtained in
this way has a countable closed refinement. Repeating this for all `n`, with decreasing intervals,
and projecting the traces of the members of `P n` on the products with the intervals, we obtain a
`σ`-locally finite `(mod k)`-network of `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IntervalSigma

open Opit2Ch57To70

local notation "I" => unitInterval

variable {X : Type} [TopologicalSpace X]

/-! ### Hereditarily closure-preserving families -/

private theorem isClosed_of_hcp {S : Type} [TopologicalSpace S] {P : Set (Set S)}
    (hP : IsHereditarilyClosurePreserving P) (H : Set S → Set S) (hH : ∀ A ∈ P, H A ⊆ A)
    (hc : ∀ A ∈ P, IsClosed (H A)) : IsClosed (⋃ A ∈ P, H A) := by
  have h := hP (fun A ↦ H A.val) (fun A ↦ hH A.val A.property) univ
  have h1 : (⋃ A ∈ P, H A) = ⋃ A ∈ (univ : Set P), H A.val := by
    ext x
    simp
  rw [h1, ← closure_eq_iff_isClosed, h]
  exact iUnion₂_congr fun A _ ↦ (hc A.val A.property).closure_eq

/-- The family is locally finite at the point. -/
private def LF {S : Type} [TopologicalSpace S] (P : Set (Set S)) (s : S) : Prop :=
  ∃ O, IsOpen O ∧ s ∈ O ∧ {A ∈ P | (A ∩ O).Nonempty}.Finite

private theorem lf_of_finite {S : Type} [TopologicalSpace S] {P : Set (Set S)}
    (hP : IsHereditarilyClosurePreserving P) (hc : ∀ A ∈ P, IsClosed A) {s : S}
    (hs : {A ∈ P | s ∈ A}.Finite) : LF P s := by
  classical
  let H (A : Set S) : Set S := if s ∈ A then ∅ else A
  have h := isClosed_of_hcp hP H
    (fun A _ ↦ by
      by_cases h : s ∈ A
      · simp [H, h]
      · simp [H, h])
    (fun A hA ↦ by
      by_cases h : s ∈ A
      · simp [H, h]
      · simpa [H, h] using hc A hA)
  refine ⟨_, h.isOpen_compl, fun hmem ↦ ?_, hs.subset ?_⟩
  · obtain ⟨A, -, hA⟩ := mem_iUnion₂.mp hmem
    by_cases h : s ∈ A
    · simp [H, h] at hA
    · simp [H, h] at hA
  · rintro A ⟨hA, z, hz, hzO⟩
    refine ⟨hA, by_contra fun h ↦ hzO (mem_iUnion₂.mpr ⟨A, hA, ?_⟩)⟩
    simpa [H, h] using hz

/-- For a point `x` the family is locally finite at all but finitely many points of `{x} × I`. -/
private theorem finite_bad [T2Space X] {P : Set (Set (X × I))}
    (hP : IsHereditarilyClosurePreserving P) (hc : ∀ A ∈ P, IsClosed A) (x : X) :
    {t : I | ¬ LF P (x, t)}.Finite := by
  by_contra hinf
  obtain ⟨t, -, ht⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf isCompact_univ
    (subset_univ _)
  rw [accPt_iff_clusterPt, inf_principal, ← mem_closure_iff_clusterPt] at ht
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp ht
  have hbad (i : ℕ) : {A ∈ P | (x, u i) ∈ A}.Infinite := fun h ↦ (hu i).2 (lf_of_finite hP hc h)
  -- distinct members of the family containing points of the sequence
  obtain ⟨f, hf, hfr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Set (X × I) ↦ p.2 ∈ P ∧ (x, u p.1) ∈ p.2) (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2)
    fun s _ ↦ by
      classical
      obtain ⟨A, hA, hAs⟩ := (hbad (s.sup Prod.fst + 1)).exists_notMem_finset (s.image Prod.snd)
      refine ⟨(s.sup Prod.fst + 1, A), hA, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun h ↦ hAs ?_⟩⟩
      exact Finset.mem_image.mpr ⟨p, hp, h⟩
  have hinj (m n : ℕ) (h : (f m).2 = (f n).2) : m = n := by
    rcases lt_trichotomy m n with hl | hl | hl
    · exact absurd h (hfr m n hl).2
    · exact hl
    · exact absurd h.symm (hfr n m hl).2
  let H (A : Set (X × I)) : Set (X × I) := {s | ∃ n, A = (f n).2 ∧ s = (x, u (f n).1)}
  have hcl := isClosed_of_hcp hP H
    (by
      rintro A - _ ⟨n, rfl, rfl⟩
      exact (hf n).2)
    (by
      intro A _
      refine Set.Subsingleton.isClosed ?_
      rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩
      rw [hinj m n (hm.symm.trans hn)])
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hfr m n h).1
  have h1 : Tendsto (fun n ↦ (x, u (f n).1)) atTop (𝓝 (x, t)) :=
    tendsto_const_nhds.prodMk_nhds (hlim.comp hmono.tendsto_atTop)
  have h2 := hcl.mem_of_tendsto h1 (Eventually.of_forall fun n ↦
    mem_iUnion₂.mpr ⟨(f n).2, (hf n).1, n, rfl, rfl⟩)
  obtain ⟨A, -, n, -, h⟩ := mem_iUnion₂.mp h2
  exact (hu (f n).1).1 (congrArg Prod.snd h).symm

/-! ### Rational intervals -/

/-- The nondegenerate rational subintervals of the unit interval. -/
private abbrev R : Type := {p : ℚ × ℚ // 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1}

/-- The interval with the given end points. -/
private def ivl (r : R) : Set I := {t | (r.val.1 : ℝ) ≤ t ∧ (t : ℝ) ≤ r.val.2}

private theorem isClosed_ivl (r : R) : IsClosed (ivl r) :=
  (isClosed_le continuous_const continuous_subtypeVal).inter
    (isClosed_le continuous_subtypeVal continuous_const)

private theorem nonempty_ivl (r : R) : (ivl r).Nonempty := by
  obtain ⟨⟨a, b⟩, h0, h1, h2⟩ := r
  refine ⟨⟨a, by exact_mod_cast h0, by exact_mod_cast h1.le.trans h2⟩, le_rfl, ?_⟩
  exact (Rat.cast_le (K := ℝ)).mpr h1.le

private theorem exists_ivl (r : R) {D : Set I} (hD : D.Finite) :
    ∃ r', ivl r' ⊆ ivl r ∧ ∀ t ∈ ivl r', t ∉ D := by
  obtain ⟨⟨a, b⟩, h0, h1, h2⟩ := r
  have hD' : ((↑) '' D : Set ℝ).Finite := hD.image _
  have hlt : (a : ℝ) < b := by exact_mod_cast h1
  obtain ⟨c, hc, hcD⟩ := ((Ioo_infinite hlt).sdiff hD').nonempty
  have hopen : IsOpen (Ioo (a : ℝ) b \ (↑) '' D) := isOpen_Ioo.sdiff hD'.isClosed
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen c ⟨hc, hcD⟩
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show c - ε < c by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show c < c + ε by linarith)
  have hmem (t : ℝ) (h1 : (p : ℝ) ≤ t) (h2 : t ≤ q) : t ∈ Ioo (a : ℝ) b \ (↑) '' D := by
    refine hball ?_
    rw [Metric.mem_ball, Real.dist_eq]
    exact abs_lt.mpr ⟨by linarith, by linarith⟩
  have hpq : (p : ℝ) < q := hp2.trans hq1
  have hp := (hmem p le_rfl hpq.le).1
  have hq := (hmem q hpq.le le_rfl).1
  refine ⟨⟨(p, q), ?_, by exact_mod_cast hpq, ?_⟩, fun t ht ↦ ?_, fun t ht h ↦ ?_⟩
  · have : (a : ℝ) < p := hp.1
    exact h0.trans (by exact_mod_cast this.le)
  · have : (q : ℝ) < b := hq.2
    exact le_trans (by exact_mod_cast this.le) h2
  · exact ⟨(hmem t ht.1 ht.2).1.1.le, (hmem t ht.1 ht.2).1.2.le⟩
  · exact (hmem t ht.1 ht.2).2 ⟨t, h, rfl⟩

/-- The points `x` such that the family is locally finite at all points of `{x} × J`. -/
private def good (P : Set (Set (X × I))) (r : R) : Set X := {x | ∀ t ∈ ivl r, LF P (x, t)}

private theorem exists_nhds_good {P : Set (Set (X × I))} {r : R} {x : X} (hx : x ∈ good P r) :
    ∃ O, IsOpen O ∧ x ∈ O ∧ O ⊆ good P r ∧ {A ∈ P | (A ∩ O ×ˢ ivl r).Nonempty}.Finite := by
  have h1 : ∃ V : Set (X × I), IsOpen V ∧ {x} ×ˢ ivl r ⊆ V ∧ {A ∈ P | (A ∩ V).Nonempty}.Finite := by
    refine (isClosed_ivl r).isCompact.induction_on (p := fun T ↦ ∃ V : Set (X × I), IsOpen V ∧
      {x} ×ˢ T ⊆ V ∧ {A ∈ P | (A ∩ V).Nonempty}.Finite) ⟨∅, isOpen_empty, by simp, by simp⟩ ?_ ?_ ?_
    · rintro T T' hT ⟨V, hV, h, hfin⟩
      exact ⟨V, hV, (prod_mono Subset.rfl hT).trans h, hfin⟩
    · rintro T T' ⟨V, hV, h, hfin⟩ ⟨V', hV', h', hfin'⟩
      refine ⟨V ∪ V', hV.union hV', ?_, (hfin.union hfin').subset ?_⟩
      · rw [prod_union]
        exact union_subset_union h h'
      · rintro A ⟨hA, z, hz, hzV | hzV⟩
        · exact Or.inl ⟨hA, z, hz, hzV⟩
        · exact Or.inr ⟨hA, z, hz, hzV⟩
    · intro t ht
      obtain ⟨O, hO, hxO, hfin⟩ := hx t ht
      refine ⟨Prod.mk x ⁻¹' O, mem_nhdsWithin_of_mem_nhds
        ((hO.preimage (by fun_prop)).mem_nhds hxO), O, hO, ?_, hfin⟩
      rintro ⟨y, s⟩ ⟨hy, hs⟩
      cases (show y = x from hy)
      exact hs
  obtain ⟨V, hV, hxV, hfin⟩ := h1
  obtain ⟨O, T, hO, -, hxO, hT, hOT⟩ := generalized_tube_lemma isCompact_singleton
    (isClosed_ivl r).isCompact hV hxV
  refine ⟨O, hO, hxO rfl, fun y hy t ht ↦ ⟨V, hV, hOT ⟨hy, hT ht⟩, hfin⟩, hfin.subset ?_⟩
  rintro A ⟨hA, z, hz, hzO, hzr⟩
  exact ⟨hA, z, hz, hOT ⟨hzO, hT hzr⟩⟩

private theorem isOpen_good (P : Set (Set (X × I))) (r : R) : IsOpen (good P r) :=
  isOpen_iff_forall_mem_open.mpr fun _ hx ↦
    let ⟨O, hO, hxO, h, _⟩ := exists_nhds_good hx
    ⟨O, h, hO, hxO⟩

/-! ### Countable open covers -/

/-- A countable open cover has a countable closed refinement. -/
private theorem exists_closed_refinement [T2Space X] {P : ℕ → Set (Set (X × I))}
    (hP : ∀ n, IsHereditarilyClosurePreserving (P n)) (hc : ∀ n, ∀ A ∈ P n, IsClosed A)
    (hk : IsModKNetwork (⋃ n, P n)) (U : ℕ → Set X) (hU : ∀ j, IsOpen (U j))
    (hcov : ⋃ j, U j = univ) :
    ∃ C : ℕ × ℕ × ℕ → Set X, (∀ i, IsClosed (C i)) ∧ (∀ i, ∃ j, C i ⊆ U j) ∧ ⋃ i, C i = univ := by
  obtain ⟨𝒦, h𝒦, hK, hnet⟩ := hk
  let e : X → X × I := fun x ↦ (x, 0)
  have he : Continuous e := by fun_prop
  -- sets with a suitable decomposition
  let G (i : ℕ) (A : Set (X × I)) (D : ℕ → Set X) : Prop :=
    (∀ j, IsClosed (D j) ∧ D j ⊆ U j ∧ D j ⊆ e ⁻¹' A) ∧ e ⁻¹' A ⊆ ⋃ j ∈ Iio i, D j
  have hD (i : ℕ) (A : Set (X × I)) : ∃ D : ℕ → Set X, (∀ j, IsClosed (D j) ∧ D j ⊆ U j ∧
      D j ⊆ e ⁻¹' A) ∧ ((∃ D, G i A D) → e ⁻¹' A ⊆ ⋃ j ∈ Iio i, D j) := by
    by_cases h : ∃ D, G i A D
    · obtain ⟨D, hD⟩ := h
      exact ⟨D, hD.1, fun _ ↦ hD.2⟩
    · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClosed_empty, empty_subset _, empty_subset _⟩,
        fun h' ↦ absurd h' h⟩
  choose D hD1 hD2 using hD
  refine ⟨fun p ↦ ⋃ A ∈ P p.1, D p.2.1 A p.2.2, ?_, ?_, ?_⟩
  · rintro ⟨n, i, j⟩
    have h := isClosed_of_hcp (hP n) (fun A ↦ e '' D i A j)
      (fun A _ ↦ image_subset_iff.mpr (hD1 i A j).2.2)
      (fun A _ ↦ by
        have : e '' D i A j = D i A j ×ˢ {0} := by
          ext ⟨x, t⟩
          constructor
          · rintro ⟨y, hy, h⟩
            cases h
            exact ⟨hy, rfl⟩
          · rintro ⟨hy, ht⟩
            cases (show t = 0 from ht)
            exact ⟨x, hy, rfl⟩
        rw [this]
        exact (hD1 i A j).1.prod isClosed_singleton)
    convert h.preimage he using 1
    ext x
    simp only [mem_iUnion, mem_preimage]
    refine exists₂_congr fun A _ ↦ ⟨fun hx ↦ ⟨x, hx, rfl⟩, ?_⟩
    rintro ⟨y, hy, h⟩
    cases h
    exact hy
  · rintro ⟨n, i, j⟩
    exact ⟨j, iUnion₂_subset fun A _ ↦ (hD1 i A j).2.1⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨K, hKmem, hxK⟩ : ∃ K ∈ 𝒦, e x ∈ K := by
      have : e x ∈ ⋃₀ 𝒦 := h𝒦 ▸ mem_univ _
      exact this
    let N : Set X := e ⁻¹' K
    have hN : IsCompact N := by
      have h1 := ((hK K hKmem).2.inter_right
        ((isClosed_singleton (x := (0 : I))).preimage continuous_snd)).image continuous_fst
      convert h1 using 1
      ext y
      constructor
      · exact fun hy ↦ ⟨(y, 0), ⟨hy, rfl⟩, rfl⟩
      · rintro ⟨⟨y, t⟩, ⟨hy, ht⟩, rfl⟩
        cases (show t = 0 from ht)
        exact hy
    obtain ⟨s, hs⟩ := hN.elim_finite_subcover U hU (hcov ▸ subset_univ N)
    obtain ⟨M, hM, hMU, hNM⟩ := hN.finite_compact_cover s U (fun j _ ↦ hU j) hs
    have hsep (j : ℕ) : ∃ V W : Set X, IsOpen V ∧ IsOpen W ∧ M j ⊆ V ∧ N \ U j ⊆ W ∧
        Disjoint V W :=
      SeparatedNhds.of_isCompact_isCompact (hM j) (hN.diff (hU j))
        (disjoint_left.mpr fun y hy h ↦ h.2 (hMU j hy))
    choose V W hV hW hMV hNW hVW using hsep
    let O : Set X := (⋂ j ∈ s, (U j ∪ W j)) ∩ ⋃ j ∈ s, V j
    have hO : IsOpen O := (isOpen_biInter_finset fun j _ ↦ (hU j).union (hW j)).inter
      (isOpen_biUnion fun j _ ↦ hV j)
    have hNO : N ⊆ O := by
      intro y hy
      refine ⟨mem_iInter₂.mpr fun j _ ↦ ?_, ?_⟩
      · by_cases h : y ∈ U j
        · exact Or.inl h
        · exact Or.inr (hNW j ⟨hy, h⟩)
      · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hNM ▸ hy : y ∈ ⋃ j ∈ s, M j)
        exact mem_iUnion₂.mpr ⟨j, hj, hMV j hyj⟩
    obtain ⟨A, hA, hKA, hAO⟩ := hnet K hKmem (Prod.fst ⁻¹' O ∪ Prod.snd ⁻¹' {0}ᶜ)
      ((hO.preimage continuous_fst).union (isOpen_compl_singleton.preimage continuous_snd))
      (by
        rintro ⟨y, t⟩ hy
        by_cases ht : t = 0
        · subst ht
          exact Or.inl (hNO hy)
        · exact Or.inr ht)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hA
    have hAO' (y : X) (hy : e y ∈ A) : y ∈ O := (hAO hy).resolve_right fun h ↦ h rfl
    let i := s.sup id + 1
    have hG : ∃ D, G i A D := by
      classical
      refine ⟨fun j ↦ if j ∈ s then e ⁻¹' A \ W j else ∅, fun j ↦ ?_, fun y hy ↦ ?_⟩
      · by_cases hj : j ∈ s
        · simp only [hj, ite_true]
          refine ⟨((hc n A hn).preimage he).sdiff (hW j), fun y hy ↦ ?_, sdiff_subset⟩
          exact (mem_iInter₂.mp (hAO' y hy.1).1 j hj).resolve_right hy.2
        · simp only [hj, ite_false]
          exact ⟨isClosed_empty, empty_subset _, empty_subset _⟩
      · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hAO' y hy).2
        refine mem_iUnion₂.mpr ⟨j, Nat.lt_succ_of_le (Finset.le_sup (f := id) hj), ?_⟩
        simp only [hj, ite_true]
        exact ⟨hy, fun h ↦ disjoint_left.mp (hVW j) hyj h⟩
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp (hD2 i A hG (hKA hxK))
    exact mem_iUnion.mpr ⟨(n, i, j), mem_iUnion₂.mpr ⟨A, hn, hj⟩⟩

/-! ### The network -/

private theorem exists_step [T2Space X] {P : ℕ → Set (Set (X × I))}
    (hP : ∀ n, IsHereditarilyClosurePreserving (P n)) (hc : ∀ n, ∀ A ∈ P n, IsClosed A)
    (hk : IsModKNetwork (⋃ n, P n)) (n : ℕ) (r : R) :
    ∃ (C : ℕ → Set X) (r' : ℕ → R), (∀ i, IsClosed (C i) ∧ ivl (r' i) ⊆ ivl r ∧
      C i ⊆ good (P n) (r' i)) ∧ ⋃ i, C i = univ := by
  have : Nonempty {r' : R // ivl r' ⊆ ivl r} := ⟨⟨r, Subset.rfl⟩⟩
  obtain ⟨φ, hφ⟩ := exists_surjective_nat {r' : R // ivl r' ⊆ ivl r}
  obtain ⟨C, hC, hCU, hcov⟩ := exists_closed_refinement hP hc hk
    (fun j ↦ good (P n) (φ j).val) (fun j ↦ isOpen_good _ _) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨r', hr', h⟩ := exists_ivl r (finite_bad (hP n) (hc n) x)
      obtain ⟨j, hj⟩ := hφ ⟨r', hr'⟩
      refine mem_iUnion.mpr ⟨j, fun t ht ↦ ?_⟩
      rw [hj] at ht
      exact not_not.mp (h t ht))
  choose j hj using hCU
  obtain ⟨ψ, hψ⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  refine ⟨fun i ↦ C (ψ i), fun i ↦ (φ (j (ψ i))).val,
    fun i ↦ ⟨hC _, (φ (j (ψ i))).property, hj _⟩, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨p, hp⟩ := mem_iUnion.mp (hcov ▸ mem_univ x : x ∈ ⋃ i, C i)
  obtain ⟨i, rfl⟩ := hψ p
  exact mem_iUnion.mpr ⟨i, hp⟩

/-- The projections of the traces of the members of a family on a set. -/
private def traces (P : Set (Set (X × I))) (L : Set (X × I)) : Set (Set X) :=
  (fun A ↦ Prod.fst '' (A ∩ L)) '' P

private theorem isClosed_traces {P : Set (Set (X × I))} (hc : ∀ A ∈ P, IsClosed A)
    {L : Set (X × I)} (hL : IsClosed L) : ∀ B ∈ traces P L, IsClosed B := by
  rintro _ ⟨A, hA, rfl⟩
  exact isClosedMap_fst_of_compactSpace _ ((hc A hA).inter hL)

private theorem locallyFinite_traces {P : Set (Set (X × I))} {L : Set (X × I)} {C : Set X}
    {r : R} (hC : IsClosed C) (hCr : C ⊆ good P r) (hL : L ⊆ C ×ˢ ivl r) :
    LocallyFinite (fun B : traces P L ↦ B.val) := by
  intro x
  by_cases hx : x ∈ C
  · obtain ⟨O, hO, hxO, -, hfin⟩ := exists_nhds_good (hCr hx)
    refine ⟨O, hO.mem_nhds hxO, ((hfin.image fun A ↦ Prod.fst '' (A ∩ L)).preimage
      Subtype.val_injective.injOn).subset ?_⟩
    rintro ⟨_, A, hA, rfl⟩ ⟨y, ⟨z, hz, rfl⟩, hy⟩
    exact ⟨A, ⟨hA, z, hz.1, hy, (hL hz.2).2⟩, rfl⟩
  · refine ⟨Cᶜ, hC.isOpen_compl.mem_nhds hx, ?_⟩
    refine Set.finite_empty.subset ?_
    rintro ⟨_, A, hA, rfl⟩ ⟨y, ⟨z, hz, rfl⟩, hy⟩
    exact hy (hL hz.2).1

private theorem isStrongSigma [T2Space X] {P : ℕ → Set (Set (X × I))}
    (hP : ∀ n, IsHereditarilyClosurePreserving (P n)) (hc : ∀ n, ∀ A ∈ P n, IsClosed A)
    (hk : IsModKNetwork (⋃ n, P n)) : IsStrongNagamiSigmaSpace X := by
  classical
  choose C r' hC hcov using exists_step hP hc hk
  let L (p : ℕ × R × ℕ) : Set (X × I) := C p.1 p.2.1 p.2.2 ×ˢ ivl (r' p.1 p.2.1 p.2.2)
  have hLc (p : ℕ × R × ℕ) : IsClosed (L p) := (hC _ _ _).1.prod (isClosed_ivl _)
  let Q (q : (ℕ × R × ℕ) × Finset (ℕ × R × ℕ)) : Set (Set X) :=
    traces (P q.1.1) (L q.1 ∩ ⋂ p ∈ q.2, L p)
  have r0 : R := ⟨(0, 1), le_rfl, zero_lt_one, le_rfl⟩
  have : Nonempty ((ℕ × R × ℕ) × Finset (ℕ × R × ℕ)) := ⟨((0, r0, 0), ∅)⟩
  obtain ⟨φ, hφ⟩ := exists_surjective_nat ((ℕ × R × ℕ) × Finset (ℕ × R × ℕ))
  refine ⟨fun n ↦ Q (φ n), fun n ↦ ⟨isClosed_traces (hc _)
    ((hLc _).inter (isClosed_biInter fun p _ ↦ hLc p)),
    locallyFinite_traces (hC _ _ _).1 (hC _ _ _).2.2 inter_subset_left⟩, ?_⟩
  refine ⟨{K | (IsClosed K ∧ IsCompact K) ∧ ∀ U : Set X, IsOpen U → K ⊆ U →
    ∃ A ∈ ⋃ n, Q (φ n), K ⊆ A ∧ A ⊆ U}, ?_, fun K hK ↦ hK.1, fun K hK ↦ hK.2⟩
  refine eq_univ_of_forall fun x ↦ ?_
  have hidx (n : ℕ) (r : R) : ∃ i, x ∈ C n r i :=
    mem_iUnion.mp ((hcov n r).symm ▸ mem_univ x)
  choose i hi using hidx
  let rr : ℕ → R := fun n ↦ Nat.rec r0 (fun n r ↦ r' n r (i n r)) n
  have hrr (n : ℕ) : rr (n + 1) = r' n (rr n) (i n (rr n)) := rfl
  let p (n : ℕ) : ℕ × R × ℕ := (n, rr n, i n (rr n))
  obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ ivl (rr n)) (fun n ↦ (hC _ _ _).2.1) (fun n ↦ nonempty_ivl _)
    (isClosed_ivl _).isCompact (fun n ↦ isClosed_ivl _)
  have hxt (n : ℕ) : (x, t) ∈ L (p n) := ⟨hi _ _, mem_iInter.mp ht (n + 1)⟩
  obtain ⟨𝒦, h𝒦, hK, hnet⟩ := hk
  obtain ⟨K, hKmem, hxK⟩ : ∃ K ∈ 𝒦, (x, t) ∈ K := by
    have : (x, t) ∈ ⋃₀ 𝒦 := h𝒦 ▸ mem_univ _
    exact this
  have hcomp : IsCompact (Prod.fst '' (K ∩ ⋂ n, L (p n))) :=
    ((hK K hKmem).2.inter_right (isClosed_iInter fun n ↦ hLc _)).image continuous_fst
  refine ⟨Prod.fst '' (K ∩ ⋂ n, L (p n)), ⟨⟨hcomp.isClosed, hcomp⟩, fun U hU hKU ↦ ?_⟩,
    (x, t), ⟨hxK, mem_iInter.mpr hxt⟩, rfl⟩
  have hU' : IsOpen (Prod.fst ⁻¹' U : Set (X × I)) := hU.preimage continuous_fst
  obtain ⟨u, hu⟩ := ((hK K hKmem).2.diff hU').elim_finite_subfamily_closed
    (fun n ↦ L (p n)) (fun n ↦ hLc _) (by
      refine disjoint_left.mpr ?_
      rintro z ⟨hz, hzU⟩ hzL
      exact hzU (hKU ⟨z, ⟨hz, hzL⟩, rfl⟩))
  have hM : IsClosed (⋂ n ∈ u, L (p n)) := isClosed_biInter fun n _ ↦ hLc _
  obtain ⟨A, hA, hKA, hAU⟩ := hnet K hKmem (Prod.fst ⁻¹' U ∪ (⋂ n ∈ u, L (p n))ᶜ)
    (hU'.union hM.isOpen_compl) (fun z hz ↦ by
      by_cases hzU : z ∈ Prod.fst ⁻¹' U
      · exact Or.inl hzU
      · exact Or.inr fun h ↦ disjoint_left.mp hu ⟨hz, hzU⟩ h)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  obtain ⟨m, hm⟩ := hφ (p n, u.image p)
  refine ⟨Prod.fst '' (A ∩ (L (p n) ∩ ⋂ q ∈ u.image p, L q)), mem_iUnion.mpr ⟨m, ?_⟩, ?_, ?_⟩
  · rw [hm]
    exact ⟨A, hn, rfl⟩
  · refine image_mono fun z hz ↦ ⟨hKA hz.1, mem_iInter.mp hz.2 n, mem_iInter₂.mpr fun q hq ↦ ?_⟩
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hq
    exact mem_iInter.mp hz.2 k
  · rintro _ ⟨z, ⟨hzA, -, hz⟩, rfl⟩
    refine (hAU hzA).resolve_right fun h ↦ h (mem_iInter₂.mpr fun k hk ↦ ?_)
    exact mem_iInter₂.mp hz (p k) (Finset.mem_image_of_mem p hk)

/-- If the product of a Hausdorff space with the unit interval is a strong `Σ*`-space, then the
space is a strong `Σ`-space (catalogue problem TBE-OP-4318). -/
public theorem op4318 : LinProductIntervalStrongSigmaStarImpliesStrongSigma := by
  intro X _ _ ⟨P, hP, hk⟩
  exact isStrongSigma (fun n ↦ (hP n).2) (fun n ↦ (hP n).1) hk

end TopologyByExample.OpenProblems.Resolved.IntervalSigma
