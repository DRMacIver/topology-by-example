/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Cardinality
import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Data.PNat.Basic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle01
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle05`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ArithmeticProgression
section _Consolidated_001

/-!
# Arithmetic progression topologies on the positive integers

The Golomb space and the Kirch space are the positive integers with a topology whose basic open
sets are arithmetic progressions `{y | y ≡ b [MOD a]}` with `a` coprime to `b`, where the
modulus `a` ranges over all positive integers (Golomb) or over the squarefree ones (Kirch). In
this file we treat both at once: a `ModulusSet` is a set of positive moduli containing `1` and
every prime and closed under least common multiples, and `ArithProgSpace M` is the positive
integers with the topology in which a set is open when each of its points `x` lies in it
together with a progression `{y | y ≡ x [MOD a]}`, with `a ∈ M` coprime to `x`.

## Main definitions

* `TopologyByExample.ModulusSet`: an admissible set of moduli.
* `TopologyByExample.ArithProgSpace`: the positive integers with the topology of `M`.
* `TopologyByExample.ArithProgSpace.prog`: the progression `{y | y ≡ x [MOD a]}`.

## Main statements

* `TopologyByExample.ArithProgSpace.hasBasis_nhds`: the progressions `prog a x` with `a ∈ M`
  coprime to `x` form a neighbourhood base at `x`.
* Instances: `Countable`, `SecondCountableTopology`, `T2Space` (two points are separated by
  their residues modulo a prime larger than both).
* `TopologyByExample.ArithProgSpace.mem_closure_prog_of_dvd`: the closure of a basic progression
  of modulus `a` contains every multiple of `a`.
* `TopologyByExample.ArithProgSpace.closure_inter_closure_nonempty`: the closures of any two
  nonempty open sets meet; so the space is preconnected and not Urysohn.
* `TopologyByExample.ArithProgSpace.not_hasIsolatedPoint`: no point is isolated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An admissible set of moduli for an arithmetic progression topology on the positive integers:
positive, containing `1` and every prime, and closed under least common multiples. -/
structure ModulusSet where
  /-- The admissible moduli. -/
  Mem : ℕ → Prop
  /-- Admissible moduli are positive. -/
  pos : ∀ {a}, Mem a → 0 < a
  /-- `1` is admissible. -/
  one_mem : Mem 1
  /-- The least common multiple of two admissible moduli is admissible. -/
  lcm_mem : ∀ {a b}, Mem a → Mem b → Mem (Nat.lcm a b)
  /-- Every prime is admissible. -/
  prime_mem : ∀ {p}, p.Prime → Mem p

/-! ### Arithmetic facts -/

/-- A solution of two congruences, positive, when the residues agree modulo the gcd of the
moduli. -/
theorem exists_pos_modEq_modEq {c a u v : ℕ} (hc : 0 < c) (ha : 0 < a)
    (h : u ≡ v [MOD Nat.gcd c a]) : ∃ z, 0 < z ∧ z ≡ u [MOD c] ∧ z ≡ v [MOD a] := by
  obtain ⟨k, hk1, hk2⟩ := Nat.chineseRemainder' h
  refine ⟨k + c * a, by positivity, ?_, ?_⟩
  · exact (show k + c * a ≡ k [MOD c] by simp [Nat.ModEq, Nat.add_mul_mod_self_left]).trans hk1
  · exact (show k + c * a ≡ k [MOD a] by simp [Nat.ModEq, Nat.add_mul_mod_self_right]).trans hk2

/-- Two numbers congruent modulo `a` are coprime to `a` together. -/
theorem coprime_iff_of_modEq {a x y : ℕ} (h : y ≡ x [MOD a]) :
    Nat.Coprime a y ↔ Nat.Coprime a x := by
  simp only [Nat.Coprime, Nat.gcd_comm a, h.gcd_eq]

/-- The positive integers with an arithmetic progression topology. The topology is given by the
instance below; the type is a copy of `ℕ+`, so as not to inherit its discrete topology. -/
def ArithProgSpace (_M : ModulusSet) : Type := ℕ+

namespace ArithProgSpace

variable {M : ModulusSet}

/-- The positive integer underlying a point. -/
def val (x : ArithProgSpace M) : ℕ := PNat.val x

/-- The point given by a positive integer. -/
def mk (n : ℕ) (hn : 0 < n) : ArithProgSpace M := (⟨n, hn⟩ : ℕ+)

@[simp] theorem val_mk (n : ℕ) (hn : 0 < n) : (mk n hn : ArithProgSpace M).val = n := rfl

theorem val_pos (x : ArithProgSpace M) : 0 < x.val := PNat.pos x

theorem val_injective : Function.Injective (val : ArithProgSpace M → ℕ) := PNat.coe_injective

@[simp] theorem val_inj {x y : ArithProgSpace M} : x.val = y.val ↔ x = y := val_injective.eq_iff

/-- The space is countable. -/
instance : Countable (ArithProgSpace M) := inferInstanceAs (Countable ℕ+)

/-- The space is nonempty. -/
instance : Nonempty (ArithProgSpace M) := ⟨mk 1 one_pos⟩

/-- The arithmetic progression of the points congruent to `x` modulo `a`. -/
def prog (a : ℕ) (x : ArithProgSpace M) : Set (ArithProgSpace M) := {y | y.val ≡ x.val [MOD a]}

@[simp] theorem mem_prog {a : ℕ} {x y : ArithProgSpace M} : y ∈ prog a x ↔ y.val ≡ x.val [MOD a] :=
  Iff.rfl

theorem mem_prog_self (a : ℕ) (x : ArithProgSpace M) : x ∈ prog a x := Nat.ModEq.refl _

theorem prog_eq_of_mem {a : ℕ} {x y : ArithProgSpace M} (h : y ∈ prog a x) : prog a y = prog a x :=
  ext fun _ ↦ ⟨fun hz ↦ Nat.ModEq.trans hz h, fun hz ↦ Nat.ModEq.trans hz h.symm⟩

theorem prog_subset_prog {a c : ℕ} (h : a ∣ c) (x : ArithProgSpace M) : prog c x ⊆ prog a x :=
  fun _ hy ↦ Nat.ModEq.of_dvd h hy

theorem prog_lcm (a c : ℕ) (x : ArithProgSpace M) : prog (Nat.lcm a c) x = prog a x ∩ prog c x :=
  ext fun _ ↦ Nat.modEq_and_modEq_iff_modEq_lcm.symm

theorem coprime_of_mem_prog {a : ℕ} {x y : ArithProgSpace M} (h : y ∈ prog a x)
    (hx : Nat.Coprime a x.val) : Nat.Coprime a y.val :=
  (coprime_iff_of_modEq h).2 hx

/-- A set is open if each of its points `x` lies in it together with a progression modulo some
admissible `a` coprime to `x`. -/
instance instTopologicalSpace : TopologicalSpace (ArithProgSpace M) where
  IsOpen U := ∀ x ∈ U, ∃ a, M.Mem a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U
  isOpen_univ x _ := ⟨1, M.one_mem, Nat.coprime_one_left _, subset_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨a, ha, hax, has⟩ := hs x hx.1
    obtain ⟨c, hc, hcx, hct⟩ := ht x hx.2
    refine ⟨Nat.lcm a c, M.lcm_mem ha hc,
      Nat.Coprime.coprime_dvd_left (Nat.lcm_dvd_mul a c) (Nat.Coprime.mul_left hax hcx), ?_⟩
    rw [prog_lcm]
    exact inter_subset_inter has hct
  isOpen_sUnion S hS x := by
    rintro ⟨t, ht, hx⟩
    obtain ⟨a, ha, hax, hat⟩ := hS t ht x hx
    exact ⟨a, ha, hax, hat.trans (subset_sUnion_of_mem ht)⟩

theorem isOpen_iff {U : Set (ArithProgSpace M)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ a, M.Mem a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U :=
  Iff.rfl

/-- A basic progression is open. -/
theorem isOpen_prog {a : ℕ} (ha : M.Mem a) {x : ArithProgSpace M} (hx : Nat.Coprime a x.val) :
    IsOpen (prog a x) := fun _ hy ↦
  ⟨a, ha, coprime_of_mem_prog hy hx, (prog_eq_of_mem hy).subset⟩

/-- The basic progressions through `x` form a neighbourhood base at `x`. -/
theorem hasBasis_nhds (x : ArithProgSpace M) :
    (𝓝 x).HasBasis (fun a ↦ M.Mem a ∧ Nat.Coprime a x.val) (prog · x) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨a, ⟨ha, hax⟩, hat⟩ ↦
    mem_of_superset ((isOpen_prog ha hax).mem_nhds (mem_prog_self a x)) hat⟩⟩
  obtain ⟨U, hUt, hU, hxU⟩ := mem_nhds_iff.1 ht
  obtain ⟨a, ha, hax, haU⟩ := hU x hxU
  exact ⟨a, ⟨ha, hax⟩, haU.trans hUt⟩

/-- The space is first countable. -/
instance : FirstCountableTopology (ArithProgSpace M) :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

/-- The space is second countable. -/
instance : SecondCountableTopology (ArithProgSpace M) := inferInstance

/-- Two distinct points lie in disjoint progressions modulo a prime larger than both. -/
instance : T2Space (ArithProgSpace M) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpp⟩ := Nat.exists_infinite_primes (x.val + y.val + 1)
  have hxp : x.val < p := by have := y.val_pos; omega
  have hyp : y.val < p := by have := x.val_pos; omega
  have hcop : ∀ z : ArithProgSpace M, z.val < p → Nat.Coprime p z.val := fun z hz ↦
    (Nat.Prime.coprime_iff_not_dvd hpp).2 fun hd ↦
      absurd (Nat.le_of_dvd z.val_pos hd) (not_le.2 hz)
  refine ⟨prog p x, prog p y, isOpen_prog (M.prime_mem hpp) (hcop x hxp),
    isOpen_prog (M.prime_mem hpp) (hcop y hyp), mem_prog_self _ _, mem_prog_self _ _, ?_⟩
  refine disjoint_left.2 fun z hzx hzy ↦ hxy ?_
  have h : x.val ≡ y.val [MOD p] := (Nat.ModEq.symm hzx).trans hzy
  rw [← val_inj]
  simpa [Nat.ModEq, Nat.mod_eq_of_lt hxp, Nat.mod_eq_of_lt hyp] using h

/-! ### Closures of progressions -/

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : ArithProgSpace M)
    {x : ArithProgSpace M} (hx : a ∣ x.val) : x ∈ closure (prog a b) := by
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).2 fun c ⟨hc, hcx⟩ ↦ ?_
  have hca : Nat.Coprime c a := Nat.Coprime.coprime_dvd_right hx hcx
  obtain ⟨z, hz, hzc, hza⟩ := exists_pos_modEq_modEq (u := x.val) (v := b.val) (M.pos hc) ha
    (by rw [hca.gcd_eq_one]; exact Nat.modEq_one)
  exact ⟨mk z hz, hzc, hza⟩

/-- The closures of any two nonempty open sets meet: both contain a common multiple of the
moduli of basic progressions inside them. -/
theorem closure_inter_closure_nonempty (U V : Set (ArithProgSpace M)) (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty := by
  obtain ⟨x, hx⟩ := hU'
  obtain ⟨y, hy⟩ := hV'
  obtain ⟨a, ha, -, haU⟩ := hU x hx
  obtain ⟨c, hc, -, hcV⟩ := hV y hy
  have hpos : 0 < a * c := Nat.mul_pos (M.pos ha) (M.pos hc)
  exact ⟨mk (a * c) hpos,
    closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) x (by simp)),
    closure_mono hcV (mem_closure_prog_of_dvd (M.pos hc) y (by simp))⟩

/-- The space is preconnected. -/
instance : PreconnectedSpace (ArithProgSpace M) :=
  (preconnectedSpace_and_not_t25_of_closure_inter_closure closure_inter_closure_nonempty).1

/-- The space is not Urysohn: `1` and `2` have no neighbourhoods with disjoint closures. -/
theorem not_t25Space : ¬T25Space (ArithProgSpace M) := fun h ↦ by
  have := (preconnectedSpace_and_not_t25_of_closure_inter_closure
    (closure_inter_closure_nonempty (M := M))).2.2 h
  have h12 := Subsingleton.elim (mk 1 one_pos : ArithProgSpace M) (mk 2 two_pos)
  simpa using congrArg val h12

/-- Every progression through `x` with a positive modulus contains a point other than `x`. -/
theorem exists_ne_mem_prog {a : ℕ} (ha : 0 < a) (x : ArithProgSpace M) :
    ∃ y ∈ prog a x, y ≠ x := by
  refine ⟨mk (x.val + a) (by have := x.val_pos; omega), ?_, fun h ↦ ?_⟩
  · simp [Nat.ModEq]
  · have := congrArg val h
    simp at this
    omega

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (ArithProgSpace M) := by
  rintro ⟨x, hx⟩
  obtain ⟨a, ha, -, hax⟩ := hx x rfl
  obtain ⟨y, hy, hyx⟩ := exists_ne_mem_prog (M.pos ha) x
  exact hyx (hax hy)

end ArithProgSpace

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.AxisChain
section _Consolidated_002

/-!
# A nonseparable Noetherian topology from a chain of subgroups

Declare the blocks and the singletons closed. Also declare closed every left
coset of a subgroup in the chain that contains an entire block. Every countable
set lies in such a coset, so on an uncountable group no countable set is dense.

On each block the topology is cofinite. In a coset, the complement of a basic
neighbourhood is covered by finitely many blocks, points and cosets of strictly
lower levels. Induction gives compactness of every subset. The same descent
shows that the blocks are the minimal infinite irreducible closed subsets.
Thus the homeomorphisms are precisely the left translations.

This file adapts AxisCompact and David R. MacIver's IncidenceTopology. It was
written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.AxisChain

variable {G : Type} [Group G] {D : BlockData G} {α : Type} [LinearOrder α] [WellFoundedLT α]

/-- The underlying group with the chain topology. -/
def Point (_L : BlockChain D α) := G

variable (L : BlockChain D α)

/-- A point indexed by the given group element. -/
abbrev pt (x : G) : Point L := x

/-- Read the group element indexing a point. -/
abbrev val (x : Point L) : G := x

instance [Uncountable G] : Uncountable (Point L) := inferInstanceAs (Uncountable G)

/-- A block of the given system. -/
abbrev block (i : D.blocks) : Set (Point L) := i.val

/-- A left coset at level a. -/
def coset (a : α) (g : G) : Set (Point L) := {x | g⁻¹ * val L x ∈ L.H a}

/-- Closed subbasic sets. Only cosets containing a block are needed. -/
def Piece (P : Set (Point L)) : Prop :=
  P.Finite ∨ (∃ i, P = block L i) ∨
    ∃ a g, P = coset L a g ∧ ∃ i, block L i ⊆ P

/-- A neighbourhood of a point excludes at most finitely many subbasic sets
missing that point. -/
def LocalCover (U : Set (Point L)) : Prop :=
  ∀ x ∈ U, ∃ F : Set (Set (Point L)), F.Finite ∧
    (∀ P ∈ F, Piece L P ∧ x ∉ P) ∧ Uᶜ ⊆ ⋃₀ F

instance : TopologicalSpace (Point L) where
  IsOpen := LocalCover L
  isOpen_univ := by
    intro x _
    exact ⟨∅, finite_empty, by simp, by simp⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨hx, hy⟩
    obtain ⟨F, hf, hF, hs⟩ := hu x hx
    obtain ⟨K, hk, hK, ht⟩ := hv x hy
    refine ⟨F ∪ K, hf.union hk, fun P hp ↦ hp.elim (hF P) (hK P), ?_⟩
    rw [compl_inter, sUnion_union]
    exact union_subset_union hs ht
  isOpen_sUnion S hs := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨F, hf, hF, hsub⟩ := hs U hu x hx
    exact ⟨F, hf, hF, (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hsub⟩

private theorem open_iff {U : Set (Point L)} : IsOpen U ↔ LocalCover L U := Iff.rfl

private theorem closed_piece {P : Set (Point L)} (hp : Piece L P) : IsClosed P := by
  rw [← isOpen_compl_iff, open_iff]
  intro x hx
  refine ⟨{P}, finite_singleton _, ?_, by simp⟩
  rintro _ rfl
  exact ⟨hp, hx⟩

instance : T1Space (Point L) where
  t1 _ := closed_piece L (.inl (finite_singleton _))

private theorem piece_countable {P : Set (Point L)} (hp : Piece L P) : P.Countable := by
  rcases hp with h | ⟨i, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact h.countable
  · exact D.count _ i.property
  · exact (L.count a).preimage (f := fun x : Point L ↦ g⁻¹ * val L x)
      (fun x y he ↦ show val L x = val L y from mul_left_cancel he)

/-- Every proper closed set lies in a countable union of countable sets. -/
theorem closed_countable {A : Set (Point L)} (hc : IsClosed A) (hn : A ≠ univ) :
    A.Countable := by
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hn
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hc.isOpen_compl x hx
  rw [compl_compl] at hs
  exact (hf.countable.sUnion fun P hp ↦ piece_countable L (hF P hp).1).mono hs

private theorem block_inf (i : D.blocks) : (block L i).Infinite := D.inf _ i.property

private theorem block_inter {i j : D.blocks} (h : i ≠ j) :
    (block L i ∩ block L j).Finite :=
  D.inter _ i.property _ j.property fun he ↦ h (Subtype.ext he)

private theorem finite_on_block (i : D.blocks) {P : Set (Point L)} (hp : Piece L P)
    {x : Point L} (hx : x ∈ block L i) (hn : x ∉ P) : (block L i ∩ P).Finite := by
  rcases hp with h | ⟨j, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact h.subset inter_subset_right
  · exact block_inter L (fun he ↦ hn (he ▸ hx))
  · rcases L.trace a g _ i.property with hf | hs
    · exact hf.finite
    · exact (hn (hs hx)).elim

private theorem finite_remainder (i : D.blocks) {U : Set (Point L)} (hu : IsOpen U)
    {x : Point L} (hx : x ∈ block L i) (hxU : x ∈ U) : (block L i \ U).Finite := by
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu x hxU
  have hi : (⋃ P ∈ F, block L i ∩ P).Finite :=
    hf.biUnion fun P hp ↦ finite_on_block L i (hF P hp).1 hx (hF P hp).2
  apply hi.subset
  intro y hy
  obtain ⟨P, hp, hyp⟩ := hs hy.2
  exact mem_iUnion₂.mpr ⟨P, hp, hy.1, hyp⟩

private theorem nested {a b : α} {g k : G} (hab : a ≤ b)
    {z : Point L} (hz : z ∈ coset L a g) (hz' : z ∈ coset L b k) :
    coset L a g ⊆ coset L b k := by
  intro y hy
  have hm := (L.H b).mul_mem (show k⁻¹ * val L z ∈ L.H b from hz')
    (L.mono hab ((L.H a).mul_mem ((L.H a).inv_mem
      (show g⁻¹ * val L z ∈ L.H a from hz)) (show g⁻¹ * val L y ∈ L.H a from hy)))
  change k⁻¹ * val L y ∈ L.H b
  simpa [mul_assoc] using hm

private theorem compact_of_punctures (A : Set (Point L))
    (h : ∀ x ∈ A, ∀ U : Set (Point L), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_in_block {A : Set (Point L)} {i : D.blocks} (hs : A ⊆ block L i) :
    IsCompact A := by
  refine compact_of_punctures L A fun x hx U hu hxU ↦ ?_
  exact ((finite_remainder L i hu (hs hx) hxU).subset (sdiff_subset_sdiff_left hs)).isCompact

private theorem compact_by_pieces (A : Set (Point L))
    (h : ∀ x ∈ A, ∀ P, Piece L P → x ∉ P → ∀ B ⊆ A ∩ P, IsCompact B) :
    IsCompact A := by
  refine compact_of_punctures L A fun x hx U hu hxU ↦ ?_
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu x hxU
  have hsub : A \ U ⊆ ⋃ P ∈ F, P := by
    intro y hy
    obtain ⟨P, hp, hpy⟩ := hs hy.2
    exact mem_iUnion₂.mpr ⟨P, hp, hpy⟩
  rw [← inter_eq_self_of_subset_left hsub, inter_iUnion₂]
  exact hf.isCompact_biUnion fun P hp ↦ h x hx P (hF P hp).1 (hF P hp).2 _
    (inter_subset_inter_left _ sdiff_subset)

private theorem compact_in_coset (a : α) :
    ∀ g : G, ∀ A ⊆ coset L a g, IsCompact A := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro g A hs
    apply compact_by_pieces L
    intro x hx P hp hn B hb
    rcases hp with h | ⟨i, rfl⟩ | ⟨b, k, rfl, _⟩
    · exact (h.subset (hb.trans inter_subset_right)).isCompact
    · exact compact_in_block L (hb.trans inter_subset_right)
    · rcases B.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
      · exact isCompact_empty
      have hlt : b < a := lt_of_not_ge fun hle ↦
        hn (nested L hle (hs (hb hz).1) (hb hz).2 (hs hx))
      exact ih b hlt k B (hb.trans inter_subset_right)

instance : NoetherianSpace (Point L) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_by_pieces L A ?_
  intro x _ P hp _ B hb
  rcases hp with h | ⟨i, rfl⟩ | ⟨a, g, rfl, _⟩
  · exact (h.subset (hb.trans inter_subset_right)).isCompact
  · exact compact_in_block L (hb.trans inter_subset_right)
  · exact compact_in_coset L a g B (hb.trans inter_subset_right)

/-- No infinite Noetherian space is Hausdorff. -/
theorem notT2Y : ¬ T2Space (Point L) := by
  intro ht
  obtain ⟨B, hB⟩ := D.nonempty
  have : Finite (Point L) := NoetherianSpace.finite
  exact block_inf L ⟨B, hB⟩ (Set.toFinite _)

private def mul (a : G) (x : Point L) := pt L (a * val L x)

private theorem piece_mul (a : G) {P : Set (Point L)} (hp : Piece L P) :
    Piece L (mul L a '' P) := by
  rcases hp with h | ⟨i, rfl⟩ | ⟨b, g, rfl, i, hi⟩
  · exact Or.inl (h.image _)
  · exact Or.inr (Or.inl ⟨⟨_, D.left a _ i.property⟩, rfl⟩)
  · refine Or.inr (Or.inr ⟨b, a * g, ?_, ⟨_, D.left a _ i.property⟩, image_mono hi⟩)
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change (a * g)⁻¹ * (a * val L x) ∈ L.H b
      simpa [mul_assoc] using (show g⁻¹ * val L x ∈ L.H b from hx)
    · intro hy
      refine ⟨mul L a⁻¹ y, ?_, mul_inv_cancel_left a (val L y)⟩
      change g⁻¹ * (a⁻¹ * val L y) ∈ L.H b
      simpa [mul_assoc] using (show (a * g)⁻¹ * val L y ∈ L.H b from hy)

/-- Left multiplication respects the closed subbasic sets. -/
theorem cont (a : G) : Continuous (fun x : Point L ↦ pt L (a * val L x)) := by
  change Continuous (mul L a)
  refine continuous_def.mpr fun U hu ↦ (open_iff L).mpr ?_
  intro x hx
  obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hu (mul L a x) hx
  refine ⟨(mul L a⁻¹ '' ·) '' F, hf.image _, ?_, ?_⟩
  · rintro _ ⟨P, hp, rfl⟩
    refine ⟨piece_mul L _ (hF P hp).1, ?_⟩
    rintro ⟨y, hy, rfl⟩
    apply (hF P hp).2
    rwa [show mul L a (mul L a⁻¹ y) = y from mul_inv_cancel_left a (val L y)]
  · intro y hy
    obtain ⟨P, hp, hpy⟩ := hs (show mul L a y ∈ Uᶜ from hy)
    exact ⟨_, mem_image_of_mem _ hp, mul L a y, hpy, inv_mul_cancel_left a (val L y)⟩

/-- Left multiplication acts by homeomorphisms. -/
def leftY (a : G) : Point L ≃ₜ Point L where
  toFun x := pt L (a * val L x)
  invFun x := pt L (a⁻¹ * val L x)
  left_inv x := inv_mul_cancel_left a (val L x)
  right_inv x := mul_inv_cancel_left a (val L x)
  continuous_toFun := cont L _
  continuous_invFun := cont L _

private theorem block_closed (i : D.blocks) : IsClosed (block L i) :=
  closed_piece L (.inr (.inl ⟨i, rfl⟩))

private theorem block_irreducible (i : D.blocks) : IsIrreducible (block L i) := by
  refine ⟨(block_inf L i).nonempty, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  by_contra hn
  apply block_inf L i
  refine ((finite_remainder L i hu hx hx').union
    (finite_remainder L i hv hy hy')).subset ?_
  intro z hz
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ hn ⟨z, hz, h, h'⟩⟩
  exact Or.inl ⟨hz, h⟩

private theorem contains_block {A : Set (Point L)} (hc : IsClosed A) (hn : A ≠ univ)
    (hi : A.Infinite) (hr : IsIrreducible A) : ∃ i, block L i ⊆ A := by
  classical
  by_contra h
  have step (x : Point L) (hx : x ∉ A) :
      ∃ a g, A ⊆ coset L a g ∧ x ∉ coset L a g ∧ ∃ i, block L i ⊆ coset L a g := by
    obtain ⟨F, hf, hF, hs⟩ := (open_iff L).mp hc.isOpen_compl x hx
    rw [compl_compl] at hs
    obtain ⟨P, hp, hsub⟩ := isIrreducible_iff_sUnion_isClosed.mp hr hf.toFinset
      (fun _ hp ↦ closed_piece L (hF _ (hf.mem_toFinset.mp hp)).1)
      (by rwa [hf.coe_toFinset])
    obtain ⟨hP, hxp⟩ := hF P (hf.mem_toFinset.mp hp)
    rcases hP with hfin | ⟨i, rfl⟩ | ⟨a, g, rfl, i, hi⟩
    · exact (hi (hfin.subset hsub)).elim
    · exfalso
      refine h ⟨i, fun y hy ↦ ?_⟩
      by_contra hy'
      have hf := finite_remainder L i hc.isOpen_compl hy hy'
      rw [sdiff_compl] at hf
      exact hi (hf.subset fun z hz ↦ ⟨hsub hz, hz⟩)
    · exact ⟨a, g, hsub, hxp, i, hi⟩
  obtain ⟨x, hx⟩ := nonempty_compl.mpr hn
  obtain ⟨a, g, hs, _, hbloc⟩ := step x hx
  obtain ⟨b, ⟨k, hk, i, hi⟩, hmin⟩ := wellFounded_lt.has_min
    {b | ∃ k, A ⊆ coset L b k ∧ ∃ i, block L i ⊆ coset L b k} ⟨a, g, hs, hbloc⟩
  obtain ⟨z, hz⟩ := hr.1
  have eq : coset L b k ⊆ A := by
    intro y hy
    by_contra hy'
    obtain ⟨c, u, hu, hn, hc⟩ := step y hy'
    have hle : b ≤ c := le_of_not_gt (hmin c ⟨u, hu, hc⟩)
    exact hn (nested L hle (hk hz) (hu hz) hy)
  exact h ⟨i, hi.trans eq⟩

variable [Uncountable G]

instance : PreirreducibleSpace (Point L) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have hU := closed_countable L hu.isClosed_compl (fun h ↦
      (show x ∈ Uᶜ from h.symm ▸ mem_univ x) hx)
    have hV := closed_countable L hv.isClosed_compl (fun h ↦
      (show y ∈ Vᶜ from h.symm ▸ mem_univ y) hy)
    by_contra hn
    apply not_countable_univ (α := Point L)
    refine (hU.union hV).mono fun z _ ↦ ?_
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

/-- Every countable set together with one block fits inside a proper closed coset. -/
theorem notSeparable : ¬ SeparableSpace (Point L) := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨B, hb⟩ := D.nonempty
  obtain ⟨a, hsub⟩ := L.cover (A ∪ B) (ha.union (D.count B hb))
  have he (x : Point L) : x ∈ coset L a 1 ↔ val L x ∈ L.H a := by simp [coset]
  have hc : Piece L (coset L a 1) :=
    .inr (.inr ⟨a, 1, rfl, ⟨B, hb⟩, fun x hx ↦ (he x).mpr (hsub (Or.inr hx))⟩)
  have hs : A ⊆ coset L a 1 := fun x hx ↦ (he x).mpr (hsub (Or.inl hx))
  exact not_countable_univ (α := Point L) ((piece_countable L hc).mono
    fun x _ ↦ closure_minimal hs (closed_piece L hc) (hd x))

private theorem image_block (e : Point L ≃ₜ Point L) (B : Set G) (hB : B ∈ D.blocks) :
    (e.toEquiv : Equiv.Perm G) '' B ∈ D.blocks := by
  let i : D.blocks := ⟨B, hB⟩
  have hc : (e '' block L i).Countable :=
    (show (block L i).Countable from D.count _ hB).image e
  obtain ⟨j, hj⟩ := contains_block L (e.isClosedMap _ (block_closed L i))
    (fun he ↦ not_countable_univ (he ▸ hc)) ((block_inf L i).image e.injective.injOn)
    ((block_irreducible L i).image e e.continuous.continuousOn)
  have eq : e '' block L i = block L j := by
    refine Subset.antisymm ?_ hj
    rintro _ ⟨x, hx, rfl⟩
    by_contra hn
    have hf := finite_remainder L i ((block_closed L j).isOpen_compl.preimage e.continuous) hx hn
    apply block_inf L j
    apply (hf.image e).subset
    intro z hz
    obtain ⟨y, hy, rfl⟩ := hj hz
    exact ⟨y, ⟨hy, fun h ↦ h hz⟩, rfl⟩
  have he : (e.toEquiv : Equiv.Perm G) '' B = j.val := eq
  exact he.symm ▸ j.property

/-- Every homeomorphism preserves the block system, so is a left translation. -/
theorem shiftY (e : Point L ≃ₜ Point L) :
    ∃ a : G, ∀ x, e x = pt L (a * val L x) := by
  let f : Equiv.Perm G := e.toEquiv
  apply D.rigid f
  intro B
  refine ⟨image_block L e B, fun h ↦ ?_⟩
  have hh : f.symm '' (f '' B) ∈ D.blocks := image_block L e.symm _ h
  rwa [Equiv.symm_image_image] at hh

/-- There is a unique translation taking any given point to any other. -/
theorem sharpY : UniquelyHomogeneousSpace (Point L) where
  out x y := by
    let a := val L y * (val L x)⁻¹
    have ha : a * val L x = val L y := inv_mul_cancel_right _ _
    refine ⟨leftY L a, ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := shiftY L f
    have he : b * val L x = val L y := (hb x).symm.trans hf
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

end TopologyByExample.Spaces.Incidence.AxisChain

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.AxisCompact
section _Consolidated_003

/-!
# The compact topology of a translation-invariant block system

As in the incidence topology, each nonempty open set has complement covered
by finitely many blocks. Its trace on a block is empty or cofinite. Every point
belongs to some block, so allowing a finite number of exceptional points in
the covering condition gives the same topology.

Every subset is compact. On an uncountable group the blocks are exactly the
infinite proper irreducible closed subsets. Hence every homeomorphism preserves
the blocks and therefore acts by a translation. Any countably infinite family
of distinct blocks has countable dense union.

This file adapts David R. MacIver’s IncidenceTopology. It was written by
Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.AxisCompact

variable {G : Type} [Group G]

/-- The points of the compact incidence topology. -/
def Point (_D : BlockData G) := G

variable (D : BlockData G)

/-- The point indexed by a group element. -/
abbrev pt (x : G) : Point D := x

/-- The group element indexing a point. -/
abbrev val (x : Point D) : G := x

instance [Uncountable G] : Uncountable (Point D) := inferInstanceAs (Uncountable G)

/-- A distinguished set in the new space. -/
abbrev block (i : D.blocks) : Set (Point D) := i.val

private theorem cover (x : Point D) : ∃ i, x ∈ block D i := by
  obtain ⟨B, hB⟩ := D.nonempty
  obtain ⟨b, hb⟩ := (D.inf B hB).nonempty
  exact ⟨⟨_, D.left (val D x * b⁻¹) B hB⟩, b, hb, inv_mul_cancel_right _ _⟩

private theorem block_inf (i : D.blocks) : (block D i).Infinite := D.inf _ i.property

private theorem block_inter {i j : D.blocks} (h : i ≠ j) :
    (block D i ∩ block D j).Finite :=
  D.inter _ i.property _ j.property fun he ↦ h (Subtype.ext he)

/-- Sets covered by finitely many blocks. -/
def Small (A : Set (Point D)) : Prop :=
  ∃ I : Set D.blocks, I.Finite ∧ A ⊆ ⋃ i ∈ I, block D i

private theorem small_block (i : D.blocks) : Small D (block D i) :=
  ⟨{i}, finite_singleton i, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, rfl, hx⟩⟩

private theorem small_subset {A B : Set (Point D)} (h : Small D A) (hs : B ⊆ A) :
    Small D B := by
  obtain ⟨I, hi, hsub⟩ := h
  exact ⟨I, hi, hs.trans hsub⟩

instance : TopologicalSpace (Point D) where
  IsOpen U := (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite
  isOpen_univ := by
    refine ⟨fun _ ↦ ⟨∅, finite_empty, by simp⟩, ?_⟩
    simp
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      obtain ⟨I, hi, hI⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨J, hj, hJ⟩ := hv.1 ⟨x, hy⟩
      rw [compl_inter]
      exact ⟨I ∪ J, hi.union hj, union_subset
        (hI.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl))
        (hJ.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl))⟩
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (hu.2 i x hx h).union (hv.2 i x hy h)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact small_subset D ((hs U hu).1 ⟨x, hx⟩)
        (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Each block meeting an open set has cofinite trace on it. -/
theorem open_iff {U : Set (Point D)} : IsOpen U ↔ (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite := Iff.rfl

instance : T1Space (Point D) where
  t1 x := by
    obtain ⟨i, hi⟩ := cover D x
    rw [← isOpen_compl_iff, open_iff, compl_compl]
    refine ⟨fun _ ↦ small_subset D (small_block D i) (singleton_subset_iff.mpr hi), ?_⟩
    intro j y hy hj
    rw [sdiff_compl]
    exact (finite_singleton x).subset inter_subset_right

private theorem compact_of_punctures (A : Set (Point D))
    (h : ∀ x ∈ A, ∀ U : Set (Point D), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_small {A : Set (Point D)} (h : Small D A) : IsCompact A := by
  obtain ⟨I, hi, hs⟩ := h
  rw [← inter_eq_self_of_subset_left hs, inter_iUnion₂]
  refine hi.isCompact_biUnion fun i _ ↦ compact_of_punctures D _ ?_
  rintro x ⟨-, hx⟩ U ho hu
  apply Set.Finite.isCompact
  exact (((open_iff D).mp ho).2 i x hu hx).subset fun _ h ↦ ⟨h.1.2, h.2⟩

instance : NoetherianSpace (Point D) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures D A ?_
  intro x _ U ho hu
  exact compact_small D (small_subset D (((open_iff D).mp ho).1 ⟨x, hu⟩) fun _ h ↦ h.2)

/-- No infinite Noetherian space is Hausdorff. -/
theorem notT2Y : ¬ T2Space (Point D) := by
  intro ht
  obtain ⟨B, hB⟩ := D.nonempty
  have : Finite (Point D) := NoetherianSpace.finite
  exact block_inf D ⟨B, hB⟩ (Set.toFinite _)

private theorem small_closed {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    Small D A := by
  simpa only [compl_compl] using
    ((open_iff D).mp hc.isOpen_compl).1 (nonempty_compl.mpr hn)

/-- Every proper closed set is countable. -/
theorem closed_countable {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    A.Countable := by
  obtain ⟨I, hi, hs⟩ := small_closed D hc hn
  exact (hi.countable.biUnion (t := fun i _ ↦ block D i)
    (fun i _ ↦ D.count _ i.property)).mono hs

private def translate (a : G) (i : D.blocks) : D.blocks := ⟨_, D.left a i i.property⟩

/-- Continuity of left multiplication. -/
theorem cont (a : G) : Continuous (fun x : Point D ↦ pt D (a * val D x)) := by
  let f (x : Point D) := pt D (a * val D x)
  have hf : Function.Injective f := by
    intro x y h
    change val D x = val D y
    exact mul_left_cancel (show a * val D x = a * val D y from h)
  rw [continuous_def]
  intro U ho
  rw [open_iff] at ho ⊢
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨I, hi, hs⟩ := ho.1 ⟨f x, hx⟩
    refine ⟨translate D a⁻¹ '' I, hi.image _, fun y hy ↦ ?_⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs (show f y ∈ Uᶜ from hy))
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, a * val D y, hyi,
      inv_mul_cancel_left _ _⟩
  · intro i x hx hx'
    have hz : f x ∈ block D (translate D a i) := ⟨val D x, hx', rfl⟩
    refine ((ho.2 _ _ hx hz).preimage hf.injOn).subset ?_
    intro y hy
    exact ⟨⟨val D y, hy.1, rfl⟩, hy.2⟩

/-- Left multiplication acts by homeomorphisms. -/
def leftY (a : G) : Point D ≃ₜ Point D where
  toFun x := pt D (a * val D x)
  invFun x := pt D (a⁻¹ * val D x)
  left_inv x := inv_mul_cancel_left a (val D x)
  right_inv x := mul_inv_cancel_left a (val D x)
  continuous_toFun := cont D _
  continuous_invFun := cont D _

private theorem block_closed (i : D.blocks) : IsClosed (block D i) := by
  rw [← isOpen_compl_iff, open_iff, compl_compl]
  refine ⟨fun _ ↦ small_block D i, fun j x hx hj ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter D (by rintro rfl; exact hx hj)

private theorem block_irreducible (i : D.blocks) : IsIrreducible (block D i) := by
  refine ⟨(block_inf D i).nonempty, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  by_contra hn
  apply block_inf D i
  refine ((((open_iff D).mp hu).2 i _ hx' hx).union
    (((open_iff D).mp hv).2 i _ hy' hy)).subset ?_
  intro z hz
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ hn ⟨z, hz, h, h'⟩⟩
  exact Or.inl ⟨hz, h⟩

private theorem recognize {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ)
    (hi : A.Infinite) (hr : IsIrreducible A) : ∃ i, A = block D i := by
  classical
  obtain ⟨I, hI, hs⟩ := small_closed D hc hn
  have hf := hI.image (block D)
  obtain ⟨B, hB, hsub⟩ := isIrreducible_iff_sUnion_isClosed.mp hr hf.toFinset
    (by
      intro B hB
      obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
      exact block_closed D i)
    (by rwa [hf.coe_toFinset, sUnion_image])
  obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
  refine ⟨i, Subset.antisymm hsub ?_⟩
  intro x hx
  by_contra ha
  have hfin := ((open_iff D).mp hc.isOpen_compl).2 i x ha hx
  rw [sdiff_compl] at hfin
  exact hi (hfin.subset fun _ h ↦ ⟨hsub h, h⟩)

variable [Uncountable G]

instance : PreirreducibleSpace (Point D) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have hU := closed_countable D hu.isClosed_compl (fun h ↦
      (show x ∈ Uᶜ from h.symm ▸ mem_univ x) hx)
    have hV := closed_countable D hv.isClosed_compl (fun h ↦
      (show y ∈ Vᶜ from h.symm ▸ mem_univ y) hy)
    by_contra hn
    apply not_countable_univ (α := Point D)
    refine (hU.union hV).mono fun z _ ↦ ?_
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

instance : SeparableSpace (Point D) := by
  have hi : Infinite D.blocks := by
    by_contra! hf
    exact not_countable_univ (α := Point D) ((countable_iUnion
      (t := fun i ↦ block D i) (fun i ↦ D.count _ i.property)).mono
        fun x _ ↦ mem_iUnion.mpr (cover D x))
  let f := Infinite.natEmbedding D.blocks
  refine ⟨⋃ n, block D (f n), countable_iUnion (fun n ↦ D.count _ (f n).property),
    dense_iff_inter_open.mpr ?_⟩
  intro U ho hu
  obtain ⟨I, hI, hs⟩ := ((open_iff D).mp ho).1 hu
  obtain ⟨n, hn⟩ := (hI.preimage f.injective.injOn).exists_notMem
  by_contra hh
  apply block_inf D (f n)
  have hfin : (⋃ i ∈ I, block D (f n) ∩ block D i).Finite :=
    hI.biUnion fun i hi ↦ block_inter D (fun he ↦ hn (show f n ∈ I from he.symm ▸ hi))
  apply hfin.subset
  intro x hx
  have hu' : x ∈ Uᶜ := fun h ↦ hh ⟨x, h, mem_iUnion.mpr ⟨n, hx⟩⟩
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hs hu')
  exact mem_iUnion₂.mpr ⟨i, hi, hx, hx'⟩

private theorem image_block (e : Point D ≃ₜ Point D) (B : Set G) (hB : B ∈ D.blocks) :
    (e.toEquiv : Equiv.Perm G) '' B ∈ D.blocks := by
  let i : D.blocks := ⟨B, hB⟩
  have hc : (e '' block D i).Countable :=
    (show (block D i).Countable from D.count _ hB).image e
  obtain ⟨j, hj⟩ := recognize D (e.isClosedMap _ (block_closed D i))
    (fun he ↦ not_countable_univ (he ▸ hc)) ((block_inf D i).image e.injective.injOn)
    ((block_irreducible D i).image e e.continuous.continuousOn)
  have he : (e.toEquiv : Equiv.Perm G) '' B = j.val := hj
  exact he.symm ▸ j.property

/-- Every homeomorphism preserves the block system, so is a left translation. -/
theorem shiftY (e : Point D ≃ₜ Point D) :
    ∃ a : G, ∀ x, e x = pt D (a * val D x) := by
  let f : Equiv.Perm G := e.toEquiv
  apply D.rigid f
  intro B
  refine ⟨image_block D e B, fun h ↦ ?_⟩
  have hh : f.symm '' (f '' B) ∈ D.blocks := image_block D e.symm _ h
  rwa [Equiv.symm_image_image] at hh

/-- There is a unique translation taking any given point to any other. -/
theorem sharpY : UniquelyHomogeneousSpace (Point D) where
  out x y := by
    let a := val D y * (val D x)⁻¹
    have ha : a * val D x = val D y := inv_mul_cancel_right _ _
    refine ⟨leftY D a, ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := shiftY D f
    have he : b * val D x = val D y := (hb x).symm.trans hf
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

end TopologyByExample.Spaces.Incidence.AxisCompact

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CircleTwoOrigins
section _Consolidated_004

/-!
# The circle with two origins

The circle with two origins is the circle with the point `1` replaced by two points: the space
`TopologyByExample.WithOrigins Circle 1 Bool`. It is T₁, compact, second countable, path connected,
locally path connected and a Baire space, but not semiregular, since any neighbourhood of one
origin meets any neighbourhood of the other; and it is not strongly connected. It is the
one-point compactification of the line with two origins.

## Main statements

* `TopologyByExample.CircleTwoOrigins.t1Space`, `.compactSpace`, `.secondCountableTopology`,
  `.pathPreconnectedSpace`, `.locallyPathConnectedSpace`, `.baireSpace`, `.not_semiregularSpace`,
  `.not_stronglyConnectedSpace`: its values.
* `TopologyByExample.CircleTwoOrigins.nonempty_homeomorph_onePoint`: it is the one-point
  compactification of the line with two origins.

## Tags

circle with two origins, non-Hausdorff manifold, one-point compactification

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample

/-- The *circle with two origins*: the circle with the point `1` replaced by two points. -/
abbrev CircleTwoOrigins : Type :=
  WithOrigins Circle 1 Bool

namespace CircleTwoOrigins

open WithOrigins

instance : (𝓝[≠] (1 : Circle)).NeBot :=
  have := Circle.nontrivial
  inferInstance

/-- The circle with two origins is T₁. -/
theorem t1Space : T1Space CircleTwoOrigins :=
  inferInstance

/-- The circle with two origins is compact. -/
theorem compactSpace : CompactSpace CircleTwoOrigins :=
  WithOrigins.compactSpace

/-- The circle with two origins is second countable. -/
theorem secondCountableTopology : SecondCountableTopology CircleTwoOrigins :=
  WithOrigins.secondCountableTopology

/-- The circle with two origins is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace CircleTwoOrigins :=
  have := Circle.nontrivial
  WithOrigins.pathPreconnectedSpace

/-- The circle with two origins is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace CircleTwoOrigins :=
  have := Circle.locallyPathConnectedSpace
  inferInstance

/-- The circle with two origins is a Baire space. -/
theorem baireSpace : BaireSpace CircleTwoOrigins :=
  WithOrigins.baireSpace

/-- The circle with two origins is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace CircleTwoOrigins :=
  WithOrigins.not_semiregularSpace

/-- Any neighbourhood of one origin meets any neighbourhood of the other. -/
theorem inter_nonempty_of_mem_nhds {U V : Set CircleTwoOrigins} (hU : U ∈ 𝓝 (origin false))
    (hV : V ∈ 𝓝 (origin true)) : (U ∩ V).Nonempty :=
  let ⟨_, _, h⟩ := exists_mk_mem_inter hU hV
  ⟨_, h⟩

/-- The circle with two origins is the one-point compactification of the line with two
origins. -/
theorem nonempty_homeomorph_onePoint :
    Nonempty (OnePoint (LineWithOrigins Bool) ≃ₜ CircleTwoOrigins) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let r : Circle ≃ₜ Circle := Homeomorph.mulLeft (e ((0 : ℝ) : OnePoint ℝ))⁻¹
  exact ⟨onePointHomeomorph.trans (WithOrigins.congr (e.trans r) (by simp [r]))⟩

/-- The circle with two origins is not strongly connected: the real part of the projection to the
circle is a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace CircleTwoOrigins := by
  intro ⟨h⟩
  have := h ⟨fun q ↦ ((proj q : Circle) : ℂ).re, by fun_prop⟩ (mk 1 false) (mk (-1) false)
  norm_num at this

end CircleTwoOrigins

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CountableBouquetOfCircles
section _Consolidated_005

/-!
# The countable bouquet of circles

The real line with the integers collapsed to a single point: `ℝ / ℤ` in the sense of collapsing a
subset, not of the quotient group. Each interval `[n, n + 1]` becomes a circle, and the circles
meet only at the collapsed point.

## Main definitions

* `TopologyByExample.CountableBouquet`: the space.

## Main statements

* Instances: `T1Space`, `PerfectlyNormalSpace`, `ParacompactSpace`, `SigmaCompactSpace`,
  `SeparableSpace`, `LocallyPathConnectedSpace`, `PathPreconnectedSpace`, `BaireSpace`.
* `TopologyByExample.CountableBouquet.not_firstCountableTopology`: the space is not first
  countable.
* `TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring`: it is not
  homeomorphic to the Hawaiian earring.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The integers, as a subset of the real line. -/
def integerPoints : Set ℝ := range ((↑) : ℤ → ℝ)

theorem isClosed_integerPoints : IsClosed integerPoints :=
  Int.isClosedEmbedding_coe_real.isClosed_range

theorem interior_integerPoints : interior integerPoints = ∅ :=
  interior_eq_empty_iff_dense_compl.2 ((Set.countable_range _).dense_compl ℝ)

theorem infinite_integerPoints : integerPoints.Infinite :=
  infinite_range_of_injective Int.cast_injective

theorem isDiscrete_integerPoints : IsDiscrete integerPoints := by
  rw [isDiscrete_iff_discreteTopology]
  have e := Int.isClosedEmbedding_coe_real.isEmbedding.toHomeomorph
  exact e.symm.isEmbedding.discreteTopology

/-- The **countable bouquet of circles**: the real line with the integers collapsed to a point. -/
abbrev CountableBouquet : Type := Collapse integerPoints

namespace CountableBouquet

/-- The space is T₁. -/
instance : T1Space CountableBouquet := Collapse.t1Space isClosed_integerPoints

/-- The space is perfectly normal. -/
instance : PerfectlyNormalSpace CountableBouquet :=
  (Collapse.metrizable_collapse isClosed_integerPoints).2.1

/-- The space is paracompact. -/
instance : ParacompactSpace CountableBouquet :=
  (Collapse.metrizable_collapse isClosed_integerPoints).2.2

/-- The space is a Baire space. -/
instance : BaireSpace CountableBouquet :=
  Collapse.baireSpace isClosed_integerPoints interior_integerPoints

/-- The space is σ-compact, as a continuous image of the real line. -/
instance : SigmaCompactSpace CountableBouquet := by
  rw [← isSigmaCompact_univ_iff, ← image_univ_of_surjective Collapse.surjective_mk]
  exact isSigmaCompact_univ.image Collapse.continuous_mk

/-- Any two points are joined by a path, the image of a path in the real line. -/
instance : PathPreconnectedSpace CountableBouquet := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := Collapse.surjective_mk p
  obtain ⟨y, rfl⟩ := Collapse.surjective_mk q
  exact (PathConnectedSpace.joined x y).map Collapse.continuous_mk

/-- The space is not first countable: there is no countable neighbourhood base at the point to
which the integers are collapsed. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology CountableBouquet :=
  Collapse.not_firstCountableTopology isClosed_integerPoints subset_rfl infinite_integerPoints
    isClosed_integerPoints isDiscrete_integerPoints
    (by rw [interior_integerPoints]; exact disjoint_empty _)

/-- The countable bouquet of circles is not homeomorphic to the Hawaiian earring, which is first
countable. -/
theorem not_nonempty_homeomorph_hawaiianEarring :
    ¬Nonempty (CountableBouquet ≃ₜ HawaiianEarring) := by
  rintro ⟨e⟩
  exact not_firstCountableTopology e.isInducing.firstCountableTopology

end CountableBouquet

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.GolombSpace
section _Consolidated_006

/-!
# The Golomb space

The *Golomb space* (the relatively prime integer topology) is the set of positive integers with
the topology whose basic open sets are the progressions `{y | y ≡ b [MOD a]}` with `a` positive
and coprime to `b`. It is `TopologyByExample.ArithProgSpace` for the moduli `golombModuli`, all
positive integers; so it is countable, second countable, Hausdorff, preconnected and not Urysohn,
and has no isolated point (`TopologyByExample.Spaces.ArithmeticProgression`).

## Main statements

* `TopologyByExample.GolombSpace.isRegularOpen_prog`: a basic progression whose modulus is not
  `2` modulo `4` is regular open.
* `TopologyByExample.GolombSpace.instSemiregularSpace`: the space is semiregular.
* `TopologyByExample.GolombSpace.subsingleton_of_isPreconnected`: a preconnected set of odd
  numbers has at most one point.
* `TopologyByExample.GolombSpace.not_locallyConnectedSpace`: the space is not locally connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The moduli of the Golomb space: all positive integers. -/
def golombModuli : ModulusSet where
  Mem a := 0 < a
  pos h := h
  one_mem := one_pos
  lcm_mem ha hb := Nat.lcm_pos ha hb
  prime_mem hp := hp.pos

/-- The Golomb space: the positive integers, with the progressions `{y | y ≡ b [MOD a]}`, `a`
positive and coprime to `b`, as a base. -/
abbrev GolombSpace : Type := ArithProgSpace golombModuli

namespace GolombSpace

open ArithProgSpace

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : GolombSpace) {x : GolombSpace}
    (hx : a ∣ x.val) : x ∈ closure (prog a b) :=
  ArithProgSpace.mem_closure_prog_of_dvd ha b hx

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set GolombSpace) (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty :=
  ArithProgSpace.closure_inter_closure_nonempty U V hU hV hU' hV'

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space GolombSpace := ArithProgSpace.not_t25Space

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint GolombSpace :=
  ArithProgSpace.not_hasIsolatedPoint

/-! ### Semiregularity -/

/-- If a prime `p` divides both `a` and `x`, then `a` has a divisor `q ≥ 3` coprime to every
number coprime to `x`, provided `a` is not `2` modulo `4`: namely `p` if `p` is odd, and `4` if
`p = 2`. -/
theorem exists_dvd_of_prime_dvd {a x p : ℕ} (h4 : a % 4 ≠ 2) (hp : p.Prime) (hpa : p ∣ a)
    (hpx : p ∣ x) : ∃ q, 3 ≤ q ∧ q ∣ a ∧ ∀ c, Nat.Coprime c x → Nat.Coprime c q := by
  have hcp : ∀ c, Nat.Coprime c x → Nat.Coprime c p := fun c hc ↦
    Nat.Coprime.coprime_dvd_right hpx hc
  by_cases h2 : p = 2
  · subst h2
    refine ⟨4, le_refl _ |>.trans' (by norm_num), ?_, fun c hc ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hpa
      have : k % 2 = 0 := by omega
      obtain ⟨j, rfl⟩ := Nat.dvd_of_mod_eq_zero this
      exact ⟨j, by ring⟩
    · simpa using (hcp c hc).pow_right 2
  · exact ⟨p, by have := hp.two_le; omega, hpa, hcp⟩

/-- A basic progression whose modulus `a` is not `2` modulo `4` is regular open. -/
theorem isRegularOpen_prog {a : ℕ} (ha : 0 < a) {b : GolombSpace} (hb : Nat.Coprime a b.val)
    (h4 : a % 4 ≠ 2) : IsRegularOpen (prog a b) := by
  have hopen : IsOpen (prog a b) := isOpen_prog (M := golombModuli) ha hb
  refine (interior_maximal subset_closure hopen).antisymm' fun x hx ↦ ?_
  obtain ⟨c, ⟨hc, hcx⟩, hcs⟩ := (hasBasis_nhds x).mem_iff.1 (mem_interior_iff_mem_nhds.1 hx)
  -- First, `x` is coprime to `a`.
  have hax : Nat.Coprime a x.val := by
    by_contra hnot
    obtain ⟨p, hp, hpa, hpx⟩ := Nat.Prime.not_coprime_iff_dvd.1 hnot
    obtain ⟨q, hq3, hqa, hq⟩ := exists_dvd_of_prime_dvd h4 hp hpa hpx
    have hcq := hq c hcx
    -- A residue modulo `q` coprime to `q` and different from that of `b`.
    obtain ⟨r, hrq, hrb⟩ : ∃ r, Nat.Coprime q r ∧ ¬r ≡ b.val [MOD q] := by
      by_cases h1 : 1 ≡ b.val [MOD q]
      · refine ⟨q - 1, ?_, fun h ↦ ?_⟩
        · exact (Nat.coprime_self_sub_right (by omega)).2 (Nat.coprime_one_right _)
        · have h' := h.trans h1.symm
          rw [Nat.ModEq, Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h'
          omega
      · exact ⟨1, Nat.coprime_one_right _, h1⟩
    obtain ⟨z, hz, hzc, hzq⟩ := exists_pos_modEq_modEq (u := x.val) (v := r) hc
      (by omega : 0 < q) (by rw [hcq.gcd_eq_one]; exact Nat.modEq_one)
    have hzcl : mk z hz ∈ closure (prog a b) := hcs hzc
    have hqz : Nat.Coprime q z := (coprime_iff_of_modEq hzq).2 hrq
    obtain ⟨w, hwq, hwa⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).1 hzcl q
      ⟨(by omega : 0 < q), hqz⟩
    exact hrb ((Nat.ModEq.symm hzq).trans (hwq.symm.trans (hwa.of_dvd hqa)))
  -- Then the neighbourhood `prog a x` meets `prog a b`, so `x ≡ b [MOD a]`.
  obtain ⟨w, hwx, hwb⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).1
    (interior_subset hx) a ⟨ha, hax⟩
  exact (Nat.ModEq.symm hwx).trans hwb

/-- The Golomb space is semiregular: every basic progression contains one with the same point
whose modulus is not `2` modulo `4`, and such progressions are regular open. -/
instance instSemiregularSpace : SemiregularSpace GolombSpace := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_
  intro x u hxu hu
  obtain ⟨a, ⟨ha, hax⟩, hau⟩ := (hasBasis_nhds x).mem_iff.1 (hu.mem_nhds hxu)
  by_cases h4 : a % 4 = 2
  · have h2a : 2 ∣ a := by omega
    have h2x : Nat.Coprime 2 x.val := Nat.Coprime.coprime_dvd_left h2a hax
    have ha' : 0 < 2 * a := by have : 0 < a := ha; omega
    exact ⟨prog (2 * a) x, isRegularOpen_prog ha' (Nat.Coprime.mul_left h2x hax) (by omega),
      mem_prog_self _ _, (prog_subset_prog (dvd_mul_left a 2) x).trans hau⟩
  · exact ⟨prog a x, isRegularOpen_prog ha hax h4, mem_prog_self _ _, hau⟩

/-! ### Local connectedness -/

/-- The point `1`. -/
def one : GolombSpace := mk 1 one_pos

/-- The odd numbers, the basic progression `{y | y ≡ 1 [MOD 2]}`. -/
def odds : Set GolombSpace := prog 2 one

theorem mem_odds {y : GolombSpace} : y ∈ odds ↔ y.val % 2 = 1 := by
  simp [odds, one, Nat.ModEq]

theorem isOpen_odds : IsOpen odds :=
  isOpen_prog (M := golombModuli) two_pos (Nat.coprime_one_right _)

/-- An odd number is coprime to every power of `2`. -/
theorem coprime_two_pow_of_mem_odds {y : GolombSpace} (hy : y ∈ odds) (k : ℕ) :
    Nat.Coprime (2 ^ k) y.val :=
  Nat.Coprime.pow_left k ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 (by
    rw [mem_odds] at hy; omega))

/-- A preconnected set of odd numbers containing `x` lies in each residue class of `x` modulo a
power of `2`. -/
theorem subset_prog_two_pow {s : Set GolombSpace} (hs : IsPreconnected s) (hso : s ⊆ odds)
    {x : GolombSpace} (hx : x ∈ s) (k : ℕ) : s ⊆ prog (2 ^ k) x := by
  have hxo := hso hx
  refine hs.subset_left_of_subset_union (v := odds \ prog (2 ^ k) x)
    (isOpen_prog (M := golombModuli) (Nat.two_pow_pos k) (coprime_two_pow_of_mem_odds hxo k)) ?_
    disjoint_sdiff_right ?_ ⟨x, hx, mem_prog_self _ _⟩
  · intro y ⟨hyo, hyx⟩
    refine ⟨2 ^ (k + 1), Nat.two_pow_pos _, coprime_two_pow_of_mem_odds hyo _, fun z hz ↦ ⟨?_, ?_⟩⟩
    · have hz2 : z.val ≡ y.val [MOD 2] := hz.of_dvd (dvd_pow_self 2 (by omega))
      rw [mem_odds] at hyo ⊢
      rw [Nat.ModEq] at hz2
      omega
    · exact fun hzx ↦ hyx ((hz.of_dvd (pow_dvd_pow 2 (Nat.le_succ k))).symm.trans hzx)
  · intro y hy
    by_cases hyx : y ∈ prog (2 ^ k) x
    · exact Or.inl hyx
    · exact Or.inr ⟨hso hy, hyx⟩

/-- A preconnected set of odd numbers has at most one point: two odd numbers in it are congruent
modulo every power of `2`. -/
theorem subsingleton_of_isPreconnected {s : Set GolombSpace} (hs : IsPreconnected s)
    (hso : s ⊆ odds) : s.Subsingleton := by
  intro x hx y hy
  rw [← val_inj]
  have h := subset_prog_two_pow hs hso hx (x.val + y.val) hy
  rw [mem_prog, Nat.ModEq] at h
  have hx' : x.val < 2 ^ (x.val + y.val) :=
    (Nat.lt_two_pow_self).trans_le (Nat.pow_le_pow_right two_pos (by omega))
  have hy' : y.val < 2 ^ (x.val + y.val) :=
    (Nat.lt_two_pow_self).trans_le (Nat.pow_le_pow_right two_pos (by omega))
  rw [Nat.mod_eq_of_lt hx', Nat.mod_eq_of_lt hy'] at h
  exact h.symm

/-- The Golomb space is not locally connected: the open set of odd numbers contains no connected
open neighbourhood of `1`, since such a neighbourhood would have at least two points. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace GolombSpace := by
  intro h
  obtain ⟨V, hVo, hV, h1V, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h) one odds
      (isOpen_odds.mem_nhds (mem_prog_self _ _))
  obtain ⟨a, ⟨ha, -⟩, haV⟩ := (hasBasis_nhds one).mem_iff.1 (hV.mem_nhds h1V)
  obtain ⟨y, hy, hy1⟩ := exists_ne_mem_prog (M := golombModuli) ha one
  exact hy1 (subsingleton_of_isPreconnected hVc.isPreconnected hVo (haV hy) h1V)

end GolombSpace

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.Gustin
section _Consolidated_007

/-!
# Gustin's sequence space

Even finite words in positive integers form the primary points. An additional point for each
positive integer and each unordered pair of distinct words links the two corresponding branches.
The labels use the prime powers in Steen and Seebach's Example 125.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample
namespace Gustin

/-- The finite words of even length, including the empty word. -/
abbrev Word := {s : List ℕ+ // s.length % 2 = 0}

/-- An unordered pair of distinct primary words. -/
abbrev Pair := {w : Finset Word // w.card = 2}

/-- The empty word. -/
def root : Word := ⟨[], rfl⟩

/-- Append two letters to an even word. -/
def grow (s : Word) (a b : ℕ+) : Word :=
  ⟨s.val ++ [a, b], by simp [List.length_append, s.property]⟩

private def big (k : ℕ) : ℕ+ := ⟨k + 1, by omega⟩

private theorem grow_root_ne (a b : ℕ+) : grow root a b ≠ root := by
  intro h
  have := congrArg Subtype.val h
  simp [grow, root] at this

/-- The unordered pair determined by two distinct words. -/
def pair (s t : Word) (h : s ≠ t) : Pair := ⟨{s, t}, by simp [h]⟩

instance : Infinite Pair := by
  let f (n : ℕ) := pair (grow root (big n) 1) root (grow_root_ne _ _)
  apply Infinite.of_injective f
  intro m n h
  have hm : grow root (big m) 1 ∈ (f n).val := h ▸ Finset.mem_insert_self _ _
  simp only [f, pair, Finset.mem_insert, Finset.mem_singleton] at hm
  rcases hm with he | he
  · have := congrArg Subtype.val he
    have heq : big m = big n := (List.cons.inj this).1
    have hh := congrArg Subtype.val heq
    simpa [big] using hh
  · exact (grow_root_ne _ _ he).elim

/-- Fix a bijection from unordered pairs to the primes. -/
noncomputable def prime : Pair ≃ Nat.Primes := nonempty_equiv_of_countable.some

/-- Satellite indices use zero-based exponents: the represented positive exponent is `n + 1`. -/
abbrev Index := ℕ × Pair

/-- The prime-power label of a satellite point. -/
noncomputable def label (i : Index) : ℕ+ :=
  ⟨(prime i.2).val ^ (i.1 + 1), pow_pos (prime i.2).property.pos _⟩

theorem label_injective : Function.Injective label := by
  rintro ⟨n, s⟩ ⟨m, t⟩ he
  obtain ⟨hp, hn⟩ := (prime s).property.pow_inj (prime t).property (congrArg Subtype.val he)
  exact Prod.ext hn (prime.injective (Subtype.ext hp))

private theorem le_label (n : ℕ) (p : Pair) : n ≤ (label (n, p)).val := by
  exact (Nat.le_succ n).trans (Nat.lt_pow_self (n := n + 1) (prime p).property.one_lt).le

end Gustin

/-- Gustin's sequence space, comprising word points and satellite points. -/
def Gustin := Sum Gustin.Word Gustin.Index

namespace Gustin

/-- A point represented by a word. -/
abbrev word (s : Word) : Gustin := Sum.inl s

/-- A point represented by a positive exponent and an unordered pair of words. -/
abbrev satellite (i : Index) : Gustin := Sum.inr i

instance : Countable Gustin := inferInstanceAs (Countable (Sum Word Index))

instance : Nontrivial Gustin :=
  ⟨⟨word (grow root 1 1), word root, fun h ↦ grow_root_ne _ _ (Sum.inl.inj h)⟩⟩

/-- The word at which each branch of a basic neighbourhood starts. -/
noncomputable def trunks : Gustin → Finset (List ℕ+)
  | .inl s => {s.val}
  | .inr i => i.2.val.image fun s ↦ s.val ++ [label i]

/-- Extension of a finite word by letters at least the given threshold. -/
def Extends (s : List ℕ+) (k : ℕ) (t : List ℕ+) : Prop :=
  ∃ r : List ℕ+, t = s ++ r ∧ ∀ a ∈ r, k ≤ a.val

private theorem extends_refl (s : List ℕ+) (k : ℕ) : Extends s k s := ⟨[], by simp⟩

private theorem Extends.mono {s t : List ℕ+} {k l : ℕ} (h : Extends s l t) (hkl : k ≤ l) :
    Extends s k t := by
  obtain ⟨r, hr, h⟩ := h
  exact ⟨r, hr, fun a ha ↦ hkl.trans (h a ha)⟩

private theorem Extends.trans {s t u : List ℕ+} {k : ℕ}
    (h : Extends s k t) (h' : Extends t k u) : Extends s k u := by
  obtain ⟨r, rfl, hr⟩ := h
  obtain ⟨v, rfl, hv⟩ := h'
  exact ⟨r ++ v, List.append_assoc .., fun a ha ↦ (List.mem_append.mp ha).elim (hr a) (hv a)⟩

/-- A basic neighbourhood consists of all primary extensions of one of the trunks, together
with the centre when it is a satellite. -/
noncomputable def basic (x : Gustin) (k : ℕ) : Set Gustin := {y |
  match (y : Sum Word Index) with
  | .inl s => ∃ t ∈ trunks x, Extends t k s.val
  | .inr i => satellite i = x}

private theorem word_mem {p : Gustin} {k : ℕ} {s : Word} :
    word s ∈ basic p k ↔ ∃ t ∈ trunks p, Extends t k s.val := Iff.rfl

private theorem word_word {s t : Word} {k : ℕ} :
    word t ∈ basic (word s) k ↔ Extends s.val k t.val := by simp [word_mem, trunks]

private theorem mem_basic (x : Gustin) (k : ℕ) : x ∈ basic x k := by
  cases x with
  | inl s => exact word_word.mpr (extends_refl ..)
  | inr i => rfl

private theorem basic_anti (x : Gustin) {k l : ℕ} (hkl : k ≤ l) : basic x l ⊆ basic x k := by
  rintro (s | i) h
  · obtain ⟨t, ht, he⟩ := word_mem.mp h
    exact word_mem.mpr ⟨t, ht, he.mono hkl⟩
  · exact h

instance : TopologicalSpace Gustin where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨k, hk⟩ := hu x hx.1
    obtain ⟨l, hl⟩ := hv x hx.2
    exact ⟨max k l, fun y hy ↦ ⟨hk (basic_anti _ (le_max_left _ _) hy),
      hl (basic_anti _ (le_max_right _ _) hy)⟩⟩
  isOpen_sUnion T hT x := by
    rintro ⟨U, hu, hx⟩
    obtain ⟨k, hk⟩ := hT U hu x hx
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

/-- The basic neighbourhoods are open. -/
theorem isOpen_basic (x : Gustin) (k : ℕ) : IsOpen (basic x k) := by
  rintro (s | i) h
  · obtain ⟨t, ht, he⟩ := word_mem.mp h
    refine ⟨k, ?_⟩
    rintro (u | j) hu
    · exact word_mem.mpr ⟨t, ht, he.trans (word_word.mp hu)⟩
    · cases (show satellite j = word s from hu)
  · exact ⟨k, (show satellite i = x from h) ▸ subset_rfl⟩

/-- The thresholds give a countable neighbourhood base at every point. -/
theorem nhds_basis (x : Gustin) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun V ↦ ⟨fun h ↦ ?_, fun ⟨k, _, hk⟩ ↦
    mem_of_superset ((isOpen_basic x k).mem_nhds (mem_basic x k)) hk⟩⟩
  obtain ⟨U, hUV, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk⟩ := ho x hx
  exact ⟨k, trivial, hk.trans hUV⟩

instance : FirstCountableTopology Gustin := ⟨fun x ↦ (nhds_basis x).isCountablyGenerated⟩

private theorem word_ne_trunk (s t : Word) (a : ℕ+) : s.val ≠ t.val ++ [a] := by
  intro he
  have hl := congrArg List.length he
  simp only [List.length_append, List.length_singleton] at hl
  have hs := s.property
  have ht := t.property
  omega

private theorem eq_of_trunk {x y : Gustin} {t : List ℕ+} (hx : t ∈ trunks x) (hy : t ∈ trunks y) :
    x = y := by
  cases x with
  | inl s =>
    obtain rfl : t = s.val := Finset.mem_singleton.mp hx
    cases y with
    | inl u => exact congrArg word (Subtype.ext (Finset.mem_singleton.mp hy))
    | inr j =>
      obtain ⟨v, -, he⟩ := Finset.mem_image.mp hy
      exact (word_ne_trunk s v _ he.symm).elim
  | inr i =>
    obtain ⟨w, -, rfl⟩ := Finset.mem_image.mp hx
    cases y with
    | inl u =>
      exact (word_ne_trunk u w _ (Finset.mem_singleton.mp hy).symm).elim
    | inr j =>
      obtain ⟨v, -, he⟩ := Finset.mem_image.mp hy
      have hlast := congrArg List.getLast? he
      exact congrArg satellite (label_injective (by simpa using hlast.symm))

private noncomputable def trunkBound (x : Gustin) : ℕ :=
  (trunks x).sup fun t ↦ t.toFinset.sup (fun a ↦ a.val)

private theorem le_trunkBound {x : Gustin} {t : List ℕ+} (ht : t ∈ trunks x) {a : ℕ+}
    (ha : a ∈ t) : a.val ≤ trunkBound x :=
  (Finset.le_sup (f := fun b : ℕ+ ↦ b.val) (List.mem_toFinset.mpr ha)).trans
    (Finset.le_sup (f := fun t : List ℕ+ ↦ t.toFinset.sup (fun b ↦ b.val)) ht)

private theorem filter_extensions {s t : List ℕ+} {k : ℕ} (h : Extends s k t)
    (hs : ∀ a ∈ s, a.val < k) : t.filter (fun a ↦ decide (a.val < k)) = s := by
  obtain ⟨r, rfl, hr⟩ := h
  rw [List.filter_append, List.filter_eq_self.mpr (fun a ha ↦ by simpa using hs a ha),
    List.filter_eq_nil_iff.mpr (fun a ha ↦ by simpa using (hr a ha).not_gt), List.append_nil]

instance : T2Space Gustin := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let k := max (trunkBound x) (trunkBound y) + 1
  refine ⟨basic x k, basic y k, isOpen_basic x k, isOpen_basic y k, mem_basic x k,
    mem_basic y k, disjoint_left.mpr ?_⟩
  rintro (w | i) hx hy
  · obtain ⟨s, hs, hws⟩ := word_mem.mp hx
    obtain ⟨t, ht, hwt⟩ := word_mem.mp hy
    have e₁ := filter_extensions hws (fun _ h ↦
      Nat.lt_succ_of_le ((le_trunkBound hs h).trans (le_max_left _ _)))
    have e₂ := filter_extensions hwt (fun _ h ↦
      Nat.lt_succ_of_le ((le_trunkBound ht h).trans (le_max_right _ _)))
    exact hxy (eq_of_trunk hs ((e₁.symm.trans e₂) ▸ ht))
  · exact hxy ((show satellite i = x from hx).symm.trans hy)

private theorem grow_mem {s : Word} {a b : ℕ+} {k : ℕ} (ha : k ≤ a.val) (hb : k ≤ b.val) :
    word (grow s a b) ∈ basic (word s) k := by
  apply word_word.mpr
  exact ⟨[a, b], rfl, by simpa using And.intro ha hb⟩

private theorem grow_mem_satellite {s : Word} {i : Index} (hs : s ∈ i.2.val)
    {a : ℕ+} {k : ℕ} (ha : k ≤ a.val) : word (grow s (label i) a) ∈ basic (satellite i) k := by
  apply word_mem.mpr
  exact ⟨_, Finset.mem_image_of_mem _ hs, [a], by simp [grow, List.append_assoc], by simpa⟩

private theorem satellite_mem_closure {s : Word} {i : Index} {k : ℕ}
    (hs : s ∈ i.2.val) (hi : k ≤ (label i).val) : satellite i ∈ closure (basic (word s) k) := by
  refine (mem_closure_iff_nhds_basis (nhds_basis _)).mpr fun j _ ↦ ?_
  let a := big (max k j)
  have ha : max k j ≤ a.val := Nat.le_succ _
  exact ⟨word (grow s (label i) a), grow_mem hi ((le_max_left _ _).trans ha),
    grow_mem_satellite hs ((le_max_right _ _).trans ha)⟩

private theorem exists_word {U : Set Gustin} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ s : Word, word s ∈ U := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | inl s => exact ⟨s, hx⟩
  | inr i =>
    obtain ⟨k, hk⟩ := ho _ hx
    obtain ⟨s, hs⟩ := Finset.card_pos.mp (i.2.property ▸ (by decide : 0 < 2))
    exact ⟨_, hk (grow_mem_satellite (a := big k) hs (Nat.le_succ k))⟩

/-- A region consists of the specified word points and every satellite whose endpoints both
belong to those words. -/
def region (S : Set Word) : Set Gustin := {x |
  match (x : Sum Word Index) with
  | .inl s => s ∈ S
  | .inr i => ∀ w ∈ i.2.val, w ∈ S}

private theorem closures_meet_in_region {S : Set Word} {U V : Set Gustin}
    (hu : IsOpen U) (hv : IsOpen V) (hU : U.Nonempty) (hV : V.Nonempty)
    (hUS : U ⊆ region S) (hVS : V ⊆ region S) :
    ∃ z ∈ region S, z ∈ closure U ∩ closure V := by
  obtain ⟨s, hs⟩ := exists_word hu hU
  obtain ⟨t, ht⟩ := exists_word hv hV
  by_cases he : s = t
  · subst t
    exact ⟨_, hUS hs, subset_closure hs, subset_closure ht⟩
  let w := pair s t he
  obtain ⟨k, hk⟩ := hu _ hs
  obtain ⟨l, hl⟩ := hv _ ht
  let i : Index := (max k l, w)
  have hws : s ∈ i.2.val := Finset.mem_insert_self _ _
  have hwt : t ∈ i.2.val := Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  have hR : satellite i ∈ region S := by
    intro r hr
    rcases (show r = s ∨ r = t by simpa [i, w, pair] using hr) with rfl | rfl
    · exact hUS hs
    · exact hVS ht
  exact ⟨_, hR, closure_mono hk (satellite_mem_closure hws ((le_max_left _ _).trans
    (le_label _ _))), closure_mono hl (satellite_mem_closure hwt ((le_max_right _ _).trans
    (le_label _ _)))⟩

/-- The closures of any two nonempty opens intersect. -/
theorem closure_inter_closure_nonempty (U V : Set Gustin) (hu : IsOpen U) (hv : IsOpen V)
    (hU : U.Nonempty) (hV : V.Nonempty) : (closure U ∩ closure V).Nonempty := by
  have h : region univ = univ := eq_univ_of_forall fun x ↦ by
    cases x with
    | inl _ => trivial
    | inr _ => exact fun _ _ ↦ trivial
  obtain ⟨z, -, hz⟩ := closures_meet_in_region hu hv hU hV (h ▸ subset_univ U) (h ▸ subset_univ V)
  exact ⟨z, hz⟩

instance : PreconnectedSpace Gustin :=
  preconnectedSpace_of_closure_inter_closure closure_inter_closure_nonempty

/-- No point is isolated, since the space is nontrivial, connected and T₁. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Gustin := by
  rintro ⟨x, hx⟩
  exact (preconnectedSpace_iff_clopen.mp inferInstance {x} ⟨isClosed_singleton, hx⟩).elim
    (singleton_nonempty x).ne_empty (singleton_ne_univ x)

/-- Distinct points cannot have neighbourhoods with disjoint closures. -/
theorem not_t25 : ¬ T25Space Gustin := by
  intro h
  have hs := (preconnectedSpace_and_not_t25_of_closure_inter_closure
    closure_inter_closure_nonempty).2.2 h
  exact (not_nontrivial_iff_subsingleton.mpr hs) inferInstance

private theorem isPreconnected_region {S : Set Word} (ho : IsOpen (region S)) :
    IsPreconnected (region S) := by
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_of_closure_inter_closure
  intro U V hu hv hU hV
  have hom := ho.isOpenEmbedding_subtypeVal.isOpenMap
  obtain ⟨z, hz, hzu, hzv⟩ := closures_meet_in_region (hom _ hu) (hom _ hv)
    (hU.image Subtype.val) (hV.image Subtype.val) (Subtype.coe_image_subset _ _)
    (Subtype.coe_image_subset _ _)
  exact ⟨⟨z, hz⟩, by simpa [closure_subtype] using hzu, by simpa [closure_subtype] using hzv⟩

private def starts (a : ℕ+) : Set Word := {s | ∃ r, s.val = a :: r}

private theorem isOpen_region_starts (a : ℕ+) : IsOpen (region (starts a)) := by
  rintro (s | i) h
  · obtain ⟨r, hr⟩ := h
    refine ⟨0, ?_⟩
    rintro (t | j) ht
    · obtain ⟨u, hu, -⟩ := word_word.mp ht
      exact ⟨r ++ u, by rw [hu, hr, List.cons_append]⟩
    · cases (show satellite j = word s from ht)
  · refine ⟨0, ?_⟩
    rintro (t | j) ht
    · obtain ⟨_, htr, u, hu, -⟩ := word_mem.mp ht
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp htr
      obtain ⟨r, hr⟩ := h v hv
      exact ⟨r ++ [label i] ++ u, by simp [hu, hr]⟩
    · rw [show j = i from Sum.inr.inj ht]
      exact h

private theorem region_starts_not_subsingleton (a : ℕ+) : ¬ (region (starts a)).Subsingleton := by
  intro h
  have hx : word (grow root a 1) ∈ region (starts a) := ⟨_, rfl⟩
  have hy : word (grow root a 2) ∈ region (starts a) := ⟨_, rfl⟩
  have he := congrArg Subtype.val (Sum.inl.inj (h hx hy))
  have h' : (1 : ℕ+) = 2 := (List.cons.inj (List.cons.inj he).2).1
  exact (by decide : (1 : ℕ+) ≠ 2) h'

/-- The regions with first letters 1 and 2 are disjoint nondegenerate connected sets. -/
theorem not_biconnected : ¬ BiconnectedSpace Gustin := by
  intro _
  have hd : Disjoint (region (starts 1)) (region (starts 2)) := by
    have disj {s : Word} (h : s ∈ starts 1) (h' : s ∈ starts 2) : False := by
      obtain ⟨_, hr⟩ := h
      obtain ⟨_, ht⟩ := h'
      exact (by decide : (1 : ℕ+) ≠ 2) (List.cons.inj (hr.symm.trans ht)).1
    apply disjoint_left.mpr
    rintro (s | i) hx hy
    · exact disj hx hy
    · obtain ⟨s, hs⟩ := Finset.card_pos.mp (i.2.property ▸ (by decide : 0 < 2))
      exact disj (hx s hs) (hy s hs)
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (isPreconnected_region (isOpen_region_starts 1))
    (isPreconnected_region (isOpen_region_starts 2)) hd).elim
    (region_starts_not_subsingleton 1) (region_starts_not_subsingleton 2)

private theorem isOpen_words {S : Set Word}
    (hS : ∀ s ∈ S, ∃ k, ∀ t : Word, Extends s.val k t.val → t ∈ S) : IsOpen (word '' S) := by
  rintro _ ⟨s, hs, rfl⟩
  obtain ⟨k, hk⟩ := hS s hs
  refine ⟨k, ?_⟩
  rintro (t | i) ht
  · exact ⟨t, hk t (word_word.mp ht), rfl⟩
  · cases (show satellite i = word s from ht)

private theorem open_primary : IsOpen (range word) := by
  rw [← image_univ]
  exact isOpen_words (fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩)

private theorem root_mem : word root ∈ range word := mem_range_self root

/-- No connected open neighbourhood of the empty word fits inside the open primary part. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace Gustin := by
  intro hlc
  obtain ⟨V, hVsub, hVopen, hVroot, hVconn⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hlc) (word root) (range word)
      (open_primary.mem_nhds root_mem)
  obtain ⟨k, hk⟩ := hVopen _ hVroot
  let a := big k
  let S : Set Word := {s | a ∈ s.val}
  have ho : IsOpen (word '' S) := isOpen_words fun s hs ↦ ⟨0, by
    rintro t ⟨r, hr, -⟩
    change a ∈ t.val
    rw [hr]
    exact List.mem_append_left r hs⟩
  have hc : IsOpen (word '' Sᶜ) := isOpen_words fun s hs ↦ ⟨a.val + 1, by
    rintro t ⟨r, hr, hb⟩ h
    exact (List.mem_append.mp (hr ▸ (show a ∈ t.val from h))).elim hs
      (fun ha ↦ (Nat.lt_succ_self _).not_ge (hb a ha))⟩
  have hsub : V ⊆ word '' S ∪ word '' Sᶜ := by
    intro x hx
    obtain ⟨s, rfl⟩ := hVsub hx
    by_cases hs : s ∈ S
    · exact Or.inl ⟨_, hs, rfl⟩
    · exact Or.inr ⟨_, hs, rfl⟩
  have hwa : word (grow root a a) ∈ V := hk (grow_mem (a := a) (b := a)
    (Nat.le_succ _) (Nat.le_succ _))
  obtain ⟨_, -, ⟨s, hs, rfl⟩, t, ht, he⟩ := hVconn.isPreconnected _ _ ho hc hsub
    ⟨_, hwa, _, by simp [S, grow, root], rfl⟩ ⟨_, hVroot, _, by simp [S, root], rfl⟩
  exact ht (Sum.inl.inj he ▸ hs)

/-- The interior of the closure of any neighbourhood of the empty word contains a satellite. -/
theorem not_semiregular : ¬ SemiregularSpace Gustin := by
  intro h
  obtain ⟨U, hreg, hroot, hU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open root_mem open_primary
  obtain ⟨k, hk⟩ := h.isTopologicalBasis.isOpen hreg (word root) hroot
  let a := big k
  let t := grow root a a
  let p := pair t root (grow_root_ne a a)
  let i : Index := (k, p)
  have hi : k ≤ (label i).val := le_label k p
  have hs : root ∈ i.2.val := Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  have hinc : basic (satellite i) k ⊆ closure U := by
    rintro (w | j) hw
    · obtain ⟨_, htr, r, hr, hb⟩ := word_mem.mp hw
      obtain ⟨s, hsp, rfl⟩ := Finset.mem_image.mp htr
      have hsw : Extends s.val k w.val := by
        refine ⟨label i :: r, by simpa [List.append_assoc] using hr, ?_⟩
        intro b hmem
        rcases List.mem_cons.mp hmem with rfl | hmem
        · exact hi
        · exact hb b hmem
      have hsm : word s ∈ basic (word root) k := by
        rcases (show s = t ∨ s = root by simpa [i, p, pair] using hsp) with rfl | rfl
        · exact grow_mem (a := a) (b := a) (Nat.le_succ _) (Nat.le_succ _)
        · exact mem_basic _ _
      exact subset_closure (hk (word_word.mpr ((word_word.mp hsm).trans hsw)))
    · rw [show j = i from Sum.inr.inj hw]
      exact closure_mono hk (satellite_mem_closure hs hi)
  have hmem := mem_interior_iff_mem_nhds.mpr
    ((nhds_basis _).mem_of_superset (i := k) trivial hinc)
  have hsat : satellite i ∈ U := (show interior (closure U) = U from hreg) ▸ hmem
  obtain ⟨s, he⟩ := hU hsat
  cases he

end Gustin
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.IncidenceEmbed
section _Consolidated_008

/-!
# The ambient product of countably many incidence spaces

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

variable (M : ℕ → Model)

/-- The ambient product, with the product topology. -/
abbrev E := ∀ i, (M i).X

/-- Read the coordinates of a finitely supported tuple as points of the incidence spaces. -/
def embed (x : Axes.GroupOf M) : E M := fun i ↦ ⟨x.val i⟩

/-- The ambient coordinates determine the group element. -/
theorem embed_injective : Function.Injective (embed M) := by
  intro x y he
  exact Subtype.ext (funext fun i ↦ congrArg Point.val (congrFun he i))

end TopologyByExample.Spaces.Incidence.BoundedAxes

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.IndiscretePair
section _Consolidated_009

/-!
# The two-point indiscrete space

The two-point indiscrete space is `WithTopology Bool ⊤`: the two-point type `Bool` with the
indiscrete topology, whose only open sets are `∅` and the whole space. Mathlib provides the type
synonym and its `IndiscreteTopology` instance.

Its two points have the same neighbourhoods, so they are inseparable and the space is not T₀.
On the other hand every indiscrete space is perfectly normal, since its only closed sets are `∅`
and the whole space, which are open (hence $G_\delta$), and of any two disjoint closed sets one is
empty. So it is also completely normal, normal, completely regular and regular, by Mathlib's
instances. Being finite, it is compact and second countable.

## Main statements

* `TopologyByExample.IndiscretePair.perfectlyNormalSpace`: the space is perfectly normal, by the
  general instance `TopologyByExample.IndiscreteTopology.perfectlyNormalSpace`.
* `TopologyByExample.IndiscretePair.not_subsingleton`: the space has two distinct points.
* `TopologyByExample.IndiscretePair.not_t0Space`: the two-point indiscrete space is not T₀.
* `TopologyByExample.IndiscretePair.continuous`,
  `TopologyByExample.IndiscretePair.tendsto`: every map into the space is continuous, and every
  filter (so every sequence) converges to every point.
* `TopologyByExample.IndiscretePair.isOpen_iff`: the open sets are `∅` and the whole space.

## Tags

indiscrete topology, trivial topology, counterexample, T₀, perfectly normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace IndiscretePair

/-- The two-point indiscrete space has two distinct points. -/
theorem not_subsingleton : ¬Subsingleton (WithTopology Bool ⊤) :=
  _root_.not_subsingleton _

/-- The two-point indiscrete space is not T₀. -/
theorem not_t0Space : ¬T0Space (WithTopology Bool ⊤) :=
  IndiscreteTopology.not_t0Space

/-- The two-point indiscrete space is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (WithTopology Bool ⊤) := inferInstance

/-- The only open subsets of the two-point indiscrete space are `∅` and the whole space. -/
theorem isOpen_iff (U : Set (WithTopology Bool ⊤)) : IsOpen U ↔ U = ∅ ∨ U = univ :=
  IndiscreteTopology.isOpen_iff U

/-- Every map from a topological space into the two-point indiscrete space is continuous. -/
theorem continuous {Y : Type*} [TopologicalSpace Y] (f : Y → WithTopology Bool ⊤) :
    Continuous f :=
  continuous_of_indiscreteTopology

/-- Every map into the two-point indiscrete space tends to every point, along any filter: in
particular every sequence converges to both points. -/
theorem tendsto {ι : Type*} (l : Filter ι) (f : ι → WithTopology Bool ⊤)
    (x : WithTopology Bool ⊤) : Tendsto f l (𝓝 x) := by
  rw [IndiscreteTopology.nhds_eq]
  exact tendsto_top

/-- The two-point indiscrete space is connected. -/
instance connectedSpace : ConnectedSpace (WithTopology Bool ⊤) where
  toNonempty := inferInstance

end IndiscretePair

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.KirchSpace
section _Consolidated_010

/-!
# The Kirch space

The *Kirch space* (the prime integer topology) is the set of positive integers with the topology
generated by the progressions `{y | y ≡ b [MOD p]}` with `p` prime not dividing `b`. Its basic open
sets are the progressions `{y | y ≡ b [MOD a]}` with `a` squarefree and coprime to `b`. It is
`TopologyByExample.ArithProgSpace` for the moduli `kirchModuli`, the squarefree positive integers;
so it is countable, second countable, Hausdorff, preconnected and not Urysohn, and has no isolated
point (`TopologyByExample.Spaces.ArithmeticProgression`).

## Main statements

* `TopologyByExample.KirchSpace.topology_eq_generateFrom`: the topology is generated by the
  progressions modulo primes.
* `TopologyByExample.KirchSpace.isPreconnected_prog`: every progression with a squarefree
  modulus, in particular every basic one, is preconnected (Kirch's theorem).
* `TopologyByExample.KirchSpace.instLocallyConnectedSpace`: the space is locally connected.
* `TopologyByExample.KirchSpace.not_semiregularSpace`: the space is not semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The least common multiple of two squarefree numbers is squarefree. -/
theorem squarefree_lcm {a b : ℕ} (ha : Squarefree a) (hb : Squarefree b) :
    Squarefree (Nat.lcm a b) := by
  rw [Nat.squarefree_iff_factorization_le_one (Nat.lcm_ne_zero ha.ne_zero hb.ne_zero),
    Nat.factorization_lcm ha.ne_zero hb.ne_zero]
  intro p
  simp only [Finsupp.sup_apply, sup_le_iff]
  exact ⟨(Nat.squarefree_iff_factorization_le_one ha.ne_zero).1 ha p,
    (Nat.squarefree_iff_factorization_le_one hb.ne_zero).1 hb p⟩

/-- For squarefree `m`, the part `m / gcd m a` of `m` is coprime to `a`. -/
theorem coprime_div_gcd_of_squarefree {m : ℕ} (hm : Squarefree m) (a : ℕ) :
    Nat.Coprime (m / Nat.gcd m a) a := by
  refine Nat.coprime_of_dvd fun p hp hpc hpa ↦ ?_
  have hg : Nat.gcd m a ∣ m := Nat.gcd_dvd_left m a
  have hpm : p ∣ m := hpc.trans (Nat.div_dvd_of_dvd hg)
  have hpg : p ∣ Nat.gcd m a := Nat.dvd_gcd hpm hpa
  have : p * p ∣ m := by
    have h := Nat.mul_dvd_mul hpg hpc
    rwa [Nat.mul_div_cancel' hg] at h
  exact (Nat.squarefree_iff_prime_squarefree.1 hm p hp) this

/-- The moduli of the Kirch space: the squarefree positive integers. -/
def kirchModuli : ModulusSet where
  Mem := Squarefree
  pos h := Nat.pos_of_ne_zero h.ne_zero
  one_mem := squarefree_one
  lcm_mem := squarefree_lcm
  prime_mem hp := hp.prime.squarefree

/-- The Kirch space: the positive integers, with the progressions `{y | y ≡ b [MOD a]}`, `a`
squarefree and coprime to `b`, as a base. -/
abbrev KirchSpace : Type := ArithProgSpace kirchModuli

namespace KirchSpace

open ArithProgSpace

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : KirchSpace) {x : KirchSpace}
    (hx : a ∣ x.val) : x ∈ closure (prog a b) :=
  ArithProgSpace.mem_closure_prog_of_dvd ha b hx

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set KirchSpace) (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty :=
  ArithProgSpace.closure_inter_closure_nonempty U V hU hV hU' hV'

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space KirchSpace := ArithProgSpace.not_t25Space

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint KirchSpace :=
  ArithProgSpace.not_hasIsolatedPoint

/-! ### The prime subbasis -/

/-- For squarefree `a`, two numbers are congruent modulo `a` if and only if they are congruent
modulo every prime factor of `a`. -/
theorem modEq_iff_forall_primeFactors {a y x : ℕ} (ha : Squarefree a) :
    y ≡ x [MOD a] ↔ ∀ p ∈ a.primeFactors, y ≡ x [MOD p] := by
  refine ⟨fun h p hp ↦ h.of_dvd (Nat.dvd_of_mem_primeFactors hp), fun h ↦ ?_⟩
  simp only [Nat.modEq_iff_dvd] at h ⊢
  have hprod : ((∏ p ∈ a.primeFactors, p : ℕ) : ℤ) ∣ (x : ℤ) - y := by
    push_cast
    refine Finset.prod_dvd_of_coprime (fun p hp q hq hpq ↦ ?_) h
    exact Nat.isCoprime_iff_coprime.2 ((Nat.coprime_primes (Nat.prime_of_mem_primeFactors hp)
      (Nat.prime_of_mem_primeFactors hq)).2 hpq)
  rwa [Nat.prod_primeFactors_of_squarefree ha] at hprod

/-- A basic progression is the intersection of the progressions modulo the prime factors of its
modulus. -/
theorem prog_eq_biInter {a : ℕ} (ha : Squarefree a) (x : KirchSpace) :
    prog a x = ⋂ p ∈ a.primeFactors, prog p x := by
  ext y
  simp only [mem_prog, mem_iInter]
  exact modEq_iff_forall_primeFactors ha

/-- The topology of the Kirch space is generated by the progressions `prog p b` with `p` a prime
not dividing `b`. -/
theorem topology_eq_generateFrom :
    (inferInstance : TopologicalSpace KirchSpace) =
      generateFrom {s | ∃ p, ∃ b : KirchSpace, p.Prime ∧ ¬p ∣ b.val ∧ s = prog p b} := by
  refine le_antisymm (le_generateFrom ?_) ?_
  · rintro _ ⟨p, b, hp, hpb, rfl⟩
    exact isOpen_prog (M := kirchModuli) hp.prime.squarefree
      ((Nat.Prime.coprime_iff_not_dvd hp).2 hpb)
  · rw [TopologicalSpace.le_def]
    intro U hU
    obtain hU : ∀ x ∈ U, ∃ a, Squarefree a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U := hU
    let _ : TopologicalSpace KirchSpace :=
      generateFrom {s | ∃ p, ∃ b : KirchSpace, p.Prime ∧ ¬p ∣ b.val ∧ s = prog p b}
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    obtain ⟨a, ha, hax, haU⟩ := hU x hx
    refine ⟨prog a x, haU, ?_, mem_prog_self _ _⟩
    rw [prog_eq_biInter ha]
    refine isOpen_biInter_finset fun p hp ↦ isOpen_generateFrom_of_mem
      ⟨p, x, Nat.prime_of_mem_primeFactors hp, ?_, rfl⟩
    exact (Nat.Prime.coprime_iff_not_dvd (Nat.prime_of_mem_primeFactors hp)).1
      (hax.coprime_dvd_left (Nat.dvd_of_mem_primeFactors hp))

/-! ### Local connectedness -/

/-- The key step of Kirch's theorem. Let `s'` be a point of the progression `prog a b` with a
neighbourhood `prog n s' ⊆ v`, and let `r` be a point of `prog a b` lying in an open set `u` and
divisible by `n / gcd n a`. Then `prog a b` meets `u ∩ v`. -/
theorem prog_inter_nonempty {a : ℕ} (ha : Squarefree a) {b : KirchSpace} {u v : Set KirchSpace}
    (hu : IsOpen u) {s' r : KirchSpace} {n : ℕ} (hn : Squarefree n) (hs' : s' ∈ prog a b)
    (hnv : prog n s' ⊆ v) (hr : r ∈ prog a b) (hru : r ∈ u) (hdr : n / Nat.gcd n a ∣ r.val) :
    (prog a b ∩ (u ∩ v)).Nonempty := by
  obtain ⟨k, hk, hkr, hku⟩ := hu r hru
  set d := n / Nat.gcd n a
  have hlcm : Nat.lcm a n = a * d := by
    rw [Nat.lcm, Nat.mul_div_assoc a (Nat.gcd_dvd_right a n), Nat.gcd_comm]
  have hdk : Nat.Coprime d k := (Nat.Coprime.coprime_dvd_right hdr hkr).symm
  have hgcd : Nat.gcd (Nat.lcm a n) k = Nat.gcd a k := by
    rw [hlcm]
    exact Nat.Coprime.gcd_mul_right_cancel a hdk
  have hpos : 0 < Nat.lcm a n := Nat.lcm_pos (kirchModuli.pos ha) (kirchModuli.pos hn)
  obtain ⟨z, hz, hzl, hzk⟩ := exists_pos_modEq_modEq (u := s'.val) (v := r.val) hpos
    (kirchModuli.pos hk) (by
      rw [hgcd]
      exact (hs'.trans hr.symm).of_dvd (Nat.gcd_dvd_left a k))
  have hza : z ≡ s'.val [MOD a] := hzl.of_dvd (Nat.dvd_lcm_left a n)
  have hzn : z ≡ s'.val [MOD n] := hzl.of_dvd (Nat.dvd_lcm_right a n)
  exact ⟨mk z hz, hza.trans hs', hku hzk, hnv hzn⟩

/-- **Kirch's theorem.** Every progression `prog a b` with `a` squarefree is preconnected; in
particular every basic progression of the Kirch space is preconnected. -/
theorem isPreconnected_prog {a : ℕ} (ha : Squarefree a) (b : KirchSpace) :
    IsPreconnected (prog a b) := by
  intro u v hu hv hsub ⟨t, hts, htu⟩ ⟨s', hss, hsv⟩
  obtain ⟨m, hm, -, hmu⟩ := hu t htu
  obtain ⟨n, hn, -, hnv⟩ := hv s' hsv
  set c := m / Nat.gcd m a
  set d := n / Nat.gcd n a
  have hca : Nat.Coprime (c * d) a :=
    Nat.Coprime.mul_left (coprime_div_gcd_of_squarefree hm a) (coprime_div_gcd_of_squarefree hn a)
  have hcpos : 0 < c :=
    Nat.div_pos (Nat.gcd_le_left a (kirchModuli.pos hm)) (Nat.gcd_pos_of_pos_left a
      (kirchModuli.pos hm))
  have hdpos : 0 < d :=
    Nat.div_pos (Nat.gcd_le_left a (kirchModuli.pos hn)) (Nat.gcd_pos_of_pos_left a
      (kirchModuli.pos hn))
  obtain ⟨r, hr, hrcd, hra⟩ := exists_pos_modEq_modEq (u := 0) (v := b.val)
    (Nat.mul_pos hcpos hdpos) (kirchModuli.pos ha) (by rw [hca.gcd_eq_one]; exact Nat.modEq_one)
  have hcd : c * d ∣ r := (Nat.modEq_zero_iff_dvd.1 hrcd)
  set R : KirchSpace := mk r hr
  have hR : R ∈ prog a b := hra
  rcases hsub hR with hRu | hRv
  · exact prog_inter_nonempty ha hu hn hss hnv hR hRu ((dvd_mul_left d c).trans hcd)
  · obtain ⟨w, hw, hwv, hwu⟩ :=
      prog_inter_nonempty ha hv hm hts hmu hR hRv ((dvd_mul_right c d).trans hcd)
    exact ⟨w, hw, hwu, hwv⟩

/-- The Kirch space is locally connected: its basic progressions are connected. -/
instance instLocallyConnectedSpace : LocallyConnectedSpace KirchSpace :=
  locallyConnectedSpace_of_connected_bases (fun x a ↦ prog a x)
    (fun x a ↦ Squarefree a ∧ Nat.Coprime a x.val) hasBasis_nhds
    fun x _ h ↦ isPreconnected_prog h.1 x

/-! ### Semiregularity -/

/-- The point `1`. -/
def one : KirchSpace := mk 1 one_pos

/-- If `t` is odd, every point of `prog t 1` lies in the closure of `prog (2 * t) 1`. -/
theorem prog_subset_closure_prog_two_mul {t : ℕ} (ht : 0 < t) (hodd : Nat.Coprime t 2) :
    prog t one ⊆ closure (prog (2 * t) one) := by
  intro y hy
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds y)).2 fun k ⟨hk, hky⟩ ↦ ?_
  have hcompat : y.val ≡ 1 [MOD Nat.gcd k (2 * t)] := by
    by_cases hy2 : y.val % 2 = 1
    · have h2t : y.val ≡ 1 [MOD 2 * t] :=
        (Nat.modEq_and_modEq_iff_modEq_mul hodd.symm).1 ⟨hy2, hy⟩
      exact h2t.of_dvd (Nat.gcd_dvd_right _ _)
    · have hk2 : Nat.Coprime k 2 :=
        (Nat.Coprime.coprime_dvd_right (Nat.dvd_of_mod_eq_zero (by omega)) hky)
      rw [Nat.Coprime.gcd_mul_left_cancel_right t hk2.symm]
      exact hy.of_dvd (Nat.gcd_dvd_right _ _)
  obtain ⟨z, hz, hzk, hzt⟩ := exists_pos_modEq_modEq (u := y.val) (v := 1) (kirchModuli.pos hk)
    (by omega) hcompat
  exact ⟨mk z hz, hzk, hzt⟩

/-- The Kirch space is not semiregular: no regular open set `V` satisfies
`1 ∈ V ⊆ prog 2 1`. Such a `V` contains some `prog (2 * t) 1` with `t` odd, so the interior of
its closure contains the open set `prog t 1`, which has an even point `1 + t`. -/
theorem not_semiregularSpace : ¬SemiregularSpace KirchSpace := by
  intro h
  rw [semiregularSpace_iff_isRegularOpen] at h
  obtain ⟨V, hV, h1V, hV2⟩ := h.exists_subset_of_mem_open (mem_prog_self 2 one)
    (isOpen_prog (M := kirchModuli) (Nat.prime_two.prime.squarefree) (Nat.coprime_one_right _))
  obtain ⟨s, ⟨hs, -⟩, hsV⟩ := (hasBasis_nhds one).mem_iff.1 (hV.isOpen.mem_nhds h1V)
  set t := s / Nat.gcd s 2
  have hodd : Nat.Coprime t 2 := coprime_div_gcd_of_squarefree hs 2
  have htpos : 0 < t := Nat.div_pos (Nat.gcd_le_left 2 (kirchModuli.pos hs))
    (Nat.gcd_pos_of_pos_left 2 (kirchModuli.pos hs))
  have hst : s ∣ 2 * t := by
    have h' : s = Nat.gcd s 2 * t := (Nat.mul_div_cancel' (Nat.gcd_dvd_left s 2)).symm
    rw [h']
    exact Nat.mul_dvd_mul_right (Nat.gcd_dvd_right s 2) t
  have htsq : Squarefree t := hs.squarefree_of_dvd (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left s 2))
  have hsub : prog t one ⊆ V := by
    rw [← isRegularOpen_iff.1 hV]
    refine interior_maximal ?_ (isOpen_prog (M := kirchModuli) htsq (Nat.coprime_one_right _))
    exact (prog_subset_closure_prog_two_mul htpos hodd).trans
      (closure_mono ((prog_subset_prog hst one).trans hsV))
  have hmem : (mk (1 + t) (by omega) : KirchSpace) ∈ prog t one := by
    simp [one, Nat.ModEq]
  have h2 := hV2 (hsub hmem)
  have ht2 : t % 2 = 1 := Nat.odd_iff.1 (Nat.coprime_two_right.1 hodd)
  simp [one, Nat.ModEq] at h2
  omega

end KirchSpace

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.NoncompactIncidence
section _Consolidated_011

/-!
# A noncompact refinement of the incidence topology

An open set must cut each block in an empty or cofinite subset. We drop the
extra requirement in the incidence topology that the complement of a nonempty
open set be covered by finitely many blocks and finitely many points.

Those covered sets are precisely the compact subsets of the new space. Thus
every new homeomorphism is also a homeomorphism in the old topology. All left
translations still act, and a closed discrete transversal of all blocks except
the identity block isolates the identity in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model)

/-- The same underlying points, with only the block conditions on open sets. -/
def Y := M.X

/-- Forget the refinement. -/
abbrev old : M.Y → M.X := fun x ↦ x

/-- View a group element as a point of the refinement. -/
abbrev pt (a : M.G) : M.Y := (⟨a⟩ : M.X)

instance : Countable M.Y := inferInstanceAs (Countable M.X)

/-- A block viewed as a subset of the refinement. -/
abbrev B (i : M.G) : Set M.Y := block M.S i

instance : TopologicalSpace M.Y where
  IsOpen U := ∀ i : M.G, ∀ x ∈ U, x ∈ M.B i → (M.B i \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    rintro i x ⟨hx, hy⟩ h
    rw [sdiff_inter]
    exact (hu i x hx h).union (hv i x hy h)
  isOpen_sUnion s hs := by
    rintro i x ⟨U, hu, hx⟩ h
    exact (hs U hu i x hx h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

private theorem open_iff {U : Set M.Y} :
    IsOpen U ↔ ∀ i : M.G, ∀ x ∈ U, x ∈ M.B i → (M.B i \ U).Finite := Iff.rfl

instance : T1Space M.Y where
  t1 x := by
    rw [← isOpen_compl_iff, M.open_iff]
    intro i y _ _
    rw [sdiff_compl]
    exact (finite_singleton _).subset inter_subset_right

/-- Left multiplication preserves openness on blocks. -/
theorem cont (a : M.G) :
    Continuous (X := M.Y) (Y := M.Y) (fun x : M.Y ↦ M.pt (a * (M.old x).val) : M.Y → M.Y) := by
  rw [continuous_def]
  intro U hu
  rw [M.open_iff] at hu ⊢
  let f : M.Y → M.Y := fun x ↦ M.pt (a * (M.old x).val)
  have hf : Function.Injective f :=
    fun _ _ he ↦ Point.ext (mul_left_cancel (congrArg (fun x ↦ (M.old x).val) he))
  have maps (i : M.G) : MapsTo f (M.B i) (M.B (a * i)) := by
    intro x hx
    change (a * i)⁻¹ * (a * (M.old x).val) ∈ M.S
    simpa [mul_assoc] using (show i⁻¹ * (M.old x).val ∈ M.S from hx)
  intro i x hx hi
  exact ((hu (a * i) (f x) hx (maps i hi)).preimage hf.injOn).subset
    fun y hy ↦ ⟨maps i hy.1, hy.2⟩

/-- Left multiplication acts on the refinement. -/
def leftY (a : M.G) : M.Y ≃ₜ M.Y where
  toFun x := M.pt (a * (M.old x).val)
  invFun x := M.pt (a⁻¹ * (M.old x).val)
  left_inv _ := Point.ext (inv_mul_cancel_left _ _)
  right_inv _ := Point.ext (mul_inv_cancel_left _ _)
  continuous_toFun := M.cont _
  continuous_invFun := M.cont _

private theorem closed {T : Set M.Y} (ht : ∀ i, (M.B i ∩ T).Finite) : IsClosed T := by
  rw [← isOpen_compl_iff, M.open_iff]
  intro i _ _ _
  rw [sdiff_compl]
  exact ht i

private theorem finite_trace {A T : Set M.Y} (ha : IsCompact A)
    (ht : ∀ i, (M.B i ∩ T).Finite) : (A ∩ T).Finite := by
  apply (ha.inter_right (M.closed ht)).finite
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  refine ⟨(T \ {y})ᶜ, (M.closed (fun i ↦ (ht i).subset (inter_subset_inter_right _
    sdiff_subset))).isOpen_compl, ?_⟩
  ext x
  exact ⟨fun hx ↦ by_contra fun hn ↦ hx.1 ⟨hx.2.2, hn⟩, by
    rintro rfl
    exact ⟨fun h ↦ h.2 rfl, hy⟩⟩

/-- The refinement is noncompact because the transversal is infinite, closed and discrete. -/
theorem noncompactY : ¬CompactSpace M.Y := by
  intro h
  obtain ⟨T, ht, _, _, hi⟩ := exists_blockTransversal M.labels M.fc
  have hf := M.finite_trace isCompact_univ (T := T) ht
  exact hi (hf.subset fun _ hx ↦ ⟨trivial, hx⟩)

/-- An infinite cofinite block prevents Hausdorff separation. -/
theorem notT2Y : ¬T2Space M.Y := by
  intro h
  have hi : (M.B 1).Infinite := block_inf M.labels 1
  obtain ⟨a, ha, b, hb, hab⟩ := hi.nontrivial
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := t2_separation hab
  apply hi
  apply (((M.open_iff.mp hu) 1 a hau ha).union ((M.open_iff.mp hv) 1 b hbv hb)).subset
  intro x hx
  by_cases h : x ∈ U
  · exact Or.inr ⟨hx, fun h' ↦ disjoint_left.mp hd h h'⟩
  exact Or.inl ⟨hx, h⟩

private theorem compact_iff {A : Set M.Y} : IsCompact A ↔ Small (S := M.S) A := by
  classical
  constructor
  · intro ha
    obtain ⟨e, he⟩ := Countable.exists_injective_nat M.G
    by_contra h
    have step (n : ℕ) : ∃ x ∈ A, ∀ i, e i ≤ n → x ∉ M.B i := by
      have hi : (A \ ⋃ i ∈ e ⁻¹' Iic n, M.B i).Infinite :=
        fun hf ↦ h ⟨_, (finite_Iic n).preimage he.injOn, hf⟩
      obtain ⟨x, hx, hnot⟩ := hi.nonempty
      exact ⟨x, hx, fun i hle hi ↦ hnot (mem_iUnion₂.mpr ⟨i, hle, hi⟩)⟩
    choose p hp havoid using step
    have ht (i : M.G) : (M.B i ∩ range p).Finite := by
      apply ((finite_Iio (e i)).image p).subset
      rintro _ ⟨hx, n, rfl⟩
      exact ⟨n, lt_of_not_ge fun hn ↦ havoid n i hn hx, rfl⟩
    have hf : (range p).Finite := (M.finite_trace ha ht).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨hp n, mem_range_self n⟩)
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let j (x : M.Y) := (M.old x).val * d⁻¹
    obtain ⟨n, hn⟩ := (hf.image (e ∘ j)).bddAbove
    exact havoid n _ (hn (mem_image_of_mem (e ∘ j) (mem_range_self n))) (by
      change ((M.old (p n)).val * d⁻¹)⁻¹ * (M.old (p n)).val ∈ M.S
      simpa [mul_assoc] using hd)
  rintro ⟨I, hi, hf⟩
  have hu : IsCompact (⋃ i ∈ I, A ∩ M.B i) := by
    refine hi.isCompact_biUnion fun i _ ↦ isCompact_of_finite_subcover fun U ho hcov ↦ ?_
    by_cases h : (A ∩ M.B i).Nonempty
    · obtain ⟨x, hax, hx⟩ := h
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov ⟨hax, hx⟩)
      have hc : IsCompact ((A ∩ M.B i) \ U j) :=
        Set.Finite.isCompact (((M.open_iff.mp (ho j)) i x hj hx).subset fun _ h ↦ ⟨h.1.2, h.2⟩)
      obtain ⟨s, hs⟩ := hc.elim_finite_subcover U ho (sdiff_subset.trans hcov)
      refine ⟨insert j s, fun y hy ↦ ?_⟩
      by_cases h : y ∈ U j
      · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
      obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
      exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hk'⟩
    exact ⟨∅, fun _ hy ↦ (h ⟨_, hy⟩).elim⟩
  have hfin : (A \ ⋃ i ∈ I, M.B i).Finite := hf
  convert hfin.isCompact.union hu using 1
  rw [← inter_iUnion₂]
  exact (sdiff_union_inter _ _).symm

private abbrev newPoint : M.X → M.Y := fun x ↦ x

private theorem original_open {U : Set M.X} : IsOpen U ↔ IsOpen (M.old ⁻¹' U) ∧
    (U.Nonempty → IsCompact (M.old ⁻¹' Uᶜ)) := by
  rw [Incidence.isOpen_iff, M.open_iff, M.compact_iff, and_comm]
  exact Iff.rfl

private theorem original_cont (f : M.Y ≃ₜ M.Y) : Continuous (M.old ∘ f ∘ M.newPoint) := by
  rw [continuous_def]
  intro U hu
  obtain ⟨ho, hk⟩ := M.original_open.mp hu
  apply M.original_open.mpr
  exact ⟨ho.preimage f.continuous, fun h ↦
    f.isCompact_preimage.mpr (hk ⟨_, h.choose_spec⟩)⟩

/-- All refined homeomorphisms are translations. -/
theorem shiftY (f : M.Y ≃ₜ M.Y) : ∃ g : M.G, ∀ x, f x = M.pt (g * (M.old x).val) := by
  let e : M.X ≃ₜ M.X :=
    { toFun := M.old ∘ f ∘ M.newPoint
      invFun := M.old ∘ f.symm ∘ M.newPoint
      left_inv := fun x ↦ congrArg M.old (f.symm_apply_apply (M.newPoint x))
      right_inv := fun x ↦ congrArg M.old (f.apply_symm_apply (M.newPoint x))
      continuous_toFun := M.original_cont f
      continuous_invFun := M.original_cont f.symm }
  let a := (e ⟨1⟩).val
  have he : (e.trans (left M.S a⁻¹)) ⟨1⟩ = ⟨1⟩ := Point.ext (inv_mul_cancel a)
  refine ⟨a, fun x ↦ ?_⟩
  have hx : a⁻¹ * (M.old (f x)).val = (M.old x).val :=
    congrArg Point.val (M.sharp _ he (M.old x))
  rw [← hx, mul_inv_cancel_left]
  rfl

/-- Translation gives sharp transitivity. -/
theorem sharpY : UniquelyHomogeneousSpace M.Y where
  out x y := by
    let a := (M.old y).val * (M.old x).val⁻¹
    have ha : a * (M.old x).val = (M.old y).val := inv_mul_cancel_right _ _
    refine ⟨M.leftY a, Point.ext ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := M.shiftY f
    have he : b * (M.old x).val = (M.old y).val :=
      congrArg (fun y ↦ (M.old y).val) ((hb x).symm.trans hf)
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

/-- Testing the identity block against the complement of a transversal
isolates the identity translation in the compact-open topology. -/
theorem discreteY : @DiscreteTopology (M.Y ≃ₜ M.Y) (compactOpenHomeoTopology M.Y) := by
  obtain ⟨T, ht, hd, hmeet, _⟩ := exists_blockTransversal M.labels M.fc
  let E : Set M.Y := T
  have ho : IsOpen Eᶜ := (M.closed (T := E) ht).isOpen_compl
  have hk : IsCompact (M.B 1) := M.compact_iff.mpr (block_small 1)
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have disc : DiscreteTopology (M.Y ≃ₜ M.Y) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    have hs : {f} = {g : M.Y ≃ₜ M.Y | MapsTo g (M.B 1) (f.symm ⁻¹' Eᶜ)} := by
      ext g
      constructor
      · rintro rfl y hy
        change g.symm (g y) ∉ E
        rw [Homeomorph.symm_apply_apply]
        exact fun he ↦ disjoint_left.mp hd hy he
      intro hg
      obtain ⟨a, ha⟩ := M.shiftY (g.trans f.symm)
      have h1 : a = 1 := by
        by_contra hn
        obtain ⟨y, hy, hyT⟩ := hmeet a hn
        let z := M.pt (a⁻¹ * y.val)
        have hz : z ∈ M.B 1 := by
          change (1 : M.G)⁻¹ * (a⁻¹ * y.val) ∈ M.S
          simpa using (show a⁻¹ * y.val ∈ M.S from hy)
        have he : f.symm (g z) = M.newPoint y :=
          (ha z).trans (Point.ext (mul_inv_cancel_left _ _))
        exact (show f.symm (g z) ∉ E from hg hz) (he.symm ▸ (show M.newPoint y ∈ E from hyT))
      apply Homeomorph.ext
      intro z
      apply f.symm_apply_eq.mp
      rw [h1] at ha
      exact (ha z).trans (Point.ext (one_mul _))
    rw [hs]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
      (ho.preimage f.symm.continuous)).preimage continuous_induced_dom
  exact disc

/-- The compact-open topology makes the homeomorphism group a topological group. -/
theorem cogY : CompactOpenHomeoGroup M.Y := by
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have : DiscreteTopology (M.Y ≃ₜ M.Y) := M.discreteY
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.Incidence.Model

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.IncidenceExtension
section _Consolidated_012

/-!
# Adding finitely many common limit points to an incidence space

Retain the original space as an open subspace. A neighbourhood of any new
point must contain all but finitely many points of each compact subset of
the original space. Thus every original homeomorphism extends, with any
permutation of the new points.

The new points are exactly those in the closure of every infinite compact
set of the extension. In particular, the old and new points cannot be
interchanged. Each block is infinite and carries the cofinite topology.
It remains connected on adjoining the new points. These enlarged blocks
cover the space and have the new points in common.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- The extension by points indexed by I. -/
def Z := M.Y ⊕ I

/-- Inclusion of the original space. -/
def core (x : M.Y) : M.Z I := (Sum.inl x : M.Y ⊕ I)

/-- Inclusion of the added points. -/
def extra (i : I) : M.Z I := (Sum.inr i : M.Y ⊕ I)

/-- The original points are distinct. -/
theorem core_inj : Function.Injective (M.core I) := fun _ _ h ↦ Sum.inl.inj h

/-- The added points are distinct. -/
theorem extra_inj : Function.Injective (M.extra I) := fun _ _ h ↦ Sum.inr.inj h

/-- The original and added points are distinct. -/
theorem core_ne_extra (x : M.Y) (i : I) : M.core I x ≠ M.extra I i :=
  by intro h; change (Sum.inl x : M.Y ⊕ I) = Sum.inr i at h; cases h

/-- Every point is either old or new. -/
theorem casesZ (z : M.Z I) : (∃ y, z = M.core I y) ∨ (∃ i, z = M.extra I i) := by
  change M.Y ⊕ I at z
  cases z with
  | inl y => exact Or.inl ⟨y, rfl⟩
  | inr i => exact Or.inr ⟨i, rfl⟩

instance : TopologicalSpace (M.Z I) where
  IsOpen U := IsOpen (M.core I ⁻¹' U) ∧
    ∀ i, M.extra I i ∈ U → ∀ K : Set M.Y, IsCompact K → (K \ M.core I ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro i ⟨hi, hj⟩ K hk
    rw [preimage_inter, sdiff_inter]
    exact (hu.2 i hi K hk).union (hv.2 i hj K hk)
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro i ⟨U, hu, hi⟩ K hk
    exact ((hs U hu).2 i hi K hk).subset
      (sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hu)))

private theorem openZ {U : Set (M.Z I)} : IsOpen U ↔ IsOpen (M.core I ⁻¹' U) ∧
    ∀ i, M.extra I i ∈ U → ∀ K : Set M.Y, IsCompact K → (K \ M.core I ⁻¹' U).Finite :=
  Iff.rfl

instance : T1Space (M.Z I) where
  t1 z := by
    have hf := (finite_singleton z).preimage (M.core_inj I).injOn
    rw [← isOpen_compl_iff, M.openZ, preimage_compl]
    refine ⟨hf.isClosed.isOpen_compl, fun _ _ _ _ ↦ ?_⟩
    rw [sdiff_compl]
    exact hf.subset inter_subset_right

/-- The original space is an open subspace. -/
theorem core_open : IsOpenEmbedding (M.core I) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ ((M.openZ I).mp h).1) (M.core_inj I) ?_
  intro U hu
  rw [M.openZ, preimage_image_eq _ (M.core_inj I)]
  exact ⟨hu, fun i ⟨x, _, hx⟩ ↦ (M.core_ne_extra I x i hx).elim⟩

/-- The original infinite cofinite block still prevents Hausdorff separation. -/
theorem notT2Z : ¬T2Space (M.Z I) := fun _ ↦ M.notT2Y (M.core_open I).toIsEmbedding.t2Space

private theorem finite_outside {U : Set (M.Z I)} (ho : IsOpen U) {i : I}
    (hi : M.extra I i ∈ U) (g : M.G) : (M.B g \ M.core I ⁻¹' U).Finite :=
  ((M.openZ I).mp ho).2 i hi _ (M.compact_iff.mpr (block_small _))

/-- The extra points do not form an open set. -/
theorem not_open_extra [Nonempty I] : ¬ IsOpen (range (M.extra I)) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  apply (show (M.B 1).Infinite from block_inf M.labels 1)
  refine (M.finite_outside I h (mem_range_self i) 1).subset fun x hx ↦ ⟨hx, ?_⟩
  rintro ⟨j, hj⟩
  exact M.core_ne_extra I x j hj.symm

private theorem clopen_full {U : Set (M.Z I)} (hu : IsClopen U)
    {i : I} (hi : M.extra I i ∈ U) : U = univ := by
  apply eq_univ_of_forall
  intro z
  by_contra hz
  have empty (g : M.G) (hf : (M.B g \ M.core I ⁻¹' Uᶜ).Finite) : False := by
    apply (show (M.B g).Infinite from block_inf M.labels g)
    refine ((M.finite_outside I hu.isOpen hi g).union hf).subset fun x hx ↦ ?_
    by_cases hx' : M.core I x ∈ U
    · exact Or.inr ⟨hx, fun hn ↦ hn hx'⟩
    exact Or.inl ⟨hx, hx'⟩
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨j, rfl⟩
  · obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    apply empty ((M.old y).val * d⁻¹)
    apply (M.open_iff.mp (((M.openZ I).mp hu.compl.isOpen).1)) _ y hz
    change ((M.old y).val * d⁻¹)⁻¹ * (M.old y).val ∈ M.S
    simpa [mul_assoc] using hd
  exact empty 1 (M.finite_outside I hu.compl.isOpen (i := j) hz 1)

/-- All enlarged blocks have a common point. -/
theorem preconnectedZ [Nonempty I] : PreconnectedSpace (M.Z I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases hi : M.extra I i ∈ U
  · exact Or.inr (M.clopen_full I hu hi)
  left
  have h := M.clopen_full I hu.compl (i := i) hi
  exact eq_empty_of_forall_notMem fun z ↦ (show z ∈ Uᶜ by rw [h]; trivial)

/-- The closed discrete transversal remains closed and discrete in the extension. -/
theorem noncompactZ : ¬ CompactSpace (M.Z I) := by
  intro h
  obtain ⟨T, ht, _, _, hi⟩ := exists_blockTransversal M.labels M.fc
  let E : Set M.Y := T
  have hc : IsClosed (M.core I '' E) := by
    rw [← isOpen_compl_iff, M.openZ, preimage_compl, preimage_image_eq _ (M.core_inj I)]
    refine ⟨(M.closed (T := E) ht).isOpen_compl, fun _ _ K hk ↦ ?_⟩
    rw [sdiff_compl]
    exact M.finite_trace hk ht
  have hk : IsCompact E := (M.core_open I).toIsEmbedding.isCompact_iff.mpr hc.isCompact
  have hf := M.finite_trace hk (T := E) ht
  exact hi (hf.subset fun _ hx ↦ ⟨hx, hx⟩)

/-- Acting separately on old and new points gives a continuous map. -/
theorem cont_sum (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) :
    Continuous (X := M.Z I) (Y := M.Z I) (Equiv.sumCongr f.toEquiv σ) := by
  apply continuous_def.mpr
  intro U hu
  have ho := (M.openZ I).mp hu
  refine (M.openZ I).mpr ⟨ho.1.preimage f.continuous, ?_⟩
  intro i hi K hk
  have hf := ho.2 (σ i) hi _ (hk.image f.continuous)
  exact (hf.preimage f.injective.injOn).subset fun x hx ↦ ⟨mem_image_of_mem f hx.1, hx.2⟩

/-- Extend an original homeomorphism by any permutation of the added points. -/
def lift (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) : M.Z I ≃ₜ M.Z I where
  toEquiv := Equiv.sumCongr f.toEquiv σ
  continuous_toFun := M.cont_sum I f σ
  continuous_invFun := M.cont_sum I f.symm σ.symm

/-- Restriction to the original points. -/
@[simp] theorem lift_core (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (y : M.Y) :
    M.lift I f σ (M.core I y) = M.core I (f y) := rfl

/-- Restriction to the new points. -/
@[simp] theorem lift_extra (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (i : I) :
    M.lift I f σ (M.extra I i) = M.extra I (σ i) := rfl

private theorem adheres [Finite I] {K U : Set (M.Z I)} (hk : IsCompact K)
    (hi : K.Infinite) (hu : IsOpen U) {i : I} (hp : M.extra I i ∈ U) :
    (K ∩ U).Nonempty := by
  by_contra hn
  let V := U ∪ range (M.extra I)
  have hv : IsOpen V := by
    have ho := (M.openZ I).mp hu
    have he : M.core I ⁻¹' V = M.core I ⁻¹' U := by
      ext x
      exact ⟨fun h ↦ h.resolve_right fun ⟨j, hj⟩ ↦ M.core_ne_extra I x j hj.symm, Or.inl⟩
    rw [M.openZ, he]
    exact ⟨ho.1, fun _ _ ↦ ho.2 i hp⟩
  let A := K ∩ Vᶜ
  have ha : A ⊆ range (M.core I) := by
    intro z hz
    rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨j, rfl⟩
    · exact mem_range_self y
    exact (hz.2 (Or.inr (mem_range_self j))).elim
  have hkk : IsCompact (M.core I ⁻¹' A) := by
    rw [(M.core_open I).toIsEmbedding.isCompact_iff, image_preimage_eq_of_subset ha]
    exact hk.inter_right hv.isClosed_compl
  have hf : (M.core I ⁻¹' A).Finite := by
    refine (((M.openZ I).mp hu).2 i hp _ hkk).subset fun x hx ↦ ⟨hx, fun h ↦ ?_⟩
    exact hx.2 (Or.inl h)
  have hf' : A.Finite := image_preimage_eq_of_subset ha ▸ hf.image _
  apply hi
  refine (hf'.union (finite_range (M.extra I))).subset fun z hz ↦ or_iff_not_imp_right.mpr ?_
  exact fun h ↦ ⟨hz, fun h' ↦ h'.elim (fun hu ↦ hn ⟨z, hz, hu⟩) h⟩

private theorem preserves_core [Finite I] (e : M.Z I ≃ₜ M.Z I)
    (y : M.Y) : ∃ z, e (M.core I y) = M.core I z := by
  rcases M.casesZ I (e (M.core I y)) with hi | ⟨i, hi⟩
  · exact hi
  exfalso
  have hk : IsCompact (M.B 1) := M.compact_iff.mpr (block_small _)
  have hn : ¬ (univ : Set M.Y) ⊆ M.B 1 := by
    intro h
    exact M.noncompactY ⟨(eq_univ_of_forall fun x ↦ h (mem_univ x)) ▸ hk⟩
  obtain ⟨z, _, hz⟩ := not_subset.mp hn
  obtain ⟨f, hf, _⟩ := M.sharpY.out y z
  have ho : IsOpen (M.B 1)ᶜ :=
    ((M.original_open.mp (block_closed M.labels M.fc 1).isOpen_compl).1)
  let g := e ∘ M.core I ∘ f.symm
  have hg : IsOpenEmbedding g :=
    e.isOpenEmbedding.comp ((M.core_open I).comp f.symm.isOpenEmbedding)
  have hi' : M.extra I i ∈ g '' (M.B 1)ᶜ :=
    ⟨z, hz, by simp [g, ← hf, hi]⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, he⟩ := M.adheres I (hk.image hg.continuous)
    ((show (M.B 1).Infinite from block_inf M.labels 1).image hg.injective.injOn)
    (hg.isOpenMap _ ho) hi'
  exact hb (hg.injective he ▸ ha)

private theorem preserves_extra [Finite I] (e : M.Z I ≃ₜ M.Z I)
    (i : I) : ∃ j, e (M.extra I i) = M.extra I j := by
  rcases M.casesZ I (e (M.extra I i)) with ⟨y, hy⟩ | hj
  · obtain ⟨z, hz⟩ := M.preserves_core I e.symm y
    exact (M.core_ne_extra I z i (hz.symm.trans (e.symm_apply_eq.mpr hy.symm))).elim
  exact hj

/-- Every homeomorphism acts separately on the original and added points. -/
theorem exists_lift [Finite I] (e : M.Z I ≃ₜ M.Z I) : ∃ f σ, e = M.lift I f σ := by
  choose f hf using M.preserves_core I e
  choose g hg using M.preserves_core I e.symm
  choose σ hσ using M.preserves_extra I e
  choose τ hτ using M.preserves_extra I e.symm
  have hc {f : M.Y → M.Y} {e : M.Z I ≃ₜ M.Z I}
      (hf : ∀ y, e (M.core I y) = M.core I (f y)) : Continuous f := by
    rw [(M.core_open I).toIsEmbedding.continuous_iff]
    exact (show M.core I ∘ f = e ∘ M.core I from (funext hf).symm) ▸
      e.continuous.comp (M.core_open I).continuous
  let F : M.Y ≃ₜ M.Y :=
    { toFun := f
      invFun := g
      left_inv y := M.core_inj I (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv y := M.core_inj I (by rw [← hf, ← hg, e.apply_symm_apply])
      continuous_toFun := hc hf
      continuous_invFun := hc hg }
  let s : Equiv.Perm I :=
    { toFun := σ
      invFun := τ
      left_inv i := M.extra_inj I (by rw [← hτ, ← hσ, e.symm_apply_apply])
      right_inv i := M.extra_inj I (by rw [← hσ, ← hτ, e.apply_symm_apply]) }
  refine ⟨F, s, Homeomorph.ext fun z ↦ ?_⟩
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · exact hf y
  exact hσ i

end TopologyByExample.Spaces.Incidence.Model

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.WheelWithoutHub
section _Consolidated_013

/-!
# The wheel without its hub

The punctured closed complex unit disc, with its Euclidean topology enlarged by the
open radial intervals inside the open disc. This is the defining topology, not an
assumed metric presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter

namespace TopologyByExample

/-- The punctured closed unit disc. -/
def WheelWithoutHub := {z : ℂ // 0 < ‖z‖ ∧ ‖z‖ ≤ 1}

namespace WheelWithoutHub

/-- The underlying complex coordinate. -/
def val (z : WheelWithoutHub) : ℂ := Subtype.val z

/-- The coordinate map is injective. -/
theorem val_injective : Function.Injective val := Subtype.val_injective

/-- An open radial interval, specified by its direction and radial endpoints. -/
def radialInterval (u : ℂ) (a b : ℝ) : Set WheelWithoutHub :=
  {z | ∃ r : ℝ, a < r ∧ r < b ∧ val z = r • u}

/-- Euclidean open sets together with open radial intervals generate the topology. -/
instance : TopologicalSpace WheelWithoutHub := generateFrom
  ({U | ∃ V : Set ℂ, IsOpen V ∧ U = val ⁻¹' V} ∪
    {U | ∃ u : ℂ, ∃ a b : ℝ, ‖u‖ = 1 ∧ 0 ≤ a ∧ b ≤ 1 ∧ U = radialInterval u a b})

/-- Every Euclidean open set remains open. -/
theorem isOpen_preimage_val {V : Set ℂ} (hV : IsOpen V) : IsOpen (val ⁻¹' V) :=
  GenerateOpen.basic _ (Or.inl ⟨V, hV, rfl⟩)

/-- The natural map to the Euclidean plane is continuous. -/
theorem continuous_val : Continuous val := continuous_def.2 fun _ ↦ isOpen_preimage_val

/-- Every radial interval in the open disc is open. -/
theorem isOpen_radialInterval {u : ℂ} {a b : ℝ} (hu : ‖u‖ = 1)
    (ha : 0 ≤ a) (hb : b ≤ 1) : IsOpen (radialInterval u a b) :=
  GenerateOpen.basic _ (Or.inr ⟨u, a, b, hu, ha, hb, rfl⟩)

/-- The wheel is Hausdorff because its topology contains the Euclidean topology. -/
instance : T2Space WheelWithoutHub := T2Space.of_injective_continuous val_injective continuous_val

/-- Euclidean continuous functions separate distinct wheel points. -/
instance : FunctionallyHausdorffSpace WheelWithoutHub :=
  FunctionallyHausdorffSpace.of_injective_continuous val_injective continuous_val

/-- The positive real radius supplies an injection of the open unit interval. -/
def ofInterval (r : Ioo (0 : ℝ) 1) : WheelWithoutHub :=
  ⟨(r : ℝ), by simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_pos r.property.1]
    using And.intro r.property.1 r.property.2.le⟩

/-- Distinct radial coordinates give distinct points. -/
theorem ofInterval_injective : Function.Injective ofInterval := by
  intro r s h
  apply Subtype.ext
  exact Complex.ofReal_injective (congrArg val h)

/-- The wheel has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum WheelWithoutHub := by
  apply le_antisymm
  · simpa only [mk_complex] using Cardinal.mk_le_of_injective val_injective
  · simpa only [mk_Ioo_real (by norm_num : (0 : ℝ) < 1)] using
      Cardinal.mk_le_of_injective ofInterval_injective

/-- The wheel is uncountable. -/
theorem not_countable : ¬ Countable WheelWithoutHub := by
  intro h
  have hc := mk_le_aleph0 (α := WheelWithoutHub)
  rw [show #WheelWithoutHub = 𝔠 from cardinality_continuum] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

/-- The wheel is inhabited. -/
instance : Nonempty WheelWithoutHub := ⟨ofInterval ⟨1 / 2, by norm_num⟩⟩

/-- The circle halfway between the missing hub and the rim. -/
def middleCircle : Set WheelWithoutHub := {z | ‖val z‖ = 1 / 2}

/-- The middle circle is closed. -/
theorem isClosed_middleCircle : IsClosed middleCircle :=
  isClosed_eq continuous_val.norm continuous_const

/-- The middle circle is discrete in the wheel topology. -/
theorem isDiscrete_middleCircle : IsDiscrete middleCircle := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro z hz
  change ‖val z‖ = 1 / 2 at hz
  let u : ℂ := (2 : ℝ) • val z
  have hu : ‖u‖ = 1 := by simp [u, hz]
  refine ⟨radialInterval u 0 1, isOpen_radialInterval hu le_rfl le_rfl, ?_⟩
  ext w
  constructor
  · rintro ⟨⟨r, hr, _, hwr⟩, hw⟩
    change ‖val w‖ = 1 / 2 at hw
    have hnorm : ‖val w‖ = r := by
      rw [hwr, norm_smul, hu, Real.norm_eq_abs, abs_of_pos hr, mul_one]
    have hrhalf : r = 1 / 2 := hnorm.symm.trans hw
    apply mem_singleton_iff.2
    apply val_injective
    rw [hwr, hrhalf]
    simp [u]
  · rintro rfl
    refine ⟨⟨1 / 2, by norm_num, by norm_num, ?_⟩, hz⟩
    simp [u]

/-- Radially shrinking a unit vector gives a point on the middle circle. -/
noncomputable def middleOfCircle (u : Circle) : middleCircle :=
  ⟨⟨(1 / 2 : ℝ) • (u : ℂ), by
      have hn : ‖(1 / 2 : ℝ) • (u : ℂ)‖ = 1 / 2 := by simp
      rw [hn]; norm_num⟩, by
    change ‖(1 / 2 : ℝ) • (u : ℂ)‖ = 1 / 2
    simp⟩

/-- Distinct unit directions give distinct points on the middle circle. -/
theorem middleOfCircle_injective : Function.Injective middleOfCircle := by
  intro u v huv
  apply Subtype.ext
  have he := congrArg (fun z : middleCircle ↦ val z.val) huv
  change (1 / 2 : ℝ) • (u : ℂ) = (1 / 2 : ℝ) • (v : ℂ) at he
  exact (smul_right_injective ℂ (by norm_num : (1 / 2 : ℝ) ≠ 0)) he

/-- The wheel has a closed discrete subset of cardinality at least continuum. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set WheelWithoutHub, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨middleCircle, isClosed_middleCircle, isDiscrete_middleCircle, ?_⟩
  let e := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph.some
  have hinj : Function.Injective (fun r : ℝ ↦ middleOfCircle (e (r : OnePoint ℝ))) :=
    middleOfCircle_injective.comp (e.injective.comp OnePoint.coe_injective)
  simpa only [mk_real] using Cardinal.mk_le_of_injective hinj

/-- A radial parametrisation, including the rim but excluding the hub. -/
noncomputable def radius (u : Circle) (r : Ioc (0 : ℝ) 1) : WheelWithoutHub :=
  ⟨(r : ℝ) • (u : ℂ), by
    simpa only [norm_smul, Real.norm_eq_abs, abs_of_pos r.property.1,
      Circle.norm_coe, mul_one, mem_Ioc] using r.property⟩

/-- Positive radial coordinates and unit directions are unique. -/
theorem radial_unique {u v : ℂ} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1)
    {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (h : r • u = s • v) : r = s ∧ u = v := by
  have hn := congrArg norm h
  simp only [norm_smul, hu, hv, Real.norm_eq_abs, abs_of_pos hr, abs_of_pos hs, mul_one] at hn
  refine ⟨hn, ?_⟩
  rw [← hn] at h
  exact smul_right_injective ℂ hr.ne' h

/-- Each radius carries a continuous copy of the half-open interval. -/
theorem continuous_radius (u : Circle) : Continuous (radius u) := by
  apply continuous_generateFrom_iff.2
  rintro U (⟨V, hV, rfl⟩ | ⟨v, a, b, hv, ha, _, rfl⟩)
  · exact hV.preimage (continuous_subtypeVal.smul continuous_const)
  · by_cases huv : (u : ℂ) = v
    · have he : radius u ⁻¹' radialInterval v a b =
          (Subtype.val : Ioc (0 : ℝ) 1 → ℝ) ⁻¹' Ioo a b := by
        ext r
        constructor
        · rintro ⟨s, hs, hsb, he⟩
          have hrs := (radial_unique (by simp) hv r.property.1 (lt_of_le_of_lt ha hs) he).1
          exact ⟨hrs.symm ▸ hs, hrs.symm ▸ hsb⟩
        · rintro ⟨hra, hrb⟩
          exact ⟨r, hra, hrb, by change (r : ℝ) • (u : ℂ) = (r : ℝ) • v; rw [huv]⟩
      rw [he]
      exact isOpen_Ioo.preimage continuous_subtypeVal
    · have he : radius u ⁻¹' radialInterval v a b = ∅ := by
        apply eq_empty_iff_forall_notMem.2
        rintro r ⟨s, hs, _, he⟩
        exact huv (radial_unique (by simp) hv r.property.1 (lt_of_le_of_lt ha hs) he).2
      rw [he]
      exact isOpen_empty

/-- The rim retains its usual circle topology in the direction of inclusion. -/
noncomputable def rim (u : Circle) : WheelWithoutHub := radius u ⟨1, by norm_num⟩

/-- The inclusion of the ordinary circle as the rim is continuous. -/
theorem continuous_rim : Continuous rim := by
  apply continuous_generateFrom_iff.2
  rintro U (⟨V, hV, rfl⟩ | ⟨v, a, b, hv, ha, hb, rfl⟩)
  · change IsOpen ((fun u : Circle ↦ (1 : ℝ) • (u : ℂ)) ⁻¹' V)
    simp only [one_smul]
    exact hV.preimage continuous_subtypeVal
  · have he : rim ⁻¹' radialInterval v a b = ∅ := by
      apply eq_empty_iff_forall_notMem.2
      rintro u ⟨s, hs, hsb, he⟩
      have he' : (1 : ℝ) • (u : ℂ) = s • v := he
      have h1 := (radial_unique (by simp) hv zero_lt_one (lt_of_le_of_lt ha hs) he').1
      linarith
    rw [he]
    exact isOpen_empty

/-- The unit direction of a wheel point. -/
noncomputable def direction (z : WheelWithoutHub) : Circle :=
  ⟨‖val z‖⁻¹ • val z, by
    apply mem_sphere_zero_iff_norm.2
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _))]
    exact inv_mul_cancel₀ z.property.1.ne'⟩

/-- The direction map to the ordinary circle is continuous. -/
theorem continuous_direction : Continuous direction := by
  apply Continuous.subtype_mk
  exact (continuous_val.norm.inv₀ (fun z ↦ z.property.1.ne')).smul continuous_val

/-- A point is recovered from its radial coordinate and direction. -/
theorem radius_direction (z : WheelWithoutHub) :
    radius (direction z) ⟨‖val z‖, z.property⟩ = z := by
  apply val_injective
  change ‖val z‖ • (‖val z‖⁻¹ • val z) = val z
  rw [smul_smul, mul_inv_cancel₀ (show ‖val z‖ ≠ 0 from z.property.1.ne'), one_smul]

/-- Every wheel point can be joined to its point on the rim. -/
theorem joined_rim (z : WheelWithoutHub) : Joined z (rim (direction z)) := by
  have hc : IsPathConnected (Ioc (0 : ℝ) 1) := (convex_Ioc 0 1).isPathConnected ⟨1, by norm_num⟩
  let : PathConnectedSpace (Ioc (0 : ℝ) 1) :=
    isPathConnected_iff_pathConnectedSpace.mp hc
  have hj := (PathConnectedSpace.joined
    ⟨‖val z‖, z.property⟩ (⟨1, by norm_num⟩ : Ioc (0 : ℝ) 1)).map
    (continuous_radius (direction z))
  simpa only [radius_direction, rim] using hj

/-- The wheel is path connected. -/
instance : PathPreconnectedSpace WheelWithoutHub := by
  refine ⟨fun x y ↦ ?_⟩
  have hxy := (PathConnectedSpace.joined (direction x) (direction y)).map continuous_rim
  exact (joined_rim x).trans (hxy.trans (joined_rim y).symm)

/-- The closed equations for the proposed complete metric graph. -/
def metricGraph : Set (ℂ × RadialMetric) :=
  {p | ‖p.1‖ * (‖RadialMetric.toRad.symm p.2‖ + 1) = 1 ∧
    ‖p.1‖ • RadialMetric.toRad.symm p.2 = ‖RadialMetric.toRad.symm p.2‖ • p.1}

/-- These graph equations cut out a closed subset of the complete product. -/
theorem isClosed_metricGraph : IsClosed metricGraph := by
  have hw : Continuous (fun p : ℂ × RadialMetric ↦ RadialMetric.toRad.symm p.2) :=
    RadialMetric.continuous_symm_toRad.comp continuous_snd
  exact (isClosed_eq (continuous_fst.norm.mul (hw.norm.add continuous_const))
    continuous_const).inter
      (isClosed_eq (continuous_fst.norm.smul hw) (hw.norm.smul continuous_fst))

/-- Points on the graph project into the punctured closed disc. -/
def graphProjection (p : metricGraph) : WheelWithoutHub :=
  ⟨p.val.1, by
    have he := p.property.1
    have hn := norm_nonneg (RadialMetric.toRad.symm p.val.2)
    have hz := norm_nonneg p.val.1
    constructor
    · by_contra h
      have h0 : ‖p.val.1‖ = 0 := le_antisymm (le_of_not_gt h) hz
      rw [h0, zero_mul] at he
      norm_num at he
    · nlinarith⟩

/-- The first coordinate determines a graph point. -/
theorem graphProjection_injective : Function.Injective graphProjection := by
  intro p q hpq
  have hz : p.val.1 = q.val.1 := congrArg val hpq
  have hpos : 0 < ‖p.val.1‖ := (graphProjection p).property.1
  have hnorm : ‖RadialMetric.toRad.symm p.val.2‖ = ‖RadialMetric.toRad.symm q.val.2‖ := by
    have hp := p.property.1
    have hq := q.property.1
    rw [← hz] at hq
    nlinarith
  apply Subtype.ext
  apply Prod.ext hz
  apply RadialMetric.toRad.symm.injective
  apply smul_right_injective ℂ hpos.ne'
  dsimp only
  calc
    ‖p.val.1‖ • RadialMetric.toRad.symm p.val.2 =
        ‖RadialMetric.toRad.symm p.val.2‖ • p.val.1 := p.property.2
    _ = ‖RadialMetric.toRad.symm q.val.2‖ • q.val.1 := by rw [hnorm, hz]
    _ = ‖q.val.1‖ • RadialMetric.toRad.symm q.val.2 := q.property.2.symm
    _ = ‖p.val.1‖ • RadialMetric.toRad.symm q.val.2 := by rw [hz]

/-- Every wheel point has a representative on the closed graph. -/
theorem graphProjection_surjective : Function.Surjective graphProjection := by
  intro z
  let r := ‖val z‖
  have hr : 0 < r := z.property.1
  have hr1 : r ≤ 1 := z.property.2
  let d := r⁻¹ - 1
  have hd : 0 ≤ d := by
    dsimp [d]
    have hi : 1 ≤ r⁻¹ := (one_le_inv₀ hr).2 hr1
    linarith
  let w : ℂ := d • (direction z : ℂ)
  have hn : ‖w‖ = d := by simp only [w, norm_smul, Real.norm_eq_abs, abs_of_nonneg hd,
    Circle.norm_coe, mul_one]
  have hgraph : (val z, RadialMetric.toRad w) ∈ metricGraph := by
    change r * (‖w‖ + 1) = 1 ∧ r • w = ‖w‖ • val z
    rw [hn]
    constructor
    · dsimp [d]
      rw [sub_add_cancel, mul_inv_cancel₀ hr.ne']
    · change r • (d • (r⁻¹ • val z)) = d • val z
      rw [smul_smul, smul_smul]
      congr 1
      field_simp
  refine ⟨⟨(val z, RadialMetric.toRad w), hgraph⟩, ?_⟩
  exact val_injective rfl

/-- Radial depth for the complete metric graph, diverging at the missing hub. -/
noncomputable def depth (z : WheelWithoutHub) : ℝ := ‖val z‖⁻¹ - 1

/-- Depth is nonnegative on the closed disc. -/
theorem depth_nonneg (z : WheelWithoutHub) : 0 ≤ depth z :=
  sub_nonneg.mpr ((one_le_inv₀ z.property.1).2 z.property.2)

/-- Depth is continuous in the wheel topology. -/
theorem continuous_depth : Continuous depth :=
  (continuous_val.norm.inv₀ (fun z ↦ z.property.1.ne')).sub continuous_const

/-- The second coordinate of the complete metric graph. -/
noncomputable def graphCoordinate (z : WheelWithoutHub) : RadialMetric :=
  RadialMetric.toRad (depth z • (direction z : ℂ))

/-- Its distance to the radial origin is the depth. -/
theorem graphCoordinate_dist_zero (z : WheelWithoutHub) :
    dist (graphCoordinate z) (RadialMetric.toRad 0) = depth z := by
  rw [graphCoordinate, RadialMetric.dist_zero, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (depth_nonneg z), Circle.norm_coe, mul_one]

/-- Every point on an open spoke has its prescribed direction. -/
theorem direction_of_mem_radialInterval {z : WheelWithoutHub} {u : Circle}
    (hz : z ∈ radialInterval u 0 1) : direction z = u := by
  obtain ⟨r, hr, _, he⟩ := hz
  have hrec : ‖val z‖ • (direction z : ℂ) = val z := congrArg val (radius_direction z)
  exact Circle.ext (radial_unique (by simp) (by simp) z.property.1 hr (hrec.trans he)).2

/-- The complete metric graph coordinate is continuous. -/
theorem continuous_graphCoordinate : Continuous graphCoordinate := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : ‖val z‖ = 1
  · have hzero : graphCoordinate z = RadialMetric.toRad 0 := by
      apply dist_eq_zero.mp
      rw [graphCoordinate_dist_zero]
      simp [depth, hz]
    change Filter.Tendsto graphCoordinate (nhds z) (nhds (graphCoordinate z))
    rw [hzero, tendsto_iff_dist_tendsto_zero]
    simp_rw [graphCoordinate_dist_zero]
    have h : Tendsto depth (nhds z) (nhds (depth z)) := continuous_depth.continuousAt
    have hd : depth z = 0 := by simp [depth, hz]
    rwa [hd] at h
  · have hlt : ‖val z‖ < 1 := lt_of_le_of_ne z.property.2 hz
    have hmem : z ∈ radialInterval (direction z) 0 1 :=
      ⟨‖val z‖, z.property.1, hlt, (congrArg val (radius_direction z)).symm⟩
    have he : ∀ᶠ w in nhds z, direction w = direction z :=
      Filter.Eventually.mono ((isOpen_radialInterval (by simp) le_rfl le_rfl).mem_nhds hmem)
        fun _ hw ↦ direction_of_mem_radialInterval hw
    have hc : Continuous (fun w : WheelWithoutHub ↦
        RadialMetric.toRad (depth w • (direction z : ℂ))) := by
      change Continuous ((fun t : ℝ ↦ RadialMetric.toRad (t * (direction z : ℂ))) ∘ depth)
      exact (RadialMetric.isometry_line (by simp)).continuous.comp continuous_depth
    apply hc.continuousAt.congr_of_eventuallyEq
    filter_upwards [he] with w hw
    simp only [graphCoordinate, hw]

/-- A vector collinear with a nonzero vector is a real multiple of it. -/
theorem exists_smul_of_coll {w u : ℂ} (hu : u ≠ 0) (h : RadialMetric.Coll w u) :
    ∃ r : ℝ, w = r • u := by
  have h' : w.re * u.im = w.im * u.re := h
  by_cases hre : u.re = 0
  · have him : u.im ≠ 0 := fun hi ↦ hu (Complex.ext hre hi)
    have hw : w.re = 0 := by rw [hre, mul_zero] at h'; exact (mul_eq_zero.mp h').resolve_right him
    refine ⟨w.im / u.im, ?_⟩
    apply Complex.ext <;> simp [hre, hw, him]
  · refine ⟨w.re / u.re, ?_⟩
    apply Complex.ext
    · simp [hre]
    · simp only [Complex.smul_im, smul_eq_mul]
      field_simp
      nlinarith [h']

/-- A positive ray excluding the origin is open in the radial metric topology. -/
theorem isOpen_radialMetric_ray {u : ℂ} (hu : ‖u‖ = 1) :
    IsOpen {w : RadialMetric | ∃ t : ℝ, 0 < t ∧ w = RadialMetric.toRad (t • u)} := by
  rw [Metric.isOpen_iff]
  rintro _ ⟨t, ht, rfl⟩
  refine ⟨t, ht, ?_⟩
  intro y hy
  let w := RadialMetric.toRad.symm y
  have hdist : RadialMetric.rdist w (t • u) < t := hy
  have hcoll : RadialMetric.Coll w (t • u) := by
    by_contra h
    rw [RadialMetric.rdist_of_not_coll h, norm_smul, Real.norm_eq_abs,
      abs_of_pos ht, hu, mul_one] at hdist
    linarith [norm_nonneg w]
  have hcolu : RadialMetric.Coll w u := by
    change w.re * (t • u).im = w.im * (t • u).re at hcoll
    simp only [Complex.smul_im, Complex.smul_re, smul_eq_mul] at hcoll
    change w.re * u.im = w.im * u.re
    nlinarith
  have hune : u ≠ 0 := fun h ↦ by simp [h] at hu
  obtain ⟨s, hs⟩ := exists_smul_of_coll hune hcolu
  have hys : y = RadialMetric.toRad (s • u) := by
    apply RadialMetric.toRad.symm.injective
    exact hs
  have hst : |s - t| < t := by
    have h := (RadialMetric.isometry_line hu).dist_eq s t
    rw [Real.dist_eq] at h
    change dist y (RadialMetric.toRad (t • u)) < t at hy
    rw [hys] at hy
    change dist (RadialMetric.toRad (s * u)) (RadialMetric.toRad (t * u)) < t at hy
    rwa [h] at hy
  refine ⟨s, ?_, hys⟩
  have := (abs_lt.mp hst).1
  linarith

/-- The wheel point and its radial graph coordinate satisfy the graph equations. -/
theorem mem_metricGraph (z : WheelWithoutHub) :
    (val z, graphCoordinate z) ∈ metricGraph := by
  have hn : ‖RadialMetric.toRad.symm (graphCoordinate z)‖ = depth z := by
    change ‖depth z • (direction z : ℂ)‖ = depth z
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (depth_nonneg z), Circle.norm_coe, mul_one]
  change ‖val z‖ * (‖RadialMetric.toRad.symm (graphCoordinate z)‖ + 1) = 1 ∧ _
  rw [hn]
  constructor
  · simp only [depth, sub_add_cancel]
    exact mul_inv_cancel₀ z.property.1.ne'
  · change ‖val z‖ • (depth z • (‖val z‖⁻¹ • val z)) = depth z • val z
    rw [smul_smul, smul_smul]
    congr 1
    field_simp [show ‖val z‖ ≠ 0 from z.property.1.ne']

/-- The wheel maps to the closed graph. -/
noncomputable def graphLift (z : WheelWithoutHub) : metricGraph :=
  ⟨(val z, graphCoordinate z), mem_metricGraph z⟩

/-- Projection undoes the graph map. -/
theorem graphProjection_graphLift (z : WheelWithoutHub) : graphProjection (graphLift z) = z :=
  val_injective rfl

/-- The graph map undoes projection. -/
theorem graphLift_graphProjection (p : metricGraph) : graphLift (graphProjection p) = p :=
  graphProjection_injective (graphProjection_graphLift _)

/-- The map from the wheel to its metric graph is continuous. -/
theorem continuous_graphLift : Continuous graphLift :=
  (continuous_val.prodMk continuous_graphCoordinate).subtype_mk _

/-- At rim points, wheel neighborhoods contain Euclidean neighborhoods. -/
theorem exists_euclidean_nhds_of_rim {U : Set WheelWithoutHub} (hU : IsOpen U) :
    ∀ z, ‖val z‖ = 1 → z ∈ U →
      ∃ V : Set ℂ, IsOpen V ∧ val z ∈ V ∧ val ⁻¹' V ⊆ U := by
  change GenerateOpen _ U at hU
  induction hU with
  | basic U h =>
    intro z hz hzu
    rcases h with ⟨V, hV, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩
    · exact ⟨V, hV, hzu, subset_rfl⟩
    · obtain ⟨r, hr, hrb, he⟩ := hzu
      have hrpos : 0 < r := lt_of_le_of_lt ha hr
      have hn := congrArg norm he
      rw [hz, norm_smul, Real.norm_eq_abs, abs_of_pos hrpos, hu, mul_one] at hn
      exfalso
      linarith
  | univ =>
    intro z _ _
    exact ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  | inter U V _ _ hU hV =>
    intro z hz h
    obtain ⟨A, hAo, hAz, hAU⟩ := hU z hz h.1
    obtain ⟨B, hBo, hBz, hBV⟩ := hV z hz h.2
    exact ⟨A ∩ B, hAo.inter hBo, ⟨hAz, hBz⟩,
      fun _ hx ↦ ⟨hAU hx.1, hBV hx.2⟩⟩
  | sUnion S _ hS =>
    intro z hz h
    obtain ⟨U, hUS, hzU⟩ := mem_sUnion.1 h
    obtain ⟨V, hVo, hzV, hVU⟩ := hS U hUS z hz hzU
    exact ⟨V, hVo, hzV, hVU.trans (subset_sUnion_of_mem hUS)⟩

/-- A radial interval pulls back to an open interval in radius and an open positive ray. -/
theorem graphProjection_preimage_radial {u : ℂ} {a b : ℝ} (hu : ‖u‖ = 1)
    (ha : 0 ≤ a) (hb : b ≤ 1) :
    graphProjection ⁻¹' radialInterval u a b =
      {p : metricGraph | ‖p.val.1‖ ∈ Ioo a b} ∩
      {p : metricGraph | ∃ t : ℝ, 0 < t ∧ p.val.2 = RadialMetric.toRad (t • u)} := by
  ext p
  let z := graphProjection p
  constructor
  · rintro ⟨r, har, hrb, hzr⟩
    have hr : 0 < r := lt_of_le_of_lt ha har
    have hz : ‖val z‖ = r := by
      change ‖val (graphProjection p)‖ = r
      rw [hzr, norm_smul, Real.norm_eq_abs, abs_of_pos hr, hu, mul_one]
    have hdir : (direction z : ℂ) = u := by
      have hrec := congrArg val (radius_direction z)
      exact (radial_unique (by simp) hu z.property.1 hr (hrec.trans hzr)).2
    have hd : 0 < depth z := by
      change 0 < ‖val z‖⁻¹ - 1
      rw [hz]
      have hi : 1 < r⁻¹ := (one_lt_inv₀ hr).2 (lt_of_lt_of_le hrb hb)
      linarith
    refine ⟨⟨hz.symm ▸ har, hz.symm ▸ hrb⟩, depth z, hd, ?_⟩
    have hp := congrArg (fun q : metricGraph ↦ q.val.2) (graphLift_graphProjection p)
    change graphCoordinate z = p.val.2 at hp
    rw [← hp]
    simp only [graphCoordinate, hdir]
  · rintro ⟨⟨har, hrb⟩, t, ht, hp⟩
    refine ⟨‖p.val.1‖, har, hrb, ?_⟩
    have hn : ‖RadialMetric.toRad.symm p.val.2‖ = t := by
      rw [hp]
      simp only [Equiv.symm_apply_apply, norm_smul, Real.norm_eq_abs, abs_of_pos ht, hu, mul_one]
    have he := p.property.2
    rw [hn, hp] at he
    change ‖p.val.1‖ • (t • u) = t • p.val.1 at he
    apply (smul_right_injective ℂ ht.ne')
    change t • p.val.1 = t • (‖p.val.1‖ • u)
    rw [← he, smul_comm]

/-- The graph projection is continuous for the defining wheel topology. -/
theorem continuous_graphProjection : Continuous graphProjection := by
  apply continuous_generateFrom_iff.2
  rintro U (⟨V, hV, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩)
  · exact hV.preimage (continuous_fst.comp continuous_subtypeVal)
  · rw [graphProjection_preimage_radial hu ha hb]
    exact (isOpen_Ioo.preimage (continuous_fst.comp continuous_subtypeVal).norm).inter
      ((isOpen_radialMetric_ray hu).preimage (continuous_snd.comp continuous_subtypeVal))

/-- The defining wheel topology is the topology of the closed metric graph. -/
noncomputable def graphHomeomorph : WheelWithoutHub ≃ₜ metricGraph where
  toFun := graphLift
  invFun := graphProjection
  left_inv := graphProjection_graphLift
  right_inv := graphLift_graphProjection
  continuous_toFun := continuous_graphLift
  continuous_invFun := continuous_graphProjection

/-- The wheel admits a complete compatible metric. -/
instance : IsCompletelyMetrizableSpace WheelWithoutHub := by
  let : IsCompletelyMetrizableSpace metricGraph := isClosed_metricGraph.isCompletelyMetrizableSpace
  exact graphHomeomorph.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- Every circle strictly inside the rim is closed and discrete. -/
theorem isDiscrete_level {r : ℝ} (hr : 0 < r) (hr1 : r < 1) :
    IsDiscrete {z : WheelWithoutHub | ‖val z‖ = r} := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro z hz
  change ‖val z‖ = r at hz
  refine ⟨radialInterval (direction z) 0 1,
    isOpen_radialInterval (by simp) le_rfl le_rfl, ?_⟩
  ext w
  constructor
  · rintro ⟨hw, hwr⟩
    have hd := direction_of_mem_radialInterval hw
    apply mem_singleton_iff.2
    apply val_injective
    have hwrec := congrArg val (radius_direction w)
    have hzrec := congrArg val (radius_direction z)
    change ‖val w‖ • (direction w : ℂ) = val w at hwrec
    change ‖val z‖ • (direction z : ℂ) = val z at hzrec
    change ‖val w‖ = r at hwr
    rw [← hwrec, ← hzrec, hwr, hz, hd]
  · rintro rfl
    refine ⟨⟨r, hr, hr1, ?_⟩, hz⟩
    have he := congrArg val (radius_direction w)
    change ‖val w‖ • (direction w : ℂ) = val w at he
    rw [hz] at he
    exact he.symm

/-- Every nonempty open subset of the ordinary circle is infinite. -/
theorem circle_open_infinite {V : Set Circle} (hV : IsOpen V) (hne : V.Nonempty) :
    V.Infinite := by
  intro hf
  obtain ⟨u, hu⟩ := hne
  have hopen : IsOpen ({u} : Set Circle) :=
    isOpen_singleton_of_finite_mem_nhds u (hV.mem_nhds hu) hf
  have he : ({u} : Set Circle) = Set.univ :=
    (IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ (singleton_nonempty u))
  have hall : ∀ v : Circle, v = u := fun v ↦ mem_singleton_iff.mp (he.symm ▸ mem_univ v)
  exact TopologyByExample.Circle.one_ne_neg_one ((hall 1).trans (hall (-1)).symm)

/-- No compact neighbourhood exists at the rim point in direction one. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace WheelWithoutHub := by
  intro h
  obtain ⟨K, hK, hKz⟩ := h.exists_compact_mem_nhds (rim 1)
  obtain ⟨U, hUK, hU, hzU⟩ := mem_nhds_iff.mp hKz
  obtain ⟨V, hV, hzV, hVU⟩ :=
    exists_euclidean_nhds_of_rim hU (rim 1) (by simp [rim, radius, val]) hzU
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.mp hV (val (rim 1)) hzV
  let d : ℝ := min (ε / 2) (1 / 2)
  have hd : 0 < d := lt_min (by positivity) (by norm_num)
  have hdε : d ≤ ε / 2 := min_le_left _ _
  have hd1 : d ≤ 1 / 2 := min_le_right _ _
  let r := 1 - d
  have hr : 0 < r := by dsimp [r]; linarith
  have hr1 : r < 1 := by dsimp [r]; linarith
  have hrV : (r : ℂ) ∈ V := by
    apply hεV
    change dist (r : ℂ) (val (rim 1)) < ε
    have hone : val (rim 1) = 1 := by simp [rim, radius, val]
    rw [hone, Complex.dist_eq]
    have hn : ‖(r : ℂ) - 1‖ = d := by
      rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
      dsimp [r]
      rw [sub_sub_cancel_left, abs_neg, abs_of_pos hd]
    rw [hn]
    linarith
  let A : Set Circle := {u | r • (u : ℂ) ∈ V}
  have hAo : IsOpen A := by
    change IsOpen ((fun u : Circle ↦ r • (u : ℂ)) ⁻¹' V)
    exact hV.preimage ((continuous_const : Continuous (fun _ : Circle ↦ r)).smul
      (continuous_subtypeVal : Continuous (fun u : Circle ↦ (u : ℂ))))
  have hAne : A.Nonempty := ⟨1, by simpa [A] using hrV⟩
  have hAi := circle_open_infinite hAo hAne
  let S : Set WheelWithoutHub := {z | ‖val z‖ = r}
  have hSc : IsClosed S := isClosed_eq continuous_val.norm continuous_const
  have hSf : (K ∩ S).Finite :=
    (hK.inter_right hSc).finite ((isDiscrete_level hr hr1).mono inter_subset_right)
  let f : Circle → WheelWithoutHub := fun u ↦ radius u ⟨r, hr, hr1.le⟩
  have hf : Function.Injective f := by
    intro u v huv
    apply Circle.ext
    have he := congrArg val huv
    exact smul_right_injective ℂ hr.ne' he
  apply hAi
  apply Set.Finite.of_finite_image (f := f) _ hf.injOn
  apply hSf.subset
  rintro _ ⟨u, hu, rfl⟩
  refine ⟨hUK (hVU hu), ?_⟩
  change ‖r • (u : ℂ)‖ = r
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, Circle.norm_coe, mul_one]

/-- A collar above radial level a over a subset of the rim. -/
def collar (a : ℝ) (V : Set Circle) : Set WheelWithoutHub :=
  {z | a < ‖val z‖ ∧ direction z ∈ V}

/-- Collars over open rim sets are open. -/
theorem isOpen_collar {a : ℝ} {V : Set Circle} (hV : IsOpen V) : IsOpen (collar a V) :=
  (isOpen_lt continuous_const continuous_val.norm).inter (hV.preimage continuous_direction)

/-- The high part of a radius is continuously parametrised by a real interval. -/
noncomputable def radiusTail (u : Circle) (a : ℝ) (ha : 0 ≤ a) (r : Ioc a 1) :
    WheelWithoutHub := radius u ⟨r, lt_of_le_of_lt ha r.property.1, r.property.2⟩

/-- Continuity of the high-radius parametrisation. -/
theorem continuous_radiusTail (u : Circle) (a : ℝ) (ha : 0 ≤ a) :
    Continuous (radiusTail u a ha) :=
  (continuous_radius u).comp (continuous_subtypeVal.subtype_mk _)

/-- A radial point has its specified direction. -/
theorem direction_radius (u : Circle) (r : Ioc (0 : ℝ) 1) : direction (radius u r) = u := by
  apply Circle.ext
  have he := congrArg val (radius_direction (radius u r))
  have hn : ‖val (radius u r)‖ = (r : ℝ) := by
    change ‖(r : ℝ) • (u : ℂ)‖ = (r : ℝ)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos r.property.1, Circle.norm_coe, mul_one]
  change ‖val (radius u r)‖ • (direction (radius u r) : ℂ) = (r : ℝ) • (u : ℂ) at he
  rw [hn] at he
  exact smul_right_injective ℂ r.property.1.ne' he

/-- A collar point joins its rim point within the collar. -/
theorem joinedIn_collar_rim {a : ℝ} (ha : 0 ≤ a) {V : Set Circle}
    {z : WheelWithoutHub} (hz : z ∈ collar a V) : JoinedIn (collar a V) z (rim (direction z)) := by
  have ha1 : a < 1 := lt_of_lt_of_le hz.1 z.property.2
  have hc := (convex_Ioc a 1).isPathConnected (show (Ioc a (1 : ℝ)).Nonempty from ⟨1, ha1, le_rfl⟩)
  let : PathConnectedSpace (Ioc a (1 : ℝ)) := isPathConnected_iff_pathConnectedSpace.mp hc
  let p : Ioc a (1 : ℝ) := ⟨‖val z‖, hz.1, z.property.2⟩
  let q : Ioc a (1 : ℝ) := ⟨1, ha1, le_rfl⟩
  have hj := (joinedIn_univ.mpr (PathConnectedSpace.joined p q)).map
    (continuous_radiusTail (direction z) a ha).continuousOn
  have hsub : radiusTail (direction z) a ha '' Set.univ ⊆ collar a V := by
    rintro _ ⟨r, _, rfl⟩
    constructor
    · change a < ‖(r : ℝ) • (direction z : ℂ)‖
      simpa only [norm_smul, Real.norm_eq_abs, abs_of_pos (lt_of_le_of_lt ha r.property.1),
        Circle.norm_coe, mul_one] using r.property.1
    · change direction (radius (direction z) _) ∈ V
      rw [direction_radius]
      exact hz.2
  have h := hj.mono hsub
  simpa only [radiusTail, p, q, radius_direction, rim] using h

/-- Collars over path-connected rim sets are path connected. -/
theorem isPathConnected_collar {a : ℝ} (ha : 0 ≤ a) (ha1 : a < 1)
    {V : Set Circle} (hV : IsPathConnected V) : IsPathConnected (collar a V) := by
  obtain ⟨u, hu⟩ := hV.nonempty
  have hrim : ∀ v ∈ V, rim v ∈ collar a V := by
    intro v hv
    constructor
    · simpa [rim, radius, val] using ha1
    · change direction (radius v _) ∈ V
      rw [direction_radius]
      exact hv
  refine ⟨rim u, hrim u hu, fun z hz ↦ ?_⟩
  have hj := (hV.joinedIn u hu (direction z) hz.2).map continuous_rim.continuousOn
  have hj' := hj.mono (show rim '' V ⊆ collar a V from by
    rintro _ ⟨v, hv, rfl⟩; exact hrim v hv)
  exact hj'.trans (joinedIn_collar_rim ha hz).symm

/-- The open interior of a radius. -/
noncomputable def radiusOpen (u : Circle) (r : Ioo (0 : ℝ) 1) : WheelWithoutHub :=
  radius u ⟨r, r.property.1, r.property.2.le⟩

/-- The open-radius parametrisation is continuous. -/
theorem continuous_radiusOpen (u : Circle) : Continuous (radiusOpen u) :=
  (continuous_radius u).comp (continuous_subtypeVal.subtype_mk _)

/-- Open subsets of an open radius are open in the wheel. -/
theorem isOpenMap_radiusOpen (u : Circle) : IsOpenMap (radiusOpen u) := by
  intro W hW
  let A : Set ℝ := Subtype.val '' W
  have hA : IsOpen A := isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap W hW
  have he : radiusOpen u '' W = radialInterval u 0 1 ∩ (fun z ↦ ‖val z‖) ⁻¹' A := by
    ext z
    constructor
    · rintro ⟨r, hr, rfl⟩
      refine ⟨⟨r, r.property.1, r.property.2, rfl⟩, ?_⟩
      have hn : ‖val (radiusOpen u r)‖ = (r : ℝ) := by
        change ‖(r : ℝ) • (u : ℂ)‖ = (r : ℝ)
        rw [norm_smul, Real.norm_eq_abs, abs_of_pos r.property.1, Circle.norm_coe, mul_one]
      change ‖val (radiusOpen u r)‖ ∈ A
      rw [hn]
      exact mem_image_of_mem _ hr
    · rintro ⟨⟨r, hr, hr1, he⟩, ⟨s, hs, hsz⟩⟩
      refine ⟨s, hs, ?_⟩
      apply val_injective
      have hn : ‖val z‖ = r := by
        rw [he, norm_smul, Real.norm_eq_abs, abs_of_pos hr, Circle.norm_coe, mul_one]
      change (s : ℝ) • (u : ℂ) = val z
      change (s : ℝ) = ‖val z‖ at hsz
      rw [hsz, hn, he]
  rw [he]
  exact (isOpen_radialInterval (by simp) le_rfl le_rfl).inter (hA.preimage continuous_val.norm)

/-- Interior points have arbitrarily small open path-connected radial neighborhoods. -/
theorem exists_pathConnected_nhds_interior {z : WheelWithoutHub} (hz : ‖val z‖ < 1)
    {U : Set WheelWithoutHub} (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ W : Set WheelWithoutHub, IsOpen W ∧ z ∈ W ∧ IsPathConnected W ∧ W ⊆ U := by
  let r : Ioo (0 : ℝ) 1 := ⟨‖val z‖, z.property.1, hz⟩
  have he : radiusOpen (direction z) r = z := radius_direction z
  let : LocallyPathConnectedSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0 : ℝ) 1).locallyPathConnectedSpace
  obtain ⟨W, ⟨hWo, hrW, hWp⟩, hWU⟩ := (isOpen_isPathConnected_basis r).mem_iff.mp
    (((hU.preimage (continuous_radiusOpen (direction z))).mem_nhds (by
      change radiusOpen (direction z) r ∈ U
      rw [he]
      exact hzU)))
  refine ⟨radiusOpen (direction z) '' W, isOpenMap_radiusOpen _ W hWo,
    ⟨r, hrW, he⟩, hWp.image (continuous_radiusOpen _),
    image_subset_iff.mpr hWU⟩

/-- Rim points have arbitrarily small open path-connected collars. -/
theorem exists_pathConnected_nhds_rim {z : WheelWithoutHub} (hz : ‖val z‖ = 1)
    {U : Set WheelWithoutHub} (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ W : Set WheelWithoutHub, IsOpen W ∧ z ∈ W ∧ IsPathConnected W ∧ W ⊆ U := by
  obtain ⟨O, hO, hzO, hOU⟩ := exists_euclidean_nhds_of_rim hU z hz hzU
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.mp hO (val z) hzO
  let : LocallyPathConnectedSpace Circle := TopologyByExample.Circle.locallyPathConnectedSpace
  obtain ⟨V, ⟨hVo, hzV, hVp⟩, hVB⟩ := (isOpen_isPathConnected_basis (direction z)).mem_iff.mp
    (Metric.ball_mem_nhds (direction z) (by positivity : (0 : ℝ) < ε / 2))
  let a : ℝ := max 0 (1 - ε / 2)
  have ha : 0 ≤ a := le_max_left _ _
  have ha1 : a < 1 := max_lt_iff.mpr ⟨by norm_num, by linarith⟩
  have haε : 1 - ε / 2 ≤ a := le_max_right _ _
  refine ⟨collar a V, isOpen_collar hVo, ⟨by rw [hz]; exact ha1, hzV⟩,
    isPathConnected_collar ha ha1 hVp, ?_⟩
  intro w hw
  apply hOU
  apply hεO
  have hwε : 1 - ‖val w‖ < ε / 2 := by linarith [hw.1]
  have hd : dist (direction w : ℂ) (direction z : ℂ) < ε / 2 := hVB hw.2
  have hzw : val z = (direction z : ℂ) := by
    have he := congrArg val (radius_direction z)
    change ‖val z‖ • (direction z : ℂ) = val z at he
    simpa only [hz, one_smul] using he.symm
  have hwd : dist (val w) (direction w : ℂ) = 1 - ‖val w‖ := by
    rw [dist_eq_norm]
    have he := congrArg val (radius_direction w)
    change ‖val w‖ • (direction w : ℂ) = val w at he
    have hsub : val w - (direction w : ℂ) = (‖val w‖ - 1) • (direction w : ℂ) := by
      rw [sub_smul, one_smul, he]
    rw [hsub, norm_smul, Real.norm_eq_abs, Circle.norm_coe, mul_one,
      abs_of_nonpos (sub_nonpos.mpr (show ‖val w‖ ≤ 1 from w.property.2))]
    ring
  change dist (val w) (val z) < ε
  rw [hzw]
  have ht := dist_triangle (val w) (direction w : ℂ) (direction z : ℂ)
  rw [hwd] at ht
  linarith

/-- The wheel is locally path connected, using radial intervals inside and collars at the rim. -/
instance : LocallyPathConnectedSpace WheelWithoutHub := by
  constructor
  intro z
  rw [hasBasis_self]
  intro U hU
  obtain ⟨O, hOU, hO, hzO⟩ := mem_nhds_iff.mp hU
  have hex : ∃ W : Set WheelWithoutHub, IsOpen W ∧ z ∈ W ∧ IsPathConnected W ∧ W ⊆ O := by
    by_cases hz : ‖val z‖ = 1
    · exact exists_pathConnected_nhds_rim hz hO hzO
    · exact exists_pathConnected_nhds_interior (lt_of_le_of_ne z.property.2 hz) hO hzO
  obtain ⟨W, hWo, hzW, hWp, hWO⟩ := hex
  exact ⟨W, hWo.mem_nhds hzW, hWp, hWO.trans hOU⟩

end WheelWithoutHub

end TopologyByExample

end

end _Consolidated_013
