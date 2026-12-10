/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2848.Absorption

/-!
# Conjugacy by clopen fundamental domains

Matching two clopen transversals and then extending the match along integer iterates conjugates
the actions. The clopen absorption argument supplies the match.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Function Set Topology

/-- Match the fundamental domains of a homeomorphism and a translation using clopen copies. -/
theorem conjugate_of_transversals (G : AddSubgroup ℝ) (f : G ≃ₜ G) (F : Set G)
    (hF : IsClopen F) (hf : Bijective (fun p : ℤ × F => (f ^ p.1) p.2.val)) (a : G)
    (B : Set G) (hB : IsClopen B) (hb : Bijective (fun p : ℤ × B => p.2.val + p.1 • a))
    (hc : ∀ V : Set G, IsOpen V → V.Nonempty → ∃ g : ℕ × B → G,
      IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V) :
    ∃ t : G ≃ₜ G, ∀ x, t (f x) = t x + a := by
  classical
  let orbit (p : ℤ × F) := (f ^ p.1) p.2.val
  let shift (p : ℤ × B) := p.2.val + p.1 • a
  have h₁ : IsOpenEmbedding orbit := openEmbedding_of_slices orbit hf.1 fun n =>
    (f ^ n).isOpenEmbedding.comp hF.isOpen.isOpenEmbedding_subtypeVal
  have h₂ : IsOpenEmbedding shift := openEmbedding_of_slices shift hb.1 fun n =>
    (Homeomorph.addRight (n • a)).isOpenEmbedding.comp hB.isOpen.isOpenEmbedding_subtypeVal
  let eF := (Equiv.ofBijective orbit hf).toHomeomorphOfContinuousOpen h₁.continuous h₁.isOpenMap
  let eB := (Equiv.ofBijective shift hb).toHomeomorphOfContinuousOpen h₂.continuous h₂.isOpenMap
  let index := Homeomorph.ofDiscrete Equiv.intEquivNat.symm
  let tiles := (index.prodCongr (Homeomorph.refl B)).trans eB
  obtain ⟨p, _⟩ := hf.surjective 0
  obtain ⟨q, _⟩ := hb.surjective 0
  obtain ⟨g, hg, hg', hgF⟩ := hc F hF.isOpen ⟨p.2, p.2.property⟩
  obtain ⟨k, hk, hk', hkB⟩ := hc B hB.isOpen ⟨q.2, q.2.property⟩
  let b := (clopenCopyOfTiles tiles hF g hg hg' hgF).trans
    (clopenCopyOfTiles tiles hB k hk hk' hkB).symm
  let t := eF.symm.trans (((Homeomorph.refl ℤ).prodCongr b).trans eB)
  refine ⟨t, fun x => ?_⟩
  have hcoord (n : ℤ) (y : F) : t (eF (n, y)) = shift (n, b y) := by
    simp [t, eB]
  obtain ⟨⟨n, y⟩, rfl⟩ := eF.surjective x
  have step : f (eF (n, y)) = eF (n + 1, y) := by
    change f ((f ^ n) _) = (f ^ (n + 1)) _
    rw [add_comm n 1, zpow_add, zpow_one, Homeomorph.mul_apply]
  rw [step, hcoord, hcoord]
  simp [shift, add_zsmul, add_assoc]

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
