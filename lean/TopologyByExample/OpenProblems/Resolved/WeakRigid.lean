/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakLoops
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Spaces.BabelCube
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A uniquely homogeneous space with infinite fundamental group

We answer three catalogue questions with the weak topology of the rigid system of lines. The
translations are the only homeomorphisms. Hence the space is uniquely homogeneous and
bihomogeneous, and each homeomorphism is an involution. The fundamental group is infinite, the
first homology group is not trivial, and no neighbourhood of a point is contractible, since the
loops of the pseudocircle lift to loops in arbitrarily small neighbourhoods and can be recovered
from their lifts on compact sets. The space is locally path connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology unitInterval Convexity

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

attribute [local instance] weakTopology

open Pseudocircle

private theorem homotopic_of_le {p q : Path a₀ a₀} (h : ∀ t, q t ≤ p t) : p.Homotopic q := by
  have h1 := FinitePoset.homotopicRel_of_le (f := q.toContinuousMap)
    (g := p.toContinuousMap) h
  refine h1.mono' ?_
  rintro t (rfl | rfl)
  · exact q.source.trans p.source.symm
  · exact q.target.trans p.target.symm

/-- Loops with homotopic lifts are homotopic. -/
theorem Lifting.homotopic {W : Set Pt} {u : Pt} (Λ : Lifting W u) {p q : Path a₀ a₀}
    (h : (Λ.lift p).Homotopic (Λ.lift q)) : p.Homotopic q := by
  obtain ⟨H⟩ := h
  obtain ⟨φ, hφ, hu, hle⟩ := Λ.exists_map _ (isCompact_range H.continuous)
  have hφH : Continuous fun z ↦ φ (H z) :=
    hφ.comp_continuous H.continuous fun z ↦ mem_range_self z
  have h0 (t : I) : H (0, t) = Λ.lift p t := H.map_zero_left t
  have h1 (t : I) : H (1, t) = Λ.lift q t := H.map_one_left t
  let p' : Path a₀ a₀ :=
    { toFun := fun t ↦ φ (H (0, t))
      continuous_toFun := hφH.comp (by fun_prop)
      source' := by rw [h0, Path.source, hu]
      target' := by rw [h0, Path.target, hu] }
  let q' : Path a₀ a₀ :=
    { toFun := fun t ↦ φ (H (1, t))
      continuous_toFun := hφH.comp (by fun_prop)
      source' := by rw [h1, Path.source, hu]
      target' := by rw [h1, Path.target, hu] }
  have hp : p.Homotopic p' := homotopic_of_le fun t ↦ by
    change φ (H (0, t)) ≤ p t
    rw [h0]
    exact hle p t
  have hq : q.Homotopic q' := homotopic_of_le fun t ↦ by
    change φ (H (1, t)) ≤ q t
    rw [h1]
    exact hle q t
  have hpq : p'.Homotopic q' := by
    refine ⟨{
      toFun := fun z ↦ φ (H z)
      continuous_toFun := hφH
      map_zero_left := fun _ ↦ rfl
      map_one_left := fun _ ↦ rfl
      prop' := ?_ }⟩
    rintro s t (rfl | rfl)
    · change φ (H (s, 0)) = φ (H (0, 0))
      rw [H.source, H.source]
    · change φ (H (s, 1)) = φ (H (0, 1))
      rw [H.target, H.target]
  exact (hp.trans hpq).trans hq.symm

private theorem exists_not_homotopic : ∃ p q : Path a₀ a₀, ¬ p.Homotopic q := by
  by_contra! h
  obtain ⟨e⟩ := Pseudocircle.fundamentalGroup a₀
  have : Subsingleton (FundamentalGroup Pseudocircle a₀) := by
    refine ⟨fun x y ↦ ?_⟩
    have h1 (z w : Path.Homotopic.Quotient a₀ a₀) : z = w :=
      Quotient.inductionOn₂ z w fun p q ↦ Quotient.sound (h p q)
    exact congrArg FundamentalGroup.fromPath (h1 x.toPath y.toPath)
  have h1 := e.symm.toEquiv.injective (Subsingleton.elim
    (e.symm (Multiplicative.ofAdd 0)) (e.symm (Multiplicative.ofAdd 1)))
  exact absurd (Multiplicative.ofAdd.injective h1) (by decide)

/-- No open neighbourhood is contractible. -/
theorem not_contractible {W : Set Pt} (hW : IsOpen W) (h0 : zero ∈ W) :
    ¬ ContractibleSpace W := by
  intro hc
  obtain ⟨Λ⟩ := nonempty_lifting hW h0
  obtain ⟨p, q, hpq⟩ := exists_not_homotopic
  refine hpq (Λ.homotopic ?_)
  let P (p : Path a₀ a₀) : Path (⟨zero, h0⟩ : W) ⟨zero, h0⟩ :=
    { toFun := fun t ↦ ⟨Λ.lift p t, Λ.mem p t⟩
      continuous_toFun := (Λ.lift p).continuous.subtype_mk _
      source' := Subtype.ext (Λ.lift p).source
      target' := Subtype.ext (Λ.lift p).target }
  exact (SimplyConnectedSpace.paths_homotopic (P p) (P q)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

/-- The fundamental group is infinite. -/
theorem infinite_fundamentalGroup : Infinite (FundamentalGroup Pt zero) := by
  obtain ⟨Λ⟩ := nonempty_lifting isOpen_univ (mem_univ zero)
  obtain ⟨e⟩ := Pseudocircle.fundamentalGroup a₀
  have : Infinite (FundamentalGroup Pseudocircle a₀) := Infinite.of_injective _ e.symm.injective
  let f (x : FundamentalGroup Pseudocircle a₀) : FundamentalGroup Pt zero :=
    FundamentalGroup.fromPath ⟦Λ.lift (Quotient.out x.toPath)⟧
  refine Infinite.of_injective f fun x y h ↦ ?_
  have h1 := Λ.homotopic (Quotient.exact (congrArg FundamentalGroup.toPath h))
  have h2 : x.toPath = y.toPath := by
    rw [← Quotient.out_eq x.toPath, ← Quotient.out_eq y.toPath]
    exact Quotient.sound h1
  exact congrArg FundamentalGroup.fromPath h2

/-- There is a bihomogeneous space whose homeomorphisms are involutions and whose fundamental
group is infinite. -/
theorem op11391 : FrontierMined.RankedTriple0591 :=
  ⟨Pt, weakTopology, remembers.bihomogeneous,
    fun h ↦ @not_finite _ infinite_fundamentalGroup (h.out zero), remembers.torsion⟩

/-- There is a uniquely homogeneous, locally path connected space that is not locally
contractible. -/
theorem op11492 : FrontierMined.RankedTriple0964 := by
  refine ⟨Pt, weakTopology, fun h ↦ ?_, locallyPathConnected, remembers.uniquelyHomogeneous⟩
  obtain ⟨s, hs, hso, -, hc⟩ := h zero univ Filter.univ_mem
  exact not_contractible hso (mem_of_mem_nhds hs) hc

/-! ### Homology -/

private theorem map_pathChain {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) {x y : X} (γ : Path x y) :
    concreteMapChain ℤ f 1 (pathChain γ) = pathChain (γ.map f.continuous) := by
  rw [pathChain, concreteMapChain_single]
  rfl

private theorem exists_restrict {X : Type} [TopologicalSpace X] {K : Set X} {n : ℕ}
    (c : ConcreteChain ℤ X n) (hc : ∀ s ∈ c.support, range s ⊆ K) :
    ∃ c' : ConcreteChain ℤ K n,
      concreteMapChain ℤ (⟨Subtype.val, continuous_subtypeVal⟩ : C(K, X)) n c' = c := by
  change c ∈ LinearMap.range _
  rw [← Finsupp.sum_single c]
  refine Submodule.sum_mem _ fun s hs ↦ ?_
  refine ⟨Finsupp.single ⟨fun t ↦ ⟨s t, hc s hs (mem_range_self t)⟩,
    s.continuous.subtype_mk _⟩ (c s), ?_⟩
  rw [concreteMapChain_single]
  rfl

private theorem mapChain_injective {X : Type} [TopologicalSpace X] {K : Set X} (n : ℕ) :
    Function.Injective (concreteMapChain ℤ (⟨Subtype.val, continuous_subtypeVal⟩ : C(K, X)) n) := by
  refine Finsupp.mapDomain_injective fun s t h ↦ ?_
  ext z
  exact congrArg (fun r : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ r z) h

/-- A loop whose lift is a boundary is a boundary. -/
theorem Lifting.boundary {W : Set Pt} {u : Pt} (Λ : Lifting W u) {p : Path a₀ a₀}
    (h : pathChain (Λ.lift p) ∈ LinearMap.range (concreteBoundary ℤ Pt 1)) :
    pathChain p ∈ LinearMap.range (concreteBoundary ℤ Pseudocircle 1) := by
  obtain ⟨c, hc⟩ := h
  let K : Set Pt := (⋃ s ∈ c.support, range s) ∪ range (Λ.lift p)
  have hK : IsCompact K :=
    (c.support.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous).union
      (isCompact_range (Λ.lift p).continuous)
  obtain ⟨φ, hφ, hu, hle⟩ := Λ.exists_map K hK
  have hK' (t : I) : Λ.lift p t ∈ K := Or.inr (mem_range_self t)
  let u' : K := ⟨u, by simpa using hK' 0⟩
  let r : Path u' u' :=
    { toFun := fun t ↦ ⟨Λ.lift p t, hK' t⟩
      continuous_toFun := (Λ.lift p).continuous.subtype_mk _
      source' := Subtype.ext (Λ.lift p).source
      target' := Subtype.ext (Λ.lift p).target }
  let ι : C(K, Pt) := ⟨Subtype.val, continuous_subtypeVal⟩
  let ψ : C(K, Pseudocircle) := ⟨K.domRestrict φ, hφ.domRestrict⟩
  obtain ⟨c', hc'⟩ := exists_restrict (K := K) c fun s hs ↦
    (subset_biUnion_of_mem (u := fun s : C(StdSimplex ℝ (Fin 3), Pt) ↦ range s) hs).trans
      subset_union_left
  have h1 : concreteBoundary ℤ K 1 c' = pathChain r := by
    refine mapChain_injective 1 ?_
    have h2 := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ ι 1) c'
    simp only [LinearMap.comp_apply] at h2
    refine h2.symm.trans ?_
    rw [show concreteMapChain ℤ ι 2 c' = c from hc', hc]
    exact (map_pathChain ι r).symm
  let r' : Path a₀ a₀ := (r.map ψ.continuous).cast hu.symm hu.symm
  have h3 : pathChain r' ∈ LinearMap.range (concreteBoundary ℤ Pseudocircle 1) := by
    refine ⟨concreteMapChain ℤ ψ 2 c', ?_⟩
    have h2 := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ ψ 1) c'
    simp only [LinearMap.comp_apply] at h2
    rw [h2, h1]
    exact map_pathChain ψ r
  have h4 : p.Homotopic r' := homotopic_of_le fun t ↦ hle p t
  have h5 := Submodule.add_mem _ (pathChain_sub_mem_range_d2_of_homotopic h4) h3
  rwa [sub_add_cancel] at h5

private theorem exists_not_boundary : ∃ p : Path a₀ a₀,
    pathChain p ∉ LinearMap.range (concreteBoundary ℤ Pseudocircle 1) := by
  by_contra! h
  refine Pseudocircle.not_trivialFirst ⟨?_⟩
  refine (singularHomologyOneEquivConcreteH1 Pseudocircle).toEquiv.subsingleton_congr.mpr ⟨?_⟩
  have key (y : ConcreteH1 Pseudocircle) : y = 0 := by
    refine Submodule.Quotient.induction_on _ y fun z ↦ ?_
    rw [← Submodule.Quotient.mk_zero, concreteH1_mk_eq_iff]
    have h1 := hurewicz_loop_chain_homologous
      (fun x ↦ PathConnectedSpace.somePath a₀ x) _ (fun _ ↦ rfl) z.val
    rw [LinearMap.mem_ker.mp z.property, map_zero, add_zero] at h1
    have h2 := (Submodule.sub_mem_iff_right _ (by
      rw [Finsupp.lsum_apply]
      exact Submodule.sum_mem _ fun s _ ↦ Submodule.smul_mem _ _ (h _))).mp h1
    change z.val - 0 ∈ _
    rwa [sub_zero]
  exact fun x y ↦ (key x).trans (key y).symm

/-- There is a homogeneous space whose homeomorphisms are involutions and whose first homology
group is not trivial. -/
theorem op11351 : FrontierMined.RankedTriple0428 := by
  refine ⟨Pt, weakTopology, ?_, remembers.torsion, fun h ↦ ?_⟩
  · have := remembers.bihomogeneous
    exact PolishSpaces.bihomogeneous_homogeneous
  · obtain ⟨Λ⟩ := nonempty_lifting isOpen_univ (mem_univ zero)
    obtain ⟨p, hp⟩ := exists_not_boundary
    refine hp (Λ.boundary ?_)
    have h1 : Subsingleton (ConcreteH1 Pt) :=
      (singularHomologyOneEquivConcreteH1 Pt).toEquiv.subsingleton_congr.mp h.out
    have h2 := (concreteH1_mk_eq_iff ⟨_, pathChain_mem_concreteZ1 (Λ.lift p)⟩ 0).mp
      (Subsingleton.elim _ _)
    change pathChain (Λ.lift p) - 0 ∈ _ at h2
    rwa [sub_zero] at h2

end TopologyByExample.OpenProblems.Resolved.RigidLines
