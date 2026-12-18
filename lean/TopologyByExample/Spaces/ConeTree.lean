/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Paracompactness
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# A tree of cofinite blocks with full cones

Every neighbourhood includes the full cones above all but finitely
of the children in each block containing the point. A second block
allows a regular open neighbourhood of a child to omit its parent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConeTree

/-- A word records a path from the root in reverse order. -/
def Space := List (Bool × ℕ)

instance : Countable Space := by unfold Space; infer_instance

/-- A child in a specified block. -/
def child (x : Space) (b : Bool) (n : ℕ) : Space := (b, n) :: x

/-- The parent together with one of its two groups of children. -/
def block (x : Space) (b : Bool) := insert x (range (child x b))

@[simp] theorem child_inj {x y : Space} {b c : Bool} {n m : ℕ} :
    child x b n = child y c m ↔ x = y ∧ b = c ∧ n = m := by
  constructor
  · intro h
    obtain ⟨he, ht⟩ := List.cons.inj h
    exact ⟨ht, Prod.mk.inj he⟩
  rintro ⟨rfl, rfl, rfl⟩
  rfl

@[simp] theorem self_mem_block (x : Space) (b : Bool) : x ∈ block x b := Or.inl rfl

@[simp] theorem child_mem_block (x : Space) (b : Bool) (n : ℕ) :
    child x b n ∈ block x b := Or.inr (mem_range_self _)

/-- All descendants of a word, including the word itself. -/
def cone (x : Space) : Set Space := {z | ∃ p : List (Bool × ℕ), z = List.append p x}

private theorem self_cone (x : Space) : x ∈ cone x := ⟨[], rfl⟩

private theorem child_cone {x z : Space} (b : Bool) (i : ℕ) (h : z ∈ cone x) :
    child z b i ∈ cone x := by
  obtain ⟨p, rfl⟩ := h
  exact ⟨(b, i) :: p, rfl⟩

private theorem cone_ind {x : Space} {P : Space → Prop} (hx : P x)
    (hd : ∀ y b i, P y → P (child y b i)) : ∀ z ∈ cone x, P z := by
  rintro _ ⟨p, rfl⟩
  induction p with
  | nil => exact hx
  | cons a p ih => exact hd _ a.1 a.2 ih

private theorem cone_child_subset (x : Space) (b : Bool) (i : ℕ) :
    cone (child x b i) ⊆ cone x :=
  cone_ind (child_cone b i (self_cone x)) (fun _ c j h ↦ child_cone c j h)

private theorem eventually_avoid (x : Space) (b : Bool) (z : Space) :
    ∀ᶠ i in atTop, z ∉ cone (child x b i) := by
  let M := ((z : List (Bool × ℕ)).map Prod.snd).sum
  refine (eventually_gt_atTop M).mono fun i hi he ↦ ?_
  have h := cone_ind (P := fun w ↦ i ≤ ((w : List (Bool × ℕ)).map Prod.snd).sum)
    (x := child x b i) (by exact Nat.le_add_right i _) (fun y c j h ↦ by
      exact h.trans (Nat.le_add_left _ j)) z he
  exact hi.not_ge h

instance : TopologicalSpace Space where
  IsOpen U := ∀ x b, (block x b ∩ U).Nonempty → ∀ᶠ n in atTop, cone (child x b n) ⊆ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ subset_univ _
  isOpen_inter _ _ hu hv := by
    rintro x b ⟨y, hy, hyu, hyv⟩
    filter_upwards [hu x b ⟨y, hy, hyu⟩, hv x b ⟨y, hy, hyv⟩] with n hn hm
    exact subset_inter hn hm
  isOpen_sUnion _ h := by
    rintro x b ⟨y, hy, U, hu, hyu⟩
    exact (h U hu x b ⟨y, hy, hyu⟩).mono fun _ hn ↦ hn.trans (subset_sUnion_of_mem hu)

instance : T1Space Space where
  t1 y := isOpen_compl_iff.mp fun x b _ ↦
    (eventually_avoid x b y).mono fun _ h ↦ subset_compl_singleton_iff.mpr h

instance : Nontrivial Space := ⟨[], child [] true 0, by intro h; cases h⟩

private theorem many {U : Set Space} (ho : IsOpen U) (x : Space) (b : Bool)
    (h : (block x b ∩ U).Nonempty) : ∀ᶠ n in atTop, child x b n ∈ U :=
  (ho x b h).mono fun _ hn ↦ hn (self_cone _)

/-- The point together with all cones beyond a common cutoff in its incident blocks. -/
def basic (x : Space) (N : ℕ) : Set Space :=
  insert x {z | ∃ y b i, x ∈ block y b ∧ N ≤ i ∧ z ∈ cone (child y b i)}

private theorem cone_child_cases {x y : Space} {b : Bool} {i : ℕ}
    (h : child y b i ∈ cone x) : child y b i = x ∨ y ∈ cone x := by
  obtain ⟨p, hp⟩ := h
  cases p with
  | nil => exact Or.inl hp
  | cons a p => exact Or.inr ⟨p, (List.cons.inj hp).2⟩

private theorem open_basic (x : Space) (N : ℕ) : IsOpen (basic x N) := by
  rintro y b ⟨z, hz, hx⟩
  filter_upwards [eventually_ge_atTop N] with n hn
  have start (h : x ∈ block y b) : cone (child y b n) ⊆ basic x N :=
    fun _ hw ↦ Or.inr ⟨_, _, _, h, hn, hw⟩
  rcases hx with rfl | ⟨u, c, i, h, hi, hs⟩
  · exact start hz
  have sub (hys : y ∈ cone (child u c i)) : cone (child y b n) ⊆ basic x N := by
    intro w hw
    exact Or.inr ⟨_, _, _, h, hi, cone_ind hys (fun _ d j hm ↦ child_cone d j hm) _
      (cone_child_subset y b n hw)⟩
  rcases hz with rfl | ⟨j, rfl⟩
  · exact sub hs
  rcases cone_child_cases hs with he | he
  · obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp he
    exact start h
  exact sub he

private theorem basic_sub {U : Set Space} (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ N, basic x N ⊆ U := by
  have up : ∀ᶠ i in atTop, ∀ y b, x ∈ block y b → cone (child y b i) ⊆ U := by
    have h (y : Space) :
        ∀ᶠ i in atTop, ∀ b, x ∈ block y b → cone (child y b i) ⊆ U := by
      refine eventually_all.mpr fun b ↦ ?_
      by_cases hb : x ∈ block y b
      · exact (ho y b ⟨x, hb, hx⟩).mono fun _ h _ ↦ h
      exact Eventually.of_forall fun _ h ↦ (hb h).elim
    filter_upwards [h x, h (List.tail x)] with i hi ht
    rintro y b (he | ⟨j, hj⟩)
    · subst y; exact hi b (self_mem_block _ _)
    have he : List.tail x = y := by rw [← hj]; rfl
    rw [he] at ht
    exact ht b (Or.inr ⟨j, hj⟩)
  obtain ⟨N, hn⟩ := eventually_atTop.1 up
  refine ⟨N, ?_⟩
  rintro _ (rfl | ⟨y, b, i, h, hi, hs⟩)
  · exact hx
  exact hn i hi y b h hs

instance : FirstCountableTopology Space := by
  constructor
  intro x
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
    constructor
    intro U
    constructor
    · intro h
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
      obtain ⟨N, hn⟩ := basic_sub ho hx
      exact ⟨N, trivial, hn.trans hv⟩
    rintro ⟨N, _, hn⟩
    exact mem_of_superset ((open_basic x N).mem_nhds (Or.inl rfl)) hn
  exact hb.isCountablyGenerated
private inductive Reach (x : Space) (U : Set Space) : Space → Prop
  | start : Reach x U x
  | sibling (y : Space) (b : Bool) (i j : ℕ) (he : x = child y b i) (hj : child y b j ∈ U) :
      Reach x U (child y b j)
  | down {y : Space} (b : Bool) (i : ℕ) (hy : Reach x U y) (hi : child y b i ∈ U) :
      Reach x U (child y b i)

private def piece (x : Space) (U : Set Space) : Set Space := {z | Reach x U z}

variable {x y : Space} {U : Set Space} {b : Bool} {n : ℕ}

private theorem piece_subset (hx : x ∈ U) : piece x U ⊆ U := by
  intro z hz
  cases hz with
  | start => exact hx
  | sibling _ _ _ _ _ h => exact h
  | down _ _ _ h => exact h

private theorem parent_or {z : Space} (h : z ∈ piece x U) :
    ∀ y b n, z = child y b n → y ∈ piece x U ∨ ∃ i, x = child y b i := by
  cases h with
  | start => exact fun _ _ n he ↦ Or.inr ⟨n, he⟩
  | sibling _ _ i _ he _ =>
    intro y b n h
    obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp h
    exact Or.inr ⟨i, he⟩
  | down _ _ hy _ =>
    intro y b n h
    obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp h
    exact Or.inl hy

private theorem open_piece (ho : IsOpen U) (hx : x ∈ U) : IsOpen (piece x U) := by
  rintro y b ⟨z, hz, h⟩
  have he := ho y b ⟨z, hz, piece_subset hx h⟩
  have hh : y ∈ piece x U ∨ ∃ i, x = child y b i := by
    rcases hz with rfl | ⟨i, hi⟩
    · exact Or.inl h
    exact parent_or h y b i hi.symm
  refine he.mono fun n hn z hz ↦ ?_
  have hstart : child y b n ∈ piece x U := by
    rcases hh with hy | ⟨i, hi⟩
    · exact Reach.down b n hy (hn (self_cone _))
    exact Reach.sibling y b i n hi (hn (self_cone _))
  refine (cone_ind (P := fun w ↦ w ∈ cone (child y b n) ∧ w ∈ piece x U)
    ⟨self_cone _, hstart⟩ ?_ z hz).2
  exact fun _ c j h ↦ ⟨child_cone c j h.1, Reach.down c j h.2 (hn (child_cone c j h.1))⟩

private def parent (x : Space) : Space := List.tail x

private def touched (x : Space) (U : Set Space) (y : Space) (b : Bool) : Prop :=
  y ∈ piece x U ∨ ∃ i, x = child y b i

private def envelope (x : Space) (U : Set Space) : Set Space :=
  insert (parent x) (piece x U ∪ {z | ∃ y b n, z = child y b n ∧ touched x U y b})

private theorem block_subset (h : touched x U y b) : block y b ⊆ envelope x U := by
  rintro z (rfl | ⟨n, rfl⟩)
  · rcases h with hy | ⟨i, rfl⟩
    · exact Or.inr (Or.inl hy)
    exact Or.inl rfl
  exact Or.inr (Or.inr ⟨_, _, _, rfl, h⟩)

private theorem touched_of_child (hne : child y b n ≠ parent x)
    (h : child y b n ∈ envelope x U) : touched x U y b := by
  rcases h.resolve_left hne with hp | ⟨z, c, i, he, ht⟩
  · exact parent_or hp y b n rfl
  obtain ⟨rfl, rfl, rfl⟩ := child_inj.mp he
  exact ht

private theorem closure_piece (x : Space) (U : Set Space) :
    closure (piece x U) ⊆ envelope x U := by
  refine closure_minimal (fun _ h ↦ Or.inr (Or.inl h)) (isOpen_compl_iff.mp ?_)
  rintro y b ⟨z, hz, h⟩
  refine (eventually_avoid y b (parent x)).mono fun n hn w hw ↦ ?_
  have hs : child y b n ∉ envelope x U := fun hc ↦
    h (block_subset (touched_of_child (fun he ↦ hn (he ▸ self_cone _)) hc) hz)
  refine (cone_ind (P := fun a ↦ a ∈ cone (child y b n) ∧ a ∉ envelope x U)
    ⟨self_cone _, hs⟩ ?_ w hw).2
  intro v c i hv
  have hi := child_cone c i hv.1
  exact ⟨hi, fun hc ↦ hv.2 (block_subset
    (touched_of_child (fun he ↦ hn (he ▸ hi)) hc) (self_mem_block v c))⟩

private theorem regular_piece (ho : IsOpen U) (hx : x ∈ U) : IsRegularOpen (piece x U) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_piece ho hx))
  intro y hy
  have ht (b : Bool) : touched x U y b := by
    have hi : IsOpen (interior (closure (piece x U))) := isOpen_interior
    obtain ⟨n, hn, he⟩ := ((many hi y b ⟨y, self_mem_block y b, hy⟩).and
      (eventually_avoid y b (parent x))).exists
    exact touched_of_child (fun h ↦ he (h ▸ self_cone _))
      (closure_piece x U (interior_subset hn))
  rcases ht false with h | ⟨i, hi⟩
  · exact h
  rcases ht true with h | ⟨j, hj⟩
  · exact h
  cases (child_inj.mp (hi.symm.trans hj)).2.1

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  exact fun x U hx ho ↦ ⟨_, regular_piece ho hx, Reach.start, piece_subset hx⟩

private theorem piece_side {A B : Set Space} (ho : IsOpen (piece x U))
    (ha : IsOpen A) (hb : IsOpen B) (hc : piece x U ⊆ A ∪ B)
    (hd : ¬ (piece x U ∩ (A ∩ B)).Nonempty) (hx : x ∈ A) : piece x U ⊆ A := by
  have step (y : Space) (b : Bool) {u v : Space} (hu : u ∈ block y b) (hv : v ∈ block y b)
      (hua : u ∈ A) (hvp : v ∈ piece x U) : v ∈ A := by
    refine (hc hvp).resolve_right fun hvb ↦ ?_
    obtain ⟨i, hi⟩ := ((many ho y b ⟨v, hv, hvp⟩).and
      ((many ha y b ⟨u, hu, hua⟩).and (many hb y b ⟨v, hv, hvb⟩))).exists
    exact hd ⟨child y b i, hi⟩
  intro z hz
  change Reach x U z at hz
  induction hz with
  | start => exact hx
  | sibling y b i j he hj =>
    exact step y b (he ▸ child_mem_block y b i : x ∈ block y b) (child_mem_block y b j)
      hx (Reach.sibling y b i j he hj)
  | down b i hy hi ih =>
    exact step _ b (self_mem_block _ b) (child_mem_block _ b i) ih (Reach.down b i hy hi)

private theorem piece_preconnected (ho : IsOpen U) (hx : x ∈ U) :
    IsPreconnected (piece x U) := by
  rintro A B ha hb hc ⟨u, hu, hua⟩ ⟨v, hv, hvb⟩
  by_contra hd
  rcases hc (show x ∈ piece x U from Reach.start) with hxA | hxB
  · exact hd ⟨v, hv, piece_side (open_piece ho hx) ha hb hc hd hxA hv, hvb⟩
  have hsub := piece_side (open_piece ho hx) hb ha (by rwa [union_comm])
    (by rwa [inter_comm B A]) hxB
  exact hd ⟨u, hu, hua, hsub hu⟩

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨_, (open_piece ho hx).mem_nhds Reach.start, piece_preconnected ho hx,
    (piece_subset hx).trans hv⟩

instance : PreconnectedSpace Space := by
  have he : piece ([] : List (Bool × ℕ)) univ = univ := by
    apply eq_univ_of_forall
    intro z
    change List (Bool × ℕ) at z
    induction z with
    | nil => exact Reach.start
    | cons a z ih => exact Reach.down a.1 a.2 ih trivial
  exact ⟨he ▸ piece_preconnected isOpen_univ (mem_univ ([] : Space))⟩


private def active (N : Space → ℕ) : List (Bool × ℕ) → Prop
  | [] => True
  | (_, i) :: x => active N x ∧ i < N x

private def relevant (N : Space → ℕ) (x : Space) : Set Space :=
  {y | active N y ∧ x ∈ cone (parent y)}

private theorem finite_fibre (N : Space → ℕ) (x : Space) :
    {y : Space | active N y ∧ parent y = x}.Finite := by
  refine (((finite_univ (α := Bool)).prod (finite_Iio (N x))).image
    (fun p ↦ child x p.1 p.2) |>.insert ([] : Space)).subset ?_
  intro y h
  change List (Bool × ℕ) at y
  cases y with
  | nil => exact Or.inl rfl
  | cons a z =>
    have e : z = x := h.2
    subst x
    exact Or.inr ⟨a, ⟨trivial, h.1.2⟩, rfl⟩

private theorem finite_relevant (N : Space → ℕ) (x : Space) : (relevant N x).Finite := by
  change List (Bool × ℕ) at x
  induction x with
  | nil =>
    apply (finite_fibre N []).subset
    rintro y ⟨h, p, he⟩
    cases p with
    | nil => exact ⟨h, he.symm⟩
    | cons => cases he
  | cons a x ih =>
    refine ((finite_fibre N (a :: x)).union ih).subset ?_
    rintro y ⟨h, hy⟩
    rcases cone_child_cases (y := x) (b := a.1) (i := a.2) hy with he | hx
    · exact Or.inl ⟨h, he.symm⟩
    exact Or.inr ⟨h, hx⟩

private theorem relevant_child (N : Space → ℕ) {x : Space} {b : Bool} {i : ℕ}
    (h : ¬active N (child x b i)) :
    relevant N (child x b i) ⊆ relevant N x := by
  rintro y ⟨hy, he⟩
  rcases cone_child_cases he with he | he
  · have hp : active N (parent y) := by
      change List (Bool × ℕ) at y
      cases y with
      | nil => trivial
      | cons => exact hy.1
    exact (h (he.symm ▸ hp)).elim
  exact ⟨hy, he⟩

private theorem relevant_nhds (N : Space → ℕ) (x : Space) :
    {z | relevant N z ⊆ relevant N x} ∈ 𝓝 x := by
  let m := max (N x) (N (parent x))
  refine mem_of_superset ((open_basic x m).mem_nhds (Or.inl rfl)) ?_
  rintro z (rfl | ⟨y, b, i, hy, hi, hz⟩)
  · exact Subset.rfl
  have hxy : relevant N y ⊆ relevant N x ∧ N y ≤ m := by
    rcases hy with rfl | ⟨j, rfl⟩
    · exact ⟨Subset.rfl, le_max_left _ _⟩
    exact ⟨fun _ h ↦ ⟨h.1, child_cone b j h.2⟩, le_max_right _ _⟩
  have hn : ¬active N (child y b i) := fun h ↦ (hxy.2.trans hi).not_gt h.2
  refine (cone_ind (P := fun w ↦ ¬active N w ∧ relevant N w ⊆ relevant N x)
    ⟨hn, (relevant_child N hn).trans hxy.1⟩ ?_ z hz).2
  intro v c j hv
  have h : ¬active N (child v c j) := fun h ↦ hv.1 h.1
  exact ⟨h, (relevant_child N h).trans hv.2⟩

private theorem basic_parent (x : Space) (N : ℕ) : basic x N ⊆ cone (parent x) := by
  have h : x ∈ cone (parent x) := by
    change List (Bool × ℕ) at x
    cases x with
    | nil => exact self_cone _
    | cons a x => exact child_cone a.1 a.2 (self_cone x)
  rintro z (rfl | ⟨y, b, i, hy, _, hz⟩)
  · exact h
  have hy' : y ∈ cone (parent x) := by
    rcases hy with rfl | ⟨j, rfl⟩
    · exact h
    exact self_cone _
  exact cone_ind hy' (fun _ c j hv ↦ child_cone c j hv) _ (cone_child_subset y b i hz)

instance : ParacompactSpace Space := by
  classical
  constructor
  intro ι U ho hc
  have cov (x : Space) : ∃ i, x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose a ha using cov
  choose N hn using fun x ↦ basic_sub (ho (a x)) (ha x)
  let W := fun x : Space ↦ if active N x then basic x (N x) else ∅
  refine ⟨_, W, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · intro x
    unfold W
    split
    · exact open_basic _ _
    exact isOpen_empty
  · have aux (y : Space) : active N y ∨ cone y ⊆ ⋃ z, W z := by
      change List (Bool × ℕ) at y
      induction y with
      | nil => exact Or.inl trivial
      | cons p y ih =>
        rcases ih with hy | hy
        · by_cases h : p.2 < N y
          · exact Or.inl ⟨hy, h⟩
          refine Or.inr fun w hw ↦ mem_iUnion.mpr ⟨y, ?_⟩
          rw [show W y = basic y (N y) from ite_eq_left hy]
          exact Or.inr ⟨y, p.1, p.2, self_mem_block _ _, le_of_not_gt h, hw⟩
        exact Or.inr ((cone_child_subset y p.1 p.2).trans hy)
    rcases aux x with h | h
    · refine mem_iUnion.mpr ⟨x, ?_⟩
      rw [show W x = basic x (N x) from ite_eq_left h]
      exact Or.inl rfl
    exact h (self_cone _)
  · intro x
    refine ⟨_, relevant_nhds N x, (finite_relevant N x).subset ?_⟩
    rintro y ⟨z, hz, hs⟩
    change z ∈ W y at hz
    unfold W at hz
    split at hz
    · exact hs ⟨by assumption, basic_parent _ _ hz⟩
    exact hz.elim
  intro x
  refine ⟨a x, ?_⟩
  unfold W
  split
  · exact hn x
  exact empty_subset _

private def stem (n : ℕ) := child [] false n

private def twig (n : ℕ) := child (stem n) false 0

private theorem tendsto_twig {x : Space} (hx : x ∈ block [] false) :
    Tendsto twig atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  exact (ho [] false ⟨x, hx, hu⟩).mono fun i hi ↦ hi (child_cone false 0 (self_cone _))

private theorem twig_isolated (m n : ℕ) (h : twig n ∈ basic (twig m) 1) : n = m := by
  rcases h with he | ⟨y, b, i, hy, hi, hz⟩
  · exact (child_inj.mp (child_inj.mp he).1).2.2
  rcases cone_child_cases hz with he | he
  · have := (child_inj.mp he).2.2
    omega
  rcases cone_child_cases he with he | he
  · have hy' := (child_inj.mp he).1
    subst y
    rcases hy with h | ⟨j, h⟩ <;> cases h
  obtain ⟨p, hp⟩ := he
  cases p <;> cases hp

/-- The grandchildren give a noncompact intersection of compact saturated sets. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro hc
  have hk := hc.isCompact_inter _ _
    (tendsto_twig (self_mem_block [] false)).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (tendsto_twig (child_mem_block [] false 0)).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  obtain ⟨z, hz, hcl⟩ := hk.exists_mapClusterPt (u := twig) (f := atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun n ↦
      ⟨Or.inr (mem_range_self _), Or.inr (mem_range_self _)⟩)))
  have hz' : z ∈ range twig := by
    rcases hz with ⟨rfl | h, h'⟩
    · exact h'.resolve_left (by intro he; cases he)
    exact h
  obtain ⟨m, rfl⟩ := hz'
  have hf := mapClusterPt_iff_frequently.mp hcl _
    ((open_basic _ 1).mem_nhds (Or.inl rfl))
  obtain ⟨n, hn, hmn⟩ := (hf.and_eventually (eventually_gt_atTop m)).exists
  exact hmn.ne (twig_isolated m n hn).symm

private def branch (x : Space) : ℕ → Space
  | 0 => x
  | n + 1 => child (branch x n) false 0

private def weight (x : Space) := ((x : List (Bool × ℕ)).map Prod.snd).sum

private theorem branch_weight (x : Space) (n : ℕ) : weight (branch x n) = weight x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change 0 + weight (branch x n) = weight x
    rwa [zero_add]

private theorem branch_length (x : Space) (n : ℕ) :
    List.length (branch x n) = List.length x + n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg Nat.succ ih

/-- Every nonempty open set contains an infinite branch with no cluster point. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds (X := Space) []
  obtain ⟨U, hu, ho, hr⟩ := mem_nhds_iff.mp hm
  obtain ⟨i, hi⟩ := (ho [] false ⟨_, self_mem_block _ _, hr⟩).exists
  let x := stem i
  have hb (n : ℕ) : branch x n ∈ cone x := by
    induction n with
    | zero => exact self_cone _
    | succ n ih => exact child_cone _ _ ih
  obtain ⟨z, _, hcl⟩ := hk.exists_mapClusterPt (u := branch x) (f := atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun n ↦ hu (hi (hb n)))))
  have hf := mapClusterPt_iff_frequently.mp hcl _
    ((open_basic z (weight x + 1)).mem_nhds (Or.inl rfl))
  obtain ⟨n, hn, hzn⟩ := (hf.and_eventually (eventually_gt_atTop (List.length z))).exists
  rcases hn with he | ⟨y, b, j, _, hj, hs⟩
  · rw [← he, branch_length] at hzn
    omega
  have hle : j ≤ weight (branch x n) :=
    cone_ind (x := child y b j) (P := fun w ↦ j ≤ weight w) (Nat.le_add_right j _)
      (fun _ _ k h ↦ h.trans (Nat.le_add_left _ k)) _ hs
  rw [branch_weight] at hle
  omega

end TopologyByExample.ConeTree
