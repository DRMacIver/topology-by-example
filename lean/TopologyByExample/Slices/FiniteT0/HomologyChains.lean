/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Slices.FiniteT0.Lefschetz

/-!
# The order complex inside the singular chains of a finite space

Let `P` be a partial order carrying the upper-set topology (the open sets are the upper sets), for
example a finite T₀ space with its specialization order. A chain `x₀ < x₁ < ⋯ < xₙ` of `P` gives a
singular `n`-simplex of `P`: a point `t` of the standard simplex goes to `x_j`, where `j` is the
largest index with `t_j > 0`. This map is continuous because open sets are upper sets, and its
`i`-th face is the singular simplex of the chain with `x_i` removed. Sending each chain to its
simplex is therefore a chain map from the (non-augmented) rational chain complex of the order
complex of `P` to the singular chain complex of `P` (`OrderHomology.comparison`). It is natural for
strictly monotone continuous maps (`OrderHomology.comparison_naturality`).

This chain map is the classical comparison between the order complex of a finite space and its
singular chains, due to McCord (*Singular homology groups and homotopy groups of finite
topological spaces*, Duke Math. J. 33 (1966), not checked against the source); see also Barmak,
*Algebraic Topology of Finite Topological Spaces and Applications*, Lecture Notes in Math. 2032,
§1.4 (not checked against the source). That it is a quasi-isomorphism is proved in
`TopologyByExample.Slices.FiniteT0.HomologyGluing`.

## Main definitions

* `OrderHomology.Chain.vertex`: the points of a chain in increasing order.
* `OrderHomology.simplex`: the singular simplex of a chain.
* `OrderHomology.orderChainComplex`: the rational chain complex of the order complex, with the
  chains of `n + 1` points in degree `n`.
* `OrderHomology.orderChainMap`: the chain map induced by a strictly monotone map.
* `OrderHomology.comparison`: the chain map from order chains to concrete singular chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

universe u

/-! ### Subspaces of upper-set topologies -/

/-- A subspace of a space with the upper-set topology carries the upper-set topology of the
induced order. -/
instance isUpperSet_subtype {Y : Type u} [Preorder Y] [TopologicalSpace Y]
    [Topology.IsUpperSet Y] (W : Set Y) : Topology.IsUpperSet W := by
  refine ⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨O, hO, rfl⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hO).preimage fun _ _ h ↦ h
  · intro hU
    refine ⟨upperClosure (Subtype.val '' U),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (upperClosure _).upper, ?_⟩
    ext w
    simp only [mem_preimage, SetLike.mem_coe, mem_upperClosure, mem_image]
    constructor
    · rintro ⟨_, ⟨v, hv, rfl⟩, h⟩
      exact hU (show v ≤ w from h) hv
    · intro hw
      exact ⟨w, ⟨w, hw, rfl⟩, le_rfl⟩

end TopologyByExample.OrderHomology

/-! ### Ranks and the vertices of a chain -/

namespace TopologyByExample.FiniteT0.Lefschetz

universe u

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]

open Classical in
/-- The number of points of `s` strictly below `x`. -/
def rankIn (s : Finset P) (x : P) : ℕ := (s.filter (· < x)).card

theorem sign_eq_rankIn (s : Finset P) (x : P) : sign s x = (-1) ^ rankIn s x := rfl

theorem rankIn_lt_card {s : Finset P} {x : P} (hx : x ∈ s) : rankIn s x < s.card := by
  classical
  unfold rankIn
  refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).2
    ⟨x, hx, fun h ↦ lt_irrefl x (Finset.mem_filter.mp h).2⟩)

theorem rankIn_lt_rankIn {s : Finset P} {x y : P} (hx : x ∈ s) (hxy : x < y) :
    rankIn s x < rankIn s y := by
  classical
  unfold rankIn
  refine Finset.card_lt_card ((Finset.ssubset_iff_of_subset fun z hz ↦ ?_).2
    ⟨x, Finset.mem_filter.mpr ⟨hx, hxy⟩, fun h ↦ lt_irrefl x (Finset.mem_filter.mp h).2⟩)
  rw [Finset.mem_filter] at hz ⊢
  exact ⟨hz.1, hz.2.trans hxy⟩

namespace Chain

variable {k n : ℕ}

theorem rank_injOn (s : Chain P k) : Set.InjOn (rankIn s.carrier) s.carrier := by
  intro x hx y hy h
  by_contra hne
  rcases s.isChain.total hx hy with hxy | hxy
  · exact (rankIn_lt_rankIn hx (lt_of_le_of_ne hxy hne)).ne h
  · exact (rankIn_lt_rankIn hy (lt_of_le_of_ne hxy (Ne.symm hne))).ne h.symm

theorem exists_rank_eq (s : Chain P k) (j : Fin k) :
    ∃ x ∈ s.carrier, rankIn s.carrier x = j := by
  obtain ⟨x, hx, h⟩ := Finset.surj_on_of_inj_on_of_card_le (s := s.carrier)
    (t := Finset.range k) (fun x _ ↦ rankIn s.carrier x)
    (fun x hx ↦ Finset.mem_range.mpr (lt_of_lt_of_eq (rankIn_lt_card hx) s.card_eq))
    (fun x y hx hy h ↦ rank_injOn s hx hy h) (by simp [s.card_eq]) j
    (Finset.mem_range.mpr j.isLt)
  exact ⟨x, hx, h.symm⟩

/-- The `j`-th point of a chain, counting from the bottom. -/
def vertex (s : Chain P k) (j : Fin k) : P := (exists_rank_eq s j).choose

theorem vertex_mem (s : Chain P k) (j : Fin k) : s.vertex j ∈ s.carrier :=
  (exists_rank_eq s j).choose_spec.1

theorem rank_vertex (s : Chain P k) (j : Fin k) : rankIn s.carrier (s.vertex j) = j :=
  (exists_rank_eq s j).choose_spec.2

theorem vertex_injective (s : Chain P k) : Function.Injective s.vertex := fun i j h ↦
  Fin.ext (by rw [← rank_vertex s i, h, rank_vertex])

/-- The points of a chain, listed from the bottom, increase strictly. -/
theorem vertex_strictMono (s : Chain P k) : StrictMono s.vertex := by
  intro i j hij
  have hne : s.vertex i ≠ s.vertex j := (vertex_injective s).ne hij.ne
  rcases s.isChain.total (s.vertex_mem i) (s.vertex_mem j) with h | h
  · exact lt_of_le_of_ne h hne
  · have := rankIn_lt_rankIn (s.vertex_mem j) (lt_of_le_of_ne h hne.symm)
    rw [rank_vertex, rank_vertex] at this
    exact absurd this (not_lt.mpr hij.le)

open Classical in
theorem carrier_eq_image (s : Chain P k) : s.carrier = Finset.univ.image s.vertex := by
  classical
  refine (Finset.eq_of_subset_of_card_le (fun x hx ↦ ?_) ?_).symm
  · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hx
    exact s.vertex_mem j
  · rw [Finset.card_image_of_injective _ (vertex_injective s), s.card_eq, Finset.card_univ,
      Fintype.card_fin]

/-- A strictly increasing enumeration of points of a chain is its list of vertices. -/
theorem eq_vertex {s : Chain P k} {f : Fin k → P} (hf : StrictMono f)
    (hfs : ∀ j, f j ∈ s.carrier) : f = s.vertex := by
  classical
  have himage : s.carrier = Finset.univ.image f := by
    refine (Finset.eq_of_subset_of_card_le (fun x hx ↦ ?_) ?_).symm
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hx
      exact hfs j
    · rw [Finset.card_image_of_injective _ hf.injective, s.card_eq, Finset.card_univ,
        Fintype.card_fin]
  funext j
  refine rank_injOn s (hfs j) (s.vertex_mem j) ?_
  rw [rank_vertex]
  have hfilter : s.carrier.filter (· < f j) = (Finset.Iio j).image f := by
    ext x
    rw [himage]
    simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_Iio]
    constructor
    · rintro ⟨⟨i, rfl⟩, h⟩
      exact ⟨i, hf.lt_iff_lt.mp h, rfl⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨⟨i, rfl⟩, hf hi⟩
  unfold rankIn
  convert (Finset.card_image_of_injective _ hf.injective).trans (Fin.card_Iio j) using 2

theorem sum_carrier {M : Type*} [AddCommMonoid M] (s : Chain P k) (F : P → M) :
    ∑ x ∈ s.carrier, F x = ∑ j, F (s.vertex j) := by
  classical
  rw [carrier_eq_image, Finset.sum_image fun i _ j _ h ↦ vertex_injective s h]

open Classical in
/-- The face of a chain opposite its `i`-th point. -/
def face (s : Chain P (k + 1)) (i : Fin (k + 1)) : Chain P k where
  carrier := s.carrier.erase (s.vertex i)
  isChain := s.isChain.mono (by simp)
  card_eq := by rw [Finset.card_erase_of_mem (s.vertex_mem i), s.card_eq, Nat.add_sub_cancel]

theorem vertex_face (s : Chain P (k + 1)) (i : Fin (k + 1)) :
    (s.face i).vertex = s.vertex ∘ i.succAbove := by
  classical
  exact (eq_vertex ((vertex_strictMono s).comp (Fin.strictMono_succAbove i)) fun j ↦
    Finset.mem_erase.mpr ⟨(vertex_injective s).ne (Fin.succAbove_ne i j), s.vertex_mem _⟩).symm

/-- The image of a chain under an order embedding. -/
def map (f : P ↪o Q) (s : Chain P k) : Chain Q k where
  carrier := s.carrier.map f.toEmbedding
  isChain := by
    rw [Finset.coe_map]
    exact s.isChain.image_of_map_rel _ _ f fun _ _ h ↦ f.monotone h
  card_eq := by rw [Finset.card_map, s.card_eq]

theorem vertex_map (f : P ↪o Q) (s : Chain P k) : (s.map f).vertex = f ∘ s.vertex :=
  (eq_vertex (f.strictMono.comp (vertex_strictMono s)) fun j ↦
    Finset.mem_map_of_mem f.toEmbedding (s.vertex_mem j)).symm

theorem map_map {R : Type u} [PartialOrder R] (f : P ↪o Q) (g : Q ↪o R) (s : Chain P k) :
    (s.map f).map g = s.map (f.trans g) :=
  Chain.ext (by simp only [map, Finset.map_map]; rfl)

theorem map_refl (s : Chain P k) : s.map (RelEmbedding.refl (α := P) (· ≤ ·)) = s :=
  Chain.ext (by simp only [map]; exact Finset.map_refl)

end Chain

end TopologyByExample.FiniteT0.Lefschetz

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

universe u

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]

/-! ### The singular simplex of a chain -/

section Simplex

variable {n : ℕ}

/-- The largest index carrying positive weight at a point of the standard simplex. -/
def lastIndex (t : StdSimplex ℝ (Fin (n + 1))) : Fin (n + 1) :=
  t.weights.support.max' t.support_weights_nonempty

theorem weights_lastIndex_ne_zero (t : StdSimplex ℝ (Fin (n + 1))) : t.weights (lastIndex t) ≠ 0 :=
  Finsupp.mem_support_iff.mp (Finset.max'_mem _ _)

theorem le_lastIndex {t : StdSimplex ℝ (Fin (n + 1))} {j : Fin (n + 1)} (h : t.weights j ≠ 0) :
    j ≤ lastIndex t :=
  Finset.le_max' _ _ (Finsupp.mem_support_iff.mpr h)

theorem lastIndex_stdFaceMap (i : Fin (n + 2)) (t : StdSimplex ℝ (Fin (n + 1))) :
    lastIndex (stdFaceMap i t) = i.succAbove (lastIndex t) := by
  classical
  have key : ∀ (A : Finset (Fin (n + 2))) (hA : A.Nonempty),
      A = t.weights.support.image i.succAbove → A.max' hA = i.succAbove (lastIndex t) := by
    rintro A hA rfl
    exact Finset.max'_image (Fin.strictMono_succAbove i).monotone _ _
  apply key
  change (t.weights.mapDomain i.succAbove).support = _
  exact Finsupp.mapDomain_support_of_injective (Fin.succAbove_right_injective) _

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The singular simplex of a chain `x₀ < ⋯ < xₙ`: a point of the standard simplex goes to the
highest `x_j` with positive weight. -/
def simplex (s : Chain P (n + 1)) : C(StdSimplex ℝ (Fin (n + 1)), P) where
  toFun t := s.vertex (lastIndex t)
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have hU' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU
    have heq : (fun t ↦ s.vertex (lastIndex t)) ⁻¹' U =
        ⋃ j ∈ {j | s.vertex j ∈ U}, {t : StdSimplex ℝ (Fin (n + 1)) | t.weights j ≠ 0} := by
      ext t
      simp only [mem_preimage, mem_ofPred_eq, mem_iUnion, exists_prop]
      constructor
      · intro h
        exact ⟨_, h, weights_lastIndex_ne_zero t⟩
      · rintro ⟨j, hj, ht⟩
        exact hU' ((Chain.vertex_strictMono s).monotone (le_lastIndex ht)) hj
    rw [heq]
    exact isOpen_biUnion fun j _ ↦
      isOpen_ne_fun (StdSimplex.continuous_weights_apply ℝ j) continuous_const

theorem simplex_apply (s : Chain P (n + 1)) (t : StdSimplex ℝ (Fin (n + 1))) :
    simplex s t = s.vertex (lastIndex t) := rfl

/-- The `i`-th face of the simplex of a chain is the simplex of the face of the chain. -/
theorem simplex_comp_stdFaceMap (s : Chain P (n + 2)) (i : Fin (n + 2)) :
    (simplex s).comp (stdFaceMap i) = simplex (s.face i) := by
  ext t
  simp only [ContinuousMap.comp_apply, simplex_apply, lastIndex_stdFaceMap, Chain.vertex_face,
    Function.comp_apply]

theorem comp_simplex [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) (s : Chain P (n + 1)) :
    (⟨f, hf⟩ : C(P, Q)).comp (simplex s) = simplex (s.map f) := by
  ext t
  simp only [ContinuousMap.comp_apply, simplex_apply, Chain.vertex_map, Function.comp_apply]
  rfl

end Simplex

/-! ### The chain complex of the order complex -/

section Complex

variable (P) in
/-- The rational chain complex of the order complex of `P`: in degree `n`, the vector space with
basis the chains of `n + 1` points. -/
abbrev orderChainComplex : ChainComplex (ModuleCat.{u} ℚ) ℕ :=
  ChainComplex.of (fun n ↦ ModuleCat.of ℚ (ChainSpace P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary P (n + 1)))
    (fun n ↦ ModuleCat.hom_ext (boundary_comp_boundary (α := P) (n + 1)))

theorem orderChainComplex_d (n : ℕ) :
    (orderChainComplex P).d (n + 1) n = ModuleCat.ofHom (boundary P (n + 1)) :=
  ChainComplex.of_d (fun n ↦ ModuleCat.of ℚ (ChainSpace P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary P (n + 1))) n

theorem sign_map (f : P ↪o Q) (s : Finset P) (x : P) :
    sign (s.map f.toEmbedding) (f x) = sign s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  congr 1
  unfold rankIn
  rw [Finset.filter_map, Finset.card_map]
  congr 1
  ext y
  simp [f.lt_iff_lt]

/-- The map of chain spaces induced by an order embedding. -/
def mapChainSpace (f : P ↪o Q) (k : ℕ) : ChainSpace P k →ₗ[ℚ] ChainSpace Q k :=
  Finsupp.lmapDomain ℚ ℚ (Chain.map f)

theorem mapChainSpace_single (f : P ↪o Q) {k : ℕ} (s : Chain P k) (r : ℚ) :
    mapChainSpace f k (Finsupp.single s r) = Finsupp.single (s.map f) r :=
  Finsupp.mapDomain_single

theorem mapChainSpace_vec (f : P ↪o Q) {k : ℕ} {t : Finset P}
    (ht : IsChain (· ≤ ·) (t : Set P)) (hk : t.card = k) :
    mapChainSpace f k (vec k t) = vec k (t.map f.toEmbedding) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain P k).carrier from rfl, vec_eq_single, mapChainSpace_single]
  exact (vec_eq_single _).symm

theorem boundary_comp_mapChainSpace (f : P ↪o Q) (k : ℕ) :
    boundary Q k ∘ₗ mapChainSpace f (k + 1) = mapChainSpace f k ∘ₗ boundary P k := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single, boundary_single,
    map_sum, map_smul]
  change ∑ y ∈ s.carrier.map f.toEmbedding, _ = _
  rw [Finset.sum_map]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  change sign (s.carrier.map f.toEmbedding) (f x) •
    vec k ((s.carrier.map f.toEmbedding).erase (f x)) = _
  rw [sign_map, show f x = f.toEmbedding x from rfl, ← Finset.map_erase,
    mapChainSpace_vec f (s.isChain.mono (by simp))
    (by rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel])]

/-- The chain map of order complexes induced by an order embedding. -/
def orderChainMap (f : P ↪o Q) : orderChainComplex P ⟶ orderChainComplex Q :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (mapChainSpace f (n + 1))) fun n ↦ by
    rw [orderChainComplex_d, orderChainComplex_d]
    exact ModuleCat.hom_ext (boundary_comp_mapChainSpace f (n + 1))

theorem orderChainMap_f (f : P ↪o Q) (n : ℕ) :
    (orderChainMap f).f n = ModuleCat.ofHom (mapChainSpace f (n + 1)) := rfl

theorem orderChainMap_comp {R : Type u} [PartialOrder R] (f : P ↪o Q) (g : Q ↪o R) :
    orderChainMap f ≫ orderChainMap g = orderChainMap (f.trans g) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [orderChainMap_f, mapChainSpace_single, Chain.map_map]

theorem orderChainMap_refl : orderChainMap (RelEmbedding.refl (α := P) (· ≤ ·)) = 𝟙 _ := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [orderChainMap_f, mapChainSpace_single, Chain.map_refl]

end Complex

/-! ### The comparison chain map -/

section Comparison

variable [TopologicalSpace P] [Topology.IsUpperSet P]

variable (P) in
/-- In degree `n`, the comparison map sends a chain with `n + 1` points to its singular
simplex. -/
def compareChain (n : ℕ) : ChainSpace P (n + 1) →ₗ[ℚ] ConcreteChain ℚ P n :=
  Finsupp.lmapDomain ℚ ℚ simplex

theorem compareChain_single {n : ℕ} (s : Chain P (n + 1)) (r : ℚ) :
    compareChain P n (Finsupp.single s r) = Finsupp.single (simplex s) r :=
  Finsupp.mapDomain_single

theorem concreteBoundary_comp_compareChain (n : ℕ) :
    concreteBoundary ℚ P n ∘ₗ compareChain P (n + 1) = compareChain P n ∘ₗ boundary P (n + 1) := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, compareChain_single,
    concreteBoundary_single, boundary_single, map_sum, map_smul, simplex_comp_stdFaceMap]
  rw [Chain.sum_carrier]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [sign_eq_rankIn, Chain.rank_vertex, show s.carrier.erase (s.vertex i) = (s.face i).carrier
    from rfl, vec_eq_single, compareChain_single]

variable (P) in
/-- The comparison chain map from the chain complex of the order complex to the concrete singular
chain complex: a chain goes to its singular simplex. -/
def comparison : orderChainComplex P ⟶ concreteSingularChainComplex ℚ P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (compareChain P n)) fun n ↦ by
    rw [orderChainComplex_d, concreteSingularChainComplex_d_succ]
    exact ModuleCat.hom_ext (concreteBoundary_comp_compareChain n)

theorem comparison_f (n : ℕ) : (comparison P).f n = ModuleCat.ofHom (compareChain P n) := rfl

/-- The comparison chain map is natural for continuous order embeddings. -/
theorem comparison_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) :
    comparison P ≫ concreteSingularChainMap ℚ ⟨f, hf⟩ = orderChainMap f ≫ comparison Q := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [comparison_f, orderChainMap_f, compareChain_single, mapChainSpace_single,
    concreteMapChain_single, comp_simplex f hf]

end Comparison

end TopologyByExample.OrderHomology
