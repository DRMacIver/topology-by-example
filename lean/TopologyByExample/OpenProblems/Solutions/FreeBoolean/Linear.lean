/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.FreeTopology
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Order.Setoid.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# The linear topology on a free Boolean group

Let `X` be a topological space. A partition of `X` into open sets is the same thing as an
equivalence relation `s` on `X` whose classes are open (`FreeBoolean.IsOpenSetoid`); its classes are
then also closed. For such an `s`, the homomorphism `FreeBoolean X →* FreeBoolean (X / s)` induced
by the quotient map has as kernel the subgroup `H_s` of the elements meeting every class of `s` in
an even number of points (`FreeBoolean.mem_partitionSubgroup_iff`). The *linear topology*
`FreeBoolean.linTopology X` is the coarsest topology making all these homomorphisms continuous for
the discrete topologies on their targets; it is a group topology in which every `H_s` is an open
subgroup (`FreeBoolean.isOpen_linTopology_partitionSubgroup`).

* It is a group topology in which `ι` is continuous, hence coarser than the topology of the free
  Boolean topological group (`FreeBoolean.instTopologicalSpace_le_linTopology`).
* If `X` is totally separated (any two points are separated by a clopen set), then the linear
  topology is Hausdorff (`FreeBoolean.t2Space_linTopology`) and `X` is closed in it
  (`FreeBoolean.isClosed_range_ι_linTopology`). Hence the free Boolean topological group of `X` is
  Hausdorff (`FreeBoolean.instT2Space`) and `X` is closed in it (`FreeBoolean.isClosed_range_ι`).
* If `X` is zero-dimensional (it has a base of clopen sets), then `ι` is an embedding for the linear
  topology (`FreeBoolean.isEmbedding_ι_linTopology`), hence also for the free topology
  (`FreeBoolean.isEmbedding_ι`). A zero-dimensional `T₀` space is therefore a closed subspace of
  its free Boolean topological group (`FreeBoolean.isClosedEmbedding_ι`).

The type synonym `LinFreeBoolean X` carries the linear topology, so that it can be used as a
topological group in its own right; the identity `FreeBoolean.toLin : B(X) → LinFreeBoolean X` is
a continuous isomorphism (`FreeBoolean.continuous_toLin`).

The two key facts are elementary. A finite subset `F` of a totally separated space is separated by
some open partition, that is, there is an open partition no class of which contains two points of
`F` (`FreeBoolean.exists_isOpenSetoid_injOn`); the image of an element `g` in `FreeBoolean (X / s)`
then has as support the image of the support of `g`, of the same size (`FreeBoolean.support_map`).
So `g ≠ 1` has a nontrivial image, and an element whose support does not have exactly one point
cannot have the same image as a generator.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878, §2
  (the group `B^lin(X)`, called `B_z(X)` by Gartside, Reznichenko and Sipacheva).
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u v

namespace FreeBoolean

variable {X : Type u} {Y : Type v}

/-! ### The image of an element under an induced homomorphism -/

theorem toFinsupp_map_apply [DecidableEq Y] (f : X → Y) (g : FreeBoolean X) (y : Y) :
    toFinsupp (map f g) y = (((support g).filter (f · = y)).card : ZMod 2) := by
  rw [map, lift_eq_prod]
  change Multiplicative.toAdd (∏ x ∈ support g, Multiplicative.ofAdd
    (Finsupp.single (f x) (1 : ZMod 2))) y = _
  rw [toAdd_prod]
  simp only [toAdd_ofAdd]
  rw [Finset.sum_apply']
  simp only [Finsupp.single_apply]
  rw [Finset.sum_boole]

/-- If `f` is injective on the support of `g`, the support of `map f g` is the image of the support
of `g`. -/
theorem support_map [DecidableEq Y] {f : X → Y} {g : FreeBoolean X}
    (hf : Set.InjOn f (support g : Set X)) : support (map f g) = (support g).image f := by
  ext y
  rw [mem_support_iff, toFinsupp_map_apply, Finset.mem_image]
  constructor
  · intro h
    by_contra hne
    push Not at hne
    have : (support g).filter (f · = y) = ∅ :=
      Finset.filter_eq_empty_iff.2 fun x hx => hne x hx
    rw [this] at h
    simp at h
  · rintro ⟨x, hx, rfl⟩
    have : (support g).filter (f · = f x) = {x} := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun ⟨hz, hzx⟩ => hf hz hx hzx, fun h => by subst h; exact ⟨hx, rfl⟩⟩
    rw [this]
    simp

/-! ### Open partitions -/

/-- An equivalence relation on `X` whose classes are open: an open (hence clopen) partition. -/
def IsOpenSetoid [TopologicalSpace X] (s : Setoid X) : Prop := ∀ x, IsOpen {y | s y x}

/-- The subgroup `H_s` of the elements whose support meets every class of `s` in an even number of
points: the kernel of the homomorphism induced by the quotient map. -/
def partitionSubgroup (s : Setoid X) : Subgroup (FreeBoolean X) :=
  (map (Quotient.mk s)).ker

open scoped Classical in
theorem mem_partitionSubgroup_iff (s : Setoid X) (g : FreeBoolean X) :
    g ∈ partitionSubgroup s ↔ ∀ x, Even ((support g).filter (s · x)).card := by
  rw [partitionSubgroup, MonoidHom.mem_ker]
  constructor
  · intro h x
    have := congrArg (fun k => toFinsupp k (Quotient.mk s x)) h
    simp only [toFinsupp_map_apply, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply,
      ZMod.natCast_eq_zero_iff_even] at this
    convert this using 3 with y
    exact Quotient.eq.symm
  · intro h
    ext c
    induction c using Quotient.inductionOn with
    | h x =>
      rw [toFinsupp_map_apply, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply,
        ZMod.natCast_eq_zero_iff_even]
      convert h x using 3 with y
      exact Quotient.eq

/-- The relation "both or neither in `U`" for a set `U`. -/
def setoidOfSet (U : Set X) : Setoid X := Setoid.ker (· ∈ U)

theorem setoidOfSet_rel_iff {U : Set X} {x y : X} : setoidOfSet U y x ↔ (y ∈ U ↔ x ∈ U) := by
  change ((y ∈ U) = (x ∈ U)) ↔ _
  exact ⟨fun h => h ▸ Iff.rfl, propext⟩

theorem setOf_setoidOfSet_of_mem {U : Set X} {x : X} (hx : x ∈ U) :
    {y | setoidOfSet U y x} = U := by
  ext y
  simp [setoidOfSet_rel_iff, hx]

variable [TopologicalSpace X]

theorem isOpenSetoid_setoidOfSet {U : Set X} (hU : IsClopen U) : IsOpenSetoid (setoidOfSet U) := by
  intro x
  by_cases hx : x ∈ U
  · rw [setOf_setoidOfSet_of_mem hx]; exact hU.isOpen
  · have : {y | setoidOfSet U y x} = Uᶜ := by
      ext y
      simp [setoidOfSet_rel_iff, hx]
    rw [this]; exact hU.compl.isOpen

/-- In a totally separated space, every finite set is separated by an open partition. -/
theorem exists_isOpenSetoid_injOn [TotallySeparatedSpace X] (F : Finset X) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ Set.InjOn (Quotient.mk s) (F : Set X) := by
  classical
  have hsep : ∀ a b : X, ∃ U : Set X, IsClopen U ∧ (a ≠ b → a ∈ U ∧ b ∉ U) := by
    intro a b
    by_cases hab : a = b
    · exact ⟨univ, isClopen_univ, fun h => absurd hab h⟩
    · obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated hab
      exact ⟨U, hU, fun _ => ⟨ha, hb⟩⟩
  choose U hU hUsep using hsep
  let φ : X → (F → F → Prop) := fun y a b => y ∈ U a b
  refine ⟨Setoid.ker φ, fun x => ?_, fun a ha b hb hab => ?_⟩
  · have : {y | Setoid.ker φ y x} = ⋂ (a : F) (b : F), {y | setoidOfSet (U a b) y x} := by
      ext y
      simp only [mem_ofPred_eq, mem_iInter, setoidOfSet_rel_iff]
      change φ y = φ x ↔ _
      constructor
      · intro h a b
        exact Iff.of_eq (congrFun (congrFun h a) b)
      · intro h
        funext a b
        exact propext (h a b)
    rw [this]
    exact isOpen_iInter_of_finite fun a => isOpen_iInter_of_finite fun b =>
      isOpenSetoid_setoidOfSet (hU a b) x
  · by_contra hne
    have hk : φ a = φ b := Quotient.exact hab
    have h1 := congrFun (congrFun hk ⟨a, ha⟩) ⟨b, hb⟩
    have h2 := hUsep a b hne
    simp only [φ] at h1
    exact h2.2 (h1 ▸ h2.1)

/-! ### The linear topology -/

/-- The linear topology on `FreeBoolean X`: the coarsest topology for which every homomorphism
`FreeBoolean X →* FreeBoolean (X / s)` induced by an open partition `s` of `X` is continuous for
the discrete topology on the target. -/
@[instance_reducible]
def linTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace (FreeBoolean X) :=
  ⨅ (s : Setoid X) (_ : IsOpenSetoid s), TopologicalSpace.induced (map (Quotient.mk s)) ⊥

theorem linTopology_le_induced {s : Setoid X} (hs : IsOpenSetoid s) :
    linTopology X ≤ TopologicalSpace.induced (map (Quotient.mk s)) ⊥ :=
  iInf₂_le s hs

/-- The cosets of the subgroups `H_s` are open in the linear topology. -/
theorem isOpen_linTopology_coset {s : Setoid X} (hs : IsOpenSetoid s) (g : FreeBoolean X) :
    IsOpen[linTopology X] {h | map (Quotient.mk s) h = map (Quotient.mk s) g} :=
  (TopologicalSpace.le_def.1 (linTopology_le_induced hs)) _
    ⟨{map (Quotient.mk s) g}, trivial, rfl⟩

theorem isOpen_linTopology_partitionSubgroup {s : Setoid X} (hs : IsOpenSetoid s) :
    IsOpen[linTopology X] (partitionSubgroup s : Set (FreeBoolean X)) := by
  have := isOpen_linTopology_coset hs 1
  rw [map_one] at this
  exact this

theorem isTopologicalGroup_linTopology :
    @IsTopologicalGroup (FreeBoolean X) (linTopology X) _ := by
  refine isTopologicalGroup_iInf fun s => isTopologicalGroup_iInf fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  exact isTopologicalGroup_induced (map (Quotient.mk s))

theorem continuous_ι_linTopology : Continuous[_, linTopology X] (ι : X → FreeBoolean X) := by
  refine continuous_iInf_rng.2 fun s => continuous_iInf_rng.2 fun hs => ?_
  rw [continuous_induced_rng]
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  refine continuous_discrete_rng.2 fun k => ?_
  by_cases hk : k ∈ range (ι : Quotient s → FreeBoolean (Quotient s))
  · obtain ⟨c, rfl⟩ := hk
    induction c using Quotient.inductionOn with
    | h x =>
      have : (map (Quotient.mk s) ∘ ι) ⁻¹' {ι (Quotient.mk s x)} = {y | s y x} := by
        ext y
        simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff, ι_inj,
          mem_ofPred_eq]
        exact Quotient.eq
      rw [this]
      exact hs x
  · have : (map (Quotient.mk s) ∘ ι) ⁻¹' {k} = ∅ := by
      ext y
      simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff,
        mem_empty_iff_false, iff_false]
      exact fun h => hk ⟨_, h⟩
    rw [this]
    exact isOpen_empty

/-- The free topology is finer than the linear topology. -/
theorem instTopologicalSpace_le_linTopology : instTopologicalSpace ≤ linTopology X :=
  le_of_continuous_ι isTopologicalGroup_linTopology continuous_ι_linTopology

/-- For a nontrivial element `g` of `FreeBoolean X` over a totally separated space there is an
open partition `s` such that `g ∉ H_s`. -/
theorem exists_map_ne_one [TotallySeparatedSpace X] {g : FreeBoolean X} (hg : g ≠ 1) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ map (Quotient.mk s) g ≠ 1 := by
  classical
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn (support g)
  refine ⟨s, hs, fun h => hg ?_⟩
  have := congrArg support h
  rw [support_map hinj, support_one, Finset.image_eq_empty, support_eq_empty] at this
  exact this

theorem t2Space_linTopology [TotallySeparatedSpace X] :
    @T2Space (FreeBoolean X) (linTopology X) := by
  let _ := linTopology X
  refine ⟨fun g h hgh => ?_⟩
  obtain ⟨s, hs, hne⟩ := exists_map_ne_one (g := g * h) (by
    intro h'
    exact hgh (by rw [← mul_left_cancel_iff (a := g), mul_self, h']))
  refine ⟨_, _, isOpen_linTopology_coset hs g, isOpen_linTopology_coset hs h, rfl, rfl, ?_⟩
  refine Set.disjoint_left.2 fun k hk hk' => hne ?_
  simp only [mem_ofPred_eq] at hk hk'
  rw [map_mul, ← hk, ← hk', mul_self]

theorem isClosed_range_ι_linTopology [TotallySeparatedSpace X] :
    IsClosed[linTopology X] (range (ι : X → FreeBoolean X)) := by
  classical
  let _ := linTopology X
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro g hg
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn (support g)
  refine ⟨_, ?_, isOpen_linTopology_coset hs g, rfl⟩
  rintro k hk ⟨x, rfl⟩
  apply hg
  rw [range_ι_eq, mem_ofPred_eq]
  have := congrArg support hk
  rw [map_ι, support_ι, support_map hinj] at this
  rw [← Finset.card_image_of_injOn hinj, ← this, Finset.card_singleton]

theorem induced_ι_linTopology [ZeroDimensionalSpace X] :
    TopologicalSpace.induced ι (linTopology X) = ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι_linTopology)
  intro U hU
  have hV : ∀ x, ∃ V : Set X, IsClopen V ∧ (x ∈ U → x ∈ V ∧ V ⊆ U) := fun x => by
    by_cases hx : x ∈ U
    · obtain ⟨V, hVc, hxV, hVU⟩ :=
        (isTopologicalBasis_isClopen.mem_nhds_iff).1 (hU.mem_nhds hx)
      exact ⟨V, hVc, fun _ => ⟨hxV, hVU⟩⟩
    · exact ⟨univ, isClopen_univ, fun h => absurd h hx⟩
  choose V hVc hV using hV
  let S : X → Set (FreeBoolean X) := fun x =>
    {h | map (Quotient.mk (setoidOfSet (V x))) h = map (Quotient.mk (setoidOfSet (V x))) (ι x)}
  refine ⟨⋃ x ∈ U, S x, ?_, ?_⟩
  · exact @isOpen_biUnion (FreeBoolean X) X (linTopology X) U S fun x _ =>
      isOpen_linTopology_coset (isOpenSetoid_setoidOfSet (hVc x)) _
  ext y
  simp only [S, mem_preimage, mem_iUnion, mem_ofPred_eq, map_ι, ι_inj]
  constructor
  · rintro ⟨x, hx, hyx⟩
    have : setoidOfSet (V x) y x := Quotient.exact hyx
    exact (hV x hx).2 (setOf_setoidOfSet_of_mem (hV x hx).1 ▸ this)
  · intro hy
    exact ⟨y, hy, rfl⟩

theorem isEmbedding_ι_linTopology [ZeroDimensionalSpace X] :
    @IsEmbedding X (FreeBoolean X) _ (linTopology X) ι :=
  @IsEmbedding.mk X (FreeBoolean X) _ (linTopology X) ι
    (@IsInducing.mk X (FreeBoolean X) _ (linTopology X) ι induced_ι_linTopology.symm) ι_injective

/-! ### Consequences for the free Boolean topological group -/

/-- The free Boolean topological group of a totally separated space is Hausdorff. -/
instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeBoolean X) :=
  @t2Space_antitone _ _ _ instTopologicalSpace_le_linTopology t2Space_linTopology

/-- A totally separated space is closed in its free Boolean topological group. -/
theorem isClosed_range_ι [TotallySeparatedSpace X] :
    IsClosed (range (ι : X → FreeBoolean X)) :=
  isClosed_range_ι_linTopology.mono instTopologicalSpace_le_linTopology

/-- A zero-dimensional space is a subspace of its free Boolean topological group. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeBoolean X) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 continuous_ι) ?_⟩, ι_injective⟩
  exact (induced_mono instTopologicalSpace_le_linTopology).trans induced_ι_linTopology.le

/-- A zero-dimensional `T₀` space is a closed subspace of its free Boolean topological group. -/
theorem isClosedEmbedding_ι [ZeroDimensionalSpace X] [T0Space X] :
    IsClosedEmbedding (ι : X → FreeBoolean X) :=
  ⟨isEmbedding_ι, isClosed_range_ι⟩

end FreeBoolean

/-- The free Boolean group on `X` with the linear topology. -/
def LinFreeBoolean (X : Type u) : Type u := FreeBoolean X

namespace LinFreeBoolean

variable {X : Type u} [TopologicalSpace X]

instance : CommGroup (LinFreeBoolean X) := inferInstanceAs (CommGroup (FreeBoolean X))

instance instTopologicalSpace : TopologicalSpace (LinFreeBoolean X) :=
  FreeBoolean.linTopology X

instance : IsTopologicalGroup (LinFreeBoolean X) :=
  FreeBoolean.isTopologicalGroup_linTopology

instance [TotallySeparatedSpace X] : T2Space (LinFreeBoolean X) :=
  FreeBoolean.t2Space_linTopology

end LinFreeBoolean

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X]

/-- The identity map from the free Boolean topological group to the linear topology, as a group
isomorphism. -/
def toLin : FreeBoolean X ≃* LinFreeBoolean X := MulEquiv.refl _

/-- The generator map into `LinFreeBoolean X`. -/
def ιLin (x : X) : LinFreeBoolean X := toLin (ι x)

theorem continuous_toLin : Continuous (toLin : FreeBoolean X → LinFreeBoolean X) :=
  continuous_id_of_le instTopologicalSpace_le_linTopology

theorem continuous_ιLin : Continuous (ιLin : X → LinFreeBoolean X) :=
  continuous_ι_linTopology

theorem isEmbedding_ιLin [ZeroDimensionalSpace X] : IsEmbedding (ιLin : X → LinFreeBoolean X) :=
  isEmbedding_ι_linTopology

theorem isClosed_range_ιLin [TotallySeparatedSpace X] :
    IsClosed (range (ιLin : X → LinFreeBoolean X)) :=
  isClosed_range_ι_linTopology

end FreeBoolean

end TopologyByExample
