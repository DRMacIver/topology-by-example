/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Thinning
public import TopologyByExample.Theorems.RichTrees.Fusion
public import TopologyByExample.Theorems.TowerRecursion
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Towers of countable families of rich trees

Every rich tree contains, for each Borel set, a rich tree the branches of which lie in the set or in
its complement; for each G-delta set that contains its branches, a rich tree the branches of which
have their closure in the set; and, if thinning at good nodes is allowed, a rich tree with all its
branches in infinitely many members of each of countably many sequences of open sets that converge
at its branches. Then, for `ℵ₁` many dense families of rich trees, we construct a decreasing
sequence of countable unions of bodies of rich trees, such that each dense family covers the union
at the corresponding stage by countably many bodies.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter OnePoint Topology

namespace TopologyByExample.RichTrees

open TopologyByExample.RichTrees.Frame

variable {κ : Bool} {T R : Set Word} {r s t : Word}

theorem Big.univ : Big κ univ := by
  cases κ
  · exact infinite_univ
  · exact Eq.refl univ

theorem rich_univ : Rich κ univ :=
  ⟨fun _ _ _ ↦ trivial, fun _ _ ↦ ⟨[], trivial, trivial, Big.univ.of_tail (N := 0)
    (fun _ _ _ ↦ trivial) fun _ _ _ ↦ trivial, fun _ _ ↦ .of_forall fun _ _ ↦ trivial⟩⟩

theorem DenseBelow.mono {J : Set Point → Prop} (h : DenseBelow κ J T) (hR : R ⊆ T) :
    DenseBelow κ J R := fun U hU ↦ h U (hU.trans hR)

/-- Thinning for countably many σ-ideals at the same time. -/
theorem exists_forall_small {F : Frame} (h : Fits κ F T) (hF : F ≠ absent)
    {J : ℕ → Set Point → Prop} (hJ : ∀ n, IsSmall (J n)) (hd : ∀ n, DenseBelow κ (J n) T) :
    ∃ T' ⊆ T, Fits κ F T' ∧ ∀ n, J n (body T') := by
  obtain ⟨T', hF', hT', hn⟩ := fusion (S := fun n ↦ {R | R ⊆ T ∧ ∀ i < n, J i (body R)})
    (fun n R hR F hF hFR ↦ by
      obtain ⟨R', hR', hFR', hJR⟩ := exists_small hFR hF (hJ n) ((hd n).mono hR.1)
      refine ⟨R', ⟨hR'.trans hR.1, fun i hi ↦ ?_⟩, hR', hFR'⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact (hJ i).mono (body_mono hR') (hR.2 i hi)
      · exact hJR) ⟨subset_rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩ hF h
  refine ⟨T', hT', hF', fun n ↦ ?_⟩
  obtain ⟨R, hR, hTR⟩ := hn (n + 1)
  exact (hJ n).mono (body_mono hTR) (hR.2 n (Nat.lt_succ_self n))

theorem isSmall_disjoint (B : Set Point) : IsSmall fun S ↦ Disjoint S B :=
  ⟨fun h h' ↦ h'.mono_left h, fun h ↦ disjoint_iUnion_left.mpr h, empty_disjoint B⟩

/-- Every node of a tree with all branches in an open set has an extension with its cylinder in the
open set. -/
theorem exists_cylinder_extension {V : Set Point} (hR : Rich κ R) (hV : IsOpen V)
    (h : body R ⊆ V) (ht : t ∈ R) : ∃ s, t ++ s ∈ R ∧ ∀ y, app (t ++ s) y ∈ V := by
  obtain ⟨x, hx⟩ := (hR.res t).exists_mem_body (by rwa [mem_res, List.append_nil])
  obtain ⟨m, hm⟩ := exists_cylinder hV (h (hR.app_mem_body.mpr hx))
  refine ⟨pre x m, hx m, fun y ↦ ?_⟩
  rw [← pre_app, Nat.add_comm, pre_add, app_append]
  exact hm _

/-- Every rich tree contains a rich tree with all its branches in a given Borel set or in its
complement. -/
theorem exists_decided {B : Set Point} (hB : @MeasurableSet Point (borel Point) B) (hT : Rich κ T)
    (h0 : [] ∈ T) : ∃ T' ⊆ T, Rich κ T' ∧ [] ∈ T' ∧ (body T' ⊆ B ∨ Disjoint (body T') B) := by
  induction B, hB using MeasurableSpace.generateFrom_induction generalizing T with
  | hC V hV _ =>
    by_cases h : Disjoint (body T) V
    · exact ⟨T, subset_rfl, hT, h0, .inr h⟩
    · obtain ⟨x, hxT, hxV⟩ := not_disjoint_iff.mp h
      obtain ⟨j, hj⟩ := exists_cylinder hV hxV
      obtain ⟨R, hRT, hR, hΨ, hb⟩ := exists_graft_cylinders hT (finite_singleton (pre x j))
        (singleton_subset_iff.mpr (hxT j))
      refine ⟨R, hRT, hR, hR.nil (hΨ rfl), .inl (hb.trans (iUnion₂_subset ?_))⟩
      rintro _ rfl _ ⟨y, rfl⟩
      exact hj y
  | empty => exact ⟨T, subset_rfl, hT, h0, .inr (disjoint_bot_right)⟩
  | compl B _ ih =>
    obtain ⟨T', hT', hr, hn, h⟩ := ih hT h0
    exact ⟨T', hT', hr, hn, h.symm.imp subset_compl_iff_disjoint_right.mpr
      fun h ↦ disjoint_compl_right_iff_subset.mpr h⟩
  | iUnion B _ ih =>
    by_cases h : ∃ n, ∃ T' ⊆ T, Rich κ T' ∧ [] ∈ T' ∧ body T' ⊆ B n
    · obtain ⟨n, T', hT', hr, hn, hb⟩ := h
      exact ⟨T', hT', hr, hn, .inl (hb.trans (subset_iUnion _ _))⟩
    · obtain ⟨T', hT', hF, hd⟩ := exists_forall_small (F := leaf) (T := T) ⟨hT, h0⟩ (nofun)
        (fun n ↦ isSmall_disjoint (B n)) fun n R hRT hR hR0 ↦ by
          obtain ⟨T', hT', hr, hn, hb⟩ := ih n hR hR0
          exact ⟨T', hT', hr, hn, hb.resolve_left fun hb ↦
            h ⟨n, T', hT'.trans hRT, hr, hn, hb⟩⟩
      exact ⟨T', hT', hF.1, hF.2, .inr (disjoint_iUnion_right.mpr hd)⟩

/-- If all branches of a rich tree lie in a G-delta set, then the tree contains a rich tree the
branches of which have their closure in the set. -/
theorem exists_closure_subset {O : ℕ → Set Point} (hO : ∀ n, IsOpen (O n)) (hT : Rich κ T)
    (h0 : [] ∈ T) (hTO : body T ⊆ ⋂ n, O n) :
    ∃ T' ⊆ T, Rich κ T' ∧ [] ∈ T' ∧ closure (body T') ⊆ ⋂ n, O n := by
  obtain ⟨T', hF', hT', hn⟩ := fusion (κ := κ) (F := leaf)
    (S := fun n ↦ {R | R ⊆ T ∧ ∀ i < n, closure (body R) ⊆ O i})
    (fun n R hR F hF hFR ↦ by
      obtain ⟨R', hR', hFR', hc⟩ := exists_closure hFR hF (hO n) fun t ↦
        exists_cylinder_extension (hFR.rich hF).1 (hO n)
          ((body_mono hR.1).trans (hTO.trans (iInter_subset _ n)))
      refine ⟨R', ⟨hR'.trans hR.1, fun i hi ↦ ?_⟩, hR', hFR'⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact (closure_mono (body_mono hR')).trans (hR.2 i hi)
      · exact hc) (T := T) ⟨subset_rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩ (nofun) ⟨hT, h0⟩
  refine ⟨T', hT', hF'.1, hF'.2, subset_iInter fun n ↦ ?_⟩
  obtain ⟨R, hR, hTR⟩ := hn (n + 1)
  exact (closure_mono (body_mono hTR)).trans (hR.2 n (Nat.lt_succ_self n))

/-- If each branch of a rich tree lies in almost all members of countably many sequences of open
sets, and infinitely many indices are given for each sequence, then the tree contains a rich tree
with all its branches in infinitely many of the given members of each sequence. -/
theorem exists_infinite_subset {U : ℕ → ℕ → Set Point} (hU : ∀ n m, IsOpen (U n m))
    (hT : Rich false T) (h0 : [] ∈ T) (hTU : ∀ x ∈ body T, ∀ n, ∀ᶠ m in atTop, x ∈ U n m)
    {D : ℕ → Set ℕ} (hD : ∀ n, (D n).Infinite) :
    ∃ T' ⊆ T, Rich false T' ∧ [] ∈ T' ∧ ∀ n, {m ∈ D n | body T' ⊆ U n m}.Infinite := by
  obtain ⟨T', hF', hT', hn⟩ := fusion (κ := false) (F := leaf)
    (S := fun q ↦ {R | R ⊆ T ∧ ∀ p < q, ∃ m ∈ D p.unpair.1, p.unpair.2 < m ∧
      body R ⊆ U p.unpair.1 m})
    (fun q R hR F hF hFR ↦ by
      have h1 := exists_open hFR hF (hU q.unpair.1) fun x hx ↦ hTU x (body_mono hR.1 hx) _
      obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.and (eventually_gt_atTop q.unpair.2))
      obtain ⟨m, hm, hNm⟩ := (hD q.unpair.1).exists_gt N
      obtain ⟨⟨R', hR', hFR', hb⟩, hqm⟩ := hN m hNm.le
      refine ⟨R', ⟨hR'.trans hR.1, fun i hi ↦ ?_⟩, hR', hFR'⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · obtain ⟨m, hm, h2, h3⟩ := hR.2 i hi
        exact ⟨m, hm, h2, (body_mono hR').trans h3⟩
      · exact ⟨m, hm, hqm, hb⟩) (T := T) ⟨subset_rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
      (nofun) ⟨hT, h0⟩
  refine ⟨T', hT', hF'.1, hF'.2, fun n ↦ infinite_of_forall_exists_gt fun j ↦ ?_⟩
  obtain ⟨R, hR, hTR⟩ := hn (Nat.pair n j + 1)
  obtain ⟨m, hm, h2, h3⟩ := hR.2 _ (Nat.lt_succ_self _)
  rw [Nat.unpair_pair] at hm h2 h3
  exact ⟨m, ⟨hm, (body_mono hTR).trans h3⟩, h2⟩

/-! ### Branches through prescribed numbers -/

theorem pre_eq_take {x : Point} {n : ℕ} (h : ∀ i < n, x i = s.getD i ∞) (hn : n ≤ s.length) :
    pre x n = s.take n := by
  induction n generalizing x s with
  | zero => simp only [pre, List.take_zero]
  | succ n ih =>
    rcases s with _ | ⟨v, s⟩
    · exact (Nat.not_succ_le_zero _ hn).elim
    · rw [pre, List.take_succ_cons, ih (fun i hi ↦ by
        change x (i + 1) = _
        exact h (i + 1) (by lia))
        (Nat.le_of_succ_le_succ hn)]
      exact congrArg (· :: _) (h 0 (by lia))

/-- If for each coordinate a set of numbers is given that meets all large sets, then every rich tree
has a branch that takes infinitely often a value in the given set. -/
theorem exists_branch (hT : Rich κ T) (h0 : [] ∈ T) {P : ℕ → Set ℕ}
    (hP : ∀ n A, Big κ A → (A ∩ P n).Nonempty) :
    ∃ x ∈ body T, ∀ M, ∃ n ≥ M, ∃ a ∈ P n, x n = (a : Letter) := by
  have step (w : T) : ∃ w' : T, ∃ n, ∃ a ∈ P n, w.val.length ≤ n ∧ w'.val.length = n + 1 ∧
      w.val <+: w'.val ∧ w'.val.getD n ∞ = (a : Letter) := by
    obtain ⟨t, ht, hg⟩ := hT.good w w.property
    obtain ⟨a, haT, haP⟩ := hP (w.val ++ t).length _ hg.big
    have haT' : w.val ++ (t ++ [(a : Letter)]) ∈ T := by
      rw [← List.append_assoc]
      exact haT
    refine ⟨⟨_, haT'⟩, _, a, haP, ?_, ?_, List.prefix_append _ _, ?_⟩
    · exact Nat.le.intro (List.length_append.symm)
    · simp only [List.length_append, List.length_singleton]
      lia
    · change List.getD (w.val ++ (t ++ [(a : Letter)])) _ ∞ = _
      rw [← List.append_assoc, List.getD_eq_getElem?_getD, List.getElem?_append_right le_rfl]
      rw [tsub_self]
      rfl
  choose next n a haP hwn hn hpre hget using step
  let w : ℕ → T := Nat.rec ⟨[], h0⟩ fun _ ↦ next
  have hw (i : ℕ) : i ≤ (w i).val.length := by
    induction i with
    | zero => exact Nat.zero_le _
    | succ i ih => exact (Nat.succ_le_succ (ih.trans (hwn (w i)))).trans (hn (w i)).ge
  have hmono {i j : ℕ} (hij : i ≤ j) : (w i).val <+: (w j).val := by
    induction hij with
    | refl => exact List.prefix_refl _
    | step _ ih => exact ih.trans (hpre _)
  have hgetD {i j k : ℕ} (hij : i ≤ j) (hk : k < (w i).val.length) :
      (w j).val.getD k ∞ = (w i).val.getD k ∞ := by
    obtain ⟨u, hu⟩ := hmono hij
    rw [← hu, List.getD_eq_getElem?_getD, List.getElem?_append_left hk,
      List.getD_eq_getElem?_getD]
  let x : Point := fun k ↦ (w (k + 1)).val.getD k ∞
  have hx {k i : ℕ} (hk : k < (w i).val.length) : x k = (w i).val.getD k ∞ := by
    rcases le_total i (k + 1) with h | h
    · exact hgetD h hk
    · exact (hgetD h (hw (k + 1))).symm
  refine ⟨x, fun m ↦ ?_, fun M ↦ ⟨n (w M), (hw M).trans (hwn _), a (w M), haP _, ?_⟩⟩
  · rw [pre_eq_take (s := (w m).val) (fun i hi ↦ hx (hi.trans_le (hw m))) (hw m)]
    refine hT.pre _ ((w m).val.drop m) ?_
    rw [List.take_append_drop]
    exact (w m).property
  · rw [← hget (w M)]
    exact hx (i := M + 1) ((Nat.lt_succ_self _).trans_eq (hn (w M)).symm)

/-! ### The recursion -/

/-- Sets covered by countably many bodies of trees of a family. -/
def Covered (𝒟 : Set (Set Word)) (S : Set Point) : Prop :=
  ∃ 𝒰 ⊆ 𝒟, 𝒰.Countable ∧ S ⊆ ⋃ U ∈ 𝒰, body U

theorem isSmall_covered (𝒟 : Set (Set Word)) : IsSmall (Covered 𝒟) := by
  refine ⟨fun h ⟨𝒰, h1, h2, h3⟩ ↦ ⟨𝒰, h1, h2, h.trans h3⟩, fun h ↦ ?_,
    ∅, empty_subset _, countable_empty, empty_subset _⟩
  choose 𝒰 h1 h2 h3 using h
  refine ⟨⋃ n, 𝒰 n, iUnion_subset h1, countable_iUnion h2, iUnion_subset fun n x hx ↦ ?_⟩
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (h3 n hx)
  exact mem_iUnion₂.mpr ⟨U, mem_iUnion.mpr ⟨n, hU⟩, hxU⟩

/-- A family of trees such that every rich tree contains a rich tree of the family. -/
def IsDense (κ : Bool) (𝒟 : Set (Set Word)) : Prop :=
  ∀ T, Rich κ T → [] ∈ T → ∃ U ∈ 𝒟, U ⊆ T ∧ Rich κ U ∧ [] ∈ U

theorem IsDense.denseBelow {𝒟 : Set (Set Word)} (h : IsDense κ 𝒟) (T : Set Word) :
    DenseBelow κ (Covered 𝒟) T := fun R _ hR hR0 ↦ by
  obtain ⟨U, hU, hUR, hr, hn⟩ := h R hR hR0
  exact ⟨U, hUR, hr, hn, {U}, singleton_subset_iff.mpr hU, countable_singleton U,
    by rw [biUnion_singleton]⟩

/-- The requirements at a stage of the recursion. -/
structure Stage (κ : Bool) (𝒟 : Set (Set Word)) {ι : Type*} (prev : ι → Set (Set Word))
    (𝔽 : Set (Set Word)) : Prop where
  countable : 𝔽.Countable
  nonempty : 𝔽.Nonempty
  rich : ∀ T ∈ 𝔽, Rich κ T ∧ [] ∈ T
  up : ∀ b, ∀ T ∈ prev b, ∀ F, F ≠ absent → Fits κ F T → ∃ T' ∈ 𝔽, T' ⊆ T ∧ Fits κ F T'
  down : ∀ b, ∀ T ∈ 𝔽, ∃ R ∈ prev b, T ⊆ R
  covered : ∀ T ∈ 𝔽, Covered 𝒟 (body T)

/-- One stage of the recursion. -/
theorem exists_stage {ι : Type*} [LinearOrder ι] [Countable ι] {𝒟 : Set (Set Word)}
    (h𝒟 : IsDense κ 𝒟) {𝒟' : ι → Set (Set Word)} {prev : ι → Set (Set Word)}
    (hprev : ∀ b : ι, Stage κ (𝒟' b) (fun c : Iio b ↦ prev c.val) (prev b)) :
    ∃ 𝔽, Stage κ 𝒟 prev 𝔽 := by
  have hs := isSmall_covered 𝒟
  rcases isEmpty_or_nonempty ι with hι | hι
  · obtain ⟨T, -, hT, hc⟩ := exists_small (F := leaf) (T := univ) (κ := κ)
      ⟨rich_univ, trivial⟩ (nofun) hs (h𝒟.denseBelow _)
    exact ⟨{T}, countable_singleton T, singleton_nonempty T, by rintro _ rfl; exact hT,
      fun b ↦ isEmptyElim b, fun b ↦ isEmptyElim b, by rintro _ rfl; exact hc⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have key (b : ι) (T : Set Word) (hT : T ∈ prev b) (F : Frame) (hF : F ≠ absent)
      (hFT : Fits κ F T) : ∃ T' ⊆ T, Fits κ F T' ∧ Covered 𝒟 (body T') ∧
        ∀ c, ∃ R ∈ prev c, T' ⊆ R := by
    let m : ℕ → ι := Nat.rec b fun n c ↦ max c (e n)
    have hm (n : ℕ) : m (n + 1) = max (m n) (e n) := rfl
    obtain ⟨T₁, hF₁, hT₁, hn₁⟩ := fusion (κ := κ) (S := fun n ↦ prev (m n))
      (fun n T hT F hF hFT ↦ by
        rcases (le_max_left (m n) (e n)).eq_or_lt with h | h
        · exact ⟨T, by rw [hm, ← h]; exact hT, subset_rfl, hFT⟩
        · rw [← hm] at h
          exact (hprev (m (n + 1))).up ⟨m n, h⟩ T hT F hF hFT) (show T ∈ prev (m 0) from hT) hF hFT
    obtain ⟨T₂, hT₂, hF₂, hc⟩ := exists_small hF₁ hF hs (h𝒟.denseBelow _)
    refine ⟨T₂, hT₂.trans hT₁, hF₂, hc, fun c ↦ ?_⟩
    obtain ⟨n, rfl⟩ := he c
    obtain ⟨R, hR, hTR⟩ := hn₁ (n + 1)
    rcases (le_max_right (m n) (e n)).eq_or_lt with h | h
    · rw [← hm] at h
      exact ⟨R, h ▸ hR, hT₂.trans hTR⟩
    · rw [← hm] at h
      obtain ⟨R', hR', hRR'⟩ := (hprev (m (n + 1))).down ⟨e n, h⟩ R hR
      exact ⟨R', hR', hT₂.trans (hTR.trans hRR')⟩
  choose! g hgT hgF hgc hgd using key
  have := countable_frame
  let I (b : ι) : Set (Set Word × Frame) := {p | p.1 ∈ prev b ∧ p.2 ≠ absent ∧ Fits κ p.2 p.1}
  have hI' (b : ι) : I b ⊆ prev b ×ˢ univ := fun p hp ↦ ⟨hp.1, trivial⟩
  have hI (b : ι) : (I b).Countable :=
    ((hprev b).countable.prod (countable_univ (α := Frame))).mono (hI' b)
  have hmem {T : Set Word} (hT : T ∈ ⋃ b, (fun p : Set Word × Frame ↦ g b p.1 p.2) '' I b) :
      ∃ b, ∃ T₀ ∈ prev b, ∃ F, F ≠ absent ∧ Fits κ F T₀ ∧ T = g b T₀ F := by
    obtain ⟨b, p, hp, rfl⟩ := mem_iUnion.mp hT
    exact ⟨b, p.1, hp.1, p.2, hp.2.1, hp.2.2, rfl⟩
  refine ⟨⋃ b, (fun p : Set Word × Frame ↦ g b p.1 p.2) '' I b,
    countable_iUnion fun b ↦ (hI b).image _, ?_, fun T hT ↦ ?_, fun b T hT F hF hFT ↦ ?_,
    fun c T hT ↦ ?_, fun T hT ↦ ?_⟩
  · obtain ⟨b⟩ := hι
    obtain ⟨T, hT⟩ := (hprev b).nonempty
    exact ⟨_, mem_iUnion.mpr ⟨b, (T, leaf), ⟨hT, nofun, (hprev b).rich T hT⟩, rfl⟩⟩
  · obtain ⟨b, T₀, hT₀, F, hF, hFT, rfl⟩ := hmem hT
    exact (hgF b T₀ hT₀ F hF hFT).rich hF
  · exact ⟨_, mem_iUnion.mpr ⟨b, (T, F), ⟨hT, hF, hFT⟩, rfl⟩, hgT b T hT F hF hFT,
      hgF b T hT F hF hFT⟩
  · obtain ⟨b, T₀, hT₀, F, hF, hFT, rfl⟩ := hmem hT
    exact hgd b T₀ hT₀ F hF hFT c
  · obtain ⟨b, T₀, hT₀, F, hF, hFT, rfl⟩ := hmem hT
    exact hgc b T₀ hT₀ F hF hFT

/-- For `ℵ₁` many dense families of rich trees there are rich trees, one for each countable ordinal,
such that all branches of the later trees are covered by countably many members of each dense
family. -/
theorem exists_trees {𝒟 : OmegaOne → Set (Set Word)} (h𝒟 : ∀ a, IsDense κ (𝒟 a)) :
    ∃ T : OmegaOne → Set Word, (∀ a, Rich κ (T a) ∧ [] ∈ T a) ∧
      ∀ a, ∃ 𝒰 ⊆ 𝒟 a, 𝒰.Countable ∧ ∀ b ≥ a, body (T b) ⊆ ⋃ U ∈ 𝒰, body U := by
  obtain ⟨𝔽, h𝔽⟩ := TowerRecursion.exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → Set (Set Word)) (𝔽 : Set (Set Word)) ↦
      Stage κ (𝒟 a) prev 𝔽) fun a prev hprev ↦ by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    refine exists_stage (h𝒟 a) (𝒟' := fun b ↦ 𝒟 b.val) fun b ↦ ?_
    have h := hprev b
    exact ⟨h.countable, h.nonempty, h.rich, fun c ↦ h.up ⟨c.val.val, c.property⟩,
      fun c ↦ h.down ⟨c.val.val, c.property⟩, h.covered⟩
  choose T hT using fun a ↦ (h𝔽 a).nonempty
  refine ⟨T, fun a ↦ (h𝔽 a).rich _ (hT a), fun a ↦ ?_⟩
  have := (h𝔽 a).countable.to_subtype
  obtain ⟨𝒰, h1, h2, h3⟩ := (isSmall_covered (𝒟 a)).countable_iUnion
    fun R : 𝔽 a ↦ (h𝔽 a).covered R R.property
  refine ⟨𝒰, h1, h2, fun b hb ↦ Subset.trans ?_ h3⟩
  obtain ⟨R, hR, hTR⟩ : ∃ R ∈ 𝔽 a, T b ⊆ R := by
    rcases hb.eq_or_lt with rfl | h
    · exact ⟨_, hT _, subset_rfl⟩
    · exact (h𝔽 b).down ⟨a, h⟩ _ (hT b)
  exact (body_mono hTR).trans (subset_iUnion (fun R : 𝔽 a ↦ body R.val) ⟨R, hR⟩)

end TopologyByExample.RichTrees
