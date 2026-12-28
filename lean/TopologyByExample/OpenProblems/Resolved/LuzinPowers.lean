/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Luzin sets and countable dense subsets of a power of size `ℵ₁`

Let `L` be a Luzin subset of the Baire space. A maximal subset `S` of `L` such that every finite
partial assignment of values to elements of `S` is realized at infinitely many integers is
uncountable. Read as an array with a row `n ↦ (f n)` for every integer `n`, a subset of `S` of size
`ℵ₁` gives, in every separable space `X` with at least two points, a countable dense subset of
`X^ω₁`. If `X` is Hausdorff, this dense set contains no convergent sequence of distinct
points. Since other countable dense sets do contain such sequences, `X^ω₁` is not countable dense
homogeneous.

Stronger results on countable dense homogeneity of uncountable powers are in the papers of Steprāns
and Zhou, Hrušák and Zamora Avilés, and Medini and Steprāns.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LuzinPowers

open SetTheory

/-- Every finite partial assignment of values to elements of `S` is realized infinitely often. -/
def Realizing (S : Set (ℕ → ℕ)) : Prop :=
  ∀ P : Finset ((ℕ → ℕ) × ℕ), (∀ t ∈ P, t.1 ∈ S) → (∀ t ∈ P, ∀ s ∈ P, t.1 = s.1 → t = s) →
    ∀ m : ℕ, ∃ n, m < n ∧ ∀ t ∈ P, t.1 n = t.2

theorem isMeagre_compl_of_forall {U : ℕ → Set (ℕ → ℕ)} (ho : ∀ i, IsOpen (U i))
    (hd : ∀ i, Dense (U i)) : IsMeagre (⋂ i, U i)ᶜ := by
  rw [IsMeagre, compl_compl]
  exact residual_of_dense_Gδ (IsGδ.iInter_of_isOpen ho) (dense_iInter_of_isOpen ho hd)

/-- The functions taking a prescribed value at some element of a prescribed infinite set. -/
theorem isOpen_dense_hit {A : ℕ → Prop} (hA : ∀ m, ∃ n, m < n ∧ A n) (q m : ℕ) :
    IsOpen {f : ℕ → ℕ | ∃ n, m < n ∧ A n ∧ f n = q} ∧
      Dense {f : ℕ → ℕ | ∃ n, m < n ∧ A n ∧ f n = q} := by
  constructor
  · have : {f : ℕ → ℕ | ∃ n, m < n ∧ A n ∧ f n = q} =
        ⋃ n ∈ {n | m < n ∧ A n}, (fun f : ℕ → ℕ ↦ f n) ⁻¹' {q} := by
      ext f
      simp [and_assoc]
    rw [this]
    exact isOpen_biUnion fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)
  · intro f
    choose u hu using hA
    refine mem_closure_of_tendsto (f := fun k : ℕ ↦ Function.update f (u (max m k)) q)
      (b := atTop) ?_ (Eventually.of_forall fun k ↦
        ⟨u (max m k), (le_max_left _ _).trans_lt (hu _).1, (hu _).2, Function.update_self ..⟩)
    refine tendsto_pi_nhds.2 fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop i] with k hk
    refine (Function.update_of_ne ?_ _ _).symm
    exact ((hk.trans (le_max_right m k)).trans_lt (hu _).1).ne

/-- A Luzin set contains an uncountable set realizing all finite partial assignments. -/
theorem exists_realizing {L : Set (ℕ → ℕ)} (hL : IsLuzinSet L) :
    ∃ S ⊆ L, ¬ S.Countable ∧ Realizing S := by
  classical
  obtain ⟨S, ⟨hSL, hS⟩, hmax⟩ := zorn_subset {S : Set (ℕ → ℕ) | S ⊆ L ∧ Realizing S} (by
    intro c hc hch
    refine ⟨⋃₀ c, ⟨sUnion_subset fun S hS ↦ (hc hS).1, fun P hP hf m ↦ ?_⟩,
      fun S hS ↦ subset_sUnion_of_mem hS⟩
    rcases c.eq_empty_or_nonempty with rfl | hne
    · refine ⟨m + 1, lt_add_one m, fun t ht ↦ ?_⟩
      obtain ⟨S, hS, -⟩ := hP t ht
      exact hS.elim
    · have hfin : ((P.image Prod.fst : Finset (ℕ → ℕ)) : Set (ℕ → ℕ)) ⊆ ⋃₀ c := by
        intro f hf
        obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hf)
        exact hP t ht
      obtain ⟨S, hS, hPS⟩ := DirectedOn.exists_mem_subset_of_finset_subset_biUnion
        (f := id) hne hch.directedOn (by rwa [sUnion_eq_biUnion] at hfin)
      exact (hc hS).2 P (fun t ht ↦ hPS (Finset.mem_coe.2 (Finset.mem_image_of_mem _ ht))) hf m)
  refine ⟨S, hSL, fun hc ↦ ?_, hS⟩
  -- the admissible finite assignments on `S`
  let I : Set (Finset ((ℕ → ℕ) × ℕ)) :=
    {P | (∀ t ∈ P, t.1 ∈ S) ∧ ∀ t ∈ P, ∀ s ∈ P, t.1 = s.1 → t = s}
  have hI : I.Countable := by
    refine ((countable_ofPred_finite_subset (hc.prod (countable_univ (α := ℕ)))).preimage_of_injOn
      (f := fun P : Finset ((ℕ → ℕ) × ℕ) ↦ (P : Set ((ℕ → ℕ) × ℕ)))
      Finset.coe_injective.injOn).mono fun P hP ↦ ?_
    exact ⟨P.finite_toSet, fun t ht ↦ ⟨hP.1 t ht, mem_univ _⟩⟩
  have : Countable I := hI.to_subtype
  have hIne : (∅ : Finset ((ℕ → ℕ) × ℕ)) ∈ I := ⟨by simp, by simp⟩
  have : Nonempty (I × ℕ × ℕ) := ⟨(⟨∅, hIne⟩, 0, 0)⟩
  obtain ⟨c, hcs⟩ := exists_surjective_nat (I × ℕ × ℕ)
  let U : ℕ → Set (ℕ → ℕ) := fun i ↦
    {f | ∃ n, (c i).2.2 < n ∧ (∀ t ∈ (c i).1.val, t.1 n = t.2) ∧ f n = (c i).2.1}
  have hU i := isOpen_dense_hit (A := fun n ↦ ∀ t ∈ (c i).1.val, t.1 n = t.2)
    (hS _ (c i).1.property.1 (c i).1.property.2) (c i).2.1 (c i).2.2
  have hM := isMeagre_compl_of_forall (U := U) (fun i ↦ (hU i).1) fun i ↦ (hU i).2
  obtain ⟨f, hfL, hf⟩ : ∃ f ∈ L, f ∉ S ∪ (L ∩ (⋂ i, U i)ᶜ) := by
    by_contra h
    push Not at h
    exact hL.1 ((hc.union (hL.2 _ hM)).mono h)
  rw [mem_union, not_or] at hf
  have hfU : ∀ i, f ∈ U i := by
    by_contra h
    exact hf.2 ⟨hfL, fun h' ↦ h (mem_iInter.1 h')⟩
  have hins : Realizing (insert f S) := by
    intro P hP hfun m
    let P' := P.filter fun t ↦ t.1 ≠ f
    have hP' : P' ∈ I := by
      refine ⟨fun t ht ↦ ?_, fun t ht s hs ↦ ?_⟩
      · exact (hP t (Finset.mem_filter.1 ht).1).resolve_left (Finset.mem_filter.1 ht).2
      · exact hfun t (Finset.mem_filter.1 ht).1 s (Finset.mem_filter.1 hs).1
    obtain ⟨q, hq⟩ : ∃ q, ∀ t ∈ P, t.1 = f → t.2 = q := by
      by_cases h : ∃ t ∈ P, t.1 = f
      · obtain ⟨s, hs, hsf⟩ := h
        exact ⟨s.2, fun t ht htf ↦ by rw [hfun t ht s hs (htf.trans hsf.symm)]⟩
      · push Not at h
        exact ⟨0, fun t ht htf ↦ (h t ht htf).elim⟩
    obtain ⟨i, hi⟩ := hcs (⟨P', hP'⟩, q, m)
    obtain ⟨n, hn, hn', hfn⟩ := hfU i
    rw [hi] at hn hn' hfn
    refine ⟨n, hn, fun t ht ↦ ?_⟩
    by_cases htf : t.1 = f
    · rw [htf, hq t ht htf]
      exact hfn
    · exact hn' t (Finset.mem_filter.2 ⟨ht, htf⟩)
  exact hf.1 (hmax ⟨insert_subset hfL hSL, hins⟩ (subset_insert _ _) (mem_insert _ _))

/-- If there is a Luzin set, then no Hausdorff separable space with at least two points has a
countable dense homogeneous power with a suitable exponent of size `ℵ₁`. -/
theorem exists_exponent (h : ExistsLuzinSet) : ∃ ι : Type, #ι = ℵ₁ ∧
    ∀ (X : Type) [TopologicalSpace X] [T2Space X] [SeparableSpace X] [Nontrivial X],
      ¬ IsCountablyDenseHomogeneous (ι → X) := by
  classical
  obtain ⟨L, hL⟩ := h
  obtain ⟨S, hSL, hSc, hS⟩ := exists_realizing hL
  obtain ⟨S', hS'S, hS'⟩ : ∃ S' ⊆ S, #S' = ℵ₁ := le_mk_iff_exists_subset.1 (by
    rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hSc)
  have hS'c : ¬ S'.Countable := by
    rw [← le_aleph0_iff_set_countable, hS', not_le]
    exact aleph0_lt_aleph_one
  refine ⟨S', hS', fun X _ _ _ _ hX ↦ ?_⟩
  let q := denseSeq X
  have hq : DenseRange q := denseRange_denseSeq X
  let d : ℕ → (S' → X) := fun n f ↦ q (f.val n)
  have hd : DenseRange d := by
    rw [DenseRange, dense_iff_inter_open]
    intro U hU ⟨x, hx⟩
    obtain ⟨F, V, hV, hVU⟩ := isOpen_pi_iff.1 hU x hx
    have hr : ∀ f : S', ∃ k, f ∈ F → q k ∈ V f := fun f ↦ by
      by_cases hf : f ∈ F
      · obtain ⟨k, hk⟩ := hq.exists_mem_open (hV f hf).1 ⟨_, (hV f hf).2⟩
        exact ⟨k, fun _ ↦ hk⟩
      · exact ⟨0, fun h ↦ (hf h).elim⟩
    choose k hk using hr
    obtain ⟨n, -, hn⟩ := hS (F.image fun f ↦ (f.val, k f)) (fun t ht ↦ by
        obtain ⟨f, -, rfl⟩ := Finset.mem_image.1 ht
        exact hS'S f.property) (fun t ht s hs hts ↦ by
        obtain ⟨f, -, rfl⟩ := Finset.mem_image.1 ht
        obtain ⟨g, -, rfl⟩ := Finset.mem_image.1 hs
        obtain rfl : f = g := Subtype.ext hts
        rfl) 0
    refine ⟨d n, hVU fun f hf ↦ ?_, n, rfl⟩
    change q (f.val n) ∈ V f
    rw [show f.val n = k f from hn _ (Finset.mem_image_of_mem _ hf)]
    exact hk f hf
  -- no sequence of distinct points of the dense set converges
  have hno : ∀ (u : ℕ → (S' → X)) (y : S' → X), Function.Injective u → (∀ k, u k ∈ range d) →
      ¬ Tendsto u atTop (𝓝 y) := by
    intro u y hu hud hy
    choose n hn using hud
    have hni : Function.Injective n := fun i j hij ↦ hu (by rw [← hn i, ← hn j, hij])
    obtain ⟨a, b, hab⟩ : ∃ a b, q a ≠ q b := by
      by_contra hall
      push Not at hall
      obtain ⟨x, y, hxy⟩ := exists_pair_ne X
      have hcl : ∀ z : X, z = q 0 := fun z ↦
        closure_minimal (range_subset_iff.2 fun k ↦ hall k 0) isClosed_singleton (hq z)
      exact hxy ((hcl x).trans (hcl y).symm)
    have hA (N : ℕ) : ∀ m, ∃ j, m < j ∧ ∃ k, N ≤ k ∧ n k = j := by
      intro m
      have hf : {k | n k ≤ m}.Finite := (finite_Iic m).preimage hni.injOn
      obtain ⟨k, hk⟩ := (hf.union (finite_Iio N)).infinite_compl.nonempty
      rw [mem_compl_iff, mem_union, not_or] at hk
      exact ⟨n k, not_le.1 hk.1, k, not_lt.1 hk.2, rfl⟩
    let U : ℕ → Set (ℕ → ℕ) := fun N ↦ {f | ∃ j, 0 < j ∧ (∃ k, N ≤ k ∧ n k = j) ∧ f j = a} ∩
      {f | ∃ j, 0 < j ∧ (∃ k, N ≤ k ∧ n k = j) ∧ f j = b}
    have hU N := isOpen_dense_hit (hA N) a 0
    have hU' N := isOpen_dense_hit (hA N) b 0
    have hM := isMeagre_compl_of_forall (U := U) (fun N ↦ (hU N).1.inter (hU' N).1)
      fun N ↦ (hU N).2.inter_of_isOpen_left (hU' N).2 (hU N).1
    obtain ⟨f, hf, hfU⟩ : ∃ f ∈ S', f ∉ L ∩ (⋂ i, U i)ᶜ := by
      by_contra hall
      push Not at hall
      exact hS'c ((hL.2 _ hM).mono hall)
    have hfU' : ∀ N, f ∈ U N := by
      by_contra h
      exact hfU ⟨hSL (hS'S hf), fun h' ↦ h (mem_iInter.1 h')⟩
    have hlim : Tendsto (fun k ↦ q (f (n k))) atTop (𝓝 (y ⟨f, hf⟩)) := by
      have := (tendsto_pi_nhds.1 hy) ⟨f, hf⟩
      refine this.congr fun k ↦ ?_
      rw [← hn k]
    have hval (c : ℕ) (hc : ∀ N, ∃ k, N ≤ k ∧ f (n k) = c) : q c = y ⟨f, hf⟩ := by
      have hfr : ∃ᶠ k in atTop, q (f (n k)) = q c := frequently_atTop.2 fun N ↦ by
        obtain ⟨k, hk, hkc⟩ := hc N
        exact ⟨k, hk, by rw [hkc]⟩
      by_contra hne
      exact hfr (hlim.eventually_ne (Ne.symm hne))
    refine hab ((hval a fun N ↦ ?_).trans (hval b fun N ↦ ?_).symm)
    · obtain ⟨_, -, ⟨k, hk, rfl⟩, h⟩ := (hfU' N).1
      exact ⟨k, hk, h⟩
    · obtain ⟨_, -, ⟨k, hk, rfl⟩, h⟩ := (hfU' N).2
      exact ⟨k, hk, h⟩
  -- another countable dense set with a convergent sequence
  have : Infinite S' := by
    rw [infinite_coe_iff]
    exact fun h ↦ hS'c h.countable
  obtain ⟨p, r, hpr⟩ := exists_pair_ne X
  let e : ℕ ↪ S' := Infinite.natEmbedding S'
  let x : ℕ → (S' → X) := fun k ↦ Function.update (fun _ ↦ p) (e k) r
  have hx : Function.Injective x := by
    intro i j hij
    by_contra hne
    have h1 : x i (e i) = r := Function.update_self ..
    have h2 : x j (e i) = p := Function.update_of_ne (e.injective.ne hne) _ _
    rw [hij, h2] at h1
    exact hpr h1
  have hxl : Tendsto x atTop (𝓝 fun _ ↦ p) := by
    refine tendsto_pi_nhds.2 fun f ↦ tendsto_const_nhds.congr' ?_
    have : ∀ᶠ k in atTop, e k ≠ f := by
      by_cases hf : ∃ k, e k = f
      · obtain ⟨k, rfl⟩ := hf
        filter_upwards [eventually_gt_atTop k] with j hj
        exact e.injective.ne hj.ne'
      · push Not at hf
        exact Eventually.of_forall hf
    filter_upwards [this] with k hk
    change p = Function.update (fun _ ↦ p) (e k) r f
    rw [Function.update_of_ne hk.symm]
  obtain ⟨φ, hφ⟩ := hX.2 (range d ∪ range x) (range d)
    ((countable_range d).union (countable_range x)) (hd.mono subset_union_left)
    (countable_range d) hd
  refine hno (φ ∘ x) (φ fun _ ↦ p) (φ.injective.comp hx) (fun k ↦ ?_)
    ((φ.continuous.tendsto _).comp hxl)
  rw [← hφ]
  exact mem_image_of_mem _ (Or.inr (mem_range_self k))

end TopologyByExample.OpenProblems.Resolved.LuzinPowers
