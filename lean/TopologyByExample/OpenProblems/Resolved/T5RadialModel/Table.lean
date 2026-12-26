/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reflect
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Reflection of a table of incidences together with countable tests

Restrict a single ground table of deciding antichains to successively
larger sets of rows. At a limit closed under the support bounds all these
decisions can be read at once. The support calculation adapts
`ProperIteration.exists_stage_of_subset`, written by Claude under the
direction of David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {δ a A F B : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {hG : FinalGeneric S G}

/-- The row and column indices of the incidence table up to a given row bound. -/
@[expose] noncomputable def cells (M : CTM.{u}) (α : ZFSet.{u}) :=
  ZFSet.prod α (aleph1In M.carrier)

private theorem cells_mono {α β : ZFSet.{u}} (h : α ⊆ β) : cells M α ⊆ cells M β := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨h hx, hy⟩

private theorem cells_small (ha : a ∈ aleph2In M.carrier) :
    HasInjectionIn M.carrier (cells M a) (aleph1In M.carrier) := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ha' := trans (aleph2In_mem (M := M.carrier)) ha
  exact hasInjectionIn_trans (prod_mem ha' h1) (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map ha' h1 h1 h1 (hasInjectionIn_of_mem_cardSuccIn h1 ha)
      (hasInjectionIn_refl h1))
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)

private theorem supported (hG : FinalGeneric S G) (hc : CHIn M.carrier)
    (hp : AllPicOn S A) (hF : F ∈ M.carrier)
    (hf : ZFSet.IsFunc (cells M (aleph2In M.carrier))
      (antichainsIn M.carrier (csIterPoset M S (ZFSet.mem_insert _ _))) F) :
    Eventual hG (fun α β ↦ ∀ i ∈ α, ∀ j ∈ aleph1In M.carrier, ∀ D ∈ ran F,
      ZFSet.pair (ZFSet.pair i j) D ∈ F → ∀ p ∈ D, ∀ k ∈ dom p, k ∈ β) := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h1' := hs h1
  have hF' := hs hF
  have hr := hs (ran_mem hF)
  refine ⟨by zfdef, fun α ha ↦ ?_⟩
  have haM : cells M α ∈ M.carrier := prod_mem (trans h2 ha) h1
  have hrM := restrict_mem hF haM
  have hrF := CohenSymmetry.restrict_func hf (cells_mono (isOrdinal_aleph2In.isTransitive _ ha))
  have hD {z} (hz : z ∈ cells M α) :=
    (mem_antichainsIn P).mp (apply_mem_codomain hrF hz)
  obtain ⟨γ, hg, hsup⟩ := csIter_exists_stage_containing S (sUnion_mem (ran_mem hrM))
    (fun p h ↦ by
      obtain ⟨D, hd, hpd⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨i, hi, rfl⟩ := value hrF hd
      exact (hD hi).2.1 hpd)
    (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In omega_subset_aleph1In
      haM (cells_small ha) hrM (isFunction_of_isFunc hrF) (dom_eq_of_isFunc hrF)
      fun i hi ↦ hp.aleph2CC hc _ (hD hi).1 (hD hi).2)
  refine ⟨γ, hg, fun β _ hgb i hi j hj D _ hD' p hpd k hk ↦ ?_⟩
  have hdom : ZFSet.pair i j ∈ cells M α := ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  have hmem := mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨hD', hdom⟩⟩
  have hps := hsup (ZFSet.mem_sUnion.mpr ⟨D, hmem, hpd⟩)
  exact hgb (((mem_csIterP_raw S (trans h2 hg)).mp hps).2.2.1 hk)

/-- A single reflection point works simultaneously for any additional eventual condition
and the table restricted to the rows of that stage. -/
theorem reflect_table (hG : FinalGeneric S G) (hc : CHIn M.carrier) (hp : AllPicOn S A)
    (ha : a ∈ aleph2In M.carrier) (hr : Eventual hG R)
    (hB : B ∈ (M.extend _ hG).carrier) :
    ∃ δ, a ∈ δ ∧ ∃ hδ : Reflects hG δ R,
      B ∩ cells M δ ∈ (stage hG hδ.index).carrier := by
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨σ, hσ, hn, rfl⟩ := hB
  obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M P (prod_mem h2 h1) hσ hn
  obtain ⟨hm, hf⟩ := (mem_funsIn (prod_mem h2 h1) (antichainsIn_mem P)).mp hF
  obtain ⟨δ, hd, hs⟩ := (hr.and (supported hG hc hp hm hf)).reflect hc hp ha
  refine ⟨δ, hd, hs.split.1, ?_⟩
  have hδ := hs.index
  have hK := generic_upTo hG hδ
  have hdM := trans h2 hδ
  have hdm : cells M δ ∈ M.carrier := prod_mem hdM h1
  have hsub := cells_mono (M := M) (isOrdinal_aleph2In.isTransitive _ hδ)
  have hrf := CohenSymmetry.restrict_func hf hsub
  have hms := ground_subset hG hδ
  refine mem_of_nice_support (hms hdm) (hms (restrict_mem hm hdm)) hrf
    (genericSet_mem_genericExtension _ hK.toIsFilter) (G := G)
    (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) (fun x hx ↦ ?_) (fun p h ↦ ?_)
  · rw [ZFSet.mem_inter, and_iff_left hx, apply_restrict (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ hsub hx) hx]
    exact hv x (hsub hx) _ hG
  obtain ⟨D, hrD, hpd⟩ := ZFSet.mem_sUnion.mp h
  obtain ⟨z, hz⟩ := mem_ran.mp hrD
  obtain ⟨hzF, hzd⟩ := pair_mem_restrict.mp hz
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hzd
  obtain ⟨α, -, hi', β, hb, _, hu⟩ := hs.pairs i hi
  have hbnd := hu i hi' j hj D (mem_ran.mpr ⟨_, hzF⟩) hzF p hpd
  rw [mem_genericSet hK.subset]
  refine ⟨fun hg ↦ ⟨?_, hg⟩, And.right⟩
  obtain ⟨hpm, hpf, -, hpc, hpa⟩ := (mem_csIterP_raw S h2).mp (hG.subset hg)
  exact (mem_csIterP_raw S hdM).mpr
    ⟨hpm, hpf, fun k hk ↦ hs.high.1.1.isTransitive _ hb (hbnd k hk), hpc, hpa⟩

end TopologyByExample.Forcing.StageReflection
