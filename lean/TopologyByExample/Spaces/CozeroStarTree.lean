/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidStarTree
import all TopologyByExample.Theorems.RigidStarTree
public import TopologyByExample.Spaces.FewMapsLimits
import all TopologyByExample.Spaces.FewMapsLimits
import Mathlib.Analysis.Normed.Module.Connected
import all TopologyByExample.Spaces.LargeBlockTrees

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
