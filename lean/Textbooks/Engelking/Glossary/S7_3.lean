module

public import Engelking.Glossary.S7_2

@[expose] public section

/-!
# Glossary for Engelking, Section 7.3 (Dimension theory of metrizable spaces, with the Appendix on simplices)

Conventions (see `docs/glossary/7.3.md` for the plain-English version):
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6). Item ids refer to `items/7.3.json`.
* The dimensions `ind`, `Ind`, `dim`, the order `ord`/`OrderLE`, and the covers, refinements, local finiteness,
  σ-local finiteness and frontier notions are those of §§1.1, 1.5, 3.1, 4.4, 7.1, and are not redefined here.
  Metrizability is `IsMetrizable` (§4.1), metrics on sets are `IsMetric` (§4.1), and `weight` is §1.1.
* Metrics are functions `ρ : X → X → ℝ` (`IsMetric ρ`), as in §4.1. The diameter `δ(A)` with respect to a
  function `ρ` is `diamWith ρ A`, a supremum of values. For a Mathlib metric it agrees with `Metric.diam`
  (bridge `diamWith_dist_eq`).
* The simplices of the Appendix live in `ℝⁿ = Fin n → ℝ` with the Euclidean metric `euclideanDist`, which is the
  metric used for the mesh. A simplex is given by its vertices `a : Fin (m + 1) → (Fin n → ℝ)`; the book's notions
  (linear independence in the affine sense, faces, barycentres, subdivisions) are stated with these vertices.
* Families of simplexes (a simplicial subdivision, the barycentric subdivision) are unindexed `Set (Set (Fin n → ℝ))`,
  each member being its own index (decision D1). The book's subdivisions are finite, which is part of
  `IsSimplicialSubdivision`.
* The "cover of S" in the definition of a simplicial subdivision is read as the equality `⋃₀ P = S`
  (see the notes in `docs/glossary/7.3.md`).
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Metrics and diameters -/

/-- Engelking 7.3.D.non-Archimedean: a metric `ρ` on a set `X` is *non-Archimedean* (an *ultrametric*) if
`ρ(x,z) ≤ max [ρ(x,y), ρ(y,z)]` for all `x, y, z`. -/
def IsNonArchimedean {X : Type*} (ρ : X → X → ℝ) : Prop :=
  IsMetric ρ ∧ ∀ x y z : X, ρ x z ≤ max (ρ x y) (ρ y z)

/-- Engelking 7.3.D.non-Archimedean (bridge): the distance of a metric space is non-Archimedean exactly when
the space is an ultrametric space in Mathlib's sense (`IsUltrametricDist`). -/
theorem isNonArchimedean_dist_iff {X : Type*} [MetricSpace X] :
    IsNonArchimedean (dist : X → X → ℝ) ↔ IsUltrametricDist X := by
  constructor
  · intro h
    exact ⟨fun x y z => h.2 x y z⟩
  · intro h
    refine ⟨⟨⟨fun x => dist_self x, fun x y => dist_nonneg, fun x y => dist_comm x y,
      fun x y z => dist_triangle x y z⟩, fun x y hxy => dist_eq_zero.1 hxy⟩, ?_⟩
    exact fun x y z => IsUltrametricDist.dist_triangle_max x y z

/-- Engelking 7.3.1 (`δ(U)`): the diameter `δ_ρ(A)` of a set `A` with respect to a function `ρ`, that is, the
supremum of the values `ρ(x,y)` for `x, y ∈ A`. -/
noncomputable def diamWith {X : Type*} (ρ : X → X → ℝ) (A : Set X) : ℝ :=
  sSup ((fun p : X × X => ρ p.1 p.2) '' (A ×ˢ A))

/-- Engelking 7.3.1 (`δ(U)`, bridge): for a metric space, the diameter `δ(A)` defined by the metric is Mathlib's
`Metric.diam A`. -/
theorem diamWith_dist_eq {X : Type*} [MetricSpace X] (A : Set X) :
    diamWith (dist : X → X → ℝ) A = Metric.diam A := by
  unfold diamWith
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simp
  by_cases hb : Bornology.IsBounded A
  · have hbdd : BddAbove ((fun p : X × X => dist p.1 p.2) '' (A ×ˢ A)) := by
      obtain ⟨C, hC⟩ := Metric.isBounded_iff.1 hb
      refine ⟨C, ?_⟩
      rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
      exact hC hp1 hp2
    apply le_antisymm
    · refine csSup_le ⟨_, ⟨(a, a), Set.mk_mem_prod ha ha, rfl⟩⟩ ?_
      rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
      exact Metric.dist_le_diam_of_mem hb hp1 hp2
    · apply Metric.diam_le_of_forall_dist_le
      · apply Real.sSup_nonneg
        rintro _ ⟨p, _, rfl⟩
        exact dist_nonneg
      · intro x hx y hy
        exact le_csSup hbdd ⟨(x, y), ⟨hx, hy⟩, rfl⟩
  · have hS : ¬ BddAbove ((fun p : X × X => dist p.1 p.2) '' (A ×ˢ A)) := by
      rintro ⟨M, hM⟩
      apply hb
      refine Metric.isBounded_iff.2 ⟨M, fun x hx y hy => ?_⟩
      exact hM (Set.mem_image_of_mem _ (Set.mk_mem_prod hx hy))
    rw [Real.sSup_of_not_bddAbove hS, Metric.diam_eq_zero_of_unbounded hb]

/-- Engelking 7.3.App.def-mesh (Euclidean distance): the Euclidean distance `ρ(x,y) = (∑ (xᵢ - yᵢ)²)^{1/2}`
on `ℝⁿ = Fin n → ℝ`. -/
noncomputable def euclideanDist {n : ℕ} (x y : Fin n → ℝ) : ℝ :=
  Real.sqrt (∑ i, (x i - y i) ^ 2)

/-- Engelking 7.3.1 (`ord` of an unindexed family): the order `ord 𝓐` of an unindexed family `𝓐 : Set (Set X)`,
i.e. of the indexed family in which each member is its own index (D1). -/
noncomputable def ordSet {X : Type*} (𝓐 : Set (Set X)) : WithTop ℤ :=
  ord (fun U : 𝓐 => (U : Set X))

/-! ## Baire spaces -/

/-- Engelking 4.2.D.baire-space (used in 7.3.14, 7.3.15): the Baire space `B(𝔪)`, the product of countably many
copies of the discrete space `D(𝔪)` of cardinality `𝔪`, i.e. `ℕ → DiscreteSpace 𝔪` with the product topology. -/
abbrev BaireSpaceOfWeight (m : Cardinal.{u}) : Type u := ℕ → DiscreteSpace m

/-! ## Simplices in `ℝⁿ` (Appendix to §7.3) -/

/-- Engelking 7.3.App.def-linind: points `x₀, …, x_m` of `ℝⁿ` are *linearly independent* (in the affine sense)
if `∑ tⱼ xⱼ = 0` and `∑ tⱼ = 0` imply `tⱼ = 0` for all `j`. -/
def IsLinIndepPoints {n m : ℕ} (x : Fin (m + 1) → (Fin n → ℝ)) : Prop :=
  ∀ t : Fin (m + 1) → ℝ, ∑ j, t j • x j = 0 → ∑ j, t j = 0 → ∀ j, t j = 0

/-- Engelking 7.3.App.def-linind (bridge): the affine-sense independence of points of `ℝⁿ` is Mathlib's
`AffineIndependent ℝ`. -/
theorem isLinIndepPoints_iff_affineIndependent {n m : ℕ} (x : Fin (m + 1) → (Fin n → ℝ)) :
    IsLinIndepPoints x ↔ AffineIndependent ℝ x := by
  rw [affineIndependent_iff_of_fintype]
  constructor
  · intro h w hw1 hw2 i
    have hw2' := hw2
    rw [Finset.weightedVSub_eq_linear_combination _ hw1] at hw2'
    exact h w hw2' hw1 i
  · intro h t h1 h2 j
    refine h t h2 ?_ j
    rw [Finset.weightedVSub_eq_linear_combination _ h2]
    exact h1

/-- Engelking 7.3.App.def-simplex: the `m`-dimensional simplex `a₀a₁…a_m` spanned by points `a₀, …, a_m`, i.e.
the set of all `x = ∑ λⱼ aⱼ` with `∑ λⱼ = 1` and `λⱼ ≥ 0`. -/
def simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) : Set (Fin n → ℝ) :=
  {x | ∃ t : Fin (m + 1) → ℝ, ∑ j, t j = 1 ∧ (∀ j, 0 ≤ t j) ∧ x = ∑ j, t j • a j}

/-- Engelking 7.3.App.def-simplex (bridge): the simplex spanned by `a` is the convex hull of the points `a j`. -/
theorem simplexSpan_eq_convexHull {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    simplexSpan a = convexHull ℝ (Set.range a) := by
  classical
  rw [convexHull_range_eq_exists_affineCombination]
  ext x
  constructor
  · rintro ⟨t, h1, h2, rfl⟩
    refine ⟨Finset.univ, t, fun i _ => h2 i, h1, ?_⟩
    rw [Finset.affineCombination_eq_linear_combination _ _ _ h1]
  · rintro ⟨s, w, hw0, hw1, rfl⟩
    refine ⟨fun j => if j ∈ s then w j else 0, ?_, ?_, ?_⟩
    · simpa [Finset.sum_ite_mem] using hw1
    · intro j
      by_cases hj : j ∈ s
      · simp [hj, hw0 j hj]
      · simp [hj]
    · rw [Finset.affineCombination_eq_linear_combination _ _ _ hw1]
      simp [Finset.sum_ite_mem]

/-- Engelking 7.3.App.def-simplex (faces and vertices): `T` is a face of the simplex `S`, that is, `S = a₀…a_m`
for linearly independent points `a`, and `T = a_{i₀}…a_{i_k}` for distinct indices `i₀, …, i_k ≤ m`
(a simplex is its own face; the vertices are the faces `{a_j}`). -/
def IsFaceOf {n : ℕ} (T S : Set (Fin n → ℝ)) : Prop :=
  ∃ (m : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)), IsLinIndepPoints a ∧ S = simplexSpan a ∧
    ∃ (k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e ∧ T = simplexSpan (a ∘ e)

/-- Engelking 7.3.App.def-simplex: `S` is an `m`-dimensional simplex for some `m`: `S = a₀…a_m` with
linearly independent `a₀, …, a_m`. -/
def IsSimplex {n : ℕ} (S : Set (Fin n → ℝ)) : Prop :=
  ∃ (m : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)), IsLinIndepPoints a ∧ S = simplexSpan a

/-- Engelking 7.3.App.def-simplex: `v` is a vertex of the simplex `S`, i.e. `{v}` is a `0`-dimensional face of `S`. -/
def IsVertexOf {n : ℕ} (v : Fin n → ℝ) (S : Set (Fin n → ℝ)) : Prop :=
  IsFaceOf {v} S

/-- Engelking 7.3.App.def-simplex (bridge): a simplex is exactly a convex hull of affinely independent points
(Mathlib's `AffineIndependent ℝ` and `convexHull ℝ`). -/
theorem isSimplex_iff_convexHull {n : ℕ} (S : Set (Fin n → ℝ)) :
    IsSimplex S ↔ ∃ (m : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)),
      AffineIndependent ℝ a ∧ S = convexHull ℝ (Set.range a) := by
  unfold IsSimplex
  simp only [simplexSpan_eq_convexHull, isLinIndepPoints_iff_affineIndependent]

/-- Engelking 7.3.App.def-barycentric-coords: `t` are the barycentric coordinates of the point `x` with respect to
the points `a₀, …, a_m`: `x = ∑ tⱼ aⱼ`, `∑ tⱼ = 1`, `tⱼ ≥ 0`. -/
def IsBarycentricCoordsOf {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (x : Fin n → ℝ)
    (t : Fin (m + 1) → ℝ) : Prop :=
  ∑ j, t j = 1 ∧ (∀ j, 0 ≤ t j) ∧ x = ∑ j, t j • a j

/-- Engelking 7.3.App.def-barycentric-coords (bridge): `x` lies in the simplex `a₀…a_m` iff it has barycentric
coordinates with respect to `a₀, …, a_m`. -/
theorem mem_simplexSpan_iff_exists_barycentricCoordsOf {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (x : Fin n → ℝ) : x ∈ simplexSpan a ↔ ∃ t, IsBarycentricCoordsOf a x t :=
  Iff.rfl

/-- Engelking 7.3.App.def-barycentric-coords (uniqueness, stated as following from linear independence): the
barycentric coordinates of a point are unique when the vertices are linearly independent. -/
theorem IsBarycentricCoordsOf.unique {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {x : Fin n → ℝ} {t s : Fin (m + 1) → ℝ} (ht : IsBarycentricCoordsOf a x t)
    (hs : IsBarycentricCoordsOf a x s) : t = s := by
  funext j
  have h1 : ∑ i, (t i - s i) • a i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    rw [← ht.2.2, ← hs.2.2, sub_self]
  have h2 : ∑ i, (t i - s i) = 0 := by
    rw [Finset.sum_sub_distrib, ht.1, hs.1, sub_self]
  have := ha (fun i => t i - s i) h1 h2 j
  linarith

/-- Engelking 7.3.App.def-barycenter: the barycentre `b(S)` of the simplex with vertices `a₀, …, a_m`,
`b = (1/(m+1)) (a₀ + … + a_m)`. -/
noncomputable def barycenterOf {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) : Fin n → ℝ :=
  ∑ j, (((m : ℝ) + 1)⁻¹) • a j

/-- Engelking 7.3.App.def-barycenter: `p` is the barycentre of the simplex `S`, i.e. `S = a₀…a_m` for linearly
independent points `a` and `p = b(S) = (1/(m+1))(a₀ + … + a_m)`. -/
def IsBarycenterOfSimplex {n : ℕ} (S : Set (Fin n → ℝ)) (p : Fin n → ℝ) : Prop :=
  ∃ (m : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)), IsLinIndepPoints a ∧ S = simplexSpan a ∧ p = barycenterOf a

/-- Engelking 7.3.App.def-mesh: the mesh of a family `P` of simplexes, the largest of the diameters `δ(S)` of its
members (decision D1: the family is unindexed). Diameters use the Euclidean metric `euclideanDist`. -/
noncomputable def simplicialMesh {n : ℕ} (P : Set (Set (Fin n → ℝ))) : ℝ :=
  sSup ((fun S : Set (Fin n → ℝ) => diamWith euclideanDist S) '' P)

/-- Engelking 7.3.App.def-simplicial-subdivision: `P` is a simplicial subdivision of the simplex `S`: `P` is a
finite family of simplexes which covers `S` (read as `⋃ P = S`), any two members either are disjoint or meet in a
common face of both, and all faces of members of `P` belong to `P`. -/
def IsSimplicialSubdivision {n : ℕ} (S : Set (Fin n → ℝ)) (P : Set (Set (Fin n → ℝ))) : Prop :=
  IsSimplex S ∧ P.Finite ∧ (∀ T ∈ P, IsSimplex T) ∧ ⋃₀ P = S ∧
    (∀ T ∈ P, ∀ T' ∈ P, T ∩ T' = ∅ ∨ (IsFaceOf (T ∩ T') T ∧ IsFaceOf (T ∩ T') T')) ∧
    (∀ T ∈ P, ∀ F : Set (Fin n → ℝ), IsFaceOf F T → F ∈ P)

/-- Engelking 7.3.App.def-barycentric-subdivision (Theorem 2 and its definition): `T` is one of the simplexes
`b(S₀) b(S₁) … b(S_k)` for a strictly decreasing chain `S₀ ⊋ S₁ ⊋ … ⊋ S_k` of faces of `S`. The family of all such
simplexes is the barycentric subdivision of `S`. -/
def IsBarycentricSubdivisionSimplex {n : ℕ} (S T : Set (Fin n → ℝ)) : Prop :=
  ∃ (k : ℕ) (F : Fin (k + 1) → Set (Fin n → ℝ)) (b : Fin (k + 1) → (Fin n → ℝ)),
    (∀ i, IsFaceOf (F i) S) ∧ (∀ i j, i < j → F j ⊂ F i) ∧ (∀ i, IsBarycenterOfSimplex (F i) (b i)) ∧
      T = simplexSpan b

/-- Engelking 7.3.App.def-barycentric-subdivision (the `l`-th barycentric subdivision): the family of simplexes
of the `l`-th barycentric subdivision of `S`. Stage `0` is `{S}`, and stage `j + 1` is the union, over the
simplexes `R` of stage `j`, of the barycentric subdivisions of `R` (Engelking's `(j+1)`-th subdivision). So stage `1`
is the barycentric subdivision of `S`. -/
def barycentricIterate {n : ℕ} (S : Set (Fin n → ℝ)) : ℕ → Set (Set (Fin n → ℝ))
  | 0 => {S}
  | j + 1 => {T | ∃ R ∈ barycentricIterate S j, IsBarycentricSubdivisionSimplex R T}

end Engelking
