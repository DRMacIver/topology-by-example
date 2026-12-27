/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.ThomData

/-!
# Comparing Thom classes by restriction

Any map between compactified scalar representations preserving infinity
induces an additive operation on base classes. Maps preserving zero as
well give a relation between the corresponding Euler factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace ThomData

variable {D : Type} [Group D] {V W : Type}
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]
  {χ ψ : G →* Circle} {j n : ℕ} (I : ThomData n W) (J : ThomData j V)

/-- Restriction from one compactified representation to another. -/
def Restriction (f : Base.Map (X.prod (cap ψ V)) (X.prod (cap χ W))) (a b : K₀ X) : Prop :=
  ∃ c, I.rel χ a c ∧ J.rel ψ b (pull f c)

namespace Restriction

variable {I J} {f : Base.Map (X.prod (cap ψ V)) (X.prod (cap χ W))} {a a' b b' : K₀ X}

theorem exists_class [Finite G] (I : ThomData n W) (J : ThomData j V)
    (hi : f.comp (infinity X ψ V) = infinity X χ W) (a : K₀ X) :
    ∃ b, I.Restriction J f a b := by
  obtain ⟨c,hc⟩ := I.exists_class χ a
  have hz : pull (infinity X ψ V) (pull f c) = 0 := by
    rw [← pull_comp, hi, I.at_infinity hc]
  obtain ⟨b,hb⟩ := J.range hz
  exact ⟨b,c,hc,hb⟩

theorem unique (h : I.Restriction J f a b) (h' : I.Restriction J f a b') : b = b' := by
  obtain ⟨c,hc,e⟩ := h
  obtain ⟨d,hd,k⟩ := h'
  obtain rfl := I.unique hc hd
  exact J.injective e k

theorem zero (I : ThomData n W) (J : ThomData j V)
    (f : Base.Map (X.prod (cap ψ V)) (X.prod (cap χ W))) :
    I.Restriction J f 0 0 := ⟨0,I.zero X χ,by rw [map_zero]; exact J.zero X ψ⟩

theorem sub (h : I.Restriction J f a b) (h' : I.Restriction J f a' b') :
    I.Restriction J f (a - a') (b - b') := by
  obtain ⟨c,hc,e⟩ := h
  obtain ⟨d,hd,k⟩ := h'
  exact ⟨c-d,I.sub hc hd,by rw [map_sub]; exact J.sub e k⟩

theorem nsmul (h : I.Restriction J f a b) (m : ℕ) : I.Restriction J f (m • a) (m • b) := by
  induction m with
  | zero => rw [zero_smul,zero_smul]; exact zero _ _ _
  | succ m ih =>
    have e := ih.sub ((zero I J f).sub h)
    simpa only [zero_sub, sub_neg_eq_add, succ_nsmul] using e

theorem origin (h : I.Restriction J f a b) (ho : f.comp (origin X ψ V) = origin X χ W) :
    ((1 - twistEnd ψ X) ^ j) b = ((1 - twistEnd χ X) ^ n) a := by
  obtain ⟨c,hc,e⟩ := h
  rw [← J.at_origin e, ← I.at_origin hc, ← pull_comp, ho]

theorem pull_base (h : I.Restriction J f a b) (p : Base.Map Y X)
    {g : Base.Map (Y.prod (cap ψ V)) (Y.prod (cap χ W))}
    (he : f.comp (p.across (cap ψ V)) = (p.across (cap χ W)).comp g) :
    I.Restriction J g (pull p a) (pull p b) := by
  obtain ⟨c,hc,e⟩ := h
  refine ⟨_,I.pull_base hc p,?_⟩
  have q := J.pull_base e p
  rw [← pull_comp, he, pull_comp] at q
  exact q

theorem change_group (h : I.Restriction J f a b) (s : D →* G) :
    I.Restriction J (χ := χ.comp s) (ψ := ψ.comp s) (f.change s) (change s a) (change s b) := by
  obtain ⟨c,hc,e⟩ := h
  refine ⟨_,I.change_group hc s,?_⟩
  have q := J.change_group e s
  rw [change_pull] at q
  exact q

end Restriction

end ThomData

end TopologyByExample.MaltsevCompact.K
