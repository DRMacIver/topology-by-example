/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Local homogeneity and disconnected quasicomponents

A disconnected quasicomponent in a strongly locally homogeneous space would be
open as well as closed. In contrast an abelian group of finitely supported
vectors can be totally disconnected with disconnected quasicomponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- Strong local homogeneity makes every quasicomponent connected. -/
theorem StronglyLocallyHomogeneousSpace.connectedQuasicomponents
    {X : Type*} [TopologicalSpace X] [StronglyLocallyHomogeneousSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  by_contra h
  let Q := ⋂ U : {U : Set X // IsClopen U ∧ x ∈ U}, U.val
  have hq : IsClosed Q := isClosed_iInter fun U ↦ U.property.1.1
  have hx : x ∈ Q := mem_iInter.mpr fun U ↦ U.property.2
  have hy' : y ∈ Q := mem_iInter.mpr fun U ↦
    by_contra fun h' ↦ h ⟨_, U.property.1, U.property.2, h'⟩
  have agree {a b : X} (ha : a ∈ Q) (hb : b ∈ Q) {V : Set X} (hv : IsClopen V)
      (ha' : a ∈ V) : b ∈ V := by
    have hx' : x ∈ V := by
      by_contra hn
      exact (mem_iInter.mp ha ⟨_, hv.compl, hn⟩) ha'
    exact mem_iInter.mp hb ⟨_, hv, hx'⟩
  have op : IsOpen Q := by
    refine isOpen_iff_forall_mem_open.mpr fun a ha ↦ ?_
    have : ∃ b ∈ Q, a ∉ connectedComponent b := by
      by_cases he : a ∈ connectedComponent x
      · refine ⟨y, hy', fun hn ↦ hy ?_⟩
        rw [connectedComponent_eq he, ← connectedComponent_eq hn]
        exact mem_connectedComponent
      exact ⟨x, hx, he⟩
    obtain ⟨b, hb, hne⟩ := this
    obtain ⟨U, hu, hax, hs, hm⟩ := StronglyLocallyHomogeneousSpace.out
      a _ isClosed_connectedComponent.isOpen_compl hne
    refine ⟨U, fun w hw ↦ ?_, hu, hax⟩
    obtain ⟨e, he, hf⟩ := hm a hax w hw
    have he' := hf b fun h ↦ hs h mem_connectedComponent
    refine mem_iInter.mpr fun V ↦ ?_
    have hv : b ∈ e ⁻¹' V.val := by
      rw [mem_preimage, he']
      exact mem_iInter.mp hb V
    simpa only [mem_preimage, he] using agree hb ha (V.property.1.preimage e.continuous) hv
  have hc : IsPreconnected Q := by
    rintro U V hu hv hcov ⟨a, ha, hU⟩ ⟨b, hb, hV⟩
    by_contra hn
    have hu' : IsClopen (Q ∩ U) := by
      have he : Q ∩ U = Q ∩ Vᶜ := by
        ext z
        exact ⟨fun hz ↦ ⟨hz.1, fun h' ↦ hn ⟨z, hz.1, hz.2, h'⟩⟩,
          fun hz ↦ ⟨hz.1, (hcov hz.1).resolve_right hz.2⟩⟩
      exact ⟨he.symm ▸ hq.inter hv.isClosed_compl, op.inter hu⟩
    exact hn ⟨b, hb, (agree ha hb hu' ⟨ha, hU⟩).2, hV⟩
  exact hy (hc.subset_connectedComponent hx hy')

namespace WeightedIntegerGroup

/-- Coordinate indices, with the first coordinate the weight. -/
abbrev Index := ℝ × ℝ

/-- An integer and a finitely supported family of integers. -/
def Space := ℤ × (Index →₀ ℤ)

noncomputable instance : AddCommGroup Space := inferInstanceAs (AddCommGroup (ℤ × (Index →₀ ℤ)))

/-- Read the data without the induced topology. -/
def read : Space ≃ ℤ × (Index →₀ ℤ) := Equiv.refl _

instance : Nontrivial Space := read.symm.injective.nontrivial

noncomputable section

/-- A real-valued homomorphism on the integer vectors. -/
def height (x : Space) : ℝ :=
  (read x).1 + (read x).2.sum fun a n ↦ a.1 * n

/-- The height together with all the discrete coefficients. -/
def display : Space →+ ℝ × (Index → ℤ) where
  toFun x := (height x, (read x).2)
  map_zero' := by
    change ((↑(0 : ℤ) : ℝ) + (0 : Index →₀ ℤ).sum _, ⇑(0 : Index →₀ ℤ)) = _
    simp
  map_add' x y := by
    refine Prod.ext ?_ rfl
    change (↑((read x).1 + (read y).1) : ℝ) +
      ((read x).2 + (read y).2).sum (fun a n ↦ a.1 * (n : ℝ)) = height x + height y
    rw [Finsupp.sum_add_index' (by simp) (by simp [mul_add]), Int.cast_add]
    unfold height
    abel

instance : TopologicalSpace Space := induced display inferInstance
instance : IsTopologicalAddGroup Space := isTopologicalAddGroup_induced display

/-- A compatible group structure is given by addition. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

private theorem display_continuous : Continuous display := continuous_induced_dom

/-- The discrete coordinates are constant on connected sets and leave only
a translate of the integers as possible heights. -/
theorem disconnected : TotallyDisconnectedSpace Space := by
  refine ⟨fun S _ hs x hx y hy ↦ ?_⟩
  have hf (z) (hz : z ∈ S) : (read z).2 = (read x).2 :=
    Finsupp.ext fun i ↦ hs.constant ((continuous_apply i).comp
      display_continuous.snd).continuousOn hz hx
  have hc : Continuous (fun z ↦ height z - height x) :=
    display_continuous.fst.sub continuous_const
  have hm : MapsTo (fun z ↦ height z - height x) S (range ((↑) : ℤ → ℝ)) := by
    intro z hz
    refine ⟨(read z).1 - (read x).1, ?_⟩
    simp [height, hf z hz]
  have he := hs.constant_of_mapsTo Int.isClosedEmbedding_coe_real.isEmbedding.isDiscrete_range
    hc.continuousOn hm hy hx
  have hp := hf y hy
  apply read.injective
  refine Prod.ext ?_ hp.symm
  simp [height, hp, sub_eq_zero] at he
  exact he.symm

/-- A lift of a real number using one coordinate. -/
def lift (a i : ℝ) : Space := read.symm (0, Finsupp.single (a, i) 1)

private theorem lift_height (a i : ℝ) : height (lift a i) = a := by
  simp [height, lift, Finsupp.sum_single_index]

private theorem lift_zero {a i : ℝ} {p : Index} (h : p.2 ≠ i) :
    (display (lift a i)).2 p = 0 :=
  Finsupp.single_eq_of_ne fun e ↦ h (congrArg Prod.snd e)

private theorem basic {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ n : ℕ, ∃ F : Set ℝ, F.Finite ∧ ∀ y : Space,
      height y ∈ Metric.ball (height x) (1 / (n + 1 : ℝ)) →
      (∀ p : Index, p.2 ∈ F → (display y).2 p = (display x).2 p) → y ∈ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp (hw.mem_nhds (x := display x) hx)
  obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp ha
  rw [nhds_pi, Filter.mem_pi] at hb
  obtain ⟨J, hj, V, hv, hV⟩ := hb
  refine ⟨n, _, hj.image Prod.snd, fun y hy h ↦ hs ⟨hn hy, hV ?_⟩⟩
  intro p hp
  rw [h p (mem_image_of_mem _ hp)]
  exact mem_of_mem_nhds (hv p)

private theorem correction (a b i j k : ℝ) :
    height (lift b j + lift a i + lift (-a) k) = b := by
  change (display _).1 = _
  rw [map_add, map_add, Prod.fst_add, Prod.fst_add]
  change height (lift b j) + height (lift a i) + height (lift (-a) k) = _
  simp [lift_height]

/-- Heights with uncountably many one-coordinate lifts in a specified set. -/
def large (U : Set Space) : Set ℝ := {a | ¬{i | lift a i ∈ U}.Countable}

private theorem choose_outside {A B : Set ℝ} (ha : ¬A.Countable) (hb : B.Countable) :
    ∃ i ∈ A, i ∉ B := by
  by_contra! hn
  exact ha (hb.mono hn)

private theorem nearby {U : Set Space} (hu : IsClopen U) {a : ℝ} (ha : a ∈ large U) :
    (large Uᶜ)ᶜ ∈ 𝓝 a := by
  classical
  let L := {i | lift a i ∈ U}
  choose n F hf hF using fun i : L ↦ basic hu.2 i.property
  let J (m : ℕ) := {i | ∃ h : i ∈ L, n ⟨i, h⟩ = m}
  obtain ⟨m, hm⟩ : ∃ m, (J m).Infinite := by
    by_contra! hn
    have hj : (⋃ m, J m).Countable := countable_iUnion fun m ↦ (hn m).countable
    apply ha
    apply hj.mono
    exact fun i hi ↦ mem_iUnion.mpr ⟨n ⟨i, hi⟩, hi, rfl⟩
  let e := hm.natEmbedding (J m)
  let f (q : ℕ) := (e q).val
  have hL (q) : f q ∈ L := (e q).property.choose
  have hN (q) : n ⟨f q, hL q⟩ = m := (e q).property.choose_spec
  have hct : (⋃ q, F ⟨f q, hL q⟩).Countable :=
    countable_iUnion fun _ ↦ (hf _).countable
  refine mem_of_superset (Metric.ball_mem_nhds a (show 0 < 1 / (m + 1 : ℝ) by positivity)) ?_
  intro b hb hn
  obtain ⟨j, hj, hn'⟩ := choose_outside (show ¬{j | lift b j ∈ Uᶜ}.Countable from hn) hct
  obtain ⟨r, G, hg, hG⟩ := basic hu.1.isOpen_compl hj
  have hi : (range f).Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp e.injective)
  obtain ⟨q, hq⟩ : ∃ q, f q ∉ G := by
    by_contra! hh
    exact hi (hg.subset (range_subset_iff.mpr hh))
  let I : L := ⟨f q, hL q⟩
  obtain ⟨k, _, hk⟩ := choose_outside not_countable_univ (hg.union (hf I)).countable
  let z := lift b j + lift a I + lift (-a) k
  have hz : height z = b := correction _ _ _ _ _
  have hout : z ∈ Uᶜ := by
    apply hG z
    · rw [hz, lift_height]
      exact Metric.mem_ball_self (by positivity)
    intro p hp
    have e₁ : p.2 ≠ I.val := fun e ↦ hq (show I.val ∈ G from e ▸ hp)
    have e₂ : p.2 ≠ k := fun e ↦ hk (.inl (e ▸ hp))
    simp only [z, map_add, Prod.snd_add, Pi.add_apply, lift_zero e₁, lift_zero e₂, add_zero]
  apply hout
  apply hF I z
  · rw [hz, lift_height, show n I = m from hN q]
    exact hb
  intro p hp
  have e₁ : p.2 ≠ j := fun e ↦ hn' (mem_iUnion.mpr ⟨q, e ▸ hp⟩)
  have e₂ : p.2 ≠ k := fun e ↦ hk (.inr (e ▸ hp))
  simp only [z, map_add, Prod.snd_add, Pi.add_apply, lift_zero e₁, lift_zero e₂, zero_add, add_zero]

private theorem either_large (U : Set Space) (a : ℝ) : a ∈ large U ∨ a ∈ large Uᶜ := by
  by_contra! h
  have h1 : {i | lift a i ∈ U}.Countable := by_contra h.1
  have h2 : {i | lift a i ∈ Uᶜ}.Countable := by_contra h.2
  exact not_countable_univ ((h1.union h2).mono fun i _ ↦ em (lift a i ∈ U))

/-- The choice of a clopen set gives a clopen set of heights. -/
theorem large_clopen {U : Set Space} (hu : IsClopen U) : IsClopen (large U) := by
  have he : large Uᶜ = (large U)ᶜ := by
    ext a
    exact ⟨fun h ha ↦ mem_of_mem_nhds (nearby hu ha) h,
      fun h ↦ (either_large _ _).resolve_left h⟩
  have ho : ∀ {S : Set Space}, IsClopen S → IsOpen (large S) := by
    intro S hs
    exact isOpen_iff_mem_nhds.mpr fun a ha ↦ mem_of_superset (nearby hs ha)
      fun b hb ↦ (either_large S b).resolve_right hb
  exact ⟨isOpen_compl_iff.mp (he ▸ ho hu.compl), ho hu⟩

/-- The distinguished integer subgroup with zero coefficient vector. -/
def integer (n : ℤ) : Space := read.symm (n, 0)

private theorem integer_large {U : Set Space} (hu : IsOpen U) {n : ℤ} (hn : integer n ∈ U) :
    (n : ℝ) ∈ large U := by
  intro hc
  obtain ⟨m, F, hf, h⟩ := basic hu hn
  obtain ⟨i, _, hi⟩ := choose_outside not_countable_univ (hf.countable.union hc)
  apply hi
  right
  apply h
  · rw [lift_height, show height (integer n) = (n : ℝ) by simp [height, integer]]
    exact Metric.mem_ball_self (by positivity)
  intro p hp
  exact lift_zero fun e ↦ hi (.inl (e ▸ hp))

/-- All points with zero coefficient vector lie in one quasicomponent. -/
theorem integer_agree {U : Set Space} (hu : IsClopen U) (n m : ℤ)
    (hn : integer n ∈ U) : integer m ∈ U := by
  have he := (large_clopen hu).eq_univ ⟨_, integer_large hu.2 hn⟩
  by_contra h
  have hm : (m : ℝ) ∈ large U := he.symm ▸ mem_univ _
  exact mem_of_mem_nhds (nearby hu hm) (integer_large hu.1.isOpen_compl h)

/-- Components are singletons, while the quasicomponent of zero contains all integers. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  have := disconnected
  have hn : integer 1 ∉ connectedComponent (integer 0) := by
    intro he
    have he' := isPreconnected_connectedComponent.subsingleton mem_connectedComponent he
    simp [integer] at he'
  obtain ⟨U, hu, h0, h1⟩ := ConnectedQuasicomponents.out hn
  exact h1 (integer_agree hu 0 1 h0)

end

end WeightedIntegerGroup

end TopologyByExample
