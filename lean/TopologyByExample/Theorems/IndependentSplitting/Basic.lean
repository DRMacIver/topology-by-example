/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond

/-!
# Node systems on the binary tree of height `ω₁`

A *point* is a pair `(s, r)` of functions `ω₁ → 2`. The *node* of length `α` below it is the pair
`(s|α, r|α)`. A *node system* `N` consists of an enumeration of the predecessors of each `α < ω₁`,
and of a function `N.data α s r : ℕ → 2` for each node `(s, r)` of length `α`.

It splits the set of points at every node. The side `N.side α s r y` on which the point `y` lies is
defined by recursion on `α`. For `η < α` let `W η` be the set of all `y` whose second coordinate
at `η` differs from `r η`, or which are on the side opposite to `s η` at the node of length `η`. If
`y` is in `W η` for some `η < α`, then the first `n` such that `y` is in `W (e n)`, where `e` is the
enumeration of the predecessors of `α`, determines the side: it is `N.data α s r n`. Otherwise `y`
extends the node, and its side is `y.1 α`.

The topology `N.Space` on the set of points makes these sides and all coordinates `y.2 η` clopen.
It is compact and Hausdorff. The coordinates `y.2 η` are free: they can be changed without a change
of any side at a node of length at most `η`.

* `NodeSystem.side`, `NodeSystem.Space`: the sides and the space;
* `NodeSystem.miss`, `NodeSystem.away`: the clopen sets `W η` at a point;
* `NodeSystem.CoversAt`: the covering property at a point;
* `NodeSystem.exists_agree_subset_of_isOpen`: open sets are locally determined by countably many
  coordinates;
* `NodeSystem.exists_finset_miss_of_isOpen`: a neighbourhood base of `ℵ₁` sets at each point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.IndependentSplitting

open OrdinalCombinatorics (OmegaOne)

/-- Enumerations of the predecessors of the countable ordinals, and a function `ℕ → 2` for each
pair of functions `α → 2`, for each `α < ω₁`. -/
structure NodeSystem where
  /-- For each `α`, a sequence of countable ordinals among which are all predecessors of `α`. -/
  enum : OmegaOne → ℕ → OmegaOne
  /-- Every predecessor of `α` is in the sequence of `α`. -/
  exists_enum_eq : ∀ α, ∀ β < α, ∃ n, enum α n = β
  /-- The function attached to a node of length `α`. -/
  data : (α : OmegaOne) → (Iio α → Bool) → (Iio α → Bool) → ℕ → Bool

namespace NodeSystem

variable (N : NodeSystem) {α β γ η : OmegaOne} {s r s' r' : OmegaOne → Bool}

open Classical in
/-- The side of the node `(s|α, r|α)` on which the point `y` lies. -/
noncomputable def side (α : OmegaOne) (s r : OmegaOne → Bool)
    (y : (OmegaOne → Bool) × (OmegaOne → Bool)) : Bool :=
  if ∃ n, ∃ _ : N.enum α n < α,
      y.2 (N.enum α n) ≠ r (N.enum α n) ∨ side (N.enum α n) s r y ≠ s (N.enum α n) then
    N.data α (fun β ↦ s β.val) (fun β ↦ r β.val) (sInf {n | ∃ _ : N.enum α n < α,
      y.2 (N.enum α n) ≠ r (N.enum α n) ∨ side (N.enum α n) s r y ≠ s (N.enum α n)})
  else y.1 α
termination_by α

/-- The space of all points of a node system. -/
structure Space (N : NodeSystem) where
  /-- The pair of functions. -/
  val : (OmegaOne → Bool) × (OmegaOne → Bool)

/-- The points on the wrong side at the node of length `η` below `(s, r)`, or with another second
coordinate at `η`. -/
def missSet (s r : OmegaOne → Bool) (η : OmegaOne) : Set ((OmegaOne → Bool) × (OmegaOne → Bool)) :=
  {y | y.2 η ≠ r η ∨ N.side η s r y ≠ s η}

open Classical in
theorem side_eq (α : OmegaOne) (s r : OmegaOne → Bool)
    (y : (OmegaOne → Bool) × (OmegaOne → Bool)) :
    N.side α s r y =
      if ∃ n, N.enum α n < α ∧ y ∈ N.missSet s r (N.enum α n) then
        N.data α (fun β ↦ s β.val) (fun β ↦ r β.val)
          (sInf {n | N.enum α n < α ∧ y ∈ N.missSet s r (N.enum α n)})
      else y.1 α := by
  rw [side]
  simp only [missSet, mem_ofPred_eq, exists_prop]
  congr

/-- The side at a node depends only on the node. -/
theorem side_congr (hs : ∀ β < α, s β = s' β) (hr : ∀ β < α, r β = r' β) :
    N.side α s r = N.side α s' r' := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have hm (n : ℕ) (y) : (N.enum α n < α ∧ y ∈ N.missSet s r (N.enum α n)) ↔
        (N.enum α n < α ∧ y ∈ N.missSet s' r' (N.enum α n)) := by
      refine and_congr_right fun h ↦ ?_
      simp only [missSet, mem_ofPred_eq, hs _ h, hr _ h,
        ih _ h (fun β hβ ↦ hs β (hβ.trans h)) (fun β hβ ↦ hr β (hβ.trans h))]
    have h1 : (fun β : Iio α ↦ s β.val) = fun β ↦ s' β.val := funext fun β ↦ hs _ β.property
    have h2 : (fun β : Iio α ↦ r β.val) = fun β ↦ r' β.val := funext fun β ↦ hr _ β.property
    funext y
    rw [side_eq, side_eq, h1, h2]
    simp only [hm]
    classical exact if_congr (exists_congr fun n ↦ hm n y) rfl rfl

theorem missSet_congr (hs : ∀ β ≤ η, s β = s' β) (hr : ∀ β ≤ η, r β = r' β) :
    N.missSet s r η = N.missSet s' r' η := by
  simp only [missSet, hs η le_rfl, hr η le_rfl,
    N.side_congr (fun β h ↦ hs β h.le) (fun β h ↦ hr β h.le)]

/-- The side of a point at a node of length `α` depends only on the coordinates of the point at the
ordinals `β ≤ α`. -/
theorem side_point_congr {y z : (OmegaOne → Bool) × (OmegaOne → Bool)}
    (h1 : ∀ β ≤ α, y.1 β = z.1 β) (h2 : ∀ β < α, y.2 β = z.2 β) :
    N.side α s r y = N.side α s r z := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have hm (n : ℕ) : (N.enum α n < α ∧ y ∈ N.missSet s r (N.enum α n)) ↔
        (N.enum α n < α ∧ z ∈ N.missSet s r (N.enum α n)) := by
      refine and_congr_right fun h ↦ ?_
      simp only [missSet, mem_ofPred_eq, h2 _ h,
        ih _ h (fun β hβ ↦ h1 β (hβ.trans h.le)) (fun β hβ ↦ h2 β (hβ.trans h))]
    rw [side_eq, side_eq]
    simp only [hm, h1 α le_rfl]
    classical exact if_congr (exists_congr hm) rfl rfl

/-- A point which extends the node is on the side given by its next coordinate. -/
theorem side_of_agree {y : (OmegaOne → Bool) × (OmegaOne → Bool)}
    (hs : ∀ β < α, y.1 β = s β) (hr : ∀ β < α, y.2 β = r β) : N.side α s r y = y.1 α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [side_eq, ite_eq_right]
    rintro ⟨n, hn, h | h⟩
    · exact h (hr _ hn)
    · exact h ((ih _ hn (fun β hβ ↦ hs β (hβ.trans hn)) (fun β hβ ↦ hr β (hβ.trans hn))).trans
        (hs _ hn))

theorem notMem_missSet {y : (OmegaOne → Bool) × (OmegaOne → Bool)}
    (hs : ∀ β ≤ η, y.1 β = s β) (hr : ∀ β ≤ η, y.2 β = r β) : y ∉ N.missSet s r η := by
  rintro (h | h)
  · exact h (hr η le_rfl)
  · exact h ((N.side_of_agree (fun β hβ ↦ hs β hβ.le) (fun β hβ ↦ hr β hβ.le)).trans (hs η le_rfl))

/-- If a point is not `(s, r)` below `α`, it is in some set `N.missSet s r η` with `η < α`. -/
theorem exists_mem_missSet {y : (OmegaOne → Bool) × (OmegaOne → Bool)}
    (h : ¬(y.1 α = s α ∧ y.2 α = r α)) : ∃ η ≤ α, y ∈ N.missSet s r η := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    by_cases hb : ∀ β < α, y.1 β = s β ∧ y.2 β = r β
    · refine ⟨α, le_rfl, ?_⟩
      by_cases hr : y.2 α = r α
      · refine Or.inr ?_
        rw [N.side_of_agree (fun β hβ ↦ (hb β hβ).1) (fun β hβ ↦ (hb β hβ).2)]
        exact fun hs ↦ h ⟨hs, hr⟩
      · exact Or.inl hr
    · push Not at hb
      obtain ⟨β, hβ, hy⟩ := hb
      obtain ⟨η, hη, hm⟩ := ih β hβ (fun h ↦ hy h.1 h.2)
      exact ⟨η, hη.trans hβ.le, hm⟩

/-! ### The space -/

variable {N}

/-- The points on the side of `x|η` which does not contain `x`. -/
def away (x : N.Space) (η : OmegaOne) : Set N.Space :=
  {y | N.side η x.val.1 x.val.2 y.val ≠ x.val.1 η}

/-- The points on the side of `x|η` which does not contain `x`, or with another second coordinate
at `η`. These sets cover the complement of `{x}`. -/
def miss (x : N.Space) (η : OmegaOne) : Set N.Space :=
  {y | y.val ∈ N.missSet x.val.1 x.val.2 η}

/-- The covering property at `x` for a set `S` of countable ordinals: there is a finite set `F`
such that each set `miss x β` is covered by the sets `miss x γ`, `γ ∈ F`, and finitely many of the
sets `away x γ`, `γ ∈ S`. -/
def CoversAt (x : N.Space) (S : Set OmegaOne) : Prop :=
  ∃ F : Finset OmegaOne, ∀ β, ∃ T : Finset OmegaOne, ↑T ⊆ S ∧
    ∀ y ∈ miss x β, (∃ γ ∈ F, y ∈ miss x γ) ∨ ∃ γ ∈ T, y ∈ away x γ

/-- All coordinates of a point: the sides at all nodes, and the second coordinates. -/
noncomputable def coordinates (y : N.Space) :
    (OmegaOne × (OmegaOne → Bool) × (OmegaOne → Bool) → Bool) × (OmegaOne → Bool) :=
  (fun p ↦ N.side p.1 p.2.1 p.2.2 y.val, y.val.2)

noncomputable instance : TopologicalSpace N.Space := .induced coordinates inferInstance

theorem continuous_coordinates : Continuous (coordinates : N.Space → _) := continuous_induced_dom

theorem continuous_side (α : OmegaOne) (s r : OmegaOne → Bool) :
    Continuous fun y : N.Space ↦ N.side α s r y.val :=
  (continuous_apply (α, s, r)).comp (continuous_fst.comp continuous_coordinates)

theorem continuous_snd_apply (η : OmegaOne) : Continuous fun y : N.Space ↦ y.val.2 η :=
  (continuous_apply η).comp
    ((continuous_snd (X := OmegaOne × (OmegaOne → Bool) × (OmegaOne → Bool) → Bool)).comp
      continuous_coordinates)

theorem isClopen_miss (x : N.Space) (η : OmegaOne) : IsClopen (miss x η) :=
  ((isClopen_discrete {x.val.2 η}ᶜ).preimage (continuous_snd_apply η)).union
    ((isClopen_discrete {x.val.1 η}ᶜ).preimage (continuous_side η x.val.1 x.val.2))

theorem isClopen_away (x : N.Space) (η : OmegaOne) : IsClopen (away x η) :=
  (isClopen_discrete {x.val.1 η}ᶜ).preimage (continuous_side η x.val.1 x.val.2)

theorem notMem_miss (x : N.Space) (η : OmegaOne) : x ∉ miss x η :=
  N.notMem_missSet (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)

theorem notMem_away (x : N.Space) (η : OmegaOne) : x ∉ away x η := fun h ↦
  notMem_miss x η (Or.inr h)

theorem exists_mem_miss {x y : N.Space} (h : y ≠ x) : ∃ η, y ∈ miss x η := by
  by_contra! hn
  have ha (α) : y.val.1 α = x.val.1 α ∧ y.val.2 α = x.val.2 α := by
    by_contra h'
    obtain ⟨η, -, hη⟩ := N.exists_mem_missSet h'
    exact hn η hη
  cases x
  cases y
  exact h (congrArg Space.mk (Prod.ext (funext fun α ↦ (ha α).1) (funext fun α ↦ (ha α).2)))

instance : T2Space N.Space := by
  refine ⟨fun x y h ↦ ?_⟩
  obtain ⟨η, hη⟩ := exists_mem_miss h.symm
  exact ⟨_, _, (isClopen_miss x η).compl.isOpen, (isClopen_miss x η).isOpen, notMem_miss x η, hη,
    disjoint_compl_left⟩

/-- Given an ultrafilter, some point avoids all its sets `miss x η` along the ultrafilter. -/
theorem exists_eventually_notMem_miss (U : Ultrafilter N.Space) :
    ∃ x : N.Space, ∀ η, ∀ᶠ y in U, y ∉ miss x η := by
  classical
  let r : OmegaOne → Bool := fun η ↦ decide (∀ᶠ y : N.Space in U, y.val.2 η = true)
  let F (α : OmegaOne) (p : ∀ β < α, Bool) : Bool :=
    decide (∀ᶠ y : N.Space in U, N.side α (fun β ↦ if h : β < α then p β h else false) r y.val)
  let s : OmegaOne → Bool := wellFounded_lt.fix F
  have hs (α) : s α = decide (∀ᶠ y : N.Space in U, N.side α s r y.val = true) := by
    have h1 : s α = F α fun β _ ↦ s β := wellFounded_lt.fix_eq F α
    have h2 : N.side α (fun β ↦ if β < α then s β else false) r = N.side α s r :=
      N.side_congr (fun β hβ ↦ ite_eq_left hβ) fun _ _ ↦ rfl
    rw [h1]
    simp only [F, dite_eq_ite, h2]
  have key (f : N.Space → Bool) :
      ∀ᶠ y in U, f y = decide (∀ᶠ y : N.Space in U, f y = true) := by
    by_cases h : ∀ᶠ y : N.Space in U, f y = true
    · simp only [h, decide_true]
    · simpa only [h, decide_false, Bool.not_eq_true] using Ultrafilter.eventually_not.mpr h
  refine ⟨⟨s, r⟩, fun η ↦ ?_⟩
  filter_upwards [key (fun y ↦ y.val.2 η), key (fun y ↦ N.side η s r y.val)] with y h1 h2
  rintro (h | h)
  · exact h h1
  · exact h (h2.trans (hs η).symm)

/-- If all sets `miss x η` are avoided along a filter, then at every node almost all points are on
the side of `x`. -/
theorem eventually_side_eq {l : Filter N.Space} {x : N.Space} (h : ∀ η, ∀ᶠ y in l, y ∉ miss x η)
    (α : OmegaOne) (s r : OmegaOne → Bool) :
    ∀ᶠ y in l, N.side α s r y.val = N.side α s r x.val := by
  classical
  have h2 (η) : ∀ᶠ y in l, y.val.2 η = x.val.2 η := (h η).mono fun y hy ↦ by
    by_contra h'
    exact hy (Or.inl h')
  have h1 (η) : ∀ᶠ y in l, N.side η x.val.1 x.val.2 y.val = x.val.1 η := (h η).mono fun y hy ↦ by
    by_contra h'
    exact hy (Or.inr h')
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have hm (n : ℕ) : ∀ᶠ y in l, ((N.enum α n < α ∧ y.val ∈ N.missSet s r (N.enum α n)) ↔
        (N.enum α n < α ∧ x.val ∈ N.missSet s r (N.enum α n))) := by
      by_cases hn : N.enum α n < α
      · filter_upwards [ih _ hn, h2 (N.enum α n)] with y h3 h4
        simp only [missSet, mem_ofPred_eq, h3, h4]
      · simp only [hn, false_and, eventually_true]
    by_cases hx : ∃ n, N.enum α n < α ∧ x.val ∈ N.missSet s r (N.enum α n)
    · have h0 := Nat.sInf_mem (s := {n | N.enum α n < α ∧ x.val ∈ N.missSet s r (N.enum α n)}) hx
      set m := sInf {n | N.enum α n < α ∧ x.val ∈ N.missSet s r (N.enum α n)} with hdef
      filter_upwards [(Finset.eventually_all (Finset.range (m + 1))).mpr fun n _ ↦ hm n] with y hy
      have hy' (n) (hn : n ≤ m) := hy n (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
      have hyx : ∃ n, N.enum α n < α ∧ y.val ∈ N.missSet s r (N.enum α n) :=
        ⟨_, (hy' _ le_rfl).mpr h0⟩
      have hf : sInf {n | N.enum α n < α ∧ y.val ∈ N.missSet s r (N.enum α n)} = m := by
        refine le_antisymm (Nat.sInf_le ((hy' _ le_rfl).mpr h0)) (le_of_not_gt fun hlt ↦ ?_)
        exact Nat.notMem_of_lt_sInf hlt ((hy' _ hlt.le).mp (Nat.sInf_mem
          (s := {n | N.enum α n < α ∧ y.val ∈ N.missSet s r (N.enum α n)}) hyx))
      rw [side_eq, side_eq, ite_eq_left hyx, ite_eq_left hx, hf]
    · have ha (β) (hβ : β < α) : x.val.1 β = s β ∧ x.val.2 β = r β := by
        by_contra h'
        obtain ⟨η, hη, hm⟩ := N.exists_mem_missSet h'
        obtain ⟨n, rfl⟩ := N.exists_enum_eq α η (hη.trans_lt hβ)
        exact hx ⟨n, hη.trans_lt hβ, hm⟩
      rw [N.side_of_agree (fun β hβ ↦ (ha β hβ).1) (fun β hβ ↦ (ha β hβ).2),
        ← N.side_congr (fun β hβ ↦ (ha β hβ).1) (fun β hβ ↦ (ha β hβ).2)]
      exact h1 α

/-- A filter converges to `x` if it avoids all sets `miss x η`. -/
theorem le_nhds_of_eventually {l : Filter N.Space} {x : N.Space}
    (h : ∀ η, ∀ᶠ y in l, y ∉ miss x η) : l ≤ 𝓝 x := by
  rw [nhds_induced, ← tendsto_iff_comap]
  refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr fun p ↦ ?_) (tendsto_pi_nhds.mpr fun η ↦ ?_)
  · exact tendsto_nhds_of_eventually_eq (eventually_side_eq h p.1 p.2.1 p.2.2)
  · refine tendsto_nhds_of_eventually_eq ((h η).mono fun y hy ↦ ?_)
    by_contra h'
    exact hy (Or.inl h')

instance : CompactSpace N.Space := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun U _ ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_eventually_notMem_miss U
  exact ⟨x, mem_univ x, le_nhds_of_eventually hx⟩

/-- The complements of finite unions of the sets `miss x η` are a neighbourhood base at `x`. -/
theorem exists_finset_miss_of_isOpen {V : Set N.Space} (hV : IsOpen V) {x : N.Space} (hx : x ∈ V) :
    ∃ F : Finset OmegaOne, ∀ y, (∀ η ∈ F, y ∉ miss x η) → y ∈ V := by
  obtain ⟨F, hF⟩ := hV.isClosed_compl.isCompact.elim_finite_subcover (miss x)
    (fun η ↦ (isClopen_miss x η).isOpen) fun y hy ↦
      mem_iUnion.mpr (exists_mem_miss fun h : y = x ↦ hy (h ▸ hx))
  refine ⟨F, fun y hy ↦ ?_⟩
  by_contra h
  obtain ⟨η, hη, hm⟩ := mem_iUnion₂.mp (hF h)
  exact hy η hη hm

/-- An open set which contains `y` contains all points with the same coordinates as `y` below some
countable ordinal. -/
theorem exists_agree_subset_of_isOpen {V : Set N.Space} (hV : IsOpen V) {y : N.Space}
    (hy : y ∈ V) : ∃ δ : OmegaOne, ∀ z : N.Space,
      (∀ β < δ, z.val.1 β = y.val.1 β ∧ z.val.2 β = y.val.2 β) → z ∈ V := by
  obtain ⟨F, hF⟩ := exists_finset_miss_of_isOpen hV hy
  obtain ⟨δ, hδ⟩ := OrdinalCombinatorics.exists_bound_of_countable F.countable_toSet
  refine ⟨δ, fun z hz ↦ hF z fun η hη ↦ ?_⟩
  exact N.notMem_missSet (fun β hβ ↦ (hz β (hβ.trans_lt (hδ hη))).1)
    (fun β hβ ↦ (hz β (hβ.trans_lt (hδ hη))).2)

end NodeSystem

end TopologyByExample.IndependentSplitting
