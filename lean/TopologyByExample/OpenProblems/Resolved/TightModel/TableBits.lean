/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.AllRows

/-!
# Transmission of the decisive tests by traces

Compare tables only on finite sets of earlier rows. Each entry is
read on earlier nodes and earlier tuples. These bits suffice for
the success predicate on the row of a token.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

variable (I₀ : Index V D.allRows)

/-- Agreement of two tables through a cut. -/
def SameTable (α δ f g : ZFSet.{u}) :=
  ∀ X ∈ D.blocks α, X ⊆ I₀.cut δ →
    ∀ t ∈ D.T, dom t ∈ δ → ∀ x ∈ D.rows α, x ∈ I₀.cut δ →
      (ZFSet.pair t x ∈ apply f X ↔ ZFSet.pair t x ∈ apply g X)

/-- All visible entries of one table are satisfied at every source on the level. -/
def Meets (δ z α g : ZFSet.{u}) :=
  ∀ X ∈ D.blocks α, X ⊆ I₀.cut δ →
    ∀ w ∈ level D.T δ, S.Satisfied (I₀.cut δ) δ α w (apply g X) z

/-- Trace agreement is an equivalence relation. -/
theorem same_equiv (α δ : ZFSet.{u}) : Equivalence (SameTable I₀ α δ) :=
  ⟨fun _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl,
    fun h _ h₁ h₂ _ h₃ h₄ _ h₅ h₆ ↦ (h _ h₁ h₂ _ h₃ h₄ _ h₅ h₆).symm,
    fun h h' _ h₁ h₂ _ h₃ h₄ _ h₅ h₆ ↦
      (h _ h₁ h₂ _ h₃ h₄ _ h₅ h₆).trans (h' _ h₁ h₂ _ h₃ h₄ _ h₅ h₆)⟩

/-- Agreement passes to smaller cuts. -/
theorem same_drop (h : γ ⊆ δ) (he : SameTable I₀ α δ f g) : SameTable I₀ α γ f g :=
  fun _ hx hs _ ht hd _ hy hu ↦ he _ hx (fun _ h' ↦ I₀.mono h (hs h')) _ ht (h hd)
    _ hy (I₀.mono h hu)

/-- Every witness for one table serves for an agreeing table. -/
theorem transmit (ha : α ∈ aleph1In V) (he : SameTable I₀ α δ f g) (hm : S.Meets I₀ δ z α f) :
    S.Meets I₀ δ z α g := by
  intro X hx hs w hw
  obtain ⟨u, hu, B, hb, hl, n, hn, h⟩ := hm X hx hs w hw
  have hU := ((mem_funsIn omega_mem (D.rows_mem ha)).mp hu).2
  refine ⟨u, hu, B, hb, hl, n, hn, fun k hk hnk ↦ ?_⟩
  obtain ⟨hi, d, hd, hed, hcd, hdw, hp⟩ := h k hk hnk
  have hy := apply_mem_codomain hU ((Indices.mem_pool.mp hb).2.1 hk)
  exact ⟨hi, d, hd, hed, hcd, hdw, (he _ hx hs d hd hed _ hy hi).mp hp⟩

/-- The chosen row at the model height meets every table of the submodel. -/
theorem meets (N : Model V θ K) (hj : Indexed I₀ K) (hm : S.Master K z)
    (ha : α ∈ Model.height V K) (hg : g ∈ S.tables α) (hk : g ∈ K) :
    S.Meets I₀ (Model.height V K) z α g := by
  intro X hx hs w hw
  have hα := (ZFSet.mem_inter.mp ha).2
  have hsub := ((mem_finSubsetsIn_iff (D.rows_mem hα)).mp hx).1
  have hxk := block_inside N ha hx (fun _ h ↦ (hj.cut_iff N hα (hsub h)).mp (hs h))
  have hG := ((mem_funsIn (D.blocks_mem (trans aleph1In_mem hα)) (S.full hα).mem).mp hg).2
  exact hj.by_cut N ha (hm.2 _ ha w hw _ (apply_mem_codomain hG hx)
    (table_entry N hk hG hx hxk))

/-- Rows at a high token give the required backward implication for a
block of projections from strictly earlier labels. -/
theorem back_of_tables (hm : Merging D.T) (ha : α ∈ γ) (hw : w ∈ level D.T γ)
    (hz : z ∈ D.rows γ) (hx : X ∈ D.blocks α) (hs : X ⊆ I₀.cut γ)
    (ht : t ∈ D.T) (hwt : replacePrefix (apply S.c α) w ⊆ t)
    (hh : ∀ g ∈ S.tables α, g ∈ K → S.Meets I₀ γ z α g) :
    S.Back K α t X (D.view (level D.T α) w z) :=
  S.back hm ha hw hz hx ht hwt fun g hg hk ↦ ⟨_, hh g hg hk X hx hs w hw⟩

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
