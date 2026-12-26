/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Admissions
import TopologyByExample.OpenProblems.Resolved.BabelJoint

/-!
# The universal Babel cube from individual compact-open tests

A sufficiently long chain coordinate cannot be seen in any of the
finitely many individual factors under consideration. Take one such
coordinate per set and encode the whole family by thresholds on those
coordinates. The single-factor hypothesis then supplies a common finite
factor for the family, so the existing Babel cube characterization applies.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.BabelCubeRefinement
open TopologyByExample.BabelCubeBrouwer
open TopologyByExample.FinitePoset.Refinement

namespace TopologyByExample.OpenProblems.Resolved.BabelMarker

variable {X : Type} [TopologicalSpace X] [Nonempty X] [T0Space X]

private theorem bound (hs : DependsOnSingleFiniteFactor X) (ι : Type) [Finite ι]
    (A : Set X) (ha : IsCompact A ∧ IsOpen A) :
    ∃ n : ℕ, ∀ (m : ℕ) [TopologicalSpace (Fin (m + 1))] [Topology.IsUpperSet (Fin (m + 1))],
      n ≤ m → ∀ (Z : Type) [TopologicalSpace Z] (e : X ≃ₜ Box ι m Z),
        ∃ U : Set Z, ∀ x, (e x).2 ∈ U ↔ x ∈ A := by
  obtain ⟨G, _, _, _, Y, _, f, V, _, hv⟩ := hs A ha.1 ha.2
  refine ⟨Nat.card G, fun m _ _ hn Z _ e ↦ ?_⟩
  have : T0Space Z := residual e
  have : T0Space Y := residual f
  refine ⟨{z | (f (e.symm (⊥, z))).1 ∈ V}, fun x ↦ ?_⟩
  have eq : (f (e.symm (⊥, (e x).2))).1 = (f x).1 := by
    have h := fresh (e.symm.trans f) (Nat.lt_succ_of_le hn) ⊥ (e x).1 (e x).2
    simpa only [Homeomorph.trans_apply, Prod.mk.eta, Homeomorph.symm_apply_apply] using h
  rw [hv]
  simp only [mem_ofPred_eq, mem_preimage, mem_prod, mem_univ, and_true, eq]

omit [T0Space X] in
/-- Joint splitting needs only the availability of arbitrarily long finite chain
products, in addition to single compact-open splitting. -/
public theorem simultaneous [SpectralSpace X] (hs : DependsOnSingleFiniteFactor X)
    (ha : AllFactors X) : DependsOnFiniteFactor X := by
  classical
  intro S hS
  let ι := ↥S
  let A : ι → Set X := Subtype.val
  have h (i : ι) : IsCompact (A i) ∧ IsOpen (A i) := hS _ i.property
  choose n hn using fun i : ι ↦ bound hs ι (A i) (h i)
  let l : ι ↪ ℕ := (Fintype.equivFin ι).toEmbedding.trans ⟨Fin.val, Fin.val_injective⟩
  let m := Finset.univ.sup (fun i ↦ max (n i) (2 * l i + 2))
  have both (i : ι) : max (n i) (2 * l i + 2) ≤ m :=
    Finset.le_sup (f := fun j ↦ max (n j) (2 * l j + 2)) (Finset.mem_univ i)
  have hm (i : ι) : 2 * l i + 2 ≤ m := (le_max_right _ _).trans (both i)
  let _ : TopologicalSpace (Fin (m + 1)) := Topology.upperSet _
  have : Topology.IsUpperSet (Fin (m + 1)) := ⟨rfl⟩
  have : T0Space (Fin (m + 1)) := by
    rw [t0Space_iff_inseparable]
    intro a b hab
    exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes')
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)
  obtain ⟨Z, _, ⟨e⟩⟩ := ha (ι → Fin (m + 1))
  choose U hu using fun i ↦ hn i m ((le_max_left _ _).trans (both i)) Z e
  obtain ⟨G, tg, fg, hg, Y, ty, f, hf⟩ := common hs e hm A h U hu
  exact ⟨G, tg, fg, hg, Y, ty, f, fun W hw ↦ hf ⟨W, hw⟩⟩

/-- TBE-OP-11238. Under universal finite factors the single-set test suffices. -/
public theorem op11238 : FrontierMined.BabelCubeSingleFactorCharacterisation := by
  intro Y _ _ _ _ hs ha
  exact (babelCube_nonempty_homeomorph_iff_brouwer Y).mpr ⟨simultaneous hs ha, ha⟩

end TopologyByExample.OpenProblems.Resolved.BabelMarker
