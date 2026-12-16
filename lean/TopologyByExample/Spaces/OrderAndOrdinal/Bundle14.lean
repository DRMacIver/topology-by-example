/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Hom.Lex
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle24
import all TopologyByExample.Spaces.General.Bundle24
public import TopologyByExample.Spaces.General.Bundle32
public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle13
public import TopologyByExample.Spaces.Polish.Bundle17
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.General.Bundle26
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle06
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle14`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CodedOmegaOneDeleted
section _Consolidated_001

/-!
# An anticompact hereditarily separable space that is not Lindelöf

Fix an injection `code` of the countable ordinals into the Cantor set `ℕ → Bool`. Declare a set
`V` of countable ordinals open when each `y ∈ V` admits an open set `U` of the Cantor set and a
set `C` with countable closure in the Cantor set, with `code y ∈ U \ C`, such that every `z ≤ y`
with `code z ∈ U \ C` lies in `V`.

* The initial segments `Set.Iic a` are countable open sets covering the uncountable space, so the
  space is not Lindelöf.
* `code` is continuous. An infinite compact set therefore has a compact image in the Cantor set,
  which contains an injective convergent sequence together with its limit; every subset of the
  preimage of that countable closed set is closed, so the preimage is an infinite compact discrete
  set, which is absurd. So the space is anticompact.
* Given a set `S` and a basic open set `B` of the Cantor set, either some initial segment
  `S ∩ Set.Iic α` has an image meeting `B` in a set with uncountable closure, and we keep the
  countable set of points of `S ∩ Set.Iic α` with code in `B`; or no initial segment does, and
  then (by separability of the Cantor set and since countable sets of countable ordinals are
  bounded) the points of `S` with code in `B` are countably many, and we keep them all. The
  countably many kept points are dense in `S`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CodedOmegaOneDeleted

/-- The countable ordinals, to carry the topology described in the module docstring. -/
def Space : Type := OmegaOne

/-- The order of the countable ordinals. -/
noncomputable instance : LinearOrder Space := inferInstanceAs (LinearOrder OmegaOne)

/-- There are uncountably many countable ordinals. -/
instance : Uncountable Space := inferInstanceAs (Uncountable OmegaOne)

/-- The initial segments are countable. -/
theorem countable_Iic (a : Space) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- Countable sets of countable ordinals are bounded above. -/
theorem bddAbove_of_countable {s : Set Space} (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable hs

/-- A fixed injection into the Cantor set. -/
noncomputable def code : Space → ℕ → Bool := OmegaOneInitialCantor.code

/-- The injection into the Cantor set is injective. -/
theorem code_injective : Function.Injective code := OmegaOneInitialCantor.code_injective

/-- The topology described in the module docstring. -/
instance : TopologicalSpace Space where
  IsOpen V := ∀ y ∈ V, ∃ U C : Set (ℕ → Bool), IsOpen U ∧ (closure C).Countable ∧ code y ∈ U ∧
    code y ∉ C ∧ ∀ z ≤ y, code z ∈ U → code z ∉ C → z ∈ V
  isOpen_univ _ _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter V W hV hW y hy := by
    obtain ⟨U₁, C₁, hU₁, hC₁, hy₁, hyC₁, h₁⟩ := hV y hy.1
    obtain ⟨U₂, C₂, hU₂, hC₂, hy₂, hyC₂, h₂⟩ := hW y hy.2
    refine ⟨U₁ ∩ U₂, C₁ ∪ C₂, hU₁.inter hU₂, by rw [closure_union]; exact hC₁.union hC₂,
      ⟨hy₁, hy₂⟩, fun h ↦ h.elim hyC₁ hyC₂, fun z hzy hz hzC ↦ ⟨?_, ?_⟩⟩
    · exact h₁ z hzy hz.1 fun h ↦ hzC (Or.inl h)
    · exact h₂ z hzy hz.2 fun h ↦ hzC (Or.inr h)
  isOpen_sUnion S hS := by
    rintro y ⟨V, hVS, hyV⟩
    obtain ⟨U, C, hU, hC, hy, hyC, h⟩ := hS V hVS y hyV
    exact ⟨U, C, hU, hC, hy, hyC, fun z hzy hz hzC ↦ ⟨V, hVS, h z hzy hz hzC⟩⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {V : Set Space} :
    IsOpen V ↔ ∀ y ∈ V, ∃ U C : Set (ℕ → Bool), IsOpen U ∧ (closure C).Countable ∧
      code y ∈ U ∧ code y ∉ C ∧ ∀ z ≤ y, code z ∈ U → code z ∉ C → z ∈ V := by
  rfl

/-- The initial segments are open. -/
theorem isOpen_Iic (a : Space) : IsOpen (Iic a) :=
  isOpen_iff.2 fun y hy ↦ ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun z hzy _ _ ↦ le_trans hzy hy⟩

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover Iic isOpen_Iic
    fun y _ ↦ mem_iUnion.2 ⟨y, mem_Iic.2 le_rfl⟩
  have : (univ : Set Space).Countable :=
    (hr.biUnion fun i _ ↦ countable_Iic i).mono hcover
  exact not_countable (countable_univ_iff.1 this)

/-- The injection into the Cantor set is continuous. -/
theorem continuous_code : Continuous code := by
  refine continuous_def.2 fun O hO ↦ isOpen_iff.2 fun y hy ↦ ?_
  exact ⟨O, ∅, hO, by simp, hy, notMem_empty _, fun z _ hz _ ↦ hz⟩

/-- A set whose image has countable closure in the Cantor set is closed. -/
theorem isClosed_of_countable_closure {A : Set Space}
    (hA : (closure (code '' A)).Countable) : IsClosed A := by
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨univ, code '' A, isOpen_univ, hA, mem_univ _, ?_, ?_⟩⟩
  · rintro ⟨x, hx, hxy⟩
    exact hy (code_injective hxy ▸ hx)
  · intro z _ _ hz hzA
    exact hz ⟨z, hzA, rfl⟩

/-- The space is anticompact. -/
instance : TopologyByExample.AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hK' : IsCompact (code '' K) := hK.image continuous_code
  have hinf' : (code '' K).Infinite := Set.Infinite.image code_injective.injOn hinf
  let x : ℕ → ℕ → Bool := fun n ↦ hinf'.natEmbedding _ n
  have hxK : ∀ n, x n ∈ code '' K := fun n ↦ (hinf'.natEmbedding _ n).property
  have hxinj : Function.Injective x :=
    fun m n h ↦ (hinf'.natEmbedding _).injective (Subtype.ext h)
  obtain ⟨a, haK, φ, hφ, hlim⟩ := hK'.tendsto_subseq hxK
  let B : Set (ℕ → Bool) := insert a (range (x ∘ φ))
  have hBcl : IsClosed B := hlim.isCompact_insert_range.isClosed
  have hBcount : B.Countable := (countable_range _).insert a
  have hBinf : B.Infinite :=
    (infinite_range_of_injective (hxinj.comp hφ.injective)).mono (subset_insert _ _)
  have hBK : B ⊆ code '' K := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact haK
    · exact hxK (φ n)
  let B' : Set Space := code ⁻¹' B
  have hsub : ∀ A ⊆ B', IsClosed A := by
    intro A hA
    refine isClosed_of_countable_closure (hBcount.mono ?_)
    refine closure_minimal ?_ hBcl
    rintro _ ⟨z, hz, rfl⟩
    exact hA hz
  have hB'K : B' ⊆ K := by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hBK hz
    exact code_injective hwz ▸ hw
  have hB'compact : IsCompact B' := hK.of_isClosed_subset (hsub B' le_rfl) hB'K
  have hB'disc : IsDiscrete B' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
      ⟨(B' \ {y})ᶜ, (hsub _ sdiff_subset).isOpen_compl, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, hzB⟩
      by_contra hzy
      exact hz ⟨hzB, hzy⟩
    · rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hy⟩
  have hB'fin : B'.Finite := hB'compact.finite hB'disc
  have : code '' B' = B := image_preimage_eq_of_subset (hBK.trans (image_subset_range _ _))
  exact hBinf (this ▸ hB'fin.image _)

/-- The points of `S` whose code lies in a set `B` form a countable set when no initial segment
of `S` has an image meeting `B` in a set with uncountable closure. -/
theorem countable_of_forall {S : Set Space} {B : Set (ℕ → Bool)}
    (h : ∀ α, (closure (code '' (S ∩ Iic α) ∩ B)).Countable) : (S ∩ code ⁻¹' B).Countable := by
  let W : Set (ℕ → Bool) := code '' S ∩ B
  obtain ⟨E, hEc, hEW, hWE⟩ := exists_countable_dense_subset W
  have hE₀ : (code ⁻¹' E).Countable := hEc.preimage code_injective
  obtain ⟨γ, hγ⟩ := bddAbove_of_countable hE₀
  have hEsub : E ⊆ code '' (S ∩ Iic γ) ∩ B := by
    intro e he
    obtain ⟨⟨s, hs, rfl⟩, heB⟩ := hEW he
    exact ⟨⟨s, ⟨hs, hγ he⟩, rfl⟩, heB⟩
  have hW : W.Countable := (h γ).mono (hWE.trans (closure_mono hEsub))
  have hsub : S ∩ code ⁻¹' B ⊆ code ⁻¹' W := fun z hz ↦ ⟨⟨z, hz.1, rfl⟩, hz.2⟩
  exact (hW.preimage code_injective).mono hsub

/-- The space is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace Space := by
  classical
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis (ℕ → Bool)
  let T : Set (ℕ → Bool) → Set Space :=
    fun B ↦ {α | ¬ (closure (code '' (S ∩ Iic α) ∩ B)).Countable}
  let DB : Set (ℕ → Bool) → Set Space := fun B ↦
    if h : (T B).Nonempty then S ∩ Iic h.some ∩ code ⁻¹' B else S ∩ code ⁻¹' B
  have hDBc : ∀ B, (DB B).Countable := by
    intro B
    by_cases h : (T B).Nonempty
    · simp only [DB, h, ↓reduceDIte]
      exact (countable_Iic _).mono fun z hz ↦ hz.1.2
    · simp only [DB, h, ↓reduceDIte]
      refine countable_of_forall fun α ↦ ?_
      by_contra hα
      exact h ⟨α, hα⟩
  have hDBS : ∀ B, DB B ⊆ S := by
    intro B
    by_cases h : (T B).Nonempty
    · simp only [DB, h, ↓reduceDIte]
      exact fun z hz ↦ hz.1.1
    · simp only [DB, h, ↓reduceDIte]
      exact fun z hz ↦ hz.1
  let D : Set Space := ⋃ B ∈ 𝔅, DB B
  refine CountableClosureDeleted.Deleted.separableSpace_of_countable (S := S) (D := D)
    (iUnion₂_subset fun B _ ↦ hDBS B) (h𝔅c.biUnion fun B _ ↦ hDBc B) ?_
  rintro V hV ⟨y, hyV, hyS⟩
  obtain ⟨U, C, hU, hC, hyU, hyC, hUC⟩ := isOpen_iff.1 hV y hyV
  obtain ⟨B, hB, hyB, hBU⟩ := h𝔅.exists_subset_of_mem_open hyU hU
  have hmem : ∀ z ∈ DB B, z ∈ D := fun z hz ↦ mem_biUnion hB hz
  by_cases h : (T B).Nonempty
  · have hDB : DB B = S ∩ Iic h.some ∩ code ⁻¹' B := by simp only [DB, h, ↓reduceDIte]
    by_cases hya : y ≤ h.some
    · exact ⟨y, hyV, hmem y (hDB ▸ ⟨⟨hyS, hya⟩, hyB⟩)⟩
    · obtain ⟨d, ⟨⟨hdS, hda⟩, hdB⟩, hdC⟩ : ∃ d, d ∈ S ∩ Iic h.some ∩ code ⁻¹' B ∧ code d ∉ C := by
        by_contra hcon
        push Not at hcon
        refine h.some_mem (hC.mono (closure_mono ?_))
        rintro _ ⟨⟨d, hd, rfl⟩, hdB⟩
        exact hcon d ⟨hd, hdB⟩
      have hdy : d ≤ y := le_trans hda (le_of_lt (not_le.1 hya))
      exact ⟨d, hUC d hdy (hBU hdB) hdC, hmem d (hDB ▸ ⟨⟨hdS, hda⟩, hdB⟩)⟩
  · have hDB : DB B = S ∩ code ⁻¹' B := by simp only [DB, h, ↓reduceDIte]
    exact ⟨y, hyV, hmem y (hDB ▸ ⟨hyS, hyB⟩)⟩

end TopologyByExample.CodedOmegaOneDeleted

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CozeroStarTree
section _Consolidated_002

/-!
# A uniquely homogeneous space failing cozero complementation

A connected block without cut points can be recovered inside its tree
by testing separation by a single point. An obstruction to cozero
complementation on a block propagates to the tree by taking a supremum
over selected stars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidStarTree

open FreeGroup
open LargeBlockTrees (coord)

variable {A B : Type} [TopologicalSpace B] {e : Option A ≃ B}

private theorem side [T1Space B] (j : FreeGroup A) (b : B) :
    IsOpen {z : Tree e | project e j z = b ∧ z ≠ arm e j b} := by
  apply op.mpr
  intro g
  by_cases hj : j = g
  · subst g
    rw [show arm e j ⁻¹' {z | project e j z = b ∧ z ≠ arm e j b} = ∅ by
      ext x
      rw [mem_preimage, mem_ofPred_eq, retract e j x]
      simp only [not_and, mem_empty_iff_false, iff_false]
      intro h; simp [h]]
    exact isOpen_empty
  by_cases he : e (LargeBlockTrees.coord j g) = b
  · have hf := ((finite_singleton (arm e j b)).preimage
      (retract e g).injective.injOn).isClosed.isOpen_compl
    convert hf using 1
    ext x
    simp [away hj, he]
  rw [show arm e g ⁻¹' {z | project e j z = b ∧ z ≠ arm e j b} = ∅ by
    ext x
    simp [away hj, he]]
  exact isOpen_empty

section

variable [Nontrivial B] [T1Space B] [PreconnectedSpace B]

private theorem noCutSingle (hc : ¬HasCutPoint B) (f : B → Tree e)
    (hf : Continuous f) (hi : Injective f) :
    ∃ j, ∀ b, arm e j (project e j (f b)) = f b := by
  obtain ⟨u, v, huv⟩ := exists_pair_ne B
  obtain ⟨j, hj⟩ := not_forall.mp (mt separate (hi.ne huv))
  refine ⟨j, fun x ↦ ?_⟩
  let b := project e j (f x)
  have hm : ∃ a, project e j (f a) ≠ b := by
    by_contra! he
    exact hj ((he u).trans (he v).symm)
  obtain ⟨a, ha⟩ := hm
  by_contra hn
  let T := f ⁻¹' {arm e j b}ᶜ
  have ht : IsPreconnected T := by
    by_cases hs : arm e j b ∈ range f
    · obtain ⟨p, hp⟩ := hs
      unfold T
      rw [← hp, preimage_compl, show f ⁻¹' {f p} = {p} by ext y; simp [hi.eq_iff]]
      exact by_contra fun h ↦ hc ⟨⟨p, h⟩⟩
    rw [show T = univ from eq_univ_of_forall fun y hy ↦ hs ⟨y, hy⟩]
    exact isPreconnected_univ
  have hna : f a ≠ arm e j b := fun he ↦ ha (by rw [he, retract])
  obtain ⟨w, _, hw, hw'⟩ := ht _ _
    ((isClosed_singleton (x := b)).isOpen_compl.preimage ((project_cont _ _).comp hf))
    ((side j b).preimage hf)
    (fun y hy ↦ (em (project e j (f y) ≠ b)).imp_right fun h ↦ ⟨not_not.mp h, hy⟩)
    ⟨a, hna, ha⟩ ⟨x, Ne.symm hn, rfl, Ne.symm hn⟩
  exact hw hw'.1

variable [RigidSpace B]

private theorem noCutAlong (hc : ¬HasCutPoint B) (f : Tree e ≃ₜ Tree e) (g : FreeGroup A) :
    ∃ j, ∀ b, f (arm e g b) = arm e j b := by
  obtain ⟨j, hj⟩ := noCutSingle hc (f ∘ arm e g) (f.continuous.comp (arm_cont _ _))
    (f.injective.comp (retract _ _).injective)
  obtain ⟨k, hk⟩ := noCutSingle hc (f.symm ∘ arm e j) (f.symm.continuous.comp (arm_cont _ _))
    (f.symm.injective.comp (retract _ _).injective)
  simp only [Function.comp_apply] at hj hk
  have he : g = k := by
    by_contra hn
    have all (b : B) : e (coord g k) = b := by
      have h := hk (project e j (f (arm e g b)))
      rw [hj, f.symm_apply_apply] at h
      simpa only [away hn, retract e g b] using congrArg (project e g) h
    obtain ⟨a, b, hab⟩ := exists_pair_ne B
    exact hab ((all a).symm.trans (all b))
  subst k
  let H : B ≃ₜ B :=
    { toFun := project e j ∘ f ∘ arm e g
      invFun := project e g ∘ f.symm ∘ arm e j
      left_inv := fun b ↦ by simp only [Function.comp_apply, hj, f.symm_apply_apply, retract e g b]
      right_inv := fun b ↦ by simp only [Function.comp_apply, hk, f.apply_symm_apply, retract e j b]
      continuous_toFun := (project_cont _ _).comp (f.continuous.comp (arm_cont _ _))
      continuous_invFun := (project_cont _ _).comp (f.symm.continuous.comp (arm_cont _ _)) }
  refine ⟨j, fun b ↦ ?_⟩
  have he : project e j (f (arm e g b)) = b :=
    DFunLike.congr_fun (RigidSpace.out H) b
  exact (hj b).symm.trans (congrArg _ he)

/-- Every homeomorphism acts by left translation on the free group. -/
theorem noCutTranslations (hc : ¬HasCutPoint B) (f : Tree e ≃ₜ Tree e) (x y : FreeGroup A) :
    f (vertex e y) = vertex e ((vertex e).symm (f (vertex e x)) * x⁻¹ * y) := by
  let H (g : FreeGroup A) := (vertex e).symm (f (vertex e g))
  have h (g : FreeGroup A) (n : A) : H (g * of n) = H g * of n := by
    obtain ⟨j, hj⟩ := noCutAlong hc f g
    have hh : H g = j := by
      simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e none))
    rw [hh]
    simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e (some n)))
  apply (vertex e).symm.injective
  rw [Equiv.symm_apply_apply]
  apply LargeBlockTrees.propagate (fun g ↦ H g = H x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

/-- A tree of copies of a rigid connected T₁ block without cut points is uniquely homogeneous. -/
theorem noCutUnique (e : Option A ≃ B) (hc : ¬HasCutPoint B) :
    UniquelyHomogeneousSpace (Tree e) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := (vertex e).surjective x
  obtain ⟨k, rfl⟩ := (vertex e).surjective y
  refine ⟨shift e (k * g⁻¹), by simp [shift], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := (vertex e).surjective z
  simpa [he, shift] using noCutTranslations hc f g w

end

omit [TopologicalSpace B] in
private theorem predecessor_pair (e : Option A ≃ B) (R : Set B) {u v : A}
    (hne : u ≠ v) (hu : e (some u) ∈ R) (hv : e (some v) ∈ R) (z : Tree e) :
    ∃ j, project e j (vertex e 1) ∈ R ∧ ∃ b, arm e j b = z := by
  let g := (vertex e).symm z
  let j := g * (of u)⁻¹
  let k := g * (of v)⁻¹
  have hj : arm e j (e (some u)) = z := by simp [arm, j, LargeBlockTrees.star, g]
  have hk : arm e k (e (some v)) = z := by simp [arm, k, LargeBlockTrees.star, g]
  have h : j ≠ k := by simpa [j, k, of_injective.eq_iff] using hne
  rcases LargeBlockTrees.pair h 1 with hp | hp
  · refine ⟨j, ?_, _, hj⟩
    have h0 : e (coord j k) = e (some u) := by
      rw [← away (e := e) h (e (some v)), hk, ← hj, retract]
    simpa [project, hp, h0] using hu
  refine ⟨k, ?_, _, hk⟩
  have h0 : e (coord k j) = e (some v) := by
    rw [← away (e := e) (Ne.symm h) (e (some u)), hj, ← hk, retract]
  simpa [project, hp, h0] using hv

/-- An open part of a zero set on which all competing functions must vanish
gives the same obstruction on the tree. -/
theorem not_cozero (e : Option A ≃ B) (f : B → ℝ) (hf : Continuous f)
    (hlo : ∀ b, 0 ≤ f b) (hhi : ∀ b, f b ≤ 1)
    (R : Set B) (ho : IsOpen R) (h0 : e none ∈ R) (hz : ∀ b ∈ R, f b = 0)
    (u v : A) (hne : u ≠ v) (hu : e (some u) ∈ R) (hv : e (some v) ∈ R)
    (force : ∀ g : B → ℝ, Continuous g → (∀ b, f b ≠ 0 → g b = 0) → ∀ b ∈ R, g b = 0) :
    ¬ CozeroComplementedSpace (Tree e) := by
  classical
  let active (j) := project e j (vertex e 1) ∈ R
  let value (z : Tree e) (j) := if active j then f (project e j z) else 0
  let F (z) := ⨆ j, value z j
  have le (z) (j) : value z j ≤ F z := by
    apply le_ciSup _ j
    exact ⟨1, by rintro _ ⟨k, rfl⟩; unfold value; split <;> simp [hhi]⟩
  have other {j k} (h : j ≠ k) (x y) : value (arm e k x) j = value (arm e k y) j := by
    simp [value, away h]
  have own (j) (b) : value (arm e j b) j = if active j then f b else 0 := by
    unfold value
    rw [retract]
  have cont : Continuous F := by
    have each (j) : Continuous (F ∘ arm e j) := by
      let o := e none
      have eq : F ∘ arm e j =
          fun b ↦ max (F (arm e j o)) (if active j then f b else 0) := by
        funext b
        rw [comp_apply, ← own]
        apply le_antisymm
        · apply ciSup_le
          intro k
          by_cases h : k = j
          · rw [h]
            exact le_max_right _ _
          rw [other h b o]
          exact (le _ _).trans (le_max_left _ _)
        refine max_le ?_ (le _ _)
        apply ciSup_le
        intro k
        by_cases h : k = j
        · rw [h, own, hz _ h0]
          exact le_trans (by rw [own]; split <;> simp [hlo]) (le _ j)
        rw [other h o b]
        exact le _ _
      rw [eq]
      by_cases h : active j
      · simp only [h, ite_true]
        exact continuous_const.max hf
      simp only [h, ite_false]
      exact continuous_const
    exact continuous_def.mpr fun _ h ↦ op.mpr fun j ↦ h.preimage (each j)
  let U := {z : Tree e | ∀ j, active j → project e j z ∈ R}
  have uo : IsOpen U := by
    refine op.mpr fun k ↦ ?_
    rcases (arm e k ⁻¹' U).eq_empty_or_nonempty with h | ⟨a, ha⟩
    · rw [h]; exact isOpen_empty
    have he : arm e k ⁻¹' U = if active k then R else univ := by
      ext b
      constructor
      · intro hb
        split
        next h => simpa only [retract e k b] using hb k h
        exact trivial
      intro hb j hj
      by_cases h : j = k
      · subst j
        rw [retract]
        rwa [ite_eq_left hj] at hb
      rw [away h, ← away h a]
      exact ha j hj
    rw [he]
    split
    · exact ho
    exact isOpen_univ
  intro h
  let W := (F ⁻¹' {0})ᶜ
  obtain ⟨V, ⟨g, hg, he⟩, hd, hdense⟩ :=
    h.out W ⟨F, cont, (compl_compl _).symm⟩
  obtain ⟨z, hz', hm⟩ := hdense.inter_open_nonempty U uo ⟨vertex e 1, fun _ h ↦ h⟩
  obtain ⟨j, hj, b, hb⟩ := predecessor_pair e R hne hu hv z
  rcases hm with h' | h'
  · apply h'
    have hall : value z = fun _ ↦ 0 := by
      funext k
      unfold value
      split
      next h => exact hz _ (hz' k h)
      rfl
    change F z = 0
    simp [F, hall]
  have force' (a) (ha : f a ≠ 0) : g (arm e j a) = 0 := by
    have hp := le (arm e j a) j
    rw [own, ite_eq_left hj] at hp
    have hw : arm e j a ∈ W := (lt_of_lt_of_le (lt_of_le_of_ne (hlo _) (Ne.symm ha)) hp).ne'
    have hm : arm e j a ∈ Vᶜ := disjoint_left.mp hd hw
    rwa [← he] at hm
  have hu' := hz' j hj
  rw [← hb, retract] at hu'
  have hg' : arm e j b ∈ g ⁻¹' {0} := force _ (hg.comp (arm_cont _ _)) force' b hu'
  rw [hb, he] at hg'
  exact hg' h'

end TopologyByExample.RigidStarTree

namespace TopologyByExample.PairedPlane

open FewMapsLimits (BlockOpen)

/-- Ordered pairs of rational abscissae and heights. -/
abbrev Site := ℚ × ℚ

/-- The lower endpoint of an attachment. -/
def lo (s : Site) : ℝ × ℝ := (s.1, s.2)

/-- The upper endpoint of an attachment. -/
def hi (s : Site) : ℝ × ℝ := (s.1, s.2 + 1)

/-- Assign distinct rigid blocks to the pairs. -/
def kind : Site ≃ ℕ := Kannan.reindex Site ℕ

/-- An open block for each pair of rational points on the plane. -/
inductive Space
  | base (p : ℝ × ℝ)
  | tag (s : Site) (n : ℕ)

open Space

/-- Each endpoint adheres to its entire assigned block. -/
structure Open (U : Set Space) : Prop where
  /-- Trace on the plane. -/
  plane : IsOpen (base ⁻¹' U)
  /-- Trace on each open block. -/
  block : ∀ s, BlockOpen (kind s) (tag s ⁻¹' U)
  /-- Containing an endpoint forces a nonempty trace on the block. -/
  touch : ∀ s, base (lo s) ∈ U ∨ base (hi s) ∈ U → (tag s ⁻¹' U).Nonempty

instance : Nontrivial Space := ⟨tag 0 0, tag 0 1, by simp⟩

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨isOpen_univ, fun _ ↦
      ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
        fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩,
    fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.plane.inter hv.plane, fun s ↦ (hu.block s).inter (hv.block s), fun s hs ↦ ?_⟩
    apply FewMapsLimits.meet (hu.block s) (hv.block s)
    · exact hu.touch s (hs.imp And.left And.left)
    exact hv.touch s (hs.imp And.right And.right)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun _ h ↦ (hs _ h).plane
    · intro s
      constructor
      · rintro n ⟨U, hu, hn⟩
        exact ((hs _ hu).block s |>.inside n hn).mono fun _ h ↦ mem_sUnion_of_mem h hu
      rintro ⟨n, U, hu, hn⟩
      filter_upwards [((hs _ hu).block s).many ⟨n, hn⟩] with y hy
      exact hy.mono fun _ h ↦ mem_sUnion_of_mem h hu
    rintro s (⟨U, hu, h⟩ | ⟨U, hu, h⟩)
    · exact ((hs U hu).touch s (Or.inl h)).mono (preimage_mono (subset_sUnion_of_mem hu))
    exact ((hs U hu).touch s (Or.inr h)).mono (preimage_mono (subset_sUnion_of_mem hu))

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem tag_inj (s) : Injective (tag s) := fun _ _ h ↦ (tag.inj h).2

private theorem base_cont : Continuous base := continuous_def.mpr fun _ h ↦ (op.mp h).plane

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  apply op.mpr
  have cof (s : Site) := (finite_singleton z).preimage (tag_inj s).injOn
  constructor
  · rw [preimage_compl]
    exact ((finite_singleton z).preimage (show Injective base from
      fun _ _ h ↦ base.inj h).injOn).isClosed.isOpen_compl
  · intro s
    have he (x) : FewMapsLimits.Large (kind s) (tag s ⁻¹' {z}ᶜ) x :=
      FewMapsLimits.avoid _ _ _ (cof s)
    exact ⟨fun _ _ ↦ he _, fun _ ↦ Eventually.of_forall he⟩
  intro s _
  rw [preimage_compl]
  exact (cof s).infinite_compl.nonempty

private theorem tag_open {s : Site} {V : Set ℕ} (hv : BlockOpen (kind s) V) :
    IsOpen (tag s '' V) := by
  apply op.mpr
  constructor
  · rw [show base ⁻¹' (tag s '' V) = ∅ by ext; simp]
    exact isOpen_empty
  · intro t
    by_cases e : t = s
    · subst t
      rwa [preimage_image_eq _ (tag_inj _)]
    exact FewMapsLimits.opens_of_none (by simp [Ne.symm e])
  simp

private theorem tag_range (s) : IsOpen (range (tag s)) := by
  rw [← image_univ]
  exact tag_open (FewMapsLimits.opens_of_all (fun _ ↦ trivial))

private def extend (V : Set (ℝ × ℝ)) : Set Space :=
  {z | ∀ p, z = base p → p ∈ V}

private theorem extension {V : Set (ℝ × ℝ)} (hv : IsOpen V) : IsOpen (extend V) := by
  refine op.mpr ⟨?_, fun s ↦ FewMapsLimits.opens_of_all ?_, fun _ _ ↦ ⟨0, ?_⟩⟩
  · rwa [show base ⁻¹' extend V = V by ext ⟨x,y⟩; simp [extend]]
  · simp [extend]
  simp [extend]

/-- The horizontal coordinate is constant on each assigned block. -/
def abscissa : Space → ℝ
  | base p => p.1
  | tag s _ => s.1

private theorem abscissa_cont : Continuous abscissa := by
  refine continuous_def.mpr fun V hv ↦ op.mpr ⟨hv.preimage continuous_fst, ?_, ?_⟩
  · intro s
    by_cases h : (s.1 : ℝ) ∈ V
    · exact FewMapsLimits.opens_of_all fun _ ↦ h
    exact FewMapsLimits.opens_of_none (fun _ h' ↦ h h')
  intro s h
  exact ⟨0, h.elim id id⟩

private theorem constant_on (s : Site) (f : Space → ℝ) (hf : Continuous f) (m n : ℕ) :
    f (tag s m) = f (tag s n) := by
  by_contra h
  obtain ⟨U, V, hu, hv, hm, hn, hd⟩ := t2_separation h
  obtain ⟨p, hp, hp'⟩ := FewMapsLimits.meet
    ((op.mp (hu.preimage hf)).block s) ((op.mp (hv.preimage hf)).block s) ⟨m, hm⟩ ⟨n, hn⟩
  exact disjoint_left.mp hd hp hp'

private theorem vary {U : Set Space} (hu : IsOpen U) {p : ℝ × ℝ} (hp : base p ∈ U) :
    ∃ z ∈ U, abscissa z ≠ p.1 := by
  let g (t : ℝ) := base (t, p.2)
  have hg : Continuous g := base_cont.comp (continuous_id.prodMk continuous_const)
  obtain ⟨t, ht, hne⟩ := mem_closure_iff.mp (dense_compl_singleton p.1 _) _
    (hu.preimage hg) hp
  exact ⟨g t, ht, hne⟩

private theorem tag_image (f : Space ≃ₜ Space) (s : Site) (m : ℕ) :
    ∃ t n, f (tag s m) = tag t n := by
  cases h : f (tag s m) with
  | tag t n => exact ⟨_, _, rfl⟩
  | base p =>
    have hm : base p ∈ f '' range (tag s) := ⟨_, mem_range_self m, h⟩
    obtain ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, hn⟩ := vary (f.isOpenMap _ (tag_range s)) hm
    exact (hn ((constant_on s _ (abscissa_cont.comp f.continuous) n m).trans
      (congrArg abscissa h))).elim

private theorem tag_fixed (f : Space ≃ₜ Space) (s : Site) (n : ℕ) :
    f (tag s n) = tag s n := by
  obtain ⟨t, a, ha⟩ := tag_image f s n
  have all (m) : ∃ i, f (tag s m) = tag t i := by
    obtain ⟨r, b, hb⟩ := tag_image f s m
    obtain ⟨k, ⟨i, hi⟩, ⟨j, hj⟩⟩ := FewMapsLimits.meet
      ((op.mp ((tag_range t).preimage f.continuous)).block s)
      ((op.mp ((tag_range r).preimage f.continuous)).block s)
      ⟨n, a, ha.symm⟩ ⟨m, b, hb.symm⟩
    rw [show t = r from (tag.inj (hi.trans hj.symm)).1]
    exact ⟨b, hb⟩
  choose g hg using all
  have hi : Injective g := fun i j h ↦ tag_inj s (f.injective (by rw [hg, hg, h]))
  have opg (V) (hv : BlockOpen (kind t) V) : BlockOpen (kind s) (g ⁻¹' V) := by
    have he : g ⁻¹' V = tag s ⁻¹' (f ⁻¹' (tag t '' V)) := by
      ext x
      simp [hg]
    rw [he]
    exact (op.mp ((tag_open hv).preimage f.continuous)).block s
  rcases FewMapsLimits.classify_blocks opg with ⟨c, hc⟩ | ⟨he, hid⟩
  · exact (Nat.zero_ne_one (hi ((hc 0).trans (hc 1).symm))).elim
  rw [hg, ← kind.injective he, hid, id_eq]

private theorem base_image (f : Space ≃ₜ Space) (p) : ∃ q, f (base p) = base q := by
  cases h : f (base p) with
  | base q => exact ⟨q, rfl⟩
  | tag s n =>
    have := f.injective (h.trans (tag_fixed f s n).symm)
    cases this

private theorem adheres (s : Site) (p) :
    base p ∈ closure (range (tag s)) ↔ p = lo s ∨ p = hi s := by
  constructor
  · intro h
    by_contra hn
    let F := {base (lo s), base (hi s)} ∪ range (tag s)
    have ho : IsOpen Fᶜ := by
      apply op.mpr
      constructor
      · rw [preimage_compl, show base ⁻¹' F = {lo s, hi s} by ext; simp [F]]
        exact ((finite_singleton _).insert _).isClosed.isOpen_compl
      · intro t
        by_cases e : t = s
        · subst t
          exact FewMapsLimits.opens_of_none (by simp [F])
        exact FewMapsLimits.opens_of_all (by simp [F, Ne.symm e])
      intro t ht
      by_cases e : t = s
      · subst t; simp [F] at ht
      exact ⟨0, by simp [F, Ne.symm e]⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h _ ho (by simpa [F] using hn)
    exact hz (Or.inr hz')
  intro h
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨n, hn⟩ := (op.mp hu).touch s (by
    rcases h with rfl | rfl
    · exact Or.inl hp
    exact Or.inr hp)
  exact ⟨_, hn, mem_range_self n⟩

private theorem rational_fixed (f : Space ≃ₜ Space) (s : Site) :
    f (base (lo s)) = base (lo s) := by
  obtain ⟨q, hq⟩ := base_image f (lo s)
  have h (t : Site) (ht : lo s = lo t ∨ lo s = hi t) : q = lo t ∨ q = hi t := by
    apply (adheres t q).mp
    rw [← hq]
    apply closure_minimal (s := range (tag t)) _ (isClosed_closure.preimage f.continuous)
      ((adheres t _).mpr ht)
    rintro _ ⟨n, rfl⟩
    rw [mem_preimage, tag_fixed]
    exact subset_closure (mem_range_self n)
  let t : Site := (s.1, s.2 - 1)
  have ht : lo s = hi t := by simp [lo, hi, t]
  rw [hq]
  rcases h s (Or.inl rfl) with he | he
  · rw [he]
  rcases h t (Or.inr ht) with hf | hf
  · have e := congrArg Prod.snd (he.symm.trans hf)
    simp [lo, hi, t] at e
    linarith
  rw [hf, ← ht]

instance : RigidSpace Space := by
  constructor
  intro f
  choose g hg using base_image f
  have hc : Continuous g := by
    refine continuous_def.mpr fun V hv ↦ ?_
    have he : g ⁻¹' V = (f ∘ base) ⁻¹' extend V := by
      ext p
      rw [mem_preimage, mem_preimage, comp_apply, hg]
      exact ⟨fun h _ h' ↦ base.inj h' ▸ h, fun h ↦ h _ rfl⟩
    rw [he]
    exact (extension hv).preimage (f.continuous.comp base_cont)
  have hd : DenseRange lo := Rat.denseRange_cast.prodMap Rat.denseRange_cast
  have he : g = id := hd.equalizer hc continuous_id (funext fun s ↦
    base.inj ((hg _).symm.trans (rational_fixed f s)))
  refine _root_.Homeomorph.ext ?_
  rintro (p | ⟨s, n⟩)
  · exact (hg p).trans (congrArg base (congrFun he p))
  exact tag_fixed f s n

private theorem connected_part {S : Set Space} (hs : IsOpen S)
    (hp : IsPreconnected (base ⁻¹' S))
    (he : ∀ s, base (lo s) ∈ S ∨ base (hi s) ∈ S) : IsPreconnected S := by
  have hits {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
      (hc : S ⊆ U ∪ V) (hne : (S ∩ U).Nonempty) (hn : ¬(S ∩ (U ∩ V)).Nonempty) :
      ((base ⁻¹' S) ∩ (base ⁻¹' U)).Nonempty := by
    obtain ⟨p | ⟨s, n⟩, h, h'⟩ := hne
    · exact ⟨p, h, h'⟩
    by_contra hh
    have hv' (p) (hm : base p ∈ S) : base p ∈ V :=
      (hc hm).resolve_left fun h ↦ hh ⟨p, hm, h⟩
    obtain ⟨i, ⟨h1, h2⟩, h3⟩ := FewMapsLimits.meet
      ((op.mp (hs.inter hu)).block s) ((op.mp hv).block s) ⟨n, h, h'⟩
      ((op.mp hv).touch s ((he s).imp (hv' _) (hv' _)))
    exact hn ⟨_, h1, h2, h3⟩
  intro U V hu hv hc hx hy
  by_contra hn
  have h1 := hits hu hv hc hx hn
  have h2 := hits hv hu (by rwa [union_comm]) hy (by rwa [inter_comm V U])
  obtain ⟨p, hs, hu, hv⟩ := hp _ _ ((op.mp hu).plane) ((op.mp hv).plane) (preimage_mono hc) h1 h2
  exact hn ⟨base p, hs, hu, hv⟩

instance : PreconnectedSpace Space :=
  ⟨connected_part isOpen_univ isPreconnected_univ fun _ ↦ .inl trivial⟩

/-- Deleting any one point leaves the plane and all the remaining blocks connected. -/
theorem no_cut : ¬HasCutPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  apply hx
  refine connected_part isClosed_singleton.isOpen_compl ?_ ?_
  · cases x with
    | base p =>
      have hr : 1 < Module.rank ℝ (ℝ × ℝ) := by
        rw [rank_prod', CommSemiring.rank_self]
        norm_num
      rw [preimage_compl, show base ⁻¹' {base p} = {p} by ext; simp]
      exact (isPathConnected_compl_singleton_of_one_lt_rank hr p).isConnected.isPreconnected
    | tag s n =>
      rw [preimage_compl, show base ⁻¹' {tag s n} = ∅ by ext; simp, compl_empty]
      exact isPreconnected_univ
  intro s
  by_cases h : base (lo s) = x
  · exact Or.inr (by simp [← h, hi, lo])
  exact Or.inl h

/-- A bounded continuous function vanishing on the block attached at the origin. -/
def test (z : Space) := min 1 |abscissa z|

private theorem test_cont : Continuous test := continuous_const.min abscissa_cont.abs

private theorem vanish (g : Space → ℝ) (hg : Continuous g)
    (h : ∀ z, test z ≠ 0 → g z = 0) (n : ℕ) : g (tag 0 n) = 0 := by
  have hz : g (base (lo 0)) = 0 := by
    let f (t : ℝ) := base (t, 0)
    have hf : Continuous f := base_cont.comp (continuous_id.prodMk continuous_const)
    have hs : ({0}ᶜ : Set ℝ) ⊆ (g ∘ f) ⁻¹' {0} := by
      intro t ht
      exact h _ (lt_min zero_lt_one (abs_pos.mpr ht)).ne'
    have hm := closure_minimal hs (isClosed_singleton.preimage (hg.comp hf))
      (dense_compl_singleton 0 0)
    simpa [lo, f] using hm
  have hu : range (tag 0) ⊆ g ⁻¹' {g (tag 0 n)} := by
    rintro _ ⟨m, rfl⟩
    exact constant_on 0 g hg m n
  have hh := closure_minimal hu (isClosed_singleton.preimage hg)
    ((adheres 0 _).mpr (Or.inl rfl))
  exact (show g (base (lo 0)) = g (tag 0 n) from hh).symm.trans hz

/-- The block at the origin is missed by every candidate cozero complement. -/
theorem failure : ¬ CozeroComplementedSpace Space := by
  intro h
  let U := (test ⁻¹' {0})ᶜ
  obtain ⟨V, ⟨g, hg, he⟩, hd, hdense⟩ :=
    h.out U ⟨test, test_cont, (compl_compl _).symm⟩
  obtain ⟨_, ⟨n, rfl⟩, hm⟩ := hdense.inter_open_nonempty _ (tag_range 0) (range_nonempty _)
  have hz (w) (hw : test w ≠ 0) : g w = 0 := by
    have hn : w ∈ Vᶜ := disjoint_left.mp hd hw
    rwa [← he] at hn
  have hn : tag 0 n ∈ g ⁻¹' {0} := vanish g hg hz n
  rw [he] at hn
  exact hn (hm.resolve_left (fun h ↦ h (show test (tag 0 n) = 0 by simp [test, abscissa])))

namespace Stars

open RigidStarTree
open scoped Classical in
/-- Label the star with the plane and use the zeroth point of the block at the origin as centre. -/
def labels := Equiv.optionSubtypeNe (tag 0 0)

/-- The tree built from these paired attachments. -/
abbrev Example := Tree labels

/-- The absence of cut points allows the rigid stars to be recognised. -/
theorem unique : UniquelyHomogeneousSpace Example := noCutUnique _ no_cut

/-- The open block at the origin gives an obstruction on the whole tree. -/
theorem failure : ¬ CozeroComplementedSpace Example := by
  refine not_cozero labels test test_cont (fun _ ↦ le_min zero_le_one (abs_nonneg _))
    (fun _ ↦ min_le_left _ _) (range (tag 0)) (tag_range 0) (mem_range_self 0) ?_
    ⟨tag 0 1, by simp⟩ ⟨tag 0 2, by simp⟩ (by simp) (mem_range_self 1) (mem_range_self 2) ?_
  · rintro _ ⟨n, rfl⟩
    simp [test, abscissa]
  rintro g hg h _ ⟨n, rfl⟩
  exact vanish g hg h n

end Stars

end TopologyByExample.PairedPlane

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FanCardinality
section _Consolidated_003

/-!
# Cardinalities of row fans, rank extensions and an almost disjoint compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

/-- The coherent row fan consists of a countable grid and one point. -/
theorem CoherentFan.countable : Countable CoherentFan :=
  Function.Injective.countable
    (f := fun x ↦ match x with
      | CoherentFan.q => none
      | CoherentFan.pt i j => some (i, j))
    (by intro x y; cases x <;> cases y <;> simp)

/-- The two-limit row fan consists of a countable grid and two points. -/
theorem MultiFan.countable : Countable MultiFan :=
  Function.Injective.countable
    (f := fun x ↦ match x with
      | MultiFan.p => none
      | MultiFan.q => some none
      | MultiFan.pt i j => some (some (i, j)))
    (by intro x y; cases x <;> cases y <;> simp)

open CrossFan in
/-- Each row of the cross fan has size continuum. -/
theorem CrossFan.cardinality : #CrossFan = 𝔠 := by
  let e : CrossFan ≃ Option (Option (ℕ × (ℕ → ℕ))) :=
    { toFun := fun x ↦ match x with
        | p => none
        | q => some none
        | pt i j => some (some (i, j))
      invFun := fun x ↦ match x with
        | none => p
        | some none => q
        | some (some (i, j)) => pt i j
      left_inv := by intro x; cases x <;> rfl
      right_inv := by rintro (_ | _ | ⟨i, j⟩) <;> rfl }
  rw [mk_congr e, mk_option, mk_option, mk_prod, mk_arrow, mk_nat]
  simp only [lift_aleph0, aleph0_power_aleph0, lift_continuum, aleph0_mul_continuum,
    add_one_eq aleph0_le_continuum]

/-- The ground set is the power set of the naturals with one extra point. -/
theorem InjectiveMAD.cardinality_compactification : #InjectiveMAD.Compactification = 𝔠 := by
  let e : InjectiveMAD.Space ≃ Set ℕ :=
    ⟨InjectiveMAD.Space.bits, InjectiveMAD.Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  change #(Option InjectiveMAD.Space) = 𝔠
  rw [mk_option, mk_congr e, mk_set, mk_nat, two_power_aleph0, add_one_eq aleph0_le_continuum]

open Set

/-- The ordinal layer still has cardinality aleph one after adjoining two points. -/
theorem RankExtension.cardinality : #RankExtension = aleph 1 := by
  let e : RankExtension ≃ OmegaOne ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .pt a => .inl a
        | .apex b => .inr b
      invFun := Sum.elim RankExtension.pt RankExtension.apex
      left_inv := by intro x; cases x <;> rfl
      right_inv := by intro x; cases x <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_bool,
    Cardinal.add_eq_left (aleph0_le_aleph _)
      ((show (2 : Cardinal) ≤ ℵ₀ by simp).trans (aleph0_le_aleph _))]

/-- The ordinal layer already has infinite rank. -/
theorem RankExtension.not_finiteRank : ¬FiniteCantorBendixsonRankSpace RankExtension :=
  fun _ ↦ OmegaOne.not_finiteRank
    (PointExtension.rank_reflect RankExtension.openEmbedding_pt.isEmbedding)

/-- The open ordinal layer contains uncountably many disjoint open sets. -/
theorem RankExtension.not_ccc :
    ¬∀ S : Set (Set RankExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding RankExtension.openEmbedding_pt
    OmegaOne.not_countableChainCondition

private theorem rank_of_finite_exceptions {X : Type} [TopologicalSpace X] [T1Space X]
    (s : Set X) (hs : s.Finite) (ho : ∀ x ∉ s, IsOpen ({x} : Set X)) :
    FiniteCantorBendixsonRankSpace X := by
  have hsub : cbDerivedSet (univ : Set X) ⊆ s := by
    intro x hx
    by_contra h
    exact (closure_minimal (sdiff_subset_compl univ {x}) (ho x h).isClosed_compl hx.2)
      (mem_singleton x)
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have he := ((hs.subset hsub).sdiff (t := {x})).isClosed
  have h := (he.closure_eq ▸ (show x ∈ closure (cbDerivedSet univ \ {x}) from hx.2))
  exact h.2 (mem_singleton _)

/-- Only two points of the cross fan can survive the first derivative. -/
theorem CrossFan.finiteRank : FiniteCantorBendixsonRankSpace CrossFan := by
  apply rank_of_finite_exceptions {CrossFan.p, CrossFan.q} (by simp)
  intro x h
  cases x <;> simp_all [CrossFan.open_pt]

/-- Only two points of the row fan can survive the first derivative. -/
theorem MultiFan.finiteRank : FiniteCantorBendixsonRankSpace MultiFan := by
  apply rank_of_finite_exceptions {MultiFan.p, MultiFan.q} (by simp)
  intro x h
  cases x <;> simp_all [MultiFan.open_pt]

/-- One row already has uncountably many open singletons. -/
theorem CrossFan.not_ccc :
    ¬∀ S : Set (Set CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective fun j ↦ ({CrossFan.pt 0 j} : Set CrossFan) :=
    fun _ _ e ↦ (CrossFan.pt.inj (singleton_injective e)).2
  have hn : ¬(univ : Set (ℕ → ℕ)).Countable := by
    intro hc
    obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨0, trivial⟩
    let g (n : ℕ) := f n n + 1
    obtain ⟨i, hi⟩ := hf ▸ (mem_univ g : g ∈ (univ : Set (ℕ → ℕ)))
    exact Nat.ne_of_lt (Nat.lt_succ_self (f i i)) (congrFun hi i)
  refine hn
    (countable_of_injective_of_countable_image hi.injOn ?_)
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨j, rfl⟩
    exact ⟨CrossFan.open_pt 0 j, singleton_nonempty _⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
  exact disjoint_singleton.2 fun h ↦ hab (congrArg _ h)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IntervalFan
section _Consolidated_004

/-!
# An interval fan over a totally path disconnected space

The original topology on the initial points of the intervals need not be discrete.
A continuous map into the fan from a locally path connected source locally stays
in one interval wherever it misses the apex. We use this to prove weak
contractibility and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Intervals from every point of the original space to a common apex. -/
inductive IntervalFan (X : Type*) where
  /-- The common endpoint. -/
  | apex
  /-- A point strictly below the apex. -/
  | point (x : X) (t : I) (ht : t ≠ 1)

namespace IntervalFan

variable {X Y : Type*}

instance : Nonempty (IntervalFan X) := ⟨apex⟩

/-- The original space sits at height zero. -/
def vertex (x : X) : IntervalFan X := point x 0 zero_ne_one

instance [Nonempty X] : Nontrivial (IntervalFan X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨apex, vertex x, by simp [vertex]⟩

/-- The point on an interval at the given height. -/
def edge (x : X) (t : I) : IntervalFan X := if h : t = 1 then apex else point x t h

@[simp] theorem edge_one (x : X) : edge x 1 = apex := by simp [edge]
@[simp] theorem edge_zero (x : X) : edge x 0 = vertex x := by simp [edge, vertex]

/-- Distance along an interval, counted from the base. -/
def height : IntervalFan X → I
  | apex => 1
  | point _ t _ => t

@[simp] theorem height_edge (x : X) (t : I) : height (edge x t) = t := by
  by_cases ht : t = 1 <;> simp [edge, ht, height]

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (IntervalFan X) :=
  coinduced vertex inferInstance ⊔ ⨆ x : X, coinduced (edge x) inferInstance

private theorem open_iff {U : Set (IntervalFan X)} :
    IsOpen U ↔ IsOpen (vertex ⁻¹' U) ∧ ∀ x : X, IsOpen (edge x ⁻¹' U) := by
  refine (isOpen_sup (t₁ := coinduced vertex inferInstance)
    (t₂ := ⨆ x : X, coinduced (edge x) inferInstance)).trans ?_
  exact and_congr isOpen_coinduced (isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_coinduced))

private theorem closed_iff {U : Set (IntervalFan X)} :
    IsClosed U ↔ IsClosed (vertex ⁻¹' U) ∧ ∀ x : X, IsClosed (edge x ⁻¹' U) := by
  simp only [← isOpen_compl_iff, open_iff, preimage_compl]

private theorem continuous_iff {f : IntervalFan X → Y} :
    Continuous f ↔ Continuous (f ∘ vertex) ∧ ∀ x, Continuous (f ∘ edge x) := by
  refine (continuous_sup_dom (t₁ := coinduced vertex inferInstance)
    (t₂ := ⨆ x : X, coinduced (edge x) inferInstance)).trans ?_
  exact and_congr continuous_coinduced_dom
    (continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom))

/-- Continuity of the inclusion of the original space. -/
theorem continuous_vertex : Continuous (vertex (X := X)) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

/-- Each interval maps continuously into the fan. -/
theorem continuous_edge (x : X) : Continuous (edge x) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2 x

/-- Height is continuous throughout the fan. -/
theorem continuous_height : Continuous (height (X := X)) := by
  refine continuous_iff.mpr ⟨continuous_const, fun x ↦ ?_⟩
  simpa only [Function.comp_def, height_edge] using (continuous_id' (X := I))

/-- Send every interval to the interval with the new label. -/
def relabel (e : X ≃ₜ Y) : IntervalFan X → IntervalFan Y
  | apex => apex
  | point x t h => point (e x) t h

/-- Relabelling by a homeomorphism is continuous. -/
theorem continuous_relabel (e : X ≃ₜ Y) : Continuous (relabel e) := by
  refine continuous_iff.mpr ⟨continuous_vertex.comp e.continuous, fun x ↦ ?_⟩
  convert continuous_edge (e x) using 1
  ext t
  by_cases h : t = 1 <;> simp [relabel, edge, h]

/-- Relabel intervals by a homeomorphism of the bases. -/
def congr (e : X ≃ₜ Y) : IntervalFan X ≃ₜ IntervalFan Y where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv p := by cases p <;> simp [relabel]
  right_inv p := by cases p <;> simp [relabel]
  continuous_toFun := continuous_relabel e
  continuous_invFun := continuous_relabel e.symm

omit [TopologicalSpace X] in
private theorem vertex_injective : Injective (vertex (X := X)) := by
  intro x y h
  simpa [vertex] using h

/-- The base embeds as a closed subspace. -/
theorem closedEmbedding : IsClosedEmbedding (vertex (X := X)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_vertex vertex_injective ?_
  intro s hs
  refine closed_iff.mpr ⟨by rwa [preimage_image_eq _ vertex_injective], fun x ↦ ?_⟩
  apply Set.Finite.isClosed
  apply (finite_singleton (0 : I)).subset
  intro t ht
  obtain ⟨y, -, hy⟩ := ht
  exact (height_edge x t).symm.trans (congrArg height hy).symm

/-- Countable metacompactness descends to the base. -/
theorem base_countablyMetacompact [CountablyMetacompactSpace (IntervalFan X)] :
    CountablyMetacompactSpace X :=
  closedEmbedding.countablyMetacompactSpace

/-- Any two points are joined via the apex. -/
theorem pathConnected : PathConnectedSpace (IntervalFan X) := by
  have hj (z : IntervalFan X) : Joined z apex := by
    cases z with
    | apex => exact .refl _
    | point x t ht =>
      let p : Path (point x t ht) apex := {
        toFun s := edge x (max s t)
        continuous_toFun := (continuous_edge x).comp (continuous_id.max continuous_const)
        source' := by
          rw [max_eq_right (show 0 ≤ t from unitInterval.nonneg t)]
          simp [edge, ht]
        target' := by
          rw [max_eq_left (show t ≤ 1 from unitInterval.le_one t), edge_one] }
      exact ⟨p⟩
  exact ⟨inferInstance, fun x y ↦ (hj x).trans (hj y).symm⟩

private theorem closed_apex : IsClosed ({apex} : Set (IntervalFan X)) := by
  have he : ({apex} : Set (IntervalFan X)) = height ⁻¹' {1} := by
    ext p
    cases p with
    | apex => simp [height]
    | point x t h => simp [height, h]
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- Closed points are preserved by passage to the fan. -/
theorem t1 [T1Space X] : T1Space (IntervalFan X) := by
  constructor
  intro p
  cases p with
  | apex => exact closed_apex
  | point y t h =>
    refine closed_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · apply Set.Finite.isClosed
      apply (finite_singleton y).subset
      intro x hx
      exact (point.inj (show point x 0 zero_ne_one = point y t h from hx)).1
    · apply Set.Finite.isClosed
      apply (finite_singleton t).subset
      intro s hs
      exact (height_edge x s).symm.trans
        (congrArg height (show edge x s = point y t h from hs))


private theorem prescribed {a b : Set I} (ha : IsClosed a) (hb : IsClosed b)
    (hd : Disjoint a b) {P Q : Prop} (hp : 0 ∈ a → P) (hq : 0 ∈ b → Q) (hpq : P → Q → False) :
    ∃ u v : Set I, IsOpen u ∧ IsOpen v ∧ a ⊆ u ∧ b ⊆ v ∧ Disjoint u v ∧
      (0 ∈ u ↔ P) ∧ (0 ∈ v ↔ Q) ∧ (1 ∈ u ↔ 1 ∈ a) ∧ (1 ∈ v ↔ 1 ∈ b) := by
  let c (p : Prop) := {t : I | t = 0 ∧ p}
  have hc (p) : IsClosed (c p) :=
    ((finite_singleton (0 : I)).subset (show c p ⊆ {0} from fun _ h ↦ h.1)).isClosed
  have h : Disjoint (a ∪ c P) (b ∪ c Q) := by
    apply disjoint_left.mpr
    rintro t (hat | ⟨rfl, hpt⟩) (hbt | ⟨ht, hqt⟩)
    · exact disjoint_left.mp hd hat hbt
    · exact hpq (hp (ht ▸ hat)) hqt
    · exact hpq hpt (hq hbt)
    · exact hpq hpt hqt
  obtain ⟨u, v, hu, hv, au, bv, duv⟩ := normal_separation (ha.union (hc P)) (hb.union (hc Q)) h
  have adjust {s w : Set I} {p : Prop} (hw : IsOpen w) (hs : s ∪ c p ⊆ w) (hsp : 0 ∈ s → p) :
      ∃ r ⊆ w, IsOpen r ∧ s ⊆ r ∧ (0 ∈ r ↔ p) ∧ (1 ∈ r ↔ 1 ∈ s) := by
    let D : Set I := {0, 1} \ (s ∪ c p)
    have hf : D.Finite := ((finite_singleton (1 : I)).insert 0).subset sdiff_subset
    refine ⟨w \ D, sdiff_subset, hw.sdiff hf.isClosed, ?_, ?_, ?_⟩
    · exact fun _ ht ↦ ⟨hs (.inl ht), fun he ↦ he.2 (.inl ht)⟩
    · have he : 0 ∈ s ∪ c p ↔ p :=
        ⟨fun h ↦ h.elim hsp And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
      simp [D, he, and_iff_right_of_imp (fun h ↦ hs (he.mpr h))]
    · have he : 1 ∈ s ∪ c p ↔ 1 ∈ s := by simp [c]
      simp [D, he, and_iff_right_of_imp (fun h ↦ hs (he.mpr h))]
  obtain ⟨r, hr, hro, har, hrp, hr1⟩ := adjust hu au hp
  obtain ⟨s, hs, hso, hbs, hsq, hs1⟩ := adjust hv bv hq
  exact ⟨r, s, hro, hso, har, hbs, duv.mono hr hs, hrp, hsq, hr1, hs1⟩

private def assemble (P : Prop) (u : X → Set I) : Set (IntervalFan X) :=
  {z | match z with
    | apex => P
    | point x t _ => t ∈ u x}

private theorem assemble_open {P : Prop} {u : X → Set I} {U : Set X} (hu : IsOpen U)
    (ho : ∀ x, IsOpen (u x)) (h₀ : ∀ x, 0 ∈ u x ↔ x ∈ U) (h₁ : ∀ x, 1 ∈ u x ↔ P) :
    IsOpen (assemble P u) := by
  refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
  · rwa [show vertex ⁻¹' assemble P u = U from Set.ext h₀]
  · suffices edge x ⁻¹' assemble P u = u x by rw [this]; exact ho x
    ext t
    by_cases ht : t = 1
    · subst t
      rw [mem_preimage, edge_one]
      exact (h₁ x).symm
    simp [edge, ht, assemble]

omit [TopologicalSpace X] in
private theorem assemble_sub {A : Set (IntervalFan X)} {u : X → Set I}
    (h : ∀ x, edge x ⁻¹' A ⊆ u x) : A ⊆ assemble (apex ∈ A) u := by
  rintro (_ | ⟨x, t, ht⟩) hz
  · exact hz
  exact h x (a := t) (by simpa [edge, ht] using hz)

/-- A normal base gives a normal interval fan. -/
theorem normal [NormalSpace X] : NormalSpace (IntervalFan X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, V, hu, hv, au, bv, duv⟩ := normal_separation (ha.preimage continuous_vertex)
    (hb.preimage continuous_vertex) (hd.preimage vertex)
  choose u v ou ov su sv duv' u₀ v₀ u₁ v₁ using fun x ↦ prescribed
    (ha.preimage (continuous_edge x)) (hb.preimage (continuous_edge x)) (hd.preimage (edge x))
    (show 0 ∈ edge x ⁻¹' A → x ∈ U from fun h ↦ au (by simpa using h))
    (show 0 ∈ edge x ⁻¹' B → x ∈ V from fun h ↦ bv (by simpa using h))
    (fun hx hy ↦ disjoint_left.mp duv hx hy)
  refine ⟨assemble (apex ∈ A) u, assemble (apex ∈ B) v,
    assemble_open hu ou u₀ (by simpa using u₁),
    assemble_open hv ov v₀ (by simpa using v₁), assemble_sub su, assemble_sub sv, ?_⟩
  apply disjoint_left.mpr
  rintro (_ | ⟨x, t, ht⟩) ha' hb'
  · exact disjoint_left.mp hd ha' hb'
  exact disjoint_left.mp (duv' x) (show t ∈ u x from ha') hb'


private def label (x : X) : IntervalFan X → X
  | apex => x
  | point y _ _ => y

private theorem label_cont (x : X) : ContinuousOn (label x) ({apex}ᶜ) := by
  rw [continuousOn_open_iff closed_apex.isOpen_compl]
  intro U hu
  refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
  · convert hu using 1
    ext y
    simp [vertex, label]
  · by_cases h : y ∈ U
    · convert (isClosed_singleton (x := (1 : I))).isOpen_compl using 1
      ext t
      by_cases ht : t = 1 <;> simp [edge, ht, label, h]
    convert (isOpen_empty (X := I)) using 1
    ext t
    by_cases ht : t = 1 <;> simp [edge, ht, label, h]

variable [TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace Y]

/-- Maps from locally path connected sources stay locally on one interval off the apex. -/
theorem local_edge {f : Y → IntervalFan X} (hf : Continuous f) {z : Y} {x : X}
    {t : I} {ht : t ≠ 1} (he : f z = point x t ht) :
    ∀ᶠ w in 𝓝 z, f w = edge x (height (f w)) := by
  let W := f ⁻¹' ({apex}ᶜ)
  have ho : IsOpen W := closed_apex.isOpen_compl.preimage hf
  have hz : z ∈ W := by simp [W, he]
  filter_upwards [(ho.pathComponentIn z).mem_nhds (mem_pathComponentIn_self hz)] with w hw
  have hj : JoinedIn W z w := hw
  have hl : ContinuousOn (label x ∘ f) W :=
    (label_cont x).comp hf.continuousOn (fun _ h ↦ h)
  have h := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map hl).joined
  simp only [comp_apply, he, label] at h
  cases e : f w with
  | apex => simp [height]
  | point y s hs =>
    rw [e] at h
    have : x = y := h
    subst y
    simp [height, edge, hs]

/-- Project to one interval by sending the rest of the fan to its terminal point. -/
def project (x : X) : IntervalFan X → I := by
  classical
  exact fun p ↦ match p with
    | apex => 1
    | point y t _ => if y = x then t else 1

omit [TopologicalSpace X] [TotallyPathDisconnectedSpace X] in
private theorem project_edge (x y : X) (t : I) [Decidable (y = x)] :
    project x (edge y t) = if y = x then t else 1 := by
  by_cases h : y = x <;> by_cases ht : t = 1 <;> simp [project, edge, h, ht]

/-- Projecting to an interval preserves continuity for locally path connected domains. -/
theorem project_cont (x : X) {f : Y → IntervalFan X} (hf : Continuous f) :
    Continuous (project x ∘ f) := by
  classical
  rw [continuous_iff_continuousAt]
  intro z
  cases e : f z with
  | apex =>
    have h : Tendsto (height ∘ f) (𝓝 z) (𝓝 1) := by
      simpa [e, height] using ((continuous_height.comp hf).tendsto z)
    have hu : Tendsto (project x ∘ f) (𝓝 z) (𝓝 1) := by
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le h tendsto_const_nhds ?_
        (fun w ↦ unitInterval.le_one _)
      intro w
      simp only [comp_apply]
      cases f w with
      | apex => exact le_rfl
      | point y t ht =>
        by_cases he : y = x
        · simp [project, height, he]
        simp only [project, height, ite_eq_right he]
        exact unitInterval.le_one t
    simpa [ContinuousAt, e, project] using hu
  | point y t ht =>
    have hp : Continuous (fun s : I ↦ project x (edge y s)) := by
      by_cases he : y = x
      · simpa [project_edge, he] using (continuous_id' (X := I))
      simp [project_edge, he, continuous_const]
    refine (hp.comp (continuous_height.comp hf)).continuousAt.congr_of_eventuallyEq ?_
    filter_upwards [local_edge hf e] with w hw
    exact congrArg (project x) hw

/-- A self-map moving the apex must have a fixed point on the interval containing its image. -/
theorem fixedPointProperty : FixedPointProperty (IntervalFan X) := by
  classical
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : LocallyPathConnectedSpace I := CWComplexes.cw_locallyPathConnected
  constructor
  intro f hf
  cases he : f apex with
  | apex => exact ⟨apex, he⟩
  | point x t ht =>
    obtain ⟨s, hs⟩ := PolishSpaces.unitInterval_fixedPointProperty.out _
      (project_cont x (hf.comp (continuous_edge x)))
    change project x (f (edge x s)) = s at hs
    have hne : s ≠ 1 := by
      intro h
      subst s
      simp [he, project, ht] at hs
    refine ⟨edge x s, ?_⟩
    cases h : f (edge x s) with
    | apex => simp [h, project, Ne.symm hne] at hs
    | point y r hr =>
      by_cases hy : y = x
      · subst y
        simp [h, project] at hs
        subst r
        simp [edge, hne]
      simp [h, project, hy, Ne.symm hne] at hs


private def slide (s : I) : IntervalFan X → IntervalFan X
  | apex => apex
  | point x t _ => edge x (max s t)

omit [TopologicalSpace X] [TotallyPathDisconnectedSpace X] in
private theorem slide_edge (s : I) (x : X) (t : I) :
    slide s (edge x t) = edge x (max s t) := by
  by_cases h : t = 1
  · subst t
    rw [max_eq_right (show s ≤ 1 from unitInterval.le_one s), edge_one]
    rfl
  simp only [edge, dite_eq_right h, slide]

omit [TotallyPathDisconnectedSpace X] in
private theorem invariant {U : Set (IntervalFan X)} (hu : IsOpen U) (ha : apex ∈ U) :
    ∀ᶠ z in 𝓝 apex, ∀ s, slide s z ∈ U := by
  let V := {z : IntervalFan X | height z ≠ 0 ∧ ∀ s, slide s z ∈ U}
  have ho : IsOpen V := by
    refine open_iff.mpr ⟨?_, fun x ↦ ?_⟩
    · convert (isOpen_empty (X := X)) using 1
      ext y
      simp [V, vertex, height]
    · have hr : Continuous (fun p : I × I ↦ edge x (max p.2 p.1)) :=
        (continuous_edge x).comp (continuous_snd.max continuous_fst)
      convert (isClosed_singleton (x := (0 : I))).isOpen_compl.inter
        (isClosedMap_fst_of_compactSpace _ (hu.isClosed_compl.preimage hr)).isOpen_compl using 1
      ext t
      simp [mem_image, V, slide_edge]
  filter_upwards [ho.mem_nhds (show apex ∈ V from ⟨one_ne_zero, fun _ ↦ ha⟩)] with p hp
  exact hp.2

private theorem slide_cont {f : Y → IntervalFan X} (hf : Continuous f) :
    Continuous (fun p : I × Y ↦ slide p.1 (f p.2)) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨s, z⟩
  cases he : f z with
  | apex =>
    rw [ContinuousAt, tendsto_def]
    intro U hu
    change U ∈ 𝓝 (slide s (f z)) at hu
    rw [he] at hu
    obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp hu
    have ht : Tendsto (f ∘ Prod.snd) (𝓝 (s, z)) (𝓝 apex) := by
      simpa [he] using (hf.comp (continuous_snd (X := I))).tendsto (s, z)
    filter_upwards [ht.eventually (invariant ho ha)] with p hp
    exact hv (hp p.1)
  | point x t ht =>
    have hs := (continuous_edge x).comp
      (continuous_fst.max (continuous_height.comp (hf.comp (continuous_snd (X := I)))))
    refine hs.continuousAt.congr_of_eventuallyEq ?_
    filter_upwards [(continuous_snd.tendsto (s, z)).eventually (local_edge hf he)] with p hp
    exact (congrArg (slide p.1) hp).trans (slide_edge _ _ _)

/-- Maps from locally path connected spaces contract by sliding towards the apex. -/
theorem nullhomotopic (f : C(Y, IntervalFan X)) : f.Nullhomotopic := by
  refine ⟨apex, ⟨⟨⟨_, slide_cont f.continuous⟩, ?_, ?_⟩⟩⟩
  · intro z
    change slide 0 (f z) = f z
    cases f z with
    | apex => rfl
    | point x t h =>
      rw [slide, max_eq_right (show 0 ≤ t from unitInterval.nonneg t)]
      simp [edge, h]
  intro z
  change slide 1 (f z) = apex
  cases f z with
  | apex => rfl
  | point x t h =>
    rw [slide, max_eq_left (show t ≤ 1 from unitInterval.le_one t), edge_one]

private theorem sphere_lpc (n : ℕ) : LocallyPathConnectedSpace (EuclSphere n) := by
  let E := EuclideanSpace ℝ (Fin (n + 1))
  let D := ({(0 : E)}ᶜ : Set E)
  have ho : IsOpen D := isClosed_singleton.isOpen_compl
  have : LocallyPathConnectedSpace D := ho.locallyPathConnectedSpace
  have hn (z : D) : ‖z.val‖ ≠ 0 := norm_ne_zero_iff.mpr z.property
  let f : D → EuclSphere n := fun z ↦ ⟨‖z.val‖⁻¹ • z.val, by
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_inv,
      abs_of_nonneg (norm_nonneg _), inv_mul_cancel₀ (hn z)]⟩
  let g : EuclSphere n → D := fun z ↦ ⟨z.val, ne_zero_of_mem_unit_sphere z⟩
  have hf : Continuous f := ((continuous_subtypeVal.norm.inv₀ hn).smul
    continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have hi : LeftInverse f g := by
    intro z
    apply Subtype.ext
    simp [f, g, mem_sphere_zero_iff_norm.mp z.property]
  have hq : IsQuotientMap f := by
    refine ⟨isCoinducing_iff.mpr ?_, hi.surjective⟩
    intro S
    refine ⟨fun h ↦ ?_, fun h ↦ h.preimage hf⟩
    simpa [preimage_preimage, hi _] using h.preimage hg
  exact hq.locallyPathConnectedSpace

/-- The fan over a totally path disconnected space is weakly contractible. -/
theorem weaklyContractible : LocalHomotopy.WeakContractible (IntervalFan X) := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  have := sphere_lpc n
  exact nullhomotopic f

/-- The marked Balogh fan and a figure-eight have cancelling Euler characteristics. -/
theorem marked_sum : EulerCharacteristicZeroSpace
    (IntervalFan MarkedBalogh.Space ⊕ FigureEight) := by
  have : AcyclicSpace (IntervalFan MarkedBalogh.Space) :=
    LocalHomotopy.acyclic_of_weak weaklyContractible
  have : RationallyAcyclicSpace (IntervalFan MarkedBalogh.Space) :=
    CWComplexes.acyclic_rationallyAcyclic
  exact PointStar.figureEight_sum

end IntervalFan

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LexOmegaOneRatLowerSets
section _Consolidated_005

/-!
# A homogeneous hereditarily separable space that is not hereditarily Lindelöf

Order `ω₁ × ℚ` lexicographically and declare the lower sets open. A homeomorphism of this
Alexandrov space is the same as an order automorphism.

* Every nonempty subset has a countable coinitial part: its points in the first block it meets.
  A coinitial subset of a set is dense in it, so the space is hereditarily separable.
* The open initial segments `Iio a` cover the space, and a countable family of them is bounded
  above since countable sets of countable ordinals are bounded; so the space is not Lindelöf.
* Given two points `x` and `y`, take `z` above both. The initial segment `Iio z` is a countable
  dense linear order without endpoints, hence isomorphic to `ℚ`, whose translations act
  transitively. An automorphism of `Iio z` moving `x` to `y`, extended by the identity on
  `Ici z`, is an automorphism of the whole order. So the space is homogeneous.

The homogeneity argument avoids ordinal arithmetic.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.LexOmegaOneRatLowerSets

/-- The countable ordinals times the rationals, ordered lexicographically. -/
def Space : Type := OmegaOne ×ₗ ℚ

instance : LinearOrder Space := inferInstanceAs (LinearOrder (OmegaOne ×ₗ ℚ))

instance : DenselyOrdered Space := inferInstanceAs (DenselyOrdered (OmegaOne ×ₗ ℚ))

instance : NoMaxOrder Space := inferInstanceAs (NoMaxOrder (OmegaOne ×ₗ ℚ))

instance : NoMinOrder Space := inferInstanceAs (NoMinOrder (OmegaOne ×ₗ ℚ))

/-- The lower sets are the open sets. -/
instance : TopologicalSpace Space := Topology.lowerSet Space

instance : Topology.IsLowerSet Space := ⟨rfl⟩

/-- The point with block `a` and rational coordinate `r`. -/
def pt (a : OmegaOne) (r : ℚ) : Space := toLex (a, r)

/-- The block of a point. -/
def block (w : Space) : OmegaOne := (ofLex (w : OmegaOne ×ₗ ℚ)).1

/-- The rational coordinate of a point. -/
def coord (w : Space) : ℚ := (ofLex (w : OmegaOne ×ₗ ℚ)).2

theorem pt_block_coord (w : Space) : pt (block w) (coord w) = w := rfl

theorem block_pt (a : OmegaOne) (r : ℚ) : block (pt a r) = a := rfl

theorem lt_iff {v w : Space} :
    v < w ↔ block v < block w ∨ block v = block w ∧ coord v < coord w :=
  Prod.Lex.lt_iff

theorem block_le_of_lt {v w : Space} (h : v < w) : block v ≤ block w := by
  rcases lt_iff.mp h with h | h
  · exact h.le
  · exact h.1.le

theorem lt_of_block_lt {v w : Space} (h : block v < block w) : v < w := lt_iff.mpr (Or.inl h)

theorem countable_Iio (z : Space) : (Iio z).Countable := by
  have : Countable (Iic (block z)) := (OmegaOne.countable_Iic (block z)).to_subtype
  refine (countable_range fun p : Iic (block z) × ℚ ↦ pt p.1.val p.2).mono fun w hw ↦ ?_
  exact ⟨(⟨block w, block_le_of_lt hw⟩, coord w), rfl⟩

/-- Every subset lies in the closure of a countable subset of it. -/
theorem exists_countable_coinitial (S : Set Space) :
    ∃ D ⊆ S, D.Countable ∧ ∀ s ∈ S, ∃ d ∈ D, d ≤ s := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, empty_subset _, countable_empty, fun s hs ↦ hs.elim⟩
  have hne' : (block '' S).Nonempty := hne.image _
  set a := WellFoundedLT.min (block '' S) hne'
  obtain ⟨c, hcS, hca⟩ : a ∈ block '' S := WellFounded.min_mem _ _ _
  refine ⟨S ∩ block ⁻¹' {a}, inter_subset_left, ?_, fun s hs ↦ ?_⟩
  · refine Set.Countable.mono (fun w hw ↦ ?_) (countable_range fun r : ℚ ↦ pt a r)
    refine ⟨coord w, ?_⟩
    rw [← (hw.2 : block w = a)]
    rfl
  · have hle : a ≤ block s := WellFoundedLT.min_le (mem_image_of_mem _ hs)
    rcases hle.eq_or_lt with h | h
    · exact ⟨s, ⟨hs, h.symm⟩, le_rfl⟩
    · exact ⟨c, ⟨hcS, hca⟩, (lt_of_block_lt (hca ▸ h)).le⟩

instance : HereditarilySeparableSpace Space :=
  hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ by
    obtain ⟨D, hDS, hD, hcof⟩ := exists_countable_coinitial S
    refine ⟨D, hDS, hD, fun s hs ↦ mem_closure_iff.mpr fun U hU hsU ↦ ?_⟩
    obtain ⟨d, hd, hds⟩ := hcof s hs
    exact ⟨d, (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hU) hds hsU, hd⟩

theorem exists_gt_of_countable {C : Set Space} (hC : C.Countable) : ∃ x, ∀ c ∈ C, c < x := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image block)
  obtain ⟨b', hb'⟩ := exists_gt b
  exact ⟨pt b' 0, fun c hc ↦ lt_of_block_lt ((hb (mem_image_of_mem _ hc)).trans_lt hb')⟩

theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace Space := by
  intro _
  obtain ⟨t, ht, heq⟩ := eq_open_union_countable (fun a : Space ↦ Iio a)
    fun _ ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr fun _ _ hba ha ↦ lt_of_le_of_lt hba ha
  obtain ⟨x, hx⟩ := exists_gt_of_countable ht
  obtain ⟨y, hy⟩ := exists_gt x
  have hmem : x ∈ ⋃ a ∈ t, Iio a := heq ▸ mem_iUnion.mpr ⟨y, hy⟩
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hmem
  exact lt_asymm (hx a ha) hxa

/-- An order automorphism of the space is a homeomorphism. -/
def toHomeomorph (e : Space ≃o Space) : Space ≃ₜ Space where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsLowerSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsLowerSet.monotone_iff_continuous.mp e.symm.monotone

instance (z : Space) : Countable (Iio z) := (countable_Iio z).to_subtype

instance (z : Space) : Nonempty (Iio z) := by
  obtain ⟨w, hw⟩ := exists_lt z
  exact ⟨⟨w, hw⟩⟩

instance (z : Space) : NoMaxOrder (Iio z) where
  exists_gt w := by
    obtain ⟨v, hwv, hvz⟩ := exists_between (show w.val < z from w.property)
    exact ⟨⟨v, hvz⟩, hwv⟩

instance (z : Space) : DenselyOrdered (Iio z) where
  dense v w h := by
    obtain ⟨u, hvu, huw⟩ := exists_between (show v.val < w.val from h)
    exact ⟨⟨u, huw.trans w.property⟩, hvu, huw⟩

/-- Below any point the order is that of the rationals, so its automorphisms act
transitively. -/
theorem exists_orderIso_Iio (z : Space) (x y : Iio z) : ∃ φ : Iio z ≃o Iio z, φ x = y := by
  obtain ⟨e⟩ : Nonempty (Iio z ≃o ℚ) := Order.iso_of_countable_dense (Iio z) ℚ
  refine ⟨(e.trans (OrderIso.addRight (e y - e x))).trans e.symm, ?_⟩
  simp

instance : TopologyByExample.HomogeneousSpace Space where
  out x y := by
    obtain ⟨z, hz⟩ := exists_gt_of_countable (C := {x, y}) (by simp)
    have hx : x < z := hz x (by simp)
    have hy : y < z := hz y (by simp)
    obtain ⟨φ, hφ⟩ := exists_orderIso_Iio z ⟨x, hx⟩ ⟨y, hy⟩
    let e : Space ≃o Space := ((OrderIso.sumLexIioIci z).symm.trans
      (OrderIso.sumLexCongr φ (OrderIso.refl _))).trans (OrderIso.sumLexIioIci z)
    refine ⟨toHomeomorph e, ?_⟩
    change e x = y
    simp only [e, OrderIso.trans_apply, OrderIso.sumLexIioIci_symm_apply_of_lt hx]
    simp [OrderIso.sumLexCongr, hφ, OrderIso.sumLexIioIci_apply_inl]

end TopologyByExample.LexOmegaOneRatLowerSets

end

end _Consolidated_005
