/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Depth

/-!
# The compact intersection can lose an actual lower bound of all marks

A nonempty family of valid trees admits ordinary refinements in
arbitrary neighbourhoods, with every mark above the fixed point d.
Every infinite refinement sequence from this family has a nonempty
compact intersection disjoint from the principal upper set of d.
The exclusion index grows with tree depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open FirstCountableScott CoherentScott

namespace Passage

/-- A refined piece, its depth, and an anchor above the parent point. -/
structure State where
  /-- The chosen piece. -/
  p : Piece W
  refines : p.Refines piece
  /-- The depth to be recorded by the descendants. -/
  n : ℕ
  miss : Miss p n
  /-- The anchor carried by this piece. -/
  y : Y
  anchor : p.Anchor y
  above : SpecLE d (j y)

/-- The marked tree with the depth recorded by the state. -/
def State.tree (s : State) : FCTree Space :=
  FirstCountableScott.Tree.node (push s.p) (j s.y) (forest s.n)

/-- All possible child trees of these states. -/
def states := range State.tree

theorem inhabited : states.Nonempty := by
  obtain ⟨p, hp, hm⟩ := discard (Piece.Refines.refl _) 0
  obtain ⟨y, hy, he⟩ := mark hp
  exact ⟨_, mem_range_self (f := State.tree) ⟨p, hp, 0, hm, y, hy, he⟩⟩

variable {J : Set (Set Space)} {s t : FCTree Space}

theorem valid (hj : Avoidable univ J) (hs : s ∈ states) :
    Tree.Valid J G 1 V₀ s ∧ SpecLE d s.point := by
  obtain ⟨v, rfl⟩ := hs
  refine ⟨.mk (viable hj _) (subset_univ _) (push_strong v.refines v.anchor) ?_ ?_, v.above⟩
  · intro f hf
    obtain ⟨m, _, rfl⟩ := mem_forest.mp hf
    exact Cap.greatest _
  intro f hf
  obtain ⟨m, _, rfl⟩ := mem_forest.mp hf
  exact tower_valid hj m _ _

theorem State.shrink (v : State) {U : Space → Set Space} (ht : top ∈ U top)
    (ho : IsOpen (U (j v.y))) (hu : j v.y ∈ U (j v.y)) :
    ∃ w : State, Advance U v.tree w.tree := by
  obtain ⟨q, hq, hs⟩ := v.anchor.2 _ (ho.preimage jc) hu
  obtain ⟨r, hr, hm⟩ := discard (hq.trans v.refines) (v.n + 1)
  have he := hr.trans (hq.trans v.refines)
  obtain ⟨y, hy, hd⟩ := mark he
  exact ⟨⟨r, he, _, hm, y, hy, hd⟩, grow v.n (push_refines (hr.trans hq))
    (image_subset_iff.mpr (hr.subset.trans hs)) (fun n _ ↦ tower_grow ht n)⟩

theorem advance (hs : s ∈ states) (U : Space → Set Space)
    (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x) :
    ∃ t ∈ states, Advance U s t := by
  obtain ⟨v, rfl⟩ := hs
  obtain ⟨w, h⟩ := v.shrink (hu top) (ho _) (hu _)
  exact ⟨_, mem_range_self w, h⟩

/-- Even if only the combinatorial refinement rule is retained, the
depth increases, so no point of the intersection lies above d. -/
theorem loses (T : ℕ → FCTree Space) (ht : ∀ n, T n ∈ states)
    (hs : ∀ n, Step (T n) (T (n + 1))) :
    (∃ x, ∀ n, x ∈ (T n).carrier) ∧
      ∀ x, (∀ n, x ∈ (T n).carrier) → ¬SpecLE d x := by
  choose v hv using ht
  have h (n) : Step (v n).tree (v (n + 1)).tree := by rw [hv, hv]; exact hs _
  have hn (n) : n ≤ (v n).n := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (depth (h n)))
  constructor
  · apply Restricts.intersection (fun n ↦ (T n).carrier)
    · rw [← hv]
      exact (push (v 0).p).compact
    · intro i
      rw [← hv]
      exact (push (v i).p).nonempty
    exact fun n ↦ (hs n).restricts
  intro x hx hd
  have hm (n) : x ∈ (push (v n).p).carrier := by
    have he := hx n
    rwa [← hv] at he
  obtain ⟨y, hy, rfl⟩ := hm 0
  obtain ⟨w, rfl⟩ := in_piece ((v 0).refines.subset hy)
  obtain ⟨N, hN⟩ := (point_iff _ _).mp (jj.mp hd)
  exact misses (v N).miss (hn N) hN (hm N)

/-- Any prescribed countable list of neighbourhoods of d can be
met along a run, without recovering the comparison. -/
theorem tests (D : ℕ → Set Space) (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, d ∈ D n) :
    ∃ T : ℕ → FCTree Space, (∀ n, T n ∈ states) ∧
      (∀ n, Step (T n) (T (n + 1)) ∧ (T (n + 1)).carrier ⊆ D n) ∧
      (∃ x, ∀ n, x ∈ (T n).carrier) ∧
      ∀ x, (∀ n, x ∈ (T n).carrier) → x ∈ ⋂ n, D n ∧ ¬SpecLE d x := by
  have pick (n) (v : State) : ∃ w : State, Step v.tree w.tree ∧ w.tree.carrier ⊆ D n := by
    obtain ⟨w, hw⟩ := v.shrink (U := fun _ ↦ D n)
      ((ho n).2 d (hd n)) (ho n) (specLE_iff_forall_isOpen.mp v.above _ (ho n) (hd n))
    refine ⟨w, hw.step, ?_⟩
    cases hw with
    | mk _ hs _ _ _ _ _ => exact hs
  choose f hf hf' using pick
  obtain ⟨_, v, rfl⟩ := inhabited
  let r : ℕ → State := Nat.rec v f
  have hm (n) : (r n).tree ∈ states := mem_range_self _
  have hs (n) : Step (r n).tree (r (n + 1)).tree := hf n (r n)
  obtain ⟨he, he'⟩ := loses (fun n ↦ (r n).tree) hm hs
  exact ⟨_, hm, fun n ↦ ⟨hs n, hf' n (r n)⟩, he,
    fun x hx ↦ ⟨mem_iInter.mpr fun n ↦ hf' n (r n) (hx (n + 1)), he' x hx⟩⟩

/-- The one-step family can arise by passing from a parent whose
entire root piece and bound consist of d. -/
def parent : Piece V₀ where
  carrier := {d}
  compact := isCompact_singleton
  bound := d
  mem := (region_iff _).mpr (Or.inl (specLE_refl _))
  below := by rintro _ h; obtain rfl := mem_singleton_iff.mp h; exact specLE_refl _
  covers := fun _ _ h ↦ ⟨d, mem_singleton _, (d_min h).symm ▸ specLE_refl _⟩

theorem parent_strong : parent.Strong V₀ d := by
  refine ⟨⟨mem_singleton _, fun _ _ h ↦
    ⟨parent, Piece.Refines.refl _, singleton_subset_iff.mpr h⟩⟩, ?_⟩
  intro n z hz _ U _ hu
  refine ⟨parent, Piece.Refines.refl _, singleton_subset_iff.mpr hu, ?_⟩
  intro r hr
  obtain ⟨x, hx⟩ := r.nonempty
  obtain rfl := mem_singleton_iff.mp (hr.subset hx)
  exact ⟨d, hx, z, hz, specLE_refl _, ‹SpecLE z d›⟩

/-- The singleton parent carrying any finite list of child trees. -/
def parents : Set (FCTree Space) :=
  {t | ∃ L, (∀ f ∈ L, f ∈ states) ∧ t = .node parent d L}

theorem parent_nonempty : parents.Nonempty :=
  ⟨_, [], fun _ h ↦ (List.not_mem_nil h).elim, rfl⟩

theorem parent_valid (hj : Avoidable univ J) (hs : s ∈ parents) :
    Tree.Valid J G 0 V₀ s ∧ s.carrier = {d} ∧ ∀ f ∈ s.children, f ∈ states := by
  obtain ⟨L, hl, rfl⟩ := hs
  exact ⟨.mk (viable hj _) (subset_univ _) parent_strong
    (fun f h ↦ (valid hj (hl f h)).2) (fun f h ↦ (valid hj (hl f h)).1), rfl, hl⟩

theorem parent_advance (hs : s ∈ parents) (U : Space → Set Space)
    (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x) :
    ∃ t ∈ parents, Advance U s t := by
  obtain ⟨L, hl, rfl⟩ := hs
  obtain ⟨k, hk⟩ := inhabited
  choose g hg he using fun f hf ↦ advance (hl f hf) U ho hu
  let M := L.attach.map (fun f ↦ g f.val f.property)
  let N := k :: (L ++ M)
  have hn (f) (hf : f ∈ N) : f ∈ states := by
    rcases List.mem_cons.mp hf with rfl | hf
    · exact hk
    rcases List.mem_append.mp hf with h | h
    · exact hl f h
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp h
    exact hg x.val x.property
  refine ⟨_, ⟨N, hn, rfl⟩, .mk (Piece.Refines.refl _) (singleton_subset_iff.mpr (hu _))
    ⟨k, List.mem_cons_self⟩ (fun _ h ↦ List.mem_cons_of_mem _ (List.mem_append.mpr (Or.inl h)))
    g ?_ he⟩
  intro f hf
  exact List.mem_cons_of_mem _ (List.mem_append.mpr
    (Or.inr (List.mem_map.mpr ⟨⟨f, hf⟩, List.mem_attach _ _, rfl⟩)))

/-- The families pass the arbitrary-neighbourhood refinement assumption of
the last stage. The compact-intersection procedure still loses the order. -/
theorem failure :
    DSpace Space ∧ ScottTopologySpace Space ∧ LocallyCompactSpace Space ∧ WSpace Space ∧
      FrechetUrysohnSpace Space ∧ SequentialSpace Space ∧ parents.Nonempty ∧ states.Nonempty ∧
      (∃ J, Maximal (Avoidable univ) J ∧
        (∀ s ∈ parents, Tree.Valid J G 0 V₀ s ∧ s.carrier = {d} ∧
          ∀ f ∈ s.children, f ∈ states) ∧
        ∀ t ∈ states, Tree.Valid J G 1 V₀ t ∧ SpecLE d t.point) ∧
      (∀ S ∈ ({parents, states} : Set (Set (FCTree Space))), ∀ s ∈ S,
        ∀ U : Space → Set Space, (∀ x, IsOpen (U x)) → (∀ x, x ∈ U x) →
          ∃ t ∈ S, Advance U s t) ∧
      ∀ T : ℕ → FCTree Space, (∀ n, T n ∈ states) → (∀ n, Step (T n) (T (n + 1))) →
        (∃ x, ∀ n, x ∈ (T n).carrier) ∧ ∀ x, (∀ n, x ∈ (T n).carrier) → ¬SpecLE d x := by
  obtain ⟨J, hj⟩ := exists_maximal_avoidable (univ : Set Space)
  refine ⟨inferInstance, inferInstance, lc, win, inferInstance, inferInstance, parent_nonempty,
    inhabited, ⟨J, hj, fun _ ↦ parent_valid hj.prop, fun _ ↦ valid hj.prop⟩, ?_, loses⟩
  rintro S (rfl | h)
  · exact fun _ ↦ parent_advance
  obtain rfl := mem_singleton_iff.mp h
  exact fun _ ↦ advance

end Passage

end TopologyByExample.WAnchors
