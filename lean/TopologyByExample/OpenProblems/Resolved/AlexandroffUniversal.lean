/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.EvadeBridge
import TopologyByExample.OpenProblems.Resolved.AlexandroffFill
import TopologyByExample.OpenProblems.Resolved.PosetNodes

/-!
# Universal Alexandroff `T₀`-spaces of bounded weight and dimension

For six classes of Alexandroff `T₀`-spaces of weight at most `τ` and dimension at most `k` we show
that the existence of universal members for all `k` and `τ` is independent of ZFC.

Under GCH the universal partially ordered sets of `PosetNodes` give universal spaces for all
`k` and `τ`. On the other hand, in the model obtained by adding `ℵ₂` Cohen reals no partially
ordered set with `ℵ₁` elements contains all partially ordered sets with `ℵ₁` elements whose chains
have at most two elements, and there is no universal space for `τ = ℵ₁` and `k = 1`. The covering
dimension and the large inductive dimension vanish for sets with a least element, so for these
dimensions the question is about universal partially ordered sets without restrictions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AlexandroffUniversal

open OpenProblems.QagtPartQ3 AlexandroffDim Forcing.CohenEvade

/-! ### The case of GCH -/

theorem two_pow_le (h : Cardinals.GCH.{0}) {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) :
    ∀ c < τ, 2 ^ c ≤ τ := by
  intro c hc
  rcases lt_or_ge c ℵ₀ with h1 | h1
  · exact (Cardinal.power_lt_aleph0 (Cardinal.natCast_lt_aleph0 (n := 2)) h1).le.trans hτ
  · rw [h c h1]
    exact Order.succ_le_of_lt hc

/-- A universal ranked partially ordered set. -/
theorem exists_ranked (h : Cardinals.GCH.{0}) (k : ℕ) {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) :
    ∃ (T : Type) (_ : PartialOrder T) (r : T → ℕ), #T ≤ τ ∧ (∀ x y, x < y → r x < r y) ∧
      (∀ x, r x ≤ k) ∧ ∀ (X : Type) [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X],
        topWeight X ≤ τ → SmallInductiveDimLe k X →
          ∃ e : X → T, ∀ u v, e u ≤ e v ↔ u ≤ v := by
  obtain ⟨T, _, r, hT, hr, hu⟩ := PosetNodes.exists_universal (Λ := Fin (k + 1))
    (ρ := fun a b ↦ a < b) (fun _ _ _ ↦ lt_trans) hτ (two_pow_le h hτ)
  refine ⟨T, _, fun x ↦ (r x).val, hT, hr, fun x ↦ Nat.lt_succ_iff.1 (r x).isLt,
    fun X _ _ _ hw hX ↦ ?_⟩
  obtain ⟨s, hs, hk, -⟩ := exists_height_of_small hX
  obtain ⟨e, he, -⟩ := hu X (fun x ↦ ⟨s x, Nat.lt_succ_iff.2 (hk x)⟩) (mk_le_of_topWeight hw)
    fun u v huv ↦ hs u v huv
  exact ⟨e, he⟩

/-- A universal partially ordered set with a least element. -/
theorem exists_bot (h : Cardinals.GCH.{0}) {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) :
    ∃ (T : Type) (_ : PartialOrder T) (b : T), #T ≤ τ ∧ (∀ x, b ≤ x) ∧
      ∀ (X : Type) [TopologicalSpace X] [PartialOrder X] [Topology.IsUpperSet X],
        topWeight X ≤ τ → ∃ e : X → T, ∀ u v, e u ≤ e v ↔ u ≤ v := by
  obtain ⟨T, _, r, hT, hr, hu⟩ := PosetNodes.exists_universal (Λ := Unit)
    (ρ := fun _ _ ↦ True) (fun _ _ _ _ _ ↦ trivial) hτ (two_pow_le h hτ)
  refine ⟨WithBot T, inferInstance, ⊥, ?_, fun _ ↦ bot_le, fun X _ _ _ hw ↦ ?_⟩
  · change #(Option T) ≤ τ
    rw [Cardinal.mk_option]
    exact Cardinal.add_le_of_le hτ hT (Cardinal.one_le_aleph0.trans hτ)
  · obtain ⟨e, he, -⟩ := hu X (fun _ ↦ ()) (mk_le_of_topWeight hw) fun _ _ _ ↦ trivial
    exact ⟨fun x ↦ e x, fun u v ↦ WithBot.coe_le_coe.trans (he u v)⟩

/-- A universal ranked partially ordered set with large boundaries. -/
theorem exists_full (h : Cardinals.GCH.{0}) (k : ℕ) {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) :
    ∃ (T : Type) (_ : TopologicalSpace T), IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧
      SmallInductiveDimLe k T ∧
      (∀ n : ℕ, ExactSmallInd n T → ∀ x : T, SmallIndAtLe n T x ∧
        (n = 0 ∨ ¬ SmallIndAtLe (n - 1) T x)) ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → SmallInductiveDimLe k X →
        ∃ e : X → T, IsEmbedding e := by
  obtain ⟨U, _, r, hU, hr, hk, hu⟩ := exists_ranked h k hτ
  have hkU : ∀ (m : ℕ) (f : Fin (m + 1) → U), StrictMono f → m ≤ k := by
    intro m f hf
    have key : ∀ i : Fin (m + 1), i.val ≤ r (f i) := by
      intro i
      induction i using Fin.induction with
      | zero => exact Nat.zero_le _
      | succ i ih => exact Nat.succ_le_of_lt (ih.trans_lt (hr _ _ (hf i.castSucc_lt_succ)))
    exact (key (Fin.last m)).trans (hk _)
  obtain ⟨s, hs, hks, hcs⟩ := exists_height hkU
  let _ : TopologicalSpace (Fill U s k) := Topology.upperSet _
  refine ⟨Fill U s k, inferInstance, isAlexandroffSpace, t0Space, topWeight_le (Fill.mk_le hτ hU),
    small_of_rank k _ Fill.rank (fun _ _ ↦ Fill.rank_lt hs) (Fill.rank_le hks),
    fun n hn ↦ full_kernel (fun _ _ ↦ Fill.rank_lt hs) (Fill.rank_le hks)
      (Fill.exists_chain hks hcs) n hn, fun X _ hA h0 hw hX ↦ ?_⟩
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨e, he⟩ := hu X hw hX
  exact ⟨fun x ↦ .old (e x), isEmbedding_iff.2 fun u v ↦ Fill.old_le_old.trans (he u v)⟩

theorem small_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0SmallIndLeK := by
  intro k τ hτ
  obtain ⟨T, _, h1, h2, h3, h4, -, h5⟩ := exists_full h k hτ
  exact ⟨T, _, h1, h2, h3, h4, h5⟩

theorem full_of_gch (h : Cardinals.GCH.{0}) :
    GeorgiouUniversalAlexandroffT0SmallIndFullKernel := by
  intro k τ hτ
  obtain ⟨T, _, h1, h2, h3, h4, h5, h6⟩ := exists_full h k hτ
  exact ⟨T, _, h1, h2, h3, h4, h5, fun X _ a b c d _ ↦ h6 X a b c d⟩

theorem dense_of_gch (h : Cardinals.GCH.{0}) :
    GeorgiouUniversalAlexandroffT0SmallIndDenseKernel := by
  intro k τ hτ
  obtain ⟨T, _, h1, h2, h3, h4, h5, h6⟩ := exists_full h k hτ
  refine ⟨T, _, h1, h2, h3, h4, fun n hn ↦ ?_, fun X _ a b c d _ ↦ h6 X a b c d⟩
  exact dense_univ.mono fun x _ ↦ h5 n hn x

theorem covering_of_gch (h : Cardinals.GCH.{0}) :
    GeorgiouUniversalAlexandroffT0CoveringDimLeK := by
  intro k τ hτ
  obtain ⟨T, _, b, hT, hb, hu⟩ := exists_bot h hτ
  let _ : TopologicalSpace T := Topology.upperSet T
  refine ⟨T, inferInstance, isAlexandroffSpace, t0Space, topWeight_le hT, coveringDimLe hb k,
    fun X _ hA h0 hw _ ↦ ?_⟩
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨e, he⟩ := hu X hw
  exact ⟨e, isEmbedding_iff.2 he⟩

theorem large_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0LargeIndLeK := by
  intro k τ hτ
  obtain ⟨T, _, b, hT, hb, hu⟩ := exists_bot h hτ
  let _ : TopologicalSpace T := Topology.upperSet T
  refine ⟨T, inferInstance, isAlexandroffSpace, t0Space, topWeight_le hT,
    largeInductiveDimLe hb k, fun X _ hA h0 hw _ ↦ ?_⟩
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨e, he⟩ := hu X hw
  exact ⟨e, isEmbedding_iff.2 he⟩

theorem pair_of_gch (h : Cardinals.GCH.{0}) :
    GeorgiouUniversalAlexandroffT0PairRelRDimLeK := by
  intro k τ hτ
  obtain ⟨T, _, b, hT, hb, hu⟩ := exists_bot h hτ
  let _ : TopologicalSpace T := Topology.upperSet T
  refine ⟨T, inferInstance, univ, isAlexandroffSpace, t0Space, topWeight_le hT, relRDimLe hb k,
    fun X _ Q hA h0 hw _ ↦ ?_⟩
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨e, he⟩ := hu X hw
  exact ⟨e, isEmbedding_iff.2 he, subset_univ _⟩

/-! ### The case of the evasion principle -/

/-- The partially ordered set of a family of functions, consisting of pairs of natural numbers and
of the functions; the pairs in the subgraph of a function lie below the function. -/
inductive Graph (A : Type) (g : A → ℕ → ℕ) : Type
  /-- A pair of natural numbers. -/
  | pt (q : ℕ × ℕ)
  /-- A function. -/
  | fn (a : A)

namespace Graph

variable {A : Type} {g : A → ℕ → ℕ}

instance : PartialOrder (Graph A g) where
  le
    | pt q, pt q' => q = q'
    | pt q, fn a => q.2 < g a q.1
    | fn _, pt _ => False
    | fn a, fn b => a = b
  le_refl := by rintro (_ | _) <;> rfl
  le_trans := by
    rintro (_ | _) (_ | _) (_ | _) h h' <;> try first | exact h.elim | exact h'.elim
    · exact h.trans h'
    · exact h.symm ▸ h'
    · exact h' ▸ h
    · exact h.trans h'
  le_antisymm := by
    rintro (_ | _) (_ | _) h h'
    · exact congrArg pt h
    · exact h'.elim
    · exact h.elim
    · exact congrArg fn h

theorem pt_le_fn {q : ℕ × ℕ} {a : A} : (pt q : Graph A g) ≤ fn a ↔ q.2 < g a q.1 := Iff.rfl

/-- The rank. -/
def rank : Graph A g → ℕ
  | pt _ => 0
  | fn _ => 1

theorem rank_lt {x y : Graph A g} (h : x < y) : x.rank < y.rank := by
  have hle := h.le
  have hne := h.ne
  rcases x with q | a <;> rcases y with q' | b
  · exact (hne (congrArg pt hle)).elim
  · exact Nat.zero_lt_one
  · exact hle.elim
  · exact (hne (congrArg fn hle)).elim

theorem rank_le (x : Graph A g) : x.rank ≤ 1 := by
  rcases x with q | a
  · exact Nat.zero_le _
  · exact le_rfl

theorem mk_le (hA : #A ≤ ℵ₁) : #(Graph A g) ≤ ℵ₁ := by
  have h1 : #(Graph A g) ≤ #((ℕ × ℕ) ⊕ A) := by
    refine Cardinal.mk_le_of_injective (f := fun x ↦ match x with
      | pt q => .inl q
      | fn a => .inr a) ?_
    rintro (a | a) (b | b) he
    · exact congrArg pt (Sum.inl.inj he)
    · exact (Sum.inl_ne_inr he).elim
    · exact (Sum.inr_ne_inl he).elim
    · exact congrArg fn (Sum.inr.inj he)
  refine h1.trans ?_
  rw [Cardinal.mk_sum]
  simp only [Cardinal.lift_id]
  exact Cardinal.add_le_of_le (Cardinal.aleph0_lt_aleph_one.le)
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le) hA

end Graph

/-- Under the evasion principle no space of weight `ℵ₁` contains all these sets. -/
theorem exists_graph (h : NoRepresentation) (T : Type) [TopologicalSpace T]
    (hA : IsAlexandroffSpace T) (h0 : T0Space T) (hw : topWeight T ≤ ℵ₁) :
    ∃ (A : Type) (g : A → ℕ → ℕ), #A ≤ ℵ₁ ∧ ∀ (X : Type) [TopologicalSpace X] [PartialOrder X]
      [Topology.IsUpperSet X] (e : X → T), IsEmbedding e → ∀ i : Graph A g → X,
        ¬ ∀ u v, i u ≤ i v ↔ u ≤ v := by
  obtain ⟨_, _⟩ := exists_order hA h0
  obtain ⟨A, g, hc, hg⟩ := h T (fun x y ↦ x ≤ y) (mk_le_of_topWeight hw)
  refine ⟨A, g, hc, fun X _ _ _ e he i hi ↦ hg (fun q ↦ e (i (.pt q))) (fun a ↦ e (i (.fn a)))
    fun n m a ↦ ?_⟩
  exact (isEmbedding_iff.1 he _ _).trans ((hi _ _).trans Graph.pt_le_fn)

theorem le_aleph_one : ℵ₀ ≤ ℵ₁ := Cardinal.aleph0_lt_aleph_one.le

theorem not_small (h : NoRepresentation) : ¬ GeorgiouUniversalAlexandroffT0SmallIndLeK := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  let _ : TopologicalSpace (Graph A g) := Topology.upperSet _
  obtain ⟨e, he⟩ := h5 (Graph A g) isAlexandroffSpace t0Space (topWeight_le (Graph.mk_le hA))
    (small_of_rank 1 _ Graph.rank (fun _ _ ↦ Graph.rank_lt) Graph.rank_le)
  exact hg _ e he id fun _ _ ↦ Iff.rfl

/-- The sets are contained in spaces of dimension one with full kernel. -/
theorem exists_full_graph {A : Type} (g : A → ℕ → ℕ) (hA : #A ≤ ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : PartialOrder X) (_ : Topology.IsUpperSet X)
      (i : Graph A g → X), topWeight X ≤ ℵ₁ ∧ SmallInductiveDimLe 1 X ∧
      (∀ n : ℕ, ExactSmallInd n X → ∀ x : X, SmallIndAtLe n X x ∧
        (n = 0 ∨ ¬ SmallIndAtLe (n - 1) X x)) ∧ ∀ u v, i u ≤ i v ↔ u ≤ v := by
  let _ : TopologicalSpace (Graph A g) := Topology.upperSet _
  obtain ⟨s, hs, hks, hcs⟩ := exists_height_of_small
    (small_of_rank 1 (Graph A g) Graph.rank (fun _ _ ↦ Graph.rank_lt) Graph.rank_le)
  let _ : TopologicalSpace (Fill (Graph A g) s 1) := Topology.upperSet _
  exact ⟨Fill (Graph A g) s 1, inferInstance, inferInstance, inferInstance, .old,
    topWeight_le (Fill.mk_le le_aleph_one (Graph.mk_le hA)),
    small_of_rank 1 _ Fill.rank (fun _ _ ↦ Fill.rank_lt hs) (Fill.rank_le hks),
    fun n hn ↦ full_kernel (fun _ _ ↦ Fill.rank_lt hs) (Fill.rank_le hks)
      (Fill.exists_chain hks hcs) n hn, fun _ _ ↦ Fill.old_le_old⟩

theorem not_full (h : NoRepresentation) :
    ¬ GeorgiouUniversalAlexandroffT0SmallIndFullKernel := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  obtain ⟨X, _, _, _, i, hw, hd, hk, hi⟩ := exists_full_graph g hA
  obtain ⟨e, he⟩ := h5 X isAlexandroffSpace t0Space hw hd hk
  exact hg X e he i hi

theorem not_dense (h : NoRepresentation) :
    ¬ GeorgiouUniversalAlexandroffT0SmallIndDenseKernel := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  obtain ⟨X, _, _, _, i, hw, hd, hk, hi⟩ := exists_full_graph g hA
  obtain ⟨e, he⟩ := h5 X isAlexandroffSpace t0Space hw hd fun n hn ↦ by
    exact dense_univ.mono fun x _ ↦ hk n hn x
  exact hg X e he i hi

/-- The sets are contained in sets with a least element. -/
theorem exists_bot_graph {A : Type} (g : A → ℕ → ℕ) (hA : #A ≤ ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : PartialOrder X) (_ : Topology.IsUpperSet X)
      (i : Graph A g → X) (b : X), topWeight X ≤ ℵ₁ ∧ (∀ x, b ≤ x) ∧
      ∀ u v, i u ≤ i v ↔ u ≤ v := by
  let _ : TopologicalSpace (WithBot (Graph A g)) := Topology.upperSet _
  refine ⟨WithBot (Graph A g), inferInstance, inferInstance, inferInstance, fun x ↦ x, ⊥,
    topWeight_le ?_, fun _ ↦ bot_le, fun _ _ ↦ WithBot.coe_le_coe⟩
  change #(Option (Graph A g)) ≤ ℵ₁
  rw [Cardinal.mk_option]
  exact Cardinal.add_le_of_le le_aleph_one (Graph.mk_le hA)
    (Cardinal.one_le_aleph0.trans le_aleph_one)

theorem not_covering (h : NoRepresentation) :
    ¬ GeorgiouUniversalAlexandroffT0CoveringDimLeK := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  obtain ⟨X, _, _, _, i, b, hw, hb, hi⟩ := exists_bot_graph g hA
  obtain ⟨e, he⟩ := h5 X isAlexandroffSpace t0Space hw (coveringDimLe hb 1)
  exact hg X e he i hi

theorem not_large (h : NoRepresentation) : ¬ GeorgiouUniversalAlexandroffT0LargeIndLeK := by
  intro H
  obtain ⟨T, _, h1, h2, h3, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  obtain ⟨X, _, _, _, i, b, hw, hb, hi⟩ := exists_bot_graph g hA
  obtain ⟨e, he⟩ := h5 X isAlexandroffSpace t0Space hw (largeInductiveDimLe hb 1)
  exact hg X e he i hi

theorem not_pair (h : NoRepresentation) :
    ¬ GeorgiouUniversalAlexandroffT0PairRelRDimLeK := by
  intro H
  obtain ⟨T, _, _, h1, h2, h3, -, h5⟩ := H 1 ℵ₁ le_aleph_one
  obtain ⟨A, g, hA, hg⟩ := exists_graph h T h1 h2 h3
  obtain ⟨X, _, _, _, i, b, hw, hb, hi⟩ := exists_bot_graph g hA
  obtain ⟨e, he, -⟩ := h5 X univ isAlexandroffSpace t0Space hw (relRDimLe hb 1)
  exact hg X e he i hi

/-! ### The independence results

The certificates are `Cardinals.gchConsistentWithZFC` for GCH and
`Forcing.CohenEvade.consistent` for the evasion principle. -/

/-- A statement which follows from GCH and is refuted by the evasion principle. -/
@[expose] noncomputable def split {P : Prop} (h : Cardinals.GCH.{0} → P)
    (h' : Hypothesis → ¬ P) : Forcing.SplitByConsistentHypotheses P where
  pos := Cardinals.GCH.{0}
  neg := Hypothesis
  posConsistent := Cardinals.gchConsistentWithZFC
  negConsistent := consistent
  of_pos := h
  not_of_neg := h'

/-- TBE-OP-4788: under GCH there are universal spaces for `ind ≤ k`. -/
theorem op4788_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0SmallIndLeK :=
  small_of_gch h

/-- TBE-OP-4788: the evasion principle refutes the existence of universal spaces for `ind ≤ k`. -/
theorem not_op4788 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0SmallIndLeK :=
  not_small (noRepresentation h)

/-- TBE-OP-4788: the existence of universal spaces for `ind ≤ k`
is independent of ZFC. -/
@[expose] noncomputable def op4788 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0SmallIndLeK :=
  split op4788_of_gch not_op4788

/-- TBE-OP-4787: under GCH there are universal spaces for `ind ≤ k` with full dimensional kernel. -/
theorem op4787_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0SmallIndFullKernel :=
  full_of_gch h

/-- TBE-OP-4787: the evasion principle refutes the existence of universal spaces for `ind ≤ k`
with full dimensional kernel. -/
theorem not_op4787 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0SmallIndFullKernel :=
  not_full (noRepresentation h)

/-- TBE-OP-4787: the existence of universal spaces for `ind ≤ k` with full dimensional kernel
is independent of ZFC. -/
@[expose] noncomputable def op4787 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0SmallIndFullKernel :=
  split op4787_of_gch not_op4787

/-- TBE-OP-4786: under GCH there are universal spaces for `ind ≤ k` with dense dimensional kernel.
-/
theorem op4786_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0SmallIndDenseKernel :=
  dense_of_gch h

/-- TBE-OP-4786: the evasion principle refutes the existence of universal spaces for `ind ≤ k`
with dense dimensional kernel. -/
theorem not_op4786 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0SmallIndDenseKernel :=
  not_dense (noRepresentation h)

/-- TBE-OP-4786: the existence of universal spaces for `ind ≤ k` with dense dimensional kernel
is independent of ZFC. -/
@[expose] noncomputable def op4786 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0SmallIndDenseKernel :=
  split op4786_of_gch not_op4786

/-- TBE-OP-4784: under GCH there are universal pairs for `r-dim(Q, X) ≤ k`. -/
theorem op4784_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0PairRelRDimLeK :=
  pair_of_gch h

/-- TBE-OP-4784: the evasion principle refutes the existence of universal pairs for `r-dim(Q, X) ≤
k`. -/
theorem not_op4784 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0PairRelRDimLeK :=
  not_pair (noRepresentation h)

/-- TBE-OP-4784: the existence of universal pairs for `r-dim(Q, X) ≤ k`
is independent of ZFC. -/
@[expose] noncomputable def op4784 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0PairRelRDimLeK :=
  split op4784_of_gch not_op4784

/-- TBE-OP-4783: under GCH there are universal spaces for `Ind ≤ k`. -/
theorem op4783_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0LargeIndLeK :=
  large_of_gch h

/-- TBE-OP-4783: the evasion principle refutes the existence of universal spaces for `Ind ≤ k`. -/
theorem not_op4783 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0LargeIndLeK :=
  not_large (noRepresentation h)

/-- TBE-OP-4783: the existence of universal spaces for `Ind ≤ k`
is independent of ZFC. -/
@[expose] noncomputable def op4783 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0LargeIndLeK :=
  split op4783_of_gch not_op4783

/-- TBE-OP-4781: under GCH there are universal spaces for `dim ≤ k`. -/
theorem op4781_of_gch (h : Cardinals.GCH.{0}) : GeorgiouUniversalAlexandroffT0CoveringDimLeK :=
  covering_of_gch h

/-- TBE-OP-4781: the evasion principle refutes the existence of universal spaces for `dim ≤ k`. -/
theorem not_op4781 (h : Hypothesis) : ¬ GeorgiouUniversalAlexandroffT0CoveringDimLeK :=
  not_covering (noRepresentation h)

/-- TBE-OP-4781: the existence of universal spaces for `dim ≤ k`
is independent of ZFC. -/
@[expose] noncomputable def op4781 :
    Forcing.SplitByConsistentHypotheses GeorgiouUniversalAlexandroffT0CoveringDimLeK :=
  split op4781_of_gch not_op4781

end TopologyByExample.OpenProblems.Resolved.AlexandroffUniversal
