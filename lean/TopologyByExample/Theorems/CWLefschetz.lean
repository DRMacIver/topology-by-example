/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.SparseTwin032
public import TopologyByExample.Theorems.SparseTwin033

/-!
# `TopologyByExample.Theorems.CWLefschetz`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWSubdivision
section _Consolidated_001

/-!
# Metric control of singular subdivision

Subdivision of the standard simplex shrinks the mesh geometrically.
Uniform continuity transfers the estimate to each singular simplex of a finite chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {n : ℕ}

private theorem small_single (s : C(StdSimplex ℝ (Fin (n + 1)), X)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ Set.range t ⊆ Set.range s := by
  classical
  let emb : StdSimplex ℝ (Fin (n + 1)) → (Fin (n + 1) → ℝ) := fun x j ↦ x.weights j
  have hemb : Topology.IsEmbedding emb :=
    StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  let e := hemb.toHomeomorph
  have : CompactSpace (Set.range emb) := isCompact_iff_compactSpace.mp
    (isCompact_range hemb.continuous)
  obtain ⟨δ, hδ, hdist⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (s.continuous.comp e.symm.continuous)) ε hε
  have hs (a b : StdSimplex ℝ (Fin (n + 1))) (hab : simplexDist a b < δ) :
      dist (s a) (s b) < ε := by
    simpa only [Function.comp_apply, e.symm_apply_apply] using
      hdist (a := e a) (b := e b) hab
  have hratio : (n : ℝ) / (n + 1) < 1 := by
    rw [div_lt_one (by positivity)]
    linarith
  have hpos : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
    ((tendsto_pow_atTop_nhds_zero_of_lt_one hpos hratio).eventually (gt_mem_nhds hδ))
  refine ⟨N, fun k hk t ht ↦ ?_⟩
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, hg, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hg)
  have hstd : HasMesh (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hmesh := sdAff_pow_support_mesh ℚ n n k StdSimplex.single u hu 1 zero_le_one hstd
  rw [mul_one] at hmesh
  refine ⟨fun x y ↦ hs (affineSimplex u x) (affineSimplex u y) ?_, ?_⟩
  · exact (simplexDist_affineSimplex_le (pow_nonneg hpos k) hmesh x y).trans_lt (hN k hk)
  · rintro _ ⟨x, rfl⟩
    exact ⟨affineSimplex u x, rfl⟩

/-- Every sufficiently deep subdivision of a chain is supported on simplices of diameter
less than `ε`, each contained in the image of some simplex of the original chain. -/
theorem subdivision_small (c : ConcreteChain ℚ X n) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ k ≥ N, ∀ t ∈ (((sdSingular ℚ X n) ^ k) c).support,
      (∀ x y, dist (t x) (t y) < ε) ∧ ∃ s ∈ c.support, Set.range t ⊆ Set.range s := by
  classical
  choose K hK using fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ small_single s hε
  refine ⟨c.support.sup K, fun k hk t ht ↦ ?_⟩
  have hexp : c = ∑ s ∈ c.support, c s • Finsupp.single s (1 : ℚ) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rw [Finsupp.sum]
    exact Finset.sum_congr rfl fun s _ ↦ by simp
  rw [hexp, map_sum, Finsupp.mem_support_iff, Finsupp.coe_finsetSum, Finset.sum_apply] at ht
  obtain ⟨s, hs, hst⟩ := Finset.exists_ne_zero_of_sum_ne_zero ht
  rw [map_smul] at hst
  obtain ⟨hd, hr⟩ := hK s k ((Finset.le_sup hs).trans hk) t
    (Finsupp.support_smul (Finsupp.mem_support_iff.mpr hst))
  exact ⟨hd, s, hs, hr⟩

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWLocalCycles
section _Consolidated_002

/-!
# Augmented rational cycles and control of their support

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- A cycle in the augmented singular chain complex over the rationals. -/
def IsCycle {X : Type*} [TopologicalSpace X] : ∀ n, ConcreteChain ℚ X n → Prop
  | 0, z => (Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ)) z : ℚ) = 0
  | n + 1, z => concreteBoundary ℚ X n z = 0

/-- Every simplex appearing with nonzero coefficient lies in the indicated open ball. -/
def Near {X : Type*} [MetricSpace X] {n : ℕ} (x : X) (r : ℝ) (z : ConcreteChain ℚ X n) : Prop :=
  ∀ s ∈ z.support, ∀ t, dist (s t) x < r

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWLocalFilling
section _Consolidated_003

/-!
# Local filling of rational cycles

A nullhomotopy factors the original map through a contractible space, namely the
space of paths ending at the final point. This lets us fill cycles in a larger
ball by the same argument as in a rationally acyclic space. In degree zero we
join all vertices to a common point by paths and use the augmentation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev aug (X : Type*) [TopologicalSpace X] : ConcreteChain ℚ X 0 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ))

private lemma path_boundary (x : X) (s : C(StdSimplex ℝ (Fin 1), X)) (r : ℚ)
    (γ : Path x (s (.single 0))) :
    concreteBoundary ℚ X 0 (Finsupp.single (pathToSimplex γ) r) =
      Finsupp.single s r - Finsupp.single (constSimplex 0 x) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 x := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private lemma fill_sub_aug [PathConnectedSpace X] (x : X) (z : ConcreteChain ℚ X 0) :
    z - Finsupp.single (constSimplex 0 x) (aug X z) ∈
      LinearMap.range (concreteBoundary ℚ X 0) := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ ?_) fun s r ↦ ?_
  · rw [map_add, Finsupp.single_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  · simp only [aug, Finsupp.lsum_single, LinearMap.id_apply]
    obtain ⟨γ⟩ := PathConnectedSpace.joined x (s (.single 0))
    exact ⟨_, path_boundary x s r γ⟩

/-- Every augmented cycle in a rationally acyclic space is a boundary. -/
theorem global_fill [hX : RationallyAcyclicSpace X] (n : ℕ) (z : ConcreteChain ℚ X n)
    (h : IsCycle n z) : ∃ w, concreteBoundary ℚ X n w = z := by
  cases n with
  | zero =>
    have := hX.pathConnected
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    change aug X z = 0 at h
    simpa only [h, Finsupp.single_zero, sub_zero, LinearMap.mem_range] using fill_sub_aug x z
  | succ n =>
    have := hX.vanish (n + 1) (Nat.succ_pos n)
    exact concrete_boundary_exists z h

private lemma aug_map (f : C(X, Y)) (z : ConcreteChain ℚ X 0) :
    aug Y (concreteMapChain ℚ f 0 z) = aug X z := by
  refine Finsupp.induction_linear z (by simp) (fun _ _ ha hb ↦ by
    simp only [map_add, ha, hb]) fun s r ↦ ?_
  simp [aug]

private lemma d_map (f : C(X, Y)) (n : ℕ) (z : ConcreteChain ℚ X (n + 1)) :
    concreteBoundary ℚ Y n (concreteMapChain ℚ f _ z) =
      concreteMapChain ℚ f _ (concreteBoundary ℚ X n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f n) z

private lemma cycle_map (f : C(X, Y)) {n : ℕ} {z : ConcreteChain ℚ X n} (h : IsCycle n z) :
    IsCycle n (concreteMapChain ℚ f n z) := by
  cases n with
  | zero => exact (aug_map f z).trans h
  | succ n =>
    change concreteBoundary ℚ X n z = 0 at h
    exact (d_map f n z).trans (by rw [h, map_zero])

private abbrev incl (U : Set X) : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩

private lemma incl_inj (U : Set X) (n : ℕ) :
    Function.Injective (fun s : C(StdSimplex ℝ (Fin (n + 1)), U) ↦ (incl U).comp s) :=
  fun _ _ he ↦ ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun he t)

private lemma restrict_cycle (U : Set X) {n : ℕ} (z : ConcreteChain ℚ X n)
    (hc : IsCycle n z) (hs : ∀ s ∈ z.support, ∀ t, s t ∈ U) :
    ∃ w : ConcreteChain ℚ U n, concreteMapChain ℚ (incl U) n w = z ∧ IsCycle n w := by
  have hr : ∃ w, concreteMapChain ℚ (incl U) n w = z := by
    apply (Finsupp.mem_range_mapDomain_iff _ (incl_inj U n) z).mpr
    intro s hn
    by_contra h
    exact hn ⟨⟨fun t ↦ ⟨s t, hs s (Finsupp.mem_support_iff.mpr h) t⟩,
      s.continuous.subtype_mk _⟩, rfl⟩
  obtain ⟨w, rfl⟩ := hr
  refine ⟨w, rfl, ?_⟩
  cases n with
  | zero => exact (aug_map (incl U) w).symm.trans hc
  | succ n =>
    have hi : Function.Injective (concreteMapChain ℚ (incl U) n) :=
      Finsupp.mapDomain_injective (incl_inj U n)
    apply hi
    rw [← d_map, map_zero]
    exact hc

private abbrev endingAt (y : Y) := {p : C(I, Y) // p 1 = y}

private lemma ending_contractible (y : Y) : ContractibleSpace (endingAt y) := by
  let F : C((I × endingAt y) × I, Y) :=
    ⟨fun p ↦ p.1.2.val (max p.1.1 p.2), by fun_prop⟩
  have hF (p : I × endingAt y) : F.curry p 1 = y := by
    change p.2.val (max p.1 1) = y
    rw [max_eq_right unitInterval.le_one']
    exact p.2.property
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨⟨ContinuousMap.const I y, rfl⟩, ⟨{
      toFun := fun p ↦ ⟨F.curry p, hF p⟩
      continuous_toFun := F.curry.continuous.subtype_mk _
      map_zero_left := ?_
      map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 0 t) = p.val t
    rw [max_eq_right unitInterval.nonneg']
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 1 t) = y
    rw [max_eq_left unitInterval.le_one']
    exact p.property

private lemma fill_map {f : C(X, Y)} (hf : f.Nullhomotopic)
    {n : ℕ} {z : ConcreteChain ℚ X n} (hc : IsCycle n z) :
    ∃ w, concreteBoundary ℚ Y n w = concreteMapChain ℚ f n z := by
  obtain ⟨y, ⟨H⟩⟩ := hf
  let F : C(X × I, Y) := ⟨fun p ↦ H (p.2, p.1), H.continuous.comp continuous_swap⟩
  let a : C(X, endingAt y) := ⟨fun x ↦ ⟨F.curry x, H.map_one_left x⟩,
    F.curry.continuous.subtype_mk _⟩
  let b : C(endingAt y, Y) := ⟨fun p ↦ p.val 0, by fun_prop⟩
  have he : b.comp a = f := ContinuousMap.ext fun x ↦ H.map_zero_left x
  have := ending_contractible y
  have : RationallyAcyclicSpace (endingAt y) := contractible_rationallyAcyclic
  obtain ⟨w, hw⟩ := global_fill _ _ (cycle_map a hc)
  refine ⟨concreteMapChain ℚ b _ w, ?_⟩
  rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp, he]

/-- For each prescribed radius the augmented cycles supported in a sufficiently
small concentric ball bound inside the prescribed ball, uniformly in the centre. -/
theorem local_fill {Z : Type*} [MetricSpace Z] [CompactSpace Z] [CWComplexSpace Z]
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (x : Z) (z : ConcreteChain ℚ Z n), IsCycle n z → Near x δ z →
      ∃ w, concreteBoundary ℚ Z n w = z ∧ Near x ε w := by
  classical
  obtain ⟨δ, hδ, hball⟩ := uniform_local_contraction (Z := Z) hε
  refine ⟨δ, hδ, fun x z hc hs ↦ ?_⟩
  obtain ⟨hsub, hh⟩ := hball x
  obtain ⟨u, hu, hcu⟩ := restrict_cycle (Metric.ball x δ) z hc hs
  obtain ⟨w, hw⟩ := fill_map hh hcu
  refine ⟨concreteMapChain ℚ (incl (Metric.ball x ε)) _ w, ?_, ?_⟩
  · rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp]
    exact hu
  · intro s hs t
    simp only [concreteMapChain, Finsupp.lmapDomain_apply] at hs
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    exact (a t).property

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWRealization
section _Consolidated_004

/-!
# Controlled realization of tuples

Successively fill the boundaries of tuples, choosing local fillings whenever
all vertices are close. In each degree one uniform radius suffices for all
choices of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X : Type*} [MetricSpace X] {A : Type} {d : ℕ}

private abbrev Maps (A : Type) (X : Type*) [MetricSpace X] :=
  ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n

private def Compatible (b : A → X) (α : Maps A X) (d : ℕ) :=
  (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
    ∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)

private def Small (b : A → X) (α : Maps A X) (d : ℕ) (δ ε : ℝ) :=
  ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1))

private theorem cycle_faces {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (w : Fin (d + 2) → A) : IsCycle d (α d (del (d + 1) (Finsupp.single w 1))) := by
  cases d with
  | zero =>
    rw [IsCycle, del_single, Fin.sum_univ_two]
    simp only [map_add, map_smul, h.1, Finsupp.lsum_single, LinearMap.id_apply]
    simp
  | succ n =>
    rw [IsCycle, h.2 n (by omega), del_del, map_zero]

private theorem near_faces {b : A → X} {α : Maps A X} {δ ε : ℝ}
    (h : Small b α d δ ε) (w : Fin (d + 2) → A) (x : X) (hw : ∀ i, dist (b (w i)) x < δ) :
    Near x ε (α d (del (d + 1) (Finsupp.single w 1))) := by
  let S : Set (Simplex X d) := {s | ∀ t, dist (s t) x < ε}
  apply (Finsupp.mem_supported ℚ _ (s := S)).mp
  rw [del_single, map_sum]
  refine Submodule.sum_mem _ fun i _ ↦ ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ ((Finsupp.mem_supported ℚ _).mpr
    (fun _ hs ↦ h d le_rfl (w ∘ i.succAbove) x (fun j ↦ hw _) _ hs))

private theorem compatible_update {b : A → X} {α : Maps A X} (h : Compatible b α d)
    (g : (Fin (d + 2) → A) → ConcreteChain ℚ X (d + 1))
    (hg : ∀ w, concreteBoundary ℚ X d (g w) = α d (del (d + 1) (Finsupp.single w 1))) :
    Compatible b (Function.update α (d + 1) (extend g)) (d + 1) := by
  constructor
  · simpa only [Function.update_of_ne (Nat.zero_ne_add_one d)] using h.1
  intro n hn c
  rw [Function.update_of_ne hn.ne]
  by_cases he : n = d
  · subst n
    rw [Function.update_self]
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | single w r =>
      rw [extend_single, map_smul, hg, ← map_smul, ← map_smul, Finsupp.smul_single,
        smul_eq_mul, mul_one]
  rw [Function.update_of_ne (show n + 1 ≠ d + 1 by omega)]
  exact h.2 n (by omega) c


private theorem build_maps
    (localFill : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ (x : X) (z : ConcreteChain ℚ X n), IsCycle n z → Near x δ z →
        ∃ w, concreteBoundary ℚ X n w = z ∧ Near x ε w)
    (globalFill : ∀ n : ℕ, ∀ z : ConcreteChain ℚ X n, IsCycle n z →
      ∃ w, concreteBoundary ℚ X n w = z) (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : Maps A X, Compatible b α d ∧ Small b α d δ ε := by
  classical
  induction d generalizing ε with
  | zero =>
    refine ⟨ε, hε, fun A b ↦ ?_⟩
    let α : Maps A X := fun n ↦
      extend fun w ↦ Finsupp.single (ContinuousMap.const _ (b (w 0))) 1
    refine ⟨α, ⟨fun w ↦ by simp [α], fun n hn ↦ by omega⟩, ?_⟩
    intro n _ w x hw
    simp only [α, extend_single, one_smul]
    intro s hs t
    simp only [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at hs
    subst s
    exact hw 0
  | succ d ih =>
    obtain ⟨η, hη, fill⟩ := localFill d (ε / 2) (by positivity)
    obtain ⟨δ, hδ, prev⟩ := ih (ε := min η ε) (by positivity)
    refine ⟨min δ (ε / 4), by positivity, fun A b ↦ ?_⟩
    obtain ⟨α, ha, hs⟩ := prev A b
    have step (w : Fin (d + 2) → A) :
        ∃ c, concreteBoundary ℚ X d c = α d (del (d + 1) (Finsupp.single w 1)) ∧
          ∀ x, (∀ i, dist (b (w i)) x < min δ (ε / 4)) → Near x ε c := by
      by_cases h : ∃ y, ∀ i, dist (b (w i)) y < min δ (ε / 4)
      · obtain ⟨y, hy⟩ := h
        have hy' := near_faces hs w y fun i ↦ (lt_min_iff.mp (hy i)).1
        obtain ⟨c, hc, hc'⟩ := fill y _ (cycle_faces ha w)
          fun s h t ↦ (lt_min_iff.mp (hy' s h t)).1
        refine ⟨c, hc, fun x hx s h t ↦ ?_⟩
        have h1 := (lt_min_iff.mp (hy 0)).2
        rw [dist_comm] at h1
        linarith [dist_triangle (s t) y x, dist_triangle y (b (w 0)) x,
          (lt_min_iff.mp (hx 0)).2, hc' s h t]
      obtain ⟨c, hc⟩ := globalFill _ _ (cycle_faces ha w)
      exact ⟨c, hc, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
    choose g hg hnear using step
    refine ⟨_, compatible_update ha g hg, ?_⟩
    intro n hn w x hx
    rcases hn.eq_or_lt with rfl | hlt
    · rw [Function.update_self, extend_single, one_smul]
      exact hnear w x hx
    rw [Function.update_of_ne hlt.ne]
    exact fun s h t ↦ (lt_min_iff.mp
      (hs n (by omega) w x (fun i ↦ (lt_min_iff.mp (hx i)).1) s h t)).2

/-- Realize all tuples through a fixed degree by a chain map with uniform local control. -/
theorem realization [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X]
    (d : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (A : Type) (b : A → X),
      ∃ α : ∀ n, K A (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n,
      (∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1) ∧
      (∀ n < d, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c)) ∧
      ∀ n ≤ d, ∀ w x, (∀ i, dist (b (w i)) x < δ) → Near x ε (α n (Finsupp.single w 1)) := by
  obtain ⟨δ, hδ, h⟩ := build_maps (X := X) (fun n _ he ↦ local_fill n he) global_fill d hε
  refine ⟨δ, hδ, fun A b ↦ ?_⟩
  obtain ⟨α, ⟨h₀, hc⟩, hs⟩ := h A b
  exact ⟨α, h₀, hc, hs⟩

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWLabelCover
section _Consolidated_005

/-!
# Displacement and local labels on a compact CW complex

Use a shrinking of a finite ball cover of bounded order. A Lebesgue number
allows a point to be labelled by a set containing a whole ball around it.
Thus the labels of any small cluster are among the sets containing its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem cover {d : ℕ} (hd : CoveringDimLe X d) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
      (∀ x y, dist x y < r → dist x (b (v y)) < δ) ∧
      ∀ x, (v '' ball x r).ncard ≤ d + 1 := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ ball x δ)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ Set.mem_iUnion.mpr ⟨x, mem_ball_self hδ⟩)
  let b : Fin (Fintype.card s) → X := fun i ↦ (Fintype.equivFin s).symm i
  have hc : (⋃ i, ball (b i) δ) = Set.univ := by
    refine Set.eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := Set.mem_iUnion₂.mp (hs (Set.mem_univ x))
    exact Set.mem_iUnion.mpr ⟨Fintype.equivFin s ⟨y, hy⟩, by simpa [b] using hx⟩
  obtain ⟨V, hVo, hsub, hcov, hord⟩ := hd _ _ (fun _ ↦ isOpen_ball) hc
  obtain ⟨r, hr, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hVo hcov.ge
  choose v hv using fun y : X ↦ hball y (Set.mem_univ y)
  refine ⟨_, b, v, r, hr, fun x y h ↦ hsub _ (hv y h), fun x ↦ ?_⟩
  refine (Set.ncard_le_ncard ?_).trans (hord x)
  rintro _ ⟨y, hy, rfl⟩
  exact hv y (mem_ball_comm.mp hy)

private theorem displacement (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, r ≤ dist (f x) x := by
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨1, zero_lt_one, isEmptyElim⟩
  | inr h =>
    obtain ⟨x, _, hx⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty
      (f.continuous.dist continuous_id).continuousOn
    exact ⟨_, dist_pos.mpr (hf x), fun y ↦ hx (Set.mem_univ y)⟩

/-- A fixed-point-free map moves each point a uniformly positive distance. At any
scale `δ`, pick labels approximating the points to that scale, so that at most
`d + 1` labels occur in any sufficiently small ball, independently of `δ`. -/
theorem label_cover [CWComplexSpace X] (f : C(X, X)) (hf : ∀ x, f x ≠ x) :
    ∃ ε : ℝ, 0 < ε ∧ (∀ x, ε ≤ dist x (f x)) ∧ ∃ d : ℕ, ∀ δ : ℝ, 0 < δ →
      ∃ (m : ℕ) (b : Fin m → X) (v : X → Fin m) (r : ℝ), 0 < r ∧
        ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
          (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ := by
  obtain ⟨ε, hε, hmove⟩ := displacement f hf
  obtain ⟨d, hd⟩ := (cw_compact_finiteDimensional (X := X)).out
  refine ⟨ε, hε, fun x ↦ by rw [dist_comm]; exact hmove x, d, fun δ hδ ↦ ?_⟩
  obtain ⟨m, b, v, r, hr, hclose, hcount⟩ := cover hd hδ
  refine ⟨m, b, v, r, hr, fun n w hw y hy ↦ ⟨?_, fun i ↦ ?_⟩⟩
  · have hsub : Set.range w ⊆ v '' ball y r := by
      rintro _ ⟨i, rfl⟩
      exact hy i
    have hle := (Set.ncard_le_ncard hsub).trans (hcount y)
    simpa [Set.ncard_range_of_injective hw.injective] using hle
  · obtain ⟨z, hz, hv⟩ := hy i
    rw [← hv, dist_comm]
    exact hclose y z (by rwa [dist_comm])

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWLefschetz
section _Consolidated_006

/-!
# The Lefschetz fixed point theorem for rationally acyclic compact CW complexes

A fixed-point-free map would move each point a uniformly positive distance.
Use a finite cover of bounded order and transfer the map to chains of tuples
of labels. In high enough degree the transfer vanishes. A trace calculation
therefore forces a nonzero diagonal entry in lower degree. Its labels come
from a small simplex in the image of the realization of the same tuple.
Local control of that realization contradicts the displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.CWComplexes

namespace Lefschetz

variable {X : Type*} [MetricSpace X] {m : ℕ}

/-- Realize a tuple by a chain, apply the self-map, subdivide and read off labels.
The map in the augmentation degree is the identity. -/
private def transfer (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) : ∀ n, K (Fin m) n →ₗ[ℚ] K (Fin m) n
  | 0 => LinearMap.id
  | n + 1 => (label v n).comp (((sdSingular ℚ X n) ^ k).comp
      ((concreteMapChain ℚ f n).comp (α n)))

private theorem transfer_chain {d : ℕ} {b : Fin m → X}
    {α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n}
    (hα : ∀ w, α 0 (Finsupp.single w 1) = Finsupp.single (ContinuousMap.const _ (b (w 0))) 1)
    (hchain : ∀ n < d + 1, ∀ c, concreteBoundary ℚ X n (α (n + 1) c) = α n (del (n + 1) c))
    (f : C(X, X)) (k : ℕ) (v : X → Fin m) :
    ∀ n ≤ d + 1, ∀ c, del n (transfer α f k v (n + 1) c) = transfer α f k v n (del n c) := by
  rintro (_ | n) hn c
  · induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by
        simp
      rw [he, map_smul, map_smul, map_smul, map_smul]
      congr 1
      simp only [transfer, LinearMap.comp_apply, hα, concreteMapChain_single, sdSingular_zero,
        LinearMap.id_apply]
      change del 0 (label v 0 (((1 : Module.End ℚ (ConcreteChain ℚ X 0)) ^ k) _)) = _
      rw [one_pow, one_apply_eq_self, label_zero, del_single, Fin.sum_univ_one]
      simp only [Fin.val_zero, pow_zero, one_smul]
      congr 1
      exact Subsingleton.elim _ _
  · simp only [transfer, LinearMap.comp_apply, del_label]
    rw [← LinearMap.comp_apply (concreteBoundary ℚ X n), concreteBoundary_comp_sdSingular_pow,
      LinearMap.comp_apply, ← LinearMap.comp_apply (concreteBoundary ℚ X n),
      concreteBoundary_comp_mapChain, LinearMap.comp_apply, hchain n hn]

private theorem uniform_subdivision (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (d : ℕ) {r : ℝ} (hr : 0 < r) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k)
        (concreteMapChain ℚ f n (α n (Finsupp.single w 1)))).support,
      (∀ x y, dist (t x) (t y) < r) ∧
        ∃ s ∈ (α n (Finsupp.single w 1)).support, Set.range t ⊆ Set.range (f.comp s) := by
  classical
  choose N hN using fun n w ↦
    subdivision_small (concreteMapChain ℚ f n (α n (Finsupp.single w 1))) hr
  let k := (Finset.range (d + 2)).sup fun n ↦ Finset.univ.sup (N n)
  refine ⟨k, fun n hn w t ht ↦ ?_⟩
  have hle : N n w ≤ k :=
    (Finset.le_sup (f := N n) (Finset.mem_univ w)).trans
      (Finset.le_sup (f := fun i ↦ Finset.univ.sup (N i))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)))
  obtain ⟨hd, s, hs, hts⟩ := hN n w k hle t ht
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
  exact ⟨hd, u, hu, hts⟩

/-- In the relevant degrees an output tuple has at most `d + 1` labels, and their
centres are close to the image of a single point in the realization of the input. -/
private theorem transfer_support (α : ∀ n, K (Fin m) (n + 1) →ₗ[ℚ] ConcreteChain ℚ X n)
    (f : C(X, X)) (v : X → Fin m) {b : Fin m → X} {d : ℕ} {δ r : ℝ}
    (hr : 0 < r)
    (hcov : ∀ n : ℕ, ∀ w : Fin (n + 1) → Fin m, StrictMono w → ∀ y : X,
      (∀ i, ∃ z, dist z y < r ∧ v z = w i) → n ≤ d ∧ ∀ i, dist (b (w i)) y < δ) :
    ∃ k : ℕ, ∀ n ≤ d + 1, ∀ w,
      ∀ u ∈ (transfer α f k v (n + 1) (Finsupp.single w 1)).support,
        n ≤ d ∧ ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t,
          ∀ i, dist (b (u i)) (f (s t)) < δ := by
  classical
  obtain ⟨k, hk⟩ := uniform_subdivision α f d hr
  refine ⟨k, fun n hn w ↦ ?_⟩
  let S : Set (Fin (n + 1) → Fin m) := {u | n ≤ d ∧
    ∃ s ∈ (α n (Finsupp.single w 1)).support, ∃ t, ∀ i, dist (b (u i)) (f (s t)) < δ}
  suffices h : transfer α f k v (n + 1) (Finsupp.single w 1) ∈ Finsupp.supported ℚ ℚ S from
    fun _ hu ↦ (Finsupp.mem_supported ℚ _).mp h hu
  rw [transfer, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  refine lift_support _ _ fun t ht ↦ (Finsupp.mem_supported ℚ _).mpr ?_
  intro u hu
  obtain ⟨hmono, hlabels⟩ := label_support v t hu
  obtain ⟨hd, s, hs, hts⟩ := hk n hn w t ht
  obtain ⟨p, hp⟩ := hts ⟨.single 0, rfl⟩
  have hall : ∀ i, ∃ z, dist z (t (.single 0)) < r ∧ v z = u i := by
    intro i
    obtain ⟨x, hx⟩ := hlabels i
    exact ⟨t x, hd x _, hx⟩
  obtain ⟨hnd, hclose⟩ := hcov n u hmono _ hall
  refine ⟨hnd, s, hs, p, fun i ↦ ?_⟩
  change dist (b (u i)) ((f.comp s) p) < δ
  rw [hp]
  exact hclose i

private theorem fixed [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] :
    FixedPointProperty X := by
  classical
  refine ⟨fun g hg ↦ ?_⟩
  let f : C(X, X) := ⟨g, hg⟩
  by_contra! hf
  obtain ⟨ε, hε, hmove, d, hc⟩ := label_cover f hf
  obtain ⟨δ, hδ, halpha⟩ := realization (X := X) (d + 1) hε
  obtain ⟨m, b, v, r, hr, hcov⟩ := hc δ hδ
  obtain ⟨α, hα, hchain, hnear⟩ := halpha (Fin m) b
  obtain ⟨k, hk⟩ := transfer_support α f v hr hcov
  have htop : ∀ c, transfer α f k v (d + 2) c = 0 := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, hx, hy, zero_add]
    | single w r =>
      have he : Finsupp.single w r = r • Finsupp.single w (1 : ℚ) := by simp
      rw [he, map_smul]
      suffices hz : transfer α f k v (d + 2) (Finsupp.single w 1) = 0 by rw [hz, smul_zero]
      ext u
      rw [Finsupp.zero_apply]
      by_contra hu
      exact Nat.not_succ_le_self _ (hk _ le_rfl w u (Finsupp.mem_support_iff.mpr hu)).1
  have : PathConnectedSpace X := RationallyAcyclicSpace.pathConnected
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨n, hn, w, hw⟩ := diagonal (v x) d (transfer α f k v) (fun _ ↦ rfl)
    (transfer_chain hα hchain f k v) htop
  have hnd : n ≤ d + 1 := by omega
  obtain ⟨_, s, hs, t, hclose⟩ := hk n hnd w w (Finsupp.mem_support_iff.mpr hw)
  exact (hmove (s t)).not_gt (hnear n hnd w _ hclose s hs t)

end Lefschetz

/-- Every continuous self-map of a rationally acyclic compact CW complex has a fixed point. -/
theorem cw_compact_rationallyAcyclic_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [CWComplexSpace X] [RationallyAcyclicSpace X] : FixedPointProperty X := by
  have := cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  exact Lefschetz.fixed

end TopologyByExample.CWComplexes

end
end _Consolidated_006
