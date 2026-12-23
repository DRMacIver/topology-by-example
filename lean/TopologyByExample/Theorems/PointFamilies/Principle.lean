/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Free sets of points and perfectly normal countably compact spaces

A subset `t` of `ℕ × ℕ` with decreasing nonempty rows can describe a point of the closure of a
sequence `d`: the rows are the traces on `d` of a base of neighbourhoods of the point. A point `s`
is near a set `A` of natural numbers if some row of `s` is contained in `A`. So the points near the
rows of `t` form a base of neighbourhoods of `t`.

A set `T` of such points together with a set `𝒜` of sets of natural numbers is a *point family* if
every sequence in `T` has a cluster point in `T`, each point of `T` has a neighbourhood whose
closure is near a member of `𝒜`, and countably many members of `𝒜` do not cover `T`. So `T` is a
countably compact regular space which is not compact. A set of points is *free* if each of its
points has a neighbourhood which contains no other point of the set.

Suppose that every point family has an uncountable free set of points. Then every countably compact
perfectly normal space is compact. For otherwise the closure of some sequence in the space is not
compact, and the traces of neighbourhoods give a point family, while a countably compact perfectly
normal space has no uncountable discrete subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample

namespace PointFamily

/-- The row of `t` with the number `n`. -/
@[expose] def row (t : Set (ℕ × ℕ)) (n : ℕ) : Set ℕ := {j | (n, j) ∈ t}

/-- The point `s` is near the set `A`: some row of `s` is contained in `A`. -/
@[expose] def Near (s : Set (ℕ × ℕ)) (A : Set ℕ) : Prop := ∃ m, row s m ⊆ A

/-- Each point of `D` has a neighbourhood which contains no other point of `D`. -/
@[expose] def IsFree (D : Set (Set (ℕ × ℕ))) : Prop :=
  ∀ t ∈ D, ∃ n, ∀ s ∈ D, Near s (row t n) → s = t

end PointFamily

open PointFamily

/-- A set `T` of descriptions of points by traces of neighbourhoods which is countably compact and
regular, with a set `𝒜` of traces of open sets which cover `T` and have no countable subcover. -/
structure IsPointFamily (T : Set (Set (ℕ × ℕ))) (𝒜 : Set (Set ℕ)) : Prop where
  nonempty : T.Nonempty
  antitone : ∀ t ∈ T, Antitone (row t)
  row_nonempty : ∀ t ∈ T, ∀ n, (row t n).Nonempty
  cluster : ∀ s : ℕ → Set (ℕ × ℕ), (∀ k, s k ∈ T) →
    ∃ t ∈ T, ∀ n i, ∃ k, i < k ∧ Near (s k) (row t n)
  separated : ∀ t ∈ T, ∃ n, ∃ A ∈ 𝒜, ∀ s ∈ T, Near s A ∨ ∃ m, Disjoint (row s m) (row t n)
  not_covered : ∀ A : ℕ → Set ℕ, (∀ i, A i ∈ 𝒜) → ∃ t ∈ T, ∀ i, ¬ Near t (A i)

/-- Every point family has an uncountable free set of points. -/
@[expose] def PointFamiliesFree : Prop :=
  ∀ T 𝒜, IsPointFamily T 𝒜 → ∃ D ⊆ T, ¬ D.Countable ∧ IsFree D

namespace PointFamily

variable {X : Type*} [TopologicalSpace X]

/-- The description of the point `x` by the traces of its neighbourhoods `B x n` on `d`. -/
private def desc (d : ℕ → X) (B : X → ℕ → Set X) (x : X) : Set (ℕ × ℕ) := {p | d p.2 ∈ B x p.1}

/-- The descriptions of the points in the closure of a sequence form a point family, if this closure
is covered by open sets `V a` and has no countable subcover. -/
private theorem isPointFamily [CountablyCompactSpace X] [RegularSpace X] {d : ℕ → X}
    {B : X → ℕ → Set X} (hB : ∀ x, (𝓝 x).HasAntitoneBasis (B x)) {ι : Type*} {V : ι → Set X}
    (hV : ∀ a, IsOpen (V a)) (hd : closure (range d) ⊆ ⋃ a, V a)
    (hn : ∀ a : ℕ → ι, ∃ x ∈ closure (range d), ∀ i, x ∉ V (a i)) :
    IsPointFamily (desc d B '' closure (range d))
      {A | ∃ O, IsOpen O ∧ (∃ a, closure O ⊆ V a) ∧ d ⁻¹' O = A} where
  nonempty := ⟨_, d 0, subset_closure ⟨0, rfl⟩, rfl⟩
  antitone := by
    rintro _ ⟨x, -, rfl⟩ m n h
    exact preimage_mono ((hB x).antitone h)
  row_nonempty := by
    rintro _ ⟨x, hx, rfl⟩ n
    obtain ⟨_, h, j, rfl⟩ := mem_closure_iff_nhds.mp hx _ ((hB x).mem n)
    exact ⟨j, h⟩
  cluster s hs := by
    choose x hx hxs using hs
    obtain ⟨z, hz, h⟩ := isClosed_closure.isCountablyCompact.seq_clusterPt x
      (Eventually.of_forall hx)
    refine ⟨_, ⟨z, hz, rfl⟩, fun n i ↦ ?_⟩
    obtain ⟨k, hk, hik⟩ := ((mapClusterPt_iff_frequently.mp h _
      (interior_mem_nhds.mpr ((hB z).mem n))).and_eventually (eventually_gt_atTop i)).exists
    obtain ⟨m, hm⟩ := (hB (x k)).mem_iff.mp (mem_interior_iff_mem_nhds.mp hk)
    refine ⟨k, hik, m, ?_⟩
    rw [← hxs k]
    exact preimage_mono hm
  separated := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hd hx)
    obtain ⟨F, hF, hFc, hFV⟩ := exists_mem_nhds_isClosed_subset ((hV a).mem_nhds ha)
    obtain ⟨E, hE, hEc, hEF⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hF)
    obtain ⟨n, hn⟩ := (hB x).mem_iff.mp hE
    refine ⟨n, _, ⟨interior F, isOpen_interior,
      ⟨a, (closure_minimal interior_subset hFc).trans hFV⟩, rfl⟩, ?_⟩
    rintro _ ⟨y, -, rfl⟩
    by_cases hy : y ∈ interior F
    · obtain ⟨m, hm⟩ := (hB y).mem_iff.mp (isOpen_interior.mem_nhds hy)
      exact .inl ⟨m, preimage_mono hm⟩
    · obtain ⟨m, hm⟩ := (hB y).mem_iff.mp (hEc.isOpen_compl.mem_nhds fun h ↦ hy (hEF h))
      exact .inr ⟨m, disjoint_left.mpr fun j hj hj' ↦ hm hj (hn hj')⟩
  not_covered A hA := by
    have hA' i : ∃ a O, closure O ⊆ V a ∧ d ⁻¹' O = A i :=
      let ⟨O, _, ⟨a, ha⟩, h⟩ := hA i
      ⟨a, O, ha, h⟩
    choose a O ha hOA using hA'
    obtain ⟨x, hx, hxV⟩ := hn a
    refine ⟨_, ⟨x, hx, rfl⟩, fun i ⟨m, hm⟩ ↦ hxV i (ha i ?_)⟩
    refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
    obtain ⟨_, ⟨h1, h2⟩, j, rfl⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hW ((hB x).mem m))
    exact ⟨d j, h1, (hOA i ▸ hm h2 : j ∈ d ⁻¹' O i)⟩

/-- A free set of descriptions of points gives a discrete subspace. -/
private theorem countable_of_isFree [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) {d : ℕ → X} {B : X → ℕ → Set X}
    (hB : ∀ x, (𝓝 x).HasAntitoneBasis (B x)) {K : Set X} {D : Set (Set (ℕ × ℕ))}
    (hD : D ⊆ desc d B '' K) (hf : IsFree D) : D.Countable := by
  by_contra hc
  have : Uncountable D := not_countable_iff.mp fun h ↦ hc (countable_coe_iff.mp h)
  choose x _ hx using fun t : D ↦ hD t.property
  choose n hn using fun t : D ↦ hf t.val t.property
  refine false_of_separated hperf x (fun t ↦ interior (B (x t) (n t))) (fun _ ↦ isOpen_interior)
    (fun t ↦ mem_interior_iff_mem_nhds.mpr ((hB _).mem _)) fun t s h ↦ ?_
  obtain ⟨m, hm⟩ := (hB (x s)).mem_iff.mp (mem_interior_iff_mem_nhds.mp h)
  refine Subtype.ext (hn t s.val s.property ⟨m, ?_⟩)
  rw [← hx s, ← hx t]
  exact preimage_mono hm

end PointFamily

/-- **Free sets of points and perfectly normal spaces.** If every point family has an uncountable
free set of points, then every countably compact perfectly normal space is compact. -/
theorem PointFamiliesFree.compactSpace (hP : PointFamiliesFree) {X : Type*}
    [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] : CompactSpace X := by
  have hperf (s : Set X) (hs : IsClosed s) : IsGδ s := hs.isGδ
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  suffices LindelofSpace X from LindelofSpace.compactSpace
  by_contra hL
  obtain ⟨y, V, hV, hyV, hsep⟩ := exists_closure_rightSeparated hL
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hV).isClosed_compl)
  have hW : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! h
    refine not_countable_univ ((countable_iUnion h).mono fun α _ ↦ ?_)
    have : y α ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨α, hyV α⟩
    simpa using this
  obtain ⟨C, hCS, hCc, hT⟩ := exists_countable_closure_uncountable hperf y V hV hyV hsep hm
  have hCne : C.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hT (by simp)
  obtain ⟨c, rfl⟩ := hCc.exists_eq_range hCne
  rw [← range_comp] at hT
  choose B hB using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have hd : closure (range (y ∘ c)) ⊆ ⋃ a, V a := by
    refine (closure_minimal ?_ (hGo m).isClosed_compl).trans
      ((subset_iUnion (fun n ↦ (G n)ᶜ) m).trans hW.ge)
    rintro _ ⟨k, rfl⟩
    exact hCS ⟨k, rfl⟩
  obtain ⟨D, hD, hDc, hDf⟩ := hP _ _ (isPointFamily hB hV hd fun a ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    by_contra! h
    refine hT ((OmegaOne.countable_Iic b).mono fun γ hγ ↦ ?_)
    obtain ⟨i, hi⟩ := h _ hγ.2
    by_contra hγb
    exact hsep _ γ ((hb ⟨i, rfl⟩).trans_lt (not_le.mp hγb)) (subset_closure hi))
  exact hDc (countable_of_isFree hperf hB hD hDf)

end TopologyByExample
