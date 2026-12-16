/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Irreducible
public import TopologyByExample.Spaces.LargeBlockTrees
import all TopologyByExample.Spaces.LargeBlockTrees

/-!
# Uniquely homogeneous trees from rigid hyperconnected spaces

A coordinate test recognises the stars as the maximal hyperconnected subspaces
of a tree. Rigidity on each star then forces every homeomorphism to be a left
translation. To build suitable stars we adjoin a product with the real line
to a rigid hyperconnected core by prescribing limits of disjoint sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RigidStarTree

open FreeGroup
open LargeBlockTrees (coord star)

variable {A B : Type}

/-- The tree of copies of a block B. The label of the centre is e none. -/
def Tree (_e : Option A ≃ B) := FreeGroup A

/-- Identify the vertices with words in the free group. -/
def vertex (e : Option A ≃ B) : FreeGroup A ≃ Tree e := Equiv.refl _

/-- Read a block along an outgoing star of the tree. -/
def arm (e : Option A ≃ B) (g : FreeGroup A) : B → Tree e := vertex e ∘ star g ∘ e.symm

/-- Projection to one block by the first step from its centre. -/
def project (e : Option A ≃ B) (g : FreeGroup A) : Tree e → B := e ∘ coord g ∘ (vertex e).symm

variable {e : Option A ≃ B}

/-- Each coordinate projection retracts onto the corresponding star. -/
theorem retract (e : Option A ≃ B) (g : FreeGroup A) :
    Function.LeftInverse (project e g) (arm e g) := by
  intro b
  simp [project, arm, LargeBlockTrees.own]

private theorem away {j g : FreeGroup A} (h : j ≠ g) (b : B) :
    project e j (arm e g b) = e (coord j g) := by
  simp [project, arm, LargeBlockTrees.away h]

private theorem separate {z w : Tree e} (h : ∀ g, project e g z = project e g w) : z = w :=
  (vertex e).symm.injective (LargeBlockTrees.distinguish fun g ↦ e.injective (h g))

instance (e : Option A ≃ B) [Nontrivial B] : Nontrivial (Tree e) :=
  (retract e 1).injective.nontrivial

variable [TopologicalSpace B]

instance (e : Option A ≃ B) : TopologicalSpace (Tree e) where
  IsOpen U := ∀ g, IsOpen (arm e g ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun g ↦ (hu g).inter (hv g)
  isOpen_sUnion S hs := by
    intro g
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu g

private theorem op {U : Set (Tree e)} : IsOpen U ↔ ∀ g, IsOpen (arm e g ⁻¹' U) := Iff.rfl

/-- Inclusion of a star is continuous. -/
theorem arm_cont (e : Option A ≃ B) (g : FreeGroup A) : Continuous (arm e g) :=
  continuous_def.mpr fun _ hu ↦ op.mp hu g

/-- Each projection is continuous. -/
theorem project_cont (e : Option A ≃ B) (j : FreeGroup A) : Continuous (project e j) := by
  refine continuous_def.mpr fun U hu ↦ op.mpr fun g ↦ ?_
  rw [← preimage_comp]
  by_cases h : j = g
  · rw [h, (retract e g).id]
    exact hu
  rw [show project e j ∘ arm e g = fun _ ↦ e (coord j g) from funext (away h)]
  exact hu.preimage continuous_const

instance (e : Option A ≃ B) [T1Space B] : T1Space (Tree e) := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  refine op.mpr fun g ↦ ?_
  rw [preimage_compl]
  exact ((finite_singleton z).preimage (retract e g).injective.injOn).isClosed.isOpen_compl

section

variable [Nontrivial B] [T1Space B] [PreirreducibleSpace B]

private theorem single (f : B → Tree e) (hf : Continuous f) (hi : Function.Injective f) :
    ∃ j, ∀ b, arm e j (project e j (f b)) = f b := by
  obtain ⟨u, v, huv⟩ := exists_pair_ne B
  obtain ⟨j, hj⟩ := not_forall.mp (mt separate (hi.ne huv))
  refine ⟨j, fun b ↦ separate fun k ↦ ?_⟩
  by_cases h : k = j
  · rw [h, retract]
  rw [away h]
  by_contra hn
  have hm : ∃ a, project e j (f a) ≠ e (coord j k) := by
    by_contra! he
    exact hj ((he u).trans (he v).symm)
  obtain ⟨a, ha⟩ := hm
  obtain ⟨w, hw, hw'⟩ := nonempty_preirreducible_inter
    ((isClosed_singleton (x := e (coord j k))).isOpen_compl.preimage
      ((project_cont e j).comp hf))
    ((isClosed_singleton (x := e (coord k j))).isOpen_compl.preimage
      ((project_cont e k).comp hf)) ⟨a, ha⟩ ⟨b, Ne.symm hn⟩
  exact (LargeBlockTrees.pair (Ne.symm h) ((vertex e).symm (f w))).elim
    (fun he ↦ hw (congrArg e he)) (fun he ↦ hw' (congrArg e he))

variable [RigidSpace B]

private theorem along (f : Tree e ≃ₜ Tree e) (g : FreeGroup A) :
    ∃ j, ∀ b, f (arm e g b) = arm e j b := by
  obtain ⟨j, hj⟩ := single (f ∘ arm e g) (f.continuous.comp (arm_cont _ _))
    (f.injective.comp (retract _ _).injective)
  obtain ⟨k, hk⟩ := single (f.symm ∘ arm e j) (f.symm.continuous.comp (arm_cont _ _))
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
theorem translations (f : Tree e ≃ₜ Tree e) (x y : FreeGroup A) :
    f (vertex e y) = vertex e ((vertex e).symm (f (vertex e x)) * x⁻¹ * y) := by
  let H (g : FreeGroup A) := (vertex e).symm (f (vertex e g))
  have h (g : FreeGroup A) (n : A) : H (g * of n) = H g * of n := by
    obtain ⟨j, hj⟩ := along f g
    have hh : H g = j := by
      simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e none))
    rw [hh]
    simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e (some n)))
  apply (vertex e).symm.injective
  rw [Equiv.symm_apply_apply]
  apply LargeBlockTrees.propagate (fun g ↦ H g = H x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

omit [Nontrivial B] [T1Space B] [PreirreducibleSpace B] [RigidSpace B] in
private theorem shift_cont (e : Option A ≃ B) (a : FreeGroup A) :
    Continuous (vertex e ∘ (a * ·) ∘ (vertex e).symm) := by
  refine continuous_def.mpr fun W hu ↦ op.mpr fun g ↦ ?_
  have he : (vertex e ∘ (a * ·) ∘ (vertex e).symm) ∘ arm e g = arm e (a*g) := by
    funext b
    simp only [Function.comp_apply, arm, Equiv.symm_apply_apply]
    cases e.symm b <;> simp [LargeBlockTrees.star, mul_assoc]
  rw [← preimage_comp, he]
  exact op.mp hu (a*g)

private def shift (e : Option A ≃ B) (a : FreeGroup A) : Tree e ≃ₜ Tree e where
  toFun := vertex e ∘ (a * ·) ∘ (vertex e).symm
  invFun := vertex e ∘ (a⁻¹ * ·) ∘ (vertex e).symm
  left_inv := by intro x; simp
  right_inv := by intro x; simp
  continuous_toFun := shift_cont _ _
  continuous_invFun := shift_cont _ _

/-- A tree of copies of a rigid hyperconnected T₁ block is uniquely homogeneous. -/
theorem unique (e : Option A ≃ B) : UniquelyHomogeneousSpace (Tree e) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := (vertex e).surjective x
  obtain ⟨k, rfl⟩ := (vertex e).surjective y
  refine ⟨shift e (k * g⁻¹), by simp [shift], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := (vertex e).surjective z
  simpa [he, shift] using translations f g w

end

/-- Core points and a cylinder on the given space. -/
inductive Block (X : Type)
  | core (a : Option ((X × ℝ) × ℕ))
  | tip (y : X × ℝ)

open Block
open LargeBlockTrees (BlockOpen)

variable {X : Type} [TopologicalSpace X] [Nonempty X]

local notation "Y" => X × ℝ
local notation "P" => Option ((X × ℝ) × ℕ)

/-- The sequence in the core assigned to y. -/
def marker (y : X × ℝ) (n : ℕ) : Block X := core (some (y, n))

/-- The cylinder and core keep their topologies and each sequence has
its prescribed limit in the cylinder. -/
structure Open (U : Set (Block X)) : Prop where
  /-- Trace on the core. -/
  inner : BlockOpen (core ⁻¹' U)
  /-- Trace on the added cylinder. -/
  outer : IsOpen (tip ⁻¹' U)
  /-- The convergence condition. -/
  limits : ∀ y, tip y ∈ U → ∀ᶠ n in atTop, marker y n ∈ U

instance : TopologicalSpace (Block X) where
  IsOpen := Open
  isOpen_univ :=
    ⟨⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
        fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩,
      isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.inner.inter hv.inner, hu.outer.inter hv.outer,
    fun y hy ↦ (hu.limits y hy.1).and (hv.limits y hy.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · constructor
      · rintro a ⟨U, hu, ha⟩
        exact ((hs _ hu).inner.inside a ha).mono fun _ h ↦ mem_sUnion_of_mem h hu
      rintro ⟨a, U, hu, ha⟩
      filter_upwards [(hs _ hu).inner.many ⟨a, ha⟩] with b hb
      exact hb.mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).outer
    rintro y ⟨U, hu, hy⟩
    exact ((hs _ hu).limits _ hy).mono fun _ h ↦ mem_sUnion_of_mem h hu

private theorem open_iff {U : Set (Block X)} : IsOpen U ↔ Open U := Iff.rfl

instance : Nontrivial (Block X) :=
  ⟨core none, tip (Classical.arbitrary X, 0), by simp⟩

private theorem core_open (V : Set P) (hv : BlockOpen V) :
    IsOpen (core '' V : Set (Block X)) := by
  refine open_iff.mpr ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective core from fun _ _ h ↦ core.inj h)]
  · rw [show tip ⁻¹' (core '' V) = (∅ : Set Y) by ext; simp]
    exact isOpen_empty
  simp

private theorem tip_cont : Continuous (tip : Y → Block X) :=
  continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).outer

private theorem extra_open {V : Set Y} (hv : IsOpen V) :
    IsOpen (range core ∪ tip '' V : Set (Block X)) := by
  refine open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩
  · simp
  · rw [show tip ⁻¹' (range core ∪ tip '' V) = V by ext; simp]
    exact hv
  exact fun _ _ ↦ Eventually.of_forall fun n ↦ Or.inl (mem_range_self _)

/-- The cylinder has its original subspace topology. -/
theorem tip_embedding : IsEmbedding (tip : Y → Block X) := by
  refine ⟨isInducing_iff_nhds.mpr ?_, fun _ _ h ↦ tip.inj h⟩
  intro y
  refine le_antisymm ((tendsto_iff_comap).mp (tip_cont.tendsto y)) ?_
  intro S hs
  obtain ⟨U, hu, ho, hy⟩ := mem_nhds_iff.mp hs
  exact mem_comap.mpr ⟨_, (extra_open ho).mem_nhds (Or.inr (mem_image_of_mem tip hy)),
    fun a ha ↦ hu (by simpa using ha)⟩

instance [T1Space X] : T1Space (Block X) := by
  constructor
  rintro (a | y)
  · refine isOpen_compl_iff.mp (open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩)
    · rw [preimage_compl, compl_compl]
      exact (countable_singleton _).preimage (fun _ _ h ↦ core.inj h)
    · rw [preimage_compl, show tip ⁻¹' {core a} = (∅ : Set Y) by ext; simp]
      simp
    intro y _
    cases a with
    | none => simp [marker]
    | some p =>
      filter_upwards [eventually_gt_atTop p.2] with n hn
      exact fun h ↦ hn.ne (congrArg Prod.snd (Option.some.inj (core.inj h))).symm
  refine isOpen_compl_iff.mp (open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩)
  · rw [preimage_compl, compl_compl, show core ⁻¹' {tip y} = (∅ : Set P) by ext; simp]
    exact countable_empty
  · rw [preimage_compl, show tip ⁻¹' {tip y} = {y} by ext; simp]
    exact isClosed_singleton.isOpen_compl
  simp [marker]

instance : PreirreducibleSpace (Block X) := by
  have meet {U : Set (Block X)} (ho : IsOpen U) (hn : U.Nonempty) :
      (core ⁻¹' U).Nonempty := by
    obtain ⟨a | y, h⟩ := hn
    · exact ⟨a, h⟩
    obtain ⟨n, hn⟩ := ((open_iff.mp ho).limits y h).exists
    exact ⟨_, hn⟩
  refine PreirreducibleSpace.of_forall_nonempty_inter fun U V hu hv hu' hv' ↦ ?_
  obtain ⟨a, ha⟩ := LargeBlockTrees.meet (open_iff.mp hu).inner (open_iff.mp hv).inner
    (meet hu hu') (meet hv hv')
  exact ⟨core a, ha⟩

/-- A continuous map on a preconnected first-countable domain that meets
the core is constant there and hence everywhere. -/
theorem trapped [T1Space X] {D : Type*} [TopologicalSpace D] [FirstCountableTopology D]
    [PreconnectedSpace D] (f : D → Block X) (hf : Continuous f) {d : D} {a : P}
    (h : f d = core a) (z : D) : f z = core a := by
  let S := f ⁻¹' {core a}
  have hc : IsClosed S := isClosed_singleton.preimage hf
  have ho : IsOpen S := by
    apply isClosed_compl_iff.mp
    apply isClosed_of_closure_subset
    intro y hy hm
    obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hy
    let V := core ⁻¹' range (f ∘ s)
    have hv : V.Countable := (countable_range _).preimage (fun _ _ h ↦ core.inj h)
    have h0 : a ∈ Vᶜ := by
      rintro ⟨n, hn⟩
      exact hs n hn
    have hU := core_open Vᶜ (LargeBlockTrees.cc_open (by simpa using hv))
    have he := (hf.continuousAt.tendsto.comp ht)
    rw [show f y = core a from hm] at he
    obtain ⟨n, b, hb, hn⟩ := (he.eventually (hU.eventually_mem (mem_image_of_mem core h0))).exists
    exact hb ⟨n, hn.symm⟩
  rcases preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace D) S ⟨hc, ho⟩ with
    he | he
  · exact absurd he (ne_empty_iff_nonempty.mpr ⟨d, h⟩)
  exact show z ∈ S by rw [he]; trivial

private theorem core_image [T1Space X] (f : Block X ≃ₜ Block X) (a : P) :
    ∃ b, f (core a) = core b := by
  cases h : f (core a) with
  | core b => exact ⟨b, rfl⟩
  | tip y =>
    let u (t : ℝ) := f.symm (tip (y.1, t))
    have hu : Continuous u :=
      f.symm.continuous.comp (tip_cont.comp (continuous_const.prodMk continuous_id))
    have he : u y.2 = core a := f.symm_apply_eq.mpr h.symm
    have hn := f.symm.injective ((trapped u hu he (y.2 + 1)).trans he.symm)
    exact (one_ne_zero (add_eq_left.mp (congrArg Prod.snd (tip.inj hn)))).elim

private theorem core_fixed [T1Space X] (f : Block X ≃ₜ Block X) (a : P) :
    f (core a) = core a := by
  choose g hg using core_image f
  have hi : Function.Injective g := fun x y h ↦
    core.inj (f.injective (by rw [hg, hg, h]))
  have ho (V) (hv : BlockOpen V) : BlockOpen (g ⁻¹' V) := by
    have he : g ⁻¹' V = core ⁻¹' (f ⁻¹' (core '' V)) := by
      ext x
      simp [hg]
    rw [he]
    exact (open_iff.mp ((core_open V hv).preimage f.continuous)).inner
  rcases LargeBlockTrees.classify_block ho with ⟨t, ht⟩ | he
  · obtain ⟨x, y, hxy⟩ := exists_pair_ne P
    exact (hxy (hi ((ht x).trans (ht y).symm))).elim
  rw [hg, he, id_eq]

private theorem tip_fixed [T1Space X] (f : Block X ≃ₜ Block X) (y : Y) :
    f (tip y) = tip y := by
  cases h : f (tip y) with
  | core a => exact (f.injective (h.trans (core_fixed f a).symm)).symm
  | tip z =>
    by_cases e : z = y
    · rw [e]
    let U : Set (Block X) := (insert (tip y) (range (marker y)))ᶜ
    have ho : IsOpen U := by
      refine open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩
      · unfold U
        rw [preimage_compl, compl_compl]
        exact ((countable_range _).insert _).preimage (fun _ _ h ↦ core.inj h)
      · rw [show tip ⁻¹' U = {y}ᶜ by ext; simp [U, marker]]
        exact isClosed_singleton.isOpen_compl
      intro w hw
      have hn : w ≠ y := fun he ↦ hw (Or.inl (congrArg tip he))
      exact Eventually.of_forall fun n ↦ by simp [U, marker, Ne.symm hn]
    have hz : f (tip y) ∈ U := by simp [h, U, marker, e]
    obtain ⟨n, hn⟩ := ((open_iff.mp (ho.preimage f.continuous)).limits y hz).exists
    change f (core _) ∈ U at hn
    rw [core_fixed] at hn
    exact (hn (Or.inr (mem_range_self n))).elim

instance [T1Space X] : RigidSpace (Block X) := by
  constructor
  intro f
  refine _root_.Homeomorph.ext ?_
  rintro (a | y)
  · exact core_fixed f a
  exact tip_fixed f y


/-- Adding the marked sequences yields a rigid hyperconnected T₁ block. -/
theorem block [T1Space X] : T1Space (Block X) ∧ PreirreducibleSpace (Block X) ∧
    RigidSpace (Block X) ∧ IsEmbedding (tip : X × ℝ → Block X) :=
  ⟨inferInstance, inferInstance, inferInstance, tip_embedding⟩

/-- Use the spare point of the core as the centre of a star. -/
def root (X : Type) : Block X := core none

open scoped Classical in
/-- Label the root by none and every other point by its own generator. -/
abbrev labeling (X : Type) := Equiv.optionSubtypeNe (root X)

/-- The tree built on the enlarged block. -/
abbrev Extension (X : Type) := Tree (labeling X)

/-- Each such extension of a nonempty T₁ space is uniquely homogeneous. -/
theorem homogeneous [T1Space X] : UniquelyHomogeneousSpace (Extension X) := unique _

/-- Inclusion at height zero in the star of the identity. -/
def includeX (X : Type) (x : X) : Extension X :=
  arm (labeling X) 1 (tip (x, 0))

/-- The original space is embedded in its extension. -/
theorem include_embedding : IsEmbedding (includeX X) := by
  let e := labeling X
  have ha : IsEmbedding (arm e 1) :=
    IsEmbedding.of_leftInverse (retract _ _) (project_cont _ _) (arm_cont _ _)
  exact ha.comp (tip_embedding.comp (IsEmbedding.of_leftInverse
    (fun _ ↦ rfl) continuous_fst (continuous_id.prodMk continuous_const)))

/-- Recover the X-coordinate on the cylinder, choosing a default elsewhere. -/
def read : Block X → X
  | core _ => Classical.arbitrary X
  | tip y => y.1

/-- Project to the star of the identity and then read the X-coordinate. -/
def returnX (X : Type) [Nonempty X] : Extension X → X :=
  read ∘ project (labeling X) 1

omit [TopologicalSpace X] in
/-- Reading on the inclusion recovers its argument. -/
theorem return_include (x : X) : returnX X (includeX X x) = x := by
  unfold returnX includeX
  rw [Function.comp_apply, retract]
  rfl

/-- Although the return map need not be continuous, its composite with any
continuous map from a preconnected first-countable source is continuous. -/
theorem return_cont [T1Space X] {D : Type*} [TopologicalSpace D] [FirstCountableTopology D]
    [PreconnectedSpace D] (f : D → Extension X) (hf : Continuous f) :
    Continuous (returnX X ∘ f) := by
  let g := project (labeling X) 1 ∘ f
  have hg : Continuous g := (project_cont _ _).comp hf
  change Continuous (read ∘ g)
  by_cases h : ∃ d a, g d = core a
  · obtain ⟨d, a, h⟩ := h
    rw [show g = fun _ ↦ core a from funext (trapped g hg h)]
    exact continuous_const
  have all (d : D) : ∃ y, g d = tip y := by
    cases e : g d with
    | core a => exact (h ⟨d, a, e⟩).elim
    | tip y => exact ⟨y, rfl⟩
  choose u hu using all
  have hc : Continuous u := tip_embedding.isInducing.continuous_iff.mpr
    (show Continuous (tip ∘ u) by rw [← show g = tip ∘ u from funext hu]; exact hg)
  rw [show g = tip ∘ u from funext hu]
  exact hc.fst

/-- An embedding in a uniquely homogeneous T₁ space with a left inverse
preserving continuity on preconnected first-countable sources. -/
theorem extension [T1Space X] :
    T1Space (Extension X) ∧ UniquelyHomogeneousSpace (Extension X) ∧
      IsEmbedding (includeX X) ∧ Function.LeftInverse (returnX X) (includeX X) ∧
      ∀ {D : Type} [TopologicalSpace D] [FirstCountableTopology D] [PreconnectedSpace D]
        (f : D → Extension X), Continuous f → Continuous (returnX X ∘ f) :=
  ⟨inferInstance, homogeneous, include_embedding, return_include, fun _ ↦ return_cont _⟩

end TopologyByExample.RigidStarTree
