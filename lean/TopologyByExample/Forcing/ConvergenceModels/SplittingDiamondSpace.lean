/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Space
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamond
import TopologyByExample.Forcing.OstaszewskiModels.Rows
import TopologyByExample.Theorems.SubOstaszewski.System

/-!
# The splitting diamond gives a countably compact sub-Ostaszewski space

The points are the pairs of a countable ordinal and a natural number. Suppose that the points below
the level `δ` have received their neighbourhoods. A fixed enumeration of these points determines an
increasing sequence of compact open sets `K n` which exhausts them, and the partition of `ℕ` given
by the splitting diamond at `δ` distributes the differences `K (n + 1) \ K n` over the points of
the level `δ`.

A set `D` of points and the first neighbourhoods of all points are coded by a binary sequence of
length `ω₁`. For a club of ordinals `δ` the restriction to `δ` codes what lies below the level `δ`,
and finitely many of its entries decide that `D` meets `K (n + 1) \ K n`. If `D` is not contained in
a compact set then this happens for infinitely many `n`. So for some `δ` every point of the level
`δ` belongs to the closure of `D`.

The construction of the space from such a system of neighbourhoods is the one in
`Forcing/OstaszewskiModels/Guess.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

universe u

namespace TopologyByExample

namespace NeighbourhoodSystem

variable {W : Type u} [LinearOrder W]

/-! ### Systems given by a rule for the sequences -/

section Recursion

variable [WellFoundedLT W] (a : W → ℕ → ℕ)
  (J : (W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) → W → ℕ → Finset (W ×ₗ ℕ))

open Classical in
private noncomputable def ext (γ : W) (f : ∀ β < γ, ℕ → ℕ → Set (W ×ₗ ℕ)) (x : W ×ₗ ℕ) :
    ℕ → Set (W ×ₗ ℕ) :=
  if h : lev x < γ then f (lev x) h (place x) else fun _ ↦ ∅

private noncomputable def rows : W → ℕ → ℕ → Set (W ×ₗ ℕ) :=
  wellFounded_lt.fix fun γ f l ↦ seqRow (a γ) (ext γ f) (J (ext γ f) γ) (toLex (γ, l))

/-- A system in which the neighbourhoods of a level are given by a partition of the natural numbers
which depends on the level and by a sequence which depends on the earlier neighbourhoods. -/
private theorem exists_system
    (hJl : ∀ N γ n, ∀ x ∈ J N γ n, lev x < γ)
    (hJc : ∀ N N' γ, (∀ x, lev x < γ → N x = N' x) → J N γ = J N' γ)
    (hJ : ∀ N γ, (∀ x, lev x < γ → IsStage N Levels x (N x)) → Fits (a γ) N γ (J N γ)) :
    ∃ N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ), (∀ x, IsStage N Levels x (N x)) ∧
      ∀ x, N x = seqRow (a (lev x)) N (J N (lev x)) x := by
  let N (x : W ×ₗ ℕ) := rows a J (lev x) (place x)
  have hN (x : W ×ₗ ℕ) : N x = seqRow (a (lev x)) N (J N (lev x)) x := by
    let N' := ext (lev x) fun β _ ↦ rows a J β
    have h' (y : W ×ₗ ℕ) (hy : lev y < lev x) : N' y = N y := dite_eq_left hy
    have h : rows a J (lev x) = fun l ↦ seqRow (a (lev x)) N' (J N' (lev x)) (toLex (lev x, l)) :=
      wellFounded_lt.fix_eq _ _
    refine (congrFun h (place x)).trans ?_
    rw [← hJc N' N _ h']
    exact seqRow_congr h' (hJl _ _) x
  refine ⟨N, fun x ↦ ?_, hN⟩
  obtain ⟨γ, hγ⟩ : ∃ γ, lev x = γ := ⟨_, rfl⟩
  induction γ using WellFoundedLT.induction generalizing x with
  | ind γ ih =>
    have hS (y : W ×ₗ ℕ) (hy : lev y < γ) : IsStage N Levels y (N y) := ih _ hy y rfl
    have h := isStage_seqRow (fun y hy ↦ (hS y hy).isRow) (hJ N γ hS)
      (fun y hy ↦ by rw [← hy]; exact hN y) hγ
    rw [hN x, hγ]
    exact h

end Recursion

/-! ### The canonical sequence -/

variable {N N' : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)} {γ : W} {s : Finset (W ×ₗ ℕ)}

/-- The first point of the level `β` outside the open set given by `s`. -/
private noncomputable def out (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (s : Finset (W ×ₗ ℕ)) (β : W) :
    W ×ₗ ℕ :=
  toLex (β, sInf {k | toLex (β, k) ∉ hull N s})

open Classical in
/-- The sequence given by an enumeration `e` of points. -/
private noncomputable def canon (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (e : ℕ → W ×ₗ ℕ) (n : ℕ) :
    Finset (W ×ₗ ℕ) :=
  n.rec ∅ fun n s ↦ insert (e n) (s ∪ (Finset.range (n + 1)).image fun i ↦ out N s (lev (e i)))

/-- Every earlier level has a point outside the open set given by a finite set. -/
private def Escaping (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (γ : W) : Prop :=
  ∀ s : Finset (W ×ₗ ℕ), (∀ x ∈ s, lev x < γ) → ∀ β < γ, ∃ x, lev x = β ∧ x ∉ hull N s

variable {e : ℕ → W ×ₗ ℕ}

private theorem mem_canon_succ {n : ℕ} {x : W ×ₗ ℕ} : x ∈ canon N e (n + 1) ↔
    x = e n ∨ x ∈ canon N e n ∨ ∃ i < n + 1, out N (canon N e n) (lev (e i)) = x := by
  classical
  change x ∈ insert (e n) (canon N e n ∪
    (Finset.range (n + 1)).image fun i ↦ out N (canon N e n) (lev (e i))) ↔ _
  simp only [Finset.mem_insert, Finset.mem_union, Finset.mem_image, Finset.mem_range]

private theorem canon_mono : Monotone (canon N e) :=
  monotone_nat_of_le_succ fun _ _ hx ↦ mem_canon_succ.mpr (.inr (.inl hx))

private theorem lev_canon (he : ∀ i, lev (e i) < γ) (n : ℕ) : ∀ x ∈ canon N e n, lev x < γ := by
  induction n with
  | zero => exact fun x hx ↦ (Finset.notMem_empty x hx).elim
  | succ n ih =>
    intro x hx
    rcases mem_canon_succ.mp hx with rfl | hx | ⟨i, -, rfl⟩
    exacts [he n, ih x hx, he i]

omit [LinearOrder W] in
private theorem hull_congr₀ (h : ∀ x ∈ s, N x 0 = N' x 0) : hull N s = hull N' s :=
  Set.ext fun _ ↦ exists_congr fun y ↦ and_congr_right fun hy ↦ by rw [h y hy]

private theorem canon_congr (he : ∀ i, lev (e i) < γ) (h : ∀ x, lev x < γ → N x 0 = N' x 0)
    (n : ℕ) : canon N e n = canon N' e n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hh : hull N (canon N e n) = hull N' (canon N e n) :=
      hull_congr₀ fun x hx ↦ h x (lev_canon he n x hx)
    ext x
    simp only [mem_canon_succ, out, ← ih, hh]

omit [LinearOrder W] in
private theorem out_notMem {β : W} (h : ∃ x, lev x = β ∧ x ∉ hull N s) : out N s β ∉ hull N s := by
  obtain ⟨x, rfl, hx⟩ := h
  exact Nat.sInf_mem (s := {k | toLex (lev x, k) ∉ hull N s}) ⟨place x, hx⟩

/-- The canonical sequence fits every partition into infinite pieces. -/
private theorem fits_canon [WellFoundedLT W] {a : ℕ → ℕ} (ha : ∀ l m, ∃ n, m ≤ n ∧ a n = l)
    (hN : ∀ x, lev x < γ → IsStage N Levels x (N x)) (he : range e = {x | lev x < γ}) :
    Fits a N γ (canon N e) := by
  have hel (i : ℕ) : lev (e i) < γ := (he ▸ mem_range_self i : e i ∈ {x | lev x < γ})
  refine ⟨fun n ↦ canon_mono n.le_succ, fun {n x} hx ↦ lev_canon hel n x hx, fun {x} hx ↦ ?_,
    fun {β} hβ l m ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := (he ▸ hx : x ∈ range e)
    exact ⟨n + 1, mem_canon_succ.mpr (.inl rfl)⟩
  · obtain ⟨i, hi⟩ := (he ▸ hβ : toLex (β, 0) ∈ range e)
    have hi : lev (e i) = β := hi ▸ rfl
    obtain ⟨n, hn, hal⟩ := ha l (max m i)
    have hm : out N (canon N e n) β ∈ canon N e (n + 1) := mem_canon_succ.mpr
      (.inr (.inr ⟨i, Nat.lt_succ_of_le ((le_max_right m i).trans hn), by rw [hi]⟩))
    exact ⟨n, (le_max_left m i).trans hn, hal, _, rfl,
      ⟨_, hm, (hN _ (lev_canon hel _ _ hm)).mem 0⟩,
      out_notMem (exists_notMem_hull hN hβ (lev_canon hel n))⟩

/-- Finitely many facts determine the first point outside an open set. -/
private theorem out_local {β : W} (h : ∃ x, lev x = β ∧ x ∉ hull N s) :
    ∃ t : Finset ((W ×ₗ ℕ) × (W ×ₗ ℕ)), (∀ p ∈ t, p.1 ∈ s ∧ lev p.2 = β) ∧
      ∀ N' : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ), (∀ p ∈ t, p.2 ∈ N' p.1 0 ↔ p.2 ∈ N p.1 0) →
        out N' s β = out N s β := by
  classical
  have ho := out_notMem h
  unfold out at ho ⊢
  generalize hk : sInf {k | toLex (β, k) ∉ hull N s} = k at ho
  refine ⟨s ×ˢ (Finset.range (k + 1)).image fun j ↦ toLex (β, j), fun p hp ↦ ?_, fun N' hN' ↦ ?_⟩
  · obtain ⟨h₁, h₂⟩ := Finset.mem_product.mp hp
    obtain ⟨j, -, hj⟩ := Finset.mem_image.mp h₂
    exact ⟨h₁, hj ▸ rfl⟩
  have hh {j : ℕ} (hj : j ≤ k) : toLex (β, j) ∈ hull N' s ↔ toLex (β, j) ∈ hull N s :=
    exists_congr fun y ↦ and_congr_right fun hy ↦ hN' (y, toLex (β, j)) (Finset.mem_product.mpr
      ⟨hy, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩)
  have hk' : k ∈ {k | toLex (β, k) ∉ hull N' s} := fun h ↦ ho ((hh le_rfl).mp h)
  suffices he : sInf {k | toLex (β, k) ∉ hull N' s} = k by rw [he]
  refine le_antisymm (Nat.sInf_le hk') (le_csInf ⟨k, hk'⟩ fun j hj ↦ not_lt.mp fun hjk ↦ ?_)
  exact Nat.notMem_of_lt_sInf (hk ▸ hjk) fun h ↦ hj ((hh hjk.le).mpr h)

/-- Finitely many facts about the points below `γ` determine a member of the canonical sequence. -/
private theorem canon_local (he : ∀ i, lev (e i) < γ) (hN : Escaping N γ) (n : ℕ) :
    ∃ t : Finset ((W ×ₗ ℕ) × (W ×ₗ ℕ)), (∀ p ∈ t, lev p.1 < γ ∧ lev p.2 < γ) ∧
      ∀ N' : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ), (∀ p ∈ t, p.2 ∈ N' p.1 0 ↔ p.2 ∈ N p.1 0) →
        canon N' e n = canon N e n := by
  classical
  induction n with
  | zero => exact ⟨∅, by simp, fun _ _ ↦ rfl⟩
  | succ n ih =>
    obtain ⟨t, ht, h⟩ := ih
    choose u hu hu' using fun i ↦ out_local (hN _ (lev_canon he n) _ (he i))
    refine ⟨t ∪ (Finset.range (n + 1)).biUnion u, fun p hp ↦ ?_, fun N' hN' ↦ ?_⟩
    · rcases Finset.mem_union.mp hp with hp | hp
      · exact ht p hp
      · obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.mp hp
        exact ⟨lev_canon he n _ (hu i p hi).1, (hu i p hi).2 ▸ he i⟩
    · have h := h N' fun p hp ↦ hN' p (Finset.mem_union_left _ hp)
      ext x
      simp only [mem_canon_succ, h]
      refine or_congr_right (or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦ ?_))
      rw [hu' i N' fun p hp ↦ hN' p (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨i, Finset.mem_range.mpr hi, hp⟩))]

/-- The set `D` meets the difference with index `n` of the sequence. -/
private def Meets (N : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (e : ℕ → W ×ₗ ℕ) (D : Set (W ×ₗ ℕ)) (n : ℕ) :
    Prop :=
  ∃ z ∈ D, z ∈ hull N (canon N e (n + 1)) ∧ z ∉ hull N (canon N e n)

/-- Finitely many facts about the points below `γ` decide that a set meets a difference. -/
private theorem meets_local (he : ∀ i, lev (e i) < γ) (hN : Escaping N γ)
    (hle : ∀ x, lev x < γ → ∀ y ∈ N x 0, lev y < γ) {D : Set (W ×ₗ ℕ)} {n : ℕ}
    (h : Meets N e D n) :
    ∃ (t : Finset ((W ×ₗ ℕ) × (W ×ₗ ℕ))) (z : W ×ₗ ℕ), (∀ p ∈ t, lev p.1 < γ ∧ lev p.2 < γ) ∧
      lev z < γ ∧ z ∈ D ∧ ∀ (N' : W ×ₗ ℕ → ℕ → Set (W ×ₗ ℕ)) (D' : Set (W ×ₗ ℕ)),
        (∀ p ∈ t, p.2 ∈ N' p.1 0 ↔ p.2 ∈ N p.1 0) → z ∈ D' → Meets N' e D' n := by
  classical
  obtain ⟨z, hzD, ⟨w, hw, hzw⟩, hz⟩ := h
  obtain ⟨t₀, ht₀, h₀⟩ := canon_local he hN n
  obtain ⟨t₁, ht₁, h₁⟩ := canon_local he hN (n + 1)
  have hzγ : lev z < γ := hle w (lev_canon he _ w hw) z hzw
  refine ⟨t₀ ∪ (t₁ ∪ insert (w, z) ((canon N e n).image fun y ↦ (y, z))), z, fun p hp ↦ ?_, hzγ,
    hzD, fun N' D' hN' hz' ↦ ⟨z, hz', ?_, ?_⟩⟩
  · simp only [Finset.mem_union, Finset.mem_insert, Finset.mem_image] at hp
    rcases hp with hp | hp | rfl | ⟨y, hy, rfl⟩
    exacts [ht₀ p hp, ht₁ p hp, ⟨lev_canon he _ w hw, hzγ⟩, ⟨lev_canon he _ y hy, hzγ⟩]
  · rw [h₁ N' fun p hp ↦ hN' p (Finset.mem_union_right _ (Finset.mem_union_left _ hp))]
    exact ⟨w, hw, (hN' (w, z) (by simp)).mpr hzw⟩
  · rw [h₀ N' fun p hp ↦ hN' p (Finset.mem_union_left _ hp)]
    rintro ⟨y, hy, hzy⟩
    refine hz ⟨y, hy, (hN' (y, z) ?_).mp hzy⟩
    simp only [Finset.mem_union, Finset.mem_insert, Finset.mem_image]
    exact .inr (.inr (.inr ⟨y, hy, rfl⟩))

end NeighbourhoodSystem

open NeighbourhoodSystem

private theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]

/-- A system of neighbourhoods in which every set that is not covered by finitely many
neighbourhoods accumulates at all points of a level gives a countably compact sub-Ostaszewski
space. -/
private theorem existsSpace_of_stages {N : OmegaOne ×ₗ ℕ → ℕ → Set (OmegaOne ×ₗ ℕ)}
    (hS : ∀ x, IsStage N Levels x (N x))
    (hacc : ∀ {D : Set (OmegaOne ×ₗ ℕ)}, (∀ s, ¬ D ⊆ hull N s) →
      ∃ δ, ∀ x : OmegaOne ×ₗ ℕ, lev x = δ → ∀ m, (N x m ∩ D).Nonempty) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  have hN : IsSystem N := fun x ↦ (hS x).isRow
  let _ := NeighbourhoodSystem.topology N hN
  have := hN.t2Space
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
  have huX : Uncountable (OmegaOne ×ₗ ℕ) := by
    have : Uncountable OmegaOne := by
      rw [← Cardinal.aleph0_lt_mk_iff, mk_omegaOne]
      exact Cardinal.aleph0_lt_aleph_one
    exact Function.Injective.uncountable (f := fun β : OmegaOne ↦ toLex (β, 0)) fun _ _ h ↦
      congrArg lev h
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

private abbrev Pt := OmegaOne ×ₗ ℕ

private theorem exists_enum (γ : OmegaOne) (h : ⊥ < γ) :
    ∃ e : ℕ → Pt, range e = {x | lev x < γ} := by
  have hc : {x : Pt | lev x < γ}.Countable := by
    refine (((OmegaOne.countable_Iio γ).prod (countable_univ (α := ℕ))).image toLex).mono
      fun x hx ↦ ?_
    exact ⟨ofLex x, ⟨hx, mem_univ _⟩, rfl⟩
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨toLex (⊥, 0), h⟩
  exact ⟨e, he.symm⟩

private theorem exists_code : Nonempty ((Pt × Pt) ⊕ Pt ≃ OmegaOne) := by
  have h : Cardinal.mk Pt = Cardinal.aleph 1 := by
    refine (Cardinal.mk_congr (toLex (α := OmegaOne × ℕ))).symm.trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_aleph 1)]
  refine Cardinal.eq.mp ?_
  rw [Cardinal.mk_sum, Cardinal.mk_prod, h, mk_omegaOne]
  simp only [Cardinal.lift_id]
  rw [Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1),
    Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)]

/-- The points of at most the level `β`. -/
private theorem countable_lev_le (β : OmegaOne) : {x : Pt | lev x ≤ β}.Countable := by
  refine (((OmegaOne.countable_Iic β).prod (countable_univ (α := ℕ))).image toLex).mono
    fun x hx ↦ ?_
  exact ⟨ofLex x, ⟨hx, mem_univ _⟩, rfl⟩

private theorem countable_finsets (β : OmegaOne) :
    {s : Finset Pt | ∀ x ∈ s, lev x ≤ β}.Countable := by
  classical
  have := (countable_lev_le β).to_subtype
  refine (countable_range fun t : Finset {x : Pt | lev x ≤ β} ↦
    t.map (Function.Embedding.subtype _)).mono fun s hs ↦ ?_
  refine ⟨s.subtype _, ?_⟩
  exact Finset.subtype_map_of_mem hs

private def nb (c : (Pt × Pt) ⊕ Pt ≃ OmegaOne) (X : OmegaOne → Bool) (w : Pt) (_ : ℕ) : Set Pt :=
  {z | X (c (.inl (w, z))) = true}

private def ds (c : (Pt × Pt) ⊕ Pt ≃ OmegaOne) (X : OmegaOne → Bool) : Set Pt :=
  {z | X (c (.inr z)) = true}

open Classical in
private noncomputable def fill {δ : OmegaOne} (x : Iio δ → Bool) (ξ : OmegaOne) : Bool :=
  if h : ξ < δ then x ⟨ξ, h⟩ else false

private theorem isOpen_agree {δ : OmegaOne} (x : Iio δ → Bool) (t : Finset OmegaOne) :
    IsOpen {y : Iio δ → Bool | ∀ ξ ∈ t, fill y ξ = fill x ξ} := by
  have he : {y : Iio δ → Bool | ∀ ξ ∈ t, fill y ξ = fill x ξ} =
      ⋂ ξ ∈ t, {y | fill y ξ = fill x ξ} := by
    ext y
    simp
  rw [he]
  refine t.finite_toSet.isOpen_biInter fun ξ _ ↦ ?_
  have hc : Continuous fun y : Iio δ → Bool ↦ fill y ξ := by
    by_cases h : ξ < δ
    · simp only [fill, h, dite_true]
      exact continuous_apply (A := fun _ : Iio δ ↦ Bool) ⟨ξ, h⟩
    · simp only [fill, h, dite_false]
      exact continuous_const
  exact (isOpen_discrete ({fill x ξ} : Set Bool)).preimage hc

/-- **The splitting diamond gives a countably compact sub-Ostaszewski space.** -/
theorem SplittingDiamond.existsCountablyCompactSubOstaszewskiSpace (h : SplittingDiamond) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  classical
  choose! e he using exists_enum
  have hel {γ : OmegaOne} (hγ : ⊥ < γ) (i : ℕ) : lev (e γ i) < γ :=
    (he γ hγ ▸ mem_range_self i : e γ i ∈ {x | lev x < γ})
  obtain ⟨c⟩ := exists_code
  obtain ⟨g, hg⟩ := h (fun δ x ↦ {n | x ∈ interior {y : Iio δ → Bool |
    Meets (nb c (fill y)) (e δ) (ds c (fill y)) n}}) fun δ n ↦ isOpen_interior
  -- the partitions, changed where they have finite pieces
  let a (γ : OmegaOne) : ℕ → ℕ :=
    if ∀ l m, ∃ n, m ≤ n ∧ g γ n = l then g γ else fun n ↦ n.unpair.1
  have ha (γ : OmegaOne) (l m : ℕ) : ∃ n, m ≤ n ∧ a γ n = l := by
    by_cases h : ∀ l m, ∃ n, m ≤ n ∧ g γ n = l
    · simp only [a, h, implies_true, ite_true]
    · simp only [a, h, ite_false]
      exact ⟨Nat.pair l m, Nat.right_le_pair l m, by simp⟩
  let J (N : Pt → ℕ → Set Pt) (γ : OmegaOne) : ℕ → Finset Pt :=
    if ⊥ < γ then canon N (e γ) else fun _ ↦ ∅
  have hJ (N : Pt → ℕ → Set Pt) {γ : OmegaOne} (hγ : ⊥ < γ) : J N γ = canon N (e γ) :=
    ite_eq_left hγ
  have hJ₀ (N : Pt → ℕ → Set Pt) {γ : OmegaOne} (hγ : ¬ ⊥ < γ) : J N γ = fun _ ↦ ∅ :=
    ite_eq_right hγ
  obtain ⟨N, hS, hN⟩ := exists_system a J
    (fun N γ n x hx ↦ by
      by_cases hγ : ⊥ < γ
      · exact lev_canon (hel hγ) n x (hJ N hγ ▸ hx)
      · rw [hJ₀ N hγ] at hx
        exact (Finset.notMem_empty x hx).elim)
    (fun N N' γ h ↦ by
      by_cases hγ : ⊥ < γ
      · rw [hJ N hγ, hJ N' hγ]
        exact funext (canon_congr (hel hγ) fun x hx ↦ by rw [h x hx])
      · rw [hJ₀ N hγ, hJ₀ N' hγ])
    (fun N γ h ↦ by
      by_cases hγ : ⊥ < γ
      · rw [hJ N hγ]
        exact fits_canon (ha γ) h (he γ hγ)
      · have hno {β : OmegaOne} (h : β < γ) : False := hγ (bot_le.trans_lt h)
        rw [hJ₀ N hγ]
        exact ⟨fun _ ↦ subset_rfl, by simp, fun hx ↦ (hno hx).elim, fun hβ ↦ (hno hβ).elim⟩)
  refine existsSpace_of_stages hS fun {D} hD ↦ ?_
  choose q hqD hq using fun s ↦ not_subset.mp (hD s)
  -- the binary sequence which codes the system and the set
  let X (ξ : OmegaOne) : Bool :=
    decide (Sum.elim (fun p : Pt × Pt ↦ p.2 ∈ N p.1 0) (fun z ↦ z ∈ D) (c.symm ξ))
  have hXN (w z : Pt) : X (c (.inl (w, z))) = true ↔ z ∈ N w 0 := by simp [X]
  have hXD (z : Pt) : X (c (.inr z)) = true ↔ z ∈ D := by simp [X]
  obtain ⟨E, hE, hEc⟩ := OmegaOne.isClub_closed (S := fun β ↦
    (fun s ↦ lev (q s)) '' {s | ∀ x ∈ s, lev x ≤ β} ∪
      ((fun p ↦ c (.inl p)) '' ({x | lev x ≤ β} ×ˢ {x | lev x ≤ β}) ∪
        (fun z ↦ c (.inr z)) '' {x | lev x ≤ β})) fun β ↦
    ((countable_finsets β).image _).union ((((countable_lev_le β).prod
      (countable_lev_le β)).image _).union ((countable_lev_le β).image _))
  obtain ⟨δ, hδ, hδE, hδ₀⟩ := hg X (hE.inter OmegaOne.cof_ne_aleph0 (isClub_Ioi ⊥))
  replace hδ₀ : ⊥ < δ := hδ₀
  have hqδ (s : Finset Pt) (hs : ∀ x ∈ s, lev x < δ) : lev (q s) < δ :=
    hEc δ hδE (s.sup lev) ((Finset.sup_lt_iff hδ₀).mpr hs) _
      (.inl ⟨s, fun _ hx ↦ Finset.le_sup (f := lev) hx, rfl⟩)
  have hcN {w z : Pt} (hw : lev w < δ) (hz : lev z < δ) : c (.inl (w, z)) < δ :=
    hEc δ hδE (max (lev w) (lev z)) (max_lt hw hz) _
      (.inr (.inl ⟨(w, z), mk_mem_prod (le_max_left (lev w) _) (le_max_right _ (lev z)), rfl⟩))
  have hcD {z : Pt} (hz : lev z < δ) : c (.inr z) < δ :=
    hEc δ hδE (lev z) hz _ (.inr (.inr ⟨z, le_refl (lev z), rfl⟩))
  let x : Iio δ → Bool := fun ξ ↦ X ξ
  have hx {ξ : OmegaOne} (hξ : ξ < δ) : fill x ξ = X ξ := dite_eq_left hξ
  have hx' {ξ : OmegaOne} (hξ : fill x ξ = true) : ξ < δ := by
    by_contra h
    simp [fill, h] at hξ
  have hle (w : Pt) (hw : lev w < δ) (z : Pt) (hz : z ∈ N w 0) : lev z < δ :=
    (lev_mono ((hS w).isRow.le hz)).trans_lt hw
  have hesc : Escaping N δ := fun s hs β hβ ↦ exists_notMem_hull (fun x _ ↦ hS x) hβ hs
  -- the values of the function at the restricted sequence
  have hF : {n | x ∈ interior {y : Iio δ → Bool |
      Meets (nb c (fill y)) (e δ) (ds c (fill y)) n}} = {n | Meets N (e δ) D n} := by
    ext n
    constructor
    · intro hn
      obtain ⟨z, hzD, hz₁, hz₂⟩ := interior_subset hn
      have hnb (w : Pt) (hw : lev w < δ) : nb c (fill x) w 0 = N w 0 := by
        ext z
        constructor
        · intro hz
          exact (hXN w z).mp ((hx (hx' hz)).symm.trans hz)
        · intro hz
          exact (hx (hcN hw (hle w hw z hz))).trans ((hXN w z).mpr hz)
      have hcan (n : ℕ) : hull (nb c (fill x)) (canon (nb c (fill x)) (e δ) n) =
          hull N (canon N (e δ) n) := by
        rw [canon_congr (hel hδ₀) hnb]
        exact hull_congr₀ fun w hw ↦ hnb w (lev_canon (hel hδ₀) n w hw)
      rw [hcan] at hz₁ hz₂
      exact ⟨z, (hXD z).mp ((hx (hx' hzD)).symm.trans hzD), hz₁, hz₂⟩
    · intro hn
      obtain ⟨t, z, ht, hz, hzD, h⟩ := meets_local (hel hδ₀) hesc hle hn
      refine mem_interior.mpr ⟨_, fun y hy ↦ ?_, isOpen_agree x
        (insert (c (.inr z)) (t.image fun p ↦ c (.inl p))), fun _ _ ↦ rfl⟩
      refine h _ _ (fun p hp ↦ ?_) ?_
      · have := hy _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hp))
        change fill y (c (.inl p)) = true ↔ _
        rw [this, hx (hcN (ht p hp).1 (ht p hp).2)]
        exact hXN p.1 p.2
      · change fill y (c (.inr z)) = true
        rw [hy _ (Finset.mem_insert_self _ _), hx (hcD hz)]
        exact (hXD z).mpr hzD
  have hself {x : Pt} {s : Finset Pt} (hx : x ∈ s) : x ∈ hull N s := ⟨x, hx, (hS x).mem 0⟩
  have hmono {m n : ℕ} (h : m ≤ n) : hull N (canon N (e δ) m) ⊆ hull N (canon N (e δ) n) :=
    fun _ ⟨y, hy, hx⟩ ↦ ⟨y, canon_mono h hy, hx⟩
  have hinf : {n | Meets N (e δ) D n}.Infinite := by
    refine infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_
    let z := q (canon N (e δ) (m + 1))
    have hz : z ∉ hull N (canon N (e δ) (m + 1)) := hq _
    have hex : ∃ k, z ∈ hull N (canon N (e δ) k) := by
      have hzδ : z ∈ range (e δ) := by
        rw [he δ hδ₀]
        exact hqδ _ (lev_canon (hel hδ₀) _)
      obtain ⟨i, hi⟩ := hzδ
      exact ⟨i + 1, hself (mem_canon_succ.mpr (.inl hi.symm))⟩
    obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := Nat.exists_eq_succ_of_ne_zero fun h₀ ↦
      hz (hmono (Nat.zero_le _) (h₀ ▸ Nat.find_spec hex))
    have hmn : m < n := by
      by_contra hle
      exact hz (hmono (by omega : n + 1 ≤ m + 1) (hn ▸ Nat.find_spec hex))
    exact hmn.not_ge (hm ⟨z, hqD _, hn ▸ Nat.find_spec hex, Nat.find_min hex (by omega)⟩)
  have hsp : SplitsAll (g δ) {n | Meets N (e δ) D n} := hF ▸ hδ (hF.symm ▸ hinf)
  have hag : a δ = g δ := by
    refine ite_eq_left fun l m ↦ ?_
    obtain ⟨n, hn, hmn⟩ := (hsp l).exists_gt m
    exact ⟨n, hmn.le, hn.2⟩
  refine ⟨δ, fun y hy m ↦ ?_⟩
  obtain ⟨n, ⟨⟨z, hzD, hz₁, hz₂⟩, hnl⟩, hmn⟩ := (hsp (place y)).exists_gt m
  refine ⟨z, ?_, hzD⟩
  rw [hN y, hy, hJ N hδ₀, hag]
  exact .inr ⟨n, hmn.le, hnl, hz₁, hz₂⟩

/-! ### The one-point compactification -/

/-- The one-point compactification of a locally compact, countably compact Hausdorff space which is
not compact is not sequential. -/
theorem not_sequentialSpace_onePoint {X : Type u} [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [CountablyCompactSpace X] (hX : ¬ CompactSpace X) :
    ¬ SequentialSpace (OnePoint X) := by
  intro h
  have hs : IsSeqClosed (range ((↑) : X → OnePoint X)) := by
    intro x p hx hp
    choose y hy using hx
    obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.mp
      (CountablyCompactSpace.isCountablyCompact_univ (E := X)) y (by simp)
    have hc : MapClusterPt (a : OnePoint X) atTop x := by
      have := ha.tendsto_comp (OnePoint.continuous_coe.tendsto a)
      rwa [show ((↑) : X → OnePoint X) ∘ y = x from funext hy] at this
    have ha : (a : OnePoint X) = p := by
      by_contra hne
      obtain ⟨U, V, hU, hV, haU, hpV, hd⟩ := t2_separation hne
      obtain ⟨n, hnU, hnV⟩ := ((hc.frequently (hU.mem_nhds haU)).and_eventually
        (hp.eventually (hV.mem_nhds hpV))).exists
      exact disjoint_left.mp hd hnU hnV
    exact ⟨a, ha⟩
  have hc : IsCompact (range ((↑) : X → OnePoint X)) := hs.isClosed.isCompact
  refine hX ⟨OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr ?_⟩
  rwa [image_univ]

/-- A countably compact sub-Ostaszewski space gives a hereditarily separable compact Hausdorff space
which is not sequential. -/
theorem ExistsCountablyCompactSubOstaszewskiSpace.exists_compact_not_sequential
    (h : ExistsCountablyCompactSubOstaszewskiSpace) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      HereditarilySeparableSpace X ∧ ¬ SequentialSpace X := by
  obtain ⟨X, _, _, h, _⟩ := h
  have := h.t2Space
  have := h.locallyCompactSpace
  exact ⟨OnePoint X, inferInstance, inferInstance, inferInstance,
    h.hereditarilySeparableSpace_onePoint, not_sequentialSpace_onePoint h.not_compactSpace⟩

end TopologyByExample
