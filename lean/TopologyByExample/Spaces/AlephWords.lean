/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Spaces.IncidenceChain
import all TopologyByExample.Theorems.BlockWords
import all TopologyByExample.Spaces.IncidenceChain

/-!
# A k-network on finite words

Group cones by their threshold and the layer of the first letter
of their base. The last letter added at a given generation defines
a continuous projection on a closed family of sibling cones.
Finiteness of compact subsets of the letters makes this a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BlockWords.Block

variable {B : Type} [TopologicalSpace B] (s : Block B)

open Space

/-- A closed discrete exhaustion of the letters, with no infinite compact set of letters. -/
structure Levels where
  /-- A sequence of subsets of the block. -/
  slab : ℕ → Set B
  /-- Each level consists of letters. -/
  avoids : ∀ n e, s.pole e ∉ slab n
  /-- The levels cover the letters. -/
  covers : ∀ a : s.Letter, ∃ n, a.val ∈ slab n
  /-- Every subset of a level is closed in the block. -/
  closed : ∀ n S, S ⊆ slab n → IsClosed S
  /-- Compact sets of letters are finite. -/
  finite : ∀ K : Set B, IsCompact K → (∀ e, s.pole e ∉ K) → K.Finite

private theorem shorter {P G : Set B} {w v : List s.Letter}
    (h : s.over P G w v) : w.length < v.length := by
  induction v with
  | nil => exact False.elim h
  | cons a v ih =>
    rcases h with ⟨rfl, _⟩ | ⟨_, h⟩
    · simp
    exact Nat.lt_succ_of_lt (ih h)

private theorem label {P G : Set B} {w : List s.Letter} {z : s.Space}
    (h : z ∈ s.cone P G w) :
    ∃ a : s.Letter, a.val ∈ G ∧ z ∈ s.cone P {a.val} w := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, ha⟩ | ⟨ha, h⟩
      · exact ⟨a, ha, Or.inl ⟨rfl, rfl⟩⟩
      obtain ⟨b, hb, he⟩ := ih h
      exact ⟨b, hb, Or.inr ⟨ha, he⟩⟩

private theorem label_mem {P G : Set B} {w : List s.Letter} {z : s.Space} {b : B}
    (h : z ∈ s.cone P {b} w) (hg : z ∈ s.cone P G w) : b ∈ G := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, hb⟩ | ⟨_, h⟩ <;> rcases hg with ⟨he, h'⟩ | ⟨_, h'⟩
      · exact (show a.val = b from hb) ▸ h'
      · exact (lt_irrefl _ (s.shorter h')).elim
      · subst v
        exact (lt_irrefl _ (s.shorter h)).elim
      exact ih h h'

private def branch (n : ℕ) : List s.Letter → Set s.Space
  | [] => ∅
  | a :: w => s.cone (s.tail true n) {a.val} w

private def ancestors : List s.Letter → Set (List s.Letter)
  | [] => ∅
  | a :: w => insert (a :: w) (ancestors w)

private theorem finite_ancestors (w : List s.Letter) : (s.ancestors w).Finite := by
  induction w with
  | nil => exact finite_empty
  | cons a w ih => exact ih.insert _

private theorem ancestor {P : Set B} {w v : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w v) : a :: w ∈ s.ancestors v := by
  induction v with
  | nil => exact False.elim h
  | cons b v ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · exact Or.inl (congrArg (fun x ↦ x :: v) (Subtype.ext (show b.val = a.val from h).symm))
    exact Or.inr (ih h)

private theorem meet {P Q G : Set B} {w v u : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w u) (hu : s.over Q G v u) :
    a :: w ∈ s.ancestors v ∨ s.over Q G v (a :: w) := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact Or.inr hu
    rcases hu with ⟨rfl, _⟩ | ⟨_, h'⟩
    · exact Or.inl (s.ancestor h)
    exact ih h h'

private theorem meets_root {n m : ℕ} {w u : List s.Letter} {a : s.Letter}
    (h : s.over (s.tail true m) {a.val} w u)
    (hu : s.rooted (s.tail true n) (s.tail false n) u) :
    a.val ∈ s.tail false n ∨ a.val ∈ s.tail true n := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨_, h⟩ | ⟨hb, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact hu.imp_right And.left
    rcases hu with h' | ⟨_, h'⟩
    · exact (disjoint_left.mp (s.disjoint m n) hb h').elim
    exact ih h h'

private abbrev Index := (ℕ × ℕ) ⊕ ℕ ⊕ ℕ

private def layer (L : s.Levels) : Index → Set (Set s.Space)
  | .inl (m, n) => {U | ∃ a : s.Letter, a.val ∈ L.slab m ∧
      ∃ w, s.branch n (a :: w) = U}
  | .inr (.inl n) => {s.root (s.tail true n) (s.tail false n) n}
  | .inr (.inr i) => {{dot i}}

private theorem locallyFinite (L : s.Levels) (i) :
    LocallyFinite (fun b : s.layer L i ↦ (b : Set s.Space)) := by
  classical
  rcases i with ⟨m, n⟩ | (k | k)
  · obtain ⟨k, hk⟩ := s.avoid (L.closed m _ Subset.rfl) (L.avoids m)
    rintro (j | (_ | ⟨b, v⟩))
    · refine ⟨_, (s.dot_open j).mem_nhds rfl, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨_, h, rfl⟩
      exact False.elim h
    · refine ⟨_, (s.open_root k).mem_nhds trivial, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨(j|u), h, hu⟩
      · exact False.elim h
      exact False.elim ((s.meets_root h hu).elim
        (fun h ↦ disjoint_left.mp (hk false) h ha)
        (fun h ↦ disjoint_left.mp (hk true) h ha))
    let G := (L.slab m \ {b.val})ᶜ
    have hg : IsOpen G := (L.closed m _ sdiff_subset).isOpen_compl
    have hb : b.val ∈ G := fun h ↦ h.2 rfl
    have hfin := ((s.finite_ancestors v).insert (b :: v)).image (s.branch n)
    refine ⟨_, (s.open_cone hg k v).mem_nhds (Or.inl ⟨rfl, hb⟩),
      Set.Finite.of_finite_image (hfin.subset ?_) Subtype.val_injective.injOn⟩
    rintro _ ⟨⟨_, a, ha, w, rfl⟩, ⟨(j|u), h, hu⟩, rfl⟩
    · exact False.elim h
    refine ⟨a :: w, ?_, rfl⟩
    rcases s.meet h hu with hh | (⟨h', hg'⟩ | ⟨h', _⟩)
    · exact Or.inr hh
    · have he : a = b := Subtype.ext (by_contra fun he ↦ hg' ⟨ha, he⟩)
      exact Or.inl (by rw [h', he])
    exact (disjoint_left.mp (hk true) h' ha).elim
  · intro x
    refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
    exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm
  intro x
  refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
  exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm

private theorem local_cover (L : s.Levels) {K U : Set s.Space} (hk : IsCompact K)
    (hu : IsOpen U) {x : s.Space} (hx : x ∈ U) :
    ∃ V F, IsOpen V ∧ x ∈ V ∧ F ⊆ ⋃ i, s.layer L i ∧ F.Finite ∧ K ∩ V ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U := by
  obtain ⟨n, S, hs, hx, hsub⟩ := hu x hx
  rcases x with i | (_ | ⟨a, w⟩)
  · let V : Set s.Space := {dot i}
    refine ⟨V, {V}, s.dot_open _, rfl,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inr i), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, singleton_subset_iff.mpr (hsub hx)⟩
  · let V := s.root (s.tail true n) (s.tail false n) n
    refine ⟨V, {V}, s.open_root _, trivial,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inl n), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, (s.root_sub hs hx).trans hsub⟩
  obtain ⟨G, hg, ha, he, hG⟩ := s.patch_sub hs hx
  let P := closure (s.tail true (n + 1))
  let T := K ∩ s.cone P G w
  have hT : CompactSpace T :=
    isCompact_iff_compactSpace.mp (hk.inter_right (s.closed_cone hg.1 he n w))
  choose f hf hlabel using fun z : T ↦ s.label z.property.2
  have cont : Continuous (fun z ↦ (f z).val) := by
    apply continuous_iff_isClosed.mpr
    intro A hc
    have heq : (fun z ↦ (f z).val) ⁻¹' A = Subtype.val ⁻¹' s.cone P (G ∩ A) w := by
      ext z
      constructor
      · intro hz
        exact s.cone_mono Subset.rfl (singleton_subset_iff.mpr
          (show (f z).val ∈ G ∩ A from ⟨hf z, hz⟩)) w (hlabel z)
      exact fun hz ↦ (s.label_mem (hlabel z) hz).2
    rw [heq]
    exact (s.closed_cone (hg.1.inter hc) (fun e h ↦ he e h.1) n w).preimage
      continuous_subtypeVal
  have hf' : (range f).Finite := by
    have hfin := L.finite _ (isCompact_range cont) (by
      rintro e ⟨z, heq⟩
      exact (f z).property e heq)
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro _ ⟨z, rfl⟩
    exact mem_range_self z
  let F := (fun b ↦ s.branch n (b :: w)) '' range f
  refine ⟨_, F, s.open_cone hg.2 (n + 1) w, Or.inl ⟨rfl, ha⟩, ?_, hf'.image _, ?_, ?_⟩
  · rintro _ ⟨b, _, rfl⟩
    obtain ⟨m, hm⟩ := L.covers b
    exact mem_iUnion.mpr ⟨.inl (m,n), b, hm, w, rfl⟩
  · intro z hz
    let t : T := ⟨z, hz.1, s.cone_mono subset_closure Subset.rfl w hz.2⟩
    refine mem_sUnion.mpr ⟨_, ⟨f t, mem_range_self t, rfl⟩, ?_⟩
    exact s.cone_mono (s.shrink true n) Subset.rfl w (hlabel t)
  apply sUnion_subset
  rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
  exact (s.cone_mono Subset.rfl (singleton_subset_iff.mpr (hf t)) w).trans (hG.trans hsub)

/-- A closed discrete exhaustion of the letters and finiteness of compact sets of
letters give a σ-locally finite k-network on the space of words. -/
theorem k_network (L : s.Levels) : SigmaLocallyFiniteKNetwork s.Space := by
  classical
  obtain ⟨g, hg⟩ := exists_surjective_nat Index
  refine ⟨fun n ↦ s.layer L (g n), ?_, fun _ ↦ s.locallyFinite L _⟩
  rw [hg.iUnion_comp]
  intro K hk U hu hku
  choose V F ho hv hs hf hc ht using fun x : K ↦ s.local_cover L hk hu (hku x.property)
  obtain ⟨I, hI⟩ := hk.elim_finite_subcover V ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hv _⟩)
  refine ⟨⋃ x ∈ I, F x, iUnion₂_subset fun x _ ↦ hs x, I.finite_toSet.biUnion
    (fun x _ ↦ hf x), ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, hv⟩ := mem_iUnion₂.mp (hI hz)
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc x ⟨hz, hv⟩)
    exact mem_sUnion.mpr ⟨A, mem_iUnion₂.mpr ⟨x, hx, ha⟩, hm⟩
  apply sUnion_subset
  intro A ha
  obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp ha
  exact (subset_sUnion_of_mem hx).trans (ht x)

end TopologyByExample.BlockWords.Block

namespace TopologyByExample.AlephWords

open IncidenceChain IncidenceChain.Space

/-- Use the ends of the incidence chain with progressively narrower tails. -/
def block : BlockWords.Block IncidenceChain.Space where
  pole := pole
  tail e n := IncidenceChain.tail e (2 * n + 1 + 1) (2 * n + 1)
  op e n := by exact tail_open e (2 * n + 1)
  mem _ _ := by rfl
  shrink e n := by
    refine (closure_minimal ?_ (tail_closed e (2 * n + 2))).trans ?_ <;>
      apply tail_mono <;> omega
  dis := by
    apply disjoint_left.mpr
    rintro (_ | _ | _) h h' <;> simp [IncidenceChain.tail, ht] at * <;> grind
  basis e V hv he := by
    obtain ⟨m, hm⟩ := (IncidenceChain.op.mp hv).2 e he
    exact ⟨m.natAbs, (tail_mono (by omega) (by omega)).trans hm⟩
  patch a ha V hv hx := by
    cases a with
    | vertex x =>
      obtain ⟨n, F, C, hf, hx', hc, hsub⟩ := (IncidenceChain.op.mp hv).1 x hx
      exact ⟨_, ⟨patch_closed _ _ _ _, patch_open hf hx' hc⟩, rfl, hsub, fun _ h ↦ h⟩
    | leaf p =>
      exact ⟨_, ⟨leaf_closed p, leaf_open p⟩, rfl, singleton_subset_iff.mpr hx, by simp⟩
    | pole e => exact (ha e rfl).elim
  agree := same_ends

private def levels : block.Levels where
  slab := IncidenceChain.slab
  avoids _ _ h := h
  covers := by
    rintro ⟨(x | p | e), ha⟩
    · refine ⟨x.1.natAbs, ?_⟩
      change - (x.1.natAbs : ℤ) ≤ x.1 ∧ x.1 ≤ x.1.natAbs
      omega
    · let n := p.height.natAbs + p.depth
      refine ⟨n, ?_⟩
      change - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n
      unfold n
      omega
    exact (ha e rfl).elim
  closed _ _ h := closed_slab h
  finite _ hk he := finite_off_poles hk he

/-- Finite words over the vertices and leaves of the incidence chain,
with an additional sequence of isolated points. -/
abbrev Words := block.Space

instance : Nonempty block.Letter :=
  ⟨⟨vertex (0, 0), fun _ ↦ by simp [block]⟩⟩

/-- The incidence chain gives a regular Hausdorff space of words. -/
theorem regular : RegularSpace Words ∧ T2Space Words := block.regular

/-- The levels of the incidence chain give a σ-locally finite k-network. -/
theorem k_network : SigmaLocallyFiniteKNetwork Words := block.k_network levels

/-- The additional isolated sequence has no cozero complement. -/
theorem not_cozero : ¬ CozeroComplementedSpace Words := block.not_cozero

end TopologyByExample.AlephWords
