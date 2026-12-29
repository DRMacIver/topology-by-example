/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Poset

/-!
# The real added by the forcing with trees of finite sets

The union of the stems of the conditions in a generic filter is an infinite set of natural numbers.
Suppose that for a set `A` of the ground model the members of each set in the merging family which
are contained in `A` form a set in the family. Then the generic set is almost contained in `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}} {p : Set (Finset ℕ)}
  {o : Finset ℕ} {G : Set ZFSet.{u}}

/-- The union of the stems of the conditions in a filter. -/
def realSet (H : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ℕ :=
  {a | ∃ p o, st p ∈ G ∧ IsCond H p o ∧ a ∈ o}

variable {hH : Merging V H} (hG : IsGeneric (poset hH) G)
include hG

/-- Every element of the generic set belongs to a node of each condition in the filter. -/
theorem realSet_sub (hp : st p ∈ G) {a : ℕ} (ha : a ∈ realSet H G) : ∃ s ∈ p, a ∈ s := by
  obtain ⟨q, o, hq, hqo, hao⟩ := ha
  obtain ⟨x, hx, h1, h2⟩ := hG.directed hp hq
  obtain ⟨hx, -, h1⟩ := le_iff.mp h1
  obtain ⟨-, -, h2⟩ := le_iff.mp h2
  obtain ⟨r, u, -, hru, rfl⟩ := mem_poset.mp hx
  exact ⟨u, st_subset_st.mp h1 hru.stem, (hqo.ext u (st_subset_st.mp h2 hru.stem)).1 hao⟩

/-- The generic set is infinite. -/
theorem realSet_infinite (m : ℕ) : ∃ a ∈ realSet H G, m ≤ a := by
  have hQ : DefinablePred V (fun ρ ↦ ∃ o : Finset ℕ, IsCond H (rd (Finset ℕ) (ρ 0)) o ∧
      ∃ a ∈ o, m ≤ a) :=
    ex_coded (.and (STerm.isCond hH.mem (.ofDef (.var 1)) (.ofDef (.var 0))) (ex_coded (.and
      (Term.finMem (.ofDef (.var 0)) (.ofDef (.var 1))) ((Term.const m).le (.ofDef (.var 0))))))
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun x ↦ ∃ o : Finset ℕ, IsCond H (rd (Finset ℕ) x) o ∧ ∃ a ∈ o, m ≤ a)
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
      obtain ⟨u, hu, ⟨a, ha⟩, hm⟩ := hH.exists_mem (hH.tail (hpo.steps o hpo.stem) m)
      have hr : Real V (above (o ∪ u) p) :=
        STerm.real (T := above (o ∪ u) p) (.above (.const _) (.const hp))
      have hc := hpo.above hu.2.2
      exact ⟨_, st_mem hr hc, st_le hr hp hc hpo above_subset, o ∪ u, by rwa [rd_st], a,
        Finset.mem_union_right _ ha, hm a ha⟩
  obtain ⟨p, -, -, -, rfl⟩ := mem_poset.mp (hG.subset hx)
  rw [rd_st] at h
  obtain ⟨o, hpo, a, hao, hma⟩ := h
  exact ⟨a, ⟨p, o, hx, hpo, hao⟩, hma⟩

/-- **Almost inclusion.** The generic set is almost contained in each set `A` of the ground model
such that the members contained in `A` of a set in the family form a set in the family. -/
theorem realSet_almost {A : Set ℕ} (hA : Real V A)
    (h : ∀ C : Set (Finset ℕ), st C ∈ H → st {u ∈ C | ∀ a ∈ u, a ∈ A} ∈ H) :
    ∃ m, ∀ a ∈ realSet H G, m ≤ a → a ∈ A := by
  have hQ : DefinablePred V (fun ρ ↦ ∃ o : Finset ℕ, IsCond H (rd (Finset ℕ) (ρ 0)) o ∧
      ∀ s ∈ rd (Finset ℕ) (ρ 0), ∀ a ∈ s, a ∉ o → a ∈ A) := by
    refine ex_coded (.and (STerm.isCond hH.mem (.ofDef (.var 1)) (.ofDef (.var 0))) ?_)
    rdef
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun x ↦ ∃ o : Finset ℕ, IsCond H (rd (Finset ℕ) x) o ∧
      ∀ s ∈ rd (Finset ℕ) x, ∀ a ∈ s, a ∉ o → a ∈ A)
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
      let q : Set (Finset ℕ) := {s ∈ p | ∀ a ∈ s, a ∉ o → a ∈ A}
      have hq : Real V q := STerm.real (T := q) (by rdef)
      have hqo : IsCond H q o := by
        refine ⟨⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩, fun s hs ↦ hpo.ext s hs.1, fun s hs ↦ ?_⟩
        refine hH.up (h _ (hpo.steps s hs.1))
          (STerm.real (T := Steps q s) (.steps (.const hq) (.const s))) ?_
        rintro u ⟨⟨h0, h1, h2⟩, hu⟩
        exact ⟨h0, h1, h2, fun a ha hao ↦ (Finset.mem_union.mp ha).elim (hs.2 a · hao) (hu a)⟩
      exact ⟨_, st_mem hq hqo, st_le hq hp hqo hpo fun _ h ↦ h.1, o, by rwa [rd_st], by
        rw [rd_st]; exact fun s hs ↦ hs.2⟩
  obtain ⟨p, -, -, -, rfl⟩ := mem_poset.mp (hG.subset hx)
  rw [rd_st] at h
  obtain ⟨o, -, h⟩ := h
  obtain ⟨m, hm⟩ := exists_bound o
  refine ⟨m, fun a ha hma ↦ ?_⟩
  obtain ⟨s, hs, has⟩ := realSet_sub hG hx ha
  exact h s hs a has fun hao ↦ absurd (hm a hao) (not_lt.mpr hma)

omit hG [TransitiveModel V] hH

/-- The generic set belongs to the generic extension. -/
theorem realSet_mem {M : CTM.{u}} {hH : Merging M.carrier H} (hG : IsGeneric (poset hH) G) :
    st (realSet H G) ∈ (M.extend _ hG).carrier := by
  have hGs : genericSet (poset hH) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension (poset hH) hG.toIsFilter
  have hHW : H ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hH.mem
  refine STerm.real (N := (M.extend _ hG).carrier) ?_
  have h1 : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ o : Finset ℕ,
      IsCond H (rd (Finset ℕ) (ρ 0)) o ∧ de ℕ (ρ 1) ∈ o) :=
    ex_coded (.and (STerm.isCond hHW (.ofDef (.var 1)) (.ofDef (.var 0)))
      (Term.finMem (.ofDef (.var 2)) (.ofDef (.var 0))))
  have h : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ x ∈ genericSet (poset hH) G,
      ∃ o : Finset ℕ, IsCond H (rd (Finset ℕ) x) o ∧ de ℕ (ρ 0) ∈ o) := .bex' (.const hGs) h1
  refine h.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨x, hx, o, ho, ha⟩
    have hx := (mem_genericSet hG.subset).mp hx
    obtain ⟨p, -, -, -, rfl⟩ := mem_poset.mp (hG.subset hx)
    rw [rd_st] at ho
    exact ⟨p, o, hx, ho, ha⟩
  · rintro ⟨p, o, hp, ho, ha⟩
    exact ⟨_, (mem_genericSet hG.subset).mpr hp, o, by rwa [rd_st], ha⟩

end TopologyByExample.Forcing.MergeTree
