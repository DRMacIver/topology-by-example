/-
Copyright (c) 2026 Zhongshu Li. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Zhongshu Li
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Resolved.DowkerConstruction
import TopologyByExample.Theorems.TinyBundle027

/-!
# One Dowker space for three questions of Watson, Tall and Szeptycki

A single space answers *Open Problems in Topology II*, Chapter 27, problems 6 and 16
(global numbers 492 and 502), and gives a counterexample to Watson's Problem 39 in
*Open Problems in Topology* (1990). Watson's Problem 40 is the question numbered 502.

We use the product obstruction in the construction and this library's proof of Dowker's
characterization. We also convert the set of refining open sets into the indexed family
in the catalogue definition. The continuous injection supplies the coarser metric topology.

Reference: Zhongshu Li, *A Submetrizable Para-Lindelöf Dowker Space*, Theorem 1.1,
<https://hexagonmath.org/abs/2612.09250v1>.

This file was written by Codex (OpenAI's AI model) under the direction of Zhongshu Li.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.DowkerWatson

open SetTheoreticFlagship

/-- The two existence statements hold with the same witness, even with a real-valued
continuous injection. The witness has cardinality continuum. -/
public theorem joint :
    ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧ IsParaLindelof X ∧
      SubmetrizableSpace X ∧ Cardinal.mk X = Cardinal.continuum ∧
      ∃ f : X → ℝ, Continuous f ∧ Function.Injective f := by
  obtain ⟨X, t, ⟨h₄, hprod⟩, href, ⟨f, hf, hi⟩, hsize⟩ := RealParaDowker.exists_space
  have hbad : ¬ CountablyParacompactSpace X :=
    fun hc ↦ hprod (countablyParacompactSpace_iff_normalSpace_prod_unitInterval.mp hc)
  refine ⟨X, t, ⟨inferInstance, inferInstance, hbad⟩, ?_, ?_, hsize, f, hf, hi⟩
  · intro U hu hcov
    obtain ⟨V, hV, hcover, hcount⟩ := href U hu hcov
    refine ⟨↥V, Subtype.val, ?_, fun i ↦ hV i i.property, ?_⟩
    · intro x
      obtain ⟨W, hW, hx, hc⟩ := hcount x
      refine ⟨W, hW, hx, ?_⟩
      refine (hc.preimage (f := fun i : V ↦ i.val) Subtype.val_injective).mono ?_
      rintro i ⟨y, hyW, hyi⟩
      exact ⟨i.property, y, hyi, hyW⟩
    · rw [← sUnion_eq_iUnion, hcover]
  · refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
    let : TopologicalSpace X := induced f inferInstance
    exact (IsEmbedding.induced hi).metrizableSpace

/-- TBE-OP-0102. Watson's implication fails even for a normal T₁ space. -/
public theorem watson39 : ¬ WatsonParalindelofRegularCountablyParacompact := by
  obtain ⟨X, t, ⟨hn, ht, bad⟩, hp, _⟩ := joint
  exact fun h ↦ bad (h X inferInstance ht hp)

/-- TBE-OP-0379. The example requested by Tall and Watson (Watson 40, OPIT II 502). -/
public theorem problem502 : ParalindelofDowkerSpace := by
  obtain ⟨X, t, hd, hp, _⟩ := joint
  exact ⟨X, t, hd, hp⟩

/-- TBE-OP-0556. A ZFC witness for OPIT II 492, with no diamond assumption. -/
public theorem problem492 : SubmetrizableDowkerSpace := by
  obtain ⟨X, t, hd, _, hs, _⟩ := joint
  exact ⟨X, t, hd, hs⟩

end TopologyByExample.OpenProblems.Resolved.DowkerWatson
