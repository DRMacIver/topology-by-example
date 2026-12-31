/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeriodicSubflow
import TopologyByExample.Theorems.PeriodicIsometries
import TopologyByExample.Theorems.PeriodicSamples
import TopologyByExample.Theorems.PeriodicMeanMetric
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.TypeStar

/-!
# Minimal periodic abelian actions on connected compact spaces

A compact connected Hausdorff space with a periodic abelian action
having finitely many dense orbits is a singleton if nonempty.
The countable factor associated to any real function supports a
continuous invariant mean pseudometric. Periodicity makes it trivial,
so the original function is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

open Filter
open scoped BigOperators Pointwise

variable {G H X M : Type*}

private theorem preconnected_of_factor {Y : Type*} [PseudoMetricSpace Y]
    [TopologicalSpace X] [CompactSpace X] [TopologicalSpace M] [T2Space M]
    (p : X → M) (hp : Continuous p) (hpc : IsPreconnected (range p))
    (q : X → Y) (hq : Continuous q) (hs : Function.Surjective q)
    (hz : ∀ x y, p x = p y → dist (q x) (q y) = 0) : PreconnectedSpace Y := by
  refine ⟨isPreconnected_closed_iff.mpr ?_⟩
  rintro U V hu hv hcov ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨a, rfl⟩ := hs x
  obtain ⟨b, rfl⟩ := hs y
  have hpu : IsClosed (p '' (q ⁻¹' U)) := ((hu.preimage hq).isCompact.image hp).isClosed
  have hpv : IsClosed (p '' (q ⁻¹' V)) := ((hv.preimage hq).isCompact.image hp).isClosed
  have hsub : range p ⊆ (p '' (q ⁻¹' U)) ∪ (p '' (q ⁻¹' V)) := by
    rintro _ ⟨u, rfl⟩
    rcases hcov (mem_univ (q u)) with hu | hv
    · exact Or.inl ⟨u, hu, rfl⟩
    · exact Or.inr ⟨u, hv, rfl⟩
  obtain ⟨_, -, ⟨u, hu', rfl⟩, ⟨v, hv', he⟩⟩ := isPreconnected_closed_iff.mp hpc
    _ _ hpu hpv hsub ⟨_, mem_range_self a, a, hx, rfl⟩ ⟨_, mem_range_self b, b, hy, rfl⟩
  refine ⟨q v, mem_univ _, ?_, hv'⟩
  rw [← hu.closure_eq, Metric.mem_closure_iff]
  exact fun ε hε ↦ ⟨q u, hu', by rw [hz _ _ he]; exact hε⟩

private theorem inherited_density {Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [PseudoMetricSpace Y] (q : X → Y) (hq : Continuous q) (hs : Function.Surjective q) :
    CompactSpace Y ∧ ∀ v : G → X, Dense (range v) → Dense (range (q ∘ v)) :=
  ⟨hs.compactSpace hq, fun _ hv ↦ hs.denseRange.comp hv hq⟩

variable [CommGroup G] [TopologicalSpace X] [CompactSpace X] [MulAction G X]

private theorem vanish_on_factor [TopologicalSpace M] [T2Space M]
    (ht : ∀ g : G, IsOfFinOrder g)
    (ho : ∃ S : Set X, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (hd : ∀ x : X, Dense (range fun g : G ↦ g • x))
    (p : X → M) (hp : Continuous p) (hpc : IsPreconnected (range p))
    (d : X → X → ℝ) (hc : Continuous (Function.uncurry d))
    (hself : ∀ x, d x x = 0) (hsym : ∀ x y, d x y = d y x)
    (htri : ∀ x y z, d x z ≤ d x y + d y z)
    (hi : ∀ (g : G) x y, d (g • x) (g • y) = d x y)
    (hz : ∀ x y, p x = p y → d x y = 0) : ∀ x y, d x y = 0 := by
  let m : PseudoMetricSpace X :=
    { dist := d
      dist_self := hself
      dist_comm := hsym
      dist_triangle := htri }
  have hq : @Continuous X X _ m.toUniformSpace.toTopologicalSpace id := by
    refine Metric.continuous_iff'.mpr fun x ε hε ↦ ?_
    have ht : Continuous (fun y ↦ d y x) := hc.comp (continuous_id.prodMk continuous_const)
    exact (ht.tendsto x).eventually (gt_mem_nhds (by rwa [hself]))
  obtain ⟨hk, hd'⟩ := inherited_density (G := G) id hq Function.surjective_id
  have hpc' := preconnected_of_factor p hp hpc id hq Function.surjective_id hz
  have hi' : IsIsometricSMul G X := ⟨fun g ↦ Isometry.of_dist_eq (hi g)⟩
  refine dist_eq_zero_of_periodic ht ho ?_
  exact fun x ↦ hd' _ (hd x)
variable [ContinuousConstSMul G X] [T2Space X] [CommGroup H] [Countable H]

omit [CompactSpace X] [T2Space X] [Countable H] in
private theorem finite_fibre_labels (ρ : H →* G)
    (ho : ∃ S : Set X, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x)) (f : X → ℝ) (hf : Continuous f) :
    ∃ S : Set X, S.Finite ∧ ∃ c : X → S,
      ∀ x y, c x = c y → (∀ h, f (ρ h • x) = f (ρ h • y)) →
        ∀ g : G, f (g • x) = f (g • y) := by
  obtain ⟨S, hS, hr⟩ := ho
  choose s hs g hg using hr
  refine ⟨S, hS, fun x ↦ ⟨s x, hs x⟩, fun x y he hxy a ↦ ?_⟩
  let b := g y * (g x)⁻¹
  have hb : b • x = y := by
    calc
      b • x = b • g x • s x := congrArg (b • ·) (hg x).symm
      _ = y := by unfold b; rw [mul_smul, inv_smul_smul,
        show s x = s y from congrArg Subtype.val he, hg]
  have hsub : range (fun h : H ↦ ρ h • x) ⊆ {z | f z = f (b • z)} := by
    rintro _ ⟨h, rfl⟩
    change f (ρ h • x) = f (b • ρ h • x)
    rw [smul_comm b (ρ h), hb]
    exact hxy h
  have hh : f (a • x) = f (b • a • x) := closure_minimal hsub
    (isClosed_eq hf (hf.comp (continuous_const_smul b))) (hd x _)
  rw [smul_comm b a, hb] at hh
  exact hh
private theorem constant_on_countable_factor [Nonempty X] (ρ : H →* G)
    (ht : ∀ g : G, IsOfFinOrder g) (ht' : ∀ h : H, IsOfFinOrder h)
    (ho : ∃ S : Set X, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (hd : ∀ x : X, Dense (range fun h : H ↦ ρ h • x))
    (f : X → ℝ) (hf : Continuous f) (hf1 : ∀ x, f x ∈ Icc (0 : ℝ) 1)
    (hpc : IsPreconnected (range fun x : X ↦ fun h : H ↦ f (ρ h • x))) :
    ∀ x y, f x = f y := by
  let p (x : X) (h : H) := f (ρ h • x)
  have hp : Continuous p := continuous_pi fun h ↦ hf.comp (continuous_const_smul _)
  have : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range hp)
  let q : X → range p := rangeFactorization p
  have hq : Continuous q := hp.subtype_mk _
  let u (a : G) (x : X) := f (a • x)
  have hu (a : G) : Continuous (u a) := hf.comp (continuous_const_smul _)
  obtain ⟨R, hR, c, hc⟩ := finite_fibre_labels ρ ho hd f hf
  have : Finite R := hR.to_subtype
  have hsep (x y : X) (he : c x = c y) (hp' : q x = q y) : ∀ a, u a x = u a y :=
    hc x y he (congrFun (congrArg Subtype.val hp'))
  obtain ⟨F, hne, hinv⟩ := finite_samples ht'
  obtain ⟨B, hbo, hB⟩ := exists_open_tests (range p)
  obtain ⟨S, hS, hr⟩ := ho
  have : Countable S := hS.countable.to_subtype
  let v (s : S) (h : H) := ρ h • (s : X)
  obtain ⟨φ, hφ, ha⟩ := convergent_frequencies F hne (fun s ↦ q ∘ v s) B
  have hmean (ε : ℝ) (hε : 0 < ε) :
      ∃ T : Set X, T.Countable ∧ ∀ x : X, ∃ y ∈ T, ∀ᶠ n in atTop,
        (𝔼 h ∈ F (φ n), dist (f (ρ h • x)) (f (ρ h • y))) ≤ ε := by
    choose a hlim using ha
    choose U hu₁ hu₂ using fun s ↦ countable_mean_approximations q hq u hu
      (fun _ _ ↦ hf1 _) c hsep B hbo hB (F ∘ φ) (fun _ ↦ hne _) (v s) (a s) (hlim s) hε
    refine ⟨⋃ s : S, (fun b : G ↦ b • (s : X)) '' U s,
      countable_iUnion fun s ↦ (hu₁ s).image _, fun x ↦ ?_⟩
    obtain ⟨y, hy, g, rfl⟩ := hr x
    obtain ⟨b, hb, hmean⟩ := hu₂ ⟨y, hy⟩ g
    refine ⟨b • y, mem_iUnion.mpr ⟨⟨y, hy⟩, b, hb, rfl⟩, ?_⟩
    have he (a : G) (h : H) : u a (v ⟨y, hy⟩ h) = f (ρ h • a • y) :=
      congrArg f (smul_comm a (ρ h) y)
    simpa only [Function.comp_apply, he] using hmean
  obtain ⟨d, hcont, hself, hsym, htri, hi, hz, hcst⟩ := exists_mean_metric ρ hd
    (F ∘ φ) (fun _ ↦ hne _) (fun a ↦ hφ.tendsto_atTop.eventually (hinv a)) f hf hf1 hmean
  have hd' (x : X) : Dense (range fun g : G ↦ g • x) :=
    (hd x).mono (range_subset_iff.mpr fun h ↦ mem_range_self (ρ h))
  exact hcst (vanish_on_factor ht ⟨S, hS, hr⟩ hd' p hp hpc d hcont hself hsym htri hi
    (fun x y h ↦ hz x y (congrFun h)))
/-- A minimal periodic abelian action with only finitely many orbits on a
connected compact Hausdorff space forces the space to have at most one point. -/
theorem subsingleton_of_periodic [PreconnectedSpace X]
    (ht : ∀ g : G, IsOfFinOrder g)
    (ho : ∃ S : Set X, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : G, g • y = x)
    (hd : ∀ x : X, Dense (range fun g : G ↦ g • x)) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  have : Nonempty X := ⟨x⟩
  obtain ⟨f, hx, hy, hf⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hxy)
  obtain ⟨H, hH, hproj⟩ := exists_detecting_subgroup hd f f.continuous
  obtain ⟨K, hne, hcl, hi, hmin⟩ := minimal_subflow (X := X) H
  obtain ⟨hle, hd'⟩ := dense_stabilizer_inclusion H hne hcl hi hmin
  have ho' := stabilizer_orbits H hne hcl hi hmin ho
  have : Nonempty K := hne.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hcl.isCompact
  have : ContinuousConstSMul (MulAction.stabilizer G K) K := by
    constructor
    intro g
    exact ((continuous_const_smul (g : G)).comp continuous_subtypeVal).subtype_mk _
  have htor (A : Subgroup G) (a : A) : IsOfFinOrder a :=
    (Submonoid.isOfFinOrder_coe (H := A.toSubmonoid) (x := a)).mp (ht a.val)
  let ρ := Subgroup.inclusion hle
  let v (z : K) := f z
  let p (z : X) (h : H) := f ((h : G) • z)
  have hp : Continuous p := continuous_pi fun _ ↦ f.continuous.comp (continuous_const_smul _)
  have hsurj (z : X) : ∃ w : K, p w = p z := by
    obtain ⟨w, hw, he⟩ := hproj K hne hcl hi z
    exact ⟨⟨w, hw⟩, funext he⟩
  have hpc : IsPreconnected (range fun z : K ↦ fun h : H ↦ v (ρ h • z)) := by
    have heq : range (fun z : K ↦ fun h : H ↦ v (ρ h • z)) = range p :=
      Set.Subset.antisymm (range_subset_iff.mpr fun z ↦ ⟨z.val, rfl⟩)
        (range_subset_iff.mpr hsurj)
    rw [heq]
    exact isPreconnected_range hp
  have hcst := constant_on_countable_factor ρ (htor _) (htor _) ho' hd' v
    (f.continuous.comp continuous_subtypeVal) (fun _ ↦ hf _) hpc
  obtain ⟨a, ha⟩ := hsurj x
  obtain ⟨b, hb⟩ := hsurj y
  have he : f x = f y := by
    have he' : p x 1 = p y 1 := by
      rw [← ha, ← hb]
      simpa only [p, Subgroup.coe_one, one_smul] using hcst a b
    simpa only [p, Subgroup.coe_one, one_smul] using he'
  exact zero_ne_one ((hx (mem_singleton x)).symm.trans (he.trans (hy (mem_singleton y))))

end TopologyByExample.HomeoGroups.AbelianOrbit
