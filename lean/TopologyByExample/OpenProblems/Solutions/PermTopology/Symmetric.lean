/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PermTopology.Pointwise
public import TopologyByExample.OpenProblems.Solutions.PermTopology.Zariski
public import Mathlib.Data.Fintype.Pi

/-!
# Zariski, Markov and pointwise topologies on an infinite symmetric group

For an infinite type `X`, the Zariski topology, the Markov topology and the topology of pointwise
convergence on the symmetric group `Equiv.Perm X` coincide. This is the case `G = S(X)` of
Theorem 2.1 and Corollary 3.1 of Banakh, Guran and Protasov, *Algebraically determined topologies
on permutation groups* (Topology Appl. 2012). In particular, every unconditionally closed subset
of `Equiv.Perm X` is Zariski-closed, so the Zariski and Markov topologies of the symmetric group
agree; this answers a question of Dikranjan and Shakhmatov.

Since the Zariski topology is always coarser than the Markov topology, which is coarser than any
Hausdorff group topology, it suffices to show that each set `{g | g x = y}` is Zariski-open.
The proof follows Banakh, Guran and Protasov, working throughout in the Zariski topology:

* For a finite set `A ⊆ X` with three elements, the pointwise stabiliser `Fix A` of `A` is
  Zariski-closed: if `f` moves `a ∈ A`, choose `b ∈ A \ {a, f a}`; the transposition `t` of `a`
  and `b` commutes with every element of `Fix A` but not with `f`, and
  `{g | g * t * g⁻¹ ≠ t}` is a Zariski-open set.
* Take disjoint three-element sets `A` and `B`. If neither `Fix A` nor `Fix B` had interior,
  then the set of `g` with `g '' A ⊆ A ∪ B`, a subset of finitely many translates of `Fix A`,
  would have empty interior, and likewise for `B`. But the Zariski-open neighbourhood of `1`
  cut out by the conditions `(u s u⁻¹) t (u s u⁻¹)⁻¹ ≠ t` for the non-commuting transpositions
  `s = (a b)`, `t = (a c)` with `a ∈ A`, `b ≠ c ∈ B` contains an element `u` moving some `a ∈ A`
  and some `b ∈ B` outside `A ∪ B`, and then `u s u⁻¹` commutes with `t`, a contradiction.
* So some `Fix A` with `A` nonempty is open, hence (conjugating) each stabiliser of a point is
  open, and so is each set `{g | g x = y}`, a translate of a stabiliser.

## Main results

* `zariskiTopology_perm_eq_pointwiseTopology`: for infinite `X`, the Zariski topology of
  `Equiv.Perm X` is the topology of pointwise convergence.
* `markovTopology_perm_eq_zariskiTopology`: for infinite `X`, the Markov and Zariski topologies
  of `Equiv.Perm X` coincide.
* `isClosed_zariskiTopology_perm_of_isUnconditionallyClosed`: for infinite `X`, every
  unconditionally closed subset of `Equiv.Perm X` is Zariski-closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology Equiv

namespace TopologyByExample.GroupTopologies

variable {X : Type*}

section Zariski

attribute [local instance] zariskiTopology

/-- The pointwise stabiliser of a finite set, as a subgroup of `Equiv.Perm X`. -/
def fixFinset (A : Finset X) : Subgroup (Perm X) where
  carrier := {g | ∀ x ∈ A, g x = x}
  mul_mem' {g h} hg hh x hx := by simp [hh x hx, hg x hx]
  one_mem' _ _ := rfl
  inv_mem' {g} hg x hx := Perm.inv_eq_iff_eq.2 (hg x hx).symm

theorem mem_fixFinset {A : Finset X} {g : Perm X} : g ∈ fixFinset A ↔ ∀ x ∈ A, g x = x :=
  Iff.rfl

/-- A permutation moving `a` does not commute with the transposition of `a` and a point `b`
different from `a` and `f a` (Banakh–Guran–Protasov, Lemma 2.2). -/
theorem mul_swap_mul_inv_ne [DecidableEq X] {f : Perm X} {a b : X} (ha : f a ≠ a) (hba : b ≠ a)
    (hbf : b ≠ f a) : f * swap a b * f⁻¹ ≠ swap a b := by
  intro h
  have h₁ : (f * swap a b * f⁻¹) (f a) = f b := by simp
  have h₂ : swap a b (f a) = f a := swap_apply_of_ne_of_ne ha (Ne.symm hbf)
  rw [h, h₂] at h₁
  exact hba (f.injective h₁).symm

/-- A permutation that fixes `a` and `b` commutes with their transposition. -/
theorem mul_swap_mul_inv_of_apply_eq [DecidableEq X] {g : Perm X} {a b : X} (ha : g a = a)
    (hb : g b = b) :
    g * swap a b * g⁻¹ = swap a b := by
  rw [mul_swap_eq_swap_mul, ha, hb, mul_inv_cancel_right]

/-- The pointwise stabiliser of a three-element set is Zariski-closed (Banakh–Guran–Protasov,
Lemma 2.4). -/
theorem isClosed_zariskiTopology_fixFinset {A : Finset X} (hA : A.card = 3) :
    IsClosed (fixFinset A : Set (Perm X)) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro f hf
  have hf' : ¬ ∀ x ∈ A, f x = x := fun h => hf (mem_fixFinset.2 h)
  push Not at hf'
  obtain ⟨a, haA, hfa⟩ := hf'
  obtain ⟨b, hbA, hbf⟩ : ∃ b ∈ A.erase a, b ≠ f a :=
    Finset.exists_mem_ne (by rw [Finset.card_erase_of_mem haA, hA]; omega) (f a)
  have hba : b ≠ a := Finset.ne_of_mem_erase hbA
  refine ⟨{g | g * swap a b * g⁻¹ ≠ swap a b}, fun g hg hgA => hg ?_,
    isOpen_zariskiTopology_setOf_conj_ne _ _, mul_swap_mul_inv_ne hfa hba hbf⟩
  exact mul_swap_mul_inv_of_apply_eq (mem_fixFinset.1 hgA a haA)
    (mem_fixFinset.1 hgA b (Finset.mem_of_mem_erase hbA))

/-- A subgroup that is not Zariski-open has empty interior. -/
theorem interior_zariskiTopology_subgroup_eq_empty {G : Type*} [Group G] {H : Subgroup G}
    (hH : ¬ IsOpen (H : Set G)) : interior (H : Set G) = ∅ := by
  by_contra hne
  exact hH (isOpen_zariskiTopology_subgroup isOpen_interior
    (Set.ne_empty_iff_nonempty.1 hne) interior_subset)

/-- If the stabiliser of `A` is closed with empty interior, then so is (a closed set containing)
the set of permutations mapping `A` into a finite set `C` (Banakh–Guran–Protasov, Claim 2.7). -/
theorem exists_isClosed_zariskiTopology_mapsTo (A C : Finset X)
    (hcl : IsClosed (fixFinset A : Set (Perm X)))
    (hint : interior (fixFinset A : Set (Perm X)) = ∅) :
    ∃ M : Set (Perm X), IsClosed M ∧ interior M = ∅ ∧ {g : Perm X | ∀ x ∈ A, g x ∈ C} ⊆ M := by
  classical
  -- For each map `φ : A → C` realised by some permutation, choose such a permutation.
  let rep : (A → C) → Perm X := fun φ =>
    if h : ∃ g : Perm X, ∀ x : A, g x = φ x then h.choose else 1
  let piece : (A → C) → Set (Perm X) := fun φ =>
    (fun g => (rep φ)⁻¹ * g * 1) ⁻¹' (fixFinset A : Set (Perm X))
  refine ⟨⋃ φ ∈ (Finset.univ : Finset (A → C)), piece φ, ?_, ?_, ?_⟩
  · exact isClosed_biUnion_finset fun φ _ =>
      hcl.preimage (continuous_zariskiTopology_mul_mul _ _)
  · refine interior_biUnion_finset_eq_empty _ _ (fun φ _ =>
      hcl.preimage (continuous_zariskiTopology_mul_mul _ _)) fun φ _ => ?_
    simp only [piece]
    rw [interior_zariskiTopology_preimage_mul_mul, hint, preimage_empty]
  · intro g hg
    let φ : A → C := fun x => ⟨g x, hg x x.property⟩
    have hex : ∃ k : Perm X, ∀ x : A, k x = φ x := ⟨g, fun x => rfl⟩
    have hrep : ∀ x : A, rep φ x = g x := by
      intro x
      simp only [rep, hex, ↓reduceDIte]
      exact hex.choose_spec x
    simp only [mem_iUnion]
    refine ⟨φ, Finset.mem_univ _, ?_⟩
    simp only [piece, mem_preimage, mul_one, SetLike.mem_coe, mem_fixFinset, Perm.coe_mul,
      Function.comp_apply]
    intro x hx
    exact Perm.inv_eq_iff_eq.2 (hrep ⟨x, hx⟩).symm

variable [Infinite X]

/-- For an infinite `X`, the pointwise stabiliser of some nonempty finite set is Zariski-open
(Banakh–Guran–Protasov, Lemma 2.5). -/
theorem exists_isOpen_zariskiTopology_fixFinset :
    ∃ A : Finset X, A.Nonempty ∧ IsOpen (fixFinset A : Set (Perm X)) := by
  classical
  obtain ⟨A, hA⟩ := Infinite.exists_subset_card_eq X 3
  obtain ⟨B, hBA, hB⟩ := (A.finite_toSet.infinite_compl).exists_subset_card_eq 3
  have hAne : A.Nonempty := Finset.card_pos.1 (by omega)
  have hBne : B.Nonempty := Finset.card_pos.1 (by omega)
  by_contra hcon
  push Not at hcon
  have hintA := interior_zariskiTopology_subgroup_eq_empty (hcon A hAne)
  have hintB := interior_zariskiTopology_subgroup_eq_empty (hcon B hBne)
  set C := A ∪ B
  obtain ⟨MA, hMAc, hMAi, hMA⟩ :=
    exists_isClosed_zariskiTopology_mapsTo A C (isClosed_zariskiTopology_fixFinset hA) hintA
  obtain ⟨MB, hMBc, hMBi, hMB⟩ :=
    exists_isClosed_zariskiTopology_mapsTo B C (isClosed_zariskiTopology_fixFinset hB) hintB
  have hM : interior (MA ∪ MB) = ∅ := by
    rw [interior_union_isClosed_of_interior_empty hMAc hMBi, hMAi]
  have hdisj : ∀ a ∈ A, ∀ b ∈ B, b ≠ a := by
    intro a ha b hb hab
    exact hBA (Finset.mem_coe.2 hb) (hab ▸ Finset.mem_coe.2 ha)
  -- The Zariski-open neighbourhood of `1`.
  let U : Set (Perm X) := ⋂ a ∈ A, ⋂ b ∈ B, ⋂ c ∈ B.erase b,
    {u | (u * swap a b * u⁻¹) * swap a c * (u * swap a b * u⁻¹)⁻¹ ≠ swap a c}
  have hU : IsOpen U :=
    isOpen_biInter_finset fun a _ => isOpen_biInter_finset fun b _ =>
      isOpen_biInter_finset fun c _ => isOpen_zariskiTopology_setOf_conj_conj_ne _ _ _
  have h1U : (1 : Perm X) ∈ U := by
    simp only [U, mem_iInter, mem_ofPred_eq, one_mul, inv_one, mul_one]
    intro a ha b hb c hc
    refine mul_swap_mul_inv_ne ?_ (hdisj a ha c (Finset.mem_of_mem_erase hc)) ?_
    · rw [swap_apply_left]
      exact hdisj a ha b hb
    · rw [swap_apply_left]
      exact Finset.ne_of_mem_erase hc
  obtain ⟨u, huU, huM⟩ : ∃ u ∈ U, u ∉ MA ∪ MB := by
    by_contra! h
    have : U ⊆ interior (MA ∪ MB) := interior_maximal h hU
    rw [hM] at this
    exact this h1U
  have huA : u ∉ {g : Perm X | ∀ x ∈ A, g x ∈ C} := fun h => huM (Or.inl (hMA h))
  have huB : u ∉ {g : Perm X | ∀ x ∈ B, g x ∈ C} := fun h => huM (Or.inr (hMB h))
  simp only [mem_ofPred_eq, not_forall] at huA huB
  obtain ⟨a, haA, hua⟩ := huA
  obtain ⟨b, hbB, hub⟩ := huB
  obtain ⟨c, hcB, hcb⟩ : ∃ c ∈ B, c ≠ b := Finset.exists_mem_ne (by omega) b
  have hcB' : c ∈ B.erase b := Finset.mem_erase.2 ⟨hcb, hcB⟩
  have huU' := mem_iInter₂.1 (mem_iInter₂.1 (mem_iInter₂.1 huU a haA) b hbB) c hcB'
  apply huU'
  have hC : ∀ x ∈ C, ∀ y, y ∉ C → y ≠ x := fun x hx y hy hyx => hy (hyx ▸ hx)
  have haC : a ∈ C := Finset.mem_union_left _ haA
  have hcC : c ∈ C := Finset.mem_union_right _ hcB
  rw [mul_swap_eq_swap_mul u a b, mul_inv_cancel_right]
  refine mul_swap_mul_inv_of_apply_eq ?_ ?_
  · exact swap_apply_of_ne_of_ne (hC a haC _ hua).symm (hC a haC _ hub).symm
  · exact swap_apply_of_ne_of_ne (hC c hcC _ hua).symm (hC c hcC _ hub).symm

/-- For an infinite `X`, the stabiliser of each point is Zariski-open in `Equiv.Perm X`. -/
theorem isOpen_zariskiTopology_perm_setOf_apply_eq_self (a : X) :
    IsOpen {g : Perm X | g a = a} := by
  obtain ⟨A, ⟨a₀, ha₀⟩, hA⟩ := exists_isOpen_zariskiTopology_fixFinset (X := X)
  classical
  let c : Perm X := swap a a₀
  have hS : ({g : Perm X | g a = a} : Set (Perm X)) = (fixFinset {a} : Set (Perm X)) := by
    ext g
    simp [mem_fixFinset]
  rw [hS]
  refine isOpen_zariskiTopology_subgroup
    (hA.preimage (continuous_zariskiTopology_mul_mul c⁻¹ c)) ⟨1, ?_⟩ ?_
  · simp only [mem_preimage, mul_one, inv_mul_cancel, SetLike.mem_coe]
    exact (fixFinset A).one_mem
  · intro g hg
    have := mem_fixFinset.1 hg a₀ ha₀
    simp only [Perm.coe_mul, Function.comp_apply, c, swap_inv, swap_apply_right] at this
    rw [swap_apply_eq_iff, swap_apply_right] at this
    simpa [mem_fixFinset] using this

/-- For an infinite `X`, each set `{g | g x = y}` is Zariski-open in `Equiv.Perm X`. -/
theorem isOpen_zariskiTopology_perm_setOf_apply_eq (x y : X) : IsOpen {g : Perm X | g x = y} := by
  classical
  have : {g : Perm X | g x = y} = (fun g => swap x y * g * 1) ⁻¹' {g : Perm X | g x = x} := by
    ext g
    simp only [mem_ofPred_eq, mem_preimage, mul_one, Perm.coe_mul, Function.comp_apply]
    rw [swap_apply_eq_iff, swap_apply_left]
  rw [this]
  exact (isOpen_zariskiTopology_perm_setOf_apply_eq_self x).preimage
    (continuous_zariskiTopology_mul_mul _ _)

end Zariski

variable [Infinite X]

/-- For an infinite `X`, the Zariski topology of `Equiv.Perm X` is the topology of pointwise
convergence (Banakh–Guran–Protasov, Theorem 2.1). -/
theorem zariskiTopology_perm_eq_pointwiseTopology :
    zariskiTopology (Perm X) = Perm.pointwiseTopology X := by
  apply le_antisymm
  · exact Perm.le_pointwiseTopology_iff.2 isOpen_zariskiTopology_perm_setOf_apply_eq
  · let := Perm.pointwiseTopology X
    have := Perm.isTopologicalGroup_pointwiseTopology (X := X)
    have := Perm.t2Space_pointwiseTopology (X := X)
    exact le_zariskiTopology

/-- For an infinite `X`, the Markov and Zariski topologies of `Equiv.Perm X` coincide, and both
are the topology of pointwise convergence (Banakh–Guran–Protasov, Corollary 3.1). -/
theorem markovTopology_perm_eq_zariskiTopology :
    markovTopology (Perm X) = zariskiTopology (Perm X) := by
  apply le_antisymm markovTopology_le_zariskiTopology
  rw [zariskiTopology_perm_eq_pointwiseTopology]
  let := Perm.pointwiseTopology X
  have := Perm.isTopologicalGroup_pointwiseTopology (X := X)
  have := Perm.t2Space_pointwiseTopology (X := X)
  exact le_markovTopology

/-- For an infinite `X`, every unconditionally closed subset of `Equiv.Perm X` is
Zariski-closed. -/
theorem isClosed_zariskiTopology_perm_of_isUnconditionallyClosed {F : Set (Perm X)}
    (hF : IsUnconditionallyClosed F) : IsClosed[zariskiTopology (Perm X)] F := by
  rw [← markovTopology_perm_eq_zariskiTopology]
  exact isClosed_markovTopology_iff.2 hF

end TopologyByExample.GroupTopologies
