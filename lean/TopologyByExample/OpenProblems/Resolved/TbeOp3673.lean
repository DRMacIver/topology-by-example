/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.DistributivityCompactum
public import TopologyByExample.Forcing.Mathias.Model
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.JointProfiles.StrongPPoint
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyInternal
import all TopologyByExample.Forcing.JointProfiles.MathiasTowers
import TopologyByExample.Forcing.JointProfiles.TowerMathias
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import all TopologyByExample.OpenProblems.Resolved.RemainderNovakCover
import TopologyByExample.Theorems.SparseTwin083

/-!
# A strict drop of the weak Novák number for the square of the remainder

It is consistent that `wn(ℕ* × ℕ*) < wn(ℕ*)`, where `wn` is the least size of a family of nowhere
dense sets with dense union. This holds in the Mathias model, where the distributivity number of
`𝒫(ω)/fin` is `ℵ₂` and the one of its square is `ℵ₁`. That calculation is due to Shelah and Spinas,
*The distributivity numbers of P(ω)/fin and its square*. The argument for the square given here is
a different one.

A relation on `ℕ` is a spread if each number is a coordinate of only finitely many pairs with a
small coordinate. Let `m` be a Mathias real over a model `V` of CH.

* Each infinite set in `V[m]` meets infinitely often the image of `m` under some spread relation of
  `V`. This follows from pure decision and fusion (`caught`).
* The complements of these images contain a free tower of length `ω₁` (`exists_tower`). The rest of
  the iteration keeps it free, so the first point holds for all infinite sets in the last model.
* The set `m` is not split by the sets of `V`.

So the relations in the Mathias model form a well-ordered family of layers of size `ℵ₁`, with such
a real for the layers below each stage (`Layered`, `layered_mathias`). In every model of this kind
the square is not `ℵ₂`-distributive (`Layered.drop`). For spread relations `r` and `s`, the pairs
`(a, b)` for which only finitely many `k` are related by `r` to a member of `a` and by `s` to a
member of `b` are dense. Refine `ω₁` times and take a pair below all chosen pairs. Both of its
coordinates meet images of the same real `m` under relations of earlier layers. Then `m` is almost
contained in two sets with finite intersection, a contradiction.

The passage from distributivity to the weak Novák numbers was written by Codex (OpenAI's AI model)
under the direction of Deklan Webster, and so was the lower bound for one coordinate. The latter
adapts the Miller grouping proofs in `StageGrouping` and `GroupingIterands`, written by Claude
(Anthropic's AI model) and Codex under the direction of David R. MacIver. The construction of the
tower and the step at a stage adapt `IteratedStrongPPoint` and `TowerMathias`, written by Claude
under the direction of David R. MacIver.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Set Cardinal

section Chain

variable {P I : Type*} [Preorder P] [LinearOrder I] [WellFoundedLT I]

/-- A set of conditions which is closed downwards and dense. -/
private def OpenDense (U : Set P) : Prop := IsLowerSet U ∧ ∀ p, ∃ q ≤ p, q ∈ U

/-- Suppose that `ω₁` open dense sets always have a common member below each condition. If each
index has a larger one to which it is densely related, then some condition relates all pairs of
an increasing chain of indices of length `ω₁`. The members of the chain are computed from a
condition, and they are made stable by minimality. -/
private theorem exists_chain
    (hdist : ∀ U : OmegaOne → Set P, (∀ i, OpenDense (U i)) → ∀ p, ∃ q ≤ p, ∀ i, q ∈ U i)
    (hub : ∀ i : OmegaOne, ∀ g : Iio i → I, ∃ β, ∀ j, g j ≤ β) {W : I → I → P → Prop}
    (hW : ∀ α β, IsLowerSet {p | W α β p}) (hmono : ∀ α β γ p, β ≤ γ → W α β p → W α γ p)
    (hd : ∀ α p, ∃ q ≤ p, ∃ β, α < β ∧ W α β q) (p₀ : P) :
    ∃ p, ∃ g : OmegaOne → I, StrictMono g ∧ ∀ i j, i < j → W (g i) (g j) p := by
  classical
  let Dec (α : I) (p : P) : Prop := ∃ β, α < β ∧ W α β p
  have hDec {α p q} (h : q ≤ p) : Dec α p → Dec α q := fun ⟨β, hβ, hw⟩ ↦ ⟨β, hβ, hW α β h hw⟩
  have hs (α : I) (p : P) : ∃ β, Dec α p → (α < β ∧ W α β p) ∧ ∀ γ, α < γ → W α γ p → β ≤ γ := by
    by_cases h : Dec α p
    · obtain ⟨β, hβ, hm⟩ := WellFounded.has_min (wellFounded_lt (α := I)) {β | α < β ∧ W α β p} h
      exact ⟨β, fun _ ↦ ⟨hβ, fun γ h1 h2 ↦ not_lt.mp (hm γ ⟨h1, h2⟩)⟩⟩
    · exact ⟨α, fun h' ↦ (h h').elim⟩
  choose h hh using hs
  choose ub hub using hub
  let g (p : P) : OmegaOne → I :=
    (wellFounded_lt (α := OmegaOne)).fix fun i f ↦ ub i fun j ↦ h (f j j.property) p
  have hg (p i) : g p i = ub i fun j ↦ h (g p j) p := WellFounded.fix_eq _ _ _
  let H (α : I) (p : P) : Prop := Dec α p ∧ ∀ q ≤ p, h α q = h α p
  have hHl {α p q} (hq : q ≤ p) (hp : H α p) : H α q :=
    ⟨hDec hq hp.1, fun r hr ↦ (hp.2 r (hr.trans hq)).trans (hp.2 q hq).symm⟩
  have hHd (α p) : ∃ q ≤ p, H α q := by
    obtain ⟨q, hq, hdq⟩ := hd α p
    obtain ⟨_, ⟨r, hr, rfl⟩, hm⟩ := WellFounded.has_min (wellFounded_lt (α := I))
      (h α '' Iic q) ⟨_, q, le_refl q, rfl⟩
    refine ⟨r, hr.trans hq, hDec hr hdq, fun s hs ↦ ?_⟩
    have h1 := hh α r (hDec hr hdq)
    refine le_antisymm ?_ (not_lt.mp (hm _ ⟨s, le_trans hs hr, rfl⟩))
    exact (hh α s (hDec (hs.trans hr) hdq)).2 _ h1.1.1 (hW _ _ hs h1.1.2)
  let V (i : OmegaOne) : Set P := {p | (∀ q ≤ p, g q i = g p i) ∧ H (g p i) p}
  have hV (i) : OpenDense (V i) := by
    induction i using (wellFounded_lt (α := OmegaOne)).induction with
    | _ i ih =>
    refine ⟨fun p q hq hp ↦ ⟨fun r hr ↦ (hp.1 r (hr.trans hq)).trans (hp.1 q hq).symm, ?_⟩,
      fun p ↦ ?_⟩
    · rw [hp.1 q hq]
      exact hHl hq hp.2
    obtain ⟨q, hq, hqV⟩ := hdist (fun j ↦ if j < i then V j else univ) (fun j ↦ by
      split_ifs with hj
      · exact ih j hj
      · exact ⟨fun _ _ _ _ ↦ trivial, fun p ↦ ⟨p, le_refl p, trivial⟩⟩) p
    have hqV (j) (hj : j < i) : q ∈ V j := by simpa [hj] using hqV j
    have hst (r) (hr : r ≤ q) : g r i = g q i := by
      rw [hg, hg]
      congr 1
      funext j
      rw [(hqV j j.property).1 r hr, (hqV j j.property).2.2 r hr]
    obtain ⟨r, hr, hH⟩ := hHd (g q i) q
    exact ⟨r, hr.trans hq, fun s hs ↦ (hst s (hs.trans hr)).trans (hst r hr).symm,
      (hst r hr).symm ▸ hH⟩
  obtain ⟨p, -, hp⟩ := hdist V hV p₀
  have hstep (i) := (hh _ p (hp i).2.1).1
  have hle {i j} (hij : i < j) : h (g p i) p ≤ g p j := by
    rw [hg p j]
    exact hub j (fun j ↦ h (g p j) p) ⟨i, hij⟩
  exact ⟨p, g p, fun i j hij ↦ (hstep i).1.trans_le (hle hij),
    fun i j hij ↦ hmono _ _ _ _ (hle hij) (hstep i).2⟩

end Chain

section Spread

/-- Only finitely many pairs of the relation have a small coordinate. -/
@[expose] public def Spread (r : Set (ℕ × ℕ)) : Prop :=
  ∀ n, ∃ b, ∀ k j, (k, j) ∈ r → k ≤ n ∨ j ≤ n → k ≤ b ∧ j ≤ b

/-- The numbers related to a member of `a`. -/
@[expose] public def Hit (r : Set (ℕ × ℕ)) (a : Set ℕ) : Set ℕ := {k | ∃ j ∈ a, (k, j) ∈ r}

/-- The row of a relation at zero. -/
@[expose] public def row (r : Set (ℕ × ℕ)) : Set ℕ := {j | (0, j) ∈ r}

private theorem Spread.hit_finite {r : Set (ℕ × ℕ)} (h : Spread r) {a : Set ℕ} (ha : a.Finite) :
    (Hit r a).Finite := by
  obtain ⟨n, hn⟩ := ha.bddAbove
  obtain ⟨b, hb⟩ := h n
  exact (finite_Iic b).subset fun k ⟨j, hj, hk⟩ ↦ (hb k j hk (.inr (hn hj))).1

private theorem Spread.range_finite {r : Set (ℕ × ℕ)} (h : Spread r) {a : Set ℕ} (ha : a.Finite) :
    {j | ∃ k ∈ a, (k, j) ∈ r}.Finite := by
  obtain ⟨n, hn⟩ := ha.bddAbove
  obtain ⟨b, hb⟩ := h n
  exact (finite_Iic b).subset fun j ⟨k, hj, hk⟩ ↦ (hb k j hk (.inl (hn hj))).2

private theorem Spread.hit_almost {r : Set (ℕ × ℕ)} (h : Spread r) {a b : Set ℕ} (hab : a ⊆* b) :
    Hit r a ⊆* Hit r b :=
  (h.hit_finite hab).subset fun _ ⟨⟨j, hj, hk⟩, hn⟩ ↦
    ⟨j, ⟨hj, fun hb ↦ hn ⟨j, hb, hk⟩⟩, hk⟩

/-- Two infinite sets can be thinned out so that they meet the finite sets given by two spread
relations at almost disjoint sets of indices. -/
private theorem exists_disjoint_hits {r s : Set (ℕ × ℕ)} (hr : Spread r) (hs : Spread s)
    {A B : Set ℕ} (hA : A.Infinite) (hB : B.Infinite) :
    ∃ a ⊆ A, ∃ b ⊆ B, a.Infinite ∧ b.Infinite ∧ Disjoint (Hit r a) (Hit s b) := by
  -- Choose the members of the two sets in turn.
  have step (p : ℕ × ℕ) : ∃ q : ℕ × ℕ, q.1 ∈ A ∧ q.2 ∈ B ∧ p.1 < q.1 ∧ p.2 < q.2 ∧
      (∀ j ≤ p.2, Disjoint (Hit r {q.1}) (Hit s {j})) ∧
      ∀ j ≤ q.1, Disjoint (Hit r {j}) (Hit s {q.2}) := by
    have key {r s : Set (ℕ × ℕ)} (hr : Spread r) (hs : Spread s) {A : Set ℕ} (hA : A.Infinite)
        (m n : ℕ) : ∃ q ∈ A, n < q ∧ ∀ j ≤ m, Disjoint (Hit r {q}) (Hit s {j}) := by
      have hf := hr.range_finite (hs.hit_finite (finite_Iic m))
      obtain ⟨c, hc⟩ := hf.bddAbove
      obtain ⟨q, hq, hqn⟩ := hA.exists_gt (max n c)
      refine ⟨q, hq, (le_max_left _ _).trans_lt hqn, fun j hj ↦ disjoint_left.mpr ?_⟩
      rintro k ⟨_, rfl, hk⟩ ⟨_, rfl, hk'⟩
      exact ((le_max_right _ _).trans_lt hqn).not_ge (hc ⟨k, ⟨_, hj, hk'⟩, hk⟩)
    obtain ⟨u, hu, hpu, hu'⟩ := key hr hs hA p.2 p.1
    obtain ⟨v, hv, hpv, hv'⟩ := key hs hr hB u p.2
    exact ⟨(u, v), hu, hv, hpu, hpv, hu', fun j hj ↦ (hv' j hj).symm⟩
  choose F hF using step
  let q (n : ℕ) : ℕ × ℕ := F^[n + 1] (0, 0)
  have hq (n) : q (n + 1) = F (q n) := Function.iterate_succ_apply' _ _ _
  have hqm (n) : ∃ p, q n = F p := ⟨_, Function.iterate_succ_apply' _ _ _⟩
  have h1 : StrictMono fun n ↦ (q n).1 := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hq]; exact (hF _).2.2.1
  have h2 : StrictMono fun n ↦ (q n).2 := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hq]; exact (hF _).2.2.2.1
  refine ⟨range fun n ↦ (q n).1, ?_, range fun n ↦ (q n).2, ?_, infinite_range_of_injective
    h1.injective, infinite_range_of_injective h2.injective, disjoint_left.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    obtain ⟨p, hp⟩ := hqm n
    change (q n).1 ∈ A
    exact hp ▸ (hF p).1
  · rintro _ ⟨n, rfl⟩
    obtain ⟨p, hp⟩ := hqm n
    change (q n).2 ∈ B
    exact hp ▸ (hF p).2.1
  · rintro k ⟨_, ⟨m, rfl⟩, hm⟩ ⟨_, ⟨n, rfl⟩, hn⟩
    rcases le_or_gt m n with h | h
    · obtain ⟨p, hp⟩ := hqm n
      refine disjoint_left.mp ((hF p).2.2.2.2.2 (q m).1 (hp ▸ h1.monotone h)) ⟨_, rfl, hm⟩ ?_
      exact ⟨_, rfl, by rw [← hp]; exact hn⟩
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h.ne_bot
      refine disjoint_left.mp ((hF (q m)).2.2.2.2.1 (q n).2 (h2.monotone (Nat.le_of_lt_succ h)))
        ⟨_, rfl, ?_⟩ ⟨_, rfl, hn⟩
      rw [← hq]
      exact hm

end Spread

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Set Cardinal

/-- The set `m` is almost contained in or almost disjoint from the sets of indices computed from
two members of a set in `𝒟`, and each infinite set of numbers meets infinitely often the values
at `m` of some spread relation from `𝒟`. -/
@[expose] public def Reads (𝒟 : Set (Set (Set (ℕ × ℕ)))) (m : Set ℕ) : Prop :=
  m.Infinite ∧ (∀ C ∈ 𝒟, ∀ r ∈ C, ∀ s ∈ C, m ⊆* Hit r (row s) ∨ (m ∩ Hit r (row s)).Finite) ∧
    ∀ x : Set ℕ, x.Infinite → ∃ C ∈ 𝒟, ∃ r ∈ C,
      Spread r ∧ {j | j ∈ x ∧ ∃ k ∈ m, (k, j) ∈ r}.Infinite

/-- The relations on the natural numbers form a well-ordered increasing union of sets of size at
most `ℵ₁`. Each subfamily of size at most `ℵ₁` is strictly bounded, and for each such subfamily
in which countable subfamilies are strictly bounded there is a set which reads it. -/
@[expose] public def Layered : Prop :=
  ∃ 𝒞 : Set (Set (Set (ℕ × ℕ))), (∀ C ∈ 𝒞, #C ≤ ℵ₁) ∧ (∀ r, ∃ C ∈ 𝒞, r ∈ C) ∧
    (∀ 𝒟 ⊆ 𝒞, 𝒟.Nonempty → ∃ D ∈ 𝒟, ∀ E ∈ 𝒟, D ⊆ E) ∧
    (∀ 𝒟 ⊆ 𝒞, #𝒟 ≤ ℵ₁ → ∃ C ∈ 𝒞, ∀ D ∈ 𝒟, D ⊆ C ∧ D ≠ C) ∧
    ∀ 𝒟 ⊆ 𝒞, #𝒟 ≤ ℵ₁ → (∀ ℰ ⊆ 𝒟, ℰ.Countable → ∃ D ∈ 𝒟, ∀ E ∈ ℰ, E ⊆ D ∧ E ≠ D) →
      ∃ m, Reads 𝒟 m

/-- Pairs of infinite sets of natural numbers. -/
private structure Pair where
  left : Set ℕ
  right : Set ℕ
  left_inf : left.Infinite
  right_inf : right.Infinite

private instance : Preorder Pair where
  le p q := p.left ⊆* q.left ∧ p.right ⊆* q.right
  le_refl p := ⟨by simp [AlmostSubset], by simp [AlmostSubset]⟩
  le_trans p q r h h' := by
    have key {a b c : Set ℕ} (h : a ⊆* b) (h' : b ⊆* c) : a ⊆* c :=
      (h.union h').subset fun x ⟨hx, hn⟩ ↦ by
        by_cases hb : x ∈ b
        · exact .inr ⟨hb, hn⟩
        · exact .inl ⟨hx, hb⟩
    exact ⟨key h.1 h'.1, key h.2 h'.2⟩

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

private theorem exists_enum {α : Type} [Nonempty α] (h : #α ≤ ℵ₁) :
    ∃ f : OmegaOne → α, Function.Surjective f := by
  rw [← mk_omegaOne] at h
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- **The combinatorial part.** If the relations on the natural numbers are layered in this way,
then `ω₁` open dense families of pairs need not have a common member below a given pair. -/
private theorem Layered.exists_dense (h : Layered) :
    ∃ U : OmegaOne → Set Pair, (∀ i, OpenDense (U i)) ∧ ∃ p, ∀ q ≤ p, ∃ i, q ∉ U i := by
  classical
  obtain ⟨𝒞, hsmall, hcov, hwo, hub, hread⟩ := h
  by_contra! hdist
  -- The layers form a well-order.
  have htot (C D : 𝒞) : C ≤ D ∨ D ≤ C := by
    obtain ⟨E, hE, h⟩ := hwo {C.val, D.val} (by
      rintro _ (rfl | rfl)
      · exact C.property
      · exact D.property) ⟨_, .inl rfl⟩
    rcases hE with rfl | rfl
    · exact .inl (h _ (.inr rfl))
    · exact .inr (h _ (.inl rfl))
  let _ : LinearOrder 𝒞 :=
    { (inferInstance : PartialOrder 𝒞) with le_total := htot, toDecidableLE := Classical.decRel _ }
  have hwf : WellFounded fun x y : 𝒞 ↦ x < y := by
    refine WellFounded.wellFounded_iff_has_min.mpr fun S ⟨C, hC⟩ ↦ ?_
    obtain ⟨_, ⟨D, hD, rfl⟩, h⟩ := hwo (Subtype.val '' S) (by
      rintro _ ⟨D, -, rfl⟩
      exact D.property) ⟨_, C, hC, rfl⟩
    exact ⟨D, hD, fun E hE hlt ↦ hlt.not_ge (h _ ⟨E, hE, rfl⟩)⟩
  have : WellFoundedLT 𝒞 := ⟨fun a ↦ hwf.apply a⟩
  have hbd {ι : Type} (g : ι → 𝒞) (hι : #ι ≤ ℵ₁) : ∃ β, ∀ i, g i < β := by
    obtain ⟨C, hC, h⟩ := hub (range fun i ↦ (g i).val) (by
      rintro _ ⟨i, rfl⟩
      exact (g i).property) (mk_range_le.trans hι)
    exact ⟨⟨C, hC⟩, fun i ↦ lt_of_le_of_ne (h _ ⟨i, rfl⟩).1
      fun he ↦ (h _ ⟨i, rfl⟩).2 (congrArg Subtype.val he)⟩
  let W (α β : 𝒞) (p : Pair) : Prop := ∀ r ∈ α.val, ∀ s ∈ α.val, Spread r → Spread s →
    ∃ a ∈ β.val, ∃ b ∈ β.val, p.left ⊆* row a ∧ p.right ⊆* row b ∧
      (Hit r (row a) ∩ Hit s (row b)).Finite
  obtain ⟨p, g, hg, hW⟩ := exists_chain hdist (I := 𝒞) (W := W)
    (fun i g ↦ let ⟨β, h⟩ := hbd g ((mk_set_le _).trans mk_omegaOne.le)
      ⟨β, fun j ↦ (h j).le⟩)
    (fun α β p q hq hp r hr s hs hr' hs' ↦ by
      obtain ⟨a, ha, b, hb, h1, h2, h3⟩ := hp r hr s hs hr' hs'
      have hqa : q ≤ ⟨p.left, p.right, p.left_inf, p.right_inf⟩ := hq
      exact ⟨a, ha, b, hb, (hq.1.union h1).subset fun x ⟨hx, hn⟩ ↦ by
        by_cases hb : x ∈ p.left
        · exact .inr ⟨hb, hn⟩
        · exact .inl ⟨hx, hb⟩, (hq.2.union h2).subset fun x ⟨hx, hn⟩ ↦ by
        by_cases hb : x ∈ p.right
        · exact .inr ⟨hb, hn⟩
        · exact .inl ⟨hx, hb⟩, h3⟩)
    (fun α β γ p hβγ h r hr s hs hr' hs' ↦ by
      obtain ⟨a, ha, b, hb, h⟩ := h r hr s hs hr' hs'
      exact ⟨a, hβγ ha, b, hβγ hb, h⟩)
    (fun α p ↦ by
      -- Meet the requirements for all pairs of relations from one layer.
      let T := {rs : Set (ℕ × ℕ) × Set (ℕ × ℕ) // rs.1 ∈ α.val ∧ rs.2 ∈ α.val ∧
        Spread rs.1 ∧ Spread rs.2}
      obtain ⟨q, hq, hall⟩ : ∃ q ≤ p, ∀ t : T,
          (Hit t.val.1 q.left ∩ Hit t.val.2 q.right).Finite := by
        by_cases hT : Nonempty T
        swap
        · exact ⟨p, le_refl p, fun t ↦ (hT ⟨t⟩).elim⟩
        obtain ⟨e, he⟩ : ∃ f : OmegaOne → T, Function.Surjective f := by
          refine exists_enum ?_
          have hc := hsmall _ α.property
          have h1 : #T ≤ #(α.val × α.val) := mk_le_of_injective
            (f := fun t : T ↦ (⟨_, t.property.1⟩, ⟨_, t.property.2.1⟩)) fun s t h ↦ by
              simp only [Prod.mk.injEq, Subtype.mk.injEq] at h
              exact Subtype.ext (Prod.ext h.1 h.2)
          have h2 : #(α.val × α.val) ≤ ℵ₁ := by
            rw [mk_prod]
            simp only [lift_id]
            exact (mul_le_mul' hc hc).trans (mul_eq_self (aleph0_le_aleph 1)).le
          exact h1.trans h2
        have hU (i) : OpenDense {q : Pair | (Hit (e i).val.1 q.left ∩
            Hit (e i).val.2 q.right).Finite} := by
          refine ⟨fun q q' hq h ↦ ?_, fun q ↦ ?_⟩
          · have h1 := (e i).property.2.2.1.hit_almost hq.1
            have h2 := (e i).property.2.2.2.hit_almost hq.2
            refine ((h1.union h2).union h).subset fun k ⟨hk, hk'⟩ ↦ ?_
            by_cases h1 : k ∈ Hit (e i).val.1 q.left
            · by_cases h2 : k ∈ Hit (e i).val.2 q.right
              · exact .inr ⟨h1, h2⟩
              · exact .inl (.inr ⟨hk', h2⟩)
            · exact .inl (.inl ⟨hk, h1⟩)
          · obtain ⟨a, ha, b, hb, hai, hbi, h⟩ := exists_disjoint_hits (e i).property.2.2.1
              (e i).property.2.2.2 q.left_inf q.right_inf
            refine ⟨⟨a, b, hai, hbi⟩, ⟨?_, ?_⟩, ?_⟩
            · simp [AlmostSubset, sdiff_eq_empty.mpr ha]
            · simp [AlmostSubset, sdiff_eq_empty.mpr hb]
            · simp [h.inter_eq]
        obtain ⟨q, hq, h⟩ := hdist _ hU p
        refine ⟨q, hq, fun t ↦ ?_⟩
        obtain ⟨i, rfl⟩ := he t
        exact h i
      let c (a : Set ℕ) : Set (ℕ × ℕ) := {x | x.1 = 0 ∧ x.2 ∈ a}
      have hc (a) : row (c a) = a := by ext; simp [row, c]
      obtain ⟨C, hC, h1⟩ := hcov (c q.left)
      obtain ⟨D, hD, h2⟩ := hcov (c q.right)
      obtain ⟨β, hβ⟩ := hbd
        (fun i : Fin 3 ↦ if i = 0 then α else if i = 1 then ⟨C, hC⟩ else ⟨D, hD⟩)
        (mk_le_aleph0.trans (aleph0_le_aleph 1))
      refine ⟨q, hq, β, by simpa using hβ 0, fun r hr s hs hr' hs' ↦ ⟨c q.left, ?_, c q.right, ?_,
        ?_, ?_, ?_⟩⟩
      · have : (⟨C, hC⟩ : 𝒞) < β := by simpa using hβ 1
        exact this.le h1
      · have : (⟨D, hD⟩ : 𝒞) < β := by simpa using hβ 2
        exact this.le h2
      · simp [hc, AlmostSubset]
      · simp [hc, AlmostSubset]
      · rw [hc, hc]
        exact hall ⟨(r, s), hr, hs, hr', hs'⟩) ⟨univ, univ, infinite_univ, infinite_univ⟩
  -- A set which reads the chain gives a contradiction.
  obtain ⟨m, hm, hhom, hcatch⟩ := hread (range fun i ↦ (g i).val) (by
    rintro _ ⟨i, rfl⟩
    exact (g i).property) (mk_range_le.trans mk_omegaOne.le) fun ℰ hℰ hc ↦ by
      have : ∃ S : Set OmegaOne, S.Countable ∧ ℰ ⊆ (fun i ↦ (g i).val) '' S := by
        choose! f hf using hℰ
        exact ⟨f '' ℰ, hc.image f, fun E hE ↦ ⟨_, mem_image_of_mem f hE, hf hE⟩⟩
      obtain ⟨S, hS, hs⟩ := this
      obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable hS
      obtain ⟨e, he⟩ := exists_gt d
      refine ⟨_, ⟨e, rfl⟩, fun E hE ↦ ?_⟩
      obtain ⟨i, hi, rfl⟩ := hs hE
      have := hg ((hd hi).trans_lt he)
      exact ⟨this.le, fun h ↦ this.ne (Subtype.ext h)⟩
  obtain ⟨_, ⟨i, rfl⟩, r, hr, hrs, hri⟩ := hcatch _ p.left_inf
  obtain ⟨_, ⟨j, rfl⟩, s, hs, hss, hsi⟩ := hcatch _ p.right_inf
  obtain ⟨k, hk⟩ := exists_gt (max i j)
  obtain ⟨l, hl⟩ := exists_gt k
  have hr' : r ∈ (g k).val := (hg.monotone ((le_max_left _ _).trans hk.le)) hr
  have hs' : s ∈ (g k).val := (hg.monotone ((le_max_right _ _).trans hk.le)) hs
  obtain ⟨a, ha, b, hb, hpa, hpb, hfin⟩ := hW k l hl r hr' s hs' hrs hss
  have key {r a x} (hrs : Spread r) (hr : r ∈ (g l).val) (ha : a ∈ (g l).val)
      (hx : x ⊆* row a) (hi : {j | j ∈ x ∧ ∃ k ∈ m, (k, j) ∈ r}.Infinite) :
      m ⊆* Hit r (row a) := by
    refine (hhom _ ⟨l, rfl⟩ r hr a ha).resolve_right fun hf ↦ hi ?_
    refine (hx.union (hrs.range_finite hf)).subset fun j ⟨hj, k, hk, hkj⟩ ↦ ?_
    by_cases h : j ∈ row a
    · exact .inr ⟨k, ⟨hk, j, h, hkj⟩, hkj⟩
    · exact .inl ⟨hj, h⟩
  have hkl := (hg hl).le
  have h1 := key hrs (hkl hr') ha hpa hri
  have h2 := key hss (hkl hs') hb hpb hsi
  refine hm (((h1.union h2).union hfin).subset fun x hx ↦ ?_)
  by_cases hx1 : x ∈ Hit r (row a)
  · by_cases hx2 : x ∈ Hit s (row b)
    · exact .inr ⟨hx1, hx2⟩
    · exact .inl (.inr ⟨hx, hx2⟩)
  · exact .inl (.inl ⟨hx, hx1⟩)

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Set Cardinal Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open CardinalCharacteristics Opit1SetTheoretic RemainderStars

private abbrev Rem := BetaNatRemainder
private abbrev X := Rem × Rem

private theorem lower {S : Set (Set Rem)} (hs : ∀ N ∈ S, IsNowhereDense N)
    (hd : Dense (⋃₀ S)) : distributivityNumber ≤ #S := by
  let D (N : Set Rem) := {A : Set ℕ | A.Infinite ∧ Disjoint (star A) (closure N)}
  refine le_trans (b := #(D '' S)) (csInf_le' ⟨_, ?_, ⟨univ, infinite_univ, ?_⟩, rfl⟩)
    mk_image_le
  · rintro _ ⟨N, hn, rfl⟩
    refine ⟨fun _ h ↦ h.1, fun A h B hb hba ↦
      ⟨hb, h.2.mono_left (star_subset_iff.mpr hba)⟩, fun Y hy ↦ ?_⟩
    have he := RemainderNovakCover.denseOutside (hs N hn)
    obtain ⟨u, hu, hv⟩ := he.inter_open_nonempty _ (isClopen_star Y).isOpen (star_nonempty hy)
    obtain ⟨A, ha, hsub⟩ := exists_star_subset isClosed_closure.isOpen_compl hv
    refine ⟨Y ∩ A, ⟨infinite_of_mem (Filter.inter_mem hu ha), ?_⟩, inter_subset_left⟩
    rw [star_inter]
    exact disjoint_compl_left.mono (inter_subset_right.trans hsub) Subset.rfl
  · intro A _ ha
    obtain ⟨u, hu, N, hn, hv⟩ := hd.inter_open_nonempty _ (isClopen_star A).isOpen
      (star_nonempty ha)
    exact ⟨_, mem_image_of_mem D hn, fun h ↦ disjoint_left.mp h.2 hu (subset_closure hv)⟩

private def Candidate (D : OmegaOne → Set (Set X)) (a : OmegaOne)
    (f : ∀ b, b < a → Set (Set X)) : Set (Set X) :=
  {U | IsOpen U ∧ U.Nonempty ∧ U ∈ D a ∧ ∀ b (h : b < a), ∃ V ∈ f b h, U ⊆ V}

private theorem levels (D : OmegaOne → Set (Set X))
    (hd : ∀ i U, IsOpen U → U.Nonempty → ∃ V ∈ D i, IsOpen V ∧ V.Nonempty ∧ V ⊆ U) :
    ∃ M : OmegaOne → Set (Set X), ∀ a,
      M a ⊆ Candidate D a (fun b _ ↦ M b) ∧ (M a).PairwiseDisjoint id ∧ Dense (⋃₀ M a) := by
  classical
  let F (a : OmegaOne) (f : ∀ b, b < a → Set (Set X)) :=
    (exists_maximal_disjoint_subfamily (Candidate D a f)).choose
  let M := (wellFounded_lt (α := OmegaOne)).fix F
  have spec (a : OmegaOne) : M a ⊆ Candidate D a (fun b _ ↦ M b) ∧
      (M a).PairwiseDisjoint id ∧ ∀ U ∈ Candidate D a (fun b _ ↦ M b),
        (∀ V ∈ M a, Disjoint U V) → U ∈ M a := by
    have he : M a = F a fun b _ ↦ M b := wellFounded_lt.fix_eq F a
    rw [he]
    exact (exists_maximal_disjoint_subfamily _).choose_spec
  refine ⟨M, fun a ↦ ⟨(spec a).1, (spec a).2.1, ?_⟩⟩
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | _ a ih =>
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have ho (b : Iio a) : IsOpen (⋃₀ M b) :=
    isOpen_sUnion fun _ h ↦ ((spec _).1 h).1
  rw [dense_iff_inter_open]
  intro U hu hne
  obtain ⟨x, hx, he⟩ :=
    (dense_iInter_of_isOpen ho (fun b ↦ ih b b.property)).inter_open_nonempty U hu hne
  choose V hv hxv using fun b : Iio a ↦ mem_sUnion.mp (mem_iInter.mp he b)
  let W := U ∩ ⋂ b, V b
  have hw : W.Nonempty := ⟨x, hx, mem_iInter.mpr hxv⟩
  have hg : IsGδ W := hu.isGδ.inter (IsGδ.iInter_of_isOpen fun b ↦ ((spec _).1 (hv b)).1)
  obtain ⟨Z, hz, hzo, ⟨z, hzm⟩, hzs⟩ := hd a _ isOpen_interior
    (RemainderNovakCover.square _ hg hw)
  have hs : Z ⊆ W := hzs.trans interior_subset
  have hc : Z ∈ Candidate D a (fun b _ ↦ M b) :=
    ⟨hzo, ⟨z, hzm⟩, hz, fun b h ↦
      ⟨V ⟨b, h⟩, hv ⟨b, h⟩, fun _ hy ↦ mem_iInter.mp (hs hy).2 ⟨b, h⟩⟩⟩
  by_contra hn
  have hm := (spec a).2.2 _ hc fun A ha ↦ disjoint_left.mpr fun y hy hy' ↦
    hn ⟨y, (hs hy).1, mem_sUnion.mpr ⟨A, ha, hy'⟩⟩
  exact hn ⟨z, (hs hzm).1, mem_sUnion.mpr ⟨Z, hm, hzm⟩⟩

private theorem upper (D : OmegaOne → Set (Set X))
    (hd : ∀ i U, IsOpen U → U.Nonempty → ∃ V ∈ D i, IsOpen V ∧ V.Nonempty ∧ V ⊆ U)
    (hn : ∀ U, IsOpen U → U.Nonempty → ∃ i, ∀ V ∈ D i, ¬ U ⊆ V) :
    ∃ S : Set (Set X), (∀ N ∈ S, IsNowhereDense N) ∧ Dense (⋃₀ S) ∧ #S ≤ ℵ₁ := by
  classical
  obtain ⟨M, hm⟩ := levels D hd
  have ho (a : OmegaOne) : IsOpen (⋃₀ M a) := isOpen_sUnion fun _ h ↦ ((hm a).1 h).1
  refine ⟨range fun a ↦ (⋃₀ M a)ᶜ, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact (isClosed_isNowhereDense_iff_compl.mpr
      (by rw [compl_compl]; exact ⟨ho a, (hm a).2.2⟩)).2
  · rw [dense_iff_inter_open]
    rintro U hu ⟨⟨x, y⟩, hxy⟩
    by_contra h
    obtain ⟨A, B, ha, hb, hx, hy, hab⟩ := isOpen_prod_iff.mp hu _ _ hxy
    obtain ⟨C, hc, hxc, hca⟩ := exists_isClopen_subset ha hx
    obtain ⟨E, he, hye, heb⟩ := exists_isClopen_subset hb hy
    let K := C ×ˢ E
    have hko : IsOpen K := hc.isOpen.prod he.isOpen
    have hkc : IsCompact K := hc.isClosed.isCompact.prod he.isClosed.isCompact
    have hku : K ⊆ U := (Set.prod_mono hca heb).trans hab
    have cov (a : OmegaOne) : K ⊆ ⋃₀ M a := by
      intro z hz
      by_contra hze
      exact h ⟨z, hku hz, mem_sUnion.mpr ⟨_, mem_range_self a, hze⟩⟩
    choose V hv hxv using fun a ↦ mem_sUnion.mp (cov a (show (x, y) ∈ K from ⟨hxc, hye⟩))
    have unique {a : OmegaOne} {P Q : Set X} (hp : P ∈ M a) (hq : Q ∈ M a)
        {z : X} (hz : z ∈ P) (hz' : z ∈ Q) : P = Q := by
      by_contra hne
      exact disjoint_left.mp ((hm a).2.1 hp hq hne) hz hz'
    have ref {a b : OmegaOne} (hab : a < b) {P : Set X} (hp : P ∈ M b) :
        ∃ Q ∈ M a, P ⊆ Q := ((hm b).1 hp).2.2.2 a hab
    have anti : Antitone V := by
      intro a b hab
      rcases hab.eq_or_lt with rfl | hlt
      · exact Subset.rfl
      obtain ⟨Q, hq, hs⟩ := ref hlt (hv b)
      exact hs.trans_eq (unique hq (hv a) (hs (hxv b)) (hxv a))
    have step (a : OmegaOne) : ∃ b, a < b ∧ ∃ z ∈ K, z ∈ V a ∧ z ∉ V b := by
      obtain ⟨b, hb⟩ := hn _ (hko.inter ((hm a).1 (hv a)).1)
        ⟨(x, y), ⟨hxc, hye⟩, hxv a⟩
      obtain ⟨z, ⟨hz, hza⟩, hzb⟩ := not_subset.mp (hb _ ((hm b).1 (hv b)).2.2.1)
      exact ⟨b, lt_of_not_ge fun hba ↦ hzb (anti hba hza), z, hz, hza, hzb⟩
    choose s hs z hz hzv hzn using step
    let a (n : ℕ) := s^[n] (Classical.arbitrary OmegaOne)
    have ea (n : ℕ) : a (n + 1) = s (a n) := Function.iterate_succ_apply' _ _ _
    have inc : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ by rw [ea]; exact hs _
    obtain ⟨d, hd'⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    obtain ⟨e, he'⟩ := exists_gt d
    obtain ⟨T, ht⟩ := hkc.elim_finite_subcover (fun P : M e ↦ P.val)
      (fun P ↦ ((hm e).1 P.property).1) fun u hu ↦ by
        obtain ⟨P, hp, hup⟩ := mem_sUnion.mp (cov e hu)
        exact mem_iUnion.mpr ⟨⟨P, hp⟩, hup⟩
    choose P hp hzP using fun n ↦ mem_iUnion₂.mp (ht (hz (a n)))
    have sep (m n : ℕ) (hmn : m < n) : P m ≠ P n := by
      intro heq
      have he' : a (m + 1) < e := (hd' (mem_range_self _)).trans_lt he'
      obtain ⟨Q, hq, hsub⟩ := ref he' (P n).property
      have hnq := hsub (hzP n)
      have hnv := anti (inc.monotone hmn) (hzv (a n))
      have heq' := unique hq (hv (a (m + 1))) hnq hnv
      have hm' := hsub (show z (a m) ∈ (P n).val from heq ▸ hzP m)
      rw [heq', ea] at hm'
      exact hzn _ hm'
    have inj : Function.Injective P := by
      intro m n heq
      exact le_antisymm (not_lt.mp fun h ↦ sep n m h heq.symm) (not_lt.mp fun h ↦ sep m n h heq)
    exact (infinite_range_of_injective inj) (T.finite_toSet.subset (range_subset_iff.mpr hp))
  · change #(ω₁ : Ordinal.{0}).ToType ≤ ℵ₁
    rw [mk_toType, Ordinal.card_omega]

/-- A large distributivity number on the remainder and failure of distributivity at
`ℵ₁` on the square imply a strict drop of the weak Novák number. -/
private theorem of_dense_refinements (hh : ℵ₁ < distributivityNumber)
    (D : OmegaOne → Set (Set (BetaNatRemainder × BetaNatRemainder)))
    (hd : ∀ i U, IsOpen U → U.Nonempty → ∃ V ∈ D i, IsOpen V ∧ V.Nonempty ∧ V ⊆ U)
    (hn : ∀ U, IsOpen U → U.Nonempty → ∃ i, ∀ V ∈ D i, ¬ U ⊆ V) :
    HartVanMillWeakNovakNumberPowersStrictDrop := by
  obtain ⟨S, hs, hd, hc⟩ := upper D hd hn
  refine lt_of_le_of_lt (csInf_le' ⟨S, hs, hd, rfl⟩) ((hc.trans_lt hh).trans_le (le_csInf ?_ ?_))
  · obtain ⟨F, hf, he, hm⟩ := RemainderNovakCover.singletons univ
    exact ⟨_, F, hf, he.symm ▸ dense_univ, hm⟩
  · rintro _ ⟨F, hf, hd, rfl⟩
    exact lower hf hd

private theorem box {U : Set X} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ A B : Set ℕ, A.Infinite ∧ B.Infinite ∧ star A ×ˢ star B ⊆ U := by
  obtain ⟨⟨x, y⟩, hx⟩ := hne
  obtain ⟨V, W, hv, hw, hvx, hwy, hs⟩ := isOpen_prod_iff.mp hu _ _ hx
  obtain ⟨A, ha, hA⟩ := exists_star_subset hv hvx
  obtain ⟨B, hb, hB⟩ := exists_star_subset hw hwy
  exact ⟨A, B, infinite_of_mem ha, infinite_of_mem hb, (Set.prod_mono hA hB).trans hs⟩

private theorem image_almost {A B : Set ℕ} (f : ℕ → ℕ) (h : star A ⊆ star B) :
    f '' A ⊆* f '' B := by
  refine ((star_subset_iff.mp h).image f).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
  exact ⟨x, ⟨hx, fun hb ↦ hn (mem_image_of_mem _ hb)⟩, rfl⟩

private theorem pull {f : ℕ → ℕ} (hf : Function.Injective f)
    {A B : Set ℕ} (ha : A.Infinite) (hs : A ⊆ f '' B) :
    ∃ C : Set ℕ, C.Infinite ∧ star C ⊆ star B ∧ f '' C = A := by
  have hr : A ⊆ range f := hs.trans (image_subset_range _ _)
  refine ⟨_, ha.preimage hr, star_subset_iff.mpr (almostSubset_of_subset ?_),
    image_preimage_eq_of_subset hr⟩
  intro x hx
  obtain ⟨y, hy, he⟩ := hs hx
  exact hf he ▸ hy

/-- A witness of `𝔥(2) = ℵ₁ < 𝔥` in the product of the two orders of infinite
subsets of the natural numbers modulo finite sets gives the strict drop. -/
private theorem of_product_distributivity (hh : ℵ₁ < distributivityNumber)
    (D : OmegaOne → Set ℕ → Set ℕ → Prop)
    (hd : ∀ i (A B : Set ℕ), A.Infinite → B.Infinite →
      ∃ C ⊆ A, ∃ E ⊆ B, C.Infinite ∧ E.Infinite ∧ D i C E)
    (hdown : ∀ i A B, D i A B → ∀ C E : Set ℕ, C.Infinite → E.Infinite →
      C ⊆* A → E ⊆* B → D i C E)
    (hn : ∃ S T : Set ℕ, S.Infinite ∧ T.Infinite ∧ ∀ A ⊆ S, ∀ B ⊆ T,
      A.Infinite → B.Infinite → ∃ i, ¬ D i A B) :
    HartVanMillWeakNovakNumberPowersStrictDrop := by
  classical
  obtain ⟨S, T, hs, ht, hst⟩ := hn
  let e := Set.Infinite.natEmbedding S hs
  let r := Set.Infinite.natEmbedding T ht
  let f (n : ℕ) := (e n).val
  let g (n : ℕ) := (r n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hg : Function.Injective g := Subtype.val_injective.comp r.injective
  let M (i : OmegaOne) := {V | ∃ A B : Set ℕ, V = star A ×ˢ star B ∧ D i (f '' A) (g '' B)}
  refine of_dense_refinements hh M ?_ ?_
  · intro i U hu hne
    obtain ⟨A, B, ha, hb, hs⟩ := box hu hne
    obtain ⟨C, hc, E, he, hci, hei, hce⟩ :=
      hd i _ _ (ha.image hf.injOn) (hb.image hg.injOn)
    obtain ⟨P, hp, hpa, rfl⟩ := pull hf hci hc
    obtain ⟨Q, hq, hqb, rfl⟩ := pull hg hei he
    exact ⟨_, ⟨P, Q, rfl, hce⟩, (isClopen_star P).isOpen.prod (isClopen_star Q).isOpen,
      (star_nonempty hp).prod (star_nonempty hq), (Set.prod_mono hpa hqb).trans hs⟩
  · intro U hu hne
    obtain ⟨A, B, ha, hb, hsub⟩ := box hu hne
    have hfa := ha.image hf.injOn
    have hgb := hb.image hg.injOn
    obtain ⟨i, hi⟩ := hst (f '' A) (image_subset_iff.mpr fun n _ ↦ (e n).property)
      (g '' B) (image_subset_iff.mpr fun n _ ↦ (r n).property) hfa hgb
    refine ⟨i, ?_⟩
    rintro _ ⟨P, Q, rfl, hpq⟩ hU
    obtain ⟨x, hx⟩ := star_nonempty ha
    obtain ⟨y, hy⟩ := star_nonempty hb
    have hv := hsub.trans hU
    exact hi (hdown i _ _ hpq _ _ hfa hgb
      (image_almost f fun a h ↦ (hv (show (a, y) ∈ _ from ⟨h, hy⟩)).1)
      (image_almost g fun b h ↦ (hv (show (x, b) ∈ _ from ⟨hx, h⟩)).2))

/-- **The strict drop from a layered family of relations.** -/
private theorem Layered.drop (hh : ℵ₁ < distributivityNumber) (h : Layered) :
    HartVanMillWeakNovakNumberPowersStrictDrop := by
  obtain ⟨U, hU, p, hp⟩ := h.exists_dense
  refine of_product_distributivity hh
    (fun i A B ↦ ∃ (ha : A.Infinite) (hb : B.Infinite), (⟨A, B, ha, hb⟩ : Pair) ∈ U i)
    (fun i A B ha hb ↦ ?_) (fun i A B ⟨ha, hb, h⟩ C E hc he hca heb ↦
      ⟨hc, he, (hU i).1 (show (⟨C, E, hc, he⟩ : Pair) ≤ ⟨A, B, ha, hb⟩ from ⟨hca, heb⟩) h⟩)
    ⟨p.left, p.right, p.left_inf, p.right_inf, fun A ha B hb hai hbi ↦ ?_⟩
  · obtain ⟨q, hq, hqU⟩ := (hU i).2 ⟨A, B, ha, hb⟩
    have key {S T : Set ℕ} (hS : S.Infinite) (h : S ⊆* T) : (T ∩ S).Infinite := fun hf ↦
      hS ((h.union hf).subset fun x hx ↦ by
        by_cases hT : x ∈ T
        · exact .inr ⟨hT, hx⟩
        · exact .inl ⟨hx, hT⟩)
    have h1 := key q.left_inf hq.1
    have h2 := key q.right_inf hq.2
    refine ⟨_, inter_subset_left, _, inter_subset_left, h1, h2, h1, h2,
      (hU i).1 (show (⟨_, _, h1, h2⟩ : Pair) ≤ q from ?_) hqU⟩
    exact ⟨almostSubset_of_subset inter_subset_right, almostSubset_of_subset inter_subset_right⟩
  · obtain ⟨i, hi⟩ := hp ⟨A, B, hai, hbi⟩ ⟨almostSubset_of_subset ha, almostSubset_of_subset hb⟩
    exact ⟨i, fun ⟨_, _, h⟩ ↦ hi h⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel

universe u

/-- Only finitely many pairs of the relation have a small coordinate. -/
@[expose] public def SpreadIn (r : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ZFSet.pair k j ∈ r → k ∈ n ∨ j ∈ n → k ∈ b ∧ j ∈ b

/-- The internal form of `Reads`. -/
@[expose] public def ReadsIn (V : Set ZFSet.{u}) (𝒟 m : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega m ∧
    (∀ C ∈ 𝒟, ∀ r ∈ C, ∀ s ∈ C, ∃ n ∈ ZFSet.omega,
      (∀ k ∈ m, n ∈ k → ∃ j ∈ ZFSet.omega, ZFSet.pair ∅ j ∈ s ∧ ZFSet.pair k j ∈ r) ∨
        ∀ k ∈ m, n ∈ k → ∀ j ∈ ZFSet.omega, ZFSet.pair ∅ j ∈ s → ZFSet.pair k j ∉ r) ∧
    ∀ x ∈ V, IsInfiniteSubOmega x → ∃ C ∈ 𝒟, ∃ r ∈ C, SpreadIn r ∧
      ∀ n ∈ ZFSet.omega, ∃ j ∈ x, n ∈ j ∧ ∃ k ∈ m, ZFSet.pair k j ∈ r

/-- The internal form of `Layered`. -/
@[expose] public def LayeredIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ 𝒞 ∈ V, (∀ C ∈ 𝒞, (∀ r ∈ C, r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) ∧
      HasInjectionIn V C (aleph1In V)) ∧
    (∀ r ∈ V, r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega → ∃ C ∈ 𝒞, r ∈ C) ∧
    (∀ 𝒟 ∈ V, 𝒟 ⊆ 𝒞 → (∃ D ∈ 𝒞, D ∈ 𝒟) → ∃ D ∈ 𝒟, ∀ E ∈ 𝒟, D ⊆ E) ∧
    (∀ 𝒟 ∈ V, 𝒟 ⊆ 𝒞 → HasInjectionIn V 𝒟 (aleph1In V) → ∃ C ∈ 𝒞, ∀ D ∈ 𝒟, D ⊆ C ∧ D ≠ C) ∧
    ∀ 𝒟 ∈ V, 𝒟 ⊆ 𝒞 → HasInjectionIn V 𝒟 (aleph1In V) →
      (∀ ℰ ∈ V, ℰ ⊆ 𝒟 → HasInjectionIn V ℰ ZFSet.omega → ∃ D ∈ 𝒟, ∀ E ∈ ℰ, E ⊆ D ∧ E ≠ D) →
        ∃ m ∈ V, ReadsIn V 𝒟 m

/-- The layered family has a first-order description. -/
public theorem layeredIn_sentence : HasSentence.{0} LayeredIn :=
  HasSentence.of_uniform (by unfold LayeredIn ReadsIn SpreadIn; uform_auto)

section Decode

open Set Cardinal UniverseCode MillerBridge

/-- Pairs of natural numbers. -/
private abbrev cc := UniverseCode.nat.pairs UniverseCode.nat

private theorem pair_mem {r : Set (ℕ × ℕ)} {k j : ℕ} :
    ZFSet.pair (nat.enc k) (nat.enc j) ∈ cc.subsetCode r ↔ (k, j) ∈ r :=
  cc.enc_mem (a := (k, j))

private theorem spread_of {r : Set (ℕ × ℕ)} (h : SpreadIn (cc.subsetCode r)) : Spread r := by
  intro n
  obtain ⟨b, hb⟩ := nat.ex_iff.mp (h _ (nat.mem (n + 1)))
  refine ⟨b, fun k j hkj hn ↦ ?_⟩
  have := hb _ (nat.mem k) _ (nat.mem j) (pair_mem.mpr hkj)
    (hn.imp (fun h ↦ nat_mem_nat.mpr (Nat.lt_succ_of_le h))
      fun h ↦ nat_mem_nat.mpr (Nat.lt_succ_of_le h))
  exact ⟨(nat_mem_nat.mp this.1).le, (nat_mem_nat.mp this.2).le⟩

private theorem reads_of {𝒟 : Set (Set (Set (ℕ × ℕ)))} {m : ZFSet.{0}}
    (h : ReadsIn univ (cc.pow.pow.subsetCode 𝒟) m) : ∃ m, Reads 𝒟 m := by
  obtain ⟨hm, hhom, hcatch⟩ := h
  obtain ⟨m, rfl⟩ := (nat.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hm.1)
  refine ⟨m, infinite_iff.mp hm, fun C hC r hr s hs ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨n, hn⟩ := nat.ex_iff.mp (hhom _ (cc.pow.pow.enc_mem.mpr hC) _ (cc.pow.enc_mem.mpr hr) _
      (cc.pow.enc_mem.mpr hs))
    refine hn.imp (fun h ↦ (finite_Iic n).subset fun k ⟨hk, hn⟩ ↦ ?_)
      fun h ↦ (finite_Iic n).subset fun k ⟨hk, j, hj, hkj⟩ ↦ ?_
    · by_contra hnk
      obtain ⟨j, hj, hkj⟩ := nat.ex_iff.mp
        (h _ (nat.enc_mem.mpr hk) (nat_mem_nat.mpr (not_le.mp hnk)))
      exact hn ⟨j, pair_mem.mp hj, pair_mem.mp hkj⟩
    · by_contra hnk
      exact h _ (nat.enc_mem.mpr hk) (nat_mem_nat.mpr (not_le.mp hnk)) _ (nat.mem j)
        (pair_mem.mpr hj) (pair_mem.mpr hkj)
  · obtain ⟨C, hC, h⟩ := cc.pow.pow.ex_subset_iff.mp
      (hcatch _ (mem_univ _) (infinite_iff.mpr hx))
    obtain ⟨r, hr, hs, h⟩ := cc.pow.ex_subset_iff.mp h
    refine ⟨C, hC, r, hr, spread_of hs, infinite_of_forall_exists_gt fun n ↦ ?_⟩
    obtain ⟨j, hj, hnj, h⟩ := nat.ex_subset_iff.mp (h _ (nat.mem n))
    obtain ⟨k, hk, hkj⟩ := nat.ex_subset_iff.mp h
    exact ⟨j, ⟨hj, k, hk, pair_mem.mp hkj⟩, nat_mem_nat.mp hnj⟩

/-- In the full universe the internal form gives a layered family. -/
private theorem layered_of (h : LayeredIn (univ : Set ZFSet.{0})) : Layered := by
  obtain ⟨𝒞, -, hsmall, hcov, hwo, hub, hread⟩ := h
  have hC : 𝒞 ⊆ powersetIn univ (powersetIn univ (ZFSet.prod ZFSet.omega ZFSet.omega)) :=
    fun C hC ↦ mem_powersetIn_univ.mpr fun r hr ↦ mem_powersetIn_univ.mpr ((hsmall C hC).1 r hr)
  obtain ⟨𝒞, rfl⟩ := (cc.pow.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hC)
  have hsub {𝒟 : Set (Set (Set (ℕ × ℕ)))} (h : 𝒟 ⊆ 𝒞) :
      cc.pow.pow.subsetCode 𝒟 ⊆ cc.pow.pow.pow.enc 𝒞 := cc.pow.pow.subsetCode_subset_iff.mpr h
  have hle {C D : Set (Set (ℕ × ℕ))} : cc.pow.pow.enc C ⊆ cc.pow.pow.enc D ↔ C ⊆ D :=
    cc.pow.subsetCode_subset_iff
  refine ⟨𝒞, fun C hC ↦ ?_, fun r ↦ ?_, fun 𝒟 h𝒟 hne ↦ ?_, fun 𝒟 h𝒟 h1 ↦ ?_,
    fun 𝒟 h𝒟 h1 hc ↦ ?_⟩
  · exact cc.pow.small_iff.mp (hsmall _ (cc.pow.pow.enc_mem.mpr hC)).2
  · obtain ⟨C, hC, h⟩ := cc.pow.pow.ex_subset_iff.mp
      (hcov _ (mem_univ _) (cc.subsetCode_subset r))
    exact ⟨C, hC, cc.pow.enc_mem.mp h⟩
  · obtain ⟨E, hE⟩ := hne
    obtain ⟨D, hD, h⟩ := cc.pow.pow.ex_subset_iff.mp (hwo _ (mem_univ _) (hsub h𝒟)
      ⟨_, cc.pow.pow.enc_mem.mpr (h𝒟 hE), cc.pow.pow.enc_mem.mpr hE⟩)
    exact ⟨D, hD, fun E hE ↦ hle.mp (h _ (cc.pow.pow.enc_mem.mpr hE))⟩
  · obtain ⟨C, hC, h⟩ := cc.pow.pow.ex_subset_iff.mp (hub _ (mem_univ _) (hsub h𝒟)
      (cc.pow.pow.small_iff.mpr h1))
    refine ⟨C, hC, fun D hD ↦ ?_⟩
    have := h _ (cc.pow.pow.enc_mem.mpr hD)
    exact ⟨hle.mp this.1, fun he ↦ this.2 (congrArg _ he)⟩
  · obtain ⟨m, -, hm⟩ := hread _ (mem_univ _) (hsub h𝒟) (cc.pow.pow.small_iff.mpr h1)
      fun ℰ _ hℰ hc' ↦ by
        obtain ⟨ℰ, rfl⟩ := (cc.pow.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr
          (hℰ.trans (cc.pow.pow.subsetCode_subset 𝒟)))
        obtain ⟨D, hD, h⟩ := hc ℰ (cc.pow.pow.subsetCode_subset_iff.mp hℰ)
          (cc.pow.pow.countable_iff.mp hc')
        refine ⟨_, cc.pow.pow.enc_mem.mpr hD, fun E hE ↦ ?_⟩
        obtain ⟨E, hE', rfl⟩ := cc.pow.pow.mem_subsetCode.mp hE
        exact ⟨hle.mpr (h E hE').1, fun he ↦ (h E hE').2 (cc.pow.pow.inj he)⟩
    exact reads_of hm

end Decode

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel Forcing.Mathias

universe u

section Catch

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t A B X Y m k j p q τ : ZFSet.{u}}

/-- No condition below `q` puts `j` into the set named by `τ`. -/
private def Out (N : Set ZFSet.{u}) [TransitiveModel N] (τ j q : ZFSet.{u}) : Prop :=
  ∀ r ∈ (mathiasPoset N).P, (mathiasPoset N).Le r q → ¬ Into N τ j r

/-- The number `j` is at least as large as all terms of `t`. -/
private def Low (t j : ZFSet.{u}) : Prop := ∀ v ∈ ran t, j ∉ v

private theorem defTerm_code {f g : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm N f)
    (hg : DefTerm N g) : DefTerm N fun ρ ↦ code (f ρ) (g ρ) :=
  .app2 ((definable_eq_code 0 1 2).of_iff fun _ _ ↦ Iff.rfl) (fun _ ha _ hb ↦ code_mem ha hb) hf hg

private theorem defTerm_tail {f g : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm N f)
    (hg : DefTerm N g) : DefTerm N fun ρ ↦ tail (f ρ) (g ρ) :=
  .app2 ((definable_eq_tail 0 1 2).of_iff fun _ _ ↦ Iff.rfl) (fun _ ha _ hb ↦ tail_mem ha hb) hf hg

private theorem into2 (hτ : τ ∈ N) : Definable2 N (Into N τ) :=
  (definable_into hτ 0 1).of_iff fun _ _ ↦ Iff.rfl

private theorem low2 : Definable2 N Low := by
  unfold Low
  zfdef

/-- Shrinking the infinite part decides whether `j` belongs to the set. -/
private theorem decide_one (hτ : τ ∈ N) (hj : j ∈ ZFSet.omega) (h : Cond N t X) :
    ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ (Into N τ j (code t Y) ∨ Out N τ j (code t Y)) := by
  have hjN : j ∈ N := trans omega_mem hj
  have hI := into2 hτ
  obtain ⟨B, hB, hBX, h'⟩ := pure_decision h (R := fun t X ↦ Into N τ j (code t X))
    (hI.app (.const hjN) (defTerm_code (.var 0) (.var 1)))
    (fun t A B _ hA hB _ hBA hi ↦ hi.mono (hA.le_shrink hB hBA))
    fun t A _ hA _ hs ↦ ForcesMem.of_dense (code_mem_P hA) fun q _ hq ↦ by
      obtain ⟨r, hr, k, hk, hrk⟩ := exists_successor hA hA (fun _ h ↦ h) hq
      exact ⟨r, hr.mem_left, hr, (hs k hk).mono hrk⟩
  refine ⟨B, hB, hBX, h'.imp_right fun h' r _ hr ↦ ?_⟩
  obtain ⟨v, Z, hZ, rfl, hv, hZB⟩ := cond_of_le hB hr
  exact h' v Z hv hZ hZB

private theorem Out.mono (h : Out N τ j p) (hq : (mathiasPoset N).Le q p) : Out N τ j q :=
  fun r hr hrq ↦ h r hr (hrq.trans hq)

/-- Shrinking the infinite part decides the set below any given number. -/
private theorem decide_below (hτ : τ ∈ N) (n : ℕ) (h : Cond N t X) :
    ∃ Y, Cond N t Y ∧ Y ⊆ X ∧
      ∀ j ∈ zfNat n, Into N τ j (code t Y) ∨ Out N τ j (code t Y) := by
  induction n with
  | zero => exact ⟨X, h, fun _ h ↦ h, fun j hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
  | succ n ih =>
    obtain ⟨Y, hY, hYX, hall⟩ := ih
    obtain ⟨Z, hZ, hZY, hn⟩ := decide_one hτ (zfNat_mem_omega n) hY
    refine ⟨Z, hZ, fun _ h ↦ hYX (hZY h), fun j hj ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · exact hn
    · have hle := hY.le_shrink hZ hZY
      exact (hall j hj).imp (·.mono hle) (·.mono hle)

/-- The requirements for the fusion: the set is decided below the last term of the stem, and
either some number not below the terms of the stem is put into it, or no such number can be put
into it without extending the stem. -/
private def Req (N : Set ZFSet.{u}) [TransitiveModel N] (τ t X : ZFSet.{u}) : Prop :=
  (∀ v ∈ ran t, ∀ j ∈ v, Into N τ j (code t X) ∨ Out N τ j (code t X)) ∧
    ((∃ j ∈ ZFSet.omega, Low t j ∧ Into N τ j (code t X)) ∨
      ∀ Y ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega Y → Y ⊆ X →
        ∀ j ∈ ZFSet.omega, Low t j → ¬ Into N τ j (code t Y))

private theorem req2 (hτ : τ ∈ N) : Definable2 N (Req N τ) := by
  have hI := into2 hτ
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := (mathiasPoset N).P_mem
  have hl := definable_le (mathiasPoset N)
  have hc {i j : ℕ} : DefTerm N fun ρ ↦ code (ρ i) (ρ j) := defTerm_code (.var i) (.var j)
  have hO : Definable2 N (Out N τ) := by
    unfold Out
    zfdef [hI, hl]
  have hi := definable1_infiniteSubOmega (M := N)
  have hL := low2 (N := N)
  have hPω : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hω
  unfold Req
  zfdef [hI, hO, hL, hi, hc]

private theorem Req.mono (h : Req N τ t X) (hX : Cond N t X) (hY : Cond N t Y) (hs : Y ⊆ X) :
    Req N τ t Y := by
  have hle := hX.le_shrink hY hs
  exact ⟨fun v hv j hj ↦ (h.1 v hv j hj).imp (·.mono hle) (·.mono hle),
    h.2.imp (fun ⟨j, hj, hl, hi⟩ ↦ ⟨j, hj, hl, hi.mono hle⟩)
      fun h Z hZ hi hZY ↦ h Z hZ hi fun _ hk ↦ hs (hZY hk)⟩

private theorem exists_req (hτ : τ ∈ N) (h : Cond N t X) :
    ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ Req N τ t Y := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨n, hn, htn⟩ := exists_above h.seq h.incr
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨Y, hY, hYX, hall⟩ := decide_below hτ n h
  have hd (Z) (hZ : Cond N t Z) (hZY : Z ⊆ Y) : ∀ v ∈ ran t, ∀ j ∈ v,
      Into N τ j (code t Z) ∨ Out N τ j (code t Z) := fun v hv j hj ↦
    (hall j (mem_trans_of_mem_omega (zfNat_mem_omega n) hj (htn v hv))).imp
      (·.mono (hY.le_shrink hZ hZY)) (·.mono (hY.le_shrink hZ hZY))
  by_cases he : ∃ Z ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega Z ∧ Z ⊆ Y ∧
      ∃ j ∈ ZFSet.omega, Low t j ∧ Into N τ j (code t Z)
  · obtain ⟨Z, hZ, hi, hZY, hj⟩ := he
    have hZ := hY.shrink ((mem_powersetIn hω).mp hZ).1 hi hZY
    exact ⟨Z, hZ, fun _ h ↦ hYX (hZY h), hd Z hZ hZY, .inl hj⟩
  · push Not at he
    exact ⟨Y, hY, hYX, hd Y hY fun _ h ↦ h, .inr he⟩

end Catch

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel Forcing.Mathias

universe u

section Relation

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t A B K n m k j v τ : ZFSet.{u}}

private theorem tail_snoc (t k B : ZFSet.{u}) : tail (snoc t k) (tail t B) = tail (snoc t k) B :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ mem_tail.mpr ⟨tail_subset _ _ (mem_tail.mp h).1, (mem_tail.mp h).2⟩,
    fun h ↦ mem_tail.mpr ⟨mem_tail.mpr ⟨(mem_tail.mp h).1, (above_snoc_iff.mp (mem_tail.mp h).2).1⟩,
      (mem_tail.mp h).2⟩⟩

private theorem Low.above (h : Low t j) (ht : t ∈ finSeqs ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hj : j ∈ n) : Above t n := fun v hv ↦ by
  obtain ⟨i, hi⟩ := mem_ran.mp hv
  have hvω := (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom ht).1 hi)).2
  rcases (isOrdinal_omega.mem hvω).mem_trichotomous
    (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _ hn hj)) with h' | rfl | h'
  · exact mem_trans_of_mem_omega hn h' hj
  · exact hj
  · exact (h v hv h').elim

/-- If a number is put into the set by all one-step extensions with new terms in `K`, then it is
put into the set by the condition with the infinite part `K`. -/
private theorem into_of_successors (h : Cond N t A) (hK : Cond N t K) (hKA : K ⊆ A)
    (hi : ∀ k ∈ K, Into N τ j (code (snoc t k) (tail (snoc t k) A))) : Into N τ j (code t K) :=
  ForcesMem.of_dense (code_mem_P hK) fun q _ hq ↦ by
    obtain ⟨r, hr, k, hk, hrk⟩ := exists_successor h hK hKA hq
    exact ⟨r, hr.mem_left, hr, (hi k hk).mono hrk⟩

/-- **The ground-model relation.** From a condition which satisfies the requirements at all stems
we read a spread relation. At each stem it relates the last term to a number which is put into the
set, if there is one. Otherwise it relates each possible next term `k` to the numbers below `k`
which are then put into the set. -/
private theorem exists_relation (hτ : τ ∈ N) (hB : Cond N s B)
    (hall : ∀ t, Node s B t → Req N τ t (tail t B)) :
    ∃ r ∈ N, r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ SpreadIn r ∧
      ∀ t, Node s B t →
        ((∃ j ∈ ZFSet.omega, Low t j ∧ Into N τ j (code t (tail t B))) →
          ∀ k ∈ ran t, Low t k → ∃ j ∈ ZFSet.omega, Low t j ∧
            Into N τ j (code t (tail t B)) ∧ ZFSet.pair k j ∈ r) ∧
        ((∀ j ∈ ZFSet.omega, Low t j → ¬ Into N τ j (code t (tail t B))) →
          ∀ k ∈ tail t B, ∀ j ∈ k, Low t j →
            Into N τ j (code (snoc t k) (tail (snoc t k) B)) → ZFSet.pair k j ∈ r) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωt := isOrdinal_omega.{u}.isTransitive
  let I (t j : ZFSet.{u}) : Prop := Low t j ∧ Into N τ j (code t (tail t B))
  let E (k j t : ZFSet.{u}) : Prop := k ∈ ran t ∧ Low t k ∧ I t j ∧ ∀ i ∈ j, ¬ I t i
  let E' (k j t : ZFSet.{u}) : Prop := (∀ i ∈ ZFSet.omega, ¬ I t i) ∧ k ∈ tail t B ∧ j ∈ k ∧
    Low t j ∧ Into N τ j (code (snoc t k) (tail (snoc t k) B))
  have hT := nodes_mem hB
  have hBN := hB.mem
  have hdef : Definable2 N fun k j ↦ ∃ t ∈ nodes s B, E k j t ∨ E' k j t := by
    have hI := into2 hτ
    have hL := low2 (N := N)
    have h0 {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm N f) :
        DefTerm N fun ρ ↦ tail (f ρ) B := defTerm_tail hf (.const hBN)
    have h1 {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm N f) :
        DefTerm N fun ρ ↦ code (f ρ) (tail (f ρ) B) := defTerm_code hf (h0 hf)
    have h2 {i j : ℕ} := h1 (.snoc (V := N) (.var i) (.var j))
    have h3 {i : ℕ} := h1 (.var (V := N) i)
    have h4 {i : ℕ} := h0 (.var (V := N) i)
    unfold E E' I
    zfdef [hI, hL, h2, h3, h4]
  let r := ZFSet.pairSep (fun k j ↦ ∃ t ∈ nodes s B, E k j t ∨ E' k j t) ZFSet.omega ZFSet.omega
  have hnode {t} : t ∈ nodes s B ↔ Node s B t := mem_nodes hB.seq hB.inf.1
  have hr {k j : ZFSet.{u}} : ZFSet.pair k j ∈ r ↔ k ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧
      ∃ t, Node s B t ∧ (E k j t ∨ E' k j t) :=
    pair_mem_pairSep.trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_left' hnode)
  have hran {t k} (ht : Node s B t) (hk : k ∈ ran t) : k ∈ ZFSet.omega := by
    obtain ⟨i, hi⟩ := mem_ran.mp hk
    exact (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom (ht.seq hB.seq hB.inf.1)).1 hi)).2
  refine ⟨r, pairSep_mem hdef hω hω, fun z hz ↦ ?_, fun n hn ↦ ?_, fun t ht ↦
    ⟨fun ⟨j, hj, hl, hi⟩ k hk hk' ↦ ?_, fun hno k hk j hj hl hi ↦ ?_⟩⟩
  · obtain ⟨k, hk, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩
  · obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    -- The large coordinates come from finitely many stems.
    let S₁ (t : ZFSet.{u}) : Set ℕ := {i | zfNat i ∈ ran t ∧ Low t (zfNat i)}
    let S₂ (t : ZFSet.{u}) : Set ℕ := {i | I t (zfNat i) ∧ ∀ l ∈ zfNat i, ¬ I t l}
    let S₃ (t : ZFSet.{u}) : Set ℕ := {i | ∃ l < a, E' (zfNat i) (zfNat l) t}
    have h1 (t) : (S₁ t).Finite := Set.Subsingleton.finite fun i hi j hj ↦
      le_antisymm (not_lt.mp fun h ↦ hj.2 _ hi.1 (zfNat_mem_iff.mpr h))
        (not_lt.mp fun h ↦ hi.2 _ hj.1 (zfNat_mem_iff.mpr h))
    have h2 (t) : (S₂ t).Finite := Set.Subsingleton.finite fun i hi j hj ↦
      le_antisymm (not_lt.mp fun h ↦ hi.2 _ (zfNat_mem_iff.mpr h) hj.1)
        (not_lt.mp fun h ↦ hj.2 _ (zfNat_mem_iff.mpr h) hi.1)
    have h3 (t) (ht : Node s B t) : (S₃ t).Finite := by
      by_cases hno : ∀ i ∈ ZFSet.omega, ¬ I t i
      swap
      · exact Set.finite_empty.subset fun i ⟨l, _, h⟩ ↦ hno h.1
      refine ((Set.finite_Iio a).biUnion (t := fun l ↦ {i | E' (zfNat i) (zfNat l) t})
        fun l _ ↦ ?_).subset fun i ⟨l, hl, h⟩ ↦ Set.mem_biUnion hl h
      by_contra hinf
      by_cases hl : Low t (zfNat l)
      swap
      · exact hinf (Set.finite_empty.subset fun i h ↦ hl h.2.2.2.1)
      have hc := hB.node ht
      have hlN := trans hω (zfNat_mem_omega.{u} l)
      have htN := trans (finSeqs_mem_of_mem hω) hc.seq
      let K := ZFSet.sep (fun k ↦ zfNat l ∈ k ∧
        Into N τ (zfNat l) (code (snoc t k) (tail (snoc t k) B))) (tail t B)
      have hKs : K ⊆ tail t B := ZFSet.sep_subset
      have hKN : K ∈ N := by
        have hI := into2 hτ
        have h1 {i : ℕ} : DefTerm N fun ρ ↦ code (snoc t (ρ i)) (tail (snoc t (ρ i)) B) :=
          have := DefTerm.snoc (V := N) (.const htN) (.var i)
          defTerm_code this (defTerm_tail this (.const hBN))
        exact sep_mem_of_definable (by zfdef [hI, h1]) hc.mem
      have hKi : IsInfiniteSubOmega K := by
        refine (inf_iff fun _ h ↦ hc.inf.1 (hKs h)).mpr (Set.Infinite.mono ?_ hinf)
        exact fun i h ↦ ZFSet.mem_sep.mpr ⟨h.2.1, h.2.2.1, h.2.2.2.2⟩
      have hK := hc.shrink hKN hKi hKs
      refine ((hall t ht).2.resolve_left fun ⟨j, hj, h⟩ ↦ hno j hj h) K
        ((mem_powersetIn hω).mpr ⟨hKN, hKi.1⟩) hKi hKs _ (zfNat_mem_omega l) hl ?_
      refine into_of_successors hc hK hKs fun k hk ↦ ?_
      rw [tail_snoc]
      exact (ZFSet.mem_sep.mp hk).2.2
    have hfin := (Set.finite_Iic a).union ((finite_nodes s B a).biUnion fun t ht ↦
      ((h1 t).union (h2 t)).union (h3 t ht.1))
    obtain ⟨b, hb⟩ := hfin.bddAbove
    refine ⟨zfNat (b + 1), zfNat_mem_omega _, fun k hk j hj hkj hsmall ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    simp only [zfNat_mem_iff, Nat.lt_succ_iff] at hsmall ⊢
    obtain ⟨-, -, t, ht, h | h⟩ := hr.mp hkj
    · have hta : Above t (zfNat a) := by
        have hts := ht.seq hB.seq hB.inf.1
        exact hsmall.elim (fun h' ↦ h.2.1.above hts (zfNat_mem_omega a) (zfNat_mem_iff.mpr h'))
          fun h' ↦ h.2.2.1.1.above hts (zfNat_mem_omega a) (zfNat_mem_iff.mpr h')
      exact ⟨hb (.inr (Set.mem_biUnion (x := t) ⟨ht, hta⟩ (.inl (.inl ⟨h.1, h.2.1⟩)))),
        hb (.inr (Set.mem_biUnion (x := t) ⟨ht, hta⟩ (.inl (.inr h.2.2))))⟩
    · have hjk := zfNat_mem_iff.mp h.2.2.1
      have hja : j < a := hsmall.elim (fun h ↦ hjk.trans h) id
      refine ⟨?_, hb (.inl hja.le)⟩
      have hta := h.2.2.2.1.above (ht.seq hB.seq hB.inf.1) (zfNat_mem_omega a)
        (zfNat_mem_iff.mpr hja)
      exact hb (.inr (Set.mem_biUnion (x := t) ⟨ht, hta⟩ (.inr ⟨j, hja, h⟩)))
  · have hD : ∃ j : ℕ, I t (zfNat j) := by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, hl, hi⟩
    classical
    refine ⟨_, zfNat_mem_omega (Nat.find hD), (Nat.find_spec hD).1, (Nat.find_spec hD).2,
      hr.mpr ⟨hran ht hk, zfNat_mem_omega _, t, ht, .inl ⟨hk, hk', Nat.find_spec hD, ?_⟩⟩⟩
    intro i hi
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact Nat.find_min hD hi'
  · have hkω := hB.inf.1 (tail_subset _ _ hk)
    exact hr.mpr ⟨hkω, hωt _ hkω hj, t, ht, .inr ⟨fun i hi h ↦ hno i hi h.1 h.2, hk, hj, hl, hi⟩⟩

end Relation

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel Forcing.Mathias

universe u

section Generic

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {s B W k n r : ZFSet.{u}}

/-- The terms of the Mathias real in terms of natural numbers. -/
private theorem exists_terms (hG : IsGeneric (mathiasPoset M.carrier) G) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ (∀ i, apply (real M.carrier G) (zfNat i) = zfNat (g i)) ∧
      ∀ i k, ZFSet.pair (zfNat i) k ∈ real M.carrier G ↔ k = zfNat (g i) := by
  have hf := isFunc_real hG
  have hfi := isFunction_of_isFunc hf
  choose g hg using fun i : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega i))
  refine ⟨g, strictMono_nat_of_lt_succ fun i ↦ ?_, hg, fun i k ↦ ?_⟩
  · have := real_strictMono hG (zfNat_mem_omega (i + 1)) (zfNat_mem_iff.mpr i.lt_succ_self)
    rwa [hg, hg, zfNat_mem_iff] at this
  · have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega.{u} i)
    rw [hg] at hp
    exact ⟨fun h ↦ hfi.2 _ _ _ h hp, fun h ↦ h ▸ hp⟩

private theorem mem_ran_real (hG : IsGeneric (mathiasPoset M.carrier) G) {g : ℕ → ℕ}
    (hg : ∀ i k, ZFSet.pair (zfNat i) k ∈ real M.carrier G ↔ k = zfNat (g i)) :
    k ∈ ran (real M.carrier G) ↔ ∃ i, k = zfNat (g i) := by
  refine mem_ran.trans ⟨fun ⟨i, hi⟩ ↦ ?_, fun ⟨i, hi⟩ ↦ ⟨_, (hg i k).mpr hi⟩⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp ((isFunc_real hG).1 hi)).1
  exact ⟨i, (hg i k).mp hi⟩

/-- A term of the Mathias real is a term of the stem or belongs to the infinite part. -/
private theorem ran_real_cases (hG : IsGeneric (mathiasPoset M.carrier) G)
    (hB : Cond M.carrier s B) (hs : code s B ∈ G) (hk : k ∈ ran (real M.carrier G)) :
    k ∈ ran s ∨ k ∈ B := by
  obtain ⟨i, hi⟩ := mem_ran.mp hk
  have hf := isFunc_real hG
  have hio := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
  have he := apply_eq_of_mem (isFunction_of_isFunc hf) hi
  by_cases his : i ∈ dom s
  · obtain ⟨v, hv⟩ := mem_dom.mp his
    have h := mem_real.mpr ⟨s, B, hB, hs, hv⟩
    exact .inl (mem_ran.mpr ⟨i, (isFunction_of_isFunc hf).2 _ _ _ h hi ▸ hv⟩)
  · obtain ⟨_, l, -, hl, -, -, hl', -⟩ := exists_branch hG hB hs hio his
    exact .inr (he ▸ hl' ▸ hl)

/-- The values of a spread relation at the Mathias real omit infinitely many numbers. -/
private theorem omits (hG : IsGeneric (mathiasPoset M.carrier) G) (hr : r ∈ M.carrier)
    (hs : SpreadIn r) (hn : n ∈ ZFSet.omega) :
    ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∀ k ∈ ran (real M.carrier G), ZFSet.pair k j ∉ r := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hnM := trans hω hn
  obtain ⟨s, B, hB, hsG, -, hall⟩ := generic_fusion hG hG.one_mem
    (R := fun t X ↦ ∃ j ∈ ZFSet.omega, n ∈ j ∧ (∀ k ∈ ran t, ZFSet.pair k j ∉ r) ∧
      ∀ k ∈ X, ZFSet.pair k j ∉ r) (by zfdef)
    (fun _ _ _ _ _ hYX _ ⟨j, hj, hnj, h1, h2⟩ ↦ ⟨j, hj, hnj, h1, fun k hk ↦ h2 k (hYX hk)⟩)
    fun t X hX _ ↦ by
      obtain ⟨a, ha, hta⟩ := exists_above hX.seq hX.incr
      obtain ⟨b, hb, h1⟩ := hs a ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      let j := max n b + 1
      have hj := zfNat_mem_omega.{u} j
      obtain ⟨c, hc, h2⟩ := hs (zfNat (j + 1)) (zfNat_mem_omega _)
      obtain ⟨Y, hY, hYi, hYX, hYc⟩ := exists_beyond hX.mem hX.inf hc
      refine ⟨Y, hX.shrink hY hYi hYX, hYX, _, hj, zfNat_mem_iff.mpr (by omega), fun k hk h ↦ ?_,
        fun k hk h ↦ ?_⟩
      · obtain ⟨i, hi⟩ := mem_ran.mp hk
        have hkω := (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hX.seq).1 hi)).2
        have := zfNat_mem_iff.mp (h1 k hkω _ hj h (.inl (hta k hk))).2
        omega
      · have hkω := hYi.1 hk
        have := (h2 k hkω _ hj h (.inr (zfNat_mem_iff.mpr j.lt_succ_self))).1
        exact ZFSet.mem_asymm this (hYc k hk)
  obtain ⟨j, hj, hnj, h1, h2⟩ := hall s .base
  rw [hB.tail_eq] at h2
  exact ⟨j, hj, hnj, fun k hk ↦ (ran_real_cases hG hB hsG hk).elim (h1 k) (h2 k)⟩

/-- **Catching the new sets.** Each infinite set in a Mathias extension meets infinitely often
the values at the Mathias real of some spread relation of the ground model. -/
private theorem caught (hG : IsGeneric (mathiasPoset M.carrier) G)
    (hW : W ∈ (M.extend _ hG).carrier) (hinf : IsInfiniteSubOmega W) :
    ∃ r ∈ M.carrier, r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ SpreadIn r ∧
      ∀ n ∈ ZFSet.omega, ∃ j ∈ W, n ∈ j ∧ ∃ k ∈ ran (real M.carrier G), ZFSet.pair k j ∈ r := by
  let P := mathiasPoset M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hT : IsTransitiveClass M.carrier := trans
  obtain ⟨τ, hτ, hn, rfl⟩ := hW
  have hval {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :
      j ∈ val G τ ↔ ∃ q ∈ G, Into M.carrier τ j q := by
    have h := truth_mem hG (check_mem P.one_mem (hT hω hj)) hτ (isName_check P.one_mem_P j) hn
    rwa [val_check hG.one_mem] at h
  obtain ⟨s, B, hB, hsG, -, hall⟩ := generic_fusion hG hG.one_mem (R := Req M.carrier τ)
    (req2 hτ) (fun _ _ _ hX hY hs _ h ↦ h.mono hX hY hs) fun _ _ hX _ ↦ exists_req hτ hX
  obtain ⟨r, hr, hrω, hrs, hrel⟩ := exists_relation hτ hB hall
  obtain ⟨g, hg, hga, hgp⟩ := exists_terms hG
  refine ⟨r, hr, hrω, hrs, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hB.seq)
  -- Take a member of the set beyond a long part of the real.
  let m := max n d + 1
  obtain ⟨j, hj, hmj⟩ := hinf.2 _ (zfNat_mem_omega (g m))
  have hjW := hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hinf.1 hj)
  have hmj := zfNat_mem_iff.mp hmj
  have hex : ∃ i, j < g i := ⟨j + 1, hg.le_apply⟩
  classical
  obtain ⟨i, hi, hmin⟩ : ∃ i, j < g i ∧ ∀ l < i, g l ≤ j :=
    ⟨Nat.find hex, Nat.find_spec hex, fun l hl ↦ not_lt.mp (Nat.find_min hex hl)⟩
  have hmi : m < i := by
    by_contra h
    exact (hmj.trans hi).not_ge (hg.monotone (not_lt.mp h))
  obtain ⟨t, k, ht, hkB, htk, hdt, hk, hkG⟩ := exists_branch hG hB hsG (zfNat_mem_omega i)
    (by rw [hd]; exact fun h ↦ by have := zfNat_mem_iff.mp h; omega)
  rw [hga] at hk
  subst hk
  have hsn : Node s B (snoc t (zfNat (g i))) := .step ht hkB htk
  have hct := hB.node ht
  have hcs := hB.node hsn
  have hterm {v} (hv : v ∈ ran t) : ∃ l < i, v = zfNat (g l) := by
    obtain ⟨a, ha⟩ := mem_ran.mp hv
    have hai : a ∈ zfNat i := hdt ▸ mem_dom.mpr ⟨v, ha⟩
    obtain ⟨l, hl, rfl⟩ := mem_zfNat_nat_iff.mp hai
    exact ⟨l, hl, (hgp l v).mp (mem_real.mpr ⟨_, _, hcs, hkG, subset_snoc _ _ ha⟩)⟩
  have hterm' {l} (hl : l < i) : zfNat (g l) ∈ ran t := by
    obtain ⟨v, hv⟩ := mem_dom.mp (hdt ▸ zfNat_mem_iff.mpr hl : zfNat l ∈ dom t)
    exact mem_ran.mpr ⟨_, (hgp l v).mp (mem_real.mpr ⟨_, _, hcs, hkG, subset_snoc _ _ hv⟩) ▸ hv⟩
  have htG : code t (tail t B) ∈ G := by
    refine hG.upward hkG (code_mem_P hct) (code_le_code hct hcs
      (.step .base (mem_tail.mpr ⟨hkB, htk⟩) htk) fun l hl ↦ ?_)
    exact mem_tail.mpr ⟨tail_subset _ _ hl, (above_snoc_iff.mp (mem_tail.mp hl).2).1⟩
  have hreal (l) : zfNat (g l) ∈ ran (real M.carrier G) := (mem_ran_real hG hgp).mpr ⟨l, rfl⟩
  have hnm : n < g m := lt_of_lt_of_le (by omega) hg.le_apply
  by_cases hA : ∃ j ∈ ZFSet.omega, Low t j ∧ Into M.carrier τ j (code t (tail t B))
  · obtain ⟨j', hj', hl, hi', hp⟩ := (hrel t ht).1 hA (zfNat (g (i - 1))) (hterm' (by omega))
      fun v hv h ↦ by
        obtain ⟨l, hl, rfl⟩ := hterm hv
        exact (zfNat_mem_iff.mp h).not_ge (hg.monotone (by omega))
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
    refine ⟨_, (hval hj').mpr ⟨_, htG, hi'⟩, zfNat_mem_iff.mpr ?_, _, hreal _, hp⟩
    have := hl _ (hterm' hmi)
    rw [zfNat_mem_iff] at this
    omega
  · push Not at hA
    refine ⟨_, hjW, zfNat_mem_iff.mpr (hnm.trans hmj), _, hreal i, (hrel t ht).2 hA _
      (mem_tail.mpr ⟨hkB, htk⟩) _ (zfNat_mem_iff.mpr hi) (fun v hv h ↦ ?_) ?_⟩
    · obtain ⟨l, hl, rfl⟩ := hterm hv
      exact (zfNat_mem_iff.mp h).not_ge (hmin l hl)
    · refine ((hall _ hsn).1 (zfNat (g i)) (mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩) _
        (zfNat_mem_iff.mpr hi)).resolve_right fun ho ↦ ?_
      obtain ⟨q, hq, hqi⟩ := (hval (zfNat_mem_omega j)).mp hjW
      obtain ⟨v, -, hvq, hvk⟩ := hG.directed hq hkG
      exact ho v hvq.mem_left hvk (hqi.mono hvq)

end Generic

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel Forcing.Mathias

universe u

section Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {a b c r C : ZFSet.{u}}

/-- Pairs of the first relation with large second coordinate belong to the second. -/
private def Almost (a b : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ZFSet.pair k j ∈ a → n ∈ j → ZFSet.pair k j ∈ b

private theorem almost2 : Definable2 N Almost := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  unfold Almost
  zfdef

/-- The spread relations of the model. -/
private noncomputable def spreads (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep SpreadIn (powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega))

private theorem mem_spreads : r ∈ spreads N ↔
    r ∈ N ∧ r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ SpreadIn r := by
  rw [spreads, ZFSet.mem_sep, mem_powersetIn (prod_mem omega_mem omega_mem), and_assoc]

private theorem spreads_mem : spreads N ∈ N := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h : Definable1 N SpreadIn := by
    unfold SpreadIn
    zfdef
  exact sep_mem_of_definable h (powersetIn_mem (prod_mem hω hω))

/-- Countably many spread relations are almost contained in one spread relation. -/
private theorem exists_almost_bound (hC : C ∈ N) (hCs : C ⊆ spreads N) (hc : IsCountableIn N C) :
    ∃ b ∈ spreads N, ∀ a ∈ C, Almost a b := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  by_cases hne : ∃ a, a ∈ C
  swap
  · refine ⟨∅, mem_spreads.mpr ⟨trans hω ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun n hn ↦ ⟨n, hn, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩, fun a ha ↦
        (hne ⟨a, ha⟩).elim⟩
  obtain ⟨a, ha⟩ := hne
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hC hω ha hc
  have hgi := isFunction_of_isFunc hgf
  let b := ZFSet.pairSep (fun k j ↦ ∃ i ∈ ZFSet.omega, i ∈ k ∧ i ∈ j ∧
    ∃ a ∈ C, ZFSet.pair i a ∈ g ∧ ZFSet.pair k j ∈ a) ZFSet.omega ZFSet.omega
  have hb {k j : ZFSet.{u}} : ZFSet.pair k j ∈ b ↔ k ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧
      ∃ i ∈ ZFSet.omega, i ∈ k ∧ i ∈ j ∧ ∃ a ∈ C, ZFSet.pair i a ∈ g ∧ ZFSet.pair k j ∈ a :=
    pair_mem_pairSep
  have hsp {a} (ha : a ∈ C) (n : ℕ) : ∃ m : ℕ, ∀ k j : ℕ, ZFSet.pair (zfNat k) (zfNat j) ∈ a →
      k < n ∨ j < n → k < m ∧ j < m := by
    obtain ⟨m, hm, h⟩ := (mem_spreads.mp (hCs ha)).2.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun k j hkj hn ↦ ?_⟩
    simpa only [zfNat_mem_iff] using h _ (zfNat_mem_omega k) _ (zfNat_mem_omega j) hkj
      (by simpa only [zfNat_mem_iff] using hn)
  refine ⟨b, mem_spreads.mpr ⟨pairSep_mem (by zfdef) hω hω, fun z hz ↦ ?_, fun n hn ↦ ?_⟩,
    fun a ha ↦ ?_⟩
  · obtain ⟨k, hk, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    -- Only the first `n` relations matter.
    have hap (i : ℕ) : apply g (zfNat i) ∈ C := apply_mem_codomain hgf (zfNat_mem_omega i)
    choose m hm using fun i : ℕ ↦ hsp (hap i) n
    obtain ⟨c, hc⟩ := ((Set.finite_Iio n).image m).bddAbove
    refine ⟨zfNat c, zfNat_mem_omega c, fun k hk j hj hkj hs ↦ ?_⟩
    obtain ⟨-, -, i, hi, hik, hij, a, -, hia, hkj⟩ := hb.mp hkj
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    simp only [zfNat_mem_iff] at hik hij hs ⊢
    obtain ⟨h1, h2⟩ := hm i k j (apply_eq_of_mem hgi hia ▸ hkj) hs
    have := hc ⟨i, show i < n by omega, rfl⟩
    omega
  · obtain ⟨i, hi, hia⟩ := hgs a ha
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, hm⟩ := hsp ha (i + 1)
    refine ⟨_, zfNat_mem_omega (max m i), fun k hk j hj hkj hmj ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hmj := zfNat_mem_iff.mp hmj
    have hik : i < k := by
      by_contra h
      have := hm k j hkj (.inl (by omega))
      omega
    exact hb.mpr ⟨hk, hj, _, hi, zfNat_mem_iff.mpr hik, zfNat_mem_iff.mpr (by omega), a, ha, hia,
      hkj⟩

/-- Under CH there is a cofinal increasing sequence of spread relations of length `ω₁`. -/
private theorem exists_scale (hCH : CHIn N) :
    ∃ f ∈ N, ZFSet.IsFunc (aleph1In N) (spreads N) f ∧
      (∀ ξ η a b, ZFSet.pair ξ a ∈ f → ZFSet.pair η b ∈ f → ξ ∈ η → Almost a b) ∧
        ∀ r ∈ spreads N, ∃ ξ a, ZFSet.pair ξ a ∈ f ∧ Almost r a := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωω := prod_mem hω hω
  have hu := spreads_mem (N := N)
  have h0 : ∅ ∈ spreads N := mem_spreads.mpr ⟨trans hω ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun n hn ↦ ⟨n, hn, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  have hP := powersetIn_mem hωω
  have h1 : HasInjectionIn N (powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega)) (aleph1In N) :=
    hasInjectionIn_trans hP (powersetIn_mem hω) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hu aleph1In_mem h0
    (hasInjectionIn_trans hu hP aleph1In_mem (hasInjectionIn_of_subset hu ZFSet.sep_subset) h1)
  have hei := isFunction_of_isFunc hef
  have hep {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :=
    pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hξ)
  let Step (α r y : ZFSet.{u}) : Prop := (∀ a ∈ spreads N, ZFSet.pair α a ∈ e → Almost a y) ∧
    ∀ a ∈ spreads N, (∃ ξ ∈ α, ZFSet.pair ξ a ∈ r) → Almost a y
  have hStep : Definable3 N Step := by
    have hal := almost2 (N := N)
    unfold Step
    zfdef [hal]
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In hu h0 hStep
    fun α hα r hr hrf _ ↦ by
      have hαN := trans aleph1In_mem hα
      have hαω := isCountableIn_of_mem_aleph1In hα
      have heu := apply_mem_codomain hef hα
      obtain ⟨Y, hY, h⟩ := exists_almost_bound (C := insert (apply e α) (ran r))
        (insert_mem (trans hu heu) (ran_mem hr)) (fun a ha ↦ by
          rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
          · exact heu
          · obtain ⟨ξ, hξ⟩ := mem_ran.mp ha
            exact (ZFSet.pair_mem_prod.mp (hrf.1 hξ)).2)
        (isCountableIn_insert (trans hu heu) (ran_mem hr) (hasInjectionIn_trans (ran_mem hr) hαN
          omega_mem (hasInjectionIn_ran_of_func hαN hr hrf) hαω))
      refine ⟨Y, hY, fun a _ ha ↦ ?_, fun a _ ⟨ξ, _, hξ⟩ ↦
        h a (ZFSet.mem_insert_of_mem _ (mem_ran.mpr ⟨ξ, hξ⟩))⟩
      exact apply_eq_of_mem hei ha ▸ h _ (ZFSet.mem_insert _ _)
  obtain ⟨hfN, hff⟩ := (mem_funsIn aleph1In_mem hu).mp hf
  have hfi := isFunction_of_isFunc hff
  have hfp {ξ x : ZFSet.{u}} (h : ZFSet.pair ξ x ∈ f) : ξ ∈ aleph1In N ∧ x ∈ spreads N :=
    ZFSet.pair_mem_prod.mp (hff.1 h)
  refine ⟨f, hfN, hff, fun ξ η x y hx hy h ↦ ?_, fun a ha ↦ ?_⟩
  · have h' := (hfs η (hfp hy).1).2 x (hfp hx).2 ⟨ξ, h, mem_restrict.mpr ⟨hx, ξ, h, x, rfl⟩⟩
    rwa [apply_eq_of_mem hfi hy] at h'
  · obtain ⟨ξ, hξ, hξa⟩ := hes a ha
    exact ⟨ξ, _, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ), (hfs ξ hξ).1 a ha hξa⟩

end Tower

section Free

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- **The tower.** Over a model of CH the values of the spread relations at a Mathias real give a
free tower in the extension by this real. Relations of the ground model beyond the tower are read
from it. -/
private theorem exists_tower (hCH : CHIn M.carrier) (hG : IsGeneric (mathiasPoset M.carrier) G) :
    ∃ T ∈ (M.extend _ hG).carrier, IsTowerOn (aleph1In (M.extend _ hG).carrier) T ∧
      FreeIn (M.extend _ hG).carrier T ∧ ∀ ξ x, ZFSet.pair ξ x ∈ T →
        ∃ r ∈ M.carrier, r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ SpreadIn r ∧
          ∀ j ∈ ZFSet.omega, j ∉ x → ∃ k ∈ ran (real M.carrier G), ZFSet.pair k j ∈ r := by
  let V := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In V = aleph1In M.carrier := proper_preserves_aleph1 M _ mathiasPoset_isProper hG
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hm : ran (real M.carrier G) ∈ V := ran_mem (real_mem M hG)
  obtain ⟨f, hf, hff, hinc, hcof⟩ := exists_scale hCH
  have hfi := isFunction_of_isFunc hff
  have hfp {ξ x : ZFSet.{u}} (h : ZFSet.pair ξ x ∈ f) := ZFSet.pair_mem_prod.mp (hff.1 h)
  let Z (a : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun j ↦ ∀ k ∈ ran (real M.carrier G), ZFSet.pair k j ∉ a) ZFSet.omega
  have hZ {a j : ZFSet.{u}} : j ∈ Z a ↔ j ∈ ZFSet.omega ∧
      ∀ k ∈ ran (real M.carrier G), ZFSet.pair k j ∉ a := ZFSet.mem_sep
  have hZV {a} (ha : a ∈ V) : Z a ∈ V := sep_mem_of_definable (by zfdef) hω
  have hu := hsub (spreads_mem (N := M.carrier))
  have hfV := hsub hf
  have hωV : aleph1In M.carrier ∈ V := hsub aleph1In_mem
  let T := ZFSet.pairSep (fun ξ x ↦ ∃ a ∈ spreads M.carrier, ZFSet.pair ξ a ∈ f ∧
    ∀ j ∈ ZFSet.omega, (j ∈ x ↔ ∀ k ∈ ran (real M.carrier G), ZFSet.pair k j ∉ a))
      (aleph1In M.carrier) (powersetIn V ZFSet.omega)
  have hT {ξ x : ZFSet.{u}} : ZFSet.pair ξ x ∈ T ↔ ∃ a, ZFSet.pair ξ a ∈ f ∧ x = Z a := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, hx, a, _, ha, h⟩ ↦ ⟨a, ha, ZFSet.ext fun j ↦ ?_⟩, ?_⟩
    · have hx := ((mem_powersetIn hω).mp hx).2
      exact ⟨fun hj ↦ hZ.mpr ⟨hx hj, (h j (hx hj)).mp hj⟩, fun hj ↦
        (h j (hZ.mp hj).1).mpr (hZ.mp hj).2⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨(hfp ha).1, (mem_powersetIn hω).mpr ⟨hZV (trans hu (hfp ha).2), ZFSet.sep_subset⟩,
        a, (hfp ha).2, ha, fun j hj ↦ hZ.trans (and_iff_right hj)⟩
  have hreal {k : ZFSet.{u}} (hk : k ∈ ran (real M.carrier G)) : k ∈ ZFSet.omega := by
    obtain ⟨i, hi⟩ := mem_ran.mp hk
    exact (ZFSet.pair_mem_prod.mp ((isFunc_real hG).1 hi)).2
  refine ⟨T, pairSep_mem (by zfdef) hωV (powersetIn_mem hω), ⟨fun ξ x hx ↦ ?_, fun ξ hξ ↦ ?_,
    fun ξ η x y hx hy h ↦ ?_⟩, fun A hA hi ↦ ?_, fun ξ x hx ↦ ?_⟩
  · obtain ⟨a, ha, rfl⟩ := hT.mp hx
    have ha' := mem_spreads.mp (hfp ha).2
    refine ⟨h1.symm ▸ (hfp ha).1, ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨j, hj, hnj, h⟩ := omits hG ha'.1 ha'.2.2 hn
    exact ⟨j, hZ.mpr ⟨hj, h⟩, hnj⟩
  · exact ⟨_, hT.mpr ⟨_, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ h1 ▸ hξ), rfl⟩⟩
  · obtain ⟨a, ha, rfl⟩ := hT.mp hx
    obtain ⟨b, hb, rfl⟩ := hT.mp hy
    rcases h with h | rfl
    · obtain ⟨n, hn, h⟩ := hinc _ _ _ _ ha hb h
      refine ⟨n, hn, fun j hj hnj ↦ hZ.mpr ⟨(hZ.mp hj).1, fun k hk hkj ↦ ?_⟩⟩
      exact (hZ.mp hj).2 k hk (h k (hreal hk) j (hZ.mp hj).1 hkj hnj)
    · exact hfi.2 _ _ _ ha hb ▸ .of_subset fun _ h ↦ h
  · obtain ⟨r, hr, hrω, hrs, h⟩ := caught hG hA hi
    obtain ⟨ξ, a, ha, n, hn, hra⟩ := hcof r (mem_spreads.mpr ⟨hr, hrω, hrs⟩)
    refine ⟨ξ, _, hT.mpr ⟨a, ha, rfl⟩, fun ⟨l, hl, hAl⟩ ↦ ?_⟩
    obtain ⟨c, hc, hmax⟩ := omega_max hn hl
    obtain ⟨j, hj, hcj, k, hk, hkj⟩ := h c hc
    obtain ⟨hnj, hlj⟩ := hmax j (hi.1 hj) hcj
    exact (hZ.mp (hAl j hj hlj)).2 k hk (hra k (hreal hk) j (hi.1 hj) hkj hnj)
  · obtain ⟨a, ha, rfl⟩ := hT.mp hx
    obtain ⟨h1, h2, h3⟩ := mem_spreads.mp (hfp ha).2
    refine ⟨a, h1, h2, h3, fun j hj hjZ ↦ ?_⟩
    by_contra! h
    exact hjZ (hZ.mpr ⟨hj, h⟩)

end Free

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel MillerReflect ProperIteration StageReflect Forcing.Mathias

universe u

section Iteration

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- **One step of the iteration.** The Mathias real added at a stage of the iteration is not split
by the sets of this stage, it codes a new relation, and in the last model each infinite set meets
infinitely often the values at this real of some spread relation of the stage. -/
private theorem exists_reader (hCH : CHIn M.carrier) (hG : IsGeneric (mathiasIterPoset M) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hs : insert α α ∈ aleph2In M.carrier) :
    (∃ x ∈ (stage (S := mathiasIterSpec M) hG hs).carrier,
      x ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
        x ∉ (stage (S := mathiasIterSpec M) hG hα).carrier) ∧
    ∃ m ∈ (M.extend _ hG).carrier, IsInfiniteSubOmega m ∧
      (∀ Z ∈ (stage (S := mathiasIterSpec M) hG hα).carrier, ∃ n ∈ ZFSet.omega,
        (∀ k ∈ m, n ∈ k → k ∈ Z) ∨ ∀ k ∈ m, n ∈ k → k ∉ Z) ∧
      ∀ x ∈ (M.extend _ hG).carrier, IsInfiniteSubOmega x →
        ∃ r ∈ (stage (S := mathiasIterSpec M) hG hα).carrier,
          r ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ SpreadIn r ∧
            ∀ n ∈ ZFSet.omega, ∃ j ∈ x, n ∈ j ∧ ∃ k ∈ m, ZFSet.pair k j ∈ r := by
  let S := mathiasIterSpec M
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := Mathias.stage_isGeneric M hG hi
  have hK := Mathias.stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hα)
  -- The next model adds one Mathias real.
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := s.split hK hk (mathiasIterStageQ_eval M hα hK)
  have he : (Mathias.stage M hG hs).carrier = ((Mathias.stage M hG hα).extend _ hH).carrier := he
  have hreal := real_mem (Mathias.stage M hG hα) hH
  have hmem : ran (real (Mathias.stage M hG hα).carrier H) ∈
      ((Mathias.stage M hG hα).extend _ hH).carrier := ran_mem hreal
  have hle := stage_subset (S := S) hG hs
  have hsub : ((Mathias.stage M hG hα).extend _ hH).carrier ⊆ (M.extend _ hG).carrier :=
    fun x hx ↦ hle (he.symm.subset hx)
  have hNCH : CHIn (Mathias.stage M hG hα).carrier :=
    ProperIteration.csIter_ch S hCH allPic_mathias hα (stageGeneric (S := S) hG hα)
  obtain ⟨g, hg, hga, hgp⟩ := exists_terms hH
  refine ⟨⟨_, he.symm.subset hreal, (isFunc_real hH).1, fun h ↦ ?_⟩, _, hsub hmem,
    ⟨fun k hk ↦ ?_, fun n hn ↦ ?_⟩, fun Z hZ ↦ ?_, fun x hx hxi ↦ ?_⟩
  · -- The new real would dominate itself.
    obtain ⟨n, hn, h⟩ := real_dominates hH (mem_omegaFunsIn.mpr ⟨h, isFunc_real hH⟩)
    exact ZFSet.mem_irrefl _ (h n hn fun _ h ↦ h)
  · obtain ⟨i, rfl⟩ := (mem_ran_real hH hgp).mp hk
    exact zfNat_mem_omega _
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, (mem_ran_real hH hgp).mpr ⟨n + 1, rfl⟩,
      zfNat_mem_iff.mpr (n.lt_succ_self.trans_le hg.le_apply)⟩
  · obtain ⟨n, hn, h⟩ := real_homogeneous hH hZ
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨zfNat (g n), zfNat_mem_omega _, h.imp (fun h k hk hnk ↦ ?_) fun h k hk hnk ↦ ?_⟩ <;>
    · obtain ⟨i, rfl⟩ := (mem_ran_real hH hgp).mp hk
      have := hg.lt_iff_lt.mp (zfNat_mem_iff.mp hnk)
      exact hga i ▸ h _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr this.le)
  · obtain ⟨T, hT, htow, hfree, hrel⟩ := exists_tower hNCH hH
    have hT' : T ∈ (Mathias.stage M hG hs).carrier := he.symm.subset hT
    have ha : aleph1In (Mathias.stage M hG hs).carrier =
        aleph1In ((Mathias.stage M hG hα).extend _ hH).carrier := by
      have hprop {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :=
        iter_aleph1 (S := S) (mathiasIterSpec_allProper M) (ZFSet.mem_insert_of_mem _ hβ)
          (Mathias.stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hβ))
      exact ((hprop hs).trans (hprop hα).symm).trans
        (proper_preserves_aleph1 _ _ mathiasPoset_isProper hH).symm
    have hfin := freeIn_mathiasIter hG hs hT' (ha ▸ htow) (hfree.mono he.subset)
    obtain ⟨ξ, y, hy, hxy⟩ := hfin x hx hxi
    obtain ⟨r, hr, hrω, hrs, h⟩ := hrel ξ y hy
    refine ⟨r, hr, hrω, hrs, fun n hn ↦ ?_⟩
    by_contra! hno
    refine hxy ⟨n, hn, fun j hj hnj ↦ ?_⟩
    by_contra hjy
    obtain ⟨k, hk, hkj⟩ := h j (hxi.1 hj) hjy
    exact hno j hj hnj k hk hkj

/-- **The Mathias model has a layered family of relations.** The layers are the relations of the
models of the stages. -/
private theorem layered_mathias (hCH : CHIn M.carrier) (hG : IsGeneric (mathiasIterPoset M) G) :
    LayeredIn (M.extend _ hG).carrier := by
  let S := mathiasIterSpec M
  have hAll : CHStages S := allPic_mathias.chStages hCH
  let W := (finalModel (S := S) hG).carrier
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hZM : Z ∈ M.carrier := prod_mem hωM hωM
  have hZc : IsCountableIn M.carrier Z := isCountableIn_prod hωM hωM isCountableIn_omega
    isCountableIn_omega
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hZ : Z ∈ W := prod_mem hω hω
  have hP : powersetIn W Z ∈ W := powersetIn_mem hZ
  have hA2 : aleph2In M.carrier ∈ W := ground_subset hG aleph2In_mem
  have ho2 := isOrdinal_aleph2In (M := M.carrier)
  let A := Appears S G Z
  have hA : Definable2 W A := appears_def hG hZM
  -- The layer of a stage.
  let L (β : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ A x β) (powersetIn W Z)
  have hL {β x : ZFSet.{u}} : x ∈ L β ↔ (x ∈ W ∧ x ⊆ Z) ∧ A x β := by
    rw [ZFSet.mem_sep, mem_powersetIn hZ]
  have hLW {β} (hβ : β ∈ W) : L β ∈ W := sep_mem_of_definable (by zfdef [hA]) hP
  have hLs {β x : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      x ∈ L β ↔ x ∈ (stage (S := S) hG hβ).carrier ∧ x ⊆ Z := by
    rw [hL]
    exact ⟨fun ⟨⟨_, h⟩, h'⟩ ↦ ⟨(appears_iff hG hβ hZM h).mp h', h⟩, fun ⟨h, h'⟩ ↦
      ⟨⟨stage_subset hG hβ h, h'⟩, (appears_iff hG hβ hZM h').mpr h⟩⟩
  have hLm {β γ : ZFSet.{u}} (h : β ⊆ γ) : L β ⊆ L γ := fun x hx ↦
    hL.mpr ⟨(hL.mp hx).1, (hL.mp hx).2.mono h⟩
  have hLne {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) : ¬ L (insert β β) ⊆ L β := fun h ↦ by
    have hs := isLimitOrdinal_aleph2In.2.2 β hβ
    obtain ⟨⟨x, hx, hxZ, hxn⟩, -⟩ := exists_reader hCH hG hβ hs
    exact hxn ((hLs hβ).mp (h ((hLs hs).mpr ⟨hx, hxZ⟩))).1
  have hLlt {β γ : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hγ : γ ∈ aleph2In M.carrier)
      (h : L γ ⊆ L β) : γ ⊆ β := by
    rcases (ho2.mem hβ).mem_trichotomous (ho2.mem hγ) with h' | rfl | h'
    · refine (hLne hβ ((hLm fun x hx ↦ ?_).trans h)).elim
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact h'
      · exact (ho2.mem hγ).isTransitive _ h' hx
    · exact fun _ h ↦ h
    · exact (ho2.mem hβ).isTransitive _ h'
  have hLd : Definable2 W fun C β ↦ C = L β := by
    change DefinablePred W fun ρ ↦ ρ 0 = L (ρ 1)
    refine DefinablePred.of_iff (P := fun ρ ↦ (∀ x ∈ ρ 0, x ∈ powersetIn W Z ∧ A x (ρ 1)) ∧
      ∀ x ∈ powersetIn W Z, A x (ρ 1) → x ∈ ρ 0) (by zfdef [hA]) fun ρ _ ↦ ?_
    exact ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sep.mpr (h.1 x hx), fun hx ↦
      h.2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩, fun h ↦ h ▸
        ⟨fun _ hx ↦ ZFSet.mem_sep.mp hx, fun _ h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩
  let 𝒞 := ZFSet.sep (fun C ↦ ∃ β ∈ aleph2In M.carrier, C = L β) (powersetIn W (powersetIn W Z))
  have h𝒞W : 𝒞 ∈ W := sep_mem_of_definable (by zfdef [hLd]) (powersetIn_mem hP)
  have h𝒞 {C : ZFSet.{u}} : C ∈ 𝒞 ↔ ∃ β ∈ aleph2In M.carrier, C = L β := by
    refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨β, hβ, rfl⟩ := h
    exact (mem_powersetIn hP).mpr ⟨hLW (trans hA2 hβ), ZFSet.sep_subset⟩
  -- Families of layers of size at most `ℵ₁` are bounded.
  have hbound (𝒟) (h𝒟 : 𝒟 ∈ W) (h𝒟s : 𝒟 ⊆ 𝒞) (h1 : HasInjectionIn W 𝒟 (aleph1In W)) :
      ∃ β ∈ aleph2In M.carrier, ∀ D ∈ 𝒟, D ⊆ L β := by
    obtain ⟨β, hβ, h⟩ := uniform_of_chStages (T := fun D β ↦ ∀ x ∈ D, A x β) hG hAll h𝒟 h1
      (by zfdef [hA]) (fun D hD ↦ by
        obtain ⟨β, hβ, rfl⟩ := h𝒞.mp (h𝒟s hD)
        exact ⟨β, hβ, fun x hx ↦ (hL.mp hx).2⟩) fun D _ β γ hs h x hx ↦ (h x hx).mono hs
    refine ⟨β, hβ, fun D hD x hx ↦ ?_⟩
    obtain ⟨γ, _, rfl⟩ := h𝒞.mp (h𝒟s hD)
    exact hL.mpr ⟨(hL.mp hx).1, h _ hD x hx⟩
  refine ⟨𝒞, h𝒞W, fun C hC ↦ ?_, fun r hr hrZ ↦ ?_, fun 𝒟 h𝒟 h𝒟s ⟨D, hD, hD'⟩ ↦ ?_,
    fun 𝒟 h𝒟 h𝒟s h1 ↦ ?_, fun 𝒟 h𝒟 h𝒟s h1 hcd ↦ ?_⟩
  · obtain ⟨β, hβ, rfl⟩ := h𝒞.mp hC
    refine ⟨fun r hr ↦ (hL.mp hr).1.2, ?_⟩
    have he : L β = powersetIn (stage (S := S) hG hβ).carrier Z := ZFSet.ext fun x ↦
      (hLs hβ).trans (mem_powersetIn (ground_stage hG hβ hZM)).symm
    exact he ▸ small_of_chStages hG hAll hβ hZM hZc
  · obtain ⟨β, hβ, h⟩ := appears_of_chStages hG hAll hZM hZc hr hrZ
    exact ⟨_, h𝒞.mpr ⟨β, hβ, rfl⟩, hL.mpr ⟨⟨hr, hrZ⟩, h⟩⟩
  · -- The least stage in question gives the least layer.
    obtain ⟨β, rfl, -⟩ : ∃ β, D = L β ∧ True := by
      obtain ⟨β, -, h⟩ := h𝒞.mp hD
      exact ⟨β, h, trivial⟩
    obtain ⟨γ, hγ, hγe⟩ := h𝒞.mp hD
    obtain ⟨δ, ⟨hδ, hδD⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {δ | δ ∈ aleph2In M.carrier ∧ L δ ∈ 𝒟} ⟨γ, hγ, hγe ▸ hD'⟩
    refine ⟨_, hδD, fun E hE ↦ ?_⟩
    obtain ⟨ε, hε, rfl⟩ := h𝒞.mp (h𝒟s hE)
    refine hLm ?_
    rcases (ho2.mem hδ).mem_trichotomous (ho2.mem hε) with h | rfl | h
    · exact (ho2.mem hε).isTransitive _ h
    · exact fun _ h ↦ h
    · exact (hmin ε ⟨hε, hE⟩ h).elim
  · obtain ⟨β, hβ, h⟩ := hbound 𝒟 h𝒟 h𝒟s h1
    refine ⟨_, h𝒞.mpr ⟨_, isLimitOrdinal_aleph2In.2.2 β hβ, rfl⟩, fun D hD ↦
      ⟨(h D hD).trans (hLm fun _ h ↦ ZFSet.mem_insert_of_mem _ h), ?_⟩⟩
    rintro rfl
    exact hLne hβ (h _ hD)
  · -- The supremum of the stages has uncountable cofinality.
    obtain ⟨β, hβ, hb⟩ := hbound 𝒟 h𝒟 h𝒟s h1
    have h𝒟W : 𝒟 ∈ W := h𝒟
    let α := ZFSet.sep (fun ξ ↦ ∃ D ∈ 𝒟, ∃ γ ∈ aleph2In M.carrier, D = L γ ∧ ξ ∈ γ)
      (aleph2In M.carrier)
    have hαW : α ∈ W := sep_mem_of_definable (by zfdef [hLd]) hA2
    have hαm {ξ : ZFSet.{u}} : ξ ∈ α ↔ ∃ γ ∈ aleph2In M.carrier, L γ ∈ 𝒟 ∧ ξ ∈ γ := by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, D, hD, γ, hγ, he, hξ⟩ ↦ ⟨γ, hγ, he ▸ hD, hξ⟩,
        fun ⟨γ, hγ, hD, hξ⟩ ↦ ⟨ho2.isTransitive _ hγ hξ, _, hD, γ, hγ, rfl, hξ⟩⟩
    have hαt : α.IsTransitive := fun ξ hξ x hx ↦ by
      obtain ⟨γ, hγ, hD, h⟩ := hαm.mp hξ
      exact hαm.mpr ⟨γ, hγ, hD, (ho2.mem hγ).isTransitive _ h hx⟩
    have hαo : α.IsOrdinal := ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
      ⟨hαt, fun ξ hξ ↦ ho2.mem (ZFSet.sep_subset hξ)⟩
    have hαβ : α ⊆ β := fun ξ hξ ↦ by
      obtain ⟨γ, hγ, hD, h⟩ := hαm.mp hξ
      exact hLlt hβ hγ (hb _ hD) h
    have hα : α ∈ aleph2In M.carrier := by
      rcases hαo.mem_trichotomous (ho2.mem hβ) with h | h | h
      · exact ho2.isTransitive _ hβ h
      · exact h ▸ hβ
      · exact (ZFSet.mem_irrefl _ (hαβ h)).elim
    have hup {E : ZFSet.{u}} (hE : E ∈ 𝒟) : ∃ γ ∈ α, E = L γ := by
      obtain ⟨γ, hγ, rfl⟩ := h𝒞.mp (h𝒟s hE)
      obtain ⟨D, hD, h⟩ := hcd {L γ} (singleton_mem (trans h𝒟 hE))
        (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hE) (isCountableIn_singleton (trans h𝒟 hE))
      obtain ⟨δ, hδ, rfl⟩ := h𝒞.mp (h𝒟s hD)
      obtain ⟨h1, h2⟩ := h _ (ZFSet.mem_singleton.mpr rfl)
      refine ⟨γ, hαm.mpr ⟨δ, hδ, hD, ?_⟩, rfl⟩
      rcases (ho2.mem hγ).mem_trichotomous (ho2.mem hδ) with h | rfl | h
      · exact h
      · exact (h2 rfl).elim
      · exact (h2 (ZFSet.ext fun x ↦ ⟨fun h ↦ h1 h, fun hx ↦
          hLm ((ho2.mem hγ).isTransitive _ h) hx⟩)).elim
    have hcb : CountablyBounded W α := by
      intro c hc hcα hcc
      obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hc h𝒟
        (R := fun ξ D ↦ ∃ γ ∈ aleph2In M.carrier, D = L γ ∧ ξ ∈ γ) (by zfdef [hLd])
        fun ξ hξ ↦ by
          obtain ⟨γ, hγ, hD, h⟩ := hαm.mp (hcα hξ)
          exact ⟨_, hD, γ, hγ, rfl, h⟩
      obtain ⟨D, hD, h⟩ := hcd (ran g) (ran_mem hg) (fun x hx ↦ by
        obtain ⟨ξ, hξ⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hgf.1 hξ)).2)
        (hasInjectionIn_trans (ran_mem hg) hc hω (hasInjectionIn_ran_of_func hc hg hgf) hcc)
      obtain ⟨δ, hδ, rfl⟩ := hup hD
      refine ⟨δ, hδ, fun ξ hξ ↦ ?_⟩
      have hp := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hξ)
      obtain ⟨γ, hγ, he, hξγ⟩ := hgs _ _ hp
      exact hLlt (ho2.isTransitive _ hα hδ) hγ (he ▸ (h _ (mem_ran.mpr ⟨ξ, hp⟩)).1) hξγ
    obtain ⟨-, m, hm, hmi, hhom, hread⟩ := exists_reader hCH hG hα
      (isLimitOrdinal_aleph2In.2.2 α hα)
    have hin {C r : ZFSet.{u}} (hC : C ∈ 𝒟) (hr : r ∈ C) :
        r ∈ (stage (S := S) hG hα).carrier := by
      obtain ⟨γ, hγ, rfl⟩ := hup hC
      exact ((hLs hα).mp (hLm (hαt _ hγ) hr)).1
    refine ⟨m, hm, hmi, fun C hC r hr s hs ↦ ?_, fun x hx hxi ↦ ?_⟩
    · have hr' := hin hC hr
      have hs' := hin hC hs
      have hω' : ZFSet.omega.{u} ∈ (stage (S := S) hG hα).carrier := omega_mem
      obtain ⟨n, hn, h⟩ := hhom (ZFSet.sep (fun k ↦ ∃ j ∈ ZFSet.omega,
        ZFSet.pair ∅ j ∈ s ∧ ZFSet.pair k j ∈ r) ZFSet.omega) (by
          have h0 := trans hω' ZFSet.omega_zero
          exact sep_mem_of_definable (by zfdef) hω')
      refine ⟨n, hn, h.imp (fun h k hk hnk ↦ (ZFSet.mem_sep.mp (h k hk hnk)).2)
        fun h k hk hnk j hj h1 h2 ↦ h k hk hnk (ZFSet.mem_sep.mpr ⟨hmi.1 hk, j, hj, h1, h2⟩)⟩
    · obtain ⟨r, hr, hrZ, hrs, h⟩ := hread x hx hxi
      obtain ⟨γ, hγ, hγr⟩ := earlier hG (ho2.isTransitive _ hα) hαo (trans aleph2In_mem hα) hcb
        hZM hZc (stage_subset hG hα hr) hrZ ((appears_iff hG hα hZM hrZ).mpr hr)
      obtain ⟨δ, hδ, hD, hγδ⟩ := hαm.mp hγ
      exact ⟨_, hD, r, hL.mpr ⟨⟨stage_subset hG hα hr, hrZ⟩,
        hγr.mono ((ho2.mem hδ).isTransitive _ hγδ)⟩, hrs, h⟩

end Iteration

end TopologyByExample.OpenProblems.Resolved.TbeOp3673

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3673

open Forcing TransitiveModel MillerReflect ProperIteration StageReflect

universe u

/-- Every collection of at most ℵ₁ dense families has a simultaneous almost refinement. -/
@[expose] public def Higher (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ D ∈ V, HasInjectionIn V D (aleph1In V) →
    (∀ d ∈ D, d ⊆ powersetIn V ZFSet.omega ∧
      ∀ x ∈ powersetIn V ZFSet.omega, IsInfiniteSubOmega x →
        ∃ a ∈ d, IsInfiniteSubOmega a ∧ a ⊆ x) →
    ∃ b ∈ V, IsInfiniteSubOmega b ∧ ∀ d ∈ D, ∃ a ∈ d, Forcing.AlmostSubset b a

/-- The simultaneous refinement assertion has a first-order sentence. -/
private theorem higher_sentence : HasSentence.{0} Higher :=
  HasSentence.of_uniform (by unfold Higher; uform_auto)

section Reflection

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G) {D : ZFSet.{u}}

private theorem dense_trace (hAll : CHStages S) (hd : D ∈ (finalModel hG).carrier)
    (hsmall : HasInjectionIn (finalModel hG).carrier D (aleph1In (finalModel hG).carrier))
    (h : ∀ d ∈ D, d ⊆ powersetIn (finalModel hG).carrier ZFSet.omega ∧
      ∀ x ∈ powersetIn (finalModel hG).carrier ZFSet.omega, IsInfiniteSubOmega x →
        ∃ a ∈ d, IsInfiniteSubOmega a ∧ a ⊆ x) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ d ∈ D,
      ∃ E ∈ (stage hG hα).carrier, E ⊆ d ∧
        ∀ x ∈ (stage hG hα).carrier, IsInfiniteSubOmega x →
          ∃ a ∈ E, IsInfiniteSubOmega a ∧ a ⊆ x := by
  let N := (finalModel hG).carrier
  have : TransitiveModel N := (finalModel hG).model
  obtain ⟨C, hc, U, hs, hss, hh, hcover⟩ := representatives (N := N) _ hG hd rfl hsmall
  let R := powersetIn N ZFSet.omega
  have hR : R ∈ N := powersetIn_mem omega_mem
  let L x σ β := ∃ a ∈ R, IsInfiniteSubOmega a ∧ a ⊆ x ∧ FamilyTrace S G C σ a β
  have hL : Definable3 N L := by
    unfold L
    zfdef [definable1_infiniteSubOmega (M := N), familyTrace_def hG hc]
  let T x β := IsInfiniteSubOmega x → ∀ σ ∈ U, L x σ β
  have hT : Definable2 N T := by
    unfold T
    zfdef [definable1_infiniteSubOmega (M := N), hL]
  have hmono (x σ β γ) (hb : β ⊆ γ) (ht : L x σ β) : L x σ γ := by
    obtain ⟨a, ha, hi, hx, he⟩ := ht
    exact ⟨a, ha, hi, hx, he.mono hb⟩
  have htest (x) (hx : x ∈ R) : ∃ β ∈ aleph2In M.carrier, T x β := by
    by_cases hi : IsInfiniteSubOmega x
    · have hex (σ) (hσ : σ ∈ U) : ∃ β ∈ aleph2In M.carrier, L x σ β := by
        obtain ⟨hσc, hn, hD⟩ := hh σ hσ
        obtain ⟨a, ha, hai, hax⟩ := (h _ hD).2 x hx hi
        have har := (h _ hD).1 ha
        obtain ⟨β, hb, ht⟩ := familyTrace_eventually_of_chStages hG hAll hc hσc hn ha har
        exact ⟨β, hb, a, har, hai, hax, ht⟩
      have hdx : Definable2 N (L x) := hL.spec (trans hR hx)
      obtain ⟨β, hb, ht⟩ := uniform_of_chStages hG hAll hs hss hdx hex
        (fun σ _ ↦ hmono x σ)
      exact ⟨β, hb, fun _ ↦ ht⟩
    exact ⟨_, aleph1In_mem_aleph2In, fun hi' ↦ (hi hi').elim⟩
  obtain ⟨α, hα, -, ht⟩ := reflect_of_chStages hG hAll omega_mem
    (hasInjectionIn_refl omega_mem) hT htest
    (fun x _ β γ hsub hb hi σ hσ ↦ hmono x σ β γ hsub (hb hi σ hσ))
  refine ⟨α, hα, fun d hD ↦ ?_⟩
  obtain ⟨σ, hσ, rfl⟩ := hcover d hD
  have hdef := familyTrace_early_def hG hα hc (hh σ hσ).1
  have sound {a : ZFSet.{u}} := familyTrace_sound (a := a) hG hα hc (hh σ hσ).1 (hh σ hσ).2.1
  refine ⟨_, sep_mem_of_definable hdef (powersetIn_mem omega_mem), fun a ha ↦ ?_,
    fun x hx hi ↦ ?_⟩
  · obtain ⟨has, he⟩ := ZFSet.mem_sep.mp ha
    exact (sound he ((mem_powersetIn omega_mem).mp has).2).1
  obtain ⟨a, -, hai, hax, he⟩ := ht x ((mem_powersetIn omega_mem).mpr ⟨hx, hi.1⟩) hi σ hσ
  exact ⟨a, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr
    ⟨(sound he hai.1).2, hai.1⟩, he⟩, hai, hax⟩

end Reflection

section MathiasReal

open Forcing.Mathias

private theorem meets (N : CTM.{u}) {G : Set ZFSet.{u}}
    (hg : IsGeneric (mathiasPoset N.carrier) G) :
    ∃ b ∈ (N.extend _ hg).carrier, IsInfiniteSubOmega b ∧
      ∀ E ∈ N.carrier, (∀ x ∈ N.carrier, IsInfiniteSubOmega x →
        ∃ a ∈ E, IsInfiniteSubOmega a ∧ a ⊆ x) →
          ∃ a ∈ E, Forcing.AlmostSubset b a := by
  have : TransitiveModel (N.extend _ hg).carrier := (N.extend _ hg).model
  have hf := isFunc_real hg
  have hx := isFunction_of_isFunc hf
  refine ⟨ran (real N.carrier G), ran_mem (real_mem N hg), ⟨fun v hv ↦ ?_, fun n hn ↦ ?_⟩,
    fun E hE hd ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hv
    exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    let g (m : ℕ) := apply (real N.carrier G) (zfNat m)
    have hgω (m : ℕ) : g m ∈ ZFSet.omega := apply_mem_codomain hf (zfNat_mem_omega m)
    have hl (m : ℕ) : zfNat m ⊆ g m := by
      induction m with
      | zero => exact ZFSet.empty_subset _
      | succ m ih =>
        have hm : g m ∈ g (m + 1) :=
          real_strictMono hg (zfNat_mem_omega _) (zfNat_mem_iff.mpr m.lt_succ_self)
        obtain ⟨k, hk⟩ := mem_omega_iff.mp (hgω m)
        obtain ⟨j, hj⟩ := mem_omega_iff.mp (hgω (m + 1))
        rw [hk] at ih
        rw [hk, hj] at hm
        rw [hj]
        exact zfNat_subset_iff.mpr (Nat.succ_le_of_lt
          ((zfNat_subset_iff.mp ih).trans_lt (zfNat_mem_iff.mp hm)))
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hx
      ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega (n + 1))⟩,
      hl (n + 1) (zfNat_mem_iff.mpr n.lt_succ_self)⟩
  obtain ⟨s, B, hB, hs, -, ht⟩ := generic_fusion hg hg.one_mem
    (R := fun _ X ↦ ∃ a ∈ E, X ⊆ a) (by zfdef)
    (fun _ _ _ _ _ hYX _ ⟨a, ha, h⟩ ↦ ⟨a, ha, fun _ hy ↦ h (hYX hy)⟩) fun t X hX _ ↦ by
      obtain ⟨a, ha, hi, has⟩ := hd X hX.mem hX.inf
      exact ⟨a, hX.shrink (trans hE ha) hi has, has, a, ha, fun _ h ↦ h⟩
  obtain ⟨a, ha, hBa⟩ := ht s .base
  rw [hB.tail_eq] at hBa
  have hdom := finSeqs_dom_mem_omega hB.seq
  refine ⟨a, ha, _, apply_mem_codomain hf hdom, fun v hv hkv ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_ran.mp hv
  have hio := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
  have he := apply_eq_of_mem hx hi
  by_cases his : i ∈ dom s
  · exact (ZFSet.mem_asymm hkv (he ▸ real_strictMono hg hdom his)).elim
  obtain ⟨_, k, -, hk, -, -, hk', -⟩ := exists_branch hg hB hs hio his
  exact hBa (he ▸ hk' ▸ hk)

end MathiasReal

/-- One-coordinate distributivity in the countable support Mathias iteration over CH. -/
private theorem higher_mathias (M : CTM.{u}) (hc : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric (mathiasIterPoset M) G) : Higher (M.extend _ hg).carrier := by
  intro D hD hsmall h
  obtain ⟨α, hα, ht⟩ := dense_trace (S := mathiasIterSpec M) hg (allPic_mathias.chStages hc)
    hD hsmall h
  obtain ⟨H, hH, hsub⟩ := exists_step (S := mathiasIterSpec M) hg hα
  have he := supplies_mathias.stage α hα _ (generic_upTo (S := mathiasIterSpec M) hg hα)
  revert H
  rw [he]
  intro H hH hsub
  obtain ⟨b, hb, hi, hmeet⟩ := meets _ hH
  refine ⟨b, hsub hb, hi, fun d hd ↦ ?_⟩
  obtain ⟨E, hE, he', hr⟩ := ht d hd
  obtain ⟨a, ha, hba⟩ := hmeet E hE hr
  exact ⟨a, he' ha, hba⟩

open CardinalCharacteristics Cardinal Set MillerBridge UniverseCode

private theorem dense_iff {D : Set (Set (Set ℕ))} :
    (∀ d ∈ R.pow.subsetCode D, d ⊆ powersetIn U ZFSet.omega ∧
      ∀ x ∈ powersetIn U ZFSet.omega, IsInfiniteSubOmega x →
        ∃ a ∈ d, IsInfiniteSubOmega a ∧ a ⊆ x) ↔
    ∀ d ∈ D, ∀ x : Set ℕ, x.Infinite → ∃ a ∈ d, a.Infinite ∧ a ⊆ x := by
  refine R.pow.all_subset_iff.trans (forall₂_congr fun d _ ↦ ?_)
  rw [and_iff_right (mem_powersetIn_univ.mp (R.pow.mem d)), R.all_iff]
  exact forall_congr' fun x ↦ imp_congr MillerBridge.infinite_iff
    (R.ex_subset_iff.trans (exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr MillerBridge.infinite_iff MillerBridge.subset_iff))

private theorem diagonal_iff {D : Set (Set (Set ℕ))} :
    (∃ b ∈ U, IsInfiniteSubOmega b ∧
      ∀ d ∈ R.pow.subsetCode D, ∃ a ∈ d, Forcing.AlmostSubset b a) ↔
    ∃ b : Set ℕ, b.Infinite ∧ ∀ d ∈ D, ∃ a ∈ d, b ⊆* a := by
  have aux (b : Set ℕ) :
      (∀ d ∈ R.pow.subsetCode D, ∃ a ∈ d, Forcing.AlmostSubset (R.enc b) a) ↔
      ∀ d ∈ D, ∃ a ∈ d, b ⊆* a :=
    R.pow.all_subset_iff.trans (forall₂_congr fun _ _ ↦
      R.ex_subset_iff.trans (exists_congr fun _ ↦ and_congr_right fun _ ↦
        TowerFamily.almostSubset_iff))
  constructor
  · rintro ⟨b, _, hi, ha⟩
    obtain ⟨b, rfl⟩ := (R.mem_iff _).mp (mem_powersetIn_univ.mpr hi.1)
    exact ⟨b, MillerBridge.infinite_iff.mp hi, (aux b).mp ha⟩
  rintro ⟨b, hi, ha⟩
  exact ⟨_, mem_univ _, MillerBridge.infinite_iff.mpr hi, (aux b).mpr ha⟩

/-- In the full universe the refinement principle says exactly that ℵ₁ is below
the distributivity number. -/
private theorem higher_iff : Higher (univ : Set ZFSet.{0}) ↔ ℵ₁ < distributivityNumber := by
  classical
  constructor
  · intro h
    obtain ⟨C, hc, ⟨Y, hy, hno⟩, he⟩ := exists_distributivityNumber
    by_contra! hle
    let e := Set.Infinite.natEmbedding Y hy
    let f (n : ℕ) := (e n).val
    have hf : Function.Injective f := Subtype.val_injective.comp e.injective
    let d (G : Set (Set ℕ)) := {A | f '' A ∈ G}
    have hd : ∀ G ∈ d '' C, ∀ x : Set ℕ, x.Infinite → ∃ a ∈ G, a.Infinite ∧ a ⊆ x := by
      rintro _ ⟨G, hG, rfl⟩ x hx
      obtain ⟨B, hb, hbx⟩ := (hc G hG).2.2 _ (hx.image hf.injOn)
      have hr := hbx.trans (image_subset_range _ _)
      refine ⟨f ⁻¹' B, ?_, ((hc G hG).1 B hb).preimage hr, fun n hn ↦ ?_⟩
      · change f '' (f ⁻¹' B) ∈ G
        rwa [image_preimage_eq_of_subset hr]
      obtain ⟨m, hm, hm'⟩ := hbx hn
      exact hf hm' ▸ hm
    obtain ⟨b, hb, hmeet⟩ := diagonal_iff.mp (h _ (mem_univ _)
      (R.pow.small_iff.mpr (mk_image_le.trans (he.le.trans hle))) (dense_iff.mpr hd))
    obtain ⟨G, hG, hn⟩ := hno (f '' b) (image_subset_iff.mpr fun n _ ↦ (e n).property)
      (hb.image hf.injOn)
    obtain ⟨a, ha, hba⟩ := hmeet _ (mem_image_of_mem d hG)
    apply hn
    refine (hc G hG).2.1 _ ha _ (hb.image hf.injOn) ((hba.image f).subset ?_)
    rintro _ ⟨⟨x, hx, rfl⟩, hn⟩
    exact ⟨x, ⟨hx, fun ha ↦ hn (mem_image_of_mem _ ha)⟩, rfl⟩
  intro h D _ hs hd
  have hD : D ⊆ powersetIn U (powersetIn U ZFSet.omega) :=
    fun d hh ↦ mem_powersetIn_univ.mpr (hd d hh).1
  obtain ⟨D, rfl⟩ := (R.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hD)
  let F (d : Set (Set ℕ)) := {x : Set ℕ | x.Infinite ∧ ∃ a ∈ d, x ⊆* a}
  have hF : ∀ G ∈ F '' D, DenseOpenFamily G := by
    rintro _ ⟨d, hmem, rfl⟩
    refine denseOpenFamily_below fun X hx ↦ ?_
    obtain ⟨a, ha, hi, hsub⟩ := dense_iff.mp hd d hmem X hx
    exact ⟨a, ha, hi.mono (subset_inter hsub Subset.rfl)⟩
  obtain ⟨B, -, hb, hf⟩ := exists_common_member hF
    ((mk_image_le.trans (R.pow.small_iff.mp hs)).trans_lt h) infinite_univ
  exact diagonal_iff.mpr ⟨B, hb, fun d hd ↦ (hf _ (mem_image_of_mem F hd)).2⟩

/-- The hypothesis: `ℵ₁` is below the distributivity number, and there is a layered family of
relations. It holds in the Mathias model. -/
@[expose] public def Hypothesis : Prop :=
  ℵ₁ < distributivityNumber ∧ LayeredIn (univ : Set ZFSet.{0})

private theorem witnesses (M : CTM.{0}) (hc : CHIn M.carrier) {G : Set ZFSet.{0}}
    (hg : IsGeneric (mathiasIterPoset M) G) : (M.extend _ hg).Witnesses Hypothesis :=
  (CTM.Witnesses.of_sentence higher_sentence higher_iff (higher_mathias M hc hg)).and
    (CTM.Witnesses.of_sentence layeredIn_sentence Iff.rfl (layered_mathias hc hg))

/-- The hypothesis is consistent with ZFC. It holds in the Mathias model. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (by
    obtain ⟨M, hc⟩ := exists_ctm_ch_constructible.{0}
    obtain ⟨G, hg, -⟩ := exists_generic M _ (mathiasIterPoset M).one_mem_P
    exact (witnesses M hc hg).consistent)

/-- **TBE-OP-3673, the consistent side.** -/
public theorem proved (h : Hypothesis) :
    Opit1SetTheoretic.HartVanMillWeakNovakNumberPowersStrictDrop :=
  (layered_of h.2).drop h.1

end TopologyByExample.OpenProblems.Resolved.TbeOp3673
