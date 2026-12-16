/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# `TopologyByExample.Theorems.SquareCompactOpen`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.RigidSquare
section _Consolidated_001

/-!
# Homeomorphisms of squares with rigid coordinate structure

Suppose every homeomorphism of a square acts independently on the two coordinates,
possibly followed by a swap. Squaring removes the swap, and interchanging two
diagonal points requires interchanging their values on the base. If the base is
uniquely homogeneous, fixing two distinct points in one vertical line forces a
homeomorphism of the square to be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- Every homeomorphism is a product of two homeomorphisms, possibly followed
by the interchange of coordinates. -/
@[expose] def RigidSquare (X : Type) [TopologicalSpace X] : Prop :=
  ∀ e : X × X ≃ₜ X × X, ∃ f g : X ≃ₜ X,
    e = f.prodCongr g ∨ e = (f.prodCongr g).trans (Homeomorph.prodComm X X)

namespace RigidSquare

variable {X : Type} [TopologicalSpace X]

/-- A homeomorphism of the square is specified by two base homeomorphisms and one bit. -/
theorem countHomeo (h : RigidSquare X) [Nonempty X] [Countable X]
    [UniquelyHomogeneousSpace X] : CountableHomeomorphismGroup (X × X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have : Countable (X ≃ₜ X) :=
    Function.Injective.countable (f := fun e : X ≃ₜ X ↦ e x) fun f g he ↦
      (UniquelyHomogeneousSpace.out x (g x)).unique he rfl
  let q : Bool × (X ≃ₜ X) × (X ≃ₜ X) → (X × X ≃ₜ X × X)
    | (false, f, g) => f.prodCongr g
    | (true, f, g) => (f.prodCongr g).trans (Homeomorph.prodComm X X)
  have onto : Function.Surjective q := by
    intro e
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨(false, f, g), rfl⟩
    · exact ⟨(true, f, g), rfl⟩
  exact ⟨onto.countable⟩

/-- A square of a homogeneous space is homogeneous. -/
theorem homogeneous (_h : RigidSquare X) [UniquelyHomogeneousSpace X] :
    HomogeneousSpace (X × X) := by
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  exact PolishSpaces.prod_homogeneous

/-- The square has a single orbit when the base is nonempty and homogeneous. -/
theorem finiteOrbits (h : RigidSquare X) [UniquelyHomogeneousSpace X] :
    FinitelyManyOrbitsSpace (X × X) := by
  have := h.homogeneous
  exact homogeneous_finitelyManyOrbits

/-- The swap fixes the diagonal but is distinct from the identity. -/
theorem notUnique (_h : RigidSquare X) [Nontrivial X] :
    ¬ UniquelyHomogeneousSpace (X × X) := by
  intro hu
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have he : Homeomorph.prodComm X X = Homeomorph.refl (X × X) :=
    (hu.out (x, x) (x, x)).unique rfl rfl
  exact hxy (congrArg Prod.snd (DFunLike.congr_fun he (x, y)))

/-- An abelian transitive action would be sharply transitive. -/
theorem notAbelian (h : RigidSquare X) [Nontrivial X] [UniquelyHomogeneousSpace X] :
    ¬ AbelianHomeomorphismGroup (X × X) := by
  intro ha
  have := h.homogeneous
  exact h.notUnique homogeneous_abelian_uniquelyHomogeneous

/-- The fixed point property would pass to the base and force it to be a singleton. -/
theorem notHfpp (_h : RigidSquare X) [Nontrivial X] [UniquelyHomogeneousSpace X] :
    ¬ HomeomorphismFixedPointProperty (X × X) := by
  intro hf
  have : HomeomorphismFixedPointProperty X := (prod_hfpp_reflects (X := X) (Y := X)).1
  exact not_subsingleton X uniquelyHomogeneous_hfpp_subsingleton

/-- Squaring removes the coordinate swap. A common multiple of the two resulting
periods then gives a period for the square of the homeomorphism. -/
theorem torsion_iff (h : RigidSquare X) [Nonempty X] :
    TorsionHomeomorphismGroup (X × X) ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro ht
    exact (prod_torsion_reflects (X := X) (Y := X)).1
  intro ht
  constructor
  intro e
  have hs : ∃ f g : X ≃ₜ X, e^[2] = ⇑(f.prodCongr g) := by
    obtain ⟨a, b, rfl | rfl⟩ := h e
    · exact ⟨a.trans a, b.trans b, rfl⟩
    · exact ⟨a.trans b, b.trans a, rfl⟩
  obtain ⟨f, g, he⟩ := hs
  obtain ⟨m, hm, hf⟩ := ht.out f
  obtain ⟨n, hn, hg⟩ := ht.out g
  refine ⟨2 * (m * n), Nat.mul_pos (by decide) (Nat.mul_pos hm hn), ?_⟩
  rw [Function.iterate_mul, he]
  have h₁ : Function.Semiconj Prod.fst (f.prodCongr g) f := fun _ ↦ rfl
  have h₂ : Function.Semiconj Prod.snd (f.prodCongr g) g := fun _ ↦ rfl
  funext p
  apply Prod.ext
  · rw [h₁.iterate_right, Function.iterate_mul, hf, Function.iterate_id]
    rfl
  · rw [h₂.iterate_right, Nat.mul_comm, Function.iterate_mul, hg, Function.iterate_id]
    rfl

/-- An interchange of two diagonal points gives an interchange on the base. -/
theorem bihomogeneous_iff (h : RigidSquare X) :
    BihomogeneousSpace (X × X) ↔ BihomogeneousSpace X := by
  constructor
  · intro hb
    constructor
    intro x y
    obtain ⟨e, hx, hy⟩ := hb.out (x, x) (y, y)
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨f, congrArg Prod.fst hx, congrArg Prod.fst hy⟩
    · exact ⟨f, congrArg Prod.snd hx, congrArg Prod.snd hy⟩
  intro hb
  exact PolishSpaces.prod_bihomogeneous

/-- Two points sharing a coordinate cannot be sent to two differing in both. -/
theorem notStronglyTwo (h : RigidSquare X) [Nontrivial X] :
    ¬ StronglyTwoHomogeneousSpace (X × X) := by
  intro ht
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨e, he, he'⟩ := ht.out (x, x) (x, y) (x, x) (y, y)
    (fun a ↦ hxy (congrArg Prod.snd a)) (fun a ↦ hxy (congrArg Prod.fst a))
  obtain ⟨f, g, rfl | rfl⟩ := h e
  · exact hxy ((congrArg Prod.fst he).symm.trans (congrArg Prod.fst he'))
  · exact hxy ((congrArg Prod.snd he).symm.trans (congrArg Prod.snd he'))

private theorem fixed_line (h : RigidSquare X) [UniquelyHomogeneousSpace X]
    (e : X × X ≃ₜ X × X) {x y z : X} (hyz : y ≠ z)
    (hy : e (x, y) = (x, y)) (hz : e (x, z) = (x, z)) :
    e = Homeomorph.refl _ := by
  obtain ⟨f, g, rfl | rfl⟩ := h e
  · have hf : f = Homeomorph.refl X :=
      (UniquelyHomogeneousSpace.out x x).unique (congrArg Prod.fst hy) rfl
    have hg : g = Homeomorph.refl X :=
      (UniquelyHomogeneousSpace.out y y).unique (congrArg Prod.snd hy) rfl
    rw [hf, hg]
    rfl
  · exact (hyz ((congrArg Prod.snd hy).symm.trans (congrArg Prod.snd hz))).elim

/-- Deleting two points on a vertical line leaves no nonidentity homeomorphism
supported in the complement. Strong local homogeneity would force discreteness. -/
theorem notSlh (h : RigidSquare X) [T1Space X] [UniquelyHomogeneousSpace X]
    (hn : ¬ T2Space X) : ¬ StronglyLocallyHomogeneousSpace (X × X) := by
  intro hs
  apply hn
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hn inferInstance
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨y, hy⟩ := exists_ne x
    let W := ({(y, x), (y, y)} : Set (X × X))ᶜ
    have ho : IsOpen W := ((Set.finite_singleton _).insert _).isClosed.isOpen_compl
    have hx : (x, x) ∈ W := by simp [W, hy.symm]
    obtain ⟨U, hu, hxu, hsub, move⟩ := hs.out (x, x) W ho hx
    have he : U = {(x, x)} := by
      apply Set.eq_singleton_iff_unique_mem.mpr
      refine ⟨hxu, fun z hz ↦ ?_⟩
      obtain ⟨e, he, hfix⟩ := move z hz (x, x) hxu
      have hr := h.fixed_line e hy.symm
        (hfix (y, x) fun h' ↦ (hsub h') (by simp))
        (hfix (y, y) fun h' ↦ (hsub h') (by simp))
      rw [hr] at he
      exact he
    rw [he] at hu
    have heq : ({x} : Set X) = (fun z : X ↦ (z, x)) ⁻¹' {(x, x)} := by ext z; simp
    rw [heq]
    exact hu.preimage (continuous_id.prodMk continuous_const)
  infer_instance

end RigidSquare

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SquareCompactOpen
section _Consolidated_002

/-!
# The compact-open topology on homeomorphisms of a square

When every homeomorphism acts coordinatewise up to swapping the factors,
the two coordinates on the diagonal determine it up to two choices. This
transfers discreteness to the square. When compact subsets are finite, the
action on the first coordinate embeds the original homeomorphism group.
This transfers a failure of the topological group property to the square.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X]

private theorem continuous_diagonal {Y : Type} [TopologicalSpace Y]
    {F : Y → X × X ≃ₜ X × X}
    (hc : @Continuous _ _ _ (compactOpenHomeoTopology (X × X)) F)
    (p : X × X → X) (hp : Continuous p)
    (r : Y → X ≃ₜ X) (hr : ∀ y x, p (F y (x, x)) = r y x) :
    @Continuous _ _ _ (compactOpenHomeoTopology X) r := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
  intro K hk U hu
  let d : X → X × X := fun x ↦ (x, x)
  have he : {y | MapsTo (r y) K U} =
      (fun y ↦ (F y).toContinuousMap) ⁻¹'
      {f : C(X × X, X × X) | MapsTo f (d '' K) (p ⁻¹' U)} := by
    ext y
    change MapsTo (r y) K U ↔ MapsTo (F y) (d '' K) (p ⁻¹' U)
    constructor
    · rintro h _ ⟨x, hx, rfl⟩
      change p (F y (x, x)) ∈ U
      exact (hr y x).symm ▸ h hx
    · intro h x hx
      rw [← hr]
      exact h (mem_image_of_mem d hx)
  change IsOpen {y | MapsTo (r y) K U}
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo (hk.image (continuous_id.prodMk continuous_id))
    (hu.preimage hp)).preimage (continuous_induced_dom.comp hc)

/-- On a square with no other homeomorphisms, discreteness passes to the square. -/
theorem square_discrete [T1Space X]
    (hd : @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X))
    (h : RigidSquare X) :
    CompactOpenHomeoGroup (X × X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  have : T1Space (X × X ≃ₜ X × X) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  have hex (e : X × X ≃ₜ X × X) : ∃ f g : X ≃ₜ X,
      (∀ x, (e (x, x)).1 = f x) ∧ (∀ x, (e (x, x)).2 = g x) ∧
      (e = f.prodCongr g ∨ e = (g.prodCongr f).trans (Homeomorph.prodComm X X)) := by
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨f, g, fun _ ↦ rfl, fun _ ↦ rfl, .inl rfl⟩
    · exact ⟨g, f, fun _ ↦ rfl, fun _ ↦ rfl, .inr rfl⟩
  choose f g hf hg hb using hex
  have cf : Continuous f := continuous_diagonal continuous_id _ continuous_fst f hf
  have cg : Continuous g := continuous_diagonal continuous_id _ continuous_snd g hg
  have : DiscreteTopology (X × X ≃ₜ X × X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    let S := (f ⁻¹' {f e}) ∩ (g ⁻¹' {g e})
    have ho : IsOpen S := ((isOpen_discrete _).preimage cf).inter ((isOpen_discrete _).preimage cg)
    have hs : S.Finite := by
      refine (finite_singleton ((g e).prodCongr (f e) |>.trans (Homeomorph.prodComm X X))
        |>.insert ((f e).prodCongr (g e))).subset ?_
      rintro u ⟨hu, hv⟩
      change f u = f e at hu
      change g u = g e at hv
      rw [mem_insert_iff, mem_singleton_iff, ← hu, ← hv]
      exact hb u
    have he : e ∈ S := ⟨rfl, rfl⟩
    simpa [inter_eq_right.mpr (singleton_subset_iff.mpr he)] using
      ho.sdiff (hs.sdiff (t := {e})).isClosed
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩


/-- If compact sets are finite, failure of continuity of the homeomorphism
group operations passes to the square. -/
theorem square_not_cog (hk : ∀ K : Set X, IsCompact K → K.Finite)
    (hn : ¬ CompactOpenHomeoGroup X) : ¬ CompactOpenHomeoGroup (X × X) := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  let L (f : X ≃ₜ X) := f.prodCongr (Homeomorph.refl X)
  have hc : Continuous L := by
    rw [continuous_iff_continuousAt]
    intro f
    change Tendsto L (𝓝 f) (𝓝 (L f))
    conv => arg 3; rw [nhds_induced]
    rw [tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hu hmap
    have hf : K.Finite :=
      ((hk _ (hK.image continuous_fst)).prod (hk _ (hK.image continuous_snd))).subset
        fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩
    change ∀ᶠ g in 𝓝 f, ∀ z ∈ K, L g z ∈ U
    apply (eventually_all_finite hf).mpr
    intro z hz
    have he : Continuous (fun g : X ≃ₜ X ↦ g z.1) :=
      (show Continuous (fun g : C(X, X) ↦ g z.1) from continuous_eval_const _).comp
        (continuous_induced_dom (f := Homeomorph.toContinuousMap))
    exact ((he.prodMk (continuous_const (y := z.2))).continuousAt
      (hu.mem_nhds (hmap hz)))
  apply hn
  constructor
  · exact continuous_diagonal (h.continuous_comp.comp
      ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))) _ continuous_fst _
      (fun _ _ ↦ rfl)
  · exact continuous_diagonal (h.continuous_symm.comp hc) _ continuous_fst _ (fun _ _ ↦ rfl)

end TopologyByExample.HomeoGroups

end
end _Consolidated_002
