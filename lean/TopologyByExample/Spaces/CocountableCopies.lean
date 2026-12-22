/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltraconnectedSupports
import all TopologyByExample.Spaces.UltraconnectedSupports
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PairLoops

/-!
# Cocountably many copies in each central neighbourhood

The projection onto the original space is continuous on every separable subspace.
Together with a pointwise specialisation this preserves fundamental groups and
singular homology while concentrating all loops near the central copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

/-- A central copy together with an outer copy indexed by each real number. -/
inductive CocountableCopies (X : Type*)
  | centre (x : X)
  | side (i : ℝ) (x : X)

namespace CocountableCopies

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

instance [Nonempty X] : Nonempty (CocountableCopies X) := Nonempty.map centre inferInstance

instance [Nonempty X] : Nontrivial (CocountableCopies X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨centre x, side 0 x, by simp⟩

instance : TopologicalSpace (CocountableCopies X) where
  IsOpen U := IsOpen (centre ⁻¹' U) ∧ (∀ i, IsOpen (side i ⁻¹' U)) ∧
    (∀ x, centre x ∈ U → ∀ i, side i x ∈ U) ∧
    (∀ x, centre x ∈ U → {i | ∃ y, side i y ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun i ↦ (hu.2.1 i).inter (hv.2.1 i),
      fun x hx i ↦ ⟨hu.2.2.1 x hx.1 i, hv.2.2.1 x hx.2 i⟩, fun x hx ↦ ?_⟩
    apply ((hu.2.2.2 x hx.1).union (hv.2.2.2 x hx.2)).mono
    rintro i ⟨y, hy⟩
    by_cases he : side i y ∈ U
    · exact Or.inr ⟨y, fun hv ↦ hy ⟨he, hv⟩⟩
    exact Or.inl ⟨y, he⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).2.1 i
    · rintro x ⟨U, hu, hx⟩ i
      exact ⟨U, hu, (hs U hu).2.2.1 x hx i⟩
    rintro x ⟨U, hu, hx⟩
    apply ((hs U hu).2.2.2 x hx).mono
    rintro i ⟨y, hy⟩
    exact ⟨y, fun h ↦ hy ⟨U, hu, h⟩⟩

/-- Continuous inclusion of the central copy. -/
def includeX : C(X, CocountableCopies X) :=
  ⟨centre, continuous_def.mpr fun _ h ↦ h.1⟩

/-- The function forgetting which copy a point belongs to. -/
def read : CocountableCopies X → X
  | centre x => x
  | side _ x => x

/-- Every point specialises to its central mate. -/
theorem jump (z : CocountableCopies X) : z ⤳ centre (read z) := by
  cases z with
  | centre x => exact specializes_rfl
  | side i x => exact specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2.1 x hx i

/-- Apply a homeomorphism on each copy. -/
def copyMap (e : X ≃ₜ Y) : CocountableCopies X → CocountableCopies Y
  | centre x => centre (e x)
  | side i x => side i (e x)

/-- Applying a homeomorphism on each copy is continuous. -/
theorem continuous_copyMap (e : X ≃ₜ Y) : Continuous (copyMap e) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage e.continuous, fun i ↦ (hu.2.1 i).preimage e.continuous,
    fun x hx i ↦ hu.2.2.1 (e x) hx i, fun x hx ↦ ?_⟩
  apply (hu.2.2.2 (e x) hx).mono
  rintro i ⟨y, hy⟩
  exact ⟨e y, hy⟩

/-- Homeomorphisms act on the copies one at a time. -/
def congr (e : X ≃ₜ Y) : CocountableCopies X ≃ₜ CocountableCopies Y where
  toFun := copyMap e
  invFun := copyMap e.symm
  left_inv := by rintro (_ | _) <;> simp [copyMap]
  right_inv := by rintro (_ | _) <;> simp [copyMap]
  continuous_toFun := continuous_copyMap e
  continuous_invFun := continuous_copyMap e.symm

private theorem side_open (i : ℝ) : IsOpen (range (side i : X → CocountableCopies X)) := by
  refine ⟨?_, fun j ↦ ?_, ?_, ?_⟩
  · convert isOpen_empty using 1
    ext
    simp only [mem_preimage, mem_range, reduceCtorEq, exists_false, mem_empty_iff_false]
  · by_cases h : j = i
    · subst j
      simp only [preimage_range, isOpen_univ]
    convert isOpen_empty using 1
    ext
    simp only [mem_preimage, mem_range, side.injEq, Ne.symm h, false_and, exists_false,
        mem_empty_iff_false]
  all_goals rintro x ⟨y, h⟩; cases h

/-- Projection is continuous after precomposition by a map from a separable space. -/
theorem read_cont [SeparableSpace Y] {f : Y → CocountableCopies X} (hf : Continuous f) :
    Continuous (read ∘ f) := by
  let A (i : ℝ) := f ⁻¹' range (side i)
  let S := {i | (A i).Nonempty}
  have hd : S.PairwiseDisjoint A := by
    intro i _ j _ h
    apply Set.disjoint_left.mpr
    rintro y ⟨a, ha⟩ ⟨b, hb⟩
    exact h (side.inj (ha.trans hb.symm)).1
  have hs : S.Countable := hd.countable_of_isOpen (fun i _ ↦ (side_open i).preimage hf)
    (fun _ h ↦ h)
  apply continuous_def.mpr
  intro U hu
  let V : Set (CocountableCopies X) := read ⁻¹' U ∪ ⋃ i ∈ Sᶜ, range (side i)
  have hv : IsOpen V := by
    refine ⟨?_, fun i ↦ ?_, ?_, fun _ _ ↦ hs.mono ?_⟩
    · convert hu using 1
      ext
      simp [V, read]
    · by_cases h : i ∈ S
      · convert hu using 1
        ext
        simp only [mem_compl_iff, preimage_union, preimage_iUnion, mem_union, mem_preimage, read,
            mem_iUnion, mem_range, side.injEq, exists_eq_right, exists_prop, h, not_true_eq_false,
            or_false, V]
      convert isOpen_univ using 1
      ext
      simp only [mem_compl_iff, preimage_union, preimage_iUnion, mem_union, mem_preimage, read,
          mem_iUnion, mem_range, side.injEq, exists_eq_right, exists_prop, h, not_false_eq_true,
          or_true, mem_univ, V]
    · intro x hx i
      exact Or.inl (show x ∈ U by simpa [V, read] using hx)
    rintro i ⟨y, hy⟩
    exact by_contra fun h ↦ hy (Or.inr (mem_iUnion₂.mpr ⟨i, h, mem_range_self y⟩))
  convert hv.preimage hf using 1
  ext y
  refine ⟨fun hy ↦ Or.inl hy, ?_⟩
  rintro (hy | hy)
  · exact hy
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hy
  exact (hi ⟨y, hm⟩).elim

private def project {x y : X} (p : Path (centre x) (centre y)) : Path x y where
  toFun := read ∘ p
  continuous_toFun := read_cont p.continuous
  source' := by rw [comp_apply, p.source]; rfl
  target' := by rw [comp_apply, p.target]; rfl

private theorem project_homotopic {x y : X} {p q : Path (centre x) (centre y)}
    (h : p.Homotopic q) : (project p).Homotopic (project q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toFun := read ∘ H
    continuous_toFun := read_cont H.continuous
    map_zero_left := fun t ↦ congrArg read (H.map_zero_left t)
    map_one_left := fun t ↦ congrArg read (H.map_one_left t)
    prop' := fun t s hs ↦ congrArg read (H.prop t s hs) }⟩

private theorem project_lift {x y : X} (p : Path (centre x) (centre y)) :
    (p.Homotopic ((project p).map includeX.continuous)) := by
  classical
  let S : Set (I × I) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  let q := (project p).map includeX.continuous
  exact ⟨{
    toFun := S.piecewise (q ∘ Prod.snd) (p ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (q.continuous.comp continuous_snd) (p.continuous.comp continuous_snd)
      fun z ↦ jump (p z.2)
    map_zero_left := fun _ ↦ by simp only [piecewise, mem_preimage, mem_singleton_iff, zero_ne_one,
        ↓reduceIte, comp_apply, Path.coe_toContinuousMap, S]
    map_one_left := fun _ ↦ by simp [S, Set.piecewise]; rfl
    prop' := by
      rintro t s (rfl | hs)
      · simp only [piecewise, comp_apply, ContinuousMap.coe_mk, Path.source,
          Path.coe_toContinuousMap, ite_eq_right_iff]
        exact fun _ ↦ rfl
      rw [mem_singleton_iff] at hs
      subst s
      simp only [piecewise, comp_apply, ContinuousMap.coe_mk, Path.target,
        Path.coe_toContinuousMap, ite_eq_right_iff]
      exact fun _ ↦ rfl }⟩

/-- The central inclusion induces an isomorphism on fundamental groups. -/
theorem fundamental (x : X) : Bijective (FundamentalGroup.map includeX x) := by
  constructor
  · rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun s t h ↦ ?_
    have he : (s.map includeX.continuous).Homotopic (t.map includeX.continuous) :=
      Quotient.exact (congrArg CategoryTheory.End.asHom h)
    exact congrArg CategoryTheory.End.of (Quotient.sound (project_homotopic he))
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun s ↦ ?_
  refine ⟨FundamentalGroup.fromPath ⟦project s⟧, ?_⟩
  exact congrArg CategoryTheory.End.of (Quotient.sound (project_lift s).symm)

/-- An outer point is joined to its central mate by a single jump. -/
def move (x : CocountableCopies X) : Path (centre (read x)) x where
  toFun := ({0} : Set I).piecewise (fun _ ↦ centre (read x)) (fun _ ↦ x)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const (fun _ ↦ jump x)
  source' := by simp only [mem_singleton_iff, piecewise_eq_of_mem]
  target' := by simp only [mem_singleton_iff, one_ne_zero, not_false_eq_true,
      piecewise_eq_of_notMem]

/-- Reading off a point gives an isomorphic fundamental group at the original point. -/
def fundamentalEquiv (z : CocountableCopies X) :
    FundamentalGroup (CocountableCopies X) z ≃* FundamentalGroup X (read z) :=
  ((MulEquiv.ofBijective _ (fundamental (read z))).trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (move z))).symm

/-- Finite fundamental groups persist. -/
theorem finite [h : FiniteFundamentalGroupSpace X] :
    FiniteFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z ↦ ?_⟩
  have := h.out (read z)
  exact Finite.of_injective _ (fundamentalEquiv z).injective

/-- If the extension is semilocally simply connected all original fundamental groups vanish. -/
theorem trivial_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  obtain ⟨S, hs, hc⟩ := h (centre x)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨i, hi⟩ : ∃ i, i ∉ {j | ∃ y, side j y ∉ U} := by
    by_contra! hall
    exact Set.not_countable_univ ((ho.2.2.2 x hx).mono fun j _ ↦ hall j)
  have hall (y : X) : side i y ∈ U := by_contra fun hn ↦ hi ⟨y, hn⟩
  have hi' : Continuous (side i : X → CocountableCopies X) :=
    continuous_def.mpr fun _ h ↦ h.2.1 i
  apply LocalHomotopy.subsingleton_of_loops
  intro p
  let A : Set I := {0, 1}
  have ha : IsClosed A := (toFinite A).isClosed
  let q : Path (centre x) (centre x) := {
    toFun := A.piecewise (centre ∘ p) (side i ∘ p)
    continuous_toFun := ha.continuous_piecewise_of_specializes
      (includeX.continuous.comp p.continuous) (hi'.comp p.continuous) (fun t ↦ jump (side i (p t)))
    source' := by simp only [piecewise, mem_insert_iff, mem_singleton_iff, zero_ne_one, or_false,
        ↓reduceIte, comp_apply, Path.source, A]
    target' := by simp [A, Set.piecewise] }
  have hq (t : I) : q t ∈ S := by
    change (if t ∈ A then centre (p t) else side i (p t)) ∈ S
    split
    · rename_i ht
      rcases show t = 0 ∨ t = 1 by simpa [A] using ht with rfl | rfl <;> simpa using hu hx
    exact hu (hall _)
  have he : project q = p := by
    apply Path.ext
    funext t
    change read (if t ∈ A then centre (p t) else side i (p t)) = p t
    split <;> rfl
  have := project_homotopic (hc q hq)
  rw [he] at this
  exact this

open CategoryTheory Convexity

variable (R : Type) [CommRing R]

private theorem simplexSecondCountable (n : ℕ) :
    SecondCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).secondCountableTopology

attribute [local instance] simplexSecondCountable

/-- Every singular homology class is the image of a class on a separable subspace. -/
theorem separable_support (n : ℕ) (x : SingularHomology R X n) :
    ∃ S : Set X, SeparableSpace S ∧ ∃ y : SingularHomology R S n,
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
  have hs : SeparableSpace S := by
    apply isSeparable_univ_iff.mp
    apply (IsSeparable.iUnion (fun s ↦ isSeparable_range (lift s).continuous)).mono
    intro y _
    obtain ⟨s, hs, t, ht⟩ := mem_iUnion₂.mp y.property
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, t, Subtype.ext ht⟩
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

open CompactReturns in
private theorem homology_injective (n : ℕ) :
    Injective (singularHomologyMap R (includeX (X := X)) n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective
    ((concreteSingularChainComplex R X).homologyπ n)).mp inferInstance
      ((singularHomologyIsoConcrete R X n).hom x)
  obtain ⟨b, hb⟩ := (zero_iff R includeX n x z hz).mp hx
  have he := zero_iff R (ContinuousMap.id X) n x z hz
  rw [singularHomologyMap_id, ModuleCat.id_apply] at he
  apply he.mpr
  refine ⟨push R read _ b, ?_⟩
  rw [on_boundary, hb, on_image R (f := ContinuousMap.id X) (fun _ ↦ rfl)]
  exact fun s _ ↦ read_cont s.continuous

private theorem homology_surjective (n : ℕ) :
    Surjective (singularHomologyMap R (includeX (X := X)) n) := by
  intro x
  obtain ⟨S, hs, y, hy⟩ := separable_support R n x
  let i : C(S, CocountableCopies X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r : C(S, X) := ⟨read ∘ i, read_cont i.continuous⟩
  have hh : i.Homotopic (includeX.comp r) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦ jump z.val
  refine ⟨singularHomologyMap R r n y, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    ← singularHomologyMap_congr_homotopic R hh]
  exact hy

/-- The central inclusion identifies singular homology in all degrees. -/
theorem homology (n : ℕ) : Bijective (singularHomologyMap R (includeX (X := X)) n) :=
  ⟨homology_injective R n, homology_surjective R n⟩

private def homEquiv (X : Type*) [TopologicalSpace X] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (CocountableCopies X) n :=
  LinearEquiv.ofBijective (singularHomologyMap R includeX n).hom (homology R n)


/-- Any path between original points extends to one between their lifts. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathPreconnectedSpace (CocountableCopies X) :=
  ⟨fun u v ↦ (show Joined (centre (read u)) u from ⟨move u⟩).symm.trans
    (((h.joined _ _).map includeX.continuous).trans ⟨move v⟩)⟩

/-- Semilocal simple connectivity forces finite fundamental groups downstairs. -/
theorem finite_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_of_semi h x; infer_instance⟩

/-- Semilocal simple connectivity forces torsion-free fundamental groups downstairs. -/
theorem torsionFree_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_of_semi h x).elim _ _⟩

/-- Torsion-free fundamental groups persist. -/
theorem torsionFreeFundamental [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z g n hn hg ↦ ?_⟩
  let e := fundamentalEquiv z
  apply e.injective
  rw [map_one]
  exact h.out (read z) (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Abelian fundamental groups persist. -/
theorem abelian [h : AbelianFundamentalGroupSpace X] :
    AbelianFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z a b ↦ ?_⟩
  apply (fundamentalEquiv z).injective
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Finite generation of fundamental groups persists. -/
theorem fgFundamental [h : FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z ↦ ?_⟩
  have := h.out (read z)
  let e := (fundamentalEquiv z).symm
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Vanishing first homology persists. -/
theorem trivialFirst [h : TrivialFirstHomologySpace X] :
    TrivialFirstHomologySpace (CocountableCopies X) := by
  have := h.out
  exact ⟨(homEquiv ℤ X 1).symm.toEquiv.subsingleton⟩

/-- Integral acyclicity persists. -/
theorem acyclic [h : AcyclicSpace X] : AcyclicSpace (CocountableCopies X) := by
  have := h.pathConnected
  have := pathConnected (X := X)
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℤ X n).symm.toEquiv.subsingleton

/-- Rational acyclicity persists. -/
theorem rational [h : RationallyAcyclicSpace X] :
    RationallyAcyclicSpace (CocountableCopies X) := by
  have := h.pathConnected
  have := pathConnected (X := X)
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℚ X n).symm.toEquiv.subsingleton

/-- Torsion-free integral homology persists. -/
theorem torsionFree [h : TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (CocountableCopies X) := by
  refine ⟨fun n y k hk hky ↦ ?_⟩
  let e := (homEquiv ℤ X n).symm
  have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
  exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)

/-- Finitely generated integral homology persists. -/
theorem fg [h : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (CocountableCopies X) := by
  obtain ⟨⟨N, hvan⟩, hfin⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hvan n hn
    exact (homEquiv ℤ X n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℤ X n)

/-- Vanishing Euler characteristic persists. -/
theorem euler [h : EulerCharacteristicZeroSpace X] :
    EulerCharacteristicZeroSpace (CocountableCopies X) := by
  obtain ⟨N, hvan, hfin, hsum⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (homEquiv ℚ X n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℚ X n)
  · convert hsum using 2 with n _
    rw [(homEquiv ℚ X n).finrank_eq]


/-- The central inclusion also detects path connectedness. -/
theorem pathConnected_iff : PathPreconnectedSpace (CocountableCopies X) ↔
    PathPreconnectedSpace X := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_⟩, fun _ ↦ pathConnected⟩
  obtain ⟨p⟩ := h.joined (centre x) (centre y)
  exact ⟨project p⟩

/-- Finiteness of fundamental groups can be read on either space. -/
theorem finite_iff : FiniteFundamentalGroupSpace (CocountableCopies X) ↔
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun _ ↦ finite⟩
  have := h.out (includeX x)
  exact Finite.of_injective _ (fundamental x).injective

/-- Torsion in fundamental groups can be read on either space. -/
theorem torsionFreeFundamental_iff : TorsionFreeFundamentalGroupSpace (CocountableCopies X) ↔
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x g n hn hg ↦ ?_⟩, fun _ ↦ torsionFreeFundamental⟩
  let e := FundamentalGroup.map includeX x
  apply (fundamental x).injective
  change e g = e 1
  rw [map_one]
  exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Commutativity of fundamental groups can be read on either space. -/
theorem abelian_iff : AbelianFundamentalGroupSpace (CocountableCopies X) ↔
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x a b ↦ ?_⟩, fun _ ↦ abelian⟩
  apply (fundamental x).injective
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Finite generation of fundamental groups can be read on either space. -/
theorem fgFundamental_iff : FinitelyGeneratedFundamentalGroupSpace (CocountableCopies X) ↔
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun _ ↦ fgFundamental⟩
  have := h.out (centre x)
  let e := fundamentalEquiv (centre x)
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Semilocal simple connectivity is equivalent to triviality of all original π₁. -/
theorem semi_iff : LocalHomotopy.SemiSimple (CocountableCopies X) ↔
    FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨finite_of_semi h, torsionFree_of_semi h⟩, fun ⟨hf, ht⟩ ↦ ?_⟩
  have := finite_iff.mpr hf
  have := torsionFreeFundamental_iff.mpr ht
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

/-- First homology vanishes simultaneously in both spaces. -/
theorem trivialFirst_iff : TrivialFirstHomologySpace (CocountableCopies X) ↔
    TrivialFirstHomologySpace X :=
  ⟨fun h ↦ have := h.out; ⟨(homEquiv ℤ X 1).toEquiv.subsingleton⟩, fun _ ↦ trivialFirst⟩

private theorem path_connected [PathConnectedSpace (CocountableCopies X)] :
    PathConnectedSpace X := by
  have := (inferInstance : Nonempty (CocountableCopies X)).map read
  have := pathConnected_iff.mp (inferInstance : PathPreconnectedSpace (CocountableCopies X))
  exact PathPreconnectedSpace.pathConnectedSpace

/-- Integral acyclicity can be read on either space. -/
theorem acyclic_iff : AcyclicSpace (CocountableCopies X) ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ acyclic⟩
  have := h.pathConnected
  refine ⟨path_connected, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℤ X n).toEquiv.subsingleton

/-- Rational acyclicity can be read on either space. -/
theorem rational_iff : RationallyAcyclicSpace (CocountableCopies X) ↔
    RationallyAcyclicSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ rational⟩
  have := h.pathConnected
  refine ⟨path_connected, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℚ X n).toEquiv.subsingleton

/-- Integral homology torsion can be read on either space. -/
theorem torsionFree_iff : TorsionFreeHomologySpace (CocountableCopies X) ↔
    TorsionFreeHomologySpace X := by
  refine ⟨fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩, fun _ ↦ torsionFree⟩
  let e := homEquiv ℤ X n
  have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
  exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)

/-- Finite generation of integral homology can be read on either space. -/
theorem fg_iff : FinitelyGeneratedHomologySpace (CocountableCopies X) ↔
    FinitelyGeneratedHomologySpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ fg⟩
  obtain ⟨⟨N, hvan⟩, hfin⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hvan n hn
    exact (homEquiv ℤ X n).toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℤ X n).symm

/-- Vanishing Euler characteristic can be read on either space. -/
theorem euler_iff : EulerCharacteristicZeroSpace (CocountableCopies X) ↔
    EulerCharacteristicZeroSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ euler⟩
  obtain ⟨N, hvan, hfin, hsum⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (homEquiv ℚ X n).toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℚ X n).symm
  · convert hsum using 2 with n _
    rw [← (homEquiv ℚ X n).finrank_eq]



/-- Cocountable copies preserve the fixed-point property for separable T₁ spaces. -/
theorem fixedPoint [SeparableSpace X] [T1Space X] [h : FixedPointProperty X] :
    FixedPointProperty (CocountableCopies X) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out _ (read_cont (hf.comp includeX.continuous))
  change read (f (centre x)) = x at hx
  cases he : f (centre x) with
  | centre y =>
    rw [he] at hx
    exact ⟨centre x, he.trans (congrArg centre hx)⟩
  | side i y =>
    rw [he] at hx
    change y = x at hx
    subst y
    have hs : f (side i x) ⤳ side i x := by
      have ht : f (side i x) ⤳ f (centre x) := (jump (side i x)).map hf
      rwa [he] at ht
    obtain ⟨z, hz⟩ := hs.mem_open (side_open i) (mem_range_self x)
    let S : Set (CocountableCopies X) := {f (side i x), side i x}
    have : Finite S := Set.toFinite S
    have hr : ContinuousOn read S :=
      continuousOn_iff_continuous_domRestrict.mpr (read_cont continuous_subtypeVal)
    have hq := specializes_iff_eq.mp (hs.map_of_continuousOn hr (by simp [S]) (by simp [S]))
    rw [← hz] at hq
    exact ⟨side i x, hz.symm.trans (congrArg (side i) hq)⟩

end CocountableCopies

end TopologyByExample
