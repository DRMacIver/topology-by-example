/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1957.CountableFamily

/-!
# A compact space over a Hausdorff second-countable orbit space

Problem TBE-OP-1957 (A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 10.3.2) asks whether a compact Hausdorff space `X` with a
continuous action of a second-countable group `G` has a countable base when the orbit space
`X/G` is second-countable. The catalogue statement, and the theorem `proved` here, assume in
addition that `X/G` is Hausdorff (for compact `X`, equivalently metrizable); under that
hypothesis the answer is yes. The book's standing convention makes spaces only `T₁`, so the
case of a `T₁` but non-Hausdorff orbit space is not addressed here; the final step of the
proof, embedding `X` in `X/G` times a countable cube, uses that `X/G` is Hausdorff.

The orbit map is open and the orbits are closed. A Baire category argument on each compact
orbit shows that closures of small translates `V • x` are neighbourhoods in the orbit. A
countable family of continuous functions, closed under translation by a countable dense subset
of `G`, is chosen to detect, over every basic open set, pairs in a common fibre that lie far
apart in the sense of small translates; together with the orbit map it separates points.
No published source recording this answer was found; not claimed as new.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1957

private theorem action_space {G X Q : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [SecondCountableTopology G] [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [MulAction G X] [ContinuousSMul G X] [TopologicalSpace Q] [T2Space Q]
    [SecondCountableTopology Q] (q : X → Q) (hq : IsQuotientMap q)
    (ho : ∀ x y : X, q x = q y ↔ ∃ g : G, g • x = y) : SecondCountableTopology X := by
  classical
  have hopen : IsOpenMap q := by
    intro U hU
    apply hq.isOpen_preimage.mp
    have he : q ⁻¹' (q '' U) = ⋃ g : G, (fun z => g • z) '' U := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        obtain ⟨g, hg⟩ := (ho y x).mp he
        exact mem_iUnion.mpr ⟨g, y, hy, hg⟩
      · intro hx
        obtain ⟨g, y, hy, hg⟩ := mem_iUnion.mp hx
        exact ⟨y, hy, (ho y x).mpr ⟨g, hg⟩⟩
    rw [he]
    exact isOpen_iUnion fun g => (Homeomorph.smul g : X ≃ₜ X).isOpenMap U hU
  have horbit (x : X) : IsClosed (MulAction.orbit G x) := by
    have he : MulAction.orbit G x = q ⁻¹' {q x} := by
      ext a
      exact (ho x a).symm.trans eq_comm
    rw [he]
    exact isClosed_singleton.preimage hq.continuous
  obtain ⟨V, hV⟩ := (𝓝 (1 : G)).exists_antitone_basis
  let R (n : ℕ) := moveRelation (V n) X
  obtain ⟨Y, tY, _, _, f, hf, hact, htest⟩ :=
    countable_factor (G := G) q hopen R (fun _ => isClosed_closure)
  let e (x : X) := (q x, f x)
  have he : Continuous e := hq.continuous.prodMk hf
  apply (he.isClosedEmbedding ?_).isEmbedding.secondCountableTopology
  intro x y hxy
  have hqxy := congrArg Prod.fst hxy
  have hfxy := congrArg Prod.snd hxy
  by_contra hne
  obtain ⟨N, hn, hN⟩ := separate_pair (G := G) hne
  obtain ⟨n, _, hVn⟩ := hV.toHasBasis.mem_iff.mp hn
  obtain ⟨W, hw, hwin⟩ := factor_window hf hact x (horbit x) (hV.mem n)
  obtain ⟨a, b, ha, hb, haw, hbw, hsep⟩ := htest n x y hqxy hfxy (hN _ hVn) W hw
  obtain ⟨u, hu, hua⟩ := hwin a ((ho x a).mp ha.symm) haw
  obtain ⟨v, hv, hvb⟩ := hwin b ((ho x b).mp hb.symm) hbw
  exact hsep u v hua hvb (pair_in_relation _ x hu hv)

/-- A compact Hausdorff space with a continuous action of a second-countable Hausdorff
group and second-countable Hausdorff orbit space is second-countable. -/
theorem proved : SecondCountableGroupActionCompactSecondCountableOrbitSpace := by
  intro G X Q _ _ _ _ act q hG _ _ _ _ ha hq ho _ _
  let : MulAction G X := { smul := act, one_smul := ha.2.1, mul_smul := ha.2.2 }
  have : ContinuousSMul G X := ⟨ha.1⟩
  exact action_space (G := G) q hq ho

end TopologyByExample.OpenProblems.Solutions.TbeOp1957
