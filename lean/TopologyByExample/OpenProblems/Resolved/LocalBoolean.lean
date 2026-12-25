/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.LocallyConstantRefinement
import Mathlib.Algebra.CharP.Two

/-!
# Boolean quasitopological groups that are locally ultraparacompact

The space `Space 𝓕` of a family of filters `𝓕 a` on a set `D` of isolated points consists of `D`
and of points `a` whose punctured neighbourhoods generate `𝓕 a`. Its Boolean group gets the
finest topology such that the translates of the inclusion are continuous. We give combinatorial
conditions (`Data`) under which the group is Hausdorff, contains `Space 𝓕` as a closed subspace,
and has a neighbourhood base point by clopen sets that are homeomorphic to a clopen subspace of
the space of finite subsets of `D × A`. These neighbourhoods have locally constant refinements,
and so they are paracompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.LocalBoolean

open LocallyConstantRefinement

section Group

variable (X : Type) [TopologicalSpace X]

/-- The Boolean group on `X`. -/
noncomputable abbrev B : Type := X →₀ ZMod 2

variable {X}

/-- The letters. -/
noncomputable def e (x : X) : B X := Finsupp.single x 1

variable (X)

/-- The finest topology such that all translates of `e` are continuous. -/
noncomputable instance top : TopologicalSpace (B X) where
  IsOpen U := ∀ u : B X, IsOpen {x : X | u + e x ∈ U}
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV u := (hU u).inter (hV u)
  isOpen_sUnion S hS u := by
    have : {x : X | u + e x ∈ ⋃₀ S} = ⋃ U ∈ S, {x | u + e x ∈ U} := by ext; simp
    rw [this]
    exact isOpen_biUnion fun U hU ↦ hS U hU u

noncomputable instance : TopologicalSpace (Multiplicative (B X)) := top X

variable {X}

theorem isOpen_group_iff {U : Set (B X)} :
    IsOpen U ↔ ∀ u : B X, IsOpen {x : X | u + e x ∈ U} := Iff.rfl

theorem continuous_line (u : B X) : Continuous fun x : X ↦ u + e x := ⟨fun _ hU ↦ hU u⟩

theorem continuous_translate (g : B X) : Continuous fun h : B X ↦ g + h :=
  ⟨fun U hU u ↦ by
    have : {x : X | u + e x ∈ (fun h : B X ↦ g + h) ⁻¹' U} = {x | g + u + e x ∈ U} := by
      ext x
      simp [add_assoc]
    rw [this]
    exact hU _⟩

omit [TopologicalSpace X] in
theorem add_self (g : B X) : g + g = 0 := by
  ext x
  exact CharTwo.add_self_eq_zero (g x)

omit [TopologicalSpace X] in
theorem neg_eq (g : B X) : -g = g := neg_eq_of_add_eq_zero_left (add_self g)

omit [TopologicalSpace X] in
theorem eq_add_iff {a b c : B X} : a + b = c ↔ a = c + b := by
  constructor
  · rintro rfl
    rw [add_assoc, add_self, add_zero]
  · rintro rfl
    rw [add_assoc, add_self, add_zero]

/-- Translations are homeomorphisms. -/
noncomputable def translate (g : B X) : B X ≃ₜ B X where
  toFun h := g + h
  invFun h := g + h
  left_inv h := by change g + (g + h) = h; rw [← add_assoc, add_self, zero_add]
  right_inv h := by change g + (g + h) = h; rw [← add_assoc, add_self, zero_add]
  continuous_toFun := continuous_translate g
  continuous_invFun := continuous_translate g

theorem quasi : IsQuasitopologicalGroup (Multiplicative (B X)) := by
  refine ⟨⟨fun g ↦ continuous_translate g.toAdd, fun g ↦ ?_⟩, ?_⟩
  · refine (continuous_translate g.toAdd).congr fun x ↦ ?_
    exact add_comm g.toAdd _
  · exact continuous_id.congr fun x ↦ (neg_eq (Multiplicative.toAdd x)).symm

open Classical in
/-- The parity of the number of points in `C`. -/
noncomputable def parity (C : Set X) : B X →+ ZMod 2 :=
  Finsupp.liftAddHom fun x ↦ if x ∈ C then AddMonoidHom.id _ else 0

open Classical in
omit [TopologicalSpace X] in
theorem parity_e (C : Set X) (x : X) : parity C (e x) = if x ∈ C then 1 else 0 := by
  rw [parity, e, Finsupp.liftAddHom_apply_single]
  split <;> rfl

theorem isOpen_parity {C : Set X} (hC : IsClopen C) (a : ZMod 2) :
    IsOpen {g : B X | parity C g = a} := by
  classical
  intro u
  have : {x : X | u + e x ∈ {g : B X | parity C g = a}} =
      (C ∩ {_x | parity C u + 1 = a}) ∪ (Cᶜ ∩ {_x | parity C u + 0 = a}) := by
    ext x
    by_cases hx : x ∈ C <;> simp [parity_e, hx]
  rw [this]
  refine IsOpen.union (hC.isOpen.inter ?_) (hC.compl.isOpen.inter ?_) <;>
    exact isOpen_const

theorem t2_group (h : ∀ (x : X) (F : Finset X), x ∉ F → ∃ C, IsClopen C ∧ x ∈ C ∧ ∀ y ∈ F, y ∉ C) :
    T2Space (B X) := by
  classical
  refine ⟨fun g h' hgh ↦ ?_⟩
  obtain ⟨C, hC, h1⟩ : ∃ C, IsClopen C ∧ parity C (g - h') ≠ 0 := by
    have hg := sub_ne_zero.2 hgh
    generalize g - h' = g at hg
    obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.2 hg
    obtain ⟨C, hC, hxC, hCg⟩ := h x (g.support.erase x) (by simp)
    refine ⟨C, hC, ?_⟩
    have h : parity C g = g x := by
      rw [parity, Finsupp.liftAddHom_apply, Finsupp.sum, Finset.sum_eq_single x]
      · rw [ite_eq_left hxC]
        rfl
      · intro y hy hyx
        rw [ite_eq_right (hCg y (by simpa [hyx] using hy))]
        rfl
      · intro h
        exact (h hx).elim
    rw [h]
    exact Finsupp.mem_support_iff.1 hx
  refine ⟨_, _, isOpen_parity hC (parity C g), isOpen_parity hC (parity C h'), rfl, rfl,
    disjoint_left.2 fun x h2 h3 ↦ h1 ?_⟩
  rw [map_sub, sub_eq_zero]
  exact (show parity C x = _ from h2).symm.trans h3

omit [TopologicalSpace X] in
theorem e_injective : Injective (e : X → B X) := Finsupp.single_left_injective one_ne_zero

theorem isClosedEmbedding_e [T1Space X] : IsClosedEmbedding (e : X → B X) := by
  classical
  refine .of_continuous_injective_isClosedMap ((continuous_line 0).congr fun x ↦ zero_add _)
    e_injective fun C hC ↦ ⟨fun u ↦ ?_⟩
  by_cases hu : u = 0
  · have : {x : X | u + e x ∈ (e '' C)ᶜ} = Cᶜ := by
      ext x
      simp [hu, e_injective.eq_iff]
    rw [this]
    exact hC.isOpen_compl
  · have : {x : X | u + e x ∈ e '' C}.Finite := by
      refine u.support.finite_toSet.subset ?_
      rintro x ⟨c, -, hc⟩
      have h1 : u = e c + e x := eq_add_iff.1 hc.symm
      have hcx : c ≠ x := by
        rintro rfl
        exact hu (h1.trans (add_self _))
      rw [Finset.mem_coe, Finsupp.mem_support_iff, h1, Finsupp.add_apply, e, e,
        Finsupp.single_eq_same, Finsupp.single_eq_of_ne hcx.symm, zero_add]
      exact one_ne_zero
    exact this.isClosed.isOpen_compl

end Group

/-- Isolated points `D`, and a point for each filter. -/
def Space {D A : Type} (_𝓕 : A → Filter D) : Type := D ⊕ A

namespace Space

variable {D A : Type} {𝓕 : A → Filter D}

/-- An isolated point. -/
def pt (d : D) : Space 𝓕 := Sum.inl d

/-- A limit point. -/
def lim (a : A) : Space 𝓕 := Sum.inr a

theorem pt_injective : Injective (pt : D → Space 𝓕) := Sum.inl_injective

theorem lim_injective : Injective (lim : A → Space 𝓕) := Sum.inr_injective

theorem pt_ne_lim {d : D} {a : A} : (pt d : Space 𝓕) ≠ lim a := Sum.inl_ne_inr

theorem forall_iff {p : Space 𝓕 → Prop} : (∀ x, p x) ↔ (∀ d, p (pt d)) ∧ ∀ a, p (lim a) :=
  Sum.forall

instance : TopologicalSpace (Space 𝓕) where
  IsOpen U := ∀ a, lim a ∈ U → ∀ᶠ d in 𝓕 a, pt d ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter U V hU hV a ha := (hU a ha.1).and (hV a ha.2)
  isOpen_sUnion S hS a := by
    rintro ⟨U, hU, ha⟩
    exact (hS U hU a ha).mono fun d hd ↦ ⟨U, hU, hd⟩

theorem isOpen_iff {U : Set (Space 𝓕)} : IsOpen U ↔ ∀ a, lim a ∈ U → ∀ᶠ d in 𝓕 a, pt d ∈ U :=
  Iff.rfl

end Space

open Space

variable {D A : Type}

open Classical in
/-- The combinatorial conditions. -/
structure Data (𝓕 : A → Filter D) where
  /-- The incidence of points and limit points. -/
  inc : D → A → Prop
  /-- The admissible finite sets of pairs. -/
  P : Set (Finset (D × A))
  ne : ∀ a d, ∀ᶠ d' in 𝓕 a, d' ≠ d
  inc_self : ∀ a, ∀ᶠ d in 𝓕 a, inc d a
  far : ∀ a (E : Finset D) (N : Finset A), ∀ᶠ d in 𝓕 a, ∀ b, inc d b → b ≠ a →
    b ∉ N ∧ ∀ s ∈ E, ¬ inc s b
  empty_mem : ∅ ∈ P
  mono : ∀ g ∈ P, ∀ h ⊆ g, h ∈ P
  inc_of_mem : ∀ g ∈ P, ∀ p ∈ g, inc p.1 p.2
  fst_inj : ∀ g ∈ P, InjOn Prod.fst (g : Set (D × A))
  insert_mem : ∀ g ∈ P, ∀ a, ∀ᶠ d in 𝓕 a, insert (d, a) g ∈ P
  uniq : ∀ (E : Finset D) (α β : D → A), E.image (fun d ↦ (d, α d)) ∈ P →
    E.image (fun d ↦ (d, β d)) ∈ P →
    ∑ d ∈ E, (Finsupp.single (α d) (1 : ZMod 2) + Finsupp.single (β d) 1) = 0 →
    ∀ d ∈ E, α d = β d

namespace Data

variable {𝓕 : A → Filter D} (S : Data 𝓕)

theorem inc_ne (a b : A) (h : b ≠ a) : ∀ᶠ d in 𝓕 a, ¬ S.inc d b := by
  filter_upwards [S.far a ∅ {b}] with d hd hb
  exact (hd b hb h).1 (Finset.mem_singleton_self b)

include S in
theorem isClopen_pt (d : D) : IsClopen ({pt d} : Set (Space 𝓕)) := by
  refine ⟨⟨fun a _ ↦ (S.ne a d).mono fun d' hd h ↦ hd (pt_injective h)⟩, fun a ha ↦ ?_⟩
  exact (pt_ne_lim (show lim a = pt d from ha).symm).elim

theorem isClopen_lim (a : A) :
    IsClopen ({x : Space 𝓕 | x = lim a ∨ ∃ d, x = pt d ∧ S.inc d a}) := by
  refine ⟨⟨fun b hb ↦ ?_⟩, fun b hb ↦ ?_⟩
  · have hba : a ≠ b := fun h ↦ hb (Or.inl (h ▸ rfl))
    filter_upwards [S.inc_ne b a hba] with d hd
    rintro (h | ⟨d', h, h'⟩)
    · exact pt_ne_lim h
    · exact hd (pt_injective h ▸ h')
  · rcases hb with h | ⟨d, h, -⟩
    · obtain rfl := lim_injective h
      exact (S.inc_self b).mono fun d hd ↦ Or.inr ⟨d, rfl, hd⟩
    · exact (pt_ne_lim h.symm).elim

include S in
theorem exists_clopen (x : Space 𝓕) (F : Finset (Space 𝓕)) (hx : x ∉ F) :
    ∃ C, IsClopen C ∧ x ∈ C ∧ ∀ y ∈ F, y ∉ C := by
  classical
  -- one point at a time
  have h1 : ∀ y, y ≠ x → ∃ C : Set (Space 𝓕), IsClopen C ∧ x ∈ C ∧ y ∉ C := by
    intro y hyx
    rcases x with d | a
    · exact ⟨_, S.isClopen_pt d, rfl, hyx⟩
    · rcases y with d | b
      · exact ⟨_, (S.isClopen_pt d).compl, fun h ↦ hyx h.symm, fun h ↦ h rfl⟩
      · refine ⟨_, S.isClopen_lim a, Or.inl rfl, ?_⟩
        rintro (h | ⟨d, h, -⟩)
        · exact hyx h
        · exact pt_ne_lim h.symm
  choose! C hC hxC hyC using h1
  refine ⟨⋂ y ∈ F, C y, isClopen_biInter_finset fun y hy ↦ hC y ?_,
    mem_iInter₂.2 fun y hy ↦ hxC y ?_, fun y hy h ↦ hyC y ?_ (mem_iInter₂.1 h y hy)⟩ <;>
  · rintro rfl
    exact hx hy

include S in
theorem t2Space_space : T2Space (Space 𝓕) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨C, hC, hx, hy⟩ := S.exists_clopen x {y} (by simpa using hxy)
  exact ⟨C, Cᶜ, hC.isOpen, hC.compl.isOpen, hx, hy y (by simp), disjoint_compl_right⟩

include S in
theorem t2Space : T2Space (B (Space 𝓕)) := t2_group S.exists_clopen

include S in
theorem isClosedEmbedding : IsClosedEmbedding (e : Space 𝓕 → B (Space 𝓕)) :=
  have := S.t2Space_space
  isClosedEmbedding_e

/-- The group element of a finite set of pairs. -/
noncomputable def val (g : Finset (D × A)) : B (Space 𝓕) :=
  ∑ p ∈ g, (e (lim p.2) + e (pt p.1))

theorem val_insert [DecidableEq (D × A)] {g : Finset (D × A)} {p : D × A} (h : p ∉ g) :
    (val (insert p g) : B (Space 𝓕)) = val g + e (lim p.2) + e (pt p.1) := by
  rw [val, Finset.sum_insert h, add_comm, add_assoc]
  rfl

theorem val_pt (g : Finset (D × A)) (d : D) :
    (val g : B (Space 𝓕)) (pt d) = ∑ p ∈ g, Finsupp.single p.1 (1 : ZMod 2) d := by
  rw [val, Finsupp.finsetSum_apply]
  refine Finset.sum_congr rfl fun p _ ↦ ?_
  rw [Finsupp.add_apply, e, e, Finsupp.single_eq_of_ne pt_ne_lim, zero_add,
    Finsupp.single_apply_left pt_injective]

theorem val_lim (g : Finset (D × A)) (a : A) :
    (val g : B (Space 𝓕)) (lim a) = ∑ p ∈ g, Finsupp.single p.2 (1 : ZMod 2) a := by
  rw [val, Finsupp.finsetSum_apply]
  refine Finset.sum_congr rfl fun p _ ↦ ?_
  rw [Finsupp.add_apply, e, e, Finsupp.single_eq_of_ne pt_ne_lim.symm, add_zero,
    Finsupp.single_apply_left lim_injective]

variable {S}

theorem val_pt_ne_zero {g : Finset (D × A)} (hg : g ∈ S.P) {d : D} :
    (val g : B (Space 𝓕)) (pt d) ≠ 0 ↔ ∃ a, (d, a) ∈ g := by
  classical
  rw [val_pt]
  constructor
  · intro h
    obtain ⟨⟨d', a⟩, hp, hpd⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
    refine ⟨a, ?_⟩
    have : d' = d := by
      by_contra hd
      exact hpd (Finsupp.single_eq_of_ne (Ne.symm hd))
    exact this ▸ hp
  · rintro ⟨a, ha⟩
    rw [Finset.sum_eq_single (d, a), Finsupp.single_eq_same]
    · exact one_ne_zero
    · intro p hp hne
      refine Finsupp.single_eq_of_ne fun h ↦ hne ?_
      exact S.fst_inj g hg hp ha h.symm
    · exact fun h ↦ (h ha).elim

theorem val_injOn : InjOn (val : Finset (D × A) → B (Space 𝓕)) S.P := by
  classical
  intro g hg h hh hgh
  rcases isEmpty_or_nonempty A with hA | hA
  · exact Subsingleton.elim _ _
  have hE : g.image Prod.fst = h.image Prod.fst := by
    ext d
    have := (val_pt_ne_zero (S := S) hg (d := d)).symm.trans
      ((by rw [hgh] : _ ↔ _).trans (val_pt_ne_zero (S := S) hh (d := d)))
    simpa using this
  have hex : ∀ g ∈ S.P, ∃ α : D → A, g = (g.image Prod.fst).image fun d ↦ (d, α d) := by
    intro g hg
    have h1 : ∀ d, ∃ a : A, (∃ a, (d, a) ∈ g) → (d, a) ∈ g := fun d ↦ by
      by_cases hd : ∃ a, (d, a) ∈ g
      · exact ⟨hd.choose, fun _ ↦ hd.choose_spec⟩
      · exact ⟨hA.some, fun h ↦ (hd h).elim⟩
    choose α hα using h1
    refine ⟨α, Finset.ext fun p ↦ ?_⟩
    simp only [Finset.mem_image]
    constructor
    · intro hp
      exact ⟨p.1, ⟨p, hp, rfl⟩, S.fst_inj g hg (hα p.1 ⟨p.2, hp⟩) hp rfl⟩
    · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩
      exact hα q.1 ⟨q.2, hq⟩
  obtain ⟨α, hα⟩ := hex g hg
  obtain ⟨β, hβ⟩ := hex h hh
  rw [← hE] at hβ
  generalize g.image Prod.fst = E at hα hβ
  have hinj (α : D → A) : InjOn (fun d ↦ (d, α d)) (E : Set D) := fun x _ y _ h ↦
    congrArg Prod.fst h
  have hs : ∑ d ∈ E, (Finsupp.single (α d) (1 : ZMod 2) + Finsupp.single (β d) 1) = 0 := by
    ext a
    have h1 := congrArg (fun u : B (Space 𝓕) ↦ u (lim a)) hgh
    simp only [val_lim] at h1
    rw [hα, hβ, Finset.sum_image (hinj α), Finset.sum_image (hinj β)] at h1
    rw [Finset.sum_add_distrib, Finsupp.add_apply, Finsupp.finsetSum_apply,
      Finsupp.finsetSum_apply, h1]
    exact CharTwo.add_self_eq_zero _
  rw [hα, hβ]
  exact Finset.image_congr fun d hd ↦
    Prod.ext rfl (S.uniq E α β (hα ▸ hg) (hβ ▸ hh) hs d hd)

theorem isClosed_range : IsClosed (val '' S.P : Set (B (Space 𝓕))) := by
  classical
  refine ⟨fun u a ha ↦ ?_⟩
  let E : Finset D := u.support.preimage pt pt_injective.injOn
  let N : Finset A := u.support.preimage lim lim_injective.injOn
  have hE : ∀ᶠ d in 𝓕 a, d ∉ E := by
    filter_upwards [(Filter.eventually_all_finset E).2 fun d _ ↦ S.ne a d] with d hd h
    exact hd d h rfl
  filter_upwards [S.far a E N, hE] with d hd hdE
  rintro ⟨f, hf, hfu⟩
  have hu0 : u (pt d) = 0 := by
    by_contra h
    exact hdE (Finset.mem_preimage.2 (Finsupp.mem_support_iff.2 h))
  obtain ⟨w, hw⟩ := (val_pt_ne_zero hf).1 (by
    rw [hfu, Finsupp.add_apply, hu0, zero_add, e, Finsupp.single_eq_same]
    exact one_ne_zero)
  have hf' : f.erase (d, w) ∈ S.P := S.mono f hf _ (Finset.erase_subset _ _)
  have h1 : (val (f.erase (d, w)) : B (Space 𝓕)) = u + e (lim w) := by
    rw [← Finset.insert_erase hw, val_insert (Finset.notMem_erase _ _)] at hfu
    exact eq_add_iff.1 (add_right_cancel hfu)
  by_cases hwa : w = a
  · exact ha ⟨_, hf', hwa ▸ h1⟩
  · obtain ⟨h2, h3⟩ := hd w (S.inc_of_mem f hf _ hw) hwa
    have hu1 : u (lim w) = 0 := by
      by_contra h
      exact h2 (Finset.mem_preimage.2 (Finsupp.mem_support_iff.2 h))
    have h4 : (val (f.erase (d, w)) : B (Space 𝓕)) (lim w) ≠ 0 := by
      rw [h1, Finsupp.add_apply, hu1, zero_add, e, Finsupp.single_eq_same]
      exact one_ne_zero
    rw [val_lim] at h4
    obtain ⟨⟨s, w'⟩, hp, hpd⟩ := Finset.exists_ne_zero_of_sum_ne_zero h4
    have hww : w' = w := by
      by_contra h
      exact hpd (Finsupp.single_eq_of_ne (Ne.symm h))
    rw [hww] at hp
    refine h3 s ?_ (S.inc_of_mem _ hf' _ hp)
    have h5 := (val_pt_ne_zero hf').2 ⟨w, hp⟩
    rw [h1, Finsupp.add_apply, e, Finsupp.single_eq_of_ne pt_ne_lim, add_zero] at h5
    exact Finset.mem_preimage.2 (Finsupp.mem_support_iff.2 h5)

variable (S)

/-- The admissible sets as a subset of the space of finite sets. -/
def P' : Set (FinsetSpace 𝓕) := S.P

theorem isClosed_P' : IsClosed S.P' := by
  classical
  refine ⟨LocallyConstantRefinement.isOpen_iff.2 fun g hg a ↦ Eventually.of_forall fun d h ↦
    hg (S.mono _ h _ (Finset.subset_insert _ _))⟩

theorem isOpenEmbedding_val :
    IsOpenEmbedding (fun g : S.P' ↦ (val g.val.out : B (Space 𝓕))) := by
  classical
  have hinj : Injective (fun g : S.P' ↦ (val g.val.out : B (Space 𝓕))) := fun g h hgh ↦
    Subtype.ext (val_injOn (S := S) g.property h.property hgh)
  have hins : ∀ (g : Finset (D × A)) (a : A), ∀ᶠ d in 𝓕 a,
      (val (insert (d, a) g) : B (Space 𝓕)) = val g + e (lim a) + e (pt d) := fun g a ↦ by
    filter_upwards [(Filter.eventually_all_finset g).2 fun p _ ↦ S.ne a p.1] with d hd
    exact val_insert fun h ↦ hd _ h rfl
  refine .of_continuous_injective_isOpenMap ⟨fun U hU ↦ ?_⟩ hinj fun W hW ↦ ?_
  · refine isOpen_induced_iff.2 ⟨{g | g ∈ S.P' ∧ (val g.out : B (Space 𝓕)) ∈ U}, ?_, ?_⟩
    · refine LocallyConstantRefinement.isOpen_iff.2 fun g hg a ↦ ?_
      filter_upwards [S.insert_mem g hg.1 a, hins g a, hU (val g + e (lim a)) a (by
        change val g + e (lim a) + e (lim a) ∈ U
        rw [add_assoc, add_self, add_zero]
        exact hg.2)] with d h1 h2 h3
      refine ⟨h1, ?_⟩
      change (val (insert (d, a) g) : B (Space 𝓕)) ∈ U
      rw [h2]
      exact h3
    · ext g
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨g.property, h⟩⟩
  · obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hW
    rintro u a ⟨⟨g, hg⟩, hgV, hgu⟩
    have hgu' : (val g.out : B (Space 𝓕)) = u + e (lim a) := hgu
    filter_upwards [S.insert_mem g hg a, hins g a,
      LocallyConstantRefinement.isOpen_iff.1 hV g hgV a] with d h1 h2 h3
    refine ⟨⟨(insert (d, a) g : Finset (D × A)), h1⟩, h3, ?_⟩
    change (val (insert (d, a) g) : B (Space 𝓕)) = u + e (pt d)
    rw [h2, show (val g : B (Space 𝓕)) = u + e (lim a) from hgu', add_assoc u, add_self, add_zero]

include S in
/-- Each point has an open neighbourhood whose closure has locally constant refinements. -/
theorem exists_nhd (x : B (Space 𝓕)) :
    ∃ U : Set (B (Space 𝓕)), IsOpen U ∧ x ∈ U ∧ HasLCRefinements (closure U) := by
  let i : S.P' → B (Space 𝓕) := fun g ↦ x + val g.val.out
  have h0 : IsClosedEmbedding (fun g : S.P' ↦ (val g.val.out : B (Space 𝓕))) :=
    ⟨S.isOpenEmbedding_val.isEmbedding, by
      convert isClosed_range (S := S) using 1
      ext u
      exact ⟨fun ⟨g, hg⟩ ↦ ⟨g.val, g.property, hg⟩, fun ⟨g, hg, h⟩ ↦ ⟨⟨g, hg⟩, h⟩⟩⟩
  have h1 : IsOpenEmbedding i := (translate x).isOpenEmbedding.comp S.isOpenEmbedding_val
  have h2 : IsClosedEmbedding i := (translate x).isClosedEmbedding.comp h0
  refine ⟨range i, h1.isOpen_range, ⟨⟨(∅ : Finset (D × A)), S.empty_mem⟩, add_zero x⟩, ?_⟩
  rw [h2.isClosed_range.closure_eq]
  exact ((hasLCRefinements S.ne).of_isClosedEmbedding
    S.isClosed_P'.isClosedEmbedding_subtypeVal).of_isClosedEmbedding
      h2.isEmbedding.toHomeomorph.symm.isClosedEmbedding

end Data

end TopologyByExample.OpenProblems.Resolved.LocalBoolean
