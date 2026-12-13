/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid.Codes

/-!
# Avoiding maps between two points over one label

The pairs of heights for which a closed relation has the required singleton
section are nowhere dense. Varying only the output height in an open set
would otherwise contradict that uniqueness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid

open Filter

/-- The point obtained from one of the heights over the given label. -/
def point (r : R) (z : Z) (b : Bool) : Z := (r, if b then z.2 else z.1)

private theorem cont_point (r : R) (b : Bool) : Continuous (fun z ↦ point r z b) := by
  cases b
  · exact continuous_const.prodMk continuous_fst
  exact continuous_const.prodMk continuous_snd

private def bad (r : R) (q : Code) (b : Bool) : Set Z :=
  {z | Reads q (point r z b) (point r z (!b))}

/-- A singleton output at an input excludes an open interval of outputs there. -/
private theorem thin_bad (r : R) (q : Code) (b : Bool) : IsNowhereDense (bad r q b) := by
  let g := fun z ↦ (point r z b, point r z (!b))
  have hs : closure (bad r q b) ⊆ g ⁻¹' q.val :=
    closure_minimal (fun _ h ↦ h.1) (q.property.preimage
      ((cont_point r b).prodMk (cont_point r (!b))))
  refine isNowhereDense_iff_forall_notMem_nhds.mpr ?_
  intro z hz h
  let a := (point r z (!b)).2
  let vary : R → Z := fun t ↦ if b then (t, z.2) else (z.1, t)
  have he : vary a = z := by cases b <;> rfl
  have hv : Continuous vary := by
    cases b
    · exact continuous_const.prodMk continuous_id
    exact continuous_id.prodMk continuous_const
  have hn : vary ⁻¹' closure (bad r q b) ∈ 𝓝[≠] a :=
    mem_nhdsWithin_of_mem_nhds (hv.continuousAt.preimage_mem_nhds (by rwa [he]))
  obtain ⟨t, ht, hne⟩ := Filter.nonempty_of_mem
    (inter_mem hn (self_mem_nhdsWithin (s := {a}ᶜ)))
  have he' : g (vary t) = (point r z b, (r, t)) := by cases b <;> rfl
  have hm : (point r z b, (r, t)) ∈ q.val := he' ▸ (show g (vary t) ∈ q.val from hs ht)
  exact hne (congrArg Prod.snd (hz.2 _ hm))

/-- At a fixed label, choose heights avoiding every prescribed cross value. -/
theorem choose_heights (r : R) (Q : ℕ → Code) :
    ∃ z : Z, ∀ n b, ¬ Reads (Q n) (point r z b) (point r z (!b)) := by
  let F (i : ℕ × Bool) := (closure (bad r (Q i.1) i.2))ᶜ
  have h (i) : Dense (F i) :=
    interior_eq_empty_iff_dense_compl.mp (thin_bad _ _ _)
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen (f := F) (fun _ ↦ isClosed_closure.isOpen_compl)
    h).nonempty
  exact ⟨z, fun n b hh ↦ mem_iInter.mp hz (n, b) (subset_closure hh)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid
