/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottAnchors
public import TopologyByExample.Theorems.FirstCountableScottWindows

/-!
# Finite trees of choices in successive dense open sets

A node in the current open set records a compact piece, an anchor,
and a finite list of children in the next open set. Its bound lies
below the anchors of all its children. To refine a node, keep all
its children and add a refinement of each one.

The construction uses induction on finite trees. It is essential
that leaves can start without any children. When a leaf is refined it
acquires a child, by the choice of a viable piece in a dense open set.
More generally, we may require a pair of children whose points are
related in a prescribed way. We may use the same child twice when
no separation is required.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set TopologyByExample.CoherentScott

namespace TopologyByExample.FirstCountableScott

/-- A compact piece with a marked point and finitely many children. -/
inductive Tree (X : Type*) [TopologicalSpace X] where
  /-- A node may have an empty list of children. -/
  | node {W : Window X} (p : Piece W) (a : X) (F : List (Tree X))

namespace Tree

variable {X : Type*} [TopologicalSpace X]

/-- The compact set at the root. -/
@[expose] def carrier : Tree X → Set X
  | node p _ _ => p.carrier

/-- The point at the root. -/
@[expose] def point : Tree X → X
  | node _ a _ => a

/-- The list of immediate subtrees. -/
@[expose] def children : Tree X → List (Tree X)
  | node _ _ F => F

/-- The piece is viable in the current open set and the marked point
is a strong anchor relative to the preceding window. All children start
at the following index and their anchors dominate the bound. -/
inductive Valid (I : Set (Set X)) (G : ℕ → Set X) : ℕ → Window X → Tree X → Prop where
  /-- The conditions on one node and its children. -/
  | mk {i : ℕ} {V W : Window X} {p : Piece W} {a : X} {F : List (Tree X)}
      (viable : p.Viable I) (sub : p.carrier ⊆ G i) (strong : p.Strong V a)
      (upper : ∀ f ∈ F, SpecLE p.bound f.point)
      (valid : ∀ f ∈ F, Valid I G (i + 1) W f) :
      Valid I G i V (node p a F)

/-- Two trees such that any choice of one point from each root piece
gives a pair related by R. The two trees may be equal. -/
@[expose] def PairIn (R : X → X → Prop) (S : Set (Tree X)) : Prop :=
  ∃ f : Bool → Tree X, (∀ b, f b ∈ S) ∧
    ∀ x ∈ (f false).carrier, ∀ y ∈ (f true).carrier, R x y

theorem PairIn.mono {R : X → X → Prop} {S T : Set (Tree X)} (h : PairIn R S) (hs : S ⊆ T) :
    PairIn R T := by
  obtain ⟨f, hf, hr⟩ := h
  exact ⟨f, fun b ↦ hs (hf b), hr⟩

/-- The initial choice of children at a node may impose a relation on
a pair of them. Their marks have a common predecessor in the window. -/
@[expose] def Seeds (I : Set (Set X)) (G : ℕ → Set X) (R : X → X → Prop) : Prop :=
  ∀ (i : ℕ) (W : Window X) (q : Piece W), q.Viable I →
    ∃ b ∈ W.region, SpecLE b q.bound ∧ ∃ L : List (Tree X),
      PairIn R {f | f ∈ L} ∧ (∀ f ∈ L, Valid I G (i + 1) W f) ∧
      ∀ f ∈ L, SpecLE b f.point

/-- A refinement keeps the children, provides a suitable pair and
adds a refinement of each old child at the given precision. -/
inductive Next (R : X → X → Prop) (B : Bases X) (n : ℕ) : Tree X → Tree X → Prop where
  /-- The recursive requirements at a node. -/
  | mk {W : Window X} {p q : Piece W} {a b : X} {F L : List (Tree X)}
      (refines : q.Refines p) (small : q.carrier ⊆ B.nbhd a n)
      (pair : PairIn R {f | f ∈ L}) (keep : ∀ f ∈ F, f ∈ L)
      (g : ∀ f ∈ F, Tree X) (mem : ∀ f hf, g f hf ∈ L)
      (next : ∀ f hf, Next R B n f (g f hf)) :
      Next R B n (node p a F) (node q b L)

variable {I : Set (Set X)} {G : ℕ → Set X} {V W : Window X}
  {i n : ℕ} {s t : Tree X} {B : Bases X} {R : X → X → Prop}

/-- Root data needed when passing to a limit of refinements. -/
theorem Valid.root (h : Valid I G i V t) :
    IsCompact t.carrier ∧ t.point ∈ t.carrier ∧ t.carrier ⊆ G i ∧
      ∀ x ∈ t.carrier, ∀ f ∈ t.children, SpecLE x f.point := by
  cases h with
  | @mk _ _ _ p _ _ _ hs ha hu _ =>
    exact ⟨p.compact, ha.1.1, hs, fun x hx f hf ↦ (p.below x hx).trans (hu f hf)⟩

/-- A child is valid at the next index. -/
theorem Valid.child (h : Valid I G i V t) {f : Tree X} (hf : f ∈ t.children) :
    ∃ W, Valid I G (i + 1) W f := by
  cases h with
  | mk _ _ _ _ hv => exact ⟨_, hv f hf⟩

/-- A refinement restricts to a relatively closed subset inside the
specified neighbourhood. -/
theorem Next.restriction (h : Next R B n s t) :
    Restricts t.carrier s.carrier ∧ t.carrier ⊆ B.nbhd s.point n := by
  cases h with
  | mk hr hs _ _ _ _ _ => exact ⟨hr.closed, hs⟩

/-- A pair satisfying the required relation is available after a refinement. -/
theorem Next.pair (h : Next R B n s t) : PairIn R {f | f ∈ t.children} := by
  cases h with
  | mk _ _ hn _ _ _ _ => exact hn

/-- Every child of the old tree occurs in the new one. -/
theorem Next.keep (h : Next R B n s t) (f : Tree X) (hf : f ∈ s.children) :
    f ∈ t.children := by
  cases h with
  | mk _ _ _ hk _ _ _ => exact hk f hf

/-- Each old child also has a refinement among the new children. -/
theorem Next.child (h : Next R B n s t) (f : Tree X) (hf : f ∈ s.children) :
    ∃ g ∈ t.children, Next R B n f g := by
  cases h with
  | mk _ _ _ _ g hm hn => exact ⟨g f hf, hm f hf, hn f hf⟩

/-- With no separation condition, one fresh child is enough. -/
theorem seeds_of_dense [LocallyCompactSpace X] [ScottTopologySpace X]
    (hi : Maximal (Avoidable univ) I) (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i))
    (B : Bases X) : Seeds I G (fun _ _ ↦ True) := by
  intro i W q hq
  obtain ⟨V, r, hr, hs, h⟩ := hq.next hi (ho (i + 1)) (hd _)
  obtain ⟨a, ha⟩ := r.exists_strong B W
  obtain ⟨b, hb, hle, hba⟩ := h a ha.1.1
  let f := node r a []
  have hf : Valid I G (i + 1) W f :=
    .mk hr hs ha (fun _ h ↦ (List.not_mem_nil h).elim) (fun _ h ↦ (List.not_mem_nil h).elim)
  refine ⟨b, hb, hle, [f], ⟨fun _ ↦ f, fun _ ↦ List.mem_singleton.mpr rfl,
    fun _ _ _ _ ↦ trivial⟩, ?_, ?_⟩
  · exact fun g hg ↦ (List.mem_singleton.mp hg).symm ▸ hf
  · intro g hg
    rw [List.mem_singleton.mp hg]
    exact hba

/-- Start with fresh children in the next dense open set. Handle the old
children one at a time, decreasing the bound so that each new child can
be retained together with all the preceding ones. -/
private theorem extend_children (seed : Seeds I G R) (B : Bases X) (n : ℕ)
    {p q : Piece W} (hv : p.Viable I) (hq : q.Refines p)
    {F : List (Tree X)} (hu : ∀ f ∈ F, SpecLE p.bound f.point)
    (hc : ∀ f ∈ F, Valid I G (i + 1) W f)
    (ih : ∀ f ∈ F, ∀ D : Set X, Request W f.point D →
      ∃ g : Tree X, Valid I G (i + 1) W g ∧ Next R B n f g ∧ g.point ∈ D) :
    ∃ b ∈ W.region, SpecLE b q.bound ∧ ∃ L : List (Tree X),
      PairIn R {f | f ∈ L} ∧ (∀ f ∈ L, Valid I G (i + 1) W f) ∧
      (∀ f ∈ L, SpecLE b f.point) ∧ (∀ f ∈ F, f ∈ L) ∧
      ∀ f ∈ F, ∃ g ∈ L, Next R B n f g := by
  induction F with
  | nil =>
    obtain ⟨b, hb, hle, L, hn, hl, hbl⟩ := seed i W q (hv.mono hq)
    exact ⟨b, hb, hle, L, hn, hl, hbl,
      fun _ h ↦ (List.not_mem_nil h).elim, fun _ h ↦ (List.not_mem_nil h).elim⟩
  | cons f F rec =>
    obtain ⟨b, hb, hle, L, hn, hl, hbl, hk, he⟩ := rec
      (fun g hg ↦ hu g (List.mem_cons_of_mem _ hg))
      (fun g hg ↦ hc g (List.mem_cons_of_mem _ hg))
      (fun g hg ↦ ih g (List.mem_cons_of_mem _ hg))
    have hf : f ∈ f :: F := List.mem_cons_self
    have hbf := (hle.trans hq.le).trans (hu f hf)
    obtain ⟨g, hg, hfg, c, hcw, hcb, hcg⟩ := ih f hf (compatible W.region b)
      (Or.inr ⟨b, hb, hbf, rfl⟩)
    refine ⟨c, hcw, hcb.trans hle, g :: f :: L, hn.mono ?_, ?_, ?_, ?_, ?_⟩
    · exact fun _ ht ↦ List.mem_cons_of_mem _ (List.mem_cons_of_mem _ ht)
    · intro t ht
      rcases List.mem_cons.mp ht with rfl | ht
      · exact hg
      rcases List.mem_cons.mp ht with rfl | ht
      · exact hc _ hf
      exact hl _ ht
    · intro t ht
      rcases List.mem_cons.mp ht with rfl | ht
      · exact hcg
      rcases List.mem_cons.mp ht with rfl | ht
      · exact hcb.trans hbf
      exact hcb.trans (hbl _ ht)
    · intro t ht
      apply List.mem_cons_of_mem
      rcases List.mem_cons.mp ht with rfl | ht
      · exact List.mem_cons_self
      exact List.mem_cons_of_mem _ (hk t ht)
    · intro t ht
      rcases List.mem_cons.mp ht with rfl | ht
      · exact ⟨g, List.mem_cons_self, hfg⟩
      obtain ⟨s, hs, hts⟩ := he t ht
      exact ⟨s, List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hs), hts⟩

/-- Every valid tree admits a refinement at any specified precision.
The new anchor can also meet a request from the preceding window.
Induction is on the validity of the original finite tree. -/
theorem Valid.refine [LocallyCompactSpace X] [ScottTopologySpace X]
    (ht : Valid I G i V t) (seed : Seeds I G R) (B : Bases X) (n : ℕ) :
    ∀ D : Set X, Request V t.point D →
      ∃ s : Tree X, Valid I G i V s ∧ Next R B n t s ∧ s.point ∈ D := by
  induction ht with
  | @mk i V W p a F hv hs ha hu hc ih =>
    intro D hD
    obtain ⟨q, hq, hsub, hready⟩ := ha.prepare B hD (B.isOpen a n) (B.mem _ _)
    obtain ⟨b, hb, hle, L, hn, hl, hbl, hk, he⟩ :=
      extend_children seed B n hv hq hu hc ih
    obtain ⟨r, hr, hrb⟩ := q.restrict_bound hb hle
    obtain ⟨a', ha', ha''⟩ := hready r hr
    choose g hg hgn using he
    have hrp := hr.trans hq
    exact ⟨node r a' L, .mk (hv.mono hrp) (hrp.subset.trans hs) ha''
      (fun f hf ↦ hrb.symm ▸ hbl f hf) hl,
      .mk hrp (hr.subset.trans hsub) hn hk g hg hgn, ha'⟩

end Tree

end TopologyByExample.FirstCountableScott
