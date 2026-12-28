/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Alternation
public import TopologyByExample.Forcing.LadderRows.Last
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Small copies of the ladder forcing

The colouring in a condition need not be hereditarily countable, but its graph lies in a
product of size `ℵ₁`. Thus the conditions belong to `H(ω₂)`. At every stage of an iteration
with small conditions over GCH we can use the copy on pairs of ordinals. It inherits the
isomorphism condition at heights off the index set of the ladder system, and the generic
extensions are the same.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration StageReflect FarRelationRows RowHitting
open SymmetricSystems PartitionForcing

/-- The conditions of the ladder forcing are hereditarily of size at most `ℵ₁`. -/
theorem conds_small {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}} :
    conds V x ⊆ PartitionForcing.Small V := by
  intro p hp
  obtain ⟨hpV, rfl | ⟨-, ⟨_, _, -, hg⟩, hc⟩⟩ := mem_conds.mp hp
  · exact small_empty
  refine small_countable hpV hc fun z hz ↦ ?_
  obtain ⟨f, hf, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hg.subset_cells hpV hz)
  have hs := hered_prod (aleph1_mem_hered (V := V)) omega_small
  obtain ⟨hfV, hsub⟩ := (mem_powersetIn (prod_mem (prod_mem aleph1In_mem omega_mem)
    omega_mem)).mp hf
  exact small_pair (small_subset hfV (hered_prod hs omega_small) hsub) (small_trans hs ha)

variable {M : CTM.{u}} {E L T : ZFSet.{u}} (S : System M.carrier E L)

/-- The iterand which uses the small copy of the forcing uniformising `L`. -/
abbrev System.smallSpec : CSIterSpec M (aleph2In M.carrier) :=
  (copyChoice (S.spec aleph2In_mem isOrdinal_aleph2In)).orders.spec

/-- Even the fallback order, used if a small copy does not exist, is totally proper. -/
theorem System.smallSpec_total :
    Supplies S.smallSpec fun N Q ↦ TotallyProper N.carrier Q :=
  supplies_copy_totallyProper (S.supplies_totallyProper _ _)

/-- The copy satisfies the isomorphism condition at the selected heights. -/
theorem System.smallSpec_picStep (hT : ∀ δ ∈ T, δ ∉ E) :
    Supplies S.smallSpec (PicStep M T) := by
  have h := supplies_copy_transfersPic (S.supplies_isPicOff aleph2In_mem isOrdinal_aleph2In hT ∅)
    (fun _ _ _ hp ht θ K₁ K₂ i H hx hi hδ ↦ ht _ _ _ _ H (hp _ _ _ _ H hx hi hδ))
    (fun _ _ h ↦ h.off _ _)
  exact (S.smallSpec_total.and h).mono fun _ _ hp ↦ ⟨hp.1.isProperIn, hp.2⟩

/-- Under the cardinal arithmetic of the initial segments the chosen order is a genuine copy,
and therefore uniformises the same colourings. -/
theorem System.uniformisesStep_of_smallSpec {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : CHStages A) (hGCH : GCHIn M.carrier)
    (hSm : (full A).P ⊆ PartitionForcing.Small M.carrier) {β : ZFSet.{u}}
    (h : SameStage A S.smallSpec β) (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := A) hβ) K) :
    UniformisesStep E L (M.extend _ hK) ((csIterStageQ M A hβ).eval hK) := by
  let R := S.spec aleph2In_mem isOrdinal_aleph2In
  obtain ⟨hcc, hs, hpw, -, h1, h2⟩ := stage_facts_of_chStages hA hGCH hSm hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ := R.stage_forced β hβ (poset (S := A) hβ) rfl
  have hr : Supplies R fun N P ↦ P.P ⊆ PartitionForcing.Small N.carrier :=
    S.supplies _ _ fun _ _ ↦ conds_small
  obtain ⟨π, C⟩ := exists_isCopy (A := R) hβ _ rfl hK hcc hs hpw h2 Q h₁ h₂
    (hr β hβ _ rfl Q h₁ h₂ h₃ K hK)
  rw [(copyChoice R).orders.eval_of_sameStage h hβ hK]
  intro f hf hc H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  rw [← he]
  exact S.supplies_uniformisesStep _ _ β hβ _ rfl Q h₁ h₂ h₃ K hK h1 f hf hc H' hH'

end TopologyByExample.Forcing.LadderPoset
