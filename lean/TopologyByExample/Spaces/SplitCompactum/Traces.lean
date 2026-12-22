/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Sequence
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable traces on the remainder of the splitting compactum

For a fixed point in the remainder, the coordinate clopens containing it
form a well-ordered decreasing chain. Thus on any countable subset of the
remainder there are only countably many traces of coordinate clopens.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitCompactum

private theorem countable_chain {I D : Type} [Countable D] (r : I → I → Prop)
    [hr : IsWellOrder I r] (s : Set I) (f : I → Set D)
    (h : ∀ i ∈ s, ∀ j ∈ s, r i j → f j ⊆ f i) : (f '' s).Countable := by
  classical
  let T := f '' s
  have mk (a : T) : ∃ d : Option D, (∀ x, d = some x → x ∈ a.val) ∧
      ∀ i ∈ s, f i ⊂ a.val → ∃ x, d = some x ∧ x ∉ f i := by
    let U := {i ∈ s | f i ⊂ a.val}
    by_cases hu : U.Nonempty
    · let j := hr.wf.min U hu
      have hj : j ∈ U := hr.wf.min_mem U hu
      obtain ⟨x, hx, hxj⟩ := Set.exists_of_ssubset hj.2
      refine ⟨some x, by rintro _ h; cases h; exact hx, ?_⟩
      intro i hi hia
      refine ⟨x, rfl, ?_⟩
      rcases trichotomous_of r i j with hij | he | hji
      · exact (hr.wf.not_lt_min U ⟨hi, hia⟩ hij).elim
      · rwa [he]
      · exact fun hxi ↦ hxj (h j hj.1 i hi hji hxi)
    · exact ⟨none, by simp, fun i hi hia ↦ (hu ⟨i, hi, hia⟩).elim⟩
  choose label hl hs using mk
  have ne {a b : T} (hab : a.val ⊂ b.val) : label a ≠ label b := by
    obtain ⟨i, hi, he⟩ := a.property
    obtain ⟨x, hx, hxi⟩ := hs b i hi (he.symm ▸ hab)
    exact fun hh ↦ hxi (he.symm ▸ hl a x (hh.trans hx))
  have hinj : Function.Injective label := by
    intro a b he
    obtain ⟨i, hi, ha⟩ := a.property
    obtain ⟨j, hj, hb⟩ := b.property
    have cmp : a.val ⊆ b.val ∨ b.val ⊆ a.val := by
      rw [← ha, ← hb]
      rcases trichotomous_of r i j with hij | rfl | hji
      · exact Or.inr (h i hi j hj hij)
      · exact Or.inl Subset.rfl
      · exact Or.inl (h j hj i hi hji)
    by_contra hn
    have hne : a.val ≠ b.val := fun h ↦ hn (Subtype.ext h)
    rcases cmp with ab | ba
    · exact ne (Set.ssubset_iff_subset_ne.mpr ⟨ab, hne⟩) he
    · exact ne (Set.ssubset_iff_subset_ne.mpr ⟨ba, hne.symm⟩) he.symm
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Option D)
  have : Countable T := ⟨g ∘ label, hg.comp hinj⟩
  exact Set.countable_coe_iff.mp this

private theorem free {x : Point} (hx : x ∉ range principal) :
    ∃ u : StoneCechRemainder, x.val = record u.val := by
  obtain ⟨_, u, rfl⟩ := x
  refine ⟨⟨u, ?_⟩, rfl⟩
  rintro ⟨n, rfl⟩
  exact hx ⟨n, rfl⟩

private theorem comparable {a b : Set ℕ} (hab : WellOrderingRel a b)
    {x y : Point} (hx : x ∉ range principal) (hy : y ∉ range principal)
    (hxa : test a x = true) (hxb : test b x = true) (hyb : test b y = true) :
    test a y = true := by
  obtain ⟨u, hu⟩ := free hx
  obtain ⟨v, hv⟩ := free hy
  simp only [test, hu, hv, record_true] at hxa hxb hyb ⊢
  rcases nested hab with hd | he
  · exact (StoneCechRemainder.notMem_of_finite u hd (inter_mem hxb hxa)).elim
  · by_contra hn
    exact StoneCechRemainder.notMem_of_finite v he
      (inter_mem hyb (Ultrafilter.compl_mem_iff_notMem.mpr hn))

private def trace (D : Set Point) (i : Set ℕ) : Set D := {d | test i d.val = true}

private theorem countable_traces (D : Set Point) (hc : D.Countable)
    (hr : ∀ d ∈ D, d ∉ range principal) : (range (trace D)).Countable := by
  have := hc.to_subtype
  let A (d : D) := {i | d ∈ trace D i}
  have h (d : D) : (trace D '' A d).Countable := by
    apply countable_chain WellOrderingRel
    intro i hi j hj hij e he
    exact comparable hij (hr _ d.property) (hr _ e.property) hi hj he
  apply ((countable_iUnion h).insert ∅).mono
  rintro _ ⟨i, rfl⟩
  rcases (trace D i).eq_empty_or_nonempty with he | ⟨d, hd⟩
  · exact Or.inl he
  · exact Or.inr (mem_iUnion.mpr ⟨d, i, hd, rfl⟩)

/-- On the closure of a countable subset of the remainder, countably many
coordinates distinguish all points. -/
theorem secondCountable (D : Set Point) (hc : D.Countable)
    (hr : ∀ d ∈ D, d ∉ range principal) : SecondCountableTopology (closure D) := by
  classical
  let T := range (trace D)
  have := (countable_traces D hc hr).to_subtype
  let repr (t : T) := t.property.choose
  let f : closure D → T → Bool := fun x t ↦ test (repr t) x.val
  have hf : Continuous f :=
    continuous_pi fun t ↦ (continuous_test _).comp continuous_subtypeVal
  have he (i : Set ℕ) (x : closure D) :
      f x ⟨trace D i, mem_range_self i⟩ = test i x.val := by
    let t : T := ⟨trace D i, mem_range_self i⟩
    have ht : trace D (repr t) = trace D i := t.property.choose_spec
    have sub : D ⊆ {z | test (repr t) z = test i z} := by
      intro z hz
      have hz' : (⟨z, hz⟩ : D) ∈ trace D (repr t) ↔ (⟨z, hz⟩ : D) ∈ trace D i := by rw [ht]
      exact Bool.eq_iff_iff.mpr hz'
    exact closure_minimal sub (isClosed_eq (continuous_test _) (continuous_test _)) x.property
  have hi : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    funext i
    exact (he i x).symm.trans ((congrFun h _).trans (he i y))
  have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  exact (hf.isClosedEmbedding hi).isInducing.secondCountableTopology

/-- An embedded copy of βℕ would contain another copy in the remainder, where
the closure of a countable dense subset has a countable base. -/
theorem noBeta : ¬ContainsBetaNat Point := by
  rintro ⟨f, hf⟩
  let e (u : Ultrafilter ℕ) := f (StoneCechRemainder.betaEmbedding u).val
  have hi : IsEmbedding e := hf.comp (IsEmbedding.subtypeVal.comp
    StoneCechRemainder.isClosedEmbedding_betaEmbedding.isEmbedding)
  have he (u : Ultrafilter ℕ) : e u ∉ range principal := by
    rintro ⟨n, hn⟩
    obtain ⟨m, hm⟩ := denseRange_pure.exists_mem_open
      ((open_principal n).preimage hf.continuous)
      ⟨(StoneCechRemainder.betaEmbedding u).val, hn.symm⟩
    exact (StoneCechRemainder.betaEmbedding u).property ⟨m, hf.injective (Eq.trans hm hn)⟩
  let D := e '' range (pure : ℕ → Ultrafilter ℕ)
  have : SecondCountableTopology (closure D) := secondCountable D
    ((countable_range _).image e) (by rintro _ ⟨u, _, rfl⟩; exact he u)
  have hs (u : Ultrafilter ℕ) : e u ∈ closure D :=
    mem_closure_image hi.continuous.continuousAt (denseRange_pure u)
  have : SecondCountableTopology (Ultrafilter ℕ) :=
    (hi.codRestrict _ hs).isInducing.secondCountableTopology
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.SplitCompactum
