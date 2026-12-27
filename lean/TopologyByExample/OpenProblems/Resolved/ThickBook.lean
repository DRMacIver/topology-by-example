/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CWStar
public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.OpenProblems.Resolved.InfiniteBook

/-!
# A book with three-dimensional pages and a coarse topology

The book is the product of a square with a wedge of countably many intervals. Its pages are cubes
with a common face. A closed set is small if countably many straight lines of the pages cover it.
The coarse book has the small sets and the whole space as its closed sets.

A map from a first countable space to the book is continuous if the preimages of all small sets are
closed. For the proof, consider a sequence with values outside a neighbourhood of a point.
It has a subsequence whose values together with a limit form a countable closed set. It follows
that a continuous self-map of the coarse book is continuous on all cubes in the book, and so
Brouwer's theorem gives a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ThickBook

/-- The book with three-dimensional pages. -/
abbrev Book : Type := (I × I) × CountableStar

/-- The space that contains the pages. -/
abbrev E : Type := (ℝ × ℝ) × ℝ

/-! ### Fixed points -/

/-- Self-maps of the book that are continuous on all cubes in the book have fixed points. -/
theorem exists_fixed {f : Book → Book}
    (hf : ∀ {n : ℕ} {g : (Fin n → I) → Book}, Continuous g → Continuous (f ∘ g)) :
    ∃ x, f x = x := by
  have hK : IsCompact (range fun v : Fin 2 → I ↦ (f ((v 0, v 1), CWStar.center)).2) :=
    isCompact_range (continuous_snd.comp
      (hf (g := fun v ↦ ((v 0, v 1), CWStar.center)) (by fun_prop)))
  obtain ⟨N₀, hN₀⟩ := (CWStar.isCompact_finite_spokes hK).bddAbove
  let N := N₀ + 1
  have hN (t : I × I) : InfiniteBook.trunc N (f (t, CWStar.center)).2 =
      (f (t, CWStar.center)).2 := by
    cases h : (f (t, CWStar.center)).2 with
    | center => rfl
    | pt i r =>
      have : i ≤ N₀ := hN₀ ⟨r, ![t.1, t.2], h⟩
      simp [InfiniteBook.trunc, N, Nat.lt_succ_iff.mpr this]
  let e (v : Fin (N + 2) → I) : Book :=
    ((v 0, v 1), InfiniteBook.ret (Fin.tail (Fin.tail v)))
  let c (x : Book) : Fin (N + 2) → I :=
    Fin.cons x.1.1 (Fin.cons x.1.2 (InfiniteBook.coord N x.2))
  have he : Continuous e :=
    ((continuous_apply 0).prodMk (continuous_apply 1)).prodMk
      (InfiniteBook.continuous_ret.comp (continuous_pi fun i ↦ continuous_apply i.succ.succ))
  have hc : Continuous c := by
    refine continuous_pi fun i ↦ ?_
    refine Fin.cases ?_ (fun j ↦ Fin.cases ?_ (fun j ↦ ?_) j) i
    · simpa [c, Function.comp_def] using continuous_fst.comp continuous_fst
    · simpa [c, Function.comp_def] using continuous_snd.comp continuous_fst
    · simpa [c, Function.comp_def] using
        (continuous_apply j).comp ((InfiniteBook.continuous_coord N).comp continuous_snd)
  have hec (x : Book) : e (c x) = (x.1, InfiniteBook.trunc N x.2) := by
    rw [← InfiniteBook.ret_coord]
    rfl
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval (N + 2)).out
    (c ∘ f ∘ e) (hc.comp (hf he))
  have key : e v = ((f (e v)).1, InfiniteBook.trunc N (f (e v)).2) := by
    rw [← hec]; exact congrArg e hv.symm
  refine ⟨e v, ?_⟩
  by_cases ht : InfiniteBook.trunc N (f (e v)).2 = (f (e v)).2
  · rw [ht] at key; exact key.symm
  · have hz : InfiniteBook.trunc N (f (e v)).2 = CWStar.center := by
      cases h : (f (e v)).2 with
      | center => rfl
      | pt i r =>
        rw [h] at ht
        by_contra h'
        by_cases hi : i < N
        · exact ht (by simp [InfiniteBook.trunc, hi])
        · exact h' (by simp [InfiniteBook.trunc, hi])
    rw [hz] at key
    exact absurd (by rw [key]; exact hN _) ht

/-! ### The pages -/

/-- The coordinates of the pages. -/
@[expose] def page (m : ℕ) (p : E) : Book :=
  ((projIcc 0 1 zero_le_one p.1.1, projIcc 0 1 zero_le_one p.1.2),
    CWStar.spoke m (projIcc 0 1 zero_le_one p.2))

/-- The unit cube. -/
@[expose] def cube : Set E := (Icc 0 1 ×ˢ Icc 0 1) ×ˢ Icc 0 1

theorem continuous_page (m : ℕ) : Continuous (page m) := by
  have h : Continuous (projIcc (0 : ℝ) 1 zero_le_one) := continuous_projIcc
  exact ((h.comp (continuous_fst.comp continuous_fst)).prodMk
    (h.comp (continuous_snd.comp continuous_fst))).prodMk
      ((CWStar.continuous_spoke m).comp (h.comp continuous_snd))

theorem isCompact_cube : IsCompact cube :=
  (isCompact_Icc.prod isCompact_Icc).prod isCompact_Icc

theorem spoke_eq {m k : ℕ} {s t : I} (h : CWStar.spoke m s = CWStar.spoke k t) :
    s = t ∧ (m = k ∨ s = 0) := by
  by_cases hmk : m = k
  · subst hmk
    exact ⟨CWStar.spoke_injective m h, Or.inl rfl⟩
  · have h1 := congrArg (CWStar.retract m) h
    have h2 := congrArg (CWStar.retract k) h
    rw [CWStar.retract_spoke_self, CWStar.retract_spoke_ne (Ne.symm hmk)] at h1
    rw [CWStar.retract_spoke_self, CWStar.retract_spoke_ne hmk] at h2
    exact ⟨h1.trans h2, Or.inr h1⟩

theorem page_eq {m k : ℕ} {p q : E} (hp : p ∈ cube) (hq : q ∈ cube) (h : page m p = page k q) :
    p = q ∧ (m = k ∨ p.2 = 0) := by
  have key {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
      (h : projIcc 0 1 zero_le_one a = projIcc 0 1 zero_le_one b) : a = b := by
    rw [projIcc_of_mem _ ha, projIcc_of_mem _ hb] at h
    exact congrArg Subtype.val h
  have h1 := congrArg Prod.fst h
  obtain ⟨h2, h3⟩ := spoke_eq (congrArg Prod.snd h)
  refine ⟨Prod.ext (Prod.ext (key hp.1.1 hq.1.1 (congrArg Prod.fst h1))
    (key hp.1.2 hq.1.2 (congrArg Prod.snd h1))) (key hp.2 hq.2 h2), h3.imp_right fun h ↦ ?_⟩
  exact key hp.2 ⟨le_rfl, zero_le_one⟩ (h.trans (projIcc_left _).symm)

theorem mem_page_pt (t : I × I) (i : ℕ) (r : Ioc (0 : ℝ) 1) :
    ((t, CWStar.pt i r) : Book) ∈ page i '' cube := by
  refine ⟨((t.1, t.2), r), ⟨⟨t.1.property, t.2.property⟩, r.property.1.le, r.property.2⟩, ?_⟩
  refine Prod.ext (Prod.ext (projIcc_val zero_le_one _) (projIcc_val zero_le_one _)) ?_
  change CWStar.spoke i (projIcc 0 1 zero_le_one (r : ℝ)) = _
  rw [projIcc_of_mem _ ⟨r.property.1.le, r.property.2⟩, CWStar.spoke_of_pos _ r.property.1]

theorem mem_page_center (t : I × I) (i : ℕ) :
    ((t, CWStar.center) : Book) ∈ page i '' cube := by
  refine ⟨((t.1, t.2), 0), ⟨⟨t.1.property, t.2.property⟩, le_rfl, zero_le_one⟩, ?_⟩
  refine Prod.ext (Prod.ext (projIcc_val zero_le_one _) (projIcc_val zero_le_one _)) ?_
  change CWStar.spoke i (projIcc 0 1 zero_le_one 0) = _
  rw [projIcc_left]
  exact CWStar.spoke_zero i

theorem exists_page (z : Book) : ∃ m, z ∈ page m '' cube := by
  obtain ⟨t, _ | ⟨i, r⟩⟩ := z
  · exact ⟨0, mem_page_center t 0⟩
  · exact ⟨i, mem_page_pt t i r⟩

/-! ### Small sets -/

/-- Closed sets that countably many lines cover. -/
@[expose] def Small (F : Set Book) : Prop :=
  IsClosed F ∧ ∃ C : Set (ℕ × E × E), C.Countable ∧
    ∀ z ∈ F, ∃ c ∈ C, ∃ p ∈ cube, p ∈ line[ℝ, c.2.1, c.2.2] ∧ page c.1 p = z

theorem small_of_countable {F : Set Book} (h : IsClosed F) (hc : F.Countable) : Small F := by
  choose m p hp hpz using exists_page
  refine ⟨h, (fun z ↦ (m z, p z, p z)) '' F, hc.image _, fun z hz ↦ ?_⟩
  exact ⟨_, mem_image_of_mem _ hz, p z, hp z, left_mem_affineSpan_pair ℝ _ _, hpz z⟩

/-- Each sequence in the book has a subsequence in a countable closed set of limit points or values
of the sequence. -/
theorem exists_subsequence (y : ℕ → Book) : ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ B : Set Book,
    IsClosed B ∧ B.Countable ∧ (∀ n, y (ψ n) ∈ B) ∧ B ⊆ closure (range y) := by
  by_cases h : ∃ m, ∃ᶠ n in atTop, y n ∈ page m '' cube
  · obtain ⟨m, hm⟩ := h
    obtain ⟨ψ, hψ, h1⟩ := extraction_of_frequently_atTop hm
    choose p hp hpy using h1
    obtain ⟨a, -, χ, hχ, h2⟩ := isCompact_cube.tendsto_subseq hp
    have h3 : Tendsto (fun n ↦ y (ψ (χ n))) atTop (𝓝 (page m a)) := by
      refine (((continuous_page m).tendsto a).comp h2).congr fun n ↦ ?_
      exact hpy (χ n)
    refine ⟨ψ ∘ χ, hψ.comp hχ, insert (page m a) (range fun n ↦ y (ψ (χ n))),
      h3.isCompact_insert_range.isClosed, (countable_range _).insert _,
      fun n ↦ mem_insert_of_mem _ (mem_range_self n), insert_subset ?_ ?_⟩
    · exact mem_closure_of_tendsto h3 (.of_forall fun n ↦ mem_range_self _)
    · rintro _ ⟨n, rfl⟩
      exact subset_closure (mem_range_self _)
  · push Not at h
    have h1 (m : ℕ) : {n | y n ∈ page m '' cube}.Finite := by
      have := h m
      rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at this
      simpa using this
    have h2 : LocallyFinite fun n ↦ ({y n} : Set Book) := by
      rintro ⟨t, _ | ⟨i, r⟩⟩
      · have h3 (i : ℕ) : ∃ δ > 0, ∀ n, y n ∈ page i '' cube → ∀ r,
            (y n).2 = CWStar.pt i r → δ < (r : ℝ) := by
          have h4 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ n ∈ {n | y n ∈ page i '' cube}, ∀ r,
              (y n).2 = CWStar.pt i r → δ < (r : ℝ) := by
            refine (eventually_all_finite (h1 i)).mpr fun n _ ↦ ?_
            cases h5 : (y n).2 with
            | center => exact .of_forall fun δ r h ↦ by cases h
            | pt j r =>
              filter_upwards [Ioo_mem_nhdsGT r.property.1] with δ hδ r' h
              cases h
              exact hδ.2
          obtain ⟨δ, h5, h6⟩ := (h4.and self_mem_nhdsWithin).exists
          exact ⟨δ, h6, h5⟩
        choose δ hδ hδ' using h3
        refine ⟨univ ×ˢ CWStar.starNbhd δ, prod_mem_nhds univ_mem
          ((CWStar.isOpen_starNbhd hδ).mem_nhds (by simp [CWStar.starNbhd])),
          (h1 0).subset ?_⟩
        rintro n ⟨_, rfl, -, hn⟩
        have h7 : y n = ((y n).1, (y n).2) := rfl
        cases h5 : (y n).2 with
        | center =>
          rw [h5] at h7
          change y n ∈ page 0 '' cube
          rw [h7]
          exact mem_page_center _ 0
        | pt j r =>
          rw [h5] at h7 hn
          have h8 := hδ' j n (h7 ▸ mem_page_pt _ j r) r h5
          have h9 : (r : ℝ) < δ j := hn
          exact absurd h8 h9.not_gt
      · refine ⟨univ ×ˢ {x | ∃ r, x = CWStar.pt i r}, prod_mem_nhds univ_mem
          ((CWStar.isOpen_openSpoke i).mem_nhds ⟨r, rfl⟩), (h1 i).subset ?_⟩
        rintro n ⟨_, rfl, -, r', hn⟩
        have h7 : y n = ((y n).1, (y n).2) := rfl
        rw [hn] at h7
        change y n ∈ page i '' cube
        rw [h7]
        exact mem_page_pt _ i r'
    refine ⟨id, strictMono_id, range y, ?_, countable_range y, fun n ↦ mem_range_self n,
      subset_closure⟩
    rw [← iUnion_singleton_eq_range]
    exact h2.isClosed_iUnion fun n ↦ isClosed_singleton

/-- Maps from first countable spaces are continuous if the preimages of small sets are closed. -/
theorem continuous_of_small {A : Type*} [TopologicalSpace A] [FirstCountableTopology A]
    {g : A → Book} (h : ∀ F, Small F → IsClosed (g ⁻¹' F)) : Continuous g := by
  refine SeqContinuous.continuous fun x a hx ↦ ?_
  by_contra hcon
  obtain ⟨W, hW, h1⟩ := not_tendsto_iff_exists_frequently_notMem.mp hcon
  obtain ⟨φ, hφ, h2⟩ := extraction_of_frequently_atTop h1
  obtain ⟨ψ, hψ, B, hB, hBc, h3, h4⟩ := exists_subsequence (g ∘ x ∘ φ)
  have h5 : g a ∈ B := by
    refine (h B (small_of_countable hB hBc)).mem_of_tendsto
      (hx.comp (hφ.comp hψ).tendsto_atTop) (.of_forall h3)
  obtain ⟨_, h6, n, rfl⟩ := mem_closure_iff_nhds.mp (h4 h5) W hW
  exact h2 n h6

/-! ### The coarse book -/

/-- The points of the coarse book. -/
@[expose] def Coarse : Type := Book

theorem small_empty : Small ∅ := small_of_countable isClosed_empty countable_empty

theorem Small.subset {F G : Set Book} (hF : Small F) (hG : IsClosed G) (h : G ⊆ F) : Small G := by
  obtain ⟨-, C, hC, h1⟩ := hF
  exact ⟨hG, C, hC, fun z hz ↦ h1 z (h hz)⟩

theorem Small.union {F G : Set Book} (hF : Small F) (hG : Small G) : Small (F ∪ G) := by
  obtain ⟨hF, C, hC, h1⟩ := hF
  obtain ⟨hG, K, hK, h2⟩ := hG
  refine ⟨hF.union hG, C ∪ K, hC.union hK, ?_⟩
  rintro z (hz | hz)
  · obtain ⟨c, hc, h⟩ := h1 z hz
    exact ⟨c, Or.inl hc, h⟩
  · obtain ⟨c, hc, h⟩ := h2 z hz
    exact ⟨c, Or.inr hc, h⟩

instance : TopologicalSpace Coarse :=
  TopologicalSpace.ofClosed {F : Set Book | F = univ ∨ Small F} (Or.inr small_empty)
    (fun A hA ↦ by
      by_cases h : ∃ F ∈ A, Small F
      · obtain ⟨F, hF, hs⟩ := h
        refine Or.inr (hs.subset (isClosed_sInter fun G hG ↦ ?_) (sInter_subset_of_mem hF))
        rcases hA hG with rfl | h
        · exact isClosed_univ
        · exact h.1
      · push Not at h
        exact Or.inl (sInter_eq_univ.mpr fun F hF ↦ (hA hF).resolve_right (h F hF)))
    (fun F hF G hG ↦ by
      rcases hF with rfl | hF
      · exact Or.inl (univ_union _)
      · rcases hG with rfl | hG
        · exact Or.inl (union_univ _)
        · exact Or.inr (hF.union hG))

/-- The identity map onto the coarse book. -/
@[expose] def toCoarse (z : Book) : Coarse := z

theorem isClosed_iff {F : Set Coarse} :
    IsClosed F ↔ toCoarse ⁻¹' F = univ ∨ Small (toCoarse ⁻¹' F) := by
  rw [← isOpen_compl_iff]
  change Fᶜᶜ ∈ {F : Set Book | F = univ ∨ Small F} ↔ _
  rw [compl_compl]
  rfl

theorem continuous_toCoarse : Continuous toCoarse := by
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  rcases isClosed_iff.mp hF with h | h
  · rw [h]
    exact isClosed_univ
  · exact h.1

theorem fixedPointProperty : FixedPointProperty Coarse := by
  refine ⟨fun f hf ↦ exists_fixed (f := f) fun {n g} hg ↦ ?_⟩
  refine continuous_of_small fun F hF ↦ ?_
  have h1 : IsClosed (X := Coarse) F := isClosed_iff.mpr (Or.inr hF)
  exact h1.preimage (hf.comp (continuous_toCoarse.comp hg))

end TopologyByExample.OpenProblems.Resolved.ThickBook
