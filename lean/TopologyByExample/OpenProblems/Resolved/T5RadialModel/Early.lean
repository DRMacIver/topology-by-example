/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Read
import TopologyByExample.Forcing.CreatureTower.Selective
import TopologyByExample.Forcing.Proper.CountableCover
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Continuity of the sets of ordinal sequences at high cofinality

In a proper iteration, a countable sequence of smaller ordinals at a
limit of uncountable cofinality belongs to an earlier stage. First cover
its range by a ground countable set, then apply the countable support
theorem to the graph.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {x α β δ : ZFSet.{u}}

omit [TransitiveModel V] [TransitiveModel W] in
/-- Countable bounds in the larger model suffice in the smaller one. -/
theorem HighLimit.down (h : HighLimit W δ) (hs : V ⊆ W) : HighLimit V δ := by
  refine ⟨h.1, fun C hc hd hi ↦ h.2 C (hs hc) hd ?_⟩
  obtain ⟨f, hf, hi⟩ := hi
  exact ⟨f, hs hf, hi⟩

/-- Regularity gives the required bounds at the full iteration length. -/
theorem high_aleph2 (V : Set ZFSet.{u}) [TransitiveModel V] : HighLimit V (aleph2In V) := by
  refine ⟨isLimitOrdinal_aleph2In, fun C hc hd hi ↦
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hc hd ?_⟩
  exact hasInjectionIn_trans hc omega_mem aleph1In_mem hi
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- Change the target of a function by checking just its range. -/
theorem retarget {a : ZFSet.{u}} (hf : ZFSet.IsFunc a α x) (h : ran x ⊆ β) :
    ZFSet.IsFunc a β x := by
  refine ⟨fun z hz ↦ ?_, hf.2⟩
  obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, h (mem_ran.mpr ⟨_, hz⟩)⟩

/-- Increase the target of a function. -/
theorem widen {a : ZFSet.{u}} (hf : ZFSet.IsFunc a α x) (h : α ⊆ β) :
    ZFSet.IsFunc a β x := by
  refine retarget hf fun y hy ↦ ?_
  obtain ⟨_, hi, rfl⟩ := value hf hy
  exact h (apply_mem_codomain hf hi)

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A sequence at an arbitrary stage of high cofinality has both range
and support inside one earlier stage. -/
theorem early (hp : CSIterAllProper M S)
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hK : IsGeneric (csIterPoset M S hδ) G) (hl : HighLimit M.carrier δ)
    (hx : x ∈ (M.extend _ hK).carrier) (hf : ZFSet.IsFunc ZFSet.omega δ x) :
    ∃ α ∈ δ, ZFSet.IsFunc ZFSet.omega α x ∧
      x ∈ genericExtension M.carrier (csIterP M S α) (upTo (S := S) α G) := by
  have hd := csIter_mem_M S hδ
  have hr : ran x ⊆ δ := by
    intro y hy
    obtain ⟨i, hi, rfl⟩ := value hf hy
    exact apply_mem_codomain hf hi
  have hpr := csIter_isProper_of_shelahIH S hδ (csIter_shelah_extension S hp hδ)
  obtain ⟨B, hb, hc, hrb⟩ := proper_countable_cover M _ hpr hK hd (ran_mem hx) hr
    (hasInjectionIn_ran_of_func omega_mem hx hf)
  have hbd := inter_mem hb hd
  have hbc := isCountableIn_of_subset hbd hb (fun _ hz ↦ (ZFSet.mem_inter.mp hz).1) hc
  have hxa := retarget hf (β := B ∩ δ) fun y hy ↦ ZFSet.mem_inter.mpr ⟨hrb hy, hr hy⟩
  obtain ⟨C, hC, hcc, hcd, hread⟩ := CreatureTower.exists_countable_support hp hK
    (prod_mem omega_mem hbd) (isCountableIn_prod omega_mem hbd isCountableIn_omega hbc)
    hx hxa.1
  obtain ⟨α, ha, hbnd⟩ := hl.2 _ (union_mem hbd hC) (fun y hy ↦ by
    rcases ZFSet.mem_union.mp hy with h | h
    exacts [(ZFSet.mem_inter.mp h).2, hcd h]) (isCountableIn_union hbd hC hbc hcc)
  exact ⟨_, ha, widen hxa (fun _ hy ↦ hbnd (ZFSet.mem_union.mpr (.inl hy))),
    hread α (ZFSet.mem_insert_of_mem _ (csIter_subset_kappa S hδ ha))
      (hl.1.1.isTransitive _ ha) (fun _ hy ↦ hbnd (ZFSet.mem_union.mpr (.inr hy)))⟩

variable (hG : FinalGeneric S G)

private theorem nested (hα : α ∈ aleph2In M.carrier) (hδ : δ ∈ aleph2In M.carrier)
    (h : α ⊆ δ) :
    upTo (S := S) α (upTo (S := S) δ G) = upTo (S := S) α G := by
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hs := csIterP_mono S (trans h2 hα) (trans h2 hδ) h
  exact Set.ext fun _ ↦ ⟨fun hp ↦ ⟨hp.1, hp.2.2⟩, fun hp ↦ ⟨hp.1, hs hp.1, hp.2⟩⟩

/-- Earlier stage models are nested. -/
theorem stage_mono (hα : α ∈ aleph2In M.carrier) (hδ : δ ∈ aleph2In M.carrier)
    (h : α ⊆ δ) : (stage hG hα).carrier ⊆ (stage hG hδ).carrier := by
  have hs := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hδ) h).genericExtension_subset (upTo (S := S) δ G)
  rw [csIterInclEmbedding_preimage] at hs
  change genericExtension M.carrier (csIterP M S α) (upTo (S := S) α (upTo (S := S) δ G)) ⊆
    (stage hG hδ).carrier at hs
  rwa [nested hα hδ h] at hs

/-- The sequences of smaller ordinals present at a stage, including their stage bound. -/
@[expose] def AtStage (hG : FinalGeneric S G) (α x : ZFSet.{u}) : Prop :=
  ∃ hα : α ∈ aleph2In M.carrier, x ∈ (stage hG hα).carrier ∧ ZFSet.IsFunc ZFSet.omega α x

/-- The complete set of ordinal sequences in the last extension. -/
noncomputable abbrev sequences (hG : FinalGeneric S G) :=
  funsIn (M.extend _ hG).carrier ZFSet.omega (aleph2In M.carrier)

/-- Every final sequence belongs to an earlier stage. -/
theorem at_some_stage (hp : CSIterAllProper M S) (hx : x ∈ sequences hG) :
    ∃ α ∈ aleph2In M.carrier, AtStage hG α x := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨hm, hf⟩ := (mem_funsIn omega_mem (hs aleph2In_mem)).mp hx
  obtain ⟨α, ha, hf', hx'⟩ := early hp _ hG (high_aleph2 M.carrier) hm hf
  exact ⟨α, ha, ha, hx', hf'⟩

/-- A sequence present at a high limit occurs earlier. -/
theorem at_earlier_stage (hp : CSIterAllProper M S) (hl : HighLimit M.carrier δ)
    (hx : AtStage hG δ x) : ∃ α ∈ δ, AtStage hG α x := by
  obtain ⟨hδ, hm, hf⟩ := hx
  obtain ⟨α, ha, hf', hx'⟩ := early hp _ (generic_upTo hG hδ) hl hm hf
  have hα := isOrdinal_aleph2In.isTransitive _ hδ ha
  rw [nested hα hδ (hl.1.1.isTransitive _ ha)] at hx'
  exact ⟨α, ha, hα, hx', hf'⟩

end TopologyByExample.Forcing.StageReflection
