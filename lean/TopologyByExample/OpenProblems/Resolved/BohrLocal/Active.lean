/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Cover

/-!
# Detecting a nonconstant map on every finite-index subgroup

If a centred map is not zero on any finite-index subgroup, each
nonempty open set of parameters includes a character detecting this.
Otherwise finitely many translates would cover the dual, forcing
vanishing on a finite-index subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {f : D → E}

/-- Every scalar test is continuous, but vanishing of the full map at
zero is not witnessed on a finite-index subgroup. -/
structure Active (f : D → E) : Prop where
  zero : f 0 = 0
  local_test : ∀ b : Dual E, Scalar (fun x ↦ b (f x))
  changes : ∀ L : AddSubgroup D, L.FiniteIndex → ∃ x ∈ L, f x ≠ 0

theorem Active.kill (h : Active f) (s : Finset (Dual E)) :
    ∃ L : AddSubgroup D, L.FiniteIndex ∧ ∀ x ∈ L, ∀ d ∈ s, d (f x) = 0 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨⊤, inferInstance, by simp⟩
  | @insert d s _ ih =>
    obtain ⟨L, _, hl⟩ := ih
    obtain ⟨M, _, hm⟩ := h.local_test d 0
    refine ⟨L ⊓ M, inferInstance, fun x hx c hc ↦ ?_⟩
    rcases Finset.mem_insert.mp hc with rfl | hc
    · simpa [h.zero] using hm x hx.2
    exact hl _ hx.1 _ hc

theorem Active.detect (h : Active f) (L : AddSubgroup D) [L.FiniteIndex] (w : Dual E)
    {U : Set (Dual E)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ b ∈ U, ∃ x ∈ L, (b + w) (f x) ≠ 0 := by
  by_contra! hh
  obtain ⟨a, ha⟩ := hn
  let V (d : Dual E) := {z | z - d - w ∈ U}
  have hopen (d) : IsOpen (V d) :=
    ho.preimage ((continuous_id.sub continuous_const).sub continuous_const)
  have hcov : Set.univ ⊆ ⋃ d, V d := fun z _ ↦
    mem_iUnion.mpr ⟨z - (a + w), show z - (z - (a + w)) - w ∈ U by simpa using ha⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hopen hcov
  obtain ⟨M, _, hm⟩ := h.kill s
  obtain ⟨x, hx, he⟩ := h.changes (L ⊓ M) inferInstance
  obtain ⟨z, hz⟩ := Wallace.exists_unit_character_apply_ne_zero he
  obtain ⟨d, hd, hv⟩ := mem_iUnion₂.mp (hs (mem_univ z))
  have eq := hh (z - d - w) hv x hx.1
  rw [sub_add_cancel, AddMonoidHom.sub_apply, hm x hx.2 d hd, sub_zero] at eq
  exact hz eq

theorem Active.simultaneous (h : Active f) {A : Type} [Finite A]
    (L : A → AddSubgroup D) (hl : ∀ i, (L i).FiniteIndex) (w : A → Dual E)
    {U : Set (Dual E)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ b ∈ U, ∀ i, ∃ x ∈ L i, (b + w i) (f x) ≠ 0 := by
  classical
  let P (i : A) (b : Dual E) := ∃ x ∈ L i, (b + w i) (f x) ≠ 0
  have aux (s : Set A) (hs : s.Finite) :
      ∃ V : Set (Dual E), IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ ∀ b ∈ V, ∀ i ∈ s, P i b := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨U, ho, hn, Subset.rfl, by simp⟩
    | @insert i s _ _ ih =>
      obtain ⟨V, hv, hv', hsub, hs⟩ := ih
      have := hl i
      obtain ⟨b, hb, x, hx, he⟩ := h.detect (L i) (w i) hv hv'
      let W := {c : Dual E | (c + w i) (f x) ≠ 0}
      have hw : IsOpen W := isOpen_ne_fun
        ((eval_continuous _).comp (continuous_id.add continuous_const)) continuous_const
      refine ⟨V ∩ W, hv.inter hw, ⟨b, hb, he⟩, inter_subset_left.trans hsub, ?_⟩
      rintro c hc j (rfl | hj)
      · exact ⟨x, hx, hc.2⟩
      exact hs _ hc.1 _ hj
  obtain ⟨V, -, ⟨b, hb⟩, hsub, hs⟩ := aux univ finite_univ
  exact ⟨b, hsub hb, fun i ↦ hs _ hb i (mem_univ i)⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
