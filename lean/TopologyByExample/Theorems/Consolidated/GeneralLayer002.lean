/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Order.Sigma
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.MisraPart01
import TopologyByExample.Theorems.Consolidated.Sweep30
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer002`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CandidateSpaceBounds.lean
section _Consolidated_001

/-!
# Covering and compactness obstructions for candidate spaces

Perfect normality and failure of first countability rule out weak local compactness and
countable compactness for Bing’s Example H. The general obstructions for complete arc and
Bernstein spaces apply to its two edge constructions. Uncountably many disjoint open sets
rule out perfect normality for the compact lexicographic Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds

/-- Bing's Example H fails weak local compactness. -/
theorem bing_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- Bing's Example H fails countable compactness. -/
theorem bing_not_countablyCompact : ¬ CountablyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- The complete arc space over Bing's Example H fails weak local compactness. -/
theorem arc_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHArcSpace :=
  Sweep30BCompactness.completeArcSpace_not_weaklyLocallyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails weak local compactness. -/
theorem bernstein_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHBernsteinSpace :=
  Sweep30BCompactness.completeBernsteinSpace_not_weaklyLocallyCompactSpace

/-- The complete arc space over Bing's Example H fails countable compactness. -/
theorem arc_not_countablyCompact : ¬ CountablyCompactSpace BingHArcSpace :=
  Sweep30BCompactness.completeArcSpace_not_countablyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails countable compactness. -/
theorem bernstein_not_countablyCompact : ¬ CountablyCompactSpace BingHBernsteinSpace :=
  Sweep30BCompactness.completeBernsteinSpace_not_countablyCompactSpace

/-- The lexicographic Hilbert cube fails perfect normality. -/
theorem lexCube_not_perfectlyNormal : ¬ PerfectlyNormalSpace LexicographicHilbertCube := by
  intro _
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := LexicographicHilbertCube)
  exact LexicographicHilbertCube.not_countableChainCondition
    countableChainCondition_of_hereditarilyLindelofSpace

end TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds

end

end _Consolidated_001

-- Source: PairedChains.lean
section _Consolidated_002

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
  simp only [idx, flip, mk, Prod.mk.injEq, Bool.not_eq_eq_eq_not, Bool.eq_not_self,
      and_false] at this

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

end

end _Consolidated_002

-- Source: PointInvariantHomogeneity.lean
section _Consolidated_003

/-!
# Points that no autohomeomorphism can exchange

Shared lemmas for TBE-OP-5557, 5616, 5653, 5654 and 5658. If no autohomeomorphism sends a point
`x` to a point `y ≠ x`, then the space is neither bihomogeneous nor strongly 2-homogeneous. Two
ways to see that no autohomeomorphism sends `x` to `y` are recorded:

* `x` is isolated and `y` is not;
* in a densely ordered conditionally complete linear order with its order topology, `x` is the
  least element and `y` lies strictly between two points: the complement of `x` is connected, while
  the complement of `y` is not.

All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

open Set Topology TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If no autohomeomorphism sends `x` to `y`, the space is not bihomogeneous. -/
theorem not_bihomogeneousSpace_of_forall_ne {x y : X} (hxy : ∀ h : X ≃ₜ X, h x ≠ y) :
    ¬BihomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y
  exact hxy k hk

/-- If no autohomeomorphism sends `x` to `y ≠ x`, the space is not strongly 2-homogeneous. -/
theorem not_stronglyTwoHomogeneousSpace_of_forall_ne {x y : X} (hne : x ≠ y)
    (hxy : ∀ h : X ≃ₜ X, h x ≠ y) : ¬StronglyTwoHomogeneousSpace X := fun h ↦ by
  obtain ⟨k, hk, -⟩ := h.out x y y x hne hne.symm
  exact hxy k hk

/-- An autohomeomorphism sends isolated points to isolated points. -/
theorem forall_ne_of_isOpen_singleton {x y : X} (hx : IsOpen ({x} : Set X))
    (hy : ¬IsOpen ({y} : Set X)) (h : X ≃ₜ X) : h x ≠ y := fun hxy ↦
  hy (by simpa [image_singleton, hxy] using h.isOpenMap _ hx)

/-- In a densely ordered conditionally complete linear order with its order topology, no
autohomeomorphism sends the least element `a` to a point `b` with `c < b < d`: the complement of
`a` is connected, while that of `b` is not. -/
theorem forall_ne_of_isBot {Y : Type*} [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y]
    [TopologicalSpace Y] [OrderTopology Y] {a b c d : Y} (ha : IsBot a) (hcb : c < b)
    (hbd : b < d) (h : Y ≃ₜ Y) : h a ≠ b := by
  intro hab
  have hcompl : ({a}ᶜ : Set Y) = Ioi a := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff, mem_Ioi]
    exact ⟨fun hz ↦ lt_of_le_of_ne (ha z) (Ne.symm hz), fun hz ↦ hz.ne'⟩
  have himg : h '' ({a}ᶜ : Set Y) = {b}ᶜ := by
    rw [image_compl_eq h.bijective, image_singleton, hab]
  have hpre : IsPreconnected ({b}ᶜ : Set Y) := by
    rw [← himg, hcompl]
    exact isPreconnected_Ioi.image _ h.continuous.continuousOn
  have hoc := isPreconnected_iff_ordConnected.1 hpre
  exact hoc.out (x := c) (y := d) hcb.ne hbd.ne' ⟨hcb.le, hbd.le⟩ rfl

/-- Every autohomeomorphism of the long ray fixes its least point. -/
theorem longRay_homeo_bot (h : LongRay ≃ₜ LongRay) : h ⊥ = ⊥ := by
  by_contra hne
  obtain ⟨d, hd⟩ := exists_gt (h ⊥)
  exact forall_ne_of_isBot isBot_bot (bot_lt_iff_ne_bot.2 hne) hd h rfl

end TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

end

end _Consolidated_003

-- Source: PointPermutationHomeomorphisms.lean
section _Consolidated_004

/-!
# Homeomorphism groups containing a copy of a symmetric group

Suppose that every permutation `σ` of a type `α` induces an autohomeomorphism `F σ` of a space `Y`,
acting on an injective copy `j : α → Y` of `α` by `F σ (j a) = j (σ a)`. Then the homeomorphism
group of `Y` is not abelian when `α` has three distinct elements (two transpositions sharing a
point do not commute), and it is not countable, hence not finite, when `α` is uncountable (the
transpositions exchanging a fixed point with each other point are pairwise distinct).

We also give the permutation actions used for the fortissimo space glued to Sierpiński space
(permuting the isolated points `pt a`) and for Misra's space `E₀` (permuting the cells of every
row by the same permutation of the countable ordinals). For Appert space, a permutation of `ℕ`
fixing `0` that moves no number down by more than a fixed bound, and whose inverse does the same,
is a homeomorphism: it maps sets of density zero to sets of density zero.

These are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

open TopologyByExample Function

variable {α Y : Type*} [TopologicalSpace Y]

/-- If the permutations of `α` act by homeomorphisms on an injective copy of `α` in `Y`, and `α`
has three distinct elements, then the homeomorphism group of `Y` is not abelian. -/
theorem not_abelian_of_perm (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y) (hj : Injective j)
    (hF : ∀ σ a, F σ (j a) = j (σ a)) {a b c : α} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    ¬AbelianHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  have h1 := DFunLike.congr_fun (h (F (Equiv.swap a b)) (F (Equiv.swap b c))) (j a)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hF, hF, hF, hF, Equiv.swap_apply_left,
    Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left] at h1
  exact hbc.symm (hj h1)

/-- If the permutations of an uncountable type `α` act by homeomorphisms on an injective copy of
`α` in `Y`, then the homeomorphism group of `Y` is not countable. -/
theorem not_countable_of_perm [Uncountable α] (F : Equiv.Perm α → (Y ≃ₜ Y)) (j : α → Y)
    (hj : Injective j) (hF : ∀ σ a, F σ (j a) = j (σ a)) :
    ¬CountableHomeomorphismGroup Y := by
  classical
  rintro ⟨h⟩
  obtain ⟨a₀⟩ : Nonempty α := inferInstance
  have hinj : Injective fun b : α ↦ F (Equiv.swap a₀ b) := by
    intro b b' hbb'
    have h1 := DFunLike.congr_fun hbb' (j a₀)
    simp only [hF, Equiv.swap_apply_left] at h1
    exact hj h1
  exact not_countable hinj.countable

/-- A space whose homeomorphism group is not countable does not have a finite homeomorphism
group. -/
theorem not_finite_of_not_countable (h : ¬CountableHomeomorphismGroup Y) :
    ¬FiniteHomeomorphismGroup Y := fun _ ↦
  h HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- For a bijection `e`, the preimage of a set under `e` is countable exactly when the set is. -/
theorem countable_preimage_equiv {β : Type*} (e : β ≃ β) (A : Set β) :
    (e ⁻¹' A).Countable ↔ A.Countable := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.preimage e.injective⟩
  have := h.preimage e.symm.injective
  rwa [Equiv.symm_preimage_preimage] at this

/-! ### The fortissimo space glued to Sierpiński space -/

namespace FortissimoSierpinski

open TopologyByExample.FortissimoSierpinski

/-- The map of the fortissimo space glued to Sierpiński space induced by a permutation of the
countable ordinals: it permutes the points `pt a` and fixes `p` and `q`. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.FortissimoSierpinski →
    TopologyByExample.FortissimoSierpinski
  | pt a => pt (e a)
  | p => p
  | q => q

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.FortissimoSierpinski where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) :
    TopologyByExample.FortissimoSierpinski ≃ₜ TopologyByExample.FortissimoSierpinski :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    rw [isOpen_iff, isOpen_iff]
    have : {a | pt a ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {a | pt a ∉ U} := rfl
    rw [this, countable_preimage_equiv]
    rfl

/-- The homeomorphism `lift e` sends `pt a` to `pt (e a)`. -/
@[simp] theorem lift_pt (e : Equiv.Perm OmegaOne) (a : OmegaOne) : lift e (pt a) = pt (e a) :=
  rfl

end FortissimoSierpinski

/-! ### Misra's space `E₀` -/

namespace MisraE0

open TopologyByExample.MisraE0

/-- The map of Misra's space induced by a permutation of the countable ordinals: it permutes the
cells of every row of both sheets in the same way, and fixes the rows and the apexes. -/
def liftFun (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 → TopologyByExample.MisraE0
  | apex s => apex s
  | row α => row α
  | cell s α β => cell s α (e β)

/-- The bijection induced by a permutation of the countable ordinals. -/
def liftEquiv (e : Equiv.Perm OmegaOne) : Equiv.Perm TopologyByExample.MisraE0 where
  toFun := liftFun e
  invFun := liftFun e.symm
  left_inv x := by cases x <;> simp [liftFun]
  right_inv x := by cases x <;> simp [liftFun]

private theorem rowLarge_preimage (e : Equiv.Perm OmegaOne) (U : Set TopologyByExample.MisraE0)
    (s : Bool) (α : OmegaOne) : RowLarge (liftEquiv e ⁻¹' U) s α ↔ RowLarge U s α := by
  have : {β | cell s α β ∉ liftEquiv e ⁻¹' U} = e ⁻¹' {β | cell s α β ∉ U} := rfl
  rw [RowLarge, RowLarge, this, countable_preimage_equiv]

/-- The homeomorphism induced by a permutation of the countable ordinals. -/
def lift (e : Equiv.Perm OmegaOne) : TopologyByExample.MisraE0 ≃ₜ TopologyByExample.MisraE0 :=
  (liftEquiv e).toHomeomorph fun U ↦ by
    simp only [isOpen_iff, OpenCondition, rowLarge_preimage]
    rfl

/-- The homeomorphism `lift e` sends `cell s α β` to `cell s α (e β)`. -/
@[simp] theorem lift_cell (e : Equiv.Perm OmegaOne) (s : Bool) (α β : OmegaOne) :
    lift e (cell s α β) = cell s α (e β) :=
  rfl

end MisraE0

/-! ### Appert space -/

namespace Appert

open TopologyByExample.Appert Set Filter Topology

/-- If `k ≤ e k + d` for every `k`, the image under `e` of a set of density zero has density
zero: at most `d` more elements of `s` than below `n` are sent below `n`. -/
theorem isDensityZero_image_of_le_add {s : Set ℕ} (hs : IsDensityZero s) {e : ℕ → ℕ} {d : ℕ}
    (he : ∀ k, k ≤ e k + d) : IsDensityZero (e '' s) := by
  have hbound (n : ℕ) : countBelow (e '' s) n ≤ countBelow s n + d := by
    have hsub : e '' s ∩ Iio n ⊆ e '' (s ∩ Iio n ∪ Ico n (n + d)) := by
      rintro _ ⟨⟨k, hk, rfl⟩, hkn⟩
      have hk' : k < n + d := lt_of_le_of_lt (he k) (Nat.add_lt_add_right hkn d)
      by_cases h : k < n
      · exact ⟨k, Or.inl ⟨hk, h⟩, rfl⟩
      · exact ⟨k, Or.inr ⟨not_lt.1 h, hk'⟩, rfl⟩
    have hfin : (s ∩ Iio n ∪ Ico n (n + d)).Finite :=
      ((finite_Iio n).inter_of_right s).union (finite_Ico n (n + d))
    calc countBelow (e '' s) n ≤ (e '' (s ∩ Iio n ∪ Ico n (n + d))).ncard :=
          ncard_le_ncard hsub (hfin.image e)
      _ ≤ (s ∩ Iio n ∪ Ico n (n + d)).ncard := ncard_image_le hfin
      _ ≤ (s ∩ Iio n).ncard + (Ico n (n + d)).ncard := ncard_union_le _ _
      _ = countBelow s n + d := by rw [ncard_Ico_nat, Nat.add_sub_cancel_left]; rfl
  refine squeeze_zero (fun _ ↦ by positivity)
    (countBelow_div_le (f := fun n ↦ (countBelow s n : ℝ) + d) fun n ↦ by
      exact_mod_cast hbound n) ?_
  simp only [add_div]
  simpa only [add_zero] using hs.add (tendsto_const_div_atTop_nhds_zero_nat (d : ℝ))

/-- The bijection of Appert space given by a permutation of `ℕ`. -/
def permEquiv (σ : Equiv.Perm ℕ) : Equiv.Perm TopologyByExample.Appert :=
  equivNat.trans (σ.trans equivNat.symm)

/-- The bijection `permEquiv σ` sends `n` to `σ n`. -/
@[simp] theorem permEquiv_ofNat (σ : Equiv.Perm ℕ) (n : ℕ) :
    permEquiv σ (ofNat n) = ofNat (σ n) :=
  rfl

private theorem isOpen_preimage_permEquiv (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h2 : ∀ k, k ≤ σ.symm k + d) {s : Set TopologyByExample.Appert} (hs : IsOpen s) :
    IsOpen (permEquiv σ ⁻¹' s) := by
  rw [isOpen_iff] at hs ⊢
  intro hp
  have hpt : permEquiv σ point = point := by
    change ofNat (σ 0) = ofNat 0
    rw [h0]
  rw [mem_preimage, hpt] at hp
  have hT := isDensityZero_image_of_le_add (hs hp) h2
  rw [Equiv.image_symm_eq_preimage] at hT
  exact hT

/-- A permutation of `ℕ` fixing `0`, such that neither it nor its inverse moves any number down by
more than `d`, is a homeomorphism of Appert space. -/
def permHomeomorph (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0) (h1 : ∀ k, k ≤ σ k + d)
    (h2 : ∀ k, k ≤ σ.symm k + d) : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  (permEquiv σ).toHomeomorph fun s ↦ by
    refine ⟨fun h ↦ ?_, isOpen_preimage_permEquiv σ d h0 h2⟩
    have h0' : σ.symm 0 = 0 := by rw [Equiv.symm_apply_eq]; exact h0.symm
    have hs : permEquiv σ.symm ⁻¹' (permEquiv σ ⁻¹' s) = s := by
      ext x
      have hx : permEquiv σ (permEquiv σ.symm x) = x := by
        change equivNat.symm (σ (σ.symm (equivNat x))) = x
        simp only [Equiv.apply_symm_apply, Equiv.symm_apply_apply]
      simp only [mem_preimage, hx]
    rw [← hs]
    exact isOpen_preimage_permEquiv σ.symm d h0' (by simpa using h1) h

/-- The homeomorphism `permHomeomorph σ` sends `n` to `σ n`. -/
@[simp] theorem permHomeomorph_ofNat (σ : Equiv.Perm ℕ) (d : ℕ) (h0 : σ 0 = 0)
    (h1 : ∀ k, k ≤ σ k + d) (h2 : ∀ k, k ≤ σ.symm k + d) (n : ℕ) :
    permHomeomorph σ d h0 h1 h2 (ofNat n) = ofNat (σ n) :=
  rfl

end Appert

end TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms

end

end _Consolidated_004

-- Source: RealPowerStrongLocalHomogeneity.lean
section _Consolidated_005

/-!
# Real powers are strongly locally homogeneous

For every index type `ι`, the product `ι → ℝ` is strongly locally homogeneous.

Given a point `x` and an open set `W ∋ x`, choose a finite set `F` of coordinates and `r > 0`
such that the open cylinder `U` of points whose `F`-coordinates are within `r` of those of `x`
(in the sup norm) lies in `W`. For a vector `v` whose `F`-part has sup norm less than `r`, the
map `z ↦ z + ψ(z|_F) • v`, with `ψ` the tent function of radius `r` about `x|_F`, is a
homeomorphism: on the `F`-coordinates it is a Lipschitz perturbation of the identity with
constant less than `1`, hence a homeomorphism of `F → ℝ`, and the remaining coordinates are
recovered explicitly. It fixes every point outside `U` and sends `x` to `x + v`. Composing the
inverse of the map for `v = a - x` with the map for `v = b - x` sends `a` to `b`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

open TopologyByExample

section Normed

variable {E : Type*} [NormedAddCommGroup E]

/-- The tent function `u ↦ max 0 (1 - ‖u - c‖ / r)`. -/
def tent (c : E) (r : ℝ) (u : E) : ℝ := max 0 (1 - ‖u - c‖ / r)

lemma continuous_tent (c : E) (r : ℝ) : Continuous (tent c r) := by
  unfold tent; fun_prop

lemma tent_self (c : E) (r : ℝ) : tent c r c = 1 := by simp only [tent, sub_self, norm_zero,
    zero_div, sub_zero, zero_le_one, sup_of_le_right]

lemma tent_eq_zero (c : E) {r : ℝ} (hr : 0 < r) {u : E} (hu : r ≤ ‖u - c‖) :
    tent c r u = 0 :=
  max_eq_left (by linarith [(one_le_div hr).2 hu])

lemma abs_tent_sub_le (c : E) {r : ℝ} (hr : 0 < r) (u u' : E) :
    |tent c r u - tent c r u'| ≤ ‖u - u'‖ / r := by
  unfold tent
  rw [max_comm 0, max_comm 0]
  refine (abs_max_sub_max_le_abs _ _ (0 : ℝ)).trans ?_
  rw [show (1 - ‖u - c‖ / r) - (1 - ‖u' - c‖ / r) = (‖u' - c‖ - ‖u - c‖) / r by ring,
    abs_div, abs_of_pos hr]
  refine div_le_div_of_nonneg_right ?_ hr.le
  simpa only [norm_sub_rev u u',
      sub_sub_sub_cancel_right] using abs_norm_sub_norm_le (u' - c) (u - c)

variable [NormedSpace ℝ E] [CompleteSpace E]

/-- The homeomorphism `u ↦ u + tent c r u • w` of a complete normed space, for `‖w‖ < r`. -/
def tentHomeomorph (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) : E ≃ₜ E :=
  ApproximatesLinearOn.toHomeomorph (fun u ↦ u + tent c r u • w)
    (f' := ContinuousLinearEquiv.refl ℝ E) (c := (‖w‖ / r).toNNReal)
    (fun u _ u' _ ↦ by
      have : u + tent c r u • w - (u' + tent c r u' • w) -
          (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) (u - u') =
          (tent c r u - tent c r u') • w := by simp [sub_smul]; abel
      rw [this, norm_smul, Real.norm_eq_abs, Real.coe_toNNReal _ (by positivity)]
      calc |tent c r u - tent c r u'| * ‖w‖ ≤ ‖u - u'‖ / r * ‖w‖ := by
            gcongr; exact abs_tent_sub_le c hr u u'
        _ = ‖w‖ / r * ‖u - u'‖ := by ring)
    (by
      rcases subsingleton_or_nontrivial E with h | h
      · exact Or.inl h
      · refine Or.inr ?_
        have h1 : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 := by
          simp only [ContinuousLinearEquiv.refl_symm, ContinuousLinearEquiv.coe_refl,
              ContinuousLinearMap.nnNorm_id]
        rw [h1, inv_one, Real.toNNReal_lt_one]
        exact (div_lt_one hr).2 hw)

lemma tentHomeomorph_apply (c : E) {r : ℝ} (hr : 0 < r) (w : E) (hw : ‖w‖ < r) (u : E) :
    tentHomeomorph c hr w hw u = u + tent c r u • w := rfl

end Normed

variable {ι : Type*}

/-- Restriction of a point of `ι → ℝ` to a finite set of coordinates. -/
def res (F : Finset ι) (z : ι → ℝ) : F → ℝ := fun k ↦ z k

lemma continuous_res (F : Finset ι) : Continuous (res F) :=
  continuous_pi fun k ↦ continuous_apply (k : ι)

/-- The homeomorphism `z ↦ z + tent c r (z|_F) • v` of `ι → ℝ`, for `‖v|_F‖ < r`. -/
def cylHomeomorph (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) : (ι → ℝ) ≃ₜ (ι → ℝ) where
  toFun z := z + tent c r (res F z) • v
  invFun y := y - tent c r ((tentHomeomorph c hr (res F v) hv).symm (res F y)) • v
  left_inv z := by
    have : res F (z + tent c r (res F z) • v) = tentHomeomorph c hr (res F v) hv (res F z) := rfl
    simp only [this, Homeomorph.symm_apply_apply, add_sub_cancel_right]
  right_inv y := by
    set g := tentHomeomorph c hr (res F v) hv
    have h := g.apply_symm_apply (res F y)
    rw [tentHomeomorph_apply] at h
    have : res F (y - tent c r (g.symm (res F y)) • v) = g.symm (res F y) := by
      change res F y - tent c r (g.symm (res F y)) • res F v = _
      exact sub_eq_of_eq_add h.symm
    simp only [this, sub_add_cancel]
  continuous_toFun :=
    continuous_id.add (((continuous_tent _ _).comp (continuous_res F)).smul continuous_const)
  continuous_invFun := continuous_id.sub (((continuous_tent _ _).comp
    ((tentHomeomorph c hr (res F v) hv).symm.continuous.comp (continuous_res F))).smul
      continuous_const)

lemma cylHomeomorph_apply (F : Finset ι) (c : F → ℝ) {r : ℝ} (hr : 0 < r) (v : ι → ℝ)
    (hv : ‖res F v‖ < r) (z : ι → ℝ) :
    cylHomeomorph F c hr v hv z = z + tent c r (res F z) • v := rfl

/-- Every real power `ι → ℝ` is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace_pi_real (ι : Type*) :
    StronglyLocallyHomogeneousSpace (ι → ℝ) := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨I, u, hu, hIW⟩ := isOpen_pi_iff.mp hW x hxW
  have hV : IsOpen (Set.univ.pi fun k : I ↦ u k) :=
    isOpen_set_pi Set.finite_univ fun k _ ↦ (hu k k.property).1
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hV (res I x) fun k _ ↦ (hu k k.property).2
  have hmem : ∀ a ∈ res I ⁻¹' Metric.ball (res I x) r, ‖res I (a - x)‖ < r := fun a ha ↦ by
    rw [Set.mem_preimage, Metric.mem_ball, dist_eq_norm] at ha; exact ha
  have hfix : ∀ v hv, ∀ z ∉ res I ⁻¹' Metric.ball (res I x) r,
      cylHomeomorph I (res I x) hr v hv z = z := fun v hv z hz ↦ by
    rw [cylHomeomorph_apply, tent_eq_zero _ hr (by simpa [dist_eq_norm] using hz), zero_smul,
      add_zero]
  have hx : ∀ v hv, cylHomeomorph I (res I x) hr v hv x = x + v := fun v hv ↦ by
    rw [cylHomeomorph_apply, tent_self, one_smul]
  refine ⟨res I ⁻¹' Metric.ball (res I x) r, Metric.isOpen_ball.preimage (continuous_res I),
    Metric.mem_ball_self hr, fun z hz ↦ hIW fun k hk ↦ hball hz ⟨k, hk⟩ trivial,
    fun a ha b hb ↦ ?_⟩
  refine ⟨(cylHomeomorph I (res I x) hr _ (hmem a ha)).symm.trans
    (cylHomeomorph I (res I x) hr _ (hmem b hb)), ?_, fun z hz ↦ ?_⟩
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (by rw [hx]; abel), hx]; abel
  · rw [Homeomorph.trans_apply, (Homeomorph.symm_apply_eq _).2 (hfix _ _ z hz).symm, hfix _ _ z hz]

end TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

end
end

end _Consolidated_005

-- Source: SmallSpaceHomeomorphisms.lean
section _Consolidated_006

/-!
# Homeomorphisms of some small spaces

Helpers for the open problems about homeomorphism groups of small spaces:

* `OpenExtension.homeomorphCongr`: a homeomorphism `X ≃ₜ Y` extends to the open extensions, fixing
  the new point;
* `ModifiedFort.equivCongr`: a bijection `X ≃ Y` together with a permutation of the two new points
  is a homeomorphism of modified Fort spaces (their topology does not depend on any topology of
  `X`);
* `homeomorphOfDiscrete`: every permutation of a discrete space is a homeomorphism;
* `finitelyManyOrbitsSpace_of_reps`: a space is in finitely many homeomorphism orbits as soon as
  some finite family of points meets every orbit.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

open TopologyByExample

section OpenExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The bijection of open extensions induced by a bijection of the underlying types. -/
def openExtensionEquiv (e : X ≃ Y) : OpenExtension X ≃ OpenExtension Y :=
  Equiv.optionCongr e

/-- The bijection induced by a homeomorphism is continuous. -/
theorem continuous_openExtensionEquiv (e : X ≃ₜ Y) :
    Continuous (openExtensionEquiv e.toEquiv) := by
  refine ⟨fun s hs ↦ ⟨?_, fun hp ↦ ?_⟩⟩
  · have : OpenExtension.some ⁻¹' (openExtensionEquiv e.toEquiv ⁻¹' s) =
        e ⁻¹' (OpenExtension.some ⁻¹' s) := rfl
    rw [this]
    exact hs.1.preimage e.continuous
  · have hs' := hs.2 hp
    rw [hs', preimage_univ]

/-- A homeomorphism `X ≃ₜ Y` extends to a homeomorphism of the open extensions fixing the new
point. -/
def openExtensionHomeomorph (e : X ≃ₜ Y) : OpenExtension X ≃ₜ OpenExtension Y where
  toEquiv := openExtensionEquiv e.toEquiv
  continuous_toFun := continuous_openExtensionEquiv e
  continuous_invFun := continuous_openExtensionEquiv e.symm

@[simp]
theorem openExtensionHomeomorph_point (e : X ≃ₜ Y) :
    openExtensionHomeomorph e OpenExtension.point = OpenExtension.point :=
  rfl

@[simp]
theorem openExtensionHomeomorph_some (e : X ≃ₜ Y) (x : X) :
    openExtensionHomeomorph e (OpenExtension.some x) = OpenExtension.some (e x) :=
  rfl

end OpenExtension

section ModifiedFort

variable {X Y : Type*}

/-- The bijection of modified Fort spaces induced by a bijection of the underlying types and a
permutation of the two new points. -/
def modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ ModifiedFort Y :=
  Equiv.sumCongr e σ

/-- The bijection induced by a bijection and a permutation of the new points is continuous. -/
theorem continuous_modifiedFortEquiv (e : X ≃ Y) (σ : Bool ≃ Bool) :
    Continuous (modifiedFortEquiv e σ) := by
  refine ⟨fun s hs b hb ↦ ?_⟩
  have hfin := hs (σ b) hb
  have : (ModifiedFort.some ⁻¹' (modifiedFortEquiv e σ ⁻¹' s))ᶜ =
      e ⁻¹' (ModifiedFort.some ⁻¹' s)ᶜ := rfl
  rw [this]
  exact hfin.preimage e.injective.injOn

/-- A bijection of the underlying types together with a permutation of the two new points is a
homeomorphism of modified Fort spaces. -/
def modifiedFortHomeomorph (e : X ≃ Y) (σ : Bool ≃ Bool) : ModifiedFort X ≃ₜ ModifiedFort Y where
  toEquiv := modifiedFortEquiv e σ
  continuous_toFun := continuous_modifiedFortEquiv e σ
  continuous_invFun := continuous_modifiedFortEquiv e.symm σ.symm

@[simp]
theorem modifiedFortHomeomorph_some (e : X ≃ Y) (σ : Bool ≃ Bool) (x : X) :
    modifiedFortHomeomorph e σ (ModifiedFort.some x) = ModifiedFort.some (e x) :=
  rfl

@[simp]
theorem modifiedFortHomeomorph_infty (e : X ≃ Y) (σ : Bool ≃ Bool) (b : Bool) :
    modifiedFortHomeomorph e σ (ModifiedFort.infty b) = ModifiedFort.infty (σ b) :=
  rfl

end ModifiedFort

/-- Every permutation of a discrete space is a homeomorphism. -/
def homeomorphOfDiscrete {X : Type*} [TopologicalSpace X] [DiscreteTopology X] (e : X ≃ X) :
    X ≃ₜ X where
  toEquiv := e
  continuous_toFun := continuous_of_discreteTopology
  continuous_invFun := continuous_of_discreteTopology

@[simp]
theorem homeomorphOfDiscrete_apply {X : Type*} [TopologicalSpace X] [DiscreteTopology X]
    (e : X ≃ X) (x : X) : homeomorphOfDiscrete e x = e x :=
  rfl

/-- If a finite family of points meets every homeomorphism orbit, there are finitely many
orbits. -/
theorem finitelyManyOrbitsSpace_of_reps {X : Type*} [TopologicalSpace X] {α : Type*} [Finite α]
    (r : α → X) (h : ∀ x : X, ∃ a, ∃ g : X ≃ₜ X, g (r a) = x) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_surjective (fun a ↦ Quotient.mk (homeoOrbitSetoid X) (r a)) ?_⟩
  intro q
  induction q using Quotient.ind with
  | _ x =>
    obtain ⟨a, g, hg⟩ := h x
    exact ⟨a, Quotient.sound ⟨g, hg⟩⟩

section EitherOr

/-- The discrete real line. -/
abbrev DiscreteReal : Type := WithDiscreteTopology ℝ

/-- A bijection of `ℝ`, transported to the discrete real line. -/
def discreteRealEquiv (e : ℝ ≃ ℝ) : DiscreteReal ≃ DiscreteReal :=
  (WithTopology.equiv ℝ ⊥).trans (e.trans (WithTopology.equiv ℝ ⊥).symm)

@[simp]
theorem discreteRealEquiv_symm_apply (e : ℝ ≃ ℝ) (x : ℝ) :
    discreteRealEquiv e ((WithTopology.equiv ℝ ⊥).symm x) =
      (WithTopology.equiv ℝ ⊥).symm (e x) := by
  simp only [discreteRealEquiv, Equiv.trans_apply, Equiv.apply_symm_apply]

/-- The homeomorphism of `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool` induced by a
permutation of the discrete reals (extended by fixing the new point) and a permutation of
`Bool`. -/
def eitherOrHomeomorph (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    OpenExtension DiscreteReal ⊕ Bool ≃ₜ OpenExtension DiscreteReal ⊕ Bool :=
  Homeomorph.sumCongr (openExtensionHomeomorph (homeomorphOfDiscrete e)) (homeomorphOfDiscrete σ)

@[simp]
theorem eitherOrHomeomorph_inl_some (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool)
    (x : DiscreteReal) :
    eitherOrHomeomorph e σ (Sum.inl (OpenExtension.some x)) = Sum.inl (OpenExtension.some (e x)) :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inl_point (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) :
    eitherOrHomeomorph e σ (Sum.inl OpenExtension.point) = Sum.inl OpenExtension.point :=
  rfl

@[simp]
theorem eitherOrHomeomorph_inr (e : DiscreteReal ≃ DiscreteReal) (σ : Bool ≃ Bool) (b : Bool) :
    eitherOrHomeomorph e σ (Sum.inr b) = Sum.inr (σ b) :=
  rfl

end EitherOr

end TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms

end

end _Consolidated_006

-- Source: StickHomeomorphisms.lean
section _Consolidated_007

/-!
# Large and non-torsion homeomorphism groups of a few spaces

Shared lemmas for TBE-OP-5644, 5646, 5651, 5652, 5656, 5657, 5735, 5736, 5763 and 5765. We build
explicit families of autohomeomorphisms:

* of a space with an attached closed interval (`CWStick X x₀` and the tadpole), by reparametrizing
  the interval while fixing everything else;
* of the K-topology, from homeomorphisms of `ℝ` that are the identity on `(-∞, a]` for some
  `a ≥ 1`, hence fix the set `K` pointwise;
* of the long ray, by applying one order automorphism `t ↦ t ^ s` of `[0, 1)` in every segment;
* of the metric fan, by permuting the points of the first spine.

From these we read off that the homeomorphism groups are uncountable, infinite, non-abelian or
contain an element of infinite order. All arguments are short and standard; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

open Set Function Topology TopologyByExample
open scoped unitInterval

/-! ### General criteria -/

/-- An injective family of autohomeomorphisms indexed by an uncountable type shows that the
homeomorphism group is not countable. -/
theorem not_countableHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Uncountable ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬CountableHomeomorphismGroup X :=
  fun h ↦ not_countable (α := ι) (haveI := h.out; hF.countable)

/-- An injective family of autohomeomorphisms indexed by an infinite type shows that the
homeomorphism group is not finite. -/
theorem not_finiteHomeomorphismGroup_of_injective {X ι : Type*} [TopologicalSpace X]
    [Infinite ι] (F : ι → X ≃ₜ X) (hF : Injective F) : ¬FiniteHomeomorphismGroup X :=
  fun h ↦ haveI := h.out; haveI := Finite.of_injective F hF; not_finite ι

/-- A homeomorphism group that is not countable is not finite. -/
theorem not_finiteHomeomorphismGroup_of_not_countable {X : Type*} [TopologicalSpace X]
    (h : ¬CountableHomeomorphismGroup X) : ¬FiniteHomeomorphismGroup X :=
  fun hf ↦ h ⟨haveI := hf.out; inferInstance⟩

/-- A homeomorphism with a point that no positive iterate returns to shows that the
homeomorphism group is not torsion. -/
theorem not_torsionHomeomorphismGroup_of {X : Type*} [TopologicalSpace X] (f : X ≃ₜ X) (x : X)
    (hx : ∀ n : ℕ, 0 < n → (f : X → X)^[n] x ≠ x) : ¬TorsionHomeomorphismGroup X := by
  intro h
  obtain ⟨n, hn, hid⟩ := h.out f
  exact hx n hn (by rw [hid]; rfl)

/-- The open interval `(0, 1)` is uncountable. -/
instance uncountable_Ioo_zero_one : Uncountable (Ioo (0 : ℝ) 1) := by
  rw [← not_countable_iff, Set.countable_coe_iff, Cardinal.Real.Ioo_countable_iff]
  norm_num

/-! ### A reparametrization of `[0, 1]` of infinite order -/

/-- The point `1 / 2` of the unit interval. -/
def halfI : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The piecewise-linear autohomeomorphism of `[0, 1]` fixing `0` and `1` and sending `1 / 2` to
`1 / 4`. -/
def quarterHomeo : I ≃ₜ I := intervalMidHomeo ⟨1 / 4, by norm_num, by norm_num⟩

theorem quarterHomeo_zero : quarterHomeo 0 = 0 := intervalMidHomeo_zero _

theorem quarterHomeo_apply_of_le {t : I} (ht : t.val ≤ 1 / 2) :
    (quarterHomeo t).val = t.val / 2 := by
  change (if t.val ≤ 1 / 2 then (2 * (1 / 4 : ℝ)) * t.val else _) = _
  rw [ite_eq_left ht]; ring

theorem quarterHomeo_iterate_half (n : ℕ) :
    ((quarterHomeo : I → I)^[n] halfI).val = 1 / 2 / 2 ^ n := by
  induction n with
  | zero => simp only [halfI, one_div, iterate_zero, id_eq, pow_zero, div_one]
  | succ n ih =>
    rw [iterate_succ_apply', quarterHomeo_apply_of_le, ih, pow_succ, div_div]
    rw [ih]
    exact div_le_self (by norm_num) (one_le_pow₀ (by norm_num))

theorem quarterHomeo_iterate_half_ne {n : ℕ} (hn : 0 < n) :
    (quarterHomeo : I → I)^[n] halfI ≠ halfI := by
  intro h
  have h' := congrArg Subtype.val h
  rw [quarterHomeo_iterate_half] at h'
  change 1 / 2 / (2 : ℝ) ^ n = 1 / 2 at h'
  have h2 : (2 : ℝ) ^ n = 1 := by
    field_simp at h'
    linarith
  have : (1 : ℝ) < 2 ^ n := one_lt_pow₀ (by norm_num) hn.ne'
  linarith

/-! ### Spaces with an attached stick -/

section Stick

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

theorem cwStickSlideRight_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) :
    cwStickSlideRight (X := X) (x₀ := x₀) φ h0 (WedgeAt.inr t) = WedgeAt.inr (φ t) := by
  change WedgeAt.paste WedgeAt.inl (WedgeAt.inr ∘ φ) (WedgeAt.inr t) = _
  rw [WedgeAt.paste_inr _ _ (by simp [h0])]
  rfl

theorem cwStickSlideRight_iterate_inr (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (cwStickSlideRight (X := X) (x₀ := x₀) φ h0 : CWStick X x₀ → CWStick X x₀)^[n]
      (WedgeAt.inr t) = WedgeAt.inr ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, cwStickSlideRight_inr, iterate_succ_apply']

/-- Attaching a stick never gives a countable homeomorphism group. -/
theorem cwStick_not_countableHomeomorphismGroup :
    ¬CountableHomeomorphismGroup (CWStick X x₀) := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ cwStickSlideRight (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : CWStick X x₀ ≃ₜ CWStick X x₀ ↦ k (WedgeAt.inr halfI)) hrs
  simp only [cwStickSlideRight_inr] at h
  have h' := WedgeAt.inr_injective h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h'
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- Attaching a stick never gives a torsion homeomorphism group. -/
theorem cwStick_not_torsionHomeomorphismGroup :
    ¬TorsionHomeomorphismGroup (CWStick X x₀) := by
  refine not_torsionHomeomorphismGroup_of (cwStickSlideRight quarterHomeo quarterHomeo_zero)
    (WedgeAt.inr halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [cwStickSlideRight_iterate_inr] at h
  exact WedgeAt.inr_injective h

end Stick

/-! ### The tadpole -/

namespace TadpoleSlide

open Tadpole

/-- Reparametrize the stem of the tadpole by `φ`, fixing the loop. -/
def toFun (φ : I ≃ₜ I) : Tadpole → Tadpole
  | .branch => .branch
  | .loopPt r => .loopPt r
  | .stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)

theorem toFun_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : toFun φ (stem t) = stem (φ t) := by
  by_cases ht : 0 < t.val
  · rw [stem_of_pos ht]; rfl
  · have : t = 0 := Subtype.ext (le_antisymm (not_lt.1 ht) t.property.1)
    subst this
    rw [stem_zero, h0, stem_zero]; rfl

theorem toFun_loop (φ : I ≃ₜ I) (t : I) : toFun φ (loop t) = loop t := by
  unfold loop; split_ifs <;> rfl

theorem continuous_toFun (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Continuous (toFun φ) := by
  rw [continuous_iff]
  refine ⟨?_, ?_⟩
  · have : toFun φ ∘ loop = loop := funext (toFun_loop φ)
    rw [this]; exact continuous_loop
  · have : toFun φ ∘ stem = stem ∘ φ := funext (toFun_stem φ h0)
    rw [this]; exact continuous_stem.comp φ.continuous

theorem toFun_toFun (φ ψ : I ≃ₜ I) (h0 : φ 0 = 0) (hψ : ∀ t, ψ (φ t) = t) (x : Tadpole) :
    toFun ψ (toFun φ x) = x := by
  cases x with
  | branch => rfl
  | loopPt r => rfl
  | stemPt r =>
    change toFun ψ (stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)) = _
    have hψ0 : ψ 0 = 0 := by simpa only [h0] using hψ 0
    rw [toFun_stem ψ hψ0, hψ, stem_of_pos r.property.1]

/-- The autohomeomorphism of the tadpole reparametrizing the stem by a `0`-fixing `φ`. -/
def homeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Tadpole ≃ₜ Tadpole where
  toFun := toFun φ
  invFun := toFun φ.symm
  left_inv := toFun_toFun φ φ.symm h0 φ.symm_apply_apply
  right_inv := toFun_toFun φ.symm φ (by rw [Homeomorph.symm_apply_eq, h0]) φ.apply_symm_apply
  continuous_toFun := continuous_toFun φ h0
  continuous_invFun := continuous_toFun φ.symm (by rw [Homeomorph.symm_apply_eq, h0])

theorem homeo_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) : homeo φ h0 (stem t) = stem (φ t) :=
  toFun_stem φ h0 t

theorem homeo_iterate_stem (φ : I ≃ₜ I) (h0 : φ 0 = 0) (t : I) (n : ℕ) :
    (homeo φ h0 : Tadpole → Tadpole)^[n] (stem t) = stem ((φ : I → I)^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, homeo_stem, iterate_succ_apply']

theorem stem_injOn {s t : I} (hs : 0 < s.val) (ht : 0 < t.val) (h : stem s = stem t) : s = t := by
  rw [stem_of_pos hs, stem_of_pos ht] at h
  injection h with h
  have hv := congrArg Subtype.val h
  exact Subtype.ext hv

end TadpoleSlide

/-- The tadpole does not have a countable homeomorphism group. -/
theorem tadpole_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup Tadpole := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun r : Ioo (0 : ℝ) 1 ↦ TadpoleSlide.homeo (intervalMidHomeo r) (intervalMidHomeo_zero r))
    fun r s hrs ↦ ?_
  have h := congrArg (fun k : Tadpole ≃ₜ Tadpole ↦ k (Tadpole.stem halfI)) hrs
  simp only [TadpoleSlide.homeo_stem] at h
  rw [halfI, intervalMidHomeo_half, intervalMidHomeo_half] at h
  have h' := TadpoleSlide.stem_injOn r.property.1 s.property.1 h
  have hv := congrArg Subtype.val h'
  exact Subtype.ext hv

/-- The tadpole does not have a torsion homeomorphism group. -/
theorem tadpole_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Tadpole := by
  refine not_torsionHomeomorphismGroup_of (TadpoleSlide.homeo quarterHomeo quarterHomeo_zero)
    (Tadpole.stem halfI) fun n hn h ↦ quarterHomeo_iterate_half_ne hn ?_
  rw [TadpoleSlide.homeo_iterate_stem] at h
  refine TadpoleSlide.stem_injOn ?_ (by norm_num [halfI]) h
  rw [quarterHomeo_iterate_half]
  positivity

/-! ### The K-topology -/

namespace KHinge


/-- The map of `ℝ` that is the identity on `(-∞, a]` and multiplies distances by `c` on
`[a, ∞)`. -/
def hinge (a c x : ℝ) : ℝ := min x a + c * max (x - a) 0

theorem hinge_of_le {a c x : ℝ} (hx : x ≤ a) : hinge a c x = x := by
  simp only [hinge, hx, inf_of_le_left, sub_nonpos.2 hx, sup_of_le_right, mul_zero, add_zero]

theorem hinge_of_ge {a c x : ℝ} (hx : a ≤ x) : hinge a c x = a + c * (x - a) := by
  simp only [hinge, hx, inf_of_le_right, sub_nonneg.2 hx, sup_of_le_left]

theorem hinge_hinge {a c : ℝ} (hc : 0 < c) (x : ℝ) : hinge a c⁻¹ (hinge a c x) = x := by
  rcases le_total x a with hx | hx
  · rw [hinge_of_le hx, hinge_of_le hx]
  · rw [hinge_of_ge hx, hinge_of_ge (le_add_of_nonneg_right (mul_nonneg hc.le (sub_nonneg.2 hx)))]
    field_simp
    ring

theorem continuous_hinge (a c : ℝ) : Continuous (hinge a c) :=
  (continuous_id.min continuous_const).add
    (continuous_const.mul ((continuous_id.sub continuous_const).max continuous_const))

theorem le_one_of_mem_kSet {x : ℝ} (hx : x ∈ KTopology.kSet) : x ≤ 1 := by
  obtain ⟨n, rfl⟩ := hx
  exact inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])

/-- A map of `KTopology` given by a map of `ℝ` fixing `K` pointwise, after a homeomorphism of `ℝ`
whose inverse fixes `K` pointwise, is continuous. -/
theorem continuous_conj (h : ℝ ≃ₜ ℝ) (hK : ∀ x ∈ KTopology.kSet, h.symm x = x) :
    Continuous (fun y : KTopology ↦ KTopology.toReal.symm (h (KTopology.toReal y))) := by
  rw [continuous_def]
  intro s hs
  obtain ⟨U, hU, B, hB, rfl⟩ := KTopology.isOpen_iff.1 hs
  refine KTopology.isOpen_iff.2 ⟨h ⁻¹' U, hU.preimage h.continuous, h ⁻¹' B, fun x hx ↦ ?_, rfl⟩
  have hx' : h x ∈ KTopology.kSet := hB hx
  have := hK _ hx'
  rw [h.symm_apply_apply] at this
  rw [this]; exact hx'

/-- The autohomeomorphism of `KTopology` given by `hinge a c`, for `1 ≤ a` and `0 < c`. -/
def homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) : KTopology ≃ₜ KTopology where
  toFun y := KTopology.toReal.symm (hinge a c (KTopology.toReal y))
  invFun y := KTopology.toReal.symm (hinge a c⁻¹ (KTopology.toReal y))
  left_inv y := hinge_hinge hc (KTopology.toReal y)
  right_inv y := by
    have := hinge_hinge (inv_pos.2 hc) (a := a) (KTopology.toReal y)
    rw [inv_inv] at this
    exact this
  continuous_toFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c, invFun := hinge a c⁻¹, left_inv := hinge_hinge hc
        right_inv := fun x ↦ by simpa only [inv_inv] using hinge_hinge (inv_pos.2 hc) x
        continuous_toFun := continuous_hinge a c, continuous_invFun := continuous_hinge a c⁻¹ }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)
  continuous_invFun := by
    let h : ℝ ≃ₜ ℝ :=
      { toFun := hinge a c⁻¹, invFun := hinge a c
        left_inv := fun x ↦ by simpa only [inv_inv] using hinge_hinge (inv_pos.2 hc) x
        right_inv := hinge_hinge hc
        continuous_toFun := continuous_hinge a c⁻¹, continuous_invFun := continuous_hinge a c }
    exact continuous_conj h fun x hx ↦ hinge_of_le ((le_one_of_mem_kSet hx).trans ha)

theorem toReal_homeo (a c : ℝ) (ha : 1 ≤ a) (hc : 0 < c) (y : KTopology) :
    KTopology.toReal (homeo a c ha hc y) = hinge a c (KTopology.toReal y) := rfl

end KHinge

/-- The K-topology does not have a countable homeomorphism group. -/
theorem kTopology_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup KTopology := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦ KHinge.homeo 2 (Real.exp c) (by norm_num) (Real.exp_pos c))
    fun c d hcd ↦ Real.exp_injective ?_
  have h : KHinge.hinge 2 (Real.exp c) 3 = KHinge.hinge 2 (Real.exp d) 3 :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 3))) hcd
  rw [KHinge.hinge_of_ge (by norm_num), KHinge.hinge_of_ge (by norm_num)] at h
  linarith

/-- The K-topology does not have an abelian homeomorphism group. -/
theorem kTopology_not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup KTopology := by
  intro hab
  have h : KHinge.hinge 2 2 (KHinge.hinge 1 2 2) = KHinge.hinge 1 2 (KHinge.hinge 2 2 2) :=
    congrArg (fun k : KTopology ≃ₜ KTopology ↦ KTopology.toReal (k (KTopology.toReal.symm 2)))
      (hab.out (KHinge.homeo 1 2 le_rfl two_pos) (KHinge.homeo 2 2 (by norm_num) two_pos))
  norm_num [KHinge.hinge] at h

/-! ### The long ray -/

namespace LongRaySlide

/-- The order automorphism `t ↦ t ^ s` of `[0, 1)`, for `s > 0`. -/
def icoPow (s : ℝ) (hs : 0 < s) : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1 where
  toFun t := ⟨t.val ^ s, Real.rpow_nonneg t.property.1 s,
    Real.rpow_lt_one t.property.1 t.property.2 hs⟩
  invFun t := ⟨t.val ^ s⁻¹, Real.rpow_nonneg t.property.1 _,
    Real.rpow_lt_one t.property.1 t.property.2 (inv_pos.2 hs)⟩
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 hs.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 hs.ne')
  map_rel_iff' {t u} := Real.rpow_le_rpow_iff t.property.1 u.property.1 hs

/-- Apply an order automorphism of `[0, 1)` in every segment of the long ray. -/
def lexMap (e : Ico (0 : ℝ) 1 ≃o Ico (0 : ℝ) 1) : LongRay ≃o LongRay where
  toFun x := toLex ((ofLex x).1, e (ofLex x).2)
  invFun x := toLex ((ofLex x).1, e.symm (ofLex x).2)
  left_inv x := by simp only [ofLex_toLex, OrderIso.symm_apply_apply, Prod.mk.eta, toLex_ofLex]
  right_inv x := by simp only [ofLex_toLex, OrderIso.apply_symm_apply, Prod.mk.eta, toLex_ofLex]
  map_rel_iff' {x y} := by simp only [Equiv.coe_fn_mk, Prod.Lex.le_iff, ofLex_toLex, map_le_map_iff]

end LongRaySlide

/-- The long ray does not have a countable homeomorphism group. -/
theorem longRay_not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup LongRay := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦
      (LongRaySlide.lexMap (LongRaySlide.icoPow (Real.exp c) (Real.exp_pos c))).toHomeomorph)
    fun c d hcd ↦ Real.exp_injective ?_
  let x : LongRay := toLex ((ofLex (⊥ : LongRay)).1, icoHalf)
  have h := congrArg (fun k : LongRay ≃ₜ LongRay ↦ ((ofLex (k x)).2 : ℝ)) hcd
  change (1 / 2 : ℝ) ^ Real.exp c = (1 / 2 : ℝ) ^ Real.exp d at h
  exact (Real.rpow_right_inj (by norm_num) (by norm_num)).1 h

/-! ### The metric fan -/

namespace FanPerm

open MetricFan

open scoped Classical in
/-- Permute the points of the first spine of the metric fan by `p`, fixing everything else. -/
def toFun (p : Equiv.Perm ℕ) (x : MetricFan) : MetricFan :=
  if h : ∃ n, x = pt 0 n then pt 0 (p h.choose) else x

theorem toFun_pt_zero (p : Equiv.Perm ℕ) (n : ℕ) : toFun p (pt 0 n) = pt 0 (p n) := by
  have h : ∃ k, pt 0 n = pt 0 k := ⟨n, rfl⟩
  have hk := (pt_inj.1 h.choose_spec).2
  rw [toFun, dite_eq_left_of_eq_true (eq_true h)]
  exact congrArg (fun k ↦ pt 0 (p k)) hk.symm

theorem toFun_of_ne (p : Equiv.Perm ℕ) {x : MetricFan} (hx : ∀ n, x ≠ pt 0 n) :
    toFun p x = x :=
  by rw [toFun, dite_eq_right_of_eq_false (eq_false (not_exists.2 hx))]

theorem toFun_vertex (p : Equiv.Perm ℕ) : toFun p vertex = vertex :=
  toFun_of_ne p fun n h ↦ pt_ne_vertex 0 n h.symm

theorem toFun_pt_of_ne (p : Equiv.Perm ℕ) {m : ℕ} (hm : m ≠ 0) (n : ℕ) :
    toFun p (pt m n) = pt m n :=
  toFun_of_ne p fun _ h ↦ hm (pt_inj.1 h).1

theorem toFun_toFun (p : Equiv.Perm ℕ) (x : MetricFan) : toFun p.symm (toFun p x) = x := by
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · rw [toFun_vertex, toFun_vertex]
  · rcases eq_or_ne m 0 with rfl | hm
    · rw [toFun_pt_zero, toFun_pt_zero, Equiv.symm_apply_apply]
    · rw [toFun_pt_of_ne p hm, toFun_pt_of_ne _ hm]

theorem continuous_toFun (p : Equiv.Perm ℕ) : Continuous (toFun p) := by
  rw [continuous_def]
  intro s hs
  rw [isOpen_iff] at hs ⊢
  intro hv
  rw [mem_preimage, toFun_vertex] at hv
  obtain ⟨N, hN⟩ := hs hv
  refine ⟨N + 1, fun m n hm ↦ ?_⟩
  rw [mem_preimage, toFun_pt_of_ne p (by omega)]
  exact hN m n (by omega)

/-- The autohomeomorphism of the metric fan permuting the first spine by `p`. -/
def homeo (p : Equiv.Perm ℕ) : MetricFan ≃ₜ MetricFan where
  toFun := toFun p
  invFun := toFun p.symm
  left_inv := toFun_toFun p
  right_inv x := by simpa only [Equiv.symm_symm] using toFun_toFun p.symm x
  continuous_toFun := continuous_toFun p
  continuous_invFun := continuous_toFun p.symm

theorem homeo_iterate_pt_zero (p : Equiv.Perm ℕ) (n k : ℕ) :
    (homeo p : MetricFan → MetricFan)^[n] (pt 0 k) = pt 0 ((p : ℕ → ℕ)^[n] k) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply', ih, iterate_succ_apply']
    exact toFun_pt_zero p _

/-- The permutation of `ℕ` corresponding to `n ↦ n + 1` on `ℤ`. -/
def shift : Equiv.Perm ℕ :=
  (Equiv.intEquivNat.symm.trans (Equiv.addRight (1 : ℤ))).trans Equiv.intEquivNat

theorem shift_apply (k : ℕ) :
    Equiv.intEquivNat.symm (shift k) = Equiv.intEquivNat.symm k + 1 := by
  simp only [shift, Equiv.trans_apply, Equiv.coe_addRight, Equiv.symm_apply_apply]

theorem shift_iterate (n k : ℕ) :
    Equiv.intEquivNat.symm ((shift : ℕ → ℕ)^[n] k) = Equiv.intEquivNat.symm k + n := by
  induction n with
  | zero => simp only [iterate_zero, id_eq, CharP.cast_eq_zero, add_zero]
  | succ n ih =>
    rw [iterate_succ_apply', shift_apply, ih]
    push_cast; ring

end FanPerm

/-- The metric fan does not have a finite homeomorphism group. -/
theorem metricFan_not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MetricFan := by
  refine not_finiteHomeomorphismGroup_of_injective
    (fun n : ℕ ↦ FanPerm.homeo (Equiv.swap 0 (n + 1))) fun n k hnk ↦ ?_
  have h := congrArg (fun f : MetricFan ≃ₜ MetricFan ↦ f (MetricFan.pt 0 0)) hnk
  change FanPerm.toFun (Equiv.swap 0 (n + 1)) (MetricFan.pt 0 0) =
    FanPerm.toFun (Equiv.swap 0 (k + 1)) (MetricFan.pt 0 0) at h
  rw [FanPerm.toFun_pt_zero, FanPerm.toFun_pt_zero, MetricFan.pt_inj] at h
  simpa only [Equiv.swap_apply_left, Nat.add_right_cancel_iff] using h.2

/-- The metric fan does not have a torsion homeomorphism group. -/
theorem metricFan_not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup MetricFan := by
  refine not_torsionHomeomorphismGroup_of (FanPerm.homeo FanPerm.shift) (MetricFan.pt 0 0)
    fun n hn h ↦ ?_
  rw [FanPerm.homeo_iterate_pt_zero, MetricFan.pt_inj] at h
  have := FanPerm.shift_iterate n 0
  rw [h.2] at this
  omega

end TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

end
end

end _Consolidated_007

-- Source: TbeOp5064/Criteria.lean
section _Consolidated_008

/-!
# Compact frontier neighborhoods and countable dense homogeneity

A regular, locally connected space with a basis of open sets of compact frontier has continuous
joint inverse evaluation for its compact-open homeomorphism group. The compact frontier of a
small source neighborhood constrains which side of its image contains a connected target
neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem continuous_inverse_eval [RegularSpace X] [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun ⟨f, x⟩ hx ↦ ?_
  obtain ⟨V, hV, hxV, hVU, hK⟩ := hBasis (f.symm x) U hU hx
  have hfx : x ∈ f '' V := ⟨f.symm x, hxV, f.apply_symm_apply x⟩
  have hfo := f.isOpenMap V hV
  obtain ⟨V', hV', hcV'⟩ := (hasBasis_opens_closure x).mem_iff.mp (hfo.mem_nhds hfx)
  obtain ⟨W, ⟨hW, hxW, hWcon⟩, hWV'⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hV'.2.mem_nhds hV'.1)
  have hcW : closure W ⊆ f '' V := (closure_mono hWV').trans hcV'
  have htest : MapsTo f (frontier V) (closure W)ᶜ := by
    intro y hy hfy
    obtain ⟨z, hz, he⟩ := hcW hfy
    exact hy.2 (hV.interior_eq.symm ▸ f.injective he ▸ hz)
  let F := Homeomorph.toContinuousMap ⁻¹'
    {g : C(X, X) | MapsTo g (frontier V) (closure W)ᶜ}
  let E := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g {f.symm x} W}
  have hF : IsOpen F := (ContinuousMap.isOpen_setOfPred_mapsTo hK
    isClosed_closure.isOpen_compl).preimage continuous_induced_dom
  have hE : IsOpen E := (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hW).preimage
    continuous_induced_dom
  have hfE : f ∈ E := by simpa [E, MapsTo] using hxW
  refine mem_nhds_iff.mpr ⟨(F ∩ E) ×ˢ W, ?_, (hF.inter hE).prod hW, ⟨⟨htest, hfE⟩, hxW⟩⟩
  intro ⟨g, y⟩ hy
  have hL : MapsTo g (frontier V) (closure W)ᶜ := hy.1.1
  have hR : MapsTo g {f.symm x} W := hy.1.2
  have hclosure : closure (g '' V) ∩ W ⊆ g '' V := by
    rintro z ⟨hzc, hzW⟩
    by_contra hzn
    have hzI : z ∉ interior (g '' V) := fun hi ↦ hzn (interior_subset hi)
    have hzF : z ∈ g '' frontier V := (g.image_frontier V).symm ▸ ⟨hzc, hzI⟩
    obtain ⟨w, hw, rfl⟩ := hzF
    exact hL hw (subset_closure hzW)
  have hsub : W ⊆ g '' V := hWcon.isPreconnected.subset_of_closure_inter_subset
    (g.isOpenMap V hV) ⟨g (f.symm x), hR (mem_singleton _), mem_image_of_mem _ hxV⟩ hclosure
  obtain ⟨z, hz, he⟩ := hsub hy.2
  change g z = y at he
  change g.symm y ∈ U
  rw [← he, g.symm_apply_apply]
  exact hVU hz

/-- In a regular, locally connected space with a basis of open sets of compact frontier, the
compact-open topology on its homeomorphism group makes composition and inversion continuous. -/
theorem compactOpenHomeoGroup_of_compact_frontier_basis [RegularSpace X]
    [LocallyConnectedSpace X]
    (hBasis : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have h := continuous_inverse_eval hBasis
  have hinv : Continuous (fun f : X ≃ₜ X ↦ f.symm) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ h
  have he : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
    simpa only [Function.comp_def, Homeomorph.symm_symm] using h.comp
      ((hinv.comp continuous_fst).prodMk (continuous_snd (X := X ≃ₜ X) (Y := X)))
  refine ⟨?_, hinv⟩
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ((X ≃ₜ X) × (X ≃ₜ X)) × X ↦ p.1.2 (p.1.1 p.2))
  exact he.comp ((continuous_snd.comp continuous_fst).prodMk
    (he.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))

private theorem exists_dense_countable_gdelta [Nonempty X] [SecondCountableTopology X]
    [T1Space X] [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ IsGδ D := by
  classical
  let B := TopologicalSpace.countableBasis X
  have hB := TopologicalSpace.isBasis_countableBasis X
  let x : X := Classical.choice ‹Nonempty X›
  obtain ⟨V, hVB, _, _⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨b, hb⟩ := (TopologicalSpace.countable_countableBasis X).exists_eq_range ⟨V, hVB⟩
  have hbB (n : ℕ) : b n ∈ B := by
    change b n ∈ TopologicalSpace.countableBasis X
    rw [hb]
    exact mem_range_self n
  have hchoose (n : ℕ) : ∃ x ∈ b n, ∀ i ≤ n, x ∉ F i := by
    let s : Set X := ⋃ j : Fin (n + 1), F j
    have hsc : IsClosed s := isClosed_iUnion_of_finite (fun j ↦ hc j)
    have hsn : IsNowhereDense s := .iUnion (fun j ↦ hn j)
    have hsd := (isClosed_isNowhereDense_iff_compl.mp ⟨hsc, hsn⟩).2
    obtain ⟨z, hz⟩ := TopologicalSpace.nonempty_of_mem_countableBasis (hbB n)
    obtain ⟨y, hyS, hyB⟩ := hsd.inter_nhds_nonempty
      ((TopologicalSpace.isOpen_of_mem_countableBasis (hbB n)).mem_nhds hz)
    refine ⟨y, hyB, fun i hi hfi ↦ hyS ?_⟩
    exact mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hfi⟩
  choose p hp havoid using hchoose
  refine ⟨range p, countable_range _, hB.dense_iff.mpr fun U hU _ ↦ ?_, ?_⟩
  · obtain ⟨n, rfl⟩ := show U ∈ range b from hb ▸ hU
    exact ⟨p n, hp n, mem_range_self _⟩
  · let E (n : ℕ) : Set X := F n ∩ p '' Iio n
    have hE (n : ℕ) : IsClosed (E n) :=
      ((finite_Iio n).image p |>.inter_of_right (F n)).isClosed
    have heq : range p = ⋂ n, ((F n)ᶜ ∪ E n) := by
      ext y
      constructor
      · rintro ⟨k, rfl⟩
        refine mem_iInter.mpr fun n ↦ ?_
        rcases lt_or_ge k n with hkn | hnk
        · by_cases hf : p k ∈ F n
          · exact Or.inr ⟨hf, mem_image_of_mem p hkn⟩
          · exact Or.inl hf
        · exact Or.inl (havoid k n hnk)
      · intro hy
        have hyF : y ∈ ⋃ n, F n := hcover ▸ mem_univ _
        obtain ⟨n, hn⟩ := mem_iUnion.mp hyF
        rcases mem_iInter.mp hy n with h | h
        · exact (h hn).elim
        · exact (image_subset_range p _) h.2
    rw [heq]
    exact .iInter fun n ↦ (hc n).isOpen_compl.isGδ.union
      ((hE n).isGδ)

private theorem not_gdelta_of_countable_dense_real {D : Set ℝ} (hc : D.Countable)
    (hd : Dense D) : ¬IsGδ D := by
  intro hg
  have heq : D ⊆ ⋃ x ∈ D, ({x} : Set ℝ) := by simp only [biUnion_of_singleton, Std.le_refl]
  have hn := hg.dense_biUnion_interior_of_closed hd hc (fun x _ ↦ isClosed_singleton) heq
  have hz := hn (0 : ℝ)
  simp only [interior_singleton, iUnion_empty, finite_empty, Finite.isClosed, IsClosed.closure_eq,
      mem_empty_iff_false] at hz

/-- A second-countable, perfectly normal space covered by countably many closed nowhere dense
sets cannot be countable dense homogeneous if it contains a continuously embedded real line. -/
theorem not_cdh_of_closed_nowhereDense_cover [SecondCountableTopology X] [T1Space X]
    [PerfectlyNormalSpace X] (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hn : ∀ n, IsNowhereDense (F n)) (hcover : (⋃ n, F n) = univ)
    (e : ℝ → X) (he : Continuous e) (hei : Function.Injective e) :
    ¬CountableDenseHomogeneousSpace X := by
  have : Nonempty X := ⟨e 0⟩
  obtain ⟨D, hDc, hDd, hDg⟩ := exists_dense_countable_gdelta F hc hn hcover
  let E := D ∪ range (fun q : ℚ ↦ e q)
  have hEc : E.Countable := hDc.union (countable_range _)
  have hEd : Dense E := hDd.mono subset_union_left
  have hpre : Dense (e ⁻¹' E) := Rat.denseRange_cast.mono fun x hx ↦ by
    obtain ⟨q, rfl⟩ := hx
    exact Or.inr (mem_range_self q)
  intro h
  obtain ⟨f, hf⟩ := h.out D E hDc hDd hEc hEd
  have hEg : IsGδ E := by
    rw [← hf, ← f.preimage_symm]
    exact hDg.preimage f.symm.continuous
  exact not_gdelta_of_countable_dense_real (hEc.preimage hei) hpre (hEg.preimage he)

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end

end _Consolidated_008

-- Source: TbeOp5064/Motions.lean
section _Consolidated_009

/-!
# Countable families of supported homeomorphisms

In a second-countable strongly locally homogeneous space, countably many supported motions
suffice to bring specified points into matching small source and target neighborhoods.
The family can be used to choose motions that preserve a subspace defined by saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private theorem exists_countable_motions_for [SecondCountableTopology X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B) {U L M : Set X}
    (hmove : ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z)
    (hLU : L ⊆ U) (hMU : M ⊆ U) (hL : IsOpen L) (hM : IsOpen M) :
    ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  let A : Set ((X ≃ₜ X) × Set X) :=
    {p | p.2 ∈ B ∧ p.2 ⊆ M ∧ p.1 ⁻¹' p.2 ⊆ L ∧ ∀ z ∉ U, p.1 z = z}
  let W : (X ≃ₜ X) × Set X → Set (X × X) := fun p ↦ (p.1 ⁻¹' p.2) ×ˢ p.2
  have hWo : ∀ p ∈ A, IsOpen (W p) := fun p hp ↦
    ((hB.isOpen hp.1).preimage p.1.continuous).prod (hB.isOpen hp.1)
  have hcover : L ×ˢ M ⊆ ⋃ p ∈ A, W p := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain ⟨f, hf, hfix⟩ := hmove a (hLU ha) b (hMU hb)
    have hb' : b ∈ M ∩ f '' L := ⟨hb, ⟨a, ha, hf⟩⟩
    obtain ⟨V, hVB, hbV, hV⟩ :=
      hB.exists_subset_of_mem_open hb' (hM.inter (f.isOpenMap L hL))
    have hpre : f ⁻¹' V ⊆ L := fun z hz ↦ by
      obtain ⟨z', hz', he⟩ := (hV hz).2
      exact f.injective he ▸ hz'
    exact mem_iUnion₂.mpr ⟨(f, V), ⟨hVB, fun _ hz ↦ (hV hz).1, hpre, hfix⟩, hf ▸ hbV, hbV⟩
  obtain ⟨S, hSA, hSc, hS⟩ :=
    (HereditarilyLindelofSpace.isLindelof (L ×ˢ M)).elim_countable_subcover_image hWo hcover
  refine ⟨Prod.fst '' S, hSc.image _, fun a ha b hb ↦ ?_⟩
  obtain ⟨⟨f, V⟩, hp, hfa, hbV⟩ := mem_iUnion₂.mp (hS (show (a, b) ∈ L ×ˢ M from ⟨ha, hb⟩))
  obtain ⟨hVB, hVM, hfVL, hfix⟩ := hSA hp
  exact ⟨f, ⟨(f, V), hp, rfl⟩, V, hVB, hfa, hbV, hVM, hfVL, hfix⟩

/-- A second-countable strongly locally homogeneous space has a countable family of
homeomorphisms that can take points into compatible small neighborhoods within a prescribed
basis neighborhood, while fixing its complement. -/
theorem exists_countable_supported_motions [SecondCountableTopology X]
    [StronglyLocallyHomogeneousSpace X] :
    ∃ (B : Set (Set X)) (S : Set (X ≃ₜ X)), IsTopologicalBasis B ∧ S.Countable ∧
      ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
        ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
          V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z := by
  classical
  let T : Set (Set X) := {U | IsOpen U ∧
    ∀ a ∈ U, ∀ b ∈ U, ∃ f : X ≃ₜ X, f a = b ∧ ∀ z ∉ U, f z = z}
  have hT : IsTopologicalBasis T := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) ?_
    intro a W ha hW
    obtain ⟨U, hU, haU, hUW, hmove⟩ := StronglyLocallyHomogeneousSpace.out a W hW ha
    exact ⟨U, ⟨hU, hmove⟩, haU, hUW⟩
  obtain ⟨B, hBT, hBc, hB⟩ := hT.exists_countable
  let : Countable B := hBc.to_subtype
  let I := {p : B × B × B // (p.2.1 : Set X) ⊆ p.1 ∧ (p.2.2 : Set X) ⊆ p.1}
  have hCount : ∀ i : I, ∃ S : Set (X ≃ₜ X), S.Countable ∧
      ∀ a ∈ (i.val.2.1 : Set X), ∀ b ∈ (i.val.2.2 : Set X),
        ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧ V ⊆ i.val.2.2 ∧
          f ⁻¹' V ⊆ i.val.2.1 ∧ ∀ z ∉ (i.val.1 : Set X), f z = z :=
    fun i ↦ exists_countable_motions_for hB (hBT i.val.1.property).2
      i.property.1 i.property.2 (hB.isOpen i.val.2.1.property) (hB.isOpen i.val.2.2.property)
  choose S hS hprop using hCount
  refine ⟨B, ⋃ i, S i, hB, countable_iUnion hS, fun U hU L hL M hM hLU hMU a ha b hb ↦ ?_⟩
  let i : I := ⟨(⟨U, hU⟩, ⟨L, hL⟩, ⟨M, hM⟩), hLU, hMU⟩
  obtain ⟨f, hf, V, hV, hfa, hbV, hVM, hpre, hfix⟩ := hprop i a ha b hb
  exact ⟨f, mem_iUnion.mpr ⟨i, hf⟩, V, hV, hfa, hbV, hVM, hpre, hfix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end

end _Consolidated_009
