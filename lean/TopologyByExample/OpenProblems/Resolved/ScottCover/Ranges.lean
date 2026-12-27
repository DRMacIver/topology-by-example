/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.ScottTopology
public import TopologyByExample.Theorems.TinyBundle020

/-!
# A Scott space of countable compact sets

Use the ranges of continuous real functions on finite powers of a convergent sequence.
There are two copies, ordered separately by reverse inclusion. In the first copy the
points of a prescribed set `A` must be isolated in the range. In the second copy the
entire range must lie in `A`.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Resolved.ScottCover

/-- Finite powers of a convergent sequence, including its limit. -/
abbrev Shape (n : ℕ) := Fin n → OnePoint ℕ

/-- Each parametrising space has only countably many evaluation maps. -/
theorem countable_shape (n : ℕ) : Countable (Shape n) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  infer_instance

/-- The first component has a gap about each member of `A`, except for the point itself. -/
def Gaps (A K : Set ℝ) : Prop :=
  ∀ a ∈ A, ∀ᶠ x in 𝓝 a, x ∈ K → x = a

/-- A point of one of the two posets. -/
@[ext] structure Point (A : Set ℝ) where
  /-- The two sides use different restrictions on the range. -/
  side : Bool
  /-- The underlying compact set. -/
  set : Set ℝ
  /-- A parametrisation by a finite power of a convergent sequence. -/
  param : ∃ (n : ℕ) (f : C(Shape n, ℝ)), range f = set
  /-- The first side isolates the points in `A`. -/
  gaps : side = false → Gaps A set
  /-- The second side consists of subsets of `A`. -/
  sub : side = true → set ⊆ A

variable {A : Set ℝ}

namespace Point

instance : PartialOrder (Point A) where
  le p q := p.side = q.side ∧ q.set ⊆ p.set
  le_refl _ := ⟨rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, k.2.trans h.2⟩
  le_antisymm _ _ h k := Point.ext h.1 (Subset.antisymm k.2 h.2)

instance : TopologicalSpace (Point A) := Topology.scott _ univ
instance : Topology.IsScott (Point A) univ := ⟨rfl⟩

/-- The defining order and topology agree. -/
theorem scott : IsScottTopology (inferInstance : TopologicalSpace (Point A)) := by
  intro U
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ),
    dirSupInaccOn_univ]
  exact and_congr ⟨fun h _ hx _ hy ↦ h hy hx, fun h _ _ hy hx ↦ h _ hx _ hy⟩ Iff.rfl

/-- Each range is compact. -/
theorem compact (p : Point A) : IsCompact p.set := by
  obtain ⟨_, f, hf⟩ := p.param
  rw [← hf]
  exact isCompact_range f.continuous

/-- Each range is countable. -/
theorem countable (p : Point A) : p.set.Countable := by
  obtain ⟨n, f, hf⟩ := p.param
  have := countable_shape n
  rw [← hf]
  exact countable_range f

/-- A singleton is present on both sides for each member of `A`. -/
def single (b : Bool) (a : ℝ) (ha : b = true → a ∈ A) : Point A where
  side := b
  set := {a}
  param := ⟨0, ContinuousMap.const _ a, range_const⟩
  gaps _ x _ := by
    by_cases hx : x = a
    · subst x
      exact Eventually.of_forall fun _ h ↦ h
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds hx] with y hy h
    exact (hy h).elim
  sub h := singleton_subset_iff.mpr (ha h)

/-- The contribution to one side after deleting a specified set of isolated points. -/
def part (b : Bool) (E : Set ℝ) (p : Point A) : Set ℝ :=
  {x | p.side = b ∧ x ∈ p.set ∧ x ∉ E}

/-- Removing any collection of relatively isolated points preserves compactness. -/
theorem compact_part (b : Bool) {E : Set ℝ} (he : E ⊆ A) (hb : b = true → E = ∅)
    (p : Point A) : IsCompact (part b E p) := by
  by_cases hp : p.side = b
  · have eq : part b E p = p.set \ E := by ext; simp [part, hp]
    rw [eq]
    refine p.compact.of_isClosed_subset (isClosed_of_closure_subset ?_) sdiff_subset
    intro x hx
    refine ⟨closure_minimal sdiff_subset p.compact.isClosed hx, fun h ↦ ?_⟩
    have hside : p.side = false := by
      rw [hp]
      cases b
      · rfl
      · exact (show x ∉ E by rw [hb rfl]; simp) h |>.elim
    obtain ⟨y, hy, heq⟩ :=
      ((mem_closure_iff_frequently.mp hx).and_eventually (p.gaps hside x (he h))).exists
    exact hy.2 ((heq hy.1).symm ▸ h)
  · have : part b E p = ∅ := by ext; simp [part, hp]
    rw [this]
    exact isCompact_empty

/-- The order is reverse inclusion on each side. -/
theorem part_anti (b : Bool) (E : Set ℝ) : Antitone (part (A := A) b E) :=
  fun _ _ h _ hx ↦ ⟨h.1.trans hx.1, h.2 hx.2.1, hx.2.2⟩

/-- A filtered family of compact sets meeting the complement of `U` has a common
point outside `U`. Its singleton is an upper bound in the same component. -/
theorem open_box (b : Bool) {E U : Set ℝ} (he : E ⊆ A) (hb : b = true → E = ∅)
    (ho : IsOpen U) : IsOpen {p : Point A | part b E p ⊆ U} := by
  rw [scott]
  refine ⟨fun _ h _ hp ↦ (part_anti _ _ hp).trans h, ?_⟩
  intro D hn hd s hs h
  by_contra hempty
  let K (p : D) := part b E p.val \ U
  have hk (p : D) : IsCompact (K p) := (p.val.compact_part b he hb).diff ho
  have hne (p : D) : (K p).Nonempty :=
    not_subset.mp fun h' ↦ hempty ⟨p, p.property, h'⟩
  have hdir : Directed (· ⊇ ·) K := by
    intro p q
    obtain ⟨r, hr, hpr, hqr⟩ := hd _ p.property _ q.property
    exact ⟨⟨r, hr⟩, sdiff_subset_sdiff_left (part_anti _ _ hpr),
      sdiff_subset_sdiff_left (part_anti _ _ hqr)⟩
  have : Nonempty D := hn.to_subtype
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    K hdir hne hk (fun p ↦ (hk p).isClosed)
  obtain ⟨p, hp⟩ := hn
  have hx' := mem_iInter.mp hx ⟨p, hp⟩
  have hax : b = true → x ∈ A := fun e ↦ p.sub (hx'.1.1.trans e) hx'.1.2.1
  have hle : s ≤ single b x hax := hs.2 fun q hq ↦ by
    have hq' := (mem_iInter.mp hx ⟨q, hq⟩).1
    exact ⟨hq'.1, singleton_subset_iff.mpr hq'.2.1⟩
  exact hx'.2 (h (part_anti b E hle ⟨rfl, mem_singleton _, hx'.1.2.2⟩))

private def diagonal (a : A) : Point A × Point A :=
  (single false a (by simp), single true a (fun _ ↦ a.property))

private theorem rectangle (z : Point A × Point A) :
    ∃ W : Set (Point A × Point A), IsOpen W ∧ z ∈ W ∧ (diagonal ⁻¹' W).Countable := by
  let E := z.1.set ∩ A
  have he : E ⊆ A := inter_subset_right
  have hd : Disjoint (part false E z.1) (part true ∅ z.2) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    exact hx.2.2 ⟨hx.2.1, z.2.sub hy.1 hy.2.1⟩
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := normal_separation
    (z.1.compact_part false he (by simp)).isClosed
    (z.2.compact_part true (empty_subset _) (fun _ ↦ rfl)).isClosed hd
  refine ⟨_, (open_box false he (by simp) hu).prod
    (open_box true (empty_subset _) (fun _ ↦ rfl) hv), ⟨hU, hV⟩, ?_⟩
  refine (z.1.countable.preimage (f := (Subtype.val : A → ℝ)) Subtype.val_injective).mono ?_
  intro a ha
  by_contra h
  exact disjoint_left.mp huv
    (ha.1 ⟨rfl, mem_singleton a.val, fun hx ↦ h hx.1⟩)
    (ha.2 ⟨rfl, mem_singleton a.val, notMem_empty _⟩)

/-- Every point of the square has an open neighbourhood meeting the tagged
singleton diagonal in at most countably many points. -/
theorem not_lindelof_square (hA : ¬ A.Countable) : ¬ LindelofSpace (Point A × Point A) := by
  intro h
  choose W ho hw hc using rectangle (A := A)
  obtain ⟨S, hs, he⟩ := isLindelof_univ.elim_countable_subcover W ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hw x⟩)
  have hcount : (univ : Set A).Countable := by
    refine (hs.biUnion fun z _ ↦ hc z).mono fun a _ ↦ ?_
    obtain ⟨z, hz, hza⟩ := mem_iUnion₂.mp (he (mem_univ (diagonal a)))
    exact mem_iUnion₂.mpr ⟨z, hz, hza⟩
  exact hA (countable_coe_iff.mp (countable_univ_iff.mp hcount))

end Point

end TopologyByExample.OpenProblems.Resolved.ScottCover
