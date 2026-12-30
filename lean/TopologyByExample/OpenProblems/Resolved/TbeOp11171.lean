/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# One measurable cardinal gives a non collectionwise Hausdorff `MCP` space

Let `U` be a nonprincipal countably complete ultrafilter on a set `I`. The space consists of a
point `∞`, an end `eᵢ` for each `i : I`, and a grid `I × ℕ` of isolated points. The end `eᵢ` is
the limit of the row `{i} × ℕ`, and the basic neighbourhoods of `∞` are `{∞} ∪ A × ℕ` for
`A ∈ U`.

The space is Hausdorff. The points outside the grid form a closed discrete set which cannot be
separated, since every neighbourhood of `∞` contains a whole row. It is monotonically countably
paracompact: enlarge a set by adding the rows of the ends it contains, and the whole grid if it
contains `∞`. Countable completeness of `U` is what keeps `∞` out of the intersection of the
closures. The space is not regular.

This proves `TopologyByExample.OpenProblems.Opit2Ch57To70.`
`GalwaySingleMeasurableCardinalNonCwhMcpConditional`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11171

variable {I : Type}

/-- The points of the space: the point at infinity, the row ends and the grid. -/
private inductive Pt (I : Type) : Type
  | top : Pt I
  | tip (i : I) : Pt I
  | grid (i : I) (n : ℕ) : Pt I

open Pt

/-- The topology determined by the ultrafilter `U`. -/
@[instance_reducible]
private def space (U : Ultrafilter I) : TopologicalSpace (Pt I) where
  IsOpen S := (top ∈ S → ∃ A ∈ U, ∀ i ∈ A, ∀ n, grid i n ∈ S) ∧
    ∀ i, tip i ∈ S → ∃ N, ∀ n, N ≤ n → grid i n ∈ S
  isOpen_univ := ⟨fun _ ↦ ⟨univ, univ_mem, fun _ _ _ ↦ mem_univ _⟩,
    fun _ _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨fun h ↦ ?_, fun i h ↦ ?_⟩
    · obtain ⟨A, hA, hAS⟩ := hS.1 h.1
      obtain ⟨B, hB, hBT⟩ := hT.1 h.2
      exact ⟨A ∩ B, inter_mem (f := (U : Filter I)) hA hB,
        fun i hi n ↦ ⟨hAS i hi.1 n, hBT i hi.2 n⟩⟩
    · obtain ⟨M, hM⟩ := hS.2 i h.1
      obtain ⟨N, hN⟩ := hT.2 i h.2
      exact ⟨max M N, fun n hn ↦
        ⟨hM n (le_trans (le_max_left _ _) hn), hN n (le_trans (le_max_right _ _) hn)⟩⟩
  isOpen_sUnion C hC := by
    refine ⟨?_, fun i ↦ ?_⟩
    · rintro ⟨S, hS, h⟩
      obtain ⟨A, hA, hAS⟩ := (hC S hS).1 h
      exact ⟨A, hA, fun i hi n ↦ ⟨S, hS, hAS i hi n⟩⟩
    · rintro ⟨S, hS, h⟩
      obtain ⟨N, hN⟩ := (hC S hS).2 i h
      exact ⟨N, fun n hn ↦ ⟨S, hS, hN n hn⟩⟩

/-- The basic neighbourhood of the point at infinity given by a set of rows. -/
private def topNhd (A : Set I) : Set (Pt I) :=
  {x | x = top ∨ ∃ i ∈ A, ∃ n, x = grid i n}

/-- The basic neighbourhood of a row end. -/
private def tipNhd (i : I) (N : ℕ) : Set (Pt I) :=
  {x | x = tip i ∨ ∃ n, N ≤ n ∧ x = grid i n}

private theorem isOpen_topNhd {U : Ultrafilter I} {A : Set I} (hA : A ∈ U) :
    IsOpen[space U] (topNhd A) := by
  refine ⟨fun _ ↦ ⟨A, hA, fun i hi n ↦ Or.inr ⟨i, hi, n, rfl⟩⟩, fun i h ↦ ?_⟩
  simp [topNhd] at h

private theorem isOpen_tipNhd (U : Ultrafilter I) (i : I) (N : ℕ) :
    IsOpen[space U] (tipNhd i N) := by
  refine ⟨fun h ↦ by simp [tipNhd] at h, fun j h ↦ ?_⟩
  have hj : j = i := by simpa [tipNhd] using h
  subst hj
  exact ⟨N, fun n hn ↦ Or.inr ⟨n, hn, rfl⟩⟩

private theorem isOpen_grid (U : Ultrafilter I) (i : I) (n : ℕ) :
    IsOpen[space U] ({grid i n} : Set (Pt I)) :=
  ⟨fun h ↦ by simp at h, fun j h ↦ by simp at h⟩

private theorem compl_singleton_mem {U : Ultrafilter I} (hU : ∀ i, U ≠ pure i) (i : I) :
    ({i}ᶜ : Set I) ∈ U := by
  rw [Ultrafilter.compl_mem_iff_notMem]
  intro h
  obtain ⟨j, hj, hUj⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton i) h
  exact hU j hUj

private theorem t2 {U : Ultrafilter I} (hU : ∀ i, U ≠ pure i) : @T2Space (Pt I) (space U) := by
  let _ := space U
  have top_tip (i : I) : ∃ u v : Set (Pt I), IsOpen u ∧ IsOpen v ∧ top ∈ u ∧ tip i ∈ v ∧
      Disjoint u v := by
    refine ⟨topNhd {i}ᶜ, tipNhd i 0, isOpen_topNhd (compl_singleton_mem hU i),
      isOpen_tipNhd U i 0, Or.inl rfl, Or.inl rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro x (rfl | ⟨j, hj, n, rfl⟩) (h | ⟨m, -, h⟩)
    · cases h
    · cases h
    · cases h
    · cases h
      exact hj rfl
  have top_grid (i : I) (n : ℕ) : ∃ u v : Set (Pt I), IsOpen u ∧ IsOpen v ∧ top ∈ u ∧
      grid i n ∈ v ∧ Disjoint u v := by
    refine ⟨topNhd {i}ᶜ, {grid i n}, isOpen_topNhd (compl_singleton_mem hU i),
      isOpen_grid U i n, Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_singleton_right]
    rintro (h | ⟨j, hj, m, h⟩)
    · cases h
    · cases h
      exact hj rfl
  have tip_grid (j i : I) (n : ℕ) : ∃ u v : Set (Pt I), IsOpen u ∧ IsOpen v ∧ tip j ∈ u ∧
      grid i n ∈ v ∧ Disjoint u v := by
    refine ⟨tipNhd j (n + 1), {grid i n}, isOpen_tipNhd U j _, isOpen_grid U i n, Or.inl rfl,
      rfl, ?_⟩
    rw [Set.disjoint_singleton_right]
    rintro (h | ⟨m, hm, h⟩)
    · cases h
    · cases h
      omega
  have symm {x y : Pt I} : (∃ u v : Set (Pt I), IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧
      Disjoint u v) → ∃ u v : Set (Pt I), IsOpen u ∧ IsOpen v ∧ y ∈ u ∧ x ∈ v ∧ Disjoint u v :=
    fun ⟨u, v, hu, hv, hx, hy, h⟩ ↦ ⟨v, u, hv, hu, hy, hx, h.symm⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | top =>
    cases y with
    | top => exact absurd rfl hxy
    | tip i => exact top_tip i
    | grid i n => exact top_grid i n
  | tip i =>
    cases y with
    | top => exact symm (top_tip i)
    | grid j n => exact tip_grid i j n
    | tip j =>
      refine ⟨tipNhd i 0, tipNhd j 0, isOpen_tipNhd U i 0, isOpen_tipNhd U j 0, Or.inl rfl,
        Or.inl rfl, ?_⟩
      rw [Set.disjoint_left]
      rintro z (rfl | ⟨n, -, rfl⟩) (h | ⟨m, -, h⟩)
      · exact hxy h
      · cases h
      · cases h
      · cases h
        exact hxy rfl
  | grid i n =>
    cases y with
    | top => exact symm (top_grid i n)
    | tip j => exact symm (tip_grid j i n)
    | grid j m =>
      exact ⟨{grid i n}, {grid j m}, isOpen_grid U i n, isOpen_grid U j m, rfl, rfl,
        Set.disjoint_singleton.2 hxy⟩

private theorem not_cwh (U : Ultrafilter I) : ¬ @IsCollectionwiseHausdorff (Pt I) (space U) := by
  let _ := space U
  intro h
  let D : Set (Pt I) := {x | x = top ∨ ∃ i, x = tip i}
  have hD : IsClosed D := by
    refine ⟨⟨fun h ↦ absurd (Or.inl rfl) h, fun i h ↦ absurd (Or.inr ⟨i, rfl⟩) h⟩⟩
  have hDd : IsDiscrete D := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro x (rfl | ⟨i, rfl⟩)
    · refine ⟨topNhd univ, isOpen_topNhd univ_mem, ?_⟩
      ext y
      constructor
      · rintro ⟨rfl | ⟨j, -, n, rfl⟩, h | ⟨k, h⟩⟩
        · rfl
        · rfl
        · cases h
        · cases h
      · rintro rfl
        exact ⟨Or.inl rfl, Or.inl rfl⟩
    · refine ⟨tipNhd i 0, isOpen_tipNhd U i 0, ?_⟩
      ext y
      constructor
      · rintro ⟨rfl | ⟨n, -, rfl⟩, h | ⟨k, h⟩⟩
        · rfl
        · rfl
        · cases h
        · cases h
      · rintro rfl
        exact ⟨Or.inl rfl, Or.inr ⟨i, rfl⟩⟩
  obtain ⟨V, hV, hdisj⟩ := h D hD hDd
  let p : D := ⟨top, Or.inl rfl⟩
  obtain ⟨A, hA, hAV⟩ := (hV p).1.1 (hV p).2
  obtain ⟨i, hi⟩ := Ultrafilter.nonempty_of_mem hA
  let q : D := ⟨tip i, Or.inr ⟨i, rfl⟩⟩
  obtain ⟨N, hN⟩ := (hV q).1.2 i (hV q).2
  have hpq : p ≠ q := fun h ↦ by cases congrArg Subtype.val h
  exact Set.disjoint_left.1 (hdisj hpq) (hAV i hi N) (hN N le_rfl)

/-- Add the rows of the ends in `E`, and the whole grid if `E` contains the point at infinity. -/
private def expand (E : Set (Pt I)) : Set (Pt I) :=
  E ∪ {x | ∃ i n, x = grid i n ∧ (tip i ∈ E ∨ top ∈ E)}

private theorem top_mem_expand {E : Set (Pt I)} : top ∈ expand E ↔ top ∈ E := by
  simp [expand]

private theorem tip_mem_expand {E : Set (Pt I)} {i : I} : tip i ∈ expand E ↔ tip i ∈ E := by
  simp [expand]

private theorem grid_mem_expand {E : Set (Pt I)} {i : I} {n : ℕ} :
    grid i n ∈ expand E ↔ grid i n ∈ E ∨ tip i ∈ E ∨ top ∈ E := by
  refine or_congr_right ⟨?_, fun h ↦ ⟨i, n, rfl, h⟩⟩
  rintro ⟨j, m, h, hj⟩
  cases h
  exact hj

private theorem expand_mono {E F : Set (Pt I)} (h : E ⊆ F) : expand E ⊆ expand F :=
  union_subset_union h fun _ ⟨i, n, hx, hi⟩ ↦ ⟨i, n, hx, hi.imp (@h _) (@h _)⟩

private theorem isOpen_expand (U : Ultrafilter I) (E : Set (Pt I)) :
    IsOpen[space U] (expand E) := by
  refine ⟨fun h ↦ ⟨univ, univ_mem, fun i _ n ↦ ?_⟩, fun i h ↦ ⟨0, fun n _ ↦ ?_⟩⟩
  · exact grid_mem_expand.2 (Or.inr (Or.inr (top_mem_expand.1 h)))
  · exact grid_mem_expand.2 (Or.inr (Or.inl (tip_mem_expand.1 h)))

private theorem mcp {U : Ultrafilter I}
    (hc : ∀ A : ℕ → Set I, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) :
    @IsMonotonicallyCountablyParacompact (Pt I) (space U) := by
  let _ := space U
  refine ⟨fun F n ↦ expand (F n),
    fun F hF hanti hempty ↦ ⟨fun n ↦ ⟨isOpen_expand U _, subset_union_left⟩, ?_⟩,
    fun _ _ _ _ _ _ _ _ h n ↦ expand_mono (h n)⟩
  have leaves (x : Pt I) : ∃ N, ∀ n, N ≤ n → x ∉ F n := by
    have : x ∉ ⋂ n, F n := by simp [hempty]
    obtain ⟨N, hN⟩ := not_forall.1 (mt mem_iInter.2 this)
    exact ⟨N, fun n hn h ↦ hN (hanti hn h)⟩
  have key (x : Pt I) (n : ℕ) (V : Set (Pt I)) (hV : IsOpen V) (hx : x ∈ V)
      (hd : ∀ y ∈ V, y ∉ expand (F n)) : ∃ m, x ∉ closure (expand (F m)) := by
    refine ⟨n, fun h ↦ ?_⟩
    obtain ⟨y, hyV, hy⟩ := mem_closure_iff.1 h V hV hx
    exact hd y hyV hy
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  rw [mem_iInter] at hx
  suffices ∃ m, x ∉ closure (expand (F m)) from this.elim fun m hm ↦ hm (hx m)
  obtain ⟨Nt, hNt⟩ := leaves top
  cases x with
  | grid i k =>
    obtain ⟨N₁, hN₁⟩ := leaves (grid i k)
    obtain ⟨N₂, hN₂⟩ := leaves (tip i)
    let n := max Nt (max N₁ N₂)
    refine key _ n {grid i k} (isOpen_grid U i k) rfl ?_
    rintro y rfl h
    rcases grid_mem_expand.1 h with h | h | h
    · exact hN₁ n (by omega) h
    · exact hN₂ n (by omega) h
    · exact hNt n (by omega) h
  | tip i =>
    obtain ⟨N₂, hN₂⟩ := leaves (tip i)
    let n := max Nt N₂
    have htip : tip i ∉ F n := hN₂ n (by omega)
    have htop : top ∉ F n := hNt n (by omega)
    obtain ⟨M, hM⟩ := (hF n).isOpen_compl.2 i htip
    refine key _ n (tipNhd i M) (isOpen_tipNhd U i M) (Or.inl rfl) ?_
    rintro y (rfl | ⟨m, hm, rfl⟩) h
    · exact htip (tip_mem_expand.1 h)
    · rcases grid_mem_expand.1 h with h | h | h
      · exact hM m hm h
      · exact htip h
      · exact htop h
  | top =>
    have : ∃ n₀, {i | tip i ∈ F n₀} ∉ U := by
      by_contra! h
      have hI := hc _ h
      have : (⋂ n, {i | tip i ∈ F n}) = ∅ := by
        rw [eq_empty_iff_forall_notMem]
        intro i hi
        obtain ⟨N, hN⟩ := leaves (tip i)
        exact hN N le_rfl (mem_iInter.1 hi N)
      rw [this] at hI
      exact Ultrafilter.empty_notMem hI
    obtain ⟨n₀, hn₀⟩ := this
    let n := max Nt n₀
    have htop : top ∉ F n := hNt n (by omega)
    have hJ : {i | tip i ∈ F n}ᶜ ∈ U :=
      Ultrafilter.compl_mem_iff_notMem.2 fun h ↦
        hn₀ (mem_of_superset (f := (U : Filter I)) h fun i hi ↦
          hanti (show n₀ ≤ n by omega) hi)
    obtain ⟨A, hA, hAF⟩ := (hF n).isOpen_compl.1 htop
    refine key _ n (topNhd (A ∩ {i | tip i ∈ F n}ᶜ))
      (isOpen_topNhd (inter_mem (f := (U : Filter I)) hA hJ)) (Or.inl rfl) ?_
    rintro y (rfl | ⟨i, hi, m, rfl⟩) h
    · exact htop (top_mem_expand.1 h)
    · rcases grid_mem_expand.1 h with h | h | h
      · exact hAF i hi.1 m h
      · exact hi.2 h
      · exact htop h

public section

/-- A measurable cardinal gives a Hausdorff monotonically countably paracompact space which is not
collectionwise Hausdorff. -/
theorem proved : GalwaySingleMeasurableCardinalNonCwhMcpConditional := by
  rintro ⟨κ, U, -, hU, hc⟩
  exact ⟨Pt κ, space U, t2 hU, mcp hc, not_cwh U⟩

end

end TopologyByExample.OpenProblems.Resolved.TbeOp11171
