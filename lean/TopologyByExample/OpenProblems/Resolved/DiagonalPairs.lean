/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.OpenProblems.Resolved.Expansion

/-!
# Pairs of points accumulating at the diagonal

Let `X` be a compact Hausdorff space in which the closures of countable sets are second countable.

* Pairs of points indexed by a countable set are said to converge to the diagonal if every open set
  containing the diagonal contains all but finitely many of them. The countable sets of indices
  along which a given family of pairs converges to the diagonal form a P-ideal.
* If `X` is countably tight and not metrizable, there are pairs `p α`, `α < ω₁`, of distinct
  points such that no family of pairs with uncountably many indices has closure disjoint from
  the diagonal. Hence every uncountable set of indices contains an infinite set along which the
  pairs converge to the diagonal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Resolved.DiagonalPairs

open CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- The pairs `p α` with indices `α ∈ A` converge to the diagonal. -/
def Converges {I : Type} (p : I → X × X) (A : Set I) : Prop :=
  ∀ O : Set (X × X), IsOpen O → diagonal X ⊆ O → {α ∈ A | p α ∉ O}.Finite

/-- A countable base at the diagonal of a closed second countable subspace. -/
theorem exists_base [CompactSpace X] [T2Space X] {K : Set X} (hK : IsClosed K)
    [SecondCountableTopology K] : ∃ W : ℕ → Set (X × X), Antitone W ∧
      (∀ k, IsOpen (W k) ∧ diagonal X ⊆ W k) ∧
      ∀ O, IsOpen O → diagonal X ⊆ O → ∃ k, ∀ q ∈ W k, q.1 ∈ K → q.2 ∈ K → q ∈ O := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK.isCompact
  let := metrizableSpaceMetric K
  let v : K × K → X × X := Prod.map Subtype.val Subtype.val
  have hv : Continuous v := continuous_subtypeVal.prodMap continuous_subtypeVal
  let C (k : ℕ) : Set (K × K) := {q | 1 / ((k : ℝ) + 1) ≤ dist q.1 q.2}
  have hC (k) : IsClosed (C k) := isClosed_le continuous_const continuous_dist
  refine ⟨fun k ↦ (v '' C k)ᶜ, fun a b hab ↦ compl_subset_compl.2 (image_mono fun q hq ↦ ?_),
    fun k ↦ ⟨((hC k).isCompact.image hv).isClosed.isOpen_compl, ?_⟩, fun O hO hd ↦ ?_⟩
  · exact (Nat.one_div_le_one_div hab).trans
      (show 1 / ((a : ℝ) + 1) ≤ dist q.1 q.2 from hq)
  · rintro ⟨a, b⟩ (rfl : a = b) ⟨⟨c, d⟩, hq, h⟩
    have hcd : c = d := Subtype.ext ((Prod.ext_iff.1 h).1.trans (Prod.ext_iff.1 h).2.symm)
    subst hcd
    have : 1 / ((k : ℝ) + 1) ≤ dist c c := hq
    rw [dist_self] at this
    exact this.not_gt Nat.one_div_pos_of_nat
  · have hU : v ⁻¹' O ∈ uniformity K := by
      rw [← nhdsSet_diagonal_eq_uniformity]
      refine (hO.preimage hv).mem_nhdsSet.2 ?_
      rintro ⟨a, b⟩ (rfl : a = b)
      exact hd rfl
    obtain ⟨ε, hε, h⟩ := Metric.mem_uniformity_dist.1 hU
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k, fun q hq h₁ h₂ ↦ ?_⟩
    have hlt : ¬1 / ((k : ℝ) + 1) ≤ dist (⟨q.1, h₁⟩ : K) ⟨q.2, h₂⟩ :=
      fun hle ↦ hq ⟨(⟨q.1, h₁⟩, ⟨q.2, h₂⟩), hle, rfl⟩
    exact h ((not_le.1 hlt).trans hk)

/-- The index sets along which pairs converge to the diagonal are directed modulo finite sets. -/
theorem converges_directed [CompactSpace X] [T2Space X]
    (hmon : ∀ D : Set X, D.Countable → SecondCountableTopology (closure D)) {I : Type}
    (p : I → X × X) (A : ℕ → Set I) (hAc : ∀ n, (A n).Countable) (hA : ∀ n, Converges p (A n)) :
    ∃ B ⊆ ⋃ n, A n, Converges p B ∧ ∀ n, (A n \ B).Finite := by
  let D : Set X := (fun α ↦ (p α).1) '' (⋃ n, A n) ∪ (fun α ↦ (p α).2) '' ⋃ n, A n
  have := hmon D (((countable_iUnion hAc).image _).union ((countable_iUnion hAc).image _))
  obtain ⟨W, hW, hWo, hWb⟩ := exists_base (isClosed_closure (s := D))
  refine ⟨⋃ n, {α ∈ A n | p α ∈ W n}, iUnion_mono fun n ↦ sep_subset _ _, fun O hO hd ↦ ?_,
    fun n ↦ (hA n (W n) (hWo n).1 (hWo n).2).subset fun α hα ↦
      ⟨hα.1, fun h ↦ hα.2 (mem_iUnion.2 ⟨n, hα.1, h⟩)⟩⟩
  obtain ⟨k, hk⟩ := hWb O hO hd
  refine ((finite_Iio k).biUnion fun n _ ↦ hA n (W k) (hWo k).1 (hWo k).2).subset ?_
  rintro α ⟨hα, hαO⟩
  obtain ⟨n, hn, hαn⟩ := mem_iUnion.1 hα
  have hnot : p α ∉ W k := fun h ↦ hαO (hk _ h
    (subset_closure (Or.inl ⟨α, mem_iUnion.2 ⟨n, hn⟩, rfl⟩))
    (subset_closure (Or.inr ⟨α, mem_iUnion.2 ⟨n, hn⟩, rfl⟩)))
  exact mem_iUnion₂.2 ⟨n, lt_of_not_ge fun h ↦ hnot (hW h hαn), hn, hnot⟩

/-- If the closure of a family of pairs of distinct points meets the diagonal, then the pairs
converge to the diagonal along some infinite countable set of indices. -/
theorem exists_infinite_converges [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hmon : ∀ D : Set X, D.Countable → SecondCountableTopology (closure D)) {I : Type}
    (p : I → X × X) (hp : ∀ α, (p α).1 ≠ (p α).2) {E : Set I}
    (hE : ¬Disjoint (closure (p '' E)) (diagonal X)) :
    ∃ A ⊆ E, A.Countable ∧ A.Infinite ∧ Converges p A := by
  obtain ⟨c, hc, hcd⟩ := not_disjoint_iff.1 hE
  have : CountablyTightSpace (X × X) := Expansion.countablyTightSpace_prod
  obtain ⟨C, hCE, hC, hcC⟩ := CountablyTightSpace.out _ c hc
  let D : Set X := Prod.fst '' C ∪ Prod.snd '' C
  have := hmon D ((hC.image _).union (hC.image _))
  obtain ⟨W, hW, hWo, hWb⟩ := exists_base (isClosed_closure (s := D))
  have hex (k : ℕ) : ∃ α ∈ E, p α ∈ W k ∩ C := by
    obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.1 hcC (W k) (hWo k).1 ((hWo k).2 hcd)
    obtain ⟨α, hα, rfl⟩ := hCE hqC
    exact ⟨α, hα, hqW, hqC⟩
  choose a haE haW using hex
  have hO (O : Set (X × X)) (hO : IsOpen O) (hd : diagonal X ⊆ O) : ∃ k, ∀ j ≥ k, p (a j) ∈ O := by
    obtain ⟨k, hk⟩ := hWb O hO hd
    exact ⟨k, fun j hj ↦ hk _ (hW hj (haW j).1) (subset_closure (Or.inl ⟨_, (haW j).2, rfl⟩))
      (subset_closure (Or.inr ⟨_, (haW j).2, rfl⟩))⟩
  refine ⟨range a, range_subset_iff.2 haE, countable_range a, fun hfin ↦ ?_, fun O hO' hd ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hO (p '' range a)ᶜ (hfin.image p).isClosed.isOpen_compl (by
      rintro ⟨x, y⟩ (rfl : x = y) ⟨α, -, h⟩
      exact hp α (by rw [h]))
    exact hk k le_rfl ⟨_, mem_range_self k, rfl⟩
  · obtain ⟨k, hk⟩ := hO O hO' hd
    refine ((finite_Iio k).image a).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, lt_of_not_ge fun h ↦ hj (hk j h), rfl⟩

/-- If no countable set is dense, there is a sequence of length `ω₁` none of whose terms is in the
closure of the previous ones. -/
theorem exists_sequence (h : ∀ D : Set X, D.Countable → closure D ≠ univ) :
    ∃ x : OmegaOne → X, ∀ α, x α ∉ closure (x '' Iio α) := by
  have h' (D : Set X) : ∃ y, D.Countable → y ∉ closure D := by
    by_cases hD : D.Countable
    · obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).1 (h D hD)
      exact ⟨y, fun _ ↦ hy⟩
    · by_contra! hn
      exact h ∅ countable_empty (eq_univ_of_forall fun y ↦ ((hn y).1 |> hD |>.elim))
  choose P hP using h'
  have wf : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop) := wellFounded_lt
  let x : OmegaOne → X := wf.fix fun α r ↦ P {y | ∃ β, ∃ hβ : β < α, y = r β hβ}
  have hx (α) : x α = P (x '' Iio α) := by
    have h₁ : x α = P {y | ∃ β, ∃ hβ : β < α, y = x β} := wf.fix_eq _ α
    rw [h₁]
    congr 1
    ext y
    constructor
    · rintro ⟨β, hβ, rfl⟩
      exact ⟨β, hβ, rfl⟩
    · rintro ⟨β, hβ, rfl⟩
      exact ⟨β, hβ, rfl⟩
  refine ⟨x, fun α ↦ ?_⟩
  rw [hx α]
  exact hP _ (((OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).image x)

/-- The range of such a sequence does not have a second countable closure. -/
theorem not_secondCountable_closure {x : OmegaOne → X} (hx : ∀ α, x α ∉ closure (x '' Iio α)) :
    ¬SecondCountableTopology (closure (range x)) := by
  intro h
  have : SecondCountableTopology (range x) :=
    (IsEmbedding.inclusion (subset_closure (s := range x))).secondCountableTopology
  obtain ⟨C, hC, hCd⟩ := exists_countable_dense (range x)
  choose g hg using fun y : range x ↦ y.property
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image g)
  refine hx (succ b) (closure_mono ?_ (image_closure_subset_closure_image continuous_subtypeVal
    ⟨⟨x (succ b), mem_range_self _⟩, hCd _, rfl⟩))
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨g y, lt_succ_of_le (hb ⟨y, hy, rfl⟩), hg y⟩

/-- The pairs of distinct points of a second countable subspace are covered by countably many
products of open sets with disjoint closures. -/
theorem exists_cover [CompactSpace X] [T2Space X] {K : Set X} [SecondCountableTopology K] :
    ∃ U : ℕ → Set X × Set X,
      (∀ n, IsOpen (U n).1 ∧ IsOpen (U n).2 ∧ Disjoint (closure (U n).1) (closure (U n).2)) ∧
      ∀ q ∈ K ×ˢ K, q.1 ≠ q.2 → ∃ n, q ∈ (U n).1 ×ˢ (U n).2 := by
  let Q : Set (Set X × Set X) :=
    {V | IsOpen V.1 ∧ IsOpen V.2 ∧ Disjoint (closure V.1) (closure V.2)}
  let v : K × K → X × X := Prod.map Subtype.val Subtype.val
  have hv : Continuous v := continuous_subtypeVal.prodMap continuous_subtypeVal
  have hL : IsLindelof (v '' {q | q.1 ≠ q.2}) := (HereditarilyLindelofSpace.isLindelof _).image hv
  obtain ⟨r, hr, hrs⟩ := hL.elim_countable_subcover (fun V : Q ↦ V.val.1 ×ˢ V.val.2)
    (fun V ↦ V.property.1.prod V.property.2.1) (by
      rintro _ ⟨⟨a, b⟩, hab, rfl⟩
      have hne : (a : X) ≠ b := fun h ↦ hab (Subtype.ext h)
      obtain ⟨U, hU, V, hV, hUV⟩ := (disjoint_nhds_nhds.2 hne |> fun h ↦
        ((closed_nhds_basis (a : X)).disjoint_iff (closed_nhds_basis (b : X))).1 h)
      refine mem_iUnion.2 ⟨⟨(interior U, interior V), isOpen_interior, isOpen_interior,
        hUV.mono (closure_minimal interior_subset hU.2) (closure_minimal interior_subset hV.2)⟩,
        mem_interior_iff_mem_nhds.2 hU.1, mem_interior_iff_mem_nhds.2 hV.1⟩)
  let e : Q := ⟨(∅, ∅), isOpen_empty, isOpen_empty, by simp⟩
  obtain ⟨u, hu⟩ := (hr.insert e).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, fun q hq hne ↦ ?_⟩
  obtain ⟨V, hV, hqV⟩ := mem_iUnion₂.1 (hrs ⟨(⟨q.1, hq.1⟩, ⟨q.2, hq.2⟩),
    fun h ↦ hne (congrArg Subtype.val h), rfl⟩)
  obtain ⟨n, hn⟩ : V ∈ range u := hu ▸ mem_insert_of_mem e hV
  subst hn
  exact ⟨n, hqV⟩

/-- A compact Hausdorff space is metrizable if the pairs of distinct points are covered by
countably many products of open sets with disjoint closures. -/
theorem secondCountable_of_cover [CompactSpace X] [T2Space X] {Y : Set X} (hY : IsClosed Y)
    {I : Type} [Countable I] (U : I → Set X × Set X)
    (hU : ∀ i, Disjoint (closure (U i).1) (closure (U i).2))
    (hc : ∀ q ∈ Y ×ˢ Y, q.1 ≠ q.2 → ∃ i, q ∈ (U i).1 ×ˢ (U i).2) : SecondCountableTopology Y := by
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  let v : Y × Y → X × X := Prod.map Subtype.val Subtype.val
  have hv : Continuous v := continuous_subtypeVal.prodMap continuous_subtypeVal
  have hG : IsGδ (diagonal Y) := by
    have h : diagonal Y = ⋂ i, v ⁻¹' (closure (U i).1 ×ˢ closure (U i).2)ᶜ := by
      ext ⟨a, b⟩
      simp only [mem_diagonal_iff, mem_iInter]
      constructor
      · rintro rfl i ⟨h₁, h₂⟩
        exact (hU i).le_bot ⟨h₁, h₂⟩
      · intro h
        by_contra hne
        obtain ⟨i, h₁, h₂⟩ := hc (v (a, b)) ⟨a.property, b.property⟩ fun h ↦ hne (Subtype.ext h)
        exact h i ⟨subset_closure h₁, subset_closure h₂⟩
    rw [h]
    exact IsGδ.iInter_of_isOpen fun i ↦
      (isClosed_closure.prod isClosed_closure).isOpen_compl.preimage hv
  have := compact_t2_gDelta_diagonal_metrizable hG
  let := metrizableSpaceMetric Y
  infer_instance

/-- **Pairs accumulating at the diagonal.** In a countably tight compact Hausdorff space in which
the closures of countable sets are second countable but which is not second countable, there are
pairs `p α`, `α < ω₁`, of distinct points such that the closure of `{p α | α ∈ D}` meets the
diagonal for every uncountable `D`. -/
theorem exists_pairs [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hmon : ∀ D : Set X, D.Countable → SecondCountableTopology (closure D))
    (hX : ¬SecondCountableTopology X) :
    ∃ p : OmegaOne → X × X, (∀ α, (p α).1 ≠ (p α).2) ∧
      ∀ D : Set OmegaOne, ¬D.Countable → ¬Disjoint (closure (p '' D)) (diagonal X) := by
  obtain ⟨x, hx⟩ := exists_sequence (X := X) fun D hD h ↦ hX (by
    have := hmon D hD
    rw [h] at this
    exact (Homeomorph.Set.univ X).symm.isEmbedding.secondCountableTopology)
  set Y : Set X := closure (range x) with hYdef
  let K (α : OmegaOne) : Set X := closure (x '' Iio α)
  have hKY (α) : K α ⊆ Y := closure_mono (image_subset_range _ _)
  have hKmono : Monotone K := fun a b h ↦ closure_mono (image_mono (Iio_subset_Iio h))
  have hYK (y) (hy : y ∈ Y) : ∃ α, y ∈ K α := by
    obtain ⟨C, hC, hCc, hyC⟩ := CountablyTightSpace.out _ y hy
    choose! g hg using fun y (hy : y ∈ C) ↦ hC hy
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hCc.image g)
    have hsub : C ⊆ x '' Iio (succ b) :=
      fun c hc ↦ ⟨g c, lt_succ_of_le (hb ⟨c, hc, rfl⟩), hg c hc⟩
    exact ⟨succ b, closure_mono hsub hyC⟩
  have hK (α) : SecondCountableTopology (K α) :=
    hmon _ (((OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).image x)
  choose U hU hUc using fun α ↦ exists_cover (K := K α)
  have hex (α : OmegaOne) : ∃ q ∈ Y ×ˢ Y, q.1 ≠ q.2 ∧
      ∀ β < α, ∀ n, q ∉ (U β n).1 ×ˢ (U β n).2 := by
    by_contra! hn
    have : Countable (Iio α) := ((OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).to_subtype
    refine not_secondCountable_closure hx (secondCountable_of_cover (Y := Y) isClosed_closure
      (fun i : Iio α × ℕ ↦ U i.1 i.2) (fun i ↦ (hU i.1 i.2).2.2) fun q hq hne ↦ ?_)
    obtain ⟨β, hβ, n, h⟩ := hn q hq hne
    exact ⟨(⟨β, hβ⟩, n), h⟩
  choose p hpY hp hpU using hex
  refine ⟨p, hp, fun D hD hdis ↦ ?_⟩
  have hsub : closure (p '' D) ⊆ ⋃ i : OmegaOne × ℕ, (U i.1 i.2).1 ×ˢ (U i.1 i.2).2 := by
    intro q hq
    have hpD : p '' D ⊆ Y ×ˢ Y := by
      rintro _ ⟨α, -, rfl⟩
      exact hpY α
    have hqY : q ∈ Y ×ˢ Y := closure_minimal hpD (isClosed_closure.prod isClosed_closure) hq
    obtain ⟨a, ha⟩ := hYK _ hqY.1
    obtain ⟨b, hb⟩ := hYK _ hqY.2
    obtain ⟨n, hn⟩ := hUc (max a b) q ⟨hKmono (le_max_left a b) ha, hKmono (le_max_right a b) hb⟩
      fun h ↦ hdis.le_bot ⟨hq, h⟩
    exact mem_iUnion.2 ⟨(max a b, n), hn⟩
  obtain ⟨t, ht⟩ := isClosed_closure.isCompact.elim_finite_subcover _
    (fun i : OmegaOne × ℕ ↦ (hU i.1 i.2).1.prod (hU i.1 i.2).2.1) hsub
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((t.finite_toSet.image Prod.fst).countable)
  obtain ⟨α, hα, hbα⟩ : ∃ α ∈ D, b < α := by
    by_contra! h
    exact hD ((OmegaOne.countable_Iic b).mono fun β hβ ↦ h β hβ)
  obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (ht (subset_closure ⟨α, hα, rfl⟩))
  exact hpU α i.1 ((hb ⟨i, hi, rfl⟩).trans_lt hbα) i.2 hmem

end TopologyByExample.OpenProblems.Resolved.DiagonalPairs
