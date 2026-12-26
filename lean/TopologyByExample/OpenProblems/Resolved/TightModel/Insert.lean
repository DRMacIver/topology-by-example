/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Tolerant

/-!
# Stationary insertions in the promise forcing

The ordinal to be inserted is the submodel height. Above every
extension take a successful row long enough to see the entire label.
If the row fails on that label, its translation witnesses a ban
unless a later row succeeds.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K : ZFSet.{u}}

/-- All promises in the countable submodel tolerate the proposed label. -/
theorem tolerate (h : B.Thick) (H : Model V θ K) (hK : B.Ready K)
    (hx : ZFSet.pair s (Model.height V K) ∈ B.X) (hle : Model.height V K ⊆ dom s) :
    B.Extra K {ZFSet.pair s (Model.height V K)} := by
  have hs := (ZFSet.pair_mem_prod.mp (B.sub hx)).1
  intro p hp b u f a ht r hr hbr
  obtain ⟨-, hu, -, -, hl, hm⟩ := B.table.issued.mp
    ((B.table.forcing.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.2.2 _ ht)
  have hfit : Fits u s := fun v hv _ hi ↦ hle (B.short H hp ht v hv hi)
  obtain ⟨t, ht', hdt, hrt⟩ := B.souslin.2.2.2.2.1 _ hr _
    (union_mem_of_isOrdinal isOrdinal_aleph1In (B.souslin.isOrdinal_dom hr)
      (B.souslin.isOrdinal_dom hs)) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨d, hd, htd, z, hz, hf, ha⟩ := hm _ ht' (fun _ h ↦ hrt (hbr h))
  have hrd : r ⊆ d := fun _ h ↦ htd (hrt h)
  have hsd : dom s ⊆ dom d := fun i hi ↦ dom_sub htd
    (show i ∈ dom t by rw [hdt]; exact ZFSet.mem_union.mpr (.inr hi))
  by_contra hn
  have hbad (w : ZFSet.{u}) (hw : w ∈ B.T) (hdw : ∀ x ∈ d, x ∈ w)
      (z : ZFSet.{u}) (hz : z ∈ B.table.toScheme.sets) (hf : ZFSet.pair w z ∈ f)
      (ha : Avoid a p z) : ZFSet.pair s (Model.height V K) ∈ z := by
    by_contra h
    apply hn
    refine ⟨_, hw, fun _ h ↦ hdw _ (hrd h), _, hz, hf, ?_⟩
    intro x hx hxz
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact ha _ hx hxz
    exact (h (ZFSet.mem_singleton.mp hx ▸ hxz)).elim
  have hreject := hbad _ hd (fun _ h ↦ h) _ hz hf ha
  obtain ⟨-, -, hfit', e, -, heq⟩ :=
    B.read_rule (B.table.toScheme.mem_sets.mp hz).2 (hl _ hf)
  obtain ⟨-, y, hy, hmatch, -⟩ := B.mem_mask.mp (heq ▸ hreject)
  have hus := ((mem_finSubsetsIn_iff B.tree).mp hu).1
  obtain ⟨v, hv, rfl⟩ := (B.mem_targets hus hd hfit').mp hy
  have hvt := hus hv
  have hdom := hfit' _ hv
  have hy' := B.shifted hvt hd hdom
  have hsy := B.contains hs (by rw [B.shift_dom hvt hd hdom]; exact hsd) hmatch
  obtain ⟨c, hc, he, hcd⟩ := TreePoset.exists_restrict B.souslin hd
    (B.souslin.isOrdinal_dom hvt) hdom
  apply B.no_block h H hK hp ht hv hc he.symm hy'
  exact ⟨d, hd, fun _ h ↦ hcd h, fun _ h ↦ hrd (hbr h),
    (B.mem_changes hvt hd hy' hdom).mpr rfl, s, hs, hx, fun _ h ↦ hsy h,
    (B.mem_lengths hu hs).mpr hfit, hbad⟩

/-- A master that records the submodel height on a prescribed cone. -/
theorem insert_height (h : B.Thick) (H : Model V θ K) (hK : B.Ready K)
    (hp : p ∈ B.poset.P) (hpk : p ∈ K)
    (hx : ZFSet.pair s (Model.height V K) ∈ B.X) (hle : Model.height V K ⊆ dom s) :
    ∃ q, B.poset.Le q p ∧ ZFSet.pair s (Model.height V K) ∈ q ∧
      ∀ D ∈ K, D ⊆ B.poset.P → B.poset.IsDense D → ∃ r ∈ D, r ∈ K ∧ B.poset.Le q r :=
  B.insert_master H hK.poset hp hpk hx (B.tolerate h H hK hx hle)

end BranchLadder

end TopologyByExample.Forcing.TreePromises
