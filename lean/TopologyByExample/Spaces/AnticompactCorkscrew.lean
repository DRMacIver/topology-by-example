/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.GridProperties

/-!
# Anticompact regular non-functionally-Hausdorff corkscrew

A $P$-plank corkscrew indexed by finite subsets of $\omega_1$.

Take $I_1 = \omega_1$ and $I_2 = \omega_2$ (specifically, the initial ordinal of $(\#I_1)^+$),
and form the deleted $P$-plank
$P = ((I_1 \cup \{\infty_1\}) \times (I_2 \cup \{\infty_2\})) \setminus \{(\infty_1, \infty_2)\}$,
where neighbourhoods of $\infty_1$ have countable complement and neighbourhoods of $\infty_2$ have
complement of size at most $\#I_1$. Every continuous real-valued function on $P$ takes the same
constant value on all but countably many points of the top edge and all but $\le \#I_1$ points of
the right edge.

We glue one copy of $P$ along each edge $(F, F \cup \{\alpha\})$ of two mirrored copies of the
hypercube graph on $\mathrm{Finset}\ I_1$ joined at $\emptyset$, matching top edges at
even-cardinality vertices and right edges at odd-cardinality vertices, and adjoin two endpoints
$a^+$ and $a^-$ whose basic neighbourhoods are the tails $\{F : |F \setminus C| \ge n\}$ for
countable $C \subseteq I_1$ and $n \ge 1$.

The resulting space is in ZFC:
* $T_1$ and regular (hence Hausdorff): non-apex points have clopen local bases, and
  $\overline{U^\pm(C, n + 1)} \subseteq U^\pm(C, n)$;
* anticompact (hence sequentially discrete): any countably infinite set outside $\{a^+, a^-\}$
  involves only countably many coordinates in $I_1$, so $a^\pm$ have neighbourhoods missing it,
  while every non-apex point is a $P$-point;
* not functionally Hausdorff (hence neither completely regular nor zero-dimensional): every
  continuous real-valued function takes the same value at $a^+$ and $a^-$.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.AnticompactCorkscrew

/-- First plank index set `ω₁`. -/
abbrev I₁ : Type := OmegaOne

/-- Second plank index set of cardinality `(#I₁)⁺`. -/
def I₂ : Type := (Order.succ #I₁).ord.ToType

private theorem mk_I₁_lt_mk_I₂ : #I₁ < #I₂ := by
  change #I₁ < #(Order.succ #I₁).ord.ToType
  rw [mk_ord_toType]
  exact Order.lt_succ _

private theorem not_countable_I₁ : ¬Countable I₁ := by
  intro hc
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_univ (α := I₁))
  exact (Order.lt_succ α).not_ge (hα (mem_univ (Order.succ α)))

private instance instInfiniteI₁ : Infinite I₁ :=
  Infinite.of_not_fintype fun _ ↦ not_countable_I₁ inferInstance

/-- A subset of `I₂` is small if its cardinality is at most `#I₁`. -/
def SmallI₂ (B : Set I₂) : Prop := #B ≤ #I₁

theorem smallI₂_empty : SmallI₂ (∅ : Set I₂) := by
  simp [SmallI₂]

theorem smallI₂_singleton (β : I₂) : SmallI₂ ({β} : Set I₂) := by
  change #({β} : Set I₂) ≤ #I₁
  rw [mk_singleton]
  exact Cardinal.one_le_aleph0.trans (aleph0_le_mk I₁)

theorem smallI₂_of_countable {B : Set I₂} (hB : B.Countable) : SmallI₂ B := by
  have : Countable B := hB.to_subtype
  exact mk_le_aleph0.trans (aleph0_le_mk I₁)

theorem smallI₂_union {B₁ B₂ : Set I₂} (h₁ : SmallI₂ B₁) (h₂ : SmallI₂ B₂) :
    SmallI₂ (B₁ ∪ B₂) := by
  calc #(B₁ ∪ B₂ : Set I₂) ≤ #B₁ + #B₂ := mk_union_le B₁ B₂
    _ ≤ #I₁ + #I₁ := add_le_add h₁ h₂
    _ = #I₁ := add_eq_left (aleph0_le_mk I₁) le_rfl

private theorem smallI₂_iUnion {ι : Type} (hι : #ι ≤ #I₁) {B : ι → Set I₂}
    (hB : ∀ i, SmallI₂ (B i)) : SmallI₂ (⋃ i, B i) := by
  calc #(⋃ i, B i : Set I₂)
      ≤ Cardinal.sum (fun i ↦ #(B i)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : ι ↦ #I₁) := Cardinal.sum_le_sum _ _ hB
    _ = #ι * #I₁ := by simp [Cardinal.sum_const]
    _ ≤ #I₁ * #I₁ := mul_le_mul' hι le_rfl
    _ = #I₁ := mul_eq_left (aleph0_le_mk I₁) le_rfl (ne_of_gt (Cardinal.aleph0_pos.trans_le
        (aleph0_le_mk I₁)))

private theorem exists_notMem_of_smallI₂ {B : Set I₂} (hB : SmallI₂ B) : ∃ β : I₂, β ∉ B := by
  by_contra hall
  push Not at hall
  have heq : B = univ := eq_univ_of_forall hall
  have hlt : #I₁ < #B := by rw [heq, mk_univ]; exact mk_I₁_lt_mk_I₂
  exact hlt.not_ge hB

private theorem exists_notMem_of_countable_I₁ {C : Set I₁} (hC : C.Countable) :
    ∃ α : I₁, α ∉ C := by
  by_contra hall
  push Not at hall
  have heq : C = univ := eq_univ_of_forall hall
  have : Countable I₁ := countable_univ_iff.mp (heq ▸ hC)
  exact not_countable_I₁ this

private theorem exists_finset_disjoint_card {C : Set I₁} (hC : C.Countable) :
    ∀ k : ℕ, ∃ F : Finset I₁, F.card = k ∧ ∀ α ∈ F, α ∉ C
  | 0 => ⟨∅, rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | k + 1 => by
    obtain ⟨F, hcard, hdisj⟩ := exists_finset_disjoint_card hC k
    obtain ⟨α, hα⟩ := exists_notMem_of_countable_I₁ (hC.union F.countable_toSet)
    have hαC : α ∉ C := fun h ↦ hα (Or.inl h)
    have hαF : α ∉ F := fun h ↦ hα (Or.inr h)
    refine ⟨insert α F, by rw [Finset.card_insert_of_notMem hαF, hcard], fun x hx ↦ ?_⟩
    rcases Finset.mem_insert.mp hx with rfl | hxF
    · exact hαC
    · exact hdisj x hxF

/-! ### Hypercube corkscrew graph on `Finset I₁` -/

/-- Number of elements of a finite set `F ⊆ I₁` lying outside `C`. -/
def countOutside (F : Finset I₁) (C : Set I₁) : ℕ := by
  classical
  exact (F.filter (· ∉ C)).card

private theorem countOutside_anti {F : Finset I₁} {C₁ C₂ : Set I₁} (h : C₁ ⊆ C₂) :
    countOutside F C₂ ≤ countOutside F C₁ := by
  classical
  exact Finset.card_le_card fun x hx ↦ by
    simp only [Finset.mem_filter] at hx ⊢
    exact ⟨hx.1, fun h1 ↦ hx.2 (h h1)⟩

private theorem countOutside_insert_le (α : I₁) (F : Finset I₁) (C : Set I₁) :
    countOutside (insert α F) C ≤ countOutside F C + 1 := by
  classical
  unfold countOutside
  calc ((insert α F).filter (· ∉ C)).card
      ≤ (insert α (F.filter (· ∉ C))).card := Finset.card_le_card fun x hx ↦ by
        simp only [Finset.mem_filter, Finset.mem_insert] at hx ⊢
        rcases hx.1 with rfl | hxF
        · exact Or.inl rfl
        · exact Or.inr ⟨hxF, hx.2⟩
    _ ≤ (F.filter (· ∉ C)).card + 1 := Finset.card_insert_le _ _

private theorem countOutside_empty (C : Set I₁) : countOutside ∅ C = 0 := by
  classical
  simp [countOutside]

private theorem countOutside_self (F : Finset I₁) : countOutside F (F : Set I₁) = 0 := by
  classical
  simp [countOutside]

private theorem countOutside_eq_card_of_disjoint {F : Finset I₁} {C : Set I₁}
    (h : ∀ α ∈ F, α ∉ C) : countOutside F C = F.card := by
  classical
  have : F.filter (· ∉ C) = F := Finset.filter_true_of_mem h
  simp [countOutside, this]

/-- Vertices of the double hypercube graph: the shared empty set `center`, and nonempty finite
subsets on each side `s : Bool`. -/
inductive Vertex : Type
  | center
  | branch (s : Bool) (F : Finset I₁) (hF : F.Nonempty)

/-- Underlying finite subset of `I₁` of a vertex. -/
def Vertex.finset : Vertex → Finset I₁
  | .center => ∅
  | .branch _ F _ => F

/-- An edge of the double hypercube graph: extending `base` by a new element `ext ∉ base` on
side `side`. -/
structure Edge : Type where
  /-- Which side (`+` or `-`) the edge lies on. -/
  side : Bool
  /-- Lower endpoint finite set. -/
  base : Finset I₁
  /-- New element added along this edge. -/
  ext : I₁
  /-- `ext` is not already in `base`. -/
  not_mem : ext ∉ base

/-- Lower vertex of an edge. -/
def Edge.lo (e : Edge) : Vertex :=
  if h : e.base.Nonempty then Vertex.branch e.side e.base h else Vertex.center

/-- Upper vertex of an edge. -/
def Edge.hi (e : Edge) : Vertex :=
  Vertex.branch e.side (insert e.ext e.base) (Finset.insert_nonempty _ _)

private theorem Edge.lo_finset (e : Edge) : e.lo.finset = e.base := by
  unfold Edge.lo
  split_ifs with h
  · rfl
  · exact (Finset.not_nonempty_iff_eq_empty.mp h).symm

private theorem Edge.hi_finset (e : Edge) : e.hi.finset = insert e.ext e.base := rfl

private theorem Edge.hi_card (e : Edge) : e.hi.finset.card = e.base.card + 1 := by
  rw [Edge.hi_finset, Finset.card_insert_of_notMem e.not_mem]

/-- The even-cardinality endpoint of `e` (where the plank's top edge is attached). -/
def Edge.topVertex (e : Edge) : Vertex :=
  if Even e.base.card then e.lo else e.hi

/-- The odd-cardinality endpoint of `e` (where the plank's right edge is attached). -/
def Edge.rightVertex (e : Edge) : Vertex :=
  if Even e.base.card then e.hi else e.lo

theorem Edge.even_topVertex (e : Edge) : Even e.topVertex.finset.card := by
  unfold Edge.topVertex
  split_ifs with h
  · rwa [Edge.lo_finset]
  · rw [Edge.hi_card]
    exact Nat.not_even_iff_odd.mp h |>.add_one

theorem Edge.odd_rightVertex (e : Edge) : ¬Even e.rightVertex.finset.card := by
  unfold Edge.rightVertex
  split_ifs with h
  · rw [Edge.hi_card]
    exact Nat.not_even_iff_odd.mpr h.add_one
  · rwa [Edge.lo_finset]

private theorem Edge.hi_countOutside_le_top (e : Edge) (C : Set I₁) :
    countOutside (insert e.ext e.base) C ≤ countOutside e.topVertex.finset C + 1 := by
  unfold Edge.topVertex
  split_ifs
  · rw [Edge.lo_finset]; exact countOutside_insert_le e.ext e.base C
  · rw [Edge.hi_finset]; exact Nat.le_succ _

private theorem Edge.hi_countOutside_le_right (e : Edge) (C : Set I₁) :
    countOutside (insert e.ext e.base) C ≤ countOutside e.rightVertex.finset C + 1 := by
  unfold Edge.rightVertex
  split_ifs
  · rw [Edge.hi_finset]; exact Nat.le_succ _
  · rw [Edge.lo_finset]; exact countOutside_insert_le e.ext e.base C

private theorem Edge.side_of_topVertex_branch {e : Edge} {s : Bool} {F : Finset I₁}
    {hF : F.Nonempty} (h : e.topVertex = Vertex.branch s F hF) : e.side = s := by
  unfold Edge.topVertex at h
  split_ifs at h
  · unfold Edge.lo at h
    split_ifs at h
    · cases h; rfl
  · unfold Edge.hi at h
    cases h; rfl

private theorem Edge.side_of_rightVertex_branch {e : Edge} {s : Bool} {F : Finset I₁}
    {hF : F.Nonempty} (h : e.rightVertex = Vertex.branch s F hF) : e.side = s := by
  unfold Edge.rightVertex at h
  split_ifs at h
  · unfold Edge.hi at h
    cases h; rfl
  · unfold Edge.lo at h
    split_ifs at h
    · cases h; rfl

/-! ### The space and its topology -/

/-- The anticompact regular non-functionally-Hausdorff corkscrew space. -/
inductive Space : Type
  | apex (s : Bool)
  | topEdge (v : Vertex) (hv : Even v.finset.card) (α : I₁)
  | rightEdge (v : Vertex) (hv : ¬Even v.finset.card) (β : I₂)
  | interior (e : Edge) (α : I₁) (β : I₂)

private theorem topEdge_congr {v₁ v₂ : Vertex} {hv₁ : Even v₁.finset.card}
    {hv₂ : Even v₂.finset.card} (h : v₁ = v₂) (α : I₁) :
    Space.topEdge v₁ hv₁ α = Space.topEdge v₂ hv₂ α := by
  subst h; rfl

private theorem rightEdge_congr {v₁ v₂ : Vertex} {hv₁ : ¬Even v₁.finset.card}
    {hv₂ : ¬Even v₂.finset.card} (h : v₁ = v₂) (β : I₂) :
    Space.rightEdge v₁ hv₁ β = Space.rightEdge v₂ hv₂ β := by
  subst h; rfl

/-- Tail neighbourhood `U(s, C, n)` of `apex s`. -/
def tail (s : Bool) (C : Set I₁) (n : ℕ) : Set Space :=
  {x | match x with
    | .apex s' => s' = s
    | .topEdge (.branch s' F _) _ _ => s' = s ∧ n ≤ countOutside F C
    | .topEdge .center _ _ => False
    | .rightEdge (.branch s' F _) _ _ => s' = s ∧ n ≤ countOutside F C
    | .rightEdge .center _ _ => False
    | .interior e _ _ => e.side = s ∧ n ≤ countOutside (insert e.ext e.base) C}

private theorem tail_mono {s : Bool} {C₁ C₂ : Set I₁} {n₁ n₂ : ℕ}
    (hC : C₁ ⊆ C₂) (hn : n₁ ≤ n₂) : tail s C₂ n₂ ⊆ tail s C₁ n₁ := by
  intro x hx
  cases x with
  | apex s' => exact hx
  | topEdge v hv α =>
    cases v with
    | center => exact hx
    | branch s' F hF =>
      exact ⟨hx.1, hn.trans (hx.2.trans (countOutside_anti hC))⟩
  | rightEdge v hv β =>
    cases v with
    | center => exact hx
    | branch s' F hF =>
      exact ⟨hx.1, hn.trans (hx.2.trans (countOutside_anti hC))⟩
  | interior e α β =>
    exact ⟨hx.1, hn.trans (hx.2.trans (countOutside_anti hC))⟩

/-- Topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U :=
    (∀ s : Bool, Space.apex s ∈ U →
      ∃ (C : Set I₁) (n : ℕ), C.Countable ∧ 1 ≤ n ∧ tail s C n ⊆ U) ∧
    (∀ v hv α, Space.topEdge v hv α ∈ U →
      ∀ e : Edge, e.topVertex = v →
        ∃ B : Set I₂, SmallI₂ B ∧ ∀ β ∉ B, Space.interior e α β ∈ U) ∧
    (∀ v hv β, Space.rightEdge v hv β ∈ U →
      ∀ e : Edge, e.rightVertex = v →
        ∃ C : Set I₁, C.Countable ∧ ∀ α ∉ C, Space.interior e α β ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨∅, 1, countable_empty, le_rfl, subset_univ _⟩,
     fun _ _ _ _ _ _ ↦ ⟨∅, smallI₂_empty, fun _ _ ↦ mem_univ _⟩,
     fun _ _ _ _ _ _ ↦ ⟨∅, countable_empty, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun s hs ↦ ?_, fun v hv α hα e he ↦ ?_, fun v hv β hβ e he ↦ ?_⟩
    · obtain ⟨C₁, n₁, hC₁, hn₁, ht₁⟩ := h₁.1 s hs.1
      obtain ⟨C₂, n₂, hC₂, hn₂, ht₂⟩ := h₂.1 s hs.2
      exact ⟨C₁ ∪ C₂, max n₁ n₂, hC₁.union hC₂, hn₁.trans (le_max_left _ _), fun x hx ↦
        ⟨ht₁ (tail_mono subset_union_left (le_max_left _ _) hx),
         ht₂ (tail_mono subset_union_right (le_max_right _ _) hx)⟩⟩
    · obtain ⟨B₁, hB₁, hb₁⟩ := h₁.2.1 v hv α hα.1 e he
      obtain ⟨B₂, hB₂, hb₂⟩ := h₂.2.1 v hv α hα.2 e he
      exact ⟨B₁ ∪ B₂, smallI₂_union hB₁ hB₂, fun β hβ ↦
        ⟨hb₁ β fun h ↦ hβ (Or.inl h), hb₂ β fun h ↦ hβ (Or.inr h)⟩⟩
    · obtain ⟨C₁, hC₁, hc₁⟩ := h₁.2.2 v hv β hβ.1 e he
      obtain ⟨C₂, hC₂, hc₂⟩ := h₂.2.2 v hv β hβ.2 e he
      exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun α hα ↦
        ⟨hc₁ α fun h ↦ hα (Or.inl h), hc₂ α fun h ↦ hα (Or.inr h)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun s hs ↦ ?_, fun v hv α hα e he ↦ ?_, fun v hv β hβ e he ↦ ?_⟩
    · obtain ⟨U, hUS, hsU⟩ := hs
      obtain ⟨C, n, hC, hn, ht⟩ := (hS U hUS).1 s hsU
      exact ⟨C, n, hC, hn, ht.trans (subset_sUnion_of_mem hUS)⟩
    · obtain ⟨U, hUS, hαU⟩ := hα
      obtain ⟨B, hB, hb⟩ := (hS U hUS).2.1 v hv α hαU e he
      exact ⟨B, hB, fun β hβ ↦ ⟨U, hUS, hb β hβ⟩⟩
    · obtain ⟨U, hUS, hβU⟩ := hβ
      obtain ⟨C, hC, hc⟩ := (hS U hUS).2.2 v hv β hβU e he
      exact ⟨C, hC, fun α hα ↦ ⟨U, hUS, hc α hα⟩⟩

/-- `Space` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨Space.apex true⟩

/-! ### Basic open and clopen sets -/

private theorem isOpen_tail (s : Bool) {C : Set I₁} (hC : C.Countable) {n : ℕ} (hn : 1 ≤ n) :
    IsOpen (tail s C n) := by
  refine ⟨fun s' hs' ↦ ?_, fun v hv α hα e he ↦ ?_, fun v hv β hβ e he ↦ ?_⟩
  · have hEq : s' = s := hs'
    subst hEq
    exact ⟨C, n, hC, hn, subset_rfl⟩
  · cases v with
    | center => exact hα.elim
    | branch s' F hF =>
      refine ⟨∅, smallI₂_empty, fun β _ ↦ ?_⟩
      have hside : e.side = s := (Edge.side_of_topVertex_branch he).trans hα.1
      have hle : countOutside F C ≤ countOutside (insert e.ext e.base) C := by
        unfold Edge.topVertex at he
        split_ifs at he
        · have hFb : F = e.base := by
            have := congrArg Vertex.finset he
            rw [Edge.lo_finset] at this
            exact this.symm
          rw [hFb]
          classical
          exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_insert _ _))
        · have hFb : F = insert e.ext e.base := by
            have := congrArg Vertex.finset he
            rw [Edge.hi_finset] at this
            exact this.symm
          rw [hFb]
      exact ⟨hside, hα.2.trans hle⟩
  · cases v with
    | center => exact hβ.elim
    | branch s' F hF =>
      refine ⟨∅, countable_empty, fun α _ ↦ ?_⟩
      have hside : e.side = s := (Edge.side_of_rightVertex_branch he).trans hβ.1
      have hle : countOutside F C ≤ countOutside (insert e.ext e.base) C := by
        unfold Edge.rightVertex at he
        split_ifs at he
        · have hFb : F = insert e.ext e.base := by
            have := congrArg Vertex.finset he
            rw [Edge.hi_finset] at this
            exact this.symm
          rw [hFb]
        · have hFb : F = e.base := by
            have := congrArg Vertex.finset he
            rw [Edge.lo_finset] at this
            exact this.symm
          rw [hFb]
          classical
          exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_insert _ _))
      exact ⟨hside, hβ.2.trans hle⟩

private theorem isClopen_singleton_interior (e : Edge) (α : I₁) (β : I₂) :
    IsClopen ({Space.interior e α β} : Set Space) := by
  refine ⟨isOpen_compl_iff.mp ?_, ⟨(fun _ h ↦ by cases h), (fun _ _ _ h ↦ by cases h),
    (fun _ _ _ h ↦ by cases h)⟩⟩
  refine ⟨fun s _ ↦ ⟨((insert e.ext e.base : Finset I₁) : Set I₁), 1,
      (insert e.ext e.base).countable_toSet, le_rfl, fun x hx hEq ↦ ?_⟩,
    fun v hv α' _ e' _ ↦ ⟨{β}, smallI₂_singleton β, fun β' hβ' hEq ↦ hβ' (by cases hEq; rfl)⟩,
    fun v hv β' _ e' _ ↦ ⟨{α}, countable_singleton α, fun α' hα' hEq ↦ hα' (by cases hEq; rfl)⟩⟩
  subst hEq
  have h0 : countOutside (insert e.ext e.base) ((insert e.ext e.base : Finset I₁) : Set I₁) = 0 :=
    countOutside_self _
  have h1 : 1 ≤ 0 := h0 ▸ hx.2
  omega

/-- Clopen basic neighbourhood around a top-edge point. -/
private def topNhd (v : Vertex) (hv : Even v.finset.card) (α : I₁) (B : Edge → Set I₂) :
    Set Space :=
  {x | x = Space.topEdge v hv α ∨
    ∃ (e : Edge) (β : I₂), e.topVertex = v ∧ β ∉ B e ∧ x = Space.interior e α β}

private theorem isClopen_topNhd (v : Vertex) (hv : Even v.finset.card) (α : I₁)
    {B : Edge → Set I₂} (hB : ∀ e, SmallI₂ (B e)) : IsClopen (topNhd v hv α B) := by
  refine ⟨isOpen_compl_iff.mp ?_, ?_⟩
  · refine ⟨fun s _ ↦ ⟨(v.finset : Set I₁), 2, v.finset.countable_toSet, by omega,
        fun x hx hmem ↦ ?_⟩,
      fun v' hv' α' hmem e he ↦ ⟨∅, smallI₂_empty, fun β _ hin ↦ ?_⟩,
      fun v' hv' β' _ e he ↦ ⟨{α}, countable_singleton α, fun α' hα' hin ↦ ?_⟩⟩
    · rcases hmem with rfl | ⟨e, β, he, _, rfl⟩
      · cases v with
        | center => exact hx
        | branch s' F hF =>
          have h0 : countOutside F (F : Set I₁) = 0 := countOutside_self F
          have h2 : 2 ≤ 0 := h0 ▸ hx.2
          omega
      · have hle : countOutside (insert e.ext e.base) (v.finset : Set I₁) ≤ 1 := by
          have := Edge.hi_countOutside_le_top e (v.finset : Set I₁)
          rw [he, countOutside_self] at this
          exact this
        have h2 : 2 ≤ 1 := hx.2.trans hle
        omega
    · rcases hin with hEq | ⟨e', β', he', _, hEq⟩
      · cases hEq
      · cases hEq
        exact hmem (Or.inl (topEdge_congr (he.symm.trans he') α))
    · rcases hin with hEq | ⟨e', β'', _, _, hEq⟩
      · cases hEq
      · cases hEq
        exact hα' rfl
  · refine ⟨(fun _ h ↦ by rcases h with h | ⟨_, _, _, _, h⟩ <;> cases h),
      fun v' hv' α' hmem e he ↦ ?_,
      (fun _ _ _ h ↦ by rcases h with h | ⟨_, _, _, _, h⟩ <;> cases h)⟩
    rcases hmem with hEq | ⟨_, _, _, _, hEq⟩
    · cases hEq
      exact ⟨B e, hB e, fun β hβ ↦ Or.inr ⟨e, β, he, hβ, rfl⟩⟩
    · cases hEq

/-- Clopen basic neighbourhood around a right-edge point. -/
private def rightNhd (v : Vertex) (hv : ¬Even v.finset.card) (β : I₂) (C : Edge → Set I₁) :
    Set Space :=
  {x | x = Space.rightEdge v hv β ∨
    ∃ (e : Edge) (α : I₁), e.rightVertex = v ∧ α ∉ C e ∧ x = Space.interior e α β}

private theorem isClopen_rightNhd (v : Vertex) (hv : ¬Even v.finset.card) (β : I₂)
    {C : Edge → Set I₁} (hC : ∀ e, (C e).Countable) : IsClopen (rightNhd v hv β C) := by
  refine ⟨isOpen_compl_iff.mp ?_, ?_⟩
  · refine ⟨fun s _ ↦ ⟨(v.finset : Set I₁), 2, v.finset.countable_toSet, by omega,
        fun x hx hmem ↦ ?_⟩,
      fun v' hv' α' _ e he ↦ ⟨{β}, smallI₂_singleton β, fun β' hβ' hin ↦ ?_⟩,
      fun v' hv' β' hmem e he ↦ ⟨∅, countable_empty, fun α _ hin ↦ ?_⟩⟩
    · rcases hmem with rfl | ⟨e, α, he, _, rfl⟩
      · cases v with
        | center => exact hx
        | branch s' F hF =>
          have h0 : countOutside F (F : Set I₁) = 0 := countOutside_self F
          have h2 : 2 ≤ 0 := h0 ▸ hx.2
          omega
      · have hle : countOutside (insert e.ext e.base) (v.finset : Set I₁) ≤ 1 := by
          have := Edge.hi_countOutside_le_right e (v.finset : Set I₁)
          rw [he, countOutside_self] at this
          exact this
        have h2 : 2 ≤ 1 := hx.2.trans hle
        omega
    · rcases hin with hEq | ⟨_, _, _, _, hEq⟩
      · cases hEq
      · cases hEq; exact hβ' rfl
    · rcases hin with hEq | ⟨e', α', he', _, hEq⟩
      · cases hEq
      · cases hEq
        exact hmem (Or.inl (rightEdge_congr (he.symm.trans he') β))
  · refine ⟨(fun _ h ↦ by rcases h with h | ⟨_, _, _, _, h⟩ <;> cases h),
      (fun _ _ _ h ↦ by rcases h with h | ⟨_, _, _, _, h⟩ <;> cases h),
      fun v' hv' β' hmem e he ↦ ?_⟩
    rcases hmem with hEq | ⟨_, _, _, _, hEq⟩
    · cases hEq
      exact ⟨C e, hC e, fun α hα ↦ Or.inr ⟨e, α, he, hα, rfl⟩⟩
    · cases hEq

/-! ### Separation: `T₁` and `RegularSpace` -/

/-- `Space` is `T₁`. -/
instance instT1Space : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | apex s =>
    refine ⟨fun s' hs' ↦ ⟨∅, 1, countable_empty, le_rfl, fun y hy hEq ↦ ?_⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, smallI₂_empty, fun _ _ h ↦ by cases h⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, countable_empty, fun _ _ h ↦ by cases h⟩⟩
    subst hEq
    have hss : s = s' := hy
    exact hs' (congrArg Space.apex hss.symm)
  | topEdge v hv α =>
    refine ⟨fun s _ ↦ ⟨(v.finset : Set I₁), 1, v.finset.countable_toSet, le_rfl,
        fun y hy hEq ↦ ?_⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, smallI₂_empty, fun _ _ h ↦ by cases h⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, countable_empty, fun _ _ h ↦ by cases h⟩⟩
    subst hEq
    cases v with
    | center => exact hy
    | branch s' F hF =>
      have h0 : countOutside F (F : Set I₁) = 0 := countOutside_self F
      have h1 : 1 ≤ 0 := h0 ▸ hy.2
      omega
  | rightEdge v hv β =>
    refine ⟨fun s _ ↦ ⟨(v.finset : Set I₁), 1, v.finset.countable_toSet, le_rfl,
        fun y hy hEq ↦ ?_⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, smallI₂_empty, fun _ _ h ↦ by cases h⟩,
      fun _ _ _ _ _ _ ↦ ⟨∅, countable_empty, fun _ _ h ↦ by cases h⟩⟩
    subst hEq
    cases v with
    | center => exact hy
    | branch s' F hF =>
      have h0 : countOutside F (F : Set I₁) = 0 := countOutside_self F
      have h1 : 1 ≤ 0 := h0 ▸ hy.2
      omega
  | interior e α β =>
    exact (isClopen_singleton_interior e α β).isClosed.isOpen_compl

private theorem closure_tail_succ_subset (s : Bool) {C : Set I₁} (hC : C.Countable)
    {n : ℕ} (hn : 1 ≤ n) : closure (tail s C (n + 1)) ⊆ tail s C n := by
  intro x hx
  by_contra hnot
  cases x with
  | apex s' =>
    have hne : s' ≠ s := hnot
    have hdisj : Disjoint (tail s' C 1) (tail s C (n + 1)) := by
      rw [disjoint_left]
      intro y hy1 hy2
      cases y with
      | apex s'' => exact hne (hy1.symm.trans hy2)
      | topEdge v _ _ =>
        cases v with
        | center => exact hy1
        | branch s'' _ _ => exact hne (hy1.1.symm.trans hy2.1)
      | rightEdge v _ _ =>
        cases v with
        | center => exact hy1
        | branch s'' _ _ => exact hne (hy1.1.symm.trans hy2.1)
      | interior e _ _ => exact hne (hy1.1.symm.trans hy2.1)
    have hmem := mem_closure_iff.mp hx (tail s' C 1) (isOpen_tail s' hC le_rfl) rfl
    obtain ⟨y, hy1, hy2⟩ := hmem
    exact disjoint_left.mp hdisj hy1 hy2
  | interior e α β =>
    have hmem := mem_closure_iff.mp hx {Space.interior e α β}
      (isClopen_singleton_interior e α β).isOpen rfl
    obtain ⟨y, rfl, hy2⟩ := hmem
    exact hnot (tail_mono subset_rfl (Nat.le_succ n) hy2)
  | topEdge v hv α =>
    let W := topNhd v hv α (fun _ ↦ ∅)
    have hWo : IsOpen W := (isClopen_topNhd v hv α (fun _ ↦ smallI₂_empty)).isOpen
    obtain ⟨y, hyW, hyT⟩ := mem_closure_iff.mp hx W hWo (Or.inl rfl)
    rcases hyW with rfl | ⟨e, β, he, _, rfl⟩
    · exact hnot (tail_mono subset_rfl (Nat.le_succ n) hyT)
    · cases v with
      | center =>
        have hle := Edge.hi_countOutside_le_top e C
        rw [he, Vertex.finset, countOutside_empty] at hle
        have : n + 1 ≤ 1 := hyT.2.trans hle
        omega
      | branch s' F hF =>
        have hs' : s' = s := (Edge.side_of_topVertex_branch he).symm.trans hyT.1
        have hlt : countOutside F C < n := by
          by_contra hge
          exact hnot ⟨hs', le_of_not_gt hge⟩
        have hle := Edge.hi_countOutside_le_top e C
        rw [he, Vertex.finset] at hle
        have : n + 1 ≤ countOutside F C + 1 := hyT.2.trans hle
        omega
  | rightEdge v hv β =>
    let W := rightNhd v hv β (fun _ ↦ ∅)
    have hWo : IsOpen W := (isClopen_rightNhd v hv β (fun _ ↦ countable_empty)).isOpen
    obtain ⟨y, hyW, hyT⟩ := mem_closure_iff.mp hx W hWo (Or.inl rfl)
    rcases hyW with rfl | ⟨e, α, he, _, rfl⟩
    · exact hnot (tail_mono subset_rfl (Nat.le_succ n) hyT)
    · cases v with
      | center =>
        have hle := Edge.hi_countOutside_le_right e C
        rw [he, Vertex.finset, countOutside_empty] at hle
        have : n + 1 ≤ 1 := hyT.2.trans hle
        omega
      | branch s' F hF =>
        have hs' : s' = s := (Edge.side_of_rightVertex_branch he).symm.trans hyT.1
        have hlt : countOutside F C < n := by
          by_contra hge
          exact hnot ⟨hs', le_of_not_gt hge⟩
        have hle := Edge.hi_countOutside_le_right e C
        rw [he, Vertex.finset] at hle
        have : n + 1 ≤ countOutside F C + 1 := hyT.2.trans hle
        omega

/-- `Space` is regular (and Hausdorff). -/
instance instRegularSpace : RegularSpace Space := by
  rw [regularSpace_iff]
  intro s x hs hx
  have hUo : IsOpen sᶜ := hs.isOpen_compl
  have sep : ∀ U V : Set Space, IsOpen U → IsOpen V → x ∈ U → s ⊆ V → Disjoint U V →
      Disjoint (𝓝ˢ s) (𝓝 x) := fun U V hUo hVo hxU hsV hdisj ↦
    Filter.disjoint_iff.mpr ⟨V, hVo.mem_nhdsSet.mpr hsV, U, hUo.mem_nhds hxU, hdisj.symm⟩
  cases x with
  | apex a =>
    obtain ⟨C, n, hC, hn, ht⟩ := hUo.1 a hx
    exact sep (tail a C (n + 1)) (closure (tail a C (n + 1)))ᶜ
      (isOpen_tail a hC (by omega)) isClosed_closure.isOpen_compl rfl
      (fun y hy hcl ↦ ht (closure_tail_succ_subset a hC hn hcl) hy)
      (disjoint_compl_right.mono_left subset_closure)
  | interior e α β =>
    have hcl := isClopen_singleton_interior e α β
    exact sep {Space.interior e α β} {Space.interior e α β}ᶜ hcl.isOpen
      hcl.isClosed.isOpen_compl rfl (fun y hy hEq ↦ hx (hEq ▸ hy)) disjoint_compl_right
  | topEdge v hv α =>
    have hB : ∀ e : Edge, ∃ B : Set I₂, SmallI₂ B ∧
        (e.topVertex = v → ∀ β ∉ B, Space.interior e α β ∈ sᶜ) := fun e ↦ by
      by_cases he : e.topVertex = v
      · obtain ⟨B, hBs, hBmem⟩ := hUo.2.1 v hv α hx e he
        exact ⟨B, hBs, fun _ ↦ hBmem⟩
      · exact ⟨∅, smallI₂_empty, fun h ↦ (he h).elim⟩
    choose B hBs hBmem using hB
    have hcl := isClopen_topNhd v hv α hBs
    refine sep (topNhd v hv α B) (topNhd v hv α B)ᶜ hcl.isOpen hcl.isClosed.isOpen_compl
      (Or.inl rfl) (fun y hy hmem ↦ ?_) disjoint_compl_right
    rcases hmem with rfl | ⟨e, β, he, hβ, rfl⟩
    · exact hx hy
    · exact hBmem e he β hβ hy
  | rightEdge v hv β =>
    have hC : ∀ e : Edge, ∃ C : Set I₁, C.Countable ∧
        (e.rightVertex = v → ∀ α ∉ C, Space.interior e α β ∈ sᶜ) := fun e ↦ by
      by_cases he : e.rightVertex = v
      · obtain ⟨C, hCs, hCmem⟩ := hUo.2.2 v hv β hx e he
        exact ⟨C, hCs, fun _ ↦ hCmem⟩
      · exact ⟨∅, countable_empty, fun h ↦ (he h).elim⟩
    choose C hCs hCmem using hC
    have hcl := isClopen_rightNhd v hv β hCs
    refine sep (rightNhd v hv β C) (rightNhd v hv β C)ᶜ hcl.isOpen hcl.isClosed.isOpen_compl
      (Or.inl rfl) (fun y hy hmem ↦ ?_) disjoint_compl_right
    rcases hmem with rfl | ⟨e, α, he, hα, rfl⟩
    · exact hx hy
    · exact hCmem e he α hα hy

/-! ### Anticompactness -/

/-- The finite set of `I₁`-coordinates associated to a point of `Space`. -/
private def coords : Space → Finset I₁
  | .apex _ => ∅
  | .topEdge v _ _ => v.finset
  | .rightEdge v _ _ => v.finset
  | .interior e _ _ => insert e.ext e.base

/-- `Space` is anticompact (every compact subset is finite). -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hinf' : (K \ {Space.apex true, Space.apex false}).Infinite :=
    Set.Infinite.sdiff hinf ((finite_singleton _).insert _)
  have : Infinite ↑(K \ {Space.apex true, Space.apex false}) := hinf'.to_subtype
  let emb := Infinite.natEmbedding ↑(K \ {Space.apex true, Space.apex false})
  let u : ℕ → Space := fun k ↦ (emb k).val
  have hu_inj : Function.Injective u := fun _ _ h ↦ emb.injective (Subtype.ext h)
  have hu_mem : ∀ k, u k ∈ K \ {Space.apex true, Space.apex false} := fun k ↦ (emb k).property
  let S : Set Space := range u
  have hScnt : S.Countable := countable_range u
  let C₀ : Set I₁ := ⋃ k : ℕ, (coords (u k) : Set I₁)
  have hC₀cnt : C₀.Countable := countable_iUnion fun k ↦ (coords (u k)).countable_toSet
  have htail_disj : ∀ s : Bool, Disjoint (tail s C₀ 1) S := by
    intro s
    rw [disjoint_left]
    rintro _ hx ⟨k, rfl⟩
    have hsub : (coords (u k) : Set I₁) ⊆ C₀ := subset_iUnion (fun j ↦ (coords (u j) : Set I₁)) k
    cases h : u k with
    | apex a =>
      have hna := (hu_mem k).2
      rw [h] at hna
      cases a <;> simp at hna
    | topEdge v hv α =>
      rw [h] at hx
      cases v with
      | center => exact hx
      | branch s' F hF =>
        have h0 : countOutside F C₀ = 0 :=
          Nat.eq_zero_of_le_zero
            ((countOutside_anti (by simpa [h, coords, Vertex.finset] using hsub)).trans
              (countOutside_self F).le)
        have h1 : 1 ≤ 0 := h0 ▸ hx.2
        omega
    | rightEdge v hv β =>
      rw [h] at hx
      cases v with
      | center => exact hx
      | branch s' F hF =>
        have h0 : countOutside F C₀ = 0 :=
          Nat.eq_zero_of_le_zero
            ((countOutside_anti (by simpa [h, coords, Vertex.finset] using hsub)).trans
              (countOutside_self F).le)
        have h1 : 1 ≤ 0 := h0 ▸ hx.2
        omega
    | interior e α β =>
      rw [h] at hx
      have h0 : countOutside (insert e.ext e.base) C₀ = 0 :=
        Nat.eq_zero_of_le_zero ((countOutside_anti (by simpa [h, coords] using hsub)).trans
          (countOutside_self _).le)
      have h1 : 1 ≤ 0 := h0 ▸ hx.2
      omega
  have hisol : ∀ x : Space, ∃ W : Set Space, IsOpen W ∧ x ∈ W ∧ W ∩ S ⊆ {x} := fun x ↦ by
    cases x with
    | apex s =>
      exact ⟨tail s C₀ 1, isOpen_tail s hC₀cnt le_rfl, rfl, fun y ⟨hy1, hy2⟩ ↦
        (disjoint_left.mp (htail_disj s) hy1 hy2).elim⟩
    | interior e α β =>
      exact ⟨{Space.interior e α β}, (isClopen_singleton_interior e α β).isOpen, rfl,
        inter_subset_left⟩
    | topEdge v hv α =>
      let B : Edge → Set I₂ := fun e ↦ {β | Space.interior e α β ∈ S}
      have hB : ∀ e, SmallI₂ (B e) := fun e ↦ smallI₂_of_countable
        (hScnt.preimage fun _ _ h ↦ by cases h; rfl)
      refine ⟨topNhd v hv α B, (isClopen_topNhd v hv α hB).isOpen, Or.inl rfl,
        fun y ⟨hyW, hyS⟩ ↦ ?_⟩
      rcases hyW with rfl | ⟨e, β, _, hβ, rfl⟩
      · rfl
      · exact (hβ hyS).elim
    | rightEdge v hv β =>
      let C : Edge → Set I₁ := fun e ↦ {α | Space.interior e α β ∈ S}
      have hC : ∀ e, (C e).Countable := fun e ↦
        hScnt.preimage fun _ _ h ↦ by cases h; rfl
      refine ⟨rightNhd v hv β C, (isClopen_rightNhd v hv β hC).isOpen, Or.inl rfl,
        fun y ⟨hyW, hyS⟩ ↦ ?_⟩
      rcases hyW with rfl | ⟨e, α, _, hα, rfl⟩
      · rfl
      · exact (hα hyS).elim
  choose W hWo hxW hWS using hisol
  have hSclosed : IsClosed S := isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨W x, fun y hyW hyS ↦ hx ((hWS x ⟨hyW, hyS⟩) ▸ hyS), hWo x, hxW x⟩)
  let cov : Option ℕ → Set Space
    | none => Sᶜ
    | some k => W (u k)
  have hcovO : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none => exact hSclosed.isOpen_compl
    | some k => exact hWo (u k)
  have hcovU : K ⊆ ⋃ i, cov i := fun x _ ↦ by
    by_cases hxS : x ∈ S
    · obtain ⟨k, rfl⟩ := hxS
      exact mem_iUnion.mpr ⟨some k, hxW (u k)⟩
    · exact mem_iUnion.mpr ⟨none, hxS⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover cov hcovO hcovU
  let N : ℕ := s.sup (fun o : Option ℕ ↦ o.elim 0 id) + 1
  have hNnot : some N ∉ s := fun hmem ↦ by
    have hle : N ≤ s.sup (fun o : Option ℕ ↦ o.elim 0 id) :=
      Finset.le_sup (f := fun o : Option ℕ ↦ o.elim 0 id) hmem
    omega
  obtain ⟨i, his, hui⟩ := mem_iUnion₂.mp (hs (hu_mem N).1)
  cases i with
  | none => exact hui ⟨N, rfl⟩
  | some k =>
    have heq : u N = u k := hWS (u k) ⟨hui, ⟨N, rfl⟩⟩
    exact hNnot (hu_inj heq ▸ his)

/-! ### Failure of functional Hausdorffness -/

/-- On every plank `e`, a continuous real-valued function takes the same constant value on all but
countably many points of `e.topVertex` and all but `SmallI₂` points of `e.rightVertex`. -/
private theorem plank_eventually_const (f : C(Space, ℝ)) (e : Edge) :
    ∃ c : ℝ,
      {α : I₁ | f (Space.topEdge e.topVertex e.even_topVertex α) ≠ c}.Countable ∧
      SmallI₂ {β : I₂ | f (Space.rightEdge e.rightVertex e.odd_rightVertex β) ≠ c} := by
  have htop : ∀ α : I₁, ∃ B : Set I₂, SmallI₂ B ∧
      ∀ β ∉ B, f (Space.interior e α β) = f (Space.topEdge e.topVertex e.even_topVertex α) := by
    intro α
    have hstep : ∀ n : ℕ, ∃ B : Set I₂, SmallI₂ B ∧
        ∀ β ∉ B, dist (f (Space.interior e α β))
          (f (Space.topEdge e.topVertex e.even_topVertex α)) < 1 / ((n : ℝ) + 1) := fun n ↦ by
      have hUo : IsOpen (f ⁻¹' Metric.ball (f (Space.topEdge e.topVertex e.even_topVertex α))
          (1 / ((n : ℝ) + 1))) := Metric.isOpen_ball.preimage f.continuous
      exact hUo.2.1 e.topVertex e.even_topVertex α
        (Metric.mem_ball_self (by positivity)) e rfl
    choose B hBs hB using hstep
    refine ⟨⋃ n : ℕ, B n,
      smallI₂_iUnion (ι := ℕ) (by rw [mk_nat]; exact aleph0_le_mk I₁) hBs, fun β hβ ↦ ?_⟩
    rw [← dist_eq_zero]
    refine le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) dist_nonneg
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hlt := hB n β fun h ↦ hβ (mem_iUnion.mpr ⟨n, h⟩)
    linarith
  choose B hBs hB using htop
  have hright : ∀ β : I₂, ∃ C : Set I₁, C.Countable ∧
      ∀ α ∉ C, f (Space.interior e α β) =
        f (Space.rightEdge e.rightVertex e.odd_rightVertex β) := by
    intro β
    have hstep : ∀ n : ℕ, ∃ C : Set I₁, C.Countable ∧
        ∀ α ∉ C, dist (f (Space.interior e α β))
          (f (Space.rightEdge e.rightVertex e.odd_rightVertex β)) < 1 / ((n : ℝ) + 1) := fun n ↦ by
      have hUo : IsOpen (f ⁻¹' Metric.ball (f (Space.rightEdge e.rightVertex e.odd_rightVertex β))
          (1 / ((n : ℝ) + 1))) := Metric.isOpen_ball.preimage f.continuous
      exact hUo.2.2 e.rightVertex e.odd_rightVertex β
        (Metric.mem_ball_self (by positivity)) e rfl
    choose C hCs hC using hstep
    refine ⟨⋃ n : ℕ, C n, countable_iUnion hCs, fun α hα ↦ ?_⟩
    rw [← dist_eq_zero]
    refine le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) dist_nonneg
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hlt := hC n α fun h ↦ hα (mem_iUnion.mpr ⟨n, h⟩)
    linarith
  choose C hCs hC using hright
  let BAll : Set I₂ := ⋃ α : I₁, B α
  have hBAll : SmallI₂ BAll := smallI₂_iUnion le_rfl hBs
  obtain ⟨β₀, hβ₀⟩ := exists_notMem_of_smallI₂ hBAll
  let c : ℝ := f (Space.rightEdge e.rightVertex e.odd_rightVertex β₀)
  refine ⟨c, ?_, ?_⟩
  · refine (hCs β₀).mono fun α hαne ↦ ?_
    by_contra hαC
    have h1 := hB α β₀ fun h ↦ hβ₀ (mem_iUnion.mpr ⟨α, h⟩)
    have h2 := hC β₀ α hαC
    exact hαne (h1.symm.trans h2)
  · have hsub : {β : I₂ | f (Space.rightEdge e.rightVertex e.odd_rightVertex β) ≠ c} ⊆ BAll := by
      intro β hβne
      by_contra hβnot
      obtain ⟨α, hα⟩ := exists_notMem_of_countable_I₁ ((hCs β₀).union (hCs β))
      have h1 := hB α β₀ fun h ↦ hβ₀ (mem_iUnion.mpr ⟨α, h⟩)
      have h2 := hC β₀ α fun h ↦ hα (Or.inl h)
      have h3 := hB α β fun h ↦ hβnot (mem_iUnion.mpr ⟨α, h⟩)
      have h4 := hC β α fun h ↦ hα (Or.inr h)
      exact hβne (h4.symm.trans (h3.trans (h1.symm.trans h2)))
    exact (mk_le_mk_of_subset hsub).trans hBAll

/-- Every continuous real-valued function takes the same value at `apex true` and `apex false`. -/
theorem continuous_apex_eq (f : C(Space, ℝ)) : f (Space.apex true) = f (Space.apex false) := by
  choose c hcTop hcRight using plank_eventually_const f
  have hsameTop : ∀ e₁ e₂ : Edge, e₁.topVertex = e₂.topVertex → c e₁ = c e₂ := by
    intro e₁ e₂ hEq
    obtain ⟨α, hα⟩ := exists_notMem_of_countable_I₁ ((hcTop e₁).union (hcTop e₂))
    have h1 : f (Space.topEdge e₁.topVertex e₁.even_topVertex α) = c e₁ :=
      not_not.mp fun h ↦ hα (Or.inl h)
    have h2 : f (Space.topEdge e₂.topVertex e₂.even_topVertex α) = c e₂ :=
      not_not.mp fun h ↦ hα (Or.inr h)
    have hpt : Space.topEdge e₁.topVertex e₁.even_topVertex α =
        Space.topEdge e₂.topVertex e₂.even_topVertex α := topEdge_congr hEq α
    exact h1.symm.trans (congrArg f hpt |>.trans h2)
  have hsameRight : ∀ e₁ e₂ : Edge, e₁.rightVertex = e₂.rightVertex → c e₁ = c e₂ := by
    intro e₁ e₂ hEq
    obtain ⟨β, hβ⟩ := exists_notMem_of_smallI₂ (smallI₂_union (hcRight e₁) (hcRight e₂))
    have h1 : f (Space.rightEdge e₁.rightVertex e₁.odd_rightVertex β) = c e₁ :=
      not_not.mp fun h ↦ hβ (Or.inl h)
    have h2 : f (Space.rightEdge e₂.rightVertex e₂.odd_rightVertex β) = c e₂ :=
      not_not.mp fun h ↦ hβ (Or.inr h)
    have hpt : Space.rightEdge e₁.rightVertex e₁.odd_rightVertex β =
        Space.rightEdge e₂.rightVertex e₂.odd_rightVertex β := rightEdge_congr hEq β
    exact h1.symm.trans (congrArg f hpt |>.trans h2)
  let e₀ : Edge := ⟨true, ∅, ⊥, Finset.notMem_empty _⟩
  have hconst : ∀ n : ℕ, ∀ e : Edge, e.base.card = n → c e = c e₀ := by
    intro n
    induction n with
    | zero =>
      intro e hcard
      have hemp : e.base = ∅ := Finset.card_eq_zero.mp hcard
      have htop : e.topVertex = Vertex.center := by
        simp [Edge.topVertex, Edge.lo, hemp]
      have htop0 : e₀.topVertex = Vertex.center := by
        simp [e₀, Edge.topVertex, Edge.lo]
      exact hsameTop e e₀ (htop.trans htop0.symm)
    | succ k ih =>
      intro e hcard
      have hne : e.base.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨α, hα⟩ := hne
      let F' : Finset I₁ := e.base.erase α
      have hα' : α ∉ F' := Finset.notMem_erase α e.base
      have hins : insert α F' = e.base := Finset.insert_erase hα
      let e' : Edge := ⟨e.side, F', α, hα'⟩
      have he'card : e'.base.card = k := by
        change F'.card = k
        have := Finset.card_insert_of_notMem hα'
        rw [hins, hcard] at this
        omega
      have heq_lo : e.lo = e'.hi := by
        have hne' : e.base.Nonempty := ⟨α, hα⟩
        simp only [Edge.lo, Edge.hi, hne', ↓reduceDIte, e', hins]
      have hcc : c e = c e' := by
        by_cases hev : Even e.base.card
        · have hodd' : ¬Even e'.base.card := by
            rw [he'card]; rw [hcard] at hev
            exact Nat.not_even_iff_odd.mpr (Nat.even_add_one.mp hev |> Nat.not_even_iff_odd.mp)
          have ht1 : e.topVertex = e.lo := by simp [Edge.topVertex, hev]
          have ht2 : e'.topVertex = e'.hi := by simp [Edge.topVertex, hodd']
          exact hsameTop e e' (ht1.trans (heq_lo.trans ht2.symm))
        · have hev' : Even e'.base.card := by
            rw [he'card]; rw [hcard] at hev
            exact Nat.even_add_one.not.mp hev |> not_not.mp
          have hr1 : e.rightVertex = e.lo := by simp [Edge.rightVertex, hev]
          have hr2 : e'.rightVertex = e'.hi := by simp [Edge.rightVertex, hev']
          exact hsameRight e e' (hr1.trans (heq_lo.trans hr2.symm))
      exact hcc.trans (ih e' he'card)
  have hapex : ∀ s : Bool, f (Space.apex s) = c e₀ := fun s ↦ by
    rw [← dist_eq_zero]
    refine le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) dist_nonneg
    have hUo : IsOpen (f ⁻¹' Metric.ball (f (Space.apex s)) ε) :=
      Metric.isOpen_ball.preimage f.continuous
    obtain ⟨C, n, hC, hn, ht⟩ := hUo.1 s (Metric.mem_ball_self hε)
    obtain ⟨F, hFcard, hFdisj⟩ := exists_finset_disjoint_card hC (2 * n)
    have hFne : F.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨γ, hγ⟩ := exists_notMem_of_countable_I₁ F.countable_toSet
    let e : Edge := ⟨s, F, γ, hγ⟩
    have hev : Even e.base.card := ⟨n, by change F.card = n + n; omega⟩
    have htop : e.topVertex = Vertex.branch s F hFne := by
      simp [Edge.topVertex, Edge.lo, e, hev, hFne]
    obtain ⟨α, hα⟩ := exists_notMem_of_countable_I₁ (hcTop e)
    have hfx : f (Space.topEdge e.topVertex e.even_topVertex α) = c e₀ := by
      have h1 : f (Space.topEdge e.topVertex e.even_topVertex α) = c e := not_not.mp hα
      exact h1.trans (hconst e.base.card e rfl)
    have hmem : Space.topEdge e.topVertex e.even_topVertex α ∈ tail s C n := by
      have hpt : Space.topEdge e.topVertex e.even_topVertex α =
          Space.topEdge (Vertex.branch s F hFne) (by simpa [htop] using e.even_topVertex) α :=
        topEdge_congr htop α
      rw [hpt]
      refine ⟨rfl, ?_⟩
      rw [countOutside_eq_card_of_disjoint hFdisj, hFcard]
      omega
    have hdist : dist (f (Space.topEdge e.topVertex e.even_topVertex α)) (f (Space.apex s)) < ε :=
      ht hmem
    rw [hfx, dist_comm] at hdist
    linarith
  exact (hapex true).trans (hapex false).symm

/-- `Space` is not functionally Hausdorff (hence neither completely regular nor
zero-dimensional). -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro hfh
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp hfh
    (Space.apex true) (Space.apex false) (fun h ↦ by cases h)
  exact hf (continuous_apex_eq f)

end TopologyByExample.AnticompactCorkscrew
