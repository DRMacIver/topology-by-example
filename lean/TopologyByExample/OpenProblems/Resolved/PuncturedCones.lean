/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.OpenProblems.Resolved.DenseOpenTopology
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Spaces.OmegaOne

/-!
# A finite-dimensional strongly locally homogeneous space that is not pseudonormal

Give the integer-valued functions on the first uncountable ordinal the topology whose basic sets
are the cones of functions agreeing with a given one below a countable ordinal, and multiply by the
rationals. The product is a homogeneous zero-dimensional Hausdorff space, so it is strongly locally
homogeneous, and so is the complement `X` of the origin.

In `X` the countable closed set of points with vanishing first coordinate cannot be separated from
the closed set of points with vanishing second coordinate. An open cover of a product of a set of
functions with a set of rationals has a disjoint open refinement, because cones are nested or
disjoint and each function has a least cone that serves all the rationals. As `X` is the union of
two open sets of this form, its covering dimension is at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PuncturedCones

/-- The integer-valued functions on the first uncountable ordinal. -/
private def H : Type := OmegaOne → ℤ

private instance : AddCommGroup H := inferInstanceAs (AddCommGroup (OmegaOne → ℤ))

/-- The functions agreeing with `x` below `α`. -/
private def cone (x : H) (α : OmegaOne) : Set H := {y | ∀ β < α, y β = x β}

private theorem mem_cone {x y : H} {α : OmegaOne} : y ∈ cone x α ↔ ∀ β < α, y β = x β := Iff.rfl

private theorem self_mem (x : H) (α : OmegaOne) : x ∈ cone x α := fun _ _ ↦ rfl

private theorem cone_anti (x : H) {α β : OmegaOne} (h : α ≤ β) : cone x β ⊆ cone x α :=
  fun _ hy γ hγ ↦ hy γ (hγ.trans_le h)

private theorem cone_eq {x y : H} {α : OmegaOne} (h : y ∈ cone x α) : cone y α = cone x α := by
  ext z
  exact ⟨fun hz β hβ ↦ (hz β hβ).trans (h β hβ), fun hz β hβ ↦ (hz β hβ).trans (h β hβ).symm⟩

private instance : TopologicalSpace H where
  IsOpen U := ∀ x ∈ U, ∃ α, cone x α ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨⊥, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨α, hα⟩ := hU x hx.1
    obtain ⟨β, hβ⟩ := hV x hx.2
    exact ⟨max α β, subset_inter ((cone_anti x (le_max_left _ _)).trans hα)
      ((cone_anti x (le_max_right _ _)).trans hβ)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨α, hα⟩ := hS U hU x hxU
    exact ⟨α, hα.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set H} : IsOpen U ↔ ∀ x ∈ U, ∃ α, cone x α ⊆ U := Iff.rfl

private theorem isClopen_cone (x : H) (α : OmegaOne) : IsClopen (cone x α) := by
  refine ⟨⟨isOpen_iff.2 fun y hy ↦ ⟨α, fun z hz hzx ↦ hy ?_⟩⟩,
    isOpen_iff.2 fun y hy ↦ ⟨α, (cone_eq hy).subset⟩⟩
  rw [← cone_eq hzx, cone_eq hz]
  exact self_mem y α

private theorem cone_mem_nhds (x : H) (α : OmegaOne) : cone x α ∈ 𝓝 x :=
  (isClopen_cone x α).isOpen.mem_nhds (self_mem x α)

private instance : T2Space H := ⟨fun x y hxy ↦ by
  obtain ⟨β, hβ⟩ := Function.ne_iff.1 hxy
  refine ⟨cone x (Order.succ β), (cone x (Order.succ β))ᶜ, (isClopen_cone _ _).isOpen,
    (isClopen_cone _ _).compl.isOpen, self_mem _ _, fun h ↦ ?_, disjoint_compl_right⟩
  exact hβ (h β (Order.lt_succ β)).symm⟩

private theorem continuous_add_const (d : H) : Continuous fun x : H ↦ x + d := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 fun x hx ↦ ?_
  obtain ⟨α, hα⟩ := isOpen_iff.1 hU _ hx
  exact ⟨α, fun y hy ↦ hα fun β hβ ↦ congrArg (· + d β) (hy β hβ)⟩

private instance : HomogeneousSpace H := ⟨fun x y ↦
  ⟨{ Equiv.addRight (y - x) with
      continuous_toFun := continuous_add_const (y - x)
      continuous_invFun := by
        have h := continuous_add_const (-(y - x))
        exact h }, add_sub_cancel x y⟩⟩

private instance : HomogeneousSpace ℚ := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

private theorem isTopologicalBasis_rat : IsTopologicalBasis {s : Set ℚ | IsClopen s} :=
  isTopologicalBasis_isClopen

private instance : ZeroDimensionalSpace (H × ℚ) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun p U hp ho ↦ ?_
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 (ho.mem_nhds hp)
  obtain ⟨A', hA', hAo, hpA⟩ := mem_nhds_iff.1 hA
  obtain ⟨α, hα⟩ := isOpen_iff.1 hAo _ hpA
  obtain ⟨C, hC, hpC, hCB⟩ := isTopologicalBasis_rat.mem_nhds_iff.1 hB
  exact ⟨cone p.1 α ×ˢ C, (isClopen_cone _ _).prod hC, ⟨self_mem _ _, hpC⟩,
    (prod_mono (hα.trans hA') hCB).trans hAB⟩

private instance : HomogeneousSpace (H × ℚ) := PolishSpaces.prod_homogeneous

/-! ### Disjoint refinements -/

private theorem refinement {m : ℕ} (U : Fin m → Set (H × ℚ)) (hU : ∀ i, IsOpen (U i))
    (N : Set ℚ) : ∃ V : Fin m → Set (H × ℚ), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ p : H × ℚ, (∀ c ∈ N, ∃ i, (p.1, c) ∈ U i) → p.2 ∈ N → ∃ i, p ∈ V i) ∧
      ∀ p i j, p ∈ V i → p ∈ V j → i = j := by
  classical
  obtain ⟨s, hs, hsc, hsb⟩ := isTopologicalBasis_rat.exists_countable
  have hsn : s.Nonempty := by
    obtain ⟨t, ht, -⟩ := hsb.exists_subset_of_mem_open (mem_univ (0 : ℚ)) isOpen_univ
    exact ⟨t, ht⟩
  obtain ⟨B, rfl⟩ := hsc.exists_eq_range hsn
  have hB (k : ℕ) : IsClopen (B k) := hs (mem_range_self k)
  let T (S : Set H) (k : ℕ) : Prop := ∃ i, S ×ˢ B k ⊆ U i
  let Good (S : Set H) : Prop := ∀ c ∈ N, ∃ k, c ∈ B k ∧ T S k
  let W (S : Set H) (i : Fin m) : Set ℚ :=
    {c | ∃ k, c ∈ B k ∧ (∃ h : T S k, h.choose = i) ∧ ∀ j < k, T S j → c ∉ B j}
  have hWo (S i) : IsOpen (W S i) := by
    refine isOpen_iff_mem_nhds.2 fun c ⟨k, hk, hi, hj⟩ ↦ ?_
    have h₁ : ∀ᶠ d in 𝓝 c, ∀ j ∈ Finset.range k, T S j → d ∉ B j := by
      refine (Finset.eventually_all _).2 fun j hjk ↦ ?_
      by_cases hT : T S j
      · filter_upwards [(hB j).compl.isOpen.mem_nhds (hj j (Finset.mem_range.1 hjk) hT)] with d hd _
        exact hd
      · exact Eventually.of_forall fun _ h ↦ (hT h).elim
    filter_upwards [h₁, (hB k).isOpen.mem_nhds hk] with d hd hdk
    exact ⟨k, hdk, hi, fun j hjk ↦ hd j (Finset.mem_range.2 hjk)⟩
  have hWU (S i) : S ×ˢ W S i ⊆ U i := by
    rintro ⟨x, c⟩ ⟨hx, k, hk, ⟨h, rfl⟩, -⟩
    exact h.choose_spec ⟨hx, hk⟩
  have hWd (S c i j) (hi : c ∈ W S i) (hj : c ∈ W S j) : i = j := by
    obtain ⟨k, hk, ⟨h, rfl⟩, hk'⟩ := hi
    obtain ⟨l, hl, ⟨h', rfl⟩, hl'⟩ := hj
    obtain rfl : k = l := by
      rcases lt_trichotomy k l with hkl | hkl | hkl
      · exact (hl' k hkl h hk).elim
      · exact hkl
      · exact (hk' l hkl h' hl).elim
    rfl
  have hWc (S) (hS : Good S) (c) (hc : c ∈ N) : ∃ i, c ∈ W S i := by
    have h := hS c hc
    exact ⟨(Nat.find_spec h).2.choose, Nat.find h, (Nat.find_spec h).1, ⟨_, rfl⟩,
      fun j hj hT hcj ↦ Nat.find_min h hj ⟨hcj, hT⟩⟩
  let a (x : H) : OmegaOne := sInf {α | Good (cone x α)}
  have ha {x : H} (hx : ∃ α, Good (cone x α)) : Good (cone x (a x)) :=
    csInf_mem (s := {α | Good (cone x α)}) hx
  have ha' {x y : H} (hx : ∃ α, Good (cone x α)) (hy : y ∈ cone x (a x)) :
      (∃ α, Good (cone y α)) ∧ cone y (a y) = cone x (a x) := by
    have h₁ : Good (cone y (a x)) := (cone_eq hy).symm ▸ ha hx
    have h₂ : a y ≤ a x := csInf_le' h₁
    have h₃ : cone y (a y) = cone x (a y) := cone_eq (cone_anti x h₂ hy)
    have h₄ : a x ≤ a y := csInf_le' (show Good (cone x (a y)) from h₃ ▸ ha ⟨_, h₁⟩)
    exact ⟨⟨_, h₁⟩, by rw [h₃, le_antisymm h₂ h₄]⟩
  refine ⟨fun i ↦ {p | (∃ α, Good (cone p.1 α)) ∧ p.2 ∈ W (cone p.1 (a p.1)) i}, fun i ↦ ?_,
    fun i p hp ↦ hWU _ i ⟨self_mem _ _, hp.2⟩, fun p hp hpN ↦ ?_,
    fun p i j hi hj ↦ hWd _ _ _ _ hi.2 hj.2⟩
  · refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
    filter_upwards [prod_mem_nhds (cone_mem_nhds p.1 (a p.1)) ((hWo _ i).mem_nhds hp.2)] with q hq
    obtain ⟨h₁, h₂⟩ := ha' hp.1 hq.1
    exact ⟨h₁, h₂.symm ▸ hq.2⟩
  · suffices h : ∃ α, Good (cone p.1 α) by
      obtain ⟨i, hi⟩ := hWc _ (ha h) p.2 hpN
      exact ⟨i, h, hi⟩
    have h₁ (k : ℕ) : ∃ α, (∃ β, T (cone p.1 β) k) → T (cone p.1 α) k := by
      by_cases h : ∃ β, T (cone p.1 β) k
      · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
      · exact ⟨⊥, fun h' ↦ (h h').elim⟩
    choose α hα using h₁
    obtain ⟨γ, -, hγ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ α
    refine ⟨γ, fun c hc ↦ ?_⟩
    obtain ⟨i, hi⟩ := hp c hc
    obtain ⟨A, hA, C, hC, hAC⟩ := mem_nhds_prod_iff.1 ((hU i).mem_nhds hi)
    obtain ⟨A', hA', hAo, hpA⟩ := mem_nhds_iff.1 hA
    obtain ⟨β, hβ⟩ := isOpen_iff.1 hAo _ hpA
    obtain ⟨_, ⟨k, rfl⟩, hck, hkC⟩ := hsb.mem_nhds_iff.1 hC
    obtain ⟨j, hj⟩ := hα k ⟨β, i, (prod_mono (hβ.trans hA') hkC).trans hAC⟩
    exact ⟨k, hck, j, (prod_mono_left (cone_anti _ (hγ k).le)).trans hj⟩

/-! ### The space -/

/-- The product with the origin removed. -/
private abbrev X : Type := {p : H × ℚ // p ≠ 0}

private theorem coveringDimLe : TopologyByExample.CoveringDimLe X 1 := by
  classical
  intro m U hU hcov
  have ho : IsOpen {p : H × ℚ | p ≠ 0} := isOpen_ne
  let U' (i : Fin m) : Set (H × ℚ) := (↑) '' U i
  have hU' (i) : IsOpen (U' i) := ho.isOpenMap_subtypeVal _ (hU i)
  have hc (p : H × ℚ) (hp : p ≠ 0) : ∃ i, p ∈ U' i := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨p, hp⟩ : X))
    exact ⟨i, _, hi, rfl⟩
  obtain ⟨V₁, ho₁, hs₁, hc₁, hd₁⟩ := refinement U' hU' univ
  obtain ⟨V₂, ho₂, hs₂, hc₂, hd₂⟩ := refinement U' hU' {0}ᶜ
  refine ⟨fun i ↦ (↑) ⁻¹' (V₁ i ∪ V₂ i), fun i ↦ ((ho₁ i).union (ho₂ i)).preimage
    continuous_subtypeVal, fun i p hp ↦ ?_, eq_univ_of_forall fun p ↦ ?_, fun p ↦ ?_⟩
  · obtain ⟨q, hq, hqp⟩ := union_subset (hs₁ i) (hs₂ i) hp
    exact Subtype.ext hqp ▸ hq
  · by_cases h : p.val.1 = 0
    · have h₂ : p.val.2 ≠ 0 := fun h' ↦ p.property (Prod.ext h h')
      obtain ⟨i, hi⟩ := hc₂ p.val (fun c hc' ↦ hc _ fun h' ↦ hc' (congrArg Prod.snd h')) h₂
      exact mem_iUnion.2 ⟨i, .inr hi⟩
    · obtain ⟨i, hi⟩ := hc₁ p.val (fun c _ ↦ hc _ fun h' ↦ h (congrArg Prod.fst h')) (mem_univ _)
      exact mem_iUnion.2 ⟨i, .inl hi⟩
  · have h₁ : {i | p.val ∈ V₁ i}.ncard ≤ 1 :=
      (ncard_le_one (toFinite _)).2 fun i hi j hj ↦ hd₁ _ _ _ hi hj
    have h₂ : {i | p.val ∈ V₂ i}.ncard ≤ 1 :=
      (ncard_le_one (toFinite _)).2 fun i hi j hj ↦ hd₂ _ _ _ hi hj
    exact (ncard_union_le {i | p.val ∈ V₁ i} {i | p.val ∈ V₂ i}).trans (add_le_add h₁ h₂)

private theorem slh : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hx ↦ ⟨W, hW, hx, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl _, hab, fun _ _ ↦ rfl⟩
  have ho : IsOpen {p : H × ℚ | p ≠ 0} := isOpen_ne
  have hW' : IsOpen ((↑) '' W : Set (H × ℚ)) := ho.isOpenMap_subtypeVal _ hW
  obtain ⟨e, h1, h2⟩ := TopologyByExample.DenseOpen.exists_exchange (Y := H × ℚ)
    (Subtype.coe_injective.ne hab)
    hW' hW' (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  have h3 (z : H × ℚ) (hz : z ∉ ((↑) '' W : Set (H × ℚ))) : e z = z := by
    rcases h2 z with h | h | h
    · exact h
    · exact (hz h.1).elim
    · exact (hz h.1).elim
  have h0 : e 0 = 0 := h3 0 fun ⟨q, _, hq⟩ ↦ q.property hq
  have h4 (z : H × ℚ) : z ≠ 0 ↔ e z ≠ 0 := by
    rw [not_iff_not, ← h0, e.injective.eq_iff, h0]
  exact ⟨e.subtype h4, Subtype.ext h1, fun z hz ↦ Subtype.ext
    (h3 z fun ⟨q, hq, hqz⟩ ↦ hz (Subtype.ext hqz ▸ hq))⟩

private theorem not_pseudonormal : ¬PseudonormalSpace X := by
  intro h
  have hs : ({p : X | p.val.1 = 0}).Countable :=
    countable_of_injective_of_countable_image (f := fun p : X ↦ p.val.2)
      (fun p hp q hq hpq ↦ Subtype.ext (Prod.ext (Eq.trans hp (Eq.symm hq)) hpq))
      (to_countable _)
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ := h.out hs
    (isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal))
    (isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal))
    (t := {p : X | p.val.2 = 0})
    (disjoint_left.2 fun p h₁ h₂ ↦ p.property (Prod.ext h₁ h₂))
  have ho : IsOpen {p : H × ℚ | p ≠ 0} := isOpen_ne
  have hU' := ho.isOpenMap_subtypeVal _ hU
  have hV' := ho.isOpenMap_subtypeVal _ hV
  have h₁ (q : ℚ) : ∃ α, q ≠ 0 → ∀ y ∈ cone 0 α, (y, q) ∈ ((↑) '' U : Set (H × ℚ)) := by
    by_cases hq : q = 0
    · exact ⟨⊥, fun h ↦ (h hq).elim⟩
    have hm : ((0 : H), q) ∈ ((↑) '' U : Set (H × ℚ)) :=
      ⟨⟨(0, q), fun h ↦ hq (congrArg Prod.snd h)⟩, hsU rfl, rfl⟩
    obtain ⟨α, hα⟩ := isOpen_iff.1 (hU'.preimage (Continuous.prodMk_left q)) 0 hm
    exact ⟨α, fun _ y hy ↦ hα hy⟩
  choose α hα using h₁
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  classical
  let y : H := Pi.single γ 1
  have hy : y ≠ 0 := fun h ↦ one_ne_zero (α := ℤ) <|
    (Pi.single_eq_same (M := fun _ : OmegaOne ↦ ℤ) γ 1).symm.trans (congrFun h γ)
  have hyV : (y, (0 : ℚ)) ∈ ((↑) '' V : Set (H × ℚ)) :=
    ⟨⟨(y, 0), fun h ↦ hy (congrArg Prod.fst h)⟩, htV rfl, rfl⟩
  have h₂ : ∀ᶠ q in 𝓝[≠] (0 : ℚ), (y, q) ∈ ((↑) '' V : Set (H × ℚ)) :=
    nhdsWithin_le_nhds ((hV'.preimage (Continuous.prodMk_right y)).mem_nhds hyV)
  obtain ⟨q, hq, hq0⟩ := (h₂.and self_mem_nhdsWithin).exists
  obtain ⟨u, hu, hu'⟩ := hα q hq0 y fun β hβ ↦
    Pi.single_eq_of_ne (hβ.trans_le (hγ (mem_range_self q))).ne _
  obtain ⟨v, hv, hv'⟩ := hq
  exact disjoint_left.1 hUV hu (Subtype.ext (hu'.trans hv'.symm) ▸ hv)

open FrontierMined in
/-- **TBE-OP-11333**: some finite-dimensional strongly locally homogeneous space is not
pseudonormal. -/
theorem op11333 : RankedTriple0343 :=
  ⟨X, inferInstance, ⟨⟨1, coveringDimLe⟩⟩, not_pseudonormal, slh⟩

end TopologyByExample.OpenProblems.Resolved.PuncturedCones
