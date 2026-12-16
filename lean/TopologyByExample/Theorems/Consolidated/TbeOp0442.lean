/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Spaces.MooreLSpace.Interface
import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
import TopologyByExample.Spaces.MooreLSpace.Space
import TopologyByExample.Theorems.Consolidated.TbeOp0326
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.Morita.LemmaG

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0442`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0442/Interface.lean
section _Consolidated_001

/-!
# The matrix coloring used on the family of squares

The parameter is recorded separately from the tuple. Both the parameters and
the entries of the selected tuples will be in the required order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo

/-- On arbitrarily high tuples, every prescribed finite matrix occurs between
two tuples with both their indices and their coordinates in increasing blocks. -/
def MatrixColor (c : Omega2 → Omega2 → ℕ) : Prop :=
  ∀ (k : ℕ) (S : Set Omega2) (a : Omega2 → Fin k → Omega2),
    (∀ ξ, ∃ α ∈ S, ξ < α ∧ ∀ i, ξ < a α i) →
    (∀ α ∈ S, Function.Injective (a α)) → ∀ H : Fin k → Fin k → ℕ,
    ∃ α ∈ S, ∃ β ∈ S, α < β ∧ (∀ i j, a α i < a β j) ∧
      ∀ i j, c (a α i) (a β j) = H i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_001

-- Source: TbeOp0442/Partition.lean
section _Consolidated_002

/-!
# Stationary partition and closure points at the second uncountable ordinal

Use the Ulam matrix to give each countable ordinal a stationary fiber among the
points of cofinality ℵ₁. Closure under a function is a diagonal club condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

/-- Intersecting with a club preserves stationarity on the second uncountable ordinal. -/
public theorem restrict_club {S C : Set Omega2} (hs : IsStationary S) (hc : IsClub C) :
    IsStationary (S ∩ C) := by
  intro U hu
  obtain ⟨x, hx, hxc, hxu⟩ := hs (IsClub.inter aleph0_lt_cof_omega2.ne' hc hu)
  exact ⟨x, ⟨hx, hxc⟩, hxu⟩

/-- The two presentations of the first uncountable ordinal have the same size. -/
public theorem mk_countable_ordinals : #Ω = ℵ₁ := by
  change Cardinal.mk (Ordinal.omega.{0} 1).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Fewer than ℵ₂ stationary tests suffice for the Ulam matrix. -/
private theorem stationary_fiber {S : Set Omega2} (hs : IsStationary S) (f : Omega2 → Omega1) :
    ∃ i, IsStationary (S ∩ f ⁻¹' {i}) := by
  apply (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne'
    (ι := Omega1) (by rw [lift_id, lift_id, mk_omega1, cof_omega2]; exact lt_succ _)).mp
  exact hs.mono fun x hx ↦ mem_iUnion.mpr ⟨f x, hx, rfl⟩

/-- Assign labels so that each countable ordinal occurs stationarily often on
the points of cofinality ℵ₁. -/
public theorem exists_stationary_labels :
    ∃ h : Omega2 → Ω, ∀ i, IsStationary (E ∩ h ⁻¹' {i}) := by
  classical
  let : Nonempty Omega1 := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'
  let f (x y : Omega2) := if h : x < y then code y ⟨x, h⟩ else Classical.arbitrary Omega1
  choose g hg using fun x ↦ stationary_fiber (restrict_club isStationary_E (isClub_Ioi x)) (f x)
  obtain ⟨k, hk⟩ := stationary_fiber isStationary_E g
  have hle : #Ω ≤ #↥(E ∩ g ⁻¹' {k}) := by
    refine le_trans ?_ (cof_le hk.isCofinal)
    rw [mk_countable_ordinals, cof_omega2]
    exact (lt_succ _).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  let b (i : Ω) : Omega2 := (e i).val
  let C (i) := (E ∩ Ioi (b i)) ∩ f (b i) ⁻¹' {k}
  have hu {y} {i j : Ω} (hi : y ∈ C i) (hj : y ∈ C j) : i = j := by
    have he : f (b i) y = f (b j) y :=
      (show f (b i) y = k from hi.2).trans (show f (b j) y = k from hj.2).symm
    have hi' : b i < y := hi.1.2
    have hj' : b j < y := hj.1.2
    simp only [f, dite_eq_left hi', dite_eq_left hj'] at he
    have hb := congrArg Subtype.val ((code y).injective he)
    exact e.injective (Subtype.ext hb)
  let label (y) := if h : ∃ i, y ∈ C i then h.choose else (⊥ : Ω)
  refine ⟨label, fun i ↦ ?_⟩
  have hi : IsStationary (C i) := by
    have hk' : g (b i) = k := (e i).property.2
    simpa only [hk', C] using hg (b i)
  apply hi.mono
  intro y hy
  have h : ∃ i, y ∈ C i := ⟨i, hy⟩
  refine ⟨hy.1.1, ?_⟩
  change label y = i
  rw [show label y = h.choose from dite_eq_left h]
  exact hu h.choose_spec hy

/-- The closure points of any ordinal function form a club. -/
public theorem isClub_closed_under (f : Omega2 → Omega2) :
    IsClub {δ | ∀ ξ < δ, f ξ < δ} :=
  IsClub.diag (f := fun ξ ↦ Ioi (f ξ)) aleph0_lt_cof_omega2.ne' (fun _ ↦ isClub_Ioi _)

/-- A family indexed by countable ordinals has a strict upper bound below ω₂. -/
public theorem exists_omega2_bound (f : Ω → Omega2) :
    ∃ b, ∀ i, f i < b := by
  by_contra! h
  have hc : IsCofinal (range f) := by
    intro x
    obtain ⟨i, hi⟩ := h x
    exact ⟨f i, mem_range_self _, hi⟩
  have hle := (cof_le hc).trans mk_range_le
  rw [cof_omega2, mk_countable_ordinals] at hle
  exact (lt_succ _).not_ge hle

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end _Consolidated_002

-- Source: TbeOp0442/Diagonal.lean
section _Consolidated_003

/-!
# A diagonal coloring on the countable ordinals

We use the finite block oscillation theorem from TBE-OP-0326.
See J. T. Moore, *A solution to the L space problem*, J. Amer. Math. Soc.
19 (2006), 717–736, Theorem 4.3 in the author's manuscript
(https://pi.math.cornell.edu/~justin/Ftp/Lspace.pdf).
In each column a countable palette suffices to code all earlier ordinals.
Only paired entries of the two blocks have to realize the requested color.
Thus a single frequency for each row suffices, regardless of block size.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open MooreLSpace

/-- Diagonal entries between two sufficiently high tuples can all have any one
prescribed color. The positions need not enumerate the tuple in increasing order. -/
public theorem exists_diagonal :
    ∃ d : Ω → Ω → Ω, ∀ (k : ℕ) (A : Set (Fin k → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ a ∈ A, Function.Injective a) →
      ∀ γ, ∃ a ∈ A, ∃ b ∈ A, (∀ i j, a i < b j) ∧ ∀ i, d (a i) (b i) = γ := by
  classical
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  obtain ⟨o, ho⟩ := TbeOp0326.exists_blockOsc
  obtain ⟨U, hU, hopen, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint UnitAddCircle
  choose e he using fun β : Ω ↦ (OmegaOne.countable_Iic β).exists_eq_range nonempty_Iic
  let tag (x : UnitAddCircle) := if h : ∃ n, x ∈ U n then h.choose else 0
  have htag {n : ℕ} {x : UnitAddCircle} (hx : x ∈ U n) : tag x = n := by
    have h : ∃ t, x ∈ U t := ⟨n, hx⟩
    rw [show tag x = h.choose from dite_eq_left h]
    exact hd.eq (not_disjoint_iff.mpr ⟨x, h.choose_spec, hx⟩)
  refine ⟨fun α β ↦ e β (tag (o α β • z α)), ?_⟩
  intro k A hA hinj γ
  choose b hb hgt using fun ξ ↦ hA (max γ ξ)
  have aux (ξ : Ω) (i : Fin k) : ∃ m, e (b ξ i) m = γ := by
    change γ ∈ range (e (b ξ i))
    rw [← he]
    exact (le_max_left _ _).trans (hgt ξ i).le
  choose t ht using aux
  obtain ⟨v, hv⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ t
  let B := b '' (univ ∩ t ⁻¹' {v})
  have hB (ξ : Ω) : ∃ a ∈ B, ∀ i, ξ < a i := by
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hv ξ
    exact ⟨b η, ⟨η, hη, rfl⟩, fun i ↦ hlt.trans_le ((le_max_right _ _).trans (hgt η i).le)⟩
  let V := Set.pi univ (fun i ↦ U (v i))
  have hV : IsOpen V := isOpen_set_pi (Set.toFinite _) fun _ _ ↦ hopen _
  have hn : V.Nonempty := ⟨fun i ↦ (hU (v i)).nonempty.choose,
    fun i _ ↦ (hU (v i)).nonempty.choose_spec⟩
  choose N hN using fun ξ ↦ uniformKronecker k (z ∘ b ξ)
    (hz.comp _ (hinj _ (hb ξ))) V hV hn
  obtain ⟨n, h⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ N
  have hC (ξ : Ω) : ∃ a ∈ b '' (univ ∩ N ⁻¹' {n}), ∀ i, ξ < a i := by
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp h ξ
    exact ⟨b η, ⟨η, hη, rfl⟩, fun i ↦ hlt.trans_le ((le_max_right _ _).trans (hgt η i).le)⟩
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, a, ha, hlt, hs⟩ := ho k k _ _ hC hB n
  obtain ⟨m, hm, hmem⟩ := hN ξ fun i ↦ o (b ξ i) (a 0 i) • z (b ξ i)
  rw [show N ξ = n from hξ.2] at hm
  let r : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨η, hη, heq⟩ := ha r
  refine ⟨b ξ, hb ξ, a r, heq ▸ hb η, fun i j ↦ hlt i j r, fun i ↦ ?_⟩
  change e (a r i) (tag (o (b ξ i) (a r i) • z (b ξ i))) = γ
  have hmi : o (b ξ i) (a 0 i) • z (b ξ i) + r.val • z (b ξ i) ∈ U (v i) :=
    hmem i (mem_univ _)
  rw [hs, add_smul, htag hmi, ← heq, ← show t η = v from hη.2]
  exact ht η i

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end _Consolidated_003

-- Source: TbeOp0442/Walks.lean
section _Consolidated_004

/-!
# Labels along minimal walks

The walk is the one used for the Dowker space of size ℵ₂. In place of counting
its steps we collect the labels of its vertices, omitting the final vertex.
For a finite block of starting points there is a common cutoff for factoring
the walks through a given point of cofinality ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

noncomputable section

/-- The finite collection of labels on the walk from the second argument down
to the first, excluding the endpoint. -/
def labels (h : Omega2 → Ω) (x : Omega2) : Omega2 → Finset Ω :=
  wellFounded_lt.fix fun y rec ↦
    if lt : x < y then insert (h y) (rec (nxt x y) (nxt_lt lt)) else ∅

variable (h : Omega2 → Ω)

private theorem labels_step {x y : Omega2} (lt : x < y) :
    labels h x y = insert (h y) (labels h x (nxt x y)) := by
  rw [labels, WellFounded.fix_eq, dite_eq_left lt]

/-- Every nontrivial walk records its initial label. -/
theorem label_start {x y : Omega2} (lt : x < y) : h y ∈ labels h x y := by
  rw [labels_step h lt]
  exact Finset.mem_insert_self _ _

private theorem labels_factor {δ : Omega2} (hδ : δ ∈ E) (y : Omega2) (hy : δ ≤ y) :
    ∃ γ < δ, ∀ x, γ < x → x < δ →
      labels h x y = labels h x δ ∪ labels h δ y := by
  induction y using WellFoundedLT.induction with
  | _ y ih =>
  rcases hy.eq_or_lt with rfl | lt
  · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hδ
    have he : labels h δ δ = ∅ := by
      rw [labels, WellFounded.fix_eq, dite_eq_right (lt_irrefl _)]
    exact ⟨γ, hγ, fun x _ _ ↦ by rw [he, Finset.union_empty]⟩
  obtain ⟨s, hs, hs'⟩ := nxt_stable hδ lt
  obtain ⟨t, ht, ht'⟩ := ih _ (nxt_lt lt) (le_nxt lt)
  refine ⟨max s t, max_lt hs ht, fun x hx hx' ↦ ?_⟩
  rw [labels_step h (hx'.trans lt), labels_step h lt,
    hs' x ((le_max_left _ _).trans_lt hx) hx'.le, ht' x ((le_max_right _ _).trans_lt hx) hx']
  ext
  simp

/-- Split every walk from a finite block at a common point of uncountable
cofinality, for all endpoints sufficiently close to it from below. -/
theorem labels_cutoff {δ : Omega2} (hδ : δ ∈ E) (B : Finset Omega2)
    (hb : ∀ y ∈ B, δ < y) :
    ∃ θ < δ, ∀ x, θ < x → x < δ → ∀ y ∈ B,
      labels h x y = labels h x δ ∪ labels h δ y := by
  choose f hf hf' using fun y : B ↦ labels_factor h hδ y.val (hb _ y.property).le
  obtain ⟨θ, ht, ht'⟩ := exists_bound_of_mem_E hδ (countable_range f)
    (by rintro _ ⟨y, rfl⟩; exact hf y)
  refine ⟨θ, ht, fun x hx hx' y hy ↦ ?_⟩
  exact hf' ⟨y, hy⟩ x ((ht' _ (mem_range_self _)).trans hx) hx'

/-- The union of the labels for each choice of lower and upper endpoint. -/
def blockLabels (A B : Finset Omega2) : Finset Ω :=
  A.biUnion fun x ↦ B.biUnion (labels h x)

/-- Every walk between the given blocks contributes all its labels. -/
theorem labels_sub {A B : Finset Omega2} {x y} (hx : x ∈ A) (hy : y ∈ B) :
    labels h x y ⊆ blockLabels h A B :=
  fun _ hz ↦ Finset.mem_biUnion.mpr ⟨x, hx, Finset.mem_biUnion.mpr ⟨y, hy, hz⟩⟩

end
end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end
end _Consolidated_004

-- Source: TbeOp0442/Finite.lean
section _Consolidated_005

/-!
# A coloring of finite subsets of the countable ordinals

Following the close-pair argument in §1 of Shelah, *Colouring and
non-productivity of ℵ₂-c.c.*, use a Cantor-space injection to select a pair
with longest common prefix. After thinning a Δ-system the selected pair
must lie in matching positions in two petals, where the diagonal coloring applies.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open MooreLSpace

private theorem not_bdd_iff {S : Set Ω} : ¬BddAbove S ↔ ℵ₁ ≤ #S := by
  rw [not_bddAbove_iff_not_countable, aleph_one_le_iff, ← not_le,
    le_aleph0_iff_set_countable]

private theorem exists_closest (z : Ω ↪ (ℕ → Bool)) :
    ∃ p : Finset Ω → Ω × Ω, ∀ (s : Finset Ω) (r : ℕ),
      (∃ x ∈ s, ∃ y ∈ s, x < y ∧ ∀ i : Fin r, z x i = z y i) →
      (p s).1 ∈ s ∧ (p s).2 ∈ s ∧ (p s).1 < (p s).2 ∧
        ∀ i : Fin r, z (p s).1 i = z (p s).2 i := by
  classical
  let t (s : Finset Ω) := (s ×ˢ s).filter (fun q ↦ q.1 < q.2)
  let n (q : Ω × Ω) := if h : ∃ i, z q.1 i ≠ z q.2 i then Nat.find h else 0
  have hn (x y : Ω) (h : x < y) (r : ℕ) :
      r ≤ n (x, y) ↔ ∀ i : Fin r, z x i = z y i := by
    have hex : ∃ i, z x i ≠ z y i := Function.ne_iff.mp (z.injective.ne h.ne)
    change r ≤ (if h : ∃ i, z x i ≠ z y i then Nat.find h else 0) ↔ _
    rw [dite_eq_left hex]
    constructor
    · intro hr i
      exact not_not.mp (Nat.find_min hex (i.isLt.trans_le hr))
    · intro ha
      exact le_of_not_gt fun ht ↦ Nat.find_spec hex (ha ⟨_, ht⟩)
  have aux (s : Finset Ω) : ∃ a, (t s).Nonempty → a ∈ t s ∧ ∀ b ∈ t s, n b ≤ n a := by
    by_cases h : (t s).Nonempty
    · obtain ⟨a, ha⟩ := Finset.exists_max_image (t s) n h
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨(⊥, ⊥), fun h' ↦ (h h').elim⟩
  choose p hp using aux
  refine ⟨p, ?_⟩
  rintro s r ⟨x, hx, y, hy, hxy, heq⟩
  have ht : (x, y) ∈ t s := Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨hx, hy⟩, hxy⟩
  obtain ⟨hm, hmax⟩ := hp s ⟨_, ht⟩
  obtain ⟨hmem, hlt⟩ := Finset.mem_filter.mp hm
  exact ⟨(Finset.mem_product.mp hmem).1, (Finset.mem_product.mp hmem).2, hlt,
    (hn _ _ hlt _).mp (((hn x y hxy r).mpr heq).trans (hmax _ ht))⟩

private theorem exists_separating (z : Ω ↪ (ℕ → Bool)) (s : Finset Ω) :
    ∃ r : ℕ, (s : Set Ω).InjOn (fun x (i : Fin r) ↦ z x i) := by
  classical
  have aux (q : Ω × Ω) : ∃ n : ℕ, q.1 ≠ q.2 → z q.1 n ≠ z q.2 n := by
    by_cases h : q.1 = q.2
    · exact ⟨0, fun h' ↦ (h' h).elim⟩
    obtain ⟨n, hn⟩ := Function.ne_iff.mp (z.injective.ne h)
    exact ⟨n, fun _ ↦ hn⟩
  choose f hf using aux
  refine ⟨(s ×ˢ s).sup f + 1, ?_⟩
  intro x hx y hy heq
  have h := Finset.le_sup (f := f) (Finset.mem_product.mpr ⟨hx, hy⟩ : (x, y) ∈ s ×ˢ s)
  exact by_contra fun hn ↦ hf (x, y) hn (congrFun heq ⟨_, Nat.lt_succ_of_le h⟩)

private theorem high_petals {S : Set Ω} (hS : ¬BddAbove S)
    {G : Ω → Finset Ω} (hd : S.Pairwise fun i j ↦ Disjoint (G i) (G j)) (γ : Ω) :
    ∃ ξ ∈ S, ∀ x ∈ G ξ, γ < x := by
  by_contra! h
  apply not_bddAbove_iff_not_countable.mp hS
  refine ((OmegaOne.countable_Iic γ).biUnion fun x _ ↦
    (show {i | i ∈ S ∧ x ∈ G i}.Subsingleton from
      fun _ hi _ hj ↦ by_contra fun hne ↦
        Finset.disjoint_left.mp (hd hi.1 hj.1 hne) hi.2 hj.2).countable).mono ?_
  intro i hi
  obtain ⟨x, hx, hle⟩ := h i hi
  exact mem_biUnion (x := x) hle ⟨hi, hx⟩

private theorem matching {k : ℕ} {α : Type} {F G : Finset Ω} {P Q : Fin k → Ω} {u : Ω → α}
    (hf : (F : Set Ω).InjOn u) (hg : (G : Set Ω).InjOn u)
    (hp : ∀ i, P i ∈ F) (hq : ∀ i, Q i ∈ G)
    (hu : ∀ i, u (P i) = u (Q i)) (hlt : ∀ i j, P i < Q j)
    (hcover : ∀ x ∈ F, x ∉ G → ∃ i, P i = x)
    (hcover' : ∀ x ∈ G, x ∉ F → ∃ i, Q i = x)
    {x y : Ω} (hx : x ∈ F ∪ G) (hy : y ∈ F ∪ G) (hxy : x < y) (he : u x = u y) :
    ∃ i, P i = x ∧ Q i = y := by
  rcases Finset.mem_union.mp hx with hx | hx
  · have hny : y ∉ F := fun h ↦ hxy.ne (hf hx h he)
    have hy' := (Finset.mem_union.mp hy).resolve_left hny
    obtain ⟨i, rfl⟩ := hcover' y hy' hny
    exact ⟨i, hf (hp i) hx ((hu i).trans he.symm), rfl⟩
  · have hny : y ∉ G := fun h ↦ hxy.ne (hg hx h he)
    have hy' := (Finset.mem_union.mp hy).resolve_right hny
    obtain ⟨i, rfl⟩ := hcover y hy' hny
    have h := hg hx (hq i) (he.trans (hu i))
    exact (hxy.not_ge (h.symm ▸ (hlt i i).le)).elim

/-- Given finite sets indexed by their distinguished elements, one can force
a single color on every subset of a pair's union containing both indices. -/
public theorem exists_finite_color :
    ∃ c : Finset Ω → Ω, ∀ F : Ω → Finset Ω, (∀ i, i ∈ F i) → ∀ γ,
      ∃ i j, i < j ∧ ∀ t, t ⊆ F i ∪ F j → i ∈ t → j ∈ t → c t = γ := by
  classical
  obtain ⟨z⟩ : Nonempty (Ω ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, ← Cardinal.power_def, Cardinal.mk_bool,
      Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨p, hp⟩ := exists_closest z
  obtain ⟨d, hd⟩ := exists_diagonal
  refine ⟨fun t ↦ d (p t).1 (p t).2, ?_⟩
  intro F hF γ
  obtain ⟨S, -, hS, R, hr, hD⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one
      (not_bdd_iff.mp not_bddAbove_univ) F
  let G (i : Ω) := F i \ R
  let T := S \ (R : Set Ω)
  have hT : ¬BddAbove T := not_bddAbove_diff (not_bdd_iff.mpr hS) R.finite_toSet.countable
  choose r hr' using fun i ↦ exists_separating z (F i)
  obtain ⟨k, hK⟩ := exists_not_bddAbove_fiber hT fun i ↦ (G i).card
  let a (i : Ω) (j : Fin k) :=
    if h : (G i).card = k then (G i).orderEmbOfFin h j else (⊥ : Ω)
  have ha (i : Ω) (h : (G i).card = k) :
      Function.Injective (a i) ∧ ∀ x, x ∈ G i ↔ ∃ j, a i j = x := by
    have e : a i = (G i).orderEmbOfFin h := funext fun j ↦ dite_eq_left h
    rw [e]
    refine ⟨(G i).orderEmbOfFin h |>.injective, fun x ↦ ?_⟩
    rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]
    rfl
  obtain ⟨m, hM⟩ := exists_not_bddAbove_fiber hK r
  let u (i : Ω) (n : Fin m) := z i n
  let v (i : Ω) := (u i, u ∘ a i)
  obtain ⟨w, hw⟩ := exists_not_bddAbove_fiber hM v
  let W := ((T ∩ (fun i ↦ (G i).card) ⁻¹' {k}) ∩ r ⁻¹' {m}) ∩ v ⁻¹' {w}
  have hWS : W ⊆ S := fun _ h ↦ h.1.1.1.1
  have hw' (i) (hi : i ∈ W) := ha i hi.1.1.2
  have hmem (i) (hi : i ∈ W) (j) : a i j ∈ G i := ((hw' i hi).2 _).mpr ⟨j, rfl⟩
  have hA (δ : Ω) : ∃ b ∈ a '' W, ∀ j, δ < b j := by
    obtain ⟨i, hi, hx⟩ := high_petals hw (G := G) (hD.mono hWS) δ
    exact ⟨a i, ⟨i, hi, rfl⟩, fun j ↦ hx _ (hmem i hi j)⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, _, ⟨j, hj, rfl⟩, hlt, he⟩ :=
    hd k _ hA (by rintro _ ⟨i, hi, rfl⟩; exact (hw' i hi).1) γ
  have hij : i < j := by
    obtain ⟨l, hl⟩ := ((hw' i hi).2 i).mp (Finset.mem_sdiff.mpr ⟨hF i, hi.1.1.1.2⟩)
    obtain ⟨l', hl'⟩ := ((hw' j hj).2 j).mp (Finset.mem_sdiff.mpr ⟨hF j, hj.1.1.1.2⟩)
    exact hl ▸ hl' ▸ hlt l l'
  have hv : v i = v j := (show v i = w from hi.2).trans (show v j = w from hj.2).symm
  have inj (x) (hx : x ∈ W) : (F x : Set Ω).InjOn u := by
    have ex : r x = m := hx.1.2
    intro a ha b hb hab
    apply hr' x ha hb
    funext j
    exact congrFun hab (Fin.cast ex j)
  have cover (x y) (hx : x ∈ W) (hy : y ∈ W) (z) (hz : z ∈ F x) (hz' : z ∉ F y) :
      ∃ l, a x l = z :=
    ((hw' x hx).2 _).mp (Finset.mem_sdiff.mpr ⟨hz, fun h ↦ hz' (hr _ (hWS hy) h)⟩)
  refine ⟨i, j, hij, ?_⟩
  intro t ht hit hjt
  obtain ⟨hx, hy, hxy, heq⟩ := hp t m ⟨i, hit, j, hjt, hij, congrFun (congrArg Prod.fst hv)⟩
  obtain ⟨l, hx', hy'⟩ := matching (P := a i) (Q := a j) (inj _ hi) (inj _ hj)
    (fun l ↦ (Finset.mem_sdiff.mp (hmem i hi l)).1)
    (fun l ↦ (Finset.mem_sdiff.mp (hmem j hj l)).1)
    (congrFun (congrArg Prod.snd hv)) hlt (cover _ _ hi hj) (cover _ _ hj hi)
    (ht hx) (ht hy) hxy (funext heq)
  change d (p t).1 (p t).2 = γ
  rw [← hx', ← hy']
  exact he l

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end _Consolidated_005

-- Source: TbeOp0442/Blocks.lean
section _Consolidated_006

/-!
# Constant colors on pairs of finite blocks

Following the walk argument of §1 of Shelah's *Colouring and non-productivity
of ℵ₂-c.c.*, split walks at a common point δ of cofinality ℵ₁. Each label i
occurs on all upper walks for one block above δ and all lower walks for one
block below δ. Lower blocks are chosen sufficiently close to δ to allow
factoring from every earlier upper block. The finite-set coloring then applies
to all pairs of endpoints between two selected blocks simultaneously.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

variable {R : Finset Omega2 → Prop} {h : Omega2 → Ω}

private def Rich (R : Finset Omega2 → Prop) (δ : Omega2) : Prop :=
  ∀ ξ < δ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y ∧ y < δ

private theorem club_rich (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) :
    ∃ C, IsClub C ∧ ∀ δ ∈ C, Rich R δ := by
  choose B hb hlt using high
  choose f hf using fun ξ ↦ exists_gt_of_countable (B ξ).finite_toSet.countable
  refine ⟨_, isClub_closed_under f, ?_⟩
  intro δ hδ ξ hξ
  exact ⟨B ξ, hb ξ, fun y hy ↦ ⟨hlt ξ y hy, (hf ξ y hy).trans (hδ ξ hξ)⟩⟩

/-- At the points of a stationary set one can choose blocks that have a
common lower cutoff for seeing the distinguished label. -/
private theorem good_points (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (i : Ω) (hs : IsStationary (E ∩ h ⁻¹' {i})) :
    ∃ θ, ∀ ξ, ∃ η, ξ < η ∧ η ∈ E ∧ h η = i ∧ Rich R η ∧
      ∃ B, R B ∧ ∀ y ∈ B, η < y ∧ ∀ x, θ < x → x < η → i ∈ labels h x y := by
  classical
  obtain ⟨C, hc, hr⟩ := club_rich high
  let S := (E ∩ h ⁻¹' {i}) ∩ C
  have hs' : IsStationary S := restrict_club hs hc
  choose B hb hlt using high
  choose! f hf hf' using fun η (hη : η ∈ S) ↦ labels_cutoff h hη.1.1 (B η) (hlt η)
  obtain ⟨θ, ht⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne' hs' hf
  refine ⟨θ, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ'⟩ := exists_gt ξ
  obtain ⟨η, ⟨hη, he⟩, hle⟩ := ht.isCofinal ξ'
  have hi : h η = i := hη.1.2
  refine ⟨η, hξ'.trans_le hle, hη.1.1, hi, hr η hη.2, B η, hb η,
    fun y hy ↦ ⟨hlt η y hy, fun x hx hx' ↦ ?_⟩⟩
  rw [hf' η hη x ((show f η = θ from he).trans_lt hx) hx' y hy]
  exact Finset.mem_union_left _ (hi ▸ label_start h hx')

/-- Directions for the walks on either side of a fixed splitting point. -/
private theorem split_point (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (hs : ∀ i, IsStationary (E ∩ h ⁻¹' {i})) :
    ∃ δ ∈ E, (∀ i : Ω, ∃ B, R B ∧ ∀ y ∈ B, δ < y ∧ i ∈ labels h δ y) ∧
      ∀ (j : Ω) ξ, ξ < δ → ∃ A, R A ∧ ∀ x ∈ A, ξ < x ∧ x < δ ∧ j ∈ labels h x δ := by
  choose θ g hg he hi hr hh using fun i ↦ good_points high i (hs i)
  obtain ⟨b, hb⟩ := exists_omega2_bound θ
  have hc : IsClub (⋂ i, {δ | ∀ ξ < δ, g i ξ < δ}) := by
    refine IsClub.iInter aleph0_lt_cof_omega2.ne' ?_ (fun _ ↦ isClub_closed_under _)
    rw [lift_id, lift_id, mk_countable_ordinals, cof_omega2]
    exact lt_succ _
  obtain ⟨δ, hδ, hcl, hδb⟩ := isStationary_E (hc.inter_Ioi b)
  refine ⟨δ, hδ, fun i ↦ ?_, fun j ξ hξ ↦ ?_⟩
  · obtain ⟨B, hB, hB'⟩ := hh i δ
    exact ⟨B, hB, fun y hy ↦ ⟨(hg i δ).trans (hB' y hy).1,
      (hB' y hy).2 δ ((hb i).trans hδb) (hg i δ)⟩⟩
  · have hζ : g j ξ < δ := mem_iInter.mp hcl j ξ hξ
    obtain ⟨s, hs', hcut⟩ := labels_cutoff h (he j ξ) {δ} (by simpa)
    obtain ⟨A, hA, ha⟩ := hr j ξ (max ξ s) (max_lt (hg j ξ) hs')
    refine ⟨A, hA, fun x hx ↦ ?_⟩
    obtain ⟨hl, hu⟩ := ha x hx
    refine ⟨(le_max_left _ _).trans_lt hl, hu.trans hζ, ?_⟩
    rw [hcut x ((le_max_right _ _).trans_lt hl) hu δ (Finset.mem_singleton_self _)]
    have hz := label_start h hu
    rw [hi j ξ] at hz
    exact Finset.mem_union_left _ hz

/-- A coloring with ℵ₁ colors realizing any requested constant between two
ordered blocks. The family of blocks need only be arbitrarily high. -/
public theorem exists_block_color :
    ∃ c : Omega2 → Omega2 → Ω, ∀ R : Finset Omega2 → Prop,
      (∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) → ∀ γ, ∃ A B, R A ∧ R B ∧
        ∀ x ∈ A, ∀ y ∈ B, x < y ∧ c x y = γ := by
  classical
  obtain ⟨h, hs⟩ := exists_stationary_labels
  obtain ⟨c, hc⟩ := exists_finite_color
  refine ⟨fun x y ↦ c (labels h x y), ?_⟩
  intro R high γ
  obtain ⟨δ, hδ, up, down⟩ := split_point high hs
  choose B hb hy using up
  choose μ hμ hcut using fun i ↦ labels_cutoff h hδ (B i) (fun y h ↦ (hy i y h).1)
  have low (j : Ω) : ∃ A, R A ∧ ∀ x ∈ A, x < δ ∧ j ∈ labels h x δ ∧
      ∀ i < j, μ i < x := by
    obtain ⟨ξ, hξ, he⟩ := exists_bound_of_mem_E hδ ((OmegaOne.countable_Iio j).image μ)
      (by rintro _ ⟨i, -, rfl⟩; exact hμ i)
    obtain ⟨A, ha, hx⟩ := down j ξ hξ
    exact ⟨A, ha, fun x h ↦ ⟨(hx x h).2.1, (hx x h).2.2,
      fun i hi ↦ (he _ ⟨i, hi, rfl⟩).trans (hx x h).1⟩⟩
  choose A ha hx using low
  let F (i : Ω) := insert i (blockLabels h (A i) {δ} ∪ blockLabels h {δ} (B i))
  obtain ⟨i, j, hij, hp⟩ := hc F (fun _ ↦ Finset.mem_insert_self _ _) γ
  refine ⟨A j, B i, ha j, hb i, ?_⟩
  intro x hax y hby
  obtain ⟨hl, hj, hμx⟩ := hx j x hax
  obtain ⟨hu, hi⟩ := hy i y hby
  refine ⟨hl.trans hu, hp _ ?_ ?_ ?_⟩ <;> rw [hcut i x (hμx i hij) hl y hby]
  · intro a hm
    rcases Finset.mem_union.mp hm with hz | hz
    · exact Finset.mem_union_right _ (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (labels_sub h hax (Finset.mem_singleton_self δ) hz)))
    · exact Finset.mem_union_left _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
        (labels_sub h (Finset.mem_singleton_self δ) hby hz)))
  · exact Finset.mem_union_right _ hi
  · exact Finset.mem_union_left _ hj

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end _Consolidated_006

-- Source: TbeOp0442/Matrix.lean
section _Consolidated_007

/-!
# Matrix coloring at the second uncountable ordinal

Embed the ordinals in a Boolean cube with ℵ₁ coordinates. For each tuple,
finitely many bits distinguish its entries. Code the chosen coordinates and
a table of outputs on pairs of bit strings by a countable ordinal. The
constant-block coloring then realizes every finite matrix of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

/-- Coordinate sets equipped with countably many choices of payload for each set. -/
private theorem small_sigma (D : Finset Ω → Type) [∀ s, Countable (D s)] :
    #(Σ s : Finset Ω, D s) ≤ #Ω := by
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le (aleph0_le_mk _)
    (mk_finset_of_infinite Ω).le ?_)
  exact ciSup_le' fun _ ↦ mk_le_aleph0.trans (aleph0_le_mk _)

private abbrev Table := Σ s : Finset Ω, ((↥s → Bool) × (↥s → Bool) → ℕ)

private abbrev Scheme (k : ℕ) := Σ s : Finset Ω, (Fin k → ↥s → Bool)

private def bits (z : Omega2 ↪ (Ω → Bool)) (s : Finset Ω) (x : Omega2) (t : s) :=
  z x t.val

private theorem scheme_exists (z : Omega2 ↪ (Ω → Bool)) {k : ℕ} (a : Fin k → Omega2)
    (ha : Function.Injective a) :
    ∃ q : Scheme k, Function.Injective q.2 ∧ ∀ i, bits z q.1 (a i) = q.2 i := by
  classical
  have aux (p : Fin k × Fin k) : ∃ t : Ω, p.1 ≠ p.2 → z (a p.1) t ≠ z (a p.2) t := by
    by_cases h : p.1 = p.2
    · exact ⟨⊥, fun hn ↦ (hn h).elim⟩
    obtain ⟨t, ht⟩ := Function.ne_iff.mp (z.injective.ne (ha.ne h))
    exact ⟨t, fun _ ↦ ht⟩
  choose f hf using aux
  let s := Finset.univ.image f
  refine ⟨⟨s, bits z s ∘ a⟩, ?_, fun _ ↦ rfl⟩
  intro i j h
  by_contra hn
  exact hf (i, j) hn (congrFun h ⟨_, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩)

private theorem high_fiber {D : Type} (hD : #D ≤ #Ω) (f : Omega2 → D) :
    ∃ q, ∀ ξ, ∃ η, ξ < η ∧ f η = q := by
  have lt : lift.{0} #D < lift.{0} (cof Omega2) := by
    rw [lift_id, lift_id, cof_omega2]
    exact hD.trans_lt (by rw [mk_countable_ordinals]; exact lt_succ _)
  have hs : IsStationary (⋃ q, f ⁻¹' {q}) :=
    IsStationary.univ.mono fun x _ ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  obtain ⟨q, hq⟩ := (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne' lt).mp hs
  refine ⟨q, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ⟩ := exists_gt ξ
  obtain ⟨η, he, hη⟩ := hq.isCofinal ξ'
  exact ⟨η, hξ.trans_le hη, he⟩

/-- The finite matrix coloring on the second uncountable ordinal. -/
public theorem exists_matrixColor : ∃ c, MatrixColor c := by
  classical
  obtain ⟨z⟩ : Nonempty (Omega2 ↪ (Ω → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_omega2, ← Cardinal.power_def, mk_bool, mk_countable_ordinals]
    exact succ_le_of_lt (cantor _)
  obtain ⟨g, hg⟩ := exists_block_color
  obtain ⟨e⟩ : Nonempty (Table ↪ Ω) :=
    (Cardinal.le_def _ _).mp (small_sigma fun s ↦ (↥s → Bool) × (↥s → Bool) → ℕ)
  have : Nonempty Table := ⟨⟨∅, fun _ ↦ 0⟩⟩
  let val (t : Table) (x y : Omega2) := t.2 (bits z t.1 x, bits z t.1 y)
  refine ⟨fun x y ↦ val (Function.invFun e (g x y)) x y, ?_⟩
  intro k S a high inj H
  choose b hb hξ ht using high
  choose q hq hbits using fun ξ ↦ scheme_exists z (a (b ξ)) (inj _ (hb ξ))
  obtain ⟨⟨s, u⟩, hu⟩ := high_fiber (small_sigma fun s ↦ Fin k → ↥s → Bool) q
  have spec (ξ) (he : q ξ = ⟨s, u⟩) : Function.Injective u ∧
      ∀ i, bits z s (a (b ξ) i) = u i := by
    have h : Function.Injective (q ξ).2 ∧ ∀ i, bits z (q ξ).1 (a (b ξ) i) = (q ξ).2 i :=
      ⟨hq ξ, hbits ξ⟩
    rw [he] at h
    exact h
  obtain ⟨ξ, -, he⟩ := hu (Classical.arbitrary _)
  have hinj := (spec ξ he).1
  let w (p : Fin k × Fin k) := (u p.1, u p.2)
  have hw : Function.Injective w := fun _ _ h ↦
    Prod.ext (hinj (congrArg Prod.fst h)) (hinj (congrArg Prod.snd h))
  let t : Table := ⟨s, Function.extend w (Function.uncurry H) (fun _ ↦ 0)⟩
  let R (B : Finset Omega2) := ∃ ξ, q ξ = ⟨s, u⟩ ∧ b ξ ∈ B ∧ ∀ i, a (b ξ) i ∈ B
  have hR (ξ) : ∃ B, R B ∧ ∀ y ∈ B, ξ < y := by
    obtain ⟨η, hη, huη⟩ := hu ξ
    refine ⟨insert (b η) (Finset.univ.image (a (b η))), ⟨η, huη, by simp,
      fun i ↦ Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ i))⟩, ?_⟩
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hη.trans (hξ η)
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy
    exact hη.trans (ht η i)
  obtain ⟨A, B, ⟨α, hα, ha, ha'⟩, ⟨β, hβ, hb', hb''⟩, hG⟩ := hg R hR (e t)
  refine ⟨b α, hb α, b β, hb β, (hG _ ha _ hb').1,
    fun i j ↦ (hG _ (ha' i) _ (hb'' j)).1, fun i j ↦ ?_⟩
  change val (Function.invFun e (g _ _)) (a (b α) i) (a (b β) j) = H i j
  rw [(hG _ (ha' i) _ (hb'' j)).2, Function.leftInverse_invFun e.injective t]
  change t.2 (bits z s (a (b α) i), bits z s (a (b β) j)) = H i j
  rw [(spec α hα).2, (spec β hβ).2]
  exact hw.extend_apply (Function.uncurry H) (fun _ ↦ 0) (i, j)

end TopologyByExample.OpenProblems.Solutions.TbeOp0442

end _Consolidated_007
