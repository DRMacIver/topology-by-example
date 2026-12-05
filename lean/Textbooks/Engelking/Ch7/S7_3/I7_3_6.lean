import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- A point of an open set lies in a member of a base that is contained in that open set. -/
private lemma exists_base_between {X : Type u} [TopologicalSpace X] {B : Set (Set X)} (hB : IsBase B)
    {V : Set X} (hV : IsOpen V) {x : X} (hx : x ∈ V) : ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
  obtain ⟨𝓐, h𝓐B, hVeq⟩ := hB.2 V hV ⟨x, hx⟩
  have hxU : x ∈ ⋃₀ 𝓐 := by
    rw [← hVeq]
    exact hx
  obtain ⟨U, hU𝓐, hxU'⟩ := hxU
  refine ⟨U, h𝓐B hU𝓐, hxU', ?_⟩
  rw [hVeq]
  exact subset_sUnion_of_mem hU𝓐

/-- A union of a subfamily of a locally finite family of clopen sets is clopen. -/
private lemma isClopen_sUnion_of_locFin {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hclopen : ∀ U ∈ 𝓕, IsClopen U) (hG : 𝓖 ⊆ 𝓕) :
    IsClopen (⋃₀ 𝓖) := by
  refine ⟨?_, isOpen_sUnion fun U hU => (hclopen U (hG hU)).2⟩
  have hF' : LocallyFinite (fun U : 𝓕 => (U : Set X)) := locallyFiniteFamily_iff.1 hF
  have hinj : Function.Injective (fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) := by
    intro a b h
    apply Subtype.ext
    have h' := congrArg (fun p : 𝓕 => (p : Set X)) h
    exact h'
  have hG' : LocallyFinite ((fun U : 𝓕 => (U : Set X)) ∘ fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) :=
    LocallyFinite.comp_injective hF' hinj
  have heq : ⋃₀ 𝓖 = ⋃ U : 𝓖, (U : Set X) := by
    ext x
    simp [mem_sUnion]
  rw [heq]
  exact hG'.isClosed_iUnion fun U => (hclopen U (hG U.2)).1

/-- The `k`-th piece of a sequence of sets: the part of `W k` not covered by earlier members. -/
private def piece {X : Type u} (W : ℕ → Set X) (k : ℕ) : Set X :=
  W k \ ⋃ j ∈ Finset.range k, W j

private lemma mem_piece {X : Type u} {W : ℕ → Set X} {k : ℕ} {x : X} :
    x ∈ piece W k ↔ x ∈ W k ∧ ∀ j < k, x ∉ W j := by
  unfold piece
  simp [Finset.mem_range]

/-- Disjointification of a clopen cover, followed by a union of pieces: a clopen set between `A` and `V`. -/
private lemma exists_clopen_between_of_split {X : Type u} [TopologicalSpace X] (W : ℕ → Set X)
    (hW : ∀ k, IsClopen (W k)) (hcov : ∀ x : X, ∃ k, x ∈ W k) {A V : Set X}
    (hsplit : ∀ k, W k ⊆ V ∨ Disjoint (W k) A) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
  classical
  have hPclopen : ∀ k, IsClopen (piece W k) := fun k =>
    (hW k).diff (isClopen_biUnion_finset fun j _ => hW j)
  have hPdisj : ∀ j k, j ≠ k → Disjoint (piece W j) (piece W k) := by
    intro j k hjk
    rcases lt_or_gt_of_ne hjk with h | h
    · exact Set.disjoint_left.2 fun x hxj hxk => (mem_piece.1 hxk).2 j h (mem_piece.1 hxj).1
    · exact Set.disjoint_left.2 fun x hxj hxk => (mem_piece.1 hxj).2 k h (mem_piece.1 hxk).1
  have hPcov : ∀ x : X, ∃ k, x ∈ piece W k := by
    intro x
    have hex : ∃ k, x ∈ W k := hcov x
    exact ⟨Nat.find hex, mem_piece.2 ⟨Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩⟩
  have hmemU : ∀ x, x ∈ (⋃ k, ⋃ (_ : piece W k ⊆ V), piece W k) ↔
      ∃ k, piece W k ⊆ V ∧ x ∈ piece W k := by
    intro x
    simp only [mem_iUnion, exists_prop]
  have hopen : IsOpen (⋃ k, ⋃ (_ : piece W k ⊆ V), piece W k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hPclopen k).isOpen
  have hclosed : IsClosed (⋃ k, ⋃ (_ : piece W k ⊆ V), piece W k) := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨j, hxj⟩ := hPcov x
    refine ⟨piece W j, ?_, (hPclopen j).isOpen, hxj⟩
    intro y hyj hyU
    rw [hmemU] at hyU
    obtain ⟨k, hkV, hyk⟩ := hyU
    have hjk : j = k := by
      by_contra hne
      exact Set.disjoint_left.1 (hPdisj j k hne) hyj hyk
    subst hjk
    exact hx ((hmemU x).2 ⟨j, hkV, hxj⟩)
  refine ⟨⋃ k, ⋃ (_ : piece W k ⊆ V), piece W k, ⟨hclosed, hopen⟩, ?_, ?_⟩
  · intro a ha
    obtain ⟨j, haj⟩ := hPcov a
    have hWj : W j ⊆ V := (hsplit j).resolve_right fun hd => Set.disjoint_left.1 hd (mem_piece.1 haj).1 ha
    have hpW : piece W j ⊆ W j := fun y hy => (mem_piece.1 hy).1
    exact (hmemU a).2 ⟨j, fun y hy => hWj (hpW hy), haj⟩
  · intro x hx
    obtain ⟨k, hkV, hxk⟩ := (hmemU x).1 hx
    exact hkV hxk

/-- Engelking 7.3.6. A metrizable space that has a σ-locally finite base consisting of open-and-closed
sets satisfies `Ind X ≤ 0`. -/
theorem Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {B : Set (Set X)} (hB : IsBase B) (hσ : IsSigmaLocallyFiniteSet B)
    (hclopen : ∀ U ∈ B, IsClopen U) :
    Ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
  have _ := hX
  obtain ⟨F, hF, hBF⟩ := hσ
  have hFB : ∀ n, ∀ U ∈ F n, U ∈ B := fun n U hU => by
    rw [hBF]
    exact mem_iUnion.2 ⟨n, hU⟩
  refine (Ind_le_iff X 0).2 ?_
  intro A V hA hV hAV
  have hEclopen : ∀ n, IsClopen (⋃₀ {U | U ∈ F n ∧ U ⊆ V}) := fun n =>
    isClopen_sUnion_of_locFin (hF n) (fun U hU => hclopen U (hFB n U hU)) (fun U hU => hU.1)
  have hDclopen : ∀ n, IsClopen (⋃₀ {U | U ∈ F n ∧ Disjoint U A}) := fun n =>
    isClopen_sUnion_of_locFin (hF n) (fun U hU => hclopen U (hFB n U hU)) (fun U hU => hU.1)
  obtain ⟨W, hWdef⟩ : ∃ W : ℕ → Set X, ∀ k, W k = if k % 2 = 0 then
      ⋃₀ {U | U ∈ F (k / 2) ∧ U ⊆ V} else ⋃₀ {U | U ∈ F (k / 2) ∧ Disjoint U A} :=
    ⟨_, fun _ => rfl⟩
  have hWclopen : ∀ k, IsClopen (W k) := by
    intro k
    rw [hWdef]
    split_ifs
    · exact hEclopen (k / 2)
    · exact hDclopen (k / 2)
  have hWsplit : ∀ k, W k ⊆ V ∨ Disjoint (W k) A := by
    intro k
    rw [hWdef]
    split_ifs
    · left
      exact sUnion_subset fun U hU => hU.2
    · right
      exact disjoint_sUnion_left.2 fun U hU => hU.2
  have hWcov : ∀ x : X, ∃ k, x ∈ W k := by
    intro x
    by_cases hx : x ∈ A
    · obtain ⟨U, hUB, hxU, hUV⟩ := exists_base_between hB hV (hAV hx)
      have hUB' : U ∈ ⋃ n, F n := by
        rw [← hBF]
        exact hUB
      obtain ⟨n, hUn⟩ := mem_iUnion.1 hUB'
      refine ⟨2 * n, ?_⟩
      have h1 : 2 * n % 2 = 0 := by omega
      have h2 : 2 * n / 2 = n := by omega
      rw [hWdef]
      simp only [h1, h2, ↓reduceIte]
      exact mem_sUnion.2 ⟨U, ⟨hUn, hUV⟩, hxU⟩
    · obtain ⟨U, hUB, hxU, hUA⟩ := exists_base_between hB hA.isOpen_compl hx
      have hUB' : U ∈ ⋃ n, F n := by
        rw [← hBF]
        exact hUB
      obtain ⟨n, hUn⟩ := mem_iUnion.1 hUB'
      refine ⟨2 * n + 1, ?_⟩
      have h1 : ¬ ((2 * n + 1) % 2 = 0) := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      rw [hWdef]
      simp only [h1, h2, ↓reduceIte]
      exact mem_sUnion.2 ⟨U, ⟨hUn, Set.disjoint_left.2 fun y hyU hyA => hUA hyU hyA⟩, hxU⟩
  obtain ⟨U, hUclopen, hAU, hUV⟩ := exists_clopen_between_of_split W hWclopen hWcov hWsplit
  exact ⟨U, hUclopen.isOpen, hAU, hUV,
    Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hUclopen)⟩

end Engelking
