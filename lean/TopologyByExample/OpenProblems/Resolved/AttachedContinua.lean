/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LabelTower
import Mathlib.Tactic

/-!
# Attaching a sequence of continua

Let `X` be a hereditarily unicoherent continuum in a metric space `E`, and let `φ n` be maps of
hereditarily unicoherent continua `W n` to `E` whose images approach `X`, such that `φ n (z n)` is
a point of `X`. We construct a hereditarily unicoherent continuum which consists of `X` and copies
of the `W n`, where `W n` is attached to `X` at the point `z n` only, and where the copies of `W n`
approach `X` in the same way as the images of the maps `φ n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.AttachedContinua

open Labels

/-- A hereditarily unicoherent continuum `X` in a space `E` with maps of continua to `E`. -/
structure Data where
  /-- The continuum. -/
  X : Type
  /-- The space around it. -/
  E : Type
  /-- The attached continua. -/
  W : ℕ → Type
  [metX : MetricSpace X]
  [metE : MetricSpace E]
  [metW : ∀ n, MetricSpace (W n)]
  [compX : CompactSpace X]
  [compW : ∀ n, CompactSpace (W n)]
  [connX : ConnectedSpace X]
  [connW : ∀ n, ConnectedSpace (W n)]
  uniX : Unicoherent X
  uniW : ∀ n, Unicoherent (W n)
  /-- The inclusion. -/
  e : X → E
  he : Continuous e
  hi : Injective e
  /-- The maps of the attached continua. -/
  φ : ∀ n, C(W n, E)
  /-- The base points. -/
  z : ∀ n, W n
  /-- The points at which the continua are attached. -/
  x : ℕ → X
  hz : ∀ n, φ n (z n) = e (x n)
  lim : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ w, ∃ x, dist (φ n w) (e x) < ε

attribute [instance] Data.metX Data.metE Data.metW Data.compX Data.compW Data.connX Data.connW

namespace Data

variable (D : Data)

/-- The copy of `X`. -/
def i (x : D.X) : D.E × ∀ n, D.W n := (D.e x, D.z)

/-- The copy of `W n`. -/
noncomputable def j (n : ℕ) (w : D.W n) : D.E × ∀ n, D.W n :=
  (D.φ n w, by classical exact update D.z n w)

/-- The union of the copies. -/
noncomputable def S : Set (D.E × ∀ n, D.W n) := range D.i ∪ ⋃ n, range (D.j n)

theorem continuous_i : Continuous D.i := D.he.prodMk continuous_const

theorem injective_i : Injective D.i := fun _ _ h ↦ D.hi (congrArg Prod.fst h)

theorem continuous_j (n : ℕ) : Continuous (D.j n) :=
  (D.φ n).continuous.prodMk (continuous_const.update n continuous_id)

theorem j_same (n : ℕ) (w : D.W n) : (D.j n w).2 n = w := update_self _ _ _

theorem j_ne {n m : ℕ} (h : m ≠ n) (w : D.W n) : (D.j n w).2 m = D.z m := update_of_ne h _ _

theorem injective_j (n : ℕ) : Injective (D.j n) := fun v w h ↦ by
  rw [← D.j_same n v, h, D.j_same]

theorem j_z (n : ℕ) : D.j n (D.z n) = D.i (D.x n) :=
  Prod.ext (D.hz n) (update_eq_self _ _)

/-- A point of `W n` with trivial coordinate is the base point. -/
theorem eq_of_coord {n : ℕ} {y : D.E × ∀ n, D.W n} (hy : y ∈ range (D.j n))
    (h : y.2 n = D.z n) : y = D.i (D.x n) := by
  obtain ⟨w, rfl⟩ := hy
  rw [j_same] at h
  rw [h, j_z]

/-- A point with nontrivial coordinate is a point of `W n`. -/
theorem mem_of_coord {n : ℕ} {y : D.E × ∀ n, D.W n} (hy : y ∈ D.S) (h : y.2 n ≠ D.z n) :
    y ∈ range (D.j n) := by
  rcases hy with ⟨x, rfl⟩ | hy
  · exact (h rfl).elim
  · obtain ⟨m, w, rfl⟩ := mem_iUnion.1 hy
    by_cases hm : n = m
    · subst hm
      exact mem_range_self _
    · exact (h (D.j_ne hm w)).elim

/-- The copies approach `X`. -/
theorem eventually_subset {O : Set (D.E × ∀ n, D.W n)} (hO : IsOpen O) (h : range D.i ⊆ O) :
    ∀ᶠ n in atTop, range (D.j n) ⊆ O := by
  obtain ⟨u, v, hu, hv, hxu, hzv, huv⟩ := generalized_tube_lemma (isCompact_range D.he)
    (isCompact_singleton (x := D.z)) hO (by
      rintro ⟨a, b⟩ ⟨⟨x, rfl⟩, rfl⟩
      exact h ⟨x, rfl⟩)
  obtain ⟨ε, hε, hεu⟩ := (isCompact_range D.he).exists_thickening_subset_open hu hxu
  obtain ⟨I, u', h1, h2⟩ := isOpen_pi_iff.1 hv D.z (hzv rfl)
  filter_upwards [D.lim ε hε, eventually_gt_atTop (I.sup id)] with n hn hnI
  rintro _ ⟨w, rfl⟩
  refine huv ⟨hεu ?_, h2 fun m hm ↦ ?_⟩
  · obtain ⟨x, hx⟩ := hn w
    exact Metric.mem_thickening_iff.2 ⟨_, mem_range_self x, hx⟩
  · rw [D.j_ne (fun h ↦ absurd (Finset.le_sup (f := id) hm) (by rw [h]; exact not_le.2 hnI)) w]
    exact (h1 m hm).2

theorem isCompact_S : IsCompact D.S := by
  refine isCompact_of_finite_subcover fun {ι} U hU hS ↦ ?_
  obtain ⟨t, ht⟩ := (isCompact_range D.continuous_i).elim_finite_subcover U hU
    (subset_union_left.trans hS)
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (D.eventually_subset (isOpen_biUnion fun i (_ : i ∈ t) ↦ hU i) ht)
  obtain ⟨t', ht'⟩ := ((finite_lt_nat N).isCompact_biUnion fun n _ ↦
    isCompact_range (D.continuous_j n)).elim_finite_subcover U hU
      (iUnion₂_subset fun n _ ↦ (subset_iUnion _ n).trans (subset_union_right.trans hS))
  classical
  refine ⟨t ∪ t', ?_⟩
  rw [Finset.set_biUnion_union]
  refine union_subset (ht.trans subset_union_left) (iUnion_subset fun n ↦ ?_)
  rcases lt_or_ge n N with h | h
  · exact ((subset_biUnion_of_mem (u := fun n ↦ range (D.j n)) h).trans ht').trans
      subset_union_right
  · exact (hN n h).trans subset_union_left

theorem isConnected_S : IsConnected D.S := by
  refine ⟨(range_nonempty D.i).mono subset_union_left, ?_⟩
  obtain ⟨x₀⟩ : Nonempty D.X := inferInstance
  refine isPreconnected_of_forall (D.i x₀) fun y hy ↦ ?_
  have h : ∀ n, range (D.j n) ⊆ ⋃ n, range (D.j n) := subset_iUnion _
  rcases hy with hy | hy
  · exact ⟨range D.i, subset_union_left, mem_range_self _, hy, isPreconnected_range D.continuous_i⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hy
    exact ⟨range D.i ∪ range (D.j n), union_subset_union_right _ (h n),
      .inl (mem_range_self _), .inr hn, (isPreconnected_range D.continuous_i).union
        (D.i (D.x n)) (mem_range_self _) ⟨D.z n, D.j_z n⟩ (isPreconnected_range (D.continuous_j n))⟩

variable {D} {K K' : Set (D.E × ∀ n, D.W n)}

/-- A connected set which meets `W n` and is not contained in it contains the base point. -/
theorem base_mem (hKS : K ⊆ D.S) (hK : IsPreconnected K) {n : ℕ}
    (h : (K ∩ range (D.j n)).Nonempty) (h' : ¬ K ⊆ range (D.j n)) : D.i (D.x n) ∈ K := by
  by_contra hcon
  obtain ⟨y, hyK, hyn⟩ := h
  obtain ⟨y', hyK', hyn'⟩ := not_subset.1 h'
  have h1 : ∀ y ∈ K, y ∈ range (D.j n) → y.2 n ≠ D.z n := fun y hy hyn h ↦
    hcon (D.eq_of_coord hyn h ▸ hy)
  have h2 : Continuous fun y : D.E × ∀ n, D.W n ↦ y.2 n := by fun_prop
  obtain ⟨a, haK, ha, ha'⟩ := hK {y | y.2 n ≠ D.z n} (range (D.j n))ᶜ
    (isOpen_ne_fun h2 continuous_const)
    (isCompact_range (D.continuous_j n)).isClosed.isOpen_compl (fun a ha ↦ by
      by_cases h : a ∈ range (D.j n)
      exacts [.inl (h1 a ha h), .inr h]) ⟨y, hyK, h1 y hyK hyn⟩ ⟨y', hyK', hyn'⟩
  exact ha' (D.mem_of_coord (hKS haK) ha)

/-- The part of a connected set in `W n` is connected. -/
theorem inter_range_j (hKS : K ⊆ D.S) (hK : IsPreconnected K) (n : ℕ) :
    IsPreconnected (K ∩ range (D.j n)) := by
  by_cases h' : K ⊆ range (D.j n)
  · rwa [inter_eq_left.2 h']
  rcases (K ∩ range (D.j n)).eq_empty_or_nonempty with h | h
  · rw [h]
    exact isPreconnected_empty
  have hb := base_mem hKS hK h h'
  have h1 : K ∩ range (D.j n) = D.j n '' ((fun y ↦ y.2 n) '' K) := by
    ext y
    constructor
    · rintro ⟨hy, w, rfl⟩
      exact ⟨w, ⟨_, hy, D.j_same n w⟩, rfl⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      refine ⟨?_, mem_range_self _⟩
      by_cases h2 : y.2 n = D.z n
      · beta_reduce
        rwa [h2, D.j_z]
      · obtain ⟨w, rfl⟩ := D.mem_of_coord (hKS hy) h2
        beta_reduce
        rwa [D.j_same]
  rw [h1]
  exact (hK.image _ (by fun_prop)).image _ (D.continuous_j n).continuousOn

/-- The part of a continuum in `X` is connected. -/
theorem inter_range_i (hKS : K ⊆ D.S) (hKc : IsCompact K) (hK : IsPreconnected K) :
    IsPreconnected (K ∩ range D.i) := by
  have hiR := (isCompact_range D.continuous_i).isClosed
  rw [isPreconnected_closed_iff]
  intro t t' ht ht' hcov ⟨a, ⟨haK, hai⟩, hat⟩ ⟨b, ⟨hbK, hbi⟩, hbt⟩
  by_contra hcon
  have hdis : ∀ y ∈ K, y ∈ range D.i → y ∈ t → y ∈ t' → False := fun y h1 h2 h3 h4 ↦
    hcon ⟨y, ⟨h1, h2⟩, h3, h4⟩
  obtain ⟨U, U', hU, hU', hPU, hPU', hUU⟩ := normal_separation
    ((hKc.isClosed.inter hiR).inter ht) ((hKc.isClosed.inter hiR).inter ht')
    (disjoint_left.2 fun y h1 h2 ↦ hdis y h1.1.1 h1.1.2 h1.2 h2.2)
  have hbase : ∀ n, (K ∩ range (D.j n)).Nonempty → D.i (D.x n) ∈ K := fun n hn ↦ by
    refine base_mem hKS hK hn fun hsub ↦ ?_
    have h1 : ∀ y ∈ K, y ∈ range D.i → y = D.i (D.x n) := fun y hy ⟨x, hx⟩ ↦
      D.eq_of_coord (hsub hy) (by rw [← hx]; rfl)
    have h2 := h1 a haK hai
    have h3 := h1 b hbK hbi
    rw [h2, ← h3] at hat
    exact hdis b hbK hbi hat hbt
  obtain ⟨N, hN⟩ := eventually_atTop.1 (D.eventually_subset
    ((hU.union hU').union hKc.isClosed.isOpen_compl) fun y hy ↦ by
      by_cases hyK : y ∈ K
      · rcases hcov ⟨hyK, hy⟩ with h | h
        exacts [.inl (.inl (hPU ⟨⟨hyK, hy⟩, h⟩)), .inl (.inr (hPU' ⟨⟨hyK, hy⟩, h⟩))]
      · exact .inr hyK)
  -- the part of the space near `X`
  let C : Set (D.E × ∀ n, D.W n) := {y | ∀ n < N, y.2 n = D.z n}
  have hC : IsClosed C := by
    have : C = ⋂ (n : ℕ) (_ : n < N), {y | y.2 n = D.z n} := by
      ext
      simp [C]
    rw [this]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_eq (by fun_prop) continuous_const
  have hKC : ∀ y ∈ K, y ∈ C → y ∈ U ∨ y ∈ U' := fun y hy hyC ↦ by
    rcases hKS hy with h | h
    · rcases hcov ⟨hy, h⟩ with h' | h'
      exacts [.inl (hPU ⟨⟨hy, h⟩, h'⟩), .inr (hPU' ⟨⟨hy, h⟩, h'⟩)]
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      rcases lt_or_ge n N with h1 | h1
      · have h2 := D.eq_of_coord hn (hyC n h1)
        have h3 : y ∈ range D.i := ⟨_, h2.symm⟩
        rcases hcov ⟨hy, h3⟩ with h' | h'
        exacts [.inl (hPU ⟨⟨hy, h3⟩, h'⟩), .inr (hPU' ⟨⟨hy, h3⟩, h'⟩)]
      · exact (hN n h1 hn).resolve_right fun h ↦ h hy
  let A : Set (D.E × ∀ n, D.W n) → Set (D.E × ∀ n, D.W n) → Set (D.E × ∀ n, D.W n) := fun t V ↦
    (C ∩ Vᶜ) ∪ ⋃ n ∈ {n | n < N ∧ D.i (D.x n) ∈ t}, range (D.j n)
  have hA : ∀ t V, IsOpen V → IsClosed (A t V) := fun t V hV ↦
    (hC.inter hV.isClosed_compl).union (((finite_lt_nat N).subset
      (fun n hn ↦ hn.1 : {n | n < N ∧ D.i (D.x n) ∈ t} ⊆ {n | n < N})).isClosed_biUnion
        fun n _ ↦ (isCompact_range (D.continuous_j n)).isClosed)
  have hiC : range D.i ⊆ C := by
    rintro _ ⟨x, rfl⟩ n -
    rfl
  obtain ⟨y, hyK, hy, hy'⟩ := isPreconnected_closed_iff.1 hK (A t U') (A t' U) (hA t U' hU')
    (hA t' U hU) (fun y hy ↦ by
      by_cases hyC : y ∈ C
      · rcases hKC y hy hyC with h | h
        · exact .inl (.inl ⟨hyC, disjoint_left.1 hUU h⟩)
        · exact .inr (.inl ⟨hyC, disjoint_right.1 hUU h⟩)
      · obtain ⟨n, hn, hyn⟩ : ∃ n < N, y.2 n ≠ D.z n := by simpa [C] using hyC
        have h1 := D.mem_of_coord (hKS hy) hyn
        rcases hcov ⟨hbase n ⟨y, hy, h1⟩, mem_range_self _⟩ with h | h
        · exact .inl (.inr (mem_iUnion₂.2 ⟨n, ⟨hn, h⟩, h1⟩))
        · exact .inr (.inr (mem_iUnion₂.2 ⟨n, ⟨hn, h⟩, h1⟩)))
    ⟨a, haK, .inl ⟨hiC hai, disjoint_left.1 hUU (hPU ⟨⟨haK, hai⟩, hat⟩)⟩⟩
    ⟨b, hbK, .inl ⟨hiC hbi, disjoint_right.1 hUU (hPU' ⟨⟨hbK, hbi⟩, hbt⟩)⟩⟩
  have hb : ∀ n, y ∈ range (D.j n) → D.i (D.x n) ∈ K := fun n hn ↦ hbase n ⟨y, hyK, hn⟩
  rcases hy with ⟨hyC, hyU'⟩ | hy <;> rcases hy' with ⟨hyC', hyU⟩ | hy'
  · exact (hKC y hyK hyC).elim hyU hyU'
  · obtain ⟨n, ⟨hn, hnt⟩, hyn⟩ := mem_iUnion₂.1 hy'
    rw [D.eq_of_coord hyn (hyC n hn)] at hyU'
    exact hyU' (hPU' ⟨⟨hb n hyn, mem_range_self _⟩, hnt⟩)
  · obtain ⟨n, ⟨hn, hnt⟩, hyn⟩ := mem_iUnion₂.1 hy
    rw [D.eq_of_coord hyn (hyC' n hn)] at hyU
    exact hyU (hPU ⟨⟨hb n hyn, mem_range_self _⟩, hnt⟩)
  · obtain ⟨n, ⟨hn, hnt⟩, hyn⟩ := mem_iUnion₂.1 hy
    obtain ⟨m, ⟨hm, hmt⟩, hym⟩ := mem_iUnion₂.1 hy'
    by_cases hnm : n = m
    · subst hnm
      exact hdis _ (hb n hyn) (mem_range_self _) hnt hmt
    · have h1 := D.eq_of_coord hyn (by obtain ⟨w, rfl⟩ := hym; exact D.j_ne hnm w)
      have h2 := D.eq_of_coord hym (by obtain ⟨w, rfl⟩ := hyn; exact D.j_ne (Ne.symm hnm) w)
      rw [← h1] at hnt
      rw [← h2] at hmt
      exact hdis y hyK ⟨_, h1.symm⟩ hnt hmt

theorem preconnected_inter {Z : Type*} [TopologicalSpace Z] [CompactSpace Z] (hZ : Unicoherent Z)
    {f : Z → D.E × ∀ n, D.W n} (hf : Continuous f) (hi : Injective f) (hK : IsClosed K)
    (hK' : IsClosed K') (h : IsPreconnected (K ∩ range f)) (h' : IsPreconnected (K' ∩ range f)) :
    IsPreconnected (K ∩ K' ∩ range f) := by
  have hI := (hf.isClosedEmbedding hi).isInducing
  have h1 : ∀ T : Set (D.E × ∀ n, D.W n), f '' (f ⁻¹' T) = T ∩ range f := fun T ↦
    image_preimage_eq_inter_range
  rw [← h1, preimage_inter, hI.isPreconnected_image]
  refine hZ _ _ (hK.preimage hf).isCompact ?_ (hK'.preimage hf).isCompact ?_
  · rwa [← hI.isPreconnected_image, h1]
  · rwa [← hI.isPreconnected_image, h1]

theorem unicoherent_S : Unicoherent D.S := by
  have key : ∀ K K' : Set (D.E × ∀ n, D.W n), K ⊆ D.S → K' ⊆ D.S → IsCompact K →
      IsPreconnected K → IsCompact K' → IsPreconnected K' → IsPreconnected (K ∩ K') := by
    intro K K' hKS hKS' hKc hK hKc' hK'
    have hj : ∀ n, IsPreconnected (K ∩ K' ∩ range (D.j n)) := fun n ↦
      preconnected_inter (D.uniW n) (D.continuous_j n) (D.injective_j n) hKc.isClosed
        hKc'.isClosed (inter_range_j hKS hK n) (inter_range_j hKS' hK' n)
    by_cases h1 : ∃ n, K ⊆ range (D.j n) ∨ K' ⊆ range (D.j n)
    · obtain ⟨n, h1⟩ := h1
      have h2 : K ∩ K' ⊆ range (D.j n) := h1.elim (inter_subset_left.trans ·)
        (inter_subset_right.trans ·)
      have h3 := hj n
      rwa [inter_eq_left.2 h2] at h3
    push Not at h1
    have hi : IsPreconnected (K ∩ K' ∩ range D.i) :=
      preconnected_inter D.uniX D.continuous_i D.injective_i hKc.isClosed
        hKc'.isClosed (inter_range_i hKS hKc hK) (inter_range_i hKS' hKc' hK')
    have hb : ∀ n, ∀ y ∈ K ∩ K', y ∈ range (D.j n) → D.i (D.x n) ∈ K ∩ K' := fun n y hy hyn ↦
      ⟨base_mem hKS hK ⟨y, hy.1, hyn⟩ (h1 n).1, base_mem hKS' hK' ⟨y, hy.2, hyn⟩ (h1 n).2⟩
    rcases (K ∩ K').eq_empty_or_nonempty with h2 | ⟨y₀, hy₀⟩
    · rw [h2]
      exact isPreconnected_empty
    obtain ⟨a, ha, haR⟩ : ∃ a ∈ K ∩ K', a ∈ range D.i := by
      rcases hKS hy₀.1 with h | h
      · exact ⟨y₀, hy₀, h⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h
        exact ⟨_, hb n y₀ hy₀ hn, mem_range_self _⟩
    refine isPreconnected_of_forall a fun y hy ↦ ?_
    rcases hKS hy.1 with h | h
    · exact ⟨_, inter_subset_left, ⟨ha, haR⟩, ⟨hy, h⟩, hi⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact ⟨_, union_subset inter_subset_left inter_subset_left, .inl ⟨ha, haR⟩, .inr ⟨hy, hn⟩,
        hi.union (D.i (D.x n)) ⟨hb n y hy hn, mem_range_self _⟩
          ⟨hb n y hy hn, D.z n, D.j_z n⟩ (hj n)⟩
  intro E F hE hEc hF hFc
  have hI : IsInducing (Subtype.val : D.S → _) := IsInducing.subtypeVal
  rw [← hI.isPreconnected_image, image_inter Subtype.val_injective]
  exact key _ _ (Subtype.coe_image_subset _ _) (Subtype.coe_image_subset _ _)
    (hE.image continuous_subtypeVal) (hEc.image _ continuous_subtypeVal.continuousOn)
    (hF.image continuous_subtypeVal) (hFc.image _ continuous_subtypeVal.continuousOn)

end Data

/-- The continua `W n` can be attached to `X` such that the result is hereditarily unicoherent. If
`r` is a retraction to `X`, then the restrictions of `r` to the `W n` are close to the maps
`φ n`. -/
public theorem exists_attached {X E : Type} {W : ℕ → Type} [MetricSpace X] [MetricSpace E]
    [∀ n, MetricSpace (W n)] [CompactSpace X] [∀ n, CompactSpace (W n)] [ConnectedSpace X]
    [∀ n, ConnectedSpace (W n)] (uX : Unicoherent X) (uW : ∀ n, Unicoherent (W n)) {e : X → E}
    (he : Continuous e) (hi : Injective e) (φ : ∀ n, C(W n, E))
    (hz : ∀ n, ∃ z x, φ n z = e x)
    (lim : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ w, ∃ x, dist (φ n w) (e x) < ε) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : ConnectedSpace Y)
      (_ : MetrizableSpace Y) (i : X → Y), Unicoherent Y ∧ IsEmbedding i ∧
      ∀ r : Y → X, Continuous r → (∀ x, r (i x) = x) → ∃ ψ : ∀ n, C(W n, X),
        ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ w, dist (φ n w) (e (ψ n w)) < ε := by
  choose z x hz using hz
  let D : Data := { X, E, W, uniX := uX, uniW := uW, e, he, hi, φ, z, x, hz, lim }
  let i : X → D.S := fun x ↦ ⟨D.i x, .inl (mem_range_self x)⟩
  have hic : Continuous i := D.continuous_i.subtype_mk _
  refine ⟨D.S, inferInstance, isCompact_iff_compactSpace.1 D.isCompact_S,
    isConnected_iff_connectedSpace.1 D.isConnected_S, inferInstance, i, Data.unicoherent_S,
    (hic.isClosedEmbedding fun x y h ↦ D.injective_i (congrArg Subtype.val h)).isEmbedding,
    fun r hr hri ↦ ?_⟩
  let j : ∀ n, C(W n, D.S) := fun n ↦
    ⟨fun w ↦ ⟨D.j n w, .inr (mem_iUnion.2 ⟨n, mem_range_self w⟩)⟩, (D.continuous_j n).subtype_mk _⟩
  refine ⟨fun n ↦ (⟨r, hr⟩ : C(D.S, X)).comp (j n), fun ε hε ↦ ?_⟩
  have h1 : IsOpen {y : D.S | dist y.val.1 (e (r y)) < ε} :=
    isOpen_lt (by fun_prop) continuous_const
  obtain ⟨O, hO, hO'⟩ := isOpen_induced_iff.1 h1
  have h2 : ∀ y : D.S, y.val ∈ O ↔ dist y.val.1 (e (r y)) < ε := fun y ↦
    Set.ext_iff.1 hO' y
  filter_upwards [D.eventually_subset hO (by
    rintro _ ⟨x, rfl⟩
    refine (h2 (i x)).2 ?_
    rw [hri]
    change dist (e x) (e x) < ε
    rwa [dist_self])] with n hn w
  exact (h2 (j n w)).1 (hn (mem_range_self w))

end TopologyByExample.OpenProblems.Resolved.AttachedContinua
