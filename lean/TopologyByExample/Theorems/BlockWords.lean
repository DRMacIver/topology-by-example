/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Finite words in a space with two functionally inseparable points

Attach the two ends of a block to the root and to each word. The
remaining points of this block are the children of that word. A
separate isolated sequence converging to the root cannot have a
cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BlockWords

variable {B : Type} [TopologicalSpace B]

/-- The data needed from a two-ended space. -/
structure Block (B : Type) [TopologicalSpace B] where
  /-- The two ends. -/
  pole : Bool → B
  /-- Their chosen open neighbourhoods. -/
  tail : Bool → ℕ → Set B
  /-- Tails are open. -/
  op : ∀ e n, IsOpen (tail e n)
  /-- Each tail contains its end. -/
  mem : ∀ e n, pole e ∈ tail e n
  /-- Successive tails have closures inside their predecessors. -/
  shrink : ∀ e n, closure (tail e (n + 1)) ⊆ tail e n
  /-- The two directions are disjoint. -/
  dis : Disjoint (tail true 0) (tail false 0)
  /-- The tails form neighbourhood bases at the ends. -/
  basis : ∀ e U, IsOpen U → pole e ∈ U → ∃ n, tail e n ⊆ U
  /-- Letters have clopen neighbourhoods avoiding both ends. -/
  patch : ∀ a, (∀ e, a ≠ pole e) → ∀ U, IsOpen U → a ∈ U →
    ∃ V, IsClopen V ∧ a ∈ V ∧ V ⊆ U ∧ ∀ e, pole e ∉ V
  /-- The ends cannot be separated by a continuous real function. -/
  agree : ∀ f : C(B, ℝ), f (pole true) = f (pole false)

namespace Block

variable (s : Block B)

/-- The letters are the points other than the two ends. -/
abbrev Letter := {a : B // ∀ e, a ≠ s.pole e}

/-- Finite words and an auxiliary sequence. -/
inductive Space
  /-- An isolated point. -/
  | dot (n : ℕ)
  /-- A word, including the empty word. -/
  | word (w : List s.Letter)

open Space

instance : Nontrivial s.Space := ⟨dot 0, word [], by simp⟩

/-- The letters placing a child of w in S. -/
def fiber (S : Set s.Space) (w : List s.Letter) := {a | word (a :: w) ∈ S}

/-- A basic set with a uniform threshold for propagation to children. -/
structure Basic (n : ℕ) (S : Set s.Space) : Prop where
  /-- Open on each family of siblings. -/
  op : ∀ w, IsOpen (s.fiber S w)
  /-- Propagation to positive children. -/
  pos : ∀ w, word w ∈ S → ∀ a : s.Letter, a.val ∈ s.tail true n → word (a :: w) ∈ S
  /-- A neighbourhood of the root includes negative children everywhere. -/
  neg : word [] ∈ S → ∀ w, ∀ a : s.Letter, a.val ∈ s.tail false n → word (a :: w) ∈ S
  /-- At the root include almost all isolated points. -/
  dots : word [] ∈ S → ∀ i ≥ n, dot i ∈ S

private theorem mono (e) : Antitone (s.tail e) :=
  antitone_nat_of_succ_le fun n ↦ subset_closure.trans (s.shrink e n)

private theorem disjoint (n m) : Disjoint (s.tail true n) (s.tail false m) :=
  s.dis.mono (s.mono true (Nat.zero_le n)) (s.mono false (Nat.zero_le m))

private theorem Basic.raise {s : Block B} {S : Set s.Space} {n m : ℕ}
    (h : s.Basic n S) (he : n ≤ m) : s.Basic m S :=
  ⟨h.op, fun w hw a ha ↦ h.pos w hw a (s.mono true he ha),
    fun hr w a ha ↦ h.neg hr w a (s.mono false he ha),
    fun hr i hi ↦ h.dots hr i (he.trans hi)⟩

instance : TopologicalSpace s.Space where
  IsOpen S := ∀ x ∈ S, ∃ n V, s.Basic n V ∧ x ∈ V ∧ V ⊆ S
  isOpen_univ x _ := ⟨0, univ, ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ trivial,
    fun _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩, trivial, Subset.rfl⟩
  isOpen_inter S T hs ht x hx := by
    obtain ⟨n, V, hv, hxv, hvs⟩ := hs x hx.1
    obtain ⟨m, W, hw, hxw, hwt⟩ := ht x hx.2
    have h := hv.raise (le_max_left n m)
    have g := hw.raise (le_max_right n m)
    refine ⟨max n m, V ∩ W, ⟨fun w ↦ (h.op w).inter (g.op w), ?_, ?_, ?_⟩, ⟨hxv, hxw⟩,
      inter_subset_inter hvs hwt⟩
    · exact fun w hh a ha ↦ ⟨h.pos w hh.1 a ha, g.pos w hh.2 a ha⟩
    · exact fun hr w a ha ↦ ⟨h.neg hr.1 w a ha, g.neg hr.2 w a ha⟩
    exact fun hr i hi ↦ ⟨h.dots hr.1 i hi, g.dots hr.2 i hi⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, W, hw, hxw, hsub⟩ := hs V hv x hx
    exact ⟨n, W, hw, hxw, hsub.trans (subset_sUnion_of_mem hv)⟩

private theorem Basic.isOpen {s : Block B} {S : Set s.Space} {n}
    (h : s.Basic n S) : IsOpen S := fun _ hx ↦ ⟨n, S, h, hx, Subset.rfl⟩

private theorem dot_open (n : ℕ) : IsOpen ({dot n} : Set s.Space) := by
  apply Basic.isOpen (n := 0)
  refine ⟨fun w ↦ ?_, by simp, by simp, by simp⟩
  simp [fiber]

private theorem avoid {V : Set B} (hv : IsClosed V) (he : ∀ e, s.pole e ∉ V) :
    ∃ n, ∀ e, Disjoint (s.tail e n) V := by
  choose k hk using fun e ↦ s.basis e Vᶜ hv.isOpen_compl (he e)
  refine ⟨max (k true) (k false), fun e ↦ disjoint_left.mpr fun x h hx ↦ ?_⟩
  exact hk e (s.mono e (by cases e <;> simp) h) hx

private def rooted (P N : Set B) : List s.Letter → Prop
  | [] => True
  | a :: w => a.val ∈ N ∨ (a.val ∈ P ∧ rooted P N w)

private def root (P N : Set B) (n : ℕ) : Set s.Space :=
  {z | match z with
  | dot i => n ≤ i
  | word w => s.rooted P N w}

private def over (P G : Set B) (w : List s.Letter) : List s.Letter → Prop
  | [] => False
  | a :: v => (v = w ∧ a.val ∈ G) ∨ (a.val ∈ P ∧ over P G w v)

private def cone (P G : Set B) (w : List s.Letter) : Set s.Space :=
  {z | match z with
  | dot _ => False
  | word v => s.over P G w v}

private theorem cone_mono {P G P' G' : Set B} (hp : P ⊆ P') (hg : G ⊆ G')
    (w : List s.Letter) : s.cone P G w ⊆ s.cone P' G' w := by
  rintro (_ | v) h
  · exact h
  change s.over P G w v at h
  change s.over P' G' w v
  induction v with
  | nil => exact h
  | cons a v ih =>
    exact h.imp (And.imp_right fun ha ↦ hg ha) (And.imp (fun ha ↦ hp ha) ih)

private theorem root_mono {P N P' N' : Set B} {i j : ℕ} (hp : P ⊆ P')
    (hn : N ⊆ N') (hij : i ≤ j) : s.root P N j ⊆ s.root P' N' i := by
  rintro (_ | v) h
  · exact hij.trans h
  change s.rooted P N v at h
  change s.rooted P' N' v
  induction v with
  | nil => trivial
  | cons a v ih => exact h.imp (fun ha ↦ hn ha) (And.imp (fun ha ↦ hp ha) ih)

open scoped Classical in
private theorem fiber_cone (P G : Set B) (w v : List s.Letter) :
    s.fiber (s.cone P G w) v =
      (if v = w then Subtype.val ⁻¹' G else ∅) ∪
      (if s.over P G w v then Subtype.val ⁻¹' P else ∅) := by
  classical
  ext a
  change ((v = w ∧ a.val ∈ G) ∨ (a.val ∈ P ∧ s.over P G w v)) ↔ _
  by_cases h : v = w <;> by_cases h' : s.over P G w v <;> simp [h', h] at * <;> grind

open scoped Classical in
private theorem fiber_root (P N : Set B) (n : ℕ) (v : List s.Letter) :
    s.fiber (s.root P N n) v = Subtype.val ⁻¹' N ∪
      (if s.rooted P N v then Subtype.val ⁻¹' P else ∅) := by
  classical
  ext a
  change (a.val ∈ N ∨ (a.val ∈ P ∧ s.rooted P N v)) ↔ _
  by_cases h : s.rooted P N v <;> simp [h]

private theorem open_cone {G : Set B} (hg : IsOpen G) (n : ℕ) (w : List s.Letter) :
    IsOpen (s.cone (s.tail true n) G w) := by
  classical
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, fun _ h _ ha ↦ Or.inr ⟨ha, h⟩,
    fun h ↦ False.elim h, fun h ↦ False.elim h⟩
  rw [s.fiber_cone]
  apply IsOpen.union
  · split
    · exact hg.preimage continuous_subtypeVal
    exact isOpen_empty
  split
  · exact (s.op _ _).preimage continuous_subtypeVal
  exact isOpen_empty

private theorem open_root (n : ℕ) : IsOpen (s.root (s.tail true n) (s.tail false n) n) := by
  classical
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, fun _ h _ ha ↦ Or.inr ⟨ha, h⟩,
    fun _ _ _ ha ↦ Or.inl ha, fun _ _ hi ↦ hi⟩
  rw [s.fiber_root]
  apply IsOpen.union ((s.op _ _).preimage continuous_subtypeVal)
  split
  · exact (s.op _ _).preimage continuous_subtypeVal
  exact isOpen_empty

private theorem closed_cone {G : Set B} (hg : IsClosed G)
    (he : ∀ e, s.pole e ∉ G) (n : ℕ) (w : List s.Letter) :
    IsClosed (s.cone (closure (s.tail true (n + 1))) G w) := by
  classical
  obtain ⟨m, hm⟩ := s.avoid hg he
  apply isOpen_compl_iff.mp
  apply Basic.isOpen (n := m)
  refine ⟨fun v ↦ ?_, ?_, ?_, fun _ _ _ h ↦ h⟩
  · change IsOpen (s.fiber (s.cone (closure (s.tail true (n + 1))) G w) v)ᶜ
    rw [isOpen_compl_iff, s.fiber_cone]
    apply IsClosed.union
    · split
      · exact hg.preimage continuous_subtypeVal
      exact isClosed_empty
    split
    · exact isClosed_closure.preimage continuous_subtypeVal
    exact isClosed_empty
  · rintro v hv a ha (⟨_, h⟩ | ⟨_, h⟩)
    · exact disjoint_left.mp (hm _) ha h
    exact hv h
  rintro _ v a ha (⟨_, h⟩ | ⟨h, _⟩)
  · exact disjoint_left.mp (hm _) ha h
  exact disjoint_left.mp (s.disjoint n m) (s.shrink true n h) ha

private theorem closed_root (n : ℕ) :
    IsClosed (s.root (closure (s.tail true (n + 1))) (closure (s.tail false (n + 1))) n) := by
  classical
  apply isOpen_compl_iff.mp
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, ?_, fun h ↦ (h trivial).elim, fun h ↦ (h trivial).elim⟩
  · change IsOpen (s.fiber
      (s.root (closure (s.tail true (n + 1))) (closure (s.tail false (n + 1))) n) v)ᶜ
    rw [isOpen_compl_iff, s.fiber_root]
    apply IsClosed.union (isClosed_closure.preimage continuous_subtypeVal)
    split
    · exact isClosed_closure.preimage continuous_subtypeVal
    exact isClosed_empty
  rintro v hv a ha (h | ⟨_, h⟩)
  · exact disjoint_left.mp (s.disjoint n n) ha (s.shrink false n h)
  exact hv h

private theorem root_sub {n : ℕ} {S : Set s.Space} (h : s.Basic n S)
    (h₀ : word [] ∈ S) : s.root (s.tail true n) (s.tail false n) n ⊆ S := by
  rintro (_ | v) hv
  · exact h.dots h₀ _ hv
  change s.rooted _ _ v at hv
  induction v with
  | nil => exact h₀
  | cons a v ih =>
    exact hv.elim (h.neg h₀ v a) (fun hh ↦ h.pos v (ih hh.2) a hh.1)

private theorem cone_sub {n : ℕ} {S : Set s.Space} (h : s.Basic n S)
    {G : Set B} {w : List s.Letter} (hg : Subtype.val ⁻¹' G ⊆ s.fiber S w) :
    s.cone (s.tail true n) G w ⊆ S := by
  rintro (_ | v) hv
  · exact False.elim hv
  change s.over _ _ _ v at hv
  induction v with
  | nil => exact False.elim hv
  | cons a v ih =>
    rcases hv with ⟨rfl, ha⟩ | ⟨ha, h'⟩
    · exact hg (show a ∈ Subtype.val ⁻¹' G from ha)
    exact h.pos v (ih h') a ha

private theorem basics {x : s.Space} {S : Set s.Space} (hs : S ∈ 𝓝 x) :
    ∃ n V, s.Basic n V ∧ x ∈ V ∧ V ⊆ S := by
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨n, V, hv, hxv, hsub⟩ := hu _ hx
  exact ⟨n, V, hv, hxv, hsub.trans hus⟩

private theorem patch_sub {a : s.Letter} {w : List s.Letter} {S : Set s.Space}
    {n : ℕ} (h : s.Basic n S) (hx : word (a :: w) ∈ S) :
    ∃ G : Set B, IsClopen G ∧ a.val ∈ G ∧ (∀ e, s.pole e ∉ G) ∧
      s.cone (s.tail true n) G w ⊆ S := by
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (h.op w)
  obtain ⟨G, hg, ha, hsub, hp⟩ := s.patch a.val a.property U hu
    (show a ∈ Subtype.val ⁻¹' U from he.symm ▸ hx)
  exact ⟨G, hg, ha, hp, s.cone_sub h ((preimage_mono hsub).trans_eq he)⟩

variable [T1Space B]

instance : T1Space s.Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  have hop (w : List s.Letter) : IsOpen (s.fiber {x}ᶜ w) := by
    change IsOpen ((fun a : s.Letter ↦ word (a :: w)) ⁻¹' {x}ᶜ)
    rw [preimage_compl, isOpen_compl_iff]
    apply Set.Finite.isClosed
    refine (finite_singleton x).preimage (Function.Injective.injOn ?_)
    intro a b h
    simpa using h
  have aux (n : ℕ) (hd : ∀ i ≥ n, dot i ≠ x)
      (ha : ∀ e, ∀ a : s.Letter, a.val ∈ s.tail e n → ∀ w, word (a :: w) ≠ x) :
      IsOpen ({x}ᶜ : Set s.Space) :=
    Basic.isOpen (n := n) ⟨hop, fun w _ a h ↦ ha true a h w,
      fun _ w a h ↦ ha false a h w, fun _ i hi ↦ hd i hi⟩
  rcases x with i | (_ | ⟨a, w⟩)
  · exact aux (i + 1) (by simp; omega) (by simp)
  · exact aux 0 (by simp) (by simp)
  obtain ⟨n, hn⟩ := s.avoid (V := {a.val}) isClosed_singleton
    (fun e h ↦ a.property e (show s.pole e = a.val from h).symm)
  refine aux n (by simp) ?_
  intro e b hb v he
  have he' : b = a := (List.cons.inj (word.inj he)).1
  subst b
  exact disjoint_left.mp (hn e) hb rfl

instance : RegularSpace s.Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x S hs
  obtain ⟨n, V, hv, hx, hsub⟩ := s.basics hs
  rcases x with i | (_ | ⟨a, w⟩)
  · exact ⟨_, (s.dot_open i).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (hsub hx)⟩
  · refine ⟨_, mem_of_superset ((s.open_root (n + 1)).mem_nhds (show word [] ∈ _ from
      trivial)) (s.root_mono subset_closure subset_closure (Nat.le_succ n)), s.closed_root n, ?_⟩
    exact (s.root_mono (s.shrink true n) (s.shrink false n) le_rfl).trans
      ((s.root_sub hv hx).trans hsub)
  obtain ⟨G, hg, ha, he, hG⟩ := s.patch_sub hv hx
  refine ⟨_, mem_of_superset ((s.open_cone hg.2 (n + 1) w).mem_nhds ?_)
    (s.cone_mono subset_closure Subset.rfl w), s.closed_cone hg.1 he n w, ?_⟩
  · exact Or.inl ⟨rfl, ha⟩
  exact (s.cone_mono (s.shrink true n) Subset.rfl w).trans (hG.trans hsub)

/-- The word space over a T₁ block is regular Hausdorff. -/
theorem regular : RegularSpace s.Space ∧ T2Space s.Space := ⟨inferInstance, inferInstance⟩

omit [T1Space B] in
private theorem ne : s.pole true ≠ s.pole false :=
  fun h ↦ disjoint_left.mp s.dis (s.mem true 0) (h.symm ▸ s.mem false 0)

open scoped Classical in
private def attach (w : List s.Letter) (b : B) : s.Space :=
  if h : ∀ e, b ≠ s.pole e then word (⟨b, h⟩ :: w)
  else if b = s.pole true then word w else word []

omit [T1Space B] in
private theorem attach_left (w : List s.Letter) : s.attach w (s.pole true) = word w := by
  simp [attach]

omit [T1Space B] in
private theorem attach_right (w : List s.Letter) : s.attach w (s.pole false) = word [] := by
  simp [attach, s.ne.symm]

omit [T1Space B] in
private theorem attach_letter (w : List s.Letter) (a : s.Letter) :
    s.attach w a.val = word (a :: w) := by simp [attach, a.property]

omit [T1Space B] in
private theorem continuous_attach (w : List s.Letter) : Continuous (s.attach w) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro b hb
  obtain ⟨n, V, hv, hx, hsub⟩ := hu (s.attach w b) hb
  by_cases ha : ∀ e, b ≠ s.pole e
  · obtain ⟨G, hg, hG, hV, he⟩ := s.patch_sub hv
      (show word (⟨b, ha⟩ :: w) ∈ V from (s.attach_letter w ⟨b, ha⟩) ▸ hx)
    refine ⟨G, ?_, hg.2, hG⟩
    intro y hy
    let a : s.Letter := ⟨y, fun e h ↦ hV e (h ▸ hy)⟩
    change s.attach w a.val ∈ U
    rw [s.attach_letter]
    exact hsub (he (Or.inl ⟨rfl, hy⟩))
  push Not at ha
  obtain ⟨e, rfl⟩ := ha
  refine ⟨_, ?_, s.op e n, s.mem e n⟩
  intro y hy
  apply hsub
  by_cases h : ∀ d, y ≠ s.pole d
  · rw [s.attach_letter w ⟨y, h⟩]
    cases e
    · rw [s.attach_right] at hx
      exact hv.neg hx w _ hy
    rw [s.attach_left] at hx
    exact hv.pos w hx _ hy
  push Not at h
  obtain ⟨d, rfl⟩ := h
  cases d <;> cases e
  · exact hx
  · exact (disjoint_left.mp (s.disjoint n n) hy (s.mem false n)).elim
  · exact (disjoint_left.mp (s.disjoint n n) (s.mem true n) hy).elim
  exact hx

omit [T1Space B] in
/-- Every real-valued continuous function is constant on the words. -/
theorem same (f : C(s.Space, ℝ)) (w : List s.Letter) : f (word w) = f (word []) := by
  have h : f (s.attach w (s.pole true)) = f (s.attach w (s.pole false)) :=
    s.agree (f.comp ⟨s.attach w, s.continuous_attach w⟩)
  rwa [s.attach_left, s.attach_right] at h

/-- The isolated sequence has no cozero complement. -/
theorem not_cozero [Nonempty s.Letter] : ¬ CozeroComplementedSpace s.Space := by
  intro h
  let U := ⋃₀ range fun i ↦ ({dot i} : Set s.Space)
  have hu : IsCozero U := isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun i ↦ clopen_zero (IsClopen.compl ⟨isClosed_singleton, s.dot_open i⟩))
  obtain ⟨V, hv, hd, hden⟩ := h.out _ hu
  have hr : word [] ∉ V := by
    intro hr
    obtain ⟨n, W, hw, hh, hW⟩ := hv.isOpen _ hr
    exact disjoint_left.mp hd (mem_sUnion.mpr ⟨_, mem_range_self n, rfl⟩)
      (hW (hw.dots hh n le_rfl))
  obtain ⟨f, hf⟩ := cozero_repr hv
  have miss (w : List s.Letter) : word w ∉ U ∪ V := by
    rintro (h | h)
    · obtain ⟨_, ⟨n, rfl⟩, he⟩ := mem_sUnion.mp h
      change word w = dot n at he
      cases he
    rw [← hf] at h hr
    exact hr (show f (word []) ≠ 0 by rwa [← s.same f w])
  let a := Classical.arbitrary s.Letter
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp (hden (word [a])) _
    (s.open_cone isOpen_univ 0 []) (Or.inl ⟨rfl, trivial⟩)
  cases z with
  | dot _ => exact hz
  | word w => exact miss w hm

/-- A sequence of open covers in which each letter eventually has a unique centre. -/
structure Assignment where
  /-- Open sets centred on letters. -/
  W : ℕ → s.Letter → Set B
  /-- Openness. -/
  op : ∀ n a, IsOpen (W n a)
  /-- Membership. -/
  mem : ∀ n a, a.val ∈ W n a
  /-- Decreasing. -/
  mono : ∀ a, Antitone fun n ↦ W n a
  /-- Local bases. -/
  basis : ∀ a U, IsOpen U → a.val ∈ U → ∃ n, W n a ⊆ U
  /-- Eventual uniqueness. -/
  unique : ∀ a : s.Letter, ∃ n, ∀ b, a.val ∈ W n b → b = a

variable (s : Block B)

private def dev (d : s.Assignment) (n : ℕ) : s.Space → Set s.Space
  | dot i => {dot i}
  | word [] => s.root (s.tail true n) (s.tail false n) n
  | word (a :: w) => s.cone (s.tail true n) (d.W n a) w

omit [T1Space B] in
private theorem dev_op (d : s.Assignment) (n) (x : s.Space) :
    IsOpen (s.dev d n x) ∧ x ∈ s.dev d n x := by
  rcases x with (i | (_ | ⟨a, w⟩))
  · exact ⟨s.dot_open i, rfl⟩
  · exact ⟨s.open_root n, trivial⟩
  exact ⟨s.open_cone (d.op _ _) n w, Or.inl ⟨rfl, d.mem n a⟩⟩

omit [T1Space B] in
private theorem dev_mono (d : s.Assignment) (x : s.Space) : Antitone fun n ↦ s.dev d n x := by
  intro n m h
  rcases x with (i | (_ | ⟨a, w⟩))
  · exact Subset.rfl
  · exact s.root_mono (s.mono true h) (s.mono false h) h
  exact s.cone_mono (s.mono true h) (d.mono a h) w

private theorem dev_unique (d : s.Assignment) (x : s.Space) :
    ∃ n, ∀ y, x ∈ s.dev d n y → y = x := by
  rcases x with (i | (_ | ⟨a, w⟩))
  · refine ⟨i + 1, ?_⟩
    rintro (j | (_ | ⟨b, v⟩)) h
    · exact (show dot i = dot j from h).symm
    · exact (Nat.not_succ_le_self i h).elim
    exact False.elim h
  · refine ⟨0, ?_⟩
    rintro (j | (_ | ⟨b, v⟩)) h
    · simp [dev] at h
    · rfl
    exact False.elim h
  obtain ⟨n, hn⟩ := d.unique a
  obtain ⟨m, hm⟩ := s.avoid (V := {a.val}) isClosed_singleton
    (fun e h ↦ a.property e (show s.pole e = a.val from h).symm)
  have he (e) : a.val ∉ s.tail e (max n m) := fun h ↦
    disjoint_left.mp (hm e) (s.mono e (le_max_right _ _) h) rfl
  refine ⟨max n m, ?_⟩
  rintro (j | (_ | ⟨b, v⟩)) h
  · simp [dev] at h
  · exact (h.elim (he false) (fun h ↦ he true h.1)).elim
  rcases h with ⟨rfl, hb⟩ | ⟨h, _⟩
  · rw [hn b (d.mono b (le_max_left n m) hb)]
  exact (he true h).elim

/-- A block with the indicated covers gives a Moore space of words. -/
theorem moore (d : s.Assignment) : Develop.Moore s.Space := by
  refine ⟨⟨inferInstance, inferInstance⟩, ⟨s.dev d, s.dev_op d, ?_⟩⟩
  intro x U hu
  obtain ⟨n, hn⟩ := s.dev_unique d x
  have aux : ∃ m, s.dev d m x ⊆ U := by
    obtain ⟨k, S, hs, hx, hsub⟩ := s.basics hu
    rcases x with (i | (_ | ⟨a, w⟩))
    · exact ⟨0, singleton_subset_iff.mpr (hsub hx)⟩
    · exact ⟨k, (s.root_sub hs hx).trans hsub⟩
    obtain ⟨G, hg, ha, _, hG⟩ := s.patch_sub hs hx
    obtain ⟨m, hm⟩ := d.basis a _ hg.2 ha
    exact ⟨max k m, (s.cone_mono (s.mono true (le_max_left _ _))
      ((d.mono a (le_max_right _ _)).trans hm) w).trans (hG.trans hsub)⟩
  obtain ⟨m, hm⟩ := aux
  refine ⟨max n m, fun y hy ↦ ?_⟩
  rw [hn y (s.dev_mono d y (le_max_left n m) hy)]
  exact (s.dev_mono d x (le_max_right n m)).trans hm

/-- The singleton network splits into locally finite levels by the first stage
at which the centre is unique. -/
theorem sigma (d : s.Assignment) : SigmaLocallyFiniteNetwork s.Space := by
  let D (n : ℕ) := {x : s.Space | ∀ y, x ∈ s.dev d n y → y = x}
  let L (n) := (fun x ↦ ({x} : Set s.Space)) '' D n
  refine ⟨⟨L, ?_, ?_⟩⟩
  · intro x U _ hx
    obtain ⟨n, hn⟩ := s.dev_unique d x
    exact ⟨_, mem_iUnion.mpr ⟨n, x, hn, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  intro n x
  obtain ⟨ho, hx⟩ := s.dev_op d n x
  refine ⟨_, ho.mem_nhds hx, ?_⟩
  have he (a : L n) (h : (a.val ∩ s.dev d n x).Nonempty) : a.val = {x} := by
    obtain ⟨y, hy, h'⟩ := a.property
    obtain ⟨z, hz, hz'⟩ := h
    rw [← h'] at hz ⊢
    obtain rfl := mem_singleton_iff.mp hz
    rw [hy x hz']
  exact Set.Subsingleton.finite fun a ha b hb ↦ Subtype.ext ((he a ha).trans (he b hb).symm)

end Block

end TopologyByExample.BlockWords
