/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Basic.Finite.Sigma
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Germ.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.ZMod

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp3311`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3311/Basic.lean
section _Consolidated_001

/-!
# The Bohr topology of a discrete vector space over `𝔽_p`

For a module `V` over `ZMod p`, `linTop p V` is the coarsest topology making every linear
functional `V → ZMod p` continuous for the discrete topology on `ZMod p`. Its neighbourhoods of
a point `x` are the sets containing `{y | φ y = φ x for all φ ∈ F}` for a finite set `F` of
functionals (`mem_nhds_linTop`).

Every circle-valued character of `V` is `ZMod.toCircle ∘ φ` for a linear functional `φ`
(`exists_linearMap_of_monoidHom`), and `ZMod.toCircle` induces the discrete topology on
`ZMod p`. Hence the Bohr topology of the discrete group `Multiplicative V` (the initial topology
of all its characters) is `linTop p V` (`bohr_eq_linTop`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Bohr


variable (p : ℕ) (V : Type*) [AddCommGroup V] [Module (ZMod p) V]

/-- The coarsest topology making all linear functionals to the discrete `ZMod p` continuous. -/
@[instance_reducible]
def linTop : TopologicalSpace V :=
  ⨅ φ : V →ₗ[ZMod p] ZMod p, TopologicalSpace.induced φ ⊥

variable {p V}

/-- Neighbourhoods in `linTop`, as an infimum of principal filters. -/
theorem nhds_linTop (x : V) :
    @nhds V (linTop p V) x = ⨅ φ : V →ₗ[ZMod p] ZMod p, 𝓟 {y | φ y = φ x} := by
  rw [linTop, nhds_iInf]
  congr 1; ext φ : 1
  rw [nhds_induced]
  rw [@nhds_discrete _ ⊥ ⟨rfl⟩, comap_pure]
  rfl

/-- Neighbourhoods in `linTop`: finitely many functionals. -/
theorem mem_nhds_linTop {x : V} {s : Set V} :
    s ∈ @nhds V (linTop p V) x ↔
      ∃ F : Finset (V →ₗ[ZMod p] ZMod p), {y | ∀ φ ∈ F, φ y = φ x} ⊆ s := by
  rw [nhds_linTop, mem_iInf_finite]
  simp only [iInf_principal_finset, mem_principal]
  refine exists_congr fun F => ?_
  rw [show (⋂ φ ∈ F, {y | φ y = φ x}) = {y | ∀ φ ∈ F, φ y = φ x} by ext; simp]



variable {p : ℕ} [NeZero p]

/-- A `p`-th root of unity in the circle is in the image of `ZMod.toCircle`. -/
theorem exists_toCircle_eq {z : Circle} (hz : z ^ p = 1) : ∃ k : ZMod p, ZMod.toCircle k = z := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [← Circle.exp_nsmul, Circle.exp_eq_one] at hz
  obtain ⟨n, hn⟩ := hz
  refine ⟨n, ?_⟩
  have hp : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne p)
  have ht : t = 2 * Real.pi * n / p := by
    rw [nsmul_eq_mul] at hn; field_simp; linarith
  apply Subtype.ext
  rw [ZMod.toCircle_intCast, Circle.coe_exp, ht]
  push_cast
  ring_nf

/-- `ZMod.toCircle` induces the discrete topology. -/
theorem induced_toCircle :
    TopologicalSpace.induced (ZMod.toCircle : ZMod p → Circle) inferInstance = ⊥ := by
  let t : TopologicalSpace (ZMod p) := TopologicalSpace.induced ZMod.toCircle inferInstance
  have he : Topology.IsEmbedding (ZMod.toCircle : ZMod p → Circle) :=
    ⟨⟨rfl⟩, ZMod.injective_toCircle⟩
  have : T2Space (ZMod p) := he.t2Space
  exact (Finite.instDiscreteTopology (X := ZMod p)).eq_bot

variable {V : Type*} [AddCommGroup V] [Module (ZMod p) V]

/-- Every circle-valued character of an `𝔽_p`-vector space is `toCircle ∘ φ`. -/
theorem exists_linearMap_of_monoidHom (χ : Multiplicative V →* Circle) :
    ∃ φ : V →ₗ[ZMod p] ZMod p, ∀ v : V, χ (Multiplicative.ofAdd v) = ZMod.toCircle (φ v) := by
  have h : ∀ v : V, ∃ k : ZMod p, ZMod.toCircle k = χ (Multiplicative.ofAdd v) := by
    intro v
    apply exists_toCircle_eq
    rw [← map_pow, ← ofAdd_nsmul]
    have : p • v = 0 := by
      rw [← Nat.cast_smul_eq_nsmul (ZMod p), ZMod.natCast_self, zero_smul]
    rw [this, ofAdd_zero, map_one]
  choose ψ hψ using h
  let f : V →+ ZMod p :=
    { toFun := ψ
      map_zero' := ZMod.injective_toCircle (by
        rw [hψ, ofAdd_zero, map_one, AddChar.map_zero_eq_one])
      map_add' := fun v w => ZMod.injective_toCircle (by
        rw [hψ, AddChar.map_add_eq_mul, hψ, hψ, ofAdd_add, map_mul]) }
  exact ⟨f.toZModLinearMap p, fun v => (hψ v).symm⟩




/-- The Bohr topology of the discrete group `Multiplicative V` is `linTop`. -/
theorem bohr_eq_linTop [TopologicalSpace (Multiplicative V)] [DiscreteTopology (Multiplicative V)] :
    (⨅ χ : {f : Multiplicative V →* Circle // Continuous f},
        TopologicalSpace.induced (χ.val : Multiplicative V → Circle) inferInstance) =
      linTop p V := by
  apply le_antisymm
  · refine le_iInf fun φ => ?_
    let χ : Multiplicative V →* Circle :=
      (ZMod.toCircle.compAddMonoidHom φ.toAddMonoidHom).toMonoidHom
    refine (iInf_le _ ⟨χ, continuous_of_discreteTopology⟩).trans_eq ?_
    change TopologicalSpace.induced (ZMod.toCircle ∘ φ) _ = _
    rw [← induced_compose, induced_toCircle]
  · refine le_iInf fun χ => ?_
    obtain ⟨φ, hφ⟩ := exists_linearMap_of_monoidHom (p := p) χ.val
    have : (χ.val : Multiplicative V → Circle) = ZMod.toCircle ∘ φ ∘ Multiplicative.toAdd :=
      funext fun v => hφ v
    refine (iInf_le _ φ).trans_eq ?_
    rw [this, ← induced_compose, induced_toCircle]
    rfl

end TopologyByExample.Bohr

end
end _Consolidated_001

-- Source: TbeOp3311/Kunen41Combinatorics.lean
section _Consolidated_002

/-!
# Combinatorics for the last step of Kunen's theorem on Bohr topologies

This file proves the finite and Ramsey-theoretic facts behind the final step of Kunen's proof
that the Bohr topologies of the countable vector spaces over `𝔽₂` and `𝔽₃` are not homeomorphic.

Fix an enumeration `enum : ℕ ≃ ℚ` of the rationals. To a finite set `A` of naturals we attach the
weight `posMonoInd A ∈ ZMod 3`, equal to `1` when `enum` takes positive values on `A` and is
strictly increasing on `A`, and `0` otherwise. The main result,
`exists_paired_sum_ne_zero`, says: if `c` is a nonzero function on the subsets of `Fin 4`
whose support consists of sets of one fixed size, then for every colouring of `ℕ` with finitely
many colours there is a strictly increasing `4`-tuple `α` whose entries split into two pairs of
equal colour, and such that `∑ s, c s * posMonoInd (α '' s) ≠ 0`.

The proof distinguishes two cases.
* If the sets in the support of `c` are singletons, we choose two positions whose coefficients
  have nonzero sum, place them at naturals with positive image under `enum` and a common colour,
  and the other two positions at naturals with negative image and a common colour.
* Otherwise a finite check gives a permutation pattern `ρ` of `Fin 4` that is increasing on the
  first set of the support (in a suitable order) and on no later one. Some colour is dense,
  under `enum`, in an interval of positive rationals; we realise the pattern `ρ` there by a
  monochromatic tuple.

The second case is Kunen's Lemma 4.3 (a Sierpiński-type colouring by comparing the order of the
naturals with an order of type `ℚ`) specialised to `4`-tuples; the permutation patterns that
Kunen describes for general arity are found here by a finite check (`exists_pattern`) carried out
by kernel computation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Bohr

/-- The four entries of a tuple can be split into two pairs such that the entries of each pair
have the same colour under `κ`. -/
def Paired {T : Type*} (κ : ℕ → T) (α : Fin 4 → ℕ) : Prop :=
  (κ (α 0) = κ (α 1) ∧ κ (α 2) = κ (α 3)) ∨ (κ (α 0) = κ (α 2) ∧ κ (α 1) = κ (α 3)) ∨
    (κ (α 0) = κ (α 3) ∧ κ (α 1) = κ (α 2))

namespace Kunen41

/-- A fixed enumeration of the rationals by the naturals. -/
noncomputable def enum : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- The weight of a finite set `A` of naturals: `1` if `enum` is positive and strictly increasing
on `A`, and `0` otherwise. -/
noncomputable def posMonoInd (A : Finset ℕ) : ZMod 3 := by
  classical
  exact if (∀ n ∈ A, 0 < enum n) ∧ StrictMonoOn enum (A : Set ℕ) then 1 else 0

/-- An integer used to order the subsets of `Fin 4` in `exists_pattern`. -/
def subsetKey (s : Finset (Fin 4)) : ℕ := ∑ j ∈ s, 2 ^ (3 - (j : ℕ))

/-- A map `ρ : Fin 4 → Fin 4` is strictly increasing on the set `s`. -/
def IncOn (ρ : Fin 4 → Fin 4) (s : Finset (Fin 4)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a < b → ρ a < ρ b

/-- Increase on a set of positions is decidable. -/
instance (ρ : Fin 4 → Fin 4) (s : Finset (Fin 4)) : Decidable (IncOn ρ s) := by
  unfold IncOn
  infer_instance

/-- The finite check: for every subset `s` of `Fin 4` that is not a singleton there is a
permutation `ρ` of `Fin 4` increasing on `s` and on no other subset of the same size with a key
at least that of `s`. -/
theorem exists_pattern : ∀ s : Finset (Fin 4), s.card ≠ 1 →
    ∃ ρ : Fin 4 → Fin 4, (∀ i j, ρ i = ρ j → i = j) ∧ IncOn ρ s ∧
      ∀ s' : Finset (Fin 4), s'.card = s.card → s' ≠ s → subsetKey s ≤ subsetKey s' →
        ¬ IncOn ρ s' := by
  decide +kernel

/-- The finite check for singletons: a nonzero vector of four elements of `ZMod 3` has two
entries with nonzero sum. -/
theorem exists_pair_sum_ne_zero : ∀ v : Fin 4 → ZMod 3, v ≠ 0 → ∃ m₀ m₁ : Fin 4, m₀ < m₁ ∧
    ∑ j, v j * (if j = m₀ ∨ j = m₁ then 1 else 0) ≠ 0 := by
  decide

/-- Given infinitely many candidates for each entry, there is a strictly increasing `4`-tuple
choosing its `j`-th entry among the candidates for `j`. -/
theorem exists_strictMono_mem (A : Fin 4 → Set ℕ) (hA : ∀ j, (A j).Infinite) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ ∀ j, α j ∈ A j := by
  obtain ⟨n₀, h₀⟩ := (hA 0).nonempty
  obtain ⟨n₁, h₁, h₀₁⟩ := (hA 1).exists_gt n₀
  obtain ⟨n₂, h₂, h₁₂⟩ := (hA 2).exists_gt n₁
  obtain ⟨n₃, h₃, h₂₃⟩ := (hA 3).exists_gt n₂
  refine ⟨![n₀, n₁, n₂, n₃], Fin.strictMono_iff_lt_succ.2 fun i => ?_, fun j => ?_⟩
  · fin_cases i <;> simpa
  · fin_cases j <;> simpa

/-- Pigeonhole: some colour class meets an infinite set in an infinite set. -/
theorem exists_infinite_colour {T : Type*} [Finite T] (κ : ℕ → T) {P : Set ℕ}
    (hP : P.Infinite) : ∃ t, {n | κ n = t ∧ n ∈ P}.Infinite := by
  by_contra h
  simp only [not_exists, Set.not_infinite] at h
  refine hP ((Set.finite_iUnion h).subset fun n hn => ?_)
  exact Set.mem_iUnion.2 ⟨κ n, rfl, hn⟩

/-- A colour `t` is dense in the interval `[a, b]` (under `enum`): every open subinterval
contains the images of infinitely many naturals of colour `t`. -/
def DenseIn {T : Type*} (κ : ℕ → T) (t : T) (a b : ℚ) : Prop :=
  ∀ x y, a ≤ x → x < y → y ≤ b → {n | κ n = t ∧ enum n ∈ Set.Ioo x y}.Infinite

/-- If the colours in `C` jointly are dense in `[a, b]`, then some colour is dense in a
subinterval. -/
theorem exists_denseIn_aux {T : Type*} (κ : ℕ → T) (C : Finset T) :
    ∀ a b : ℚ, a < b →
      (∀ x y, a ≤ x → x < y → y ≤ b → {n | κ n ∈ C ∧ enum n ∈ Set.Ioo x y}.Infinite) →
      ∃ t a' b', a ≤ a' ∧ a' < b' ∧ DenseIn κ t a' b' := by
  classical
  induction C using Finset.induction_on with
  | empty =>
    intro a b hab h
    simpa using h a b le_rfl hab le_rfl
  | insert t₀ C _ ih =>
    intro a b hab h
    by_cases hd : DenseIn κ t₀ a b
    · exact ⟨t₀, a, b, le_rfl, hab, hd⟩
    simp only [DenseIn, not_forall, Set.not_infinite] at hd
    obtain ⟨x, y, hax, hxy, hyb, hfin⟩ := hd
    obtain ⟨t, a', b', hxa', hab', hd'⟩ := ih x y hxy fun x' y' hx' hxy' hy' => by
      refine ((h x' y' (hax.trans hx') hxy' (hy'.trans hyb)).sdiff hfin).mono ?_
      rintro n ⟨⟨hn, hn'⟩, hn''⟩
      rcases Finset.mem_insert.1 hn with hn | hn
      · exact absurd ⟨hn, hx'.trans_lt hn'.1, hn'.2.trans_le hy'⟩ hn''
      · exact ⟨hn, hn'⟩
    exact ⟨t, a', b', hax.trans hxa', hab', hd'⟩

/-- For a colouring of `ℕ` with finitely many colours, some colour is dense in an interval of
nonnegative rationals. -/
theorem exists_denseIn {T : Type*} [Finite T] (κ : ℕ → T) :
    ∃ t a b, 0 ≤ a ∧ a < b ∧ DenseIn κ t a b := by
  classical
  have := Fintype.ofFinite T
  refine exists_denseIn_aux κ Finset.univ 0 1 one_pos fun x y _ hxy _ => ?_
  refine ((Set.Ioo_infinite hxy).preimage ?_).mono fun n hn => ⟨Finset.mem_univ _, hn⟩
  rw [enum.surjective.range_eq]
  exact Set.subset_univ _

/-- In an interval where colour `t` is dense, every permutation pattern is realised by a
strictly increasing monochromatic tuple. -/
theorem exists_strictMono_pattern {T : Type*} {κ : ℕ → T} {t : T} {a b : ℚ} (hab : a < b)
    (hd : DenseIn κ t a b) {ρ : Fin 4 → Fin 4} (hρ : Function.Injective ρ) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ (∀ j, κ (α j) = t ∧ a < enum (α j)) ∧
      ∀ i j, enum (α i) < enum (α j) ↔ ρ i < ρ j := by
  set d := (b - a) / 4 with hd_def
  have hd0 : 0 < d := by rw [hd_def]; linarith
  have hb : b = a + 4 * d := by rw [hd_def]; ring
  obtain ⟨α, hα, hmem⟩ := exists_strictMono_mem
    (fun j => {n | κ n = t ∧ enum n ∈ Set.Ioo (a + ((ρ j : ℕ) : ℚ) * d)
      (a + (((ρ j : ℕ) : ℚ) + 1) * d)}) fun j => by
    have hk : ((ρ j : ℕ) : ℚ) + 1 ≤ 4 := by
      have := (ρ j).isLt
      exact_mod_cast this
    refine hd _ _ ?_ ?_ ?_
    · have : 0 ≤ ((ρ j : ℕ) : ℚ) * d := by positivity
      linarith
    · linarith
    · nlinarith
  refine ⟨α, hα, fun j => ⟨(hmem j).1, ?_⟩, fun i j => ?_⟩
  · have : 0 ≤ ((ρ j : ℕ) : ℚ) * d := by positivity
    linarith [(hmem j).2.1]
  have hlt : ∀ i j, ρ i < ρ j → enum (α i) < enum (α j) := by
    intro i j h
    have h' : ((ρ i : ℕ) : ℚ) + 1 ≤ ((ρ j : ℕ) : ℚ) := by exact_mod_cast h
    have := mul_le_mul_of_nonneg_right h' hd0.le
    linarith [(hmem i).2.2, (hmem j).2.1]
  refine ⟨fun h => ?_, hlt i j⟩
  rcases lt_trichotomy (ρ i) (ρ j) with h' | h' | h'
  · exact h'
  · rw [hρ h'] at h
    exact absurd h (lt_irrefl _)
  · exact absurd (hlt j i h') (lt_asymm h)

/-- For a tuple realising the pattern `ρ` at positive rationals, the weight of the image of a
set `s` records whether `ρ` is increasing on `s`. -/
theorem posMonoInd_image {α : Fin 4 → ℕ} (hα : StrictMono α) (hpos : ∀ j, 0 < enum (α j))
    {ρ : Fin 4 → Fin 4} (hord : ∀ i j, enum (α i) < enum (α j) ↔ ρ i < ρ j)
    (s : Finset (Fin 4)) :
    posMonoInd (s.image α) = if IncOn ρ s then 1 else 0 := by
  have key : ((∀ n ∈ s.image α, 0 < enum n) ∧
      StrictMonoOn enum ((s.image α : Finset ℕ) : Set ℕ)) ↔
      IncOn ρ s := by
    constructor
    · rintro ⟨-, h⟩ a ha b hb hab
      exact (hord a b).1 (h (Finset.mem_image_of_mem α ha) (Finset.mem_image_of_mem α hb) (hα hab))
    · intro h
      refine ⟨fun n hn => ?_, ?_⟩
      · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hn
        exact hpos j
      · rintro _ hx _ hy hxy
        obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
        obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hy)
        exact (hord a b).2 (h a ha b hb (hα.lt_iff_lt.1 hxy))
  unfold posMonoInd
  by_cases h : IncOn ρ s
  · rw [ite_eq_left h, ite_eq_left (key.2 h)]
  · rw [ite_eq_right h, ite_eq_right (mt key.1 h)]

/-- The weight of a singleton records the sign of its image. -/
theorem posMonoInd_singleton (n : ℕ) :
    posMonoInd {n} = if 0 < enum n then 1 else 0 := by
  unfold posMonoInd
  by_cases h : 0 < enum n
  · rw [ite_eq_left h, ite_eq_left ⟨by simpa using h, by simp⟩]
  · rw [ite_eq_right h, ite_eq_right fun h' => h (h'.1 n (Finset.mem_singleton_self n))]

/-- A tuple coloured `t` at two positions `m₀ < m₁` and `t'` at the others is paired. -/
theorem paired_of_two {T : Type*} {κ : ℕ → T} {α : Fin 4 → ℕ} {t t' : T} {m₀ m₁ : Fin 4}
    (hm : m₀ < m₁) (h : ∀ j, κ (α j) = if j = m₀ ∨ j = m₁ then t else t') : Paired κ α := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  unfold Paired
  rw [h0, h1, h2, h3]
  fin_cases m₀ <;> fin_cases m₁ <;> simp_all

/-- The combinatorial core of the last step of Kunen's theorem. -/
theorem exists_paired_sum_ne_zero (c : Finset (Fin 4) → ZMod 3) {s₀ : Finset (Fin 4)}
    (hs₀ : c s₀ ≠ 0) (hunif : ∀ s, c s ≠ 0 → s.card = s₀.card) {T : Type*} [Finite T]
    (κ : ℕ → T) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ Paired κ α ∧ ∑ s, c s * posMonoInd (s.image α) ≠ 0 := by
  classical
  by_cases h1 : s₀.card = 1
  · -- Singletons.
    obtain ⟨j₀, rfl⟩ := Finset.card_eq_one.1 h1
    have hv : (fun j => c {j}) ≠ 0 := fun h => hs₀ (by simpa using congrFun h j₀)
    obtain ⟨m₀, m₁, hm, hsum⟩ := exists_pair_sum_ne_zero _ hv
    obtain ⟨t, ht⟩ := exists_infinite_colour κ ((Set.Ioi_infinite (0 : ℚ)).preimage
      (by rw [enum.surjective.range_eq]; exact Set.subset_univ _))
    obtain ⟨t', ht'⟩ := exists_infinite_colour κ ((Set.Iio_infinite (0 : ℚ)).preimage
      (by rw [enum.surjective.range_eq]; exact Set.subset_univ _))
    obtain ⟨α, hα, hmem⟩ := exists_strictMono_mem
      (fun j => if j = m₀ ∨ j = m₁ then {n | κ n = t ∧ n ∈ enum ⁻¹' Set.Ioi 0}
        else {n | κ n = t' ∧ n ∈ enum ⁻¹' Set.Iio 0}) fun j => by
      split_ifs
      · exact ht
      · exact ht'
    have hcol : ∀ j, κ (α j) = if j = m₀ ∨ j = m₁ then t else t' := by
      intro j
      have := hmem j
      split_ifs at this ⊢
      · exact this.1
      · exact this.1
    have hsgn : ∀ j, (0 < enum (α j) ↔ j = m₀ ∨ j = m₁) := by
      intro j
      have := hmem j
      split_ifs at this with hj
      · exact iff_of_true this.2 hj
      · exact iff_of_false (not_lt.2 (le_of_lt this.2)) hj
    refine ⟨α, hα, paired_of_two hm hcol, ?_⟩
    have hsub : ∑ s, c s * posMonoInd (s.image α) =
        ∑ s ∈ Finset.univ.powersetCard 1, c s * posMonoInd (s.image α) := by
      refine (Finset.sum_subset (Finset.subset_univ _) fun s _ hs => ?_).symm
      have : c s = 0 := by
        by_contra hc
        exact hs (Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, (hunif s hc).trans h1⟩)
      rw [this, zero_mul]
    have heq : ∀ j : Fin 4, c {j} * posMonoInd (({j} : Finset (Fin 4)).image α) =
        c {j} * (if j = m₀ ∨ j = m₁ then 1 else 0) := by
      intro j
      rw [Finset.image_singleton, posMonoInd_singleton, if_congr (hsgn j) rfl rfl]
    rw [hsub, Finset.powersetCard_one, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [Finset.sum_congr rfl fun j _ => heq j]
    exact hsum
  · -- Sets of size other than one.
    obtain ⟨s', hs'P, hmin⟩ := (Finset.univ.filter fun s => c s ≠ 0).exists_min_image subsetKey
      ⟨s₀, by simpa using hs₀⟩
    have hcs' : c s' ≠ 0 := (Finset.mem_filter.1 hs'P).2
    have hcard : s'.card = s₀.card := hunif s' hcs'
    obtain ⟨ρ, hρ, hmono, hother⟩ := exists_pattern s' (hcard ▸ h1)
    obtain ⟨t, a, b, ha, hab, hd⟩ := exists_denseIn κ
    obtain ⟨α, hα, hcol, hord⟩ := exists_strictMono_pattern hab hd (fun i j h => hρ i j h)
    refine ⟨α, hα, Or.inl ⟨(hcol 0).1.trans (hcol 1).1.symm, (hcol 2).1.trans (hcol 3).1.symm⟩,
      ?_⟩
    have hpos : ∀ j, 0 < enum (α j) := fun j => ha.trans_lt (hcol j).2
    rw [Finset.sum_eq_single s']
    · rw [posMonoInd_image hα hpos hord, ite_eq_left hmono, mul_one]
      exact hcs'
    · intro s _ hs
      by_cases hc : c s = 0
      · rw [hc, zero_mul]
      · rw [posMonoInd_image hα hpos hord, ite_eq_right, mul_zero]
        exact hother s ((hunif s hc).trans hcard.symm) hs
          (hmin s (Finset.mem_filter.2 ⟨Finset.mem_univ _, hc⟩))
    · intro h
      exact absurd (Finset.mem_univ _) h

end Kunen41

end TopologyByExample.Bohr

end
end _Consolidated_002

-- Source: TbeOp3311/NormalForm/Defs.lean
section _Consolidated_003

/-!
# Sequences indexed by finite sets of naturals, systems, and conditions

This file sets up the language for Kunen's normal form theorem for sequences of vectors indexed
by `n`-element sets of natural numbers.

* An `n`-ary sequence in `E` is a function `(Fin n → ℕ) → E`; only its values at strictly
  increasing tuples matter. `Seq E` is the type of sequences of all arities.
* A *system* is a set of sequences. Its *family over* a set `σ` of naturals consists of the values
  `w α`, for `w` in the system and `α` a strictly increasing tuple with values in `σ`.
* A sequence is *derived* from a system if it is a linear combination of sequences of the form
  `α ↦ w (α ∘ ι)` with `w` in the system and `ι` strictly increasing (`simpleDerived`).
* Given an ultrafilter `u` on `ℕ`, a *condition* assigns to every finite set `τ` a set `C τ ∈ u`
  of allowed larger elements. A finite set `σ` is `C`-good if every element `β ∈ σ` lies in
  `C τ` for every `τ ⊆ σ` below `β`. Conditions replace the sets in a Ramsey ultrafilter used in
  Kunen's proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable (E : Type*)

/-- A sequence of some arity: an arity `m` and a function from `m`-tuples of naturals to `E`. -/
abbrev Seq := Σ m : ℕ, (Fin m → ℕ) → E

variable {E}

/-- The indices of the family of a system `W` over a set `σ` of naturals: a member `w` of `W`
and a strictly increasing `w.1`-tuple with values in `σ`. -/
def FamIdx (W : Set (Seq E)) (σ : Set ℕ) : Type _ :=
  {p : Σ w : Seq E, Fin w.1 → ℕ // p.1 ∈ W ∧ StrictMono p.2 ∧ ∀ j, p.2 j ∈ σ}

/-- The family of a system `W` over a set `σ`. -/
def fam (W : Set (Seq E)) (σ : Set ℕ) : FamIdx W σ → E := fun p => p.val.1.2 p.val.2

/-- The simple derived `n`-ary sequences of a system `W`: `α ↦ w (α ∘ ι)` with `w ∈ W` and
`ι` strictly increasing. -/
def simpleDerived (W : Set (Seq E)) (n : ℕ) : Set ((Fin n → ℕ) → E) :=
  {Y | ∃ w ∈ W, ∃ ι : Fin w.1 → Fin n, StrictMono ι ∧ Y = fun α => w.2 (α ∘ ι)}

/-- A condition relative to an ultrafilter `u`: to every finite set `τ` of naturals it assigns a
set `C τ ∈ u`. -/
structure Cond (u : Ultrafilter ℕ) where
  /-- The set of allowed next elements after `τ`. -/
  toFun : Finset ℕ → Set ℕ
  mem' : ∀ τ, toFun τ ∈ u

namespace Cond

variable {u : Ultrafilter ℕ}

/-- A condition is applied to finite sets. -/
instance : CoeFun (Cond u) (fun _ => Finset ℕ → Set ℕ) := ⟨Cond.toFun⟩

/-- The sets of a condition belong to the ultrafilter. -/
theorem mem (C : Cond u) (τ : Finset ℕ) : C τ ∈ u := C.mem' τ

/-- The pointwise intersection of two conditions. -/
def inf (C D : Cond u) : Cond u :=
  ⟨fun τ => C τ ∩ D τ, fun τ => Filter.inter_mem (C.mem τ) (D.mem τ)⟩

/-- Conditions are intersected pointwise. -/
instance : Min (Cond u) := ⟨inf⟩

@[simp] theorem inf_apply (C D : Cond u) (τ : Finset ℕ) : (C ⊓ D) τ = C τ ∩ D τ := rfl

/-- A finite set `σ` is good for `C` if every element `β ∈ σ` lies in `C τ` for every `τ ⊆ σ`
all of whose elements are smaller than `β`. -/
def Good (C : Cond u) (σ : Finset ℕ) : Prop :=
  ∀ β ∈ σ, ∀ τ ⊆ σ, (∀ x ∈ τ, x < β) → β ∈ C τ

/-- A tuple is good for `C` if it is strictly increasing and its set of values is good. -/
def GoodTup (C : Cond u) {n : ℕ} (α : Fin n → ℕ) : Prop :=
  StrictMono α ∧ C.Good (Finset.univ.image α)

/-- A system is independent on `C` if its family over every good set is linearly independent. -/
def IndepOn (K : Type*) [Semiring K] [AddCommMonoid E] [Module K E] (C : Cond u)
    (W : Set (Seq E)) : Prop :=
  ∀ σ : Finset ℕ, C.Good σ → LinearIndependent K (fam W (σ : Set ℕ))

/-- An `n`-ary sequence is derived from a system on `C` if it agrees, at good tuples, with a
linear combination of simple derived sequences. -/
def DerivedOn (K : Type*) [Semiring K] [AddCommMonoid E] [Module K E] (C : Cond u)
    (W : Set (Seq E)) {n : ℕ} (X : (Fin n → ℕ) → E) : Prop :=
  ∃ Y ∈ Submodule.span K (simpleDerived W n), ∀ α, C.GoodTup α → X α = Y α

end Cond

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_003

-- Source: TbeOp3311/Kunen41.lean
section _Consolidated_004

/-!
# The last step of Kunen's theorem on Bohr topologies

Let `V` be a vector space over `ZMod 3` and `X` a `4`-ary sequence in `V` such that for every
linear functional `φ : V → ZMod 3` there is a colouring `κ` of `ℕ` with finitely many colours
with `φ (X α) = 0` whenever `α` is strictly increasing and its entries split into two pairs of
equal colour (`Paired κ α`). If `X` agrees, at strictly increasing tuples, with a sequence
derived from a finite independent system `W`, then `X` vanishes at some strictly increasing
tuple (`exists_eq_zero_of_paired_of_normalForm`). This is the final step of Kunen's proof that
the Bohr topologies of the countable vector spaces over `𝔽₂` and `𝔽₃` are not homeomorphic.

The proof: write the derived sequence as a combination of the sequences `α ↦ w (α ∘ ι)`. Assuming
`X` does not vanish at `(0, 1, 2, 3)`, linear independence gives a member `w₀` of `W` whose
coefficients, grouped by the range of `ι`, are not all zero. Linear independence again gives a
functional `φ` that sees only `w₀`, and evaluates it through the weight `Kunen41.posMonoInd`.
The combinatorial lemma `Kunen41.exists_paired_sum_ne_zero` then produces a paired tuple at which
`φ ∘ X` does not vanish, contradicting the choice of the colouring.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Bohr

open NormalForm

namespace Kunen41

variable {V : Type*} [AddCommGroup V] [Module (ZMod 3) V]

/-- Any function on the index set of a linearly independent family is the restriction of a
linear functional. -/
theorem exists_linearMap_fam {W : Set (Seq V)}
    (hind : LinearIndependent (ZMod 3) (fam W Set.univ)) (h : FamIdx W Set.univ → ZMod 3) :
    ∃ φ : V →ₗ[ZMod 3] ZMod 3, ∀ p, φ (fam W Set.univ p) = h p := by
  obtain ⟨φ, hφ⟩ := LinearMap.exists_extend (Finsupp.linearCombination (ZMod 3) h ∘ₗ hind.repr)
  refine ⟨φ, fun p => ?_⟩
  have hp : fam W Set.univ p ∈ Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) :=
    Submodule.subset_span ⟨p, rfl⟩
  have := LinearMap.congr_fun hφ ⟨_, hp⟩
  simp only [LinearMap.comp_apply, Submodule.subtype_apply] at this
  rw [this, hind.repr_eq_single p _ rfl, Finsupp.linearCombination_single, one_smul]

variable {n : ℕ} (f : Fin n → ZMod 3) (w : Fin n → Seq V) (ι : ∀ i, Fin (w i).1 → Fin 4)

/-- The coefficient of the member `w₀` and the set `s ⊆ Fin 4` in the combination
`∑ i, f i • (w i).2 (α ∘ ι i)`: the sum of the `f i` with `w i = w₀` and `ι i` of range `s`. -/
def coeff [DecidableEq (Seq V)] (w₀ : Seq V) (s : Finset (Fin 4)) : ZMod 3 :=
  ∑ i ∈ Finset.univ.filter (fun i => w i = w₀ ∧ Finset.univ.image (ι i) = s), f i

omit [AddCommGroup V] [Module (ZMod 3) V] in
/-- Grouping the terms that involve one member `w₀` by the range of `ι`. -/
theorem sum_ite_eq_sum_coeff [DecidableEq (Seq V)] (w₀ : Seq V) (Γ : Finset ℕ → ZMod 3)
    (α : Fin 4 → ℕ) :
    ∑ i, f i * (if w i = w₀ then Γ ((Finset.univ.image (ι i)).image α) else 0) =
      ∑ s, coeff f w ι w₀ s * Γ (s.image α) := by
  rw [← Finset.sum_fiberwise Finset.univ (fun i => Finset.univ.image (ι i))]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [coeff, Finset.sum_mul, Finset.sum_filter, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h₁ : w i = w₀ <;> by_cases h₂ : Finset.univ.image (ι i) = s <;> simp [h₁, h₂]

omit [AddCommGroup V] [Module (ZMod 3) V] in
/-- If all coefficients vanish, then so does every expression built from the members of the
system and the ranges of the maps `ι i`. -/
theorem sum_eq_zero_of_coeff_eq_zero [DecidableEq (Seq V)]
    (hc : ∀ w₀ s, coeff f w ι w₀ s = 0) (H : Seq V → Finset ℕ → ZMod 3) (α : Fin 4 → ℕ) :
    ∑ i, f i * H (w i) ((Finset.univ.image (ι i)).image α) = 0 := by
  rw [← Finset.sum_fiberwise_of_maps_to (t := Finset.univ.image fun i =>
    (w i, Finset.univ.image (ι i))) (g := fun i => (w i, Finset.univ.image (ι i)))
    (fun i _ => Finset.mem_image_of_mem _ (Finset.mem_univ i))]
  refine Finset.sum_eq_zero fun q _ => ?_
  rw [Finset.sum_congr rfl (g := fun i => f i * H q.1 (q.2.image α)) fun i hi => by
    rw [← (Finset.mem_filter.1 hi).2], ← Finset.sum_mul]
  have hq : ∑ i ∈ Finset.univ with (w i, Finset.univ.image (ι i)) = q, f i =
      coeff f w ι q.1 q.2 :=
    Finset.sum_congr (Finset.filter_congr fun i _ => Prod.ext_iff) fun _ _ => rfl
  rw [hq, hc, zero_mul]

end Kunen41

open Kunen41

/-- Final step of Kunen's theorem: a `4`-ary sequence over `ZMod 3` that vanishes on paired
tuples for a suitable finite colouring under each functional, and agrees at strictly increasing
tuples with a sequence derived from a finite independent system, vanishes at some strictly
increasing tuple. -/
theorem exists_eq_zero_of_paired_of_normalForm {V : Type*} [AddCommGroup V]
    [Module (ZMod 3) V]
    (X : (Fin 4 → ℕ) → V)
    (hcont : ∀ φ : V →ₗ[ZMod 3] ZMod 3, ∃ (T : Type) (_ : Finite T) (κ : ℕ → T),
      ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α → φ (X α) = 0)
    (W : Set (NormalForm.Seq V)) (_hW : W.Finite)
    (hind : LinearIndependent (ZMod 3) (NormalForm.fam W Set.univ))
    (Y : (Fin 4 → ℕ) → V) (hY : Y ∈ Submodule.span (ZMod 3) (NormalForm.simpleDerived W 4))
    (hXY : ∀ α, StrictMono α → X α = Y α) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ X α = 0 := by
  classical
  by_contra hcon
  -- The tuple `(0, 1, 2, 3)`.
  have hα₀ : StrictMono (fun j : Fin 4 => (j : ℕ)) := fun _ _ h => h
  have hY₀ : Y (fun j : Fin 4 => (j : ℕ)) ≠ 0 := fun h =>
    hcon ⟨_, hα₀, (hXY _ hα₀).trans h⟩
  -- A representation of `Y`.
  obtain ⟨n, f, g, hg⟩ := Submodule.mem_span_set'.1 hY
  choose w hwW ι hι hgw using fun i => (g i).property
  have hYα : ∀ α, Y α = ∑ i, f i • (w i).2 (α ∘ ι i) := by
    intro α
    rw [← hg, Finset.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Pi.smul_apply, hgw i]
  -- Functionals depending on a member of `W` and the range of a tuple.
  have hfun : ∀ H : Seq V → Finset ℕ → ZMod 3, ∃ φ : V →ₗ[ZMod 3] ZMod 3,
      (∀ p, φ (fam W Set.univ p) = H p.val.1 (Finset.univ.image p.val.2)) ∧
      ∀ α, StrictMono α →
        φ (Y α) = ∑ i, f i * H (w i) ((Finset.univ.image (ι i)).image α) := by
    intro H
    obtain ⟨φ, hφ⟩ := exists_linearMap_fam hind fun p => H p.val.1 (Finset.univ.image p.val.2)
    refine ⟨φ, hφ, fun α hα => ?_⟩
    rw [hYα, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, smul_eq_mul, Finset.image_image]
    exact congrArg (f i * ·) (hφ ⟨⟨w i, α ∘ ι i⟩, hwW i, hα.comp (hι i), fun _ => trivial⟩)
  -- Some coefficient is nonzero.
  have hex : ∃ w₀ s₀, coeff f w ι w₀ s₀ ≠ 0 := by
    by_contra hc
    simp only [not_exists, not_not] at hc
    have hmem : Y (fun j : Fin 4 => (j : ℕ)) ∈
        Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) := by
      rw [hYα]
      refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
      exact ⟨⟨⟨w i, _⟩, hwW i, hα₀.comp (hι i), fun _ => trivial⟩, rfl⟩
    set y : Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) := ⟨_, hmem⟩
    have hrepr : hind.repr y ≠ 0 := fun h => hY₀ (by
      change (y : V) = 0
      rw [← hind.linearCombination_repr y, h, map_zero])
    obtain ⟨p, hp⟩ := Finsupp.ne_iff.1 hrepr
    obtain ⟨φ, hφp, hφY⟩ := hfun fun v A => if v = p.val.1 ∧ A = Finset.univ.image p.val.2
      then 1 else 0
    have hφp' : ∀ q, φ (fam W Set.univ q) = if q = p then 1 else 0 := by
      intro q
      rw [hφp]
      refine if_congr ⟨fun ⟨h₁, h₂⟩ => ?_, fun h => by rw [h]; exact ⟨rfl, rfl⟩⟩ rfl rfl
      obtain ⟨⟨vq, βq⟩, hq⟩ := q
      obtain ⟨⟨vp, βp⟩, hpp⟩ := p
      dsimp only at h₁ h₂
      subst h₁
      have h₃ := congrArg (fun s : Finset ℕ => (s : Set ℕ)) h₂
      simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ] at h₃
      have := (hq.2.1.range_inj_of_wellFoundedLT hpp.2.1).1 h₃
      subst this
      rfl
    have h1 : φ (Y (fun j : Fin 4 => (j : ℕ))) = hind.repr y p := by
      change φ (y : V) = _
      rw [← hind.linearCombination_repr y, Finsupp.apply_linearCombination,
        Finsupp.linearCombination_apply, Finsupp.sum]
      simp only [Function.comp_apply, hφp', smul_eq_mul, mul_ite, mul_one, mul_zero,
        Finset.sum_ite_eq', Finsupp.mem_support_iff]
      split_ifs with h
      · rfl
      · exact (not_not.1 h).symm
    refine hp ?_
    rw [← h1, hφY _ hα₀]
    exact sum_eq_zero_of_coeff_eq_zero f w ι hc
      (fun v A => if v = p.val.1 ∧ A = Finset.univ.image p.val.2 then 1 else 0) _
  obtain ⟨w₀, s₀, hs₀⟩ := hex
  -- The sets with nonzero coefficient all have size `w₀.1`.
  have hcard : ∀ s, coeff f w ι w₀ s ≠ 0 → s.card = w₀.1 := by
    intro s hs
    obtain ⟨i, hi, -⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
    obtain ⟨hw, hs⟩ := (Finset.mem_filter.1 hi).2
    rw [← hs, Finset.card_image_of_injective _ (hι i).injective, Finset.card_univ,
      Fintype.card_fin, hw]
  -- The functional seeing only `w₀`, through the weight `posMonoInd`.
  obtain ⟨φ, -, hφY⟩ := hfun fun v A => if v = w₀ then posMonoInd A else 0
  obtain ⟨T, hT, κ, hκ⟩ := hcont φ
  obtain ⟨α, hα, hpair, hne⟩ := exists_paired_sum_ne_zero (coeff f w ι w₀) hs₀
    (fun s hs => (hcard s hs).trans (hcard s₀ hs₀).symm) κ
  apply hne
  rw [← sum_ite_eq_sum_coeff, ← hφY α hα, ← hXY α hα]
  exact hκ α hα hpair

end TopologyByExample.Bohr

end
end _Consolidated_004

-- Source: TbeOp3311/NormalForm/Cond.lean
section _Consolidated_005

/-!
# Basic facts about conditions and good sets

For a nonprincipal ultrafilter `u` on `ℕ` and a condition `C`:

* subsets of good sets are good (`Cond.Good.mono`);
* a good set can be extended by any large enough element of the finitely many sets `C ρ`,
  `ρ ⊆ τ` (`Cond.Good.insert_of_lt`, `Cond.exists_next`);
* there is a strictly increasing sequence all of whose finite sets of values are good
  (`Cond.exists_strictMono_good`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

namespace Cond

variable {u : Ultrafilter ℕ} (C : Cond u)

/-- The empty set is good. -/
theorem good_empty : C.Good ∅ := by
  intro β hβ; simp at hβ

variable {C}

/-- Subsets of good sets are good. -/
theorem Good.mono {σ σ' : Finset ℕ} (h : C.Good σ) (hs : σ' ⊆ σ) : C.Good σ' :=
  fun β hβ τ hτ hlt => h β (hs hβ) τ (hτ.trans hs) hlt

/-- Goodness passes to a pointwise larger condition. -/
theorem Good.of_le {D : Cond u} {σ : Finset ℕ} (h : C.Good σ) (hCD : ∀ τ, C τ ⊆ D τ) :
    D.Good σ :=
  fun β hβ τ hτ hlt => hCD τ (h β hβ τ hτ hlt)

/-- A set good for `C ⊓ D` is good for `C`. -/
theorem Good.of_inf_left {D : Cond u} {σ : Finset ℕ} (h : (C ⊓ D).Good σ) : C.Good σ :=
  h.of_le fun _ => Set.inter_subset_left

/-- A set good for `C ⊓ D` is good for `D`. -/
theorem Good.of_inf_right {D : Cond u} {σ : Finset ℕ} (h : (C ⊓ D).Good σ) : D.Good σ :=
  h.of_le fun _ => Set.inter_subset_right

/-- A good set stays good when a larger element of all the sets `C ρ`, `ρ ⊆ τ`, is added. -/
theorem Good.insert_of_lt {τ : Finset ℕ} {β : ℕ} (h : C.Good τ) (hlt : ∀ x ∈ τ, x < β)
    (hβ : ∀ ρ ⊆ τ, β ∈ C ρ) : C.Good (insert β τ) := by
  have key : ∀ γ, γ ≤ β → ∀ ρ ⊆ insert β τ, (∀ x ∈ ρ, x < γ) → ρ ⊆ τ := by
    intro γ hγ ρ hρ hργ x hx
    rcases Finset.mem_insert.1 (hρ hx) with rfl | hx'
    · exact absurd (hργ x hx) (not_lt.2 hγ)
    · exact hx'
  intro γ hγ ρ hρ hργ
  rcases Finset.mem_insert.1 hγ with rfl | hγ'
  · exact hβ ρ (key γ le_rfl ρ hρ hργ)
  · exact h γ hγ' ρ (key γ (hlt γ hγ').le ρ hρ hργ) hργ

/-- The elements of `C τ` larger than `N` form a set in `u`, if `u` is nonprincipal. -/
theorem eventually_next (hu : (u : Filter ℕ) ≤ cofinite) (τ : Finset ℕ) (N : ℕ) :
    ∀ᶠ β in (u : Filter ℕ), N < β ∧ ∀ ρ ⊆ τ, β ∈ C ρ := by
  refine Filter.Eventually.and ?_ ?_
  · exact hu (Nat.cofinite_eq_atTop ▸ eventually_gt_atTop N)
  · have : ∀ ρ ∈ τ.powerset, ∀ᶠ β in (u : Filter ℕ), β ∈ C ρ := fun ρ _ => C.mem ρ
    filter_upwards [(Finset.eventually_all τ.powerset).2 this] with β hβ ρ hρ
    exact hβ ρ (Finset.mem_powerset.2 hρ)

/-- A large element of a given set in the ultrafilter extends a finite set. -/
theorem exists_next (hu : (u : Filter ℕ) ≤ cofinite) (τ : Finset ℕ) (N : ℕ) {U : Set ℕ}
    (hU : U ∈ u) : ∃ β ∈ U, N < β ∧ ∀ ρ ⊆ τ, β ∈ C ρ :=
  let ⟨β, hβ⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU (C.eventually_next hu τ N))
  ⟨β, hβ.1, hβ.2⟩

/-- There is a strictly increasing sequence all of whose finite sets of values are good. -/
theorem exists_strictMono_good (hu : (u : Filter ℕ) ≤ cofinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ σ : Finset ℕ, (σ : Set ℕ) ⊆ Set.range a → C.Good σ := by
  classical
  have hnext : ∀ τ : Finset ℕ, ∃ β, (∀ x ∈ τ, x < β) ∧ ∀ ρ ⊆ τ, β ∈ C ρ := fun τ => by
    obtain ⟨β, -, hβN, hβ⟩ := C.exists_next hu τ (τ.sup id) Filter.univ_mem
    exact ⟨β, fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβN, hβ⟩
  choose f hf using hnext
  let S : ℕ → Finset ℕ := fun n => Nat.rec ∅ (fun _ T => insert (f T) T) n
  have hS : ∀ n, S (n + 1) = insert (f (S n)) (S n) := fun _ => rfl
  let a : ℕ → ℕ := fun n => f (S n)
  have hmem : ∀ m n, m < n → a m ∈ S n := by
    intro m n hmn
    induction n with
    | zero => exact absurd hmn (Nat.not_lt_zero _)
    | succ n ih =>
      rw [hS]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n =>
    (hf (S (n + 1))).1 _ (by rw [hS]; exact Finset.mem_insert_self _ _)
  have hgood : ∀ n, C.Good (S n) := by
    intro n
    induction n with
    | zero => exact C.good_empty
    | succ n ih => rw [hS]; exact ih.insert_of_lt (hf (S n)).1 (hf (S n)).2
  refine ⟨a, hmono, fun σ hσ => ?_⟩
  obtain ⟨N, hN⟩ : ∃ N, ∀ x ∈ σ, ∃ m < N, a m = x := by
    refine ⟨σ.sup id + 1, fun x hx => ?_⟩
    obtain ⟨m, rfl⟩ := hσ (Finset.mem_coe.2 hx)
    exact ⟨m, Nat.lt_succ_of_le ((hmono.id_le m).trans (Finset.le_sup (f := id) hx)), rfl⟩
  refine (hgood N).mono fun x hx => ?_
  obtain ⟨m, hm, rfl⟩ := hN x hx
  exact hmem m N hm

/-- Subtuples of good tuples are good. -/
theorem GoodTup.comp {m n : ℕ} {α : Fin n → ℕ} (h : C.GoodTup α) {ι : Fin m → Fin n}
    (hι : StrictMono ι) : C.GoodTup (α ∘ ι) :=
  ⟨h.1.comp hι, h.2.mono fun x hx => by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩

/-- The range of an extended tuple. -/
theorem image_snoc {m : ℕ} (t : Fin m → ℕ) (β : ℕ) :
    Finset.univ.image (Fin.snoc t β : Fin (m + 1) → ℕ) = insert β (Finset.univ.image t) := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert]
  constructor
  · rintro ⟨j, rfl⟩
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp
    · simp
  · rintro (rfl | ⟨j, rfl⟩)
    · exact ⟨Fin.last m, by simp⟩
    · exact ⟨j.castSucc, by simp⟩

/-- Dropping the last entry of a good tuple gives a good tuple. -/
theorem GoodTup.init {m : ℕ} {α : Fin (m + 1) → ℕ} (h : C.GoodTup α) :
    C.GoodTup (Fin.init α) :=
  h.comp (ι := Fin.castSucc) Fin.strictMono_castSucc

/-- The last entry of a good tuple lies in the condition of the others. -/
theorem GoodTup.last_mem {m : ℕ} {α : Fin (m + 1) → ℕ} (h : C.GoodTup α) :
    α (Fin.last m) ∈ C (Finset.univ.image (Fin.init α)) := by
  refine h.2 _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)) _ ?_ ?_
  · intro x hx
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  · intro x hx
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact h.1 (Fin.castSucc_lt_last j)

/-- Extending a good tuple by a suitable larger element gives a good tuple. -/
theorem GoodTup.snoc {m : ℕ} {t : Fin m → ℕ} {β : ℕ} (h : C.GoodTup t) (hlt : ∀ j, t j < β)
    (hβ : ∀ ρ ⊆ Finset.univ.image t, β ∈ C ρ) : C.GoodTup (Fin.snoc t β : Fin (m + 1) → ℕ) := by
  refine ⟨?_, ?_⟩
  · intro i j hij
    refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
    · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
      simpa using hlt i
    · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
      · exact absurd hij (not_lt.2 (Fin.le_last _))
      · simpa using h.1 (Fin.castSucc_lt_castSucc_iff.1 hij)
  · rw [image_snoc]
    refine h.2.insert_of_lt (fun x hx => ?_) hβ
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact hlt j

/-- Good tuples of every length exist. -/
theorem exists_goodTup (hu : (u : Filter ℕ) ≤ cofinite) (m : ℕ) :
    ∃ α : Fin m → ℕ, C.GoodTup α := by
  obtain ⟨a, ha, hg⟩ := C.exists_strictMono_good hu
  refine ⟨fun j => a j, ha.comp Fin.val_strictMono, hg _ fun x hx => ?_⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
  exact ⟨j, rfl⟩

end Cond

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_005

-- Source: TbeOp3311/NormalForm/Hat.lean
section _Consolidated_006

/-!
# Passing to the ultrapower: hats of sequences

Fix an ultrafilter `u` on `ℕ`. The ultrapower of a vector space `E` is the space of germs
`Filter.Germ u E`, which contains `E` as the germs of constant functions (`constL`); write `Q` for
the quotient `Filter.Germ u E ⧸ range constL` (`UQuot`).

The *hat* of an `(m+1)`-ary sequence `w` is the `m`-ary sequence in the ultrapower sending `t` to
the germ of `β ↦ w (snoc t β)`; its image in `Q` is `hatQ w`. The hat of a system is the system
in `Q` formed by the hats of its members of positive arity (`hatSet`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable (K : Type*) [Field K] {E : Type*} [AddCommGroup E] [Module K E] (u : Ultrafilter ℕ)

/-- The germ of a function, as a linear map into the ultrapower. -/
def germL : (ℕ → E) →ₗ[K] Germ (u : Filter ℕ) E where
  toFun f := (f : Germ (u : Filter ℕ) E)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The germs of constant functions: `E` inside its ultrapower. -/
def constL : E →ₗ[K] Germ (u : Filter ℕ) E where
  toFun e := ((fun _ => e : ℕ → E) : Germ (u : Filter ℕ) E)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable (E) in
/-- The quotient of the ultrapower by the constants. -/
abbrev UQuot : Type _ := Germ (u : Filter ℕ) E ⧸ LinearMap.range (constL (E := E) K u)

variable {K}

/-- The hat of an `(m+1)`-ary sequence: the germ of `β ↦ w (snoc t β)`. -/
def hat {m : ℕ} (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) : Germ (u : Filter ℕ) E :=
  ((fun β => w (Fin.snoc t β)) : ℕ → E)

variable (K) in
/-- The hat of a sequence, in the quotient by the constants. -/
def hatQ {m : ℕ} (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) : UQuot K E u :=
  Submodule.mkQ _ (hat u w t)

variable (K) in
/-- The hat of a system: the hats of its members of positive arity. -/
def hatSet (W : Set (Seq E)) : Set (Seq (UQuot K E u)) :=
  {s | ∃ (m : ℕ) (w : (Fin (m + 1) → ℕ) → E), (⟨m + 1, w⟩ : Seq E) ∈ W ∧ s = ⟨m, hatQ K u w⟩}

variable (K) in
/-- Distinct members of positive arity have distinct hats. -/
def HatInj (W : Set (Seq E)) : Prop :=
  ∀ (m : ℕ) (w w' : (Fin (m + 1) → ℕ) → E), (⟨m + 1, w⟩ : Seq E) ∈ W →
    (⟨m + 1, w'⟩ : Seq E) ∈ W → hatQ K u w = hatQ K u w' → w = w'

/-- The vectors given by the `0`-ary members of a system. -/
def zeroVecs (W : Set (Seq E)) : Set E := {e | (⟨0, fun _ => e⟩ : Seq E) ∈ W}

/-- `hat` is additive. -/
theorem hat_add {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hat u (w + w') t = hat u w t + hat u w' t := rfl

/-- `hat` commutes with scalars. -/
theorem hat_smul {m : ℕ} (c : K) (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hat u (c • w) t = c • hat u w t := rfl

/-- `hatQ` is additive. -/
theorem hatQ_add {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u (w + w') t = hatQ K u w t + hatQ K u w' t := by
  simp [hatQ, hat_add]

/-- `hatQ` commutes with scalars. -/
theorem hatQ_smul {m : ℕ} (c : K) (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u (c • w) t = c • hatQ K u w t := by
  simp [hatQ, hat_smul]

/-- The hat of the zero sequence is zero. -/
theorem hatQ_zero {m : ℕ} (t : Fin m → ℕ) : hatQ K u (0 : (Fin (m + 1) → ℕ) → E) t = 0 := by
  simpa using hatQ_smul (K := K) u (0 : K) (0 : (Fin (m + 1) → ℕ) → E) t

/-- Two sequences have the same hat in `Q` at `t` iff their difference at `snoc t β` is
eventually a constant. -/
theorem hatQ_eq_iff {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u w t = hatQ K u w' t ↔
      ∃ z : E, ∀ᶠ β in (u : Filter ℕ), w (Fin.snoc t β) - w' (Fin.snoc t β) = z := by
  rw [hatQ, hatQ, ← sub_eq_zero, ← map_sub, Submodule.mkQ_apply,
    Submodule.Quotient.mk_eq_zero, LinearMap.mem_range]
  refine exists_congr fun z => ?_
  rw [eq_comm, hat, hat]
  exact Germ.coe_eq

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_006

-- Source: TbeOp3311/NormalForm/Lemma36.lean
section _Consolidated_007

/-!
# Hats of an independent system are independent

If a system is independent on a condition `C`, then its hat is independent on `C` in the quotient
of the ultrapower by the constants, and distinct members of positive arity have distinct hats
(Kunen's Lemma 3.6).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E] {u : Ultrafilter ℕ}

/-- The indices of the hat family of a system `W` over a set `σ`: a member `w` of `W` of arity
`m + 1` and a strictly increasing `m`-tuple with values in `σ`. -/
def HatIdx (W : Set (Seq E)) (σ : Set ℕ) : Type _ :=
  {q : Σ m : ℕ, ((Fin (m + 1) → ℕ) → E) × (Fin m → ℕ) //
    (⟨q.1 + 1, q.2.1⟩ : Seq E) ∈ W ∧ StrictMono q.2.2 ∧ ∀ j, q.2.2 j ∈ σ}

variable (K u) in
/-- The hat family of a system `W` over a set `σ`, indexed by `HatIdx W σ`. -/
def hatFam (W : Set (Seq E)) (σ : Set ℕ) : HatIdx W σ → UQuot K E u :=
  fun q => hatQ K u q.val.2.1 q.val.2.2

/-- Appending a large element `β` of `τ` to the tuple of a hat index over `σ ⊆ τ` gives an index
of the family of `W` over `τ`. -/
def snocIdx {W : Set (Seq E)} {σ τ : Set ℕ} (β : ℕ) (hβ : β ∈ τ) (hlt : ∀ x ∈ σ, x < β)
    (hsub : σ ⊆ τ) (q : HatIdx W σ) : FamIdx W τ :=
  ⟨⟨⟨q.val.1 + 1, q.val.2.1⟩, Fin.snoc q.val.2.2 β⟩, q.property.1, by
    refine ⟨?_, ?_⟩
    · intro i j hij
      refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
      · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
        simpa using hlt _ (q.property.2.2 i)
      · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
        · exact absurd hij (not_lt.2 (Fin.le_last _))
        · simpa using q.property.2.1 (Fin.castSucc_lt_castSucc_iff.1 hij)
    · intro j
      refine Fin.lastCases ?_ (fun i => ?_) j
      · simpa using hβ
      · simpa using hsub (q.property.2.2 i)⟩

omit [AddCommGroup E] in
/-- Appending elements to hat indices is injective, and remembers the appended element. -/
theorem snocIdx_eq_snocIdx {W : Set (Seq E)} {σ τ : Set ℕ} {β β' : ℕ} {hβ : β ∈ τ}
    {hβ' : β' ∈ τ} {hlt : ∀ x ∈ σ, x < β} {hlt' : ∀ x ∈ σ, x < β'} {hsub : σ ⊆ τ}
    {q q' : HatIdx W σ} (h : snocIdx β hβ hlt hsub q = snocIdx β' hβ' hlt' hsub q') :
    β = β' ∧ q = q' := by
  obtain ⟨⟨m, w, t⟩, hq⟩ := q
  obtain ⟨⟨m', w', t'⟩, hq'⟩ := q'
  obtain ⟨h1, ht⟩ := Sigma.mk.inj_iff.1 (congrArg Subtype.val h)
  obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 h1
  dsimp only at hm hw
  obtain rfl : m = m' := by omega
  obtain rfl := eq_of_heq hw
  have ht := eq_of_heq ht
  have h1 : β = β' := by simpa [snocIdx] using congrFun ht (Fin.last m)
  have h2 : t = t' := by
    funext j
    simpa [snocIdx] using congrFun ht j.castSucc
  subst h1 h2
  exact ⟨rfl, rfl⟩

/-- Over a good set, the hat family of a system independent on `C` is linearly independent. -/
theorem linearIndependent_hatFam (hu : (u : Filter ℕ) ≤ cofinite) {C : Cond u}
    {W : Set (Seq E)} (h : C.IndepOn K W) {σ : Finset ℕ} (hσ : C.Good σ) :
    LinearIndependent K (hatFam K u W (σ : Set ℕ)) := by
  classical
  rw [linearIndependent_iff']
  intro s g hrel
  set F : HatIdx W (σ : Set ℕ) → ℕ → E := fun q β => q.val.2.1 (Fin.snoc q.val.2.2 β)
  have hrel' : Submodule.mkQ (LinearMap.range (constL (E := E) K u))
      (germL K u (∑ i ∈ s, g i • F i)) = 0 := by
    rw [← hrel]
    simp only [map_sum, map_smul]
    rfl
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, LinearMap.mem_range] at hrel'
  obtain ⟨z, hz⟩ := hrel'
  change ((fun _ => z : ℕ → E) : Germ (u : Filter ℕ) E) = ((∑ i ∈ s, g i • F i : ℕ → E) :
    Germ (u : Filter ℕ) E) at hz
  have hU : {β | ∑ i ∈ s, g i • F i β = z} ∈ u := by
    filter_upwards [Germ.coe_eq.1 hz] with β hβ
    simp only [← Finset.sum_apply, ← Pi.smul_apply]
    exact hβ.symm
  obtain ⟨β, hβU, hβN, hβC⟩ := C.exists_next hu σ (σ.sup id) hU
  have hltβ : ∀ x ∈ σ, x < β := fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβN
  set σ₁ := insert β σ
  have hσ₁ : C.Good σ₁ := hσ.insert_of_lt hltβ hβC
  obtain ⟨β', hβ'U, hβ'N, hβ'C⟩ := C.exists_next hu σ₁ (σ₁.sup id) hU
  have hltβ' : ∀ x ∈ σ₁, x < β' := fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβ'N
  set σ₂ := insert β' σ₁
  have hσ₂ : C.Good σ₂ := hσ₁.insert_of_lt hltβ' hβ'C
  have hsub₁ : (σ : Set ℕ) ⊆ σ₂ := fun x hx => by
    simp only [Finset.coe_insert, σ₂, σ₁]; exact Or.inr (Or.inr hx)
  have hmem₁ : β ∈ (σ₂ : Set ℕ) := by simp [σ₂, σ₁]
  have hmem₂ : β' ∈ (σ₂ : Set ℕ) := by simp [σ₂]
  have hlt₂ : ∀ x ∈ (σ : Set ℕ), x < β' :=
    fun x hx => hltβ' x (Finset.mem_insert_of_mem hx)
  have hne : β ≠ β' := (hltβ' β (Finset.mem_insert_self _ _)).ne
  set φ₁ := snocIdx (W := W) β hmem₁ hltβ hsub₁
  set φ₂ := snocIdx (W := W) β' hmem₂ hlt₂ hsub₁
  have hinj : Function.Injective (Sum.elim φ₁ φ₂) :=
    Function.Injective.sumElim (fun _ _ h => (snocIdx_eq_snocIdx h).2)
      (fun _ _ h => (snocIdx_eq_snocIdx h).2) (fun _ _ h => hne (snocIdx_eq_snocIdx h).1)
  have hli := linearIndependent_iff'.1 ((h σ₂ hσ₂).comp _ hinj) (s.disjSum s)
    (Sum.elim g (-g))
  intro i hi
  refine hli ?_ (Sum.inl i) (Finset.inl_mem_disjSum.2 hi)
  rw [Finset.sum_disjSum]
  change ∑ i ∈ s, g i • F i β + ∑ i ∈ s, (-g) i • F i β' = 0
  simp only [Pi.neg_apply, neg_smul, Finset.sum_neg_distrib]
  rw [show ∑ i ∈ s, g i • F i β = z from hβU, show ∑ i ∈ s, g i • F i β' = z from hβ'U,
    add_neg_cancel]

/-- **Kunen's Lemma 3.6** (condition form). The hat of a system independent on `C` is
independent on `C`, and the hat map is injective on the members of positive arity. -/
theorem hatSet_indepOn_of_indepOn (hu : (u : Filter ℕ) ≤ cofinite) {C : Cond u}
    {W : Set (Seq E)} (h : C.IndepOn K W) : C.IndepOn K (hatSet K u W) ∧ HatInj K u W := by
  classical
  have hinj : HatInj K u W := by
    intro m w w' hw hw' heq
    obtain ⟨t, ht⟩ := C.exists_goodTup hu m
    let q : HatIdx W ((Finset.univ.image t : Finset ℕ) : Set ℕ) :=
      ⟨⟨m, (w, t)⟩, hw, ht.1, fun j => by simp⟩
    let q' : HatIdx W ((Finset.univ.image t : Finset ℕ) : Set ℕ) :=
      ⟨⟨m, (w', t)⟩, hw', ht.1, fun j => by simp⟩
    have hqq : q = q' := (linearIndependent_hatFam hu h ht.2).injective (congrFun heq t)
    have := (Sigma.mk.inj_iff.1 (congrArg Subtype.val hqq)).2
    exact (Prod.mk.inj (eq_of_heq this)).1
  refine ⟨fun σ hσ => ?_, hinj⟩
  let f : HatIdx W (σ : Set ℕ) → FamIdx (hatSet K u W) (σ : Set ℕ) := fun q =>
    ⟨⟨⟨q.val.1, hatQ K u q.val.2.1⟩, q.val.2.2⟩,
      ⟨q.val.1, q.val.2.1, q.property.1, rfl⟩, q.property.2⟩
  have hf : Function.Bijective f := by
    refine ⟨fun q q' hqq => ?_, fun p => ?_⟩
    · obtain ⟨⟨m, w, t⟩, hq⟩ := q
      obtain ⟨⟨m', w', t'⟩, hq'⟩ := q'
      obtain ⟨h1, ht⟩ := Sigma.mk.inj_iff.1 (congrArg Subtype.val hqq)
      obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 h1
      dsimp only at hm hw ht
      subst hm
      obtain rfl := eq_of_heq ht
      obtain rfl := hinj m w w' hq.1 hq'.1 (eq_of_heq hw)
      rfl
    · obtain ⟨⟨⟨k, g⟩, t⟩, hmem, hp⟩ := p
      obtain ⟨m, w, hw, hs⟩ := hmem
      obtain ⟨rfl, hg⟩ := Sigma.mk.inj_iff.1 hs
      obtain rfl := eq_of_heq hg
      exact ⟨⟨⟨_, (w, t)⟩, hw, hp⟩, rfl⟩
  exact (linearIndependent_equiv (Equiv.ofBijective f hf)).1 (linearIndependent_hatFam hu h hσ)

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_007

-- Source: TbeOp3311/NormalForm/Lemma37.lean
section _Consolidated_008

/-!
# Independence from independence of the hats

If the hat of a finite system is independent on a condition, the hat map is injective on its
members of positive arity, and its `0`-ary members are linearly independent vectors, then the
system itself is independent on some condition. Over a finite field. This combines Kunen's
Lemma 3.5 (splitting off the `0`-ary members) and Lemma 3.7 into one statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E] {u : Ultrafilter ℕ}

/-- If `f ∘ Φ` is linearly independent for a surjective `Φ`, then so is `f`. -/
theorem linearIndependent_of_comp_surjective {ι ι' : Type*} {f : ι' → E} (Φ : ι → ι')
    (hΦ : Function.Surjective Φ) (hv : LinearIndependent K (f ∘ Φ)) :
    LinearIndependent K f := by
  have hinj : Function.Injective Φ := fun a b hab => hv.injective (by simp [hab])
  exact (linearIndependent_equiv (Equiv.ofBijective Φ ⟨hinj, hΦ⟩)).1 hv

/-- The indices of the hat family of a system `W` over `τ`: a member `w` of positive arity
`m + 1` and a strictly increasing `m`-tuple with values in `τ`. -/
def HIdx (W : Set (Seq E)) (τ : Set ℕ) : Type _ :=
  {q : Σ m : ℕ, ((Fin (m + 1) → ℕ) → E) × (Fin m → ℕ) //
    (⟨q.1 + 1, q.2.1⟩ : Seq E) ∈ W ∧ StrictMono q.2.2 ∧ ∀ j, q.2.2 j ∈ τ}

/-- Appending a larger element `β` to the tuple of a hat index gives an index of the family
over `insert β τ`. -/
def HIdx.toFam {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ} (hβ : ∀ x ∈ τ, x < β)
    (q : HIdx W (τ : Set ℕ)) : FamIdx W ((insert β τ : Finset ℕ) : Set ℕ) :=
  ⟨⟨⟨q.val.1 + 1, q.val.2.1⟩, Fin.snoc q.val.2.2 β⟩, q.property.1, by
    intro i j hij
    refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
    · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
      simpa using hβ _ (q.property.2.2 i)
    · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
      · exact absurd hij (not_lt.2 (Fin.le_last _))
      · simpa using q.property.2.1 (Fin.castSucc_lt_castSucc_iff.1 hij), by
    intro j
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp
    · simpa using Or.inr (q.property.2.2 i)⟩

omit [AddCommGroup E] in
/-- Distinct hat indices give distinct indices over `insert β τ`. -/
theorem HIdx.toFam_injective {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ}
    (hβ : ∀ x ∈ τ, x < β) : Function.Injective (HIdx.toFam (W := W) hβ) := by
  rintro ⟨⟨m, w, t⟩, hq⟩ ⟨⟨m', w', t'⟩, hq'⟩ h
  have h' := congrArg Subtype.val h
  obtain ⟨hmw, ht⟩ := Sigma.mk.inj_iff.1 h'
  obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 hmw
  obtain rfl : m = m' := Nat.succ.inj hm
  obtain rfl := eq_of_heq hw
  have ht' := congrArg Fin.init (eq_of_heq ht)
  simp only [Fin.init_snoc] at ht'
  subst ht'
  rfl

omit [AddCommGroup E] in
/-- A finite system has finitely many indices over a finite set. -/
theorem finite_famIdx {W : Set (Seq E)} (hW : W.Finite) (τ : Finset ℕ) :
    Finite (FamIdx W (τ : Set ℕ)) := by
  have := hW.to_subtype
  refine Finite.of_injective (β := Σ w : W, Fin w.val.1 → τ)
    (fun p => ⟨⟨p.val.1, p.property.1⟩, fun j => ⟨p.val.2 j, p.property.2.2 j⟩⟩) ?_
  rintro ⟨⟨w, a⟩, hp⟩ ⟨⟨w', a'⟩, hq⟩ h
  simp only [Sigma.mk.inj_iff, Subtype.mk.injEq] at h
  obtain ⟨rfl, h⟩ := h
  have : a = a' := funext fun j => congrArg Subtype.val (congrFun (eq_of_heq h) j)
  subst this
  rfl

omit [AddCommGroup E] in
/-- A finite system has finitely many hat indices over a finite set. -/
theorem finite_hIdx {W : Set (Seq E)} (hW : W.Finite) (τ : Finset ℕ) :
    Finite (HIdx W (τ : Set ℕ)) := by
  have hβ : ∀ x ∈ τ, x < τ.sup id + 1 := fun x hx =>
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)
  have := finite_famIdx hW (insert (τ.sup id + 1) τ)
  exact Finite.of_injective _ (HIdx.toFam_injective (W := W) hβ)

/-- Over a good set, the hats indexed by `HIdx` are linearly independent. -/
theorem hat_linearIndependent {W : Set (Seq E)} {C₀ : Cond u} (hinj : HatInj K u W)
    (hhat : C₀.IndepOn K (hatSet K u W)) {τ : Finset ℕ} (hτ : C₀.Good τ) :
    LinearIndependent K (fun q : HIdx W (τ : Set ℕ) => hatQ K u q.val.2.1 q.val.2.2) := by
  let χ : HIdx W (τ : Set ℕ) → FamIdx (hatSet K u W) (τ : Set ℕ) := fun q =>
    ⟨⟨⟨q.val.1, hatQ K u q.val.2.1⟩, q.val.2.2⟩, ⟨q.val.1, q.val.2.1, q.property.1, rfl⟩,
      q.property.2.1, q.property.2.2⟩
  have hχ : Function.Injective χ := by
    rintro ⟨⟨m, w, t⟩, hq⟩ ⟨⟨m', w', t'⟩, hq'⟩ h
    have h' := congrArg Subtype.val h
    obtain ⟨hmw, ht⟩ := Sigma.mk.inj_iff.1 h'
    obtain ⟨rfl, hw⟩ := Sigma.mk.inj_iff.1 hmw
    obtain rfl := hinj m w w' hq.1 hq'.1 (eq_of_heq hw)
    obtain rfl := eq_of_heq ht
    rfl
  exact (hhat τ hτ).comp χ hχ

/-- The family over `insert β τ` (with `β` above `τ`) is independent as soon as the family over
`τ` together with the values of the hat indices at `β` is. -/
theorem linearIndependent_insert_of_sum {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ}
    (hβ : ∀ x ∈ τ, x < β)
    (h : LinearIndependent K (Sum.elim (fam W (τ : Set ℕ))
      (fun q : HIdx W (τ : Set ℕ) => q.val.2.1 (Fin.snoc q.val.2.2 β)))) :
    LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ)) := by
  refine linearIndependent_of_comp_surjective (Sum.elim
    (fun p : FamIdx W (τ : Set ℕ) => ⟨p.val, p.property.1, p.property.2.1,
      fun j => Finset.mem_coe.2 (Finset.mem_insert_of_mem (p.property.2.2 j))⟩)
    (HIdx.toFam hβ)) ?_ ?_
  · rintro ⟨⟨⟨k, w⟩, α⟩, hW, hα, hmem⟩
    by_cases hτ : ∀ j, α j ∈ τ
    · exact ⟨Sum.inl ⟨⟨⟨k, w⟩, α⟩, hW, hα, hτ⟩, rfl⟩
    · push Not at hτ
      obtain ⟨j, hj⟩ := hτ
      have hjβ : α j = β := by simpa [hj] using hmem j
      cases k with
      | zero => exact j.elim0
      | succ m =>
        have hlast : α (Fin.last m) = β := by
          have h1 := hmem (Fin.last m)
          simp only [Finset.coe_insert, Set.mem_insert_iff, Finset.mem_coe] at h1
          rcases h1 with h1 | h1
          · exact h1
          · exact absurd (hβ _ h1) (not_lt.2 (hjβ ▸ hα.monotone (Fin.le_last j)))
        have hinit : ∀ i, Fin.init α i ∈ (τ : Set ℕ) := by
          intro i
          have h1 := hmem i.castSucc
          have hlt : α i.castSucc < β := hlast ▸ hα (Fin.castSucc_lt_last i)
          simp only [Finset.coe_insert, Set.mem_insert_iff, Finset.mem_coe] at h1
          rcases h1 with h1 | h1
          · exact absurd h1 hlt.ne
          · exact h1
        refine ⟨Sum.inr ⟨⟨m, w, Fin.init α⟩, hW, hα.comp Fin.strictMono_castSucc, hinit⟩, ?_⟩
        apply Subtype.ext
        change (⟨⟨m + 1, w⟩, Fin.snoc (Fin.init α) β⟩ : Σ w : Seq E, Fin w.1 → ℕ) =
          ⟨⟨m + 1, w⟩, α⟩
        rw [← hlast, Fin.snoc_init_self]
  · convert h using 1
    ext (_ | _) <;> rfl

/-- For `τ` good for `C₀` with an independent family, the family over `insert β τ` is
independent for `u`-almost all `β` above `τ`. -/
theorem eventually_linearIndependent_insert [Finite K] {W : Set (Seq E)} (hW : W.Finite)
    {C₀ : Cond u} (hinj : HatInj K u W) (hhat : C₀.IndepOn K (hatSet K u W)) {τ : Finset ℕ}
    (hτ : C₀.Good τ) (hli : LinearIndependent K (fam W (τ : Set ℕ))) :
    ∀ᶠ β in (u : Filter ℕ), (∀ x ∈ τ, x < β) →
      LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ)) := by
  classical
  have := finite_famIdx hW τ
  have := finite_hIdx hW τ
  have : Fintype (FamIdx W (τ : Set ℕ)) := Fintype.ofFinite _
  have : Fintype (HIdx W (τ : Set ℕ)) := Fintype.ofFinite _
  let F : HIdx W (τ : Set ℕ) → ℕ → E := fun q β => q.val.2.1 (Fin.snoc q.val.2.2 β)
  let v : ℕ → FamIdx W (τ : Set ℕ) ⊕ HIdx W (τ : Set ℕ) → E := fun β =>
    Sum.elim (fam W (τ : Set ℕ)) (fun q => F q β)
  by_contra hcon
  rw [← Ultrafilter.eventually_not] at hcon
  have hex : ∀ᶠ β in (u : Filter ℕ), ∃ g : FamIdx W (τ : Set ℕ) ⊕ HIdx W (τ : Set ℕ) → K,
      g ≠ 0 ∧ ∑ i, g i • v β i = 0 := by
    filter_upwards [hcon] with β hβ
    push Not at hβ
    obtain ⟨hlt, hβ⟩ := hβ
    have hnot : ¬ LinearIndependent K (v β) := fun h =>
      hβ (linearIndependent_insert_of_sum hlt h)
    rw [Fintype.linearIndependent_iff] at hnot
    push Not at hnot
    obtain ⟨g, hg, i, hi⟩ := hnot
    exact ⟨g, fun h => hi (by simp [h]), hg⟩
  obtain ⟨g, hg⟩ := Ultrafilter.eventually_exists_iff.1 hex
  obtain ⟨β₀, hg0, -⟩ := hg.exists
  have hsplit : ∀ β, ∑ i, g i • v β i =
      (∑ o, g (Sum.inl o) • fam W (τ : Set ℕ) o) + ∑ q, g (Sum.inr q) • F q β := by
    intro β
    simp [v, Fintype.sum_sum_type]
  set z := ∑ o, g (Sum.inl o) • fam W (τ : Set ℕ) o with hz
  have hN : ∀ q, g (Sum.inr q) = 0 := by
    have hfun : (fun β => ∑ q, g (Sum.inr q) • F q β) = ∑ q, g (Sum.inr q) • F q := by
      ext β
      simp [Finset.sum_apply]
    have hgerm : (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) = constL K u (-z) := by
      have : (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) =
          germL K u (fun β => ∑ q, g (Sum.inr q) • F q β) := by
        rw [hfun, map_sum]
        simp only [map_smul]
        rfl
      rw [this]
      refine Germ.coe_eq.2 ?_
      filter_upwards [hg] with β hβ
      rw [hsplit] at hβ
      exact eq_neg_of_add_eq_zero_right hβ.2
    have hrel : ∑ q, g (Sum.inr q) • hatQ K u q.val.2.1 q.val.2.2 = 0 := by
      have : ∑ q, g (Sum.inr q) • hatQ K u q.val.2.1 q.val.2.2 =
          Submodule.mkQ _ (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) := by
        simp only [hatQ, map_sum, map_smul]
      rw [this, hgerm, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact LinearMap.mem_range_self _ _
    exact Fintype.linearIndependent_iff.1 (hat_linearIndependent hinj hhat hτ) _ hrel
  have hO : ∀ o, g (Sum.inl o) = 0 := by
    obtain ⟨β, -, hβ⟩ := hg.exists
    rw [hsplit] at hβ
    simp only [hN, zero_smul, Finset.sum_const_zero, add_zero] at hβ
    exact Fintype.linearIndependent_iff.1 hli _ hβ
  exact hg0 (funext fun i => by cases i <;> simp [hN, hO])

/-- The family over the empty set is independent if the `0`-ary members are. -/
theorem linearIndependent_fam_empty {W : Set (Seq E)}
    (hzero : LinearIndepOn K id (zeroVecs W)) :
    LinearIndependent K (fam W ((∅ : Finset ℕ) : Set ℕ)) := by
  refine linearIndependent_of_comp_surjective (fun e : zeroVecs W =>
    (⟨⟨⟨0, fun _ => e.val⟩, Fin.elim0⟩, e.property, fun i => i.elim0, fun i => i.elim0⟩ :
      FamIdx W ((∅ : Finset ℕ) : Set ℕ))) ?_ hzero
  rintro ⟨⟨⟨k, w⟩, α⟩, hW, -, hmem⟩
  cases k with
  | succ m => simpa using hmem 0
  | zero =>
    have hw : (fun _ => w α) = w := funext fun x => congrArg w (Subsingleton.elim _ _)
    refine ⟨⟨w α, by simpa [zeroVecs, hw] using hW⟩, ?_⟩
    apply Subtype.ext
    exact Sigma.ext (show (⟨0, fun _ => w α⟩ : Seq E) = ⟨0, w⟩ from congrArg _ hw)
      (heq_of_eq (Subsingleton.elim _ _))

/-- **Kunen's Lemmas 3.5 and 3.7** (combined, condition form). -/
theorem exists_indepOn_of_hatSet [Finite K] {W : Set (Seq E)} (hW : W.Finite)
    {C₀ : Cond u} (hinj : HatInj K u W) (hhat : C₀.IndepOn K (hatSet K u W))
    (hzero : LinearIndepOn K id (zeroVecs W)) : ∃ C : Cond u, C.IndepOn K W := by
  classical
  let A : Finset ℕ → Set ℕ := fun τ => {β | C₀.Good τ → LinearIndependent K (fam W (τ : Set ℕ)) →
    (∀ x ∈ τ, x < β) → LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ))}
  have hA : ∀ τ, A τ ∈ u := by
    intro τ
    by_cases h : C₀.Good τ ∧ LinearIndependent K (fam W (τ : Set ℕ))
    · filter_upwards [eventually_linearIndependent_insert hW hinj hhat h.1 h.2] with β hβ _ _
        using hβ
    · exact Filter.univ_mem' fun β h1 h2 => absurd ⟨h1, h2⟩ h
  let C : Cond u := ⟨fun τ => C₀ τ ∩ A τ, fun τ => Filter.inter_mem (C₀.mem τ) (hA τ)⟩
  refine ⟨C, fun σ => ?_⟩
  induction σ using Finset.induction_on_max with
  | empty => exact fun _ => linearIndependent_fam_empty hzero
  | insert a s hlt ih =>
    intro hσ
    have hs : C.Good s := hσ.mono (Finset.subset_insert a s)
    have ha : a ∈ C s := hσ a (Finset.mem_insert_self a s) s (Finset.subset_insert a s) hlt
    exact ha.2 (hs.of_le fun _ => Set.inter_subset_left) (ih hs) hlt

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_008

-- Source: TbeOp3311/NormalForm/Induction.lean
section _Consolidated_009

/-!
# Kunen's normal form theorem

Over a finite field `K`, every `n`-ary sequence `X` in a vector space is, on the good sets of
some condition, a linear combination of simple derived sequences of a finite system that is
independent on that condition (`exists_normalForm`). The proof is by induction on `n`, passing
to the quotient of the ultrapower by the constants (Kunen's Lemma 3.3 and Theorem 3.4). Kunen
works with the sets of a Ramsey ultrafilter; here conditions over an arbitrary ultrafilter take
their place, and the infinite set is extracted afterwards (`exists_normalForm_seq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

universe v w

variable {K : Type w} [Field K] {u : Ultrafilter ℕ}

section Aux

variable {E : Type*} [AddCommGroup E] [Module K E]

variable (K u) in
/-- The hat of a sequence of any arity (junk for arity `0`). -/
def hatSeq : Seq E → Seq (UQuot K E u)
  | ⟨0, _⟩ => ⟨0, 0⟩
  | ⟨m + 1, w⟩ => ⟨m, hatQ K u w⟩

/-- The hat system is contained in the image of the system under `hatSeq`. -/
theorem hatSet_subset_image (W : Set (Seq E)) : hatSet K u W ⊆ hatSeq K u '' W := by
  rintro s ⟨m, w, hw, rfl⟩
  exact ⟨_, hw, rfl⟩

/-- The hat system of a finite system is finite. -/
theorem hatSet_finite {W : Set (Seq E)} (hW : W.Finite) : (hatSet K u W).Finite :=
  (hW.image _).subset (hatSet_subset_image W)

/-- Taking hats is monotone. -/
theorem hatSet_mono {W W' : Set (Seq E)} (h : W ⊆ W') : hatSet K u W ⊆ hatSet K u W' := by
  rintro s ⟨m, w, hw, rfl⟩
  exact ⟨m, w, h hw, rfl⟩

omit [AddCommGroup E] in
theorem simpleDerived_mono {W W' : Set (Seq E)} (h : W ⊆ W') (n : ℕ) :
    simpleDerived W n ⊆ simpleDerived W' n := by
  rintro Y ⟨w, hw, ι, hι, rfl⟩
  exact ⟨w, h hw, ι, hι, rfl⟩

/-- The `0`-ary members of a system independent on a condition are independent vectors. -/
theorem linearIndepOn_zeroVecs {C : Cond u} {W : Set (Seq E)} (h : C.IndepOn K W) :
    LinearIndepOn K id (zeroVecs W) := by
  have h0 := h ∅ (Cond.good_empty C)
  let f : zeroVecs W → FamIdx W ((∅ : Finset ℕ) : Set ℕ) := fun e =>
    ⟨⟨⟨0, fun _ => e.val⟩, Fin.elim0⟩, e.property, fun i => i.elim0, fun i => i.elim0⟩
  have hf : Function.Injective f := by
    intro e e' hee'
    have := congrArg (fun p : FamIdx W ((∅ : Finset ℕ) : Set ℕ) => fam W _ p) hee'
    exact Subtype.ext this
  exact h0.comp f hf

/-- Composing with `Fin.init` sends derived sequences to derived sequences. -/
theorem comp_init_mem_span {W : Set (Seq E)} {n : ℕ} {Z : (Fin n → ℕ) → E}
    (hZ : Z ∈ Submodule.span K (simpleDerived W n)) :
    (fun α : Fin (n + 1) → ℕ => Z (Fin.init α)) ∈ Submodule.span K (simpleDerived W (n + 1)) := by
  induction hZ using Submodule.span_induction with
  | mem Y hY =>
    obtain ⟨w, hw, ι, hι, rfl⟩ := hY
    exact Submodule.subset_span ⟨w, hw, Fin.castSucc ∘ ι, Fin.strictMono_castSucc.comp hι, rfl⟩
  | zero => exact Submodule.zero_mem _
  | add Y Y' _ _ hY hY' => exact Submodule.add_mem _ hY hY'
  | smul c Y _ hY => exact Submodule.smul_mem _ c hY

/-- The `0`-ary sequences with values in the span of the `0`-ary members are derived. -/
theorem const_mem_span {W : Set (Seq E)} {x : E} (hx : x ∈ Submodule.span K (zeroVecs W)) :
    (fun _ : Fin 0 → ℕ => x) ∈ Submodule.span K (simpleDerived W 0) := by
  let c : E →ₗ[K] ((Fin 0 → ℕ) → E) := LinearMap.pi fun _ => LinearMap.id
  have : Submodule.map c (Submodule.span K (zeroVecs W)) ≤
      Submodule.span K (simpleDerived W 0) := by
    rw [Submodule.map_span, Submodule.span_le]
    rintro Y ⟨e, he, rfl⟩
    exact Submodule.subset_span ⟨⟨0, fun _ => e⟩, he, Fin.elim0, fun i => i.elim0, rfl⟩
  exact this (Submodule.mem_map_of_mem hx)

/-- The extension of a strictly increasing `ι` by the last position. -/
def snocLast {m n : ℕ} (ι : Fin m → Fin n) : Fin (m + 1) → Fin (n + 1) :=
  Fin.snoc (Fin.castSucc ∘ ι) (Fin.last n)

/-- `snocLast` preserves strict monotonicity. -/
theorem strictMono_snocLast {m n : ℕ} {ι : Fin m → Fin n} (hι : StrictMono ι) :
    StrictMono (snocLast ι) := by
  intro i j hij
  refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
  · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
    simp [snocLast, Fin.castSucc_lt_last]
  · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
    · exact absurd hij (not_lt.2 (Fin.le_last _))
    · simpa [snocLast] using hι (Fin.castSucc_lt_castSucc_iff.1 hij)

/-- Composing an extended tuple with `snocLast ι` extends the composite. -/
theorem snoc_comp_snocLast {m n : ℕ} (ι : Fin m → Fin n) (t : Fin n → ℕ) (β : ℕ) :
    (Fin.snoc t β : Fin (n + 1) → ℕ) ∘ snocLast ι = Fin.snoc (t ∘ ι) β := by
  funext i
  refine Fin.lastCases ?_ (fun i => ?_) i
  · simp [snocLast]
  · simp [snocLast]

/-- Linear combinations of simple derived sequences of the hat of a system are hats of linear
combinations of simple derived sequences of the system. -/
theorem exists_hatQ_eq {W : Set (Seq E)} {n : ℕ} {Y' : (Fin n → ℕ) → UQuot K E u}
    (hY' : Y' ∈ Submodule.span K (simpleDerived (hatSet K u W) n)) :
    ∃ Y ∈ Submodule.span K (simpleDerived W (n + 1)), hatQ K u Y = Y' := by
  induction hY' using Submodule.span_induction with
  | mem Y hY =>
    obtain ⟨s, ⟨m, w, hw, rfl⟩, ι, hι, rfl⟩ := hY
    refine ⟨fun α => w (α ∘ snocLast ι),
      Submodule.subset_span ⟨⟨m + 1, w⟩, hw, snocLast ι, strictMono_snocLast hι, rfl⟩, ?_⟩
    funext t
    simp only [hatQ, hat, snoc_comp_snocLast]
  | zero => exact ⟨0, Submodule.zero_mem _, funext fun t => hatQ_zero u t⟩
  | add Y Y' _ _ hY hY' =>
    obtain ⟨Z, hZ, rfl⟩ := hY
    obtain ⟨Z', hZ', rfl⟩ := hY'
    exact ⟨Z + Z', Submodule.add_mem _ hZ hZ', funext fun t => hatQ_add u Z Z' t⟩
  | smul c Y _ hY =>
    obtain ⟨Z, hZ, rfl⟩ := hY
    exact ⟨c • Z, Submodule.smul_mem _ c hZ, funext fun t => hatQ_smul u c Z t⟩

/-- Every `m`-ary sequence in the quotient is the hat of an `(m+1)`-ary sequence. -/
theorem exists_hatQ_eq_seq {m : ℕ} (q : (Fin m → ℕ) → UQuot K E u) :
    ∃ L : (Fin (m + 1) → ℕ) → E, hatQ K u L = q := by
  have : ∀ t, ∃ g : ℕ → E, Submodule.mkQ _ ((g : Germ (u : Filter ℕ) E)) = q t := by
    intro t
    obtain ⟨x, hx⟩ := Submodule.mkQ_surjective _ (q t)
    induction x using Germ.inductionOn with
    | h g => exact ⟨g, hx⟩
  choose g hg using this
  refine ⟨fun α => g (Fin.init α) (α (Fin.last m)), funext fun t => ?_⟩
  rw [← hg t, hatQ, hat]
  simp only [Fin.init_snoc, Fin.snoc_last]

end Aux

/-- The extended system in the induction step: the old members together with lifts of the new
members of a system in the quotient. -/
def liftSys {E : Type*} [AddCommGroup E] [Module K E] (V : Set (Seq E))
    (VQ : Set (Seq (UQuot K E u)))
    (L : ∀ s : Seq (UQuot K E u), (Fin (s.1 + 1) → ℕ) → E) : Set (Seq E) :=
  V ∪ (fun s => (⟨s.1 + 1, L s⟩ : Seq E)) '' (VQ \ hatSet K u V)

section Step

variable {E : Type*} [AddCommGroup E] [Module K E] {V : Set (Seq E)}
  {VQ : Set (Seq (UQuot K E u))} {L : ∀ s : Seq (UQuot K E u), (Fin (s.1 + 1) → ℕ) → E}

/-- Members of positive arity of the extended system are old members or lifts. -/
theorem mem_liftSys_succ (hL : ∀ s, hatQ K u (L s) = s.2) {m : ℕ}
    {w : (Fin (m + 1) → ℕ) → E} (h : (⟨m + 1, w⟩ : Seq E) ∈ liftSys V VQ L) :
    (⟨m + 1, w⟩ : Seq E) ∈ V ∨
      ∃ s ∈ VQ, s ∉ hatSet K u V ∧ (⟨s.1 + 1, L s⟩ : Seq E) = ⟨m + 1, w⟩ ∧
        (⟨m, hatQ K u w⟩ : Seq (UQuot K E u)) = s := by
  rcases h with h | ⟨s, ⟨hs, hs'⟩, he⟩
  · exact Or.inl h
  · right
    refine ⟨s, hs, hs', he, ?_⟩
    obtain ⟨m', q⟩ := s
    simp only [Sigma.mk.inj_iff, Nat.add_right_cancel_iff] at he
    obtain ⟨rfl, he⟩ := he
    rw [← eq_of_heq he, hL]

/-- The hat system of the extended system is the given system in the quotient. -/
theorem hatSet_liftSys (hL : ∀ s, hatQ K u (L s) = s.2) (hV : hatSet K u V ⊆ VQ) :
    hatSet K u (liftSys V VQ L) = VQ := by
  apply subset_antisymm
  · rintro s ⟨m, w, hw, rfl⟩
    rcases mem_liftSys_succ hL hw with hw | ⟨s', hs', -, -, he⟩
    · exact hV ⟨m, w, hw, rfl⟩
    · rw [he]; exact hs'
  · intro s hs
    by_cases hsV : s ∈ hatSet K u V
    · exact hatSet_mono Set.subset_union_left hsV
    · refine ⟨s.1, L s, Or.inr ⟨s, ⟨hs, hsV⟩, rfl⟩, ?_⟩
      rw [hL]

/-- Taking hats is injective on the extended system. -/
theorem hatInj_liftSys (hL : ∀ s, hatQ K u (L s) = s.2) (hinj : HatInj K u V) :
    HatInj K u (liftSys V VQ L) := by
  intro m w w' hw hw' hww'
  rcases mem_liftSys_succ hL hw with hw | ⟨s, -, hsn, hsw, hs⟩ <;>
    rcases mem_liftSys_succ hL hw' with hw' | ⟨s', -, hsn', hsw', hs'⟩
  · exact hinj m w w' hw hw' hww'
  · exact absurd ⟨m, w, hw, by rw [← hs', hww']⟩ hsn'
  · exact absurd ⟨m, w', hw', by rw [← hs, hww']⟩ hsn
  · have : s = s' := by rw [← hs, ← hs', hww']
    subst this
    have h := hsw.symm.trans hsw'
    simp only [Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
    exact h

/-- The extended system has the same `0`-ary members. -/
theorem zeroVecs_liftSys : zeroVecs (liftSys V VQ L) = zeroVecs V := by
  ext e
  constructor
  · rintro (h | ⟨s, -, he⟩)
    · exact h
    · simp only [Sigma.mk.inj_iff] at he
      exact absurd he.1 (Nat.succ_ne_zero _)
  · exact fun h => Or.inl h

/-- The extended system of finite systems is finite. -/
theorem liftSys_finite (hV : V.Finite) (hVQ : VQ.Finite) : (liftSys V VQ L).Finite :=
  hV.union ((hVQ.subset Set.sdiff_subset).image _)

end Step

variable [Finite K]

/-- **Kunen's Lemma 3.3** (condition form): given a finite system independent on a condition,
every `n`-ary sequence is derived, on some condition, from a finite extension of the system
independent on that condition. -/
theorem exists_normalForm_aux (hu : (u : Filter ℕ) ≤ cofinite) (n : ℕ) :
    ∀ {E : Type v} [AddCommGroup E] [Module K E] (V : Set (Seq E)), V.Finite →
      ∀ C₀ : Cond u, C₀.IndepOn K V → ∀ X : (Fin n → ℕ) → E,
        ∃ (C : Cond u) (V' : Set (Seq E)), V ⊆ V' ∧ V'.Finite ∧ C.IndepOn K V' ∧
          C.DerivedOn K V' X := by
  induction n with
  | zero =>
    intro E _ _ V hV C₀ hC₀ X
    have hX : ∀ α : Fin 0 → ℕ, X α = X Fin.elim0 := fun α => congrArg X (funext fun i => i.elim0)
    obtain ⟨hhat, hinj⟩ := hatSet_indepOn_of_indepOn hu hC₀
    by_cases hx : X Fin.elim0 ∈ Submodule.span K (zeroVecs V)
    · refine ⟨C₀, V, le_rfl, hV, hC₀, fun _ => X Fin.elim0, const_mem_span hx, fun α _ => hX α⟩
    · let V' := insert (⟨0, fun _ => X Fin.elim0⟩ : Seq E) V
      have hhat' : hatSet K u V' = hatSet K u V := by
        apply subset_antisymm
        · rintro s ⟨m, w, hw, rfl⟩
          rcases hw with hw | hw
          · simp only [Sigma.mk.inj_iff] at hw
            exact absurd hw.1 (Nat.succ_ne_zero _)
          · exact ⟨m, w, hw, rfl⟩
        · exact hatSet_mono (Set.subset_insert _ _)
      have hinj' : HatInj K u V' := by
        intro m w w' hw hw' h
        rcases hw with hw | hw
        · simp only [Sigma.mk.inj_iff] at hw
          exact absurd hw.1 (Nat.succ_ne_zero _)
        rcases hw' with hw' | hw'
        · simp only [Sigma.mk.inj_iff] at hw'
          exact absurd hw'.1 (Nat.succ_ne_zero _)
        exact hinj m w w' hw hw' h
      have hzero' : LinearIndepOn K id (zeroVecs V') := by
        have : zeroVecs V' = insert (X Fin.elim0) (zeroVecs V) := by
          ext e
          simp only [zeroVecs, V', Set.mem_insert_iff, Set.mem_ofPred_eq, Sigma.mk.inj_iff,
            heq_eq_eq, true_and]
          constructor
          · rintro (h | h)
            · exact Or.inl (congrFun h Fin.elim0)
            · exact Or.inr h
          · rintro (h | h)
            · exact Or.inl (funext fun _ => h)
            · exact Or.inr h
        rw [this]
        exact (linearIndepOn_zeroVecs hC₀).id_insert hx
      obtain ⟨C, hC⟩ := exists_indepOn_of_hatSet (hV.insert _) hinj' (hhat' ▸ hhat) hzero'
      refine ⟨C, V', Set.subset_insert _ _, hV.insert _, hC, fun _ => X Fin.elim0,
        Submodule.subset_span ⟨⟨0, fun _ => X Fin.elim0⟩, Set.mem_insert _ _, Fin.elim0,
          fun i => i.elim0, rfl⟩, fun α _ => hX α⟩
  | succ n ih =>
    intro E _ _ V hV C₀ hC₀ X
    obtain ⟨hhat, hinj⟩ := hatSet_indepOn_of_indepOn hu hC₀
    -- the induction hypothesis in the quotient of the ultrapower
    obtain ⟨C₁, VQ, hVQ, hVQf, hC₁, Y', hY', hXY'⟩ :=
      ih (hatSet K u V) (hatSet_finite hV) C₀ hhat (hatQ K u X)
    -- lift the new members
    have hlift : ∀ s : Seq (UQuot K E u), ∃ L : (Fin (s.1 + 1) → ℕ) → E, hatQ K u L = s.2 :=
      fun s => exists_hatQ_eq_seq s.2
    choose L hL using hlift
    let V' := liftSys V VQ L
    have hhat' : hatSet K u V' = VQ := hatSet_liftSys hL hVQ
    have hz0 : LinearIndepOn K id (zeroVecs V') := by
      rw [zeroVecs_liftSys]; exact linearIndepOn_zeroVecs hC₀
    obtain ⟨C₂, hC₂⟩ := exists_indepOn_of_hatSet (liftSys_finite hV hVQf)
      (hatInj_liftSys hL hinj) (hhat' ▸ hC₁) hz0
    -- un-hat the derived representation
    obtain ⟨Y, hY, hYY'⟩ := exists_hatQ_eq (W := V') (hhat' ▸ hY')
    -- the constant parts
    have hz : ∀ t : Fin n → ℕ, ∃ z : E, C₁.GoodTup t →
        ∀ᶠ β in (u : Filter ℕ), X (Fin.snoc t β) - Y (Fin.snoc t β) = z := by
      intro t
      by_cases ht : C₁.GoodTup t
      · have : hatQ K u X t = hatQ K u Y t := by rw [hXY' t ht, hYY']
        obtain ⟨z, hz⟩ := (hatQ_eq_iff u X Y t).1 this
        exact ⟨z, fun _ => hz⟩
      · exact ⟨0, fun h => absurd h ht⟩
    choose Z hZ using hz
    obtain ⟨C₃, V'', hV'', hV''f, hC₃, Z', hZ', hZZ'⟩ := ih V' (liftSys_finite hV hVQf) C₂ hC₂ Z
    -- the final condition
    let T : Finset ℕ → Set (Fin n → ℕ) := fun τ =>
      {t | C₁.GoodTup t ∧ Finset.univ.image t = τ}
    have hTfin : ∀ τ, (T τ).Finite := by
      intro τ
      refine (Set.Finite.pi (t := fun _ => (τ : Set ℕ)) fun _ => τ.finite_toSet).subset ?_
      rintro t ⟨-, ht⟩ j -
      rw [← ht]
      exact Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    let B : Cond u := ⟨fun τ => {β | ∀ t ∈ T τ, X (Fin.snoc t β) - Y (Fin.snoc t β) = Z t},
      fun τ => (hTfin τ).eventually_all.2 fun t ht => hZ t ht.1⟩
    refine ⟨C₁ ⊓ C₃ ⊓ B, V'', Set.subset_union_left.trans hV'', hV''f,
      fun σ hσ => hC₃ σ (hσ.of_inf_left.of_inf_right), ?_⟩
    refine ⟨Y + fun α => Z' (Fin.init α),
      Submodule.add_mem _ (Submodule.span_mono (simpleDerived_mono hV'' _) hY)
        (comp_init_mem_span hZ'), fun α hα => ?_⟩
    have hinit := hα.init
    have h1 : C₁.GoodTup (Fin.init α) := ⟨hinit.1, hinit.2.of_inf_left.of_inf_left⟩
    have h3 : C₃.GoodTup (Fin.init α) := ⟨hinit.1, hinit.2.of_inf_left.of_inf_right⟩
    have hlast := hα.last_mem
    have hB : α (Fin.last n) ∈ B (Finset.univ.image (Fin.init α)) := hlast.2
    have := hB (Fin.init α) ⟨h1, rfl⟩
    rw [Fin.snoc_init_self] at this
    rw [Pi.add_apply, ← hZZ' _ h3, ← this]
    abel

/-- **Kunen's normal form theorem** (condition form, Theorem 3.4). Over a finite field, every
`n`-ary sequence is derived, on some condition, from a finite system independent on it. -/
theorem exists_normalForm (hu : (u : Filter ℕ) ≤ cofinite) {E : Type v} [AddCommGroup E]
    [Module K E] {n : ℕ} (X : (Fin n → ℕ) → E) :
    ∃ (C : Cond u) (W : Set (Seq E)), W.Finite ∧ C.IndepOn K W ∧ C.DerivedOn K W X := by
  have h0 : (⟨fun _ => Set.univ, fun _ => Filter.univ_mem⟩ : Cond u).IndepOn K
      (∅ : Set (Seq E)) := by
    intro σ _
    have : IsEmpty (FamIdx (∅ : Set (Seq E)) (σ : Set ℕ)) := ⟨fun p => p.property.1⟩
    exact linearIndependent_empty_type
  obtain ⟨C, W, -, hW, hC, hX⟩ := exists_normalForm_aux hu n ∅ Set.finite_empty _ h0 X
  exact ⟨C, W, hW, hC, hX⟩

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_009

-- Source: TbeOp3311/NormalForm/Extract.lean
section _Consolidated_010

/-!
# Normal forms along an infinite set

From the condition form of Kunen's normal form theorem we extract an infinite set, enumerated by
a strictly increasing `a`, and re-index sequences along `a`: every `n`-ary sequence `X` over a
finite field agrees at the tuples `a ∘ α` with a linear combination of simple derived sequences
of a finite system whose whole family is linearly independent (`exists_normalForm_seq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E]

/-- Re-indexing a sequence along `a : ℕ → ℕ`. -/
def reindex (a : ℕ → ℕ) (w : Seq E) : Seq E := ⟨w.1, fun β => w.2 (a ∘ β)⟩

/-- A system independent on a condition is independent over every set all of whose finite
subsets are good. -/
theorem linearIndependent_fam_of_good {u : Ultrafilter ℕ} {C : Cond u} {W : Set (Seq E)}
    (hC : C.IndepOn K W) {S : Set ℕ} (hS : ∀ σ : Finset ℕ, (σ : Set ℕ) ⊆ S → C.Good σ) :
    LinearIndependent K (fam W S) := by
  classical
  rw [linearIndependent_iff_linearIndepOn_finset]
  intro s
  let σ : Finset ℕ := s.biUnion fun p => Finset.univ.image p.val.2
  have hσS : (σ : Set ℕ) ⊆ S := by
    intro x hx
    obtain ⟨p, -, hp⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hx)
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hp
    exact p.property.2.2 j
  let g : s → FamIdx W (σ : Set ℕ) := fun p =>
    ⟨p.val.val, p.val.property.1, p.val.property.2.1, fun j =>
      Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨p.val, p.property,
        Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩)⟩
  have hg : Function.Injective g := fun p q h =>
    Subtype.ext (Subtype.ext (congrArg (fun x : FamIdx W (σ : Set ℕ) => x.val) h))
  exact (hC σ (hS σ hσS)).comp g hg

variable [Finite K]

/-- **Normal forms along an infinite set.** -/
theorem exists_normalForm_seq {n : ℕ} (X : (Fin n → ℕ) → E) :
    ∃ (a : ℕ → ℕ) (W : Set (Seq E)), StrictMono a ∧ W.Finite ∧
      LinearIndependent K (fam W Set.univ) ∧
      ∃ Y ∈ Submodule.span K (simpleDerived W n), ∀ α, StrictMono α → X (a ∘ α) = Y α := by
  classical
  let u : Ultrafilter ℕ := hyperfilter ℕ
  have hu : (u : Filter ℕ) ≤ cofinite := hyperfilter_le_cofinite
  obtain ⟨C, W, hW, hC, Y, hY, hXY⟩ := exists_normalForm (K := K) hu X
  obtain ⟨a, ha, hgood⟩ := C.exists_strictMono_good hu
  have hLI := linearIndependent_fam_of_good hC hgood
  refine ⟨a, reindex a '' W, ha, hW.image _, ?_, fun α => Y (a ∘ α), ?_, fun α hα => ?_⟩
  · let Φ : FamIdx W Set.univ → FamIdx (reindex a '' W) Set.univ := fun q =>
      ⟨⟨reindex a q.val.1, q.val.2⟩, ⟨q.val.1, q.property.1, rfl⟩, q.property.2.1,
        fun _ => trivial⟩
    have hΦ : Function.Surjective Φ := by
      intro q
      obtain ⟨⟨⟨m, v⟩, β⟩, hq⟩ := q
      obtain ⟨⟨m', w⟩, hw, hwv⟩ := hq.1
      simp only [reindex, Sigma.mk.inj_iff] at hwv
      obtain ⟨rfl, hwv⟩ := hwv
      cases eq_of_heq hwv
      exact ⟨⟨⟨⟨m', w⟩, β⟩, hw, hq.2.1, fun _ => trivial⟩, rfl⟩
    let ψ : FamIdx W Set.univ → FamIdx W (Set.range a) := fun q =>
      ⟨⟨q.val.1, a ∘ q.val.2⟩, q.property.1, ha.comp q.property.2.1, fun j => ⟨_, rfl⟩⟩
    have hψ : Function.Injective ψ := by
      rintro ⟨⟨w, β⟩, hq⟩ ⟨⟨w', β'⟩, hq'⟩ h
      have h1 := congrArg Subtype.val h
      simp only [ψ, Sigma.mk.inj_iff] at h1
      obtain ⟨rfl, h2⟩ := h1
      have h3 : a ∘ β = a ∘ β' := eq_of_heq h2
      have : β = β' := funext fun j => ha.injective (congrFun h3 j)
      subst this
      rfl
    refine linearIndependent_of_comp_surjective Φ hΦ ?_
    have : fam (reindex a '' W) Set.univ ∘ Φ = fam W (Set.range a) ∘ ψ := rfl
    rw [this]
    exact hLI.comp ψ hψ
  · let R : ((Fin n → ℕ) → E) →ₗ[K] ((Fin n → ℕ) → E) :=
      { toFun := fun Z α => Z (a ∘ α), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have : Submodule.map R (Submodule.span K (simpleDerived W n)) ≤
        Submodule.span K (simpleDerived (reindex a '' W) n) := by
      rw [Submodule.map_span, Submodule.span_le]
      rintro Z ⟨Z', ⟨w, hw, ι, hι, rfl⟩, rfl⟩
      exact Submodule.subset_span ⟨reindex a w, ⟨w, hw, rfl⟩, ι, hι, rfl⟩
    exact this (Submodule.mem_map_of_mem hY)
  · refine hXY _ ⟨ha.comp hα, hgood _ fun x hx => ?_⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
    exact ⟨α j, rfl⟩

end TopologyByExample.Bohr.NormalForm

end
end _Consolidated_010

-- Source: TbeOp3311/Core.lean
section _Consolidated_011

/-!
# No continuous injection from the Bohr topology of `V₂` into that of `V₃`

Let `V₂ = ℕ →₀ ZMod 2` and `V₃ = ℕ →₀ ZMod 3`, with the topologies `linTop` (the Bohr topologies
of these discrete groups). Following Kunen, a continuous map `f : V₂ → V₃` is studied on the
vectors `e_α = e_{α 0} + e_{α 1} + e_{α 2} + e_{α 3}` for strictly increasing `α : Fin 4 → ℕ`:
continuity at `0` says that for every functional `φ` on `V₃` there is a finite colouring of `ℕ`
such that `φ (f e_α) = φ (f 0)` whenever the entries of `α` pair off by colour. Combined with the
normal form theorem and Kunen's case analysis this forces `f e_α = f 0` for some `α`, so `f` is
not injective (`not_injective_of_continuous`). In particular the two spaces are not homeomorphic
(`not_nonempty_homeomorph`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Bohr

/-- The vector `e_{α 0} + e_{α 1} + e_{α 2} + e_{α 3}`. -/
noncomputable def esum (α : Fin 4 → ℕ) : ℕ →₀ ZMod 2 := ∑ j, Finsupp.single (α j) 1

/-- A sum of four distinct basis vectors is nonzero. -/
theorem esum_ne_zero {α : Fin 4 → ℕ} (hα : StrictMono α) : esum α ≠ 0 := by
  intro h
  have := congrArg (fun x : ℕ →₀ ZMod 2 => x (α 0)) h
  simp only [esum, Fin.sum_univ_four, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply,
    Finsupp.single_eq_same] at this
  rw [Finsupp.single_eq_of_ne (hα.injective.ne (by decide)),
    Finsupp.single_eq_of_ne (hα.injective.ne (by decide)),
    Finsupp.single_eq_of_ne (hα.injective.ne (by decide))] at this
  simp at this

/-- Continuity of `f` at `0` in terms of colourings. -/
theorem paired_of_continuous {f : (ℕ →₀ ZMod 2) → (ℕ →₀ ZMod 3)}
    (hf : @Continuous _ _ (linTop 2 _) (linTop 3 _) f) (φ : (ℕ →₀ ZMod 3) →ₗ[ZMod 3] ZMod 3) :
    ∃ (T : Type) (_ : Finite T) (κ : ℕ → T), ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α →
      φ (f (esum α) - f 0) = 0 := by
  have hU : {y | φ y = φ (f 0)} ∈ @nhds _ (linTop 3 _) (f 0) :=
    mem_nhds_linTop.2 ⟨{φ}, by simp⟩
  have hV := @ContinuousAt.preimage_mem_nhds _ _ (linTop 2 _) (linTop 3 _) f 0 _
    (@Continuous.continuousAt _ _ (linTop 2 _) (linTop 3 _) f 0 hf) hU
  obtain ⟨F, hF⟩ := mem_nhds_linTop.1 hV
  refine ⟨F → ZMod 2, inferInstance, fun n ψ => ψ.val (Finsupp.single n 1), fun α _ hα => ?_⟩
  have key : ∀ ψ ∈ F, ψ (esum α) = ψ 0 := by
    intro ψ hψ
    have h2 : ∀ x y : ZMod 2, x + x + y + y = 0 := by decide
    have h2' : ∀ x y : ZMod 2, x + y + y + x = 0 := by decide
    have h2'' : ∀ x y : ZMod 2, x + y + x + y = 0 := by decide
    simp only [esum, Fin.sum_univ_four, map_add, map_zero]
    rcases hα with ⟨h01, h23⟩ | ⟨h02, h13⟩ | ⟨h03, h12⟩
    · have a := congrFun h01 ⟨ψ, hψ⟩
      have b := congrFun h23 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2 _ _
    · have a := congrFun h02 ⟨ψ, hψ⟩
      have b := congrFun h13 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2'' _ _
    · have a := congrFun h03 ⟨ψ, hψ⟩
      have b := congrFun h12 ⟨ψ, hψ⟩
      simp only at a b
      rw [a, b]; exact h2' _ _
  have := hF key
  simp only [Set.mem_preimage, Set.mem_ofPred_eq] at this
  rw [map_sub, this, sub_self]

/-- **Kunen.** There is no continuous injection from `V₂` with its Bohr topology into `V₃` with
its Bohr topology. -/
theorem not_injective_of_continuous {f : (ℕ →₀ ZMod 2) → (ℕ →₀ ZMod 3)}
    (hf : @Continuous _ _ (linTop 2 _) (linTop 3 _) f) : ¬ Function.Injective f := by
  intro hinj
  let X : (Fin 4 → ℕ) → (ℕ →₀ ZMod 3) := fun α => f (esum α) - f 0
  obtain ⟨a, W, ha, hW, hLI, Y, hY, hXY⟩ := NormalForm.exists_normalForm_seq (K := ZMod 3) X
  have hcont : ∀ φ : (ℕ →₀ ZMod 3) →ₗ[ZMod 3] ZMod 3, ∃ (T : Type) (_ : Finite T) (κ : ℕ → T),
      ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α → φ (X (a ∘ α)) = 0 := by
    intro φ
    obtain ⟨T, hT, κ, hκ⟩ := paired_of_continuous hf φ
    exact ⟨T, hT, κ ∘ a, fun α hα hp => hκ (a ∘ α) (ha.comp hα) hp⟩
  obtain ⟨α, hα, h0⟩ := exists_eq_zero_of_paired_of_normalForm (fun α => X (a ∘ α)) hcont W hW
    hLI Y hY hXY
  exact esum_ne_zero (ha.comp hα) (hinj (sub_eq_zero.1 h0) |>.trans rfl)

/-- The Bohr topologies of `V₂` and `V₃` are not homeomorphic. -/
theorem not_nonempty_homeomorph :
    ¬ Nonempty (@Homeomorph (ℕ →₀ ZMod 2) (ℕ →₀ ZMod 3) (linTop 2 _) (linTop 3 _)) := by
  rintro ⟨h⟩
  exact not_injective_of_continuous
    (@Homeomorph.continuous _ _ (linTop 2 _) (linTop 3 _) h)
    (@Homeomorph.injective _ _ (linTop 2 _) (linTop 3 _) h)

end TopologyByExample.Bohr

end
end _Consolidated_011
