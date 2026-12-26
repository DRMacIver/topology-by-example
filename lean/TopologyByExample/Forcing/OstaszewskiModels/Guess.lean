/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SubOstaszewski.Space
public import TopologyByExample.Theorems.SubOstaszewski.System
public import TopologyByExample.Forcing.OstaszewskiModels.Rows

/-!
# A guessing principle for finite sets and countably compact sub-Ostaszewski spaces

Give each countable ordinal `δ` an increasing sequence of finite sets `H δ 0 ⊆ H δ 1 ⊆ …` of
countable ordinals, and fix a function `a` on the natural numbers. The sequences are a *guess* if
for each function `F` on the finite sets of countable ordinals whose values are such sets there is
an ordinal `δ` which is the union of its sequence, such that `F (H δ n) ⊆ H δ (n + 1)` for
infinitely many `n` with `a n = l`, for every number `l`.

If there is a guess, then there is a countably compact sub-Ostaszewski space. The points are the
pairs of a countable ordinal and a natural number. The guess for `δ` gives compact open sets which
exhaust the points below the level `δ`, and the point `(δ, l)` receives the differences with index
`n` for `a n = l`. If a set `D` is not contained in a compact set, then some function `F` chooses
points of `D` outside each compact open set. For the ordinals `δ` which belong to `F` every point
of the level `δ` is in the closure of `D`, and the same follows for the later points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

universe u

namespace TopologyByExample

/-- The sequence of finite sets at `δ` has the union `δ`, and catches the function `F` infinitely
often in every class of indices given by `a`. -/
structure Escapes {W : Type u} [LT W] (H : W → ℕ → Finset W) (a : ℕ → ℕ)
    (F : Finset W → Finset W) (δ : W) : Prop where
  /-- The sets increase to `δ`. -/
  union (x : W) : (∃ n, x ∈ H δ n) ↔ x < δ
  /-- The values of the function are caught. -/
  catches (l m : ℕ) : ∃ n, m ≤ n ∧ a n = l ∧ F (H δ n) ⊆ H δ (n + 1)

/-- There are sequences of finite sets of countable ordinals which catch each function in all
classes of indices. -/
@[expose] def EscapingGuess : Prop :=
  ∃ (H : OmegaOne → ℕ → Finset OmegaOne) (a : ℕ → ℕ), (∀ δ n, H δ n ⊆ H δ (n + 1)) ∧
    ∀ F, ∃ δ, Escapes H a F δ

namespace NeighbourhoodSystem

variable {W : Type u} [LinearOrder W] [WellFoundedLT W]

section Recursion

variable (a : ℕ → ℕ) (I : W → ℕ → Finset (W ×ₗ ℕ))

open Classical in
/-- The sequence used at a level: the given one if it fits, and otherwise any fitting one. -/
private noncomputable def pick (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (γ : W) : ℕ → Finset (W ×ₗ ℕ) :=
  if Fits a N γ (I γ) then I γ else if h : ∃ J, Fits a N γ J then h.choose else fun _ ↦ ∅

omit [WellFoundedLT W] in
private theorem pick_lev (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (γ : W) (n : ℕ) :
    ∀ x ∈ pick a I N γ n, lev x < γ := by
  intro x hx
  unfold pick at hx
  split_ifs at hx with h h
  · exact h.lev_lt hx
  · exact h.choose_spec.lev_lt hx
  · exact (Finset.notMem_empty x hx).elim

open Classical in
private noncomputable def ext (γ : W) (f : ∀ β < γ, ℕ → ℕ → Set (W ×ₗ ℕ)) (x : W ×ₗ ℕ) :
    ℕ → Set (W ×ₗ ℕ) :=
  if h : lev x < γ then f (lev x) h (place x) else fun _ ↦ ∅

private noncomputable def rows : W → ℕ → ℕ → Set (W ×ₗ ℕ) :=
  wellFounded_lt.fix fun γ f l ↦
    seqRow a (ext γ f) (pick a I (ext γ f) γ) (toLex (γ, l))

/-- The recursive construction of a system. -/
private theorem exists_rows : ∃ (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (J : W → ℕ → Finset (W ×ₗ ℕ)),
    (∀ x, N x = seqRow a N (J (lev x)) x) ∧ (∀ γ, Fits a N γ (I γ) → J γ = I γ) ∧
      ∀ γ, (∃ J', Fits a N γ J') → Fits a N γ (J γ) := by
  let N (x : W ×ₗ ℕ) := rows a I (lev x) (place x)
  let N' (γ : W) := ext γ fun β _ ↦ rows a I β
  have hN (γ : W) (x : W ×ₗ ℕ) (hx : lev x < γ) : N' γ x = N x := dite_eq_left hx
  have hN' (γ : W) (x : W ×ₗ ℕ) (hx : lev x < γ) : N x = N' γ x := (hN γ x hx).symm
  refine ⟨N, fun γ ↦ pick a I (N' γ) γ, fun x ↦ ?_, fun γ h ↦ ?_, fun γ h ↦ ?_⟩
  · have h : rows a I (lev x) = fun l ↦ seqRow a (N' (lev x)) (pick a I (N' (lev x)) (lev x))
        (toLex (lev x, l)) := wellFounded_lt.fix_eq _ _
    exact (congrFun h (place x)).trans (seqRow_congr (hN _) (pick_lev a I _ _) x)
  · exact ite_eq_left (h.congr (hN' γ))
  · obtain ⟨J', h⟩ := h
    have h : ∃ J', Fits a (N' γ) γ J' := ⟨J', h.congr (hN' γ)⟩
    refine Fits.congr (hN γ) ?_
    change Fits a (N' γ) γ (pick a I (N' γ) γ)
    unfold pick
    split_ifs with h'
    exacts [h', h.choose_spec]

end Recursion

/-- The system constructed from the sequences, with the properties used below. -/
private theorem exists_stages {a : ℕ → ℕ} (I : W → ℕ → Finset (W ×ₗ ℕ))
    (ha : ∀ l m, ∃ n, m ≤ n ∧ a n = l) (hc : ∀ γ : W, (Iio γ).Countable) :
    ∃ N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ), (∀ x, IsStage N Levels x (N x)) ∧
      ∀ x, Fits a N (lev x) (I (lev x)) → N x = seqRow a N (I (lev x)) x := by
  obtain ⟨N, J, hN, hJ, hJf⟩ := exists_rows a I
  refine ⟨N, fun x ↦ ?_, fun x hx ↦ hJ _ hx ▸ hN x⟩
  obtain ⟨γ, hγ⟩ : ∃ γ, lev x = γ := ⟨_, rfl⟩
  induction γ using WellFoundedLT.induction generalizing x with
  | ind γ ih =>
    have hS (y : W ×ₗ ℕ) (hy : lev y < γ) : IsStage N Levels y (N y) := ih _ hy y rfl
    have hf := hJf γ (exists_fits ha (hc γ) hS)
    have h := isStage_seqRow (fun y hy ↦ (hS y hy).isRow) hf (fun y hy ↦ by rw [← hy]; exact hN y)
      hγ
    rw [hN x, hγ]
    exact h

end NeighbourhoodSystem

open NeighbourhoodSystem

theorem NeighbourhoodSystem.mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]

/-- **A guess gives a countably compact sub-Ostaszewski space.** -/
theorem existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess (h : EscapingGuess) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  classical
  obtain ⟨H, a, hHm, hH⟩ := h
  have hHm (δ : OmegaOne) : Monotone (H δ) := monotone_nat_of_le_succ (hHm δ)
  have ha (l m : ℕ) : ∃ n, m ≤ n ∧ a n = l := by
    obtain ⟨δ, h⟩ := hH fun _ ↦ ∅
    obtain ⟨n, hn, h, -⟩ := h.catches l m
    exact ⟨n, hn, h⟩
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne ×ₗ ℕ) := by
    refine Cardinal.eq.mp (Eq.trans ?_ (Cardinal.mk_congr toLex))
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_aleph 1)]
  let I (δ : OmegaOne) (n : ℕ) : Finset (OmegaOne ×ₗ ℕ) := (H δ n).map e.toEmbedding
  have hI {δ : OmegaOne} {n : ℕ} {x : OmegaOne ×ₗ ℕ} : x ∈ I δ n ↔ e.symm x ∈ H δ n := by
    simp [I]
  have hcI (γ : OmegaOne) : (Iio γ).Countable :=
    OmegaOne.countable_Iio γ
  obtain ⟨N, hS, hNI⟩ := exists_stages I ha hcI
  have hN : IsSystem N := fun x ↦ (hS x).isRow
  -- points of a given level outside finitely many neighbourhoods
  have hp (s : Finset (OmegaOne ×ₗ ℕ)) (β : OmegaOne) : ∃ x, lev x = β ∧ x ∉ hull N s := by
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable ((s.image lev ∪ {β}).countable_toSet)
    have hγ' {x : OmegaOne} (hx : x ∈ s.image lev ∪ {β}) : x < Order.succ γ :=
      Order.lt_succ_of_le (hγ hx)
    exact exists_notMem_hull (γ := Order.succ γ) (fun x _ ↦ hS x) (hγ' (by simp)) fun x hx ↦
      hγ' (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hx))
  choose p hpl hp using hp
  -- the guess fits at many levels
  have key (q : Finset (OmegaOne ×ₗ ℕ) → OmegaOne ×ₗ ℕ) : ∃ δ, ∀ x : OmegaOne ×ₗ ℕ, lev x = δ →
      ∀ m, ∃ n, m ≤ n ∧ (q (I δ n) ∈ hull N (I δ n) ∨ q (I δ n) ∈ N x m) := by
    let F (h : Finset OmegaOne) : Finset OmegaOne :=
      let J := h.map e.toEmbedding
      insert (e.symm (q J)) (h.image (fun β ↦ e.symm (toLex (β, 0))) ∪
        (J.image lev ∪ (J.image (fun y ↦ e.symm (toLex (lev y, place y + 1))) ∪
          J.image fun y ↦ e.symm (p J (lev y)))))
    obtain ⟨δ, hδ⟩ := hH F
    have hF {n : ℕ} (hn : F (H δ n) ⊆ H δ (n + 1)) :
        q (I δ n) ∈ I δ (n + 1) ∧ (∀ β ∈ H δ n, toLex (β, 0) ∈ I δ (n + 1)) ∧
          ∀ y ∈ I δ n, lev y ∈ H δ (n + 1) ∧ toLex (lev y, place y + 1) ∈ I δ (n + 1) ∧
            p (I δ n) (lev y) ∈ I δ (n + 1) := by
      simp only [hI]
      refine ⟨hn (Finset.mem_insert_self _ _), fun β hβ ↦ hn ?_, fun y hy ↦ ⟨hn ?_, hn ?_, hn ?_⟩⟩
      · exact Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_image_of_mem
          (fun β ↦ e.symm (toLex (β, 0))) hβ))
      all_goals
        have hy : y ∈ I δ n := hI.mpr hy
        refine Finset.mem_insert_of_mem (Finset.mem_union_right _ ?_)
      · exact Finset.mem_union_left _ (Finset.mem_image_of_mem lev hy)
      · exact Finset.mem_union_right _ (Finset.mem_union_left _ (Finset.mem_image_of_mem
          (fun y ↦ e.symm (toLex (lev y, place y + 1))) hy))
      · exact Finset.mem_union_right _ (Finset.mem_union_right _ (Finset.mem_image_of_mem
          (fun y ↦ e.symm (p (I δ n) (lev y))) hy))
    have hIm : Monotone (I δ) := fun m n hmn ↦ Finset.map_subset_map.mpr (hHm δ hmn)
    have hmem {x : OmegaOne ×ₗ ℕ} : (∃ n, x ∈ I δ n) ↔ e.symm x < δ := by
      simp only [hI, hδ.union]
    have hlev {n : ℕ} {x : OmegaOne ×ₗ ℕ} (hx : x ∈ I δ n) : lev x < δ := by
      obtain ⟨k, hk, -, h⟩ := hδ.catches 0 n
      exact (hδ.union _).mp ⟨_, ((hF h).2.2 x (hIm hk hx)).1⟩
    have hcov {x : OmegaOne ×ₗ ℕ} (hx : lev x < δ) : ∃ n, x ∈ I δ n := by
      have h (i : ℕ) : ∃ n, toLex (lev x, i) ∈ I δ n := by
        induction i with
        | zero =>
          obtain ⟨n, hn⟩ := (hδ.union _).mpr hx
          obtain ⟨k, hk, -, h⟩ := hδ.catches 0 n
          exact ⟨_, (hF h).2.1 _ (hHm δ hk hn)⟩
        | succ i ih =>
          obtain ⟨n, hn⟩ := ih
          obtain ⟨k, hk, -, h⟩ := hδ.catches 0 n
          exact ⟨_, ((hF h).2.2 _ (hIm hk hn)).2.1⟩
      exact h (place x)
    have hself {x : OmegaOne ×ₗ ℕ} {s : Finset (OmegaOne ×ₗ ℕ)} (hx : x ∈ s) : x ∈ hull N s :=
      ⟨x, hx, (hN x).mem 0⟩
    have hfit : Fits a N δ (I δ) := by
      refine ⟨fun n ↦ hIm n.le_succ, hlev, hcov, fun {β} hβ l m ↦ ?_⟩
      obtain ⟨i, hi⟩ := hcov (x := toLex (β, 0)) hβ
      obtain ⟨n, hn, hal, h⟩ := hδ.catches l (max m i)
      refine ⟨n, (le_max_left m i).trans hn, hal, p (I δ n) β, hpl _ _, hself ?_, hp _ _⟩
      exact ((hF h).2.2 _ (hIm ((le_max_right m i).trans hn) hi)).2.2
    refine ⟨δ, fun x hx m ↦ ?_⟩
    obtain ⟨n, hn, hal, h⟩ := hδ.catches (place x) m
    refine ⟨n, hn, or_iff_not_imp_left.mpr fun hq ↦ ?_⟩
    rw [hNI x (hx ▸ hfit), hx]
    exact .inr ⟨n, hn, hal, hself (hF h).1, hq⟩
  let _ := NeighbourhoodSystem.topology N hN
  have := hN.t2Space
  -- a set which is not covered by finitely many neighbourhoods accumulates at a level
  have hacc {D : Set (OmegaOne ×ₗ ℕ)} (hD : ∀ s, ¬ D ⊆ hull N s) :
      ∃ δ, ∀ x : OmegaOne ×ₗ ℕ, lev x = δ → ∀ m, (N x m ∩ D).Nonempty := by
    choose q hqD hq using fun s ↦ not_subset.mp (hD s)
    obtain ⟨δ, hδ⟩ := key q
    refine ⟨δ, fun x hx m ↦ ?_⟩
    obtain ⟨n, -, h⟩ := hδ x hx m
    exact ⟨_, h.resolve_left (hq _), hqD _⟩
  have hKc (s : Finset (OmegaOne ×ₗ ℕ)) : IsCompact (hull N s) := by
    have he : hull N s = ⋃ y ∈ s, N y 0 := by
      ext x
      simp [hull]
    rw [he]
    exact s.isCompact_biUnion fun y _ ↦ hN.isCompact y 0
  have hcX (x : OmegaOne ×ₗ ℕ) : (Iio x).Countable := by
    refine (((OmegaOne.countable_Iic (lev x)).prod (countable_univ (α := ℕ))).image toLex).mono
      fun y hy ↦ ?_
    exact ⟨ofLex y, ⟨lev_mono (mem_Iio.mp hy).le, mem_univ _⟩, rfl⟩
  have huX : Uncountable (OmegaOne ×ₗ ℕ) := e.injective.uncountable
  have hHc (s : Finset (OmegaOne ×ₗ ℕ)) : (hull N s).Countable := by
    have he : hull N s ⊆ ⋃ y ∈ s, insert y (Iio y) := fun x ⟨y, hy, hx⟩ ↦
      mem_iUnion₂.mpr ⟨y, hy, ((hN y).le hx).eq_or_lt.imp id id⟩
    exact (s.countable_toSet.biUnion fun y _ ↦ (hcX y).insert y).mono he
  refine ⟨OmegaOne ×ₗ ℕ, inferInstance, inferInstance,
    IsDenseSystem.isSubOstaszewski ⟨hN, fun Y hY ↦ ?_⟩ hcX, ?_⟩
  · obtain ⟨δ, hδ⟩ := hacc fun s hs ↦ hY ((hHc s).mono hs)
    refine ⟨toLex (Order.succ δ, 0), fun x hx n ↦ ?_⟩
    have hδx : δ < lev x := (Order.lt_succ δ).trans_le (lev_mono hx.le)
    obtain ⟨b, hbx, hb⟩ := exists_levels hδx
    obtain ⟨y, hy, hyδ⟩ := (hS x).meets hb hbx n
    obtain ⟨m, hm⟩ := hN.isOpen x n y hy
    exact (hδ y hyδ m).mono (inter_subset_inter_left _ hm)
  · rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
    intro B _ hB
    by_cases hD : ∃ x, ∀ m, (N x m ∩ (B \ {x})).Nonempty
    · obtain ⟨x, hx⟩ := hD
      refine ⟨x, mem_univ _, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
      obtain ⟨n, -, hn⟩ := (hN.hasBasis x).mem_iff.mp hU
      obtain ⟨y, hy, hyB, hyx⟩ := hx n
      exact ⟨y, ⟨hn hy, hyB⟩, hyx⟩
    by_cases hs : ∃ s, B ⊆ hull N s
    · obtain ⟨s, hs⟩ := hs
      obtain ⟨x, -, hx⟩ := hB.exists_accPt_of_subset_isCompact (hKc s) hs
      exact ⟨x, mem_univ _, hx⟩
    refine (hD ?_).elim
    push Not at hs
    obtain ⟨δ, hδ⟩ := hacc hs
    -- otherwise all points of the level belong to `B` and are isolated in it
    have hiso (x : OmegaOne ×ₗ ℕ) (hx : lev x = δ) : x ∈ B := by
      push Not at hD
      obtain ⟨m, hm⟩ := hD x
      obtain ⟨y, hy, hyB⟩ := hδ x hx m
      by_contra hxB
      exact (hm ▸ (⟨hy, hyB, fun h ↦ hxB (h ▸ hyB)⟩ : y ∈ N x m ∩ (B \ {x})) :
        y ∈ (∅ : Set (OmegaOne ×ₗ ℕ)))
    refine ⟨toLex (Order.succ δ, 0), fun m ↦ ?_⟩
    obtain ⟨b, hbx, hb⟩ := exists_levels (d := toLex (Order.succ δ, 0)) (Order.lt_succ δ)
    obtain ⟨y, hy, hyδ⟩ := (hS _).meets hb hbx m
    exact ⟨y, hy, hiso y hyδ, fun h ↦ (Order.lt_succ δ).ne (hyδ.symm.trans (h ▸ rfl))⟩

/-- A guess gives a sub-Ostaszewski space. -/
theorem existsSubOstaszewskiSpace_of_escapingGuess (h : EscapingGuess) :
    ExistsSubOstaszewskiSpace :=
  let ⟨X, _, _, h, _⟩ := existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess h
  ⟨X, _, _, h⟩

end TopologyByExample
