/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Coherence
public import TopologyByExample.Theorems.ShoreSets.Folds
public import TopologyByExample.Theorems.SparseTwin007

/-!
# Hereditary unicoherence of a Cantor family of arms

A compact connected subset meets each arm in a connected or empty set. This
follows by taking nested clopen neighborhoods of the arm index and intersecting
the corresponding closed pieces of the bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

variable {X : Type*} [TopologicalSpace X]

/-- The part of a family of arms indexed by a given set. -/
def sector (F : Index → Set X) (U : Set Index) := {x | ∃ s ∈ U, x ∈ F s}

/-- A family covering the space, with only a common root shared by distinct arms.
Closed collections of labels give closed unions of arms. -/
structure Bouquet (F : Index → Set X) (r : X) : Prop where
  /-- Every point belongs to an arm. -/
  cover : ∀ x, ∃ s, x ∈ F s
  /-- The root belongs to every arm. -/
  root : ∀ s, r ∈ F s
  /-- Two different arms have no further common points. -/
  common : ∀ ⦃x s t⦄, x ∈ F s → x ∈ F t → s ≠ t → x = r
  /-- Closed subfamilies have closed union. -/
  closed : ∀ ⦃U⦄, IsClosed U → IsClosed (sector F U)

namespace Bouquet

variable {F : Index → Set X} {r : X} {K : Set X} (h : Bouquet F r)
include h

/-- Every individual arm is closed. -/
theorem isClosed (s : Index) : IsClosed (F s) := by
  simpa [sector] using h.closed (isClosed_singleton (X := Index) (x := s))

/-- A binary split covers the bouquet. -/
theorem split (U : Set Index) : K ⊆ sector F U ∪ sector F Uᶜ := by
  intro x _
  obtain ⟨s, hs⟩ := h.cover x
  exact (em (s ∈ U)).elim (fun hu ↦ Or.inl ⟨s, hu, hs⟩) (fun hu ↦ Or.inr ⟨s, hu, hs⟩)

/-- The two sides of a split can only meet at the root. -/
theorem eq_root {U : Set Index} {x : X} (hx : x ∈ sector F U ∩ sector F Uᶜ) : x = r := by
  obtain ⟨⟨s, hs, hx⟩, t, ht, hy⟩ := hx
  exact h.common hx hy (fun e ↦ ht (e ▸ hs))

/-- A preconnected set meeting two different arms contains the root. -/
theorem root_mem (hk : IsPreconnected K) {s t : Index} (hst : s ≠ t)
    {x y : X} (hx : x ∈ K) (hs : x ∈ F s) (hy : y ∈ K) (ht : y ∈ F t) : r ∈ K := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hst
  let U := {u : Index | u i = s i}
  have hu : IsClopen U := (isClopen_discrete {s i}).preimage (continuous_apply i)
  obtain ⟨z, hz, hboth⟩ := isPreconnected_closed_iff.mp hk _ _
    (h.closed hu.isClosed) (h.closed hu.isOpen.isClosed_compl) (h.split U)
    ⟨x, hx, s, rfl, hs⟩ ⟨y, hy, t, Ne.symm hi, ht⟩
  exact h.eq_root hboth ▸ hz

/-- A connected set missing the root is contained in one arm. -/
theorem subset_arm (hk : IsPreconnected K) (hr : r ∉ K) : ∃ s, K ⊆ F s := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨fun _ ↦ false, empty_subset _⟩
  obtain ⟨s, hs⟩ := h.cover x
  refine ⟨s, fun y hy ↦ ?_⟩
  obtain ⟨t, ht⟩ := h.cover y
  have he : s = t := Classical.byContradiction fun he ↦
    hr (h.root_mem hk he hx hs hy ht)
  exact he.symm ▸ ht

private theorem intersect_sector {U : Set Index} (hu : IsClopen U) (hk : IsPreconnected K) :
    IsPreconnected (K ∩ sector F U) :=
  preconnected_inter (h.closed hu.isClosed) (h.closed hu.isOpen.isClosed_compl)
    (fun _ hx _ hy ↦ (h.eq_root hx).trans (h.eq_root hy).symm) hk (h.split U)

variable [T2Space X] [NormalSpace X]

/-- Intersecting a subcontinuum with an arm preserves preconnectedness. -/
theorem intersect_arm (hc : IsCompact K) (hk : IsPreconnected K) (s : Index) :
    IsPreconnected (K ∩ F s) := by
  let U := fun n : ℕ ↦ {t : Index | ∀ i < n, t i = s i}
  have hu (n : ℕ) : IsClopen (U n) := by
    rw [show U n = ⋂ i ∈ Finset.range n, {t : Index | t i = s i} by
      ext; simp [U]]
    exact isClopen_biInter_finset fun i _ ↦
      (isClopen_discrete {s i}).preimage (continuous_apply i)
  let D := fun n ↦ K ∩ sector F (U n)
  have hd : Antitone D := by
    rintro i j hij x ⟨hx, t, ht, hxt⟩
    exact ⟨hx, t, fun k hk ↦ ht k (hk.trans_le hij), hxt⟩
  have he : K ∩ F s = ⋂ n, D n := by
    ext x
    constructor
    · exact fun hx ↦ mem_iInter.mpr fun n ↦ ⟨hx.1, s, fun _ _ ↦ rfl, hx.2⟩
    · intro hx
      refine ⟨(mem_iInter.mp hx 0).1, ?_⟩
      obtain ⟨t, ht⟩ := h.cover x
      by_cases hr : x = r
      · exact hr.symm ▸ h.root s
      have hts : t = s := by
        funext i
        obtain ⟨u, hu, hxu⟩ := (mem_iInter.mp hx (i + 1)).2
        have e : t = u := Classical.byContradiction fun h' ↦ hr (h.common ht hxu h')
        exact e.symm ▸ hu i (Nat.lt_succ_self _)
      exact hts ▸ ht
  rw [he]
  exact CompactLimits.isPreconnected_iInter D hd
    (fun n ↦ hc.inter_right (h.closed (hu n).isClosed))
    (fun n ↦ hc.isClosed.inter (h.closed (hu n).isClosed))
    (fun n ↦ h.intersect_sector (hu n) hk)

/-- A bouquet with hereditarily unicoherent arms is hereditarily unicoherent. -/
theorem coherent (hf : ∀ s, Coherent (F s)) {A B : Set X} (ha : IsCompact A)
    (pa : IsPreconnected A) (hb : IsCompact B) (pb : IsPreconnected B) :
    IsPreconnected (A ∩ B) := by
  have hconn (s : Index) : IsPreconnected ((A ∩ B) ∩ F s) := by
    rw [show (A ∩ B) ∩ F s = (A ∩ F s) ∩ (B ∩ F s) by ext; simp; tauto]
    exact hf s inter_subset_right inter_subset_right
      (ha.inter_right (h.isClosed s)) (h.intersect_arm ha pa s)
      (hb.inter_right (h.isClosed s)) (h.intersect_arm hb pb s)
  by_cases hr : r ∈ A ∩ B
  · apply isPreconnected_of_forall r
    intro x hx
    obtain ⟨s, hs⟩ := h.cover x
    exact ⟨_, inter_subset_left, ⟨hr, h.root s⟩, ⟨hx, hs⟩, hconn s⟩
  · have hs : ∃ s, A ∩ B ⊆ F s := by
      by_cases hra : r ∈ A
      · obtain ⟨s, hs⟩ := h.subset_arm pb (fun hrb ↦ hr ⟨hra, hrb⟩)
        exact ⟨s, inter_subset_right.trans hs⟩
      · obtain ⟨s, hs⟩ := h.subset_arm pa hra
        exact ⟨s, inter_subset_left.trans hs⟩
    obtain ⟨s, hs⟩ := hs
    simpa only [inter_eq_self_of_subset_left hs] using hconn s

end Bouquet

end TopologyByExample.ShoreSets
