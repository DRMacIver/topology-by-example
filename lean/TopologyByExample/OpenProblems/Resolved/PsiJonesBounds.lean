/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.SetTheoryMulti
import TopologyByExample.Theorems.TinyBundle009

/-!
# Property (a) of small Ψ-spaces

The natural numbers are dense and the added points form a closed discrete set.
Jones's bounds for normal and countably paracompact spaces therefore make the family
countable under CH. The result for families below the dominating number applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PsiJonesBounds

open Opit2Ch01To17

private theorem dominatingBound : ℵ₁ ≤ OpenProblems.dominatingNumber := by
  refine le_csInf ⟨_, Set.univ, rfl, fun g => ⟨g, trivial, 0, fun _ _ => le_rfl⟩⟩ ?_
  rintro _ ⟨F, rfl, h⟩
  refine CardinalCharacteristics.aleph_one_le_dominatingNumber.trans
    (CardinalCharacteristics.IsDominating.dominatingNumber_le ?_)
  intro g
  obtain ⟨f, hf, hn⟩ := h g
  exact ⟨f, hf, Filter.eventually_atTop.2 hn⟩

private theorem denseNats {A : Set (Set ℕ)}
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    @SeparableSpace (ℕ ⊕ A) (psiTopology A) := by
  let : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  refine ⟨range (Sum.inl : ℕ → ℕ ⊕ A), countable_range _, ?_⟩
  rintro (n | a)
  · exact subset_closure (mem_range_self n)
  rw [mem_closure_iff]
  intro U hu hx
  have hf : (a.val \ (Sum.inl ⁻¹' U)).Finite := by
    induction hu with
    | basic B hb =>
      rcases hb with ⟨n, rfl⟩ | ⟨b, F, rfl⟩
      · cases hx
      rcases hx with h | ⟨_, _, _, h⟩
      · cases h
        exact F.finite_toSet.subset fun n hn => by
          by_contra he
          exact hn.2 (.inr ⟨n, hn.1, he, rfl⟩)
      · cases h
    | univ => simp
    | inter B C _ _ ihB ihC =>
      rw [preimage_inter, sdiff_inter]
      exact (ihB hx.1).union (ihC hx.2)
    | sUnion S _ ih =>
      obtain ⟨B, hb, ha⟩ := hx
      exact (ih B hb ha).subset (sdiff_subset_sdiff_right
        (preimage_mono (subset_sUnion_of_mem hb)))
  obtain ⟨n, hn, hu⟩ := ((ha.1 _ a.property).sdiff hf).nonempty
  exact ⟨Sum.inl n, by_contra fun h => hu ⟨hn, h⟩, mem_range_self _⟩

private theorem property (h : (𝔠 : Cardinal.{0}) = ℵ₁) {A : Set (Set ℕ)}
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hp : @NormalSpace (ℕ ⊕ A) (psiTopology A) ∨
      @CountablyParacompactSpace (ℕ ⊕ A) (psiTopology A)) :
    @HasPropertyA (ℕ ⊕ A) (psiTopology A) := by
  let : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  have := denseNats ha
  apply Solutions.AgySetTheoryWave10B.gomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA_of_ch
    h _ ha
  apply lt_of_lt_of_le _ (h.le.trans dominatingBound)
  by_contra! hA
  have hw : ∃ D : Set (ℕ ⊕ A), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
    refine ⟨range Sum.inr, isOpen_compl_iff.mp ?_, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_,
      hA.trans_eq (mk_range_eq _ Sum.inr_injective).symm⟩
    · have he : (range (Sum.inr : A → ℕ ⊕ A))ᶜ = range Sum.inl := by
        ext x
        cases x <;> simp
      rw [he]
      exact isOpen_iff_forall_mem_open.mpr (by
        rintro _ ⟨n, rfl⟩
        exact ⟨_, singleton_subset_iff.mpr (mem_range_self n),
          isOpen_generateFrom_of_mem (.inl ⟨n, rfl⟩), rfl⟩)
    · rintro _ ⟨a, rfl⟩
      refine ⟨_, isOpen_generateFrom_of_mem (.inr ⟨a, ∅, rfl⟩), ?_⟩
      ext x
      cases x <;> simp
  exact hp.elim (not_normalSpace_of_exists_closed_discrete_continuum_le hw)
    (not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le hw)

/-- TBE-OP-1820. The Jones bound for normal spaces suffices under CH. -/
theorem normal (h : (𝔠 : Cardinal.{0}) = ℵ₁) : GomesDaSilvaNormalPsiSpaceHasPropertyA :=
  fun _ ha hn => property h ha (.inl hn)

/-- TBE-OP-2672. The countable paracompactness bound gives the same conclusion. -/
theorem countablyParacompact (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    GomesDaSilvaCountablyParacompactPsiSpaceHasPropertyA :=
  fun _ ha hp => property h ha (.inr hp)

end TopologyByExample.OpenProblems.Resolved.PsiJonesBounds
