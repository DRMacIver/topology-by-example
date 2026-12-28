/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.CH
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Stages
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Early

/-!
# Bounding witness stages for countable tests

Given a definable relation between ordinal sequences in the last extension,
one later stage suffices to supply witnesses for every input at a given
stage for which a witness exists. The relation may have parameters available
only in the last model. This uses CH only in the intermediate models.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {α β x A : ZFSet.{u}} {R T : ZFSet.{u} → ZFSet.{u} → Prop}
  {hG : FinalGeneric S G}

/-- All stage sequences are sequences in the last extension. -/
theorem AtStage.last (h : AtStage hG α x) : x ∈ sequences hG := by
  obtain ⟨ha, hm, hf⟩ := h
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact (mem_funsIn omega_mem (hs aleph2In_mem)).mpr
    ⟨upTo_subset hG ha hm, widen hf (isOrdinal_aleph2In.isTransitive _ ha)⟩

/-- Stage sequences persist at every later stage. -/
theorem AtStage.mono (h : AtStage hG α x) (hb : β ∈ aleph2In M.carrier) (hs : α ⊆ β) :
    AtStage hG β x := by
  obtain ⟨ha, hm, hf⟩ := h
  exact ⟨hb, stage_mono hG ha hb hs hm, widen hf hs⟩

/-- The final sequence set belongs to the final model. -/
theorem sequences_mem (hG : FinalGeneric S G) :
    sequences hG ∈ (M.extend _ hG).carrier :=
  funsIn_mem omega_mem (subset_genericExtension _ hG.one_mem aleph2In_mem)

/-- The exact intermediate sequence sets are uniformly definable. -/
theorem definable_atStage (hG : FinalGeneric S G) :
    Definable2 (M.extend _ hG).carrier (AtStage hG) := by
  let W := (M.extend _ hG).carrier
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hd := definable_subsets hG (prod_mem omega_mem aleph2In_mem)
  have hf : Definable2 W (fun α x ↦ ZFSet.IsFunc ZFSet.omega α x) := by zfdef
  refine (hd.and hf).of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨⟨ha, -, hm⟩, h⟩
    exact ⟨ha, hm, h⟩
  rintro ⟨ha, hm, h⟩
  exact ⟨⟨ha, (widen h (isOrdinal_aleph2In.isTransitive _ ha)).1, hm⟩, h⟩

/-- The exact intermediate sequence set has final cardinality at most ℵ₁. -/
theorem small_stage (hG : FinalGeneric S G) (hc : CHIn M.carrier) (hp : AllPicOn S A)
    (ha : α ∈ aleph2In M.carrier) :
    HasInjectionIn (M.extend _ hG).carrier (funsIn (stage hG ha).carrier ZFSet.omega α)
      (aleph1In (M.extend _ hG).carrier) := by
  have hs := ground_subset hG ha
  have h1 : aleph1In (stage hG ha).carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ (generic_upTo hG ha)
  have h1' : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ hG
  obtain ⟨e, he, hi⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem ha
  have hα : HasInjectionIn (stage hG ha).carrier α (aleph1In (stage hG ha).carrier) := by
    rw [h1]
    exact ⟨_, hs he, hi⟩
  obtain ⟨g, hg, hj⟩ := hasInjectionIn_funsIn_omega_of_inj_aleph1
    (csIter_ch_on S hc hp ha (generic_upTo hG ha)) (hs (trans aleph2In_mem ha)) hα
  rw [h1', ← h1]
  exact ⟨_, upTo_subset hG ha hg, hj⟩

/-- A definable relation on stage indices that holds eventually in its second argument. -/
structure Eventual (hG : FinalGeneric S G) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Definability in the full extension. -/
  definable : Definable2 (M.extend _ hG).carrier R
  /-- A bound for each input stage. -/
  later : ∀ α ∈ aleph2In M.carrier, ∃ γ ∈ aleph2In M.carrier,
    ∀ β ∈ aleph2In M.carrier, γ ⊆ β → R α β

/-- Two stage requirements can be met simultaneously. -/
theorem Eventual.and (hr : Eventual hG R) (ht : Eventual hG T) :
    Eventual hG (fun α β ↦ R α β ∧ T α β) := by
  refine ⟨hr.definable.and ht.definable, fun α ha ↦ ?_⟩
  obtain ⟨u, hu, hu'⟩ := hr.later α ha
  obtain ⟨v, hv, hv'⟩ := ht.later α ha
  rcases (isOrdinal_aleph2In.mem hu).subset_total (isOrdinal_aleph2In.mem hv) with h | h
  · exact ⟨v, hv, fun β hb hs ↦ ⟨hu' β hb (fun _ hx ↦ hs (h hx)), hv' β hb hs⟩⟩
  exact ⟨u, hu, fun β hb hs ↦ ⟨hu' β hb hs, hv' β hb (fun _ hx ↦ hs (h hx))⟩⟩

/-- The witnesses for all the positive tests at the input stage are available at
the output stage. Truth of the test is evaluated in the last extension. -/
@[expose] def Supplies (hG : FinalGeneric S G) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (α β : ZFSet.{u}) : Prop :=
  ∀ x ∈ sequences hG, AtStage hG α x → (∃ y ∈ sequences hG, R x y) →
    ∃ y ∈ sequences hG, AtStage hG β y ∧ R x y

/-- There is a uniform bound on witness stages for all eligible sequences at a given
stage. In particular the bound applies even to relations with many possible witnesses. -/
theorem supplies (hG : FinalGeneric S G) (hc : CHIn M.carrier) (hp : AllPicOn S A)
    (hr : Definable2 (M.extend _ hG).carrier R) : Eventual hG (Supplies hG R) := by
  let W := (M.extend _ hG).carrier
  have hMW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hs := sequences_mem hG
  have hd := definable_atStage hG
  have h2 : aleph2In M.carrier ∈ W := hMW aleph2In_mem
  refine ⟨by unfold Supplies; zfdef [hr, hd], fun α ha ↦ ?_⟩
  let X := funsIn (stage hG ha).carrier ZFSet.omega α
  have ha' := ground_subset hG ha (trans aleph2In_mem ha)
  have hX : X ∈ W := upTo_subset hG ha (funsIn_mem omega_mem ha')
  let D (x β : ZFSet.{u}) := (∃ y ∈ sequences hG, R x y) →
    ∃ y ∈ sequences hG, AtStage hG β y ∧ R x y
  have hd' : Definable2 W D := by unfold D; zfdef [hr, hd]
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hX h2 hd' fun x _ ↦ by
    by_cases h : ∃ y ∈ sequences hG, R x y
    · obtain ⟨y, hy, hxy⟩ := h
      obtain ⟨β, hb, hy'⟩ := at_some_stage hG hp.proper hy
      exact ⟨β, hb, fun _ ↦ ⟨y, hy, hy', hxy⟩⟩
    exact ⟨_, aleph1In_mem_aleph2In, fun h' ↦ (h h').elim⟩
  have he : aleph2In W = aleph2In M.carrier := hp.alephNatIn_eq hc hG 2
  have hff' : ZFSet.IsFunc X (aleph2In W) f := he.symm ▸ hff
  obtain ⟨γ, hg, hbd⟩ := bound hX (small_stage hG hc hp ha) hf hff'
  rw [he] at hg
  refine ⟨γ, hg, fun β hb hgb x _ hx hy ↦ ?_⟩
  obtain ⟨ha0, hm, hfn⟩ := hx
  have hx' : x ∈ X := (mem_funsIn omega_mem ha').mpr ⟨hm, hfn⟩
  obtain ⟨y, hys, hy', hr'⟩ := hfs x hx' hy
  have hfb := hgb (hbd (mem_ran.mpr ⟨_, edge hff hx'⟩))
  exact ⟨y, hys, hy'.mono hb ((isOrdinal_aleph2In.mem hb).isTransitive _ hfb), hr'⟩

end TopologyByExample.Forcing.StageReflection
