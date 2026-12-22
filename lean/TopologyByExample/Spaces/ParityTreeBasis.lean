/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParityTree

/-!
# Neighbourhoods in the parity tree

Neighbourhoods of a word include a tail of punctured cones. Edges join
each pair of successive cones. At the two lower points the missing focal
points in the tail are restored for one parity at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

open ParityTree.Space

/-- Edge forced by the point p at a nonempty word. -/
def incomingEdges : List ℕ → Set Space
  | [] => ∅
  | j :: w => {e w j}

/-- Edge forced by the focal point at the zeroth child. -/
def prevEdges : List ℕ → Set Space
  | (j+1) :: w => {e w j}
  | _ => ∅

/-- Edge forced directly by the focal point at a word. -/
def extraEdges : List ℕ → Set Space
  | 0 :: w => prevEdges w
  | _ => ∅

theorem incomingEdges_finite (w : List ℕ) : (incomingEdges w).Finite := by
  cases w <;> simp [incomingEdges]

theorem prevEdges_finite (w : List ℕ) : (prevEdges w).Finite := by
  rcases w with _ | ⟨_ | j,w⟩ <;> simp [prevEdges]

theorem extraEdges_finite (w : List ℕ) : (extraEdges w).Finite := by
  rcases w with _ | ⟨_ | j,w⟩ <;> simp [extraEdges, prevEdges_finite]

theorem extraEdges_cons_succ (w : List ℕ) (j : ℕ) :
    extraEdges ((j+1)::w) = ∅ := rfl

/-- A punctured cone together with the edges it forces. -/
def Z (w : List ℕ) : Set Space := Y w ∪ incomingEdges w ∪ prevEdges w

/-- The least neighbourhood of q. -/
def Bq (w : List ℕ) : Set Space := insert (q w) (Z w ∪ extraEdges w)

/-- Neighbourhoods of p. -/
def Bp (w : List ℕ) (N : ℕ) : Set Space :=
  insert (p w) (incomingEdges w ∪ ⋃ j ≥ N, Z (j :: w))

/-- Neighbourhoods of the two lower points. -/
def Br (w : List ℕ) (b : Bool) (N : ℕ) : Set Space :=
  insert (r w b) (Bp w N ∪ ⋃ j ≥ N, if parity j = b then Bq (j :: w) else ∅)

variable {U : Set Space} {w : List ℕ} {b : Bool}

theorem incomingEdges_subset (hu : IsOpen U) (h : p w ∈ U) : incomingEdges w ⊆ U := by
  cases w with
  | nil => exact empty_subset _
  | cons j w => exact singleton_subset_iff.mpr ((rules hu).outgoing w j h)

theorem extraEdges_subset (hu : IsOpen U) (h : q w ∈ U) : extraEdges w ⊆ U := by
  rcases w with _ | ⟨_ | k, _ | ⟨_ | j,w⟩⟩
  all_goals first | exact empty_subset _ | exact singleton_subset_iff.mpr (hu.incoming _ _ h)

theorem Y_subset_Z (w : List ℕ) : Y w ⊆ Z w := fun _ hx ↦ Or.inl (Or.inl hx)

theorem Z_subset_Bq (w : List ℕ) : Z w ⊆ Bq w := fun _ hx ↦ Or.inr (Or.inl hx)

theorem Z_subset (hu : IsOpen U) (hs : Y w ⊆ U) : Z w ⊆ U :=
  union_subset (union_subset hs (incomingEdges_subset hu (hs (p_mem_Y w))))
    (extraEdges_subset (w := 0 :: w) hu (hs (child_subset w 0 (by simp))))

theorem Bq_subset (hu : IsOpen U) (h : q w ∈ U) : Bq w ⊆ U :=
  insert_subset h (union_subset (Z_subset hu (sdiff_subset.trans ((rules hu).focal w h)))
    (extraEdges_subset hu h))

theorem Bp_subset (hu : IsOpen U) (h : p w ∈ U) : ∃ N, Bp w N ⊆ U := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp ((rules hu).tail w h)
  exact ⟨N, insert_subset h (union_subset (incomingEdges_subset hu h)
    (iUnion₂_subset fun j hj ↦ Z_subset hu (hn j hj)))⟩

theorem Bp_anti (w : List ℕ) : Antitone (Bp w) := by
  intro i j hij
  refine insert_subset_insert (union_subset_union_right _ ?_)
  exact iUnion₂_subset fun k hk ↦ subset_iUnion₂ (s := fun j _ ↦ Z (j :: w)) k (hij.trans hk)

theorem Br_subset (hu : IsOpen U) (h : r w b ∈ U) : ∃ N, Br w b N ⊆ U := by
  obtain ⟨M, hm⟩ := Bp_subset hu ((rules hu).lower w b h)
  obtain ⟨N, hn⟩ := eventually_atTop.mp ((rules hu).extra w b h)
  refine ⟨max M N, insert_subset h (union_subset ((Bp_anti w (le_max_left _ _)).trans hm)
    (iUnion₂_subset fun j hj ↦ ?_))⟩
  split
  · exact Bq_subset hu (hn j ((le_max_right _ _).trans hj) ‹_›)
  exact empty_subset _

private theorem in_Y {x : Space} (h : x ∈ Z w) (hn : ∀ v j, x ≠ e v j) : x ∈ Y w := by
  rcases h with (h | h) | h
  · exact h
  · cases w with
    | nil => cases h
    | cons j w => exact (hn w j h).elim
  rcases w with _ | ⟨_ | j,w⟩
  · cases h
  · cases h
  exact (hn w j h).elim

theorem open_Z (w : List ℕ) : IsOpen (Z w) := by
  have down {v : List ℕ} (h : w <:+ v) (j : ℕ) : cone (j :: v) ⊆ Z w := by
    intro x hx
    have he := child_subset v j hx
    refine Y_subset_Z w ⟨h.trans (mem_cone.mp he.1), ?_⟩
    rintro rfl
    have hl : (j :: v).length ≤ w.length := (mem_cone.mp hx).length_le
    have := h.length_le
    simp at hl
    omega
  constructor
  · intro v hv x hx
    have he := in_Y hv (by simp)
    have hw : w <:+ v := he.1
    refine Y_subset_Z w ⟨hw.trans (mem_cone.mp hx), ?_⟩
    rintro rfl
    exact he.2 (congrArg q ((mem_cone.mp hx).eq_of_length_le hw.length_le))
  · intro v b hv
    exact Y_subset_Z w ⟨(in_Y hv (by simp)).1, by simp⟩
  · intro v hv
    exact Eventually.of_forall fun j ↦ sdiff_subset.trans (down (in_Y hv (by simp)).1 j)
  · intro v b hv
    exact Eventually.of_forall fun j _ ↦ down (in_Y hv (by simp)).1 j (by simp)
  · intro v j hv
    rcases List.suffix_cons_iff.mp (show w <:+ j :: v from (in_Y hv (by simp)).1) with rfl | h
    · exact Or.inl (Or.inr rfl)
    exact Y_subset_Z w ⟨h, by simp⟩
  intro v j hv
  have he := in_Y hv (by simp)
  rcases List.suffix_cons_iff.mp (show w <:+ 0 :: (j+1) :: v from he.1) with rfl | h
  · exact (he.2 rfl).elim
  rcases List.suffix_cons_iff.mp h with rfl | h
  · exact Or.inr rfl
  exact Y_subset_Z w ⟨h, by simp⟩


private theorem open_insert {x : Space} {V : Set Space} (ho : IsOpen V)
    (hf : ∀ w, q w = x → cone w ⊆ insert x V)
    (hl : ∀ w b, r w b = x → p w ∈ V)
    (ht : ∀ w, p w = x → ∀ᶠ j in atTop, Y (j :: w) ⊆ V)
    (he : ∀ w b, r w b = x → ∀ᶠ j in atTop, parity j = b → q (j :: w) ∈ V)
    (hou : ∀ w j, p (j :: w) = x → e w j ∈ V)
    (hin : ∀ w j, q (0 :: (j+1) :: w) = x → e w j ∈ V) : IsOpen (insert x V) := by
  have h := rules ho
  have hs := subset_insert x V
  constructor
  · exact fun v a ↦ a.elim (hf v) (fun e ↦ (h.focal v e).trans hs)
  · exact fun v b a ↦ hs (a.elim (hl v b) (h.lower v b))
  · exact fun v a ↦ (a.elim (ht v) (h.tail v)).mono fun _ h' ↦ h'.trans hs
  · exact fun v b a ↦ (a.elim (he v b) (h.extra v b)).mono fun _ h' e ↦ hs (h' e)
  · exact fun v j a ↦ hs (a.elim (hou v j) (h.outgoing v j))
  exact fun v j a ↦ hs (a.elim (hin v j) (h.incoming v j))

private theorem open_extra (w : List ℕ) : IsOpen (extraEdges w) := by
  rcases w with _ | ⟨_ | k, _ | ⟨_ | j,w⟩⟩
  all_goals first | exact isOpen_empty | exact open_edge _ _

theorem open_Bq (w : List ℕ) : IsOpen (Bq w) := by
  refine open_insert ((open_Z w).union (open_extra w)) ?_ (by simp) (by simp) (by simp)
    (by simp) ?_
  · rintro v he x hx
    obtain rfl := q.inj he
    by_cases e : x = q v
    · exact Or.inl e
    exact Or.inr (Or.inl (Y_subset_Z _ ⟨hx, e⟩))
  rintro v j he
  obtain rfl := q.inj he
  exact Or.inr rfl

theorem open_Bp (w : List ℕ) (N : ℕ) : IsOpen (Bp w N) := by
  have ho : IsOpen (incomingEdges w) := by
    cases w
    · exact isOpen_empty
    exact open_edge _ _
  refine open_insert (ho.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ open_Z (j :: w)))
    (by simp) (by simp) ?_ (by simp) ?_ (by simp)
  · intro v he
    obtain rfl := p.inj he
    exact (eventually_ge_atTop N).mono fun j hj x hx ↦
      Or.inr (mem_iUnion₂.mpr ⟨j,hj,Y_subset_Z _ hx⟩)
  intro v j he
  obtain rfl := p.inj he
  exact Or.inl rfl

theorem open_Br (w : List ℕ) (b : Bool) (N : ℕ) : IsOpen (Br w b N) := by
  have ho (j : ℕ) : IsOpen (if parity j = b then Bq (j :: w) else ∅) := by
    split
    · exact open_Bq _
    exact isOpen_empty
  refine open_insert ((open_Bp w N).union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j))
    (by simp) ?_ (by simp) ?_ (by simp) (by simp)
  · intro v c he
    obtain ⟨rfl,rfl⟩ := r.inj he
    exact Or.inl (mem_insert _ _)
  intro v c he
  obtain ⟨rfl,rfl⟩ := r.inj he
  refine (eventually_ge_atTop N).mono fun j hj he ↦ Or.inr (mem_iUnion₂.mpr ⟨j,hj,?_⟩)
  rw [ite_eq_left he]
  exact mem_insert _ _

end TopologyByExample.ParityTree
