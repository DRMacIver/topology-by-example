/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.ForbiddenTriples.TinyBundle001`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.ForbiddenTriples.SeparationCovers
section _Consolidated_001

/-!
# Star-finite refinements of open covers

Between a countable closed cover and the corresponding open cover insert an
increasing sequence of open sets, each with closure inside the next. Removing
all but the last layer of earlier closures limits intersections to adjacent levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem nestedOpens [NormalSpace X] (V U : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n)) (hsub : ∀ n, closure (V n) ⊆ U n) :
    ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, V n ⊆ G n) ∧
      (∀ n, G n ⊆ ⋃ i ∈ Iic n, U i) ∧ ∀ n, closure (G n) ⊆ G (n + 1) := by
  let W (n : ℕ) := ⋃ i ∈ Iic n, U i
  have hw (n) : IsOpen (W n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
  have hm : Monotone W := fun _ _ h ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h)
  have hv (n) : closure (V n) ⊆ W n := fun x hx ↦
    mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, hsub n hx⟩
  let S (n : ℕ) := {g : Set X // IsOpen g ∧ V n ⊆ g ∧ closure g ⊆ W n}
  have step (n) (g : S n) : ∃ t : S (n + 1), closure g.val ⊆ t.val := by
    obtain ⟨t, ht, hs, hc⟩ := normal_exists_closure_subset
      (isClosed_closure.union isClosed_closure) (hw (n + 1))
      (union_subset (hv _) (g.property.2.2.trans (hm (Nat.le_succ _))))
    exact ⟨⟨t, ht, subset_closure.trans (subset_union_left.trans hs), hc⟩,
      subset_union_right.trans hs⟩
  obtain ⟨g, hg, hs, hc⟩ := normal_exists_closure_subset isClosed_closure (hw 0) (hv 0)
  let G : ∀ n, S n := Nat.rec (motive := S) ⟨g, hg, subset_closure.trans hs, hc⟩
    fun n t ↦ (step n t).choose
  exact ⟨fun n ↦ (G n).val, fun n ↦ (G n).property.1, fun n ↦ (G n).property.2.1,
    fun n ↦ subset_closure.trans (G n).property.2.2, fun n ↦ (step n (G n)).choose_spec⟩

private theorem starRefinement {𝒰 : Set (Set X)} (ho : ∀ u ∈ 𝒰, IsOpen u)
    (U G : ℕ → Set X) (hu : ∀ n, U n ∈ 𝒰) (hg : ∀ n, IsOpen (G n))
    (hgx : ∀ x, ∃ n, x ∈ G n) (hgu : ∀ n, G n ⊆ ⋃ i ∈ Iic n, U i)
    (hn : ∀ n, closure (G n) ⊆ G (n + 1)) :
    ∃ 𝒱 : Set (Set X), OpenRefinement 𝒰 𝒱 ∧
      ∀ t ∈ 𝒱, {v ∈ 𝒱 | (v ∩ t).Nonempty}.Finite := by
  classical
  let B (n : ℕ) := G n \ ⋃ k ∈ Iio (n - 1), closure (G k)
  have hb (n) : IsOpen (B n) :=
    (hg n).sdiff ((finite_Iio _).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  let r (p : ℕ × ℕ) := B p.1 ∩ U p.2
  let 𝒱 := r '' {p | p.2 ≤ p.1}
  refine ⟨𝒱, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    exact (hb n).inter (ho _ (hu i))
  · refine eq_univ_of_forall fun x ↦ ?_
    let n := Nat.find (hgx x)
    have hx : x ∈ G n := Nat.find_spec (hgx x)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hgu n hx)
    refine mem_sUnion.mpr ⟨r (n, i), ⟨(n, i), hi, rfl⟩, ⟨hx, ?_⟩, hxi⟩
    intro hm
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hm
    have hl : k < n - 1 := hk
    exact Nat.find_min (hgx x) (show k + 1 < n by omega) (hn k hxk)
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    exact ⟨U i, hu i, inter_subset_right⟩
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    apply (((finite_Iic (n + 1)).prod (finite_Iic (n + 1))).image r).subset
    rintro _ ⟨⟨⟨m, j⟩, hj, rfl⟩, x, ⟨⟨_, hx⟩, _⟩, ⟨hxn, _⟩, _⟩
    have hm : m ≤ n + 1 := by
      by_contra! h
      exact hx (mem_iUnion₂.mpr ⟨n, (show n < m - 1 by omega), subset_closure hxn⟩)
    exact ⟨(m, j), ⟨hm, le_trans hj hm⟩, rfl⟩

/-- Every regular Lindelöf space admits star-finite open refinements. -/
theorem f8_1 (X : Type u) [TopologicalSpace X] (hr : RegularSpace X)
    (hl : LindelofSpace X) (hn : ¬StronglyParacompactSpace X) : False := by
  classical
  have := normalSpace_of_paracompactSpace_of_regularSpace (X := X)
  apply hn
  constructor
  intro 𝒰 ho hc
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, ?_, by simp⟩, by simp⟩
    rw [sUnion_empty, univ_eq_empty_iff.mpr he]
  have hex (x : X) : ∃ u ∈ 𝒰, ∃ v : Set X, v ∈ 𝓝 x ∧ closure v ⊆ u := by
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    obtain ⟨v, hv, hvc, hvu⟩ := exists_mem_nhds_isClosed_subset ((ho _ hu).mem_nhds hx)
    exact ⟨u, hu, v, hv, hvc.closure_subset.trans hvu⟩
  choose U hu V hv hsub using hex
  obtain ⟨c, hcc, hcov⟩ := LindelofSpace.elim_nhds_subcover V hv
  have hcne : c.Nonempty := by
    have hx₀ : x₀ ∈ ⋃ x ∈ c, V x := by rw [hcov]; exact mem_univ _
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp hx₀
    exact ⟨x, hx⟩
  obtain ⟨e, rfl⟩ := hcc.exists_eq_range hcne
  obtain ⟨G, hg, hvg, hgu, hng⟩ := nestedOpens (V ∘ e) (U ∘ e)
    (fun n ↦ ho _ (hu _)) (fun n ↦ hsub _)
  have hgx (x : X) : ∃ n, x ∈ G n := by
    obtain ⟨y, ⟨n, rfl⟩, hx⟩ := mem_iUnion₂.mp
      (hcov.symm ▸ mem_univ x : x ∈ ⋃ y ∈ range e, V y)
    exact ⟨n, hvg n hx⟩
  obtain ⟨𝒱, hV, hs⟩ := starRefinement ho (U ∘ e) G (fun _ ↦ hu _) hg hgx hgu hng
  exact ⟨fun _ ↦ 𝒱, fun _ ↦ hV, hs⟩

end TopologyByExample.ForbiddenTriples
end

end _Consolidated_001

-- Source: TopologyByExample.ForbiddenTriples.SeparationRadial
section _Consolidated_002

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
end

end _Consolidated_002
