/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.Resolved.WeakBase
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A large space of countable spread, and iterated sequences

* On a well-ordered set let `U` be open if it contains all but finitely many of the points below
  each of its points. A discrete set has only finitely many elements below each of its elements,
  so it is countable, and the space is totally disconnected. There is no bound on the cardinality.
* Points `y j` converging to `x`, and points `p n m` such that `p n m → y j` for `n < j`. Then the
  sequences `p n 0, p n 1, …` converge to `x`, and choosing one point of each gives a closed set.
  The topology is determined by convergent sequences that are Hausdorff subspaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LongCofinite

section Long

variable {W : Type} [LinearOrder W]

/-- `U` is open if it contains all but finitely many points below each of its points. -/
@[implicit_reducible]
private def longTopology (W : Type) [LinearOrder W] : TopologicalSpace W where
  IsOpen U := ∀ x ∈ U, (Iic x \ U).Finite
  isOpen_univ := fun x _ ↦ by simp
  isOpen_inter U V hU hV := fun x hx ↦ by
    refine ((hU x hx.1).union (hV x hx.2)).subset ?_
    intro y hy
    by_cases h : y ∈ U
    · exact Or.inr ⟨hy.1, fun h' ↦ hy.2 ⟨h, h'⟩⟩
    · exact Or.inl ⟨hy.1, h⟩
  isOpen_sUnion S hS := fun x ⟨U, hU, hx⟩ ↦ by
    refine (hS U hU x hx).subset ?_
    exact fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 ⟨U, hU, h⟩⟩

attribute [local instance] longTopology

private theorem isOpen_long {U : Set W} : IsOpen U ↔ ∀ x ∈ U, (Iic x \ U).Finite := Iff.rfl

private theorem countableSpread : CountableSpread W := by
  refine ⟨fun S hS ↦ ?_⟩
  have hfin : ∀ s ∈ S, (S ∩ Iio s).Finite := by
    intro s hs
    have := hS.to_subtype
    obtain ⟨U, hU, hUs⟩ := isOpen_induced_iff.mp (isOpen_discrete ({⟨s, hs⟩} : Set S))
    have hsU : s ∈ U := by
      have : (⟨s, hs⟩ : S) ∈ Subtype.val ⁻¹' U := hUs ▸ rfl
      exact this
    refine (isOpen_long.mp hU s hsU).subset fun x hx ↦ ⟨(show x < s from hx.2).le, fun h ↦ ?_⟩
    have : (⟨x, hx.1⟩ : S) ∈ ({⟨s, hs⟩} : Set S) := hUs ▸ h
    exact (show x < s from hx.2).ne (congrArg Subtype.val this)
  have hinj : InjOn (fun s ↦ (S ∩ Iio s).ncard) S := by
    have key : ∀ s ∈ S, ∀ t ∈ S, s < t → (S ∩ Iio s).ncard < (S ∩ Iio t).ncard := by
      intro s hs t ht hst
      refine ncard_lt_ncard ⟨fun x hx ↦ ⟨hx.1, (show x < s from hx.2).trans hst⟩, fun h ↦ ?_⟩
        (hfin t ht)
      exact lt_irrefl s (h ⟨hs, hst⟩).2
    intro s hs t ht h
    by_contra hne
    obtain h' | h' := lt_or_gt_of_ne hne
    · exact (key s hs t ht h').ne h
    · exact (key t ht s hs h').ne' h
  exact countable_of_injective_of_countable_image hinj (to_countable _)

private theorem totallyDisconnected [WellFoundedLT W] : IsTotallyDisconnected (univ : Set W) := by
  intro T _ hT x hx y hy
  by_contra hne
  obtain ⟨m, hm, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := W)) T ⟨x, hx⟩
  obtain ⟨z, hz, hzm⟩ : ∃ z ∈ T, z ≠ m := by
    by_cases h : x = m
    · exact ⟨y, hy, fun h' ↦ hne (h.trans h'.symm)⟩
    · exact ⟨x, hx, h⟩
  obtain ⟨w, hwT, hw, hwm⟩ := hT (Iic m) {m}ᶜ
    (isOpen_long.mpr fun a ha ↦ finite_empty.subset fun b hb ↦
      hb.2 ((show b ≤ a from hb.1).trans ha))
    (isOpen_long.mpr fun a _ ↦ (finite_singleton m).subset fun b hb ↦ not_not.mp hb.2)
    (fun a _ ↦ by
      by_cases h : a = m
      · exact Or.inl (show a ≤ m from h.le)
      · exact Or.inr h) ⟨m, hm, self_mem_Iic⟩ ⟨z, hz, hzm⟩
  exact hwm (le_antisymm hw (not_lt.mp (hmin w hwT)))

end Long

open FrontierMined in
/-- A space of countable spread with a countable dispersion set can have more than `2 ^ 𝔠`
points. -/
theorem op11458 : RankedTriple0817 := by
  obtain ⟨o, w, -⟩ := Cardinal.exists_ord_eq_type_lt (Order.succ (2 ^ 𝔠) : Cardinal.{0}).out
  let _ := longTopology (Order.succ (2 ^ 𝔠) : Cardinal.{0}).out
  refine ⟨(Order.succ (2 ^ 𝔠) : Cardinal.{0}).out, inferInstance, ?_, countableSpread,
    ⟨∅, countable_empty, compl_empty ▸ totallyDisconnected⟩⟩
  rw [Cardinal.mk_out]
  exact (Order.lt_succ _).not_ge

/-! ### Iterated sequences -/

private abbrev Iter : Type := Option ℕ ⊕ ℕ × ℕ

private abbrev x₀ : Iter := .inl none
private abbrev y (j : ℕ) : Iter := .inl (some j)
private abbrev q (n m : ℕ) : Iter := .inr (n, m)

private def Ball : Iter → ℕ → Set Iter
  | .inl none, k => {a | match a with
    | .inl none => True
    | .inl (some j) => k ≤ j
    | .inr _ => False}
  | .inl (some j), k => {a | match a with
    | .inl b => b = some j
    | .inr r => r.1 < j ∧ k ≤ r.2}
  | .inr r, _ => {a | a = .inr r}

private theorem ball_anti (a : Iter) : Antitone (Ball a) := by
  rintro n m hnm b hb
  obtain (_ | j) | r := a <;> obtain (_ | j') | r' := b
  · trivial
  · exact hnm.trans hb
  · exact hb
  · exact hb
  · exact hb
  · exact ⟨hb.1, hnm.trans hb.2⟩
  all_goals exact hb

private instance : TopologicalSpace Iter := WeakBase.topology Ball ball_anti

private theorem isOpen_iter {U : Set Iter} : IsOpen U ↔ ∀ a ∈ U, ∃ n, Ball a n ⊆ U := Iff.rfl

private theorem ball_self (a : Iter) (n : ℕ) : a ∈ Ball a n := by
  obtain (_ | l) | b := a
  · trivial
  · exact rfl
  · exact rfl

private theorem iter_weak : RadialMore.Weak Iter :=
  ⟨Ball, ball_self, ball_anti, fun _ ↦ isOpen_iter⟩

private instance : T1Space Iter := by
  refine ⟨fun a ↦ ⟨isOpen_iter.mpr fun b hb ↦ ?_⟩⟩
  suffices h : ∃ n, a ∉ Ball b n by
    obtain ⟨n, hn⟩ := h
    exact ⟨n, fun z hz h ↦ hn ((show z = a from h) ▸ hz)⟩
  obtain (_ | l) | b := b <;> obtain (_ | l') | b' := a
  · exact (hb rfl).elim
  · exact ⟨l' + 1, fun h ↦ Nat.not_succ_le_self l' h⟩
  · exact ⟨0, id⟩
  · exact ⟨0, fun h ↦ Option.some_ne_none l (Eq.symm h)⟩
  · exact ⟨0, fun h ↦ hb (congrArg Sum.inl (Eq.symm h))⟩
  · exact ⟨b'.2 + 1, fun h ↦ Nat.not_succ_le_self _ h.2⟩
  · exact ⟨0, fun h ↦ Sum.inl_ne_inr h⟩
  · exact ⟨0, fun h ↦ Sum.inl_ne_inr h⟩
  · exact ⟨0, fun h ↦ hb (Eq.symm h)⟩

/-- A convergent sequence with its limit is a compact Hausdorff subspace, if its terms are
relatively isolated. -/
private theorem compact_t2 {a : Iter} {u : ℕ → Iter} (hu : Tendsto u atTop (𝓝 a))
    (hi : ∀ j, ∃ O, IsOpen O ∧ O ∩ insert a (range u) = {u j}) :
    IsCompact (insert a (range u)) ∧ T2Space (insert a (range u) : Set Iter) := by
  refine ⟨hu.isCompact_insert_range, (t2Space_iff _).mpr ?_⟩
  have key : ∀ b c : (insert a (range u) : Set Iter), b ≠ c → b.val ∈ range u →
      ∃ O O' : Set (insert a (range u) : Set Iter), IsOpen O ∧ IsOpen O' ∧ b ∈ O ∧ c ∈ O' ∧
        Disjoint O O' := by
    rintro b c hbc ⟨j, hj⟩
    obtain ⟨O, hO, h⟩ := hi j
    have hO' : ∀ d : (insert a (range u) : Set Iter), d.val ∈ O ↔ d = b := by
      intro d
      have : d.val ∈ O ∩ insert a (range u) ↔ d.val = u j := by rw [h]; rfl
      rw [hj, ← Subtype.ext_iff] at this
      exact ⟨fun h ↦ this.mp ⟨h, d.property⟩, fun h ↦ (this.mpr h).1⟩
    refine ⟨Subtype.val ⁻¹' O, {b}ᶜ, hO.preimage continuous_subtypeVal, isOpen_compl_singleton,
      (hO' b).mpr rfl, hbc.symm, disjoint_left.mpr fun d hd hd' ↦ hd' ((hO' d).mp hd)⟩
  intro b c hbc
  by_cases hb : b.val ∈ range u
  · exact key b c hbc hb
  · have hc : c.val ∈ range u := by
      by_contra hc
      exact hbc (Subtype.ext ((b.property.resolve_right hb).trans
        (c.property.resolve_right hc).symm))
    obtain ⟨O, O', hO, hO', hc, hb, hd⟩ := key c b hbc.symm hc
    exact ⟨O', O, hO', hO, hb, hc, hd.symm⟩

private theorem tendsto_of_ball {a : Iter} {u : ℕ → Iter} (h : ∀ k, ∀ᶠ m in atTop, u m ∈ Ball a k) :
    Tendsto u atTop (𝓝 a) := by
  refine tendsto_nhds.mpr fun U hU ha ↦ ?_
  obtain ⟨k, hk⟩ := isOpen_iter.mp hU a ha
  exact (h k).mono fun m hm ↦ hk hm

private theorem tendsto_y : Tendsto y atTop (𝓝 x₀) :=
  tendsto_of_ball fun k ↦ (eventually_ge_atTop k).mono fun _ h ↦ h

private theorem tendsto_q {n j : ℕ} (h : n < j) : Tendsto (q n) atTop (𝓝 (y j)) :=
  tendsto_of_ball fun k ↦ (eventually_ge_atTop k).mono fun _ hm ↦ ⟨h, hm⟩

private theorem isOpen_ball_y (j k : ℕ) : IsOpen (Ball (y j) k) := by
  refine isOpen_iter.mpr fun a ha ↦ ?_
  obtain b | r := a
  · obtain rfl : b = some j := ha
    exact ⟨k, subset_rfl⟩
  · exact ⟨0, singleton_subset_iff.mpr ha⟩

private theorem isOpen_q (r : ℕ × ℕ) : IsOpen ({.inr r} : Set Iter) :=
  isOpen_iter.mpr fun a ha ↦ ⟨0, by obtain rfl : a = .inr r := ha; exact subset_rfl⟩

private theorem kThree : CompactTests.KThree Iter := by
  refine ⟨fun A hA ↦ ⟨isOpen_iter.mpr fun a ha ↦ ?_⟩⟩
  by_contra! hn
  have hA' : ∀ {u : ℕ → Iter} {b : Iter}, Tendsto u atTop (𝓝 b) →
      (∀ j, ∃ O, IsOpen O ∧ O ∩ insert b (range u) = {u j}) → b ∉ A →
      ∃ N, ∀ m ≥ N, u m ∉ A := by
    intro u b hu hi hb
    obtain ⟨hK, hT⟩ := compact_t2 hu hi
    have hc := (hA _ hK hT).isOpen_compl
    have hu' : Tendsto (fun m ↦ (⟨u m, Or.inr ⟨m, rfl⟩⟩ : (insert b (range u) : Set Iter))) atTop
        (𝓝 ⟨b, Or.inl rfl⟩) := tendsto_subtype_rng.mpr hu
    exact eventually_atTop.mp (hu'.eventually_mem (hc.mem_nhds hb))
  obtain (_ | j) | r := a
  · obtain ⟨N, hN⟩ := hA' tendsto_y (fun j ↦ ⟨_, isOpen_ball_y j 0, by
      ext a
      constructor
      · rintro ⟨h, rfl | ⟨i, rfl⟩⟩
        · exact (Option.some_ne_none j (Eq.symm h)).elim
        · exact congrArg Sum.inl h
      · rintro rfl
        exact ⟨rfl, Or.inr ⟨j, rfl⟩⟩⟩) ha
    obtain ⟨b, hb, hbA⟩ := not_subset.mp (hn N)
    obtain (_ | j) | r := b
    · exact hbA ha
    · exact hN j hb (not_not.mp hbA)
    · exact hb.elim
  · have h : ∀ n, ∃ N, n < j → ∀ m ≥ N, q n m ∉ A := by
      intro n
      by_cases hnj : n < j
      · obtain ⟨N, hN⟩ := hA' (tendsto_q hnj) (fun i ↦ ⟨_, isOpen_q (n, i), by
          ext a
          constructor
          · exact fun h ↦ h.1
          · rintro rfl
            exact ⟨rfl, Or.inr ⟨i, rfl⟩⟩⟩) ha
        exact ⟨N, fun _ ↦ hN⟩
      · exact ⟨0, fun h ↦ (hnj h).elim⟩
    choose N hN using h
    obtain ⟨b, hb, hbA⟩ := not_subset.mp (hn ((Finset.range j).sup N))
    obtain b | ⟨n, m⟩ := b
    · obtain rfl : b = some j := hb
      exact hbA ha
    · exact hN n hb.1 m ((Finset.le_sup (Finset.mem_range.mpr hb.1)).trans hb.2) (not_not.mp hbA)
  · obtain ⟨b, hb, hbA⟩ := not_subset.mp (hn 0)
    obtain rfl : b = .inr r := hb
    exact hbA ha

private theorem q_injective (n : ℕ) : Function.Injective (q n) := fun _ _ h ↦
  congrArg Prod.snd (Sum.inr_injective h)

private theorem not_alpha : ¬ Alpha.Space .three Iter := by
  intro h
  have hconv : ∀ n, Alpha.Converges x₀ (range (q n)) := by
    intro n U hU
    -- the sequence with first index `n` converges to `x₀`
    obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨k, hk⟩ := isOpen_iter.mp hO _ hx
    have hy : y (max k (n + 1)) ∈ O := hk (show k ≤ max k (n + 1) from le_max_left _ _)
    have := (tendsto_q (n := n) (j := max k (n + 1)) (by omega)).eventually_mem (hO.mem_nhds hy)
    obtain ⟨N, hN⟩ := eventually_atTop.mp this
    refine ((finite_lt_nat N).image (q n)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    refine ⟨m, ?_, rfl⟩
    by_contra h
    exact hm (hOU (hN m (not_lt.mp h)))
  obtain ⟨A, -, -, -, hA, hcap⟩ := h.out x₀ (fun n ↦ range (q n)) (fun n ↦ ⟨countable_range _,
    infinite_range_of_injective (q_injective n), hconv n⟩) (fun h ↦ nomatch h)
  let I : Set ℕ := {n | (range (q n) ∩ A).Infinite}
  have hI : I.Infinite := hcap
  have hm : ∀ n, ∃ m, n ∈ I → q n m ∈ A := by
    intro n
    by_cases hn : n ∈ I
    · obtain ⟨_, ⟨m, rfl⟩, hm⟩ := (show (range (q n) ∩ A).Infinite from hn).nonempty
      exact ⟨m, fun _ ↦ hm⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose m hm using hm
  have hopen : IsOpen ((fun n ↦ q n (m n)) '' I)ᶜ := by
    refine isOpen_iter.mpr fun a ha ↦ ?_
    obtain (_ | j) | r := a
    · refine ⟨0, ?_⟩
      rintro _ hb ⟨n, -, rfl⟩
      exact hb
    · refine ⟨(Finset.range j).sup m + 1, ?_⟩
      rintro _ hb ⟨n, -, rfl⟩
      have h₁ : m n ≤ (Finset.range j).sup m := Finset.le_sup (Finset.mem_range.mpr hb.1)
      have h₂ : (Finset.range j).sup m + 1 ≤ m n := hb.2
      omega
    · exact ⟨0, singleton_subset_iff.mpr ha⟩
  have hx : x₀ ∈ ((fun n ↦ q n (m n)) '' I)ᶜ := fun ⟨_, _, h⟩ ↦ Sum.inr_ne_inl h
  refine (hI.image (f := fun n ↦ q n (m n)) fun a _ b _ h ↦
    congrArg Prod.fst (Sum.inr_injective h)) ((hA _ (hopen.mem_nhds hx)).subset ?_)
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hm n hn, fun h ↦ h ⟨n, hn, rfl⟩⟩

open FrontierMined in
/-- A weakly first countable space whose topology is determined by its compact Hausdorff
subspaces need not have the property `α₃`. -/
theorem op11490 : RankedTriple0955 := ⟨Iter, inferInstance, not_alpha, kThree, iter_weak⟩

end TopologyByExample.OpenProblems.Resolved.LongCofinite
