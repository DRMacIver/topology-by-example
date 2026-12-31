/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Defects
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Pullback

/-!
# Passing from the prime torsion maps to finite-index subgroups

Extend the prime torsion maps in both directions and use the defect
lemma. A finite-index subgroup avoiding the finite kernel then gives
the required isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ}

theorem identity_test (D : Type) [AddCommGroup D] :
    BohrEmbedding.Matches (fun x : D ↦ x) := by
  intro b v
  refine ⟨1, fun _ ↦ b, fun x hx ↦ ?_⟩
  have he : b x = 0 := BohrRetract.mem_K.mp hx 0
  exact (map_add b _ _).trans (by rw [he, add_zero])

theorem avoid [NeZero N] (hD : ∀ x : D, N • x = 0) (F : D →+ E) [Finite F.ker] :
    ∃ L : AddSubgroup D, L.FiniteIndex ∧ Injective (F.comp L.subtype) := by
  have : (⊥ : AddSubgroup F.ker).FiniteIndex := AddSubgroup.finiteIndex_bot_iff.mpr ‹_›
  obtain ⟨L, hl, h⟩ := BohrLocal.pullback hD (identity_test D) rfl (⊥ : AddSubgroup F.ker)
  refine ⟨L, hl, fun x y he ↦ ?_⟩
  have hk : x.val - y.val ∈ F.ker := by
    rw [AddMonoidHom.mem_ker, map_sub]
    exact sub_eq_zero.mpr he
  exact Subtype.ext (sub_eq_zero.mp (congrArg Subtype.val
    (show (⟨x.val - y.val, hk⟩ : F.ker) = 0 from h _ (L.sub_mem x.property y.property) hk)))

theorem restrict_iso [NeZero N] (hD : ∀ x : D, N • x = 0)
    (F : D →+ E) [Finite F.ker] [F.range.FiniteIndex] :
    ∃ (L : AddSubgroup D) (M : AddSubgroup E), L.FiniteIndex ∧ M.FiniteIndex ∧
      Nonempty (L ≃+ M) := by
  obtain ⟨L, hl, hi⟩ := avoid hD F
  refine ⟨L, (F.comp L.subtype).range, hl, ?_, ⟨AddMonoidHom.ofInjective hi⟩⟩
  rw [AddMonoidHom.range_comp, L.range_subtype]
  have := AddSubgroup.finiteIndex_of_le (show L ≤ L ⊔ F.ker from le_sup_left)
  rw [AddSubgroup.finiteIndex_iff, AddSubgroup.index_map]
  exact mul_ne_zero AddSubgroup.FiniteIndex.index_ne_zero AddSubgroup.FiniteIndex.index_ne_zero

/-- Matching up to finite images on the prime torsion subgroups. -/
def Compatible (D E : Type) [AddCommGroup D] [AddCommGroup E] (p : ℕ) : Prop :=
  ∃ (f : killed D p →+ killed E p) (g : killed E p →+ killed D p),
    Preserves p f ∧ Preserves p g ∧ Almost f g ∧ Almost g f

theorem algebra [NeZero N] (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hc : ∀ p : N.primeFactors, Compatible D E p.val) :
    ∃ (L : AddSubgroup D) (M : AddSubgroup E), L.FiniteIndex ∧ M.FiniteIndex ∧
      Nonempty (L ≃+ M) := by
  choose f g hf hg ht ht' using hc
  obtain ⟨F, hF⟩ := extend_all (NeZero.ne N) hD f hf
  obtain ⟨G, hG⟩ := extend_all (NeZero.ne N) hE g hg
  obtain ⟨n, hn⟩ := defect (NeZero.ne N) hD ht hF hG
  obtain ⟨m, hm⟩ := defect (NeZero.ne N) hE ht' hG hF
  have := kernel_finite hn
  have := range_finite hm
  exact restrict_iso hD F

end TopologyByExample.OpenProblems.Resolved.BohrLayers
