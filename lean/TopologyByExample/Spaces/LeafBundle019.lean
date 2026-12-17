/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Spaces.FewMapsLimits
import all TopologyByExample.Spaces.FewMapsLimits
public import TopologyByExample.Spaces.InjectiveMADCompact
import all TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.SparseTwin050
import all TopologyByExample.Spaces.SparseTwin050
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RigidStarTree
import all TopologyByExample.Theorems.RigidStarTree

/-!
# `TopologyByExample.Spaces.LeafBundle019`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CozeroStarTree
section _Consolidated_001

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
    simp only [ne_eq, preimage_ofPred_eq, away hj, he, true_and, mem_ofPred_eq, mem_compl_iff,
        mem_preimage, mem_singleton_iff]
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
      simpa only [arm, comp_apply, LargeBlockTrees.star,
          Equiv.symm_apply_apply] using congrArg (vertex e).symm (hj (e none))
    rw [hh]
    simpa only [arm, comp_apply, LargeBlockTrees.star,
        Equiv.symm_apply_apply] using congrArg (vertex e).symm (hj (e (some n)))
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
  simpa only [shift, mul_inv_rev, inv_inv, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      comp_apply, Equiv.symm_apply_apply, he] using noCutTranslations hc f g w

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
    simpa only [project, comp_apply, Equiv.symm_apply_apply, hp, h0] using hu
  refine ⟨k, ?_, _, hk⟩
  have h0 : e (coord k j) = e (some v) := by
    rw [← away (e := e) (Ne.symm h) (e (some u)), hj, ← hk, retract]
  simpa only [project, comp_apply, Equiv.symm_apply_apply, hp, h0] using hv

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
    simp only [away h, value]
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
    simp only [hall, ciSup_const, F]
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
  simp only [mem_image, reduceCtorEq, and_false, exists_const, or_self, IsEmpty.forall_iff,
      implies_true]

private theorem tag_range (s) : IsOpen (range (tag s)) := by
  rw [← image_univ]
  exact tag_open (FewMapsLimits.opens_of_all (fun _ ↦ trivial))

private def extend (V : Set (ℝ × ℝ)) : Set Space :=
  {z | ∀ p, z = base p → p ∈ V}

private theorem extension {V : Set (ℝ × ℝ)} (hv : IsOpen V) : IsOpen (extend V) := by
  refine op.mpr ⟨?_, fun s ↦ FewMapsLimits.opens_of_all ?_, fun _ _ ↦ ⟨0, ?_⟩⟩
  · rwa [show base ⁻¹' extend V = V by ext ⟨x,y⟩; simp [extend]]
  · simp only [extend, Prod.forall, preimage_ofPred_eq, reduceCtorEq, IsEmpty.forall_iff,
      implies_true, ofPred_true, mem_univ]
  simp only [extend, Prod.forall, preimage_ofPred_eq, reduceCtorEq, IsEmpty.forall_iff,
      implies_true, ofPred_true, mem_univ]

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
      simp only [mem_preimage, hg, mem_image, tag.injEq, true_and, exists_eq_right]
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
      · subst t; simp only [compl_sup, mem_inter_iff, mem_compl_iff, mem_insert_iff,
          mem_singleton_iff, base.injEq, true_or, not_true_eq_false, mem_range, reduceCtorEq,
          exists_const, not_false_eq_true, and_true, or_true, or_self, F] at ht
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
  have ht : lo s = hi t := by simp only [lo, hi, Rat.cast_sub, Rat.cast_one, sub_add_cancel, t]
  rw [hq]
  rcases h s (Or.inl rfl) with he | he
  · rw [he]
  rcases h t (Or.inr ht) with hf | hf
  · have e := congrArg Prod.snd (he.symm.trans hf)
    simp only [hi, lo, Rat.cast_sub, Rat.cast_one, t] at e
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
    simpa only [lo, Prod.fst_zero, Rat.cast_zero, Prod.snd_zero, mem_preimage, comp_apply,
        mem_singleton_iff] using hm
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
    simp only [test, abscissa, Prod.fst_zero, Rat.cast_zero, abs_zero, zero_le_one, inf_of_le_right]
  rintro g hg h _ ⟨n, rfl⟩
  exact vanish g hg h n

end Stars

end TopologyByExample.PairedPlane

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.DiscreteAlephOmega
section _Consolidated_002

/-!
# An intermediate cardinality under cardinal arithmetic hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Ordinal

namespace TopologyByExample.DiscreteAlephOmega

/-- The discrete space of cardinality aleph omega. -/
abbrev Space := WithDiscreteTopology (aleph.{0} omega0).ord.ToType

/-- Size of the discrete space. -/
theorem size : #Space = aleph omega0 := by
  exact (mk_congr (WithTopology.equiv (aleph.{0} omega0).ord.ToType ⊥)).trans (mk_ord_toType _)

/-- This cardinal is above all finite-index alephs. -/
theorem uncountable : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size, ← aleph_zero, aleph_lt_aleph]
  exact omega0_pos

/-- The cofinality of the continuum power exceeds that of aleph omega. -/
theorem ne_power : aleph.{0} omega0 ≠ 2 ^ 𝔠 := by
  intro h
  have hc := lt_cof_ord_power aleph0_le_continuum (show (1 : Cardinal.{0}) < 2 from one_lt_two)
  rw [← h, ord_aleph, cof_omega isSuccLimit_omega0, cof_omega0] at hc
  exact hc.not_ge aleph0_le_continuum

/-- A weak bound on the size by the power of the continuum is strict. -/
theorem lt_of_le (h : aleph.{0} omega0 ≤ 2 ^ 𝔠) : #Space < 2 ^ 𝔠 :=
  size ▸ h.lt_of_ne ne_power

/-- The opposite comparison rules out a strict bound. -/
theorem not_lt_of_not_le (h : ¬aleph.{0} omega0 ≤ 2 ^ 𝔠) : ¬#Space < 2 ^ 𝔠 := by
  rw [size]
  exact fun h' ↦ h h'.le

/-- Compare the size with the continuum. -/
theorem le (h : aleph.{0} omega0 ≤ 𝔠) : #Space ≤ 𝔠 := size.trans_le h

/-- The negative comparison with the continuum. -/
theorem not_le (h : ¬aleph.{0} omega0 ≤ 𝔠) : ¬#Space ≤ 𝔠 := by
  rwa [size]

end TopologyByExample.DiscreteAlephOmega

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

-- Source: TopologyByExample.Spaces.JoinedLongRays
section _Consolidated_004

/-!
# Two open long rays joined at their long ends

Every point separates this space. At the common endpoint no countable
family of nonempty open sets can refine all neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- The junction and the points on the two branches. -/
inductive JoinedLongRays
  | junction
  | arm (b : Bool) (x : OpenLongRay)

namespace JoinedLongRays

instance : Nonempty JoinedLongRays := ⟨junction⟩

/-- Each arm is open. A neighbourhood of the junction contains a tail of each arm. -/
instance : TopologicalSpace JoinedLongRays where
  IsOpen U := (∀ b, IsOpen (arm b ⁻¹' U)) ∧
    (junction ∈ U → ∃ x, ∀ b y, x < y → arm b y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨OpenLongRay.r 0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun b ↦ (hu.1 b).inter (hv.1 b), fun h ↦ ?_⟩
    obtain ⟨x, hx⟩ := hu.2 h.1
    obtain ⟨y, hy⟩ := hv.2 h.2
    exact ⟨max x y, fun b z hz ↦ ⟨hx b z ((le_max_left _ _).trans_lt hz),
      hy b z ((le_max_right _ _).trans_lt hz)⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 b
    · rintro ⟨U, hu, he⟩
      obtain ⟨x, hx⟩ := (hs _ hu).2 he
      exact ⟨x, fun b y hy ↦ mem_sUnion.mpr ⟨U, hu, hx b y hy⟩⟩

private theorem branch_open (b : Bool) : IsOpen (range (arm b)) := by
  refine ⟨fun c ↦ ?_, by rintro ⟨_, h⟩; cases h⟩
  by_cases he : c = b
  · simp only [he, preimage_range, isOpen_univ]
  · have hn : arm c ⁻¹' range (arm b) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro _ ⟨_, h⟩
      exact he (arm.inj h).1.symm
    rw [hn]
    exact isOpen_empty

private theorem branch_preconnected (b : Bool) :
    IsPreconnected (insert junction (range (arm b))) := by
  have hc : Continuous (arm b) := continuous_def.mpr fun _ h ↦ h.1 b
  refine (isPreconnected_range hc).subset_closure (subset_insert _ _)
    (insert_subset ?_ subset_closure)
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨x, h⟩ := hu.2 hx
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨_, h b y hy, mem_range_self _⟩

private theorem connected : ConnectedSpace JoinedLongRays := by
  refine {isPreconnected_univ := ?_, toNonempty := inferInstance}
  have he : insert junction (range (arm false)) ∪ insert junction (range (arm true)) =
      univ := by
    apply eq_univ_of_forall
    rintro (_ | ⟨b, x⟩)
    · exact Or.inl (mem_insert _ _)
    cases b
    · exact Or.inl (Or.inr (mem_range_self _))
    · exact Or.inr (Or.inr (mem_range_self _))
  rw [← he]
  exact (branch_preconnected false).union junction (mem_insert _ _) (mem_insert _ _)
    (branch_preconnected true)

private theorem cut_junction : ¬ IsPreconnected ({junction}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({junction}ᶜ : Set JoinedLongRays) ⊆ range (arm false) ∪ range (arm true) := by
    rintro (_ | ⟨b, x⟩) hx
    · exact (hx rfl).elim
    cases b
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (mem_range_self _)
  obtain ⟨_, _, ⟨x, rfl⟩, ⟨_, he⟩⟩ :=
    h _ _ (branch_open false) (branch_open true) hsub
      ⟨arm false (OpenLongRay.r 0), by simp, mem_range_self _⟩
      ⟨arm true (OpenLongRay.r 0), by simp, mem_range_self _⟩
  cases he

private def below (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => False
    | arm c y => c = b ∧ y < x}

private def above (b : Bool) (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm c y => c ≠ b ∨ x < y}

private theorem below_open (b : Bool) (x : OpenLongRay) : IsOpen (below b x) := by
  refine ⟨fun c ↦ ?_, fun h ↦ False.elim h⟩
  change IsOpen {y : OpenLongRay | c = b ∧ y < x}
  by_cases he : c = b
  · simp only [he, true_and]
    exact isOpen_Iio (a := x)
  · simp only [he, false_and, ofPred_false, isOpen_empty]

private theorem above_open (b : Bool) (x : OpenLongRay) : IsOpen (above b x) := by
  refine ⟨fun c ↦ ?_, fun _ ↦ ⟨x, fun _ _ hy ↦ Or.inr hy⟩⟩
  change IsOpen {y : OpenLongRay | c ≠ b ∨ x < y}
  by_cases he : c = b
  · simp only [he, ne_eq, not_true_eq_false, false_or]
    exact isOpen_Ioi (a := x)
  · simp only [ne_eq, he, not_false_eq_true, true_or, ofPred_true, isOpen_univ]

private theorem sides_disjoint (b : Bool) (x : OpenLongRay) :
    Disjoint (below b x) (above b x) := by
  rw [Set.disjoint_left]
  intro z hz hz'
  cases z with
  | junction => exact hz
  | arm c y => exact hz'.elim (fun h ↦ h hz.1) (not_lt_of_ge hz.2.le)

/-- Any two points can be separated by cutting strictly between them. -/
theorem hausdorff : T2Space JoinedLongRays := by
  constructor
  intro p q hpq
  cases p with
  | junction =>
    cases q with
    | junction => exact (hpq rfl).elim
    | arm b x =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, above_open b y, below_open b y, trivial, ⟨rfl, hy⟩,
        (sides_disjoint b y).symm⟩
  | arm b x =>
    cases q with
    | junction =>
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨_, _, below_open b y, above_open b y, ⟨rfl, hy⟩, trivial, sides_disjoint b y⟩
    | arm c y =>
      by_cases he : c = b
      · subst c
        have hne : x ≠ y := fun h ↦ hpq (congrArg (arm b) h)
        rcases hne.lt_or_gt with h | h
        · obtain ⟨z, hx, hy⟩ := exists_between h
          exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hx⟩, Or.inr hy, sides_disjoint b z⟩
        · obtain ⟨z, hy, hx⟩ := exists_between h
          exact ⟨_, _, above_open b z, below_open b z, Or.inr hx, ⟨rfl, hy⟩,
            (sides_disjoint b z).symm⟩
      · obtain ⟨z, hz⟩ := exists_gt x
        exact ⟨_, _, below_open b z, above_open b z, ⟨rfl, hz⟩, Or.inl he, sides_disjoint b z⟩

private theorem cut_arm (b : Bool) (x : OpenLongRay) :
    ¬ IsPreconnected ({arm b x}ᶜ : Set JoinedLongRays) := by
  intro h
  have hsub : ({arm b x}ᶜ : Set JoinedLongRays) ⊆ below b x ∪ above b x := by
    rintro (_ | ⟨c, y⟩) hy
    · exact Or.inr trivial
    by_cases he : c = b
    · subst c
      have hn : y ≠ x := fun h ↦ hy (congrArg (arm b) h)
      exact hn.lt_or_gt.imp (fun h ↦ ⟨rfl, h⟩) Or.inr
    · exact Or.inr (Or.inl he)
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt x
  obtain ⟨z, _, hz, hz'⟩ :=
    h _ _ (below_open b x) (above_open b x) hsub
      ⟨arm b (OpenLongRay.r n), by simpa using hn.ne, rfl, hn⟩
      ⟨junction, by simp, trivial⟩
  exact Set.disjoint_left.mp (sides_disjoint b x) hz hz'

/-- Deleting any point separates the joined rays. -/
theorem cutPointSpace : CutPointSpace JoinedLongRays where
  toConnectedSpace := connected
  cut
    | junction => cut_junction
    | arm b x => cut_arm b x

private def tails (x : OpenLongRay) : Set JoinedLongRays :=
  {z | match z with
    | junction => True
    | arm _ y => x < y}

private theorem tails_open (x : OpenLongRay) : IsOpen (tails x) :=
  ⟨fun _ ↦ isOpen_Ioi, fun _ ↦ ⟨x, fun _ _ h ↦ h⟩⟩

/-- Countably many nonempty open sets cannot refine all neighbourhoods of the junction. -/
theorem not_piCharacter : ¬ CountablePiCharacter JoinedLongRays := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out junction
  have : Countable B := hn.to_subtype
  have hex (U : B) : ∃ x b, arm b x ∈ U.val := by
    obtain ⟨hu, z, hz⟩ := hb _ U.property
    cases z with
    | arm b x => exact ⟨x, b, hz⟩
    | junction =>
      obtain ⟨x, hx⟩ := hu.2 hz
      obtain ⟨y, hy⟩ := exists_gt x
      exact ⟨y, false, hx false y hy⟩
  choose x b hx using hex
  obtain ⟨a, ha⟩ := OpenLongRay.bddAbove_of_countable (countable_range x)
  obtain ⟨U, hu, hsub⟩ := hr _ (tails_open a) trivial
  have he : x ⟨U, hu⟩ ≤ a := ha (mem_range_self _)
  exact not_lt_of_ge he (hsub (hx ⟨U, hu⟩))

end JoinedLongRays

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.LowerOrdinal
section _Consolidated_005

/-!
# Lower sets in the successor of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.LowerOrdinal

/-- The initial ordinal of the successor of the continuum. -/
abbrev I := (Order.succ Cardinal.continuum.{0}).ord.ToType

/-- The initial ordinal of the successor of the continuum, with all lower sets open. -/
abbrev Space := Topology.WithUpperSet Iᵒᵈ

/-- There are points because the continuum is nonzero. -/
theorem nonempty : Nonempty Space := UpperSetSupercontinuumOrdinal.nonempty

/-- The lower sets of a well order are themselves well ordered by inclusion. -/
theorem artinian : ArtinianSpace Space := by
  let : LinearOrder Spaceᵒᵈ := inferInstanceAs (LinearOrder I)
  have : WellFoundedLT Spaceᵒᵈ := inferInstanceAs (WellFoundedLT I)
  exact ArtinianSpace.of_lower (X := Spaceᵒᵈ) fun U ↦
    fun {_ _} h hx ↦ ((Topology.IsUpperSet.isOpen_iff_isUpperSet (α := Space)).mp
      U.isOpen) h hx

/-- Each principal initial segment is required in any basis. -/
theorem weight : ¬WeightAtMostContinuum Space := by
  apply not_weightAtMostContinuum_withUpperSet Iᵒᵈ
  change 𝔠 < #I
  rw [mk_ord_toType]
  exact Order.lt_succ _

end TopologyByExample.LowerOrdinal

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.OmegaTimesOmegaOneInfinityPoint
section _Consolidated_006

/-!
# The space `ω × ω₁` with a point at infinity

For a discrete space `ι`, the space `SatSD.Y ι` is the subspace of `(ω + 1) × A(ι)` (the product of
the one-point compactifications of the discrete spaces `ℕ` and `ι`) consisting of the points
`(n, a)` with `n ∈ ℕ`, `a ∈ ι`, together with the point `(∞, ∞)`. All the points `(n, a)` are
isolated, and a basic neighbourhood of the remaining point `∞` consists of `∞` and the points
`(n, a)` with `n ∉ F`, `a ∉ G`, for finite sets `F ⊆ ℕ`, `G ⊆ ι`. For `ι = ω₁` (with the discrete
topology) this is the space `OmegaTimesOmegaOneInfinityPoint`.

## Main statements

* `TopologyByExample.SatSD.Y.mem_nhds_inf_iff`: the neighbourhoods of `∞`.
* `.embedsInWGroup`: it embeds in a W-group (it is a subspace of a product of Corson compacta).
* `.not_firstCountableTopology`, `.not_separableSpace`, `.not_locallyCompactSpace`.
* `.isGδ_diagonal`: the diagonal is a `G_δ` (given an injection `ι → ℝ`).
* `.monotonicallyNormalSpace`, `.hereditarilyParacompactSpace`.

## Tags

one-point compactification, W-space, almost discrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace SatSD

/-- A space in which every point but one is isolated is paracompact. -/
theorem paracompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : ParacompactSpace X := by
  classical
  refine ⟨fun α s ho hc ↦ ?_⟩
  obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hc.ge (mem_univ p))
  let v : X → Set X := fun x ↦ if x = p then s a₀ else if x ∈ s a₀ then ∅ else {x}
  refine ⟨X, v, fun x ↦ ?_, ?_, ?_, fun x ↦ ?_⟩
  · by_cases hxp : x = p
    · simp only [hxp, ↓reduceIte, ho a₀, v]
    · by_cases hm : x ∈ s a₀ <;> simp [v, hxp, hm, h x hxp]
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hxp : x = p
    · exact ⟨p, by simpa [v, hxp] using ha₀⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨p, by simpa [v] using hm⟩
      · exact ⟨x, by simp [v, hxp, hm]⟩
  · have hvne : ∀ i, i ≠ p → v i = if i ∈ s a₀ then ∅ else {i} := fun i hi ↦ by simp only [hi,
      ↓reduceIte, v]
    intro x
    by_cases hxp : x = p
    · refine ⟨s a₀, (ho a₀).mem_nhds (hxp ▸ ha₀), (finite_singleton p).subset fun i hi ↦ ?_⟩
      by_contra hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [hvne i hip] at hz1
      by_cases hm : i ∈ s a₀
      · simp only [hm, ↓reduceIte, mem_empty_iff_false] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hm (hz1 ▸ hz2)
    · refine ⟨{x}, (h x hxp).mem_nhds rfl, (Set.toFinite {x, p}).subset fun i hi ↦ ?_⟩
      by_contra hip
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [mem_singleton_iff] at hz2
      subst hz2
      rw [hvne i hip.2] at hz1
      by_cases hm : i ∈ s a₀
      · simp only [hm, ↓reduceIte, mem_empty_iff_false] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hip.1 hz1.symm
  · by_cases hxp : x = p
    · exact ⟨a₀, by simp [v, hxp]⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨a₀, by simp [v, hxp, hm]⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
        exact ⟨b, by simpa [v, hxp, hm] using hb⟩

/-- A `T₁` space in which every point but one is isolated is monotonically normal. -/
theorem monotonicallyNormalSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] [T1Space X]
    (p : X) (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : MonotonicallyNormalSpace X := by
  classical
  refine ⟨⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩⟩
  · intro x U hU hx
    by_cases hxp : x = p
    · simp only [hxp, ↓reduceIte]; exact ⟨hU, hxp ▸ hx⟩
    · simp only [hxp, ↓reduceIte]; exact ⟨h x hxp, rfl⟩
  · intro x U hU hx y V hV hy ⟨z, hz1, hz2⟩
    by_cases hxp : x = p <;> by_cases hyp : y = p <;>
      simp only [hxp, hyp, ite_true, ite_false] at hz1 hz2
    · exact Or.inl (hxp ▸ hyp ▸ hy)
    · rw [mem_singleton_iff] at hz2
      exact Or.inr (hz2 ▸ hz1)
    · rw [mem_singleton_iff] at hz1
      exact Or.inl (hz1 ▸ hz2)
    · rw [mem_singleton_iff] at hz1 hz2
      exact Or.inl (hz1 ▸ hz2 ▸ hy)

/-- A space in which every point but one is isolated is hereditarily paracompact: so is every
subspace. -/
theorem hereditarilyParacompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨q, hq⟩
  · infer_instance
  · let p' : S := if hp : p ∈ S then ⟨p, hp⟩ else ⟨q, hq⟩
    refine paracompactSpace_of_isOpen_singleton p' fun x hx ↦ ?_
    have hne : x.val ≠ p := by
      intro hxp
      by_cases hp : p ∈ S
      · exact hx (Subtype.ext (by simp [p', hp, hxp]))
      · exact hp (hxp ▸ x.property)
    have : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by
      ext y; simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
    rw [this]
    exact (h x.val hne).preimage continuous_subtypeVal

/-- `ω × ι` with one point at infinity, as a subspace of `(ω + 1) × A(ι)`: the points `(n, a)`
and the point `(∞, ∞)`. -/
abbrev Y (ι : Type) : Type :=
  {p : OnePoint ℕ × OnePoint ι // p.1 = ∞ ↔ p.2 = ∞}

namespace Y

variable {ι : Type} [TopologicalSpace ι] [DiscreteTopology ι]

/-- The point `(n, a)`. -/
def pt (n : ℕ) (a : ι) : Y ι := ⟨((n : OnePoint ℕ), (a : OnePoint ι)), by simp⟩

/-- The point at infinity. -/
def inf : Y ι := ⟨(∞, ∞), by simp⟩

instance : Nonempty (Y ι) := ⟨inf⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ext_val {y z : Y ι} (h : y.val = z.val) : y = z := Subtype.ext h

omit [DiscreteTopology ι] in
theorem nhds_eq (y : Y ι) : 𝓝 y = comap Subtype.val (𝓝 y.val) :=
  nhds_induced Subtype.val y

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_pt (n : ℕ) (a : ι) : (pt n a).val = ((n : OnePoint ℕ), (a : OnePoint ι)) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_inf : (inf : Y ι).val = (∞, ∞) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_injective : Function.Injective (fun p : ℕ × ι ↦ (pt p.1 p.2 : Y ι)) := by
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  have := congrArg Subtype.val h
  simp only [val_pt, Prod.mk.injEq, OnePoint.coe_eq_coe] at this
  simp only [this.1, this.2]

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_ne_inf (n : ℕ) (a : ι) : (pt n a : Y ι) ≠ inf := by
  intro h
  have := congrArg Subtype.val h
  simp only [val_pt, val_inf, Prod.mk.injEq, coe_ne_infty, and_self] at this

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_inj {n m : ℕ} {a b : ι} : (pt n a : Y ι) = pt m b ↔ n = m ∧ a = b :=
  ⟨fun h ↦ by simpa [val_pt] using congrArg Subtype.val h,
    fun ⟨h1, h2⟩ ↦ by subst h1; subst h2; rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem eq_inf_or_pt (y : Y ι) : y = inf ∨ ∃ n a, y = pt n a := by
  obtain ⟨⟨a, b⟩, h⟩ := y
  induction a using OnePoint.rec with
  | infty =>
    left
    have : b = ∞ := h.1 rfl
    subst this; rfl
  | coe n =>
    induction b using OnePoint.rec with
    | infty => exact absurd (h.2 rfl) (by simp)
    | coe a => right; exact ⟨n, a, rfl⟩

theorem isOpen_singleton_pt (n : ℕ) (a : ι) : IsOpen ({pt n a} : Set (Y ι)) := by
  have : ({pt n a} : Set (Y ι)) = Subtype.val ⁻¹'
      (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ×ˢ ({(a : OnePoint ι)} : Set (OnePoint ι))) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod]
    constructor
    · rintro rfl; simp only [val_pt, and_self]
    · rintro ⟨h1, h2⟩
      exact ext_val (Prod.ext h1 h2)
  rw [this]
  exact ((FortSpaces.isOpen_singleton_coe n).prod (FortSpaces.isOpen_singleton_coe a)).preimage
    continuous_subtypeVal

theorem isOpen_singleton_of_ne {y : Y ι} (h : y ≠ inf) : IsOpen ({y} : Set (Y ι)) := by
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · exact absurd rfl h
  · exact isOpen_singleton_pt n a

/-- The neighbourhoods of `∞`. -/
theorem mem_nhds_inf_iff {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔
      inf ∈ s ∧ ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ s := by
  rw [nhds_eq, val_inf, mem_comap, nhds_prod_eq, FortSpaces.nhds_infty_eq_cofinite,
    FortSpaces.nhds_infty_eq_cofinite]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 ht
    rw [mem_sup, mem_map] at hA hB
    refine ⟨hts (show (inf : Y ι).val ∈ t from hAB ⟨hA.2, hB.2⟩), ?_⟩
    have hFA := mem_cofinite.1 hA.1
    have hGB := mem_cofinite.1 hB.1
    refine ⟨hFA.toFinset, hGB.toFinset, fun n hn a ha ↦ hts ?_⟩
    refine hAB ⟨?_, ?_⟩
    · by_contra h
      exact hn (hFA.mem_toFinset.2 h)
    · by_contra h
      exact ha (hGB.mem_toFinset.2 h)
  · rintro ⟨hinf, F, G, hFG⟩
    refine ⟨(((↑) : ℕ → OnePoint ℕ) '' (F : Set ℕ))ᶜ ×ˢ (((↑) : ι → OnePoint ι) '' (G : Set ι))ᶜ,
      prod_mem_prod ?_ ?_, ?_⟩
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact F.finite_toSet
      · simp only [mem_pure, mem_compl_iff, mem_image, SetLike.mem_coe, coe_ne_infty, and_false,
          exists_const, not_false_eq_true]
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact G.finite_toSet
      · simp only [mem_pure, mem_compl_iff, mem_image, SetLike.mem_coe, coe_ne_infty, and_false,
          exists_false, not_false_eq_true]
    · intro y hy
      rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
      · exact hinf
      · refine hFG n ?_ a ?_
        · intro hn
          exact hy.1 ⟨n, hn, rfl⟩
        · intro ha
          exact hy.2 ⟨a, ha, rfl⟩


theorem embedsInWGroup : EmbedsInWGroup (Y ι) := by
  have hn : EmbedsInWGroup (OnePoint ℕ) := PointGames.corson_group (h := PointGames.fort)
  have hi : EmbedsInWGroup (OnePoint ι) := PointGames.corson_group (h := PointGames.fort)
  exact EmbedsInWGroup.of_embedding (f := Subtype.val)
    (Topology.IsEmbedding.subtypeVal) (h := EmbedsInWGroup.prod hn hi)

theorem not_firstCountableTopology [Uncountable ι] : ¬ FirstCountableTopology (Y ι) := by
  intro hfc
  obtain ⟨u, hu⟩ := (𝓝 (inf : Y ι)).exists_antitone_basis
  have hG : ∀ k, ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ u k :=
    fun k ↦ (mem_nhds_inf_iff.1 (hu.mem k)).2
  choose F G hFG using hG
  obtain ⟨β, hβ⟩ : ∃ β : ι, ∀ k, β ∉ G k := by
    by_contra h
    push Not at h
    have hc : (⋃ k, (G k : Set ι)).Countable := countable_iUnion fun k ↦ (G k).countable_toSet
    exact not_countable (α := ι) (countable_univ_iff.1
      (hc.mono fun a _ ↦ by
        obtain ⟨k, hk⟩ := h a
        exact mem_iUnion.2 ⟨k, hk⟩))
  have hs : {y : Y ι | ∀ n, y ≠ pt n β} ∈ 𝓝 (inf : Y ι) := by
    refine mem_nhds_inf_iff.2 ⟨fun n ↦ (pt_ne_inf n β).symm, ∅, {β}, fun n _ a ha m h ↦ ?_⟩
    exact ha (by simpa using (pt_inj.1 h).2)
  obtain ⟨k, hk⟩ := hu.mem_iff.1 hs
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F k)
  exact hk (hFG k n hn β (hβ k)) n rfl

theorem not_separableSpace [Uncountable ι] : ¬ SeparableSpace (Y ι) := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (Y ι)
  have hmem : ∀ p : ℕ × ι, pt p.1 p.2 ∈ D := fun p ↦ by
    obtain ⟨z, hz, hzD⟩ := hDd.inter_open_nonempty _ (isOpen_singleton_pt p.1 p.2) ⟨_, rfl⟩
    rwa [mem_singleton_iff.1 hz] at hzD
  have : Countable D := hDc.to_subtype
  have hc : Countable (ℕ × ι) :=
    Function.Injective.countable (f := fun p ↦ (⟨pt p.1 p.2, hmem p⟩ : D)) fun p q h ↦
      pt_injective (congrArg Subtype.val h)
  exact not_countable (α := ι) (Function.Injective.countable (f := fun a ↦ ((0 : ℕ), a))
    fun a b h ↦ (Prod.ext_iff.1 h).2)

theorem not_locallyCompactSpace [Infinite ι] : ¬ LocallyCompactSpace (Y ι) := by
  classical
  intro h
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (inf : Y ι)
  obtain ⟨-, F, G, hFG⟩ := mem_nhds_inf_iff.1 hK
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  let S : Set (Y ι) := {y | ∃ a, a ∉ G ∧ y = pt n a}
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    rcases eq_inf_or_pt y with rfl | ⟨m, b, rfl⟩
    · refine mem_nhds_inf_iff.2 ⟨fun ⟨a, _, h⟩ ↦ pt_ne_inf n a h.symm, {n}, ∅,
        fun m hm a _ ⟨b, _, hb⟩ ↦ hm ?_⟩
      simp only [Finset.mem_singleton]
      exact (pt_inj.1 hb).1
    · exact mem_of_superset ((isOpen_singleton_pt m b).mem_nhds rfl) (by
        rintro _ rfl; exact hy)
  have hSc : IsCompact S := hKc.of_isClosed_subset hSclosed fun y ⟨a, ha, hy⟩ ↦
    hy ▸ hFG n hn a ha
  obtain ⟨t, ht⟩ := hSc.elim_finite_subcover (fun a : ι ↦ ({pt n a} : Set (Y ι)))
    (fun a ↦ isOpen_singleton_pt n a) fun y ⟨a, _, hy⟩ ↦ mem_iUnion.2 ⟨a, by simp [hy]⟩
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset (G ∪ t)
  have := ht (show pt n a ∈ S from ⟨a, fun h ↦ ha (Finset.mem_union_left _ h), rfl⟩)
  simp only [mem_iUnion, mem_singleton_iff] at this
  obtain ⟨b, hb, hab⟩ := this
  exact ha (Finset.mem_union_right _ ((pt_inj.1 hab).2 ▸ hb))

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Y ι) :=
  hereditarilyParacompactSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

theorem monotonicallyNormalSpace : MonotonicallyNormalSpace (Y ι) :=
  monotonicallyNormalSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

/-- The map `n ↦ 1 / (n + 1)`, with `∞ ↦ 0`. -/
noncomputable def phi (x : OnePoint ℕ) : ℝ := x.elim 0 fun n ↦ 1 / ((n : ℝ) + 1)

theorem phi_nonneg (x : OnePoint ℕ) : 0 ≤ phi x := by
  induction x using OnePoint.rec with
  | infty => simp only [phi, one_div, elim_infty, Std.le_refl]
  | coe n => simp only [phi, OnePoint.elim_some]; positivity

theorem phi_coe_pos (n : ℕ) : 0 < phi n := by simp only [phi, OnePoint.elim_some]; positivity

theorem phi_injective : Function.Injective phi := by
  intro x y h
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd h.symm (phi_coe_pos m).ne'
  | coe n =>
    induction y using OnePoint.rec with
    | infty => exact absurd h (phi_coe_pos n).ne'
    | coe m =>
      simp only [phi, OnePoint.elim_some, one_div, inv_inj] at h
      have : n = m := by exact_mod_cast add_right_cancel h
      rw [this]

theorem continuous_phi : Continuous phi := by
  rw [OnePoint.continuous_iff]
  refine ⟨?_, continuous_of_discreteTopology⟩
  rw [coclosedCompact_eq_cocompact, cocompact_eq_atTop]
  simpa only [phi, one_div, elim_some,
      elim_infty] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- The map `a ↦ g a`, with `∞ ↦ 0`. -/
def psi (g : ι → ℝ) (x : OnePoint ι) : ℝ := x.elim 0 g

/-- The continuous injection `Y ι → ℝ × ℝ`, `(n, a) ↦ (1 / (n + 1), g a / (n + 1))`,
`∞ ↦ (0, 0)`. -/
noncomputable def emb (g : ι → ℝ) (y : Y ι) : ℝ × ℝ :=
  (phi y.val.1, phi y.val.1 * psi g y.val.2)

theorem continuous_emb (g : ι → ℝ) (hb : ∀ a, |g a| ≤ 1) : Continuous (emb g) := by
  rw [continuous_iff_continuousAt]
  intro y
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · have h1 : Tendsto (fun y : Y ι ↦ phi y.val.1) (𝓝 inf) (𝓝 0) := by
      have hc : ContinuousAt (fun y : Y ι ↦ phi y.val.1) inf :=
        (continuous_phi.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt
      have h0 : phi (inf : Y ι).val.1 = 0 := by simp only [phi, val_inf, one_div, elim_infty]
      rwa [ContinuousAt, h0] at hc
    have h2 : Tendsto (fun y : Y ι ↦ phi y.val.1 * psi g y.val.2) (𝓝 inf) (𝓝 0) := by
      refine squeeze_zero_norm (fun y ↦ ?_) h1
      rw [norm_mul, Real.norm_of_nonneg (phi_nonneg _)]
      have : ‖psi g y.val.2‖ ≤ 1 := by
        obtain ⟨⟨x, b⟩, hy⟩ := y
        induction b using OnePoint.rec with
        | infty => simp only [psi, elim_infty, norm_zero, zero_le_one]
        | coe b => simpa only [psi, elim_some, Real.norm_eq_abs] using hb b
      nlinarith [phi_nonneg y.val.1]
    have h0 : emb g (inf : Y ι) = (0, 0) := by simp only [emb, phi, val_inf, one_div, elim_infty,
        psi, mul_zero]
    rw [ContinuousAt, h0]
    exact h1.prodMk_nhds h2
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_pt n a)]
    exact tendsto_pure_nhds _ _

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem emb_injective (g : ι → ℝ) (hg : Function.Injective g) : Function.Injective (emb g) := by
  intro y z h
  have h1 : phi y.val.1 = phi z.val.1 := congrArg Prod.fst h
  have h2 : phi y.val.1 * psi g y.val.2 = phi z.val.1 * psi g z.val.2 := congrArg Prod.snd h
  have h3 := phi_injective h1
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩ <;> rcases eq_inf_or_pt z with rfl | ⟨m, b, rfl⟩
  · rfl
  · simp only [val_inf, val_pt, infty_ne_coe] at h3
  · simp only [val_pt, val_inf, coe_ne_infty] at h3
  · simp only [val_pt, OnePoint.coe_eq_coe] at h3
    subst h3
    have hp := phi_coe_pos n
    simp only [val_pt, psi, OnePoint.elim_some] at h2
    have := hg (mul_left_cancel₀ hp.ne' h2)
    rw [this]

/-- The diagonal is a `G_δ` provided `ι` injects into the line (so that the space is
submetrizable). -/
theorem isGδ_diagonal (g : ι → ℝ) (hg : Function.Injective g) (hb : ∀ a, |g a| ≤ 1) :
    IsGδ (Set.diagonal (Y ι)) := by
  have : Set.diagonal (Y ι) =
      Prod.map (emb g) (emb g) ⁻¹' Set.diagonal (ℝ × ℝ) := by
    ext ⟨y, z⟩
    simp only [mem_diagonal_iff, mem_preimage, Prod.map_apply, (emb_injective g hg).eq_iff]
  rw [this]
  exact (isClosed_diagonal.isGδ).preimage
    ((continuous_emb g hb).prodMap (continuous_emb g hb))

/-- The basic neighbourhood `N_{F,G}` of `∞`. -/
def nbhd (F : Finset ℕ) (G : Finset ι) : Set (Y ι) :=
  {y | y = inf ∨ ∃ n a, n ∉ F ∧ a ∉ G ∧ y = pt n a}

/-- The entourage `Δ ∪ N_{F,G}²`. -/
def ent (F : Finset ℕ) (G : Finset ι) : Set (Y ι × Y ι) :=
  {p | p.1 = p.2 ∨ (p.1 ∈ nbhd F G ∧ p.2 ∈ nbhd F G)}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem inf_mem_nbhd (F : Finset ℕ) (G : Finset ι) : (inf : Y ι) ∈ nbhd F G := Or.inl rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_mem_nbhd {F : Finset ℕ} {G : Finset ι} {n : ℕ} {a : ι} :
    (pt n a : Y ι) ∈ nbhd F G ↔ n ∉ F ∧ a ∉ G := by
  constructor
  · rintro (h | ⟨m, b, hm, hb, h⟩)
    · exact absurd h (pt_ne_inf n a)
    · obtain ⟨rfl, rfl⟩ := pt_inj.1 h
      exact ⟨hm, hb⟩
  · rintro ⟨h1, h2⟩
    exact Or.inr ⟨n, a, h1, h2, rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem nbhd_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    nbhd F' G' ⊆ (nbhd F G : Set (Y ι)) := by
  rintro y (h | ⟨n, a, hn, ha, rfl⟩)
  · exact Or.inl h
  · exact Or.inr ⟨n, a, fun h ↦ hn (hF h), fun h ↦ ha (hG h), rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ent_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    ent F' G' ⊆ (ent F G : Set (Y ι × Y ι)) := by
  rintro p (h | ⟨h1, h2⟩)
  · exact Or.inl h
  · exact Or.inr ⟨nbhd_anti hF hG h1, nbhd_anti hF hG h2⟩

theorem mem_nhds_inf_iff' {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔ ∃ (F : Finset ℕ) (G : Finset ι), nbhd F G ⊆ s := by
  rw [mem_nhds_inf_iff]
  constructor
  · rintro ⟨hinf, F, G, h⟩
    refine ⟨F, G, ?_⟩
    rintro y (rfl | ⟨n, a, hn, ha, rfl⟩)
    · exact hinf
    · exact h n hn a ha
  · rintro ⟨F, G, h⟩
    exact ⟨h (inf_mem_nbhd F G), F, G, fun n hn a ha ↦ h (pt_mem_nbhd.2 ⟨hn, ha⟩)⟩

/-- The uniformity of the space, with base the entourages `Δ ∪ N_{F,G}²`. -/
@[instance_reducible]
noncomputable def uniformSpace : UniformSpace (Y ι) where
  toTopologicalSpace := inferInstance
  uniformity := ⨅ p : Finset ℕ × Finset ι, 𝓟 (ent p.1 p.2)
  symm := by
    refine tendsto_iInf.2 fun p ↦ tendsto_principal.2 ?_
    refine mem_iInf_of_mem p (mem_principal.2 ?_)
    rintro ⟨x, y⟩ (h | ⟨h1, h2⟩)
    · exact Or.inl h.symm
    · exact Or.inr ⟨h2, h1⟩
  comp := by
    refine le_iInf fun p ↦ le_principal_iff.2 ?_
    refine mem_of_superset (mem_lift' (mem_iInf_of_mem p (mem_principal_self _))) ?_
    rintro ⟨x, z⟩ ⟨y, (h1 | ⟨h1, h2⟩), (h3 | ⟨h3, h4⟩)⟩
    · exact Or.inl (h1.trans h3)
    · exact Or.inr ⟨h1 ▸ h3, h4⟩
    · exact Or.inr ⟨h1, h3 ▸ h2⟩
    · exact Or.inr ⟨h1, h4⟩
  nhds_eq_comap_uniformity x := by
    classical
    ext s
    have hdir : Directed (· ≥ ·) fun p : Finset ℕ × Finset ι ↦ 𝓟 (ent p.1 p.2) :=
      fun p q ↦ ⟨(p.1 ∪ q.1, p.2 ∪ q.2), principal_mono.2 (ent_anti Finset.subset_union_left
        Finset.subset_union_left), principal_mono.2 (ent_anti Finset.subset_union_right
        Finset.subset_union_right)⟩
    have key : s ∈ 𝓝 x ↔ ∃ p : Finset ℕ × Finset ι, Prod.mk x ⁻¹' ent p.1 p.2 ⊆ s := by
      rcases eq_inf_or_pt x with rfl | ⟨n, a, rfl⟩
      · have : ∀ F G, (Prod.mk (inf : Y ι) ⁻¹' ent F G) = nbhd F G := fun F G ↦ by
          ext y
          constructor
          · rintro (h | ⟨-, h⟩)
            · have h' : (inf : Y ι) = y := h
              exact h' ▸ inf_mem_nbhd F G
            · exact h
          · intro h
            exact Or.inr ⟨inf_mem_nbhd F G, h⟩
        simp only [this]
        rw [mem_nhds_inf_iff']
        exact ⟨fun ⟨F, G, h⟩ ↦ ⟨(F, G), h⟩, fun ⟨p, h⟩ ↦ ⟨p.1, p.2, h⟩⟩
      · constructor
        · intro hs
          refine ⟨({n}, ∅), fun y hy ↦ ?_⟩
          rcases hy with h | ⟨h1, -⟩
          · have h' : (pt n a : Y ι) = y := h
            exact h' ▸ mem_of_mem_nhds hs
          · exact absurd (pt_mem_nbhd.1 h1).1 (by simp)
        · rintro ⟨p, hp⟩
          exact mem_of_superset ((isOpen_singleton_pt n a).mem_nhds rfl) fun y hy ↦
            hp (Or.inl hy.symm)
    rw [key, mem_comap]
    constructor
    · rintro ⟨p, hp⟩
      exact ⟨ent p.1 p.2, mem_iInf_of_mem p (mem_principal_self _), hp⟩
    · rintro ⟨t, ht, hts⟩
      obtain ⟨p, hp⟩ := (mem_iInf_of_directed hdir t).1 ht
      exact ⟨p, fun y hy ↦ hts (hp hy)⟩

open Classical in
/-- The first coordinate of a point, as a finite set. -/
noncomputable def fc (y : Y ι) : Finset ℕ := y.val.1.elim ∅ fun n ↦ {n}

open Classical in
/-- The second coordinate of a point, as a finite set. -/
noncomputable def sc (y : Y ι) : Finset ι := y.val.2.elim ∅ fun a ↦ {a}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_pt (n : ℕ) (a : ι) : fc (pt n a) = {n} := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_pt (n : ℕ) (a : ι) : sc (pt n a) = {a} := rfl

open Classical in
/-- The first-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def F₀ (n : ℕ) (h : Fin n → Y ι) : Finset ℕ :=
  Finset.range (n + 1) ∪ Finset.univ.biUnion fun i ↦ fc (h i)

open Classical in
/-- The second-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def G₀ (n : ℕ) (h : Fin n → Y ι) : Finset ι :=
  Finset.univ.biUnion fun i ↦ sc (h i)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    F₀ n (past s n) ⊆ F₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range, Finset.mem_univ,
    true_and, past] at hx ⊢
  rcases hx with hx | ⟨i, hi⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    G₀ n (past s n) ⊆ G₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past] at hx ⊢
  obtain ⟨i, hi⟩ := hx
  exact ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ F₀ n (past s n) :=
  monotone_nat_of_le_succ (F₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ G₀ n (past s n) :=
  monotone_nat_of_le_succ (G₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem range_subset_F₀ (s : ℕ → Y ι) (n : ℕ) : Finset.range (n + 1) ⊆ F₀ n (past s n) := by
  classical
  exact Finset.subset_union_left

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_subset_F₀ (s : ℕ → Y ι) (k : ℕ) : fc (s k) ⊆ F₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact Or.inr ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_subset_G₀ (s : ℕ → Y ι) (k : ℕ) : sc (s k) ⊆ G₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

/-- A sequence on which the neighbourhood player's strategy is followed converges. -/
theorem game_win (s : ℕ → Y ι)
    (hs : ∀ n, (s n, s (n + 1)) ∈ ent (F₀ n (past s n)) (G₀ n (past s n))) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  classical
  by_cases hall : ∀ n, s n ∈ nbhd (F₀ n (past s n)) (G₀ n (past s n))
  · refine ⟨inf, ?_⟩
    rw [tendsto_def]
    intro t ht
    obtain ⟨F, G, hFG⟩ := mem_nhds_inf_iff'.1 ht
    -- the first coordinates
    obtain ⟨K1, hK1⟩ : ∃ K1 : ℕ, ∀ m ∈ F, m < K1 :=
      ⟨F.sup id + 1, fun m hm ↦ Nat.lt_succ_of_le (Finset.le_sup (f := id) hm)⟩
    -- the second coordinates
    have hsub : ∀ β : ι, {k | ∃ m, s k = pt m β}.Subsingleton := by
      intro β k ⟨m, hk⟩ l ⟨m', hl⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · have h1 : β ∈ G₀ (k + 1) (past s (k + 1)) := sc_subset_G₀ s k (by simp [hk, sc_pt])
        have h2 := G₀_mono s (show k + 1 ≤ l by omega) h1
        have := hall l
        rw [hl, pt_mem_nbhd] at this
        exact this.2 h2
      · have h1 : β ∈ G₀ (l + 1) (past s (l + 1)) := sc_subset_G₀ s l (by simp [hl, sc_pt])
        have h2 := G₀_mono s (show l + 1 ≤ k by omega) h1
        have := hall k
        rw [hk, pt_mem_nbhd] at this
        exact this.2 h2
    have hbad : (⋃ β ∈ G, {k | ∃ m, s k = pt m β}).Finite :=
      Set.Finite.biUnion G.finite_toSet fun β _ ↦ (hsub β).finite
    obtain ⟨K2, hK2⟩ := hbad.bddAbove
    refine mem_atTop_sets.2 ⟨max K1 (K2 + 1), fun k hk ↦ hFG ?_⟩
    rcases eq_inf_or_pt (s k) with h | ⟨m, b, h⟩
    · rw [h]; exact inf_mem_nbhd F G
    · rw [h, pt_mem_nbhd]
      have hk' := hall k
      rw [h, pt_mem_nbhd] at hk'
      refine ⟨fun hm ↦ ?_, fun hb ↦ ?_⟩
      · exact hk'.1 (range_subset_F₀ s k (Finset.mem_range.2 (by have := hK1 m hm; omega)))
      · have : k ∈ ⋃ β ∈ G, {k | ∃ m, s k = pt m β} :=
          mem_biUnion hb ⟨m, h⟩
        have := hK2 this
        omega
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    have hconst : ∀ k, s (n + k) = s n ∧
        s n ∉ nbhd (F₀ (n + k) (past s (n + k))) (G₀ (n + k) (past s (n + k))) := by
      intro k
      induction k with
      | zero => exact ⟨rfl, hn⟩
      | succ k ih =>
        obtain ⟨h1, h2⟩ := ih
        have h3 := hs (n + k)
        rcases h3 with h3 | ⟨h3, -⟩
        · have h3' : s (n + k) = s (n + k + 1) := h3
          refine ⟨?_, fun h ↦ h2 (nbhd_anti (F₀_mono s (Nat.le_succ (n + k)))
            (G₀_mono s (Nat.le_succ (n + k))) h)⟩
          change s (n + k + 1) = s n
          rw [← h3']; exact h1
        · exact absurd (h1 ▸ h3) h2
    refine ⟨s n, tendsto_atTop_of_eventually_const (i₀ := n) fun i hi ↦ ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact (hconst k).1

theorem proximalSpace : ProximalSpace (Y ι) := by
  refine ⟨⟨uniformSpace, rfl, fun n h ↦ ent (F₀ n h) (G₀ n h), fun n h ↦ ?_,
    fun s hs _ _ ↦ game_win s hs⟩⟩
  exact mem_iInf_of_mem (F₀ n h, G₀ n h) (mem_principal_self _)

end Y

/-- `ω₁` with the discrete topology. -/
def DiscreteOmegaOne : Type := OmegaOne

instance : TopologicalSpace DiscreteOmegaOne := ⊥

instance : DiscreteTopology DiscreteOmegaOne := ⟨rfl⟩

instance : Uncountable DiscreteOmegaOne := inferInstanceAs (Uncountable OmegaOne)

/-- The space `(ω × ω₁) ∪ {∞}`: the subspace of `(ω + 1) × A(ω₁)` consisting of the points
`(n, α)` and the point `(∞, ∞)`. -/
abbrev OmegaTimesOmegaOneInfinityPoint : Type := Y DiscreteOmegaOne

namespace OmegaTimesOmegaOneInfinityPoint

theorem exists_injection :
    ∃ g : DiscreteOmegaOne → ℝ, Function.Injective g ∧ ∀ a, |g a| ≤ 1 := by
  have h1 : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    rw [Cardinal.mk_real, TopologyByExample.OrdinalCardinalities.omegaOne]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne ℝ).1 h1
  refine ⟨fun a ↦ Real.arctan (e a) / 2, fun a b h ↦ ?_, fun a ↦ ?_⟩
  · exact e.injective (Real.arctan_injective (by simpa using h))
  · have h1 := Real.arctan_lt_pi_div_two (e a)
    have h2 := Real.neg_pi_div_two_lt_arctan (e a)
    have h3 := Real.pi_le_four
    rw [abs_le]
    constructor <;> linarith

/-- The space is Hausdorff. -/
theorem t2Space : T2Space OmegaTimesOmegaOneInfinityPoint := inferInstance

/-- The space embeds in a topological group that is a W-space. -/
theorem embedsInWGroup : EmbedsInWGroup OmegaTimesOmegaOneInfinityPoint :=
  Y.embedsInWGroup

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OmegaTimesOmegaOneInfinityPoint :=
  Y.not_firstCountableTopology

/-- The space is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.not_separableSpace

/-- The space is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace OmegaTimesOmegaOneInfinityPoint :=
  have : Infinite DiscreteOmegaOne := inferInstanceAs (Infinite OmegaOne)
  Y.not_locallyCompactSpace

/-- The diagonal is a `G_δ`. -/
theorem isGδ_diagonal : IsGδ (Set.diagonal OmegaTimesOmegaOneInfinityPoint) := by
  obtain ⟨g, hg, hb⟩ := exists_injection
  exact Y.isGδ_diagonal g hg hb

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace :
    HereditarilyParacompactSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.hereditarilyParacompactSpace

/-- The space is monotonically normal. -/
theorem monotonicallyNormalSpace : MonotonicallyNormalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.monotonicallyNormalSpace

/-- The space is proximal. -/
theorem proximalSpace : ProximalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.proximalSpace

end OmegaTimesOmegaOneInfinityPoint

end SatSD

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.OpenLongRaySigmaBasis
section _Consolidated_007

/-!
# The open long ray has no sigma-locally finite base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenLongRay

/-- No closed tail of the open long ray has a sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase_Ici (a : OpenLongRay) : ¬ SigmaLocallyFiniteBase (Ici a) := by
  intro h
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.1 (isCountablyCompact_Ici _)
  let : SecondCountableTopology (Ici a) :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
  exact not_compactSpace_of_noMaxOrder (X := Ici a) LindelofSpace.compactSpace

end TopologyByExample.OpenLongRay

end
end _Consolidated_007
