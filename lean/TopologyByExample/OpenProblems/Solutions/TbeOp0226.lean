/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SigmaTightness.Construction
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# A function space with no dense subspace of countable functional tightness

For the countable-support subspace X of the Cantor cube of weight ω₁, take any dense
D in Cₚ(X). Evaluation at the full-cube point constructed in the preceding module agrees on
each countable subset of D with evaluation on X, since its functions depend on a common
countable initial segment. It is discontinuous on D by the finite tests. This disproves
TBE-OP-3529. Countable tightness implies countable functional tightness, giving the negative
answers to the duplicate ordinary-tightness questions TBE-OP-0226 and TBE-OP-1888.

The Σ-product example was studied under CH by Aguilar-Velázquez and Rojas-Hernández
(Topology Appl. 362 (2025), 109220). Hernández-Hernández, Ramírez-Chávez and Rojas-Hernández
asked for a ZFC example for functional tightness in Problem 7.2 (Topology Appl. 370 (2025),
109434). Theorem 3.9 of Aguilar-Velázquez and Tkachuk (Acta Math. Hungar. 178 (2026),
279–288) uses extended evaluation and an enumeration under Martin’s axiom. Here compactness of
finite powers of each initial face supplies the functions at each stage in ZFC.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SigmaTightness

/-- Functions on countably tight spaces are continuous if their restrictions to countable
subsets are continuous. -/
theorem functional_of_tight {Y : Type} [TopologicalSpace Y] (h : CountablyTightSpace Y) :
    TkachukCpOpenProblems.HasCountableFunctionalTightness Y := by
  classical
  intro f hf
  apply continuous_iff_isClosed.mpr
  intro F hF
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨S, hS, hSc, hxs⟩ := h.out (f ⁻¹' F) x hx
  let A := insert x S
  let z : A := ⟨x, mem_insert ..⟩
  let T : Set A := (Subtype.val ⁻¹' S)
  have he : Subtype.val '' T = S := by
    ext y
    exact ⟨fun ⟨s, hs, hsy⟩ ↦ hsy ▸ hs, fun hs ↦
      ⟨⟨y, mem_insert_of_mem _ hs⟩, hs, rfl⟩⟩
  have hz : z ∈ closure T := closure_subtype.mpr (he ▸ hxs)
  exact closure_minimal (show T ⊆ (fun y : A ↦ f y.val) ⁻¹' F from fun _ hy ↦ hS hy)
    (hF.preimage (hf A (hSc.insert x))) hz

/-- Extended evaluation at the selected point is continuous on countable subspaces and fails
to be continuous on the whole dense subspace. -/
theorem no_functional_tightness (D : Set (CpSpace X)) (hd : Dense D)
    (u : CpSpace X → I) (hu : ∀ f, Bound f (u f)) :
    ¬TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  let : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨g, hg⟩ := hd.nonempty
  let z : D := ⟨g, hg⟩
  obtain ⟨p, hp⟩ := exists_bad_point D hd g u hu
  let E (f : D) := f.val.val (truncate (u f.val) p)
  have hcount (A : Set D) (hA : A.Countable) : Continuous (fun t : A ↦ E t.val) := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hA.image (fun f ↦ u f.val))
    have he : (fun t : A ↦ E t.val) = (fun t : A ↦ t.val.val.val (truncate b p)) := by
      funext t
      exact hu _ _ _ fun i hi ↦ (truncate_of_le p hi).trans
        (truncate_of_le p (hi.trans (hb (mem_image_of_mem _ t.property)))).symm
    rw [he]
    have ev : Continuous (fun f : CpSpace X ↦ f.val (truncate b p)) :=
      (continuous_apply _).comp continuous_subtypeVal
    have evD : Continuous (fun f : D ↦ f.val.val (truncate b p)) := ev.comp continuous_subtypeVal
    exact evD.comp continuous_subtypeVal
  intro h
  have hE := h E hcount
  choose f hf he hclose using hp
  let net (k : Finset X × ℕ) : D := ⟨f k.1 k.2, hf k.1 k.2⟩
  have hnet : Tendsto net atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    filter_upwards [eventually_ge_atTop (({x} : Finset X), N)] with k hk
    exact (hclose _ _ x (hk.1 (Finset.mem_singleton_self x))).trans_le
      ((by gcongr; exact_mod_cast hk.2 : 1 / ((k.2 : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1)).trans hN.le)
  have hev : Tendsto (E ∘ net) atTop (𝓝 (E z)) := hE.continuousAt.tendsto.comp hnet
  have hh : E z + 1 ≤ E z := le_of_tendsto_of_tendsto tendsto_const_nhds hev
    (Eventually.of_forall fun k ↦ (he k.1 k.2).le)
  linarith

end TopologyByExample.OpenProblems.Solutions.SigmaTightness

namespace TopologyByExample.OpenProblems.Solutions

/-- Every dense subspace of the function space on the countable-support cube has
uncountable functional tightness. -/
theorem SigmaTightness.no_dense_countable_functional_tightness
    (D : Set (CpSpace SigmaTightness.X)) (hd : Dense D) :
    ¬ TkachukCpOpenProblems.HasCountableFunctionalTightness D := by
  classical
  choose S hSc hS using SigmaTightness.exists_support
  choose u hu using fun f ↦ OmegaOne.bddAbove_of_countable (hSc f)
  exact SigmaTightness.no_functional_tightness D hd u fun f x y h ↦
    hS f x y (h.mono fun _ hi ↦ hu f hi)

/-- Negative answer to Tkachuk's question about ordinary tightness (2023 survey). -/
theorem TbeOp0226.disproved : ¬ QagtPartQ3.TkachukCpHasDenseCountablyTightSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd
    (SigmaTightness.functional_of_tight ht)

/-- Negative answer to the 2011 book formulation about ordinary tightness. -/
theorem TbeOp1888.disproved : ¬ TkachukCpOpenProblems.CpHasDenseCountablyTightSubspace :=
  TbeOp0226.disproved

/-- Negative answer to the stronger question about functional tightness. -/
theorem TbeOp3529.disproved :
    ¬ TkachukCpOpenProblems.CpHasDenseCountableFunctionalTightnessSubspace := by
  intro h
  obtain ⟨D, hd, ht⟩ := h SigmaTightness.X inferInstance
  exact SigmaTightness.no_dense_countable_functional_tightness D hd ht

end TopologyByExample.OpenProblems.Solutions
