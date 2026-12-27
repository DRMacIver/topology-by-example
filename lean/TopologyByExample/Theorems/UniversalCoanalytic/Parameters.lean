/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Polish parameters for continuous reductions

Injective continuous selfmaps of Cantor space form a Gδ in the compact-open
topology. Indeed, a collision between two arguments distinguished in a given
coordinate is a closed condition by projection along a compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- A parameter consists of two continuous selfmaps, the first one injective. -/
abbrev Parameter := {f : C(Cantor, Cantor) // Injective f} × C(Cantor, Cantor)

theorem isGδ_injective :
    IsGδ {f : C(Cantor, Cantor) | Injective f} := by
  let collision (n : ℕ) : Set (C(Cantor, Cantor) × Cantor × Cantor) :=
    {w | w.1 w.2.1 = w.1 w.2.2 ∧ w.2.1 n ≠ w.2.2 n}
  have hc (n : ℕ) : IsClosed (collision n) := by
    have he : IsClosed {p : Bool × Bool | p.1 ≠ p.2} := isClosed_discrete _
    have hf : Continuous (fun w : C(Cantor, Cantor) × Cantor × Cantor ↦
        (w.2.1 n, w.2.2 n)) :=
      ((continuous_apply n).comp continuous_snd.fst).prodMk
        ((continuous_apply n).comp continuous_snd.snd)
    exact (isClosed_eq (continuous_fst.eval continuous_snd.fst)
      (continuous_fst.eval continuous_snd.snd)).inter (he.preimage hf)
  have ht : {f : C(Cantor, Cantor) | Injective f} =
      ⋂ n, (Prod.fst '' collision n)ᶜ := by
    ext f
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_image]
    constructor
    · rintro hf n ⟨⟨g, x, y⟩, ⟨he, hn⟩, rfl⟩
      exact hn (congrFun (hf he) n)
    · intro h x y he
      funext n
      exact by_contra fun hn ↦ h n ⟨(f, x, y), ⟨he, hn⟩, rfl⟩
  rw [ht]
  exact IsGδ.iInter_of_isOpen fun n ↦ (isClosedMap_fst_of_compactSpace _ (hc n)).isOpen_compl

/-- Continuous maps between Polish spaces, with compact source, form a Polish space. -/
theorem polish_maps (X Y : Type) [TopologicalSpace X] [CompactSpace X] [PolishSpace X]
    [TopologicalSpace Y] [PolishSpace Y] : PolishSpace C(X, Y) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  infer_instance

theorem polish_parameter : PolishSpace Parameter := by
  have : PolishSpace Cantor := {}
  have := polish_maps Cantor Cantor
  have : PolishSpace {f : C(Cantor, Cantor) // Injective f} := isGδ_injective.polishSpace
  infer_instance

theorem nonempty_parameter : Nonempty Parameter :=
  ⟨⟨⟨ContinuousMap.id _, injective_id⟩, ContinuousMap.id _⟩⟩

/-- The range relation of the first map. -/
def covered : Set (Parameter × Cantor) := {w | w.2 ∈ range w.1.1.val}

theorem isClosed_covered : IsClosed covered := by
  let R : Set ((Parameter × Cantor) × Cantor) := {w | w.1.1.1.val w.2 = w.1.2}
  have hR : IsClosed R :=
    isClosed_eq ((continuous_subtypeVal.comp continuous_fst.fst.fst).eval continuous_snd)
      continuous_fst.snd
  have he : covered = Prod.fst '' R := by
    ext w
    constructor
    · exact fun ⟨x, hx⟩ ↦ ⟨(w, x), hx, rfl⟩
    · rintro ⟨⟨v, x⟩, hx, rfl⟩
      exact ⟨x, hx⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hR

end TopologyByExample.UniversalCoanalytic
