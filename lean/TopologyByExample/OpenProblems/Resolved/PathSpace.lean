/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerTree
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Clopen
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# The space of paths of a tree of sets of natural numbers

Let `T` be a tree of infinite subsets of `ℕ` with respect to inclusion modulo finite sets. We define
a Hausdorff topology on the disjoint union of `ℕ` and the set of all paths of `T`. The points of `ℕ`
are isolated, and every member `t` of `T` gives a clopen set, which consists of the elements of `t`
and the paths through `t`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.PathSpace

variable {T : Set (Set ℕ)}

/-- A path of `T` is a chain which contains with `s` all members of `T` above `s`. -/
structure IsPath (T b : Set (Set ℕ)) : Prop where
  subset : b ⊆ T
  chain : ∀ s ∈ b, ∀ t ∈ b, AlmostSub s t ∨ AlmostSub t s
  up : ∀ s ∈ b, ∀ t ∈ T, AlmostSub s t → t ∈ b

/-- The path of all members of `T` above `u`. -/
def above (T : Set (Set ℕ)) (u : Set ℕ) : Set (Set ℕ) := {t ∈ T | AlmostSub u t}

theorem isPath_above (hT : IsTree T) {u : Set ℕ} (hu : u ∈ T) : IsPath T (above T u) where
  subset := sep_subset _ _
  chain s hs t ht := by
    rcases hT.nested s hs.1 t ht.1 with h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · refine absurd ((h.union (hs.2.union ht.2)).subset fun x hx ↦ ?_) (hT.infinite u hu)
      by_cases h1 : x ∈ s
      · by_cases h2 : x ∈ t
        · exact Or.inl ⟨h1, h2⟩
        · exact Or.inr (Or.inr ⟨hx, h2⟩)
      · exact Or.inr (Or.inl ⟨hx, h1⟩)
  up _ hs t ht hst := ⟨ht, hs.2.trans hst⟩

/-- `s` is an immediate successor of the path `b`. -/
structure Child (T b : Set (Set ℕ)) (s : Set ℕ) : Prop where
  mem : s ∈ T
  notMem : s ∉ b
  below : ∀ t ∈ b, AlmostSub s t
  above : ∀ t ∈ T, AlmostSub s t → t ≠ s → t ∈ b

/-- A path which properly extends `b` contains an immediate successor of `b`. -/
theorem exists_child (hT : IsTree T) {b c : Set (Set ℕ)} (hb : IsPath T b) (hc : IsPath T c)
    {x : Set ℕ} (hx : x ∈ c) (hxb : ∀ t ∈ b, AlmostSub x t) (hx' : x ∉ b) :
    ∃ s ∈ c, Child T b s := by
  by_contra! hcon
  have h1 (s : {s // s ∈ c ∧ s ∉ b}) :
      ∃ t : {s // s ∈ c ∧ s ∉ b}, AlmostSub s.val t.val ∧ t.val ≠ s.val := by
    by_contra! hs
    refine hcon s.val s.property.1 ⟨hc.subset s.property.1, s.property.2, fun t ht ↦ ?_,
      fun t ht hst hne ↦ by_contra fun htb ↦ hne ?_⟩
    · by_cases h2 : t ∈ c
      · rcases hc.chain _ s.property.1 t h2 with h | h
        · exact h
        · exact absurd (hb.up t ht _ (hc.subset s.property.1) h) s.property.2
      · exact absurd (hc.up x hx t (hb.subset ht) (hxb t ht)) h2
    · exact hs ⟨t, hc.up _ s.property.1 t ht hst, htb⟩ hst
  choose f hf hne using h1
  obtain ⟨n, hn⟩ := hT.wf (fun n ↦ (f^[n] ⟨x, hx, hx'⟩).val)
    (fun n ↦ hc.subset (f^[n] ⟨x, hx, hx'⟩).property.1) fun n ↦ by
      rw [Function.iterate_succ_apply']
      exact hf _
  rw [Function.iterate_succ_apply'] at hn
  exact hne _ hn.symm

theorem Child.eq_of_almostSub {b : Set (Set ℕ)} {s s' : Set ℕ} (h : Child T b s)
    (h' : Child T b s') (hs : AlmostSub s s') : s = s' :=
  by_contra fun hne ↦ h'.notMem (h.above s' h'.mem hs (Ne.symm hne))

/-- A path contains at most one immediate successor of `b`. -/
theorem Child.unique {b c : Set (Set ℕ)} (hc : IsPath T c) {s s' : Set ℕ} (h : Child T b s)
    (h' : Child T b s') (hs : s ∈ c) (hs' : s' ∈ c) : s = s' := by
  rcases hc.chain s hs s' hs' with h1 | h1
  · exact h.eq_of_almostSub h' h1
  · exact (h'.eq_of_almostSub h h1).symm

/-- The path `b` has a countable cofinal subset. -/
def CountType (b : Set (Set ℕ)) : Prop :=
  ∃ f : ℕ → Set ℕ, ∀ t ∈ b, ∃ n, f n ∈ b ∧ AlmostSub (f n) t

/-- The disjoint union of `ℕ` and the set of paths of `T`. -/
inductive Space (T : Set (Set ℕ)) : Type
  /-- A natural number. -/
  | nat (n : ℕ) : Space T
  /-- A path. -/
  | path (b : Set (Set ℕ)) (hb : IsPath T b) : Space T

/-- The elements of `t` and the paths through `t`. -/
def cone (T : Set (Set ℕ)) (t : Set ℕ) : Set (Space T) :=
  {x | match x with
    | .nat n => n ∈ t
    | .path b _ => t ∈ b}

/-- The basic neighbourhoods of the paths with a countable cofinal subset. -/
def box (T F S : Set (Set ℕ)) (n : ℕ) : Set (Space T) :=
  {x | (∀ t ∈ F, x ∈ cone T t) ∧ (∀ s ∈ S, x ∉ cone T s) ∧ ∀ k < n, x ≠ .nat k}

/-- The condition on a set to be a neighbourhood of the path `b`. -/
def IsNhd (b : Set (Set ℕ)) (U : Set (Space T)) : Prop :=
  (CountType b → ∃ F S : Set (Set ℕ), F.Finite ∧ S.Finite ∧ F ⊆ b ∧ (∀ s ∈ S, s ∈ T ∧ s ∉ b) ∧
    ∃ n, box T F S n ⊆ U) ∧
  (¬ CountType b → ∃ S : Set (Set ℕ), S.Finite ∧ ∀ s, Child T b s → s ∉ S →
    (∀ c hc, s ∈ c → Space.path c hc ∈ U) ∧ {k ∈ s | Space.nat k ∉ U}.Finite)

theorem IsNhd.mono {b : Set (Set ℕ)} {U V : Set (Space T)} (h : IsNhd b U) (hUV : U ⊆ V) :
    IsNhd b V := by
  refine ⟨fun hb ↦ ?_, fun hb ↦ ?_⟩
  · obtain ⟨F, S, hF, hS, hFb, hSb, n, hn⟩ := h.1 hb
    exact ⟨F, S, hF, hS, hFb, hSb, n, hn.trans hUV⟩
  · obtain ⟨S, hS, h1⟩ := h.2 hb
    exact ⟨S, hS, fun s hs hsS ↦ ⟨fun c hc hsc ↦ hUV ((h1 s hs hsS).1 c hc hsc),
      (h1 s hs hsS).2.subset fun k hk ↦ ⟨hk.1, fun h ↦ hk.2 (hUV h)⟩⟩⟩

theorem IsNhd.inter {b : Set (Set ℕ)} {U V : Set (Space T)} (h : IsNhd b U) (h' : IsNhd b V) :
    IsNhd b (U ∩ V) := by
  refine ⟨fun hb ↦ ?_, fun hb ↦ ?_⟩
  · obtain ⟨F, S, hF, hS, hFb, hSb, n, hn⟩ := h.1 hb
    obtain ⟨F', S', hF', hS', hFb', hSb', n', hn'⟩ := h'.1 hb
    refine ⟨F ∪ F', S ∪ S', hF.union hF', hS.union hS', union_subset hFb hFb', ?_,
      max n n', fun x hx ↦ ⟨hn ⟨?_, ?_, ?_⟩, hn' ⟨?_, ?_, ?_⟩⟩⟩
    · rintro s (hs | hs)
      · exact hSb s hs
      · exact hSb' s hs
    · exact fun t ht ↦ hx.1 t (Or.inl ht)
    · exact fun t ht ↦ hx.2.1 t (Or.inl ht)
    · exact fun k hk ↦ hx.2.2 k (hk.trans_le (le_max_left _ _))
    · exact fun t ht ↦ hx.1 t (Or.inr ht)
    · exact fun t ht ↦ hx.2.1 t (Or.inr ht)
    · exact fun k hk ↦ hx.2.2 k (hk.trans_le (le_max_right _ _))
  · obtain ⟨S, hS, h1⟩ := h.2 hb
    obtain ⟨S', hS', h1'⟩ := h'.2 hb
    refine ⟨S ∪ S', hS.union hS', fun s hs hsS ↦ ?_⟩
    have h2 := h1 s hs fun h ↦ hsS (Or.inl h)
    have h2' := h1' s hs fun h ↦ hsS (Or.inr h)
    refine ⟨fun c hc hsc ↦ ⟨h2.1 c hc hsc, h2'.1 c hc hsc⟩, (h2.2.union h2'.2).subset ?_⟩
    rintro k ⟨hk, hk'⟩
    by_cases hkU : Space.nat k ∈ U
    · exact Or.inr ⟨hk, fun h ↦ hk' ⟨hkU, h⟩⟩
    · exact Or.inl ⟨hk, hkU⟩

theorem isNhd_univ (b : Set (Set ℕ)) : IsNhd b (univ : Set (Space T)) :=
  ⟨fun _ ↦ ⟨∅, ∅, finite_empty, finite_empty, empty_subset _, by simp, 0, subset_univ _⟩,
    fun _ ↦ ⟨∅, finite_empty, fun s _ _ ↦ ⟨fun _ _ _ ↦ mem_univ _, by simp⟩⟩⟩

instance : TopologicalSpace (Space T) where
  IsOpen U := ∀ b hb, Space.path b hb ∈ U → IsNhd b U
  isOpen_univ b _ _ := isNhd_univ b
  isOpen_inter U V hU hV b hb h := (hU b hb h.1).inter (hV b hb h.2)
  isOpen_sUnion 𝒰 h𝒰 b hb := by
    rintro ⟨U, hU, hbU⟩
    exact (h𝒰 U hU b hb hbU).mono (subset_sUnion_of_mem hU)

theorem isOpen_def {U : Set (Space T)} :
    IsOpen U ↔ ∀ b hb, Space.path b hb ∈ U → IsNhd b U := Iff.rfl

theorem isOpen_cone {t : Set ℕ} : IsOpen (cone T t) := by
  intro b hb (h : t ∈ b)
  refine ⟨fun _ ↦ ⟨{t}, ∅, finite_singleton t, finite_empty, singleton_subset_iff.2 h, by simp, 0,
    fun x hx ↦ hx.1 t rfl⟩, fun _ ↦ ⟨∅, finite_empty, fun s hs _ ↦ ⟨fun c hc hsc ↦ ?_, ?_⟩⟩⟩
  · exact hc.up s hsc t (hb.subset h) (hs.below t h)
  · exact hs.below t h

theorem isClosed_cone (hT : IsTree T) {t : Set ℕ} (ht : t ∈ T) : IsClosed (cone T t) := by
  refine ⟨fun b _ (h : t ∉ b) ↦ ⟨fun _ ↦ ⟨∅, {t}, finite_empty, finite_singleton t,
    empty_subset _, by simpa using ⟨ht, h⟩, 0, fun x hx ↦ hx.2.1 t rfl⟩, fun _ ↦
    ⟨{s | Child T b s ∧ AlmostSub t s}, ?_, fun s hs hsS ↦ ?_⟩⟩⟩
  · refine Subsingleton.finite fun s hs s' hs' ↦ ?_
    exact hs.1.unique (isPath_above hT ht) hs'.1 ⟨hs.1.mem, hs.2⟩ ⟨hs'.1.mem, hs'.2⟩
  · have h1 : ¬ AlmostSub t s := fun h2 ↦ hsS ⟨hs, h2⟩
    have h2 : ¬ AlmostSub s t := fun h2 ↦ h (hs.above t ht h2 fun h3 ↦ h1 (h3 ▸ .refl _))
    refine ⟨fun c hc hsc (htc : t ∈ c) ↦ ?_, ?_⟩
    · exact (hc.chain s hsc t htc).elim h2 h1
    · refine (((hT.nested s hs.mem t ht).resolve_left h2).resolve_left h1).subset ?_
      rintro k ⟨hk, hk'⟩
      exact ⟨hk, not_not.1 hk'⟩

theorem isOpen_singleton_nat (k : ℕ) : IsOpen {(Space.nat k : Space T)} :=
  fun _ _ h ↦ nomatch h

theorem isClosed_singleton_nat (k : ℕ) : IsClosed {(Space.nat k : Space T)} := by
  refine ⟨fun b _ _ ↦ ⟨fun _ ↦ ⟨∅, ∅, finite_empty, finite_empty, empty_subset _, by simp, k + 1,
    fun x hx ↦ hx.2.2 k k.lt_succ_self⟩, fun _ ↦ ⟨∅, finite_empty, fun s _ _ ↦ ⟨fun c hc _ ↦ ?_,
    ?_⟩⟩⟩⟩
  · exact fun h ↦ nomatch h
  · refine (finite_singleton k).subset fun l hl ↦ ?_
    have h1 : (Space.nat l : Space T) = Space.nat k := not_not.1 hl.2
    exact Space.nat.inj h1

theorem isClopen_box (hT : IsTree T) {F S : Set (Set ℕ)} (hF : F.Finite) (hS : S.Finite)
    (hFT : F ⊆ T) (hST : S ⊆ T) (n : ℕ) : IsClopen (box T F S n) := by
  have h1 : box T F S n = (⋂ t ∈ F, cone T t) ∩ ((⋂ s ∈ S, (cone T s)ᶜ) ∩
      ⋂ k ∈ Iio n, {(Space.nat k : Space T)}ᶜ) := by
    ext x
    simp [box]
  rw [h1]
  refine (hF.isClopen_biInter fun t ht ↦ ⟨isClosed_cone hT (hFT ht), isOpen_cone⟩).inter
    ((hS.isClopen_biInter fun s hs ↦
      (IsClopen.compl ⟨isClosed_cone hT (hST hs), isOpen_cone⟩)).inter
      ((finite_Iio n).isClopen_biInter fun k _ ↦
        (IsClopen.compl ⟨isClosed_singleton_nat k, isOpen_singleton_nat k⟩)))

/-- The space of paths is a Hausdorff space. -/
theorem t2Space (hT : IsTree T) : T2Space (Space T) := by
  have key {x y : Space T} {C : Set (Space T)} (hC : IsClopen C) (hx : x ∈ C) (hy : y ∉ C) :
      ∃ U V : Set (Space T), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V :=
    ⟨C, Cᶜ, hC.isOpen, hC.compl.isOpen, hx, hy, disjoint_compl_right⟩
  have key' {x y : Space T} {C : Set (Space T)} (hC : IsClopen C) (hx : x ∉ C) (hy : y ∈ C) :
      ∃ U V : Set (Space T), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V :=
    ⟨Cᶜ, C, hC.compl.isOpen, hC.isOpen, hx, hy, disjoint_compl_left⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  match x, y, hxy with
  | .nat k, y, hxy =>
    exact key ⟨isClosed_singleton_nat k, isOpen_singleton_nat k⟩ rfl (Ne.symm hxy)
  | .path b hb, .nat k, hxy =>
    exact key' ⟨isClosed_singleton_nat k, isOpen_singleton_nat k⟩ hxy rfl
  | .path b hb, .path c hc, hxy =>
    have hbc : b ≠ c := fun h ↦ hxy (by subst h; rfl)
    by_cases h : b ⊆ c
    · obtain ⟨t, htc, htb⟩ := not_subset.1 fun h' ↦ hbc (h.antisymm h')
      exact key' ⟨isClosed_cone hT (hc.subset htc), isOpen_cone⟩ htb htc
    · obtain ⟨t, htb, htc⟩ := not_subset.1 h
      exact key ⟨isClosed_cone hT (hb.subset htb), isOpen_cone⟩ htb htc

end TopologyByExample.OpenProblems.Resolved.PathSpace

end
