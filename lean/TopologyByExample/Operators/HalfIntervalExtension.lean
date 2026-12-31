/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SmallClasses

/-!
# The half-interval extension operator

For a topological space `X`, `HalfIntervalExtension X` is the disjoint union `X ⊔ (0, 1]`, where
`(0, 1]` keeps its Euclidean open subspace topology and basic open neighbourhoods of `x ∈ X` have
the form `U ∪ (0, ε)` for open `U ∋ x` in `X` and `ε > 0`.

This yields `T₁` non-Hausdorff, separable, path-connected, locally path-connected spaces that
inherit first countability, second countability, Lindelöfness, compactness, σ-compactness,
countable compactness, sequential compactness, local compactness, and weak local compactness from
`X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

/-- Adjoin a half-open unit interval `(0, 1]` to `X` whose punctured neighbourhoods around `0`
accumulate at every point of `X`. -/
def HalfIntervalExtension (X : Type*) : Type _ := X ⊕ Ioc (0 : ℝ) 1

namespace HalfIntervalExtension

/-- Embedding of the base space `X` as a closed subspace. -/
def inl {X : Type*} (x : X) : HalfIntervalExtension X := Sum.inl x

/-- Embedding of the attached open interval `(0, 1]` as an open dense subspace. -/
def inr {X : Type*} (t : Ioc (0 : ℝ) 1) : HalfIntervalExtension X := Sum.inr t

variable {X : Type*} [TopologicalSpace X]

instance : TopologicalSpace (HalfIntervalExtension X) where
  IsOpen U :=
    IsOpen (inl ⁻¹' U) ∧
    IsOpen (inr ⁻¹' U) ∧
    ∀ x : X, inl x ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ t : Ioc (0 : ℝ) 1, t.val < ε → inr t ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1, fun x ⟨hxu, hxv⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, hu'⟩ := hu.2.2 x hxu
    obtain ⟨ε₂, hε₂, hv'⟩ := hv.2.2 x hxv
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun t ht ↦
      ⟨hu' t (lt_of_lt_of_le ht (min_le_left _ _)),
       hv' t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.1
    · obtain ⟨U, hu, hxu⟩ := hx
      obtain ⟨ε, hε, hU⟩ := (hs U hu).2.2 x hxu
      exact ⟨ε, hε, fun t ht ↦ mem_sUnion_of_mem (hU t ht) hu⟩

theorem isOpen_iff {U : Set (HalfIntervalExtension X)} :
    IsOpen U ↔ IsOpen (inl ⁻¹' U) ∧ IsOpen (inr ⁻¹' U) ∧
      ∀ x : X, inl x ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ t : Ioc (0 : ℝ) 1, t.val < ε → inr t ∈ U :=
  Iff.rfl

omit [TopologicalSpace X] in
theorem inl_injective : Injective (inl : X → HalfIntervalExtension X) := Sum.inl_injective

omit [TopologicalSpace X] in
theorem inr_injective : Injective (inr (X := X) : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) :=
  Sum.inr_injective

omit [TopologicalSpace X] in
@[simp] theorem inl_inj {x y : X} : inl x = inl y ↔ x = y := inl_injective.eq_iff

omit [TopologicalSpace X] in
@[simp] theorem inr_inj {s t : Ioc (0 : ℝ) 1} : inr (X := X) s = inr t ↔ s = t :=
  inr_injective.eq_iff

omit [TopologicalSpace X] in
@[simp] theorem inl_ne_inr (x : X) (t : Ioc (0 : ℝ) 1) : inl x ≠ inr t := Sum.inl_ne_inr

omit [TopologicalSpace X] in
@[simp] theorem inr_ne_inl (t : Ioc (0 : ℝ) 1) (x : X) : inr t ≠ inl x := Sum.inr_ne_inl

omit [TopologicalSpace X] in
private theorem cases_mem {P : HalfIntervalExtension X → Prop}
    (hl : ∀ x, P (inl x)) (hr : ∀ t, P (inr t)) (z : HalfIntervalExtension X) : P z :=
  Sum.casesOn z hl hr

theorem continuous_inl : Continuous (inl : X → HalfIntervalExtension X) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem continuous_inr : Continuous (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) :=
  continuous_def.mpr fun _ hU ↦ hU.2.1

theorem isOpenEmbedding_inr :
    IsOpenEmbedding (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) := by
  refine Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inr inr_injective ?_
  intro V hv
  have hinl : inl (X := X) ⁻¹' (inr '' V) = ∅ := by
    ext x
    simp
  refine ⟨by rw [hinl]; exact isOpen_empty,
    by rwa [preimage_image_eq _ inr_injective],
    fun x hx ↦ by rcases hx with ⟨t, -, ht⟩; exact absurd ht (inr_ne_inl t x)⟩

theorem isClosed_range_inl : IsClosed (range (inl : X → HalfIntervalExtension X)) := by
  rw [← isOpen_compl_iff]
  have heq : (range (inl : X → HalfIntervalExtension X))ᶜ =
      range (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) := by
    ext z
    induction z using cases_mem with
    | hl x => simp
    | hr t => simp
  rw [heq]
  exact isOpenEmbedding_inr.isOpen_range

theorem isClosedEmbedding_inl : IsClosedEmbedding (inl : X → HalfIntervalExtension X) := by
  refine Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_inl
    inl_injective ?_
  intro F hF
  rw [← isOpen_compl_iff]
  have hinl : inl ⁻¹' (inl '' F)ᶜ = Fᶜ := by
    ext x
    simp
  have hinr : inr (X := X) ⁻¹' (inl '' F)ᶜ = univ := by
    ext t
    simp
  refine ⟨by rw [hinl]; exact hF.isOpen_compl, by rw [hinr]; exact isOpen_univ, fun _ _ ↦ ?_⟩
  exact ⟨1, zero_lt_one, fun t _ ↦ by simp⟩

/-- Basic open neighbourhoods `U ∪ inr '' (0, ε)` around `inl x`. -/
def nhd (U : Set X) (ε : ℝ) : Set (HalfIntervalExtension X) :=
  inl '' U ∪ inr '' {t : Ioc (0 : ℝ) 1 | t.val < ε}

theorem isOpen_nhd {U : Set X} (hU : IsOpen U) {ε : ℝ} (hε : 0 < ε) :
    IsOpen (nhd U ε) := by
  have hinl : inl ⁻¹' nhd U ε = U := by
    ext x
    simp [nhd]
  have hinr : inr (X := X) ⁻¹' nhd U ε = {t : Ioc (0 : ℝ) 1 | t.val < ε} := by
    ext t
    simp [nhd]
  refine ⟨by rw [hinl]; exact hU, ?_, fun _ _ ↦ ?_⟩
  · rw [hinr]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · exact ⟨ε, hε, fun t ht ↦ .inr ⟨t, ht, rfl⟩⟩

omit [TopologicalSpace X] in
theorem mem_nhd_inl {U : Set X} {x : X} (hx : x ∈ U) {ε : ℝ} :
    inl x ∈ nhd U ε := .inl ⟨x, hx, rfl⟩

/-! ### Nonemptiness, nontriviality, cardinality, and separability -/

instance nonempty : Nonempty (HalfIntervalExtension X) :=
  ⟨inr ⟨1, zero_lt_one, le_rfl⟩⟩

instance nontrivial : Nontrivial (HalfIntervalExtension X) :=
  ⟨⟨inr ⟨1, zero_lt_one, le_rfl⟩, inr ⟨1 / 2, by norm_num, by norm_num⟩, fun h ↦ by
    have := congrArg (fun t : Ioc (0 : ℝ) 1 ↦ t.val) (inr_injective h)
    norm_num at this⟩⟩

instance infinite : Infinite (HalfIntervalExtension X) :=
  Infinite.of_injective
    (fun n : ℕ ↦ inr ⟨1 / ((n : ℝ) + 1), Nat.one_div_pos_of_nat,
      (div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)).mpr
        (by exact_mod_cast Nat.le_add_left 1 n)⟩)
    fun m n h ↦ by
      have heq := congrArg Subtype.val (inr_injective h)
      have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have h1 : (m : ℝ) + 1 = (n : ℝ) + 1 := by
        field_simp at heq
        linarith
      exact Nat.cast_injective (by linarith : (m : ℝ) = n)

omit [TopologicalSpace X] in
theorem not_finite : ¬Finite (HalfIntervalExtension X) :=
  not_finite_iff_infinite.mpr inferInstance

omit [TopologicalSpace X] in
theorem uncountable : Uncountable (HalfIntervalExtension X) := by
  have hunit : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  have hinj : Injective (fun r : unitInterval ↦
      inr ⟨(r : ℝ) / 2 + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩ :
      unitInterval → HalfIntervalExtension X) := by
    intro a b hab
    have heq := congrArg (fun t : Ioc (0 : ℝ) 1 ↦ t.val) (inr_injective hab)
    exact Subtype.ext (by linarith)
  exact Function.Injective.uncountable hinj

omit [TopologicalSpace X] in
theorem not_countable : ¬Countable (HalfIntervalExtension X) :=
  not_countable_iff.mpr uncountable

theorem dense_range_inr : DenseRange (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) := by
  rw [denseRange_iff_closure_range]
  refine eq_univ_of_forall fun z ↦ mem_closure_iff.mpr fun U hUo hzu ↦ ?_
  induction z using cases_mem with
  | hl x =>
    obtain ⟨ε, hε, hU⟩ := hUo.2.2 x hzu
    let δ : ℝ := min (ε / 2) 1
    have hδ0 : 0 < δ := lt_min (half_pos hε) zero_lt_one
    have hδ1 : δ ≤ 1 := min_le_right _ _
    have hδε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    exact ⟨inr ⟨δ, hδ0, hδ1⟩, hU ⟨δ, hδ0, hδ1⟩ hδε, mem_range_self _⟩
  | hr t => exact ⟨inr t, hzu, mem_range_self _⟩

instance separableSpace : SeparableSpace (HalfIntervalExtension X) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Ioc (0 : ℝ) 1)
  exact ⟨inr '' D, hc.image inr, dense_range_inr.dense_image continuous_inr hd⟩

/-! ### Separation axioms -/

theorem t0Space_iff : T0Space (HalfIntervalExtension X) ↔ T0Space X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.isEmbedding.t0Space, fun _ ↦ ?_⟩
  refine (t0Space_iff_inseparable _).mpr fun a b hab ↦ ?_
  induction a using cases_mem with
  | hl x =>
    induction b using cases_mem with
    | hl y =>
      exact congrArg inl (isClosedEmbedding_inl.isEmbedding.inseparable_iff.mp hab).eq
    | hr t =>
      have hmem := (hab.mem_open_iff isOpenEmbedding_inr.isOpen_range).mpr (mem_range_self t)
      rcases hmem with ⟨s, hs⟩
      exact absurd hs (inr_ne_inl s x)
  | hr s =>
    induction b using cases_mem with
    | hl y =>
      have hmem := (hab.mem_open_iff isOpenEmbedding_inr.isOpen_range).mp (mem_range_self s)
      rcases hmem with ⟨t, ht⟩
      exact absurd ht (inr_ne_inl t y)
    | hr t =>
      exact congrArg inr (isOpenEmbedding_inr.isEmbedding.inseparable_iff.mp hab).eq

theorem t1Space_iff : T1Space (HalfIntervalExtension X) ↔ T1Space X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.isEmbedding.t1Space, fun _ ↦ ?_⟩
  refine t1Space_iff_exists_open.mpr fun a b hab ↦ ?_
  induction a using cases_mem with
  | hl x =>
    induction b using cases_mem with
    | hl y =>
      have hxy : x ≠ y := fun h ↦ hab (congrArg inl h)
      refine ⟨nhd ({y}ᶜ) 1, isOpen_nhd isClosed_singleton.isOpen_compl zero_lt_one,
        mem_nhd_inl hxy, ?_⟩
      rintro (⟨w, hw, he⟩ | ⟨t, _, he⟩)
      · exact hw (inl_injective he)
      · exact inr_ne_inl t y he
    | hr t =>
      refine ⟨nhd univ (t.val / 2), isOpen_nhd isOpen_univ (half_pos t.property.1),
        mem_nhd_inl (mem_univ x), ?_⟩
      rintro (⟨_, _, h⟩ | ⟨s, hs, h⟩)
      · exact inl_ne_inr _ t h
      · change (s : ℝ) < (t : ℝ) / 2 at hs
        have hst := congrArg Subtype.val (inr_injective h)
        linarith [t.property.1]
  | hr s =>
    induction b using cases_mem with
    | hl y =>
      refine ⟨range inr, isOpenEmbedding_inr.isOpen_range, mem_range_self s, ?_⟩
      rintro ⟨t, ht⟩
      exact inr_ne_inl t y ht
    | hr t =>
      have hst : s ≠ t := fun h ↦ hab (congrArg inr h)
      exact ⟨inr '' {t}ᶜ, isOpenEmbedding_inr.isOpenMap _ isClosed_singleton.isOpen_compl,
        ⟨s, hst, rfl⟩, fun ⟨_, hu, he⟩ ↦ hu (inr_injective he)⟩

private theorem disjoint_nhds_inl {x y : X} {U V : Set (HalfIntervalExtension X)}
    (hUo : IsOpen U) (hVo : IsOpen V) (hxU : inl x ∈ U) (hyV : inl y ∈ V) :
    (U ∩ V).Nonempty := by
  obtain ⟨ε₁, hε₁, hU⟩ := hUo.2.2 x hxU
  obtain ⟨ε₂, hε₂, hV⟩ := hVo.2.2 y hyV
  let δ := min (min ε₁ ε₂ / 2) 1
  have hδ0 : 0 < δ := lt_min (half_pos (lt_min hε₁ hε₂)) zero_lt_one
  have hδ1 : δ ≤ 1 := min_le_right _ _
  have hδe1 : δ < ε₁ := lt_of_le_of_lt (min_le_left _ _)
    ((half_lt_self (lt_min hε₁ hε₂)).trans_le (min_le_left _ _))
  have hδe2 : δ < ε₂ := lt_of_le_of_lt (min_le_left _ _)
    ((half_lt_self (lt_min hε₁ hε₂)).trans_le (min_le_right _ _))
  let t : Ioc (0 : ℝ) 1 := ⟨δ, hδ0, hδ1⟩
  exact ⟨inr t, hU t hδe1, hV t hδe2⟩

theorem t2Space_iff : T2Space (HalfIntervalExtension X) ↔ Subsingleton X := by
  refine ⟨fun _ ↦ ?_, fun hsub ↦ ?_⟩
  · by_contra hnt
    rw [not_subsingleton_iff_nontrivial] at hnt
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ :=
      t2_separation (show inl x ≠ inl y from fun he ↦ hxy (inl_injective he))
    obtain ⟨w, hwU, hwV⟩ := disjoint_nhds_inl hUo hVo hxU hyV
    exact disjoint_left.mp hUV hwU hwV
  · refine ⟨fun a b hab ↦ ?_⟩
    induction a using cases_mem with
    | hl x =>
      induction b using cases_mem with
      | hl y => exact False.elim (hab (congrArg inl (Subsingleton.elim x y)))
      | hr t =>
        refine ⟨nhd univ (t.val / 2), inr '' {s : Ioc (0 : ℝ) 1 | t.val / 2 < s.val},
          isOpen_nhd isOpen_univ (half_pos t.property.1),
          isOpenEmbedding_inr.isOpenMap _ (isOpen_Ioi.preimage continuous_subtypeVal),
          mem_nhd_inl (mem_univ x), ⟨t, half_lt_self t.property.1, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ (⟨_, _, rfl⟩ | ⟨s, hs, rfl⟩) ⟨u, hu, he⟩
        · exact inr_ne_inl u _ he
        · change (s : ℝ) < (t : ℝ) / 2 at hs
          change (t : ℝ) / 2 < (u : ℝ) at hu
          have heq := congrArg Subtype.val (inr_injective he)
          linarith
    | hr s =>
      induction b using cases_mem with
      | hl y =>
        refine ⟨inr '' {u : Ioc (0 : ℝ) 1 | s.val / 2 < u.val}, nhd univ (s.val / 2),
          isOpenEmbedding_inr.isOpenMap _ (isOpen_Ioi.preimage continuous_subtypeVal),
          isOpen_nhd isOpen_univ (half_pos s.property.1),
          ⟨s, half_lt_self s.property.1, rfl⟩, mem_nhd_inl (mem_univ y), ?_⟩
        rw [disjoint_left]
        rintro _ ⟨u, hu, rfl⟩ (⟨_, _, he⟩ | ⟨v, hv, he⟩)
        · exact inl_ne_inr _ u he
        · change (s : ℝ) / 2 < (u : ℝ) at hu
          change (v : ℝ) < (s : ℝ) / 2 at hv
          have heq := congrArg Subtype.val (inr_injective he)
          linarith
      | hr t =>
        have hst : s ≠ t := fun h ↦ hab (congrArg inr h)
        obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := t2_separation hst
        refine ⟨inr '' U, inr '' V, isOpenEmbedding_inr.isOpenMap _ hUo,
          isOpenEmbedding_inr.isOpenMap _ hVo, ⟨s, hsU, rfl⟩, ⟨t, htV, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, he⟩
        exact disjoint_left.mp hUV hu ((inr_injective he) ▸ hv)

theorem not_t2Space [Nontrivial X] : ¬T2Space (HalfIntervalExtension X) :=
  fun h ↦ not_subsingleton X (t2Space_iff.mp h)

theorem not_regularSpace [Nontrivial X] [T1Space X] :
    ¬RegularSpace (HalfIntervalExtension X) := by
  intro _
  have : T1Space (HalfIntervalExtension X) := t1Space_iff.mpr inferInstance
  have hnt : ¬Subsingleton X := not_subsingleton_iff_nontrivial.mpr inferInstance
  exact hnt (t2Space_iff.mp (inferInstance : T2Space (HalfIntervalExtension X)))

theorem not_normalSpace [Nontrivial X] [T1Space X] : ¬NormalSpace (HalfIntervalExtension X) := by
  intro _
  have : T1Space (HalfIntervalExtension X) := t1Space_iff.mpr inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hd : Disjoint ({inl x} : Set (HalfIntervalExtension X)) {inl y} :=
    disjoint_singleton.mpr (fun he ↦ hxy (inl_injective he))
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ :=
    normal_separation isClosed_singleton isClosed_singleton hd
  obtain ⟨w, hwU, hwV⟩ := disjoint_nhds_inl hUo hVo (hxU rfl) (hyV rfl)
  exact disjoint_left.mp hUV hwU hwV

/-- The half-interval extension of a `T₁` space with two points is neither regular nor normal. -/
theorem not_regular_not_normal [Nontrivial X] [T1Space X] :
    ¬RegularSpace (HalfIntervalExtension X) ∧ ¬NormalSpace (HalfIntervalExtension X) :=
  ⟨not_regularSpace, not_normalSpace⟩

/-! ### Connectedness and local connectedness -/

private noncomputable def pathInlToInr (x : X) (r : Ioc (0 : ℝ) 1) : Path (inl x) (inr r) where
  toFun s :=
    if h : (s : ℝ) = 0 then inl x else
      inr ⟨(s : ℝ) * r.val, mul_pos (lt_of_le_of_ne s.property.1 (Ne.symm h)) r.property.1,
        (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2⟩
  continuous_toFun := by
    refine continuous_def.mpr fun U hUo ↦ isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
    have hc : Continuous (fun t : I ↦ (t : ℝ) * r.val) :=
      continuous_subtypeVal.mul continuous_const
    by_cases hs0 : (s : ℝ) = 0
    · have hs' : s = 0 := Subtype.ext hs0
      subst hs'
      have hxU : inl x ∈ U := by
        rw [mem_preimage] at hs
        split_ifs at hs
        exact hs
      obtain ⟨η, hη, hU⟩ := hUo.2.2 x hxU
      refine mem_nhds_iff.mpr
        ⟨{t : I | (t : ℝ) * r.val < η}, fun t ht ↦ ?_,
          hc.isOpen_preimage _ isOpen_Iio, ?_⟩
      · change (t : ℝ) * r.val < η at ht
        by_cases ht0 : (t : ℝ) = 0
        · rw [mem_preimage]
          split_ifs
          exact hxU
        · rw [mem_preimage]
          split_ifs
          exact hU _ ht
      · change (0 : ℝ) * r.val < η
        simpa using hη
    · have hpos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
      have hmem : (⟨(s : ℝ) * r.val, mul_pos hpos r.property.1,
          (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2⟩ :
          Ioc (0 : ℝ) 1) ∈ inr ⁻¹' U := by
        rw [mem_preimage] at hs
        split_ifs at hs
        exact hs
      obtain ⟨S, hSo, hrS⟩ := isOpen_induced_iff.mp hUo.2.1
      have hsS : (s : ℝ) * r.val ∈ S := by
        rw [← hrS] at hmem
        exact hmem
      refine mem_nhds_iff.mpr
        ⟨{t : I | 0 < (t : ℝ)} ∩ {t : I | (t : ℝ) * r.val ∈ S}, fun t ht ↦ ?_,
          (isOpen_Ioi.preimage continuous_subtypeVal).inter (hc.isOpen_preimage S hSo),
          ⟨hpos, hsS⟩⟩
      have ht0 : (t : ℝ) ≠ 0 := ht.1.ne'
      have ht' : (⟨(t : ℝ) * r.val, mul_pos ht.1 r.property.1,
          (mul_le_of_le_one_left r.property.1.le t.property.2).trans r.property.2⟩ :
          Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' S := ht.2
      rw [hrS] at ht'
      rw [mem_preimage]
      split_ifs <;> first | exact absurd ‹_› ht0 | exact ht'
  source' := by simp
  target' := by simp [one_ne_zero]

private noncomputable def pathIoc (a b : Ioc (0 : ℝ) 1) : Path a b where
  toFun s :=
    ⟨(1 - (s : ℝ)) * a.val + (s : ℝ) * b.val, by
      rcases eq_or_lt_of_le s.property.1 with hs0 | hs0
      · have hs1 : (1 - (s : ℝ)) = 1 := by linarith
        nlinarith [a.property.1, b.property.1, hs1]
      · exact add_pos_of_nonneg_of_pos
          (mul_nonneg (sub_nonneg.mpr s.property.2) a.property.1.le)
          (mul_pos hs0 b.property.1),
      by nlinarith [s.property.1, s.property.2, a.property.2, b.property.2]⟩
  continuous_toFun :=
    Continuous.subtype_mk
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)) _
  source' := by ext; simp
  target' := by ext; simp

theorem pathPreconnectedSpace : PathPreconnectedSpace (HalfIntervalExtension X) := by
  refine pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (.inr ?_)
  let r₁ : Ioc (0 : ℝ) 1 := ⟨1, zero_lt_one, le_rfl⟩
  let p₁ : HalfIntervalExtension X := inr r₁
  have to_p₁ : ∀ z : HalfIntervalExtension X, Joined z p₁ := fun z ↦ by
    induction z using cases_mem with
    | hl x => exact ⟨pathInlToInr x r₁⟩
    | hr t => exact ⟨(pathIoc t r₁).map continuous_inr⟩
  exact ⟨⟨p₁⟩, fun a b ↦ (to_p₁ a).trans (to_p₁ b).symm⟩

theorem preconnectedSpace : PreconnectedSpace (HalfIntervalExtension X) :=
  pathPreconnectedSpace.preconnectedSpace

theorem not_totallyDisconnectedSpace :
    ¬TotallyDisconnectedSpace (HalfIntervalExtension X) := by
  intro h
  have : PreconnectedSpace (HalfIntervalExtension X) := preconnectedSpace
  have hsub : (univ : Set (HalfIntervalExtension X)).Subsingleton :=
    h.isTotallyDisconnected_univ _ (subset_refl _) isPreconnected_univ
  obtain ⟨a, b, hab⟩ := exists_pair_ne (HalfIntervalExtension X)
  exact hab (hsub (mem_univ a) (mem_univ b))

theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (HalfIntervalExtension X) := by
  refine ⟨fun z ↦ ?_⟩
  rw [Filter.hasBasis_self]
  intro U hU
  obtain ⟨W, hWU, hWo, hzW⟩ := mem_nhds_iff.mp hU
  induction z using cases_mem with
  | hl x =>
    obtain ⟨ε, hε, hW⟩ := hWo.2.2 x hzW
    let δ : ℝ := min ε 1
    have hδ : 0 < δ := lt_min hε zero_lt_one
    let V : Set (HalfIntervalExtension X) := nhd (inl ⁻¹' W) δ
    have hVo : IsOpen V := isOpen_nhd hWo.1 hδ
    have hxV : inl x ∈ V := mem_nhd_inl (U := inl ⁻¹' W) (x := x) hzW
    have hVW : V ⊆ W := by
      rintro w (⟨_, hy, rfl⟩ | ⟨t, ht, rfl⟩)
      · exact hy
      · exact hW t (lt_of_lt_of_le ht (min_le_left _ _))
    let r₀ : Ioc (0 : ℝ) 1 := ⟨δ / 2, half_pos hδ, (half_lt_self hδ).le.trans (min_le_right _ _)⟩
    let anchor : HalfIntervalExtension X := inr r₀
    have anchor_mem : anchor ∈ V := .inr ⟨_, half_lt_self hδ, rfl⟩
    have join_anchor : ∀ w ∈ V, JoinedIn V w anchor := by
      intro w hw
      rcases hw with ⟨y, hy, rfl⟩ | ⟨t, ht, rfl⟩
      · refine ⟨pathInlToInr y r₀, fun s ↦ ?_⟩
        by_cases hs0 : (s : ℝ) = 0
        · change (if h : (s : ℝ) = 0 then inl y else _) ∈ V
          split_ifs
          exact .inl ⟨y, hy, rfl⟩
        · change (if h : (s : ℝ) = 0 then inl y else _) ∈ V
          split_ifs
          refine .inr ⟨_, ?_, rfl⟩
          change (s : ℝ) * (δ / 2) < δ
          exact (mul_le_of_le_one_left (half_pos hδ).le s.property.2).trans_lt (half_lt_self hδ)
      · change (t : ℝ) < δ at ht
        refine ⟨(pathIoc t r₀).map continuous_inr, fun s ↦ .inr ⟨_, ?_, rfl⟩⟩
        change (1 - (s : ℝ)) * (t : ℝ) + (s : ℝ) * (δ / 2) < δ
        rcases eq_or_lt_of_le s.property.1 with hs0 | hs0
        · rw [← hs0]
          linarith
        · have h1 : (1 - (s : ℝ)) * (t : ℝ) ≤ (1 - (s : ℝ)) * δ :=
            mul_le_mul_of_nonneg_left ht.le (sub_nonneg.mpr s.property.2)
          have h2 : (s : ℝ) * (δ / 2) < (s : ℝ) * δ :=
            mul_lt_mul_of_pos_left (half_lt_self hδ) hs0
          linarith
    refine ⟨V, hVo.mem_nhds hxV, ⟨anchor, anchor_mem, fun y hy ↦ (join_anchor y hy).symm⟩,
      hVW.trans hWU⟩
  | hr t =>
    obtain ⟨S, hSo, hrS⟩ := isOpen_induced_iff.mp hWo.2.1
    have htS : t.val ∈ S := by
      change t ∈ Subtype.val ⁻¹' S
      rw [hrS]
      exact hzW
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hSo t.val htS
    let V : Set (HalfIntervalExtension X) :=
      inr '' {r : Ioc (0 : ℝ) 1 | |r.val - t.val| < δ}
    have hVop : IsOpen {r : Ioc (0 : ℝ) 1 | |r.val - t.val| < δ} :=
      (Metric.isOpen_ball (x := t.val) (ε := δ)).preimage continuous_subtypeVal
    have hVo : IsOpen V := isOpenEmbedding_inr.isOpenMap _ hVop
    have htV : inr t ∈ V := ⟨t, by simp [hδ], rfl⟩
    have hVW : V ⊆ W := by
      rintro _ ⟨r, hr, rfl⟩
      have hrS' : r ∈ Subtype.val ⁻¹' S := hball hr
      rw [hrS] at hrS'
      exact hrS'
    refine ⟨V, hVo.mem_nhds htV, ⟨inr t, htV, fun b hb ↦ ?_⟩, hVW.trans hWU⟩
    rcases hb with ⟨r₂, hr₂, rfl⟩
    change |r₂.val - t.val| < δ at hr₂
    refine ⟨(pathIoc t r₂).map continuous_inr, fun s ↦ ⟨_, ?_, rfl⟩⟩
    change |(1 - (s : ℝ)) * t.val + (s : ℝ) * r₂.val - t.val| < δ
    have hdiff : (1 - (s : ℝ)) * t.val + (s : ℝ) * r₂.val - t.val =
        (s : ℝ) * (r₂.val - t.val) := by ring
    rw [hdiff, abs_mul, abs_of_nonneg s.property.1]
    rcases eq_or_lt_of_le s.property.1 with hs0 | hs0
    · rw [← hs0, zero_mul]
      exact hδ
    · exact (mul_lt_mul_of_pos_left hr₂ hs0).trans_le
        (mul_le_of_le_one_left hδ.le s.property.2)

instance locallyConnectedSpace : LocallyConnectedSpace (HalfIntervalExtension X) := by
  have : LocallyPathConnectedSpace (HalfIntervalExtension X) := locallyPathConnectedSpace
  infer_instance

/-- Every half-interval extension is infinite, uncountable, separable, locally connected and
locally path connected. -/
theorem basic_properties :
    ¬Finite (HalfIntervalExtension X) ∧ ¬Countable (HalfIntervalExtension X) ∧
      SeparableSpace (HalfIntervalExtension X) ∧
      LocallyConnectedSpace (HalfIntervalExtension X) ∧
      LocallyPathConnectedSpace (HalfIntervalExtension X) :=
  ⟨not_finite, not_countable, separableSpace, locallyConnectedSpace, locallyPathConnectedSpace⟩

/-- Every half-interval extension is connected, path connected and not totally disconnected. -/
theorem path_connected_properties :
    PreconnectedSpace (HalfIntervalExtension X) ∧
      PathPreconnectedSpace (HalfIntervalExtension X) ∧
      ¬TotallyDisconnectedSpace (HalfIntervalExtension X) :=
  ⟨preconnectedSpace, pathPreconnectedSpace, not_totallyDisconnectedSpace⟩

/-! ### Countability axioms -/

theorem firstCountableTopology_iff :
    FirstCountableTopology (HalfIntervalExtension X) ↔ FirstCountableTopology X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.isEmbedding.firstCountableTopology, fun _ ↦ ?_⟩
  refine ⟨fun z ↦ ?_⟩
  induction z using cases_mem with
  | hl x =>
    obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
    let v : ℕ → Set X := fun n ↦ interior (u n)
    let b : ℕ → Set (HalfIntervalExtension X) := fun n ↦ nhd (v n) (1 / ((n : ℝ) + 1))
    have hbv : ∀ n, IsOpen (v n) ∧ x ∈ v n := fun n ↦
      ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩
    have hbb : ∀ n, b n ∈ 𝓝 (inl x) := fun n ↦
      (isOpen_nhd (hbv n).1 Nat.one_div_pos_of_nat).mem_nhds (mem_nhd_inl (hbv n).2)
    have hbas : (𝓝 (inl x)).HasBasis (fun _ : ℕ ↦ True) b :=
      ⟨fun U ↦ ⟨fun hU ↦ by
        obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
        obtain ⟨ε, hε, hV⟩ := hVo.2.2 x hxV
        obtain ⟨n₁, -, hn₁⟩ := hu.toHasBasis.mem_iff.mp ((hVo.1).mem_nhds hxV)
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt hε
        refine ⟨max n₁ n₂, trivial, fun w hw ↦ hVU ?_⟩
        rcases hw with ⟨y, hy, rfl⟩ | ⟨t, ht, rfl⟩
        · exact hn₁ (interior_subset (interior_mono (hu.antitone (le_max_left n₁ n₂)) hy))
        · refine hV t (lt_of_lt_of_le ht ?_)
          exact ((one_div_le_one_div_of_le (by positivity)
            (by gcongr; exact le_max_right n₁ n₂)).trans_lt hn₂).le,
      fun ⟨n, _, hn⟩ ↦ Filter.mem_of_superset (hbb n) hn⟩⟩
    exact hbas.isCountablyGenerated
  | hr t =>
    have : FirstCountableTopology (Ioc (0 : ℝ) 1) := inferInstance
    rw [← isOpenEmbedding_inr.map_nhds_eq t]
    infer_instance

theorem secondCountableTopology_iff :
    SecondCountableTopology (HalfIntervalExtension X) ↔ SecondCountableTopology X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.isEmbedding.secondCountableTopology, fun _ ↦ ?_⟩
  let B₁ : Set (Set (HalfIntervalExtension X)) :=
    range fun p : {U : Set X // U ∈ countableBasis X} × ℕ ↦
      nhd p.1.val (1 / ((p.2 : ℝ) + 1))
  let B₂ : Set (Set (HalfIntervalExtension X)) :=
    (fun V ↦ inr '' V) '' countableBasis (Ioc (0 : ℝ) 1)
  have hB1c : B₁.Countable := by
    have : Countable {U : Set X // U ∈ countableBasis X} := (countable_countableBasis X).to_subtype
    exact countable_range _
  have hB2c : B₂.Countable := (countable_countableBasis (Ioc (0 : ℝ) 1)).image _
  refine IsTopologicalBasis.secondCountableTopology (b := B₁ ∪ B₂) ?_ (hB1c.union hB2c)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z W hzW hWo ↦ ?_
  · rintro _ (⟨⟨⟨U, hU⟩, _⟩, rfl⟩ | ⟨V, hV, rfl⟩)
    · exact isOpen_nhd (isOpen_of_mem_countableBasis hU) Nat.one_div_pos_of_nat
    · exact isOpenEmbedding_inr.isOpenMap _ (isOpen_of_mem_countableBasis hV)
  · induction z using cases_mem with
    | hl x =>
      obtain ⟨U, hU, hxU, hUW⟩ :=
        (isBasis_countableBasis X).mem_nhds_iff.mp (hWo.1.mem_nhds hzW)
      obtain ⟨ε, hε, hW⟩ := hWo.2.2 x hzW
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      refine ⟨nhd U (1 / ((n : ℝ) + 1)), .inl ⟨⟨⟨U, hU⟩, n⟩, rfl⟩, mem_nhd_inl hxU, ?_⟩
      rintro w (⟨y, hy, rfl⟩ | ⟨t, ht, rfl⟩)
      · exact hUW hy
      · exact hW t (ht.trans hn)
    | hr t =>
      obtain ⟨V, hV, htV, hVW⟩ :=
        (isBasis_countableBasis (Ioc (0 : ℝ) 1)).mem_nhds_iff.mp (hWo.2.1.mem_nhds hzW)
      exact ⟨inr '' V, .inr ⟨V, hV, rfl⟩, ⟨t, htV, rfl⟩, image_subset_iff.mpr hVW⟩

/-! ### Covering and compactness properties -/

omit [TopologicalSpace X] in
private theorem univ_eq_range_union :
    (univ : Set (HalfIntervalExtension X)) = range inl ∪ range inr := by
  ext z
  induction z using cases_mem with
  | hl x => simp
  | hr t => simp

theorem lindelofSpace_iff : LindelofSpace (HalfIntervalExtension X) ↔ LindelofSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ ?_⟩
  · rw [← isLindelof_univ_iff, ← preimage_univ (f := inl)]
    exact isClosedEmbedding_inl.isLindelof_preimage isLindelof_univ
  · rw [← isLindelof_univ_iff, univ_eq_range_union]
    exact (isLindelof_range continuous_inl).union (isLindelof_range continuous_inr)

theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (HalfIntervalExtension X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.sigmaCompactSpace, fun _ ↦ ?_⟩
  have h1 : IsSigmaCompact (range (inl : X → HalfIntervalExtension X)) := by
    rw [← image_univ]
    exact isSigmaCompact_univ.image continuous_inl
  have hIoc : SigmaCompactSpace (Ioc (0 : ℝ) 1) := by
    refine ⟨⟨fun n ↦ (Subtype.val : Ioc (0 : ℝ) 1 → ℝ) ⁻¹' Icc (1 / ((n : ℝ) + 1)) 1, ?_, ?_⟩⟩
    · intro n
      let f : Icc (1 / ((n : ℝ) + 1)) 1 → Ioc (0 : ℝ) 1 := fun t ↦
        ⟨t.val, lt_of_lt_of_le Nat.one_div_pos_of_nat t.property.1, t.property.2⟩
      have hf : Continuous f := continuous_subtypeVal.subtype_mk _
      have heq : (Subtype.val : Ioc (0 : ℝ) 1 → ℝ) ⁻¹' Icc (1 / ((n : ℝ) + 1)) 1 = range f := by
        ext t
        refine ⟨fun ht ↦ ⟨⟨t.val, ht⟩, Subtype.ext rfl⟩, ?_⟩
        rintro ⟨s, hs⟩
        rw [← hs]
        exact s.property
      change IsCompact ((Subtype.val : Ioc (0 : ℝ) 1 → ℝ) ⁻¹' Icc (1 / ((n : ℝ) + 1)) 1)
      rw [heq]
      exact isCompact_range hf
    · ext t
      simp only [mem_iUnion, mem_preimage, mem_Icc, mem_univ, iff_true]
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt t.property.1
      exact ⟨n, hn.le, t.property.2⟩
  have h2 : IsSigmaCompact (range (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X)) := by
    rw [← image_univ]
    exact isSigmaCompact_univ.image continuous_inr
  exact isSigmaCompact_univ_iff.mp (by
    rw [univ_eq_range_union, union_eq_iUnion]
    exact isSigmaCompact_iUnion (X := HalfIntervalExtension X)
      (s := fun b : Bool ↦ cond b (range inl) (range inr)) fun b ↦ by
        cases b
        · exact h2
        · exact h1)

private theorem isCompact_Ioc_ge {δ : ℝ} (hδ : 0 < δ) :
    IsCompact {t : Ioc (0 : ℝ) 1 | δ ≤ t.val} := by
  let f : Icc δ 1 → Ioc (0 : ℝ) 1 := fun t ↦ ⟨t.val, lt_of_lt_of_le hδ t.property.1, t.property.2⟩
  have heq : {t : Ioc (0 : ℝ) 1 | δ ≤ t.val} = range f := by
    ext t
    refine ⟨fun ht ↦ ⟨⟨t.val, ht, t.property.2⟩, Subtype.ext rfl⟩, ?_⟩
    rintro ⟨s, hs⟩
    rw [← hs]
    exact s.property.1
  rw [heq]
  exact isCompact_range (continuous_subtypeVal.subtype_mk _)

private theorem isCompact_inl_image_union_Ioc {K : Set X} (hK : IsCompact K) (hKne : K.Nonempty)
    {η : ℝ} (_hη : 0 < η) :
    IsCompact (inl '' K ∪ inr '' {t : Ioc (0 : ℝ) 1 | t.val ≤ η}) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  have hKcov : K ⊆ ⋃ i : ι, inl ⁻¹' U i := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (.inl ⟨x, hx, rfl⟩))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨s₁, hs₁⟩ := hK.elim_finite_subcover (fun i ↦ inl ⁻¹' U i) (fun i ↦ (hUo i).1) hKcov
  obtain ⟨x, hxK⟩ := hKne
  obtain ⟨i₀, hi₀, hxi₀⟩ := mem_iUnion₂.mp (hs₁ hxK)
  obtain ⟨ε, hε, hU₀⟩ := (hUo i₀).2.2 x hxi₀
  let δ : ℝ := min (ε / 2) 1
  have hδ0 : 0 < δ := lt_min (half_pos hε) zero_lt_one
  have hδε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hIoc_cov : {t : Ioc (0 : ℝ) 1 | δ ≤ t.val ∧ t.val ≤ η} ⊆ ⋃ i : ι, inr ⁻¹' U i :=
    fun t ht ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (.inr ⟨t, ht.2, rfl⟩))
      exact mem_iUnion.mpr ⟨i, hi⟩
  have hIcc_compact : IsCompact {t : Ioc (0 : ℝ) 1 | δ ≤ t.val ∧ t.val ≤ η} :=
    (isCompact_Ioc_ge hδ0).inter_right
      (isClosed_Iic.preimage continuous_subtypeVal)
  obtain ⟨s₂, hs₂⟩ := hIcc_compact.elim_finite_subcover (fun i ↦ inr ⁻¹' U i)
    (fun i ↦ (hUo i).2.1) hIoc_cov
  classical
  refine ⟨s₁ ∪ s₂, fun z hz ↦ ?_⟩
  rcases hz with ⟨y, hy, rfl⟩ | ⟨t, htη, rfl⟩
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs₁ hy)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left s₂ hi, hyi⟩
  · by_cases ht : t.val < δ
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_union_left s₂ hi₀, hU₀ t (ht.trans hδε)⟩
    · obtain ⟨i, hi, hti⟩ := mem_iUnion₂.mp (hs₂ ⟨not_lt.mp ht, htη⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right s₁ hi, hti⟩

private theorem isCompact_inl_image_union_range_inr {K : Set X}
    (hK : IsCompact K) (hKne : K.Nonempty) :
    IsCompact (inl '' K ∪ range (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X)) := by
  have heq : range (inr : Ioc (0 : ℝ) 1 → HalfIntervalExtension X) =
      inr '' {t : Ioc (0 : ℝ) 1 | t.val ≤ 1} := by
    ext z
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t, t.property.2, rfl⟩
    · rintro ⟨t, _, rfl⟩
      exact ⟨t, rfl⟩
  rw [heq]
  exact isCompact_inl_image_union_Ioc hK hKne zero_lt_one

theorem compactSpace_iff [Nonempty X] :
    CompactSpace (HalfIntervalExtension X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.compactSpace, fun _ ↦ ?_⟩
  rw [← isCompact_univ_iff, univ_eq_range_union, ← image_univ]
  exact isCompact_inl_image_union_range_inr isCompact_univ univ_nonempty

theorem countablyCompactSpace_iff [Nonempty X] :
    CountablyCompactSpace (HalfIntervalExtension X) ↔ CountablyCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.countablyCompactSpace, fun _ ↦ ?_⟩
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U hUo hcov ↦ ?_⟩
  have hXcov : (univ : Set X) ⊆ ⋃ n, inl ⁻¹' U n := fun x _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_univ (inl x)))
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s₁, hs₁⟩ :=
    isCountablyCompact_iff_countable_open_cover.mp CountablyCompactSpace.isCountablyCompact_univ
      (fun n ↦ inl ⁻¹' U n) (fun n ↦ (hUo n).1) hXcov
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨n₀, hn₀, hxn₀⟩ := mem_iUnion₂.mp (hs₁ (mem_univ x))
  obtain ⟨ε, hε, hU₀⟩ := (hUo n₀).2.2 x hxn₀
  let δ : ℝ := min (ε / 2) 1
  have hδ0 : 0 < δ := lt_min (half_pos hε) zero_lt_one
  have hδε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hIoc_cov : {t : Ioc (0 : ℝ) 1 | δ ≤ t.val} ⊆ ⋃ n, inr ⁻¹' U n := fun t _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_univ (inr t)))
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s₂, hs₂⟩ := (isCompact_Ioc_ge hδ0).elim_finite_subcover (fun n ↦ inr ⁻¹' U n)
    (fun n ↦ (hUo n).2.1) hIoc_cov
  classical
  refine ⟨s₁ ∪ s₂, fun z _ ↦ ?_⟩
  induction z using cases_mem with
  | hl y =>
    obtain ⟨n, hn, hyn⟩ := mem_iUnion₂.mp (hs₁ (mem_univ y))
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_left s₂ hn, hyn⟩
  | hr t =>
    by_cases ht : t.val < δ
    · exact mem_iUnion₂.mpr ⟨n₀, Finset.mem_union_left s₂ hn₀, hU₀ t (ht.trans hδε)⟩
    · obtain ⟨n, hn, htn⟩ := mem_iUnion₂.mp (hs₂ (not_lt.mp ht))
      exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_right s₁ hn, htn⟩

theorem seqCompactSpace_iff [Nonempty X] :
    SeqCompactSpace (HalfIntervalExtension X) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.seqCompactSpace, fun _ ↦ ?_⟩
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ k, ∃ x : X, u (φ k) = inl x
  · obtain ⟨φ, hφ, hx⟩ := hinf
    choose f hf using hx
    obtain ⟨x₀, -, ψ, hψ, hlim⟩ := (isSeqCompact_univ (X := X)) fun _ ↦ mem_univ _
    refine ⟨inl x₀, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have hfun : u ∘ φ ∘ ψ = fun k ↦ inl (f (ψ k)) :=
      funext fun k ↦ hf (ψ k)
    rw [hfun]
    exact continuous_inl.continuousAt.tendsto.comp hlim
  · have hcofin : ∀ᶠ n in atTop, ∃ t : Ioc (0 : ℝ) 1, u n = inr t := by
      by_contra hn
      rw [Filter.not_eventually, Filter.frequently_atTop] at hn
      have hbad : ∀ n, ∃ m ≥ n, ∃ x : X, u m = inl x := fun n ↦ by
        obtain ⟨m, hm, hnm⟩ := hn n
        cases h : u m with
        | inl x => exact ⟨m, hm, x, h⟩
        | inr t => exact False.elim (hnm ⟨t, h⟩)
      choose next hnext_ge hx using hbad
      let φ : ℕ → ℕ := Nat.rec (next 0) (fun _ prev ↦ next (prev + 1))
      have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (hnext_ge (φ n + 1))
      refine hinf ⟨φ, hφ, fun k ↦ ?_⟩
      cases k with
      | zero => exact hx 0
      | succ k => exact hx (φ k + 1)
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hcofin
    let rseq : ℕ → Ioc (0 : ℝ) 1 := fun k ↦ (hN (k + N) (Nat.le_add_left N k)).choose
    have hrseq (k : ℕ) : u (k + N) = inr (rseq k) :=
      (hN (k + N) (Nat.le_add_left N k)).choose_spec
    let v : ℕ → unitInterval := fun k ↦
      ⟨(rseq k).val, (rseq k).property.1.le, (rseq k).property.2⟩
    obtain ⟨c, -, ψ, hψ, hlim⟩ := (isSeqCompact_univ (X := unitInterval)) fun _ ↦ mem_univ _
    by_cases hc : (c : ℝ) = 0
    · obtain ⟨x₀⟩ := ‹Nonempty X›
      refine ⟨inl x₀, mem_univ _, fun k ↦ ψ k + N, ?_, ?_⟩
      · exact fun a b hab ↦ Nat.add_lt_add_right (hψ hab) N
      · rw [tendsto_nhds]
        intro U hUo hxU
        obtain ⟨ε, hε, hU⟩ := hUo.2.2 x₀ hxU
        have htend : Tendsto (fun k ↦ (v (ψ k) : ℝ)) atTop (𝓝 (0 : ℝ)) := by
          have hv_eq : (fun k ↦ (v (ψ k) : ℝ)) = Subtype.val ∘ (v ∘ ψ) := rfl
          rw [hv_eq]
          simpa [hc] using continuous_subtypeVal.continuousAt.tendsto.comp hlim
        refine (htend.eventually (Iio_mem_nhds hε)).mono fun k hk ↦ ?_
        change u (ψ k + N) ∈ U
        rw [hrseq (ψ k)]
        exact hU (rseq (ψ k)) hk
    · have hcpos : 0 < (c : ℝ) := lt_of_le_of_ne c.property.1 (Ne.symm hc)
      let c' : Ioc (0 : ℝ) 1 := ⟨c.val, hcpos, c.property.2⟩
      refine ⟨inr c', mem_univ _, fun k ↦ ψ k + N, ?_, ?_⟩
      · exact fun a b hab ↦ Nat.add_lt_add_right (hψ hab) N
      · have hrlim : Tendsto (fun k ↦ rseq (ψ k)) atTop (𝓝 c') := by
          rw [tendsto_subtype_rng]
          have hr_eq : (fun k ↦ (rseq (ψ k) : ℝ)) = Subtype.val ∘ (v ∘ ψ) := rfl
          rw [hr_eq]
          exact continuous_subtypeVal.continuousAt.tendsto.comp hlim
        have hcomp : u ∘ (fun k ↦ ψ k + N) = inr ∘ fun k ↦ rseq (ψ k) :=
          funext fun k ↦ hrseq (ψ k)
        rw [hcomp]
        exact continuous_inr.continuousAt.tendsto.comp hrlim

theorem locallyCompactSpace_iff :
    LocallyCompactSpace (HalfIntervalExtension X) ↔ LocallyCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.locallyCompactSpace, fun _ ↦ ⟨fun z U hU ↦ ?_⟩⟩
  induction z using cases_mem with
  | hl x =>
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    obtain ⟨ε, hε, hV⟩ := hVo.2.2 x hxV
    obtain ⟨K, hKm, hKU, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds x (inl ⁻¹' V) (hVo.1.mem_nhds hxV)
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.mp hKm
    let δ : ℝ := min (ε / 2) 1
    have hδ0 : 0 < δ := lt_min (half_pos hε) zero_lt_one
    have hδε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    refine ⟨inl '' K ∪ inr '' {t : Ioc (0 : ℝ) 1 | t.val ≤ δ}, ?_, ?_,
      isCompact_inl_image_union_Ioc hKc ⟨x, hWK hxW⟩ hδ0⟩
    · refine mem_nhds_iff.mpr ⟨nhd W δ, ?_, isOpen_nhd hWo hδ0, mem_nhd_inl hxW⟩
      rintro w (⟨y, hyW, rfl⟩ | ⟨t, htδ, rfl⟩)
      · exact .inl ⟨y, hWK hyW, rfl⟩
      · change (t : ℝ) < δ at htδ
        exact .inr ⟨t, show (t : ℝ) ≤ δ from htδ.le, rfl⟩
    · rintro w (⟨y, hyK, rfl⟩ | ⟨t, htδ, rfl⟩)
      · exact hVU (hKU hyK)
      · change (t : ℝ) ≤ δ at htδ
        exact hVU (hV t (lt_of_le_of_lt htδ hδε))
  | hr t =>
    have _ : LocallyCompactSpace (Ioc (0 : ℝ) 1) :=
      (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace
    obtain ⟨K, hKm, hKU, hKc⟩ := LocallyCompactSpace.local_compact_nhds t (inr ⁻¹' U)
      (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨inr '' K, isOpenEmbedding_inr.isOpenMap.image_mem_nhds hKm,
      image_subset_iff.mpr hKU, hKc.image continuous_inr⟩

theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (HalfIntervalExtension X) ↔ WeaklyLocallyCompactSpace X := by
  refine ⟨fun _ ↦ isClosedEmbedding_inl.weaklyLocallyCompactSpace, fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  induction z using cases_mem with
  | hl x =>
    obtain ⟨K, hKc, hxK⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hxK
    refine ⟨inl '' K ∪ range inr, isCompact_inl_image_union_range_inr hKc ⟨x, hUK hxU⟩, ?_⟩
    refine mem_nhds_iff.mpr ⟨nhd U 1, ?_, isOpen_nhd hUo zero_lt_one, mem_nhd_inl hxU⟩
    rintro w (⟨y, hy, rfl⟩ | ⟨t, _, rfl⟩)
    · exact .inl ⟨y, hUK hy, rfl⟩
    · exact .inr (mem_range_self t)
  | hr t =>
    let K : Set (Ioc (0 : ℝ) 1) := {s : Ioc (0 : ℝ) 1 | t.val / 2 ≤ s.val}
    have hKc : IsCompact K := isCompact_Ioc_ge (half_pos t.property.1)
    have hKnhds : K ∈ 𝓝 t := mem_nhds_iff.mpr ⟨{s : Ioc (0 : ℝ) 1 | t.val / 2 < s.val},
      fun s hs ↦ by change (t : ℝ) / 2 < (s : ℝ) at hs; exact hs.le,
      isOpen_Ioi.preimage continuous_subtypeVal, half_lt_self t.property.1⟩
    exact ⟨inr '' K, hKc.image continuous_inr, isOpenEmbedding_inr.isOpenMap.image_mem_nhds hKnhds⟩

end HalfIntervalExtension

end TopologyByExample
