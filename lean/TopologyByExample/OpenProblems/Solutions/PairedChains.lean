/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Order.Sigma
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Order.Interval.Finset.Fin

/-!
# Paired chains: a $T_0$ space whose homeomorphism group is an uncountable Boolean group

For each `n : ℕ` take two copies of the chain with `n + 1` points, and give the disjoint union of
all these chains the upper-set (Alexandrov) topology. The space is $T_0$. A homeomorphism preserves
the specialization order, so it preserves the number of points below and the number of points above
each point; these two numbers determine the length of the chain and the position in it. Each point
therefore goes to itself or to the corresponding point of the other chain of the same length, so
every homeomorphism is an involution and any two homeomorphisms commute. Swapping the two chains of
length `n + 1` for all `n` in a set `S ⊆ ℕ` is a homeomorphism, and different sets give different
homeomorphisms, so there are uncountably many. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.PairedChains


/-- The underlying set with its partial order: for each pair `(n, b)` a chain `Fin (n + 1)`, the
chains being pairwise incomparable. -/
abbrev Base : Type := Σ i : ℕ × Bool, Fin (i.1 + 1)

/-- The space of paired chains: `Base` with the upper-set (Alexandrov) topology. -/
def Space : Type := Σ i : ℕ × Bool, Fin (i.1 + 1)

instance : PartialOrder Space := inferInstanceAs (PartialOrder Base)
instance : TopologicalSpace Space := Topology.upperSet Space
instance : Topology.IsUpperSet Space := ⟨rfl⟩

/-- The point at position `k` of the chain indexed by `i`. -/
def mk (i : ℕ × Bool) (k : Fin (i.1 + 1)) : Space := ⟨i, k⟩

/-- `mk i` is injective. -/
lemma mk_injective (i : ℕ × Bool) : Function.Injective (mk i) :=
  fun _ _ h => sigma_mk_injective (β := fun i : ℕ × Bool => Fin (i.1 + 1)) h

/-- The index `(n, b)` of the chain containing a point. -/
def idx (x : Space) : ℕ × Bool := Sigma.fst (β := fun i : ℕ × Bool => Fin (i.1 + 1)) x
/-- The position of a point in its chain. -/
def pos (x : Space) : ℕ := (Sigma.snd (β := fun i : ℕ × Bool => Fin (i.1 + 1)) x).val

/-- Homeomorphisms preserve and reflect the order (the specialization order). -/
lemma le_iff_of_homeo (h : Space ≃ₜ Space) (x y : Space) : h x ≤ h y ↔ x ≤ y := by
  rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le,
    h.isInducing.specializes_iff]

/-- The space is $T_0$. -/
instance : T0Space Space := by
  refine ⟨fun a b hab => ?_⟩
  exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- The points below `mk i k` are those of the chain `i` at positions at most `k`. -/
lemma Iic_eq (i : ℕ × Bool) (k : Fin (i.1 + 1)) :
    {y : Space | y ≤ mk i k} = mk i '' Set.Iic k := by
  ext y
  constructor
  · rintro (⟨_, a, _, h⟩ : Sigma.LE _ _)
    exact ⟨a, h, rfl⟩
  · rintro ⟨a, h, rfl⟩
    exact Sigma.LE.fiber _ _ _ h

/-- The points above `mk i k` are those of the chain `i` at positions at least `k`. -/
lemma Ici_eq (i : ℕ × Bool) (k : Fin (i.1 + 1)) :
    {y : Space | mk i k ≤ y} = mk i '' Set.Ici k := by
  ext y
  constructor
  · rintro (⟨_, _, a, h⟩ : Sigma.LE _ _)
    exact ⟨a, h, rfl⟩
  · rintro ⟨a, h, rfl⟩
    exact Sigma.LE.fiber _ _ _ h

/-- Number of points below a point. -/
lemma ncard_Iic (x : Space) : {y : Space | y ≤ x}.ncard = pos x + 1 := by
  obtain ⟨i, k⟩ := x
  change {y : Space | y ≤ mk i k}.ncard = k.val + 1
  rw [Iic_eq, Set.ncard_image_of_injective _ (mk_injective i), ← Finset.coe_Iic,
    Set.ncard_coe_finset, Fin.card_Iic]

/-- Number of points above a point. -/
lemma ncard_Ici (x : Space) : {y : Space | x ≤ y}.ncard = (idx x).1 + 1 - pos x := by
  obtain ⟨i, k⟩ := x
  change {y : Space | mk i k ≤ y}.ncard = i.1 + 1 - k.val
  rw [Ici_eq, Set.ncard_image_of_injective _ (mk_injective i), ← Finset.coe_Ici,
    Set.ncard_coe_finset, Fin.card_Ici]

/-- Homeomorphisms preserve the number of points below a point. -/
lemma ncard_Iic_homeo (h : Space ≃ₜ Space) (x : Space) :
    {y : Space | y ≤ h x}.ncard = {y : Space | y ≤ x}.ncard := by
  have : {y : Space | y ≤ h x} = h '' {y | y ≤ x} := by
    ext y
    refine ⟨fun hy => ⟨h.symm y, ?_, h.apply_symm_apply y⟩, ?_⟩
    · rw [Set.mem_ofPred_eq, ← le_iff_of_homeo h, h.apply_symm_apply]; exact hy
    rintro ⟨z, hz, rfl⟩
    exact (le_iff_of_homeo h z x).mpr hz
  rw [this, Set.ncard_image_of_injective _ h.injective]

/-- Homeomorphisms preserve the number of points above a point. -/
lemma ncard_Ici_homeo (h : Space ≃ₜ Space) (x : Space) :
    {y : Space | h x ≤ y}.ncard = {y : Space | x ≤ y}.ncard := by
  have : {y : Space | h x ≤ y} = h '' {y | x ≤ y} := by
    ext y
    refine ⟨fun hy => ⟨h.symm y, ?_, h.apply_symm_apply y⟩, ?_⟩
    · rw [Set.mem_ofPred_eq, ← le_iff_of_homeo h, h.apply_symm_apply]; exact hy
    rintro ⟨z, hz, rfl⟩
    exact (le_iff_of_homeo h x z).mpr hz
  rw [this, Set.ncard_image_of_injective _ h.injective]

/-- Homeomorphisms preserve the length index and the position. -/
lemma homeo_key (h : Space ≃ₜ Space) (x : Space) :
    (idx (h x)).1 = (idx x).1 ∧ pos (h x) = pos x := by
  have h1 := ncard_Iic_homeo h x
  have h2 := ncard_Ici_homeo h x
  rw [ncard_Iic, ncard_Iic] at h1
  rw [ncard_Ici, ncard_Ici] at h2
  have a : pos (h x) < (idx (h x)).1 + 1 := (h x).2.isLt
  have b : pos x < (idx x).1 + 1 := x.2.isLt
  omega


/-- Flip the colour of the chains whose length index lies in `S`. -/
noncomputable def flipOn (S : Set ℕ) : Space → Space
  | ⟨⟨n, b⟩, k⟩ => mk ⟨n, xor b (@decide (n ∈ S) (Classical.dec _))⟩ k

/-- Flip the colour of every chain. -/
def flip : Space → Space
  | ⟨⟨n, b⟩, k⟩ => mk ⟨n, !b⟩ k

/-- `flip` is an involution. -/
lemma flip_flip (x : Space) : flip (flip x) = x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  cases b <;> rfl

/-- `flip` has no fixed point. -/
lemma flip_ne (x : Space) : flip x ≠ x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  intro h
  have := congrArg idx h
  simp [flip, mk, idx] at this

/-- `flipOn S` is an involution. -/
lemma flipOn_flipOn (S : Set ℕ) (x : Space) : flipOn S (flipOn S x) = x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  simp only [flipOn, mk]
  cases b <;> cases (@decide (n ∈ S) (Classical.dec _)) <;> rfl

/-- `flipOn S` is monotone. -/
lemma flipOn_monotone (S : Set ℕ) : Monotone (flipOn S) := by
  rintro _ _ ⟨⟨n, b⟩, k, l, h⟩
  exact Sigma.LE.fiber _ _ _ h

/-- The homeomorphism flipping the chains indexed by `S`. -/
noncomputable def flipHomeo (S : Set ℕ) : Space ≃ₜ Space where
  toFun := flipOn S
  invFun := flipOn S
  left_inv := flipOn_flipOn S
  right_inv := flipOn_flipOn S
  continuous_toFun := (Topology.IsUpperSet.monotone_iff_continuous).mp (flipOn_monotone S)
  continuous_invFun := (Topology.IsUpperSet.monotone_iff_continuous).mp (flipOn_monotone S)

/-- Distinct sets of indices give distinct homeomorphisms. -/
lemma flipHomeo_injective : Function.Injective flipHomeo := by
  intro S T h
  ext n
  have h1 : flipOn S (mk ⟨n, false⟩ 0) = flipOn T (mk ⟨n, false⟩ 0) :=
    DFunLike.congr_fun h (mk ⟨n, false⟩ 0)
  have h2 := congrArg (fun x : Space => (idx x).2) h1
  simp only [flipOn, mk, idx, Bool.false_xor] at h2
  exact decide_eq_decide.mp h2

/-- A point with the same length index and position as `x` is `x` or `flip x`. -/
lemma eq_or_eq_flip {x y : Space} (h1 : (idx y).1 = (idx x).1) (h2 : pos y = pos x) :
    y = x ∨ y = flip x := by
  obtain ⟨⟨n, b⟩, k⟩ := x
  obtain ⟨⟨m, c⟩, l⟩ := y
  simp only [idx, pos] at h1 h2
  subst h1
  have hl : l = k := Fin.ext h2
  subst hl
  cases b <;> cases c <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- Every homeomorphism maps each point to itself or to its flip. -/
lemma homeo_eq_or (h : Space ≃ₜ Space) (x : Space) : h x = x ∨ h x = flip x :=
  eq_or_eq_flip (homeo_key h x).1 (homeo_key h x).2

/-- Every homeomorphism commutes with `flip`. -/
lemma homeo_flip (h : Space ≃ₜ Space) (x : Space) : h (flip x) = flip (h x) := by
  rcases homeo_eq_or h x with hx | hx <;> rcases homeo_eq_or h (flip x) with hy | hy
  · rw [hy, hx]
  · exact absurd (h.injective (hy.trans (flip_flip x) |>.trans hx.symm)) (flip_ne x)
  · exact absurd (h.injective (hy.trans hx.symm)) (flip_ne x)
  · rw [hy, hx, flip_flip]

/-- Every homeomorphism of the space is an involution. -/
theorem torsion : TopologyByExample.TorsionHomeomorphismGroup Space := by
  refine ⟨fun h => ⟨2, two_pos, funext fun x => ?_⟩⟩
  change h (h x) = x
  rcases homeo_eq_or h x with hx | hx
  · rw [hx, hx]
  · rw [hx, homeo_flip, hx, flip_flip]

/-- Any two homeomorphisms of the space commute. -/
theorem abelian : TopologyByExample.AbelianHomeomorphismGroup Space := by
  refine ⟨fun f g => Homeomorph.ext fun x => ?_⟩
  change g (f x) = f (g x)
  rcases homeo_eq_or f x with hf | hf <;> rcases homeo_eq_or g x with hg | hg
  · rw [hf, hg, hf]
  · rw [hf, hg, homeo_flip, hf]
  · rw [hf, hg, homeo_flip, hg, hf]
  · rw [hf, hg, homeo_flip, homeo_flip, hf, hg]

/-- The space has uncountably many homeomorphisms. -/
theorem not_countable : ¬ TopologyByExample.CountableHomeomorphismGroup Space := by
  rintro ⟨hc⟩
  have : Countable (Set ℕ) := flipHomeo_injective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective f hf

/-- The space has infinitely many homeomorphisms. -/
theorem not_finite : ¬ TopologyByExample.FiniteHomeomorphismGroup Space := by
  rintro ⟨hf⟩
  exact not_countable ⟨inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PairedChains
