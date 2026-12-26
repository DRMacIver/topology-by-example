/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Block

/-!
# A club of admissible ordinals for each promise

If failures project to a stationary set, take one bound meeting
infinitely many of them. Change back to the source cone and take one
live row. Growth modulo finite sets contradicts rejection of every
one of the witnesses.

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

variable {c : ZFSet.{u}}

/-- Undo one translation. The source cone is recovered even for a
witness found strictly below the node t. -/
theorem undo (hv : v ∈ B.T) (hc : c ∈ B.T) (he : dom v = dom c)
    (ht : t ∈ B.T) (hyt : y ⊆ t) (h : ZFSet.pair y i ∈ B.bans p b u f a v c) :
    v ⊆ t ∧ b ⊆ replacePrefix c t ∧
    ∃ s ∈ B.T, s ⊆ t ∧ ZFSet.pair u s ∈ B.lengths ∧
      ∀ r ∈ B.T, replacePrefix c t ⊆ r → ∀ z ∈ B.table.toScheme.sets,
        ZFSet.pair r z ∈ f → Avoid a p z → ZFSet.pair s i ∈ z := by
  obtain ⟨hy, -, d, hd, hcd, hbd, hg, s, hs, -, hsy, hl, hf⟩ := B.mem_bans.mp h
  have hcd' : c ⊆ d := fun _ h ↦ hcd _ h
  have hle : dom v ⊆ dom d := he.symm ▸ dom_sub hcd'
  obtain rfl := (B.mem_changes hv hd hy hle).mp hg
  have hdr : d ⊆ replacePrefix c t := by
    have hc' : dom c ⊆ dom (replacePrefix v d) := by
      rw [B.shift_dom hv hd hle, ← he]
      exact hle
    exact (B.switch hv hc hd he hcd').symm ▸ B.shift_mono hy ht hyt hc hc'
  exact ⟨fun _ h ↦ hyt (prefix_sub _ _ h), fun _ h ↦ hdr (hbd _ h),
    _, hs, fun _ h ↦ hyt (hsy _ h), hl,
    fun r hr h ↦ hf _ hr (fun _ h' ↦ h (hdr h'))⟩

/-- A live row pulled back from above a fixed node covers all its
rejected ordinals in the bound with finitely many exceptions. -/
theorem finite_block (hu : u ∈ b3FinSubsetsIn V B.T) (hv : v ∈ u)
    (hc : c ∈ B.T) (he : dom v = dom c)
    (hl : B.table.toScheme.Legal u f) (hm : B.table.Live b f a p) (ht : t ∈ B.T) :
    Set.Finite {i | i ∈ aleph1In V ∧ ZFSet.pair t i ∈ B.A ∧
      ∃ y ∈ B.T, y ⊆ t ∧ ZFSet.pair y i ∈ B.bans p b u f a v c} := by
  by_contra hinf
  obtain ⟨j, -, -, y, -, hyt, hj⟩ := Set.Infinite.nonempty hinf
  have hvt := ((mem_finSubsetsIn_iff B.tree).mp hu).1 hv
  obtain ⟨hsub, hb, -⟩ := B.undo hvt hc he ht hyt hj
  have hle : dom c ⊆ dom t := he ▸ dom_sub hsub
  have hr := B.shifted hc ht hle
  obtain ⟨d, hd, hrd, z, hz, hf, ha⟩ := hm _ hr hb
  obtain ⟨-, -, hfit, e, he', hmask⟩ :=
    B.read_rule (B.table.toScheme.mem_sets.mp hz).2 (hl _ hf)
  have hdt := B.shifted hvt hd (hfit _ hv)
  have htd : t ⊆ replacePrefix v d := by
    have hle' : dom v ⊆ dom (replacePrefix c t) := by
      rw [B.shift_dom hc ht hle]
      exact dom_sub hsub
    exact (B.switch hc hvt ht he.symm hsub).symm ▸ B.shift_mono hr hd hrd hvt hle'
  apply hinf
  apply (((mem_finSubsetsIn_iff aleph1In_mem).mp he').2.union (B.inc _ ht _ hdt htd)).subset
  rintro i ⟨hi, hiA, y, -, hyt, h⟩
  obtain ⟨-, -, s, hs, hst, hlen, hban⟩ := B.undo hvt hc he ht hyt h
  have hsd : s ⊆ replacePrefix v d := fun _ h ↦ htd (hst h)
  have hds : dom s ⊆ dom d := by
    rw [← B.shift_dom hvt hd (hfit _ hv)]
    exact dom_sub hsd
  exact (B.reject_at hu hv hd hs ((B.mem_lengths hu hs).mp hlen) hds hsd
    (hmask ▸ hban _ hd hrd _ hz hf ha)).imp_right fun hn ↦ ⟨hi, hiA, hn⟩

/-- A club avoids every rejection for the prescribed pattern and
source prefix. -/
theorem ban_club (h : B.Thick) (hp : p ∈ B.poset.P) (hx : B.table.ticket b u f a ∈ p)
    (hv : v ∈ u) (hc : c ∈ B.T) (he : dom v = dom c) :
    ∃ C ∈ V, IsClubIn V C ∧ ∀ y ∈ B.T, ∀ i ∈ C, ¬ B.Block p b u f a v c y i := by
  obtain ⟨hb, hu, hf, ha, hl, hm⟩ := B.table.issued.mp
    ((B.table.forcing.mem_conds.mp hp).2.2.2 _ hx)
  have hvt := ((mem_finSubsetsIn_iff B.tree).mp hu).1 hv
  have hr := B.bans_mem (trans B.poset.P_mem hp) (trans B.tree hb)
    (trans B.table.supports hu) (trans B.table.families_mem hf)
    (trans B.table.toScheme.sets_mem ha) (trans B.tree hvt) (trans B.tree hc)
  by_contra hn
  obtain ⟨t, ht, ht'⟩ := h _ hr ZFSet.sep_subset (by
    intro y i hi
    obtain ⟨-, -, _, -, -, -, -, s, hs, hx, hy, -⟩ := B.mem_bans.mp hi
    exact ⟨s, hs, fun _ h ↦ hy _ h, hx⟩) (by
      constructor
      · intro i hi
        obtain ⟨_, hi⟩ := mem_ran.mp hi
        exact (B.mem_bans.mp hi).2.1
      intro C hC hcl
      by_contra h'
      apply hn
      refine ⟨_, hC, hcl, fun y hy i hi hf ↦ h' ⟨i, mem_ran.mpr
        ⟨y, B.mem_bans.mpr ⟨hy, hcl.1 hi, hf⟩⟩, hi⟩⟩)
  exact ht' (B.finite_block hu hv hc he hl hm ht)

end BranchLadder

end TopologyByExample.Forcing.TreePromises
