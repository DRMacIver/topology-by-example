/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.UniformSpace.Completion
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2Part02
public import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer030

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer031`

DAG-level domain-clustered bundle of 12 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Dimension/Separable.lean
section _Consolidated_001

/-!
# A separable zero-dimensional group that is not strongly zero-dimensional

The refined Cantor space `Refined d` of Wage's example is separable: the countable set `d.D` is
dense, since a point of `d.A` is the limit of its attached sequence, which lies in `d.D`, and a
point outside `d.A` keeps its Cantor neighbourhoods, while `d.D` is dense even in the finer graph
topology (`Wage.separableSpace_refined`). The free Boolean group with the linear topology over a
separable space is separable (`LinFreeBoolean.separableSpace`), and every subgroup of the Cantor
group is second countable. So the library's version of Sipacheva's group `G₁ × H`, built over
Wage's spaces, is separable, hence of countable cellularity. It is nonarchimedean, so it has small
inductive dimension `0` (`smallInductiveDimLe_zero_of_nonarchimedean`), and it retracts onto
`C₁ × S₂`, which is not strongly zero-dimensional (`exists_separable_ind_zero_not_szd`).

**No published source recording these facts was found.** Sipacheva's paper does not state that
these groups are separable. Sipacheva's own group, built over the space of Charalambous's
book, has cellularity `2^ω` according to Lipin, Reznichenko and Sipacheva (arXiv:2509.05105,
Section 6): the separability is a property of the variant formalized here, built over Wage's
spaces, in which the points made isolated form the countable set `d.D`. The separability
argument is our own (written by AI agents) from the definitions of Wage's space and of the
linear topology; it is not claimed to be new, may well be known or folklore, and has not been
checked by a human.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* A. Lipin, E. Reznichenko, O. Sipacheva, *`R_{ω₁}`-factorizable spaces and groups*,
  arXiv:2509.05105 (2025, preprint), Section 6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.FreeBoolean
  TopologyByExample.OpenProblems Cardinal

namespace TopologyByExample.Dimension

universe u

/-- **Wage's refined Cantor space is separable**: the countable set `d.D` is dense. -/
theorem Wage.separableSpace_refined (d : Wage.WageData) : SeparableSpace (Wage.Refined d) := by
  refine ⟨⟨Wage.toRefined d '' d.D, d.D_countable.image _, fun x => ?_⟩⟩
  obtain ⟨x, rfl⟩ := (Wage.toRefined d).surjective x
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [Wage.nhds_toRefined, mem_map] at ht
  by_cases hx : x ∈ d.A
  · rw [Wage.nhdsRefined_of_mem hx] at ht
    obtain ⟨m, hm⟩ := Filter.mem_atTop_sets.1 (mem_map.1 (mem_sup.1 ht).2)
    exact ⟨_, hm m le_rfl, d.seq x m, d.seq_mem x hx m, rfl⟩
  · rw [Wage.nhdsRefined_of_notMem hx] at ht
    have ht' : _ ∈ @nhds _ Wage.rho x := _root_.nhds_mono Wage.rho_le ht
    obtain ⟨y, hyt, hyD⟩ := (@mem_closure_iff_nhds _ Wage.rho _ _).1 (d.D_dense x) _ ht'
    exact ⟨_, hyt, y, hyD, rfl⟩

/-- The free Boolean group with the linear topology over a separable space is separable. -/
instance LinFreeBoolean.separableSpace {X : Type u} [TopologicalSpace X] [SeparableSpace X] :
    SeparableSpace (LinFreeBoolean X) :=
  (toLin (X := X)).surjective.denseRange.separableSpace continuous_toLin

/-- A nonarchimedean group has small inductive dimension `0`: every point has arbitrarily small
clopen neighbourhoods, the cosets of open subgroups. -/
theorem smallInductiveDimLe_zero_of_nonarchimedean {G : Type u} [Group G] [TopologicalSpace G]
    [NonarchimedeanGroup G] : SmallInductiveDimLe 0 G := by
  intro x U hU hxU
  have hW : (fun y => x * y) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hU.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa using hxU)
  obtain ⟨O, hO⟩ := NonarchimedeanGroup.is_nonarchimedean _ hW
  have hc : Continuous fun y : G => x⁻¹ * y := continuous_const.mul continuous_id
  refine ⟨(fun y => x⁻¹ * y) ⁻¹' O, O.isOpen.preimage hc, by simp, fun y hy => ?_,
    (O.isClopen.preimage hc).frontier_eq⟩
  simpa only [mem_preimage, mul_inv_cancel_left] using hO hy

/-- **A separable, nonarchimedean (so `ind = 0`) Hausdorff group that is not strongly
zero-dimensional**: the library's version of Sipacheva's `G₁ × H` over Wage's spaces. -/
theorem exists_separable_ind_zero_not_szd :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      SeparableSpace G ∧ topCellularity G ≤ ℵ₀ ∧ SmallInductiveDimLe 0 G ∧
      ¬ StronglyZeroDimensional G := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := SipachevaReduction.exists_retraction Wage.sipachevaSpaces_wage
  have := Wage.separableSpace_refined Wage.wageData
  have := nonarchimedeanGroup_subgroup (supportSubgroup Wage.wageS₂)
  have : SeparableSpace (LinFreeBoolean Wage.wageC₁) := inferInstance
  have : SecondCountableTopology (supportSubgroup Wage.wageS₂) :=
    TopologicalSpace.Subtype.secondCountableTopology _
  have : SeparableSpace (supportSubgroup Wage.wageS₂) := inferInstance
  exact ⟨LinFreeBoolean Wage.wageC₁ × supportSubgroup Wage.wageS₂, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, topCellularity_le_aleph0_of_separableSpace _,
    smallInductiveDimLe_zero_of_nonarchimedean,
    not_stronglyZeroDimensional_of_retract Wage.sipachevaSpaces_wage.not_stronglyZeroDimensional
      hs hr hrs⟩

end TopologyByExample.Dimension

end

end _Consolidated_001

-- Source: RaikovCompletionRFactorizable.lean
section _Consolidated_002

/-!
# Raĭkov completion of a countable (hence `ℝ`-factorizable) group need not be `ℝ`-factorizable

We refute two questions of M. G. Tkachenko (in *Recent Progress in General Topology III*, after
Theorem 4.32(a), p. 539):
- `TBE-OP-2000` (`TkachenkoRaikovCompletionCountableGroupRFactorizable`): Is the Raĭkov completion
  of every countable Hausdorff topological group `ℝ`-factorizable?
- `TBE-OP-1575` (`TkachenkoRaikovCompletionRFactorizableGroupRFactorizable`): Is the Raĭkov
  completion of every `ℝ`-factorizable Hausdorff topological group again `ℝ`-factorizable?

## Construction

Let `G₁ = LinFreeBoolean CantorLeft` and `G₂ = LinFreeBoolean CantorRight` be the free Boolean
groups on Reznichenko's left-ray and right-ray Cantor sets equipped with their linear topologies.
Both are separable abelian Hausdorff topological groups. Let `R₁` and `R₂` be their abelian group
completions (`UniformSpace.Completion`), and let `R = R₁ × R₂`. Then `R` is a complete abelian
Hausdorff topological group, hence Raĭkov-complete.

Because `G₁ × G₂` is separable and dense in `R`, it contains a countable dense subgroup `G` of `R`.
Every countable topological group is Lindelöf and therefore `ℝ`-factorizable (by Tkachenko's
theorem, `FreeBoolean.isRFactorizableGroup_of_lindelofSpace`), and `G ↪ R` is a Raĭkov completion
of `G`.

On the other hand, the cut-system binary search retraction of `FreeBoolean.RetractCut` extends
continuously from `LinFreeBoolean` to its completion `R₁` (resp. `R₂`) via the continuous
extensions of the parity homomorphisms `parIn` and the open-partition homomorphisms
`map (Quotient.mk s)`. Compactness of the Cantor set ensures that the nested binary-search cells
have a unique limit point in `CantorLeft` (resp. `CantorRight`), and the mod-2 parity identity
gives continuity at every point without needing finite support. Thus `CantorLeft` and `CantorRight`
are continuous images of `R₁` and `R₂`, so `R = R₁ × R₂` is not `ℝ`-factorizable by Reznichenko's
obstruction (`FreeBoolean.not_isRFactorizableGroup_prod_of_cantor`).

## References

* M. G. Tkachenko, *`ℝ`-factorizable groups*, in *Recent Progress in General Topology III*,
  Atlantis Press, 2014, pp. 505–547 (after Theorem 4.32(a), p. 539).
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  `ℝ`-factorizable*, Topology Appl. 160 (2013), 1184–1187.
* E. Reznichenko, *The product of Lindelöf groups and `ℝ`-factorizability*, arXiv:2303.06369
  (2023), Theorem 5.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.FreeBoolean

namespace TopologyByExample.OpenProblems.Solutions.RaikovCompletionRFactorizable

/-! ### Complete abelian topological groups are Raĭkov-complete -/

/-- Multiplicative wrapper of a complete Hausdorff uniform additive group, inheriting its topology
directly from the additive carrier. -/
def MultOfAdd (A : Type) : Type := Multiplicative A

namespace MultOfAdd

variable {A : Type}

instance [AddCommGroup A] : CommGroup (MultOfAdd A) :=
  inferInstanceAs (CommGroup (Multiplicative A))

instance [TopologicalSpace A] : TopologicalSpace (MultOfAdd A) :=
  inferInstanceAs (TopologicalSpace A)

instance [TopologicalSpace A] [T2Space A] : T2Space (MultOfAdd A) :=
  inferInstanceAs (T2Space A)

instance [AddCommGroup A] [TopologicalSpace A] [IsTopologicalAddGroup A] :
    IsTopologicalGroup (MultOfAdd A) where
  continuous_mul := @continuous_add A _ _ _
  continuous_inv := @continuous_neg A _ _ _

/-- A complete Hausdorff uniform additive group is Raĭkov-complete as a multiplicative group. -/
theorem isRaikovCompleteGroup [AddCommGroup A] [UniformSpace A]
    [IsUniformAddGroup A] [CompleteSpace A] [T2Space A] :
    IsRaikovCompleteGroup (MultOfAdd A) := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H _ _ φ _ _ hφ
  rw [← closure_subset_iff_isClosed]
  intro z hz
  have hmem : ∀ U ∈ 𝓝 z, (U ∩ range φ).Nonempty := fun U hU =>
    mem_closure_iff_nhds.1 hz U hU
  let F : Filter (MultOfAdd A) := comap φ (𝓝 z)
  have hFne : F.NeBot := comap_neBot fun U hU => by
    obtain ⟨w, hwU, x, rfl⟩ := hmem U hU
    exact ⟨x, hwU⟩
  let toA : MultOfAdd A → A := Multiplicative.toAdd
  have hFcauchy : Cauchy (Filter.map toA F) := by
    rw [cauchy_iff]
    refine ⟨hFne.map _, ?_⟩
    intro U hU
    rw [uniformity_eq_comap_nhds_zero] at hU
    obtain ⟨V, hV, hVU⟩ := mem_comap.1 hU
    have hV' : (toA ⁻¹' V) ∈ 𝓝 (1 : MultOfAdd A) := hV
    rw [hφ.nhds_eq_comap (1 : MultOfAdd A)] at hV'
    obtain ⟨W₀, hW₀, hW₀sub⟩ := mem_comap.1 hV'
    have hW₀' : W₀ ∈ 𝓝 (1 : H) := by rwa [map_one] at hW₀
    have hmul : Continuous fun p : H × H => p.1⁻¹ * p.2 :=
      continuous_fst.inv.mul continuous_snd
    have h1 : (fun p : H × H => p.1⁻¹ * p.2) ⁻¹' W₀ ∈ 𝓝 ((1 : H), (1 : H)) :=
      hmul.continuousAt (by simpa using hW₀')
    rw [nhds_prod_eq] at h1
    obtain ⟨W₁, hW₁, W₂, hW₂, hW₁₂⟩ := mem_prod_iff.1 h1
    let W := W₁ ∩ W₂
    have hW : W ∈ 𝓝 (1 : H) := inter_mem hW₁ hW₂
    have hzW : (fun w : H => z⁻¹ * w) ⁻¹' W ∈ 𝓝 z :=
      (continuous_const.mul continuous_id).continuousAt (by simpa using hW)
    refine ⟨toA '' (φ ⁻¹' ((fun w : H => z⁻¹ * w) ⁻¹' W)), ?_, ?_⟩
    · exact Filter.image_mem_map (preimage_mem_comap hzW)
    · rintro ⟨a, b⟩ ⟨⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩
      apply hVU
      have hxy : φ (x⁻¹ * y) ∈ W₀ := by
        rw [map_mul, map_inv]
        have h1' : (z⁻¹ * φ x)⁻¹ * (z⁻¹ * φ y) = (φ x)⁻¹ * φ y := by group
        rw [← h1']
        exact hW₁₂ (mk_mem_prod hx.1 hy.2)
      have hmemV : toA (x⁻¹ * y) ∈ V := hW₀sub hxy
      have hba : toA y - toA x = toA (x⁻¹ * y) := by
        change toA y - toA x = -(toA x) + toA y
        rw [sub_eq_add_neg, add_comm]
      simpa only [mem_preimage, hba] using hmemV
  obtain ⟨a, ha⟩ := CompleteSpace.complete hFcauchy
  have hconv : Tendsto (φ : MultOfAdd A → H) F (𝓝 (φ (Multiplicative.ofAdd a))) := by
    have h1 : Tendsto (id : MultOfAdd A → MultOfAdd A) F (𝓝 (Multiplicative.ofAdd a)) := ha
    exact hφ.continuous.continuousAt.tendsto.comp h1
  have hconvz : Tendsto (φ : MultOfAdd A → H) F (𝓝 z) := tendsto_comap
  exact ⟨Multiplicative.ofAdd a, tendsto_nhds_unique hconv hconvz⟩

end MultOfAdd

/-! ### Completion of `LinFreeBoolean X` -/

section CompLin

variable (X : Type) [TopologicalSpace X]

/-- The additive wrapper of `LinFreeBoolean X`, equipped with its canonical group uniformity. -/
def AddLin (X : Type) : Type := Additive (LinFreeBoolean X)

instance : AddCommGroup (AddLin X) :=
  inferInstanceAs (AddCommGroup (Additive (LinFreeBoolean X)))

instance : TopologicalSpace (AddLin X) :=
  inferInstanceAs (TopologicalSpace (LinFreeBoolean X))

instance : IsTopologicalAddGroup (AddLin X) where
  continuous_add := @continuous_mul (LinFreeBoolean X) _ _ _
  continuous_neg := @continuous_inv (LinFreeBoolean X) _ _ _

instance instUniformSpaceAddLin : UniformSpace (AddLin X) :=
  IsTopologicalAddGroup.rightUniformSpace (AddLin X)

instance instIsUniformAddGroupAddLin : IsUniformAddGroup (AddLin X) :=
  isUniformAddGroup_of_addCommGroup

/-- Convert an element of `LinFreeBoolean X` to `AddLin X`. -/
def ofLin (g : LinFreeBoolean X) : AddLin X := Additive.ofMul g

/-- Convert an element of `AddLin X` back to `LinFreeBoolean X`. -/
def toLinOfAdd (a : AddLin X) : LinFreeBoolean X := Additive.toMul a

/-- The Raĭkov completion of `LinFreeBoolean X`, constructed as the uniform completion of the
additive abelian topological group `AddLin X`. -/
abbrev CompLin (X : Type) [TopologicalSpace X] : Type :=
  MultOfAdd (UniformSpace.Completion (AddLin X))

/-- The canonical dense embedding homomorphism `LinFreeBoolean X →* CompLin X`. -/
def toComp : LinFreeBoolean X →* CompLin X where
  toFun g := Multiplicative.ofAdd ((ofLin X g : UniformSpace.Completion (AddLin X)))
  map_one' := by
    change Multiplicative.ofAdd (((0 : AddLin X) : UniformSpace.Completion (AddLin X))) = 1
    rw [UniformSpace.Completion.coe_zero]
    rfl
  map_mul' g h := by
    change Multiplicative.ofAdd (((ofLin X g + ofLin X h : AddLin X) :
      UniformSpace.Completion (AddLin X))) =
      Multiplicative.ofAdd (((ofLin X g : AddLin X) : UniformSpace.Completion (AddLin X)) +
        ((ofLin X h : AddLin X) : UniformSpace.Completion (AddLin X)))
    rw [UniformSpace.Completion.coe_add]

theorem continuous_toComp : Continuous (toComp X) :=
  UniformSpace.Completion.continuous_coe (AddLin X)

theorem denseRange_toComp : DenseRange (toComp X) :=
  @UniformSpace.Completion.denseRange_coe (AddLin X) _

theorem isRaikovCompleteGroup_compLin : IsRaikovCompleteGroup (CompLin X) :=
  MultOfAdd.isRaikovCompleteGroup

end CompLin

/-! ### Continuous extensions of partition maps and parity homomorphisms -/

section Extensions

variable {X : Type} [TopologicalSpace X]

/-- Any continuous homomorphism from `LinFreeBoolean X` to a discrete group `H` is uniformly
continuous as a map from `AddLin X` to `H` (with the discrete uniformity `⊥`). -/
theorem uniformContinuous_of_continuous_hom {H : Type*} [Group H]
    (φ : LinFreeBoolean X →* H)
    (hφ : Continuous[linTopology X, ⊥] φ) :
    @UniformContinuous (AddLin X) H _ ⊥ (fun a => φ (toLinOfAdd X a)) := by
  let : UniformSpace H := ⊥
  rw [UniformContinuous, Filter.tendsto_def]
  intro U hU
  rw [uniformity_eq_comap_nhds_zero]
  have hker : IsOpen[linTopology X] (φ ⁻¹' {1}) :=
    @Continuous.isOpen_preimage (LinFreeBoolean X) H (linTopology X) ⊥ φ hφ {1} trivial
  have h1 : (1 : LinFreeBoolean X) ∈ φ ⁻¹' {1} := by simp only [mem_preimage, map_one,
      mem_singleton_iff]
  have hmem : (fun a : AddLin X => toLinOfAdd X a) ⁻¹' (φ ⁻¹' {1}) ∈ 𝓝 (0 : AddLin X) :=
    @IsOpen.mem_nhds (AddLin X) _ _ _ hker h1
  refine mem_of_superset (preimage_mem_comap hmem) ?_
  rintro ⟨a, b⟩ hab
  have hba : φ (toLinOfAdd X (b - a)) = 1 := hab
  have heq : φ (toLinOfAdd X b) = φ (toLinOfAdd X a) := by
    have hmul : toLinOfAdd X (b - a) = toLinOfAdd X b * (toLinOfAdd X a)⁻¹ := by
      rw [sub_eq_add_neg]
      rfl
    rw [hmul, map_mul, map_inv, mul_inv_eq_one] at hba
    exact hba
  have hdiag : (φ (toLinOfAdd X a), φ (toLinOfAdd X a)) ∈ U :=
    refl_mem_uniformity hU
  simpa only [mem_preimage, heq] using hdiag

/-- Continuous extension of a continuous homomorphism `LinFreeBoolean X →* H` (discrete target `H`)
to the completion `CompLin X`. -/
def compExt {H : Type*} [Group H] (φ : LinFreeBoolean X →* H) : CompLin X → H :=
  let : UniformSpace H := ⊥
  fun y => UniformSpace.Completion.extension (fun a : AddLin X => φ (toLinOfAdd X a))
    (Multiplicative.toAdd y)

theorem continuous_compExt {H : Type*} [Group H] (φ : LinFreeBoolean X →* H) :
    @Continuous (CompLin X) H _ ⊥ (compExt φ) := by
  let : UniformSpace H := ⊥
  exact UniformSpace.Completion.continuous_extension (β := H)

theorem compExt_toComp {H : Type*} [Group H] (φ : LinFreeBoolean X →* H)
    (hφ : Continuous[linTopology X, ⊥] φ) (g : LinFreeBoolean X) :
    compExt φ (toComp X g) = φ g := by
  let : UniformSpace H := ⊥
  have : DiscreteUniformity H := ⟨rfl⟩
  exact UniformSpace.Completion.extension_coe (uniformContinuous_of_continuous_hom φ hφ)
    (ofLin X g)

theorem continuous_linTopology_map_quotient {s : Setoid X} (hs : IsOpenSetoid s) :
    Continuous[linTopology X, ⊥] (map (Quotient.mk s)) :=
  continuous_iff_le_induced.2 (linTopology_le_induced hs)

/-- Continuous extension of `map (Quotient.mk s)` to `CompLin X` for an open partition `s`. -/
def compMap (s : Setoid X) : CompLin X → FreeBoolean (Quotient s) :=
  compExt (map (Quotient.mk s))

theorem continuous_compMap {s : Setoid X} :
    @Continuous (CompLin X) (FreeBoolean (Quotient s)) _ ⊥ (compMap s) :=
  continuous_compExt (map (Quotient.mk s))

theorem compMap_toComp {s : Setoid X} (hs : IsOpenSetoid s) (g : LinFreeBoolean X) :
    compMap s (toComp X g) = map (Quotient.mk s) g :=
  compExt_toComp (map (Quotient.mk s)) (continuous_linTopology_map_quotient hs) g

/-- Continuous extension of `parIn A` to `CompLin X`. -/
def compParIn (A : Set X) : CompLin X → Multiplicative (ZMod 2) :=
  compExt (parIn A)

theorem continuous_parIn_linTopology {A : Set X} (hA : IsClopen A) :
    Continuous[linTopology X, ⊥] (parIn A) := by
  let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
  have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
  let : TopologicalSpace (FreeBoolean X) := linTopology X
  rw [continuous_discrete_rng]
  intro c
  let s : Setoid X := setoidOfSet A
  have hs : IsOpenSetoid s := isOpenSetoid_setoidOfSet hA
  rw [isOpen_iff_forall_mem_open]
  intro g hg
  refine ⟨{h | map (Quotient.mk s) h = map (Quotient.mk s) g}, fun h hh => ?_,
    isOpen_linTopology_coset hs g, rfl⟩
  have heq : parIn A h = parIn A g :=
    parIn_eq_of_map_ker_eq (fun _ _ hyz hy => hyz.symm ▸ hy) hh
  exact heq.trans hg

theorem continuous_compParIn (A : Set X) :
    @Continuous (CompLin X) (Multiplicative (ZMod 2)) _ ⊥ (compParIn A) :=
  continuous_compExt (parIn A)

theorem compParIn_toComp {A : Set X} (hA : IsClopen A) (g : LinFreeBoolean X) :
    compParIn A (toComp X g) = parIn A g :=
  compExt_toComp (parIn A) (continuous_parIn_linTopology hA) g

theorem compParIn_empty (y : CompLin X) : compParIn (∅ : Set X) y = 1 := by
  let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
  have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
  have hfun : compParIn (∅ : Set X) = fun _ => (1 : Multiplicative (ZMod 2)) := by
    refine (denseRange_toComp X).equalizer (continuous_compParIn ∅) continuous_const ?_
    ext g
    rw [Function.comp_apply, compParIn_toComp isClopen_empty]
    exact parIn_eq_one_of_forall fun _ _ h => h
  exact congrFun hfun y

theorem compParIn_inter_mul_diff {A B : Set X} (hA : IsClopen A) (hB : IsClopen B)
    (y : CompLin X) :
    compParIn (A ∩ B) y * compParIn (A \ B) y = compParIn A y := by
  let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
  have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
  have h1 : Continuous (fun z : CompLin X => compParIn (A ∩ B) z * compParIn (A \ B) z) :=
    (continuous_compParIn (A ∩ B)).mul (continuous_compParIn (A \ B))
  have h2 : Continuous (compParIn A) := continuous_compParIn A
  have hfun : (fun z : CompLin X => compParIn (A ∩ B) z * compParIn (A \ B) z) = compParIn A := by
    refine (denseRange_toComp X).equalizer h1 h2 ?_
    ext g
    simp only [Function.comp_apply, compParIn_toComp (hA.inter hB), compParIn_toComp (hA.diff hB),
      compParIn_toComp hA]
    exact parIn_inter_mul_parIn_diff A B g
  exact congrFun hfun y

/-- If `A` is saturated for an open partition `s = Setoid.ker F`, then `compParIn A` factors
through `compMap (Setoid.ker F)`. -/
theorem compParIn_eq_of_compMap_ker_eq {β : Type*} {F : X → β} {A : Set X}
    (hF : IsLocallyConstant F) (hA : IsClopen A)
    (hsat : ∀ y z, F y = F z → y ∈ A → z ∈ A)
    {y y' : CompLin X} (heq : compMap (Setoid.ker F) y' = compMap (Setoid.ker F) y) :
    compParIn A y' = compParIn A y := by
  let s := Setoid.ker F
  have hs : IsOpenSetoid s := isOpenSetoid_ker hF
  let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
  have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
  let : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  let P : Set (Quotient s) := {q | Quotient.liftOn' q (fun x => x ∈ A) fun a b hab =>
    propext ⟨hsat a b hab, hsat b a hab.symm⟩}
  have hfac : ∀ g : LinFreeBoolean X, parIn A g = parIn P (map (Quotient.mk s) g) := by
    intro g
    have hhom : parIn A = (parIn P).comp (map (Quotient.mk s)) := by
      refine hom_ext fun x => ?_
      simp only [MonoidHom.comp_apply, map_ι]
      by_cases hx : x ∈ A
      · rw [parIn_ι_of_mem hx, parIn_ι_of_mem (show Quotient.mk s x ∈ P from hx)]
      · rw [parIn_ι_of_notMem hx, parIn_ι_of_notMem (show Quotient.mk s x ∉ P from hx)]
    exact congrFun (congrArg DFunLike.coe hhom) g
  have hfun : compParIn A = fun z => parIn P (compMap s z) := by
    refine (denseRange_toComp X).equalizer (continuous_compParIn A)
      (continuous_of_discreteTopology.comp continuous_compMap) ?_
    ext g
    simp only [Function.comp_apply, compParIn_toComp hA, compMap_toComp hs]
    exact hfac g
  rw [congrFun hfun y', congrFun hfun y, heq]

/-- In `Multiplicative (ZMod 2)`, if `a * b = c` with `c ≠ 1` and `a ≠ 1`, then `b = 1`. -/
theorem zmodTwo_right_eq_one_of_ne_one {a b c : Multiplicative (ZMod 2)}
    (h : a * b = c) (hc : c ≠ 1) (ha : a ≠ 1) : b = 1 := by
  have hadd : a.toAdd + b.toAdd = c.toAdd := by
    have := congrArg Multiplicative.toAdd h
    simpa only [toAdd_mul] using this
  have ha0 : a.toAdd ≠ 0 := ha
  have hc0 : c.toAdd ≠ 0 := hc
  suffices b.toAdd = 0 from this
  revert hadd ha0 hc0
  generalize a.toAdd = u
  generalize b.toAdd = v
  generalize c.toAdd = w
  decide +revert

theorem zmodTwo_left_ne_one_of_right_eq_one {a b c : Multiplicative (ZMod 2)}
    (h : a * b = c) (hc : c ≠ 1) (hb : b = 1) : a ≠ 1 := by
  rw [hb, mul_one] at h
  rwa [h]

end Extensions

/-! ### Binary search retraction on `CompLin X` for compact cut systems -/

section CompRetract

variable {X : Type} {α : Type} [LinearOrder α] [TopologicalSpace X]
variable (v : X → α) (d : ℕ → α)

/-- Binary search along the cuts on `CompLin X`. -/
def compCutChain (y : CompLin X) : ℕ → Set X
  | 0 => univ
  | k + 1 =>
    if compParIn (compCutChain y k ∩ cutSet v d k) y ≠ 1 then
      compCutChain y k ∩ cutSet v d k
    else
      compCutChain y k \ cutSet v d k

variable {v d}

@[simp] theorem compCutChain_zero (y : CompLin X) : compCutChain v d y 0 = univ := rfl

theorem compCutChain_succ_of_ne {y : CompLin X} {k : ℕ}
    (h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1) :
    compCutChain v d y (k + 1) = compCutChain v d y k ∩ cutSet v d k := by
  rw [compCutChain, ite_eq_left h]

theorem compCutChain_succ_of_eq {y : CompLin X} {k : ℕ}
    (h : compParIn (compCutChain v d y k ∩ cutSet v d k) y = 1) :
    compCutChain v d y (k + 1) = compCutChain v d y k \ cutSet v d k := by
  rw [compCutChain, ite_eq_right (not_not.2 h)]

theorem compCutChain_succ_subset (y : CompLin X) (k : ℕ) :
    compCutChain v d y (k + 1) ⊆ compCutChain v d y k := by
  by_cases h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1
  · rw [compCutChain_succ_of_ne h]; exact inter_subset_left
  · rw [compCutChain_succ_of_eq (not_not.1 h)]; exact sdiff_subset

theorem compCutChain_antitone (y : CompLin X) : Antitone (compCutChain v d y) :=
  antitone_nat_of_succ_le (compCutChain_succ_subset y)

theorem isClopen_cutSet {T : Set X} (hc : IsCutSystem v d T) (k : ℕ) :
    IsClopen (cutSet v d k) := by
  refine ⟨?_, hc.isOpen_lt k⟩
  rw [← isOpen_compl_iff]
  have hcompl : (cutSet v d k)ᶜ = {y | d k < v y} := by
    ext y
    simp only [cutSet, mem_compl_iff, mem_ofPred_eq, not_lt]
    exact ⟨fun h => lt_of_le_of_ne h (hc.ne k y).symm, le_of_lt⟩
  rw [hcompl]
  exact hc.isOpen_gt k

theorem isClopen_compCutChain {T : Set X} (hc : IsCutSystem v d T) (y : CompLin X) :
    ∀ k, IsClopen (compCutChain v d y k)
  | 0 => isClopen_univ
  | k + 1 => by
    by_cases h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1
    · rw [compCutChain_succ_of_ne h]
      exact (isClopen_compCutChain hc y k).inter (isClopen_cutSet hc k)
    · rw [compCutChain_succ_of_eq (not_not.1 h)]
      exact (isClopen_compCutChain hc y k).diff (isClopen_cutSet hc k)

theorem compParIn_compCutChain_ne_one {T : Set X} (hc : IsCutSystem v d T) {y : CompLin X}
    (hy : compParIn univ y ≠ 1) : ∀ k, compParIn (compCutChain v d y k) y ≠ 1
  | 0 => hy
  | k + 1 => by
    have ih := compParIn_compCutChain_ne_one hc hy k
    by_cases h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1
    · rwa [compCutChain_succ_of_ne h]
    · rw [compCutChain_succ_of_eq (not_not.1 h)]
      have hmul := compParIn_inter_mul_diff (isClopen_compCutChain hc y k) (isClopen_cutSet hc k) y
      rw [not_not.1 h, one_mul] at hmul
      rwa [hmul]

theorem compCutChain_nonempty {T : Set X} (hc : IsCutSystem v d T) {y : CompLin X}
    (hy : compParIn univ y ≠ 1) (k : ℕ) : (compCutChain v d y k).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  have h1 := compParIn_compCutChain_ne_one hc hy k
  rw [h, compParIn_empty] at h1
  exact h1 rfl

theorem compCutChain_saturated (y : CompLin X) :
    ∀ k {a b : X}, b ∈ cutCell v d k a → a ∈ compCutChain v d y k → b ∈ compCutChain v d y k
  | 0, _, _, _, _ => trivial
  | k + 1, a, b, hb, ha => by
    have hbk : b ∈ cutCell v d k a := cutCell_mono (Nat.le_succ k) a hb
    have hiff : v b < d k ↔ v a < d k := hb k (Nat.lt_succ_self k)
    by_cases h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1
    · rw [compCutChain_succ_of_ne h] at ha ⊢
      exact ⟨compCutChain_saturated y k hbk ha.1, hiff.2 ha.2⟩
    · rw [compCutChain_succ_of_eq (not_not.1 h)] at ha ⊢
      exact ⟨compCutChain_saturated y k hbk ha.1, fun hb' => ha.2 (hiff.1 hb')⟩

theorem compCutChain_subset_cutCell (y : CompLin X) :
    ∀ {k : ℕ} {x : X}, x ∈ compCutChain v d y k → compCutChain v d y k ⊆ cutCell v d k x
  | 0, _, _, _, _ => fun _ h => absurd h (Nat.not_lt_zero _)
  | k + 1, x, hx, z, hz => by
    have hzk : z ∈ cutCell v d k x :=
      compCutChain_subset_cutCell y (compCutChain_succ_subset y k hx)
        (compCutChain_succ_subset y k hz)
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact hzk i hi
    · by_cases h : compParIn (compCutChain v d y i ∩ cutSet v d i) y ≠ 1
      · rw [compCutChain_succ_of_ne h] at hx hz
        exact iff_of_true hz.2 hx.2
      · rw [compCutChain_succ_of_eq (not_not.1 h)] at hx hz
        exact iff_of_false hz.2 hx.2

theorem compCutChain_eq_cutCell {y : CompLin X} {k : ℕ} {x : X} (hx : x ∈ compCutChain v d y k) :
    compCutChain v d y k = cutCell v d k x :=
  Subset.antisymm (compCutChain_subset_cutCell y hx) fun _ hz => compCutChain_saturated y k hz hx

theorem compCutChain_eq_of_compMap_eq {T : Set X} (hc : IsCutSystem v d T) {β : Type*}
    {F : X → β} (hF : IsLocallyConstant F) {n : ℕ}
    (hsep : ∀ a b, F a = F b → cutSigns v d n a = cutSigns v d n b)
    {y y' : CompLin X} (heq : compMap (Setoid.ker F) y' = compMap (Setoid.ker F) y) :
    ∀ k ≤ n, compCutChain v d y' k = compCutChain v d y k
  | 0, _ => rfl
  | k + 1, hkn => by
    have ih := compCutChain_eq_of_compMap_eq hc hF hsep heq k (Nat.le_of_succ_le hkn)
    have hsat : ∀ a b, F a = F b → a ∈ compCutChain v d y k ∩ cutSet v d k →
        b ∈ compCutChain v d y k ∩ cutSet v d k := by
      intro a b hab ha
      have hsign := hsep a b hab
      have hcell : b ∈ cutCell v d k a := fun i hi => by
        have := congrFun hsign ⟨i, lt_of_lt_of_le hi (Nat.le_of_succ_le hkn)⟩
        simpa only [cutSigns, eq_iff_iff] using this.symm
      have hk : v b < d k ↔ v a < d k := by
        have := congrFun hsign ⟨k, hkn⟩
        simpa only [cutSigns, eq_iff_iff] using this.symm
      exact ⟨compCutChain_saturated y k hcell ha.1, hk.2 ha.2⟩
    have hpar : compParIn (compCutChain v d y k ∩ cutSet v d k) y' =
        compParIn (compCutChain v d y k ∩ cutSet v d k) y :=
      compParIn_eq_of_compMap_ker_eq hF
        ((isClopen_compCutChain hc y k).inter (isClopen_cutSet hc k)) hsat heq
    rw [compCutChain, compCutChain, ih, hpar]

/-- The retraction `CompLin X → X` defined by the binary search on `CompLin X`, given that every
odd element's nested cut chain has a point in its intersection. -/
def compCutRetraction
    (hinter : ∀ y : CompLin X, compParIn univ y ≠ 1 → ∃ x : X, ∀ k, x ∈ compCutChain v d y k)
    (x₀ : X) (y : CompLin X) : X :=
  if hy : compParIn univ y ≠ 1 then (hinter y hy).choose else x₀

theorem compCutRetraction_spec
    (hinter : ∀ y : CompLin X, compParIn univ y ≠ 1 → ∃ x : X, ∀ k, x ∈ compCutChain v d y k)
    (x₀ : X) {y : CompLin X} (hy : compParIn univ y ≠ 1) :
    ∀ k, compCutRetraction hinter x₀ y ∈ compCutChain v d y k := by
  rw [compCutRetraction, dite_eq_left hy]
  exact (hinter y hy).choose_spec

theorem compCutRetraction_of_eq_one
    (hinter : ∀ y : CompLin X, compParIn univ y ≠ 1 → ∃ x : X, ∀ k, x ∈ compCutChain v d y k)
    (x₀ : X) {y : CompLin X} (hy : compParIn univ y = 1) :
    compCutRetraction hinter x₀ y = x₀ := by
  rw [compCutRetraction, dite_eq_right (not_not.2 hy)]

theorem compCutRetraction_toComp_ι {T : Set X} (hc : IsCutSystem v d T)
    (hinter : ∀ y : CompLin X, compParIn univ y ≠ 1 → ∃ x : X, ∀ k, x ∈ compCutChain v d y k)
    (x₀ : X) (x : X) :
    compCutRetraction hinter x₀ (toComp X (ιLin x)) = x := by
  have hy : compParIn univ (toComp X (ιLin x)) ≠ 1 := by
    rw [compParIn_toComp isClopen_univ]
    change parIn univ (ι x) ≠ 1
    rw [parIn_ι_of_mem (mem_univ x)]
    exact zmodTwo_ofAdd_one_ne_one
  have hxmem : ∀ k, x ∈ compCutChain v d (toComp X (ιLin x)) k := by
    intro k
    induction k with
    | zero => exact mem_univ x
    | succ k ih =>
      by_cases hxk : v x < d k
      · have hpar : compParIn (compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k)
            (toComp X (ιLin x)) ≠ 1 := by
          rw [compParIn_toComp ((isClopen_compCutChain hc _ k).inter (isClopen_cutSet hc k))]
          have hmem : x ∈ compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k := ⟨ih, hxk⟩
          change parIn (compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k) (ι x) ≠ 1
          rw [parIn_ι_of_mem hmem]
          exact zmodTwo_ofAdd_one_ne_one
        rw [compCutChain_succ_of_ne hpar]
        exact ⟨ih, hxk⟩
      · have hpar : compParIn (compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k)
            (toComp X (ιLin x)) = 1 := by
          rw [compParIn_toComp ((isClopen_compCutChain hc _ k).inter (isClopen_cutSet hc k))]
          have hnot : x ∉ compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k :=
            fun h => hxk h.2
          change parIn (compCutChain v d (toComp X (ιLin x)) k ∩ cutSet v d k) (ι x) = 1
          rw [parIn_ι_of_notMem hnot]
        rw [compCutChain_succ_of_eq hpar]
        exact ⟨ih, hxk⟩
  have hspec := compCutRetraction_spec hinter x₀ hy
  exact hc.eq_of_forall_mem_cutCell fun k =>
    (compCutChain_eq_cutCell (hxmem k)) ▸ hspec k

/-- **Continuity of the extended retraction `CompLin X → X`.** -/
theorem continuous_compCutRetraction {T : Set X} (hc : IsCutSystem v d T)
    (hinter : ∀ y : CompLin X, compParIn univ y ≠ 1 → ∃ x : X, ∀ k, x ∈ compCutChain v d y k)
    (x₀ : X) :
    Continuous (compCutRetraction hinter x₀) := by
  rw [continuous_iff_continuousAt]
  intro y U hU
  by_cases hy : compParIn univ y ≠ 1
  swap
  · rw [compCutRetraction_of_eq_one hinter x₀ (not_not.1 hy)] at hU
    let : TopologicalSpace (Multiplicative (ZMod 2)) := ⊥
    have : DiscreteTopology (Multiplicative (ZMod 2)) := ⟨rfl⟩
    have hopen : IsOpen {y' : CompLin X | compParIn univ y' = 1} :=
      (continuous_compParIn univ).isOpen_preimage {1} trivial
    refine Filter.mem_map.2 (mem_of_superset (hopen.mem_nhds (not_not.1 hy)) fun y' hy' => ?_)
    change compCutRetraction hinter x₀ y' ∈ U
    rw [compCutRetraction_of_eq_one hinter x₀ hy']
    exact mem_of_mem_nhds hU
  set x := compCutRetraction hinter x₀ y with hxdef
  have hxc := compCutRetraction_spec hinter x₀ hy
  obtain ⟨n, hnU⟩ := hc.nhds x U hU
  have hchain : compCutChain v d y n = cutCell v d n x := compCutChain_eq_cutCell (hxc n)
  by_cases hxT : x ∈ T
  · let F : X → (Fin n → Prop) × Option ℕ := fun z => (cutSigns v d n z, ringIndex hc x z)
    have hF : IsLocallyConstant F := by
      refine (IsLocallyConstant.iff_eventually_eq _).2 fun z => ?_
      filter_upwards [(IsLocallyConstant.iff_eventually_eq _).1 (isLocallyConstant_cutSigns hc n) z,
        ringIndex_eventually_eq hc hxT z] with w hw1 hw2
      exact Prod.ext hw1 hw2
    let s := Setoid.ker F
    let : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
    have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
    have hopen : IsOpen {y' : CompLin X | compMap s y' = compMap s y} :=
      continuous_compMap.isOpen_preimage {compMap s y} trivial
    refine Filter.mem_map.2 (mem_of_superset (hopen.mem_nhds rfl) fun y' hy' => ?_)
    have hodd : compParIn univ y' ≠ 1 := by
      rwa [compParIn_eq_of_compMap_ker_eq hF isClopen_univ (fun _ _ _ _ => mem_univ _) hy']
    have heq := compCutChain_eq_of_compMap_eq hc hF (fun _ _ h => congrArg Prod.fst h) hy' n le_rfl
    have hring : ∀ k, n ≤ k → v x < d k →
        compParIn (cutCell v d k x \ cutSet v d k) y' = 1 := by
      intro k _ hxk
      have hcl : IsClopen (cutCell v d k x \ cutSet v d k) :=
        ((compCutChain_eq_cutCell (hxc k)) ▸ isClopen_compCutChain hc y k).diff
          (isClopen_cutSet hc k)
      rw [compParIn_eq_of_compMap_ker_eq hF hcl (fun a b hab ha => by
        rw [← ringIndex_eq_some_iff_mem hc hxk] at ha ⊢
        rw [← ha]
        exact (congrArg Prod.snd hab).symm) hy']
      have hck : compCutChain v d y k = cutCell v d k x := compCutChain_eq_cutCell (hxc k)
      have hck1 : compCutChain v d y (k + 1) = cutCell v d k x ∩ cutSet v d k := by
        rw [compCutChain_eq_cutCell (hxc (k + 1)), cutCell_succ_of_lt hxk]
      have hne_left : compParIn (cutCell v d k x ∩ cutSet v d k) y ≠ 1 := by
        rw [← hck1]
        exact compParIn_compCutChain_ne_one hc hy (k + 1)
      have hne_cell : compParIn (cutCell v d k x) y ≠ 1 := by
        rw [← hck]
        exact compParIn_compCutChain_ne_one hc hy k
      have hmul := compParIn_inter_mul_diff (hck ▸ isClopen_compCutChain hc y k)
        (isClopen_cutSet hc k) y
      exact zmodTwo_right_eq_one_of_ne_one hmul hne_cell hne_left
    have key : ∀ k, n ≤ k → compCutChain v d y' k = cutCell v d k x ∨
        compCutChain v d y' k ⊆ cutCell v d n x ∩ {z | v z < v x} := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => exact Or.inl (heq.trans hchain)
      | succ k hk ih =>
        rcases ih with ih | ih
        · have hodd' : compParIn (cutCell v d k x) y' ≠ 1 :=
            ih ▸ compParIn_compCutChain_ne_one hc hodd k
          rcases lt_or_ge (v x) (d k) with hxk | hxk
          · have hmul := compParIn_inter_mul_diff
              (ih ▸ isClopen_compCutChain hc y' k) (isClopen_cutSet hc k) y'
            have h1 := zmodTwo_left_ne_one_of_right_eq_one hmul hodd' (hring k hk hxk)
            left
            rw [compCutChain_succ_of_ne (by rwa [ih]), ih, cutCell_succ_of_lt hxk]
          · by_cases h : compParIn (compCutChain v d y' k ∩ cutSet v d k) y' ≠ 1
            · right
              rw [compCutChain_succ_of_ne h, ih]
              exact fun z hz => ⟨cutCell_mono hk x hz.1, lt_of_lt_of_le hz.2 hxk⟩
            · left
              rw [compCutChain_succ_of_eq (not_not.1 h), ih, cutCell_succ_of_not_lt (not_lt.2 hxk)]
        · exact Or.inr ((compCutChain_succ_subset y' k).trans ih)
    have hz := compCutRetraction_spec hinter x₀ hodd
    by_cases hex : ∃ k, n ≤ k ∧ compCutChain v d y' k ⊆ cutCell v d n x ∩ {z | v z < v x}
    · obtain ⟨k, -, hk⟩ := hex
      have h := hk (hz k)
      exact hnU _ h.1 fun _ => le_of_lt h.2
    · push Not at hex
      have hge : ∀ k, n ≤ k → compCutRetraction hinter x₀ y' ∈ cutCell v d k x :=
        fun k hk => (key k hk).elim (fun h => h ▸ hz k) fun h => absurd h (hex k hk)
      have hall : ∀ k, compCutRetraction hinter x₀ y' ∈ cutCell v d k x := fun k =>
        (le_total n k).elim (hge k) fun hk => cutCell_mono hk x (hge n le_rfl)
      change compCutRetraction hinter x₀ y' ∈ U
      rw [hc.eq_of_forall_mem_cutCell hall]
      exact mem_of_mem_nhds hU
  · let s := Setoid.ker (cutSigns v d n)
    let : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
    have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
    have hopen : IsOpen {y' : CompLin X | compMap s y' = compMap s y} :=
      continuous_compMap.isOpen_preimage {compMap s y} trivial
    refine Filter.mem_map.2 (mem_of_superset (hopen.mem_nhds rfl) fun y' hy' => ?_)
    have hodd : compParIn univ y' ≠ 1 := by
      rwa [compParIn_eq_of_compMap_ker_eq (isLocallyConstant_cutSigns hc n) isClopen_univ
        (fun _ _ _ _ => mem_univ _) hy']
    have heq := compCutChain_eq_of_compMap_eq hc (isLocallyConstant_cutSigns hc n)
      (fun _ _ h => h) hy' n le_rfl
    have hz := compCutRetraction_spec hinter x₀ hodd n
    rw [heq, hchain] at hz
    exact hnU _ hz fun h => absurd h hxT

end CompRetract

/-! ### Instantiation on `CantorLeft` and `CantorRight` -/

/-- For any compact subset `K ⊆ ℝ` with cuts `d` avoiding `K`, a decreasing sequence of
nonempty cut-chain sets has nonempty intersection. -/
private theorem exists_mem_iInter_of_cantor_chain {X : Type} {α : Type} [LinearOrder α]
    [TopologicalSpace X] {v : X → α} {d : ℕ → α} {T : Set X} (hc : IsCutSystem v d T)
    (e : X ≃ cantorSet)
    (hlt : ∀ k, IsClosed (e '' {x | v x < d k}))
    (hgt : ∀ k, IsClosed (e '' {x | d k < v x}))
    {y : CompLin X} (hy : compParIn univ y ≠ 1) :
    ∃ x : X, ∀ k, x ∈ compCutChain v d y k := by
  have : CompactSpace cantorSet := isCompact_iff_compactSpace.1 isCompact_cantorSet
  have hclosed : ∀ k, IsClosed (e '' compCutChain v d y k) := by
    intro k
    induction k with
    | zero =>
      rw [compCutChain_zero, image_univ, e.surjective.range_eq]
      exact isClosed_univ
    | succ k ih =>
      by_cases h : compParIn (compCutChain v d y k ∩ cutSet v d k) y ≠ 1
      · rw [compCutChain_succ_of_ne h, image_inter e.injective]
        exact ih.inter (hlt k)
      · rw [compCutChain_succ_of_eq (not_not.1 h)]
        have hdiff : compCutChain v d y k \ cutSet v d k =
            compCutChain v d y k ∩ {x | d k < v x} := by
          ext z
          simp only [Set.mem_sdiff, mem_inter_iff, cutSet, mem_ofPred_eq, not_lt]
          exact ⟨fun ⟨h1, h2⟩ => ⟨h1, lt_of_le_of_ne h2 (hc.ne k z).symm⟩,
            fun ⟨h1, h2⟩ => ⟨h1, le_of_lt h2⟩⟩
        rw [hdiff, image_inter e.injective]
        exact ih.inter (hgt k)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun k => e '' compCutChain v d y k)
    (fun k => image_mono (compCutChain_succ_subset y k))
    (fun k => (compCutChain_nonempty hc hy k).image e)
    (hclosed 0).isCompact hclosed
  refine ⟨e.symm z, fun k => ?_⟩
  obtain ⟨x, hx, hxz⟩ := (mem_iInter.1 hz) k
  simpa only [← hxz, Equiv.symm_apply_apply] using hx

theorem exists_continuous_surjective_compLin_cantorLeft :
    ∃ r : CompLin CantorLeft → CantorLeft, Continuous r ∧ Surjective r := by
  obtain ⟨d, hd, hdense⟩ := RaySpace.exists_dense_seq_compl dense_compl_cantorSet
  have hc := RaySpace.isCutSystem (T := cantorSet) hd hdense
  let e : CantorLeft ≃ cantorSet :=
    { toFun := fun x => ⟨x.val, x.val_mem⟩
      invFun := fun x => RaySpace.mk _ x.property
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hlt : ∀ k, IsClosed (e '' {x : CantorLeft | RaySpace.val x < d k}) := by
    intro k
    have heq : e '' {x : CantorLeft | RaySpace.val x < d k} =
        Subtype.val ⁻¹' Iic (d k) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_preimage, mem_Iic]
      constructor
      · rintro ⟨x, hx, rfl⟩; exact le_of_lt hx
      · intro hz
        refine ⟨e.symm z, lt_of_le_of_ne hz (hc.ne k (e.symm z)), e.apply_symm_apply z⟩
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  have hgt : ∀ k, IsClosed (e '' {x : CantorLeft | d k < RaySpace.val x}) := by
    intro k
    have heq : e '' {x : CantorLeft | d k < RaySpace.val x} =
        Subtype.val ⁻¹' Ici (d k) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_preimage, mem_Ici]
      constructor
      · rintro ⟨x, hx, rfl⟩; exact le_of_lt hx
      · intro hz
        refine ⟨e.symm z, lt_of_le_of_ne hz (hc.ne k (e.symm z)).symm, e.apply_symm_apply z⟩
    rw [heq]
    exact isClosed_Ici.preimage continuous_subtypeVal
  have hinter : ∀ y : CompLin CantorLeft, compParIn univ y ≠ 1 →
      ∃ x : CantorLeft, ∀ k, x ∈ compCutChain RaySpace.val d y k :=
    fun _ hy => exists_mem_iInter_of_cantor_chain hc e hlt hgt hy
  let x₀ : CantorLeft := RaySpace.mk _ zero_mem_cantorSet
  refine ⟨compCutRetraction hinter x₀, continuous_compCutRetraction hc hinter x₀, fun x =>
    ⟨toComp CantorLeft (ιLin x), compCutRetraction_toComp_ι hc hinter x₀ x⟩⟩

theorem exists_continuous_surjective_compLin_cantorRight :
    ∃ r : CompLin CantorRight → CantorRight, Continuous r ∧ Surjective r := by
  obtain ⟨d, hd, hdense⟩ := RaySpace.exists_dense_seq_compl (α := ℝᵒᵈ) dense_compl_cantorSet
  have hc : IsCutSystem (RaySpace.val : CantorRight → ℝᵒᵈ) d
      {x : CantorRight | x.val ∈ (cantorSet : Set ℝᵒᵈ)} :=
    RaySpace.isCutSystem (α := ℝᵒᵈ) (S := cantorSet) (T := cantorSet) hd hdense
  let e : CantorRight ≃ cantorSet :=
    { toFun := fun x => ⟨OrderDual.ofDual x.val, x.val_mem⟩
      invFun := fun x => RaySpace.mk (α := ℝᵒᵈ) _ x.property
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hlt : ∀ k, IsClosed (e '' {x : CantorRight | RaySpace.val x < d k}) := by
    intro k
    have heq : e '' {x : CantorRight | RaySpace.val x < d k} =
        Subtype.val ⁻¹' Ici (OrderDual.ofDual (d k)) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_preimage, mem_Ici]
      constructor
      · rintro ⟨x, hx, rfl⟩; exact le_of_lt hx
      · intro hz
        refine ⟨e.symm z, lt_of_le_of_ne hz (hc.ne k (e.symm z)), e.apply_symm_apply z⟩
    rw [heq]
    exact isClosed_Ici.preimage continuous_subtypeVal
  have hgt : ∀ k, IsClosed (e '' {x : CantorRight | d k < RaySpace.val x}) := by
    intro k
    have heq : e '' {x : CantorRight | d k < RaySpace.val x} =
        Subtype.val ⁻¹' Iic (OrderDual.ofDual (d k)) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_preimage, mem_Iic]
      constructor
      · rintro ⟨x, hx, rfl⟩; exact le_of_lt hx
      · intro hz
        refine ⟨e.symm z, lt_of_le_of_ne hz (hc.ne k (e.symm z)).symm, e.apply_symm_apply z⟩
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  have hinter : ∀ y : CompLin CantorRight, compParIn univ y ≠ 1 →
      ∃ x : CantorRight, ∀ k, x ∈ compCutChain RaySpace.val d y k :=
    fun _ hy => exists_mem_iInter_of_cantor_chain hc e hlt hgt hy
  let x₀ : CantorRight := RaySpace.mk (α := ℝᵒᵈ) _ zero_mem_cantorSet
  refine ⟨compCutRetraction hinter x₀, continuous_compCutRetraction hc hinter x₀, fun x =>
    ⟨toComp CantorRight (ιLin x), compCutRetraction_toComp_ι hc hinter x₀ x⟩⟩

/-- The product completion `R = CompLin CantorLeft × CompLin CantorRight`. -/
abbrev TargetGroup : Type := CompLin CantorLeft × CompLin CantorRight

theorem targetGroup_not_isRFactorizableGroup : ¬ IsRFactorizableGroup TargetGroup := by
  obtain ⟨r₁, hr₁, hs₁⟩ := exists_continuous_surjective_compLin_cantorLeft
  obtain ⟨r₂, hr₂, hs₂⟩ := exists_continuous_surjective_compLin_cantorRight
  exact not_isRFactorizableGroup_prod_of_cantor hr₁ hr₂ hs₁ hs₂

theorem targetGroup_isRaikovCompleteGroup : IsRaikovCompleteGroup TargetGroup := by
  let P := MultOfAdd (UniformSpace.Completion (AddLin CantorLeft) ×
      UniformSpace.Completion (AddLin CantorRight))
  let e : TargetGroup ≃* P :=
    { toFun := fun p => Multiplicative.ofAdd (Multiplicative.toAdd p.1, Multiplicative.toAdd p.2)
      invFun := fun q => (Multiplicative.ofAdd (Multiplicative.toAdd q).1,
        Multiplicative.ofAdd (Multiplicative.toAdd q).2)
      left_inv := fun ⟨_, _⟩ => rfl
      right_inv := fun _ => rfl
      map_mul' := fun _ _ => rfl }
  let he : P ≃ₜ TargetGroup :=
    { toEquiv := e.symm.toEquiv
      continuous_toFun := continuous_id
      continuous_invFun := continuous_id }
  have hcomp : IsRaikovCompleteGroup P := MultOfAdd.isRaikovCompleteGroup
  refine ⟨inferInstance, inferInstance, fun H _ _ φ _ _ hφ => ?_⟩
  have hφ' : IsEmbedding (φ.comp e.symm.toMonoidHom) := hφ.comp he.isEmbedding
  have hcl := hcomp.2.2 H (φ.comp e.symm.toMonoidHom) inferInstance inferInstance hφ'
  have hr : range (φ.comp e.symm.toMonoidHom) = range φ := by
    ext z
    simp only [mem_range, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
    exact ⟨fun ⟨q, hq⟩ => ⟨e.symm q, hq⟩, fun ⟨p, hp⟩ => ⟨e p, by simpa using hp⟩⟩
  rwa [hr] at hcl

theorem targetGroup_separableSpace : SeparableSpace TargetGroup := by
  have h1 : SeparableSpace (LinFreeBoolean CantorLeft) := by
    have : SeparableSpace (FreeBoolean CantorLeft) := inferInstance
    exact (toLin (X := CantorLeft)).surjective.denseRange.separableSpace continuous_toLin
  have h2 : SeparableSpace (LinFreeBoolean CantorRight) := by
    have : SeparableSpace (FreeBoolean CantorRight) := inferInstance
    exact (toLin (X := CantorRight)).surjective.denseRange.separableSpace continuous_toLin
  have : SeparableSpace (CompLin CantorLeft) :=
    (denseRange_toComp CantorLeft).separableSpace (continuous_toComp CantorLeft)
  have : SeparableSpace (CompLin CantorRight) :=
    (denseRange_toComp CantorRight).separableSpace (continuous_toComp CantorRight)
  infer_instance

/-- Evaluate a word of generators and their inverses in a group. -/
private def evalWord {G : Type*} [Group G] {D : Set G} (l : List (D ⊕ D)) : G :=
  l.foldl (fun acc s => match s with
    | Sum.inl x => acc * x.val
    | Sum.inr x => acc * x.val⁻¹) 1

private theorem evalWord_foldl {G : Type*} [Group G] {D : Set G}
    (l : List (D ⊕ D)) (acc : G) :
    l.foldl (fun a s => match s with
      | Sum.inl x => a * x.val
      | Sum.inr x => a * x.val⁻¹) acc = acc * evalWord l := by
  induction l generalizing acc with
  | nil => simp only [List.foldl_nil, evalWord, mul_one]
  | cons hd tl ih =>
    cases hd with
    | inl d =>
      simp only [evalWord, List.foldl_cons, one_mul]
      rw [ih (acc * d.val), ih d.val, mul_assoc]
    | inr d =>
      simp only [evalWord, List.foldl_cons, one_mul]
      rw [ih (acc * d.val⁻¹), ih d.val⁻¹, mul_assoc]

private theorem evalWord_append {G : Type*} [Group G] {D : Set G} (l₁ l₂ : List (D ⊕ D)) :
    evalWord (l₁ ++ l₂) = evalWord l₁ * evalWord l₂ := by
  simp only [evalWord, List.foldl_append]
  exact evalWord_foldl l₂ _

private def invWord {G : Type*} {D : Set G} (l : List (D ⊕ D)) : List (D ⊕ D) :=
  l.reverse.map fun s => match s with
    | Sum.inl x => Sum.inr x
    | Sum.inr x => Sum.inl x

private theorem evalWord_invWord {G : Type*} [Group G] {D : Set G} (l : List (D ⊕ D)) :
    evalWord (invWord l) = (evalWord l)⁻¹ := by
  induction l with
  | nil => simp only [evalWord, invWord, List.reverse_nil, List.map_nil, List.foldl_nil, inv_one]
  | cons hd tl ih =>
    cases hd with
    | inl d =>
      have h1 : invWord (Sum.inl d :: tl) = invWord tl ++ [Sum.inr d] := by
        simp only [invWord, List.reverse_cons, List.map_append, List.map_reverse, List.map_cons,
            List.map_nil]
      have h2 : evalWord (Sum.inl d :: tl) = d.val * evalWord tl := by
        simp only [evalWord, List.foldl_cons, one_mul]
        exact evalWord_foldl tl d.val
      rw [h1, evalWord_append, ih, h2, mul_inv_rev]
      simp only [evalWord, List.foldl_cons, one_mul, List.foldl_nil]
    | inr d =>
      have h1 : invWord (Sum.inr d :: tl) = invWord tl ++ [Sum.inl d] := by
        simp only [invWord, List.reverse_cons, List.map_append, List.map_reverse, List.map_cons,
            List.map_nil]
      have h2 : evalWord (Sum.inr d :: tl) = d.val⁻¹ * evalWord tl := by
        simp only [evalWord, List.foldl_cons, one_mul]
        exact evalWord_foldl tl d.val⁻¹
      rw [h1, evalWord_append, ih, h2, mul_inv_rev, inv_inv]
      simp only [evalWord, List.foldl_cons, one_mul, List.foldl_nil]

private theorem countable_subgroup_closure {G : Type*} [Group G] {D : Set G} (hDc : D.Countable) :
    Countable (Subgroup.closure D) := by
  have : Countable D := hDc.to_subtype
  have hsub : (Subgroup.closure D : Set G) ⊆ range (evalWord (D := D)) := by
    intro x hx
    refine Subgroup.closure_induction
      (mem := fun y hy => ⟨[Sum.inl ⟨y, hy⟩], by simp [evalWord]⟩)
      (one := ⟨[], by simp [evalWord]⟩)
      (mul := fun _ _ _ _ ⟨l₁, hl₁⟩ ⟨l₂, hl₂⟩ => ⟨l₁ ++ l₂, by rw [evalWord_append, hl₁, hl₂]⟩)
      (inv := fun _ _ ⟨l, hl⟩ => ⟨invWord l, by rw [evalWord_invWord, hl]⟩) hx
  exact ((countable_range (evalWord (D := D))).mono hsub).to_subtype

/-- Every countable subgroup of a Hausdorff topological group is Lindelöf, hence
`ℝ`-factorizable. -/
theorem exists_countable_dense_subgroup_not_rFactorizable_completion :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (j : G →* TargetGroup),
      IsTopologicalGroup G ∧ T2Space G ∧ Countable G ∧ IsRFactorizableGroup G ∧
      IsRaikovCompletion G TargetGroup j := by
  have : SeparableSpace TargetGroup := targetGroup_separableSpace
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense TargetGroup
  let H : Subgroup TargetGroup := Subgroup.closure D
  have hHcount : Countable H := countable_subgroup_closure hDc
  have : LindelofSpace H := by
    rw [← isLindelof_univ_iff]
    exact (to_countable (univ : Set H)).isLindelof
  refine ⟨H, inferInstance, inferInstance, H.subtype, inferInstance, inferInstance, hHcount,
    isRFactorizableGroup_of_lindelofSpace, targetGroup_isRaikovCompleteGroup,
    Topology.IsEmbedding.subtypeVal, ?_⟩
  have hsub : D ⊆ range H.subtype := by
    rintro x hx
    exact ⟨⟨x, Subgroup.subset_closure hx⟩, rfl⟩
  exact hDd.mono hsub

/-! ### Resolutions of `TBE-OP-2000` and `TBE-OP-1575` -/

/-- **Refutation of `TBE-OP-2000` (`TkachenkoRaikovCompletionCountableGroupRFactorizable`).**
There exists a countable Hausdorff topological group whose Raĭkov completion is not
`ℝ`-factorizable. -/
theorem not_tkachenkoRaikovCompletionCountableGroupRFactorizable :
    ¬ TkachenkoRaikovCompletionCountableGroupRFactorizable := by
  intro h
  obtain ⟨G, _, _, j, hG, hT2, hC, -, hR⟩ :=
    exists_countable_dense_subgroup_not_rFactorizable_completion
  exact targetGroup_not_isRFactorizableGroup (h G TargetGroup j hG hT2 hC hR)

/-- **Refutation of `TBE-OP-1575` (`TkachenkoRaikovCompletionRFactorizableGroupRFactorizable`).**
There exists an `ℝ`-factorizable Hausdorff topological group whose Raĭkov completion is not
`ℝ`-factorizable. -/
theorem not_tkachenkoRaikovCompletionRFactorizableGroupRFactorizable :
    ¬ TkachenkoRaikovCompletionRFactorizableGroupRFactorizable := by
  intro h
  obtain ⟨G, _, _, j, hG, hT2, -, hRF, hR⟩ :=
    exists_countable_dense_subgroup_not_rFactorizable_completion
  exact targetGroup_not_isRFactorizableGroup (h G TargetGroup j hG hT2 hRF hR)

end TopologyByExample.OpenProblems.Solutions.RaikovCompletionRFactorizable

end

end _Consolidated_002

-- Source: TbeOp0894.lean
section _Consolidated_003

/-!
# Not every separable Hausdorff topological group is `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, after Theorem 4.32(b)) whether
every separable Hausdorff topological group is `ℝ`-factorizable. The answer is no; we disprove
`RecentProgress2.TkachenkoSeparableGroupRFactorizable`.

The question was first answered by E. Reznichenko and O. Sipacheva (Topology Appl. 160 (2013)),
who showed that the free topological group of the Sorgenfrey line is not `ℝ`-factorizable. The
witness formalized here is different: it is the group `B(CantorLeft) × B(CantorRight)` of
`CantorExample.lean`, a variant of the separable group `G₂ × H₂` of Reznichenko's 2023 paper
(Theorem 5(2)), with the Cantor set in place of the real line.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5 and Propositions 2–4.
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0894

/-- Some separable Hausdorff topological group is not `ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoSeparableGroupRFactorizable := fun h =>
  FreeBoolean.not_isRFactorizableGroup_cantorGroup
    (h _ FreeBoolean.cantorGroup_isTopologicalGroup FreeBoolean.cantorGroup_t2Space
      FreeBoolean.cantorGroup_separableSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp0894

end

end _Consolidated_003

-- Source: TbeOp1123.lean
section _Consolidated_004

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic (A–T 4.1.5)

Problem TBE-OP-1123 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.5, Tychonoff case) asks whether every compact `G_δ` subset of
a Tychonoff paratopological group is dyadic. The answer is yes: a Tychonoff space is Hausdorff,
so this follows from `TbeOp3236.proved`; the empty set is dyadic by definition.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1123

/-- Every compact `G_δ` subset of a Tychonoff paratopological group is dyadic. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetTychonoffParaDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp1123

end

end _Consolidated_004

-- Source: TbeOp1171.lean
section _Consolidated_005

/-!
# Not every Hausdorff topological group of countable cellularity is `ℝ`-factorizable

Tkachenko and Arhangel'skii asked (Recent Progress in General Topology II, ch. 1, Problem 6.14)
whether every Hausdorff topological group of countable cellularity is `ℝ`-factorizable. The answer
is no; we disprove `RecentProgress2.TkacenkoCccGroupIsRFactorizable`.

A separable space has countable cellularity, so every separable Hausdorff group that is not
`ℝ`-factorizable is a counterexample. The first such group, the free topological group of the
Sorgenfrey line, is due to E. Reznichenko and O. Sipacheva (Topology Appl. 160 (2013)). The witness
formalized here is the group `B(CantorLeft) × B(CantorRight)` of `CantorExample.lean`, a variant of
the separable group `G₂ × H₂` of Reznichenko's 2023 paper (Theorem 5(2)).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5 and Propositions 2–4.
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1171

/-- Some Hausdorff topological group of countable cellularity is not `ℝ`-factorizable. -/
theorem disproved : ¬ TkacenkoCccGroupIsRFactorizable := fun h =>
  FreeBoolean.not_isRFactorizableGroup_cantorGroup
    (h _ FreeBoolean.cantorGroup_isTopologicalGroup FreeBoolean.cantorGroup_t2Space
      (topCellularity_le_aleph0_of_separableSpace _))

end TopologyByExample.OpenProblems.Solutions.TbeOp1171

end

end _Consolidated_005

-- Source: TbeOp1495.lean
section _Consolidated_006

/-!
# Compact `G_δ` subsets of Hausdorff paratopological groups are dyadic (A–T 4.1.5)

Problem TBE-OP-1495 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.5, Hausdorff case) asks whether every compact `G_δ` subset of
a Hausdorff paratopological group is dyadic. The answer is yes: this is the statement of
`TbeOp3236.proved` without the nonemptiness hypothesis, and the empty set is dyadic by
definition. The book assumes only that topologies are `T₁`, so its unqualified question is about
`T₁` paratopological groups; that more general case is not addressed here.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1495

/-- Every compact `G_δ` subset of a Hausdorff paratopological group is dyadic. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetHausdorffParaDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG hT hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp1495

end

end _Consolidated_006

-- Source: TbeOp1572.lean
section _Consolidated_007

/-!
# An arbitrary product of `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problems 4.3(C) and 4.23(a))
whether an arbitrary product of `ℝ`-factorizable Hausdorff topological groups is
`ℝ`-factorizable. E. Reznichenko's 2023 example answers it negatively already for two factors; we
disprove `RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable` with the
family indexed by `Bool` whose members are his groups `G₂ = B(L(A])` and `H₂ = B(R[B))`
(`ReznichenkoExample.lean`). They are Lindelöf, hence `ℝ`-factorizable by Tkachenko's theorem, and
the product `∀ i : Bool, _` is isomorphic, as a topological group, to `G₂ × H₂`, which is not
`ℝ`-factorizable.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1572

universe u

/-- `ℝ`-factorizability is invariant under isomorphisms of groups that are homeomorphisms. -/
theorem isRFactorizableGroup_of_mulEquiv {G G' : Type u} [Group G] [Group G'] [TopologicalSpace G]
    [TopologicalSpace G'] (e : G ≃* G') (he : Continuous e) (he' : Continuous e.symm)
    (h : IsRFactorizableGroup G) : IsRFactorizableGroup G' := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, hT2, hsc, hπ, hs, hg, hfg⟩ := h (f ∘ e) (hf.comp he)
  refine ⟨H, inferInstance, inferInstance, π.comp e.symm.toMonoidHom, g, hH, hT2, hsc,
    hπ.comp he', hs.comp e.symm.surjective, hg, fun x => ?_⟩
  simpa only [MulEquiv.toMonoidHom_eq_coe, MonoidHom.coe_comp, MonoidHom.coe_ofClass, comp_apply,
      MulEquiv.apply_symm_apply] using hfg (e.symm x)

/-- The arbitrary-product question has a negative answer, already for a family of two groups. -/
theorem disproved : ¬ TkachenkoArbitraryProductRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  let F : Bool → Type := fun b => cond b G H
  let iG : ∀ b, Group (F b) := fun b => match b with
    | true => ‹Group G›
    | false => ‹Group H›
  let iT : ∀ b, TopologicalSpace (F b) := fun b => match b with
    | true => ‹TopologicalSpace G›
    | false => ‹TopologicalSpace H›
  have hF : ∀ b, IsTopologicalGroup (F b) ∧ T2Space (F b) ∧ IsRFactorizableGroup (F b) := by
    intro b
    cases b
    · exact ⟨hH, hH2, hHR⟩
    · exact ⟨hG, hG2, hGR⟩
  let e : (∀ b, F b) ≃* G × H :=
    { toFun := fun p => (p true, p false)
      invFun := fun q b => match b with
        | true => q.1
        | false => q.2
      left_inv := fun p => by funext b; cases b <;> rfl
      right_inv := fun q => rfl
      map_mul' := fun _ _ => rfl }
  have he : Continuous e := (continuous_apply true).prodMk (continuous_apply false)
  have he' : Continuous e.symm := continuous_pi fun b => by
    cases b
    · exact continuous_snd
    · exact continuous_fst
  exact hGH (isRFactorizableGroup_of_mulEquiv e he he' (h Bool F hF))

end TopologyByExample.OpenProblems.Solutions.TbeOp1572

end

end _Consolidated_007

-- Source: TbeOp1573.lean
section _Consolidated_008

/-!
# The product of two Lindelöf groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problem 4.23(d)) whether the
product of two Lindelöf Hausdorff topological groups is `ℝ`-factorizable. E. Reznichenko answered
it negatively in 2023; we disprove
`RecentProgress2.TkachenkoProductTwoLindelofGroupsRFactorizable` with his groups
`G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1573

/-- The product of two Lindelöf Hausdorff topological groups need not be `ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoProductTwoLindelofGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, hGL, -, hH, hH2, -, hHL, -, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  exact hGH (h G H hG hG2 hGL hH hH2 hHL)

end TopologyByExample.OpenProblems.Solutions.TbeOp1573

end

end _Consolidated_008

-- Source: TbeOp1574.lean
section _Consolidated_009

/-!
# The product of two `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problem 4.23(b)) whether the
product of two `ℝ`-factorizable Hausdorff topological groups is `ℝ`-factorizable. E. Reznichenko
answered it negatively in 2023; we disprove
`RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable`. His groups
`G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`) are Lindelöf, hence
`ℝ`-factorizable by Tkachenko's theorem, and their product is not `ℝ`-factorizable.
O. Sipacheva (arXiv:2303.08878) independently found another non-`ℝ`-factorizable product of
`ℝ`-factorizable groups, which is not formalized here.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1574

/-- The product of two `ℝ`-factorizable Hausdorff topological groups need not be
`ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoProductTwoRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  exact hGH (h G H hG hG2 hGR hH hH2 hHR)

end TopologyByExample.OpenProblems.Solutions.TbeOp1574

end

end _Consolidated_009

-- Source: TbeOp2429.lean
section _Consolidated_010

/-!
# A group with a dense `ℝ`-factorizable subgroup need not be `ℝ`-factorizable

M. G. Tkachenko (*Recent Progress in General Topology II*, 2002, Chapter 19, Problem 4.7) asks
whether a Hausdorff topological group containing a dense `ℝ`-factorizable subgroup must itself be
`ℝ`-factorizable. A positive answer would make every separable group `ℝ`-factorizable: the
subgroup generated by a countable dense set is countable, hence Lindelöf, hence `ℝ`-factorizable
by Tkachenko's theorem. Separable groups that are not `ℝ`-factorizable exist: the first was found
by E. Reznichenko and O. Sipacheva (2013), and E. Reznichenko's product `G₂ × H₂` of two Lindelöf
groups (Theorem 5(2) of the preprint cited below) is another. We disprove
`RecentProgress2.TkachenkoDenseRFactorizableSubgroupImpliesRFactorizable` with Reznichenko's
`G₂ × H₂` as formalized in `FreeBoolean.exists_reznichenko_groups`.

**The deduction is not stated in the literature.** The sources state that these separable groups
are not `ℝ`-factorizable, but no published reference was found that records the answer to
Problem 4.7; the remaining step is the elementary observation above. Reznichenko's preprint was
read in full; the 2013 paper of Reznichenko and Sipacheva was not read, and is cited for the
history as described in Reznichenko's preprint and in Tkachenko's 2023 paper.

## References

* M. G. Tkachenko, *Topological groups for topologists: Part II*, in *Recent Progress in General
  Topology II* (2002), Problem 4.7.
* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023, preprint), Theorem 5(2).
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.
* M. G. Tkachenko, *A countably cellular topological group all of whose countable subsets are
  closed need not be R-factorizable*, Comment. Math. Univ. Carolin. 64 (2023), 127–135.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.FreeBoolean

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2429

/-- The subgroup generated by a countable set is countable. -/
theorem countable_closure {G : Type*} [Group G] {D : Set G} (hD : D.Countable) :
    Countable (Subgroup.closure D) := by
  have : Countable D := hD.to_subtype
  have hc : ((Subgroup.closure D : Subgroup G) : Set G).Countable := by
    rw [FreeGroup.closure_eq_range, MonoidHom.coe_range]
    exact Set.countable_range _
  exact hc.to_subtype

/-- A countable subgroup of a topological group is `ℝ`-factorizable. -/
theorem isRFactorizableGroup_of_countable {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (H : Subgroup G) [Countable H] : IsRFactorizableGroup H :=
  isRFactorizableGroup_of_lindelofSpace

/-- A separable Hausdorff group that is not `ℝ`-factorizable has a dense `ℝ`-factorizable
subgroup. -/
theorem not_of_separable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [TopologicalSpace.SeparableSpace G] (hG : ¬ IsRFactorizableGroup G) :
    ¬ RecentProgress2.TkachenkoDenseRFactorizableSubgroupImpliesRFactorizable := by
  intro h
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense G
  have := countable_closure hDc
  exact hG (h G (Subgroup.closure D) inferInstance inferInstance
    (hDd.mono Subgroup.subset_closure) (isRFactorizableGroup_of_countable _))

/-- A Hausdorff group with a dense `ℝ`-factorizable subgroup need not be `ℝ`-factorizable. -/
theorem disproved : ¬ RecentProgress2.TkachenkoDenseRFactorizableSubgroupImpliesRFactorizable := by
  obtain ⟨G, H, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hGH, -⟩ := exists_reznichenko_groups
  exact not_of_separable (G := G × H) hGH

end TopologyByExample.OpenProblems.Solutions.TbeOp2429

end

end _Consolidated_010

-- Source: TbeOp2440.lean
section _Consolidated_011

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic

Problem TBE-OP-2440 (Arhangel'skii's question, as recorded by M. Tkachenko, *Paratopological
and semitopological groups versus topological groups*, Recent Progress in General Topology III,
Problem 3.17) asks whether every compact `G_δ` subset of a Tychonoff paratopological group is
dyadic. The answer is yes: a Tychonoff space is Hausdorff, so this is a corollary of the
Hausdorff case `TbeOp3236.proved`; the empty set is dyadic by definition.

The argument and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2440

/-- Every compact Gδ subset of a Tychonoff paratopological group is dyadic. -/
theorem proved : RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp2440

end

end _Consolidated_011

-- Source: TbeOp2859.lean
section _Consolidated_012

/-!
# A Lindelöf group times a precompact group need not be `ℝ`-factorizable (Recent Progress II)

M. G. Tkachenko (*Recent Progress in General Topology II*, 2002, Chapter 19, after Theorem 4.28)
asks whether the product of a Lindelöf Hausdorff topological group and a precompact Hausdorff
topological group is necessarily `ℝ`-factorizable. O. Sipacheva's groups answer this negatively:
her `G₁ = B^lin(C₁)` is Lindelöf, and her second factor, the subgroup of `B^τ(C)` generated by
`S₂`, has a neighbourhood base at the identity of subgroups of finite index, hence is precompact;
the product is not `ℝ`-factorizable. We disprove
`RecentProgress2.TkachenkoProductLindelofAndPrecompactGroupRFactorizable`.

**The answer is not stated in the literature in this form.** Sipacheva states that her second
group is second countable, not that it is precompact, and lists the problems her example answers
(Arhangel'skii–Tkachenko 2008, Open Problems 8.5.2, 8.5.4, 8.5.6 and half of 8.5.5) without this
one; no published reference was found that records the answer. The precompactness is a short
argument from her Lemma 5: her base at the identity consists of the subgroups `H_γ`, `γ` a finite
disjoint clopen cover, each of index `2^|γ|` (`Dimension/Precompact.lean`). Tkachenko remarked
when posing the problem (1991, Problem 4.19) that the precompact factor may be assumed second
countable. The spaces `C₁` and `S₂` are the library's Wage spaces instead of those of
Charalambous's book used by Sipacheva, and the non-`ℝ`-factorizability is proved through strong
zero-dimensionality of retracts instead of Sipacheva's z-embedding argument; see the module
docstring of `TbeOp2815` for these departures.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), Lemma 5 and the main theorem.
* M. G. Tkachenko, *Subgroups, quotient groups and products of R-factorizable groups*, Topology
  Proc. 16 (1991), 201–231, Problem 4.19.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2859

/-- The product of a Lindelöf Hausdorff group and a precompact Hausdorff group need not be
`ℝ`-factorizable. -/
theorem disproved :
    ¬ RecentProgress2.TkachenkoProductLindelofAndPrecompactGroupRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, hGL, hH, hH2, hGH⟩ :=
    Dimension.SipachevaReduction.exists_lindelof_precompact_not_isRFactorizableGroup
  exact hGH (h G H hG hG2 hGL hH.1 hH2 hH)

end TopologyByExample.OpenProblems.Solutions.TbeOp2859

end

end _Consolidated_012
