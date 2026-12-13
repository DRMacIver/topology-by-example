/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma

/-!
# A compact second-countable factor preserving a dimension bound

The countable case of Mardešić's factorization uses finite refinements recorded
as positivity sets of new coordinates. A compactness argument shows that every
cover of the resulting image is visible at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

namespace Factorization

variable {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K] {n : ℕ}

private def ev (S : Set C(K, unitInterval)) (x : K) (u : S) := u.val x

omit [T2Space K] [CompactSpace K] in
private theorem ev_cont (S : Set C(K, unitInterval)) : Continuous (ev S) :=
  continuous_pi fun u ↦ u.val.continuous

/-- Record a low-order refinement by nonzero sets of functions. -/
private theorem witnesses (h : CoveringDimLe n K) {ι : Type} [Finite ι]
    (U : ι → Set K) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ (m : ℕ) (g : Fin m → C(K, unitInterval)),
      (∀ j, ∃ i, ∀ x, g j x ≠ 0 → x ∈ U i) ∧
      (∀ x, ∃ j, g j x ≠ 0) ∧ ∀ x, {j | g j x ≠ 0}.ncard ≤ n + 1 := by
  obtain ⟨m, V, hv, hvc, hvo⟩ := TbeOp1242.coveringDimLe_exists_refinement h U ho hc
  obtain ⟨W, hw, _, hs⟩ :=
    exists_iUnion_eq_closure_subset (fun j ↦ (hv j).1) (fun _ ↦ toFinite _) hvc
  have witness (j : Fin m) : ∃ g : C(K, unitInterval),
      (∀ x ∈ W j, g x ≠ 0) ∧ ∀ x, g x ≠ 0 → x ∈ V j := by
    obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed
      (hv j).1.isClosed_compl isClosed_closure
      (disjoint_compl_left.mono_right (hs j))
    let g : C(K, unitInterval) := ⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _⟩
    refine ⟨g, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · have hfx : g x = 1 := Subtype.ext (h1 (subset_closure hx))
      exact hfx.symm ▸ one_ne_zero
    · by_contra hn
      exact hx (Subtype.ext (h0 hn))
  choose g h1 h2 using witness
  refine ⟨m, g, fun j ↦ ?_, fun x ↦ ?_, fun x ↦
    (ncard_le_ncard (fun j hj ↦ h2 j x hj)).trans (hvo x)⟩
  · obtain ⟨i, hi⟩ := (hv j).2
    exact ⟨i, fun x hx ↦ hi (h2 j x hx)⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
    exact ⟨j, h1 j x hj⟩

private def Records (n : ℕ) (S T : Set C(K, unitInterval)) : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set (S → unitInterval)),
    (∀ i, IsOpen (U i)) → (∀ x, ∃ i, ev S x ∈ U i) →
    ∃ (m : ℕ) (g : Fin m → C(K, unitInterval)), (∀ j, g j ∈ T) ∧
      (∀ j, ∃ i, ∀ x, g j x ≠ 0 → ev S x ∈ U i) ∧
      (∀ x, ∃ j, g j x ≠ 0) ∧ ∀ x, {j | g j x ≠ 0}.ncard ≤ n + 1

private theorem stage (h : CoveringDimLe n K) (S : Set C(K, unitInterval)) (hc : S.Countable) :
    ∃ T : Set C(K, unitInterval), T.Countable ∧ S ⊆ T ∧ Records n S T := by
  classical
  let : Countable S := hc.to_subtype
  let B := countableBasis (S → unitInterval)
  let : Countable B := (countable_countableBasis _).to_subtype
  let P := {F : Finset B // ∀ x, ∃ b ∈ F, ev S x ∈ b.val}
  let test (F : P) (j : F.val) : Set K := ev S ⁻¹' j.val.val
  have ho (F : P) (j : F.val) : IsOpen (test F j) :=
    (isOpen_of_mem_countableBasis j.val.prop).preimage (ev_cont S)
  have ht (F : P) : ⋃ j, test F j = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, hb, hx⟩ := F.prop x
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hx⟩
  choose m g hsub hcover hord using fun F : P ↦ witnesses h (test F) (ho F) (ht F)
  refine ⟨S ∪ ⋃ F, range (g F), hc.union (countable_iUnion fun F ↦ countable_range _),
    subset_union_left, ?_⟩
  intro k U hU hcov
  have localBasis (x : K) : ∃ b : B, ev S x ∈ b.val ∧ ∃ i, b.val ⊆ U i := by
    obtain ⟨i, hi⟩ := hcov x
    obtain ⟨b, hb, hx, hs⟩ :=
      (isBasis_countableBasis _).exists_subset_of_mem_open hi (hU i)
    exact ⟨⟨b, hb⟩, hx, i, hs⟩
  choose a ha hu using localBasis
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ ev S ⁻¹' (a x).val)
    (fun x ↦ (isOpen_of_mem_countableBasis (a x).prop).preimage (ev_cont S))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, ha x⟩)
  let F : P := ⟨s.image a, fun x ↦ by
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨a z, Finset.mem_image_of_mem a hz, hx⟩⟩
  refine ⟨m F, g F, fun j ↦ Or.inr (mem_iUnion.mpr ⟨F, mem_range_self j⟩),
    fun j ↦ ?_, hcover F, hord F⟩
  obtain ⟨b, hb⟩ := hsub F j
  obtain ⟨z, _, he⟩ := Finset.mem_image.mp (show b.val ∈ s.image a from b.prop)
  obtain ⟨i, hi⟩ := hu z
  rw [he] at hi
  exact ⟨i, fun x hx ↦ hi (hb x hx)⟩


omit [T2Space K] [CompactSpace K] in
private theorem ev_restrict {S T : Set C(K, unitInterval)} (hst : S ⊆ T)
    {x y : K} (he : ev T x = ev T y) : ev S x = ev S y :=
  funext fun u ↦ congrFun he ⟨u.val, hst u.prop⟩

/- Compactness puts each finite cover at a single stage of the construction. -/
omit [T2Space K] in
private theorem earlier (T : ℕ → Set C(K, unitInterval)) (hT : Monotone T)
    {k : ℕ} (U : Fin k → Set K) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hs : ∀ i x y, ev (⋃ j, T j) x = ev (⋃ j, T j) y → x ∈ U i → y ∈ U i) :
    ∃ (l : ℕ) (V : Fin k → Set (T l → unitInterval)),
      (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, ev (T l) x ∈ V i) ∧
      (∀ i, ev (T l) ⁻¹' V i ⊆ U i) := by
  let V (l : ℕ) (i : Fin k) := (ev (T l) '' (U i)ᶜ)ᶜ
  have hV (l : ℕ) (i : Fin k) : IsOpen (V l i) :=
    ((ho i).isClosed_compl.isCompact.image (ev_cont _)).isClosed.isOpen_compl
  let W (l : ℕ) := ⋃ i, ev (T l) ⁻¹' V l i
  have hW (l : ℕ) : IsOpen (W l) :=
    isOpen_iUnion fun i ↦ (hV l i).preimage (ev_cont _)
  have mon : Monotone W := by
    intro i j hij x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨a, ?_⟩
    rintro ⟨y, hy, he⟩
    exact ha ⟨y, hy, ev_restrict (hT hij) he⟩
  have hall : univ ⊆ ⋃ j, W j := by
    intro x _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ▸ mem_univ x)
    let D (l : ℕ) := {y | ev (T l) y ≠ ev (T l) x}
    have hd (l : ℕ) : IsOpen (D l) :=
      (isClosed_eq (ev_cont _) continuous_const).isOpen_compl
    have hmon : Monotone D :=
      fun _ _ hij _ hne he ↦ hne (ev_restrict (hT hij) he)
    have hh : (U i)ᶜ ⊆ ⋃ l, D l := by
      intro y hy
      by_contra h
      apply hy
      apply hs i x y _ hi
      funext u
      obtain ⟨l, hl⟩ := mem_iUnion.mp u.prop
      have he : ev (T l) y = ev (T l) x :=
        by_contra fun hne ↦ h (mem_iUnion.mpr ⟨l, hne⟩)
      exact congrFun he.symm ⟨u.val, hl⟩
    obtain ⟨l, hl⟩ := (ho i).isClosed_compl.isCompact.elim_directed_cover D hd hh hmon.directed_le
    refine mem_iUnion.mpr ⟨l, mem_iUnion.mpr ⟨i, ?_⟩⟩
    rintro ⟨y, hy, he⟩
    exact hl hy he
  obtain ⟨l, hl⟩ := isCompact_univ.elim_directed_cover W hW hall mon.directed_le
  refine ⟨l, V l, hV l, fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hl (mem_univ x))
    exact ⟨i, hi⟩, fun i x hx ↦ ?_⟩
  by_contra h
  exact hx ⟨x, h, rfl⟩

omit [T2Space K] in
private theorem dim_range (T : ℕ → Set C(K, unitInterval)) (hT : Monotone T)
    (h : ∀ j, Records n (T j) (T (j + 1))) :
    CoveringDimLe n (range (ev (⋃ j, T j))) := by
  let S := ⋃ j, T j
  let f := rangeFactorization (ev S)
  have hf : Continuous f := (ev_cont S).rangeFactorization
  have hsur : Function.Surjective f := Set.rangeFactorization_surjective
  intro k U ho hc
  obtain ⟨l, V, hV, hvc, hvu⟩ := earlier T hT (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (ho i).preimage hf) (by rw [← preimage_iUnion, hc, preimage_univ]) (by
      intro i x y he hx
      have hh : f x = f y := Subtype.ext he
      exact show f y ∈ U i from hh ▸ (show f x ∈ U i from hx))
  obtain ⟨m, g, hg, hsub, hcov, hord⟩ := h l k V hV hvc
  let a (j : Fin m) : S := ⟨g j, mem_iUnion.mpr ⟨l + 1, hg j⟩⟩
  let P (j : Fin m) := {z : range (ev S) | z.val (a j) ≠ 0}
  refine ⟨m, P, fun j ↦ ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (isClosed_eq ((continuous_apply (a j)).comp continuous_subtypeVal)
      continuous_const).isOpen_compl
  · obtain ⟨i, hi⟩ := hsub j
    refine ⟨i, fun z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hsur z
    exact fun hx ↦ hvu i (hi x hx)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨x, rfl⟩ := hsur z
    exact mem_iUnion.mpr (hcov x)
  · intro z
    obtain ⟨x, rfl⟩ := hsur z
    exact hord x

end Factorization

open Factorization

/-- A countable family on a finite-dimensional compactum factors through a compact
second-countable space with the same covering dimension bound. -/
theorem factor {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K] {n : ℕ}
    (hdim : CoveringDimLe n K) (S : Set C(K, unitInterval)) (hS : S.Countable) :
    ∃ (M : Type) (_ : TopologicalSpace M), T2Space M ∧ CompactSpace M ∧
      SecondCountableTopology M ∧ CoveringDimLe n M ∧
      ∃ f : K → M, Continuous f ∧ Function.Surjective f ∧
        ∀ u ∈ S, ∃ g : M → unitInterval, Continuous g ∧ ∀ x, g (f x) = u x := by
  let A := {E : Set C(K, unitInterval) // E.Countable}
  have step (E : A) : ∃ F : A, E.val ⊆ F.val ∧ Records n E.val F.val := by
    obtain ⟨F, hc, hs, h⟩ := stage hdim E.val E.prop
    exact ⟨⟨F, hc⟩, hs, h⟩
  let L : ℕ → A := Nat.rec ⟨S, hS⟩ fun _ E ↦ (step E).choose
  let T (i : ℕ) := (L i).val
  have hT : Monotone T := monotone_nat_of_le_succ fun i ↦ (step (L i)).choose_spec.1
  have hr (j : ℕ) : Records n (T j) (T (j + 1)) := (step (L j)).choose_spec.2
  let D := ⋃ i, T i
  let : Countable D := (countable_iUnion fun i ↦ (L i).prop).to_subtype
  let : CompactSpace (range (ev D)) :=
    isCompact_iff_compactSpace.mp (isCompact_range (ev_cont D))
  refine ⟨range (ev D), inferInstance, inferInstance, inferInstance, inferInstance,
    dim_range T hT hr, rangeFactorization (ev D), (ev_cont D).rangeFactorization,
    Set.rangeFactorization_surjective, fun u hu ↦ ?_⟩
  let i : D := ⟨u, mem_iUnion.mpr ⟨0, hu⟩⟩
  exact ⟨fun z ↦ z.val i, (continuous_apply i).comp continuous_subtypeVal, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
