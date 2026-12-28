/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Prod

/-!
# Finite symmetric systems

A model system is a family of elements with a level, a membership relation and isomorphisms
between certain elements of the same level. The example is given by the countable submodels of a
fixed structure, each together with a countable ordinal; the level of a submodel is the least
countable ordinal which does not belong to it.

A finite system is a finite set of elements in which elements of the same level are isomorphic and
each element belongs to an element of each higher level which occurs. It is symmetric if it is
closed under the isomorphisms between its elements. We prove the finite combinatorics needed for
the poset of symmetric systems.

* `IsSystem.exists_symmetric`: every finite system is contained in a symmetric one with the same
  levels.
* `Below.trans`: the order between systems is transitive.
* `IsCondition.exists_amalgam`: a condition and an extension of its part in one of its elements have
  a common extension.
* `IsCondition.exists_double`: a condition and its image under an isomorphism have a common
  extension which contains both elements.
* `Below.map`: an extension of a condition which contains an isomorphism extends the image.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SymmetricSystems

/-- Elements with a level, a membership relation, and isomorphisms `map M N` between elements `M`
and `N` which are `same`. The relation `inn` says that the point of the first element is in the
interior of the neighbourhood of the point of the second one, and `ok` is a condition on the point
of an element. -/
structure ModelSystem (𝓜 : Type*) (o : Type*) [LinearOrder o] where
  /-- The level of an element. -/
  lev : 𝓜 → o
  /-- The membership relation. -/
  mem : 𝓜 → 𝓜 → Prop
  /-- The two elements are isomorphic and have the same level and point. -/
  same : 𝓜 → 𝓜 → Prop
  /-- The image of an element of `M` under the isomorphism from `M` to `N`. -/
  map : 𝓜 → 𝓜 → 𝓜 → 𝓜
  /-- The point of the first element is in the interior of the neighbourhood of the second. -/
  inn : 𝓜 → 𝓜 → Prop
  /-- The point of the element is admissible. -/
  ok : 𝓜 → Prop
  /-- Every element is isomorphic to itself. -/
  same_refl : ∀ M, same M M
  /-- Isomorphisms have inverses. -/
  same_symm : ∀ {M N}, same M N → same N M
  /-- Isomorphisms have composites. -/
  same_trans : ∀ {M N K}, same M N → same N K → same M K
  /-- Isomorphic elements have the same level. -/
  lev_eq : ∀ {M N}, same M N → lev M = lev N
  /-- Members have a smaller level. -/
  lev_lt : ∀ {X M}, mem X M → lev X < lev M
  /-- Membership is transitive. -/
  mem_trans : ∀ {X M N}, mem X M → mem M N → mem X N
  /-- Isomorphisms map members to members. -/
  map_mem : ∀ {M N X}, same M N → mem X M → mem (map M N X) N
  /-- A member is isomorphic to its image. -/
  map_same : ∀ {M N X}, same M N → mem X M → same X (map M N X)
  /-- Isomorphisms preserve membership. -/
  map_mono : ∀ {M N X Y}, same M N → mem X Y → mem Y M → mem (map M N X) (map M N Y)
  /-- Isomorphisms fix the common members. -/
  map_fix : ∀ {M N X}, same M N → mem X M → mem X N → map M N X = X
  /-- Isomorphisms compose. -/
  map_comp : ∀ {M N K X}, same M N → same N K → mem X M → map N K (map M N X) = map M K X
  /-- An isomorphism restricts to the isomorphism of a member with its image. -/
  map_restrict : ∀ {M N X Y}, same M N → mem Y M → mem X Y → map Y (map M N Y) X = map M N X
  /-- A point is in the interior of its neighbourhood. -/
  inn_refl : ∀ M, inn M M
  /-- The relation `inn` depends only on the point of the first element. -/
  inn_left : ∀ {M N K}, same M N → inn M K → inn N K
  /-- The relation `inn` depends only on the point of the second element. -/
  inn_right : ∀ {M N K}, same M N → inn K M → inn K N
  /-- Isomorphic elements are admissible at the same time. -/
  ok_same : ∀ {M N}, same M N → ok M → ok N

variable {𝓜 o : Type*} [LinearOrder o] {𝔖 : ModelSystem 𝓜 o} {A B C p q r : Finset 𝓜}

/-- Elements of the same level are isomorphic, and each element belongs to an element of each higher
level which occurs. -/
structure IsSystem (𝔖 : ModelSystem 𝓜 o) (A : Finset 𝓜) : Prop where
  /-- Elements of the same level are isomorphic. -/
  coll : ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M = 𝔖.lev N → 𝔖.same M N
  /-- Each element belongs to an element of each higher level. -/
  up : ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M < 𝔖.lev N → ∃ K ∈ A, 𝔖.lev K = 𝔖.lev N ∧ 𝔖.mem M K

/-- The set is closed under the isomorphisms between its elements of level `D`. -/
def SymmetricAt (𝔖 : ModelSystem 𝓜 o) (A : Finset 𝓜) (D : o) : Prop :=
  ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M = D → 𝔖.lev N = D → ∀ X ∈ A, 𝔖.mem X M → 𝔖.map M N X ∈ A

/-- A condition is a finite system with admissible points which is closed under the isomorphisms
between its elements. -/
structure IsCondition (𝔖 : ModelSystem 𝓜 o) (A : Finset 𝓜) : Prop extends IsSystem 𝔖 A where
  /-- The system is closed under the isomorphisms between its elements. -/
  symm : ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M = 𝔖.lev N → ∀ X ∈ A, 𝔖.mem X M → 𝔖.map M N X ∈ A
  /-- The points are admissible. -/
  ok : ∀ M ∈ A, 𝔖.ok M

/-- The empty set is a condition. -/
theorem isCondition_empty : IsCondition 𝔖 ∅ := ⟨⟨by simp, by simp⟩, by simp, by simp⟩

/-- The sets have the same levels, up to isomorphism. -/
def Covers (𝔖 : ModelSystem 𝓜 o) (A B : Finset 𝓜) : Prop :=
  ∀ Y ∈ B, ∃ X ∈ A, 𝔖.same X Y

theorem Covers.trans (h : Covers 𝔖 A B) (h' : Covers 𝔖 B C) : Covers 𝔖 A C := fun Z hZ ↦
  let ⟨_, hY, hYZ⟩ := h' Z hZ
  let ⟨X, hX, hXY⟩ := h _ hY
  ⟨X, hX, 𝔖.same_trans hXY hYZ⟩

/-- An element `N` of a system is the first one of a chain of elements which has an element of each
level from the level of `N` on. -/
theorem IsSystem.exists_chain (hA : IsSystem 𝔖 A) {N : 𝓜} (hN : N ∈ A) :
    ∃ L : List 𝓜, (N :: L).Pairwise 𝔖.mem ∧ (∀ c ∈ N :: L, c ∈ A) ∧
      ∀ c ∈ A, 𝔖.lev N ≤ 𝔖.lev c → ∃ d ∈ N :: L, 𝔖.same d c := by
  classical
  induction h : (A.filter (𝔖.lev N < 𝔖.lev ·)).card using Nat.strong_induction_on
    generalizing N with
  | _ n ih =>
  obtain he | hne := (A.filter (𝔖.lev N < 𝔖.lev ·)).eq_empty_or_nonempty
  · refine ⟨[], by simp, by simpa using hN, fun c hc hl ↦ ⟨N, by simp, hA.coll N hN c hc ?_⟩⟩
    by_contra hl'
    exact Finset.notMem_empty c (he ▸ Finset.mem_filter.mpr ⟨hc, lt_of_le_of_ne hl hl'⟩)
  obtain ⟨c, hc, hm⟩ := Finset.exists_min_image _ 𝔖.lev hne
  obtain ⟨hc, hNc⟩ := Finset.mem_filter.mp hc
  obtain ⟨N', hN', he, hNN'⟩ := hA.up N hN c hc hNc
  have hlt := 𝔖.lev_lt hNN'
  obtain ⟨L, hp, hL, hcov⟩ := ih _ (by
    rw [← h]
    refine Finset.card_lt_card ⟨fun x hx ↦ ?_, fun hs ↦ ?_⟩
    · obtain ⟨hx, h'⟩ := Finset.mem_filter.mp hx
      exact Finset.mem_filter.mpr ⟨hx, hlt.trans h'⟩
    · exact lt_irrefl _ (Finset.mem_filter.mp (hs (Finset.mem_filter.mpr ⟨hN', hlt⟩))).2) hN' rfl
  refine ⟨N' :: L, List.pairwise_cons.mpr ⟨fun d hd ↦ ?_, hp⟩, fun d hd ↦ ?_, fun d hd hl ↦ ?_⟩
  · obtain rfl | hd := List.mem_cons.mp hd
    · exact hNN'
    · exact 𝔖.mem_trans hNN' ((List.pairwise_cons.mp hp).1 d hd)
  · obtain rfl | hd := List.mem_cons.mp hd
    · exact hN
    · exact hL d hd
  · obtain hl | hl := hl.eq_or_lt
    · exact ⟨N, by simp, hA.coll N hN d hd hl⟩
    · obtain ⟨x, hx, h'⟩ := hcov d hd (he.le.trans (hm d (Finset.mem_filter.mpr ⟨hd, hl⟩)))
      exact ⟨x, List.mem_cons_of_mem _ hx, h'⟩

section Closure

/-- One step of the symmetric closure. -/
private theorem exists_step (hA : IsSystem 𝔖 A) (D : o) :
    ∃ B, A ⊆ B ∧ IsSystem 𝔖 B ∧ Covers 𝔖 A B ∧ SymmetricAt 𝔖 B D ∧
      ∀ E, D < E → SymmetricAt 𝔖 A E → SymmetricAt 𝔖 B E := by
  classical
  let B := A ∪ ((A ×ˢ A ×ˢ A).filter fun t ↦
    𝔖.lev t.1 = D ∧ 𝔖.lev t.2.1 = D ∧ 𝔖.mem t.2.2 t.1).image fun t ↦ 𝔖.map t.1 t.2.1 t.2.2
  have hB {Y} : Y ∈ B ↔ Y ∈ A ∨ ∃ M ∈ A, ∃ N ∈ A, ∃ X ∈ A,
      𝔖.lev M = D ∧ 𝔖.lev N = D ∧ 𝔖.mem X M ∧ 𝔖.map M N X = Y := by
    simp only [B, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product,
      Prod.exists]
    grind
  have hs {M N} (hM : M ∈ A) (hN : N ∈ A) (h : 𝔖.lev M = D) (h' : 𝔖.lev N = D) : 𝔖.same M N :=
    hA.coll M hM N hN (h.trans h'.symm)
  have hcov : Covers 𝔖 A B := by
    intro Y hY
    obtain hY | ⟨M, hM, N, hN, X, hX, h1, h2, h3, rfl⟩ := hB.mp hY
    · exact ⟨Y, hY, 𝔖.same_refl Y⟩
    · exact ⟨X, hX, 𝔖.map_same (hs hM hN h1 h2) h3⟩
  have hold {Y E} (hY : Y ∈ B) (hE : D ≤ E) (h : 𝔖.lev Y = E) : Y ∈ A := by
    obtain hY | ⟨M, hM, N, hN, X, hX, h1, h2, h3, rfl⟩ := hB.mp hY
    · exact hY
    · have := 𝔖.lev_lt h3
      rw [𝔖.lev_eq (𝔖.map_same (hs hM hN h1 h2) h3), h, h1] at this
      exact absurd hE this.not_ge
  refine ⟨B, fun _ h ↦ hB.mpr (.inl h), ⟨fun Y hY Z hZ h ↦ ?_, fun Y hY Z hZ h ↦ ?_⟩, hcov,
    fun M hM N hN h1 h2 X hX h3 ↦ ?_, fun E hE hAE M hM N hN h1 h2 X hX h3 ↦ ?_⟩
  · obtain ⟨X, hX, hXY⟩ := hcov Y hY
    obtain ⟨W, hW, hWZ⟩ := hcov Z hZ
    exact 𝔖.same_trans (𝔖.same_symm hXY) (𝔖.same_trans
      (hA.coll X hX W hW (by rw [𝔖.lev_eq hXY, 𝔖.lev_eq hWZ, h])) hWZ)
  · obtain ⟨W, hW, hWZ⟩ := hcov Z hZ
    rw [← 𝔖.lev_eq hWZ] at h ⊢
    obtain hY | ⟨M, hM, N, hN, X, hX, h1, h2, h3, rfl⟩ := hB.mp hY
    · obtain ⟨K, hK, h'⟩ := hA.up Y hY W hW h
      exact ⟨K, hB.mpr (.inl hK), h'⟩
    have hMN := hs hM hN h1 h2
    rw [← 𝔖.lev_eq (𝔖.map_same hMN h3)] at h
    rcases lt_trichotomy (𝔖.lev W) D with hD | hD | hD
    · obtain ⟨K, hK, hKW, hXK⟩ := hA.up X hX W hW h
      obtain ⟨M', hM', h4, hKM'⟩ := hA.up K hK M hM (by rwa [hKW, h1])
      have h4 := h4.trans h1
      have h5 := hs hM' hN h4 h2
      have h6 := 𝔖.mem_trans hXK hKM'
      have h7 := 𝔖.map_comp (hs hM' hM h4 h1) hMN h6
      rw [𝔖.map_fix (hs hM' hM h4 h1) h6 h3] at h7
      refine ⟨𝔖.map M' N K, hB.mpr (.inr ⟨M', hM', N, hN, K, hK, h4, h2, hKM', rfl⟩),
        (𝔖.lev_eq (𝔖.map_same h5 hKM')).symm.trans hKW, h7 ▸ 𝔖.map_mono h5 hXK hKM'⟩
    · exact ⟨N, hB.mpr (.inl hN), h2.trans hD.symm, 𝔖.map_mem hMN h3⟩
    · obtain ⟨K, hK, hKW, hNK⟩ := hA.up N hN W hW (by rwa [h2])
      exact ⟨K, hB.mpr (.inl hK), hKW, 𝔖.mem_trans (𝔖.map_mem hMN h3) hNK⟩
  · have hM := hold hM le_rfl h1
    have hN := hold hN le_rfl h2
    obtain hX | ⟨M', hM', N', hN', X, hX', h4, h5, h6, rfl⟩ := hB.mp hX
    · exact hB.mpr (.inr ⟨M, hM, N, hN, X, hX, h1, h2, h3, rfl⟩)
    · have h7 := 𝔖.map_mem (hs hM' hN' h4 h5) h6
      have h8 := 𝔖.map_comp (hs hN' hM h5 h1) (hs hM hN h1 h2) h7
      rw [𝔖.map_fix (hs hN' hM h5 h1) h7 h3, 𝔖.map_comp (hs hM' hN' h4 h5) (hs hN' hN h5 h2) h6]
        at h8
      exact h8 ▸ hB.mpr (.inr ⟨M', hM', N, hN, X, hX', h4, h2, h6, rfl⟩)
  · have hM := hold hM hE.le h1
    have hN := hold hN hE.le h2
    have hMN := hA.coll M hM N hN (h1.trans h2.symm)
    obtain hX | ⟨M', hM', N', hN', X, hX', h4, h5, h6, rfl⟩ := hB.mp hX
    · exact hB.mpr (.inl (hAE M hM N hN h1 h2 X hX h3))
    · obtain ⟨K, hK, h7, hNK⟩ := hA.up N' hN' M hM (by rwa [h5, h1])
      have hY := 𝔖.map_mem (hs hM' hN' h4 h5) h6
      have hYK := 𝔖.mem_trans hY hNK
      have hKM := hA.coll K hK M hM h7
      have hKN := 𝔖.same_trans hKM hMN
      have h8 := hAE K hK N hN (h7.trans h1) h2 N' hN' hNK
      have h9 := 𝔖.map_same hKN hNK
      have e := 𝔖.map_comp hKM hMN hYK
      rw [𝔖.map_fix hKM hYK h3, ← 𝔖.map_restrict hKN hNK hY,
        𝔖.map_comp (hs hM' hN' h4 h5) h9 h6] at e
      exact e ▸ hB.mpr (.inr ⟨M', hM', _, h8, X, hX', h4, (𝔖.lev_eq h9).symm.trans h5, h6, rfl⟩)

/-- **Symmetric closure.** Every finite system with admissible points is contained in a condition
with the same levels. -/
theorem IsSystem.exists_symmetric (hA : IsSystem 𝔖 A) (hok : ∀ M ∈ A, 𝔖.ok M) :
    ∃ B, A ⊆ B ∧ IsCondition 𝔖 B ∧ Covers 𝔖 A B := by
  classical
  have h (L : Finset o) : ∃ B, A ⊆ B ∧ IsSystem 𝔖 B ∧ Covers 𝔖 A B ∧
      ∀ D ∈ L, SymmetricAt 𝔖 B D := by
    induction L using Finset.induction_on_min with
    | empty => exact ⟨A, subset_rfl, hA, fun Y hY ↦ ⟨Y, hY, 𝔖.same_refl Y⟩, by simp⟩
    | insert D L hD ih =>
      obtain ⟨B, hAB, hB, hc, hs⟩ := ih
      obtain ⟨C, hBC, hC, hc', hs', hk⟩ := exists_step hB D
      refine ⟨C, hAB.trans hBC, hC, hc.trans hc', fun E hE ↦ ?_⟩
      obtain rfl | hE := Finset.mem_insert.mp hE
      · exact hs'
      · exact hk E (hD E hE) (hs E hE)
  obtain ⟨B, hAB, hB, hc, hs⟩ := h (A.image 𝔖.lev)
  refine ⟨B, hAB, ⟨hB, fun M hM N hN hMN ↦ ?_, fun M hM ↦ ?_⟩, hc⟩
  · obtain ⟨X, hX, hXM⟩ := hc M hM
    exact hs _ (Finset.mem_image_of_mem _ hX) M hM N hN (𝔖.lev_eq hXM).symm
      (hMN.symm.trans (𝔖.lev_eq hXM).symm)
  · obtain ⟨X, hX, hXM⟩ := hc M hM
    exact 𝔖.ok_same hXM (hok X hX)

end Closure

/-- The order between finite systems: `q` contains `p`, and the point at each new level below a
level of `p` is in the interior of all neighbourhoods at levels of `p` which contain in their
interior the point at the next level of `p`. -/
structure Below (𝔖 : ModelSystem 𝓜 o) (q p : Finset 𝓜) : Prop where
  /-- The larger condition contains the smaller one. -/
  subset : p ⊆ q
  /-- The requirement on the points at new levels. -/
  inn : ∀ b ∈ q, (∀ a ∈ p, 𝔖.lev a ≠ 𝔖.lev b) → ∀ a ∈ p, 𝔖.lev b < 𝔖.lev a →
    (∀ a' ∈ p, 𝔖.lev b < 𝔖.lev a' → 𝔖.lev a ≤ 𝔖.lev a') →
      ∀ c ∈ p, 𝔖.lev a ≤ 𝔖.lev c → 𝔖.inn a c → 𝔖.inn b c

/-- A larger system without new levels is below. -/
theorem Below.of_covers (h : p ⊆ q) (hc : Covers 𝔖 p q) : Below 𝔖 q p :=
  ⟨h, fun b hb hn ↦ let ⟨a, ha, hab⟩ := hc b hb; (hn a ha (𝔖.lev_eq hab)).elim⟩

/-- The order is reflexive. -/
theorem Below.refl (p : Finset 𝓜) : Below 𝔖 p p :=
  .of_covers subset_rfl fun Y hY ↦ ⟨Y, hY, 𝔖.same_refl Y⟩

/-- The order is transitive. -/
theorem Below.trans (hr : IsSystem 𝔖 r) (hq : IsSystem 𝔖 q) (h : Below 𝔖 r q)
    (h' : Below 𝔖 q p) : Below 𝔖 r p := by
  refine ⟨h'.subset.trans h.subset, fun b hb hn a ha hba hmin c hc hac hi ↦ ?_⟩
  by_cases he : ∃ b' ∈ q, 𝔖.lev b' = 𝔖.lev b
  · obtain ⟨b', hb', he⟩ := he
    refine 𝔖.inn_left (hr.coll b' (h.subset hb') b hb he) ?_
    exact h'.inn b' hb' (by rwa [he]) a ha (by rwa [he]) (by rwa [he]) c hc hac hi
  push Not at he
  obtain ⟨a₁, ha₁, hm⟩ := (q.filter (𝔖.lev b < 𝔖.lev ·)).exists_min_image 𝔖.lev
    ⟨a, Finset.mem_filter.mpr ⟨h'.subset ha, hba⟩⟩
  simp only [Finset.mem_filter, and_imp] at ha₁ hm
  have hle := hm a (h'.subset ha) hba
  refine h.inn b hb he a₁ ha₁.1 ha₁.2 hm c (h'.subset hc) (hle.trans hac) ?_
  by_cases hp : ∃ a₂ ∈ p, 𝔖.lev a₂ = 𝔖.lev a₁
  · obtain ⟨a₂, ha₂, he₂⟩ := hp
    exact 𝔖.inn_left (hq.coll a (h'.subset ha) a₁ ha₁.1
      (le_antisymm (he₂ ▸ hmin a₂ ha₂ (he₂ ▸ ha₁.2)) hle)) hi
  push Not at hp
  exact h'.inn a₁ ha₁.1 hp a ha (lt_of_le_of_ne hle (hp a ha).symm)
    (fun a' ha' hl ↦ hmin a' ha' (ha₁.2.trans hl)) c hc hac hi

open scoped Classical in
/-- The part of a finite set in one of its elements. -/
noncomputable def trace (𝔖 : ModelSystem 𝓜 o) (p : Finset 𝓜) (N : 𝓜) : Finset 𝓜 :=
  p.filter (𝔖.mem · N)

theorem mem_trace {X N : 𝓜} : X ∈ trace 𝔖 p N ↔ X ∈ p ∧ 𝔖.mem X N := by
  simp [trace]

namespace IsCondition

variable {N : 𝓜}

/-- Each element below the level of `N` is isomorphic to an element of the part in `N`, by an
isomorphism of elements of the level of `N`. -/
theorem exists_mem_trace (hp : IsCondition 𝔖 p) (hN : N ∈ p) {X : 𝓜} (hX : X ∈ p)
    (h : 𝔖.lev X < 𝔖.lev N) : ∃ K ∈ p, 𝔖.lev K = 𝔖.lev N ∧ 𝔖.mem X K ∧
      𝔖.map K N X ∈ trace 𝔖 p N ∧ 𝔖.same X (𝔖.map K N X) := by
  obtain ⟨K, hK, he, hXK⟩ := hp.up X hX N hN h
  have hs := hp.coll K hK N hN he
  exact ⟨K, hK, he, hXK, mem_trace.mpr ⟨hp.symm K hK N hN he X hX hXK, 𝔖.map_mem hs hXK⟩,
    𝔖.map_same hs hXK⟩

/-- The part of a condition in one of its elements is a condition. -/
theorem isCondition_trace (hp : IsCondition 𝔖 p) (hN : N ∈ p) :
    IsCondition 𝔖 (trace 𝔖 p N) where
  coll M hM K hK := hp.coll M (mem_trace.mp hM).1 K (mem_trace.mp hK).1
  up M hM K hK h := by
    obtain ⟨hM, hMN⟩ := mem_trace.mp hM
    obtain ⟨hK, hKN⟩ := mem_trace.mp hK
    obtain ⟨L, hL, hLK, hML⟩ := hp.up M hM K hK h
    obtain ⟨N', hN', he, hLN, ht, hs⟩ := hp.exists_mem_trace hN hL (hLK ▸ 𝔖.lev_lt hKN)
    have hc := hp.coll N' hN' N hN he
    refine ⟨_, ht, (𝔖.lev_eq hs).symm.trans hLK, ?_⟩
    simpa only [𝔖.map_fix hc (𝔖.mem_trans hML hLN) hMN] using 𝔖.map_mono hc hML hLN
  symm M hM K hK h X hX hXM := by
    obtain ⟨hM, hMN⟩ := mem_trace.mp hM
    obtain ⟨hK, hKN⟩ := mem_trace.mp hK
    exact mem_trace.mpr ⟨hp.symm M hM K hK h X (mem_trace.mp hX).1 hXM,
      𝔖.mem_trans (𝔖.map_mem (hp.coll M hM K hK h) hXM) hKN⟩
  ok M hM := hp.ok M (mem_trace.mp hM).1

/-- A condition is below its part in one of its elements. -/
theorem below_trace (hp : IsCondition 𝔖 p) (hN : N ∈ p) : Below 𝔖 p (trace 𝔖 p N) := by
  refine ⟨fun _ h ↦ (mem_trace.mp h).1, fun b hb hn a ha hba _ _ _ _ _ ↦ ?_⟩
  obtain ⟨_, _, _, _, ht, hs⟩ :=
    hp.exists_mem_trace hN hb (hba.trans (𝔖.lev_lt (mem_trace.mp ha).2))
  exact (hn _ ht (𝔖.lev_eq hs).symm).elim

/-- **Amalgamation.** Let `q` consist of members of an element `N` of `p`, and let it contain the
part of `p` in `N`. If the points at the new levels of `q` are in the neighbourhoods which the point
of `N` requires, and these levels are above the old ones, then `p` and `q` have a common
extension. -/
theorem exists_amalgam (hp : IsCondition 𝔖 p) (hN : N ∈ p) (hq : IsCondition 𝔖 q)
    (hqN : ∀ b ∈ q, 𝔖.mem b N) (hr : trace 𝔖 p N ⊆ q)
    (htop : ∀ b ∈ q, (∀ a ∈ trace 𝔖 p N, 𝔖.lev a ≠ 𝔖.lev b) →
      ∀ a ∈ trace 𝔖 p N, 𝔖.lev a < 𝔖.lev b)
    (hinn : ∀ b ∈ q, (∀ a ∈ trace 𝔖 p N, 𝔖.lev a ≠ 𝔖.lev b) →
      ∀ c ∈ p, 𝔖.lev N ≤ 𝔖.lev c → 𝔖.inn N c → 𝔖.inn b c) :
    ∃ s, IsCondition 𝔖 s ∧ Below 𝔖 s p ∧ Below 𝔖 s q := by
  classical
  let s₀ := p ∪ ((p.filter (𝔖.lev · = 𝔖.lev N)) ×ˢ q).image fun t ↦ 𝔖.map N t.1 t.2
  have hs₀ {Y} : Y ∈ s₀ ↔ Y ∈ p ∨ ∃ K ∈ p, 𝔖.lev K = 𝔖.lev N ∧ ∃ b ∈ q, 𝔖.map N K b = Y := by
    simp only [s₀, Finset.mem_union, Finset.mem_image, Finset.mem_product, Finset.mem_filter,
      Prod.exists]
    grind
  have hNK {K} (hK : K ∈ p) (h : 𝔖.lev K = 𝔖.lev N) := hp.coll N hN K hK h.symm
  -- the two kinds of elements
  have hform {Y} (hY : Y ∈ s₀) : (Y ∈ p ∧ 𝔖.lev N ≤ 𝔖.lev Y) ∨
      ∃ K ∈ p, 𝔖.lev K = 𝔖.lev N ∧ ∃ b ∈ q, 𝔖.map N K b = Y := by
    obtain hY | h := hs₀.mp hY
    · rcases le_or_gt (𝔖.lev N) (𝔖.lev Y) with h | h
      · exact .inl ⟨hY, h⟩
      · obtain ⟨K, hK, he, hYK, ht, -⟩ := hp.exists_mem_trace hN hY h
        have hc := hNK hK he
        exact .inr ⟨K, hK, he, _, hr ht, (𝔖.map_comp (𝔖.same_symm hc) hc hYK).trans
          (𝔖.map_fix (𝔖.same_refl K) hYK hYK)⟩
    · exact .inr h
  have hkind {Y} (hY : Y ∈ s₀) : (Y ∈ p ∧ 𝔖.lev N ≤ 𝔖.lev Y) ∨ ∃ b ∈ q, 𝔖.same b Y := by
    obtain h | ⟨K, hK, he, b, hb, rfl⟩ := hform hY
    · exact .inl h
    · exact .inr ⟨b, hb, 𝔖.map_same (hNK hK he) (hqN b hb)⟩
  have hsys : IsSystem 𝔖 s₀ := by
    refine ⟨fun Y hY Z hZ h ↦ ?_, fun Y hY Z hZ h ↦ ?_⟩
    · obtain ⟨hY, hYN⟩ | ⟨b, hb, hbY⟩ := hkind hY <;> obtain ⟨hZ, hZN⟩ | ⟨c, hc, hcZ⟩ := hkind hZ
      · exact hp.coll Y hY Z hZ h
      · have := 𝔖.lev_lt (hqN c hc)
        rw [𝔖.lev_eq hcZ, ← h] at this
        exact absurd hYN this.not_ge
      · have := 𝔖.lev_lt (hqN b hb)
        rw [𝔖.lev_eq hbY, h] at this
        exact absurd hZN this.not_ge
      · exact 𝔖.same_trans (𝔖.same_symm hbY) (𝔖.same_trans
          (hq.coll b hb c hc (by rw [𝔖.lev_eq hbY, 𝔖.lev_eq hcZ, h])) hcZ)
    · obtain ⟨hY, hYN⟩ | ⟨K, hK, he, b, hb, rfl⟩ := hform hY
      · obtain ⟨hZ, -⟩ | ⟨c, hc, hcZ⟩ := hkind hZ
        · obtain ⟨L, hL, h'⟩ := hp.up Y hY Z hZ h
          exact ⟨L, hs₀.mpr (.inl hL), h'⟩
        · have := 𝔖.lev_lt (hqN c hc)
          rw [𝔖.lev_eq hcZ] at this
          exact absurd (hYN.trans h.le) this.not_ge
      have hc := hNK hK he
      have hbK := 𝔖.map_mem hc (hqN b hb)
      obtain ⟨hZ, hZN⟩ | ⟨c, hcq, hcZ⟩ := hkind hZ
      · rcases hZN.eq_or_lt with hZN | hZN
        · exact ⟨K, hs₀.mpr (.inl hK), he.trans hZN, hbK⟩
        · obtain ⟨L, hL, hLZ, hKL⟩ := hp.up K hK Z hZ (he ▸ hZN)
          exact ⟨L, hs₀.mpr (.inl hL), hLZ, 𝔖.mem_trans hbK hKL⟩
      · rw [← 𝔖.lev_eq (𝔖.map_same hc (hqN b hb)), ← 𝔖.lev_eq hcZ] at h
        obtain ⟨L, hL, hLc, hbL⟩ := hq.up b hb c hcq h
        exact ⟨_, hs₀.mpr (.inr ⟨K, hK, he, L, hL, rfl⟩),
          (𝔖.lev_eq (𝔖.map_same hc (hqN L hL))).symm.trans (hLc.trans (𝔖.lev_eq hcZ)),
          𝔖.map_mono hc hbL (hqN L hL)⟩
  obtain ⟨s, hs₀s, hs, hc⟩ := hsys.exists_symmetric fun M hM ↦ by
    obtain ⟨hM, -⟩ | ⟨b, hb, hbM⟩ := hkind hM
    exacts [hp.ok M hM, 𝔖.ok_same hbM (hq.ok b hb)]
  have hkind' {Y} (hY : Y ∈ s) : (∃ X ∈ p, 𝔖.lev N ≤ 𝔖.lev X ∧ 𝔖.same X Y) ∨
      ∃ b ∈ q, 𝔖.same b Y := by
    obtain ⟨X, hX, hXY⟩ := hc Y hY
    obtain ⟨hX, h⟩ | ⟨b, hb, hbX⟩ := hkind hX
    exacts [.inl ⟨X, hX, h, hXY⟩, .inr ⟨b, hb, 𝔖.same_trans hbX hXY⟩]
  refine ⟨s, hs, ⟨fun X hX ↦ hs₀s (hs₀.mpr (.inl hX)), fun b hb hn a ha hba hmin c hcp hac hi ↦ ?_⟩,
    ⟨fun X hX ↦ hs₀s (hs₀.mpr (.inr ⟨N, hN, rfl, X, hX,
      𝔖.map_fix (𝔖.same_refl N) (hqN X hX) (hqN X hX)⟩)), fun b hb hn a ha hba _ _ _ _ _ ↦ ?_⟩⟩
  · obtain ⟨X, hX, -, hXb⟩ | ⟨b', hb', hs'⟩ := hkind' hb
    · exact (hn X hX (𝔖.lev_eq hXb)).elim
    have hn' : ∀ a ∈ trace 𝔖 p N, 𝔖.lev a ≠ 𝔖.lev b' := fun a ha h ↦
      hn a (mem_trace.mp ha).1 (h.trans (𝔖.lev_eq hs'))
    have hbN : 𝔖.lev b < 𝔖.lev N := 𝔖.lev_eq hs' ▸ 𝔖.lev_lt (hqN b' hb')
    have haN : 𝔖.lev a = 𝔖.lev N := by
      refine (hmin N hN hbN).antisymm (not_lt.mp fun h ↦ ?_)
      obtain ⟨_, _, _, _, ht, hsa⟩ := hp.exists_mem_trace hN ha h
      have := htop b' hb' hn' _ ht
      rw [← 𝔖.lev_eq hsa, 𝔖.lev_eq hs'] at this
      exact absurd hba this.not_gt
    exact 𝔖.inn_left hs' (hinn b' hb' hn' c hcp (haN ▸ hac)
      (𝔖.inn_left (hp.coll a ha N hN haN) hi))
  · obtain ⟨X, hX, hNX, hXb⟩ | ⟨b', hb', hs'⟩ := hkind' hb
    · have := hba.trans (𝔖.lev_lt (hqN a ha))
      rw [← 𝔖.lev_eq hXb] at this
      exact absurd hNX this.not_ge
    · exact (hn b' hb' (𝔖.lev_eq hs')).elim

/-- An element may be added on top of a condition which consists of members of it. -/
theorem exists_top (hp : IsCondition 𝔖 p) (hN : 𝔖.ok N) (h : ∀ X ∈ p, 𝔖.mem X N) :
    ∃ q, N ∈ q ∧ IsCondition 𝔖 q ∧ Below 𝔖 q p := by
  classical
  have hl {X} (hX : X ∈ p) := 𝔖.lev_lt (h X hX)
  refine ⟨insert N p, Finset.mem_insert_self _ _, ⟨⟨fun M hM K hK he ↦ ?_, fun M hM K hK hlt ↦ ?_⟩,
    fun M hM K hK he X hX hXM ↦ ?_, fun M hM ↦ ?_⟩, Finset.subset_insert _ _,
    fun b hb hn a ha hba _ _ _ _ _ ↦ ?_⟩
  · obtain rfl | hM' := Finset.mem_insert.mp hM <;> obtain rfl | hK' := Finset.mem_insert.mp hK
    · exact 𝔖.same_refl _
    · exact absurd he (hl hK').ne'
    · exact absurd he (hl hM').ne
    · exact hp.coll M hM' K hK' he
  · obtain rfl | hM' := Finset.mem_insert.mp hM <;> obtain rfl | hK' := Finset.mem_insert.mp hK
    · exact absurd hlt (lt_irrefl _)
    · exact absurd hlt (hl hK').not_gt
    · exact ⟨K, Finset.mem_insert_self _ _, rfl, h M hM'⟩
    · obtain ⟨L, hL, h'⟩ := hp.up M hM' K hK' hlt
      exact ⟨L, Finset.mem_insert_of_mem hL, h'⟩
  · obtain rfl | hM' := Finset.mem_insert.mp hM <;> obtain rfl | hK' := Finset.mem_insert.mp hK
    · rwa [𝔖.map_fix (𝔖.same_refl _) hXM hXM]
    · exact absurd he (hl hK').ne'
    · exact absurd he (hl hM').ne
    · obtain rfl | hX' := Finset.mem_insert.mp hX
      · exact absurd (𝔖.lev_lt hXM) (hl hM').not_gt
      · exact Finset.mem_insert_of_mem (hp.symm M hM' K hK' he X hX' hXM)
  · obtain rfl | hM' := Finset.mem_insert.mp hM
    exacts [hN, hp.ok M hM']
  · obtain rfl | hb := Finset.mem_insert.mp hb
    · exact absurd hba (hl ha).not_gt
    · exact (hn b hb rfl).elim

/-- **Doubling.** Let `M` and `N` be isomorphic and let `p` consist of members of `M`. Then some
condition below `p` contains `M` and `N`. -/
theorem exists_double (hp : IsCondition 𝔖 p) {M : 𝓜} (hMN : 𝔖.same M N) (hM : 𝔖.ok M)
    (h : ∀ X ∈ p, 𝔖.mem X M) : ∃ q, M ∈ q ∧ N ∈ q ∧ IsCondition 𝔖 q ∧ Below 𝔖 q p := by
  classical
  let s₀ := insert M (insert N (p ∪ p.image (𝔖.map M N)))
  have hs₀ {Y} : Y ∈ s₀ ↔ Y = M ∨ Y = N ∨ Y ∈ p ∨ ∃ X ∈ p, 𝔖.map M N X = Y := by simp [s₀]
  have hkind {Y} (hY : Y ∈ s₀) : 𝔖.same M Y ∨ ∃ X ∈ p, 𝔖.same X Y := by
    obtain rfl | rfl | hY | ⟨X, hX, rfl⟩ := hs₀.mp hY
    exacts [.inl (𝔖.same_refl _), .inl hMN, .inr ⟨Y, hY, 𝔖.same_refl _⟩,
      .inr ⟨X, hX, 𝔖.map_same hMN (h X hX)⟩]
  have hsys : IsSystem 𝔖 s₀ := by
    refine ⟨fun Y hY Z hZ he ↦ ?_, fun Y hY Z hZ hl ↦ ?_⟩
    · obtain hY | ⟨X, hX, hXY⟩ := hkind hY <;> obtain hZ | ⟨W, hW, hWZ⟩ := hkind hZ
      · exact 𝔖.same_trans (𝔖.same_symm hY) hZ
      · have := 𝔖.lev_lt (h W hW)
        rw [𝔖.lev_eq hWZ, ← he, ← 𝔖.lev_eq hY] at this
        exact absurd this (lt_irrefl _)
      · have := 𝔖.lev_lt (h X hX)
        rw [𝔖.lev_eq hXY, he, ← 𝔖.lev_eq hZ] at this
        exact absurd this (lt_irrefl _)
      · exact 𝔖.same_trans (𝔖.same_symm hXY) (𝔖.same_trans
          (hp.coll X hX W hW (by rw [𝔖.lev_eq hXY, 𝔖.lev_eq hWZ, he])) hWZ)
    · have hle : 𝔖.lev Z ≤ 𝔖.lev M := by
        obtain hZ | ⟨W, hW, hWZ⟩ := hkind hZ
        exacts [(𝔖.lev_eq hZ).ge, 𝔖.lev_eq hWZ ▸ (𝔖.lev_lt (h W hW)).le]
      have hlt := hl.trans_le hle
      obtain ⟨X, hX, hXY⟩ : ∃ X ∈ p, 𝔖.same X Y := (hkind hY).resolve_left fun h' ↦
        hlt.ne (𝔖.lev_eq h').symm
      obtain hZ | ⟨W, hW, hWZ⟩ := hkind hZ
      · obtain rfl | rfl | hY | ⟨X', hX', rfl⟩ := hs₀.mp hY
        · exact absurd hlt (lt_irrefl _)
        · exact absurd (𝔖.lev_eq hMN) hlt.ne'
        · exact ⟨M, hs₀.mpr (.inl rfl), 𝔖.lev_eq hZ, h Y hY⟩
        · exact ⟨N, hs₀.mpr (.inr (.inl rfl)), 𝔖.lev_eq (𝔖.same_trans (𝔖.same_symm hMN) hZ),
            𝔖.map_mem hMN (h X' hX')⟩
      · obtain rfl | rfl | hY | ⟨X', hX', rfl⟩ := hs₀.mp hY
        · exact absurd hlt (lt_irrefl _)
        · exact absurd (𝔖.lev_eq hMN) hlt.ne'
        · obtain ⟨L, hL, hLW, hYL⟩ := hp.up Y hY W hW (by rwa [𝔖.lev_eq hWZ])
          exact ⟨L, hs₀.mpr (.inr (.inr (.inl hL))), hLW.trans (𝔖.lev_eq hWZ), hYL⟩
        · obtain ⟨L, hL, hLW, hYL⟩ := hp.up X' hX' W hW
            (by rwa [𝔖.lev_eq hWZ, 𝔖.lev_eq (𝔖.map_same hMN (h X' hX'))])
          exact ⟨_, hs₀.mpr (.inr (.inr (.inr ⟨L, hL, rfl⟩))),
            (𝔖.lev_eq (𝔖.map_same hMN (h L hL))).symm.trans (hLW.trans (𝔖.lev_eq hWZ)),
            𝔖.map_mono hMN hYL (h L hL)⟩
  obtain ⟨s, hs₀s, hs, hc⟩ := hsys.exists_symmetric fun Y hY ↦ by
    obtain hY | ⟨X, hX, hXY⟩ := hkind hY
    exacts [𝔖.ok_same hY hM, 𝔖.ok_same hXY (hp.ok X hX)]
  refine ⟨s, hs₀s (hs₀.mpr (.inl rfl)), hs₀s (hs₀.mpr (.inr (.inl rfl))), hs,
    fun X hX ↦ hs₀s (hs₀.mpr (.inr (.inr (.inl hX)))), fun b hb hn a ha hba _ _ _ _ _ ↦ ?_⟩
  obtain ⟨X, hX, hXb⟩ := hc b hb
  obtain hX | ⟨W, hW, hWX⟩ := hkind hX
  · have := 𝔖.lev_lt (h a ha)
    rw [𝔖.lev_eq (𝔖.same_trans hX hXb)] at this
    exact absurd hba this.not_gt
  · exact (hn W hW (𝔖.lev_eq (𝔖.same_trans hWX hXb))).elim

end IsCondition

/-- **Moving a condition.** If a condition `v` contains the isomorphic elements `M` and `N` and is
below a condition which consists of members of `M`, then it is below the image of this condition
under the isomorphism. -/
theorem Below.map {v a a' : Finset 𝓜} {M N : 𝓜} (hv : IsCondition 𝔖 v) (hM : M ∈ v) (hN : N ∈ v)
    (hMN : 𝔖.same M N) (h : Below 𝔖 v a) (ha : ∀ X ∈ a, 𝔖.mem X M)
    (ha' : ∀ Y, Y ∈ a' ↔ ∃ X ∈ a, 𝔖.map M N X = Y) : Below 𝔖 v a' := by
  have hl {X} (hX : X ∈ a) := 𝔖.map_same hMN (ha X hX)
  refine ⟨fun Y hY ↦ ?_, fun b hb hn x hx hbx hmin c hc hxc hi ↦ ?_⟩
  · obtain ⟨X, hX, rfl⟩ := (ha' Y).mp hY
    exact hv.symm M hM N hN (𝔖.lev_eq hMN) X (h.subset hX) (ha X hX)
  · obtain ⟨X, hX, rfl⟩ := (ha' x).mp hx
    obtain ⟨Z, hZ, rfl⟩ := (ha' c).mp hc
    rw [← 𝔖.lev_eq (hl hX)] at hbx hxc hmin
    rw [← 𝔖.lev_eq (hl hZ)] at hxc
    refine 𝔖.inn_right (hl hZ) (h.inn b hb (fun W hW he ↦ hn _ ((ha' _).mpr ⟨W, hW, rfl⟩)
      ((𝔖.lev_eq (hl hW)).symm.trans he)) X hX hbx (fun W hW hbW ↦ ?_) Z hZ hxc
      (𝔖.inn_left (𝔖.same_symm (hl hX)) (𝔖.inn_right (𝔖.same_symm (hl hZ)) hi)))
    have := hmin _ ((ha' _).mpr ⟨W, hW, rfl⟩)
    rw [← 𝔖.lev_eq (hl hW)] at this
    exact this hbW

end TopologyByExample.SymmetricSystems
