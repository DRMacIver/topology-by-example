/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.TriageBatch2Theorems
import all TopologyByExample.Theorems.TriageBatch2Theorems
import Mathlib.Order.Sigma

/-!
# Ordering an ultraparacompact metrizable space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OrderedPartition

universe u

private def Jumps (Y : Type u) [LinearOrder Y] : Prop :=
  (∀ y z : Y, z < y → ∃ p < y, ∀ w < y, w ≤ p) ∧
  (∀ y z : Y, y < z → ∃ p > y, ∀ w > y, p ≤ w)

private theorem jumpsDiscrete (Y : Type u) [LinearOrder Y] [TopologicalSpace Y]
    [OrderTopology Y] [DiscreteTopology Y] : Jumps Y := by
  constructor
  · intro y z hzy
    obtain ⟨p, hp, hs⟩ := exists_Ioc_subset_of_mem_nhds
      ((isOpen_discrete {y}).mem_nhds rfl) ⟨z, hzy⟩
    exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne (hs ⟨h, hw.le⟩)⟩
  intro y z hyz
  obtain ⟨p, hp, hs⟩ := (nhdsGE_basis_of_exists_gt ⟨z, hyz⟩).mem_iff.mp
    (nhdsWithin_le_nhds ((isOpen_discrete {y}).mem_nhds rfl))
  exact ⟨p, hp, fun w hw ↦ le_of_not_gt fun h ↦ hw.ne' (hs ⟨hw.le, h⟩)⟩

private theorem pullJumps {Y Z : Type u} [LinearOrder Y] [LinearOrder Z]
    (e : Y ≃o Z) (h : Jumps Z) : Jumps Y := by
  constructor
  · intro y z hz
    obtain ⟨p, hp, hh⟩ := h.1 _ _ (e.strictMono hz)
    exact ⟨e.symm p, e.symm_apply_lt.mpr hp,
      fun w hw ↦ e.le_symm_apply.mpr (hh _ (e.strictMono hw))⟩
  intro y z hz
  obtain ⟨p, hp, hh⟩ := h.2 _ _ (e.strictMono hz)
  exact ⟨e.symm p, e.lt_symm_apply.mpr hp,
    fun w hw ↦ e.symm_apply_le.mpr (hh _ (e.strictMono hw))⟩

private theorem transport {Y Z : Type u} [LinearOrder Z] (e : Y ≃ Z)
    (hj : Jumps Z) (a b : Z) (ha : ∀ z, a ≤ z) (hb : ∀ z, z ≤ b) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  let := LinearOrder.lift' e e.injective
  let g : Y ≃o Z := { toEquiv := e, map_rel_iff' := Iff.rfl }
  exact ⟨inferInstance, pullJumps g hj,
    ⟨g.symm a, fun i ↦ g.symm_apply_le.mpr (ha _)⟩,
    ⟨g.symm b, fun i ↦ g.le_symm_apply.mpr (hb _)⟩⟩

private theorem existsAlphabet (Y : Type u) [Nonempty Y] :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∃ a : Y, ∀ i, a ≤ i) ∧ ∃ b : Y, ∀ i, i ≤ b := by
  obtain ⟨o, -⟩ := exists_wellFoundedLT Y
  cases finite_or_infinite Y with
  | inl hf =>
    let := Preorder.topology Y
    have : OrderTopology Y := ⟨rfl⟩
    exact ⟨o, jumpsDiscrete Y, Finite.exists_min id, Finite.exists_max id⟩
  | inr hi =>
    let A := WithBot (WithTop Y)
    let B := A ×ₗ ULift.{u} ℤ
    let l : B := toLex (⊥, ULift.up 0)
    let r : B := toLex (⊤, ULift.up 0)
    let f (y : Y) : Icc l r := ⟨toLex ((↑(↑y : WithTop Y) : A), ULift.up 0),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.bot_lt_coe _)),
      Prod.Lex.toLex_le_toLex.mpr (Or.inl (WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top y)))⟩
    have he : #Y = #(Icc l r) := by
      apply le_antisymm
      · exact mk_le_of_injective (f := f) fun x y h ↦
          WithTop.coe_injective (WithBot.coe_injective
            (congrArg (fun z : Icc l r ↦ (ofLex z.val).1) h))
      refine (mk_le_of_injective (Subtype.val_injective (p := (· ∈ Icc l r)))).trans ?_
      change #(Option (Option Y) × ULift.{u} ℤ) ≤ #Y
      have hY := aleph0_le_mk Y
      rw [mk_prod, lift_id, lift_id, mk_option, mk_option, add_one_eq hY, add_one_eq hY,
        mk_uLift, mk_int, lift_aleph0, mul_eq_left hY hY aleph0_ne_zero]
    obtain ⟨e⟩ := Cardinal.eq.mp he
    have hj : Jumps (Icc l r) := by
      let := Preorder.topology B
      have : OrderTopology B := ⟨rfl⟩
      have : DiscreteTopology B := prodLex_uLiftInt_discrete
      exact jumpsDiscrete _
    have hlr : l ≤ r := (f (Classical.arbitrary Y)).property.1.trans
      (f (Classical.arbitrary Y)).property.2
    exact transport e hj ⟨l, left_mem_Icc.mpr hlr⟩ ⟨r, right_mem_Icc.mpr hlr⟩
      (fun i ↦ i.property.1) (fun i ↦ i.property.2)

private theorem prescribed (Y : Type u) (a b : Y) (hab : a = b → Subsingleton Y) :
    ∃ _ : LinearOrder Y, Jumps Y ∧ (∀ i, a ≤ i) ∧ ∀ i, i ≤ b := by
  classical
  have : Nonempty Y := ⟨a⟩
  obtain ⟨o, hj, ⟨p, hp⟩, ⟨q, hq⟩⟩ := existsAlphabet Y
  let e := Equiv.swap a p
  let f := e.trans (Equiv.swap (e b) q)
  have hfb : f b = q := Equiv.swap_apply_left _ _
  have hfa : f a = p := by
    by_cases h : a = b
    · exact (hab h).elim _ _
    have hpa : e a = p := Equiv.swap_apply_left _ _
    have hne : p ≠ q := fun he ↦ h ((le_antisymm ((hq _).trans (he ▸ hp b))
      ((hq _).trans (he ▸ hp a))))
    exact (congrArg (Equiv.swap (e b) q) hpa).trans
      (Equiv.swap_apply_of_ne_of_ne (hpa ▸ (e.injective.ne h)) hne)
  let o' := LinearOrder.lift' f f.injective
  refine ⟨o', @pullJumps Y Y o' o { toEquiv := f, map_rel_iff' := Iff.rfl } hj, ?_, ?_⟩
  · exact fun i ↦ show @LE.le Y o.toLE (f a) (f i) from hfa.symm ▸ hp _
  exact fun i ↦ show @LE.le Y o.toLE (f i) (f b) from hfb.symm ▸ hq _

variable {X : Type u} [MetricSpace X]

private structure Layer (A : Set X) where
  I : Type u
  order : LinearOrder I
  cell : I → Set X
  inside : ∀ i, cell i ⊆ A
  cover : ∀ x ∈ A, ∃ i, x ∈ cell i
  uniq : ∀ {i j x}, x ∈ cell i → x ∈ cell j → i = j
  opened : ∀ i, IsOpen (cell i)
  l : I → X
  r : I → X
  left : ∀ i, l i ∈ cell i
  right : ∀ i, r i ∈ cell i
  diff : ∀ i, l i = r i → (cell i).Subsingleton

attribute [local instance] Layer.order

omit [MetricSpace X] in
private theorem marks {S : Set X} (hs : S.Nonempty) (p q : X)
    (he : p = q → S.Subsingleton) :
    ∃ a ∈ S, ∃ b ∈ S, (a = b → S.Subsingleton) ∧ (p ∈ S → a = p) ∧ (q ∈ S → b = q) := by
  by_cases ht : S.Subsingleton
  · obtain ⟨a, ha⟩ := hs
    exact ⟨a, ha, a, ha, fun _ ↦ ht, fun h ↦ ht ha h, fun h ↦ ht ha h⟩
  have hn := not_subsingleton_iff.mp ht
  by_cases hp : p ∈ S
  · by_cases hq : q ∈ S
    · exact ⟨p, hp, q, hq, he, fun _ ↦ rfl, fun _ ↦ rfl⟩
    obtain ⟨b, hb, hne⟩ := hn.exists_ne p
    exact ⟨p, hp, b, hb, fun h ↦ (hne h.symm).elim, fun _ ↦ rfl, fun h ↦ (hq h).elim⟩
  obtain ⟨b, hb⟩ := hs
  by_cases hq : q ∈ S
  · obtain ⟨a, ha, hne⟩ := hn.exists_ne q
    exact ⟨a, ha, q, hq, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun _ ↦ rfl⟩
  obtain ⟨a, ha, hne⟩ := hn.exists_ne b
  exact ⟨a, ha, b, hb, fun h ↦ (hne h).elim, fun h ↦ (hp h).elim, fun h ↦ (hq h).elim⟩

private def Fine {A : Set X} (L : Layer A) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ L.cell i, ∀ y ∈ L.cell i, dist x y < ε

private theorem subdivide [h : UltraparacompactSpace X] {A : Set X} (ha : IsOpen A)
    (p q : X) (hp : p ∈ A) (hq : q ∈ A) (hd : p = q → A.Subsingleton)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ L : Layer A, Fine L ε ∧ Jumps L.I ∧ (∃ a, L.l a = p ∧ ∀ i, a ≤ i) ∧
      ∃ b, L.r b = q ∧ ∀ i, i ≤ b := by
  let U := {W : Set X | IsOpen W ∧ (∀ x ∈ W, ∀ y ∈ W, dist x y < ε) ∧
    (p ∈ W → q ∈ W → p = q)}
  have hu : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let B := Metric.ball x (ε / 2)
    have hx : x ∈ B := Metric.mem_ball_self (half_pos hε)
    have hs : ∀ y ∈ B, ∀ z ∈ B, dist y z < ε := by
      intro y hy z hz
      exact (dist_triangle_right y z x).trans_lt (by
        linarith [Metric.mem_ball.mp hy, Metric.mem_ball.mp hz])
    by_cases hxp : x = p
    · by_cases hpq : p = q
      · exact mem_sUnion.mpr ⟨B, ⟨Metric.isOpen_ball, hs, fun _ _ ↦ hpq⟩, hx⟩
      exact mem_sUnion.mpr ⟨B ∩ {q}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
        fun y hy z hz ↦ hs y hy.1 z hz.1, fun _ h ↦ (h.2 rfl).elim⟩, hx, hxp ▸ hpq⟩
    exact mem_sUnion.mpr ⟨B ∩ {p}ᶜ, ⟨Metric.isOpen_ball.inter isOpen_compl_singleton,
      fun y hy z hz ↦ hs y hy.1 z hz.1, fun h ↦ (h.2 rfl).elim⟩, hx, hxp⟩
  obtain ⟨V, hv, hv'⟩ := h.refineCover U (fun _ h ↦ h.1) hu
  let I := {W : Set X | W ∈ V 0 ∧ (A ∩ W).Nonempty}
  let C (i : I) := A ∩ i.val
  have cover (x : X) (hx : x ∈ A) : ∃ i : I, x ∈ C i := by
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp ((hv 0).cover.symm ▸ mem_univ x : x ∈ ⋃₀ V 0)
    exact ⟨⟨W, hw, x, hx, hxw⟩, hx, hxw⟩
  have uniq {i j : I} {x : X} (hi : x ∈ C i) (hj : x ∈ C j) : i = j :=
    Subtype.ext (hv' x ⟨i.property.1, hi.2⟩ ⟨j.property.1, hj.2⟩)
  obtain ⟨a, hpa⟩ := cover p hp
  obtain ⟨b, hqb⟩ := cover q hq
  have he : a = b → Subsingleton I := by
    intro hab
    obtain ⟨W, hw, hsub⟩ := (hv 0).refines a.val a.property.1
    have hA := hd (hw.2.2 (hsub hpa.2) (hsub (show q ∈ C a from hab.symm ▸ hqb).2))
    have eq (i : I) : i = a := by
      obtain ⟨x, hx⟩ := i.property.2
      exact uniq (show p ∈ C i from hA hx.1 hp ▸ hx) hpa
    exact ⟨fun i j ↦ (eq i).trans (eq j).symm⟩
  obtain ⟨o, hj, hl, hr⟩ := prescribed I a b he
  choose l hleft r hright hdiff hl' hr' using fun i : I ↦
    marks i.property.2 p q (fun h _ h₁ _ h₂ ↦ hd h h₁.1 h₂.1)
  let L : Layer A := ⟨I, o, C, fun _ ↦ inter_subset_left, cover, uniq,
    fun i ↦ ha.inter ((hv 0).isOpen i.val i.property.1), l, r, hleft, hright, hdiff⟩
  refine ⟨L, ?_, hj, ⟨a, hl' a hpa, hl⟩, b, hr' b hqb, hr⟩
  intro i x hx y hy
  obtain ⟨W, hw, hsub⟩ := (hv 0).refines i.val i.property.1
  exact hw.2.1 x (hsub hx.2) y (hsub hy.2)

private theorem openPiece {Y J : Type u} [LinearOrder Y] [LinearOrder J]
    (A : Set Y) (C : J → Set Y) (l r : J → Y) (hj : Jumps J)
    (hA : @IsOpen Y (Preorder.topology Y) A) (hsub : ∀ i, C i ⊆ A)
    (hcov : ∀ x ∈ A, ∃ i, x ∈ C i) (hl : ∀ i, l i ∈ C i) (hr : ∀ i, r i ∈ C i)
    (hord : ∀ i j : J, i < j → ∀ x ∈ C i, ∀ y ∈ C j, x < y)
    (hb : ∀ i, ∀ x ∈ C i, l i ≤ x ∧ x ≤ r i) (i : J) :
    @IsOpen Y (Preorder.topology Y) (C i) := by
  let := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  have left : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j < i, Disjoint V (C j) := by
    by_cases h : ∃ j, j < i
    · obtain ⟨j, hji⟩ := h
      obtain ⟨p, hp, hmax⟩ := hj.1 i j hji
      refine ⟨Ioi (r p), isOpen_Ioi, fun x hx ↦ hord p i hp _ (hr p) _ hx,
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmax k hk).eq_or_lt with rfl | hkp
      · exact hx.not_ge (hb _ x hxc).2
      exact hx.not_ge (hord k p hkp x hxc _ (hr p)).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  have right : ∃ V : Set Y, IsOpen V ∧ C i ⊆ V ∧ ∀ j > i, Disjoint V (C j) := by
    by_cases h : ∃ j, i < j
    · obtain ⟨j, hij⟩ := h
      obtain ⟨p, hp, hmin⟩ := hj.2 i j hij
      refine ⟨Iio (l p), isOpen_Iio, fun x hx ↦ hord i p hp _ hx _ (hl p),
        fun k hk ↦ disjoint_left.mpr fun x hx hxc ↦ ?_⟩
      rcases (hmin k hk).eq_or_lt with rfl | hpk
      · exact hx.not_ge (hb _ x hxc).1
      exact hx.not_ge (hord p k hpk _ (hl p) x hxc).le
    exact ⟨univ, isOpen_univ, subset_univ _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  obtain ⟨L, ho, hs, hd⟩ := left
  obtain ⟨R, ho', hs', hd'⟩ := right
  have he : C i = A ∩ L ∩ R := by
    refine Subset.antisymm (subset_inter (subset_inter (hsub i) hs) hs') ?_
    rintro x ⟨⟨ha, hl⟩, hr⟩
    obtain ⟨j, hx⟩ := hcov x ha
    rcases lt_trichotomy j i with h | rfl | h
    · exact (disjoint_left.mp (hd j h) hl hx).elim
    · exact hx
    exact (disjoint_left.mp (hd' j h) hr hx).elim
  rw [he]
  exact (hA.inter ho).inter ho'

private abbrev Stage (X : Type u) [MetricSpace X] := Layer (univ : Set X)

private def Before (A : Stage X) (x y : X) := ∃ i j : A.I, i < j ∧ x ∈ A.cell i ∧ y ∈ A.cell j

private def Low (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x = A.l i ∧ y ∈ A.cell i

private def High (A : Stage X) (x y : X) :=
  Before A x y ∨ ∃ i, x ∈ A.cell i ∧ y = A.r i

private def Visible (A : Stage X) [LinearOrder X] :=
  ∀ i, @IsOpen X (Preorder.topology X) (A.cell i)

private def Respects (A : Stage X) [LinearOrder X] :=
  (∀ x y, Before A x y → x < y) ∧ ∀ i, ∀ x ∈ A.cell i, A.l i ≤ x ∧ x ≤ A.r i

private structure Refines (A B : Stage X) : Prop where
  before : ∀ x y, Before A x y → Before B x y
  low : ∀ x y, Low A x y → Low B x y
  high : ∀ x y, High A x y → High B x y
  visible : ∀ [LinearOrder X], Respects B → Visible A → Visible B

private theorem step [UltraparacompactSpace X] (A : Stage X) (ε : ℝ) (hε : 0 < ε) :
    ∃ B : Stage X, Refines A B ∧ Fine B ε := by
  choose C hf hj ha hb using fun i : A.I ↦
    subdivide (A.opened i) _ _ (A.left i) (A.right i) (A.diff i) hε
  let J := Σₗ i : A.I, (C i).I
  let B : Stage X :=
    { I := J
      order := inferInstance
      cell := fun j ↦ (C (ofLex j).1).cell (ofLex j).2
      inside := fun _ ↦ subset_univ _
      cover := fun x _ ↦ by
        obtain ⟨i, hi⟩ := A.cover x (mem_univ _)
        obtain ⟨j, hj⟩ := (C i).cover x hi
        exact ⟨toLex ⟨i, j⟩, hj⟩
      uniq := by
        rintro ⟨i, j⟩ ⟨k, l⟩ x hx hy
        have he : i = k := A.uniq ((C i).inside j hx) ((C k).inside l hy)
        subst k
        exact congrArg (fun a ↦ toLex (Sigma.mk i a)) ((C i).uniq hx hy)
      opened := fun j ↦ (C (ofLex j).1).opened _
      l := fun j ↦ (C (ofLex j).1).l (ofLex j).2
      r := fun j ↦ (C (ofLex j).1).r (ofLex j).2
      left := fun j ↦ (C (ofLex j).1).left _
      right := fun j ↦ (C (ofLex j).1).right _
      diff := fun j ↦ (C (ofLex j).1).diff _ }
  have hbefore : ∀ x y, Before A x y → Before B x y := by
    rintro x y ⟨i, j, hij, hx, hy⟩
    obtain ⟨a, ha⟩ := (C i).cover x hx
    obtain ⟨b, hb⟩ := (C j).cover y hy
    exact ⟨toLex ⟨i, a⟩, toLex ⟨j, b⟩, Sigma.Lex.lt_def.mpr (Or.inl hij), ha, hb⟩
  refine ⟨B, ⟨hbefore, ?_, ?_, ?_⟩, fun j ↦ hf (ofLex j).1 (ofLex j).2⟩
  · rintro x y (h | ⟨i, rfl, hy⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨a, he, hmin⟩ := ha i
    obtain ⟨b, hb⟩ := (C i).cover y hy
    rcases (hmin b).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, he.symm, hb⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      he ▸ (C i).left a, hb⟩
  · rintro x y (h | ⟨i, hx, rfl⟩)
    · exact Or.inl (hbefore _ _ h)
    obtain ⟨b, he, hmax⟩ := hb i
    obtain ⟨a, ha⟩ := (C i).cover x hx
    rcases (hmax a).eq_or_lt with rfl | h
    · exact Or.inr ⟨toLex ⟨i, a⟩, ha, he.symm⟩
    exact Or.inl ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩),
      ha, he ▸ (C i).right b⟩
  · rintro o ⟨hord, hbound⟩ hvis ⟨i, j⟩
    exact openPiece _ _ _ _ (hj i) (hvis i) (C i).inside (C i).cover (C i).left
      (C i).right (fun a b h x hx y hy ↦ hord x y
        ⟨toLex ⟨i, a⟩, toLex ⟨i, b⟩, Sigma.Lex.lt_def.mpr (Or.inr ⟨rfl, h⟩), hx, hy⟩)
      (fun a ↦ hbound (toLex ⟨i, a⟩)) j

private theorem limitOrder (A : ℕ → Stage X) (hs : ∀ n, Refines (A n) (A (n + 1)))
    (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) :
    ∃ _ : LinearOrder X, (∀ x y : X, x < y ↔ ∃ n, Before (A n) x y) ∧
      ∀ n, Respects (A n) := by
  classical
  let R (x y : X) := ∃ n, Before (A n) x y
  have grow (x y : X) {m n : ℕ} (hmn : m ≤ n) (h : Before (A m) x y) : Before (A n) x y := by
    induction n, hmn using Nat.le_induction with
    | base => exact h
    | succ n _ ih => exact (hs n).before _ _ ih
  have : Std.Irrefl R := by
    constructor
    rintro x ⟨n, i, j, hij, hi, hj⟩
    exact hij.ne ((A n).uniq hi hj)
  have : IsTrans X R := by
    constructor
    rintro x y z ⟨m, hxy⟩ ⟨n, hyz⟩
    obtain ⟨i, j, hij, hx, hy⟩ := grow x y (le_max_left m n) hxy
    obtain ⟨j', k, hjk, hy', hz⟩ := grow y z (le_max_right m n) hyz
    have he := (A (max m n)).uniq hy hy'
    subst j'
    exact ⟨_, i, k, hij.trans hjk, hx, hz⟩
  have : IsStrictOrder X R := {}
  have : Std.Trichotomous R := by
    apply Std.trichotomous_of_rel_or_eq_or_rel_swap
    intro x y
    by_cases h : x = y
    · exact Or.inr (Or.inl h)
    obtain ⟨n, hn⟩ := hf _ (dist_pos.mpr h)
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    obtain ⟨j, hj⟩ := (A n).cover y (mem_univ _)
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact Or.inl ⟨n, i, j, hij, hi, hj⟩
    · exact (lt_irrefl _ (hn i x hi y hj)).elim
    exact Or.inr (Or.inr ⟨n, j, i, hji, hj, hi⟩)
  have : IsStrictTotalOrder X R := {}
  let := linearOrderOfSTO R
  refine ⟨inferInstance, fun x y ↦ Iff.rfl, fun n ↦ ⟨fun x y h ↦ ?_, ?_⟩⟩
  · exact (show R x y from ⟨n, h⟩)
  intro i x hx
  have lo (m : ℕ) (hm : n ≤ m) : Low (A m) ((A n).l i) x := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, rfl, hx⟩
    | succ m _ ih => exact (hs m).low _ _ ih
  have hi (m : ℕ) (hm : n ≤ m) : High (A m) x ((A n).r i) := by
    induction m, hm using Nat.le_induction with
    | base => exact Or.inr ⟨i, hx, rfl⟩
    | succ m _ ih => exact (hs m).high _ _ ih
  constructor
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases lo _ (le_max_right m n) with h' | ⟨j, he, hj⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : b = j := (A _).uniq hb (he.symm ▸ (A _).left j)
    exact hab.ne (((A _).uniq ha hj).trans he'.symm)
  · apply le_of_not_gt
    rintro ⟨m, h⟩
    obtain ⟨a, b, hab, ha, hb⟩ := grow _ _ (le_max_left m n) h
    rcases hi _ (le_max_right m n) with h' | ⟨j, hj, he⟩
    · exact asymm (r := R) ⟨m, h⟩ ⟨max m n, h'⟩
    have he' : a = j := (A _).uniq ha (he.symm ▸ (A _).right j)
    exact hab.ne (he'.trans ((A _).uniq hj hb))

private theorem agree [LinearOrder X] (A : ℕ → Stage X)
    (ho : ∀ x y : X, x < y ↔ ∃ n, Before (A n) x y)
    (hs : ∀ n, Refines (A n) (A (n + 1))) (hr : ∀ n, Respects (A n))
    (h0 : Visible (A 0)) (hf : ∀ ε > 0, ∃ n, Fine (A n) ε) : OrderTopology X := by
  have hv (n : ℕ) : Visible (A n) := by
    induction n with
    | zero => exact h0
    | succ n ih => exact (hs n).visible (hr _) ih
  have ht : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  refine ⟨le_antisymm ((@continuous_id_iff_le X _ (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ht _ id).mpr fun x ↦ ⟨?_, ?_⟩)) ?_⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hx, hy'⟩ := (ho x y).mp hy
    exact mem_of_superset (((A n).opened j).mem_nhds hy') fun z hz ↦
      (hr n).1 x z ⟨i, j, hij, hx, hz⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨n, i, j, hij, hy', hx⟩ := (ho y x).mp hy
    exact mem_of_superset (((A n).opened i).mem_nhds hy') fun z hz ↦
      (hr n).1 z x ⟨i, j, hij, hz, hx⟩
  · refine TopologicalSpace.le_def.mpr fun U hu ↦
      (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr ?_
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hu x hx
    obtain ⟨n, hn⟩ := hf ε hε
    obtain ⟨i, hi⟩ := (A n).cover x (mem_univ _)
    have hy := @IsOpen.mem_nhds X (Preorder.topology X) _ _ (hv n i) hi
    exact mem_of_superset hy fun y hy ↦ hsub (Metric.mem_ball.mpr
      (hn i y hy x hi))

private theorem construct [Nontrivial X] [UltraparacompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  let root : Stage X :=
    { I := PUnit.{u+1}
      order := inferInstance
      cell := fun _ ↦ univ
      inside := fun _ ↦ subset_rfl
      cover := fun x _ ↦ ⟨PUnit.unit, mem_univ x⟩
      uniq := fun _ _ ↦ Subsingleton.elim _ _
      opened := fun _ ↦ isOpen_univ
      l := fun _ ↦ p
      r := fun _ ↦ q
      left := fun _ ↦ mem_univ _
      right := fun _ ↦ mem_univ _
      diff := fun _ h ↦ (hpq h).elim }
  obtain ⟨ε, -, hε, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  choose next hn hf using fun (n : ℕ) (A : Stage X) ↦ step A (ε n) (hε n)
  let A (n : ℕ) : Stage X := Nat.rec root next n
  have hs (n : ℕ) : Refines (A n) (A (n + 1)) := hn n _
  have hb (δ : ℝ) (hd : 0 < δ) : ∃ n, Fine (A n) δ := by
    obtain ⟨n, hlt⟩ := (ht.eventually (gt_mem_nhds hd)).exists
    exact ⟨n + 1, fun i x hx y hy ↦ (hf n (A n) i x hx y hy).trans hlt⟩
  obtain ⟨o, ho, hr⟩ := limitOrder A hs hb
  exact ⟨o, agree A ho hs hr (fun _ ↦ @isOpen_univ X (Preorder.topology X)) hb⟩

variable {Y : Type u} [TopologicalSpace Y]

/-- A compatible metric and disjoint refinements give a sequence of nested partitions.
Ordering their children discretely yields an order inducing the original topology. -/
theorem orderable [UltraparacompactSpace Y] [MetrizableSpace Y] :
    ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  cases subsingleton_or_nontrivial Y with
  | inl hs => exact discrete_linearlyOrderable
  | inr hn =>
    let := metrizableSpaceMetric Y
    exact construct

end TopologyByExample.OrderedPartition
