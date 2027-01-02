/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyMemory
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Moving colours and lifting automorphisms

Moving a generic filter by an automorphism of the memory moves the colours along: a set has
colour k in the first extension if and only if it has the image colour in the second. So every
property defined from the colours and from the values of tables is forced by a condition exactly
when the image property is forced by the image condition.

One motion of the codes acts on every stage of an iteration. It is an outer automorphism of a
stage as soon as it preserves the conditions and the order. The order of a two-step iteration is
preserved if the second order is given by an invariant property of the first extension.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P Q : ForcingPoset V}
  {X R W E A E' A' a k p q x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-! ### Statements about generic filters -/

/-- An outer automorphism carries a statement forced by a condition to the image condition. -/
theorem Outer.forall_generic_iff (e : Outer P) (hc : HasCCC V P)
    {Φ Ψ : Set ZFSet.{u} → Prop} (h : ∀ G, IsGeneric P G → (Ψ (e.fn '' G) ↔ Φ G)) :
    (∀ G, IsGeneric P G → e.fn p ∈ G → Ψ G) ↔ ∀ G, IsGeneric P G → p ∈ G → Φ G := by
  constructor
  · intro hf G hG hp
    exact (h G hG).1 (hf _ (e.isGeneric hc hG) ⟨p, hp, rfl⟩)
  · intro hf G hG hp
    have hG' : IsGeneric P (e.fn.symm '' G) := e.symm.isGeneric hc hG
    have h' := (h _ hG').2 (hf _ hG' ⟨_, hp, e.fn.symm_apply_apply p⟩)
    rwa [e.fn.image_symm_image] at h'

namespace Supported

variable (S : Supported D P) (e : Memory.Aut D)

theorem act_mem_on (hE : ∀ x ∈ D.I, e.i x ∈ E' ↔ x ∈ E) (hA : ∀ b ∈ D.L, e.b b ∈ A' ↔ b ∈ A)
    (hp : p ∈ P.P) : (S.act e).fn p ∈ S.on E' A' ↔ p ∈ S.on E A := by
  rw [S.mem_on, S.mem_on, (S.act e).mem]
  refine and_congr_right fun _ ↦ and_congr ⟨fun h x hx ↦ ?_, fun h x hx ↦ ?_⟩
    ⟨fun h x hx ↦ ?_, fun h x hx ↦ ?_⟩
  · exact (hE x (S.idx_sub p hp hx)).1 (h ((S.idx_act e p hp _).2 ⟨x, hx, rfl⟩))
  · obtain ⟨y, hy, rfl⟩ := (S.idx_act e p hp x).1 hx
    exact (hE y (S.idx_sub p hp hy)).2 (h hy)
  · exact (hA x (S.lab_sub p hp hx)).1 (h ((S.lab_act e p hp _).2 ⟨x, hx, rfl⟩))
  · obtain ⟨y, hy, rfl⟩ := (S.lab_act e p hp x).1 hx
    exact (hA y (S.lab_sub p hp hy)).2 (h hy)

theorem memIndices_image (hk : k ∈ D.I) (hx : x ∈ D.I) :
    e.i x ∈ D.memIndices (e.i k) ↔ x ∈ D.memIndices k := by
  rw [D.mem_memIndices, D.mem_memIndices, e.i_mem, e.rem hk hx]

theorem own_image (hk : k ∈ D.I) (hx : x ∈ D.I) : e.i x ∈ own D (e.i k) ↔ x ∈ own D k := by
  rw [own, own, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, memIndices_image e hk hx,
    e.i.injective.eq_iff]

theorem active_image (hk : k ∈ D.I) (ha : a ∈ D.L) :
    e.b a ∈ D.active (e.i k) ↔ a ∈ D.active k := by
  rw [D.mem_active, D.mem_active, e.b_mem, e.label hk ha]

theorem at_image (hG : G ⊆ P.P) (hk : k ∈ D.I) :
    S.at_ X ((S.act e).fn '' G) (e.i k) = S.at_ X G k :=
  (S.act e).rd_image hG fun _ hp ↦ S.act_mem_on e (fun _ hx ↦ own_image e hk hx)
    (fun _ ha ↦ active_image e hk ha) hp

theorem past_image (hG : G ⊆ P.P) (hk : k ∈ D.I) :
    S.past X ((S.act e).fn '' G) (e.i k) = S.past X G k :=
  (S.act e).rd_image hG fun _ hp ↦ S.act_mem_on e (fun _ hx ↦ memIndices_image e hk hx)
    (fun _ ha ↦ active_image e hk ha) hp

/-- Colours move along with the generic filter. -/
theorem color_image (hG : G ⊆ P.P) (hk : k ∈ D.I) :
    S.color X ((S.act e).fn '' G) (e.i k) = S.color X G k := by
  rw [color, color, S.at_image e hG hk, S.past_image e hG hk]

/-- The sets whose colours lie in a set of indices all using the label a. -/
def Coloured (X : ZFSet.{u}) (G : Set ZFSet.{u}) (a s : ZFSet.{u}) (y : ZFSet.{u}) : Prop :=
  ∃ k ∈ s, k ∈ D.I ∧ D.label k a ∧ y ∈ S.color X G k

/-- The coloured sets at a label move along, for corresponding sets of indices. -/
theorem coloured_image (hG : G ⊆ P.P) (ha : a ∈ D.L) {s s' : ZFSet.{u}}
    (hs : ∀ k ∈ D.I, e.i k ∈ s' ↔ k ∈ s) :
    S.Coloured X ((S.act e).fn '' G) (e.b a) s' y ↔ S.Coloured X G a s y := by
  constructor
  · rintro ⟨k', hk', hI, hl, hy⟩
    obtain ⟨k, rfl⟩ := e.i.surjective k'
    have hk := (e.i_mem k).1 hI
    exact ⟨k, (hs k hk).1 hk', hk, (e.label hk ha).1 hl, S.color_image e hG hk ▸ hy⟩
  · rintro ⟨k, hks, hk, hl, hy⟩
    exact ⟨e.i k, (hs k hk).2 hks, (e.i_mem k).2 hk, (e.label hk ha).2 hl,
      (S.color_image e hG hk).symm ▸ hy⟩

end Supported

/-! ### One motion for all stages -/

/-- A permutation of the codes in W whose countable pieces belong to the ground model. -/
structure Motion (V : Set ZFSet.{u}) (W : ZFSet.{u}) where
  /-- The underlying permutation. -/
  fn : Equiv.Perm ZFSet.{u}
  /-- Countable pieces belong to the ground model. -/
  graph : ∀ s ∈ V, s ⊆ W → IsCountableIn V s → ∃ g ∈ V, ∀ x ∈ s, apply g x = fn x
  /-- Countable pieces of the inverse belong to the ground model. -/
  symm_graph : ∀ s ∈ V, s ⊆ W → IsCountableIn V s → ∃ g ∈ V, ∀ x ∈ s, apply g x = fn.symm x

namespace Motion

variable (m : Motion V W)

/-- A motion preserving the conditions and the order of a poset. -/
structure Preserves (P : ForcingPoset V) : Prop where
  /-- Conditions go to conditions. -/
  mem : ∀ p, m.fn p ∈ P.P ↔ p ∈ P.P
  /-- The order is preserved in both directions. -/
  le_iff : ∀ {p q}, p ∈ P.P → q ∈ P.P → (P.Le (m.fn p) (m.fn q) ↔ P.Le p q)

/-- A countable piece as a function between the conditions. -/
theorem exists_graph {f : ZFSet.{u} → ZFSet.{u}} {s : ZFSet.{u}} (hs : s ∈ V)
    (hf : ∀ x ∈ s, f x ∈ P.P) (h : ∃ g ∈ V, ∀ x ∈ s, apply g x = f x) :
    ∃ g ∈ V, ZFSet.IsFunc s P.P g ∧ ∀ x ∈ s, apply g x = f x := by
  obtain ⟨g, hg, he⟩ := h
  have hP := P.P_mem
  let g' := ZFSet.pairSep (fun x y ↦ y = apply g x) s P.P
  have hg' : g' ∈ V := pairSep_mem (by zfdef) hs hP
  have hfn : ZFSet.IsFunc s P.P g' := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨apply g x, pair_mem_pairSep.2
      ⟨hx, (he x hx).symm ▸ hf x hx, rfl⟩, fun y hy ↦ (pair_mem_pairSep.1 hy).2.2⟩⟩
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hx, hy⟩
  refine ⟨g', hg', hfn, fun x hx ↦ ?_⟩
  rw [← he x hx]
  exact apply_eq_of_mem (isFunction_of_isFunc hfn) (pair_mem_pairSep.2
    ⟨hx, (he x hx).symm ▸ hf x hx, rfl⟩)

variable {m}

/-- The outer automorphism of a poset of codes given by a motion preserving it. -/
def Preserves.outer (h : m.Preserves P) (hW : P.P ⊆ W) : Outer P where
  fn := m.fn
  mem := h.mem
  le_iff := h.le_iff
  graph hs hsP hc := exists_graph hs (fun x hx ↦ (h.mem x).2 (hsP hx))
    (m.graph _ hs (hsP.trans hW) hc)
  symm_graph hs hsP hc := exists_graph hs
    (fun x hx ↦ (h.mem _).1 (by simpa using hsP hx)) (m.symm_graph _ hs (hsP.trans hW) hc)

/-- A motion acting elementwise on a table moves the table as the outer automorphism does. -/
theorem Preserves.table_eq (h : m.Preserves P) (hW : P.P ⊆ W) (hR : R ⊆ ZFSet.prod P.P X)
    (hset : ∀ t, t ∈ m.fn R ↔ ∃ z ∈ R, t = m.fn z)
    (hpair : ∀ p ∈ P.P, ∀ n ∈ X, m.fn (ZFSet.pair p n) = ZFSet.pair (m.fn p) n) :
    m.fn R = (h.outer hW).table R := by
  have hsub : (h.outer hW).table R ⊆ ZFSet.prod P.P (ran R) := ZFSet.sep_subset
  ext t
  rw [hset]
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hR hz)
    rw [hpair p hp n hn]
    refine ((h.outer hW).pair_mem_table hR).2 ?_
    rwa [show (h.outer hW).fn.symm (m.fn p) = p from m.fn.symm_apply_apply p]
  · intro ht
    obtain ⟨p, -, n, -, rfl⟩ := ZFSet.mem_prod.1 (hsub ht)
    have hz := ((h.outer hW).pair_mem_table hR).1 ht
    have hpn := ZFSet.pair_mem_prod.1 (hR hz)
    refine ⟨_, hz, ?_⟩
    rw [hpair _ hpn.1 n hpn.2, show m.fn ((h.outer hW).fn.symm p) = p from
      m.fn.apply_symm_apply p]

/-- The value of a moved table in the moved extension. -/
theorem Preserves.read_image (h : m.Preserves P) (hW : P.P ⊆ W) (hG : G ⊆ P.P)
    (hR : R ⊆ ZFSet.prod P.P X) (hset : ∀ t, t ∈ m.fn R ↔ ∃ z ∈ R, t = m.fn z)
    (hpair : ∀ p ∈ P.P, ∀ n ∈ X, m.fn (ZFSet.pair p n) = ZFSet.pair (m.fn p) n) :
    P.readRelation (m.fn '' G) X (m.fn R) = P.readRelation G X R := by
  rw [h.table_eq hW hR hset hpair]
  exact (h.outer hW).read_image hG hR

/-- A motion lifts to the next stage of an iteration if the second components are ordered by a
property of the extension which is invariant under the motion. -/
theorem Preserves.step (h : m.Preserves P) (hW : P.P ⊆ W) (hc : HasCCC V P)
    {N : ZFSet.{u}} {Φ : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Q.P = ZFSet.prod P.P N)
    (hle : ∀ p ∈ P.P, ∀ q ∈ P.P, ∀ x ∈ N, ∀ y ∈ N, Q.Le (ZFSet.pair p x) (ZFSet.pair q y) ↔
      P.Le p q ∧ ∀ G, IsGeneric P G → p ∈ G → Φ G x y)
    (hpair : ∀ p x, m.fn (ZFSet.pair p x) = ZFSet.pair (m.fn p) (m.fn x))
    (hN : ∀ x, m.fn x ∈ N ↔ x ∈ N)
    (hΦ : ∀ G, IsGeneric P G → ∀ x ∈ N, ∀ y ∈ N,
      (Φ (m.fn '' G) (m.fn x) (m.fn y) ↔ Φ G x y)) : m.Preserves Q := by
  constructor
  · intro z
    rw [hQ]
    constructor
    · intro hz
      obtain ⟨p, hp, x, hx, he⟩ := ZFSet.mem_prod.1 hz
      have hz' : z = ZFSet.pair (m.fn.symm p) (m.fn.symm x) := m.fn.injective (by
        rw [hpair, Equiv.apply_symm_apply, Equiv.apply_symm_apply, he])
      rw [hz']
      exact ZFSet.pair_mem_prod.2 ⟨(h.mem _).1 (by simpa using hp), (hN _).1 (by simpa using hx)⟩
    · intro hz
      obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.1 hz
      rw [hpair]
      exact ZFSet.pair_mem_prod.2 ⟨(h.mem p).2 hp, (hN x).2 hx⟩
  · intro z w hz hw
    rw [hQ] at hz hw
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.1 hz
    obtain ⟨q, hq, y, hy, rfl⟩ := ZFSet.mem_prod.1 hw
    rw [hpair, hpair, hle _ ((h.mem p).2 hp) _ ((h.mem q).2 hq) _ ((hN x).2 hx) _ ((hN y).2 hy),
      hle p hp q hq x hx y hy, h.le_iff hp hq]
    exact and_congr_right fun _ ↦ (h.outer hW).forall_generic_iff hc
      (Φ := fun G ↦ Φ G x y) (Ψ := fun G ↦ Φ G (m.fn x) (m.fn y)) fun G hG ↦ hΦ G hG x hx y hy

/-- A motion preserving the stages of an increasing union preserves the union. -/
theorem Preserves.union {ι : Type*} {F : ι → ForcingPoset V} (h : ∀ i, m.Preserves (F i))
    (hP : ∀ p, p ∈ Q.P ↔ ∃ i, p ∈ (F i).P)
    (hle : ∀ p q, Q.Le p q ↔ ∃ i, (F i).Le p q) : m.Preserves Q := by
  constructor
  · intro p
    rw [hP, hP]
    exact exists_congr fun i ↦ (h i).mem p
  · intro p q _ _
    rw [hle, hle]
    refine exists_congr fun i ↦ ⟨fun hl ↦ ?_, fun hl ↦ ?_⟩
    · exact ((h i).le_iff (((h i).mem p).1 hl.mem_left) (((h i).mem q).1 hl.mem_right)).1 hl
    · exact ((h i).le_iff hl.mem_left hl.mem_right).2 hl

end Motion

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
