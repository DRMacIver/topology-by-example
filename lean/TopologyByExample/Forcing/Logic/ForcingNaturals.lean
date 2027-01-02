/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrimitives
public import TopologyByExample.Forcing.Logic.ForcedPowerset

/-!
# Induction on names for natural numbers

The least-inductive-set presentation of ω works without
Foundation. At a condition, a name for the empty set and each
successor are unique up to forced equality by Extensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open NameModel MembershipModel

namespace MembershipModel

/-- The formula for a set containing zero and closed under successor. -/
abbrev Inductive.formula := ZFFormula.isInductiveSet

theorem Inductive.eval_formula (M : MembershipModel.{u}) (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i) ρ ↔ M.Inductive (ρ i) :=
  M.eval_isInductiveSet _ _

forcing_atom Inductive

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P} {p q : P.Condition}
  {x y z a b w : S.Name}

theorem Included.forcing_iff : Included.forcing S p a b ↔ S.Included p a b :=
  force_subset _ _

theorem IsZero.forcing.not_mem (h : IsZero.forcing S p a) (hx : S.mem p x a) : False :=
  (force_ball 0).mp h p (P.refl p) x hx p (P.refl p) (S.eq_refl _ _)

theorem IsZero.forcing.unique (h : IsZero.forcing S p a) (k : IsZero.forcing S p b)
    (he : S.Forces p zfcExtensionality) : S.eq p a b :=
  he.ext fun _ hq _ => ⟨fun hx => ((h.mono hq).not_mem hx).elim,
    fun hx => ((k.mono hq).not_mem hx).elim⟩

theorem Next.forcing.mem_iff (h : Next.forcing S p x y) :
    S.mem p z y ↔ P.DenseBelow p (fun q => S.eq q z x ∨ S.mem q z x) := by
  constructor
  · exact fun hz => force_or.mp ((force_ball 1).mp h.2.2 p (P.refl _) z hz)
  intro hd
  apply (S.regular_mem z y).of_dense
  apply hd.map
  rintro q hq (he | hm)
  · have hx : S.mem p x y := h.1
    exact (hx.mono hq).left he.symm
  exact (force_subset 0 1).mp h.2.1 q hq z hm

theorem Next.forcing.unique (h : Next.forcing S p x y) (k : Next.forcing S p x z)
    (he : S.Forces p zfcExtensionality) : S.eq p y z :=
  he.ext fun _ hq _ => (h.mono hq).mem_iff.trans (k.mono hq).mem_iff.symm

theorem Inductive.forcing_iff : Inductive.forcing S p a ↔
    P.DenseBelow p (fun q => ∃ x, S.mem q x a ∧ IsZero.forcing S q x) ∧
    ∀ q, P.le q p → ∀ x, S.mem q x a →
      P.DenseBelow q (fun r => ∃ y, S.mem r y a ∧ Next.forcing S r x y) := by
  simp only [forcing, formula, isInductiveSet, force_and, force_ball, force_bex,
    IsZero.force_formula, Next.force_formula, cons_zero, cons_succ]

theorem Inductive.forcing.mem_zero (h : Inductive.forcing S p a)
    (he : S.Forces p zfcExtensionality) (hx : IsZero.forcing S p x) : S.mem p x a :=
  (S.regular_mem _ _).of_dense ((Inductive.forcing_iff.mp h).1.map fun _ hq ⟨_, hy, hz⟩ =>
    hy.left (hz.unique (hx.mono hq) (he.mono hq)))

theorem Inductive.forcing.mem_next (h : Inductive.forcing S p a)
    (he : S.Forces p zfcExtensionality) (hx : S.mem p x a) (hy : Next.forcing S p x y) :
    S.mem p y a :=
  (S.regular_mem _ _).of_dense (((Inductive.forcing_iff.mp h).2 p (P.refl _) x hx).map
    fun _ hq ⟨_, hz, hn⟩ => hz.left (hn.unique (hy.mono hq) (he.mono hq)))

theorem Naturals.forcing_iff : Naturals.forcing S p w ↔
    Inductive.forcing S p w ∧
    ∀ q, P.le q p → ∀ a, Inductive.forcing S q a → S.Included q w a := by
  refine and_congr Iff.rfl ?_
  rw [force_all]
  exact ⟨fun h q hq a ha => (force_subset _ _).mp (force_imp.mp (h a) q hq ha),
    fun h a => force_imp.mpr fun q hq ha => (force_subset _ _).mpr (h q hq a ha)⟩

end MembershipModel

end TopologyByExample.Forcing
