/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Detecting closure with sequences and well-ordered nets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open RadialMore

universe u

/-- In a Fréchet space with unique sequential limits, weak bases are neighbourhood bases. -/
theorem r3_1 (X : Type u) [TopologicalSpace X] (h : T1Space X)
    (hw : Weak X) (hf : FrechetUrysohnSpace X) (hu : UniqueSequentialLimitsSpace X)
    (hn : ¬FirstCountableTopology X) : False := by
  obtain ⟨B, hr, ha, ho⟩ := hw.out
  have hbase (x : X) (n : ℕ) : B x n ∈ 𝓝 x := by
    by_contra hx
    have hcl : x ∈ closure (B x n)ᶜ := by
      rw [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
      exact hx
    obtain ⟨f, hfn, hft⟩ := mem_closure_iff_seq_limit.mp hcl
    have hc : IsOpen (range f)ᶜ := by
      rw [ho]
      intro y hy
      by_cases hxy : y = x
      · subst y
        exact ⟨n, fun _ hz ⟨i, hi⟩ ↦ hfn i (hi.symm ▸ hz)⟩
      by_contra hbad
      have hex (m : ℕ) : ∃ i, f i ∈ B y m := by
        by_contra hno
        exact hbad ⟨m, fun _ hz ⟨i, hi⟩ ↦ hno ⟨i, hi.symm ▸ hz⟩⟩
      choose k hk using hex
      have hky : Tendsto (f ∘ k) atTop (𝓝 y) := by
        apply tendsto_nhds.mpr
        intro U hu hyU
        obtain ⟨i, hi⟩ := (ho U).mp hu y hyU
        exact (eventually_ge_atTop i).mono fun j hj ↦ hi (ha y hj (hk j))
      have hkt : Tendsto k atTop atTop := by
        apply tendsto_atTop.2
        intro m
        have hfin := (finite_Iio m).image f
        have hym : y ∉ f '' Iio m := fun h' ↦ hy (image_subset_range _ _ h')
        filter_upwards [hky (hfin.isClosed.isOpen_compl.mem_nhds hym)] with j hj
        exact le_of_not_gt fun hlt ↦ hj ⟨k j, hlt, rfl⟩
      exact hxy (hu.eq_of_tendsto hky (hft.comp hkt))
    have hx' : x ∉ range f := fun ⟨i, he⟩ ↦ hfn i (he.symm ▸ hr x n)
    obtain ⟨m, hm⟩ := (hft.eventually (hc.eventually_mem hx')).exists
    exact hm (mem_range_self m)
  apply hn
  constructor
  intro x
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (B x) := by
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hU
      obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hU
      obtain ⟨n, hn⟩ := (ho _).mp hvo x hx
      exact ⟨n, trivial, hn.trans hv⟩
    · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (hbase x n) hn
  exact hb.isCountablyGenerated

/-- A well-ordered net converging to a Gδ point outside its range admits a cofinal sequence. -/
theorem r5_1 (X : Type u) [TopologicalSpace X] (h : Pseudo X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (hn : ¬SequentialSpace X) : False := by
  apply hn
  constructor
  intro A ha
  apply h.out
  intro S _ _ _ hs x ht
  by_contra hx
  obtain ⟨G, ho, he⟩ := (hg x).eq_iInter_nat
  have hxg : x ∈ ⋂ n, G n := he ▸ mem_singleton x
  choose k hk using fun n ↦ mem_atTop_sets.mp
    (ht ((ho n).mem_nhds (mem_iInter.mp hxg n)))
  have hco (s : S) : ∃ n, s ≤ k n := by
    by_contra! hlt
    have hmem : s.val ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦ hk n s (hlt n).le
    rw [← he, mem_singleton_iff] at hmem
    exact hx (hmem ▸ hs s.property)
  have hb : (atTop : Filter S).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ Ici (k n)) := by
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hU
      obtain ⟨i, hi⟩ := mem_atTop_sets.mp hU
      obtain ⟨n, hn⟩ := hco i
      exact ⟨n, trivial, fun _ ht ↦ hi _ (hn.trans ht)⟩
    · exact fun ⟨n, _, hn⟩ ↦ mem_of_superset (Ici_mem_atTop _) hn
  have := hb.isCountablyGenerated
  obtain ⟨f, hf⟩ := exists_seq_tendsto (atTop : Filter S)
  exact hx (ha (fun n ↦ hs (f n).property) (ht.comp hf))

/-- A well-ordered subset of a countable space has countably generated tail filter. -/
theorem r5_2 (X : Type u) [TopologicalSpace X] (h : Pseudo X)
    (hc : Countable X) (hn : ¬SequentialSpace X) : False := by
  apply hn
  constructor
  intro A ha
  apply h.out
  intro S _ _ _ hs x ht
  obtain ⟨f, hf⟩ := exists_seq_tendsto (atTop : Filter S)
  exact ha (fun n ↦ hs (f n).property) (ht.comp hf)

/-- The only possible absent limit in an almost discrete space is its nonisolated point. -/
theorem r5_3 (X : Type u) [TopologicalSpace X] (h : Pseudo X)
    (hd : AlmostDiscreteSpace X) (hn : ¬RadialSpace X) : False := by
  obtain ⟨p, _, hp⟩ := hd.exists_not_isOpen_singleton
  have hmissing {A : Set X} {x : X} (hx : x ∈ closure A) (hx' : x ∉ A) : x = p := by
    by_contra hne
    obtain ⟨y, hy, hya⟩ := mem_closure_iff_nhds.mp hx _ ((hp _ hne).mem_nhds (mem_singleton _))
    exact hx' ((mem_singleton_iff.mp hy) ▸ hya)
  apply hn
  constructor
  intro A x hx
  by_cases hx' : x ∈ A
  · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ x)
      (fun _ ↦ hx') tendsto_const_nhds
  by_contra hno
  apply hx'
  apply IsClosed.closure_subset _ hx
  apply h.out
  intro S hne ord hw hs y ht
  by_contra hy
  have hyc : y ∈ closure A :=
    mem_closure_of_tendsto ht (Eventually.of_forall fun i ↦ hs i.property)
  have hyx := (hmissing hyc hy).trans (hmissing hx hx').symm
  exact hno ⟨S, hne, ord, hw, hs, hyx ▸ ht⟩

/-- The countable range away from a limit is closed, so it is eventually avoided. -/
theorem r6_1 (X : Type u) [TopologicalSpace X] (h : CountableSetsClosed X)
    (hn : ¬SequentiallyDiscreteSpace X) : False := by
  apply hn
  constructor
  intro f x ht
  have hc := h.out (range f \ {x}) ((countable_range f).mono sdiff_subset)
  have hx : x ∉ range f \ {x} := fun h ↦ h.2 rfl
  filter_upwards [ht (hc.isOpen_compl.mem_nhds hx)] with n hn
  exact by_contra fun he ↦ hn ⟨mem_range_self n, he⟩

end TopologyByExample.ForbiddenTriples
