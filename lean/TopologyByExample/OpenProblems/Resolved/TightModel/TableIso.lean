/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TableBits

/-!
# Isomorphic models agree on table traces

A finite set of rows visible at the common cut is fixed pointwise
and as a set. Test membership at such rows and nodes therefore
commutes with transport to the second model.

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

variable {I₀ : Index V D.allRows} {h : ZFSet.{u}}

/-- Transport evaluation of an internal function by an isomorphism. -/
theorem map_entry (N : IsoPair V θ K L h) (hf : f ∈ K)
    (hf' : ZFSet.IsFunc X Y f) (hg : IsFunction (apply h f)) (hx : x ∈ X) (hk : x ∈ K) :
    apply h (apply f x) = apply (apply h f) (apply h x) := by
  have hy := table_entry N.model₁ hf hf' hx hk
  have hp := (N.mem_iff (N.model₁.pair hk hy) hf).mp (CohenSymmetry.graph hf' hx)
  rw [N.map_pair hk hy] at hp
  exact (apply_eq_of_mem hg hp).symm

/-- A row with index below the cut is fixed. -/
theorem fixed_row (N : IsoPair V θ K L h) (hj : Indexed I₀ K)
    (he : apply h I₀.f = I₀.f) (ha : α ∈ aleph1In V) (hx : x ∈ D.rows α)
    (hl : x ∈ I₀.cut (Model.height V K)) : apply h x = x :=
  I₀.fixed N hj.index he (D.to_all ha hx) ((hj.cut_iff N.model₁ ha hx).mp hl)

/-- Agreement through the cut for a table and its isomorphic image. -/
theorem same_image (N : IsoPair V θ K L h) (hj : Indexed I₀ K)
    (hp : S.Prepared K) (he : apply h I₀.f = I₀.f)
    (ha : α ∈ Model.height V K) (hg : g ∈ S.tables α) (hk : g ∈ K)
    (hg' : apply h g ∈ S.tables α) :
    SameTable I₀ α (Model.height V K) g (apply h g) := by
  intro X hx hs t ht hd x hy hl
  have hα := (ZFSet.mem_inter.mp ha).2
  have hsub := ((mem_finSubsetsIn_iff (D.rows_mem hα)).mp hx).1
  have hX : X ⊆ K := fun _ h ↦ (hj.cut_iff N.model₁ hα (hsub h)).mp (hs h)
  have hxk := block_inside N.model₁ ha hx hX
  have hxe := fixed_block N ha hx hX
    fun _ h ↦ fixed_row N hj he hα (hsub h) (hs h)
  have htk := hp.early N.model₁ ht hd
  have hte := N.fix htk (TreePoset.node_hered (TreePoset.mem_trees.mpr ⟨D.tree, D.souslin⟩) ht)
  have hyk := (hj.cut_iff N.model₁ hα hy).mp hl
  have hye := fixed_row N hj he hα hy hl
  have hG := ((mem_funsIn (D.blocks_mem (trans aleph1In_mem hα)) (S.full hα).mem).mp hg).2
  have hG' := ((mem_funsIn (D.blocks_mem (trans aleph1In_mem hα)) (S.full hα).mem).mp hg').2
  have hm := N.mem_iff (N.model₁.pair htk hyk) (table_entry N.model₁ hk hG hx hxk)
  rwa [N.map_pair htk hyk, hte, hye, map_entry N hk hG (isFunction_of_isFunc hG') hx hxk,
    hxe] at hm

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
