/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle04`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SharpOrbits
section _Consolidated_001

/-!
# Sharp transitivity and clopen sets

On a uniquely homogeneous space no nonidentity homeomorphism fixes a point.
This restricts how a clopen piece can meet its translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [UniquelyHomogeneousSpace X]

private theorem eq_id_at (h : X ≃ₜ X) {x : X} (hx : h x = x) (y : X) : h y = y := by
  have e : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out x x).unique hx rfl
  rw [e]
  rfl

/-- Sharp transitivity and pair interchange force the homeomorphism group to be abelian. -/
theorem uniquelyHomogeneous_bihomogeneous_abelian [BihomogeneousSpace X] :
    AbelianHomeomorphismGroup X := by
  have inv (h : X ≃ₜ X) (x : X) : h (h x) = x := by
    obtain ⟨g, hg, hg'⟩ := BihomogeneousSpace.out x (h x)
    have e : h = g := (UniquelyHomogeneousSpace.out x (h x)).unique rfl hg
    rw [e, hg]
    exact hg'
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  change g (f x) = f (g x)
  have h : g (f (g (f x))) = x := inv (f.trans g) x
  apply f.injective
  apply g.injective
  rw [h, inv f, inv g]

private theorem stays_inside {U : Set X} (hu : IsClopen U) (f : X ≃ₜ X)
    {x : X} (hx : x ∈ U) (hfx : f x ∈ U) {y : X} (hy : y ∈ U) : f y ∈ U := by
  by_contra hfy
  let A := U ∩ (f ⁻¹' Uᶜ)
  have ha : IsClopen A := hu.inter (hu.compl.preimage f.continuous)
  have hd : ∀ z ∈ A, f z ∉ A := fun _ hz h ↦ hz.2 h.1
  have h1 : x ∉ A := fun h ↦ h.2 hfx
  have h2 : f.symm x ∉ A := fun h ↦ h.2 (by simpa using hx)
  have e := eq_id_at _ (clopenSwap_apply_of_not_mem f A ha hd h1 h2) y
  rw [clopenSwap_apply_of_mem f A ha hd ⟨hy, hfy⟩] at e
  exact hfy (e.symm ▸ hy)

private theorem singleton_side {U : Set X} (hu : IsClopen U) {z : X} (hz : z ∉ U) :
    U.Subsingleton := by
  classical
  intro x hx y hy
  obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out x y
  have fwd := fun w hw ↦ stays_inside hu f hx (hf.symm ▸ hy) (y := w) hw
  have bwd := fun w hw ↦ stays_inside hu f.symm hy (f.symm_apply_eq.mpr hf.symm ▸ hx) (y := w) hw
  let h : X ≃ₜ X :=
    { toFun := fun w ↦ if w ∈ U then f w else w
      invFun := fun w ↦ if w ∈ U then f.symm w else w
      left_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, fwd w]
      right_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, bwd w]
      continuous_toFun := Continuous.if (by simp [hu.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hu.frontier_eq]) f.symm.continuous continuous_id }
  have e := eq_id_at h (x := z) (by simp [h, hz]) x
  simpa [h, hx, hf] using e.symm

/-- A disconnected uniquely homogeneous space is discrete. -/
theorem uniquelyHomogeneous_disconnected_discrete (hd : ¬PreconnectedSpace X) :
    DiscreteTopology X := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨U, hu, hne, hn⟩ := hd
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := nonempty_compl.mpr hn
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro a
  by_cases ha : a ∈ U
  · rw [← (singleton_side hu hy).eq_singleton_of_mem ha]
    exact hu.isOpen
  · rw [← (singleton_side hu.compl (z := x) (by simpa)).eq_singleton_of_mem ha]
    exact hu.compl.isOpen

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SplitHomeomorphisms
section _Consolidated_002

/-!
# Product actions with independent factors

When all homeomorphisms split into coordinate maps, sharp transitivity passes
to the product. If the first factor has an abelian or torsion homeomorphism group,
the second factor determines whether the product has that property. The same
principle applies to bihomogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups.SplitsProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The two coordinates uniquely determine the homeomorphism sending one point
to another. -/
theorem sharp (h : SplitsProduct X Y) [UniquelyHomogeneousSpace X]
    [UniquelyHomogeneousSpace Y] : UniquelyHomogeneousSpace (X × Y) where
  out p q := by
    obtain ⟨f, hf, uf⟩ := UniquelyHomogeneousSpace.out p.1 q.1
    obtain ⟨g, hg, ug⟩ := UniquelyHomogeneousSpace.out p.2 q.2
    refine ⟨f.prodCongr g, Prod.ext hf hg, fun e he ↦ ?_⟩
    obtain ⟨a, b, rfl⟩ := h e
    rw [uf a (congrArg Prod.fst he), ug b (congrArg Prod.snd he)]

/-- Commutativity can be checked separately in the two coordinates. -/
theorem abelian_iff (h : SplitsProduct X Y) [Nonempty X] [Nonempty Y]
    [AbelianHomeomorphismGroup X] :
    AbelianHomeomorphismGroup (X × Y) ↔ AbelianHomeomorphismGroup Y := by
  constructor
  · intro ha
    exact (prod_abelian_reflects (X := X) (Y := Y)).2
  intro ha
  constructor
  intro e e'
  obtain ⟨f, g, rfl⟩ := h e
  obtain ⟨f', g', rfl⟩ := h e'
  exact Homeomorph.ext fun p ↦ Prod.ext
    (DFunLike.congr_fun (AbelianHomeomorphismGroup.out f f') p.1)
    (DFunLike.congr_fun (ha.out g g') p.2)

/-- The product of the two periods is a period of the product action. -/
theorem torsion_iff (h : SplitsProduct X Y) [Nonempty X] [Nonempty Y]
    [TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (X × Y) ↔ TorsionHomeomorphismGroup Y := by
  constructor
  · intro ht
    exact (prod_torsion_reflects (X := X) (Y := Y)).2
  intro ht
  constructor
  intro e
  obtain ⟨f, g, rfl⟩ := h e
  obtain ⟨m, hm, hf⟩ := TorsionHomeomorphismGroup.out f
  obtain ⟨n, hn, hg⟩ := ht.out g
  refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
  have h₁ : Function.Semiconj Prod.fst (f.prodCongr g) f := fun _ ↦ rfl
  have h₂ : Function.Semiconj Prod.snd (f.prodCongr g) g := fun _ ↦ rfl
  funext p
  apply Prod.ext
  · rw [h₁.iterate_right, Function.iterate_mul, hf, Function.iterate_id]
    rfl
  · rw [h₂.iterate_right, Nat.mul_comm, Function.iterate_mul, hg, Function.iterate_id]
    rfl

/-- Interchanging two points over the same first coordinate requires an
interchange of their second coordinates. -/
theorem bihomogeneous_iff (h : SplitsProduct X Y) [Nonempty X] [BihomogeneousSpace X] :
    BihomogeneousSpace (X × Y) ↔ BihomogeneousSpace Y := by
  constructor
  · intro hb
    constructor
    intro y z
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨e, hy, hz⟩ := hb.out (x, y) (x, z)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨g, congrArg Prod.snd hy, congrArg Prod.snd hz⟩
  intro hb
  exact PolishSpaces.prod_bihomogeneous

end TopologyByExample.HomeoGroups.SplitsProduct

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SquareCompactOpen
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Theorems.TailHomeoFixed
section _Consolidated_004

/-!
# Fixed points on a right-order ω₁ tail

Starting at any tail point, choose successive tail points above both the image and the inverse
image in the specialization order. The supremum of this countable set is a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

private noncomputable def height (z : RightOrderOmegaOneTail X) : OmegaOne :=
  match z with
  | Sum.inl _ => ⊥
  | Sum.inr α => α

private lemma specializes_of_height_le {z : RightOrderOmegaOneTail X} {a : OmegaOne}
    (h : height z ≤ a) : z ⤳ inr a := by
  rcases z with x | b
  · exact specializes_inl_inr x a
  · exact specializes_inr_inr h

private lemma tail_of_specializes {a : OmegaOne} {z : RightOrderOmegaOneTail X}
    (h : inr a ⤳ z) : ∃ b : OmegaOne, z = inr b := by
  rcases z with x | b
  · obtain ⟨y, hy⟩ := h.mem_open isOpenEmbedding_inl.isOpen_range (mem_range_self x)
    exact (inl_ne_inr y a hy).elim
  · exact ⟨b, rfl⟩

private lemma le_of_specializes {a b : OmegaOne}
    (h : (inr a : RightOrderOmegaOneTail X) ⤳ inr b) : a ≤ b :=
  h.mem_open (isOpen_upTo b) (le_refl b)

/-- Every self-homeomorphism has fixed points arbitrarily far up the tail. -/
theorem exists_fixed_ge (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X)
    (a : OmegaOne) : ∃ b ≥ a, e (inr b) = inr b := by
  let step : OmegaOne → OmegaOne := fun t ↦ max (height (e (inr t))) (height (e.symm (inr t)))
  let s : ℕ → OmegaOne := fun n ↦ step^[n] a
  let b := sSup (range s)
  have lub : IsLUB (range s) b :=
    isLUB_csSup (range_nonempty s) (OmegaOne.bddAbove_of_countable (countable_range s))
  refine ⟨b, lub.1 (mem_range_self 0), ?_⟩
  have bounds (n : ℕ) : e (inr (s n)) ⤳ inr b ∧ e.symm (inr (s n)) ⤳ inr b := by
    have h : s (n + 1) ≤ b := lub.1 (mem_range_self _)
    have hs : s (n + 1) = step (s n) := Function.iterate_succ_apply' _ _ _
    rw [hs] at h
    exact ⟨specializes_of_height_le (max_le_iff.mp h).1,
      specializes_of_height_le (max_le_iff.mp h).2⟩
  have least (z : RightOrderOmegaOneTail X) (hz : ∀ n, inr (s n) ⤳ z) : inr b ⤳ z := by
    obtain ⟨t, rfl⟩ := tail_of_specializes (hz 0)
    apply specializes_inr_inr
    apply lub.2
    rintro _ ⟨n, rfl⟩
    exact le_of_specializes (hz n)
  have fwd : inr b ⤳ e (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).2.map e.continuous
  have inv : inr b ⤳ e.symm (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).1.map e.symm.continuous
  have rev : e (inr b) ⤳ inr b := by simpa using inv.map e.continuous
  obtain ⟨t, ht⟩ := tail_of_specializes fwd
  rw [ht] at fwd rev ⊢
  exact congrArg inr (le_antisymm (le_of_specializes rev) (le_of_specializes fwd))

/-- Every right-order ω₁ tail extension has the homeomorphism fixed point property. -/
theorem homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (RightOrderOmegaOneTail X) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨b, _, hb⟩ := exists_fixed_ge e ⊥
  exact ⟨inr b, hb⟩

end TopologyByExample.RightOrderOmegaOneTail

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.TorsionLocalOrbits
section _Consolidated_005

/-!
# Periodic homeomorphisms on strongly locally homogeneous spaces

Suppose a strongly locally homogeneous T₁ space has infinitely many orbits.
Assign a different orbit to each positive integer n. On that orbit we may delay a
point's return for at least n steps unless the representative is isolated.
The orbits are open, so these choices combine into one homeomorphism. A period m
would force both representatives numbered m and m + 1 to be isolated. But any two
isolated points can be interchanged by a homeomorphism, contradicting the choice
of distinct orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem same_orbit_of_isolated [T1Space X] {a b : X}
    (ha : IsOpen ({a} : Set X)) (hb : IsOpen ({b} : Set X)) :
    ∃ e : X ≃ₜ X, e a = b := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases h : x ∈ ({a, b} : Set X)
    · have ho : IsOpen ({x} : Set X) := by
        rcases h with rfl | h
        · exact ha
        exact (show x = b from h).symm ▸ hb
      apply (continuous_const (y := Equiv.swap a b x)).continuousAt.congr
      filter_upwards [ho.mem_nhds (mem_singleton x)] with y hy
      rw [show y = x from hy]
    apply continuous_id.continuousAt.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds h]
      with y hy
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr h))).symm
  exact ⟨⟨Equiv.swap a b, hc, by simpa using hc⟩, Equiv.swap_apply_left _ _⟩

/-- A strongly locally homogeneous T₁ space with a torsion homeomorphism group
has only finitely many homeomorphism orbits. -/
theorem finitelyManyOrbits_of_slh_torsion [T1Space X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : FinitelyManyOrbitsSpace X := by
  classical
  let Q := Quotient (homeoOrbitSetoid X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  have : OpenOrbitsSpace X := slh_openOrbits
  have ho (x : X) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = {y | ∃ h : X ≃ₜ X, h x = y} :=
      Set.ext fun _ ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have hq (g : X ≃ₜ X) (x : X) : q (g x) = q x := Eq.symm (Quotient.sound ⟨g, rfl⟩)
  have hc (f : Q → X ≃ₜ X) : Continuous (fun x ↦ f (q x) x) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    apply (f (q x)).continuous.continuousAt.congr
    filter_upwards [(ho x).mem_nhds (show x ∈ {y | q y = q x} from rfl)] with y hy
    rw [show q y = q x from hy]
  constructor
  by_contra hfin
  have : Infinite Q := ⟨hfin⟩
  let a := Infinite.natEmbedding Q
  let N := invFun a
  have hN (n : ℕ) : N (a n) = n := leftInverse_invFun a.injective n
  have step (u : Q) : ∃ f : X ≃ₜ X, ∀ m : ℕ, 0 < m → m ≤ N u →
      f^[m] u.out = u.out → IsOpen ({u.out} : Set X) := by
    by_cases hu : IsOpen ({u.out} : Set X)
    · exact ⟨Homeomorph.refl X, fun _ _ _ _ ↦ hu⟩
    obtain ⟨f, _, hr⟩ := exists_local_nonreturn u.out hu univ Filter.univ_mem (N u)
    exact ⟨f, fun m hm hle he ↦ (hr m hm hle he).elim⟩
  choose f hf using step
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hq, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hq, Homeomorph.apply_symm_apply]
      continuous_toFun := hc f
      continuous_invFun := hc (fun u ↦ (f u).symm) }
  have same (u : Q) (i : ℕ) : e^[i] u.out = (f u)^[i] u.out := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', iterate_succ_apply']
      change f (q (e^[i] u.out)) (e^[i] u.out) = _
      have eq : q (e^[i] u.out) = u := by
        rw [ih]
        clear ih
        induction i with
        | zero => exact Quotient.out_eq u
        | succ j hj => rw [iterate_succ_apply', hq, hj]
      rw [eq, ih]
  obtain ⟨m, hm, he⟩ := TorsionHomeomorphismGroup.out e
  have iso (n : ℕ) (hn : m ≤ n) : IsOpen ({(a n).out} : Set X) :=
    hf (a n) m hm (by rwa [hN]) ((same (a n) m).symm.trans (congrFun he _))
  have eq : q (a m).out = q (a (m + 1)).out :=
    Quotient.sound (same_orbit_of_isolated (iso m le_rfl) (iso (m + 1) (Nat.le_succ m)))
  have h : a m = a (m + 1) :=
    (Quotient.out_eq (a m)).symm.trans (eq.trans (Quotient.out_eq (a (m + 1))))
  exact Nat.ne_of_lt (Nat.lt_succ_self m) (a.injective h)

end TopologyByExample.HomeoGroups

end

end _Consolidated_005
