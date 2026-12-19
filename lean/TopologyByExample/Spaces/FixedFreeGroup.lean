/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.CocountableCopies
import all TopologyByExample.Theorems.FiniteCovers

/-!
# A fixed-point space with free fundamental group on two generators

Over a chosen point of a T₁ space retain one point of each outer copy.
The resulting space has the fixed-point property, while the projection
on separable subspaces gives the same fundamental group as the original
space. Apply this to the figure-eight at its common vertex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

namespace CocountableCopies.Pointed

variable {X : Type} [TopologicalSpace X] (p : X)

/-- Keep the whole central copy and only the chosen point in each other copy. -/
def carrier : Set (CocountableCopies X) := range centre ∪ range fun i : ℝ ↦ side i p

/-- The subspace obtained by keeping all the tips over a single point. -/
abbrev Space := ↥(carrier p)

/-- Central inclusion. -/
def base : C(X, Space p) :=
  ⟨fun x ↦ ⟨centre x, Or.inl (mem_range_self x)⟩, includeX.continuous.subtype_mk _⟩

/-- The point over the chosen point in one outer copy. -/
def tip (i : ℝ) : Space p := ⟨side i p, Or.inr (mem_range_self i)⟩

instance : Nontrivial (Space p) := ⟨base p p, tip p 0, by
  intro he
  cases (show centre p = side 0 p from congrArg Subtype.val he)⟩

private theorem cases_space (z : Space p) : (∃ a, z = base p a) ∨ ∃ i, z = tip p i := by
  rcases z.property with ⟨a, ha⟩ | ⟨i, hi⟩
  · exact Or.inl ⟨a, Subtype.ext ha.symm⟩
  exact Or.inr ⟨i, Subtype.ext hi.symm⟩

private theorem step (z : Space p) : z ⤳ base p (read z.val) :=
  IsInducing.subtypeVal.specializes_iff.mp (jump z.val)

private theorem tip_unique {z : Space p} {i : ℝ} (h : z ⤳ tip p i) : z = tip p i := by
  obtain ⟨x, hx⟩ := (h.map continuous_subtypeVal).mem_open (side_open i) (mem_range_self p)
  rcases cases_space p z with ⟨a, rfl⟩ | ⟨j, rfl⟩
  · cases (show side i x = centre a from hx)
  rw [(side.inj (show side i x = side j p from hx)).1]

private theorem closure_tips (a : X) : base p a ∈ closure (range (tip p)) := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
  by_contra hn
  apply not_countable_univ (α := ℝ)
  refine Set.Countable.mono ?_ (hv.2.2.2 a hx)
  exact fun i _ ↦ ⟨p, fun hi ↦ hn ⟨tip p i, hi, mem_range_self i⟩⟩

section Fixed

variable [T1Space X]

private theorem read_eq {z y : Space p} (h : z ⤳ y) : read z.val = read y.val := by
  let S : Set (CocountableCopies X) := {z.val, y.val}
  have : Finite S := Set.toFinite S
  have hr : ContinuousOn read S :=
    continuousOn_iff_continuous_domRestrict.mpr (read_cont continuous_subtypeVal)
  exact ((h.map continuous_subtypeVal).map_of_continuousOn hr (by simp [S]) (by simp [S])).eq

private theorem central_unique {a : X} {z : Space p} (h : base p a ⤳ z) :
    z = base p a := by
  rcases cases_space p z with ⟨b, rfl⟩ | ⟨i, rfl⟩
  · exact congrArg (base p) (read_eq p h).symm
  exact (tip_unique p h).symm

/-- When the distinguished point maps to a different central point, all tips
map to that same point. Density then forces a fixed point. -/
theorem fixedPoint : FixedPointProperty (Space p) := by
  refine ⟨fun f hf ↦ ?_⟩
  have hs (i : ℝ) : f (tip p i) ⤳ f (base p p) := (step p (tip p i)).map hf
  rcases cases_space p (f (base p p)) with ⟨a, he⟩ | ⟨i, he⟩
  · by_cases ha : a = p
    · exact ⟨base p p, he.trans (congrArg (base p) ha)⟩
    have htip (i) : f (tip p i) = base p a := by
      have h := hs i
      rw [he] at h
      rcases cases_space p (f (tip p i)) with ⟨b, hb⟩ | ⟨j, hj⟩
      · rw [hb] at h
        exact hb.trans (central_unique p h).symm
      rw [hj] at h
      exact (ha (read_eq p h).symm).elim
    refine ⟨base p a, central_unique p (specializes_iff_mem_closure.mpr ?_)⟩
    have hi : f '' range (tip p) ⊆ {base p a} := by
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      exact htip i
    exact closure_mono hi (image_closure_subset_closure_image hf
      (mem_image_of_mem _ (closure_tips p a)))
  have h := hs i
  rw [he] at h
  exact ⟨tip p i, tip_unique p h⟩

end Fixed

/-- Each point can be joined to its central mate. -/
theorem joined (z : Space p) : Joined z (base p (read z.val)) :=
  ((step p z).joinedIn (mem_univ _) (mem_univ _)).joined

/-- Each tip can be joined to the distinguished point by a single jump. -/
theorem pathConnected [PathConnectedSpace X] : PathPreconnectedSpace (Space p) :=
  ⟨fun x y ↦ (joined p x).trans
    (((PathConnectedSpace.joined _ _).map (base p).continuous).trans (joined p y).symm)⟩

private def projectLoop {x : X} (γ : Path (base p x) (base p x)) : Path x x where
  toFun t := read (γ t).val
  continuous_toFun := read_cont (continuous_subtypeVal.comp γ.continuous)
  source' := by rw [γ.source]; rfl
  target' := by rw [γ.target]; rfl

private theorem return_loop {x : X} (γ : Path (base p x) (base p x)) :
    γ.Homotopic ((projectLoop p γ).map (base p).continuous) := by
  classical
  let S : Set (I × I) := Prod.fst ⁻¹' {1}
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  let δ := (projectLoop p γ).map (base p).continuous
  exact ⟨{
    toFun := S.piecewise (δ ∘ Prod.snd) (γ ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (δ.continuous.comp continuous_snd) (γ.continuous.comp continuous_snd)
      fun z ↦ step p (γ z.2)
    map_zero_left := fun t ↦ by simp [S, Set.piecewise]
    map_one_left := fun t ↦ by simp [S, Set.piecewise, δ]
    prop' := by
      rintro t s (rfl | hs)
      · simp [Set.piecewise]
      rw [mem_singleton_iff] at hs
      subst s
      simp [Set.piecewise] }⟩

/-- Inclusion of the central copy induces an isomorphism of fundamental groups. -/
theorem fundamental (x : X) : Bijective (FundamentalGroup.map (base p) x) := by
  constructor
  · let j : C(Space p, CocountableCopies X) := ⟨Subtype.val, continuous_subtypeVal⟩
    rintro ⟨a⟩ ⟨b⟩
    refine Quotient.inductionOn₂ a b fun _ _ h ↦ ?_
    apply (CocountableCopies.fundamental x).injective
    exact congrArg (FundamentalGroup.map j (base p x)) h
  rintro ⟨q⟩
  refine Quotient.inductionOn q fun γ ↦ ?_
  refine ⟨FundamentalGroup.fromPath ⟦projectLoop p γ⟧, ?_⟩
  exact congrArg CategoryTheory.End.of (Quotient.sound (return_loop p γ).symm)

/-- The fundamental group at any point agrees with that of its central mate. -/
def fundamentalEquiv (z : Space p) :
    FundamentalGroup (Space p) z ≃* FundamentalGroup X (read z.val) :=
  (FundamentalGroup.fundamentalGroupMulEquivOfPath (joined p z).somePath).trans
    (MulEquiv.ofBijective _ (fundamental p (read z.val))).symm

end CocountableCopies.Pointed

namespace FixedFreeGroup

/-- The figure-eight with one isolated tip over the common vertex in each outer copy. -/
abbrev Space := CocountableCopies.Pointed.Space (Bouquet.center : FigureEight)

/-- Every continuous self-map of this enlarged figure-eight fixes a point. -/
theorem fixedPoint : FixedPointProperty Space :=
  CocountableCopies.Pointed.fixedPoint (Bouquet.center : FigureEight)

/-- The enlarged figure-eight is path connected. -/
theorem pathConnected : PathPreconnectedSpace Space :=
  CocountableCopies.Pointed.pathConnected (Bouquet.center : FigureEight)

/-- At every basepoint the fundamental group is free on two generators. -/
theorem fundamentalGroup (z : Space) :
    Nonempty (FundamentalGroup Space z ≃* FreeGroup Bool) :=
  ⟨(CocountableCopies.Pointed.fundamentalEquiv (Bouquet.center : FigureEight) z).trans
    (Bouquet.fundamentalGroupMulEquivAt _)⟩

/-- The fundamental groups are torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space := by
  refine ⟨fun z g n hn he ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup z
  apply e.injective
  rw [map_one]
  exact freeGroup_torsionFree _ n hn (by rw [← map_pow, he, map_one])

/-- The two petal generators do not commute. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  let z : Space := CocountableCopies.Pointed.base (Bouquet.center : FigureEight) Bouquet.center
  obtain ⟨e⟩ := fundamentalGroup z
  obtain ⟨a, b, hab⟩ := freeGroup_not_abelian (ι := Bool)
  have he := congrArg e (h.out z (e.symm a) (e.symm b))
  simp only [map_mul, MulEquiv.apply_symm_apply] at he
  exact hab he

end FixedFreeGroup

end TopologyByExample
