/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsKernel
public import TopologyByExample.Spaces.TaggedRowsSimultaneous

/-!
# A factorization over a countable discrete quotient

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

variable {H : Type} [Group H] [TopologicalSpace H]

omit [Group G] [IsTopologicalGroup G] [PSpace G] in
theorem continuous_local {Y : Type} [TopologicalSpace Y] {p : G → Y} (hp : Local p) :
    Continuous p := by
  rw [continuous_iff_continuousAt]
  intro x
  exact (continuousAt_const (y := p x)).congr
    (Filter.Eventually.mono (hp x) fun _ h ↦ h.symm)

variable [LindelofSpace G]

theorem descent (h : RFactorizableGroup H) {f : G × H → ℝ} (hf : Continuous f)
    (hl : Local fun x y ↦ f (x, y)) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (q : G × H →* K) (g : K → ℝ),
      IsTopologicalGroup K ∧ T2Space K ∧ SecondCountableTopology K ∧
        Continuous q ∧ Function.Surjective q ∧ Continuous g ∧ ∀ x, f x = g (q x) := by
  let F (x : G) (y : H) := f (x, y)
  let Q := G ⧸ kernel F
  let p : G →* Q := QuotientGroup.mk' (kernel F)
  have hq : Countable Q := quotient_countable hl
  let : TopologicalSpace Q := ⊥
  have : DiscreteTopology Q := ⟨rfl⟩
  have hp : Continuous p := continuous_local (quotient_local hl)
  have hs : Function.Surjective p := QuotientGroup.mk'_surjective _
  choose s hs' using (show Function.Surjective p from hs)
  have he (x : G) : F x = F (s (p x)) := by
    obtain ⟨u, hu, hh⟩ := (QuotientGroup.mk'_eq_mk' (kernel F)).mp (hs' (p x))
    simpa only [mul_one, hh] using hu (s (p x)) 1
  have hc (a : Q) : Continuous (F (s a)) :=
    hf.comp (continuous_const.prodMk continuous_id)
  obtain ⟨A, _, _, q, g, _, _, _, hq, ht, hg, heq⟩ := simultaneous _ hc h
  refine ⟨Q × A, inferInstance, inferInstance, p.prodMap q, fun z ↦ g z.1 z.2,
    inferInstance, inferInstance, inferInstance, hp.prodMap hq,
    (show Function.Surjective p from QuotientGroup.mk'_surjective _).prodMap ht,
    continuous_prod_of_discrete_left.mpr hg, ?_⟩
  rintro ⟨x, y⟩
  exact (congrFun (he x) y).trans (heq (p x) y)

end Factor

end TopologyByExample.TaggedRows
