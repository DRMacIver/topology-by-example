/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Arms
import TopologyByExample.Theorems.SparseTwin007

/-!
# Clopen sectors and intersections with a spoke

Nesting the clopen sectors around a spoke proves that cutting a subcontinuum
down to that spoke always leaves it connected or empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


/-- Height zero. -/
def start : Height := ⟨0, by simp⟩

/-- The common vertex of the fan. -/
def apex : Space := point (fun _ => false) start

theorem point_start (c : Address) : point c start = apex :=
  eq_iff.mpr (.inl ⟨rfl, rfl⟩)

theorem apex_mem (c : Address) : apex ∈ spoke c := ⟨_, point_start c⟩

theorem address_eq {c d : Address} {s t : Height}
    (h : point c s = point d t) (hn : point c s ≠ apex) : c = d := by
  rcases eq_iff.mp h with h | h
  · exact (hn (eq_iff.mpr (.inl ⟨h.1, rfl⟩))).elim
  exact h.1

/-- The sector spanned by a set of addresses. -/
def sector (U : Set Address) : Set Space :=
  ⋃ c ∈ U, spoke c

theorem mem_sector {c : Address} {U : Set Address} (hc : c ∈ U) : spoke c ⊆ sector U :=
  fun _ hx => mem_iUnion₂.mpr ⟨c, hc, hx⟩

theorem address_mem {c : Address} {t : Height} {U : Set Address}
    (h : point c t ∈ sector U) (hn : point c t ≠ apex) : c ∈ U := by
  obtain ⟨d, hd, s, he⟩ := mem_iUnion₂.mp h
  exact (address_eq he.symm hn).symm ▸ hd

theorem closed_sector {U : Set Address} (hu : IsClosed U) : IsClosed (sector U) := by
  have he : sector U = (fun p : Address × Height => point p.1 p.2) '' (U ×ˢ univ) := by
    ext x
    constructor
    · intro h
      obtain ⟨c, hc, t, he⟩ := mem_iUnion₂.mp h
      exact ⟨(c, t), ⟨hc, mem_univ _⟩, he⟩
    rintro ⟨⟨c, t⟩, ⟨hc, -⟩, rfl⟩
    exact mem_sector hc (mem_range_self t)
  rw [he]
  exact ((hu.isCompact.prod isCompact_univ).image continuous_quot).isClosed

theorem sectors_cover {K : Set Space} (U : Set Address) : K ⊆ sector U ∪ sector Uᶜ := by
  intro x _
  obtain ⟨c, t, rfl⟩ := exists_rep x
  by_cases h : c ∈ U
  · exact .inl (mem_sector h (mem_range_self t))
  exact .inr (mem_sector (mem_compl h) (mem_range_self t))

theorem sectors_meet {U : Set Address} {x : Space} (h : x ∈ sector U ∩ sector Uᶜ) :
    x = apex := by
  obtain ⟨c, t, rfl⟩ := exists_rep x
  by_contra hn
  exact (address_mem h.2 hn) (address_mem h.1 hn)

/-- A closed sector over a clopen set cuts every connected set in a
connected or empty set. -/
theorem cut_sector {U : Set Address} (hu : IsClopen U) {K : Set Space} (hp : IsPreconnected K) :
    IsPreconnected (K ∩ sector U) :=
  DendroidPasting.cut (closed_sector hu.1) (closed_sector hu.compl.1)
    (fun _ h _ g => (sectors_meet h).trans (sectors_meet g).symm) hp (sectors_cover U)

private def cell (c : Address) (n : ℕ) : Set Address := {d | ∀ i < n, d i = c i}

private theorem clopen_cell (c : Address) (n : ℕ) : IsClopen (cell c n) := by
  induction n with
  | zero =>
    rw [show cell c 0 = univ by ext; simp [cell]]
    exact isClopen_univ
  | succ n ih =>
    rw [show cell c (n + 1) = cell c n ∩ (fun d : Address => d n) ⁻¹' {c n} by
      ext d
      exact Nat.forall_lt_succ_right]
    exact ih.inter ((show IsClopen ({c n} : Set Bool) from
      ⟨isClosed_singleton, isOpen_discrete _⟩).preimage (continuous_apply n))

theorem cut_spoke {K : Set Space} (hk : IsCompact K) (hp : IsPreconnected K) (c : Address) :
    IsPreconnected (K ∩ spoke c) := by
  let F (n : ℕ) := K ∩ sector (cell c n)
  have hm : Antitone F := by
    intro i j hij x hx
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp hx.2
    have hdi : d ∈ cell c i := fun k hk => hd k (hk.trans_le hij)
    exact ⟨hx.1, mem_sector hdi hxd⟩
  have he : K ∩ spoke c = ⋂ n, F n := by
    ext x
    constructor
    · exact fun hx => mem_iInter.mpr fun n => ⟨hx.1,
        mem_sector (show c ∈ cell c n from fun _ _ => rfl) hx.2⟩
    intro hx
    refine ⟨(mem_iInter.mp hx 0).1, ?_⟩
    by_cases hn : x = apex
    · exact hn.symm ▸ apex_mem c
    obtain ⟨d, t, rfl⟩ := exists_rep x
    have hd : d = c := funext fun i =>
      address_mem (mem_iInter.mp hx (i + 1)).2 hn i (Nat.lt_succ_self i)
    subst d
    exact mem_range_self t
  rw [he]
  have hc (n) : IsCompact (F n) := hk.inter_right (closed_sector (clopen_cell c n).1)
  exact CompactLimits.isPreconnected_iInter F hm hc (fun n => (hc n).isClosed)
    fun n => cut_sector (clopen_cell c n) hp

/-- A connected subset off the vertex stays on the spoke of any of its points. -/
theorem one_spoke {K : Set Space} (hp : IsPreconnected K) (ho : apex ∉ K)
    {c : Address} {t : Height} (ht : point c t ∈ K) : K ⊆ spoke c := by
  intro x hx
  obtain ⟨d, u, rfl⟩ := exists_rep x
  suffices d = c by subst d; exact mem_range_self u
  by_contra hne
  obtain ⟨n, hn⟩ := Function.ne_iff.mp hne
  let U := cell c (n + 1)
  have hc : c ∈ U := fun _ _ => rfl
  have hd : d ∈ Uᶜ := fun h => hn (h n (Nat.lt_succ_self n))
  have hu : IsClopen U := clopen_cell _ _
  obtain ⟨z, hz, h⟩ := isPreconnected_closed_iff.mp hp _ _ (closed_sector hu.1)
    (closed_sector hu.compl.1) (sectors_cover U) ⟨_, ht, mem_sector hc (mem_range_self t)⟩
      ⟨_, hx, mem_sector hd (mem_range_self u)⟩
  exact ho (sectors_meet h ▸ hz)

end TopologyByExample.FoldedFan
