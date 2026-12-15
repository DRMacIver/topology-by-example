/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.CategoryTheory.Groupoid.FreeGroupoidOfCategory
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Slices.FiniteT0.VanKampenLocalSystem

/-!
# The fundamental groupoid of a preorder with the upper set topology

Let `X` be a preorder carrying the upper set topology (the open sets are the upper sets), for
example `WithUpperSet P`. For `a ≤ b` the path `canonicalPath` stays at `a` at time `0` and
moves to `b` at all positive times. These paths form a functor from `X`, viewed as a category,
to the fundamental groupoid of `X`, and hence a functor `toFundamentalGroupoid` from the free
groupoid on `X`.

The main result is that `toFundamentalGroupoid` is an equivalence of groupoids
(`isEquivalence_toFundamentalGroupoid`): it is bijective on objects, full because every path
is a composite of paths inside the contractible open sets `Ici c`, and faithful by a holonomy
argument with a locally constant transition system on the cover by the sets `Ici c`. In
particular the fundamental group at `x` is the vertex group of the free groupoid at `x`
(`fundamentalGroupMulEquiv`). No finiteness is needed.

## Main declarations

* `canonicalPath`, `canonicalFunctor`, `toFundamentalGroupoid`;
* `fullyFaithfulToFundamentalGroupoid`, `isEquivalence_toFundamentalGroupoid`;
* `fundamentalGroupMulEquiv`, and `withUpperSetFundamentalGroupMulEquiv` for `WithUpperSet P`;
* `nonempty_hom_of_preconnectedSpace`: in a preconnected space all objects of the free groupoid
  are connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u

section Simply

variable {X : Type u} [TopologicalSpace X]

/-- Two paths with the same ends that lie in a simply connected subset are homotopic. -/
theorem homotopic_of_range_subset {U : Set X} [SimplyConnectedSpace U] {x y : X}
    (p q : Path x y) (hp : range p ⊆ U) (hq : range q ⊆ U) : p.Homotopic q := by
  let restrict (r : Path x y) (hr : range r ⊆ U) :
      Path (⟨x, hp ⟨0, p.source⟩⟩ : U) ⟨y, hp ⟨1, p.target⟩⟩ :=
    { toFun := fun t ↦ ⟨r t, hr (mem_range_self t)⟩
      continuous_toFun := r.continuous.subtype_mk _
      source' := Subtype.ext r.source
      target' := Subtype.ext r.target }
  have hr (r : Path x y) (hr : range r ⊆ U) :
      (restrict r hr).map continuous_subtypeVal = r := Path.ext (funext fun _ ↦ rfl)
  have h := (SimplyConnectedSpace.paths_homotopic (restrict p hp) (restrict q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩
  rwa [hr p hp, hr q hq] at h

end Simply

section Retraction

variable {C : Type*} [Groupoid C] (x₀ : C)

open Classical in
/-- The element of the vertex group at `x₀` attached to an arrow of a groupoid: its conjugate
back to `x₀` along chosen arrows if it lies in the component of `x₀`, and `1` otherwise. -/
def retractionValue {u v : C} (f : u ⟶ v) : End x₀ :=
  if h : Nonempty (x₀ ⟶ u) then
    End.of (h.some ≫ f ≫ inv (Nonempty.some (⟨h.some ≫ f⟩ : Nonempty (x₀ ⟶ v))))
  else 1

/-- The value of `retractionValue` on the component of `x₀`. -/
theorem retractionValue_of_nonempty {u v : C} (f : u ⟶ v) (h : Nonempty (x₀ ⟶ u)) :
    retractionValue x₀ f =
      End.of (h.some ≫ f ≫ inv (Nonempty.some (⟨h.some ≫ f⟩ : Nonempty (x₀ ⟶ v)))) :=
  dite_eq_left h

/-- The value of `retractionValue` off the component of `x₀`. -/
theorem retractionValue_of_not_nonempty {u v : C} (f : u ⟶ v) (h : ¬ Nonempty (x₀ ⟶ u)) :
    retractionValue x₀ f = 1 :=
  dite_eq_right h

/-- `retractionValue` sends identities to `1`. -/
theorem retractionValue_id (u : C) : retractionValue x₀ (𝟙 u) = 1 := by
  by_cases h : Nonempty (x₀ ⟶ u)
  · rw [retractionValue_of_nonempty x₀ _ h]
    ext
    simp
  · exact retractionValue_of_not_nonempty x₀ _ h

/-- `retractionValue` is multiplicative, in the order of `Function.comp`. -/
theorem retractionValue_comp {u v w : C} (f : u ⟶ v) (g : v ⟶ w) :
    retractionValue x₀ (f ≫ g) = retractionValue x₀ g * retractionValue x₀ f := by
  by_cases hu : Nonempty (x₀ ⟶ u)
  · have hv : Nonempty (x₀ ⟶ v) := ⟨hu.some ≫ f⟩
    rw [retractionValue_of_nonempty x₀ _ hu, retractionValue_of_nonempty x₀ _ hu,
      retractionValue_of_nonempty x₀ _ hv]
    ext
    simp
  · have hv : ¬ Nonempty (x₀ ⟶ v) := fun ⟨p⟩ ↦ hu ⟨p ≫ inv f⟩
    rw [retractionValue_of_not_nonempty x₀ _ hu, retractionValue_of_not_nonempty x₀ _ hu,
      retractionValue_of_not_nonempty x₀ _ hv, one_mul]

/-- The functor from a groupoid to its vertex group at `x₀` that conjugates arrows of the
component of `x₀` back to `x₀` along chosen arrows, and sends every other arrow to `1`. -/
def vertexRetraction : C ⥤ SingleObj (End x₀) where
  obj _ := SingleObj.star _
  map f := retractionValue x₀ f
  map_id u := retractionValue_id x₀ u
  map_comp f g := retractionValue_comp x₀ f g

/-- On the vertex group itself, `retractionValue` is conjugation by a fixed loop. -/
theorem retractionValue_self (h : x₀ ⟶ x₀) :
    retractionValue x₀ h =
      End.of ((⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some ≫ h ≫
        inv (⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some) :=
  retractionValue_of_nonempty x₀ h ⟨𝟙 x₀⟩

/-- `retractionValue` is injective on the vertex group at `x₀`. -/
theorem eq_one_of_retractionValue_eq_one {h : x₀ ⟶ x₀} (h1 : retractionValue x₀ h = 1) :
    h = 𝟙 x₀ := by
  rw [retractionValue_self] at h1
  set s := (⟨𝟙 x₀⟩ : Nonempty (x₀ ⟶ x₀)).some
  have h2 : s ≫ h ≫ inv s = 𝟙 x₀ := congrArg End.asHom h1
  calc h = inv s ≫ (s ≫ h ≫ inv s) ≫ s := by simp
    _ = 𝟙 x₀ := by rw [h2]; simp

end Retraction

section ChartValue

variable {X : Type u} [Preorder X] (x₀ : FreeGroupoid X)

open Classical in
/-- The value of `retractionValue` on the generator `c ≤ z` of the free groupoid, and `1`
when `c ≰ z`. -/
def chartValue (c z : X) : End x₀ :=
  if h : c ≤ z then retractionValue x₀ (FreeGroupoid.homMk (homOfLE h)) else 1

/-- `chartValue` along a chain `c ≤ z ≤ z'`. -/
theorem chartValue_of_le_of_le {c z z' : X} (h : c ≤ z) (h' : z ≤ z') :
    chartValue x₀ c z' =
      retractionValue x₀ (FreeGroupoid.homMk (homOfLE h')) * chartValue x₀ c z := by
  rw [chartValue, dite_eq_left (h.trans h'), chartValue, dite_eq_left h,
    show FreeGroupoid.homMk (homOfLE (h.trans h')) =
      FreeGroupoid.homMk (homOfLE h) ≫ FreeGroupoid.homMk (homOfLE h') from
      (FreeGroupoid.of X).map_comp _ _, retractionValue_comp]

/-- `chartValue` vanishes on the diagonal. -/
theorem chartValue_self (z : X) : chartValue x₀ z z = 1 := by
  rw [chartValue, dite_eq_left le_rfl, show FreeGroupoid.homMk (homOfLE (le_refl z)) =
    𝟙 (FreeGroupoid.mk z) from (FreeGroupoid.of X).map_id z, retractionValue_id]

end ChartValue

variable {X : Type u} [Preorder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The path from `a` to `b ≥ a` that is `a` at time `0` and `b` at every positive time. -/
def canonicalPath {a b : X} (h : a ≤ b) : Path a b where
  toFun := ({0} : Set I).piecewise (fun _ ↦ a) (fun _ ↦ b)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes continuous_const
    continuous_const (fun _ ↦ Topology.IsUpperSet.specializes_iff_le.mpr h)
  source' := by simp
  target' := by simp

/-- The canonical path from `a` stays in `Ici a`. -/
theorem range_canonicalPath_subset {a b : X} (h : a ≤ b) : range (canonicalPath h) ⊆ Ici a := by
  rintro _ ⟨t, rfl⟩
  by_cases ht : t = 0
  · simp [canonicalPath, ht]
  · simp [canonicalPath, ht, h]

/-- Two paths with the same ends inside a principal upper set are homotopic. -/
theorem homotopic_of_range_subset_Ici (c : X) {x y : X} (p q : Path x y) (hp : range p ⊆ Ici c)
    (hq : range q ⊆ Ici c) : p.Homotopic q := by
  have := contractibleSpace_Ici c
  exact homotopic_of_range_subset p q hp hq

/-- The functor from a preorder, as a category, to its fundamental groupoid, sending `a ≤ b` to
the class of `canonicalPath`. -/
def canonicalFunctor : X ⥤ FundamentalGroupoid X where
  obj a := FundamentalGroupoid.mk a
  map f := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (canonicalPath f.le))
  map_id a := by
    refine Quotient.sound (homotopic_of_range_subset_Ici a _ _
      (range_canonicalPath_subset _) ?_)
    rw [Path.refl_range]
    simp
  map_comp {a b c} f g := by
    change Path.Homotopic.Quotient.mk _ =
      Path.Homotopic.Quotient.mk ((canonicalPath f.le).trans (canonicalPath g.le))
    refine Quotient.sound (homotopic_of_range_subset_Ici a _ _
      (range_canonicalPath_subset _) ?_)
    rw [Path.trans_range]
    exact union_subset (range_canonicalPath_subset _)
      ((range_canonicalPath_subset _).trans (Ici_subset_Ici.mpr f.le))

/-- The canonical functor sends `a ≤ b` to the class of the canonical path. -/
theorem canonicalFunctor_map {a b : X} (f : a ⟶ b) :
    canonicalFunctor.map f =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (canonicalPath f.le)) :=
  rfl

/-- The functor from the free groupoid of a preorder to its fundamental groupoid. -/
def toFundamentalGroupoid : FreeGroupoid X ⥤ FundamentalGroupoid X :=
  FreeGroupoid.lift canonicalFunctor

/-- `toFundamentalGroupoid` is the identity on objects. -/
@[simp]
theorem toFundamentalGroupoid_obj (a : X) :
    toFundamentalGroupoid.obj (FreeGroupoid.mk a) = FundamentalGroupoid.mk a :=
  rfl

/-- `toFundamentalGroupoid` extends the canonical functor. -/
@[simp]
theorem toFundamentalGroupoid_map_homMk {a b : X} (f : a ⟶ b) :
    toFundamentalGroupoid.map (FreeGroupoid.homMk f) = canonicalFunctor.map f :=
  FreeGroupoid.lift_map_homMk _ f

/-- The principal upper sets are open. -/
theorem isOpen_Ici_of_isUpperSet (c : X) : IsOpen (Ici c) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici c)

/-! ### Fullness -/

/-- Every arrow of the fundamental groupoid comes from the free groupoid. -/
theorem toFundamentalGroupoid_map_surjective {a b : FreeGroupoid X}
    (f : toFundamentalGroupoid.obj a ⟶ toFundamentalGroupoid.obj b) :
    ∃ g : a ⟶ b, toFundamentalGroupoid.map g = f := by
  have hU : (⋃ c : X, Ici c) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, le_rfl⟩
  refine fundamentalGroupoid_openCover_induction (fun c : X ↦ Ici c) isOpen_Ici_of_isUpperSet hU
    (P := fun {x y} f ↦ ∃ g : FreeGroupoid.mk x.as ⟶ FreeGroupoid.mk y.as,
      toFundamentalGroupoid.map g = f) ?_ ?_ ?_ f
  · intro x
    exact ⟨𝟙 _, toFundamentalGroupoid.map_id _⟩
  · rintro x y z f g ⟨f', rfl⟩ ⟨g', rfl⟩
    exact ⟨f' ≫ g', toFundamentalGroupoid.map_comp _ _⟩
  · intro c a b γ hγ
    have ha : c ≤ a := hγ ⟨0, γ.source⟩
    have hb : c ≤ b := hγ ⟨1, γ.target⟩
    have key : toFundamentalGroupoid.map (FreeGroupoid.homMk (homOfLE ha)) ≫
        FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) =
        toFundamentalGroupoid.map (FreeGroupoid.homMk (homOfLE hb)) := by
      rw [toFundamentalGroupoid_map_homMk, toFundamentalGroupoid_map_homMk]
      change Path.Homotopic.Quotient.mk ((canonicalPath ha).trans γ) =
        Path.Homotopic.Quotient.mk _
      refine Quotient.sound (homotopic_of_range_subset_Ici c _ _ ?_
        (range_canonicalPath_subset _))
      rw [Path.trans_range]
      exact union_subset (range_canonicalPath_subset _) hγ
    refine ⟨inv (FreeGroupoid.homMk (homOfLE ha)) ≫ FreeGroupoid.homMk (homOfLE hb), ?_⟩
    rw [Functor.map_comp, Functor.map_inv]
    exact (IsIso.inv_comp_eq _).mpr key.symm

/-! ### Faithfulness -/

section Faithful

variable (x₀ : FreeGroupoid X) [TopologicalSpace (End x₀)] [DiscreteTopology (End x₀)]

/-- The locally constant transition system on the cover by the sets `Ici c` whose holonomy
realises `vertexRetraction`. -/
def transitionSystem : DiscreteTransitionSystem X X (End x₀) where
  chart c := Ici c
  open_chart := isOpen_Ici_of_isUpperSet
  index z := z
  mem_chart_index z := le_refl z
  transition c c' z := (chartValue x₀ c' z)⁻¹ * chartValue x₀ c z
  transition_self _ _ _ := inv_mul_cancel _
  transition_comp _ _ _ _ _ := by simp [mul_assoc]
  continuousOn_transition c c' z hz := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := (chartValue x₀ c' z)⁻¹ * chartValue x₀ c z))
      |>.congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_Ici_of_isUpperSet z).mem_nhds (le_refl z)] with z' hz'
    rw [chartValue_of_le_of_le x₀ hz.1 hz', chartValue_of_le_of_le x₀ hz.2 hz']
    simp [mul_assoc]

/-- The holonomy of `transitionSystem` recovers `vertexRetraction`. -/
theorem toFundamentalGroupoid_comp_holonomy :
    toFundamentalGroupoid ⋙ (transitionSystem x₀).holonomy = vertexRetraction x₀ := by
  apply FreeGroupoid.lift_unique'
  apply Functor.hext (fun _ ↦ Subsingleton.elim _ _)
  intro a b f
  apply heq_of_eq
  change ((transitionSystem x₀).holonomy.map
    (toFundamentalGroupoid.map (FreeGroupoid.homMk f)) : End x₀) =
      (vertexRetraction x₀).map (FreeGroupoid.homMk f)
  rw [toFundamentalGroupoid_map_homMk, canonicalFunctor_map]
  refine ((transitionSystem x₀).holonomy_of_range_subset_chart _ a
    (range_canonicalPath_subset f.le)).trans ?_
  change (chartValue x₀ b b)⁻¹ * chartValue x₀ a b *
    ((chartValue x₀ a a)⁻¹ * chartValue x₀ a a) = _
  rw [inv_mul_cancel, mul_one, chartValue_self, inv_one, one_mul, chartValue, dite_eq_left f.le]
  rfl

end Faithful

/-- `toFundamentalGroupoid` is injective on arrows. -/
theorem toFundamentalGroupoid_map_injective {a b : FreeGroupoid X} {f g : a ⟶ b}
    (h : toFundamentalGroupoid.map f = toFundamentalGroupoid.map g) : f = g := by
  let _ : TopologicalSpace (End a) := ⊥
  have : DiscreteTopology (End a) := ⟨rfl⟩
  have hk : toFundamentalGroupoid.map (f ≫ inv g) = 𝟙 _ := by
    rw [Functor.map_comp, Functor.map_inv, h, IsIso.hom_inv_id]
  have h1 : retractionValue a (f ≫ inv g) = 1 := by
    change (vertexRetraction a).map (f ≫ inv g) = (1 : End a)
    rw [← toFundamentalGroupoid_comp_holonomy a, Functor.comp_map, hk,
      CategoryTheory.Functor.map_id]
    rfl
  have h3 : f ≫ inv g = 𝟙 a := eq_one_of_retractionValue_eq_one a h1
  calc f = (f ≫ inv g) ≫ g := by simp
    _ = g := by rw [h3, Category.id_comp]

/-! ### The equivalence -/

instance : (toFundamentalGroupoid (X := X)).Full :=
  ⟨toFundamentalGroupoid_map_surjective⟩

instance : (toFundamentalGroupoid (X := X)).Faithful :=
  ⟨toFundamentalGroupoid_map_injective⟩

instance : (toFundamentalGroupoid (X := X)).EssSurj :=
  ⟨fun x ↦ ⟨FreeGroupoid.mk x.as, ⟨Iso.refl _⟩⟩⟩

/-- The free groupoid of a preorder is equivalent to its fundamental groupoid in the upper set
topology. -/
instance isEquivalence_toFundamentalGroupoid :
    (toFundamentalGroupoid (X := X)).IsEquivalence where

/-- `toFundamentalGroupoid` is fully faithful. -/
def fullyFaithfulToFundamentalGroupoid : (toFundamentalGroupoid (X := X)).FullyFaithful :=
  .ofFullyFaithful _

/-- The fundamental group of a preorder with the upper set topology is the vertex group of its
free groupoid. -/
def fundamentalGroupMulEquiv (x : X) :
    FundamentalGroup X x ≃* End (FreeGroupoid.mk x) :=
  (fullyFaithfulToFundamentalGroupoid.mulEquivEnd (FreeGroupoid.mk x)).symm

/-- The inverse of `fundamentalGroupMulEquiv` is induced by `toFundamentalGroupoid`. -/
theorem fundamentalGroupMulEquiv_symm_apply (x : X) (g : End (FreeGroupoid.mk x)) :
    ((fundamentalGroupMulEquiv x).symm g).asHom = toFundamentalGroupoid.map g.asHom :=
  rfl

/-- In a preconnected preorder with the upper set topology, any two objects of the free
groupoid are joined by an arrow. -/
theorem nonempty_hom_of_preconnectedSpace [PreconnectedSpace X] (x y : X) :
    Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y) := by
  let S : Set X := {y | Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)}
  have hup : IsUpperSet S := fun _ _ h ⟨p⟩ ↦ ⟨p ≫ FreeGroupoid.homMk (homOfLE h)⟩
  have hlow : IsLowerSet S := fun _ _ h ⟨p⟩ ↦ ⟨p ≫ inv (FreeGroupoid.homMk (homOfLE h))⟩
  have hS : IsClopen S := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hy : y ∈ S := by
    rw [hS.eq_univ ⟨x, ⟨𝟙 _⟩⟩]
    exact mem_univ y
  exact hy

/-- The fundamental group of `WithUpperSet P` is the vertex group of the free groupoid of
`P`. -/
def withUpperSetFundamentalGroupMulEquiv {P : Type u} [Preorder P] (x : P) :
    FundamentalGroup (WithUpperSet P) (WithUpperSet.toUpperSet x) ≃* End (FreeGroupoid.mk x) :=
  fundamentalGroupMulEquiv (X := WithUpperSet P) (WithUpperSet.toUpperSet x)

end TopologyByExample.FinitePoset
