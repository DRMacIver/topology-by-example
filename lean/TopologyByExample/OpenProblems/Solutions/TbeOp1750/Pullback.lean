/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1750.Tests

/-!
# Finite tests under continuous maps of the Cantor space

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1750

/-- The pullback of each test has the indicated Bernoulli mass. -/
def Preserves (r s : ℝ) (f : Stream → Stream) : Prop := ∀ t : Test, ∃ u : Test,
  (∀ x, u.run x = t.run (f x)) ∧ u.mass s = t.mass r

/-- Fixed-length cylinder unions and finite tests express the same pushforward condition. -/
theorem pushforward_iff {r s : ℝ} {f : Stream → Stream} :
    IsBernoulliPushforward r s f ↔ Continuous f ∧ Preserves r s f := by
  constructor
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun t ↦ ?_⟩
    obtain ⟨n, E, he, hm⟩ := t.presentation
    obtain ⟨m, F, hf, hp⟩ := h n E
    refine ⟨.fromWords m F, fun x ↦ Bool.eq_iff_iff.mpr ?_, ?_⟩
    · exact (Test.run_fromWords ..).trans ((hf x).symm.trans (he (f x)).symm)
    · rw [Test.mass_fromWords, hm, hp]
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun n E ↦ ?_⟩
    obtain ⟨u, hu, hm⟩ := h (.fromWords n E)
    obtain ⟨m, F, hf, hp⟩ := u.presentation
    refine ⟨m, F, fun x ↦ ?_, ?_⟩
    · exact (Test.run_fromWords n E (f x)).symm.trans ((hu x) ▸ hf x)
    · rw [← Test.mass_fromWords, ← hm, hp]

/-- A clopen subset of the binary stream space has a fixed word-length presentation. -/
theorem clopen_words {S : Set Stream} (hS : IsClopen S) :
    ∃ (n : ℕ) (E : Finset (Word n)), ∀ x, x ∈ S ↔ initial n x ∈ E := by
  classical
  have hc (x : S) : ∃ n, PiNat.cylinder x.val n ⊆ S := by
    obtain ⟨_, ⟨w, n, rfl⟩, hx, hw⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).exists_subset_of_mem_open
        x.property hS.isOpen
    exact ⟨n, (PiNat.mem_cylinder_iff_eq.mp hx).symm ▸ hw⟩
  choose k hk using hc
  obtain ⟨F, hF⟩ := hS.isClosed.isCompact.elim_finite_subcover
    (fun x : S ↦ PiNat.cylinder x.val (k x)) (fun _ ↦ PiNat.isOpen_cylinder ..)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, PiNat.self_mem_cylinder x (k ⟨x, hx⟩)⟩)
  let n := F.sup k
  let E := Finset.univ.filter fun w : Word n ↦ extend w ∈ S
  have trans_mem {x y : Stream} (hx : x ∈ S) (he : initial n x = initial n y) : y ∈ S := by
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hF hx)
    apply hk z
    intro i hi
    have hh := congrFun he ⟨i, hi.trans_le (Finset.le_sup hz)⟩
    exact hh.symm.trans (hxz i hi)
  refine ⟨n, E, fun x ↦ ?_⟩
  simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun hx ↦ trans_mem hx (prefix_extend _).symm, fun hx ↦ trans_mem hx (prefix_extend _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1750
