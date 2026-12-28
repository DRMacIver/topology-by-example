/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeReflect
public import TopologyByExample.OpenProblems.Resolved.NormalCodeBoxes

/-!
# Patterns of labelled neighbourhoods

We retain all the tests on each root coordinate. This lets us use exact agreement of
rational intervals instead of choosing a common error bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- An indexed family of labelled neighbourhood assignments. -/
structure Family where
  /-- Points receiving neighbourhoods. -/
  A : Idx → Set Pt
  /-- Neighbourhood conditions. -/
  g : Idx → Pt → Box
  /-- The label which must vary between the selected points. -/
  label : Idx → Pt → Pt
  /-- Finiteness, also at unused arguments. -/
  fin : ∀ a x, (g a x).Finite

/-- A finite pattern. -/
abbrev Pattern := Idx × {R : Box // R.Finite}

/-- Keep only the tests in M. -/
def restrictBox (R : Box) (M : Set Idx) : Box := {p ∈ R | p.1 ∈ M}

/-- Parameter set of the pattern, including discrete values. -/
def params (p : Pattern) : Set Idx :=
  insert p.1 (dom p.2.val ∪ b '' {x | some x ∈ (fun u => u.2.2) '' p.2.val})

/-- A pattern has only finitely many parameters. -/
theorem params_fin (p : Pattern) : (params p).Finite := by
  have h := (p.2.property.image (fun u => u.2.2)).preimage
    (f := some) (fun _ _ _ _ h => Option.some.inj h)
  exact ((p.2.property.image _).union (h.image b)).insert _

/-- Countable sets of parameters support only countably many patterns. -/
theorem params_count (M : Set Idx) (hm : M.Countable) : {p | params p ⊆ M}.Countable := by
  have hc := ((hm.preimage b_inj).image some).insert none
  have hb := countable_ofPred_finite_subset
    (hm.prod ((countable_univ (α := ℚ × ℚ)).prod hc))
  let f (p : Pattern) := (p.1, p.2.val)
  have hf : Injective f := fun _ _ e => Prod.ext (Prod.mk.inj e).1
    (Subtype.ext (Prod.mk.inj e).2)
  refine ((hm.prod hb).preimage hf).mono ?_
  rintro ⟨a, R, hr⟩ h
  refine ⟨h (mem_insert _ _), hr, ?_⟩
  rintro ⟨i, j, v⟩ hu
  refine ⟨h (mem_insert_of_mem _ (Or.inl (mem_dom hu))), mem_univ _, ?_⟩
  cases v with
  | none => exact mem_insert _ _
  | some x =>
    have hx : b x ∈ M := h (mem_insert_of_mem _ (Or.inr ⟨x, ⟨_, hu, rfl⟩, rfl⟩))
    exact mem_insert_of_mem _ ⟨x, hx, rfl⟩

namespace Family

variable (F : Family)

/-- The neighbourhood agrees exactly on the root. -/
def matchRoot (p : Pattern) (x : Pt) : Prop :=
  x ∈ F.A p.1 ∧ restrictBox (F.g p.1 x) (dom p.2.val) = p.2.val

/-- Coordinates and labels to be chosen fresh. -/
def petal (p : Pattern) (x : Pt) : Set Idx :=
  insert (b (F.label p.1 x)) (dom (F.g p.1 x) \ dom p.2.val)

/-- Patterns that can be repeated disjointly over M. -/
def types (M : Set Idx) := {p | params p ⊆ M ∧ Spread (F.matchRoot p) (F.petal p)}

/-- A countable set reflecting every pattern with a new label. -/
def Reflects (M : Set Idx) : Prop :=
  ∀ a ∈ M, ∀ x ∈ F.A a, b (F.label a x) ∉ M →
    (∀ i t, (i, t) ∈ F.g a x → i ∈ M → ∀ u, t.2 = some u → b u ∈ M) →
    (a, ⟨restrictBox (F.g a x) M, (F.fin a x).subset (sep_subset _ _)⟩) ∈ F.types M

/-- Every countable seed is contained in a countable reflecting set. -/
theorem model (seed : Set Idx) (hs : seed.Countable) :
    ∃ M : Set Idx, M.Countable ∧ seed ⊆ M ∧ F.Reflects M := by
  obtain ⟨M, hm, hseed, h⟩ :=
    reflect params params_fin params_count F.matchRoot F.petal seed hs
  refine ⟨M, hm, hseed, ?_⟩
  intro a ha x hx hl hd
  let R := restrictBox (F.g a x) M
  let p : Pattern := (a, ⟨R, (F.fin a x).subset (sep_subset _ _)⟩)
  have hsub : dom R ⊆ M := by
    rintro _ ⟨_, ht, rfl⟩
    exact ht.2
  have hp : params p ⊆ M := by
    refine insert_subset ha (union_subset hsub ?_)
    rintro _ ⟨u, ⟨⟨i,t⟩, ht, e⟩, rfl⟩
    exact hd i t ht.1 ht.2 u e
  refine ⟨hp, h p hp ⟨x, ⟨hx, ?_⟩, ?_⟩⟩
  · ext t
    exact ⟨fun m => ⟨m.1, hsub m.2⟩, fun m => ⟨m.1, ⟨t, m, rfl⟩⟩⟩
  · apply disjoint_left.mpr
    rintro _ (rfl | ⟨⟨⟨i,t⟩, hi, rfl⟩, hn⟩) hi'
    · exact hl hi'
    · exact hn ⟨(i,t), ⟨hi, hi'⟩, rfl⟩

/-- Choose countably many copies of all types, encoding a prescribed input on each petal. -/
theorem pack (M : Set Idx) (hm : M.Countable) (input : Idx → Pt → Idx → Value) :
    ∃ C : Set Idx, C.Countable ∧ M ⊆ C ∧ ∃ v : Idx → Value,
      ∀ p ∈ F.types M, ∃ y : ℕ → Pt, Injective (F.label p.1 ∘ y) ∧
        ∀ n, F.matchRoot p (y n) ∧ ∀ i ∈ dom (F.g p.1 (y n)), i ∉ dom p.2.val →
          i ∈ C ∧ i ∉ M ∧ v i = input p.1 (y n) i := by
  classical
  have ht : (F.types M).Countable := (params_count M hm).mono fun _ h => h.1
  let := ht.to_subtype
  let P := ↥(F.types M) × ℕ
  let q (r : P) := r.1.val
  obtain ⟨f, hf, hd⟩ := scatter (P := P) (fun r => F.matchRoot (q r))
    (fun r => F.petal (q r))
    (fun _ _ => (((F.fin _ _).image Prod.fst).countable.mono sdiff_subset).insert _)
    (fun r => r.1.property.2) M hm
  let S (r : P) := F.petal (q r) (f r)
  let v (i : Idx) := if h : ∃ r, i ∈ S r then input (q h.choose).1 (f h.choose) i else (0, none)
  have hv (r : P) (i : Idx) (hi : i ∈ S r) : v i = input (q r).1 (f r) i := by
    unfold v
    split
    next h =>
      have he : h.choose = r := by
        by_contra hn
        exact disjoint_left.mp (hd hn) h.choose_spec hi
      rw [he]
    next h => exact (h ⟨r, hi⟩).elim
  have hs (r : P) : (S r).Countable :=
    (((F.fin _ _).image Prod.fst).countable.mono sdiff_subset).insert _
  refine ⟨M ∪ ⋃ r, S r, hm.union (countable_iUnion hs), subset_union_left, v, ?_⟩
  intro p hp
  let r (n : ℕ) : P := (⟨p, hp⟩, n)
  refine ⟨f ∘ r, ?_, fun n => ⟨(hf (r n)).1, ?_⟩⟩
  · intro n m e
    by_contra hne
    have hn : r n ≠ r m := fun h => hne (congrArg Prod.snd h)
    have h1 : b (F.label p.1 (f (r n))) ∈ S (r n) := mem_insert _ _
    have h2 : b (F.label p.1 (f (r m))) ∈ S (r m) := mem_insert _ _
    change F.label p.1 (f (r n)) = F.label p.1 (f (r m)) at e
    rw [e] at h1
    exact disjoint_left.mp (hd hn) h1 h2
  · intro i hi hn
    have he : i ∈ S (r n) := mem_insert_of_mem _ ⟨hi, hn⟩
    exact ⟨Or.inr (mem_iUnion.mpr ⟨r n, he⟩), disjoint_left.mp (hf (r n)).2 he, hv _ i he⟩

end Family

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
