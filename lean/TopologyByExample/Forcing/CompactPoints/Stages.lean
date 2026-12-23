/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Code
public import TopologyByExample.Forcing.CompactPoints.Iterand
public import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer

/-!
# Two more reserved stages for omitted points

We use the iteration for free sequences and Souslin's hypothesis, and reserve the stages three and
four steps after each limit stage `α`. Let `C` be the relation between sets of natural numbers which
is guessed at the stage `α`. At the first of the two stages we use a poset after which some good
poset adds a free sequence for the relation described by `C`, and at the second stage we use such a
poset. At the remaining stages we use the iterands of a given iteration `A`.

* `withPoints B A`: the iterands at the stages other than the first three.
* `points B A`: the iteration.
* `points_fourth`, `points_fifth`, `points_free`: the iterands at the stages of the different kinds.
* `atStages_points`: properties of all iterands.
* `cofinally_points`: properties of the iterands of `A` hold at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect NamedOrder FarRelationRows
open RowHitting (TotallyProper)

/-! ### Small conditions -/

/-- Small sets remain small in generic extensions. -/
private theorem small_extend {M : CTM.{u}} (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    PartitionForcing.Small M.carrier ⊆ PartitionForcing.Small (M.extend P hG).carrier := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro x hx
  have hxM := trans PartitionForcing.small_mem hx
  have ht := tc_mem hxM
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨e, he, hi⟩ := PartitionForcing.small_size hx
  have h : HasInjectionIn (M.extend P hG).carrier (aleph1In M.carrier)
      (aleph1In (M.extend P hG).carrier) :=
    hasInjectionIn_of_subset (hs h1) (aleph1In_subset_of_subset hs)
  exact (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mpr ⟨hs hxM, _,
    aleph1In_mem_aleph2In, hasInjectionIn_trans (hs ht) (hs h1) aleph1In_mem ⟨e, hs he, hi⟩ h⟩

variable {M : CTM.{u}}

/-- The conditions of the chosen orders are small. -/
theorem supplies_choice_small (E : Choice M (Pairs M)) : Supplies E.orders.spec fun N Q ↦
    Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_of_form _ fun _ _ P _ _ hG _ _ _ _ _ _ hx ↦
    small_extend P hG (pairs_small (mem_orderPoset.mp hx).1)

/-! ### The stages -/

variable (M) in
/-- The stages which come three steps after a stage without a largest element. -/
def fourths : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ thirds M, γ ∈ β ∧ ∀ w ∈ β, w = γ ∨ w ∈ γ) (aleph2In M.carrier)

theorem fourths_mem : fourths M ∈ M.carrier := by
  have h := thirds_mem (M := M)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

theorem succ_mem_fourths {γ : ZFSet.{u}} (hs : insert γ γ ∈ aleph2In M.carrier) :
    insert γ γ ∈ fourths M ↔ γ ∈ thirds M := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨γ, h, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw⟩⟩)
  rintro ⟨γ', h, hγ, hm⟩
  exact eq_of_last hγ hm ▸ h

variable (M) in
/-- The stages which come four steps after a stage without a largest element. -/
def fifths : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ fourths M, γ ∈ β ∧ ∀ w ∈ β, w = γ ∨ w ∈ γ) (aleph2In M.carrier)

theorem fifths_mem : fifths M ∈ M.carrier := by
  have h := fourths_mem (M := M)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

theorem succ_mem_fifths {γ : ZFSet.{u}} (hs : insert γ γ ∈ aleph2In M.carrier) :
    insert γ γ ∈ fifths M ↔ γ ∈ fourths M := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨γ, h, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw⟩⟩)
  rintro ⟨γ', h, hγ, hm⟩
  exact eq_of_last hγ hm ▸ h

variable (M) in
/-- The stage is of none of the five reserved kinds. -/
def IsFree (β : ZFSet.{u}) : Prop :=
  (β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M) ∧ β ∉ fourths M ∧ β ∉ fifths M

/-- Five steps after a stage there is a stage of none of the five kinds. -/
theorem isFree_of_five {x : ZFSet.{u}}
    (h2 : insert (insert x x) (insert x x) ∈ aleph2In M.carrier) {y : ZFSet.{u}}
    (hy : y = insert (insert x x) (insert x x)) (h3 : insert y y ∈ aleph2In M.carrier)
    (h4 : insert (insert y y) (insert y y) ∈ aleph2In M.carrier) {z : ZFSet.{u}}
    (hz : z = insert (insert y y) (insert y y)) (h5 : insert z z ∈ aleph2In M.carrier) :
    IsFree M (insert z z) := by
  subst hy hz
  have key {w : ZFSet.{u}} (h : insert (insert (insert w w) (insert w w))
      (insert (insert w w) (insert w w)) ∈ aleph2In M.carrier)
      (h' : insert (insert w w) (insert w w) ∈ aleph2In M.carrier) :
      insert (insert (insert w w) (insert w w)) (insert (insert w w) (insert w w)) ∉ thirds M :=
    fun ht ↦ noLast_succ _ ((succ_succ_mem_thirds h).mp ht)
  refine ⟨⟨succ_notMem_limits, fun h ↦ noLast_succ _ ((succ_mem_nexts h5).mp h),
    key (w := insert (insert x x) (insert x x)) h5 h4⟩,
    fun h ↦ key (w := insert x x) h4 h3 ((succ_mem_fourths h5).mp h), fun h ↦ ?_⟩
  have h := (succ_mem_fourths h4).mp ((succ_mem_fifths h5).mp h)
  exact key (w := x) h3 h2 h

/-- Above each stage there is a stage which is of none of the five kinds. -/
theorem exists_isFree {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsFree M β := by
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have h1 := succ_mem hα
  have h2 := succ_mem h1
  have h3 := succ_mem h2
  have h4 := succ_mem h3
  have h5 := succ_mem h4
  exact ⟨_, h5, (hsub _).trans ((hsub _).trans ((hsub _).trans ((hsub _).trans (hsub _)))),
    isFree_of_five h2 rfl h3 h4 rfl h5⟩

/-! ### Earlier stages -/

private theorem definable_sUnion {V : Set ZFSet.{u}} [TransitiveModel V] :
    DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.sUnion (ρ 1) := by
  have h : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, x ∈ y) ∧ ∀ y ∈ ρ 1, ∀ x ∈ y, x ∈ ρ 0 := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun x ↦ ?_, fun h ↦ ?_⟩
  · exact ⟨fun hx ↦ ZFSet.mem_sUnion.mpr (h x hx), fun hx ↦
      let ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx; h' y hy x hxy⟩
  · rw [h]
    exact ⟨fun x hx ↦ ZFSet.mem_sUnion.mp hx, fun y hy x hx ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hx⟩⟩

/-- The stage two steps earlier. -/
def twoBack (β : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ZFSet.sUnion β)

/-- The stage three steps earlier. -/
def threeBack (β : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (twoBack β)

theorem twoBack_mem : ∀ β ∈ M.carrier, twoBack β ∈ M.carrier := fun _ h ↦
  sUnion_mem (sUnion_mem h)

theorem threeBack_mem : ∀ β ∈ M.carrier, threeBack β ∈ M.carrier := fun _ h ↦
  sUnion_mem (twoBack_mem _ h)

private theorem definable_sUnion_comp {t : ZFSet.{u} → ZFSet.{u}}
    (ht : ∀ β ∈ M.carrier, t β ∈ M.carrier)
    (h : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = t (ρ 1)) :
    DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.sUnion (t (ρ 1)) := by
  refine (DefinablePred.ex ((h.reindex (fun | 0 => 0 | _ => 2)).and
    (definable_sUnion.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨x, -, hx, h⟩
    change x = t (ρ 1) at hx
    change ρ 0 = ZFSet.sUnion x at h
    rwa [hx] at h
  · exact fun h ↦ ⟨_, ht _ (hρ 1), rfl, h⟩

theorem definable_twoBack :
    DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = twoBack (ρ 1) :=
  definable_sUnion_comp (t := ZFSet.sUnion) (fun _ h ↦ sUnion_mem h) definable_sUnion

theorem definable_threeBack :
    DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = threeBack (ρ 1) :=
  definable_sUnion_comp twoBack_mem definable_twoBack

/-! ### The iteration -/

variable (B : FarRelationRows.Book M) (A : CSIterSpec M (aleph2In M.carrier))

/-- The iterand which makes a free sequence possible, for the relation guessed three steps
earlier. -/
abbrev firstChoice : Choice M (Pairs M) :=
  choiceAt (pure_afterF pure_codedFreeF) B twoBack_mem definable_twoBack

/-- The iterand which adds a free sequence, for the relation guessed four steps earlier. -/
abbrev secondChoice : Choice M (Pairs M) :=
  choiceAt pure_codedFreeF B threeBack_mem definable_threeBack

/-- The iterands which add free sequences for omitted points at the stages of the fourth and fifth
kind. -/
def withPoints : CSIterSpec M (aleph2In M.carrier) :=
  mix (firstChoice B).orders.spec (mix (secondChoice B).orders.spec A fifths_mem) fourths_mem

/-- **The iteration.** -/
abbrev points : CSIterSpec M (aleph2In M.carrier) := withFree B (withTree B (withPoints B A))

variable {B A}

/-- Properties of both kinds of iterands. -/
theorem supplies_withPoints {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, IsPicIn N.carrier Q → TotallyProper N.carrier Q →
      Q.P ⊆ PartitionForcing.Small N.carrier → Φ N Q) (hA : Supplies A Φ) :
    Supplies (withPoints B A) Φ := by
  have key {E : Choice M (Pairs M)} (hE : Supplies E.orders.spec fun N Q ↦
      IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q) : Supplies E.orders.spec Φ :=
    fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ h _ _ (hE β hβ P ho Q h₁ h₂ h₃ K hK).1
      (hE β hβ P ho Q h₁ h₂ h₃ K hK).2 (supplies_choice_small E β hβ P ho Q h₁ h₂ h₃ K hK)
  exact supplies_mix _ (key (supplies_choiceAt _ B _ _))
    (supplies_mix _ (key (supplies_choiceAt _ B _ _)) hA)

theorem supplies_withPoints_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    Supplies (withPoints B A) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_withPoints (fun _ _ h _ _ ↦ h) hA

theorem supplies_withPoints_small
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) :
    Supplies (withPoints B A) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_withPoints (fun _ _ _ _ h ↦ h) hs

theorem allPic_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) : AllPic (points B A) :=
  allPic_withFree B (supplies_withTree_isPicIn (supplies_withPoints_isPicIn hA))

theorem small_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier) :
    (full (points B A)).P ⊆ PartitionForcing.Small M.carrier :=
  small_withFree B (supplies_withTree_isPicIn (supplies_withPoints_isPicIn hA)) hGCH

/-! ### The iterands at the stages of the different kinds -/

section Stages

variable (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
  (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) {β : ZFSet.{u}}
  (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M)

include hA hGCH hs h

/-- The iterand at a stage of the fourth kind is a copy of the iterand which makes a free sequence
possible. -/
theorem points_fourth (hf : β ∈ fourths M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := points B A) hβ) K) :
    ∃ π, IsCopy ((csIterStageQ M (points B A) hβ).eval hK)
      ((firstChoice B).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ)) π := by
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := FarQSetRows.exists_free_copy B
    (supplies_withPoints_isPicIn hA) hGCH (supplies_withPoints_small hs) hβ h hK
  simp only [withPoints, mix, ite_eq_left hf] at h₁ h₂ h₃
  exact ⟨π, (firstChoice B).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ h₁ h₂ h₃ hK ▸ C⟩

/-- The iterand at a stage of the fifth kind is a copy of the iterand which adds a free
sequence. -/
theorem points_fifth (hf : β ∉ fourths M) (hf' : β ∈ fifths M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := points B A) hβ) K) :
    ∃ π, IsCopy ((csIterStageQ M (points B A) hβ).eval hK)
      ((secondChoice B).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ)) π := by
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := FarQSetRows.exists_free_copy B
    (supplies_withPoints_isPicIn hA) hGCH (supplies_withPoints_small hs) hβ h hK
  simp only [withPoints, mix, ite_eq_right hf, ite_eq_left hf'] at h₁ h₂ h₃
  exact ⟨π, (secondChoice B).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _ h₁ h₂ h₃ hK ▸ C⟩

omit h in
/-- **The free stages.** Let `E` be an iteration which has the same iterand as `A` at a stage of
none of the five kinds. Then the iterand at this stage is a copy of a poset with all properties
supplied by `E`. -/
theorem points_free (h : IsFree M β) {E : CSIterSpec M (aleph2In M.carrier)}
    (hE : A.stageQP β = E.stageQP β ∧ A.stageQle β = E.stageQle β ∧ A.stageQone β = E.stageQone β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies E Φ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := points B A) hβ) K) :
    ∃ Q, Φ (M.extend _ hK) Q ∧ ∃ π, IsCopy ((csIterStageQ M (points B A) hβ).eval hK) Q π := by
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, hC⟩ := FarQSetRows.exists_free_copy B
    (supplies_withPoints_isPicIn hA) hGCH (supplies_withPoints_small hs) hβ h.1 hK
  simp only [withPoints, mix, ite_eq_right h.2.1, ite_eq_right h.2.2, hE.1, hE.2.1, hE.2.2]
    at h₁ h₂ h₃
  exact ⟨_, hΦ β hβ _ rfl Q h₁ h₂ h₃ K hK, hC⟩

end Stages

/-- **Arbitrarily late stages.** Let `E` be an iteration which has the same iterand as `A` at
arbitrarily late stages of none of the five kinds. Every property supplied by `E` which passes to
copies holds at arbitrarily late stages. -/
theorem cofinally_points_of_stages (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hGCH : GCHIn M.carrier)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)
    {E : CSIterSpec M (aleph2In M.carrier)}
    (hE : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsFree M β ∧
      A.stageQP β = E.stageQP β ∧ A.stageQle β = E.stageQle β ∧ A.stageQone β = E.stageQone β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies E Φ)
    (hc : PassesToCopies Φ) : Cofinally (points B A) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hf, hE⟩ := hE α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  obtain ⟨Q, hQ, π, C⟩ := points_free hA hGCH hs hβ hf hE hΦ hK
  exact hc _ _ _ _ C hQ

/-- Every property supplied by `A` which passes to copies holds at arbitrarily late stages. -/
theorem cofinally_points (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies A Φ)
    (hc : PassesToCopies Φ) : Cofinally (points B A) Φ :=
  cofinally_points_of_stages hA hGCH hs (fun _ hα ↦
    let ⟨β, hβ, h, hf⟩ := exists_isFree hα; ⟨β, hβ, h, hf, rfl, rfl, rfl⟩) hΦ hc

/-! ### Properties of all iterands -/

variable (B) in
/-- **All iterands of the iteration for free sequences have a property** if it holds for all totally
proper posets, and each iterand of `A` is totally proper or all its copies have the property. -/
theorem atStages_of_totallyProper {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q)
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ CopiesHave Φ N Q) (γ : ZFSet.{u})
    (hγ : γ ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (withFree B (withTree B A)) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withFree B (withTree B A)) hγ).eval hK) := by
  by_cases h1 : γ ∈ limits M
  · exact stage_limit (Φ := Φ) hγ hK (supplies_inf_totallyProper.mono fun N Q ↦ h N Q) h1
  by_cases h2 : γ ∈ nexts M
  · exact h _ _ (withFree_totallyProper hγ hK h1 h2)
  · exact stage_rest (Φ := Φ) hγ hK (supplies_copy_of h (supplies_mix _
      ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2) hA)) h1 h2

variable (B) in
/-- **All iterands of the iteration have a property** if it holds for all totally proper posets and
for all copies of the iterands of `A`. -/
theorem atStages_points {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) (hA : Supplies A (CopiesHave Φ))
    (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (points B A) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (points B A) hγ).eval hK) :=
  atStages_of_totallyProper B h (supplies_withPoints (fun _ _ _ h _ ↦ .inl h)
    (hA.mono fun _ _ h ↦ .inr h)) γ hγ K hK

end TopologyByExample.Forcing.CompactPoints
