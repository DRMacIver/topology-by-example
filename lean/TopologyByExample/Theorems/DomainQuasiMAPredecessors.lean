/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.ScottDenseLower
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.DomainQuasiMAOrder

/-!
# Countable sets of predecessors in locally compact Scott spaces

An open set exhausted by compact sets is a union of countably many pieces
on each of which every forcing antichain for reverse specialisation is
finite. Under Martin's axiom at ℵ₁ this gives countably many lower bounds
covering any ℵ₁ points of a compact set by their upper cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace QuasiMartin

open SetTheory Cardinal CoherentScott ScottDenseLower

variable {X : Type*} [TopologicalSpace X] {K U : Set X}

/-- Put a compact set inside a σ-compact open subset of a prescribed open set. -/
private theorem open_exhaustion [LocallyCompactSpace X] (hk : IsCompact K)
    (ho : IsOpen U) (hs : K ⊆ U) :
    ∃ L : ℕ → Set X, (∀ n, IsCompact (L n)) ∧ K ⊆ ⋃ n, L n ∧ (⋃ n, L n) ⊆ U ∧
      IsOpen (⋃ n, L n) := by
  let T := {S : Set X // IsCompact S ∧ S ⊆ U}
  have extend (S : T) : ∃ R : T, S.val ⊆ interior R.val := by
    obtain ⟨R, hr, hsr, hru⟩ := exists_compact_between S.property.1 ho S.property.2
    exact ⟨⟨R, hr, hru⟩, hsr⟩
  choose f hf using extend
  let L : ℕ → T := Nat.rec ⟨K, hk, hs⟩ fun _ ↦ f
  refine ⟨fun n ↦ (L n).val, fun n ↦ (L n).property.1,
    subset_iUnion (fun n ↦ (L n).val) 0,
    iUnion_subset fun n ↦ (L n).property.2, isOpen_iff_mem_nhds.mpr ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp (hf (L n) hn))
    (subset_iUnion (fun j ↦ (L j).val) (n + 1))

private abbrev forcingOrder (W : Set X) : Preorder W where
  le x y := SpecLE y.val x.val
  le_refl _ := specLE_refl _
  le_trans _ _ _ hxy hyz := hyz.trans hxy

/-- In the reverse specialisation order on an open Scott subspace, an
antichain contained in a compact subset is finite. -/
private theorem finite_antichain [ScottTopologySpace X] (hk : IsCompact K)
    (ho : IsOpen U) (hs : K ⊆ U) :
    letI := forcingOrder U
    ∀ A ⊆ {p : U | p.val ∈ K}, IsForcingAntichain A → A.Finite := by
  intro A ha hf
  by_contra h
  let e : ℕ ↪ A := (show A.Infinite from h).natEmbedding _
  obtain ⟨d, hd, hfreq⟩ := exists_lower_bound ho (compact_wayBelow hk hs)
    (fun n ↦ (e n).val.val) (fun n ↦ ha (e n).property)
  obtain ⟨i, -, hi⟩ := hfreq 0
  obtain ⟨j, hj, hjd⟩ := hfreq (i + 1)
  exact hf _ (e i).property _ (e j).property
    (fun h ↦ (Nat.ne_of_lt hj) (e.injective (Subtype.ext h))) ⟨⟨d, hd⟩, hi, hjd⟩

/-- Centred conditions have a common predecessor in a compact enlargement. -/
private theorem common_predecessor {W : Set X} (hk : IsCompact K) (hs : W ⊆ K) :
    letI := forcingOrder W
    ∀ D : Set W, IsCentred D → ∃ x ∈ K, ∀ p ∈ D, SpecLE x p.val := by
  classical
  intro D hd
  let F (p : W) := if p ∈ D then closure ({p.val} : Set X) else univ
  have hc (p : W) : IsClosed (F p) := by
    unfold F
    split
    · exact isClosed_closure
    · exact isClosed_univ
  have hit (s : Finset W) : (K ∩ ⋂ p ∈ s, F p).Nonempty := by
    obtain ⟨q, hq⟩ := hd (s.filter (· ∈ D)) fun p hp ↦ (Finset.mem_filter.mp hp).2
    refine ⟨q.val, hs q.property, mem_iInter₂.mpr fun p hp ↦ ?_⟩
    unfold F
    split
    · exact hq p (Finset.mem_filter.mpr ⟨hp, ‹_›⟩)
    · trivial
  obtain ⟨x, hx, hm⟩ := hk.inter_iInter_nonempty F hc hit
  refine ⟨x, hx, fun p hp ↦ ?_⟩
  have hf := mem_iInter.mp hm p
  rwa [show F p = closure {p.val} from ite_eq_left hp] at hf

/-- Under MA at ℵ₁, any ℵ₁-indexed family in a compact set can be covered by
countably many principal upper sets generated inside a prescribed open superset. -/
theorem countable_predecessors [ScottTopologySpace X] [LocallyCompactSpace X]
    (hma : MartinsAxiomKappa (aleph 1)) (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U)
    (a : OmegaOne → X) (ha : ∀ i, a i ∈ K) :
    ∃ C : Set X, C.Countable ∧ C ⊆ U ∧ ∀ i, a i ∈ saturation C := by
  obtain ⟨L, hl, hkl, hlu⟩ := exists_compact_between hk ho hs
  obtain ⟨T, ht, hkt, htl, hw⟩ := open_exhaustion hk isOpen_interior hkl
  let W := ⋃ n, T n
  let _ := forcingOrder W
  let f (i : OmegaOne) : W := ⟨a i, hkt (ha i)⟩
  have : Nonempty W := ⟨f ⊥⟩
  let B (n : ℕ) := {p : W | p.val ∈ T n}
  have hb (p : W) : ∃ n, p ∈ B n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp p.property
    exact ⟨n, hn⟩
  have hf (n) : ∀ A ⊆ B n, IsForcingAntichain A → A.Finite :=
    finite_antichain (ht n) hw (subset_iUnion T n)
  have hsize : #OmegaOne ≤ aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨D, hd, hcov⟩ := centred_cover_of_ma hma f hsize B hb hf
  choose d hdl hdle using fun n ↦
    common_predecessor hl (htl.trans interior_subset) (D n) (hd n)
  refine ⟨range d, countable_range d, range_subset_iff.mpr fun n ↦ hlu (hdl n), fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov i
  exact mem_saturation_iff.mpr ⟨d n, mem_range_self _, hdle n (f i) hn⟩

end QuasiMartin

end TopologyByExample
