/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Coordinate
public import TopologyByExample.Forcing.ProperIteration.Extension
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Isomorphic submodels for a countable support iteration

Fix countable elementary submodels `N₁`, `N₂` containing an iteration of length `ω₂`, and an
isomorphism `h` which fixes the common elements and maps `i ∈ N₁` to `j ∈ N₂`, where `N₁` and
`N₂` have the same elements below `i` and `j`. If every iterand satisfies the isomorphism
condition, each condition of `N₁` at a stage of `N₁` up to `i` has an extension which is generic
and moves the generic filters along `h` at all stages of `N₁` below `i`.

The successor step adapts the corresponding step for proper iterations written by Gemini
(Google's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- Every iterand of the iteration satisfies the isomorphism condition. -/
def AllPic {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : Prop :=
  ∀ γ (hγ : γ ∈ κ) (G : Set ZFSet.{u})
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγ)) G),
    IsPicIn (M.extend _ hG).carrier ((csIterStageQ M spec hγ).eval hG)

/-- An iteration whose iterands satisfy the isomorphism condition has proper iterands. -/
theorem AllPic.proper {M : CTM.{u}} {κ : ZFSet.{u}} {spec : CSIterSpec M κ} (h : AllPic spec) :
    CSIterAllProper M spec := by
  intro γ hγ G hG
  have : TransitiveModel (M.extend _ hG).carrier := (M.extend _ hG).model
  exact (h γ hγ G hG).proper

/-- The iterands at the stages of `N₁` below `i` satisfy the isomorphism condition for the liftings
of `h` to the generic extensions of `N₁` and `N₂`. -/
def LiftsPic {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (θ N₁ N₂ h i : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), γ ∈ i → γ ∈ N₁ → ∀ q,
    IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ q →
    ∀ G (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) G), q ∈ G →
    ∀ g', IsoPair (M.extend _ hG).carrier θ
      (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ G)
      (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₂ G) g' →
    (∀ σ ∈ N₁, IsName (csIterP M spec γ) σ → apply g' (val G σ) = val G (apply h σ)) →
      PicFor ((csIterStageQ M spec hγ).eval hG) θ
        (genericSubmodel (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) N₁ G) g'

/-- If all iterands satisfy the isomorphism condition, then they satisfy it for the lifted
isomorphisms. -/
theorem AllPic.lifts {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic spec)
    {θ N₁ N₂ h i : ZFSet.{u}} : LiftsPic spec θ N₁ N₂ h i :=
  fun γ hγ _ _ _ _ G hG _ g' H _ ↦ hAll γ hγ G hG θ _ _ g' H

/-- Two isomorphic countable elementary submodels containing an iteration of length `ω₂`. -/
structure Frame {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (θ N₁ N₂ h i j : ZFSet.{u}) : Prop where
  /-- The isomorphism. -/
  iso : IsoPair M.carrier θ N₁ N₂ h
  /-- The cardinal is large enough for the iteration. -/
  pow : powersetIn M.carrier (csIterP M spec (aleph2In M.carrier)) ∈ heredCardLtIn M.carrier θ
  /-- The iteration belongs to the first submodel. -/
  poset₁ : csIterP M spec (aleph2In M.carrier) ∈ N₁
  /-- The order of the iteration belongs to the first submodel. -/
  order₁ : csIterLe M spec (aleph2In M.carrier) ∈ N₁
  /-- The iteration belongs to the second submodel. -/
  poset₂ : csIterP M spec (aleph2In M.carrier) ∈ N₂
  /-- The order of the iteration belongs to the second submodel. -/
  order₂ : csIterLe M spec (aleph2In M.carrier) ∈ N₂
  /-- The isomorphism fixes the common elements. -/
  fix : ∀ x ∈ N₁, x ∈ N₂ → apply h x = x
  /-- The submodels have the same elements below `i` and `j`. -/
  init : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j)
  /-- The first ordinal is below `ω₂`. -/
  left : i ∈ aleph2In M.carrier
  /-- The second ordinal is below `ω₂`. -/
  right : j ∈ aleph2In M.carrier
  /-- The ordinals are different. -/
  lt : i ∈ j
  /-- The first ordinal belongs to the first submodel. -/
  left_mem : i ∈ N₁
  /-- The second ordinal belongs to the second submodel. -/
  right_mem : j ∈ N₂
  /-- The isomorphism maps the first ordinal to the second. -/
  map : apply h i = j

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)}
  {θ N₁ N₂ h i j : ZFSet.{u}}

/-- The conclusion of an inequality of conditions at one coordinate. -/
theorem coord_of_le {κ : ZFSet.{u}} {spec : CSIterSpec M κ} {δ v w : ZFSet.{u}} (hδ : δ ∈ κ)
    (hδ1 : insert δ δ ∈ insert κ κ) (hv : IsFunction v) (hw : IsFunction w)
    (hle : (csIterPoset M spec hδ1).Le (restrict v (insert δ δ)) (restrict w (insert δ δ)))
    (hd : δ ∈ dom w) : δ ∈ dom v ∧
      ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hδ)) (restrict v δ)
        (opairName ∅ (apply v δ) (apply w δ)) (csIterStageQ M spec hδ).qLe := by
  have hs : δ ∈ insert δ δ := ZFSet.mem_insert _ _
  obtain ⟨-, -, hsub, hc⟩ := (csIterPoset_le_iff spec hδ1).mp hle
  have hd' : δ ∈ dom (restrict w (insert δ δ)) := by
    rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hd, hs⟩
  have hdv := (ZFSet.mem_inter.mp (dom_restrict (f := v) ▸ hsub hd')).1
  refine ⟨hdv, ?_⟩
  have := hc δ hs hd'
  rwa [restrict_restrict_of_subset (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx),
    apply_restrict hv hdv hs, apply_restrict hw hd hs] at this

namespace Frame

variable (F : Frame spec θ N₁ N₂ h i j)

include F

/-- The index `i` is an ordinal. -/
theorem ord_i : ZFSet.IsOrdinal i := isOrdinal_aleph2In.mem F.left

/-- Stages below `i` are stages of the iteration. -/
theorem idx {γ : ZFSet.{u}} (hγ : γ ∈ i) : γ ∈ aleph2In M.carrier :=
  isOrdinal_aleph2In.isTransitive _ F.left hγ

/-- Stages below `i` in the first submodel belong to the second. -/
theorem mem₂ {γ : ZFSet.{u}} (hγ : γ ∈ i) (hN : γ ∈ N₁) : γ ∈ N₂ := ((F.init γ).mp ⟨hN, hγ⟩).1

/-- Successors of stages of the submodel below `i` are below `i`. -/
theorem succ_mem {γ : ZFSet.{u}} (hγ : γ ∈ i) (hN : γ ∈ N₁) :
    insert γ γ ∈ i ∧ insert γ γ ∈ N₁ := by
  have := M.model
  have h2 := F.idx hγ
  have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ y ∈ ρ 0, y = ρ 1 ∨ y ∈ ρ 1) ∧ ρ 1 ∈ ρ 0 ∧ ∀ y ∈ ρ 1, y ∈ ρ 0) :=
    (PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
      ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1)))
  have hsN : insert γ γ ∈ N₁ :=
    (csIter_reflect_succ_ord spec F.iso.mem F.iso.regular F.iso.omega F.iso.left h2 hN).2
  refine ⟨?_, hsN⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (F.ord_i.mem hγ)) F.ord_i
    with hlt | he | hgt
  · exact hlt
  · exfalso
    have ht := (F.iso.transfer hS (ρ := fun | 0 => insert γ γ | _ => γ)
      (by rintro (_ | _) <;> assumption)).mp ⟨fun _ hz ↦ ZFSet.mem_insert_iff.mp hz,
        ZFSet.mem_insert _ _, fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz⟩
    simp only [F.fix γ hN (F.mem₂ hγ hN), he, F.map] at ht
    have hj : j = i := by
      rw [← he]
      ext z
      rw [ZFSet.mem_insert_iff]
      exact ⟨ht.1 z, fun hz ↦ hz.elim (fun h ↦ h ▸ ht.2.1) (ht.2.2 z)⟩
    exact ZFSet.mem_irrefl i (hj ▸ F.lt)
  · exfalso
    rcases ZFSet.mem_insert_iff.mp hgt with he | hlt
    · exact ZFSet.mem_irrefl i (he ▸ hγ)
    · exact ZFSet.mem_irrefl i (F.ord_i.isTransitive _ hγ hlt)

/-- The stage `α` of the iteration belongs to the first submodel. -/
theorem stage₁ {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hN : α ∈ N₁) : csIterP M spec α ∈ N₁ ∧ csIterLe M spec α ∈ N₁ ∧
      powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ :=
  csIter_reflect_stage spec F.iso.mem F.iso.regular (ZFSet.mem_insert _ _) F.pow F.iso.left
    F.poset₁ F.order₁ hα (csIter_subset_kappa spec hα) hN

/-- The stage `α` of the iteration belongs to the second submodel. -/
theorem stage₂ {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hN : α ∈ N₂) : csIterP M spec α ∈ N₂ ∧ csIterLe M spec α ∈ N₂ ∧
      powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ :=
  csIter_reflect_stage spec F.iso.mem F.iso.regular (ZFSet.mem_insert _ _) F.pow F.iso.right
    F.poset₂ F.order₂ hα (csIter_subset_kappa spec hα) hN

/-- The isomorphism fixes the stages of the iteration below `i` which belong to the submodel. -/
theorem fix_stage {γ : ZFSet.{u}} (hγ : γ ∈ i) (hN : γ ∈ N₁) :
    apply h (csIterP M spec γ) = csIterP M spec γ ∧
      apply h (csIterLe M spec γ) = csIterLe M spec γ := by
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (F.idx hγ)
  have h₁ := F.stage₁ hi hN
  have h₂ := F.stage₂ hi (F.mem₂ hγ hN)
  exact ⟨F.fix _ h₁.1 h₂.1, F.fix _ h₁.2.1 h₂.2.1⟩

/-- The isomorphism commutes with restrictions to a common stage. -/
theorem map_restrict {γ a : ZFSet.{u}} (hγ : γ ∈ i) (hN : γ ∈ N₁) (ha : a ∈ N₁) :
    restrict a γ ∈ N₁ ∧ apply h (restrict a γ) = restrict (apply h a) γ := by
  have := M.model
  have hm {N x} (hN : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
      (hx : x ∈ N) : x ∈ M.carrier :=
    ((mem_heredCardLtIn F.iso.mem F.iso.regular.1).mp (hN.2.2.1 hx)).1
  have h₁ := elemSubmodel_restrict_mem F.iso.mem F.iso.regular F.iso.left ha hN
    (hm F.iso.left ha) (hm F.iso.left hN)
  have hγ₂ := F.mem₂ hγ hN
  have h₂ := elemSubmodel_restrict_mem F.iso.mem F.iso.regular F.iso.right (F.iso.image ha) hγ₂
    (hm F.iso.right (F.iso.image ha)) (hm F.iso.right hγ₂)
  refine ⟨h₁, ?_⟩
  have he := (isMemIso_apply_and_restrict F.iso.mem F.iso.regular F.iso.left F.iso.right
    F.iso.iso).2 a ha γ hN h₁ (by rwa [F.fix γ hN hγ₂])
  rwa [F.fix γ hN hγ₂] at he

/-- Every element of the domain of the image of a condition below `i` or `j` belongs to the
first submodel and to the domain of the condition. -/
theorem dom_image {a δ : ZFSet.{u}} (ha : a ∈ N₁)
    (haP : a ∈ csIterP M spec (aleph2In M.carrier))
    (hδ : δ ∈ dom (apply h a)) (hj : δ ∈ j) : δ ∈ N₁ ∧ δ ∈ i ∧ δ ∈ dom a := by
  have := M.model
  have h2 := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hPf := F.fix _ F.poset₁ F.poset₂
  have hha : apply h a ∈ (csIterPoset M spec h2).P := by
    change _ ∈ csIterP M spec _
    rw [← hPf]
    exact (F.iso.iso.2 a ha _ F.poset₁).mp haP
  have hS := (mem_csIterP spec h2).mp hha
  have hδ₂ : δ ∈ N₂ := elemSubmodel_dom_subset F.iso.mem F.iso.regular F.iso.omega F.iso.right
    (F.iso.image ha) hS.1 hS.2.2.2.1 hδ
  obtain ⟨hδ₁, hi⟩ := (F.init δ).mpr ⟨hδ₂, hj⟩
  refine ⟨hδ₁, hi, ?_⟩
  have hv := elemSubmodel_apply_mem F.iso.mem F.iso.regular F.iso.right.2.2 (F.iso.image ha) hδ₂
    hS.2.1 hδ
  obtain ⟨v, hv₁, hve⟩ := F.iso.preimage hv
  have hp := pair_apply_mem hS.2.1 hδ
  rw [← hve, ← F.fix δ hδ₁ hδ₂] at hp
  exact mem_dom.mpr ⟨v, ((isMemIso_apply_and_restrict F.iso.mem F.iso.regular F.iso.left
    F.iso.right F.iso.iso).1 a ha δ hδ₁ v hv₁).mpr hp⟩

/-- Images of conditions at a common stage are conditions at that stage. -/
theorem map_cond {γ a : ZFSet.{u}} (hγ : γ ∈ i) (hN : γ ∈ N₁) (ha : a ∈ N₁)
    (haP : a ∈ csIterP M spec γ) : apply h a ∈ csIterP M spec γ := by
  rw [← (F.fix_stage hγ hN).1]
  exact (F.iso.iso.2 a ha _ (F.stage₁ (ZFSet.mem_insert_of_mem _ (F.idx hγ)) hN).1).mp haP

end Frame

end TopologyByExample.Forcing.ProperIteration
