/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CountableLocalOrder
public import Mathlib.Topology.Algebra.GroupCompletion
import Mathlib.Tactic.Group

/-!
# Precompactness forced by local motions

On a nontrivial connected Hausdorff group, strong local homogeneity lets
us prescribe arbitrarily long orbits in small neighbourhoods. Failure of
precompactness gives a locally finite sequence of disjoint translates.
Patching one motion on each translate contradicts periodicity, as in
`HomeoGroups.finite_of_countable_slh_torsion`.

For the compact embedding we adapt Lucas Wiman’s group completion proof
`TbeOp0898.exists_compact_completion` to a finite cover by translates.
The cover gives a single small neighbourhood controlling all conjugates.

The new argument and adaptation were written by Codex (OpenAI's GPT-6 model) working under
the direction of Evgenii Pavlov.
-/

open Set Filter Function Topology
open scoped Pointwise
open TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups.PeriodicGroup

universe u

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem split {U : Set G} (hu : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ x ∈ V, ∀ y ∈ V, x⁻¹ * y ∈ U ∧ x * y⁻¹ ∈ U := by
  have hc : Tendsto (fun p : G × G ↦ (p.1⁻¹ * p.2, p.1 * p.2⁻¹))
      (𝓝 (1, 1)) (𝓝 (1, 1)) := by
    simpa using (show Continuous (fun p : G × G ↦ (p.1⁻¹ * p.2, p.1 * p.2⁻¹))
      by fun_prop).tendsto (1, 1)
  have h := hc (prod_mem_nhds hu hu)
  rw [nhds_prod_eq] at h
  obtain ⟨V, hv, hs⟩ := mem_prod_self_iff.mp h
  exact ⟨V, hv, fun _ hx _ hy ↦ hs (mk_mem_prod hx hy)⟩

private theorem cover [T2Space G] [Nontrivial G] [PreconnectedSpace G]
    (hl : StronglyLocallyHomogeneousSpace G) (ht : TorsionHomeomorphismGroup G)
    (U : Set G) (hu : U ∈ 𝓝 (1 : G)) :
    ∃ t : Set G, t.Finite ∧ (univ : Set G) ⊆ ⋃ y ∈ t, y • U := by
  classical
  by_contra! h
  have missing (s : Set G) (hs : s.Finite) : ∃ x, x ∉ ⋃ y ∈ s, y • U := by
    obtain ⟨x, -, hx⟩ := not_subset.mp (h s hs)
    exact ⟨x, hx⟩
  obtain ⟨q, hq⟩ := seq_of_forall_finite_exists missing
  obtain ⟨W, hw, hW⟩ := split hu
  obtain ⟨V, hv, hV⟩ := split hw
  let O (x : G) := {y : G | x⁻¹ * y ∈ V}
  have ho (x : G) : O x ∈ 𝓝 x := by
    have h : Continuous (fun y ↦ x⁻¹ * y) := by fun_prop
    exact h.continuousAt.preimage_mem_nhds (show V ∈ 𝓝 (x⁻¹ * x) by simpa)
  have hm (x y z : G) (hz : z ∈ O x) (hy : z ∈ O y) : x⁻¹ * y ∈ W := by
    have e : x⁻¹ * z * (y⁻¹ * z)⁻¹ = x⁻¹ * y := by group
    exact e ▸ (hV _ hz _ hy).2
  have uniq (x : G) (i j : ℕ) (hij : i < j) (hi : ¬ Disjoint (O (q i)) (O x))
      (hj : ¬ Disjoint (O (q j)) (O x)) : False := by
    obtain ⟨a, ha, ha'⟩ := not_disjoint_iff.mp hi
    obtain ⟨b, hb, hb'⟩ := not_disjoint_iff.mp hj
    have hc := (hW _ (hm _ _ _ ha ha') _ (hm _ _ _ hb hb')).2
    apply hq j
    exact mem_iUnion₂.mpr ⟨q i, ⟨i, hij, rfl⟩, _, hc, by simp only [smul_eq_mul]; group⟩
  have hd : Pairwise (fun i j ↦ Disjoint (O (q i)) (O (q j))) := by
    intro i j hne
    have hn (k : ℕ) : ¬Disjoint (O (q k)) (O (q k)) :=
      not_disjoint_iff.mpr ⟨_, mem_of_mem_nhds (ho _), mem_of_mem_nhds (ho _)⟩
    by_contra h
    exact (lt_or_gt_of_ne hne).elim (fun hlt ↦ uniq _ _ _ hlt h (hn j))
      (fun hlt ↦ uniq _ _ _ hlt (hn j) h)
  have ht' (x : G) : ∃ A ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (O (q n)) A := by
    refine ⟨_, ho x, ?_⟩
    by_cases e : ∀ n, Disjoint (O (q n)) (O x)
    · exact Eventually.of_forall e
    push Not at e
    obtain ⟨i, hi⟩ := e
    exact (eventually_gt_atTop i).mono fun n hn ↦ of_not_not fun h ↦ uniq x i n hn hi h
  have hn (x : G) : ¬IsOpen ({x} : Set G) := by
    intro hx
    obtain ⟨y, hy⟩ := exists_ne x
    have hall :=
      (show IsClopen ({x} : Set G) from ⟨isClosed_singleton, hx⟩).eq_univ (singleton_nonempty x)
    exact hy ((Set.ext_iff.mp hall y).mpr (mem_univ y))
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn _) _ (ho _) n
  obtain ⟨g, hg⟩ := exists_locally_finite_patch (fun n ↦ O (q n)) hd ht' f hf
  obtain ⟨n, hpos, he⟩ := ht.out g
  have hs : MapsTo (f n) (O (q n)) (O (q n)) := by
    intro y hy
    by_contra h
    exact h (((f n).injective (hf n _ h)).symm ▸ hy)
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n (hs.iterate i (mem_of_mem_nhds (ho _)))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

variable [T2Space G] [Nontrivial G] [PreconnectedSpace G]

private theorem invariant (hl : StronglyLocallyHomogeneousSpace G)
    (ht : TorsionHomeomorphismGroup G)
    {U : Set G} (hu : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ g v, v ∈ V → g * v * g⁻¹ ∈ U := by
  have hc : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2 * p.1) (𝓝 (1, 1)) (𝓝 1) := by
    simpa using (show Continuous (fun p : G × G ↦ p.1⁻¹ * p.2 * p.1) by fun_prop).tendsto (1, 1)
  have hm := hc hu
  rw [nhds_prod_eq] at hm
  obtain ⟨W, hw, hW⟩ := mem_prod_self_iff.mp hm
  obtain ⟨s, hs, hcov⟩ := cover hl ht W hw
  let A (x : G) := {v | x⁻¹ * v * x ∈ W}
  have ha (x : G) : A x ∈ 𝓝 (1 : G) := by
    have h : Continuous (fun v ↦ x⁻¹ * v * x) := by fun_prop
    exact h.continuousAt.preimage_mem_nhds (show W ∈ 𝓝 (x⁻¹ * 1 * x) by simpa)
  refine ⟨⋂ x ∈ s, A x, (biInter_mem hs).mpr fun x _ ↦ ha x, ?_⟩
  intro g v hv
  obtain ⟨x, hx, w, hw, he⟩ := mem_iUnion₂.mp (hcov (mem_univ g⁻¹))
  have h : w⁻¹ * (x⁻¹ * v * x) * w ∈ U :=
    hW (mk_mem_prod hw (mem_iInter₂.mp hv x hx))
  change x * w = g⁻¹ at he
  rw [← he, show g = (x * w)⁻¹ from by rw [he, inv_inv]]
  convert h using 1
  group

-- The left and right uniformities now coincide.
private theorem uniform (hl : StronglyLocallyHomogeneousSpace G)
    (ht : TorsionHomeomorphismGroup G) :
    @IsUniformGroup G (IsTopologicalGroup.rightUniformSpace G) _ := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsRightUniformGroup G := { uniformity_eq := rfl }
  have _ : IsLeftUniformGroup G := by
    refine { uniformity_eq := ?_ }
    change comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) = comap (fun p : G × G ↦ p.1⁻¹ * p.2) (𝓝 1)
    apply le_antisymm
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := invariant hl ht hU
      refine mem_comap.mpr ⟨V, hV, fun p hp ↦ hUS ?_⟩
      have := hVU p.1⁻¹ _ hp
      simp only [mem_preimage, inv_inv] at this ⊢
      convert this using 1
      group
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := invariant hl ht hU
      refine mem_comap.mpr ⟨V, hV, fun p hp ↦ hUS ?_⟩
      have := hVU p.1 _ hp
      simp only [mem_preimage] at this ⊢
      convert this using 1
      group
  exact IsUniformGroup.of_left_right

/-- A nontrivial connected Hausdorff topological group with strong local homogeneity
and periodic homeomorphisms admits a continuous injection into a compact Hausdorff group. -/
public theorem compact_embedding (G : Type u) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [Nontrivial G] [PreconnectedSpace G]
    (hl : StronglyLocallyHomogeneousSpace G) (ht : TorsionHomeomorphismGroup G) :
    ∃ (K : Type u) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), Continuous ι ∧ Injective ι := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := uniform hl ht
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G ↦ p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) :=
      (totallyBounded_iff_subset_finite_iUnion_nhds_one (α := G)).mpr (cover hl ht)
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g ↦ Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b ↦ congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  refine ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, ?_, ?_⟩
  · exact (UniformSpace.Completion.uniformContinuous_coe (Additive G)).continuous
  · exact (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).injective

end TopologyByExample.HomeoGroups.PeriodicGroup
