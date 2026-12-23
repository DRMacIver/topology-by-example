/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Trees of closed sets in compact spaces without convergent sequences

Let `X` be an infinite compact space with no injective convergent sequence. No separation axiom
is assumed. Every infinite set has an infinite subset whose closure misses a prescribed point.
Hence a decreasing sequence of infinite closed sets has infinite intersection, and every infinite
closed set contains two disjoint infinite closed sets. Splitting along a well-order whose proper
initial segments are countable gives a binary tree of closed sets, so `X` has at least `2 ^ ℵ₁`
points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.ClosedTree

universe u

variable {X : Type u} [TopologicalSpace X]

/-- An infinite set has an infinite subset whose closure misses a given point. -/
public theorem thin (h : ¬ HasNontrivialConvergentSequence X) (x : X) {S : Set X}
    (hs : S.Infinite) : ∃ T ⊆ S, T.Infinite ∧ x ∉ closure T := by
  have := hs.to_subtype
  let g : ℕ ↪ S := Infinite.natEmbedding S
  have hg : Function.Injective fun n ↦ (g n).val := Subtype.val_injective.comp g.injective
  have hn : ¬ Tendsto (fun n ↦ (g n).val) atTop (𝓝 x) := fun ht ↦ h ⟨⟨_, x, hg, ht⟩⟩
  rw [tendsto_nhds] at hn
  push Not at hn
  obtain ⟨U, ho, hx, hu⟩ := hn
  refine ⟨S \ U, sdiff_subset, ?_, fun hc ↦ ?_⟩
  · have hi : {n | (g n).val ∉ U}.Infinite := by
      rw [← Nat.frequently_atTop_iff_infinite]
      exact fun he ↦ hu (he.mono fun _ ↦ not_not.mp)
    refine (hi.image hg.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨(g n).prop, hn⟩
  · exact closure_minimal (fun y (hy : y ∈ S \ U) ↦ hy.2) ho.isClosed_compl hc hx

/-- An infinite set has an infinite subset whose closure misses a given finite set. -/
public theorem thin_finite (h : ¬ HasNontrivialConvergentSequence X) {M S : Set X}
    (hm : M.Finite) (hs : S.Infinite) : ∃ T ⊆ S, T.Infinite ∧ Disjoint (closure T) M := by
  induction M, hm using Set.Finite.induction_on with
  | empty => exact ⟨S, subset_rfl, hs, disjoint_empty _⟩
  | @insert a M _ _ ih =>
    obtain ⟨T, ht, hi, hd⟩ := ih
    obtain ⟨R, hr, hri, ha⟩ := thin h a hi
    exact ⟨R, hr.trans ht, hri,
      disjoint_insert_right.mpr ⟨ha, hd.mono_left (closure_mono hr)⟩⟩

/-- A decreasing sequence of infinite closed sets has infinite intersection. -/
public theorem infinite_iInter [CompactSpace X] (h : ¬ HasNontrivialConvergentSequence X)
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hi : ∀ n, (F n).Infinite) (hm : Antitone F) :
    (⋂ n, F n).Infinite := by
  intro hf
  obtain ⟨f, hf₁, hf₂⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × X ↦ p.2 ∈ F p.1) (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2) (by
      intro s _
      classical
      obtain ⟨y, hy, hn⟩ := (hi (s.sup Prod.fst + 1)).exists_notMem_finset (s.image Prod.snd)
      refine ⟨(s.sup Prod.fst + 1, y), hy, fun p hp ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), ?_⟩⟩
      rintro rfl
      exact hn (Finset.mem_image_of_mem _ hp))
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n hmn ↦ (hf₂ m n hmn).1
  have hinj : Function.Injective fun n ↦ (f n).2 := by
    intro m n he
    rcases lt_trichotomy m n with hl | hl | hl
    · exact ((hf₂ m n hl).2 he).elim
    · exact hl
    · exact ((hf₂ n m hl).2 he.symm).elim
  obtain ⟨T, ht, hti, hd⟩ := thin_finite h hf (infinite_range_of_injective hinj)
  have hne (n : ℕ) : (closure T ∩ F n).Nonempty := by
    obtain ⟨_, hy, hny⟩ := hti.exists_notMem_finite
      ((finite_lt_nat n).image fun k ↦ (f k).2)
    obtain ⟨k, rfl⟩ := ht hy
    refine ⟨_, subset_closure hy, hm ?_ (hf₁ k)⟩
    exact (not_lt.mp fun hk ↦ hny ⟨k, hk, rfl⟩).trans (hmono.id_le k)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun n ↦ closure T ∩ F n)
    (directed_of_isDirected_le fun _ _ hmn ↦ inter_subset_inter_right _ (hm hmn)) hne
    (fun n ↦ (isClosed_closure.inter (hc n)).isCompact) fun n ↦ isClosed_closure.inter (hc n)
  rw [mem_iInter] at hy
  exact disjoint_left.mp hd (hy 0).1 (mem_iInter.mpr fun n ↦ (hy n).2)

/-- An infinite closed set contains two disjoint infinite closed sets. -/
public theorem split [CompactSpace X] (h : ¬ HasNontrivialConvergentSequence X) {F : Set X}
    (hc : IsClosed F) (hi : F.Infinite) :
    ∃ G ⊆ F, IsClosed G ∧ G.Infinite ∧ ∃ H ⊆ F, IsClosed H ∧ H.Infinite ∧ Disjoint G H := by
  by_contra hn
  let P (G : Set X) : Prop := G ⊆ F ∧ IsClosed G ∧ G.Infinite
  -- Otherwise the infinite closed subsets are closed under binary intersection.
  have meet {G H : Set X} (hg : P G) (hh : P H) : P (G ∩ H) := by
    refine ⟨inter_subset_left.trans hg.1, hg.2.1.inter hh.2.1, fun hf ↦ ?_⟩
    obtain ⟨T, ht, hti, hd⟩ := thin_finite h hf hg.2.2
    have hs : closure T ⊆ G := closure_minimal ht hg.2.1
    refine hn ⟨closure T, hs.trans hg.1, isClosed_closure, hti.mono subset_closure,
      H, hh.1, hh.2.1, hh.2.2, disjoint_left.mpr fun x hx hy ↦ ?_⟩
    exact disjoint_left.mp hd hx ⟨hs hx, hy⟩
  have : Nonempty {G // P G} := ⟨⟨F, subset_rfl, hc, hi⟩⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun G : {G // P G} ↦ G.val)
    (fun G H ↦ ⟨⟨_, meet G.prop H.prop⟩, inter_subset_left, inter_subset_right⟩)
    (fun G ↦ G.prop.2.2.nonempty) (fun G ↦ G.prop.2.1.isCompact) fun G ↦ G.prop.2.1
  obtain ⟨T, ht, hti, hxt⟩ := thin h x hi
  exact hxt (mem_iInter.mp hx
    ⟨closure T, closure_minimal ht hc, isClosed_closure, hti.mono subset_closure⟩)

/-- Splitting along a well-order with countable proper initial segments. -/
public theorem two_pow_le {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (hcount : ∀ i : ι, (Iio i).Countable) [CompactSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : 2 ^ lift.{u} #ι ≤ #X := by
  classical
  let P (F : Set X) : Prop := IsClosed F ∧ F.Infinite
  have fork (F : Set X) : ∃ b : Bool → Set X, P F →
      (∀ e, b e ⊆ F ∧ P (b e)) ∧ Disjoint (b false) (b true) := by
    by_cases hf : P F
    · obtain ⟨G, hg, hgc, hgi, H, hh, hhc, hhi, hd⟩ := split h hf.1 hf.2
      exact ⟨fun e ↦ if e then H else G,
        fun _ ↦ ⟨Bool.rec ⟨hg, hgc, hgi⟩ ⟨hh, hhc, hhi⟩, hd⟩⟩
    · exact ⟨fun _ ↦ F, fun hp ↦ (hf hp).elim⟩
  choose b hb using fork
  let t (v : ι → Bool) : ι → Set X :=
    wellFounded_lt.fix fun i r ↦ b (⋂ j, ⋂ hj : j < i, r j hj) (v i)
  let below (v : ι → Bool) (i : ι) : Set X := ⋂ j, ⋂ _ : j < i, t v j
  have ht (v : ι → Bool) (i : ι) : t v i = b (below v i) (v i) := wellFounded_lt.fix_eq _ i
  have sub (v : ι → Bool) {j i : ι} (hj : j < i) : below v i ⊆ t v j :=
    iInter₂_subset (s := fun j (_ : j < i) ↦ t v j) j hj
  have good (v : ι → Bool) (i : ι) : P (below v i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hp (j : ι) (hj : j < i) : P (t v j) := by
        rw [ht]
        exact (((hb _ (ih j hj)).1 _).2)
      have hm {j k : ι} (hk : k < i) (hjk : j ≤ k) : t v k ⊆ t v j := by
        rcases hjk.eq_or_lt with rfl | hl
        · exact subset_rfl
        · rw [ht v k]
          exact ((hb _ (ih k hk)).1 _).1.trans (sub v hl)
      refine ⟨isClosed_iInter fun j ↦ isClosed_iInter fun hj ↦ (hp j hj).1, ?_⟩
      rcases (Iio i).eq_empty_or_nonempty with he | hne
      · have : below v i = Set.univ := by
          refine eq_univ_of_forall fun x ↦ mem_iInter₂.mpr fun j hj ↦ ?_
          exact ((he ▸ hj : j ∈ (∅ : Set ι))).elim
        rw [this]
        exact infinite_univ
      obtain ⟨e, he⟩ := (hcount i).exists_eq_range hne
      have hei (n : ℕ) : e n < i := by
        change e n ∈ Iio i
        rw [he]
        exact mem_range_self n
      let m : ℕ → ι := fun n ↦ (Finset.range (n + 1)).sup' ⟨0, by simp⟩ e
      have hmi (n : ℕ) : m n < i := (Finset.sup'_lt_iff _).mpr fun k _ ↦ hei k
      have hmm : Monotone m := fun a c hac ↦
        Finset.sup'_mono _ (Finset.range_mono (Nat.succ_le_succ hac)) _
      refine (infinite_iInter h (fun n ↦ (hp _ (hmi n)).1) (fun n ↦ (hp _ (hmi n)).2)
        fun a c hac ↦ hm (hmi c) (hmm hac)).mono fun x hx ↦ mem_iInter₂.mpr fun j hj ↦ ?_
      obtain ⟨n, rfl⟩ : j ∈ range e := he ▸ hj
      exact hm (hmi n) (Finset.le_sup' e (Finset.self_mem_range_succ n)) (mem_iInter.mp hx n)
  have node (v : ι → Bool) (i : ι) : t v i ⊆ below v i ∧ P (t v i) := by
    rw [ht]
    exact (hb _ (good v i)).1 _
  have branch (v : ι → Bool) : ∃ x, ∀ i, x ∈ t v i := by
    rcases isEmpty_or_nonempty ι with _ | _
    · exact ⟨Classical.arbitrary X, fun i ↦ isEmptyElim i⟩
    have hm : Antitone (t v) := by
      intro j k hjk
      rcases hjk.eq_or_lt with rfl | hl
      · exact subset_rfl
      · exact (node v k).1.trans (sub v hl)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed (t v)
      (directed_of_isDirected_le fun _ _ hjk ↦ hm hjk) (fun i ↦ (node v i).2.2.nonempty)
      (fun i ↦ (node v i).2.1.isCompact) fun i ↦ (node v i).2.1
    exact ⟨x, mem_iInter.mp hx⟩
  choose f hf using branch
  have hinj : Function.Injective f := by
    intro v w he
    funext i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hteq (j : ι) (hj : j < i) : t v j = t w j := by
        induction j using WellFoundedLT.induction with
        | ind j ihj =>
          rw [ht, ht, ih j hj]
          congr 1
          exact iInter₂_congr fun k hk ↦ ihj k hk (hk.trans hj)
      have hbe : below v i = below w i := iInter₂_congr hteq
      have hv := hf v i
      have hw := hf w i
      rw [ht] at hv hw
      rw [he, hbe] at hv
      have hd := disjoint_left.mp (hb _ (good w i)).2
      cases h₁ : v i <;> cases h₂ : w i
      · rfl
      · rw [h₁] at hv
        rw [h₂] at hw
        exact (hd hv hw).elim
      · rw [h₁] at hv
        rw [h₂] at hw
        exact (hd hw hv).elim
      · rfl
  simpa using lift_mk_le_lift_mk_of_injective hinj

/-- An infinite compact space with no injective convergent sequence has at least `2 ^ ℵ₁`
points. -/
public theorem two_pow_aleph_one_le [CompactSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : 2 ^ ℵ₁ ≤ #X := by
  have := two_pow_le (X := X) (ι := (ℵ₁ : Cardinal.{0}).ord.ToType) (fun i ↦ by
    rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
    have hi := mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    rwa [mk_ord_toType] at hi) h
  simpa using this

/-- If the cardinality of a space is less than `2 ^ ℵ₁` and it has no injective convergent
sequence, all its compact subsets are finite. -/
public theorem finite_of_isCompact (hs : #X < 2 ^ ℵ₁)
    (h : ¬ HasNontrivialConvergentSequence X) {K : Set X} (hk : IsCompact K) : K.Finite := by
  by_contra hi
  have : Infinite K := infinite_coe_iff.mpr hi
  have := isCompact_iff_compactSpace.mp hk
  refine hs.not_ge ((two_pow_aleph_one_le (X := K) ?_).trans (mk_set_le K))
  rintro ⟨⟨f, x, hf, ht⟩⟩
  exact h ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto x).comp ht⟩⟩

assert_standard_axioms thin
assert_standard_axioms infinite_iInter
assert_standard_axioms split
assert_standard_axioms two_pow_le
assert_standard_axioms two_pow_aleph_one_le
assert_standard_axioms finite_of_isCompact

end TopologyByExample.ClosedTree
