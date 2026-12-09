/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Combinatorics.Hindman
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# TBE-OP-1499: an extremally disconnected quasitopological group with no open Abelian subgroup

We disprove
`ArhangelskiiTkachenkoGroups1.At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup`
(Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 4.5.5):
there is an extremally disconnected Hausdorff quasitopological group with no open-and-closed
Abelian subgroup.

The question was posed as Problem 3 of A. V. Arhangel'skii, *On topological and algebraic
structure of extremally disconnected semitopological groups*, Comment. Math. Univ. Carolin. 41
(2000) 803–810, where all spaces are Hausdorff. It was answered by I. V. Protasov, *Remarks on
extremally disconnected semitopological groups*, Comment. Math. Univ. Carolin. 43 (2002)
343–347, Theorems 1 and 2, which give extremally disconnected Hausdorff semitopological groups
with continuous inverse having no open Abelian subgroup at all. Both papers were read in full.
We follow the construction of Protasov's Theorem 2 for the countable case only (the group of
finitary permutations of `ℕ`, a "sparse" idempotent ultrafilter `p` concentrated on involutions
with small support, and the left-invariant topology whose neighbourhoods of `1` are the sets
`P ∪ {1}`, `P ∈ p`). The properties of this topology that the paper quotes from Protasov's
earlier paper on maximal topologies (Siberian Math. J. 39, 1998), which we did not read, are
proved directly here by our own arguments. In particular we do not prove that the topology is
maximal (from which the paper obtains extremal disconnectedness); we prove extremal
disconnectedness directly, and we prove the Hausdorff property (a standing assumption of the
paper) from the fact that point stabilisers are open subgroups.

The topology `τ p` coincides with the catalogue's `ultrafilterLeftTopology p`
(`τ_eq_ultrafilterLeftTopology`), and `p * p = p` is the catalogue's `IsIdempotentUltrafilter p`
(`isIdempotentUltrafilter_iff`).

## Construction

* `G` is the group of permutations of `ℕ` with finite support.
* A set `A ⊆ G` is *sparse* if some point `x` has infinitely many images `g x`, `g ∈ A`.
  Sparse sets are closed under supersets and left translates, and the non-sparse sets are
  closed under finite unions. Every sparse set contains two non-commuting elements.
* `D F` is the set of involutions of `G` fixing the finite set `F` pointwise; it is sparse.
* The ultrafilters containing every `D F` and only sparse sets form a nonempty closed
  subsemigroup of `βG`, so (Ellis–Numakura, in Mathlib) it contains an idempotent `p`.
* For an ultrafilter `p` on a group, `τ p` is the topology in which `U` is open when
  `x⁻¹ U ∈ p` for every `x ∈ U`.

## Properties of `τ p`

* Left translations are continuous for every `p`.
* If `p` is idempotent, `τ p` is extremally disconnected: the closure of an open `U` is
  `U ∪ { x | x⁻¹ U ∈ p }`, which is open by idempotence.
* If, for every `f`, `p` contains the involutions commuting with `f`, right translations and
  inversion are continuous.
* If every element `x ≠ 1` lies outside some subgroup belonging to `p`, `τ p` is Hausdorff
  (subgroups in `p` are open).
* An open subgroup belongs to `p`; for our `p` it is sparse, hence not Abelian.

The result is the published one; it is not claimed as new, and the Lean proof has not been
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1499

attribute [local instance] Ultrafilter.semigroup

/-! ### Ultrafilter topologies on groups -/

section Generic

variable {G : Type*} [Group G]

/-- Membership in a product of ultrafilters. -/
theorem mem_mul_iff {p q : Ultrafilter G} {A : Set G} :
    A ∈ p * q ↔ { g | { h | g * h ∈ A } ∈ q } ∈ p :=
  Ultrafilter.eventually_mul p q (· ∈ A)

/-- The left-invariant topology of an ultrafilter `p`: `U` is open when `x⁻¹ U ∈ p` for every
`x ∈ U`. -/
@[instance_reducible]
def τ (p : Ultrafilter G) : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, { h | x * h ∈ U } ∈ p
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hU hV x hx := inter_mem (hU x hx.1) (hV x hx.2)
  isOpen_sUnion S hS x := by
    rintro ⟨U, hU, hxU⟩
    exact mem_of_superset (hS U hU x hxU) fun h hh => ⟨U, hU, hh⟩

variable (p : Ultrafilter G)

theorem isOpen_iff {U : Set G} :
    @IsOpen G (τ p) U ↔ ∀ x ∈ U, { h | x * h ∈ U } ∈ p := Iff.rfl

/-- `τ p` is the catalogue's left-invariant ultrafilter topology `𝒯_p`. -/
theorem τ_eq_ultrafilterLeftTopology : τ p = ultrafilterLeftTopology p :=
  (TopologicalSpace.generateFrom_setOfPred_isOpen (τ p)).symm

/-- Idempotence `p * p = p` in Mathlib's semigroup `βG` is the catalogue's
`IsIdempotentUltrafilter`. -/
theorem isIdempotentUltrafilter_iff : p * p = p ↔ IsIdempotentUltrafilter p := by
  refine ⟨fun hp A => ?_, fun h => Ultrafilter.ext fun A => ?_⟩
  · rw [← mem_mul_iff, hp]
  · rw [mem_mul_iff]; exact (h A).symm

/-- Left translates of open sets are open. -/
theorem isOpen_preimage_mul_left {U : Set G} (hU : @IsOpen G (τ p) U) (g : G) :
    @IsOpen G (τ p) { x | g * x ∈ U } := by
  intro x hx
  simpa [mul_assoc] using hU _ hx

/-- In `τ p`, left translations are continuous. -/
theorem continuous_mul_left' (g : G) : @Continuous G G (τ p) (τ p) (g * ·) :=
  @continuous_def G G (τ p) (τ p) _ |>.2 fun _ hU => isOpen_preimage_mul_left p hU g

/-- A subgroup belonging to `p` is open. -/
theorem isOpen_subgroup {H : Subgroup G} (hH : (H : Set G) ∈ p) :
    @IsOpen G (τ p) (H : Set G) := by
  intro x hx
  refine mem_of_superset hH fun h hh => ?_
  exact H.mul_mem hx hh

/-- An open subgroup belongs to `p`. -/
theorem mem_of_isOpen_subgroup {H : Subgroup G} (hH : @IsOpen G (τ p) (H : Set G)) :
    (H : Set G) ∈ p := by
  simpa using hH 1 H.one_mem

/-- If every element `x ≠ 1` lies outside some subgroup belonging to `p`, then `τ p` is
Hausdorff. -/
theorem t2Space (hsep : ∀ x : G, x ≠ 1 → ∃ H : Subgroup G, (H : Set G) ∈ p ∧ x ∉ H) :
    @T2Space G (τ p) := by
  let := τ p
  refine ⟨fun a b hab => ?_⟩
  obtain ⟨H, hHp, hx⟩ := hsep (a⁻¹ * b) (by
    intro h; exact hab (inv_mul_eq_one.1 h))
  have hHo := isOpen_subgroup p hHp
  refine ⟨{ y | a⁻¹ * y ∈ (H : Set G) }, { y | b⁻¹ * y ∈ (H : Set G) },
    isOpen_preimage_mul_left p hHo _, isOpen_preimage_mul_left p hHo _,
    by simp, by simp, ?_⟩
  refine Set.disjoint_left.2 fun y hya hyb => hx ?_
  have := H.mul_mem hya (H.inv_mem hyb)
  simpa [mul_assoc] using this

/-- If `p` contains, for each `f`, the involutions commuting with `f`, then `τ p` is a
quasitopological group. -/
theorem isQuasitopologicalGroup
    (hcent : ∀ f : G, { h | h * f = f * h ∧ h * h = 1 } ∈ p) :
    @IsQuasitopologicalGroup G _ (τ p) := by
  let := τ p
  refine ⟨⟨continuous_mul_left' p, fun f => continuous_def.2 fun U hU => ?_⟩,
    continuous_def.2 fun U hU => ?_⟩
  · intro x hx
    refine mem_of_superset (inter_mem (hU _ hx) (hcent f)) fun h ⟨hh, hc, _⟩ => ?_
    change x * h * f ∈ U
    have : x * h * f = x * f * h := by rw [mul_assoc, hc, ← mul_assoc]
    rw [this]; exact hh
  · intro x hx
    change x⁻¹ ∈ U at hx
    refine mem_of_superset (inter_mem (hU _ hx) (hcent x⁻¹)) fun h ⟨hh, hc, hi⟩ => ?_
    change (x * h)⁻¹ ∈ U
    have hinv : h⁻¹ = h := inv_eq_of_mul_eq_one_right hi
    rw [mul_inv_rev, hinv, hc]; exact hh

variable {p}

/-- For an idempotent `p` and `A ∈ p`, the elements `g ∈ A` with `g⁻¹ A ∈ p`. -/
def star (p : Ultrafilter G) (A : Set G) : Set G := { g ∈ A | { h | g * h ∈ A } ∈ p }

theorem star_subset (A : Set G) : star p A ⊆ A := fun _ h => h.1

theorem star_mem (hp : p * p = p) {A : Set G} (hA : A ∈ p) : star p A ∈ p := by
  have : A ∈ p * p := by rw [hp]; exact hA
  have h2 := inter_mem hA (mem_mul_iff.1 this)
  exact h2

theorem translate_star_mem (hp : p * p = p) {A : Set G} {g : G} (hg : g ∈ star p A) :
    { h | g * h ∈ star p A } ∈ p := by
  have h1 : { h | g * h ∈ A } ∈ p * p := by rw [hp]; exact hg.2
  have h2 : { h | { k | g * h * k ∈ A } ∈ p } ∈ p :=
    mem_of_superset (mem_mul_iff.1 h1) fun h hh => by simpa [mul_assoc] using hh
  have h3 := inter_mem hg.2 h2
  exact h3

/-- For an idempotent `p` and `A ∈ p`, the set `x (A ∪ {1})` contains an open neighbourhood of
`x`. -/
theorem exists_open_nhds (hp : p * p = p) {A : Set G} (hA : A ∈ p) (x : G) :
    ∃ V : Set G, @IsOpen G (τ p) V ∧ x ∈ V ∧ ∀ y ∈ V, y = x ∨ x⁻¹ * y ∈ A := by
  have hU : @IsOpen G (τ p) (insert 1 (star p A)) := by
    rintro y (rfl | hy)
    · exact mem_of_superset (star_mem hp hA) fun h hh => Or.inr (by simpa using hh)
    · exact mem_of_superset (translate_star_mem hp hy) fun h hh => Or.inr hh
  refine ⟨{ y | x⁻¹ * y ∈ insert 1 (star p A) }, isOpen_preimage_mul_left p hU _,
    by simp, fun y hy => ?_⟩
  rcases hy with hy | hy
  · exact Or.inl (inv_mul_eq_one.1 hy).symm
  · exact Or.inr (star_subset A hy)

/-- For an idempotent `p`, the topology `τ p` is extremally disconnected. -/
theorem extremallyDisconnected (hp : p * p = p) : @ExtremallyDisconnected G (τ p) := by
  let := τ p
  refine ⟨fun U hU => ?_⟩
  have hcl : closure U = U ∪ { x | { h | x * h ∈ U } ∈ p } := by
    apply Subset.antisymm
    · intro x hx
      by_contra hx'
      simp only [mem_union, mem_ofPred_eq, not_or] at hx'
      have hA : { h | x * h ∈ U }ᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hx'.2
      obtain ⟨V, hVo, hxV, hV⟩ := exists_open_nhds hp hA x
      obtain ⟨y, hyV, hyU⟩ := mem_closure_iff.1 hx V hVo hxV
      rcases hV y hyV with rfl | hy
      · exact hx'.1 hyU
      · exact hy (by simpa using hyU)
    · rintro x (hx | hx)
      · exact subset_closure hx
      · refine mem_closure_iff.2 fun V hVo hxV => ?_
        obtain ⟨h, hV, hU'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hVo x hxV) hx)
        exact ⟨x * h, hV, hU'⟩
  rw [hcl]
  rintro y (hy | hy)
  · exact mem_of_superset (hU y hy) fun h hh => Or.inl hh
  · have h1 : { h | y * h ∈ U } ∈ p * p := by rw [hp]; exact hy
    refine mem_of_superset (mem_mul_iff.1 h1) fun h hh => Or.inr ?_
    change { k | y * h * k ∈ U } ∈ p
    simpa [mul_assoc] using hh

end Generic

/-! ### The group of finitary permutations -/

/-- The subgroup of permutations of `ℕ` moving only finitely many points. -/
def finitary : Subgroup (Equiv.Perm ℕ) where
  carrier := { f | { a | f a ≠ a }.Finite }
  one_mem' := by simp
  mul_mem' {f g} hf hg := by
    refine (Set.Finite.union hf hg).subset fun a ha => ?_
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact ha (by simp [Equiv.Perm.mul_apply, h.1, h.2])
  inv_mem' {f} hf := by
    refine hf.subset fun a ha => ?_
    intro h
    exact ha (by rw [Equiv.Perm.inv_eq_iff_eq]; exact h.symm)

/-- The group of finitary permutations of `ℕ`. -/
abbrev FinPerm : Type := ↥finitary

/-- The support of a finitary permutation is finite. -/
theorem finite_support (g : FinPerm) : { a | (g : Equiv.Perm ℕ) a ≠ a }.Finite := g.property

/-- The support of a finitary permutation, as a finite set. -/
def supp (g : FinPerm) : Finset ℕ := (finite_support g).toFinset

theorem mem_supp {g : FinPerm} {a : ℕ} : a ∈ supp g ↔ (g : Equiv.Perm ℕ) a ≠ a := by
  simp [supp]

theorem mul_apply' (g h : FinPerm) (a : ℕ) :
    ((g * h : FinPerm) : Equiv.Perm ℕ) a = (g : Equiv.Perm ℕ) ((h : Equiv.Perm ℕ) a) := rfl

/-- The finitary permutations fixing `F` pointwise. -/
def Stab (F : Finset ℕ) : Set FinPerm := { g | ∀ a ∈ F, (g : Equiv.Perm ℕ) a = a }

/-- The involutions of `FinPerm` fixing `F` pointwise. -/
def D (F : Finset ℕ) : Set FinPerm := { g | g ∈ Stab F ∧ g * g = 1 }

/-- A permutation fixing the support of `f` pointwise commutes with `f`. -/
theorem commute_of_mem_stab {f g : FinPerm} (hg : g ∈ Stab (supp f)) : f * g = g * f := by
  have hd : Equiv.Perm.Disjoint (f : Equiv.Perm ℕ) g := fun a => by
    by_cases ha : (f : Equiv.Perm ℕ) a = a
    · exact Or.inl ha
    · exact Or.inr (hg a (mem_supp.2 ha))
  exact Subtype.ext hd.commute.eq

theorem mul_mem_D {F : Finset ℕ} {g h : FinPerm} (hg : g ∈ D F) (hh : h ∈ D (F ∪ supp g)) :
    g * h ∈ D F := by
  refine ⟨fun a ha => ?_, ?_⟩
  · rw [mul_apply', hh.1 a (Finset.mem_union_left _ ha), hg.1 a ha]
  · have hc : g * h = h * g :=
      commute_of_mem_stab fun a ha => hh.1 a (Finset.mem_union_right _ ha)
    calc g * h * (g * h) = g * g * (h * h) := by
          rw [mul_assoc, ← mul_assoc h, ← hc, mul_assoc, mul_assoc]
      _ = 1 := by rw [hg.2, hh.2, one_mul]

/-- The stabiliser of a point, as a subgroup of `FinPerm`. -/
def pointStab (a : ℕ) : Subgroup FinPerm where
  carrier := { g | (g : Equiv.Perm ℕ) a = a }
  one_mem' := rfl
  mul_mem' {g h} hg hh := by
    change ((g * h : FinPerm) : Equiv.Perm ℕ) a = a
    rw [mul_apply', show (h : Equiv.Perm ℕ) a = a from hh]; exact hg
  inv_mem' {g} hg := by
    change ((g : Equiv.Perm ℕ))⁻¹ a = a
    rw [Equiv.Perm.inv_eq_iff_eq]; exact (show (g : Equiv.Perm ℕ) a = a from hg).symm

/-! ### Sparse sets -/

/-- A set `A` of finitary permutations is *sparse* if some point has infinitely many images
under elements of `A`. -/
def Sparse (A : Set FinPerm) : Prop :=
  ∃ x : ℕ, ((fun g : FinPerm => (g : Equiv.Perm ℕ) x) '' A).Infinite

theorem Sparse.mono {A B : Set FinPerm} (hAB : A ⊆ B) (hA : Sparse A) : Sparse B :=
  let ⟨x, hx⟩ := hA
  ⟨x, hx.mono (image_mono hAB)⟩

theorem not_sparse_empty : ¬ Sparse ∅ := by
  rintro ⟨x, hx⟩
  simp at hx

theorem not_sparse_union {A B : Set FinPerm} (hA : ¬ Sparse A) (hB : ¬ Sparse B) :
    ¬ Sparse (A ∪ B) := by
  rintro ⟨x, hx⟩
  rw [image_union] at hx
  exact hx (Set.not_infinite.1 (fun h => hA ⟨x, h⟩) |>.union
    (Set.not_infinite.1 fun h => hB ⟨x, h⟩))

/-- If a left translate `g⁻¹ A` is sparse, so is `A`. -/
theorem Sparse.of_translate {A : Set FinPerm} {g : FinPerm} (h : Sparse { h | g * h ∈ A }) :
    Sparse A := by
  obtain ⟨x, hx⟩ := h
  refine ⟨x, (hx.image (g : Equiv.Perm ℕ).injective.injOn).mono ?_⟩
  rintro _ ⟨_, ⟨h, hh, rfl⟩, rfl⟩
  exact ⟨g * h, hh, rfl⟩

/-- Each set `D F` is sparse: transpositions `(x y)` with `x, y ∉ F` lie in it. -/
theorem sparse_D (F : Finset ℕ) : Sparse (D F) := by
  obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset F
  refine ⟨x, ((insert x F).finite_toSet.infinite_compl).mono ?_⟩
  intro y hy
  have hy' : y ∉ insert x F := hy
  rw [Finset.mem_insert, not_or] at hy'
  have hmem : Equiv.swap x y ∈ finitary := by
    refine (Set.toFinite ({x, y} : Set ℕ)).subset fun a ha => ?_
    by_contra h
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at h
    exact ha (Equiv.swap_apply_of_ne_of_ne h.1 h.2)
  refine ⟨⟨_, hmem⟩, ⟨fun a ha => ?_, Subtype.ext (Equiv.swap_mul_self x y)⟩,
    Equiv.swap_apply_left x y⟩
  exact Equiv.swap_apply_of_ne_of_ne (by rintro rfl; exact hx ha)
    (by rintro rfl; exact hy'.2 ha)

/-- Every sparse set contains two non-commuting elements. -/
theorem Sparse.exists_not_commute {A : Set FinPerm} (hA : Sparse A) :
    ∃ h ∈ A, ∃ g ∈ A, h * g ≠ g * h := by
  obtain ⟨x, hx⟩ := hA
  obtain ⟨h, hhA, hhx⟩ : ∃ h ∈ A, (h : Equiv.Perm ℕ) x ≠ x := by
    by_contra hc
    push Not at hc
    refine hx ((Set.finite_singleton x).subset ?_)
    rintro _ ⟨g, hg, rfl⟩
    exact hc g hg
  obtain ⟨g, hgA, hgx⟩ : ∃ g ∈ A, (h : Equiv.Perm ℕ) ((g : Equiv.Perm ℕ) x) =
      (g : Equiv.Perm ℕ) x := by
    by_contra hc
    push Not at hc
    refine hx ((finite_support h).subset ?_)
    rintro _ ⟨g, hg, rfl⟩
    exact hc g hg
  refine ⟨h, hhA, g, hgA, fun e => hhx ?_⟩
  have := congrArg (fun k : FinPerm => (k : Equiv.Perm ℕ) x) e
  simp only [mul_apply'] at this
  rw [hgx] at this
  exact ((g : Equiv.Perm ℕ).injective this).symm

/-! ### A sparse idempotent ultrafilter -/

/-- The ultrafilters containing every `D F` and no non-sparse set. -/
def K : Set (Ultrafilter FinPerm) :=
  { p | (∀ F : Finset ℕ, D F ∈ p) ∧ ∀ A : Set FinPerm, ¬ Sparse A → Aᶜ ∈ p }

theorem sparse_of_mem_K {p : Ultrafilter FinPerm} (hp : p ∈ K) {A : Set FinPerm} (hA : A ∈ p) :
    Sparse A := by
  by_contra h
  exact Ultrafilter.compl_mem_iff_notMem.1 (hp.2 A h) hA

theorem isClosed_K : IsClosed K := by
  simp only [K, Set.ofPred_and, Set.ofPred_forall]
  exact (isClosed_iInter fun F => ultrafilter_isClosed_basic _).inter
    (isClosed_iInter fun A => isClosed_iInter fun _ => ultrafilter_isClosed_basic _)

/-- The filter of sets `B` such that `D F \ B` is not sparse for some finite `F`. -/
def φ : Filter FinPerm where
  sets := { B | ∃ F : Finset ℕ, ¬ Sparse (D F \ B) }
  univ_sets := ⟨∅, by simpa using not_sparse_empty⟩
  sets_of_superset := by
    rintro B B' ⟨F, hF⟩ hBB'
    exact ⟨F, fun h => hF (h.mono (sdiff_subset_sdiff_right hBB'))⟩
  inter_sets := by
    rintro B B' ⟨F, hF⟩ ⟨F', hF'⟩
    refine ⟨F ∪ F', fun h => not_sparse_union hF hF' (h.mono ?_)⟩
    rintro g ⟨⟨hgs, hgi⟩, hg⟩
    by_cases hB : g ∈ B
    · refine Or.inr ⟨⟨fun a ha => hgs a (Finset.mem_union_right _ ha), hgi⟩, fun hB' => ?_⟩
      exact hg ⟨hB, hB'⟩
    · exact Or.inl ⟨⟨fun a ha => hgs a (Finset.mem_union_left _ ha), hgi⟩, hB⟩

instance : φ.NeBot := by
  refine ⟨fun h => ?_⟩
  have : (∅ : Set FinPerm) ∈ φ := h ▸ Filter.mem_bot
  obtain ⟨F, hF⟩ := this
  exact hF (by simpa using sparse_D F)

theorem K_nonempty : K.Nonempty := by
  refine ⟨Ultrafilter.of φ, fun F => Ultrafilter.of_le φ ⟨F, by simpa using not_sparse_empty⟩,
    fun A hA => Ultrafilter.of_le φ ⟨∅, fun h => hA (h.mono fun g hg => ?_)⟩⟩
  simpa using hg.2

theorem mul_mem_K {p q : Ultrafilter FinPerm} (hp : p ∈ K) (hq : q ∈ K) : p * q ∈ K := by
  refine ⟨fun F => mem_mul_iff.2 (mem_of_superset (hp.1 F) fun g hg => ?_), fun A hA => ?_⟩
  · exact mem_of_superset (hq.1 (F ∪ supp g)) fun h hh => mul_mem_D hg hh
  · rw [Ultrafilter.compl_mem_iff_notMem]
    intro hA'
    obtain ⟨g, hg⟩ := Ultrafilter.nonempty_of_mem (mem_mul_iff.1 hA')
    exact hA (sparse_of_mem_K hq hg).of_translate

theorem exists_idempotent_mem_K : ∃ p ∈ K, p * p = p :=
  exists_idempotent_in_compact_subsemigroup Ultrafilter.continuous_mul_left K K_nonempty
    isClosed_K.isCompact fun _ hp _ hq => mul_mem_K hp hq

/-- A fixed sparse idempotent ultrafilter on `FinPerm`. -/
def pIdem : Ultrafilter FinPerm := exists_idempotent_mem_K.choose

theorem pIdem_mem_K : pIdem ∈ K := exists_idempotent_mem_K.choose_spec.1

theorem pIdem_idem : pIdem * pIdem = pIdem := exists_idempotent_mem_K.choose_spec.2

theorem pIdem_cent (f : FinPerm) : { h | h * f = f * h ∧ h * h = 1 } ∈ pIdem :=
  mem_of_superset (pIdem_mem_K.1 (supp f)) fun _ hh =>
    ⟨(commute_of_mem_stab hh.1).symm, hh.2⟩

theorem pIdem_sep (x : FinPerm) (hx : x ≠ 1) :
    ∃ H : Subgroup FinPerm, (H : Set FinPerm) ∈ pIdem ∧ x ∉ H := by
  obtain ⟨a, ha⟩ : ∃ a, (x : Equiv.Perm ℕ) a ≠ a := by
    by_contra h
    push Not at h
    exact hx (Subtype.ext (Equiv.ext h))
  refine ⟨pointStab a, mem_of_superset (pIdem_mem_K.1 {a}) fun g hg => ?_, ha⟩
  exact hg.1 a (Finset.mem_singleton_self a)

/-- **TBE-OP-1499** fails: the finitary permutations of `ℕ`, with the topology of a sparse
idempotent ultrafilter, form an extremally disconnected Hausdorff quasitopological group with no
open-and-closed Abelian subgroup (Protasov 2002, Theorem 2, countable case). -/
theorem disproved : ¬ At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup := by
  intro h
  unfold At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup at h
  obtain ⟨H, hH, hab⟩ := @h FinPerm _ (τ pIdem) (isQuasitopologicalGroup pIdem pIdem_cent)
    (t2Space pIdem pIdem_sep) (extremallyDisconnected pIdem_idem)
  have hmem := mem_of_isOpen_subgroup pIdem (@IsClopen.isOpen _ (τ pIdem) _ hH)
  obtain ⟨a, ha, b, hb, hne⟩ := (sparse_of_mem_K pIdem_mem_K hmem).exists_not_commute
  exact hne (hab a ha b hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp1499
