/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauTrace

/-!
# Selecting τ-covers from γ-covers

For second countable Hausdorff spaces the selection property `S₁(Γ, Τ)` is the same as
`S₁(Γ, Γ)`. The proof localises `S₁(Γ, Γ)` to subsets: the localised property passes to countable
unions, and of two disjoint open sets at least one has it, because the covers `{W ∪ C}` and
`{W ∪ D}` can be put into one selection, whose τ-comparisons decide between `C` and `D`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- Selection from sequences of indexed γ-covers of `X`, required to work only at the points
of `Y`. -/
def SelectsOn (Y : Set X) : Prop :=
  ∀ G : ℕ → ℕ → Set X, (∀ n m, IsOpen (G n m)) → (∀ x n, ∀ᶠ m in atTop, x ∈ G n m) →
    ∃ g : ℕ → ℕ, ∀ y ∈ Y, ∀ᶠ n in atTop, y ∈ G n (g n)

theorem selectsOn_of_isEventualSelectionSet {Y : Set X} (h : IsEventualSelectionSet Y) :
    SelectsOn Y := fun G hG hev ↦ h G hG fun a _ n ↦ hev a n

theorem isEventualSelectionSet_univ (h : SelectsOn (univ : Set X)) :
    IsEventualSelectionSet (univ : Set X) := fun G hG hev ↦ h G hG fun x n ↦ hev x (mem_univ x) n

theorem SelectsOn.mono {Y Z : Set X} (h : SelectsOn Z) (hYZ : Y ⊆ Z) : SelectsOn Y := by
  intro G hG hev
  obtain ⟨g, hg⟩ := h G hG hev
  exact ⟨g, fun y hy ↦ hg y (hYZ hy)⟩

theorem selectsOn_singleton (x : X) : SelectsOn ({x} : Set X) := by
  intro G hG hev
  choose g hg using fun n ↦ (hev x n).exists
  exact ⟨g, by rintro y rfl; exact Eventually.of_forall hg⟩

theorem selectsOn_empty : SelectsOn (∅ : Set X) := fun _ _ _ ↦ ⟨fun _ ↦ 0, by simp⟩

/-- The rows can be thinned so that whole rows eventually cover each point of `Y`. -/
theorem SelectsOn.rows {Y : Set X} (h : SelectsOn Y) {G : ℕ → ℕ → Set X}
    (hG : ∀ n m, IsOpen (G n m)) (hev : ∀ x n, ∀ᶠ m in atTop, x ∈ G n m) :
    ∃ r : ℕ → ℕ → ℕ, (∀ n k, k ≤ r n k) ∧ ∀ y ∈ Y, ∀ᶠ n in atTop, ∀ k, y ∈ G n (r n k) := by
  let e := Denumerable.eqv (ℕ × ℕ)
  obtain ⟨g, hg⟩ := h (fun i m ↦ G (e.symm i).1 ((e.symm i).2 + m)) (fun _ _ ↦ hG _ _)
    fun x i ↦ (tendsto_add_atTop_nat (e.symm i).2).eventually (hev x (e.symm i).1) |>.mono
      fun m hm ↦ by simpa only [add_comm] using hm
  refine ⟨fun n k ↦ k + g (e (n, k)), fun _ _ ↦ Nat.le_add_right _ _, fun y hy ↦ ?_⟩
  have hf : {i | y ∉ G (e.symm i).1 ((e.symm i).2 + g i)}.Finite := by
    have := hg y hy
    rwa [← Nat.cofinite_eq_atTop] at this
  have hfin := (hf.image fun i ↦ (e.symm i).1)
  rw [← Nat.cofinite_eq_atTop]
  refine hfin.subset fun n hn ↦ ?_
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hn
  obtain ⟨k, hk⟩ := hn
  exact ⟨e (n, k), by simpa using hk, by simp⟩

/-- The localised selection property passes to countable unions. -/
theorem selectsOn_iUnion {Y : ℕ → Set X} (h : ∀ j, SelectsOn (Y j)) :
    SelectsOn (⋃ j, Y j) := by
  intro G hG hev
  let S := {r : ℕ → ℕ → ℕ // ∀ n k, k ≤ r n k}
  have hstep (j : ℕ) (r : S) : ∃ s : S, (∀ n k, ∃ m, s.val n k = r.val n m) ∧
      ∀ y ∈ Y j, ∀ᶠ n in atTop, ∀ k, y ∈ G n (s.val n k) := by
    have hr (n : ℕ) : Tendsto (r.val n) atTop atTop := tendsto_atTop_mono (r.property n) tendsto_id
    obtain ⟨t, ht, hy⟩ := (h j).rows (G := fun n m ↦ G n (r.val n m)) (fun _ _ ↦ hG _ _)
      fun x n ↦ (hr n).eventually (hev x n)
    exact ⟨⟨fun n k ↦ r.val n (t n k), fun n k ↦ (ht n k).trans (r.property n _)⟩,
      fun n k ↦ ⟨t n k, rfl⟩, hy⟩
  choose f hf hfy using hstep
  let r (j : ℕ) : S := Nat.rec ⟨fun _ k ↦ k, fun _ _ ↦ le_rfl⟩ f j
  have hrs (j : ℕ) : r (j + 1) = f j (r j) := rfl
  have hsub (n i j : ℕ) (hij : i ≤ j) (k : ℕ) : ∃ m, (r j).val n k = (r i).val n m := by
    induction j, hij using Nat.le_induction generalizing k with
    | base => exact ⟨k, rfl⟩
    | succ j _ ih =>
      obtain ⟨m, hm⟩ := hf j (r j) n k
      obtain ⟨m', hm'⟩ := ih m
      exact ⟨m', (hrs j ▸ hm).trans hm'⟩
  refine ⟨fun n ↦ (r n).val n 0, fun y hy ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  filter_upwards [hfy j (r j) y hj, eventually_ge_atTop (j + 1)] with n hn hjn
  obtain ⟨m, hm⟩ := hsub n (j + 1) n hjn 0
  rw [hm]
  exact hn m

theorem selectsOn_iUnion_of_countable {κ : Type*} [Countable κ] {Y : κ → Set X}
    (h : ∀ k, SelectsOn (Y k)) : SelectsOn (⋃ k, Y k) := by
  rcases isEmpty_or_nonempty κ with _ | _
  · simpa using selectsOn_empty
  obtain ⟨e, he⟩ := exists_surjective_nat κ
  rw [← he.iUnion_comp]
  exact selectsOn_iUnion fun j ↦ h (e j)

/-- Among two disjoint open sets at least one has the localised selection property, if every
sequence of γ-covers has a single selection forming a τ-cover. -/
theorem selectsOn_or (h : SelectionS1 (gammaCovers X) (tauCovers X)) {C D : Set X}
    (hC : IsOpen C) (hD : IsOpen D) (hCD : Disjoint C D) : SelectsOn C ∨ SelectsOn D := by
  by_contra! hcon
  simp only [SelectsOn, not_forall, not_exists] at hcon
  obtain ⟨⟨G, hG, hGe, hGC⟩, H, hH, hHe, hHD⟩ := hcon
  have hGC' (g : ℕ → ℕ) : ¬∀ y ∈ C, ∀ᶠ n in atTop, y ∈ G n (g n) := fun h ↦
    let ⟨y, hy, hn⟩ := hGC g
    hn (h y hy)
  have hHD' (g : ℕ → ℕ) : ¬∀ y ∈ D, ∀ᶠ n in atTop, y ∈ H n (g n) := fun h ↦
    let ⟨y, hy, hn⟩ := hHD g
    hn (h y hy)
  let W (n k : ℕ) : Set X := ⋂ i ∈ Iic n, G i k ∩ H i k
  have hW (n k) : IsOpen (W n k) :=
    (finite_Iic n).isOpen_biInter fun i _ ↦ (hG i k).inter (hH i k)
  have hWe (x n) : ∀ᶠ k in atTop, x ∈ W n k := by
    simp only [W, mem_iInter]
    exact (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ (hGe x i).and (hHe x i)
  have hWs {m n k : ℕ} (hmn : m ≤ n) : W n k ⊆ G m k ∩ H m k := biInter_subset_of_mem hmn
  -- no infinite set of rows has a good selection for `C` or for `D`
  have star (Z : Set X) (K : ℕ → ℕ → Set X) (hK : ∀ m n k, m ≤ n → W n k ⊆ K m k)
      (hZ : ∀ g : ℕ → ℕ, ¬∀ y ∈ Z, ∀ᶠ n in atTop, y ∈ K n (g n)) (I : Set ℕ) (hI : I.Infinite)
      (k : ℕ → ℕ) : ¬∀ z ∈ Z, {n ∈ I | z ∉ W n (k n)}.Finite := by
    intro hz
    choose t ht hmt using fun m ↦ hI.exists_gt m
    refine hZ (fun m ↦ k (t m)) fun z hzZ ↦ ?_
    have htt : Tendsto t atTop atTop := tendsto_atTop_mono (fun m ↦ (hmt m).le) tendsto_id
    have hfe : ∀ᶠ n in atTop, ¬(n ∈ I ∧ z ∉ W n (k n)) := by
      rw [← Nat.cofinite_eq_atTop]
      exact (hz z hzZ).eventually_cofinite_notMem
    filter_upwards [htt.eventually hfe] with m hm
    exact hK m (t m) _ (hmt m).le (by_contra fun hn ↦ hm ⟨ht m, hn⟩)
  have starC := star C G (fun m n k hmn ↦ (hWs hmn).trans inter_subset_left) hGC'
  have starD := star D H (fun m n k hmn ↦ (hWs hmn).trans inter_subset_right) hHD'
  -- from some row on, neither set is contained in a term
  have evn (Z : Set X) (hs : ∀ I : Set ℕ, I.Infinite → ∀ k : ℕ → ℕ,
      ¬∀ z ∈ Z, {n ∈ I | z ∉ W n (k n)}.Finite) : ∃ n₀, ∀ n ≥ n₀, ∀ k, ¬Z ⊆ W n k := by
    by_contra! hc
    have hi : {n | ∃ k, Z ⊆ W n k}.Infinite :=
      Nat.frequently_atTop_iff_infinite.mp (frequently_atTop.mpr hc)
    have hk (n : ℕ) : ∃ k, (∃ k, Z ⊆ W n k) → Z ⊆ W n k := by
      by_cases hn : ∃ k, Z ⊆ W n k
      · exact hn.imp fun k hk _ ↦ hk
      · exact ⟨0, fun h ↦ (hn h).elim⟩
    choose k hk using hk
    refine hs _ hi k fun z hz ↦ ?_
    exact finite_empty.subset fun n hn ↦ hn.2 (hk n hn.1 hz)
  obtain ⟨n₁, hn₁⟩ := evn C starC
  obtain ⟨n₂, hn₂⟩ := evn D starD
  let n₀ := max n₁ n₂
  -- the two sequences of γ-covers
  have hγ (Z Z' : Set X) (hZ : IsOpen Z) (hZZ' : Disjoint Z' Z) (n : ℕ)
      (hn : ∀ k, ¬Z' ⊆ W n k) : range (fun k ↦ W n k ∪ Z) ∈ gammaCovers X := by
    refine range_mem_gammaCovers_of_eventually _ (fun k ↦ (hW n k).union hZ) (fun k hk ↦ ?_)
      fun x ↦ (hWe x n).mono fun k hk ↦ Or.inl hk
    refine hn k fun x hx ↦ ?_
    rcases (hk ▸ mem_univ x : x ∈ W n k ∪ Z) with h | h
    · exact h
    · exact (hZZ'.le_bot ⟨hx, h⟩).elim
  let U : ℕ ⊕ ℕ → Set (Set X) :=
    Sum.elim (fun j ↦ range fun k ↦ W (n₀ + j) k ∪ C) fun j ↦ range fun k ↦ W (n₀ + j) k ∪ D
  obtain ⟨V, hV, hVτ, hVf⟩ := exists_selection_finite_fibres (ι := ℕ ⊕ ℕ) (U := U) h
    (fun _ hU _ hD ↦ gammaCovers_sdiff hU hD)
    (by
      rintro (j | j)
      · exact hγ C D hC hCD.symm _ (hn₂ _ ((le_max_right _ _).trans (Nat.le_add_right _ _)))
      · exact hγ D C hD hCD _ (hn₁ _ ((le_max_left _ _).trans (Nat.le_add_right _ _))))
    (by rintro (j | j) <;> exact countable_range _)
  have hτ : IsTauFamily V := isTauFamily_of_range hVf hVτ
  choose a ha using fun j ↦ hV (Sum.inl j)
  choose b hb using fun j ↦ hV (Sum.inr j)
  dsimp only at ha hb
  have hrows (Z Z' : Set X) (hZZ' : Disjoint Z' Z) (c : ℕ → ℕ) (V' : ℕ → Set X)
      (hV' : ∀ j, W (n₀ + j) (c j) ∪ Z = V' j)
      (hs : ∀ I : Set ℕ, I.Infinite → ∀ k : ℕ → ℕ,
        ¬∀ z ∈ Z', {n ∈ I | z ∉ W n (k n)}.Finite) :
      ¬∀ y ∈ Z', {i | y ∉ V' i}.Finite := by
    intro hy
    refine hs (Ici n₀) (Ici_infinite n₀) (fun n ↦ c (n - n₀)) fun z hz ↦ ?_
    refine ((hy z hz).image fun j ↦ n₀ + j).subset fun n hn ↦ ?_
    refine ⟨n - n₀, fun hm ↦ hn.2 ?_, Nat.add_sub_cancel' hn.1⟩
    rw [← hV'] at hm
    rcases hm with hm | hm
    · rwa [Nat.add_sub_cancel' hn.1] at hm
    · exact (hZZ'.le_bot ⟨hz, hm⟩).elim
  have hsum : V = Sum.elim (fun j ↦ V (Sum.inl j)) fun j ↦ V (Sum.inr j) :=
    (Sum.elim_comp_inl_inr V).symm
  rcases separation (hsum ▸ hτ) (C := C) (D := D) (fun j ↦ by rw [← ha j]; exact subset_union_right)
      (fun j ↦ by rw [← hb j]; exact subset_union_right) with hc | hc
  · exact hrows C D hCD.symm a _ ha starD hc
  · exact hrows D C hCD b _ hb starC hc

/-- In second countable Hausdorff spaces `S₁(Γ, Τ)` gives selections from all indexed
γ-covers. -/
theorem selectsOn_univ_of_gammaTau [T2Space X] [SecondCountableTopology X]
    (h : SelectionS1 (gammaCovers X) (tauCovers X)) : SelectsOn (univ : Set X) := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact fun _ _ _ ↦ ⟨fun _ ↦ 0, fun y ↦ (hX.false y).elim⟩
  let S : Set (Set X) := {O | IsOpen O ∧ SelectsOn O}
  obtain ⟨T, hT, hTS, hTU⟩ := TopologicalSpace.isOpen_sUnion_countable S fun O hO ↦ hO.1
  have : Countable T := hT.to_subtype
  have hG : SelectsOn (⋃₀ S) := by
    rw [← hTU, sUnion_eq_iUnion]
    exact selectsOn_iUnion_of_countable fun O ↦ (hTS O.property).2
  have hc : (⋃₀ S)ᶜ.Subsingleton := by
    intro x hx y hy
    by_contra hxy
    obtain ⟨C, D, hC, hD, hxC, hyD, hCD⟩ := t2_separation hxy
    rcases selectsOn_or h hC hD hCD with hs | hs
    · exact hx (mem_sUnion.mpr ⟨C, ⟨hC, hs⟩, hxC⟩)
    · exact hy (mem_sUnion.mpr ⟨D, ⟨hD, hs⟩, hyD⟩)
  have hG' : SelectsOn (⋃₀ S)ᶜ := by
    rcases hc.eq_empty_or_singleton with he | ⟨x, he⟩ <;> rw [he]
    · exact selectsOn_empty
    · exact selectsOn_singleton x
  have hb : SelectsOn (⋃ b : Bool, bif b then ⋃₀ S else (⋃₀ S)ᶜ) :=
    selectsOn_iUnion_of_countable fun b ↦ by cases b <;> assumption
  refine hb.mono fun x _ ↦ mem_iUnion.mpr ?_
  by_cases hx : x ∈ ⋃₀ S
  · exact ⟨true, hx⟩
  · exact ⟨false, hx⟩

/-- Selections from indexed γ-covers give `S₁(Γ, Γ)`. -/
theorem gammaGamma_of_selectsOn (h : SelectsOn (univ : Set X)) :
    SelectionS1 (gammaCovers X) (gammaCovers X) := by
  intro U hU
  choose u hu hi using fun n ↦ (hU n).2.exists_injective_seq
  obtain ⟨g, hg⟩ := h u (fun n m ↦ (hU n).1.isOpen _ (hu n m))
    fun x n ↦ (hU n).2.eventually_mem_of_injective (hu n) (hi n) x
  refine ⟨fun n ↦ u n (g n), fun n ↦ hu n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hU n).1.isOpen _ (hu n _)) (fun n hn ↦ (hU n).1.not_univ (hn ▸ hu n _))
    fun x ↦ hg x (mem_univ x)⟩

omit [TopologicalSpace X] in
theorem selectionS1_mono {A A' B B' : Set (Set (Set X))} (h : SelectionS1 A B) (hA : A' ⊆ A)
    (hB : B ⊆ B') : SelectionS1 A' B' := fun U hU ↦
  (h U fun n ↦ hA (hU n)).imp fun _ hV ↦ ⟨hV.1, hB hV.2⟩

/-- In second countable Hausdorff spaces `S₁(Γ, Τ)` and `S₁(Γ, Γ)` coincide. -/
theorem gammaTau_iff_gammaGamma [T2Space X] [SecondCountableTopology X] :
    SelectionS1 (gammaCovers X) (tauCovers X) ↔ SelectionS1 (gammaCovers X) (gammaCovers X) :=
  ⟨fun h ↦ gammaGamma_of_selectsOn (selectsOn_univ_of_gammaTau h),
    fun h ↦ selectionS1_mono h subset_rfl gammaCovers_subset_tauCovers⟩

/-- The localised selection property passes to continuous images. -/
theorem SelectsOn.range {A : Type} [TopologicalSpace A] (h : SelectsOn (univ : Set A))
    {f : A → X} (hf : Continuous f) : SelectsOn (range f) := by
  intro G hG hev
  obtain ⟨g, hg⟩ := h (fun n m ↦ f ⁻¹' G n m) (fun n m ↦ (hG n m).preimage hf)
    fun x n ↦ hev (f x) n
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hg x (mem_univ x)

/-- If a space is covered by countably many continuous images of spaces with indexed
γ-selections, it has indexed γ-selections. -/
theorem selectsOn_of_pieces {κ : Type*} [Countable κ] {A : κ → Type}
    [∀ k, TopologicalSpace (A k)] (f : ∀ k, A k → X) (hf : ∀ k, Continuous (f k))
    (hc : ∀ x, ∃ k a, f k a = x) (h : ∀ k, SelectsOn (univ : Set (A k))) :
    SelectsOn (univ : Set X) :=
  (selectsOn_iUnion_of_countable fun k ↦ (h k).range (hf k)).mono fun x _ ↦
    mem_iUnion.mpr (hc x)

end TopologyByExample.OpenProblems.Resolved.TauSelections
