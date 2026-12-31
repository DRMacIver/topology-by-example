/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Topology.Instances.CantorSet

/-!
# A diagonal obstruction to mapping a σ-set onto the real line

Use a real parameter to code a sequence of open sets by specifying the basic
open sets in each union. Reading this sequence at the image of the point
gives a Gδ set. A code for the complement would contradict surjectivity.

The result is due to I. Recław and was published by A. W. Miller.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.SigmaSetDiagonal

open EncyclopediaAndHandbook

/-- A sequence of open subsets of the line that can realize any pattern of bits. -/
private theorem bits :
    ∃ V : ℕ → Set ℝ, (∀ n, IsOpen (V n)) ∧
      ∀ p : ℕ → Prop, ∃ r, ∀ n, r ∈ V n ↔ p n := by
  classical
  let e : (ℕ → Bool) → ℝ := fun c ↦ (cantorSetHomeomorphNatToBool.symm c).val
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp
    cantorSetHomeomorphNatToBool.symm.isEmbedding
  have ho (n : ℕ) : IsOpen {c : ℕ → Bool | c n = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage (show Continuous (fun c : ℕ → Bool ↦ c n) from
      continuous_apply n)
  choose V hV hv using fun n ↦ he.isInducing.isOpen_iff.mp (ho n)
  refine ⟨V, hV, fun p ↦ ⟨e (fun n ↦ decide (p n)), fun n ↦ ?_⟩⟩
  rw [← mem_preimage, hv]
  exact decide_eq_true_iff

/-- Pulling the universal Gδ set back along the graph of a continuous surjection
produces a Gδ subset which is not a countable union of closed sets. -/
public theorem diagonal {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    {f : X → ℝ} (hf : Continuous f) (hs : Function.Surjective f) :
    ∃ D : Set X, IsGδ D ∧ ¬ ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ D = ⋃ n, F n := by
  classical
  obtain ⟨V, ho, hv⟩ := bits
  let B := countableBasis X
  let U (n : ℕ) := ⋃ b : B, b.val ∩ f ⁻¹' V (Encodable.encode (n, b))
  have hu (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun b ↦ ((isBasis_countableBasis X).isOpen b.property).inter
      ((ho _).preimage hf)
  refine ⟨⋂ n, U n, IsGδ.iInter_of_isOpen hu, ?_⟩
  rintro ⟨F, hc, eq⟩
  obtain ⟨r, hr⟩ := hv fun k ↦ ∃ n : ℕ, ∃ b : B,
    Encodable.encode (n, b) = k ∧ b.val ⊆ (F n)ᶜ
  obtain ⟨x, hx⟩ := hs r
  have mem (n : ℕ) : x ∈ U n ↔ x ∉ F n := by
    constructor
    · intro h
      obtain ⟨b, hb, hb'⟩ := mem_iUnion.mp h
      rw [mem_preimage, hx, hr] at hb'
      obtain ⟨m, d, hd, hsub⟩ := hb'
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Encodable.encode_injective hd)
      exact hsub hb
    · intro h
      obtain ⟨A, hA, ha, hsub⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
        ((hc n).isOpen_compl.mem_nhds h)
      refine mem_iUnion.mpr ⟨⟨A, hA⟩, ha, ?_⟩
      rw [mem_preimage, hx, hr]
      exact ⟨n, ⟨A, hA⟩, rfl, hsub⟩
  have h : x ∈ ⋂ n, U n ↔ x ∉ ⋃ n, F n := by
    simp only [mem_iInter, mem, mem_iUnion, not_exists]
  rw [eq] at h
  exact iff_not_self h

/-- No σ-set of reals maps continuously onto the line. -/
public theorem op2603 : ¬ ConsistentSigmaSetMapsOntoReal := by
  rintro ⟨X, hX, f, hf, hs⟩
  obtain ⟨D, hd, hn⟩ := diagonal hf hs
  exact hn (hX D hd)

end TopologyByExample.OpenProblems.Resolved.SigmaSetDiagonal
