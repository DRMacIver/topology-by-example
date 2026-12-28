/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.Metacompactness

/-!
# An open Fσ universal for every developable space

Encode an open set by marking every member of a development contained in
it. Take the closure of the codes in a Boolean cube. Each limiting code
still marks every development member contained in a marked one.

Membership in the union of the marked sets is open in both variables.
For each level of the development, the condition that *all* members of
that level containing the point are marked is closed in both variables.
The star condition on a development says these closed sets cover the
membership relation. The Niemytzki plane therefore answers the Galway
metacompactness question negatively.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Set Topology TopologicalSpace Opit2Ch57To70

/-- Compactly parametrize all open sets by a jointly open Fσ relation. -/
public theorem of_development (X : Type) [TopologicalSpace X] [Develop.Developable X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ HasOpenFSigmaUniversal X Y := by
  classical
  obtain ⟨V, ho, hb⟩ := Develop.Developable.out (X := X)
  let W (i : ℕ × X) := V i.1 i.2
  let code (U : Set X) (i : ℕ × X) : Bool := decide (W i ⊆ U)
  let Y := closure (range code)
  have hY : CompactSpace Y := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have down (i j : ℕ × X) (hij : W i ⊆ W j) (a : Y) (hj : a.val j = true) :
      a.val i = true := by
    let C := ((fun b : ℕ × X → Bool ↦ b j) ⁻¹' {true})ᶜ ∪
      ((fun b : ℕ × X → Bool ↦ b i) ⁻¹' {true})
    have hc : IsClosed C :=
      ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply j)).isClosed_compl.union
        (isClosed_singleton.preimage (continuous_apply i))
    have hs : range code ⊆ C := by
      rintro _ ⟨U, rfl⟩
      by_cases h : W j ⊆ U
      · exact Or.inr (decide_eq_true (hij.trans h))
      exact Or.inl (fun e ↦ h (of_decide_eq_true e))
    exact Or.resolve_left (closure_minimal hs hc a.property) (not_not.mpr hj)
  let A (i : ℕ × X) := {a : Y | a.val i = true}
  have ha (i : ℕ × X) : IsClopen (A i) :=
    (isClopen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply i).comp continuous_subtypeVal)
  let U := ⋃ i, A i ×ˢ W i
  let F (n : ℕ) : Set (Y × X) := ⋂ z : X,
    (Prod.fst ⁻¹' A (n, z)) ∪ (Prod.snd ⁻¹' (V n z)ᶜ)
  refine ⟨Y, inferInstance, hY, inferInstance, U,
    isOpen_iUnion (fun i ↦ (ha i).isOpen.prod (ho i.1 i.2).1), ⟨F, ?_, ?_⟩, ?_⟩
  · exact fun n ↦ isClosed_iInter fun z ↦
      ((ha (n, z)).isClosed.preimage continuous_fst).union
        ((ho n z).1.isClosed_compl.preimage continuous_snd)
  · ext ⟨a, x⟩
    constructor
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      have h₁ : a ∈ A (n, x) :=
        Or.resolve_right (mem_iInter.mp hn x) (fun e ↦ e (ho n x).2)
      exact mem_iUnion.mpr ⟨(n, x), h₁, (ho n x).2⟩
    · intro h
      obtain ⟨i, hi, hx⟩ := mem_iUnion.mp h
      obtain ⟨n, hn⟩ := hb x (W i) ((ho i.1 i.2).1.mem_nhds hx)
      refine mem_iUnion.mpr ⟨n, mem_iInter.mpr fun z ↦ ?_⟩
      by_cases hz : x ∈ V n z
      · exact Or.inl (down (n, z) i (hn z hz) a hi)
      exact Or.inr hz
  · intro O hO _
    refine ⟨⟨code O, subset_closure (mem_range_self O)⟩, ?_⟩
    ext x
    constructor
    · intro h
      obtain ⟨i, hi, hx⟩ := mem_iUnion.mp h
      exact (show W i ⊆ O from of_decide_eq_true hi) hx
    · intro hx
      obtain ⟨n, hn⟩ := hb x O (hO.mem_nhds hx)
      exact mem_iUnion.mpr ⟨(n, x), decide_eq_true (hn x (ho n x).2), (ho n x).2⟩

/-- Good, Marsh, McCluskey and McMaster, *Problems from the Galway Topology
Colloquium*, Question 1.4. The survey records the implication from a
universal to a development. The other direction is `of_development` above. -/
public theorem development_iff (X : Type) [TopologicalSpace X] [T35Space X] :
    Develop.Developable X ↔ ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ HasOpenFSigmaUniversal X Y := by
  constructor
  · intro h
    exact of_development X
  rintro ⟨Y, tY, hc, ht, U, ho, ⟨F, hf, hu⟩, hall⟩
  -- Each level gives an open neighbourhood of the diagonal. Away from
  -- this neighbourhood a parameter distinguishes the two points.
  let bad (n : ℕ) : Set ((X × X) × Y) :=
    {p | (p.2, p.1.1) ∈ F n ∧ (p.2, p.1.2) ∉ U}
  have closed (n : ℕ) : IsClosed (Prod.fst '' bad n) :=
    isClosedMap_fst_of_compactSpace _
      (((hf n).preimage (continuous_snd.prodMk continuous_fst.fst)).inter
        (ho.isClosed_compl.preimage (continuous_snd.prodMk continuous_fst.snd)))
  have squares (n : ℕ) (x : X) : ∃ V : Set X, (IsOpen V ∧ x ∈ V) ∧
      ∀ a ∈ V, ∀ b ∈ V, ∀ y : Y, (y, a) ∈ F n → (y, b) ∈ U := by
    have hd : (x, x) ∈ (Prod.fst '' bad n)ᶜ := by
      rintro ⟨⟨p, y⟩, ⟨hy, hy'⟩, hp⟩
      change p = (x, x) at hp
      subst p
      exact hy' (hu ▸ mem_iUnion.mpr ⟨n, hy⟩)
    obtain ⟨V, W, hv, hw, hx, hx', hs⟩ :=
      isOpen_prod_iff.mp (closed n).isOpen_compl x x hd
    refine ⟨V ∩ W, ⟨hv.inter hw, hx, hx'⟩, ?_⟩
    intro a ha b hb y h
    by_contra hnot
    exact hs (show (a, b) ∈ V ×ˢ W from ⟨ha.1, hb.2⟩) ⟨((a, b), y), ⟨h, hnot⟩, rfl⟩
  choose V hv hsep using squares
  refine ⟨V, hv, ?_⟩
  intro x W hw
  obtain ⟨O, hoW, hO, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨f, h, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular_isOpen x O hO hx
  let g (z : X) := 1 - (f z : ℝ)
  have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp h)
  have hs : ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧ ⋃ n, K n = {z | 0 < g z} := by
    refine ⟨fun n ↦ {z | 1 / ((n : ℝ) + 1) ≤ g z}, fun _ ↦ isClosed_le continuous_const hg, ?_⟩
    ext z
    rw [mem_iUnion]
    constructor
    · rintro ⟨n, hn⟩
      exact lt_of_lt_of_le (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1)) hn
    · intro hz
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < g z from hz)
      exact ⟨n, hn.le⟩
  obtain ⟨y, hy⟩ := hall {z | 0 < g z} (isOpen_lt continuous_const hg) hs
  have hm : (y, x) ∈ U := (Set.ext_iff.mp hy x).mpr (by simp [g, h₀])
  rw [← hu] at hm
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  refine ⟨n, fun a ha z hz ↦ hoW ?_⟩
  have he : 0 < g z := (Set.ext_iff.mp hy z).mp (hsep n a x ha z hz y hn)
  by_contra hnot
  have h' : f z = 1 := h₁ hnot
  simp [g, h'] at he

/-- TBE-OP-3469. A separable nonnormal Moore space supplies the counterexample. -/
public theorem op3469 : ¬ GalwayOpenFSigmaUniversalCompactImpliesMetacompact := by
  intro h
  have : Develop.Developable Niemytzki := Develop.niemytzki
  obtain ⟨Y, tY, hc, ht, hu⟩ := of_development Niemytzki
  have : MetacompactSpace Niemytzki :=
    h Niemytzki Y (@T35Space.mk _ _ inferInstance inferInstance) hc ht hu
  have : LindelofSpace Niemytzki := lindelofSpace_of_separableSpace_of_metacompactSpace
  exact Niemytzki.not_normalSpace inferInstance

end TopologyByExample.OpenProblems.Resolved.Galway
