/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Axioms.CichonDiagram
import all TopologyByExample.Theorems.CoverGames

/-!
# Simultaneous tests in countable k-covers

Suppose each countable initial segment of a sequence of k-covers admits a
compact set that takes arbitrarily long to cover along the segment, with
only finitely many exceptions for each time bound. If the bounding number
is greater than the first uncountable cardinal, the numbers of exceptions
have uniform bounds on cofinally many segments. Testing more covers at once
than the corresponding bound contradicts k-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

private theorem uncountable_fiber (f : OmegaOne → ℕ) :
    ∃ n, ¬ {a | f a = n}.Countable := by
  by_contra! h
  exact not_countable_univ ((countable_iUnion h).mono fun a _ ↦
    mem_iUnion.mpr ⟨f a, rfl⟩)

private theorem uniform_capacity (hp : SetTheory.PFA) (f : OmegaOne → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ S : Set OmegaOne, S.Countable →
      ∃ δ : OmegaOne, S ⊆ Iio δ ∧ ∀ n, f δ n ≤ g n := by
  have hb : ℵ₁ < boundingNumber :=
    lt_of_le_of_ne aleph_one_le_boundingNumber
      (maAlephOne_implies_not_boundingNumber_eq_aleph_one
        (SetTheory.martinsAxiomKappa_alephOne_of_pfa hp)).symm
  have ho : #OmegaOne = ℵ₁ := by simp [OmegaOne]
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (show #(range f) < boundingNumber from mk_range_le.trans_lt (ho.trans_lt hb))
  have extend (δ : OmegaOne) : ∃ m : ℕ, ∀ n, f δ n ≤ max m (g n) := by
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hg _ (mem_range_self δ))
    obtain ⟨m, hm⟩ := ((finite_Iio k).image (f δ)).bddAbove
    refine ⟨m, fun n ↦ ?_⟩
    rcases lt_or_ge n k with h | h
    · exact le_max_of_le_left (hm (mem_image_of_mem _ h))
    · exact le_max_of_le_right (hk n h)
  choose m hm using extend
  obtain ⟨c, hc⟩ := uncountable_fiber m
  refine ⟨fun n ↦ max c (g n), fun S hS ↦ ?_⟩
  obtain ⟨b, hu⟩ := OmegaOne.bddAbove_of_countable hS
  obtain ⟨δ, he, hd⟩ := not_subset.mp
    (show ¬ {a | m a = c} ⊆ Iic b from fun h ↦ hc ((OmegaOne.countable_Iic b).mono h))
  have hδ : b < δ := lt_of_not_ge hd
  refine ⟨δ, fun _ ha ↦ (hu ha).trans_lt hδ, fun n ↦ ?_⟩
  rw [← show m δ = c from he]
  exact hm δ n

/-- A k-Lindelöf space has no uncountable family of enumerated k-covers
with finite-to-one first covering times on every countable initial segment,
assuming PFA. -/
theorem kCover_capacity {X : Type*} [TopologicalSpace X]
    (hp : SetTheory.PFA) (hL : CountableSubcover .compact X)
    (U : OmegaOne → ℕ → Set X) (ho : ∀ α n, IsOpen (U α n))
    (hc : ∀ α (K : Set X), IsCompact K → ∃ n, K ⊆ U α n)
    (hb : ∀ δ : OmegaOne, ∃ K : Set X, IsCompact K ∧
      ∀ n : ℕ, {α | α < δ ∧ ∃ m ≤ n, K ⊆ U α m}.Finite) : False := by
  classical
  choose K hK hf using hb
  let E (δ : OmegaOne) (n : ℕ) := {α | α < δ ∧ ∃ m ≤ n, K δ ⊆ U α m}
  obtain ⟨g, hg⟩ := uniform_capacity hp fun δ n ↦ (E δ n).ncard
  let W := {V : Set X | IsOpen V ∧ ∃ n, ∃ F : Set OmegaOne, F.Finite ∧
    g n < F.ncard ∧ ∀ α ∈ F, V ⊆ U α n}
  have cover (L : Set X) (h : IsCompact L) : ∃ V ∈ W, L ⊆ V := by
    choose f hs using fun α ↦ hc α L h
    obtain ⟨n, hn⟩ := uncountable_fiber f
    have hi : {α | f α = n}.Infinite := fun h ↦ hn h.countable
    obtain ⟨F, hF, hfin, hcard⟩ := hi.exists_subset_ncard_eq (g n + 1)
    refine ⟨⋂ α ∈ F, U α n, ⟨hfin.isOpen_biInter (fun α _ ↦ ho α n),
      n, F, hfin, by rw [hcard]; exact Nat.lt_succ_self _, fun α ha ↦ biInter_subset_of_mem ha⟩,
      subset_iInter₂ fun α ha ↦ ?_⟩
    exact (show f α = n from hF ha) ▸ hs α
  have fails (D : Set (Set X)) (hD : D ⊆ W) (hd : D.Countable) :
      ¬ Covers .compact D := by
    choose n F hF hgF hs using fun V : D ↦ (hD V.property).2
    have : Countable D := hd.to_subtype
    obtain ⟨δ, hδ, hgδ⟩ := hg (⋃ V, F V) (countable_iUnion fun V ↦ (hF V).countable)
    intro h
    obtain ⟨V, hv, hsub⟩ := h _ (hK δ)
    let v : D := ⟨V, hv⟩
    have hm : F v ⊆ E δ (n v) := fun α hα ↦
      ⟨hδ (mem_iUnion.mpr ⟨v, hα⟩), n v, le_rfl, hsub.trans (hs v α hα)⟩
    exact (hgF v).not_ge ((ncard_le_ncard hm (hf δ _)).trans (hgδ _))
  have hproper : Set.univ ∉ W := fun h ↦
    fails {Set.univ} (singleton_subset_iff.mpr h) (countable_singleton _)
      (fun _ _ ↦ ⟨_, mem_singleton _, subset_univ _⟩)
  obtain ⟨V, hv, -⟩ := cover _ isCompact_empty
  obtain ⟨D, hD, hd, hc⟩ := hL.out W ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun _ ↦ hproper, cover⟩
  exact fails D hD hd hc

end TopologyByExample.CoverGames
