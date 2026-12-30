/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionEscape

/-!
# Uniform avoidance at the selected marks

Each marked position needs one neighbourhood avoiding every selected time
on the remaining points. We choose these points and neighbourhoods together
by recursion, taking countable intersections at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {T : Tower X} {H : Collapse X Y}

namespace Escape

variable (E : Escape T H)

/-- The points swept out at the selected times. -/
def sweep (D : Set X) : Set Y := ⋃ n, E.g n '' D

/-- The outcome of the second thinning. -/
structure Ready where
  /-- The remaining closed unbounded set. -/
  W : T.Stage
  /-- We retained only points in the original synchronized set. -/
  sub : W.set ⊆ E.Z.set
  /-- Each individual selected time avoids each remaining position locally. -/
  avoids : ∀ n, ∀ x ∈ W.set, x ∈ T.base → E.b x ∉ closure (E.g n '' (W.set ∩ T.base))

variable {E} (R : E.Ready)

/-- A marked point and a new closed unbounded set whose entire sweep stays
away from the marked position. -/
structure Mark where
  /-- The chosen point. -/
  x : X
  /-- The point has survived both thinnings. -/
  mem : x ∈ R.W.set
  /-- It lies in the filtration. -/
  low : x ∈ T.base
  /-- The section containing all earlier points. -/
  cut : OmegaOne
  /-- This point lies strictly beyond it. -/
  late : x ∉ T.part cut
  /-- The set on which we continue. -/
  next : T.Stage
  /-- This set has also survived both thinnings. -/
  sub : next.set ⊆ R.W.set
  /-- Its sweep misses a neighbourhood of the marked position. -/
  avoids : E.b x ∉ closure (E.sweep (next.set ∩ T.base))

variable [RegularSpace Y]

/-- Having fixed a mark, uniformize the late times on an unbounded set.
For the finitely many early times, use the individual neighbourhoods. -/
theorem Ready.refine (V : T.Stage) (hv : V.set ⊆ R.W.set)
    {x : X} (hx : x ∈ V.set) (hb : x ∈ T.base) :
    ∃ Q : T.Stage, Q.set ⊆ V.set ∧ E.b x ∉ closure (E.sweep (Q.set ∩ T.base)) := by
  obtain ⟨i, D, hD, hc, hd⟩ := E.early_nhds (R.sub (hv hx)) hb
  let C : ℕ → Set X := fun m ↦ ⋂ n ≥ m, E.g n ⁻¹' (interior D)ᶜ
  have hC (m) : IsClosed (C m) := isClosed_iInter fun n ↦
    isClosed_iInter fun _ ↦ isOpen_interior.isClosed_compl.preimage (E.cont_g n)
  have cover (z : X) (hz : z ∈ (V.cut i).set) (hbz : z ∈ T.base) : ∃ m, z ∈ C m := by
    have hnot : E.b z ∉ D := fun h ↦ disjoint_left.1 hd h
      (E.b_late (R.sub (hv hz.1)) hbz (T.tail_not_mem hz.2))
    obtain ⟨m, hm⟩ := eventually_atTop.1 ((E.limit z).eventually (hc.isOpen_compl.mem_nhds hnot))
    exact ⟨m, mem_iInter₂.2 fun n hn h ↦ hm n hn (interior_subset h)⟩
  obtain ⟨m, hm⟩ := Tower.large_of_cover (V.cut i) C cover
  let Q : T.Stage := ⟨_, (V.cut i).closed.inter (hC m), hm⟩
  refine ⟨Q, fun _ hz ↦ hz.1.1, ?_⟩
  have small : ∀ᶠ y in 𝓝 (E.b x), ∀ n ∈ Iio m, y ∉ closure (E.g n '' (R.W.set ∩ T.base)) :=
    (eventually_all_finite (finite_Iio m)).2 fun n _ ↦
      isClosed_closure.isOpen_compl.mem_nhds (R.avoids n x (hv hx) hb)
  rw [mem_closure_iff_frequently]
  apply not_frequently.2
  filter_upwards [small, interior_mem_nhds.2 hD] with y hy hdy
  intro he
  obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.1 he
  rcases lt_or_ge n m with hn | hn
  · exact hy n hn (subset_closure (mem_image_of_mem _ ⟨hv hz.1.1.1, hz.2⟩))
  · exact mem_iInter₂.1 hz.1.2 n hn hdy

variable [T2Space X]

/-- The recursion maintains a decreasing sequence of continuation sets and
puts each new mark beyond all earlier marks. -/
def Mark.Before {R : E.Ready} (A B : Mark R) : Prop :=
  A.x ∈ T.part B.cut ∧ B.x ∈ A.next.set ∧ B.next.set ⊆ A.next.set

theorem Ready.mark_after (a : OmegaOne) (f : Iio a → Mark R) :
    ∃ B : Mark R, (∀ i j : Iio a, i < j → (f i).Before (f j)) → ∀ i, (f i).Before B := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  choose d hd using fun i ↦ mem_iUnion.mp (f i).low
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range d)
  have hsub : ∃ V : T.Stage, V.set ⊆ R.W.set ∧
      ((∀ i j : Iio a, i < j → (f i).Before (f j)) → ∀ i, V.set ⊆ (f i).next.set) := by
    by_cases h : ∀ i j : Iio a, i < j → (f i).Before (f j)
    · have hmono : Antitone fun i ↦ (f i).next.set := by
        intro i j hij
        rcases hij.eq_or_lt with rfl | hlt
        · exact Subset.rfl
        · exact (h i j hlt).2.2
      obtain ⟨V, hv, hs⟩ := R.W.inter (fun i ↦ (f i).next) hmono fun i ↦ (f i).sub
      exact ⟨V, hv, fun _ ↦ hs⟩
    · exact ⟨R.W, Subset.rfl, fun he ↦ (h he).elim⟩
  obtain ⟨V, hv, hs⟩ := hsub
  obtain ⟨x, hx, hb, hn⟩ := V.large c
  obtain ⟨Q, hq, he⟩ := R.refine V hv hx hb
  exact ⟨⟨x, hv hx, hb, c, hn, Q, hq.trans hv, he⟩, fun h i ↦
    ⟨T.mono (hc (mem_range_self i)) (hd i), hs h i hx, hq.trans (hs h i)⟩⟩

/-- Select marks by recursion along the countable ordinals. -/
theorem Ready.marks :
    ∃ f : OmegaOne → Mark R, ∀ i j, i < j → (f i).Before (f j) := by
  choose F hF using R.mark_after
  let step := fun a (f : ∀ i : OmegaOne, i < a → Mark R) ↦
    F a (fun i ↦ f i.val i.property)
  let f : OmegaOne → Mark R := WellFounded.fix wellFounded_lt step
  have he (a : OmegaOne) : f a = F a (fun i ↦ f i.val) :=
    WellFounded.fix_eq wellFounded_lt step a
  refine ⟨f, ?_⟩
  suffices h : ∀ j i, i < j → (f i).Before (f j) from fun i j ↦ h j i
  intro j
  induction j using WellFounded.induction (wellFounded_lt (α := OmegaOne)) with
  | h j ih =>
    intro i hij
    rw [he j]
    exact hF j (fun k ↦ f k.val) (fun k l h ↦ ih l.val l.property k.val h) ⟨i, hij⟩

end Escape

end TopologyByExample.OrdinalContraction
