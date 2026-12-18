/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteSuspension
import all TopologyByExample.Theorems.BinaryHomology

/-!
# A star of spaces attached to an isolated point

Each branch retracts from the star, and finitely many branches suffice
to support each singular homology class. The real projective plane gives
an example with the fixed-point property, vanishing positive rational
homology and infinitely generated first integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Function Convexity
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every singular homology class is the image of a class on a compact subspace. -/
theorem compact_support_singularHomology (R : Type) [CommRing R] (n : ℕ)
    (x : SingularHomology R X n) :
    ∃ S : Set X, IsCompact S ∧ ∃ y : SingularHomology R S n,
      singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ n y = x := by
  classical
  let K := concreteSingularChainComplex R X
  let e := singularHomologyIsoConcrete R X n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ n)).mp inferInstance (e.hom x)
  let c : ConcreteChain R X n := K.iCycles n z
  let S := ⋃ s ∈ c.support, range s
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hm : ∀ s ∈ c.support, ∀ t, s t ∈ S := fun s hs t ↦
    mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩
  let lift (s : {s // s ∈ c.support}) : C(StdSimplex ℝ (Fin (n + 1)), S) :=
    ⟨fun t ↦ ⟨s.val t, hm _ s.property t⟩, s.val.continuous.subtype_mk (hm _ s.property)⟩
  have hs : IsCompact S :=
    c.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  let L := concreteSingularChainComplex R S
  let φ : L ⟶ K := concreteSingularChainMap R i
  let d : ConcreteChain R S n :=
    ∑ s ∈ c.support.attach, Finsupp.single (lift s) (c s.val)
  have hd : (φ.f n) d = c := by
    change concreteMapChain R i n d = c
    simp only [d, map_sum, concreteMapChain_single]
    have he : ∀ s, i.comp (lift s) = s.val := fun s ↦ ContinuousMap.ext fun _ ↦ rfl
    simp_rw [he]
    rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
    exact Finsupp.sum_single c
  have hd₀ : (L.sc n).g d = 0 := by
    let q := (ComplexShape.down ℕ).next n
    have hi : Injective (φ.f q) := Finsupp.mapDomain_injective fun s t h ↦
      ContinuousMap.ext fun u ↦ Subtype.ext (ContinuousMap.congr_fun h u)
    apply hi
    rw [map_zero]
    change (L.d n q ≫ φ.f q) d = 0
    rw [← φ.comm, ConcreteCategory.comp_apply, hd]
    change (K.iCycles n ≫ K.d n q) z = 0
    rw [HomologicalComplex.iCycles_d]
    rfl
  let t := (L.sc n).moduleCatCyclesIso.inv ⟨d, hd₀⟩
  have ht : L.iCycles n t = d := by
    change (L.sc n).iCycles t = _
    unfold t
    rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
    rfl
  have he : HomologicalComplex.cyclesMap φ n t = z := by
    apply (ModuleCat.mono_iff_injective (K.iCycles n)).mp inferInstance
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i,
      ConcreteCategory.comp_apply, ht]
    exact hd
  let g := singularHomologyIsoConcrete R S n
  refine ⟨S, hs, g.inv (L.homologyπ n t), ?_⟩
  apply (ModuleCat.mono_iff_injective e.hom).mp inferInstance
  rw [← hz, ← ConcreteCategory.comp_apply, singularHomologyMap,
    singularHomologyIsoConcrete_naturality, ConcreteCategory.comp_apply]
  change HomologicalComplex.homologyMap φ n (g.hom (g.inv (L.homologyπ n t))) = _
  rw [← ConcreteCategory.comp_apply g.inv, Iso.inv_hom_id, ModuleCat.id_apply,
    ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply, he]

/-- A central point with branches indexed by pairs of natural numbers and marked points. -/
inductive PointStar (X : Type*)
  | hub
  | branch (i : ℕ × X) (x : X)

namespace PointStar

instance : Nonempty (PointStar X) := ⟨hub⟩

instance [Nonempty X] : Nontrivial (PointStar X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨hub, branch (0, x) x, by simp⟩

instance : TopologicalSpace (PointStar X) where
  IsOpen U := (∀ i, IsOpen (branch i ⁻¹' U)) ∧ (∀ i, branch i i.2 ∈ U → hub ∈ U)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := ⟨fun i ↦ (hu.1 i).inter (hv.1 i),
    fun i h ↦ ⟨hu.2 i h.1, hv.2 i h.2⟩⟩
  isOpen_sUnion _ hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1 i
    · rintro i ⟨u, hu, hi⟩
      exact ⟨u, hu, (hs u hu).2 i hi⟩

/-- Apply a homeomorphism to each point and each marked point. -/
def map (e : X ≃ₜ Y) : PointStar X → PointStar Y
  | hub => hub
  | branch i x => branch (i.1, e i.2) (e x)

/-- Continuity of the map on stars. -/
theorem continuous_map (e : X ≃ₜ Y) : Continuous (map e) :=
  continuous_def.mpr fun _ h ↦ ⟨fun i ↦ (h.1 (i.1, e i.2)).preimage e.continuous,
    fun i ↦ h.2 (i.1, e i.2)⟩

/-- The construction is invariant under homeomorphisms. -/
def congr (e : X ≃ₜ Y) : PointStar X ≃ₜ PointStar Y where
  toFun := map e
  invFun := map e.symm
  left_inv := by rintro (_ | ⟨⟨i,p⟩, x⟩) <;> simp [map]
  right_inv := by rintro (_ | ⟨⟨i,p⟩, x⟩) <;> simp [map]
  continuous_toFun := continuous_map _
  continuous_invFun := continuous_map _

/-- Branch inclusion. -/
def inc (i : ℕ × X) : C(X, PointStar X) :=
  ⟨branch i, continuous_def.mpr fun _ h ↦ h.1 i⟩

/-- Each marked point is a specialisation of the hub. -/
theorem jump (i : ℕ × X) : hub ⤳ branch i i.2 :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2 i

open Classical in
/-- Projection onto a branch. -/
def project (i : ℕ × X) : PointStar X → X
  | hub => i.2
  | branch j x => if j = i then x else i.2

omit [TopologicalSpace X] in
/-- Projecting an included point recovers it. -/
@[simp] theorem project_self (i : ℕ × X) (x : X) : project i (branch i x) = x := by
  simp only [project, ↓reduceIte]

/-- Projection onto a branch, bundled as a continuous map. -/
def retract (i : ℕ × X) : C(PointStar X, X) := by
  refine ⟨project i, continuous_def.mpr fun U hu ↦ ⟨fun j ↦ ?_, fun j hj ↦ ?_⟩⟩
  · change IsOpen ((project i ∘ branch j) ⁻¹' U)
    apply hu.preimage
    by_cases h : j = i
    · subst j
      simp only [comp_def, project_self]
      exact continuous_id
    simp only [comp_def, project, h, ite_false]
    exact continuous_const
  · change project i (branch j j.2) ∈ U at hj
    change i.2 ∈ U
    by_cases h : j = i
    · subst j
      simpa only [project_self] using hj
    simpa only [project, h, ↓reduceIte] using hj

/-- Every branch is a retract. -/
theorem leftInverse (i : ℕ × X) : LeftInverse (retract i) (inc i) := project_self i

/-- The star of a path connected space is path connected. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathConnectedSpace (PointStar X) := by
  classical
  have hmain : ∀ z : PointStar X, Joined hub z := by
    rintro (_ | ⟨i, x⟩)
    · exact .refl _
    let p : Path hub (branch i i.2) := {
      toFun := ({1} : Set I).piecewise (fun _ ↦ branch i i.2) (fun _ ↦ hub)
      continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
        continuous_const continuous_const fun _ ↦ jump i
      source' := by simp only [mem_singleton_iff, zero_ne_one, not_false_eq_true,
          piecewise_eq_of_notMem]
      target' := by simp }
    exact Joined.trans ⟨p⟩ ((h.joined _ _).map (inc i).continuous)
  exact ⟨inferInstance, fun x y ↦ (hmain x).symm.trans (hmain y)⟩

private theorem branch_closed [T1Space X] (i : ℕ × X) (x : X) :
    IsClosed ({branch i x} : Set (PointStar X)) := by
  refine isOpen_compl_iff.mp ⟨fun j ↦ ?_, fun _ _ ↦ by simp⟩
  by_cases he : j = i
  · subst j
    convert (isClosed_singleton (x := x)).isOpen_compl using 1
    ext
    simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, branch.injEq,
        true_and]
  convert isOpen_univ using 1
  ext
  simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, branch.injEq, he,
      false_and, not_false_eq_true, mem_univ]

/-- The fixed-point property passes to the star of a T₁ space. -/
theorem fixedPoint [T1Space X] [h : FixedPointProperty X] :
    FixedPointProperty (PointStar X) := by
  refine ⟨fun f hf ↦ ?_⟩
  cases he : f hub with
  | hub => exact ⟨hub, he⟩
  | branch i x =>
    have hi : f (branch i i.2) = branch i x := by
      have hs := (jump i).map hf
      rw [he] at hs
      exact hs.mem_closed (branch_closed i x) rfl
    obtain ⟨y, hy⟩ := h.out _ ((retract i).continuous.comp (hf.comp (inc i).continuous))
    change project i (f (branch i y)) = y at hy
    refine ⟨branch i y, ?_⟩
    by_cases h : y = i.2
    · subst y
      rw [hi, project_self] at hy
      rw [hi, hy]
    cases he' : f (branch i y) with
    | hub =>
      rw [he'] at hy
      exact (h hy.symm).elim
    | branch j z =>
      rw [he'] at hy
      by_cases hej : j = i
      · subst j
        rw [project_self] at hy
        rw [hy]
      simp only [project, hej, ↓reduceIte, Ne.symm h] at hy


/-- The open spoke consisting of one branch and the hub. -/
def spoke (i : ℕ × X) : Set (PointStar X) := insert hub (range (branch i))

omit [TopologicalSpace X] in
private theorem mem_spoke (i j : ℕ × X) (x : X) : branch i x ∈ spoke j ↔ i = j := by
  simp only [spoke, mem_insert_iff, reduceCtorEq, mem_range, eq_comm, branch.injEq,
      exists_and_left, ↓existsAndEq, and_true, false_or]

private theorem open_spoke (i : ℕ × X) : IsOpen (spoke i) := by
  refine ⟨fun j ↦ ?_, fun _ _ ↦ mem_insert _ _⟩
  by_cases he : j = i
  · convert isOpen_univ using 1
    ext
    simp only [he, mem_preimage, mem_spoke, mem_univ]
  convert isOpen_empty using 1
  ext
  simp only [mem_preimage, mem_spoke, he, mem_empty_iff_false]

private theorem single_vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X n)) (i : ℕ × X) :
    Subsingleton (SingularHomology R (spoke i) n) := by
  let c : C(X, spoke i) :=
    ⟨fun x ↦ ⟨branch i x, (mem_spoke i i x).mpr rfl⟩, (inc i).continuous.subtype_mk _⟩
  let r : C(spoke i, X) := (retract i).comp ⟨Subtype.val, continuous_subtypeVal⟩
  have hh : (ContinuousMap.id (spoke i)).Homotopic (c.comp r) := by
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    rw [subtype_specializes_iff]
    change z.val ⤳ branch i (project i z.val)
    rcases z with ⟨z, rfl | ⟨x, rfl⟩⟩
    · exact jump i
    simpa only [project_self] using (specializes_rfl (x := branch i x))
  have hl : LeftInverse (singularHomologyMap R c n).hom (singularHomologyMap R r n).hom := by
    intro x
    change (singularHomologyMap R r n ≫ singularHomologyMap R c n) x = x
    rw [← singularHomologyMap_comp, ← singularHomologyMap_congr_homotopic R hh,
      singularHomologyMap_id, ModuleCat.id_apply]
  exact hl.injective.subsingleton

/-- Homology vanishes on a union of two open sets if it vanishes on each
set in that degree and the intersection consists of a single point. -/
theorem union_vanish (R : Type) [CommRing R] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (huv : U ∪ V = univ)
    [Subsingleton (U ∩ V : Set X)] [Nonempty (U ∩ V : Set X)] (n : ℕ)
    (hU : Subsingleton (SingularHomology R U (n + 1)))
    (hV : Subsingleton (SingularHomology R V (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  let f := mayerVietorisBoundary R hu hv huv n
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  have hd : f x = 0 := by
    let r := ContinuousMap.const U (Classical.arbitrary (U ∩ V : Set X))
    have hi := CWComplexes.split_linear R (mvInclUVToU U V) r
      (fun _ ↦ Subsingleton.elim _ _) n
    apply hi.injective
    rw [map_zero]
    have hg : mayerVietorisIn R U V n (f x) = 0 :=
      (mayerVietoris_exact_left R hu hv huv n _).mpr ⟨x, rfl⟩
    exact congrArg Prod.fst hg
  obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right R hu hv huv n x).mp hd
  rw [show y = 0 from Subsingleton.elim _ _, map_zero]


private def region (F : Finset (ℕ × X)) : Set (PointStar X) :=
  insert hub (⋃ i ∈ F, spoke i)

omit [TopologicalSpace X] in
private theorem mem_region (F : Finset (ℕ × X)) (i : ℕ × X) (x : X) :
    branch i x ∈ region F ↔ i ∈ F := by
  simp only [region, mem_insert_iff, reduceCtorEq, mem_iUnion, mem_spoke, exists_prop,
      exists_eq_right', false_or]

private theorem open_region (F : Finset (ℕ × X)) : IsOpen (region F) := by
  have h : IsOpen ({hub} : Set (PointStar X)) := by
    refine ⟨fun i ↦ ?_, fun _ _ ↦ rfl⟩
    convert isOpen_empty using 1
    ext
    simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
  exact h.union (isOpen_biUnion fun i _ ↦ open_spoke i)

private theorem finite_vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) (F : Finset (ℕ × X)) :
    Subsingleton (SingularHomology R (region F) (n + 1)) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    rw [show region (∅ : Finset (ℕ × X)) = {hub} by simp [region]]
    exact CWComplexes.contractible_singularHomology_subsingleton R (by omega)
  | @insert i F hi ih =>
    have he : region (insert i F) = spoke i ∪ region F := by
      ext z
      cases z with
      | hub => simp only [region, Finset.mem_insert, spoke, iUnion_iUnion_eq_or_left, mem_union,
          mem_insert_iff, mem_range, reduceCtorEq, exists_false, or_false, mem_iUnion, exists_prop,
          and_true, Prod.exists, true_or, insert_eq_of_mem, union_insert]
      | branch j y => simp only [mem_region, Finset.mem_insert, mem_union, mem_spoke]
    rw [he]
    let r : (spoke i ∪ region F : Set (PointStar X)) → PointStar X := Subtype.val
    have hr : IsEmbedding r := IsEmbedding.subtypeVal
    have hu := hr.homeomorphOfSubsetRange (s := spoke i)
      (by rw [show range r = spoke i ∪ region F from Subtype.range_val]; exact subset_union_left)
    have hv := hr.homeomorphOfSubsetRange (s := region F)
      (by rw [show range r = spoke i ∪ region F from Subtype.range_val]; exact subset_union_right)
    have hl : Subsingleton (SingularHomology R (spoke i) (n + 1)) := single_vanish R _ h i
    let S := r ⁻¹' spoke i ∩ r ⁻¹' region F
    have hs : Nonempty S := ⟨⟨⟨hub, Or.inl (mem_insert _ _)⟩, mem_insert _ _, mem_insert _ _⟩⟩
    have hz (z : S) : z.val.val = hub := by
      have h₁ : z.val.val ∈ spoke i := z.property.1
      have h₂ : z.val.val ∈ region F := z.property.2
      generalize z.val.val = y at *
      cases y with
      | hub => rfl
      | branch j x =>
        obtain rfl := (mem_spoke _ _ _).mp h₁
        exact (hi ((mem_region _ _ _).mp h₂)).elim
    have ht : Subsingleton S := ⟨fun x y ↦
      Subtype.ext (Subtype.ext ((hz x).trans (hz y).symm))⟩
    exact union_vanish R ((open_spoke i).preimage hr.continuous)
      ((open_region F).preimage hr.continuous)
      (by rw [← preimage_union]; exact eq_univ_of_forall fun z ↦ z.property) n
      (Homeomorph.singularHomologyEquiv R hu (n + 1)).toEquiv.subsingleton
      (Homeomorph.singularHomologyEquiv R hv (n + 1)).toEquiv.subsingleton

private theorem compact_region [Nonempty X] (K : Set (PointStar X)) (hk : IsCompact K) :
    ∃ F : Finset (ℕ × X), K ⊆ region F := by
  have hc : K ⊆ ⋃ i, spoke i := by
    rintro (_ | ⟨i, x⟩) _
    · exact mem_iUnion.mpr ⟨(0, Classical.arbitrary X), mem_insert _ _⟩
    exact mem_iUnion.mpr ⟨i, (mem_spoke _ _ _).mpr rfl⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ open_spoke hc
  exact ⟨F, fun z hz ↦ Or.inr (hF hz)⟩

/-- Vanishing in a positive degree passes from a nonempty space to its star. -/
theorem vanish [Nonempty X] (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) :
    Subsingleton (SingularHomology R (PointStar X) (n + 1)) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨S, hs, y, rfl⟩ := compact_support_singularHomology R _ x
  obtain ⟨F, hF⟩ := compact_region S hs
  let a : C(S, region F) := ⟨inclusion hF, continuous_inclusion hF⟩
  let b : C(region F, PointStar X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change singularHomologyMap R (b.comp a) (n + 1) y = 0
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply,
    (finite_vanish R n h F).elim (singularHomologyMap R a (n + 1) y) 0, map_zero]

/-- Rational acyclicity passes to the star. -/
theorem rational [h : RationallyAcyclicSpace X] : RationallyAcyclicSpace (PointStar X) := by
  have := h.pathConnected
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish ℚ n (h.vanish _ hn)

/-- Integral acyclicity passes to the star. -/
theorem acyclic [h : AcyclicSpace X] : AcyclicSpace (PointStar X) := by
  have := h.pathConnected
  refine ⟨pathConnected, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ n => exact vanish ℤ n (h.vanish _ hn)


private theorem projection_zero (R : Type) [CommRing R] (n : ℕ) {F : Finset (ℕ × X)}
    {K : Set (PointStar X)} (hk : K ⊆ region F) {i : ℕ × X} (hi : i ∉ F)
    (y : SingularHomology R K (n + 1)) :
    singularHomologyMap R (retract i) (n + 1)
      (singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (n + 1) y) = 0 := by
  let a : C(K, ({i.2} : Set X)) := ContinuousMap.const _ ⟨i.2, rfl⟩
  let b : C(({i.2} : Set X), X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let c : C(K, PointStar X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : (retract i).comp c = b.comp a := by
    ext z
    change project i z.val = i.2
    have hz := hk z.property
    cases hz' : z.val with
    | hub => rfl
    | branch j x =>
      rw [hz'] at hz
      have hji : j ≠ i := fun h ↦ hi (h ▸ (mem_region F j x).mp hz)
      simp only [project, hji, ↓reduceIte]
  have ht : Subsingleton (SingularHomology R ({i.2} : Set X) (n + 1)) :=
    CWComplexes.contractible_singularHomology_subsingleton R (by omega)
  change singularHomologyMap R (retract i) _ (singularHomologyMap R c _ y) = 0
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he,
    singularHomologyMap_comp, ConcreteCategory.comp_apply,
    ht.elim (singularHomologyMap R a (n + 1) y) 0, map_zero]

/-- Finitely generated homology of the star in a positive degree forces
vanishing in that degree for the original nonempty space. -/
theorem trivial_of_finite [Nonempty X] (R : Type) [CommRing R] (n : ℕ)
    (h : Module.Finite R (SingularHomology R (PointStar X) (n + 1))) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  classical
  obtain ⟨S, hs⟩ := h.fg_top
  choose K hk hl using fun x : SingularHomology R (PointStar X) (n + 1) ↦
    compact_support_singularHomology R _ x
  obtain ⟨F, hF⟩ := compact_region (⋃ x ∈ S, K x)
    (S.finite_toSet.isCompact_biUnion fun x _ ↦ hk x)
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  let g := (singularHomologyMap R (retract i) (n + 1)).hom
  have hh : (⊤ : Submodule R (SingularHomology R (PointStar X) (n + 1))) ≤ LinearMap.ker g := by
    rw [← hs]
    apply Submodule.span_le.mpr
    intro x hx
    obtain ⟨y, hy⟩ := hl x
    change g x = 0
    rw [← hy]
    have hK : K x ⊆ region F := fun t ht ↦ hF (mem_iUnion₂.mpr ⟨x, hx, ht⟩)
    exact projection_zero R n hK hi y
  have hi' : Surjective g := (CWComplexes.split_linear R _ _ (leftInverse i) (n + 1)).surjective
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨y, rfl⟩ := hi' x
  exact LinearMap.mem_ker.mp (hh (show y ∈ ⊤ from trivial))

/-- Finite generation of total homology forces trivial first homology downstairs. -/
theorem trivial_of_fg [Nonempty X] (h : FinitelyGeneratedHomologySpace (PointStar X)) :
    TrivialFirstHomologySpace X := ⟨trivial_of_finite ℤ 0 (h.fg 1)⟩

/-- Finite generation of fundamental groups forces trivial first homology downstairs. -/
theorem trivial_of_fg_pi1 [Nonempty X] [PathPreconnectedSpace X]
    (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) : TrivialFirstHomologySpace X := by
  have := pathConnected (X := X)
  have := h.out hub
  exact ⟨trivial_of_finite ℤ 0 (moduleFinite_firstHomology_of_fg_pi1 (hub : PointStar X))⟩


/-- Trivial first homology passes to the star. -/
theorem trivialFirst [Nonempty X] [h : TrivialFirstHomologySpace X] :
    TrivialFirstHomologySpace (PointStar X) := ⟨vanish ℤ 0 h.out⟩

/-- On a path connected input, the star has bounded, finitely generated
integral homology precisely for acyclic inputs. -/
theorem fg_iff [Nonempty X] [PathPreconnectedSpace X] :
    FinitelyGeneratedHomologySpace (PointStar X) ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩, fun h ↦ ?_⟩
  · cases n with
    | zero => omega
    | succ n => exact trivial_of_finite ℤ n (h.fg _)
  · have := acyclic (X := X)
    exact CWComplexes.acyclic_finitelyGeneratedHomology

open CWComplexes in
/-- A rationally acyclic space has Euler characteristic one, cancelling
the Euler characteristic of a figure-eight in the sum. -/
theorem figureEight_sum {Z : Type} [TopologicalSpace Z] [h : RationallyAcyclicSpace Z] :
    EulerCharacteristicZeroSpace (Z ⊕ FigureEight) := by
  have := h.pathConnected
  have hf : ∀ n, Module.Finite ℚ (SingularHomology ℚ Z n) := by
    rintro (_ | n)
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    have := h.vanish (n + 1) (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  have hg : ∀ n, Module.Finite ℚ (SingularHomology ℚ FigureEight n) := by
    rintro (_ | (_ | n))
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    · apply Module.finite_of_finrank_pos
      rw [Bouquet.finrank_singularHomology_rat_one_figureEight]
      decide
    have : Subsingleton (SingularHomology ℚ FigureEight (n + 2)) :=
      Bouquet.singularHomology_ge_two_subsingleton ℚ (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  refine ⟨2, fun n hn ↦ (sub_sum_iff ℚ n).mpr
    ⟨h.vanish n (by omega), Bouquet.singularHomology_ge_two_subsingleton ℚ hn⟩,
    fun n ↦ (fg_sum_iff ℚ n).mpr ⟨hf n, hg n⟩, ?_⟩
  change chi (Z ⊕ FigureEight) 2 = 0
  rw [chi_sum 2 hf hg]
  unfold chi
  have := h.vanish 1 le_rfl
  have h1 : Module.finrank ℚ (SingularHomology ℚ Z 1) = 0 := Module.finrank_zero_of_subsingleton
  rw [Finset.sum_range_succ _ 1, Finset.sum_range_one, Finset.sum_range_succ _ 1,
    Finset.sum_range_one, (pathConnectedSingularHomologyZeroEquiv ℚ (X := Z)).finrank_eq,
    (pathConnectedSingularHomologyZeroEquiv ℚ (X := FigureEight)).finrank_eq,
    Bouquet.finrank_singularHomology_rat_one_figureEight,
    h1]
  norm_num

/-- The projective plane star plus a figure-eight has zero Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace (PointStar RealProjectivePlane ⊕ FigureEight) := by
  have := CWManifolds.realProjectivePlane_rationallyAcyclic
  have := rational (X := RealProjectivePlane)
  exact figureEight_sum

end PointStar

end TopologyByExample
