/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Primitive recursive functions in an elementary submodel

An elementary submodel containing the table of all primitive recursive
functions contains the graph of each of them, as a relation on pairs of
numbers. Membership of nested pairs in a parameter is a bounded formula, which
is the form in which such graphs are used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel CreatureQSet PartitionTight

/-- Expressions formed from variables by pairing. -/
inductive Shape
  /-- A variable. -/
  | var (i : ℕ)
  /-- A pair of expressions. -/
  | node (s t : Shape)

/-- The value of an expression. -/
def Shape.eval (ρ : ℕ → ZFSet.{u}) : Shape → ZFSet.{u}
  | .var i => ρ i
  | .node s t => ZFSet.pair (s.eval ρ) (t.eval ρ)

/-- Being the value of an expression in the other variables is a bounded formula. -/
theorem Shape.eq (s : Shape) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = s.eval fun i ↦ ρ (i + 1) := by
  induction s with
  | var i => exact .eq 0 (i + 1)
  | node s t hs ht =>
    have h := PureDelta0.bex 0 (.bex 0 (.bex 1 ((PureDelta0.isPair 1 0 3).and
      ((hs.reindex fun | 0 => 1 | i + 1 => i + 4).and
        (ht.reindex fun | 0 => 0 | i + 1 => i + 4)))))
    refine h.of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨_, -, _, -, _, -, hp, h₁, h₂⟩
      exact hp.trans (congrArg₂ ZFSet.pair h₁ h₂)
    refine ⟨{s.eval fun i ↦ ρ (i + 1), t.eval fun i ↦ ρ (i + 1)}, ?_, _,
      ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_pair.mpr (.inr rfl), h, rfl, rfl⟩
    rw [h]
    exact ZFSet.mem_pair.mpr (.inr rfl)

/-- Membership of the value of an expression in a parameter is a bounded formula. -/
theorem Shape.mem (s : Shape) (r : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ s.eval ρ ∈ ρ r :=
  (PureDelta0.bex r s.eq).of_iff fun _ ↦ ⟨fun ⟨_, h, he⟩ ↦ he ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- A pair with a pair in the first coordinate. -/
theorem pure_left (a b c r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ r :=
  (Shape.node (.node (.var a) (.var b)) (.var c)).mem r

/-- A pair with a pair in the second coordinate. -/
theorem pure_right (a b c r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ r :=
  (Shape.node (.var a) (.node (.var b) (.var c))).mem r

/-- A pair with a triple in the second coordinate. -/
theorem pure_entry (p t i y r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ p) (ZFSet.pair (ZFSet.pair (ρ t) (ρ i)) (ρ y)) ∈ ρ r :=
  (Shape.node (.var p) (.node (.node (.var t) (.var i)) (.var y))).mem r

/-- Membership of a pair nested twice on the left. -/
theorem pure_twice (c x i y r : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (ρ c) (ρ x)) (ρ i)) (ρ y) ∈ ρ r :=
  (Shape.node (.node (.node (.var c) (.var x)) (.var i)) (.var y)).mem r

/-- The graph of a primitive recursive function on pairs belongs to every
elementary submodel containing the table of all of them. -/
theorem ElemModel.exists_graph {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (h : ElemModel V θ K) (hT : primSet ∈ K) {f : ℕ → ℕ → ℕ} (hf : Primrec₂ f) :
    ∃ G ∈ K, ∀ a b c : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ G ↔ c = f a b := by
  obtain ⟨l, hl⟩ := exists_program.{u} Nat.Primrec.left
  obtain ⟨r, hr⟩ := exists_program.{u} Nat.Primrec.right
  obtain ⟨p, hp⟩ := exists_program.{u} (Primrec₂.unpaired'.mpr hf)
  have hω := h.omega_in
  have key {T u v w : ZFSet.{u}} (hT : T ∈ K) (hu : u ∈ K) (hv : v ∈ K) (hw : w ∈ K) :
      ∃ G ∈ K, ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair a b) c ∈ G ↔ ∃ n ∈ ZFSet.omega.{u},
          ZFSet.pair u (ZFSet.pair n a) ∈ T ∧ ZFSet.pair v (ZFSet.pair n b) ∈ T ∧
            ZFSet.pair w (ZFSet.pair n c) ∈ T := by
    elem_witness [pure_left, pure_right]
    let R x := ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
      x = ZFSet.pair (ZFSet.pair a b) c ∧ ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair u (ZFSet.pair n a) ∈ T ∧ ZFSet.pair v (ZFSet.pair n b) ∈ T ∧
          ZFSet.pair w (ZFSet.pair n c) ∈ T
    have hTV := h.inside hT
    have huV := h.inside hu
    have hvV := h.inside hv
    have hwV := h.inside hw
    have hE := h.toHThetaSize.prod (h.toHThetaSize.prod (h.member hω) (h.member hω)) (h.member hω)
    refine ⟨ZFSet.sep R _, h.subset (sep_mem_of_definable (by unfold R; zfdef) (h.mem_V hE)) hE
      ZFSet.sep_subset, fun a ha b hb c hc ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hc⟩)]
    constructor
    · rintro ⟨_, -, _, -, _, -, h₁, hh⟩
      obtain ⟨h₂, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact hh
    exact fun hh ↦ ⟨a, ha, b, hb, c, hc, rfl, hh⟩
  obtain ⟨G, hG, he⟩ := key hT (h.omega_sub (zfNat_mem_omega l))
    (h.omega_sub (zfNat_mem_omega r)) (h.omega_sub (zfNat_mem_omega p))
  refine ⟨G, hG, fun a b c ↦ (he _ (zfNat_mem_omega a) _ (zfNat_mem_omega b) _
    (zfNat_mem_omega c)).trans ?_⟩
  simp only [exists_nat, hl, hr, hp]
  exact ⟨fun ⟨n, h₁, h₂, h₃⟩ ↦ by simpa [Nat.unpaired, ← h₁, ← h₂] using h₃,
    fun h ↦ ⟨Nat.pair a b, by simp [h]⟩⟩

end TopologyByExample.Forcing.Elementary
