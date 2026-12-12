/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A Fréchet–Urysohn space with KC square which is not Hausdorff

Give the grid with countably many rows and uncountably many columns two extra points.
One is a common limit along every row, the other a common limit along every column.
The two cannot be separated, but on any compact subset only finitely many rows and
columns are needed to cover the grid points, so the obstruction disappears.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- When all compact subspaces are Hausdorff, their closedness follows by adjoining
a single point and using closedness inside the resulting Hausdorff subspace. -/
theorem kcSquare_iff_compact_subspaces_t2 {X : Type*} [TopologicalSpace X] :
    KCSquare X ↔ ∀ s : Set X, IsCompact s → T2Space s := by
  rw [kcSquare_iff]
  refine ⟨fun h s hs ↦ (h s hs).2, fun h s hs ↦ ⟨?_, h s hs⟩⟩
  apply isClosed_of_closure_subset
  intro x hx
  let t := insert x s
  have : T2Space t := h t (hs.insert x)
  have he : (Subtype.val : t → X) '' (Subtype.val ⁻¹' s : Set t) = s :=
    image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact subset_insert x s)
  have hc : IsCompact (Subtype.val ⁻¹' s : Set t) := by
    rwa [IsEmbedding.subtypeVal.isCompact_iff, he]
  have hmem : (⟨x, mem_insert x s⟩ : t) ∈ closure (Subtype.val ⁻¹' s : Set t) := by
    rwa [closure_subtype, he]
  exact hc.isClosed.closure_subset hmem

/-- The two limit points of the cross fan are attached to the rows and columns of a grid. -/
inductive CrossFan
  /-- The common limit along the rows. -/
  | p
  /-- The common limit along the columns. -/
  | q
  /-- An isolated grid point. -/
  | pt (i : ℕ) (j : ℕ → ℕ)

namespace CrossFan

/-- Open neighbourhoods of the first limit contain cofinitely many points of each row.
Open neighbourhoods of the second contain cofinitely many points of each column. -/
instance : TopologicalSpace CrossFan where
  IsOpen s := (p ∈ s → ∀ i, ∀ᶠ j in cofinite, pt i j ∈ s) ∧
    (q ∈ s → ∀ j, ∀ᶠ i in cofinite, pt i j ∈ s)
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ ↦ trivial, fun _ _ ↦ .of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨fun h i ↦ (hs.1 h.1 i).and (ht.1 h.2 i), fun h j ↦ (hs.2 h.1 j).and (ht.2 h.2 j)⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro ⟨s, hs, hp⟩ i
      exact (h s hs).1 hp i |>.mono fun _ hx ↦ mem_sUnion_of_mem hx hs
    · rintro ⟨s, hs, hq⟩ j
      exact (h s hs).2 hq j |>.mono fun _ hx ↦ mem_sUnion_of_mem hx hs

/-- The two cofinite conditions characterise open sets. -/
theorem isOpen_iff {s : Set CrossFan} : IsOpen s ↔
    (p ∈ s → ∀ i, {j | pt i j ∉ s}.Finite) ∧ (q ∈ s → ∀ j, {i | pt i j ∉ s}.Finite) :=
  Iff.rfl

private theorem open_pt (i : ℕ) (j : ℕ → ℕ) : IsOpen {pt i j} := by
  simp [isOpen_iff]

instance : T1Space CrossFan where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    cases x with
    | p | q => simp
    | pt a b =>
      exact ⟨fun _ _ ↦ (finite_singleton b).subset fun j hj ↦
        (pt.inj (not_not.mp hj)).2, fun _ _ ↦ (finite_singleton a).subset fun i hi ↦
        (pt.inj (not_not.mp hi)).1⟩

private theorem seqClosure_of_spine {α : Type*} (f : α → CrossFan) {s : Set CrossFan}
    {x : CrossFan} (h : {i | f i ∈ s}.Infinite)
    (hf : ∀ u : Set CrossFan, IsOpen u → x ∈ u → {i | f i ∉ u}.Finite) :
    x ∈ seqClosure s := by
  have := h.to_subtype
  let e := Infinite.natEmbedding {i | f i ∈ s}
  refine ⟨fun n ↦ f (e n), fun n ↦ (e n).property, ?_⟩
  intro u hu
  obtain ⟨v, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  have ht := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
    (hf v hv hx).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at ht
  exact ht.mono fun n hn ↦ hvu (not_not.mp hn)

/-- Closure at a new point is witnessed by infinitely many points along a single spine. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace CrossFan where
  closure_subset_seqClosure s x hx := by
    by_cases h : x ∈ s
    · exact subset_seqClosure h
    cases x with
    | p =>
      obtain ⟨i, hi⟩ : ∃ i, {j | pt i j ∈ s}.Infinite := by
        by_contra! hn
        have ho : IsOpen (sᶜ \ {q}) := isOpen_iff.mpr ⟨fun _ i ↦ by simpa using hn i, by simp⟩
        obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hx _ ho ⟨h, by simp⟩
        exact hy.1 hys
      exact seqClosure_of_spine (pt i) hi fun _ hu hp ↦ (isOpen_iff.mp hu).1 hp i
    | q =>
      obtain ⟨j, hj⟩ : ∃ j, {i | pt i j ∈ s}.Infinite := by
        by_contra! hn
        have ho : IsOpen (sᶜ \ {p}) := isOpen_iff.mpr ⟨by simp, fun _ j ↦ by simpa using hn j⟩
        obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hx _ ho ⟨h, by simp⟩
        exact hy.1 hys
      exact seqClosure_of_spine (fun i ↦ pt i j) hj fun _ hu hq ↦ (isOpen_iff.mp hu).2 hq j
    | pt i j =>
      obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp hx _ (open_pt i j) rfl
      exact (h hy).elim

/-- A diagonal choice of column avoids every exception to a neighbourhood of the row
limit. The whole column must then meet every neighbourhood of the column limit. -/
theorem not_t2Space : ¬ T2Space CrossFan := by
  intro h
  obtain ⟨u, v, hu, hv, hp, hq, hd⟩ := t2_separation (show p ≠ q by simp)
  choose f hf using fun i ↦ (((isOpen_iff.mp hu).1 hp i).image (fun j ↦ j i)).exists_notMem
  obtain ⟨i, hi⟩ := ((isOpen_iff.mp hv).2 hq f).exists_notMem
  exact hf i ⟨f, fun hu' ↦ disjoint_left.mp hd hu' (not_not.mp hi), rfl⟩

private theorem no_matching {s : Set CrossFan} (hs : IsCountablyCompact s)
    {i : ℕ → ℕ} {j : ℕ → ℕ → ℕ} (hi : Function.Injective i) (hj : Function.Injective j)
    (h : ∀ n, pt (i n) (j n) ∈ s) : False := by
  let f (n : ℕ) := pt (i n) (j n)
  have ho : IsOpen (range f)ᶜ := by
    rw [isOpen_iff]
    constructor
    · intro _ a
      refine (((finite_singleton a).preimage hi.injOn).image j).subset ?_
      intro b hb
      obtain ⟨n, hn⟩ := not_not.mp hb
      exact ⟨n, (pt.inj hn).1, (pt.inj hn).2⟩
    · intro _ b
      refine (((finite_singleton b).preimage hj.injOn).image i).subset ?_
      intro a ha
      obtain ⟨n, hn⟩ := not_not.mp ha
      exact ⟨n, (pt.inj hn).2, (pt.inj hn).1⟩
  obtain ⟨x, _, hx⟩ := hs.seq_clusterPt f (.of_forall h)
  by_cases hx' : x ∈ range f
  · obtain ⟨n, rfl⟩ := hx'
    have hfreq := mapClusterPt_iff_frequently.mp hx _ ((open_pt (i n) (j n)).mem_nhds rfl)
    exact hfreq ((eventually_gt_atTop n).mono fun m hm hm' ↦
      hm.ne (hi (pt.inj hm').1).symm)
  · obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hx _ (ho.mem_nhds hx')).exists
    exact hn (mem_range_self n)

/-- Points chosen on distinct rows and distinct columns have no cluster point. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace CrossFan := by
  intro h
  exact no_matching h.isCountablyCompact_univ (i := id) (j := fun n _ ↦ n)
    Function.injective_id (fun _ _ he ↦ congrFun he 0) (fun _ ↦ mem_univ _)

/-- A greedy matching gives a finite cover of each countably compact set's grid points
by rows and columns. -/
theorem exists_finite_cover {s : Set CrossFan} (hs : IsCountablyCompact s) :
    ∃ R : Set ℕ, ∃ C : Set (ℕ → ℕ), R.Finite ∧ C.Finite ∧
      ∀ i j, pt i j ∈ s → i ∈ R ∨ j ∈ C := by
  by_contra! hn
  let r (x y : ℕ × (ℕ → ℕ)) := x.1 ≠ y.1 ∧ x.2 ≠ y.2
  have : Std.Symm r := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists'
    (fun x ↦ pt x.1 x.2 ∈ s) r (by
      intro t _
      obtain ⟨a, b, hm, ha, hb⟩ := hn _ _ (t.finite_toSet.image Prod.fst)
        (t.finite_toSet.image Prod.snd)
      exact ⟨(a, b), hm, fun x hx ↦
        ⟨fun h ↦ ha ⟨x, hx, h⟩, fun h ↦ hb ⟨x, hx, h⟩⟩⟩)
  exact no_matching hs (i := fun n ↦ (f n).1) (j := fun n ↦ (f n).2)
    (Function.injective_iff_pairwise_ne.mpr fun _ _ h ↦ (hr h).1)
    (Function.injective_iff_pairwise_ne.mpr fun _ _ h ↦ (hr h).2) hf

private theorem separate_p_q {s : Set CrossFan} (hs : IsCountablyCompact s) :
    ∃ u v : Set CrossFan, IsOpen u ∧ IsOpen v ∧ p ∈ u ∧ q ∈ v ∧
      ∀ x ∈ s, x ∈ u → x ∉ v := by
  obtain ⟨R, C, hr, hc, h⟩ := exists_finite_cover hs
  let u : Set CrossFan := {x | match x with
    | p => True
    | q => False
    | pt _ j => j ∉ C}
  let v : Set CrossFan := {x | match x with
    | p => False
    | q => True
    | pt i _ => i ∉ R}
  refine ⟨u, v, isOpen_iff.mpr ⟨fun _ _ ↦ by simpa [u] using hc, by simp [u]⟩,
    isOpen_iff.mpr ⟨by simp [v], fun _ _ ↦ by simpa [v] using hr⟩, trivial, trivial, ?_⟩
  rintro (_ | _ | ⟨i, j⟩) hx hu hv
  · exact hv
  · exact hu
  · exact hv ((h i j hx).resolve_right hu)

private theorem separate {s : Set CrossFan} (hs : IsCountablyCompact s) {x y : CrossFan}
    (h : x ≠ y) : ∃ u v : Set CrossFan, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧
      ∀ z ∈ s, z ∈ u → z ∉ v := by
  match x, y with
  | pt i j, y =>
    exact ⟨{pt i j}, {pt i j}ᶜ, open_pt i j, isClosed_singleton.isOpen_compl,
      rfl, h.symm, fun _ _ hu hv ↦ hv hu⟩
  | x, pt i j =>
    exact ⟨{pt i j}ᶜ, {pt i j}, isClosed_singleton.isOpen_compl, open_pt i j,
      h, rfl, fun _ _ hu hv ↦ hu hv⟩
  | p, q => exact separate_p_q hs
  | q, p =>
    obtain ⟨u, v, hu, hv, hp, hq, hd⟩ := separate_p_q hs
    exact ⟨v, u, hv, hu, hq, hp, fun z hz hv' hu' ↦ hd z hz hu' hv'⟩
  | p, p | q, q => exact (h rfl).elim

/-- Every countably compact subspace of the cross fan is Hausdorff. -/
theorem t2Space_of_isCountablyCompact {s : Set CrossFan} (hs : IsCountablyCompact s) :
    T2Space s where
  t2 x y h := by
    obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := separate hs (show x.val ≠ y.val from mt Subtype.ext h)
    exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hx, hy,
      disjoint_left.mpr fun z hz ↦ hd z z.property hz⟩

/-- All compact subspaces are Hausdorff, so the square of the cross fan is KC. -/
instance instKCSquare : KCSquare CrossFan :=
  kcSquare_iff_compact_subspaces_t2.mpr fun _ hs ↦
    t2Space_of_isCountablyCompact hs.isCountablyCompact

end CrossFan
end TopologyByExample
