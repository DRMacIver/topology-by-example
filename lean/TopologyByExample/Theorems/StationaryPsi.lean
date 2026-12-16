/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Metacompactness

/-!
# A Ψ-like space over `ω₁` from disjoint stationary sets

Let `ω₁` carry the discrete structure and consider its ultrafilters. A *ladder* at a countable
ordinal `δ` is a set of ordinals below `δ` with only finitely many members below each `β < δ`.
The space consists of the principal ultrafilters together with the ultrafilters containing a
ladder, with the topology of the Stone–Čech compactification of the discrete space `ω₁`; it is
completely regular as a subspace of a compact Hausdorff space.

The principal ultrafilters form a dense set of isolated points. Every infinite set of countable
ordinals has a monotone subsequence that is either eventually constant or ranges over a ladder, and
any ultrafilter finer than the tails of that subsequence lies in the space. A continuous real
function unbounded on the space would therefore be unbounded near one of its points, so the space
is pseudocompact.

By Ulam's argument, `ω₁` contains infinitely many disjoint stationary sets `T₀, T₁, …`. Colour a
countable ordinal `k + 1` when it lies in `T k`, and `0` otherwise. The open sets `U n`, made of the
principal ultrafilters and the ultrafilters containing a ladder at an ordinal of colour at most `n`,
cover the space. A point-finite open refinement gives every ordinal `a` a bound `b a` on the
indices of the members containing the principal ultrafilter at `a`; some fibre `b ⁻¹' {k}` is
uncountable, its limit points form a closed unbounded set, and a ladder inside the fibre
converging to a point of `T k` gives an ultrafilter outside `U k` whose neighbourhoods all contain
principal ultrafilters of the fibre, a contradiction.

Clubs and stationary sets are the library's
`TopologyByExample.FirstCountableCorsonNonEberlein.IsClub` and `IsStationary`.
The declarations are in the namespace `TopologyByExample.StationaryPsi`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.FirstCountableCorsonNonEberlein (IsClub IsStationary)

namespace TopologyByExample.StationaryPsi

/-! ### Closed unbounded and stationary sets of countable ordinals -/


/-- A countable intersection of closed unbounded sets is closed and unbounded. -/
theorem isClubIInter {C : ℕ → Set OmegaOne}
    (hC : ∀ n, FirstCountableCorsonNonEberlein.IsClub (C n)) :
    FirstCountableCorsonNonEberlein.IsClub (⋂ n, C n) := by
  refine ⟨isClosed_iInter fun n ↦ (hC n).1, not_bddAbove_iff.2 fun α₀ ↦ ?_⟩
  have hnext : ∀ (n : ℕ) (x : OmegaOne), ∃ y ∈ C n, x < y := fun n x ↦
    not_bddAbove_iff.1 (hC n).2 x
  choose nx hnxC hnx using hnext
  let seq : ℕ → OmegaOne := fun j ↦ Nat.rec α₀ (fun j prev ↦ nx (Nat.unpair j).1 prev) j
  have hgt : ∀ j, seq j < seq (j + 1) := fun j ↦ hnx _ (seq j)
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  have hlim : Tendsto seq atTop (𝓝 (⨆ j, seq j)) := tendsto_atTop_ciSup hmono.monotone hbdd
  refine ⟨⨆ j, seq j, mem_iInter.2 fun n ↦ ?_, (hgt 0).trans_le (le_ciSup hbdd 1)⟩
  have hsub : Tendsto (fun i ↦ Nat.pair n i + 1) atTop atTop :=
    tendsto_atTop_mono (fun i ↦ (Nat.right_le_pair n i).trans (Nat.le_succ _)) tendsto_id
  refine (hC n).1.mem_of_tendsto (hlim.comp hsub) (Eventually.of_forall fun i ↦ ?_)
  change nx (Nat.unpair (Nat.pair n i)).1 (seq (Nat.pair n i)) ∈ C n
  rw [Nat.unpair_pair]
  exact hnxC _ _

/-- Ulam's theorem: there are infinitely many pairwise disjoint stationary sets of countable
ordinals. -/
theorem existsDisjointStationary :
    ∃ T : ℕ → Set OmegaOne,
      (∀ k, FirstCountableCorsonNonEberlein.IsStationary (T k)) ∧ Pairwise (Disjoint on T) := by
  have hinj : ∀ ξ : OmegaOne, ∃ f : Iio ξ → ℕ, Function.Injective f := fun ξ ↦ by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact Countable.exists_injective_nat (Iio ξ)
  choose f hf using hinj
  let U : OmegaOne → ℕ → Set OmegaOne := fun α n ↦ {ξ | ∃ h : α < ξ, f ξ ⟨α, h⟩ = n}
  have hstat : ∀ α, ∃ n, FirstCountableCorsonNonEberlein.IsStationary (U α n) := by
    intro α
    by_contra hnone
    have hex : ∀ n, ∃ C, FirstCountableCorsonNonEberlein.IsClub C ∧
        ¬(C ∩ U α n).Nonempty := fun n ↦ by
      by_contra hcon
      exact hnone ⟨n, fun C hC ↦ by
        by_contra h
        exact hcon ⟨C, hC, h⟩⟩
    choose C hC hCU using hex
    obtain ⟨ξ, hξ, hαξ⟩ := not_bddAbove_iff.1 (isClubIInter hC).2 α
    exact hCU (f ξ ⟨α, hαξ⟩) ⟨ξ, mem_iInter.1 hξ _, hαξ, rfl⟩
  choose g hg using hstat
  obtain ⟨n, hn⟩ : ∃ n, (g ⁻¹' {n}).Infinite := by
    by_contra hcon
    have hfin : ∀ n, (g ⁻¹' {n}).Finite := fun n ↦ by
      by_contra h
      exact hcon ⟨n, h⟩
    have huniv : (univ : Set OmegaOne) = ⋃ n, g ⁻¹' {n} := by
      ext x
      simp
    have : (univ : Set OmegaOne).Countable := huniv ▸ countable_iUnion fun n ↦ (hfin n).countable
    exact not_countable (α := OmegaOne) (countable_univ_iff.1 this)
  let e := hn.natEmbedding
  refine ⟨fun k ↦ U (e k) n, fun k ↦ ?_, fun i j hij ↦ ?_⟩
  · have hk : g (e k) = n := (e k).property
    have := hg (e k)
    rwa [hk] at this
  · refine Set.disjoint_left.2 ?_
    rintro ξ ⟨h1, hf1⟩ ⟨h2, hf2⟩
    have hsub : (⟨e i, h1⟩ : Iio ξ) = ⟨e j, h2⟩ := hf ξ (hf1.trans hf2.symm)
    exact hij (e.injective (Subtype.ext (congrArg Subtype.val hsub :)))

/-- A fixed sequence of pairwise disjoint stationary sets. -/
noncomputable def statT : ℕ → Set OmegaOne :=
  Classical.choose existsDisjointStationary

theorem statTStationary (k : ℕ) : FirstCountableCorsonNonEberlein.IsStationary (statT k) :=
  (Classical.choose_spec existsDisjointStationary).1 k

theorem statTDisjoint : Pairwise (Disjoint on statT) :=
  (Classical.choose_spec existsDisjointStationary).2

/-- The colour of a countable ordinal: `k + 1` on `statT k`, and `0` off all of them. -/
noncomputable def colour (δ : OmegaOne) : ℕ := by
  classical exact if h : ∃ k, δ ∈ statT k then h.choose + 1 else 0

theorem colourEq {δ : OmegaOne} {k : ℕ} (h : δ ∈ statT k) : colour δ = k + 1 := by
  have hk : ∀ h' : ∃ k, δ ∈ statT k, h'.choose = k := fun h' ↦ by
    by_contra hne
    exact Set.disjoint_left.1 (statTDisjoint hne) h'.choose_spec h
  unfold colour
  split_ifs with h0
  · rw [hk h0]
  · exact absurd ⟨k, h⟩ h0

/-! ### Ladders -/

/-- A ladder at `δ`: a set of ordinals below `δ` with finitely many members below each `β < δ`. -/
def IsLadder (δ : OmegaOne) (L : Set OmegaOne) : Prop :=
  L ⊆ Iio δ ∧ ∀ β < δ, (L ∩ Iic β).Finite

/-- Ladders at different ordinals meet in a finite set. -/
theorem finiteInterOfLadder {δ δ' : OmegaOne} {L L' : Set OmegaOne} (h : IsLadder δ L)
    (h' : IsLadder δ' L') (hne : δ ≠ δ') : (L ∩ L').Finite := by
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (h'.2 δ hlt).subset fun x hx ↦ ⟨hx.2, mem_Iic.2 (le_of_lt (h.1 hx.1))⟩
  · exact (h.2 δ' hlt).subset fun x hx ↦ ⟨hx.1, mem_Iic.2 (le_of_lt (h'.1 hx.2))⟩

/-- The range of a monotone sequence below `δ` that is cofinal in `δ` is a ladder at `δ`. -/
theorem isLadderOfCofinal {u : ℕ → OmegaOne} {δ : OmegaOne} (hu : Monotone u)
    (hlt : ∀ n, u n < δ) (hcof : ∀ β < δ, ∃ n, β < u n) : IsLadder δ (range u) := by
  refine ⟨?_, fun β hβ ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact hlt n
  · obtain ⟨N, hN⟩ := hcof β hβ
    refine ((finite_Iio N).image u).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    refine ⟨i, ?_, rfl⟩
    by_contra h
    exact absurd (hN.trans_le (hu (not_lt.1 h))) (not_lt.2 hi)

/-- The range of a monotone sequence that is not eventually constant is a ladder at its
supremum. -/
theorem isLadderRange {u : ℕ → OmegaOne} (hu : Monotone u) (hne : ∀ n, ∃ m, u n < u m) :
    IsLadder (⨆ n, u n) (range u) := by
  have hb : BddAbove (range u) := OmegaOne.bddAbove_of_countable (countable_range u)
  refine isLadderOfCofinal hu (fun n ↦ ?_) fun β hβ ↦ (lt_ciSup_iff hb).1 hβ
  obtain ⟨m, hm⟩ := hne n
  exact hm.trans_le (le_ciSup hb m)

/-- An uncountable set of countable ordinals contains a strictly increasing ladder at a point of
any given stationary set. -/
theorem existsLadderIn {A : Set OmegaOne} (hA : ¬A.Countable) {S : Set OmegaOne}
    (hS : FirstCountableCorsonNonEberlein.IsStationary S) :
    ∃ δ ∈ S, ∃ s : ℕ → OmegaOne, StrictMono s ∧ (∀ n, s n ∈ A) ∧ IsLadder δ (range s) := by
  let C : Set OmegaOne := {δ | ⊥ < δ ∧ ∀ β < δ, ∃ a ∈ A, β < a ∧ a < δ}
  have hunb : ∀ β, ∃ a ∈ A, β < a := by
    intro β
    by_contra h
    push Not at h
    exact hA ((OmegaOne.countable_Iic β).mono fun a ha ↦ h a ha)
  have hC : FirstCountableCorsonNonEberlein.IsClub C := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro δ hδ
      by_cases h0 : ⊥ < δ
      · have : ∃ β < δ, ∀ a ∈ A, β < a → δ ≤ a := by
          by_contra hcon
          push Not at hcon
          exact hδ ⟨h0, hcon⟩
        obtain ⟨β, hβ, hβA⟩ := this
        refine Filter.mem_of_superset
          ((isOpen_Ioi.inter (OmegaOne.isOpen_Iic δ)).mem_nhds ⟨hβ, mem_Iic.2 le_rfl⟩) ?_
        rintro x ⟨hx1, hx2⟩ ⟨-, hxC⟩
        obtain ⟨a, haA, hba, hax⟩ := hxC β hx1
        exact absurd (hax.trans_le hx2) (not_lt.2 (hβA a haA hba))
      · refine Filter.mem_of_superset ((OmegaOne.isOpen_Iic δ).mem_nhds (mem_Iic.2 le_rfl)) ?_
        rintro x hx ⟨hx0, -⟩
        exact h0 (hx0.trans_le hx)
    · rw [not_bddAbove_iff]
      intro α₀
      choose nx hnxA hnx using hunb
      let seq : ℕ → OmegaOne := fun n ↦ Nat.rec (nx α₀) (fun _ prev ↦ nx prev) n
      have hgt : ∀ n, seq n < seq (n + 1) := fun n ↦ hnx (seq n)
      have hmem : ∀ n, seq n ∈ A := fun n ↦ by
        cases n with
        | zero => exact hnxA _
        | succ n => exact hnxA _
      have hmono : StrictMono seq := strictMono_nat_of_lt_succ hgt
      have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
      have h0 : α₀ < ⨆ n, seq n := (hnx α₀).trans_le (le_ciSup hbdd 0)
      refine ⟨⨆ n, seq n, ⟨bot_le.trans_lt h0, fun β hβ ↦ ?_⟩, h0⟩
      obtain ⟨N, hN⟩ := (lt_ciSup_iff hbdd).1 hβ
      exact ⟨seq N, hmem N, hN, (hgt N).trans_le (le_ciSup hbdd (N + 1))⟩
  obtain ⟨δ, ⟨hδ0, hδA⟩, hδS⟩ := hS C hC
  have hstep : ∀ β, ∃ a, β < δ → a ∈ A ∧ β < a ∧ a < δ := fun β ↦ by
    by_cases h : β < δ
    · obtain ⟨a, h1, h2, h3⟩ := hδA β h
      exact ⟨a, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨β, fun h' ↦ absurd h' h⟩
  choose t ht using hstep
  have hne : (Iio δ).Nonempty := ⟨⊥, hδ0⟩
  let s : ℕ → OmegaOne := fun n ↦
    Nat.rec (t (OmegaOne.enumIio δ 0)) (fun n prev ↦ t (max prev (OmegaOne.enumIio δ (n + 1)))) n
  have hs : ∀ n, s n < δ ∧ s n ∈ A ∧ OmegaOne.enumIio δ n < s n := by
    intro n
    induction n with
    | zero =>
      have := ht _ (OmegaOne.enumIio_lt hne 0)
      exact ⟨this.2.2, this.1, this.2.1⟩
    | succ n ih =>
      have := ht _ (max_lt ih.1 (OmegaOne.enumIio_lt hne (n + 1)))
      exact ⟨this.2.2, this.1, (le_max_right _ _).trans_lt this.2.1⟩
  have hsgt : ∀ n, s n < s (n + 1) := fun n ↦
    (le_max_left _ _).trans_lt (ht _ (max_lt (hs n).1 (OmegaOne.enumIio_lt hne (n + 1)))).2.1
  have hsm : StrictMono s := strictMono_nat_of_lt_succ hsgt
  refine ⟨δ, hδS, s, hsm, fun n ↦ (hs n).2.1, isLadderOfCofinal hsm.monotone (fun n ↦ (hs n).1)
    fun β hβ ↦ ?_⟩
  obtain ⟨j, hj⟩ := OmegaOne.exists_enumIio_eq hβ
  exact ⟨j, hj ▸ (hs j).2.2⟩

/-! ### The space -/

/-- The ultrafilters on `ω₁` making up the space: the principal ones and those containing a
ladder. -/
def carrier : Set (Ultrafilter OmegaOne) :=
  {p | (∃ a, p = pure a) ∨ ∃ δ L, L ∈ p ∧ IsLadder δ L}

/-- The space of principal ultrafilters on `ω₁` and ultrafilters containing a ladder, as a
subspace of the Stone–Čech compactification of the discrete space `ω₁`. -/
abbrev Space : Type := {p : Ultrafilter OmegaOne // p ∈ carrier}

/-- The principal ultrafilter at a countable ordinal, as a point of the space. -/
def point (a : OmegaOne) : Space :=
  ⟨pure a, Or.inl ⟨a, rfl⟩⟩

/-- Every neighbourhood of a point of the space contains the points of a basic set `{q | B ∈ q}`
with `B` in the point. -/
theorem existsBasic {V : Set Space} (hV : IsOpen V) {p : Space} (hp : p ∈ V) :
    ∃ B ∈ p.val, ∀ q : Space, B ∈ q.val → q ∈ V := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨t, ⟨B, rfl⟩, hpt, htW⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hp hW
  exact ⟨B, hpt, fun q hq ↦ htW hq⟩

/-- An ultrafilter finer than the tails of a sequence contains, for every member `B` and every
`M`, a term of index at least `M` lying in `B`. -/
theorem existsHit {u : ℕ → OmegaOne} {B : Set OmegaOne}
    (hB : B ∈ Ultrafilter.of (Filter.map u atTop)) (M : ℕ) : ∃ i, M ≤ i ∧ u i ∈ B := by
  have hM : u '' Ici M ∈ Ultrafilter.of (Filter.map u atTop) :=
    Ultrafilter.of_le _ (image_mem_map (mem_atTop M))
  obtain ⟨_, hxB, i, hi, rfl⟩ := Filter.nonempty_of_mem (Filter.inter_mem hB hM)
  exact ⟨i, hi, hxB⟩

/-- The space is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  suffices h : ∃ K, ∀ x, |f x| ≤ K by
    obtain ⟨K, hK⟩ := h
    refine ⟨⟨K, ?_⟩, ⟨-K, ?_⟩⟩
    · rintro _ ⟨x, rfl⟩
      exact (le_abs_self _).trans (hK x)
    · rintro _ ⟨x, rfl⟩
      exact neg_le_of_abs_le (hK x)
  by_contra hcon
  push Not at hcon
  have hground : ∀ n : ℕ, ∃ a, (n : ℝ) < |f (point a)| := by
    intro n
    obtain ⟨x, hx⟩ := hcon n
    have hopen : IsOpen {y : Space | (n : ℝ) < |f y|} :=
      isOpen_lt continuous_const (continuous_abs.comp f.continuous)
    obtain ⟨B, hB, hBV⟩ := existsBasic hopen hx
    obtain ⟨b, hb⟩ := Ultrafilter.nonempty_of_mem hB
    exact ⟨b, hBV (point b) (Ultrafilter.mem_pure.2 hb)⟩
  choose a ha using hground
  obtain ⟨g, hg⟩ := (wellQuasiOrdered_le (α := OmegaOne)).exists_monotone_subseq a
  obtain ⟨u, hmono, hgi⟩ : ∃ u : ℕ → OmegaOne, Monotone u ∧ ∀ i : ℕ, (i : ℝ) < |f (point (u i))| :=
    ⟨fun i ↦ a (g i), fun m n h ↦ hg m n h,
      fun i ↦ (Nat.cast_le.2 (g.strictMono.id_le i)).trans_lt (ha (g i))⟩
  by_cases hne : ∀ n, ∃ m, u n < u m
  · let p : Ultrafilter OmegaOne := Ultrafilter.of (Filter.map u atTop)
    have hpc : p ∈ carrier := Or.inr ⟨_, range u,
      Filter.mem_of_superset (Ultrafilter.of_le _ (image_mem_map (mem_atTop 0)))
        (image_subset_range _ _), isLadderRange hmono hne⟩
    have hopen : IsOpen {y : Space | |f y| < |f ⟨p, hpc⟩| + 1} :=
      isOpen_lt (continuous_abs.comp f.continuous) continuous_const
    obtain ⟨B, hB, hBV⟩ := existsBasic hopen (show |f ⟨p, hpc⟩| < |f ⟨p, hpc⟩| + 1 by linarith)
    obtain ⟨M, hM⟩ := exists_nat_gt (|f ⟨p, hpc⟩| + 1)
    obtain ⟨i, hi, hiB⟩ := existsHit hB M
    have h1 : |f (point (u i))| < |f ⟨p, hpc⟩| + 1 := hBV (point (u i)) (Ultrafilter.mem_pure.2 hiB)
    have h2 := hgi i
    have h3 : (M : ℝ) ≤ i := Nat.cast_le.2 hi
    linarith
  · push Not at hne
    obtain ⟨n, hn⟩ := hne
    obtain ⟨M, hM⟩ := exists_nat_gt |f (point (u n))|
    have heq : u (max n M) = u n := le_antisymm (hn _) (hmono (le_max_left _ _))
    have h1 := hgi (max n M)
    rw [heq] at h1
    have h2 : (M : ℝ) ≤ (max n M : ℕ) := Nat.cast_le.2 (le_max_right _ _)
    linarith

/-- The `n`-th member of the cover: principal ultrafilters and ultrafilters containing a ladder at
an ordinal of colour at most `n`. -/
def cover (n : ℕ) : Set Space :=
  {p | (∃ a, p.val = pure a) ∨ ∃ δ L, colour δ ≤ n ∧ L ∈ p.val ∧ IsLadder δ L}

theorem isOpenCover (n : ℕ) : IsOpen (cover n) := by
  rw [isOpen_iff_forall_mem_open]
  rintro p (⟨a, ha⟩ | ⟨δ, L, hc, hL, hlad⟩)
  · refine ⟨Subtype.val ⁻¹' {u | {a} ∈ u}, fun q hq ↦ ?_,
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    · obtain ⟨x, hx, hqx⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton a) hq
      rw [mem_singleton_iff] at hx
      subst hx
      exact Or.inl ⟨_, hqx⟩
    · change {a} ∈ p.val
      rw [ha]
      exact Ultrafilter.mem_pure.2 rfl
  · exact ⟨Subtype.val ⁻¹' {u | L ∈ u}, fun q hq ↦ Or.inr ⟨δ, L, hc, hq, hlad⟩,
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, hL⟩

theorem sUnionCover : ⋃₀ range cover = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  rcases p.property with ⟨a, ha⟩ | ⟨δ, L, hL, hlad⟩
  · exact mem_sUnion.2 ⟨cover 0, ⟨0, rfl⟩, Or.inl ⟨a, ha⟩⟩
  · exact mem_sUnion.2 ⟨cover (colour δ), ⟨_, rfl⟩, Or.inr ⟨δ, L, le_rfl, hL, hlad⟩⟩

/-- The space is not countably metacompact. -/
theorem notCountablyMetacompactSpace : ¬CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ := h.pointFinite_refinement (range cover)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isOpenCover n) sUnionCover
  have hidx : ∀ v : V, ∃ n, (v : Set Space) ⊆ cover n := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hv⟩ := hVref v v.property
    exact ⟨n, hv⟩
  choose idx hidx using hidx
  have hbound : ∀ a : OmegaOne, ∃ b, ∀ v : V, point a ∈ (v : Set Space) → idx v ≤ b := by
    intro a
    obtain ⟨b, hb⟩ := ((hVfin (point a)).image idx).bddAbove
    exact ⟨b, fun v hv ↦ hb ⟨v, hv, rfl⟩⟩
  choose bound hbound using hbound
  obtain ⟨k, hk⟩ : ∃ k, ¬(bound ⁻¹' {k}).Countable := by
    by_contra hcon
    have hc : ∀ k, (bound ⁻¹' {k}).Countable := fun k ↦ by
      by_contra h
      exact hcon ⟨k, h⟩
    have huniv : (univ : Set OmegaOne) = ⋃ k, bound ⁻¹' {k} := by
      ext x
      simp
    have : (univ : Set OmegaOne).Countable := huniv ▸ countable_iUnion hc
    exact not_countable (α := OmegaOne) (countable_univ_iff.1 this)
  obtain ⟨δ, hδT, s, hs, hsA, hlad⟩ := existsLadderIn hk (statTStationary k)
  let p : Ultrafilter OmegaOne := Ultrafilter.of (Filter.map s atTop)
  have hrange : range s ∈ p :=
    Filter.mem_of_superset (Ultrafilter.of_le _ (image_mem_map (mem_atTop 0)))
      (image_subset_range _ _)
  have hpc : p ∈ carrier := Or.inr ⟨δ, range s, hrange, hlad⟩
  have hout : ∀ m, (⟨p, hpc⟩ : Space) ∈ cover m → k + 1 ≤ m := by
    rintro m (⟨a, ha⟩ | ⟨δ', L, hc, hL, hlad'⟩)
    · exfalso
      have hpa : p = pure a := ha
      have hmem : ({a} : Set OmegaOne) ∈ p := by
        rw [hpa]
        exact Ultrafilter.mem_pure.2 rfl
      obtain ⟨i, -, hi⟩ := existsHit hmem 0
      obtain ⟨j, hj, hj'⟩ := existsHit hmem (i + 1)
      have := hs.injective ((mem_singleton_iff.1 hi).trans (mem_singleton_iff.1 hj').symm)
      omega
    · by_contra hlt
      have hcol : colour δ = k + 1 := colourEq hδT
      have hne : δ ≠ δ' := fun heq ↦ by
        rw [heq] at hcol
        omega
      have hfin := finiteInterOfLadder hlad hlad' hne
      have hF : range s ∩ L ∈ p := Filter.inter_mem hrange hL
      obtain ⟨M, hM⟩ := (hfin.preimage hs.injective.injOn).bddAbove
      obtain ⟨i, hi, hiF⟩ := existsHit hF (M + 1)
      have := hM hiF
      omega
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ (⟨p, hpc⟩ : Space))
  have hk1 : k + 1 ≤ idx ⟨v, hvV⟩ := hout _ (hidx ⟨v, hvV⟩ hpv)
  obtain ⟨B, hB, hBv⟩ := existsBasic (hVo v hvV) hpv
  obtain ⟨i, -, hiB⟩ := existsHit hB 0
  have h1 := hbound (s i) ⟨v, hvV⟩ (hBv (point (s i)) (Ultrafilter.mem_pure.2 hiB))
  have h2 : bound (s i) = k := hsA i
  omega

end TopologyByExample.StationaryPsi
