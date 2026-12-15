/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Local connectedness of contractible and simply connected groups

A contractible topological group is locally path connected. To see why simple
connectedness is insufficient, wind the real line into a countable product of
circles. The periods 1, 2, 3, ... make the map injective. Paths still lift
continuously to the real line, but the inverse map is discontinuous even at
the identity since the factorials converge there.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace Set Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.WindingGroup

open FrontierMined

noncomputable section

private abbrev T := AddCircle (1 : ℝ)

private def wind : ℝ →+ (ℕ → T) where
  toFun x n := ((x / ((n : ℝ) + 1) : ℝ) : T)
  map_zero' := by ext n; simp
  map_add' x y := by ext n; simp [add_div]

private abbrev G := Multiplicative wind.range

private instance : T2Space G := inferInstanceAs (T2Space wind.range)

private def j (x : ℝ) : G := Multiplicative.ofAdd (wind.rangeRestrict x)

private def coord (n : ℕ) (y : G) : T := y.toAdd.val n

private theorem continuous_coord (n : ℕ) : Continuous (coord n) := by
  exact (continuous_apply n).comp (continuous_subtypeVal.comp continuous_toAdd)

private theorem continuous_j : Continuous j := by
  have h : Continuous wind := continuous_pi fun n ↦
    (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const ((n : ℝ) + 1))
  exact continuous_ofAdd.comp (h.subtype_mk fun x ↦ ⟨x, rfl⟩)

private theorem coord_zero (x : ℝ) : coord 0 (j x) = (x : T) := by
  change (((x / ((0 : ℕ) + 1 : ℝ)) : ℝ) : T) = _
  simp

private theorem bijective_j : Function.Bijective j := by
  constructor
  · intro x y h
    obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
    have hevent (u : ℝ) : ∀ᶠ n : ℕ in atTop, u / ((n : ℝ) + 1) ∈ e.source := by
      have ht : Tendsto (fun n : ℕ ↦ u / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop (tendsto_atTop_mono
          (f := fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ le_add_of_nonneg_right zero_le_one)
          tendsto_natCast_atTop_atTop)
      exact ht.eventually (e.open_source.eventually_mem h0)
    obtain ⟨n, hx, hy⟩ := ((hevent x).and (hevent y)).exists
    apply (div_left_inj₀ (show (n : ℝ) + 1 ≠ 0 by positivity)).mp
    apply e.injOn hx hy
    rw [← he]
    exact congrArg (coord n) h
  · intro y
    obtain ⟨x, hx⟩ := y.toAdd.property
    exact ⟨x, congrArg Multiplicative.ofAdd (Subtype.ext hx)⟩

private theorem coord_smul (n : ℕ) (y : G) : (n + 1) • coord n y = coord 0 y := by
  obtain ⟨x, rfl⟩ := bijective_j.surjective y
  rw [coord_zero]
  change (n + 1) • (((x / ((n : ℝ) + 1)) : ℝ) : T) = _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_add, Nat.cast_one,
    mul_div_cancel₀ _ (by positivity)]

/-- The zeroth coordinate determines a continuous map from a connected space once its
value at a single point is given. Each other coordinate lifts the zeroth coordinate
through a finite covering of the circle. -/
private theorem unique_lift {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → G} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, coord 0 (f x) = coord 0 (g x)) (x₀ : X) (h₀ : f x₀ = g x₀) :
    f = g := by
  have eq (n : ℕ) : coord n ∘ f = coord n ∘ g := by
    apply (AddCircle.isAddQuotientCoveringMap_nsmul_of_ne_zero
      (1 : ℝ) (n + 1)).isCoveringMap.eq_of_comp_eq
      ((continuous_coord n).comp hf) ((continuous_coord n).comp hg) _ x₀
    · exact congrArg (coord n) h₀
    · funext x
      simp only [Function.comp_apply, coord_smul, he]
  funext x
  exact congrArg Multiplicative.ofAdd (Subtype.ext (funext fun n ↦ congrFun (eq n) x))

private theorem path_lift {x y : ℝ} (p : Path (j x) (j y)) :
    ∃ q : Path x y, q.map continuous_j = p := by
  let u : C(I, T) := ⟨coord 0 ∘ p, (continuous_coord 0).comp p.continuous⟩
  have h₀ : u 0 = (x : T) := by change coord 0 (p 0) = _; rw [p.source, coord_zero]
  obtain ⟨v, hv, h⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).exists_path_lifts u x h₀
  have he : j ∘ v = p := by
    apply unique_lift (continuous_j.comp v.continuous) p.continuous _ 0
    · simp [h]
    · intro t
      rw [Function.comp_apply, coord_zero]
      exact congrFun hv t
  have h₁ : v 1 = y := bijective_j.injective ((congrFun he 1).trans p.target)
  exact ⟨⟨v, h, h₁⟩, Path.ext he⟩

private theorem simply : SimplyConnectedSpace G := by
  rw [simply_connected_iff_paths_homotopic']
  refine ⟨bijective_j.surjective.pathConnectedSpace continuous_j, ?_⟩
  intro x y
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  intro p q
  obtain ⟨u, rfl⟩ := path_lift p
  obtain ⟨v, rfl⟩ := path_lift q
  exact (SimplyConnectedSpace.paths_homotopic u v).map ⟨j, continuous_j⟩

private theorem factorial_tendsto :
    Tendsto (fun n : ℕ ↦ j n.factorial) atTop (𝓝 (j 0)) := by
  have ht : Tendsto (fun n : ℕ ↦ wind n.factorial) atTop (𝓝 (wind 0)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    obtain ⟨k, hk⟩ := Nat.dvd_factorial (Nat.succ_pos i) hn
    rw [map_zero, Pi.zero_apply]
    change (0 : T) = (((n.factorial : ℝ) / ((i : ℝ) + 1) : ℝ) : T)
    rw [hk, Nat.cast_mul, Nat.cast_succ, mul_div_cancel_left₀ _ (by positivity)]
    exact (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨k, by simp⟩ |>.symm
  have ht' : Tendsto (fun n : ℕ ↦ wind.rangeRestrict n.factorial) atTop
      (𝓝 (wind.rangeRestrict 0)) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ht
  exact (continuous_ofAdd.tendsto _).comp ht'

private theorem not_local : ¬ LocallyConnectedSpace G := by
  intro h
  obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
  let V := e '' (e.source ∩ Iio 1)
  have hV : IsOpen V := e.isOpen_image_of_subset_source (e.open_source.inter isOpen_Iio)
    inter_subset_left
  have hmem : coord 0 (j 0) ∈ V := ⟨0, ⟨h0, zero_lt_one⟩,
    (congrFun he 0).symm.trans (coord_zero 0).symm⟩
  obtain ⟨U, hUV, hU, hU0, hUc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    h (j 0) _ ((hV.preimage (continuous_coord 0)).mem_nhds hmem)
  have : ConnectedSpace U := isConnected_iff_connectedSpace.mp hUc
  let f : U → G := fun u ↦ j (e.symm (coord 0 u))
  have ht (u : U) : coord 0 u ∈ e.target := by
    obtain ⟨x, hx, heq⟩ := hUV u.property
    rw [← heq]
    exact e.map_source hx.1
  have hf : Continuous f := continuous_j.comp <|
    e.continuousOn_symm.comp_continuous ((continuous_coord 0).comp continuous_subtypeVal) ht
  have eq : f = Subtype.val := by
    apply unique_lift hf continuous_subtypeVal _ ⟨j 0, hU0⟩
    · change j (e.symm (coord 0 (j 0))) = j 0
      rw [coord_zero, congrFun he 0, e.left_inv h0]
    · intro u
      change coord 0 (j _) = coord 0 u
      rw [coord_zero, he, e.right_inv (ht u)]
  obtain ⟨n, hn⟩ := (factorial_tendsto.eventually (hU.eventually_mem hU0)).exists
  obtain ⟨x, hx, heq⟩ := hUV hn
  have hh := congrFun eq ⟨j n.factorial, hn⟩
  change j (e.symm (coord 0 (j n.factorial))) = j n.factorial at hh
  rw [← heq, e.left_inv hx.1] at hh
  exact (not_lt.mpr (show (1 : ℝ) ≤ n.factorial by exact_mod_cast Nat.factorial_pos n))
    ((bijective_j.injective hh) ▸ (show x < 1 from hx.2))

private theorem grp : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩

private theorem homogeneous : HomogeneousSpace G :=
  ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y / x), div_mul_cancel y x⟩⟩

private theorem arc : InjectivelyPathConnectedSpace G := by
  constructor
  intro x y hxy
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  obtain ⟨p, hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := ℝ)).exists_injective_path
    x y (fun h ↦ hxy (congrArg j h))
  exact ⟨p.map continuous_j, bijective_j.injective.comp hp⟩

/-- Adjust a contraction by translation so that the chosen point stays fixed. Compactness
of the time interval keeps all sufficiently nearby trajectories in the prescribed open set. -/
private theorem contractible_group {X : Type} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [ContractibleSpace X] : LocallyPathConnectedSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨a, ⟨H⟩⟩ := id_nullhomotopic X
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hU hx
  let F : I × X → X := fun z ↦ H z / H (z.1, x) * x
  have hf : Continuous F := by unfold F; fun_prop
  have hx' : (univ : Set I) ×ˢ {x} ⊆ F ⁻¹' U := by
    rintro ⟨t,y⟩ ⟨-, rfl : y = x⟩
    simpa [F] using hx
  obtain ⟨s,V,-,hv,hs,hxv,hsub⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hU.preimage hf) hx'
  filter_upwards [hv.mem_nhds (hxv rfl)] with y hy
  let p : Path y x :=
    { toFun t := F (t, y)
      continuous_toFun := hf.comp (continuous_id.prodMk continuous_const)
      source' := by simp [F]
      target' := by simp [F] }
  exact (show JoinedIn U y x from ⟨p, fun t ↦ hsub ⟨hs trivial,hy⟩⟩).symm

/-- TBE-OP-8707. A contractible group is locally path connected. -/
public theorem op8707 : ¬ Curated100Frontier8707 := by
  rintro ⟨X, t, g, h, hn⟩
  have : LocallyPathConnectedSpace X := contractible_group
  exact hn inferInstance

/-- TBE-OP-8736. The winding group is simply connected but fails local connectedness. -/
public theorem op8736 : Curated100Frontier8736 :=
  ⟨G, inferInstance, grp, simply, not_local⟩

/-- TBE-OP-8851. The winding group contains an arc joining each pair of distinct points. -/
public theorem op8851 : Curated100Frontier8851 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), not_local⟩

/-- TBE-OP-8900. Local path connectedness would imply local connectedness. -/
public theorem op8900 : Curated100Frontier8900 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9049. Translation turns a contraction into one fixing a prescribed point. -/
public theorem op9049 : ¬ Curated100Frontier9049 := by
  rintro ⟨X, t, g, h, hn⟩
  exact hn contractible_group

/-- TBE-OP-9113. Local path connectedness fails even with simple connectedness. -/
public theorem op9113 : Curated100Frontier9113 :=
  ⟨G, inferInstance, grp, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9129. Translations give the homogeneous version. -/
public theorem op9129 : Curated100Frontier9129 :=
  ⟨G, inferInstance, homogeneous, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9264. Local arc connectedness would imply local connectedness. -/
public theorem op9264 : Curated100Frontier9264 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9336. The winding group is homogeneous and simply connected. -/
public theorem op9336 : Curated100Frontier9336 :=
  ⟨G, inferInstance, homogeneous, simply, not_local⟩

end

end TopologyByExample.OpenProblems.Solutions.WindingGroup
