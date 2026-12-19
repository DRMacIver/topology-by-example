/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact traces of sequences and the k-Rothberger property

The index sets on which a sequence is contained in a compact set form
an ideal. The k-Rothberger property gives a selection principle for its
positive sets, and it suffices to bound countable subsets to obtain
compact bounds for arbitrary subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X]

private def avoiding (B : Set X) : Set (Set X) := {U | IsOpen U ∧ ¬ B ⊆ U}

private theorem legal_avoiding {B : Set X} (h : ¬∃ K : Set X, IsCompact K ∧ B ⊆ K) :
    Legal .compact (avoiding B) := by
  have hc : Covers .compact (avoiding B) := by
    intro K hk
    have hn : ¬ B ⊆ saturation K := fun hs ↦ h ⟨_, IsCompact.saturation hk, hs⟩
    obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
    have hx'' : ¬ ∀ U : Set X, IsOpen U ∧ K ⊆ U → x ∈ U := hx'
    obtain ⟨U, hU⟩ := not_forall.mp hx''
    obtain ⟨⟨ho, hu⟩, hm⟩ := not_imp.mp hU
    exact ⟨U, ⟨ho, fun hs ↦ hm (hs hx)⟩, hu⟩
  obtain ⟨U, hu, _⟩ := hc _ isCompact_empty
  exact ⟨⟨U, hu⟩, fun _ h ↦ h.1, fun _ h ↦ h.2 (subset_univ _), hc⟩

/-- In a k-Lindelöf space it suffices to bound the ranges of sequences. -/
theorem compact_of_sequence_bounds (h : CountableSubcover .compact X) {B : Set X}
    (hb : ∀ f : ℕ → X, (∀ n, f n ∈ B) → ∃ K : Set X, IsCompact K ∧ range f ⊆ K) :
    ∃ K : Set X, IsCompact K ∧ B ⊆ K := by
  by_contra hn
  obtain ⟨V, hv, hc, hd⟩ := h.out _ (legal_avoiding hn)
  obtain ⟨W, hw, _⟩ := hd _ isCompact_empty
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  choose f hf hmiss using fun n ↦ not_subset.mp (hv (mem_range_self n)).2
  obtain ⟨K, hk, hs⟩ := hb f hf
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hd K hk
  exact hmiss n (hsub (hs (mem_range_self n)))

/-- Index sets whose image is contained in some compact subset of the space. -/
@[expose] def compactTraces (f : ℕ → X) : Set (Set ℕ) :=
  {s | ∃ C : Set X, IsCompact C ∧ f '' s ⊆ C}

namespace compactTraces

variable {f : ℕ → X}

/-- A finite image is compact. -/
theorem finite (s : Set ℕ) (hs : s.Finite) : s ∈ compactTraces f :=
  ⟨_, (hs.image f).isCompact, Subset.rfl⟩

/-- A compact bound on a set also bounds every subset. -/
theorem mono ⦃s t : Set ℕ⦄ (hs : s ⊆ t) (ht : t ∈ compactTraces f) : s ∈ compactTraces f := by
  obtain ⟨K, hk, hsub⟩ := ht
  exact ⟨K, hk, (image_mono hs).trans hsub⟩

/-- Two compact bounds can be combined. -/
theorem union ⦃s t : Set ℕ⦄ (hs : s ∈ compactTraces f) (ht : t ∈ compactTraces f) :
    s ∪ t ∈ compactTraces f := by
  obtain ⟨K, hk, hsub⟩ := hs
  obtain ⟨L, hl, hsub'⟩ := ht
  exact ⟨_, hk.union hl, by rw [image_union]; exact union_subset_union hsub hsub'⟩

/-- An infinite subsequence with a limit gives an infinite compactly
bounded subset of the prescribed index set. -/
theorem tall {B : Set X} (hf : ∀ n, f n ∈ B)
    (hb : ∀ g : ℕ → X, (∀ n, g n ∈ B) →
      ∃ x : X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (g ∘ φ) atTop (𝓝 x))
    (s : Set ℕ) (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ t ∈ compactTraces f := by
  let e := hs.natEmbedding s
  let a : ℕ → ℕ := fun n ↦ (e n).val
  have ha : Function.Injective a := Subtype.val_injective.comp e.injective
  obtain ⟨x, φ, hm, ht⟩ := hb (f ∘ a) fun _ ↦ hf _
  refine ⟨range (a ∘ φ), range_subset_iff.mpr (fun n ↦ (e (φ n)).property),
    infinite_range_of_injective (ha.comp hm.injective), _, ht.isCompact_insert_range, ?_⟩
  rw [← range_comp]
  exact subset_insert _ _

/-- A k-Rothberger selection applied to opens missing at least one
point from each image selects indices whose image has no compact bound. -/
theorem select (h : Wins .compact .one .sequence X) (S : ℕ → Set ℕ)
    (hs : ∀ n, S n ∉ compactTraces f) :
    ∃ g : ℕ → ℕ, (∀ n, g n ∈ S n) ∧ range g ∉ compactTraces f := by
  let U (n : ℕ) := avoiding (f '' S n)
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw U fun n ↦ legal_avoiding (hs n)
  have pick (n : ℕ) : ∃ i ∈ S n, ∀ V ∈ F U n, f i ∉ V := by
    obtain ⟨hsub, V, he⟩ := hr n
    have hv : V ∈ U n := hsub (by rw [he]; exact mem_singleton _)
    obtain ⟨_, ⟨i, hi, rfl⟩, hm⟩ := not_subset.mp hv.2
    rw [he]
    exact ⟨i, hi, by simpa using hm⟩
  choose g hg hmiss using pick
  refine ⟨g, hg, ?_⟩
  rintro ⟨C, hC, hsub⟩
  obtain ⟨V, hv, hcv⟩ := hc C hC
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hmiss n V hn (hcv (hsub (mem_image_of_mem _ (mem_range_self n))))

end compactTraces

end TopologyByExample.CoverGames

end

/-!
## Compact traces in compactly coherent spaces

If a sequence escapes every compact set, each compact set meets the closures
of only finitely many singleton values. Compact coherence then makes the
union of those closures along any tail closed. Their complements form an open
cover with no finite subcover of the range.
-/

public section

open Set Topology

namespace TopologyByExample.CoverGames.compactTraces

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X] {f : ℕ → X} {B : Set X}

/-- A sequence in a set way below a compactly coherent space has an infinite
compactly bounded trace on every infinite set of indices. -/
theorem tall_kOne (hf : ∀ n, f n ∈ B) (hb : WayBelowOpen B univ) (s : Set ℕ)
    (hs : s.Infinite) : ∃ t ⊆ s, t.Infinite ∧ t ∈ compactTraces f := by
  classical
  by_contra hn
  let I (K : Set X) := {n ∈ s | f n ∈ saturation K}
  have hi (K : Set X) (hk : IsCompact K) : (I K).Finite := by
    by_contra hinf
    exact hn ⟨I K, fun _ h ↦ h.1, hinf, _, IsCompact.saturation hk,
      image_subset_iff.mpr (fun _ h ↦ h.2)⟩
  let D (m : ℕ) := ⋃ i ∈ {i ∈ s | m ≤ i}, closure ({f i} : Set X)
  have hd (m : ℕ) : IsClosed (D m) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
    let T := {i ∈ I K | m ≤ i}
    have ht : T.Finite := (hi K hk).subset fun _ h ↦ h.1
    have heq : (Subtype.val : K → X) ⁻¹' D m =
        Subtype.val ⁻¹' (⋃ i ∈ T, closure ({f i} : Set X)) := by
      ext x
      constructor
      · intro h
        obtain ⟨i, ⟨his, hmi⟩, hxi⟩ := mem_iUnion₂.mp (show x.val ∈ D m from h)
        exact mem_iUnion₂.mpr
          ⟨i, ⟨⟨his, mem_saturation_iff.mpr ⟨x, x.property, hxi⟩⟩, hmi⟩, hxi⟩
      · intro h
        obtain ⟨i, ⟨hi', hmi⟩, hxi⟩ := mem_iUnion₂.mp
          (show x.val ∈ ⋃ i ∈ T, closure ({f i} : Set X) from h)
        exact mem_iUnion₂.mpr ⟨i, ⟨hi'.1, hmi⟩, hxi⟩
    rw [heq]
    exact (ht.isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage continuous_subtypeVal
  let U (m : ℕ) := (D m)ᶜ
  have hcov : univ ⊆ ⋃₀ range U := by
    intro x _
    obtain ⟨b, hb'⟩ := (hi {x} isCompact_singleton).bddAbove
    refine mem_sUnion.mpr ⟨_, mem_range_self (b + 1), ?_⟩
    intro h
    obtain ⟨i, ⟨his, hbi⟩, hx⟩ := mem_iUnion₂.mp (show x ∈ D (b + 1) from h)
    exact (Nat.not_succ_le_self b) (hbi.trans (hb' ⟨his, mem_saturation_iff.mpr ⟨x, rfl, hx⟩⟩))
  obtain ⟨F, hsub, hfin, hc⟩ := hb.2 (range U)
    (forall_mem_range.mpr fun m ↦ (hd m).isOpen_compl) hcov
  have : Finite F := hfin
  choose g hg using fun W : F ↦ hsub W.property
  obtain ⟨m, hm⟩ := (finite_range g).bddAbove
  obtain ⟨i, his, hmi⟩ := hs.exists_gt m
  obtain ⟨W, hw, hiw⟩ := mem_sUnion.mp (hc (hf i))
  let w : F := ⟨W, hw⟩
  have hmem : f i ∈ U (g w) := (hg w).symm ▸ (show f i ∈ w.val from hiw)
  exact hmem (mem_iUnion₂.mpr ⟨i, ⟨his, (hm (mem_range_self w)).trans hmi.le⟩,
    subset_closure rfl⟩)

end TopologyByExample.CoverGames.compactTraces
