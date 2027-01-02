/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerFlip
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerSchedule
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The lower-bound schedule of the full iteration

At each row use the single-bit changes on its new Cohen column. The embedding
into the full iteration fixes the codes and each flip fixes all conditions
which only use earlier indices. These rows cover the small sets of conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}}

open SplitCopy SplitCopy.Supported SplitOrder.Embed

variable {D : Memory M.carrier} {k : ZFSet.{u}} {hk : k ∈ D.I} (J : MainSystem D)

/-- The smaller system at each index supplies the required row. -/
theorem row (K : SmallSystem hk)
    (hfull : ∀ α, ∀ hα : α ∈ insert (fullFrame D).L (fullFrame D).L,
      Full ((cutFrame hk).poset K.book K.mem K.func α hα) (System.stage J hα)) :
    Nonempty (Row (System.supported J (ZFSet.mem_insert _ _)) k) := by
  have hα := ZFSet.mem_insert (fullFrame D).L (fullFrame D).L
  have h0 : ∅ ∈ (cutFrame hk).L := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨e, he⟩ := (hfull _ hα).exists_embedding
  obtain ⟨A, ha⟩ := symmetries J K hfull
  refine ⟨{
    Q := K.vertical.final
    final := e
    action := A
    K := ZFSet.prod (own D k) (aleph1In M.carrier)
    mem := prod_mem (own_mem hk) aleph1In_mem
    ξ := ZFSet.pair k ∅
    col := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h0⟩
    start := K.start.embedding hα h0
    turn := Zero.turn_embedding K (column_mem hk) ha
    fixed := ?_ }⟩
  intro p hp
  let S := System.supported J hα
  have hq : p ∈ K.vertical.final.P := by
    have hq' := S.on_mono memIndices_subset_own subset_rfl hp
    rwa [← System.small_eq_on J hk K hα] at hq'
  refine ⟨hq, he _ hq, fun n ↦ ?_⟩
  rw [ha _ _ hq]
  have hidx : codeIdx D (aleph1In M.carrier) p ⊆ D.memIndices k := (S.mem_on.mp hp).2.1
  exact Flip.fixed_single _ _ (trans D.memI hk) (empty_mem _) (zfNat_mem n)
    (own_subset hk) active_subset (Flip.sub (own_mem hk) (D.active_mem hk) hq)
    (fun h ↦ D.irrefl k (D.mem_memIndices.mp (hidx h)).2)

/-- The sequence of complete suborders gives the lower-bound schedule at aleph omega. -/
theorem scheduled_system (K : ∀ k, ∀ hk : k ∈ D.I, SmallSystem hk)
    (hfull : ∀ k, ∀ hk : k ∈ D.I, ∀ α, ∀ hα : α ∈ insert (fullFrame D).L (fullFrame D).L,
      Full ((cutFrame hk).poset (K k hk).book (K k hk).mem (K k hk).func α hα)
        (System.stage J hα)) :
    Scheduled J.vertical.final (alephOmegaIn M.carrier) :=
  scheduled (System.supported J (ZFSet.mem_insert _ _)) J.chain
    (fun k hk ↦ row J (K k hk) (hfull k hk))

assert_standard_axioms scheduled_system

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
