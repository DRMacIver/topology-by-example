/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer031

/-!
# A pseudo-ℵ₁-compact factor need not give an ℝ-factorizable product

Use the trivial group as the Lindelöf P-group. Every separable space is pseudo-ℵ₁-compact,
so an affirmative answer would contradict the solution of TBE-OP-0894.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.PseudoCompactFactor

open RecentProgress2 Set TopologicalSpace

private theorem pseudo {X : Type} [TopologicalSpace X] [SeparableSpace X] :
    IsPseudoAlephOneCompact X := by
  intro ι U ho hl
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  apply countable_univ_iff.mp
  refine (hc.biUnion (fun x _ => (hl.point_finite x).countable)).mono ?_
  intro i _
  obtain ⟨x, hx, hi⟩ := hd.exists_mem_open (ho i).1 (ho i).2
  exact mem_iUnion₂.mpr ⟨x, hx, hi⟩

/-- TBE-OP-4192 fails already for the one-point first factor. -/
public theorem disproved :
    ¬ TkachenkoProductLindelofPGroupAndPseudoOmegaOneCompactRFactorizable := by
  intro h
  apply Solutions.TbeOp0894.disproved
  intro G _ _ hg ht hs
  have hp : IsPSpace Unit := fun _ _ => isOpen_discrete _
  have hr := h Unit G inferInstance inferInstance inferInstance hp hg ht pseudo
  intro f hf
  obtain ⟨H, _, _, π, g, hh, h2, hsc, hπ, hsur, hc, he⟩ :=
    hr (fun x => f x.2) (hf.comp continuous_snd)
  let e : G →* Unit × G := (1 : G →* Unit).prod (MonoidHom.id G)
  have ec : Continuous e := continuous_const.prodMk continuous_id
  have es : Function.Surjective e := fun ⟨_, x⟩ => ⟨x, rfl⟩
  exact ⟨H, _, _, π.comp e, g, hh, h2, hsc, hπ.comp ec, hsur.comp es, hc, fun x => he (e x)⟩

end TopologyByExample.OpenProblems.Resolved.PseudoCompactFactor
