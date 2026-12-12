/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Diagonal
import TopologyByExample.Theorems.Morita.LemmaG
import TopologyByExample.Spaces.MooreLSpace.Space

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
