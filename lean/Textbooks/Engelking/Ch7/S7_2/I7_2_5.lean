import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- The combinatorial core of 7.2.5. Given open sequences `U`, `V` covering `X` (one of the two
sequences at each stage), with `A` covered by the `U`s, `B` covered by the `V`s, `Ū_n ∩ B = ∅`
and `V̄_n ∩ A = ∅`, we build `W = ⋃ G_i` with `G_i = U_i \ ⋃_{j<i} V̄_j`, and the complementary open
set `V' = ⋃ H_i` with `H_i = V_i \ ⋃_{j≤i} Ū_j`. The frontier of `W` is controlled by the first
member of the sequence `U_0, V_0, U_1, V_1, …` containing the point, as in the book. -/
private theorem exists_sandwich_core_7_2_5 {X : Type u} [TopologicalSpace X] {A B : Set X}
    {U V : ℕ → Set X} (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hcov : ∀ x, ∃ n, x ∈ U n ∨ x ∈ V n) (hAU : A ⊆ ⋃ n, U n) (hBV : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, closure (U n) ∩ B = ∅) (hVA : ∀ n, closure (V n) ∩ A = ∅) :
    ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ ∧
      frontier W ⊆ ⋃ n, (frontier (U n) ∪ frontier (V n)) := by
  classical
  obtain ⟨G, hG⟩ : ∃ G : ℕ → Set X, ∀ i, G i = U i \ ⋃ j ∈ Finset.range i, closure (V j) :=
    ⟨_, fun i => rfl⟩
  obtain ⟨H, hH⟩ : ∃ H : ℕ → Set X,
      ∀ i, H i = V i \ ⋃ j ∈ Finset.range (i + 1), closure (U j) := ⟨_, fun i => rfl⟩
  have hGo : ∀ i, IsOpen (G i) := fun i => by
    rw [hG]
    exact (hUo i).sdiff (isClosed_biUnion_finset fun j _ => isClosed_closure)
  have hHo : ∀ i, IsOpen (H i) := fun i => by
    rw [hH]
    exact (hVo i).sdiff (isClosed_biUnion_finset fun j _ => isClosed_closure)
  have hGmem : ∀ i x, x ∈ G i ↔ x ∈ U i ∧ ∀ j < i, x ∉ closure (V j) := by
    intro i x
    simp only [hG, mem_sdiff, mem_iUnion, Finset.mem_range, exists_prop, not_exists, not_and]
  have hHmem : ∀ i x, x ∈ H i ↔ x ∈ V i ∧ ∀ j < i + 1, x ∉ closure (U j) := by
    intro i x
    simp only [hH, mem_sdiff, mem_iUnion, Finset.mem_range, exists_prop, not_exists, not_and]
  -- the two open sets are disjoint
  have hWV : Disjoint (⋃ i, G i) (⋃ i, H i) := by
    rw [Set.disjoint_left]
    intro x hxW hxV
    obtain ⟨i, hi⟩ := mem_iUnion.1 hxW
    obtain ⟨k, hk⟩ := mem_iUnion.1 hxV
    rw [hGmem] at hi
    rw [hHmem] at hk
    rcases lt_or_ge k i with h | h
    · exact hi.2 k h (subset_closure hk.1)
    · exact hk.2 i (by omega) (subset_closure hi.1)
  have hAG : A ⊆ ⋃ i, G i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hAU hx)
    refine mem_iUnion.2 ⟨i, (hGmem i x).2 ⟨hi, fun j _ hxc => ?_⟩⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hVA j)) x ⟨hxc, hx⟩
  have hBH : B ⊆ ⋃ i, H i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hBV hx)
    refine mem_iUnion.2 ⟨i, (hHmem i x).2 ⟨hi, fun j _ hxc => ?_⟩⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hUB j)) x ⟨hxc, hx⟩
  refine ⟨⋃ i, G i, isOpen_iUnion hGo, hAG, ?_, ?_⟩
  · intro x hx hxB
    exact Set.disjoint_left.1 (hWV.closure_left (isOpen_iUnion hHo)) hx (hBH hxB)
  · intro x hx
    rw [(isOpen_iUnion hGo).frontier_eq] at hx
    obtain ⟨hxcl, hxW⟩ := hx
    have hxV : x ∉ ⋃ i, H i := fun hxV =>
      Set.disjoint_left.1 (hWV.closure_left (isOpen_iUnion hHo)) hxcl hxV
    have hex := hcov x
    have hspec := Nat.find_spec hex
    have hmin : ∀ m < Nat.find hex, x ∉ U m ∧ x ∉ V m := fun m hm =>
      not_or.1 (Nat.find_min hex hm)
    set n := Nat.find hex with hn
    by_cases hUn : x ∈ U n
    · have hnotG : x ∉ G n := fun h => hxW (mem_iUnion.2 ⟨n, h⟩)
      rw [hGmem] at hnotG
      have hex' : ∃ j < n, x ∈ closure (V j) := by
        by_contra hc
        simp only [not_exists, not_and] at hc
        exact hnotG ⟨hUn, hc⟩
      obtain ⟨j, hj, hxc⟩ := hex'
      have hxVj : x ∉ V j := (hmin j hj).2
      refine mem_iUnion.2 ⟨j, Set.mem_union_right _ ?_⟩
      rw [(hVo j).frontier_eq]
      exact ⟨hxc, hxVj⟩
    · have hVn : x ∈ V n := hspec.resolve_left hUn
      have hnotH : x ∉ H n := fun h => hxV (mem_iUnion.2 ⟨n, h⟩)
      rw [hHmem] at hnotH
      have hex' : ∃ j < n + 1, x ∈ closure (U j) := by
        by_contra hc
        simp only [not_exists, not_and] at hc
        exact hnotH ⟨hVn, hc⟩
      obtain ⟨j, hj, hxc⟩ := hex'
      have hxUj : x ∉ U j := by
        rcases lt_or_ge j n with h | h
        · exact (hmin j h).1
        · have hjn : j = n := by omega
          rw [hjn]
          exact hUn
      refine mem_iUnion.2 ⟨j, Set.mem_union_left _ ?_⟩
      rw [(hUo j).frontier_eq]
      exact ⟨hxc, hxUj⟩

/-- In a regular space, a neighbourhood of a point contains the closure of a member of a base
containing the point. -/
private theorem exists_base_closure_subset_7_2_5 {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {𝓑 : Set (Set X)} (h𝓑 : IsBase 𝓑) {x : X} {O : Set X} (hO : O ∈ 𝓝 x) :
    ∃ W ∈ 𝓑, x ∈ W ∧ closure W ⊆ O := by
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset hO
  have hxint : x ∈ interior t := mem_interior_iff_mem_nhds.2 ht
  obtain ⟨W, hWb, hxW, hWt⟩ :=
    (isBase_iff_isTopologicalBasis.1 h𝓑).exists_subset_of_mem_open hxint isOpen_interior
  exact ⟨W, hWb, hxW, (closure_minimal (hWt.trans interior_subset) htc).trans hts⟩

/-- Engelking 7.2.5. In a Lindelöf space with a base `𝓑`, any two disjoint closed sets `A` and `B` can be
separated by an open set `W` whose closure avoids `B`, in such a way that the frontier of `W` is covered by
the frontiers of countably many members of `𝓑`. -/
theorem exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : IsLindelofSpace X) {𝓑 : Set (Set X)} (h𝓑 : IsBase 𝓑)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ W : Set X, IsOpen W ∧ ∃ Wi : ℕ → Set X, (∀ i, Wi i ∈ 𝓑) ∧
      A ⊆ W ∧ W ⊆ closure W ∧ closure W ⊆ Bᶜ ∧ frontier W ⊆ ⋃ i, frontier (Wi i) := by
  classical
  obtain ⟨hT3, hL⟩ := isLindelofSpace_iff_mathlib.1 hX
  have : RegularSpace X := (isRegularSpace_iff.1 hX.1).2
  have : LindelofSpace X := hL
  have hloc : ∀ x : X, ∃ W ∈ 𝓑, x ∈ W ∧ (closure W ∩ A = ∅ ∨ closure W ∩ B = ∅) := by
    intro x
    by_cases hxA : x ∈ A
    · have hxB : x ∉ B := fun hxB => Set.disjoint_left.1 hAB hxA hxB
      obtain ⟨W, hWb, hxW, hWc⟩ :=
        exists_base_closure_subset_7_2_5 h𝓑 (hB.isOpen_compl.mem_nhds hxB)
      exact ⟨W, hWb, hxW, Or.inr (Set.eq_empty_iff_forall_notMem.2 fun y hy => hWc hy.1 hy.2)⟩
    · obtain ⟨W, hWb, hxW, hWc⟩ :=
        exists_base_closure_subset_7_2_5 h𝓑 (hA.isOpen_compl.mem_nhds hxA)
      exact ⟨W, hWb, hxW, Or.inl (Set.eq_empty_iff_forall_notMem.2 fun y hy => hWc hy.1 hy.2)⟩
  choose W hWb hxW hWsep using hloc
  have hWo : ∀ y, IsOpen (W y) := fun y => (isBase_iff_isTopologicalBasis.1 h𝓑).isOpen (hWb y)
  -- a countable subcover, indexed by ℕ
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover W hWo
    (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hne : r.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨c, hc, -⟩ := Set.mem_iUnion₂.1 (hcov (mem_univ x))
    exact ⟨c, hc⟩
  obtain ⟨f, hf⟩ := hr.exists_eq_range hne
  have hcoverN : ∀ x, ∃ n, x ∈ W (f n) := by
    intro x
    obtain ⟨c, hc, hxc⟩ := Set.mem_iUnion₂.1 (hcov (mem_univ x))
    rw [hf] at hc
    obtain ⟨n, rfl⟩ := hc
    exact ⟨n, hxc⟩
  -- split the sequence into the members whose closures meet `A` (U) and the others (V)
  obtain ⟨U, hU⟩ : ∃ U : ℕ → Set X, ∀ n,
      U n = if (closure (W (f n)) ∩ A).Nonempty then W (f n) else ∅ := ⟨_, fun n => rfl⟩
  obtain ⟨V, hV⟩ : ∃ V : ℕ → Set X, ∀ n,
      V n = if (closure (W (f n)) ∩ A).Nonempty then ∅ else W (f n) := ⟨_, fun n => rfl⟩
  have hUo : ∀ n, IsOpen (U n) := fun n => by
    rw [hU]
    split_ifs
    · exact hWo (f n)
    · exact isOpen_empty
  have hVo : ∀ n, IsOpen (V n) := fun n => by
    rw [hV]
    split_ifs
    · exact isOpen_empty
    · exact hWo (f n)
  have hcovUV : ∀ x, ∃ n, x ∈ U n ∨ x ∈ V n := by
    intro x
    obtain ⟨n, hn⟩ := hcoverN x
    refine ⟨n, ?_⟩
    rw [hU, hV]
    by_cases h : (closure (W (f n)) ∩ A).Nonempty <;> simp [h, hn]
  have hAU : A ⊆ ⋃ n, U n := by
    intro x hx
    obtain ⟨n, hn⟩ := hcoverN x
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hne' : (closure (W (f n)) ∩ A).Nonempty := ⟨x, subset_closure hn, hx⟩
    rw [hU]
    simp [hne', hn]
  have hBV : B ⊆ ⋃ n, V n := by
    intro x hx
    obtain ⟨n, hn⟩ := hcoverN x
    refine mem_iUnion.2 ⟨n, ?_⟩
    rw [hV]
    have hnA : ¬ (closure (W (f n)) ∩ A).Nonempty := by
      intro hne'
      rcases hWsep (f n) with h | h
      · exact hne'.ne_empty h
      · exact Set.eq_empty_iff_forall_notMem.1 h x ⟨subset_closure hn, hx⟩
    simp [hnA, hn]
  have hUB : ∀ n, closure (U n) ∩ B = ∅ := by
    intro n
    rw [hU]
    split_ifs with h
    · rcases hWsep (f n) with h' | h'
      · exact absurd h' h.ne_empty
      · exact h'
    · simp
  have hVA : ∀ n, closure (V n) ∩ A = ∅ := by
    intro n
    rw [hV]
    split_ifs with h
    · simp
    · exact Set.not_nonempty_iff_eq_empty.1 h
  have hfU : ∀ n, frontier (U n) ⊆ frontier (W (f n)) := by
    intro n
    rw [hU]
    split_ifs
    · exact subset_rfl
    · simp
  have hfV : ∀ n, frontier (V n) ⊆ frontier (W (f n)) := by
    intro n
    rw [hV]
    split_ifs
    · simp
    · exact subset_rfl
  obtain ⟨W', hW'o, hAW', hcl, hfr⟩ :=
    exists_sandwich_core_7_2_5 hUo hVo hcovUV hAU hBV hUB hVA
  refine ⟨W', hW'o, fun n => W (f n), fun n => hWb (f n), hAW', subset_closure, hcl, ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hfr hx)
  refine mem_iUnion.2 ⟨n, ?_⟩
  rcases (Set.mem_union _ _ _).1 hn with h | h
  · exact hfU n h
  · exact hfV n h

end Engelking
