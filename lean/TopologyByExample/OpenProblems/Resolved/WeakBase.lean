/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# Topologies given by decreasing weak bases, and two symmetrizable spaces

A decreasing sequence of sets `B x 0 ⊇ B x 1 ⊇ …` at each point `x` gives a topology, in which a set
is open if it contains some `B x n` for each of its points `x`.

* On an uncountable well-ordered set with countable initial segments, let `B x n` contain the
  points `y < x` above the first `n + 1` terms of an enumeration of the predecessors of `x`, and,
  symmetrically, the points `y > x` for which `x` lies above the first `n + 1` predecessors of `y`.
  Initial segments are closed, so the space is not separable, and each infinite set has an
  accumulation point.
* Take uncountably many copies of the set of bounded sequences of natural numbers, each open, and
  a point for each finite sequence `s`, near the bounded sequences that extend `s` and have a large
  next term. This is symmetrizable and weakly Lindelöf, and it is not ccc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WeakBase

/-- The topology in which a set is open if it contains some `B x n` for each of its points. -/
@[expose, implicit_reducible] def topology {X : Type*} (B : X → ℕ → Set X)
    (hB : ∀ x, Antitone (B x)) :
    TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ n, B x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := fun x hx ↦ by
    obtain ⟨n, hn⟩ := hU x hx.1
    obtain ⟨m, hm⟩ := hV x hx.2
    exact ⟨max n m, subset_inter ((hB x (le_max_left _ _)).trans hn)
      ((hB x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS := fun x ⟨U, hU, hx⟩ ↦ by
    obtain ⟨n, hn⟩ := hS U hU x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

/-! ### A symmetrizable space on an uncountable well-ordered set -/

private theorem exists_order : ∃ (W : Type) (_ : LinearOrder W) (_ : WellFoundedLT W),
    Uncountable W ∧ ∀ w : W, (Iio w).Countable := by
  obtain ⟨S, hS⟩ : ∃ S : Set ℝ, Cardinal.mk S = Cardinal.aleph 1 :=
    Cardinal.le_mk_iff_exists_set.mp (Cardinal.mk_real ▸ Cardinal.aleph_one_le_continuum)
  obtain ⟨o, w, hord⟩ := Cardinal.exists_ord_eq_type_lt S
  refine ⟨S, o, w, ?_, fun s ↦ ?_⟩
  · rw [← Cardinal.aleph0_lt_mk_iff, hS]
    exact Cardinal.aleph0_lt_aleph_one
  · have := Cardinal.mk_Iio_lt s hord
    rw [hS] at this
    exact Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp this)

section Ladder

variable {W : Type} [LinearOrder W] (f : W → ℕ → W)

/-- The points above the first terms of the enumeration `f x`, and symmetrically. -/
private def Near (x : W) (n : ℕ) : Set W :=
  {y | y = x ∨ (y < x ∧ ∀ j ≤ n, f x j < x → f x j < y) ∨ (x < y ∧ ∀ j ≤ n, f y j < y → f y j < x)}

private theorem near_anti (x : W) : Antitone (Near f x) := by
  rintro n m hnm y (h | ⟨h, hy⟩ | ⟨h, hy⟩)
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨h, fun j hj ↦ hy j (hj.trans hnm)⟩)
  · exact Or.inr (Or.inr ⟨h, fun j hj ↦ hy j (hj.trans hnm)⟩)

variable {f} in
private theorem near_symm {x y : W} {n : ℕ} (h : y ∈ Near f x n) : x ∈ Near f y n := by
  obtain h | h | h := h
  · exact Or.inl h.symm
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

variable {f} in
private theorem eq_of_near (hf : ∀ x y : W, y < x → ∃ j, f x j = y) {x y : W}
    (h : ∀ n, y ∈ Near f x n) : x = y := by
  have key : ∀ a b : W, a < b → ∃ n, ¬ ∀ j ≤ n, f b j < b → f b j < a := by
    intro a b hab
    obtain ⟨j, hj⟩ := hf b a hab
    exact ⟨j, fun h ↦ (h j le_rfl (hj ▸ hab)).ne hj⟩
  obtain hxy | rfl | hyx := lt_trichotomy x y
  · obtain ⟨n, hn⟩ := key x y hxy
    obtain h | h | h := h n
    · exact h.symm
    · exact (hxy.asymm h.1).elim
    · exact (hn h.2).elim
  · rfl
  · obtain ⟨n, hn⟩ := key y x hyx
    obtain h | h | h := h n
    · exact h.symm
    · exact (hn h.2).elim
    · exact (hyx.asymm h.1).elim

private theorem ladder [Uncountable W] [WellFoundedLT W] (hW : ∀ w : W, (Iio w).Countable) :
    ∃ _ : TopologicalSpace W, (∀ s : Set W, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
      ¬ HereditarilySeparableSpace W ∧ Develop.Symmetrizable W := by
  have hne : Nonempty W := inferInstance
  have hf : ∀ x : W, ∃ f : ℕ → W, ∀ y < x, ∃ j, f j = y := by
    intro x
    obtain h | h := (Iio x).eq_empty_or_nonempty
    · exact ⟨fun _ ↦ hne.some, fun y hy ↦ ((h ▸ hy : y ∈ (∅ : Set W))).elim⟩
    · obtain ⟨f, hf⟩ := (hW x).exists_eq_range h
      exact ⟨f, fun y hy ↦ by simpa using (hf ▸ hy : y ∈ range f)⟩
  choose f hf using hf
  have hbdd : ∀ C : Set W, C.Countable → ∃ w, ∀ c ∈ C, c < w := by
    intro C hC
    by_contra! h
    have hc : (⋃ c ∈ C, Iic c).Countable := hC.biUnion fun c _ ↦
      Set.Countable.mono (fun x hx ↦ le_iff_eq_or_lt.mp hx) ((hW c).insert c)
    refine not_countable_univ (α := W) (hc.mono fun w _ ↦ ?_)
    obtain ⟨c, hc, hw⟩ := h w
    exact mem_biUnion hc hw
  let t := topology (Near f) (near_anti f)
  have ho : ∀ U : Set W, IsOpen U ↔ ∀ x ∈ U, ∃ n, Near f x n ⊆ U := fun _ ↦ Iff.rfl
  refine ⟨t, fun s hs ↦ ?_, fun h ↦ ?_, ⟨fun n x ↦ Near f x n, fun n x ↦ Or.inl rfl,
    fun n x y h ↦ near_symm h, near_anti f, fun x y h ↦ eq_of_near hf h, ho⟩⟩
  · obtain ⟨T, hTs, hTc, hT⟩ :=
      (show s.Infinite from fun h ↦ hs h.countable).exists_subset_countable_infinite
    obtain ⟨w, hw⟩ := hbdd T hTc
    obtain ⟨γ, hγ, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := W))
      {γ | (s ∩ Iio γ).Infinite} ⟨w, hT.mono (t := s ∩ Iio w) fun x hx ↦ ⟨hTs hx, hw x hx⟩⟩
    refine ⟨γ, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hV, hγV⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := (ho V).mp hV γ hγV
    have hfin : ∀ j ≤ n, f γ j < γ → (s ∩ Iic (f γ j)).Finite := by
      intro j _ hj
      by_contra hinf
      have : (s ∩ Iio (f γ j)).Finite := by
        by_contra h
        exact hmin _ h hj
      refine hinf ((this.insert (f γ j)).subset ?_)
      rintro x ⟨hxs, hx⟩
      obtain h | h := le_iff_eq_or_lt.mp hx
      · exact Or.inl h
      · exact Or.inr ⟨hxs, h⟩
    have hJ : {j | j ≤ n ∧ f γ j < γ} ⊆ {j | j ≤ n} := fun j hj ↦ hj.1
    have hF : (⋃ j ∈ {j | j ≤ n ∧ f γ j < γ}, s ∩ Iic (f γ j)).Finite :=
      ((finite_le_nat n).subset hJ).biUnion fun j hj ↦ hfin j hj.1 hj.2
    obtain ⟨y, ⟨hys, hyγ⟩, hyF⟩ := (hγ.sdiff hF).nonempty
    refine ⟨y, ⟨hVU (hn (Or.inr (Or.inl ⟨hyγ, fun j hj hjγ ↦ ?_⟩))), hys⟩, (hyγ : y < γ).ne⟩
    by_contra hle
    exact hyF (mem_biUnion (show j ∈ {j | j ≤ n ∧ f γ j < γ} from ⟨hj, hjγ⟩)
      ⟨hys, not_lt.mp hle⟩)
  · have := h.out univ
    obtain ⟨D, hDc, hD⟩ := exists_countable_dense (univ : Set W)
    obtain ⟨w, hw⟩ := hbdd (Subtype.val '' D) (hDc.image _)
    obtain ⟨v, hv⟩ := hbdd {w} (countable_singleton w)
    have hopen : IsOpen (Ioi w) := by
      refine (ho _).mpr fun x hx ↦ ?_
      obtain ⟨j, hj⟩ := hf x w hx
      refine ⟨j, fun y hy ↦ ?_⟩
      obtain rfl | ⟨-, h⟩ | ⟨h, -⟩ := hy
      · exact hx
      · exact hj ▸ h j le_rfl (hj ▸ hx)
      · exact (show w < x from hx).trans h
    obtain ⟨d, hd, hdD⟩ := hD.inter_open_nonempty _ (hopen.preimage continuous_subtypeVal)
      ⟨⟨v, trivial⟩, hv w rfl⟩
    exact lt_asymm (hw _ (mem_image_of_mem _ hdD)) hd

end Ladder

open FrontierMined in
/-- A symmetrizable space in which uncountable sets have accumulation points need not be
hereditarily separable. -/
theorem op11386 : RankedTriple0571 := by
  obtain ⟨W, _, _, _, hW⟩ := exists_order
  obtain ⟨t, h⟩ := ladder hW
  exact ⟨W, t, h⟩

/-! ### Uncountably many cells and countably many hubs -/

/-- Bounded sequences of natural numbers. -/
private abbrev Bdd : Type := {x : ℕ → ℕ // ∃ M, ∀ i, x i ≤ M}

/-- Finite sequences of natural numbers. -/
private abbrev Tree : Type := Σ n, Fin n → ℕ

/-- Hubs and cells. -/
private abbrev Hub : Type := Tree ⊕ ℝ × Bdd

/-- The bounded sequence `x` extends `s` and has next term at least `n`. -/
private def Far (s : Tree) (n : ℕ) (x : Bdd) : Prop :=
  (∀ i : Fin s.1, x.val i = s.2 i) ∧ n ≤ x.val s.1

/-- The weak base. -/
private def Ball : Hub → ℕ → Set Hub
  | .inl s, n => {y | match y with
    | .inl t => t = s
    | .inr p => Far s n p.2}
  | .inr p, n => {y | match y with
    | .inl s => Far s n p.2
    | .inr q => q.1 = p.1 ∧ ∀ i < n, q.2.val i = p.2.val i}

private theorem ball_anti (x : Hub) : Antitone (Ball x) := by
  rintro n m hnm y hy
  obtain s | p := x <;> obtain t | q := y
  · exact hy
  · exact ⟨hy.1, hnm.trans hy.2⟩
  · exact ⟨hy.1, hnm.trans hy.2⟩
  · exact ⟨hy.1, fun i hi ↦ hy.2 i (hi.trans_le hnm)⟩

private instance : TopologicalSpace Hub := topology Ball ball_anti

private theorem isOpen_hub {U : Set Hub} : IsOpen U ↔ ∀ x ∈ U, ∃ n, Ball x n ⊆ U := Iff.rfl

private theorem ball_self (n : ℕ) (x : Hub) : x ∈ Ball x n := by
  obtain s | p := x
  · exact rfl
  · exact ⟨rfl, fun _ _ ↦ rfl⟩

private theorem ball_symm (n : ℕ) (x y : Hub) (h : y ∈ Ball x n) : x ∈ Ball y n := by
  obtain s | p := x <;> obtain t | q := y
  · exact Eq.symm h
  · exact h
  · exact h
  · exact ⟨h.1.symm, fun i hi ↦ (h.2 i hi).symm⟩

private theorem not_far (s : Tree) (x : Bdd) : ∃ n, ¬ Far s n x := by
  obtain ⟨M, hM⟩ := x.property
  exact ⟨M + 1, fun h ↦ by have := h.2; have := hM s.1; omega⟩

private theorem ball_eq (x y : Hub) (h : ∀ n, y ∈ Ball x n) : x = y := by
  obtain s | p := x <;> obtain t | q := y
  · exact congrArg Sum.inl (h 0).symm
  · obtain ⟨n, hn⟩ := not_far s q.2
    exact (hn (h n)).elim
  · obtain ⟨n, hn⟩ := not_far t p.2
    exact (hn (h n)).elim
  · exact congrArg Sum.inr (Prod.ext (h 0).1.symm
      (Subtype.ext (funext fun i ↦ ((h (i + 1)).2 i (Nat.lt_succ_self i)).symm)))

private theorem hub_symmetrizable : Develop.Symmetrizable Hub :=
  ⟨fun n x ↦ Ball x n, ball_self, ball_symm, ball_anti, ball_eq, fun _ ↦ isOpen_hub⟩

/-- The cell with a given real label. -/
private def Cell (r : ℝ) : Set Hub := {y | match y with
  | .inl _ => False
  | .inr q => q.1 = r}

private theorem isOpen_cell (r : ℝ) : IsOpen (Cell r) := by
  rw [isOpen_hub]
  rintro (s | p) hp
  · exact hp.elim
  · obtain ⟨M, hM⟩ := p.2.property
    refine ⟨M + 1, ?_⟩
    rintro (s | q) hq
    · have := (show Far s (M + 1) p.2 from hq).2
      have := hM s.1
      omega
    · exact Eq.trans hq.1 hp

private theorem hub_not_ccc : ¬ ∀ S : Set (Set Hub), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  let z : Bdd := ⟨fun _ ↦ 0, 0, fun _ ↦ le_rfl⟩
  have hz : ∀ r, (.inr (r, z) : Hub) ∈ Cell r := fun r ↦ rfl
  have hinj : Function.Injective Cell := fun r r' hr ↦ by
    have : (.inr (r, z) : Hub) ∈ Cell r' := hr ▸ hz r
    exact this
  have hc := h (range Cell) (by rintro _ ⟨r, rfl⟩; exact ⟨isOpen_cell r, _, hz r⟩) (by
    rintro _ ⟨r, rfl⟩ _ ⟨r', rfl⟩ hne
    refine disjoint_left.mpr ?_
    rintro (s | q) hq hq'
    · exact hq
    · exact hne (congrArg Cell (Eq.trans (Eq.symm hq) hq')))
  rw [← image_univ] at hc
  exact not_countable_univ (α := ℝ) (countable_of_injective_of_countable_image hinj.injOn hc)

private theorem hub_weaklyLindelof : WeaklyLindelofSpace Hub := by
  refine ⟨fun 𝒰 ho hcov ↦ ?_⟩
  have hU : ∀ s : Tree, ∃ U ∈ 𝒰, (.inl s : Hub) ∈ U := fun s ↦
    mem_sUnion.mp (hcov ▸ mem_univ _)
  choose U hU hsU using hU
  have hN : ∀ s, ∃ n, Ball (.inl s) n ⊆ U s := fun s ↦ isOpen_hub.mp (ho _ (hU s)) _ (hsU s)
  choose N hN using hN
  refine ⟨range U, by rintro _ ⟨s, rfl⟩; exact hU s, countable_range U, ?_⟩
  refine dense_iff_inter_open.mpr fun V hV ⟨x, hx⟩ ↦ ?_
  obtain s | p := x
  · exact ⟨_, hx, _, mem_range_self s, hsU s⟩
  · obtain ⟨n, hn⟩ := isOpen_hub.mp hV _ hx
    obtain ⟨M, hM⟩ := p.2.property
    let s : Tree := ⟨n, fun i ↦ p.2.val i⟩
    let y : Bdd := ⟨fun i ↦ if i < n then p.2.val i else N s, max M (N s), fun i ↦ by
      dsimp only
      split_ifs
      · exact (hM i).trans (le_max_left _ _)
      · exact le_max_right _ _⟩
    refine ⟨.inr (p.1, y), hn ⟨rfl, fun i hi ↦ ite_eq_left hi⟩, _, mem_range_self s,
      hN s ⟨fun i ↦ ite_eq_left i.isLt, ?_⟩⟩
    exact (ite_eq_right (lt_irrefl n)).ge

open FrontierMined in
/-- A symmetrizable weakly Lindelöf space need not satisfy the countable chain condition. -/
theorem op11397 : RankedTriple0611 :=
  ⟨Hub, inferInstance, hub_not_ccc, hub_symmetrizable, hub_weaklyLindelof⟩

end TopologyByExample.OpenProblems.Resolved.WeakBase
