/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Data for the forcing with finite chains of models

The side conditions of the forcing are countable subsets of `H(θ)` which are closed under finitely
many operations. In contrast to the forcing with symmetric systems, the points need not be countable
ordinals: they form an arbitrary set, and the admissible points are given by a directed set.

* `ChainData`: a ccc poset `S`, a set `Pt` of points and a set `B` of requirements. The relation
  `inn` says that the point `x` is in the interior of the neighbourhood of the point `y`, and `ok`
  says that the point `x` meets the requirement `b`. A set of names for points contains a point
  which meets a suitable requirement only if some condition forces that it is positive.
* `ChainSys`: data together with a function which codes the operations.
* `ChainData.exists_sys`: such a function exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x y z C a s t c γ v : ZFSet.{u}}

/-- The set `Y` of pairs of a point and a condition is positive at the condition `t`: there is a
countable set of points, each put into `Y` by a condition above `t`, which meets each finite
intersection of interiors of neighbourhoods which contains a point that meets the requirement
`b`. -/
def Witness (S : ForcingPoset V) (Pt inn ok : ZFSet.{u}) (Y : ZFSet.{u} → ZFSet.{u} → Prop)
    (t c b : ZFSet.{u}) : Prop :=
  IsCountableIn V c ∧ c ⊆ Pt ∧ (∀ y ∈ c, ∃ s ∈ S.P, S.Le t s ∧ Y y s) ∧
    ∀ x ∈ Pt, ZFSet.pair b x ∈ ok → ∀ J ∈ finSubsetsIn V Pt,
      (∀ j ∈ J, ZFSet.pair x j ∈ inn) → ∃ y ∈ c, ∀ j ∈ J, ZFSet.pair y j ∈ inn

/-- A ccc poset with a set of points and a set of requirements. -/
structure ChainData (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The size bound for the models. -/
  θ : ZFSet.{u}
  /-- The bound belongs to the model. -/
  θ_mem : θ ∈ V
  /-- The bound is a regular cardinal. -/
  θ_reg : IsRegularCardinalIn V θ
  /-- The bound is larger than `ω₁`. -/
  θ_large : aleph1In V ∈ θ
  /-- The poset. -/
  S : ForcingPoset V
  /-- The poset is small. -/
  small : S.P ∈ heredCardLtIn V θ
  /-- The poset is ccc. -/
  ccc : HasCCC V S
  /-- The set of points. -/
  Pt : ZFSet.{u}
  /-- The set of points is small. -/
  Pt_small : Pt ∈ heredCardLtIn V θ
  /-- The set of finite sets of points is small. -/
  fins_small : finSubsetsIn V Pt ∈ heredCardLtIn V θ
  /-- The set of requirements. -/
  B : ZFSet.{u}
  /-- The set of requirements is small. -/
  B_small : B ∈ heredCardLtIn V θ
  /-- The pairs `(x, y)` such that `x` is in the interior of the neighbourhood of `y`. -/
  inn : ZFSet.{u}
  /-- The relation belongs to the model. -/
  inn_mem : inn ∈ V
  /-- A point is in the interior of its neighbourhood. -/
  inn_refl : ∀ x ∈ Pt, ZFSet.pair x x ∈ inn
  /-- The pairs `(b, x)` such that `x` meets the requirement `b`. -/
  ok : ZFSet.{u}
  /-- The relation belongs to the model. -/
  ok_mem : ok ∈ V
  /-- Countably many requirements are met by one point. -/
  ok_ex : ∀ c ∈ V, c ⊆ B → IsCountableIn V c → ∃ x ∈ Pt, ∀ b ∈ c, ZFSet.pair b x ∈ ok
  /-- The requirement which belongs to a point. -/
  nb : ZFSet.{u}
  /-- The function belongs to the model. -/
  nb_mem : nb ∈ V
  /-- It maps points to requirements. -/
  nb_func : ZFSet.IsFunc Pt B nb
  /-- If a condition puts a point which meets a suitable requirement into a set, then some
  condition below it forces that the set is positive. -/
  key : ∀ Y ∈ V, ∃ b ∈ B, ∀ t ∈ S.P, ∀ x ∈ Pt, ZFSet.pair b x ∈ ok →
    ZFSet.pair x t ∈ Y → ∃ t' ∈ S.P, S.Le t' t ∧ ∃ c ∈ V, ∃ δ ∈ B,
      Witness S Pt inn ok (fun y s ↦ ZFSet.pair y s ∈ Y) t' c δ

namespace ChainData

variable (D : ChainData V)

/-- The sets which are hereditarily of size less than `θ`. -/
noncomputable def H : ZFSet.{u} := heredCardLtIn V D.θ

/-- The finite sets of points. -/
noncomputable def F : ZFSet.{u} := finSubsetsIn V D.Pt

theorem omega_mem_θ : ZFSet.omega.{u} ∈ D.θ :=
  D.θ_reg.1.1.isTransitive.mem_trans omega_mem_aleph1In D.θ_large

theorem H_mem : D.H ∈ V := heredCardLtIn_mem D.θ_mem

theorem H_sub (h : x ∈ D.H) : x ∈ V := trans D.H_mem h

theorem H_trans (h : x ∈ D.H) (hy : y ∈ x) : y ∈ D.H :=
  heredCardLtIn_isTransitive D.θ_mem D.θ_reg.1 _ h hy

theorem H_subset (h : x ∈ D.H) (hy : y ∈ V) (hs : y ⊆ x) : y ∈ D.H :=
  subset_mem_heredCardLtIn_of_mem D.θ_mem D.θ_reg.1 hy h hs

theorem H_pair (hx : x ∈ D.H) (hy : y ∈ D.H) : ZFSet.pair x y ∈ D.H :=
  pair_mem_heredCardLtIn D.θ_mem D.θ_reg D.omega_mem_θ hx hy

theorem fst_mem_H (h : ZFSet.pair x y ∈ D.H) : x ∈ D.H := by
  have h' : ({x} : ZFSet.{u}) ∈ D.H := D.H_trans h (by simp [ZFSet.pair])
  exact D.H_trans h' (by simp)

theorem H_insert (hx : x ∈ D.H) (hy : y ∈ D.H) : insert x y ∈ D.H :=
  insert_mem_heredCardLtIn D.θ_mem D.θ_reg D.omega_mem_θ hx hy

theorem H_prod (hx : x ∈ D.H) (hy : y ∈ D.H) : ZFSet.prod x y ∈ D.H :=
  prod_mem_heredCardLtIn D.θ_mem D.θ_reg D.omega_mem_θ hx hy

theorem aleph1_mem_H : aleph1In V ∈ D.H :=
  aleph1In_mem_heredCardLtIn D.θ_mem D.θ_reg.1 D.θ_large

theorem omega_mem_H : ZFSet.omega ∈ D.H := D.H_trans D.aleph1_mem_H omega_mem_aleph1In

theorem nat_mem_H (n : ℕ) : zfNat n ∈ D.H := D.H_trans D.omega_mem_H (zfNat_mem_omega n)

theorem empty_mem_H : (∅ : ZFSet.{u}) ∈ D.H := D.nat_mem_H 0

theorem H_of_countable (hx : x ∈ V) (hs : x ⊆ D.H) (hc : IsCountableIn V x) : x ∈ D.H :=
  mem_heredCardLtIn_of_subset D.θ_mem D.θ_reg D.omega_mem_θ hx hs ⟨_, D.omega_mem_θ, hc⟩

theorem Pt_H : D.Pt ∈ D.H := D.Pt_small

theorem B_H : D.B ∈ D.H := D.B_small

theorem S_H : D.S.P ∈ D.H := D.small

theorem F_H : D.F ∈ D.H := D.fins_small

theorem Pt_mem : D.Pt ∈ V := D.H_sub D.Pt_H

theorem B_mem : D.B ∈ V := D.H_sub D.B_H

theorem F_mem : D.F ∈ V := D.H_sub D.F_H

theorem mem_F : x ∈ D.F ↔ x ⊆ D.Pt ∧ {y | y ∈ x}.Finite := mem_finSubsetsIn_iff D.Pt_mem

/-- The set `c` and the requirement `b` witness that the points which `C` adds to `a` form a
positive set. -/
def PosW (C a t c b : ZFSet.{u}) : Prop :=
  Witness D.S D.Pt D.inn D.ok (fun y s ↦ ZFSet.pair (insert y a) s ∈ C) t c b

/-- The points which `C` adds to `a` form a positive set. -/
def Pos (C a t : ZFSet.{u}) : Prop := ∃ c ∈ V, ∃ b ∈ D.B, D.PosW C a t c b

/-- The pairs `(a, t)` such that the points which `C` adds to `a` form a positive set. -/
noncomputable def down (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ D.F, ∃ t ∈ D.S.P, z = ZFSet.pair a t ∧ D.Pos C a t)
    (ZFSet.prod D.F D.S.P)

theorem mem_down : ZFSet.pair a t ∈ D.down C ↔ a ∈ D.F ∧ t ∈ D.S.P ∧ D.Pos C a t := by
  simp only [down, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨h, a', -, t', -, he, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h.1, h.2, hp⟩
  · exact fun ⟨h, h', hp⟩ ↦ ⟨⟨h, h'⟩, a, h, t, h', rfl, hp⟩

theorem definable_posW : DefinablePred V fun ρ ↦ D.PosW (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h₁ := definable1_isCountableIn (M := V)
  have h₂ := definable_le D.S
  have h₃ := definable_insert (V := V)
  have := D.S.P_mem
  have := D.inn_mem
  have := D.ok_mem
  have := D.Pt_mem
  have : finSubsetsIn V D.Pt ∈ V := D.F_mem
  unfold PosW Witness
  zfdef [h₁, h₂, h₃]
  exact fun _ h _ h' ↦ insert_mem h h'

theorem definable_pos : Definable3 V D.Pos := by
  have := D.B_mem
  have h : DefinablePred V fun ρ ↦ ∃ c ∈ V, ∃ γ ∈ D.B, D.PosW (ρ 0) (ρ 1) (ρ 2) c γ :=
    .ex' (.bex' (.const this) ((D.definable_posW.reindex
      fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl))
  exact h

theorem down_mem (hC : C ∈ V) : D.down C ∈ V := by
  have := D.F_mem
  have := D.S.P_mem
  have h := D.definable_pos
  exact sep_mem_of_definable (by zfdef [h]) (prod_mem D.F_mem D.S.P_mem)

theorem down_mem_H (hC : C ∈ V) : D.down C ∈ D.H :=
  D.H_subset (D.H_prod D.F_H D.S_H) (D.down_mem hC) ZFSet.sep_subset

/-- A countable set of conditions, which `C` pairs with `a`, is predense in the set of these
conditions. -/
def Anti (C a v : ZFSet.{u}) : Prop :=
  IsCountableIn V v ∧ (∀ s ∈ v, s ∈ D.S.P ∧ ZFSet.pair a s ∈ C) ∧
    ∀ t ∈ D.S.P, ZFSet.pair a t ∈ C → ∃ s ∈ v, D.S.Compat s t

theorem exists_anti (hC : C ∈ V) (ha : a ∈ V) : ∃ v ∈ D.H, D.Anti C a v := by
  have hW : ZFSet.sep (fun t ↦ ZFSet.pair a t ∈ C) D.S.P ∈ V :=
    sep_mem_of_definable (by zfdef) D.S.P_mem
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset D.S hW ZFSet.sep_subset
  obtain ⟨hAV, hAa⟩ := (mem_antichainsIn D.S).mp hA
  refine ⟨A, D.H_subset D.S_H hAV hAa.1, D.ccc A hAV hAa,
    fun s hs ↦ ZFSet.mem_sep.mp (hAD hs), fun t ht h ↦ ?_⟩
  obtain ⟨s, hs, hc⟩ := hAm t (ZFSet.mem_sep.mpr ⟨ht, h⟩)
  exact ⟨s, hs, hc.symm⟩

end ChainData

/-- Data with a function which codes the operations. -/
structure ChainSys (V : Set ZFSet.{u}) [TransitiveModel V] extends ChainData V where
  /-- The function. -/
  Φ : ZFSet.{u}
  /-- The function belongs to the model. -/
  Φ_mem : Φ ∈ V
  /-- It is a function. -/
  Φ_func : ZFSet.IsFunc (ZFSet.prod (ZFSet.prod ZFSet.omega toChainData.H) toChainData.H)
    toChainData.H Φ
  /-- The operation `0` counts the elements of a countable set. -/
  count : ∀ x ∈ toChainData.H, IsCountableIn V x → IsInjection x ZFSet.omega (op Φ 0 x ∅)
  /-- The operation `1` inverts a function. -/
  inv : ∀ e ∈ toChainData.H, ∀ n ∈ toChainData.H, ∀ y, ZFSet.pair y n ∈ e →
    ZFSet.pair (op Φ 1 e n) n ∈ e
  /-- The operation `2` is the intersection with `ω₁`. -/
  height : ∀ x ∈ toChainData.H, op Φ 2 x ∅ = x ∩ aleph1In V
  /-- The operation `3` inserts an element. -/
  insert_eq : ∀ x ∈ toChainData.H, ∀ y ∈ toChainData.H, op Φ 3 x y = insert x y
  /-- The operation `4` gives a requirement for a set of points. -/
  level : ∀ C ∈ toChainData.H, ∀ a ∈ toChainData.H, op Φ 4 C a ∈ B ∧ ∀ t ∈ S.P, ∀ x ∈ Pt,
    ZFSet.pair (op Φ 4 C a) x ∈ ok → ZFSet.pair (insert x a) t ∈ C →
      ∃ t' ∈ S.P, S.Le t' t ∧ toChainData.Pos C a t'
  /-- The operation `5` gives the set for the shorter sequences. -/
  down_eq : ∀ C ∈ toChainData.H, op Φ 5 C ∅ = toChainData.down C
  /-- The operation `6` gives witnesses. -/
  witness : ∀ C ∈ toChainData.H, ∀ a ∈ toChainData.H, ∀ t ∈ toChainData.H,
    toChainData.Pos C a t → ∃ c ∈ V, ∃ b ∈ B, op Φ 6 C (ZFSet.pair a t) = ZFSet.pair c b ∧
      toChainData.PosW C a t c b
  /-- The operation `7` gives a weaker condition. -/
  up : ∀ C ∈ toChainData.H, ∀ a ∈ toChainData.H, ∀ t ∈ toChainData.H,
    (∃ s ∈ S.P, S.Le t s ∧ ZFSet.pair a s ∈ C) →
      op Φ 7 C (ZFSet.pair a t) ∈ S.P ∧ S.Le t (op Φ 7 C (ZFSet.pair a t)) ∧
        ZFSet.pair a (op Φ 7 C (ZFSet.pair a t)) ∈ C
  /-- The operation `8` gives a countable predense set. -/
  anti : ∀ C ∈ toChainData.H, ∀ a ∈ toChainData.H, toChainData.Anti C a (op Φ 8 C a)
  /-- The operation `9` gives the requirement which belongs to a point. -/
  nb_eq : ∀ x ∈ Pt, op Φ 9 x ∅ = apply nb x

namespace ChainData

variable (D : ChainData V)

/-- The relations which describe the operations. -/
private def rels : List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  [fun x _ v ↦ IsCountableIn V x → IsInjection x ZFSet.omega v,
    fun e n v ↦ (∃ y ∈ V, ZFSet.pair y n ∈ e) → ZFSet.pair v n ∈ e,
    fun x _ v ↦ v ⊆ x ∧ v ⊆ aleph1In V ∧ ∀ ξ ∈ aleph1In V, ξ ∈ x → ξ ∈ v,
    fun x y v ↦ v = insert x y,
    fun C a v ↦ v ∈ D.B ∧ ∀ t ∈ D.S.P, ∀ x ∈ D.Pt, ZFSet.pair v x ∈ D.ok →
      ZFSet.pair (insert x a) t ∈ C → ∃ t' ∈ D.S.P, D.S.Le t' t ∧ D.Pos C a t',
    fun C _ v ↦ v ⊆ ZFSet.prod D.F D.S.P ∧ ∀ a ∈ D.F, ∀ t ∈ D.S.P,
      ZFSet.pair a t ∈ v ↔ D.Pos C a t,
    fun C z v ↦ ∀ a ∈ V, ∀ t ∈ V, z = ZFSet.pair a t → D.Pos C a t →
      ∃ c ∈ V, ∃ γ ∈ D.B, v = ZFSet.pair c γ ∧ D.PosW C a t c γ,
    fun C z v ↦ ∀ a ∈ V, ∀ t ∈ V, z = ZFSet.pair a t →
      (∃ s ∈ D.S.P, D.S.Le t s ∧ ZFSet.pair a s ∈ C) →
        v ∈ D.S.P ∧ D.S.Le t v ∧ ZFSet.pair a v ∈ C,
    fun C a v ↦ D.Anti C a v,
    fun x _ v ↦ x ∈ D.Pt → ZFSet.pair x v ∈ D.nb]

private theorem definable_rels : ∀ R ∈ D.rels, Definable3 V R := by
  have h₁ := definable1_isCountableIn (M := V)
  have h₂ := definable_le D.S
  have h₃ := definable_insert (V := V)
  have h₄ := D.definable_pos
  have h₅ : Definable2 V D.S.Compat := by
    have := D.S.P_mem
    unfold ForcingPoset.Compat
    zfdef [h₂]
  have := D.S.P_mem
  have := D.ok_mem
  have := D.Pt_mem
  have := D.B_mem
  have := D.nb_mem
  have := D.F_mem
  have := aleph1In_mem (M := V)
  have := prod_mem D.F_mem D.S.P_mem
  have hi : ∀ a ∈ V, ∀ b ∈ V, insert a b ∈ V := fun _ h _ h' ↦ insert_mem h h'
  simp only [rels, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold IsInjection
    zfdef [h₁]
  · zfdef
  · zfdef
  · zfdef [h₃]
  · zfdef [h₂, h₃, h₄]
    exact hi
  · zfdef [h₄]
  · refine .all' (.all' (.imp (by zfdef) (.imp (by zfdef [h₄])
      (.ex' (.bex' (.const D.B_mem) ?_)))))
    refine .and (by zfdef) ?_
    exact (D.definable_posW.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0).of_iff
      fun _ _ ↦ Iff.rfl
  · zfdef [h₂]
  · unfold Anti
    zfdef [h₁, h₂, h₅]
  · zfdef

/-- There is a function which codes the operations. -/
theorem exists_sys : ∃ E : ChainSys V, E.toChainData = D := by
  have h0 := D.empty_mem_H
  obtain ⟨Φ, hΦ, hf, h⟩ := exists_op D.H_mem ⟨_, h0⟩ D.rels D.definable_rels (by
    simp only [rels, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨fun x hx _ _ ↦ ?_, fun e he n hn ↦ ?_, fun x hx _ _ ↦ ?_,
      fun x hx y hy ↦ ⟨_, D.H_insert hx hy, rfl⟩, fun C hC a ha ↦ ?_,
      fun C hC _ _ ↦ ?_, fun C _ z _ ↦ ?_, fun C _ z _ ↦ ?_, fun C hC a ha ↦
        D.exists_anti (D.H_sub hC) (D.H_sub ha), fun x _ _ _ ↦ ?_⟩
    · by_cases hc : IsCountableIn V x
      · obtain ⟨e, he, hi⟩ := hc
        exact ⟨e, D.H_subset (D.H_prod hx D.omega_mem_H) he hi.1.1, fun _ ↦ hi⟩
      · exact ⟨∅, h0, fun h ↦ (hc h).elim⟩
    · by_cases hy : ∃ y ∈ V, ZFSet.pair y n ∈ e
      · obtain ⟨y, -, hy⟩ := hy
        exact ⟨y, D.fst_mem_H (D.H_trans he hy), fun _ ↦ hy⟩
      · exact ⟨∅, h0, fun h ↦ (hy h).elim⟩
    · exact ⟨x ∩ aleph1In V, D.H_subset hx (inter_mem (D.H_sub hx) aleph1In_mem)
        fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun ξ h h' ↦ ZFSet.mem_inter.mpr ⟨h', h⟩⟩
    · have := D.S.P_mem
      have := D.H_sub hC
      have := D.H_sub ha
      have := D.Pt_mem
      have hY : ZFSet.sep (fun z ↦ ∃ y ∈ D.Pt, ∃ t ∈ D.S.P, z = ZFSet.pair y t ∧
          ZFSet.pair (insert y a) t ∈ C) (ZFSet.prod D.Pt D.S.P) ∈ V := by
        have h₃ := definable_insert (V := V)
        refine sep_mem_of_definable ?_ (prod_mem D.Pt_mem D.S.P_mem)
        zfdef [h₃]
        exact fun _ h _ h' ↦ insert_mem h h'
      have hm {y t} (hy : y ∈ D.Pt) (ht : t ∈ D.S.P) : ZFSet.pair y t ∈
          ZFSet.sep (fun z ↦ ∃ y ∈ D.Pt, ∃ t ∈ D.S.P, z = ZFSet.pair y t ∧
            ZFSet.pair (insert y a) t ∈ C) (ZFSet.prod D.Pt D.S.P) ↔
          ZFSet.pair (insert y a) t ∈ C := by
        rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
        constructor
        · rintro ⟨-, y', -, t', -, he, h⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h
        · exact fun h ↦ ⟨⟨hy, ht⟩, y, hy, t, ht, rfl, h⟩
      obtain ⟨γ, hγ, h⟩ := D.key _ hY
      refine ⟨γ, D.H_trans D.B_H hγ, hγ, fun t ht x hx hok hC ↦ ?_⟩
      obtain ⟨t', ht', hle, c, hc, δ, hδ, hcc, hcs, hcy, hci⟩ := h t ht x hx hok ((hm hx ht).mpr hC)
      refine ⟨t', ht', hle, c, hc, δ, hδ, hcc, hcs, fun y hy ↦ ?_, hci⟩
      obtain ⟨s, hs, hts, h⟩ := hcy y hy
      exact ⟨s, hs, hts, (hm (hcs hy) hs).mp h⟩
    · refine ⟨D.down C, D.down_mem_H (D.H_sub hC), ZFSet.sep_subset, fun a ha t ht ↦ ?_⟩
      rw [mem_down]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, ht, h⟩⟩
    · by_cases he : ∃ a t, z = ZFSet.pair a t ∧ D.Pos C a t
      · obtain ⟨a, t, rfl, c, hc, γ, hγ, hw⟩ := he
        refine ⟨ZFSet.pair c γ, D.H_pair (D.H_subset D.Pt_H hc hw.2.1) (D.H_trans D.B_H hγ),
          fun a' _ t' _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨c, hc, γ, hγ, rfl, hw⟩
      · exact ⟨∅, h0, fun a _ t _ h h' ↦ (he ⟨a, t, h, h'⟩).elim⟩
    · by_cases he : ∃ a t, z = ZFSet.pair a t ∧ ∃ s ∈ D.S.P, D.S.Le t s ∧ ZFSet.pair a s ∈ C
      · obtain ⟨a, t, rfl, s, hs, hts, h⟩ := he
        refine ⟨s, D.H_trans D.S_H hs, fun a' _ t' _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hs, hts, h⟩
      · exact ⟨∅, h0, fun a _ t _ h h' ↦ (he ⟨a, t, h, h'⟩).elim⟩
    · by_cases hx : x ∈ D.Pt
      · exact ⟨_, D.H_trans D.B_H (apply_mem_codomain D.nb_func hx), fun _ ↦
          pair_apply_mem (isFunction_of_isFunc D.nb_func)
            ((dom_eq_of_isFunc D.nb_func).symm ▸ hx)⟩
      · exact ⟨∅, h0, fun h ↦ (hx h).elim⟩)
  have hl : D.rels.length = 10 := rfl
  have g5 := h 5 (by omega)
  refine ⟨{ toChainData := D, Φ := Φ, Φ_mem := hΦ, Φ_func := hf
            count := fun x hx ↦ h 0 (by omega) x hx ∅ h0
            inv := fun e he n hn y hy ↦ h 1 (by omega) e he n hn
              ⟨y, D.H_sub (D.fst_mem_H (D.H_trans he hy)), hy⟩
            height := fun x hx ↦ ?_
            insert_eq := h 3 (by omega)
            level := h 4 (by omega)
            down_eq := fun C hC ↦ ?_
            witness := fun C hC a ha t ht ↦ h 6 (by omega) C hC _ (D.H_pair ha ht) a
              (D.H_sub ha) t (D.H_sub ht) rfl
            up := fun C hC a ha t ht ↦ h 7 (by omega) C hC _ (D.H_pair ha ht) a
              (D.H_sub ha) t (D.H_sub ht) rfl
            anti := h 8 (by omega)
            nb_eq := fun x hx ↦ (apply_eq_of_mem (isFunction_of_isFunc D.nb_func)
              (h 9 (by omega) x (D.H_trans D.Pt_H hx) ∅ h0 hx)).symm }, rfl⟩
  · obtain ⟨h₁, h₂, h₃⟩ := h 2 (by omega) x hx ∅ h0
    ext ξ
    exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h₁ h, h₂ h⟩,
      fun h ↦ h₃ ξ (ZFSet.mem_inter.mp h).2 (ZFSet.mem_inter.mp h).1⟩
  · obtain ⟨h₁, h₂⟩ := g5 C hC ∅ h0
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (h₁ hz)
      exact D.mem_down.mpr ⟨ha, ht, (h₂ a ha t ht).mp hz⟩
    · intro hz
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact (h₂ a ha t ht).mpr (D.mem_down.mp hz).2.2

end ChainData

end TopologyByExample.FiniteChains
