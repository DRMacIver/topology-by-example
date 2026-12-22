/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinedPoset.Collapse
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Paired wings with lines attached

For each index `i` take six points: a root, a left and a right point above it, a middle point
above both of these, and a tip above each of them. One further point, the hinge, lies below all
middle points. Two lines are attached, one below the hinge and the left halves, the other below
the hinge and the right halves.

For uncountable index sets the roots form an uncountable closed discrete set. The space is
nevertheless contractible, sober, weakly Lindelöf and collectionwise Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal
open ContinuousMap (HomotopicRel)

namespace TopologyByExample

/-- The six positions in each pair of wings. -/
inductive Wing
  /-- The lowest point. -/
  | root
  /-- The left point above the root. -/
  | left
  /-- The right point above the root. -/
  | right
  /-- The maximal point above both the left and the right point. -/
  | middle
  /-- The maximal point above the left point alone. -/
  | leftTip
  /-- The maximal point above the right point alone. -/
  | rightTip
  deriving DecidableEq, Fintype

namespace Wing

/-- The order between positions, as a truth value. -/
def ble : Wing → Wing → Bool
  | root, _ => true
  | left, left | left, middle | left, leftTip => true
  | right, right | right, middle | right, rightTip => true
  | middle, middle | leftTip, leftTip | rightTip, rightTip => true
  | _, _ => false

instance : PartialOrder Wing where
  le v w := ble v w = true
  le_refl := by decide
  le_trans := by decide
  le_antisymm := by decide

instance : DecidableLE Wing := fun v w ↦ inferInstanceAs (Decidable (ble v w = true))

/-- Whether a position belongs to the given half. -/
def half : Bool → Wing → Bool
  | true, left | true, middle | true, leftTip => true
  | false, right | false, middle | false, rightTip => true
  | _, _ => false

/-- The maximal positions. -/
def tip : Wing → Bool
  | middle | leftTip | rightTip => true
  | _ => false

/-- The height of a position. -/
def rank : Wing → ℕ
  | root => 0
  | left | right => 1
  | middle | leftTip | rightTip => 2

/-- Fold the tips onto the left and right points. -/
def fold : Wing → Wing
  | leftTip => left
  | rightTip => right
  | w => w

end Wing

/-- The points of the wings, with the hinge. -/
inductive LinedWingsPoint (ι : Type)
  /-- The common point below all middle points. -/
  | hinge
  /-- The point in the given position of one pair of wings. -/
  | cell (i : ι) (w : Wing)

namespace LinedWings

open LinedWingsPoint

variable {ι : Type}

/-- The order between the points. -/
def le : LinedWingsPoint ι → LinedWingsPoint ι → Prop
  | hinge, hinge => True
  | hinge, cell _ w => w = .middle
  | cell _ _, hinge => False
  | cell i v, cell j w => i = j ∧ v ≤ w

instance instPartialOrder : PartialOrder (LinedWingsPoint ι) where
  le := le
  le_refl := by
    rintro (_ | ⟨i, w⟩)
    exacts [trivial, ⟨rfl, le_rfl⟩]
  le_trans := by
    have h : ∀ v w : Wing, v = .middle → v ≤ w → w = .middle := by decide
    rintro (_ | ⟨i, u⟩) (_ | ⟨j, v⟩) (_ | ⟨k, w⟩) h1 h2
    · trivial
    · exact h2
    · trivial
    · exact h v w h1 h2.2
    · exact h1.elim
    · exact h1.elim
    · exact h2.elim
    · exact ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩
  le_antisymm := by
    rintro (_ | ⟨i, u⟩) (_ | ⟨j, v⟩) h1 h2
    · rfl
    · exact h2.elim
    · exact h1.elim
    · obtain ⟨rfl, h1⟩ := h1
      exact congrArg _ (le_antisymm h1 h2.2)

@[simp] theorem hinge_le_cell {i : ι} {w} : (hinge : LinedWingsPoint ι) ≤ cell i w ↔ w = .middle :=
  Iff.rfl
@[simp] theorem not_cell_le_hinge {i : ι} {w} : ¬(cell i w : LinedWingsPoint ι) ≤ hinge := id
@[simp] theorem cell_le_cell {i j : ι} {v w} :
    (cell i v : LinedWingsPoint ι) ≤ cell j w ↔ i = j ∧ v ≤ w := Iff.rfl

/-- The points above each of the two lines. -/
def below (c : Bool) : UpperSet (LinedWingsPoint ι) where
  carrier := {p | match p with
    | hinge => True
    | cell _ w => Wing.half c w = true}
  upper' := by
    have h1 : ∀ c, Wing.half c .middle = true := by decide
    have h2 : ∀ c v w, v ≤ w → Wing.half c v = true → Wing.half c w = true := by decide
    rintro (_ | ⟨i, v⟩) (_ | ⟨j, w⟩) h hp
    · trivial
    · obtain rfl := hinge_le_cell.1 h
      exact h1 c
    · trivial
    · exact h2 c v w h.2 hp

@[simp] theorem hinge_mem_below {c} : (hinge : LinedWingsPoint ι) ∈ below c := trivial
@[simp] theorem cell_mem_below {c} {i : ι} {w} : cell i w ∈ below c ↔ Wing.half c w = true :=
  Iff.rfl

end LinedWings

open LinedPoset LinedPoset.Space LinedWingsPoint

/-- The paired wings over `ι` with their two lines. -/
abbrev LinedWings (ι : Type) : Type := Space (LinedWings.below (ι := ι))

namespace LinedWings

variable {ι : Type}

/-- The height of a point. -/
def rank : LinedWingsPoint ι → ℕ
  | hinge => 0
  | cell _ w => w.rank

theorem strictMono_rank : StrictMono (rank (ι := ι)) := by
  have h : ∀ v w : Wing, v ≤ w → ¬w ≤ v → v.rank < w.rank := by decide
  rintro (_ | ⟨i, v⟩) (_ | ⟨j, w⟩) hlt
  · exact absurd hlt (lt_irrefl _)
  · obtain rfl := hinge_le_cell.1 hlt.le
    exact two_pos
  · exact absurd hlt.le not_cell_le_hinge
  · obtain ⟨rfl, hle⟩ := hlt.le
    exact h v w hle fun h ↦ hlt.not_ge ⟨rfl, h⟩

instance wellFoundedGT : WellFoundedGT (LinedWingsPoint ι) := by
  have h : ∀ w : Wing, w.rank ≤ 2 := by decide
  exact wellFoundedGT_of_rank rank 2 strictMono_rank fun p ↦ by
    rcases p with _ | ⟨i, w⟩
    exacts [Nat.zero_le _, h w]

theorem isMax_cell (i : ι) {w : Wing} (hw : w.tip = true) : IsMax (cell i w) := by
  have h : ∀ v w : Wing, v.tip = true → v ≤ w → w ≤ v := by decide
  rintro (_ | ⟨j, v⟩) hle
  · exact hle.elim
  · exact ⟨hle.1.symm, h w v hw hle.2⟩

instance quasiSober : QuasiSober (LinedWings ι) := LinedPoset.quasiSober

private theorem principal_of {s : Set (LinedWingsPoint ι)}
    (h : (∀ p, p ∉ s) ∨ ∃ r, ∀ p, p ∈ s ↔ r ≤ p) : Principal s :=
  h.imp eq_empty_of_forall_notMem fun ⟨r, h⟩ ↦ ⟨r, Set.ext h⟩

private theorem principal_cell {i : ι} {s : Set (LinedWingsPoint ι)} {t : Set Wing}
    (hs : ∀ p, p ∈ s ↔ ∃ w ∈ t, p = cell i w)
    (h : (∀ w, w ∉ t) ∨ ∃ r, ∀ w, w ∈ t ↔ r ≤ w) : Principal s := by
  refine principal_of (h.imp (fun h p hp ↦ ?_) fun ⟨r, h⟩ ↦ ⟨cell i r, fun p ↦ ?_⟩)
  · obtain ⟨w, hw, -⟩ := (hs p).1 hp
    exact h w hw
  · rw [hs p]
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact ⟨rfl, (h w).1 hw⟩
    · intro hp
      rcases p with _ | ⟨j, w⟩
      · exact hp.elim
      · obtain ⟨rfl, hp⟩ := hp
        exact ⟨w, (h w).2 hp, rfl⟩

instance coherent : CoherentSpace (LinedWings ι) := by
  have a1 : ∀ v : Wing, (∀ w, ¬(v ≤ w ∧ w = .middle)) ∨
      ∃ r, ∀ w, v ≤ w ∧ w = .middle ↔ r ≤ w := by
    decide
  have a2 : ∀ u v : Wing, (∀ w, ¬(u ≤ w ∧ v ≤ w)) ∨ ∃ r, ∀ w, u ≤ w ∧ v ≤ w ↔ r ≤ w := by decide
  have a3 : ∀ c, ∀ v : Wing, (∀ w, ¬(v ≤ w ∧ Wing.half c w = true)) ∨
      ∃ r, ∀ w, v ≤ w ∧ Wing.half c w = true ↔ r ≤ w := by decide
  have a4 : ∀ c d, c ≠ d → ∀ w, Wing.half c w = true ∧ Wing.half d w = true ↔ w = .middle := by
    decide
  have mixed (i : ι) (v : Wing) : Principal (Ici (cell i v) ∩ Ici hinge) := by
    refine principal_cell (i := i) (t := {w | v ≤ w ∧ w = .middle}) ?_ (a1 v)
    rintro (_ | ⟨j, w⟩)
    · simp
    · simp only [mem_inter_iff, mem_Ici, cell_le_cell, hinge_le_cell, mem_ofPred_eq, cell.injEq]
      grind
  refine LinedPoset.coherent ?_ ?_ ?_
  · rintro (_ | ⟨i, u⟩) (_ | ⟨j, v⟩)
    · exact .inr ⟨hinge, inter_self _⟩
    · rw [inter_comm]
      exact mixed j v
    · exact mixed i u
    · by_cases hij : i = j
      · subst hij
        refine principal_cell (i := i) (t := {w | u ≤ w ∧ v ≤ w}) ?_ (a2 u v)
        rintro (_ | ⟨j, w⟩)
        · simp
        · simp only [mem_inter_iff, mem_Ici, cell_le_cell, mem_ofPred_eq, cell.injEq]
          grind
      · refine principal_of (.inl ?_)
        rintro (_ | ⟨k, w⟩) ⟨h1, h2⟩
        · exact h1.elim
        · exact hij (h1.1.trans h2.1.symm)
  · rintro c (_ | ⟨i, v⟩)
    · refine .inr ⟨hinge, inter_eq_left.2 fun p hp ↦ ?_⟩
      exact (below c).upper hp hinge_mem_below
    · refine principal_cell (i := i) (t := {w | v ≤ w ∧ Wing.half c w = true}) ?_ (a3 c v)
      rintro (_ | ⟨j, w⟩)
      · simp
      · simp only [mem_inter_iff, mem_Ici, cell_le_cell, SetLike.mem_coe, cell_mem_below,
          mem_ofPred_eq, cell.injEq]
        grind
  · intro c d hcd
    refine principal_of (.inr ⟨hinge, ?_⟩)
    rintro (_ | ⟨j, w⟩)
    · exact ⟨fun _ ↦ le_rfl, fun _ ↦ ⟨hinge_mem_below, hinge_mem_below⟩⟩
    · exact a4 c d hcd w

instance semiregular [Nontrivial ι] : SemiregularSpace (LinedWings ι) := by
  have a1 : ∀ w : Wing, w ≠ .middle → ∃ m, m.tip = true ∧ w ≤ m ∧ m ≠ .middle := by decide
  have a2 : ∀ w : Wing, ∃ m, m.tip = true ∧ w ≤ m := by decide
  have a3 : ∀ v w : Wing, ¬v ≤ w → ∃ m, m.tip = true ∧ w ≤ m ∧ ¬v ≤ m := by decide
  have a4 : ∀ c w, ¬Wing.half c w = true → ∃ m : Wing, m.tip = true ∧ w ≤ m ∧
      ¬Wing.half c m = true := by decide
  refine LinedPoset.semiregular ?_ ?_ ?_
  · rintro (_ | ⟨i, v⟩) (_ | ⟨j, w⟩) h
    · exact absurd le_rfl h
    · obtain ⟨m, hm, hwm, hne⟩ := a1 w h
      exact ⟨cell j m, isMax_cell j hm, ⟨rfl, hwm⟩, hne⟩
    · obtain ⟨j, hj⟩ := exists_ne i
      exact ⟨cell j .middle, isMax_cell j rfl, rfl, fun h ↦ hj h.1.symm⟩
    · by_cases hij : i = j
      · subst hij
        obtain ⟨m, hm, hwm, hne⟩ := a3 v w fun h' ↦ h ⟨rfl, h'⟩
        exact ⟨cell i m, isMax_cell i hm, ⟨rfl, hwm⟩, fun h ↦ hne h.2⟩
      · obtain ⟨m, hm, hwm⟩ := a2 w
        exact ⟨cell j m, isMax_cell j hm, ⟨rfl, hwm⟩, fun h ↦ hij h.1⟩
  · rintro c (_ | ⟨j, w⟩) h
    · exact absurd hinge_mem_below h
    · obtain ⟨m, hm, hwm, hne⟩ := a4 c w h
      exact ⟨cell j m, isMax_cell j hm, ⟨rfl, hwm⟩, hne⟩
  · rintro (_ | ⟨j, w⟩)
    · obtain ⟨j⟩ := (inferInstance : Nonempty ι)
      exact ⟨cell j .middle, isMax_cell j rfl, rfl⟩
    · obtain ⟨m, hm, hwm⟩ := a2 w
      exact ⟨cell j m, isMax_cell j hm, ⟨rfl, hwm⟩⟩

instance metaLindelof : MetaLindelofSpace (LinedWings ι) := by
  refine LinedPoset.metaLindelof (fun q ↦ ?_) fun q ↦ to_countable _
  rcases q with _ | ⟨i, w⟩
  · refine (countable_singleton hinge).mono ?_
    rintro (_ | ⟨j, v⟩) h
    exacts [rfl, h.elim]
  · refine ((countable_range (cell i)).union (countable_singleton hinge)).mono ?_
    rintro (_ | ⟨j, v⟩) h
    · exact .inr rfl
    · obtain ⟨rfl, -⟩ := h
      exact .inl ⟨v, rfl⟩

private theorem eq_root {p : LinedWingsPoint ι} (h : ∀ c, p ∉ below c) : ∃ i, p = cell i .root := by
  have a : ∀ w : Wing, (∀ c, ¬Wing.half c w = true) → w = .root := by decide
  rcases p with _ | ⟨i, w⟩
  · exact absurd hinge_mem_below (h true)
  · exact ⟨i, congrArg _ (a w h)⟩

instance collectionwiseHausdorff : CollectionwiseHausdorffSpace (LinedWings ι) := by
  refine LinedPoset.collectionwiseHausdorff fun p q hp hq hpq ↦ ?_
  obtain ⟨i, rfl⟩ := eq_root hp
  obtain ⟨j, rfl⟩ := eq_root hq
  refine disjoint_left.2 ?_
  rintro (_ | ⟨k, w⟩) h1 h2
  · exact h1.elim
  · exact hpq (by rw [h1.1, h2.1])

/-- The roots form a closed discrete set, so uncountably many wings give uncountable extent. -/
theorem not_countableExtent [Uncountable ι] :
    ¬∀ s : Set (LinedWings ι), ¬s.Countable → ∃ x, AccPt x (Filter.principal s) := by
  intro h
  have a1 : ∀ w : Wing, w ≤ .root → w = .root := by decide
  have a2 : ∀ c, ¬Wing.half c .root = true := by decide
  let r : ι → LinedWings ι := fun i ↦ pt (cell i .root)
  have hr : Function.Injective r := fun i j h ↦ (cell.inj (Space.pt.inj h)).1
  obtain ⟨x, hx⟩ := h (range r) fun hc ↦ not_countable_univ
    (by simpa using hc.preimage_of_injOn hr.injOn)
  obtain ⟨y, ⟨hy, i, rfl⟩, hne⟩ := accPt_iff_nhds.1 hx _
    ((isTopologicalBasis_basic.isOpen ⟨x, rfl⟩).mem_nhds
      (show x ∈ basic x by
        rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩ <;> simp [basic]))
  rcases x with (_ | ⟨j, w⟩) | ⟨a, n⟩ | a | ⟨a, n⟩
  · have := hinge_le_cell.1 (pt_mem_above.1 hy)
    cases this
  · obtain ⟨rfl, hw⟩ := pt_mem_above.1 hy
    obtain rfl := a1 w hw
    exact hne rfl
  · exact a2 a (pt_mem_ray.1 hy)
  · exact a2 a (pt_mem_ray.1 hy)
  · exact nomatch mem_singleton_iff.1 hy

instance countableDimensional : CountableDimensionalSpace (LinedWings ι) :=
  LinedPoset.countableDimensional rank strictMono_rank

instance finiteDimensional : FiniteDimensionalSpace (LinedWings ι) := by
  classical
  have a : ∀ w : Wing, .root ≤ w := by decide
  refine ⟨2, LinedPoset.coveringDimLe (range fun i ↦ cell i .root) ?_ ?_⟩
  · rintro (_ | ⟨i, w⟩)
    · exact .inl ⟨true, hinge_mem_below⟩
    · exact .inr ⟨_, ⟨i, rfl⟩, rfl, a w⟩
  · rintro (_ | ⟨i, w⟩)
    · refine ⟨{.inl true, .inl false}, Finset.card_le_two.trans (by norm_num), by simp, ?_⟩
      rintro ⟨_, i, rfl⟩ h
      exact h.elim
    · refine ⟨{.inl true, .inl false, .inr ⟨cell i .root, i, rfl⟩}, Finset.card_le_three, by simp,
        ?_⟩
      rintro ⟨_, j, rfl⟩ h
      obtain ⟨rfl, -⟩ := h
      simp

instance compactOpen [Nontrivial ι] : CompactOpenHomeoGroup (LinedWings ι) := by
  have a : ∀ w : Wing, w.tip = true ∨ ∃ m₁ m₂ : Wing, (∀ m, m = m₁ ∨ m = m₂ → m.tip = true ∧
      w ≤ m ∧ ¬m ≤ w) ∧ ¬(m₁ = .middle ∧ m₂ = .middle) ∧
      (∀ v, v ≤ m₁ → v ≤ m₂ → ¬(v = m₁ ∨ v = m₂) → v ≤ w) ∧
      ∀ c, Wing.half c m₁ = true → Wing.half c m₂ = true → Wing.half c w = true := by decide
  refine LinedPoset.compactOpen ?_
  rintro (_ | ⟨i, w⟩)
  · obtain ⟨i, j, hij⟩ := exists_pair_ne ι
    refine .inr ⟨{cell i .middle, cell j .middle}, Set.toFinite _, ⟨_, .inl rfl⟩, ?_, ?_,
      fun _ _ ↦ hinge_mem_below⟩
    · rintro _ (rfl | rfl)
      exacts [⟨isMax_cell i rfl, lt_of_le_not_ge rfl id⟩,
        ⟨isMax_cell j rfl, lt_of_le_not_ge rfl id⟩]
    · rintro (_ | ⟨k, v⟩) hq -
      · exact le_rfl
      · exact absurd ((hq _ (.inl rfl)).1.symm.trans (hq _ (.inr rfl)).1) hij
  · refine (a w).imp (isMax_cell i) ?_
    rintro ⟨m₁, m₂, h1, h2, h3, h4⟩
    refine ⟨{cell i m₁, cell i m₂}, Set.toFinite _, ⟨_, .inl rfl⟩, ?_, ?_, fun c hc ↦
      h4 c (hc _ (.inl rfl)) (hc _ (.inr rfl))⟩
    · have key (m) (hm : m = m₁ ∨ m = m₂) : IsMax (cell i m) ∧ cell i w < cell i m :=
        ⟨isMax_cell i (h1 m hm).1, lt_of_le_not_ge ⟨rfl, (h1 m hm).2.1⟩ fun h ↦ (h1 m hm).2.2 h.2⟩
      rintro _ (rfl | rfl)
      exacts [key _ (.inl rfl), key _ (.inr rfl)]
    · rintro (_ | ⟨k, v⟩) hq hqF
      · exact absurd ⟨hq _ (.inl rfl), hq _ (.inr rfl)⟩ h2
      · obtain ⟨rfl, hv⟩ := hq _ (.inl rfl)
        refine ⟨rfl, h3 v hv (hq _ (.inr rfl)).2 ?_⟩
        rintro (rfl | rfl)
        exacts [hqF (.inl rfl), hqF (.inr rfl)]

instance hasIsolatedPoint [Nonempty ι] : HasIsolatedPoint (LinedWings ι) :=
  ⟨⟨_, isOpen_pt (isMax_cell (Classical.arbitrary ι) (w := .middle) rfl)⟩⟩

/-- The two lines together are dense, and each is covered by countably many members of an open
cover. -/
instance weaklyLindelof : WeaklyLindelofSpace (LinedWings ι) := by
  refine ⟨fun U hU hc ↦ ?_⟩
  choose u huU hu using fun x : Bool × ℤ ↦ mem_sUnion.1 (hc ▸ mem_univ (low x.1 x.2 : LinedWings ι))
  refine ⟨range u, range_subset_iff.2 huU, countable_range u, dense_iff_inter_open.2 ?_⟩
  have hray (c : Bool) (n : ℤ) : ray below c n ⊆ ⋃₀ range u :=
    ((isOpen_iff.1 (hU _ (huU (c, n)))).2.1 c n (hu (c, n))).trans
      (subset_sUnion_of_mem (mem_range_self _))
  have a : ∀ w : Wing, ∃ m c, w ≤ m ∧ Wing.half c m = true := by decide
  rintro V hV ⟨(_ | ⟨i, w⟩) | ⟨c, n⟩ | c | ⟨c, n⟩, hx⟩
  · exact ⟨_, hx, hray true 0 (pt_mem_ray.2 hinge_mem_below)⟩
  · obtain ⟨m, c, hwm, hm⟩ := a w
    exact ⟨pt (cell i m), (isOpen_iff.1 hV).1 _ hx (pt_mem_above.2 ⟨rfl, hwm⟩),
      hray c 0 (pt_mem_ray.2 hm)⟩
  · exact ⟨_, hx, hray c n (low_mem_ray.2 ⟨rfl, le_rfl⟩)⟩
  · exact ⟨_, hx, hray c 0 (sup_mem_ray.2 rfl)⟩
  · exact ⟨_, hx, hray c n (top_mem_ray.2 ⟨rfl, le_rfl⟩)⟩

/-! ### The contraction -/

private def folded : LinedWingsPoint ι → LinedWings ι
  | hinge => pt hinge
  | cell i w => pt (cell i w.fold)

private def middles : LinedWingsPoint ι → LinedWings ι
  | hinge => pt hinge
  | cell i _ => pt (cell i .middle)

/-- The space contracts to the hinge, keeping the hinge fixed. -/
theorem contraction : HomotopicRel (ContinuousMap.id (LinedWings ι))
    (ContinuousMap.const _ (pt hinge)) {pt hinge} := by
  have a1 : ∀ v w : Wing, v ≤ w → v.fold ≤ w.fold := by decide
  have a2 : ∀ c w, Wing.half c w = true → Wing.half c w.fold = true := by decide
  have a3 : ∀ w : Wing, w.fold ≤ w ∧ w.fold ≤ .middle := by decide
  have f1 (p q : LinedWingsPoint ι) (h : p ≤ q) : folded q ⤳ folded p := by
    rcases p with _ | ⟨i, v⟩ <;> rcases q with _ | ⟨j, w⟩
    · exact specializes_rfl
    · obtain rfl := hinge_le_cell.1 h
      exact pt_specializes_pt.2 rfl
    · exact h.elim
    · exact pt_specializes_pt.2 ⟨h.1, a1 v w h.2⟩
  have f2 (c : Bool) (p : LinedWingsPoint ι) (h : p ∈ below c) :
      folded p ⤳ (sup c : LinedWings ι) := by
    rcases p with _ | ⟨i, v⟩
    exacts [pt_specializes_sup h, pt_specializes_sup (a2 c v h)]
  have m1 (p q : LinedWingsPoint ι) (h : p ≤ q) : middles q ⤳ middles p := by
    rcases p with _ | ⟨i, v⟩ <;> rcases q with _ | ⟨j, w⟩
    · exact specializes_rfl
    · exact pt_specializes_pt.2 rfl
    · exact h.elim
    · exact pt_specializes_pt.2 ⟨h.1, le_rfl⟩
  have m2 (c : Bool) (p : LinedWingsPoint ι) (_ : p ∈ below c) :
      middles p ⤳ (sup c : LinedWings ι) := by
    rcases p with _ | ⟨i, v⟩
    exacts [pt_specializes_sup hinge_mem_below, pt_specializes_sup (by cases c <;> rfl)]
  have hs (c : Bool) : (pt hinge : LinedWings ι) ⤳ sup c := pt_specializes_sup hinge_mem_below
  have s1 : HomotopicRel (collapse below) (desc folded sup f1 f2) {pt hinge} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    refine desc_specializes _ _ _ _ ?_ fun _ ↦ specializes_rfl
    rintro (_ | ⟨i, w⟩)
    exacts [specializes_rfl, pt_specializes_pt.2 ⟨rfl, (a3 w).1⟩]
  have s2 : HomotopicRel (desc middles sup m1 m2) (desc folded sup f1 f2) {pt hinge} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    refine desc_specializes _ _ _ _ ?_ fun _ ↦ specializes_rfl
    rintro (_ | ⟨i, w⟩)
    exacts [specializes_rfl, pt_specializes_pt.2 ⟨rfl, (a3 w).2⟩]
  have s3 : HomotopicRel (desc middles sup m1 m2)
      (desc (fun _ ↦ pt hinge) sup (fun _ _ _ ↦ specializes_rfl) fun c _ _ ↦ hs c) {pt hinge} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    refine desc_specializes _ _ _ _ ?_ fun _ ↦ specializes_rfl
    rintro (_ | ⟨i, w⟩)
    exacts [specializes_rfl, pt_specializes_pt.2 rfl]
  have s4 : HomotopicRel (ContinuousMap.const _ (pt hinge))
      (desc (R := below) (fun _ ↦ pt hinge) sup (fun _ _ _ ↦ specializes_rfl) fun c _ _ ↦ hs c)
      {pt (hinge : LinedWingsPoint ι)} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    rintro (p | ⟨c, n⟩ | c | ⟨c, n⟩)
    exacts [specializes_rfl, hs c, hs c, hs c]
  exact ((((homotopicRel_collapse _ rfl).trans s1).trans s2.symm).trans s3).trans s4.symm

instance contractible : ContractibleSpace (LinedWings ι) := (contractible_hSpace_of _ contraction).1

instance hSpace : AdmitsHSpaceStructure (LinedWings ι) := (contractible_hSpace_of _ contraction).2

/-! ### Homeomorphisms -/

/-- The hinge is fixed by every homeomorphism. -/
instance fixedPoint [Infinite ι] : HomeomorphismFixedPointProperty (LinedWings ι) := by
  have hcell (i : ι) (w : Wing) : {z : LinedWings ι | z ⤳ pt (cell i w)}.Finite := by
    refine (finite_range fun v ↦ (pt (cell i v) : LinedWings ι)).subset fun z hz ↦ ?_
    obtain ⟨_ | ⟨j, v⟩, hq, rfl⟩ := specializes_pt.1 hz
    · exact hq.elim
    · obtain ⟨rfl, -⟩ := mem_Ici.1 hq
      exact ⟨v, rfl⟩
  have hhinge : {z : LinedWings ι | z ⤳ pt hinge}.Infinite :=
    infinite_of_injective_forall_mem (f := fun i : ι ↦ (pt (cell i .middle) : LinedWings ι))
      (fun i j h ↦ (cell.inj (Space.pt.inj h)).1) fun i ↦ pt_specializes_pt.2 rfl
  refine fixed_of_unique (pt hinge) fun y ↦ ⟨fun ⟨h1, h2⟩ ↦ ?_, ?_⟩
  · rcases y with (_ | ⟨i, w⟩) | ⟨a, n⟩ | a | ⟨a, n⟩
    · rfl
    · exact absurd (hcell i w) h1
    · exact absurd (h2 (low a (n + 1)) (low_specializes_low (by omega)) (by simp))
        (infinite_low a (n + 1))
    · exact absurd (h2 _ (pt_specializes_sup hinge_mem_below) (by simp)) hhinge
    · exact absurd ((finite_singleton (top a n)).subset fun z hz ↦ specializes_top.1 hz) h1
  · rintro rfl
    refine ⟨hhinge, fun z hz hne ↦ ?_⟩
    obtain ⟨_ | ⟨j, v⟩, -, rfl⟩ := specializes_pt.1 hz
    exacts [absurd rfl hne, hcell j v]

/-- Permute the wings, and translate the lines. -/
def permute (e : ι ≃ ι) (k : ℤ) : LinedWings ι ≃ₜ LinedWings ι :=
  relabel { toFun p := match p with
              | hinge => hinge
              | cell i w => cell (e i) w
            invFun p := match p with
              | hinge => hinge
              | cell i w => cell (e.symm i) w
            left_inv p := by cases p <;> simp
            right_inv p := by cases p <;> simp
            map_rel_iff' {p q} := by cases p <;> cases q <;> simp }
    (Equiv.refl _) (by rintro c (_ | ⟨i, w⟩) <;> simp) fun _ ↦ k

instance finitelyManyOrbits : FinitelyManyOrbitsSpace (LinedWings ι) := by
  classical
  let c : LinedWings ι → Option Wing ⊕ (Fin 3 × Bool)
    | pt hinge => .inl none
    | pt (cell _ w) => .inl (some w)
    | low a _ => .inr (0, a)
    | sup a => .inr (1, a)
    | top a _ => .inr (2, a)
  refine finitelyManyOrbits_of c ?_
  rintro ((_ | ⟨i, v⟩) | ⟨a, n⟩ | a | ⟨a, n⟩) ((_ | ⟨j, w⟩) | ⟨b, m⟩ | b | ⟨b, m⟩) h <;>
    simp only [c, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq, reduceCtorEq, Option.some.injEq,
      false_and, true_and, Fin.reduceEq] at h
  · exact ⟨.refl _, rfl⟩
  · subst h
    exact ⟨permute (Equiv.swap i j) 0, by simp [permute, relabel]⟩
  · subst h
    exact ⟨permute (Equiv.refl _) (m - n), by simp [permute, relabel]⟩
  · subst h
    exact ⟨.refl _, rfl⟩
  · subst h
    exact ⟨permute (Equiv.refl _) (m - n), by simp [permute, relabel]⟩

/-- The number of points is bounded by any infinite cardinal bounding `ι`. -/
theorem mk_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : #ι ≤ κ) : #(LinedWings ι) ≤ κ := by
  refine LinedPoset.mk_le hκ ?_ (mk_le_aleph0.trans hκ)
  let f : Option (ι × Wing) → LinedWingsPoint ι
    | none => hinge
    | some x => cell x.1 x.2
  refine (mk_le_of_surjective (f := f) ?_).trans ?_
  · rintro (_ | ⟨i, w⟩)
    exacts [⟨none, rfl⟩, ⟨some (i, w), rfl⟩]
  · rw [mk_option, mk_prod, lift_id, lift_id]
    exact add_le_of_le hκ (mul_le_of_le hκ h (mk_le_aleph0.trans hκ)) (one_le_aleph0.trans hκ)

end LinedWings

end TopologyByExample
