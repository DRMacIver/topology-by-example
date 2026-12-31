/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakGame
public import TopologyByExample.Theorems.CompactFiniteDichotomy
import all TopologyByExample.Theorems.AlphaOneWeakGame
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact-finite sets and a weak base at infinity

Each weak stage controls the compact-finite sets of the ordinary space.
With Lindelöfness this gives relatively compact sets. With compact point
closures it gives countability of every compact-finite subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames

variable {X : Type*} [TopologicalSpace X] [Weak (OnePoint X)]

/-- A countable family that covers each subset with compact closure
in a single member and meets every compact-finite set finitely. -/
theorem compact_finite_stages :
    ∃ D : ℕ → Set X, (∀ K : Set X, IsCompact (closure K) → ∃ n, K ⊆ D n) ∧
      ∀ n, ∀ B ∈ compactFinite X, (D n ∩ B).Finite := by
  have : Weak X := weak_base_of_onePoint
  have : SequentialSpace X := RadialMore.sequential
  obtain ⟨E, -, hco, ht⟩ := stages_of_weak (X := X)
  refine ⟨fun n ↦ {x : X | closure {x} ⊆ E n}, fun K hk ↦ ?_, fun n B hb ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hco _ isClosed_closure hk
    exact ⟨n, fun _ hx ↦ (closure_mono (singleton_subset_iff.mpr hx)).trans hn⟩
  by_contra hi
  obtain ⟨S, hs, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have hf (K : Set X) (hk : IsCompact K) : (S ∩ K).Finite :=
    (hb K hk).subset (inter_subset_inter_left _ (hs.trans inter_subset_right))
  have hcl := closed_specialisations (.inl inferInstance) hc hf
  have hk := ht n _ (iUnion₂_subset fun _ hx ↦ (hs hx).1) hcl
  exact hin ((hf _ hk).subset fun x hx ↦
    ⟨hx, mem_iUnion₂.mpr ⟨x, hx, subset_closure rfl⟩⟩)

/-- Compact point closures put each point in one of the sets above. -/
theorem countable_compact_finite (h : ∀ x : X, IsCompact (closure {x}))
    (B : Set X) (hb : B ∈ compactFinite X) : B.Countable := by
  obtain ⟨D, hco, hf⟩ := compact_finite_stages (X := X)
  refine (countable_iUnion fun n ↦ (hf n B hb).countable).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := hco _ (h x)
  exact mem_iUnion.mpr ⟨n, hn rfl, hx⟩

variable [LindelofSpace X]

/-- In a Lindelöf space a set meeting every compact-finite set only
finitely can be covered by a finite part of any open cover of the space. -/
theorem relative_stages :
    ∃ D : ℕ → Set X, (∀ K : Set X, IsCompact (closure K) → ∃ n, K ⊆ D n) ∧
      ∀ n, WayBelowOpen (D n) univ := by
  obtain ⟨D, hco, hf⟩ := compact_finite_stages (X := X)
  exact ⟨D, hco, fun n ↦ compactFinite.wayBelow (hf n)⟩

/-- Saturating the stages also covers points specialising to a fixed
countable set, if we first add at most one extra point per stage. -/
theorem sigma_of_exceptions {E : Set X} (he : E.Countable)
    (h : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsCompact (closure {p}) ∨ p ∈ E) :
    SigmaRelative X := by
  obtain ⟨D, hco, hf⟩ := compact_finite_stages (X := X)
  obtain ⟨f, hfi⟩ := countable_iff_exists_injOn.mp he
  let F (n : ℕ) := {x ∈ E | f x = n}
  have hF (n : ℕ) : (F n).Subsingleton := fun _ hx _ hy ↦
    hfi hx.1 hy.1 (hx.2.trans hy.2.symm)
  have hw (n : ℕ) : WayBelowOpen (D n ∪ F n) univ := by
    apply compactFinite.wayBelow
    intro B hb
    rw [union_inter_distrib_right]
    exact (hf n B hb).union ((hF n).finite.inter_of_left _)
  refine ⟨fun n ↦ saturation (D n ∪ F n), eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
  · obtain ⟨p, hp, hk | hd⟩ := h x
    · obtain ⟨n, hn⟩ := hco _ hk
      exact mem_iUnion.mpr ⟨n, mem_saturation_iff.mpr ⟨p, Or.inl (hn rfl), hp⟩⟩
    exact mem_iUnion.mpr ⟨f p, mem_saturation_iff.mpr ⟨p, Or.inr ⟨hd, rfl⟩, hp⟩⟩
  have hc : univ ⊆ ⋃₀ U := by
    intro x _
    obtain ⟨A, ha, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_sUnion.mpr ⟨A, ha, hx rfl⟩
  obtain ⟨V, hv, hf, hs⟩ := (hw n).2 U hu.2.1 hc
  exact ⟨V, hv, hf, fun _ hx ↦ hx _ ⟨isOpen_sUnion fun _ he ↦ hu.2.1 _ (hv he), hs⟩⟩

/-- The controlling sets are relatively compact, and countably many exceptional
points are allowed when they are used to cover the space. -/
theorem relative_sigma :
    (∃ D : ℕ → Set X, (∀ K : Set X, IsCompact (closure K) → ∃ n, K ⊆ D n) ∧
      ∀ n, WayBelowOpen (D n) univ) ∧
    ∀ E : Set X, E.Countable →
      (∀ x : X, ∃ p ∈ closure ({x} : Set X), IsCompact (closure {p}) ∨ p ∈ E) →
        SigmaRelative X :=
  ⟨relative_stages, fun _ he h ↦ sigma_of_exceptions he h⟩

/-- Saturating the relatively compact sets covers every point having a
specialisation with compact closure. -/
theorem sigma_of_stages
    (h : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsCompact (closure {p})) :
    SigmaRelative X := by
  apply sigma_of_exceptions countable_empty
  intro x
  obtain ⟨p, hp, hk⟩ := h x
  exact ⟨p, hp, Or.inl hk⟩

/-- If point closures themselves are compact we may take the point as its
own specialisation. -/
theorem sigma_of_points (h : ∀ x : X, IsCompact (closure {x})) : SigmaRelative X :=
  sigma_of_stages fun x ↦ ⟨x, subset_closure rfl, h x⟩

end TopologyByExample.OnePointTests
