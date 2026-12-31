/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Size
public import TopologyByExample.Operators.PairedSpace

/-!
# Disjoint sets of atoms realizing every small prescription

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {t : Scale} {K : Type} (M : Matrix t K)

/-- The atoms realizing a request. A request with contradictory entries
at a repeated coordinate has no realizations. -/
def matchesRequest (r : t.Request K) : Set t.Atom :=
  {a | M.first a = r.1 ∧ ∀ i, M.bit a (r.2.1 i) = r.2.2 i}

theorem many_matches (r : t.Request K) (hn : (matchesRequest M r).Nonempty) :
    #t.Atom ≤ #(matchesRequest M r) := by
  obtain ⟨a, ha⟩ := hn
  have h : Full (fun a ↦ (M.first a, M.bit a)) t.bound := M.realize
  have hf : #(range r.2.1) ≤ t.bound := mk_range_le.trans_eq (mk_index _)
  refine (Full.mk_pattern h r.1 _ hf (M.bit a)).trans (mk_le_mk_of_subset ?_)
  intro z hz
  exact ⟨hz.1, fun i ↦ (hz.2 _ (mem_range_self i)).trans (ha.2 i)⟩

/-- For each colour, a set of atoms meeting every consistent request.
We need not assign a colour to the remaining atoms here. -/
theorem disjoint_full (hk : #K ≤ #t.Atom) :
    ∃ A : t.Atom → Set t.Atom, Pairwise (fun c d ↦ Disjoint (A c) (A d)) ∧
      ∀ c, Full (fun a : A c ↦ (M.first a.val, M.bit a.val)) t.bound := by
  let R := {r : t.Request K | (matchesRequest M r).Nonempty}
  have hm : #(t.Atom × R) ≤ #t.Atom := mk_pairs_le t.atom_infinite le_rfl
    ((mk_set_le _).trans (t.mk_request hk))
  obtain ⟨f, hf, hs⟩ := exists_injective_choice (fun p : t.Atom × R ↦ matchesRequest M p.2.val)
    (fun p ↦ hm.trans (many_matches M p.2.val p.2.property))
  let A (c : t.Atom) := range fun r : R ↦ f (c, r)
  refine ⟨A, fun c d h ↦ disjoint_left.mpr ?_, fun c k F hF b ↦ ?_⟩
  · rintro _ ⟨r, rfl⟩ ⟨s, he⟩
    exact h (congrArg Prod.fst (hf he.symm))
  obtain ⟨j⟩ := (inferInstance : Nonempty t.Column)
  have hm' : #(insert j F : Set t.Column) ≤ t.bound := by
    rw [← singleton_union]
    exact (mk_union_le _ _).trans (add_le_of_le t.bound_infinite
      ((le_aleph0_iff_set_countable.mpr (countable_singleton j)).trans t.bound_infinite) hF)
  obtain ⟨u, hu⟩ := list_set (hm'.trans (mk_index _).ge) (insert_nonempty j F)
  let r : t.Request K := (k, u, b ∘ u)
  obtain ⟨a, ha, hb⟩ := M.realize k _ hm' b
  let s : R := ⟨r, a, ha, fun i ↦ hb _ (hu ▸ mem_range_self i)⟩
  refine ⟨⟨f (c, s), mem_range_self s⟩, (hs (c, s)).1, fun l hl ↦ ?_⟩
  obtain ⟨i, rfl⟩ := show l ∈ range u by rw [hu]; exact mem_insert_of_mem _ hl
  exact (hs (c, s)).2 i

end

end TopologyByExample.StarUltrafilters
