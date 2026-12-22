/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Order.Extension.Well
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer032
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.TinyBundle023
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer017`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MarkovWitness/Words.lean
section _Consolidated_001

/-!
# Avoiding finite families of word equations

If an involution commutes with every coefficient in a word, evaluation at that
involution differs from evaluation at the identity by at most the involution
itself. A set with sufficiently many such involutions therefore has the
identity in its Zariski closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words

variable {G : Type} [Group G]

private noncomputable def coeffs (w : List (G ⊕ Bool)) : Finset G := by
  classical
  exact w.foldr (fun t s => match t with | .inl g => insert g s | .inr _ => s) ∅

private theorem eval_involution (w : List (G ⊕ Bool)) (a : G) (ha : a * a = 1)
    (hc : ∀ g ∈ coeffs w, Commute a g) :
    evalWord w a = evalWord w 1 ∨ evalWord w a = a * evalWord w 1 := by
  classical
  have hainv : a⁻¹ = a := inv_eq_of_mul_eq_one_right ha
  induction w with
  | nil => simp only [evalWord_nil, mul_one, true_or]
  | cons t w ih =>
    cases t with
    | inl g =>
      have hg := hc g (by simp only [coeffs, List.foldr_cons, Finset.mem_insert, true_or])
      have hw := ih fun b hb => hc b (by
        simpa [coeffs] using (Or.inr hb : b = g ∨ b ∈ coeffs w))
      simp only [evalWord_cons, wordLetter_inl]
      rcases hw with h|h
      · exact Or.inl (congrArg (g * ·) h)
      · right; rw [h, ←mul_assoc, ←hg.eq, mul_assoc]
    | inr b =>
      have hw := ih (fun g h => hc g h)
      cases b <;> simp only [evalWord_cons, wordLetter_inr_false, wordLetter_inr_true,
        inv_one, one_mul, hainv] <;> rcases hw with h|h
      all_goals first
        | exact Or.inr (congrArg (a * ·) h)
        | exact Or.inl (by rw [h, ← mul_assoc, ha, one_mul])

/-- If an involution outside each finite test set centralizes that test set,
every Zariski neighborhood of the identity meets A. -/
theorem not_closed_of_fresh (A : Set G) (h1 : (1 : G) ∉ A)
    (fresh : ∀ F : Finset G, ∃ a ∈ A, a * a = 1 ∧ a ∉ F ∧ ∀ g ∈ F, Commute a g) :
    ¬ @IsClosed G (zariskiTopology G) A := by
  classical
  intro h
  obtain ⟨S, hS⟩ := isClosed_zariskiTopology_iff.mp h
  rw [hS] at h1
  simp only [mem_iInter, mem_iUnion] at h1
  push Not at h1
  obtain ⟨W, hw, hv⟩ := h1
  let F := W.biUnion (fun w => insert (evalWord w (1 : G))⁻¹ (coeffs w))
  obtain ⟨a, ha, hord, hout, hcomm⟩ := fresh F
  rw [hS] at ha
  obtain ⟨w, hm, he⟩ := mem_iUnion₂.mp (mem_iInter₂.mp ha W hw)
  have hmF {x : G} (hx : x ∈ insert (evalWord w 1)⁻¹ (coeffs w)) : x ∈ F :=
    Finset.mem_biUnion.mpr ⟨w, hm, hx⟩
  have heq : evalWord w a = 1 := he
  rcases eval_involution w a hord (fun g hg => hcomm g (hmF (Finset.mem_insert_of_mem hg))) with e|e
  · exact hv _ hm (show evalWord w 1 = 1 from e.symm.trans heq)
  · have hh : a = (evalWord w 1)⁻¹ := eq_inv_of_mul_eq_one_left (e ▸ heq)
    exact hout (hmF (by simp only [hh, Finset.mem_insert, true_or]))

end TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words

end

end _Consolidated_001

-- Source: PermTopology/Symmetric.lean
section _Consolidated_002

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
  mul_mem' {g h} hg hh x hx := by simp only [Perm.coe_mul, Function.comp_apply, hh x hx, hg x hx]
  one_mem' _ _ := rfl
  inv_mem' {g} hg x hx := Perm.inv_eq_iff_eq.2 (hg x hx).symm

theorem mem_fixFinset {A : Finset X} {g : Perm X} : g ∈ fixFinset A ↔ ∀ x ∈ A, g x = x :=
  Iff.rfl

/-- A permutation moving `a` does not commute with the transposition of `a` and a point `b`
different from `a` and `f a` (Banakh–Guran–Protasov, Lemma 2.2). -/
theorem mul_swap_mul_inv_ne [DecidableEq X] {f : Perm X} {a b : X} (ha : f a ≠ a) (hba : b ≠ a)
    (hbf : b ≠ f a) : f * swap a b * f⁻¹ ≠ swap a b := by
  intro h
  have h₁ : (f * swap a b * f⁻¹) (f a) = f b := by simp only [Perm.coe_mul, Perm.coe_inv,
      Function.comp_apply, symm_apply_apply, swap_apply_left]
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
    simp only [mem_ofPred_eq, SetLike.mem_coe, mem_fixFinset, Finset.mem_singleton, forall_eq]
  rw [hS]
  refine isOpen_zariskiTopology_subgroup
    (hA.preimage (continuous_zariskiTopology_mul_mul c⁻¹ c)) ⟨1, ?_⟩ ?_
  · simp only [mem_preimage, mul_one, inv_mul_cancel, SetLike.mem_coe]
    exact (fixFinset A).one_mem
  · intro g hg
    have := mem_fixFinset.1 hg a₀ ha₀
    simp only [Perm.coe_mul, Function.comp_apply, c, swap_inv, swap_apply_right] at this
    rw [swap_apply_eq_iff, swap_apply_right] at this
    simpa only [SetLike.mem_coe, mem_fixFinset, Finset.mem_singleton, forall_eq] using this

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

end

end _Consolidated_002

-- Source: SakaiOrdStages.lean
section _Consolidated_003

/-!
# Compact ordinal stages of Sakai's space

The stage of height `α` compactifies the real coordinate and truncates the ordinal
coordinate at `α`. The linking maps at a sequence of heights with supremum `α`
jointly distinguish all the points at stage `α`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages

open SakaiOrdinal (X)

/-- A compact stage of the construction. -/
abbrev P (α : OmegaOne) := OnePoint ℝ × Set.Iic α

instance compactSpace_P (α : OmegaOne) : CompactSpace (P α) := by
  have : CompactSpace (Set.Iic α) := isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic α)
  infer_instance

instance secondCountableTopology_P (α : OmegaOne) : SecondCountableTopology (P α) := by
  have : Countable (Set.Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : SecondCountableTopology (OnePoint ℝ) :=
    (onePointEquivSphereOfFinrankEq (ι := Fin 2) (V := ℝ) (by simp)).isEmbedding
      |>.secondCountableTopology
  infer_instance

variable {φ : ℝ → OmegaOne}

/-- Truncate the ordinal coordinate at `α`. -/
noncomputable def trunc (α : OmegaOne) (p : X φ) : P α :=
  ((p.val.1 : OnePoint ℝ), ⟨min p.val.2 α, show min p.val.2 α ≤ α from min_le_right _ _⟩)

/-- The map between two stages which truncates the ordinal coordinate at `β`. -/
noncomputable def link (β α : OmegaOne) (p : P α) : P β :=
  (p.1, ⟨min p.2.val β, show min p.2.val β ≤ β from min_le_right _ _⟩)

theorem continuous_trunc (α : OmegaOne) : Continuous (trunc (φ := φ) α) :=
  (OnePoint.continuous_coe.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (((continuous_snd.comp continuous_subtypeVal).min continuous_const).subtype_mk _)

theorem continuous_link (β α : OmegaOne) : Continuous (link β α) :=
  continuous_fst.prodMk
    (((continuous_subtypeVal.comp continuous_snd).min continuous_const).subtype_mk _)

theorem link_trunc {β α : OmegaOne} (hβα : β ≤ α) (p : X φ) :
    link β α (trunc α p) = trunc β p := by
  exact Prod.ext rfl (Subtype.ext (by simp only [link, trunc, min_assoc, min_eq_right hβα]))

theorem link_comp_trunc {β α : OmegaOne} (hβα : β ≤ α) :
    link β α ∘ trunc (φ := φ) α = trunc β := funext (link_trunc hβα)

theorem link_link {γ β : OmegaOne} (hγβ : γ ≤ β) (α : OmegaOne) (p : P α) :
    link γ β (link β α p) = link γ α p := by
  exact Prod.ext rfl (Subtype.ext (by simp only [link, min_assoc, min_eq_right hγβ]))

/-- Include the whole variable-height space in a common ambient space. -/
def ambient (p : X φ) : OnePoint ℝ × OmegaOne := ((p.val.1 : OnePoint ℝ), p.val.2)

theorem isEmbedding_ambient : IsEmbedding (ambient (φ := φ)) :=
  (OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap IsEmbedding.id).comp IsEmbedding.subtypeVal

/-- Include a stage in the common ambient space. -/
def stageIncl (α : OmegaOne) (p : P α) : OnePoint ℝ × OmegaOne := (p.1, p.2.val)

theorem isEmbedding_stageIncl (α : OmegaOne) : IsEmbedding (stageIncl α) :=
  IsEmbedding.id.prodMap IsEmbedding.subtypeVal

theorem stageIncl_trunc {α : OmegaOne} {p : X φ} (h : p.val.2 ≤ α) :
    stageIncl α (trunc α p) = ambient p := by
  exact Prod.ext rfl (min_eq_left h)

theorem link_succ_refines (β : ℕ → OmegaOne) (hβ : Monotone β) (α : OmegaOne)
    (n : ℕ) (x y : P α) (h : link (β (n + 1)) α x = link (β (n + 1)) α y) :
    link (β n) α x = link (β n) α y := by
  simpa only [link_link (hβ (Nat.le_succ n))] using congrArg (link (β n) (β (n + 1))) h

/-- All the linking maps taken together distinguish points at their supremum stage. -/
theorem links_separate (β : ℕ → OmegaOne) {α : OmegaOne} (hα : α = ⨆ n, β n)
    (x y : P α) (h : ∀ n, link (β n) α x = link (β n) α y) : x = y := by
  have hmin (n : ℕ) : min x.2.val (β n) = min y.2.val (β n) :=
    congrArg (fun p : P (β n) => p.2.val) (h n)
  have le_of_eq (u v : Set.Iic α)
      (he : ∀ n, min u.val (β n) = min v.val (β n)) : u.val ≤ v.val := by
    by_contra! hvu
    have hβv (n : ℕ) : β n ≤ v.val := by
      by_contra! hvβ
      exact (not_lt_of_ge (min_le_left v.val (β n))) (he n ▸ lt_min hvu hvβ)
    have hav : α ≤ v.val := hα.le.trans (ciSup_le hβv)
    exact (not_lt_of_ge (u.property.trans hav)) hvu
  exact Prod.ext (congrArg (fun p : P (β 0) => p.1) (h 0))
    (Subtype.ext (le_antisymm (le_of_eq _ _ hmin) (le_of_eq _ _ fun n => (hmin n).symm)))

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages

end

end _Consolidated_003

-- Source: TbeOp0635/BlockPointFinite.lean
section _Consolidated_004

/-!
# Point-countable families of sets with σ-compact traces are block-point-finite

Let `X` be a scattered subset of a Hausdorff space and let `𝒰` be a family of sets such that each
point of `X` lies in only countably many members of `𝒰`, and each trace `U ∩ X` is σ-compact.
Then `𝒰` splits into countable blocks whose unions form a family that is point-finite on `X`.

This is Lemma 2.4 of Avilés and Krupski, in the special case of their proof where the refinement
`V` is `𝒰` itself (their construction always returns `V = 𝒰`: the base case takes `V = 𝒰` and
the inductive step returns the union of the families obtained for the pieces `W_β`, whose union
is `𝒰`). We follow their proof: induction on the cardinality `κ` of `𝒰`; for uncountable `κ`
enumerate `𝒰` in order type `κ` and close initial segments under the operation which adds every
member of `𝒰` meeting the set `Z(𝒲')` of top Cantor–Bendixson levels of finite intersections of
the compact pieces of members of `𝒲`. Instead of their recursively defined chain `U_β` we use the
closures of the initial segments `{U_j : j ≤ i}` directly, and take as pieces the differences
`cl {U_j : j ≤ i} \ ⋃_{j < i} cl {U_j : j ≤ j'}`; the rest of the argument (Claims 1–2 and the
final contradiction via a stabilising sequence of Cantor–Bendixson heights) is theirs.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.4.
* K. Alster, *Some remarks on Eberlein compacts*, Fund. Math. 104 (1979) 43–46 (not read; cited
  by Avilés and Krupski as the model for the argument).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- The hypotheses of Lemma 2.4 for a family `𝒰`, with a chosen decomposition `k U n` of each
trace `U ∩ X` into compact pieces. -/
structure AlsterData (X : Set K) (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) : Prop where
  /-- `X` is scattered. -/
  scattered : IsScatteredSet X
  /-- `𝒰` is point-countable on `X`. -/
  countable : ∀ x ∈ X, {U ∈ 𝒰 | x ∈ U}.Countable
  /-- The pieces are compact. -/
  compact : ∀ U ∈ 𝒰, ∀ n, IsCompact (k U n)
  /-- The pieces lie in the trace. -/
  subset : ∀ U ∈ 𝒰, ∀ n, k U n ⊆ U ∩ X
  /-- The pieces cover the trace. -/
  cover : ∀ U ∈ 𝒰, U ∩ X ⊆ ⋃ n, k U n

namespace AlsterData

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

/-- The hypotheses pass to subfamilies. -/
theorem mono (h : AlsterData X 𝒰 k) {𝒲 : Set (Set K)} (h𝒲 : 𝒲 ⊆ 𝒰) : AlsterData X 𝒲 k where
  scattered := h.scattered
  countable x hx := (h.countable x hx).mono fun U (hU : U ∈ 𝒲 ∧ x ∈ U) ↦
    (⟨h𝒲 hU.1, hU.2⟩ : U ∈ 𝒰 ∧ x ∈ U)
  compact U hU := h.compact U (h𝒲 hU)
  subset U hU := h.subset U (h𝒲 hU)
  cover U hU := h.cover U (h𝒲 hU)

end AlsterData

/-- The compact pieces of the members of `𝒲` (the family `𝒲'` of Avilés and Krupski). -/
def pieces (k : Set K → ℕ → Set K) (𝒲 : Set (Set K)) : Set (Set K) :=
  ⋃ U ∈ 𝒲, range (k U)

/-- The union of the top Cantor–Bendixson levels of the nonempty finite intersections of members
of `𝒜` (the set `Z(𝒜)` of Avilés and Krupski). -/
def zSet (𝒜 : Set (Set K)) : Set K :=
  ⋃ l : List 𝒜, ⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))

/-- One step of the closure: add the members of `𝒰` meeting `Z(𝒜')`. -/
def cstep (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  𝒜 ∪ {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty}

/-- The closure of `𝒜` under `cstep`. -/
def clo (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  ⋃ n : ℕ, (cstep 𝒰 k)^[n] 𝒜

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

omit [TopologicalSpace K] in
/-- `pieces` is monotone. -/
theorem pieces_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : pieces k 𝒜 ⊆ pieces k ℬ :=
  biUnion_subset_biUnion_left h

/-- `zSet` is monotone. -/
theorem zSet_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : zSet 𝒜 ⊆ zSet ℬ := by
  intro z hz
  simp only [zSet, mem_iUnion] at hz ⊢
  obtain ⟨l, hl, hz⟩ := hz
  refine ⟨l.map (inclusion h), by simpa only [ne_eq, List.map_eq_nil_iff] using hl, ?_⟩
  convert hz using 2
  ext x
  simp only [mem_iInter, List.mem_map]
  constructor
  · intro H A hA
    exact H _ ⟨A, hA, rfl⟩
  · rintro H B ⟨A, hA, rfl⟩
    exact H A hA

/-- `cstep` is monotone. -/
theorem cstep_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : cstep 𝒰 k 𝒜 ⊆ cstep 𝒰 k ℬ :=
  union_subset_union h fun _ hU ↦
    ⟨hU.1, hU.2.mono (inter_subset_inter_right _ (zSet_mono (pieces_mono h)))⟩

/-- `cstep` is inflationary. -/
theorem subset_cstep (𝒜 : Set (Set K)) : 𝒜 ⊆ cstep 𝒰 k 𝒜 := subset_union_left

/-- The iterates of `cstep` are monotone. -/
theorem iterate_mono (n : ℕ) {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) :
    (cstep 𝒰 k)^[n] 𝒜 ⊆ (cstep 𝒰 k)^[n] ℬ := by
  induction n generalizing 𝒜 ℬ with
  | zero => exact h
  | succ n ih => exact ih (cstep_mono h)

/-- The iterates of `cstep` increase. -/
theorem iterate_le {m n : ℕ} (hmn : m ≤ n) (𝒜 : Set (Set K)) :
    (cstep 𝒰 k)^[m] 𝒜 ⊆ (cstep 𝒰 k)^[n] 𝒜 := by
  induction hmn with
  | refl => exact le_rfl
  | step _ ih =>
    rw [Function.iterate_succ_apply']
    exact ih.trans (subset_cstep _)

/-- `clo` is inflationary. -/
theorem subset_clo (𝒜 : Set (Set K)) : 𝒜 ⊆ clo 𝒰 k 𝒜 :=
  subset_iUnion_of_subset 0 le_rfl

/-- `clo` is monotone. -/
theorem clo_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : clo 𝒰 k 𝒜 ⊆ clo 𝒰 k ℬ :=
  iUnion_mono fun n ↦ iterate_mono n h

/-- The closure of a subfamily of `𝒰` stays in `𝒰`. -/
theorem clo_subset {𝒜 : Set (Set K)} (h : 𝒜 ⊆ 𝒰) : clo 𝒰 k 𝒜 ⊆ 𝒰 := by
  refine iUnion_subset fun n ↦ ?_
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact union_subset ih fun _ hU ↦ hU.1

/-- The closure is closed: a member of `𝒰` meeting `Z` of its pieces belongs to it. -/
theorem mem_clo_of_meets {𝒜 : Set (Set K)} {U : Set K} (hU : U ∈ 𝒰)
    (hmeet : (U ∩ zSet (pieces k (clo 𝒰 k 𝒜))).Nonempty) : U ∈ clo 𝒰 k 𝒜 := by
  classical
  obtain ⟨z, hzU, hz⟩ := hmeet
  simp only [zSet, mem_iUnion] at hz
  obtain ⟨l, hl, hz⟩ := hz
  -- each member of `l` is a piece of some iterate
  have hmem : ∀ A : pieces k (clo 𝒰 k 𝒜), ∃ n, (A : Set K) ∈
      pieces k ((cstep 𝒰 k)^[n] 𝒜) := by
    rintro ⟨A, hA⟩
    simp only [pieces, clo, mem_iUnion, mem_range] at hA
    obtain ⟨V, ⟨n, hV⟩, m, rfl⟩ := hA
    exact ⟨n, mem_biUnion hV (mem_range_self m)⟩
  choose N hN using hmem
  set M := (l.map N).foldr max 0 with hM
  have hle : ∀ A ∈ l, N A ≤ M := by
    intro A hA
    rw [hM]
    clear hM hz hl
    induction l with
    | nil => simp only [List.not_mem_nil] at hA
    | cons a l ih =>
      simp only [List.mem_cons] at hA
      simp only [List.map_cons, List.foldr_cons]
      rcases hA with rfl | hA
      · exact le_max_left _ _
      · exact (ih hA).trans (le_max_right _ _)
  have hsub : ∀ A ∈ l, (A : Set K) ∈ pieces k ((cstep 𝒰 k)^[M] 𝒜) := fun A hA ↦
    pieces_mono (iterate_le (hle A hA) 𝒜) (hN A)
  have hzM : z ∈ zSet (pieces k ((cstep 𝒰 k)^[M] 𝒜)) := by
    simp only [zSet, mem_iUnion]
    refine ⟨l.attach.map fun A ↦ ⟨A.val.val, hsub A.val A.property⟩, by simpa using hl, ?_⟩
    convert hz using 2
    ext x
    simp only [List.mem_map, List.mem_attach, true_and, Subtype.exists, mem_iInter]
    constructor
    · intro h A hA
      exact h _ ⟨_, A.property, hA, rfl⟩
    · rintro h B ⟨A, hA, hAl, rfl⟩
      exact h ⟨A, hA⟩ hAl
  refine mem_iUnion.2 ⟨M + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inr ⟨hU, z, hzU, hzM⟩

/-! ### Cardinality bounds (Claim 2) -/

/-- A union of at most `μ` sets of size at most `μ` has size at most `μ`, for infinite `μ`. -/
theorem mk_biUnion_le_of {α ι : Type} {μ : Cardinal} (hμ : ℵ₀ ≤ μ) {s : Set ι}
    {A : ι → Set α} (hs : #s ≤ μ) (hA : ∀ x ∈ s, #(A x) ≤ μ) :
    #(⋃ x ∈ s, A x) ≤ μ :=
  (mk_biUnion_le A s).trans <| mul_le_of_le hμ hs (ciSup_le' fun x ↦ hA x x.property)

/-- The pieces of a subfamily of `𝒰` are compact subsets of `X`. -/
theorem pieces_subset (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) :
    ∀ A ∈ pieces k 𝒜, IsCompact A ∧ A ⊆ X := by
  intro A hA
  simp only [pieces, mem_iUnion, mem_range] at hA
  obtain ⟨U, hU, n, rfl⟩ := hA
  exact ⟨h.compact U (h𝒜 hU) n, (h.subset U (h𝒜 hU) n).trans inter_subset_right⟩

/-- `Z(𝒜)` lies in `X` and has size at most `μ` when `𝒜` does (Claim 2). -/
theorem zSet_subset_and_mk [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)}
    (h𝒜 : ∀ A ∈ 𝒜, IsCompact A ∧ A ⊆ X) {μ : Cardinal} (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) :
    zSet 𝒜 ⊆ X ∧ #(zSet 𝒜) ≤ μ := by
  constructor
  · intro z hz
    simp only [zSet, mem_iUnion] at hz
    obtain ⟨l, hl, hz⟩ := hz
    obtain ⟨A, hA⟩ := List.exists_mem_of_ne_nil l hl
    exact (h𝒜 A A.property).2 (iInter₂_subset A hA (cbTop_subset _ hz))
  · have hfin : ∀ l : List 𝒜, (⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))).Finite := by
      intro l
      by_cases hl : l = []
      · simp only [hl, ne_eq, not_true_eq_false, List.not_mem_nil, iInter_of_empty, iInter_univ,
          iUnion_of_empty, finite_empty]
      · simp only [ne_eq, hl, not_false_eq_true, iUnion_true]
        obtain ⟨A₀, hA₀⟩ := List.exists_mem_of_ne_nil l hl
        have hc : IsCompact (⋂ A ∈ l, (A : Set K)) :=
          (h𝒜 A₀ A₀.property).1.of_isClosed_subset
            (isClosed_iInter fun A ↦ isClosed_iInter fun _ ↦ (h𝒜 A A.property).1.isClosed)
            (iInter₂_subset A₀ hA₀)
        refine cbTop_finite hc (h.scattered.mono ?_)
        exact (iInter₂_subset A₀ hA₀).trans (h𝒜 A₀ A₀.property).2
    refine (mk_iUnion_le _).trans (mul_le_of_le hμ ?_ (ciSup_le' fun l ↦ ?_))
    · exact (mk_list_le_max _).trans (max_le hμ hcard)
    · exact ((lt_aleph0_iff_set_finite.2 (hfin l)).le).trans hμ

/-- One closure step does not increase an infinite bound on the size (Claim 2). -/
theorem mk_cstep_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(cstep 𝒰 k 𝒜) ≤ μ := by
  have hp : #(pieces k 𝒜) ≤ μ := mk_biUnion_le_of hμ hcard fun U _ ↦
    (mk_range_le.trans (mk_le_aleph0)).trans hμ
  obtain ⟨hZX, hZ⟩ := zSet_subset_and_mk h (pieces_subset h h𝒜) hμ hp
  have hsub : {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty} ⊆
      ⋃ z ∈ zSet (pieces k 𝒜), {U ∈ 𝒰 | z ∈ U} := by
    rintro U ⟨hU, z, hzU, hz⟩
    exact mem_biUnion hz ⟨hU, hzU⟩
  refine (mk_union_le _ _).trans (add_le_of_le hμ hcard ((mk_le_mk_of_subset hsub).trans ?_))
  exact mk_biUnion_le_of hμ hZ fun z hz ↦ (h.countable z (hZX hz)).le_aleph0.trans hμ

/-- The closure does not increase an infinite bound on the size (Claim 2). -/
theorem mk_clo_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(clo 𝒰 k 𝒜) ≤ μ := by
  have hit : ∀ n, (cstep 𝒰 k)^[n] 𝒜 ⊆ 𝒰 ∧ #((cstep 𝒰 k)^[n] 𝒜) ≤ μ := by
    intro n
    induction n with
    | zero => exact ⟨h𝒜, hcard⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨union_subset ih.1 fun _ hU ↦ hU.1, mk_cstep_le h ih.1 hμ ih.2⟩
  refine (mk_iUnion_le _).trans (mul_le_of_le hμ (by simpa using hμ) (ciSup_le' fun n ↦ ?_))
  exact (hit n).2

/-! ### Well-foundedness helpers -/

/-- A sequence in a well-founded order has a step that does not decrease. -/
theorem exists_not_lt_succ {α : Type*} [Preorder α] [WellFoundedLT α] (f : ℕ → α) :
    ∃ n, ¬ f (n + 1) < f n := by
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range f) ⟨f 0, 0, rfl⟩
  exact ⟨n, hmin _ ⟨n + 1, rfl⟩⟩

/-- An infinite subset of a well-order contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {α : Type*} [LinearOrder α] [WellFoundedLT α]
    {T : Set α} (hT : T.Infinite) : ∃ β : ℕ → α, StrictMono β ∧ ∀ n, β n ∈ T := by
  let f : ℕ → α := fun n ↦ (hT.natEmbedding T n : α)
  have hf : Function.Injective f := fun a b hab ↦
    (hT.natEmbedding T).injective (Subtype.ext hab)
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) f
  rcases hg with hg | hg
  · exact ⟨fun n ↦ f (g n), strictMono_nat_of_lt_succ fun n ↦ hg n (n + 1) n.lt_succ_self,
      fun n ↦ (hT.natEmbedding T (g n)).property⟩
  · exfalso
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ f (g n)
    have h1 : f (g (n + 1)) ≤ f (g n) := not_lt.1 (hg n (n + 1) n.lt_succ_self)
    have h2 : f (g (n + 1)) ≠ f (g n) := fun h ↦
      (g.lt_iff_lt.2 n.lt_succ_self).ne' (hf h)
    exact hn (lt_of_le_of_ne h1 h2)

/-! ### Lemma 2.4 -/

/-- **Avilés–Krupski, Lemma 2.4** (in the form `V = 𝒰`). If `X` is a scattered subset of a
Hausdorff space and `𝒰` is a point-countable family on `X` whose traces on `X` are σ-compact (with
the chosen compact pieces `k`), then `𝒰` is the union of countable blocks such that each point of
`X` lies in the union of only finitely many blocks. -/
theorem exists_blocks [T2Space K] (𝒰 : Set (Set K)) (h : AlsterData X 𝒰 k) :
    ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧ (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧
      ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite := by
  suffices H : ∀ κ : Cardinal.{0}, ∀ 𝒰 : Set (Set K), #𝒰 = κ → AlsterData X 𝒰 k →
      ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧
        (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite from
    H _ 𝒰 rfl h
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ ih =>
  intro 𝒰 hκ h
  by_cases hc : κ ≤ ℵ₀
  · refine ⟨{𝒰}, ?_, fun U hU ↦ ⟨𝒰, rfl, hU⟩, fun x _ ↦
      (finite_singleton 𝒰).subset (sep_subset _ _)⟩
    rintro b (rfl : b = 𝒰)
    exact ⟨le_aleph0_iff_set_countable.1 (hκ ▸ hc), subset_rfl⟩
  rw [not_le] at hc
  -- enumerate `𝒰` in order type `κ`
  let I := κ.ord.ToType
  have hIio : ∀ i : I, #(Iio i) < κ := fun i ↦ by
    have := mk_Iio_lt (α := I) i (by simp only [mk_toType, card_ord, Ordinal.type_toType, I])
    rwa [mk_ord_toType] at this
  obtain ⟨eq⟩ : Nonempty (I ≃ 𝒰) := Cardinal.eq.1 ((mk_ord_toType κ).trans hκ.symm)
  let E : I → Set K := fun i ↦ (eq i : Set K)
  have hE : ∀ i, E i ∈ 𝒰 := fun i ↦ (eq i).property
  have hEI : ∀ i, E '' Iic i ⊆ 𝒰 := fun i ↦ by
    rintro _ ⟨j, -, rfl⟩
    exact hE j
  -- the closed initial segments and the pieces `W i`
  let D : I → Set (Set K) := fun i ↦ clo 𝒰 k (E '' Iic i)
  have hD𝒰 : ∀ i, D i ⊆ 𝒰 := fun i ↦ clo_subset (hEI i)
  have hDmono : ∀ {i j : I}, i ≤ j → D i ⊆ D j := fun hij ↦
    clo_mono (image_mono (Iic_subset_Iic.2 hij))
  let Wf : I → Set (Set K) := fun i ↦ D i \ ⋃ j ∈ Iio i, D j
  have hWcard : ∀ i, #(Wf i) < κ := by
    intro i
    have hIic : #(Iic i) < κ := by
      rw [← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt hc.le (hIio i) (one_lt_aleph0.trans hc))
    have hcl := mk_clo_le h (hEI i) (le_max_right #(Iic i) ℵ₀)
      (mk_image_le.trans (le_max_left _ _))
    exact (mk_le_mk_of_subset sdiff_subset).trans_lt (hcl.trans_lt (max_lt hIic hc))
  have IH : ∀ i, ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ Wf i) ∧
      (∀ U ∈ Wf i, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite :=
    fun i ↦ ih _ (hWcard i) (Wf i) rfl (h.mono (sdiff_subset.trans (hD𝒰 i)))
  choose B hBc hBcov hBfin using IH
  refine ⟨⋃ i, B i, ?_, ?_, ?_⟩
  · intro b hb
    obtain ⟨i, hb⟩ := mem_iUnion.1 hb
    exact ⟨(hBc i b hb).1, (hBc i b hb).2.trans (sdiff_subset.trans (hD𝒰 i))⟩
  · intro U hU
    have hex : ∃ i, U ∈ D i :=
      ⟨eq.symm ⟨U, hU⟩, subset_clo _ ⟨eq.symm ⟨U, hU⟩, mem_Iic.2 le_rfl, by simp [E]⟩⟩
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | U ∈ D i} hex
    have hUW : U ∈ Wf i := ⟨hi, fun hU' ↦ by
      obtain ⟨j, hj, hUj⟩ := mem_iUnion₂.1 hU'
      exact hmin j hUj hj⟩
    obtain ⟨b, hb, hUb⟩ := hBcov i U hUW
    exact ⟨b, mem_iUnion.2 ⟨i, hb⟩, hUb⟩
  · intro x hx
    by_contra hinf
    set S := {b ∈ ⋃ i, B i | x ∈ ⋃₀ b} with hS
    have hidx : ∀ b ∈ S, ∃ i, b ∈ B i := fun b hb ↦ mem_iUnion.1 hb.1
    have : Nonempty I := by
      rw [← mk_ne_zero_iff, mk_ord_toType]
      exact (aleph0_pos.trans hc).ne'
    choose! idx hidx using hidx
    have hT : (idx '' S).Infinite := by
      intro hfin
      apply hinf
      refine (hfin.biUnion fun i _ ↦ hBfin i x hx).subset ?_
      intro b hb
      exact mem_biUnion (mem_image_of_mem idx hb) ⟨hidx b hb, hb.2⟩
    obtain ⟨β, hβ, hβT⟩ := exists_strictMono_of_infinite hT
    have hpick : ∀ n, ∃ W ∈ Wf (β n), ∃ m, x ∈ k W m := by
      intro n
      obtain ⟨b, hbS, hbi⟩ := hβT n
      obtain ⟨V, hVb, hxV⟩ := hbS.2
      have hVW : V ∈ Wf (β n) := (hBc _ b (hbi ▸ hidx b hbS)).2 hVb
      obtain ⟨m, hm⟩ := mem_iUnion.1 (h.cover V (hD𝒰 _ hVW.1) ⟨hxV, hx⟩)
      exact ⟨V, hVW, m, hm⟩
    choose W hW m hm using hpick
    have hW𝒰 : ∀ n, W n ∈ 𝒰 := fun n ↦ hD𝒰 _ (hW n).1
    let A : ℕ → Set K := fun n ↦ k (W n) (m n)
    have hAc : ∀ n, IsCompact (A n) := fun n ↦ h.compact _ (hW𝒰 n) _
    have hAX : ∀ n, A n ⊆ W n ∩ X := fun n ↦ h.subset _ (hW𝒰 n) _
    have hApiece : ∀ n j, j ≤ n → A j ∈ pieces k (D (β n)) := fun n j hj ↦
      mem_biUnion (hDmono (hβ.monotone hj) (hW j).1) (mem_range_self _)
    let C : ℕ → Set K := fun n ↦ ⋂ j ∈ List.range (n + 1), A j
    have hC0 : ∀ n, C n ⊆ A 0 := fun n ↦ iInter₂_subset 0 (by simp)
    have hxC : ∀ n, x ∈ C n := fun n ↦ mem_iInter₂.2 fun j _ ↦ hm j
    have hCc : ∀ n, IsCompact (C n) := fun n ↦ (hAc 0).of_isClosed_subset
      (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (hAc j).isClosed) (hC0 n)
    have hCX : ∀ n, C n ⊆ X := fun n ↦ (hC0 n).trans ((hAX 0).trans inter_subset_right)
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      iInter₂_mono' fun j hj ↦ ⟨j, by simp only [List.mem_range] at hj ⊢; omega, subset_rfl⟩
    -- the Cantor–Bendixson heights stabilise
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ cbHeight (C n)
    have heq : cbHeight (C (n + 1)) = cbHeight (C n) :=
      le_antisymm (cbHeight_mono (hCanti n) (h.scattered.mono (hCX n))) (not_lt.1 hn)
    obtain ⟨z, hz⟩ := cbTop_nonempty (hCc (n + 1)) ⟨x, hxC _⟩
    have hzW : z ∈ W (n + 1) := ((iInter₂_subset (n + 1) (by simp)).trans
      ((hAX _).trans inter_subset_left)) (cbTop_subset _ hz)
    have hzZ : z ∈ zSet (pieces k (D (β n))) := by
      simp only [zSet, mem_iUnion]
      refine ⟨(List.range (n + 1)).attach.map fun j ↦ ⟨A j.val, hApiece n j.val (by
        have := j.property
        simp only [List.mem_range] at this
        omega)⟩, by simp, ?_⟩
      convert cbTop_mono (hCanti n) heq hz using 2
      ext y
      simp only [mem_iInter, List.mem_map, List.mem_attach, true_and, Subtype.exists, C]
      constructor
      · intro H j hj
        exact H _ ⟨j, hj, rfl⟩
      · rintro H B ⟨j, hj, rfl⟩
        exact H j hj
    have hmem : W (n + 1) ∈ D (β n) := mem_clo_of_meets (hW𝒰 _) ⟨z, hzW, hzZ⟩
    exact (hW (n + 1)).2 (mem_iUnion₂.2 ⟨β n, hβ n.lt_succ_self, hmem⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end

end _Consolidated_004

-- Source: TbeOp0831/Matrix.lean
section _Consolidated_005

/-!
# A binary matrix with dense blocks and small spread in finite powers

Each block has a countable set of prefixes. The suffixes have a dense background
with two kinds of exceptions. A countable set of blocks is given some prescribed
zeroes to defeat countable dense subsets. A rectangular coloring ensures that no
ω₂-sized family of finite tuples can be isolated by finitely many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal Function TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

private abbrev Row := Omega2 × ℕ × Omega1

private theorem prod_le {A B : Type} {κ : Cardinal} (hk : ℵ₀ ≤ κ)
    (ha : #A ≤ κ) (hb : #B ≤ κ) : #(A × B) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hk ha hb

private theorem onto {A B : Type} [Nonempty B] (h : #B ≤ #A) :
    ∃ f : A → B, Surjective f := by
  obtain ⟨e⟩ := (le_def _ _).mp h
  exact ⟨invFun e, invFun_surjective e.injective⟩

private theorem repeat_onto {I A : Type} [LinearOrder I] [WellFoundedLT I] [Infinite I]
    [Nonempty A] (h : #A ≤ #I) (he : #I = cof I)
    (ht : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop)) :
    ∃ f : I → A, ∀ a (b : I), ∃ i, b ≤ i ∧ f i = a := by
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk I) h (le_refl (#I)))
  refine ⟨fun i ↦ (g i).1, fun a b ↦ ?_⟩
  have hs : #(Iio b) < cof I := (Cardinal.mk_Iio_lt b ht).trans_eq he
  obtain ⟨j, hj⟩ := exists_bound_of_lt_cof (s := (fun i ↦ (g i).2) '' Iio b)
    (mk_image_le.trans_lt hs)
  obtain ⟨i, hi⟩ := hg (a, j)
  have h₁ := congrArg Prod.fst hi
  have h₂ := congrArg Prod.snd hi
  exact ⟨i, le_of_not_gt fun his ↦ (hj _ ⟨i, his, rfl⟩).ne h₂, h₁⟩

private theorem dense_family {I A B : Type} [Infinite I] [Nonempty B]
    (ha : #A ≤ 2 ^ #I) (hb : #B ≤ #I) :
    ∃ u : I → A → B, ∀ (F : Finset A) (v : A → B), ∃ i, ∀ a ∈ F, u i a = v a := by
  classical
  obtain ⟨e⟩ := (le_def A (Set I)).mp (ha.trans_eq mk_set.symm)
  let Test := Finset I × Finset (Finset I × B)
  have hTest : #Test ≤ #I := by
    apply prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le
    rw [mk_finset_of_infinite]
    exact prod_le (aleph0_le_mk I) (mk_finset_of_infinite I).le hb
  obtain ⟨t, ht⟩ := onto hTest
  let key (s : Finset I) (a : A) := s.filter (· ∈ e a)
  let lookup (q : Test) (a : A) :=
    if h : ∃ b, (key q.1 a, b) ∈ q.2 then h.choose else Classical.choice inferInstance
  refine ⟨fun i ↦ lookup (t i), fun F v ↦ ?_⟩
  have hd (p : A × A) : ∃ i : I, (i ∈ e p.1 ↔ i ∈ e p.2) → p.1 = p.2 := by
    by_contra! h
    exact (h (Classical.choice inferInstance)).2 (e.injective (Set.ext (fun i ↦ (h i).1)))
  choose d hd using hd
  let s := (F ×ˢ F).image d
  have hkey (x y : A) (hx : x ∈ F) (hy : y ∈ F) (h : key s x = key s y) : x = y := by
    have hm : d (x, y) ∈ s := Finset.mem_image.mpr ⟨(x, y), Finset.mem_product.mpr ⟨hx, hy⟩, rfl⟩
    have he : d (x, y) ∈ key s x ↔ d (x, y) ∈ key s y := by rw [h]
    exact hd (x, y) (by simpa only [key, Finset.mem_filter, hm, true_and] using he)
  let m := F.image fun a ↦ (key s a, v a)
  obtain ⟨i, hi⟩ := ht (s, m)
  refine ⟨i, fun a ha' ↦ ?_⟩
  change lookup (t i) a = v a
  rw [hi]
  have h : ∃ b, (key s a, b) ∈ m := ⟨v a, Finset.mem_image.mpr ⟨a, ha', rfl⟩⟩
  have he : lookup (s, m) a = h.choose := by simp only [lookup, h, ↓reduceDIte]
  obtain ⟨b, hb', eq⟩ := Finset.mem_image.mp h.choose_spec
  obtain ⟨hk, hv⟩ := Prod.mk.inj eq
  exact he.trans (hv.symm.trans (congrArg v (hkey _ _ hb' ha' hk)))

private theorem ho : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le

private theorem ho₂ : ℵ₀ ≤ (succ ℵ₁ : Cardinal) := ho.trans (le_succ _)

private theorem row_size : #Row ≤ succ ℵ₁ :=
  prod_le ho₂ mk_omega2.le (prod_le ho₂ (mk_nat.le.trans ho₂)
    (mk_omega1.le.trans (le_succ _)))

private theorem prefix_family :
    ∃ p : Omega2 → ℕ → Omega2 → Bool, ∀ a (F : Finset Omega2) (v : Omega2 → Bool),
      ∃ n, ∀ ξ ∈ F, ξ < a → p a n ξ = v ξ := by
  have hn : #(Bool) ≤ #ℕ := (mk_le_aleph0 (α := Bool)).trans_eq mk_nat.symm
  choose u hu using fun a ↦ dense_family
    ((mk_Iio_le a).trans (aleph_one_le_iff.mpr (mk_nat.symm.trans_lt (cantor _)))) hn
  let p (a : Omega2) (n : ℕ) (ξ : Omega2) := if h : ξ < a then u a n ⟨ξ, h⟩ else false
  refine ⟨p, fun a F v ↦ ?_⟩
  obtain ⟨n, h⟩ := hu a (F.subtype (· < a)) (fun ξ ↦ v ξ.val)
  refine ⟨n, fun ξ hξ hξa ↦ ?_⟩
  simpa only [p, hξa, ↓reduceDIte] using h ⟨ξ, hξa⟩ (Finset.mem_subtype.mpr hξ)

private theorem bound₁ {s : Set Omega1} (hs : s.Countable) : ∃ i, ∀ x ∈ s, x < i :=
  exists_bound_of_lt_cof ((le_aleph0_iff_set_countable.mpr hs).trans_lt aleph0_lt_cof_omega1)

/-- The sets of block numbers with zero overrides are countable in each column.
Every countable collection of rows is overridden somewhere. -/
private theorem zero_sets :
    ∃ (Q : Omega2 → Set Omega2) (L : Omega2 → Omega1),
      (∀ ξ, (Q ξ).Countable) ∧ ∀ S : Set Row, S.Countable →
        ∃ ξ, ∀ r ∈ S, r.1 < ξ ∧ r.1 ∈ Q ξ ∧ r.2.2 < L ξ := by
  let : Infinite Omega2 := infinite_iff.mpr (ho₂.trans_eq mk_omega2.symm)
  obtain ⟨g, hg⟩ := repeat_onto
    ((prod_le ho₂ mk_omega2.le (mk_omega1.le.trans (le_succ _))).trans_eq mk_omega2.symm)
    (mk_omega2.trans cof_omega2.symm) (by rw [mk_omega2, Ordinal.type_toType])
  let Q (ξ : Omega2) : Set Omega2 :=
    Subtype.val '' (code (g ξ).1 ⁻¹' Iio (g ξ).2)
  refine ⟨Q, fun ξ ↦ (g ξ).2, fun ξ ↦ ?_, fun S hS ↦ ?_⟩
  · exact (((countable_Iio_omega1 _).preimage (DowkerAlephTwo.code (g ξ).1).injective).image _)
  · obtain ⟨b, hb⟩ := exists_gt_of_countable (hS.image Prod.fst)
    let : Countable S := hS.to_subtype
    let f (r : S) := code b ⟨r.val.1, hb _ ⟨r.val, r.property, rfl⟩⟩
    obtain ⟨a, ha⟩ := bound₁ ((countable_range f).union (hS.image (fun r ↦ r.2.2)))
    obtain ⟨ξ, hξ, hgξ⟩ := hg (b, a) b
    refine ⟨ξ, fun r hr ↦ ?_⟩
    have hrb := hb r.1 ⟨r, hr, rfl⟩
    refine ⟨hrb.trans_le hξ, ?_, ?_⟩
    · unfold Q
      rw [hgξ]
      exact ⟨⟨r.1, hrb⟩, ha _ (.inl (mem_range_self (⟨r, hr⟩ : S))), rfl⟩
    · simpa only [hgξ] using ha r.2.2 (.inr ⟨r, hr, rfl⟩)

private theorem data_functions :
    ∃ (u : Omega1 → Omega2 → Bool) (bg : Omega1 → Omega1) (cut : Omega1 → Omega1)
      (w : Omega1 → Row → Omega1),
      (∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ) ∧
      (∀ a b, ∃ i, b ≤ i ∧ bg i = a) ∧
      (∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r) := by
  let : Infinite Omega1 := infinite_iff.mpr (ho.trans_eq mk_omega1.symm)
  have h : succ ℵ₁ ≤ 2 ^ #Omega1 := succ_le_iff.mpr (mk_omega1.symm.trans_lt (cantor _))
  obtain ⟨u, hu⟩ := dense_family (mk_omega2.le.trans h)
    ((mk_le_aleph0 (α := Bool)).trans (aleph0_le_mk Omega1))
  obtain ⟨w, hw⟩ := dense_family (row_size.trans h) (le_refl (#Omega1))
  obtain ⟨bg, hbg⟩ := repeat_onto (le_refl (#Omega1)) (mk_omega1.trans cof_omega1.symm)
    (by rw [mk_omega1, Ordinal.type_toType])
  obtain ⟨g, hg⟩ := onto (prod_le (aleph0_le_mk Omega1)
    (le_refl (#Omega1)) (le_refl (#Omega1)))
  refine ⟨u, bg, fun k ↦ (g k).1, fun k ↦ w (g k).2, hu, hbg, ?_⟩
  intro F v
  obtain ⟨i, hi⟩ := hw F v
  obtain ⟨b, hb⟩ := bound₁ (F.finite_toSet.countable.image (fun r ↦ r.2.2))
  obtain ⟨k, hk⟩ := hg (b, i)
  refine ⟨k, fun r hr ↦ ?_⟩
  simpa only [hk] using And.intro (hb _ ⟨r, hr, rfl⟩) (hi r hr)

private theorem fun_size {A B : Type} [Finite A] (hB : #B ≤ ℵ₁) : #(A → B) ≤ ℵ₁ := by
  let := Fintype.ofFinite A
  rw [mk_arrow, lift_id, lift_id, mk_fintype A]
  exact (power_le_power_right hB).trans (power_nat_le ho)

/-- Pressing down on points of cofinality ω₁ keeps all earlier zero overrides
uniformly bounded. -/
private theorem avoid (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (F : Omega2 → Finset Omega2) :
    ∃ S : Set Omega2, IsStationary S ∧
      ∀ u ∈ S, ∀ t ∈ S, ∀ a, u ≤ a → a < t → ∀ ξ ∈ F t, a ∉ Q ξ := by
  have hex (t) (ht : t ∈ E) : ∃ b < t, ∀ a < t, ∀ ξ ∈ F t, a ∈ Q ξ → a < b := by
    let V : Set Omega2 := ⋃ ξ ∈ (F t : Set Omega2), Q ξ
    have hV : V.Countable := (F t).finite_toSet.countable.biUnion fun ξ _ ↦ hQ ξ
    obtain ⟨b, hb, hb'⟩ := exists_bound_of_mem_E ht (hV.mono (inter_subset_left
      (s := V) (t := Iio t))) (fun _ h ↦ h.2)
    exact ⟨b, hb, fun a ha ξ hξ h ↦ hb' a ⟨mem_iUnion₂.mpr ⟨ξ, hξ, h⟩, ha⟩⟩
  choose! g hg hg' using hex
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton
    aleph0_lt_cof_omega2.ne' isStationary_E hg
  refine ⟨_, stationary_inter_club hb (isClub_Ioi b), ?_⟩
  intro u hu t ht a hua hat ξ hξ ha
  have h : a < g t := hg' t ht.1.1 a hat ξ hξ ha
  have hgt : g t = b := ht.1.2
  exact (h.trans_eq hgt).not_ge ((show b < u from hu.2).le.trans hua)

private abbrev Mark (R : Finset Omega2) :=
  Option (R × ℕ × Omega1) × Omega1 × (R → Bool)

private theorem mark_size (R : Finset Omega2) (d : ℕ) :
    #(Omega1 × (Fin d → Mark R)) ≤ ℵ₁ := by
  refine prod_le ho mk_omega1.le (fun_size (prod_le ho ?_ (prod_le ho mk_omega1.le ?_)))
  · rw [mk_option]
    exact add_le_of_le ho (prod_le ho ((lt_aleph0_of_finite _).le.trans ho)
      (prod_le ho (mk_nat.le.trans ho) mk_omega1.le)) (one_le_aleph0.trans ho)
  · exact fun_size (mk_le_aleph0.trans ho)

private def root_row (R : Finset Omega2) (r : Row) : Option (R × ℕ × Omega1) :=
  if h : r.1 ∈ R then some (⟨r.1, h⟩, r.2) else none

private theorem root_row_eq {R : Finset Omega2} {r s : Row}
    (h : root_row R r = root_row R s) (hr : r.1 ∈ R) : r = s := by
  by_cases hs : s.1 ∈ R
  · simp only [root_row, hr, hs, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq,
      Subtype.mk.injEq] at h
    exact Prod.ext h.1 h.2
  · simp only [root_row, hr, ↓reduceDIte, hs, reduceCtorEq] at h

private def active (B : Omega2 → Finset Omega2) (t : Omega2) : Finset Omega2 :=
  (B t).filter (t ≤ ·)

/-- Rectangular homogeneity makes one entire tuple match another on every
coordinate of the latter's isolating cylinder. -/
private theorem spread (x : Row → Omega2 → Bool)
    (Q : Omega2 → Set Omega2) (hQ : ∀ ξ, (Q ξ).Countable)
    (c : Omega2 → Omega2 → Omega1)
    (hc' : ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ y ∈ F a, a ≤ y) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ y ∈ F u, y < t) ∧
        ∀ y ∈ F u, ∀ ξ ∈ F t, c y ξ = k)
    (u : Omega1 → Omega2 → Bool) (cut : Omega1 → Omega1) (w : Omega1 → Row → Omega1)
    (hu : ∀ (F : Finset Omega2) (v : Omega2 → Bool), ∃ i, ∀ ξ ∈ F, u i ξ = v ξ)
    (hw : ∀ (F : Finset Row) (v : Row → Omega1), ∃ k,
        ∀ r ∈ F, r.2.2 < cut k ∧ w k r = v r)
    (hcoded : ∀ r ξ, r.1 < ξ → r.1 ∉ Q ξ → r.2.2 < cut (c r.1 ξ) →
      x r ξ = u (w (c r.1 ξ) r) ξ)
    (d : ℕ) (z : Omega2 → Fin d → Row) (F : Omega2 → Finset Omega2) :
    ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ := by
  classical
  let B (t : Omega2) := F t ∪ Finset.univ.image (fun j ↦ (z t j).1)
  have hB (t j) : (z t j).1 ∈ B t :=
    Finset.mem_union.mpr (.inr (Finset.mem_image_of_mem _ (Finset.mem_univ j)))
  obtain ⟨S, hS, hav⟩ := avoid Q hQ F
  obtain ⟨R, hR⟩ := stationary_root aleph0_lt_cof_omega2 hS B
  choose v hv using fun t r ↦ hu (F t) (x r)
  choose k hk using fun t ↦ hw (Finset.univ.image (z t)) (v t)
  have hk' (t j) := hk t (z t j) (Finset.mem_image_of_mem (z t) (Finset.mem_univ j))
  let mark (t : Omega2) (j : Fin d) : Mark R :=
    (root_row R (z t j), w (k t) (z t j), fun ξ ↦ x (z t j) ξ.val)
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega2 hR
    (fun t ↦ (k t, mark t)) ((mark_size R d).trans_lt aleph_one_lt_cof_omega2)
  obtain ⟨a, ha, t, ht, hat, halt, hrect⟩ := hc' hm (active B)
    (fun _ _ _ h ↦ (Finset.mem_filter.mp h).2) m.1
  have eka : k a = m.1 := congrArg Prod.fst ha.2
  have hs (j) : mark a j = mark t j :=
    congrFun (congrArg Prod.snd (ha.2.trans ht.2.symm)) j
  refine ⟨a, t, hat.ne, fun j ξ hξ ↦ ?_⟩
  by_cases hr : (z a j).1 < a
  · have hm' : (z a j).1 ∈ R := by
      rw [← ha.1.2]
      exact Finset.mem_filter.mpr ⟨hB a j, hr⟩
    rw [root_row_eq (congrArg Prod.fst (hs j)) hm']
  by_cases hξt : ξ < t
  · have hmem : ξ ∈ R := by
      rw [← ht.1.2]
      exact Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), hξt⟩
    exact congrFun (congrArg (fun q : Mark R ↦ q.2.2) (hs j)) ⟨ξ, hmem⟩
  have hb : (z a j).1 ∈ active B a := Finset.mem_filter.mpr ⟨hB _ _, le_of_not_gt hr⟩
  have hcξ : c (z a j).1 ξ = k a := (hrect _ hb _
    (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hξ), le_of_not_gt hξt⟩)).trans eka.symm
  have hQ' := hav a ha.1.1 t ht.1.1 _ (le_of_not_gt hr) (halt _ hb) ξ hξ
  have hw' : w (k a) (z a j) = w (k t) (z t j) :=
    congrArg (fun q : Mark R ↦ q.2.1) (hs j)
  have hcut : (z a j).2.2 < cut (c (z a j).1 ξ) := hcξ.symm ▸ (hk' a j).1
  rw [hcoded _ _ ((halt _ hb).trans_le (le_of_not_gt hξt)) hQ' hcut,
    hcξ, hw', (hk' t j).2, hv t _ _ hξ]

/-- A binary matrix whose blocks are dense with countable prefixes, whose
rows have no countable dense subset, and whose finite powers have no
discrete family of size ω₂. -/
theorem exists_matrix :
    ∃ x : Omega2 × ℕ × Omega1 → Omega2 → Bool,
      (∀ (a : Omega2) (F : Finset Omega2) (v : Omega2 → Bool),
        ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ) ∧
      (∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
        x (a, n, i) ξ = x (a, n, j) ξ) ∧
      (∀ S : Set (Omega2 × ℕ × Omega1), S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false) ∧
      (∀ (d : ℕ) (z : Omega2 → Fin d → Omega2 × ℕ × Omega1) (F : Omega2 → Finset Omega2),
        ∃ a t, a ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z a j) ξ = x (z t j) ξ) := by
  classical
  obtain ⟨p, hp⟩ := prefix_family
  obtain ⟨Q, L, hQ, hL⟩ := zero_sets
  obtain ⟨c, hc'⟩ := exists_coloring
  obtain ⟨u, bg, cut, w, hu, hbg, hw⟩ := data_functions
  let x (r : Row) (ξ : Omega2) :=
    if ξ < r.1 then p r.1 r.2.1 ξ
    else if r.1 ∈ Q ξ ∧ r.2.2 < L ξ then false
    else if r.2.2 < cut (c r.1 ξ) then u (w (c r.1 ξ) r) ξ
    else u (bg r.2.2) ξ
  refine ⟨x, ?_, ?_, ?_, spread x Q hQ c hc' u cut w hu hw ?_⟩
  · intro a F v
    obtain ⟨n, hn⟩ := hp a F v
    obtain ⟨l, hl⟩ := hu F v
    obtain ⟨b, hb⟩ := bound₁
      (F.finite_toSet.countable.image (fun ξ ↦ max (L ξ) (cut (c a ξ))))
    obtain ⟨i, hbi, hi⟩ := hbg l b
    refine ⟨n, i, fun ξ hξ ↦ ?_⟩
    have hm := (hb _ ⟨ξ, hξ, rfl⟩).trans_le hbi
    obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hm
    by_cases ha : ξ < a
    · simpa only [x, ha, ↓reduceIte] using hn ξ hξ ha
    · simpa only [x, ha, h₁.not_gt, h₂.not_gt, and_false, ↓reduceIte, hi] using hl ξ hξ
  · intro a n i j ξ hξ
    simp only [x, hξ, ↓reduceIte]
  · intro S hS
    obtain ⟨ξ, hξ⟩ := hL S hS
    refine ⟨ξ, fun r hr ↦ ?_⟩
    obtain ⟨hl, hq, hi⟩ := hξ r hr
    simp only [x, hl.not_gt, hq, hi, and_self, ↓reduceIte]
  · intro r ξ hlt hq hi
    simp only [x, hlt.not_gt, hq, false_and, hi, ↓reduceIte]

end TopologyByExample.OpenProblems.TierA.Op0831

end

end _Consolidated_005

-- Source: TbeOp1978/Setup.lean
section _Consolidated_006

/-!
# Kirchberg's property for `S_∞`: the setup

Two ingredients for the failure of Kirchberg's property in the infinite symmetric group.

* The topology of pointwise convergence on `Equiv.Perm ℕ` has as open sets exactly the sets `S`
  such that every `g ∈ S` has a finite set `F ⊆ ℕ` with every permutation agreeing with `g` on `F`
  in `S` (`isOpen_pointwiseTopology_iff`).
* The group `paritySwapGroup` of permutations of `ℚ` generated by `x ↦ x + 1`, `x ↦ 2x` and the
  swap `2j ↔ 2j + 1` of the integers. It is countable and infinite, and its generators `a`, `b`,
  `c` satisfy `b a b⁻¹ = a²` and `c a² = a² c` but `c a ≠ a c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Equiv Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1978

/-! ### The topology of pointwise convergence on `Equiv.Perm ℕ` -/

/-- The open sets of the topology of pointwise convergence on `Equiv.Perm ℕ` are the sets
containing, with each `g`, every permutation agreeing with `g` on some finite set. -/
theorem isOpen_pointwiseTopology_iff (S : Set (Perm ℕ)) :
    IsOpen[Perm.pointwiseTopology ℕ] S ↔
      ∀ g ∈ S, ∃ F : Finset ℕ, ∀ h : Perm ℕ, (∀ n ∈ F, h n = g n) → h ∈ S := by
  let := Perm.pointwiseTopology ℕ
  constructor
  · intro hS
    induction hS with
    | basic s hs =>
      obtain ⟨x, y, rfl⟩ := hs
      intro g hg
      refine ⟨{x}, fun h hh => ?_⟩
      simp only [Finset.mem_singleton, forall_eq] at hh
      simp only [mem_ofPred_eq] at hg ⊢
      rw [hh, hg]
    | univ => exact fun _ _ => ⟨∅, fun _ _ => mem_univ _⟩
    | inter s t _ _ ihs iht =>
      rintro g ⟨hgs, hgt⟩
      obtain ⟨F₁, hF₁⟩ := ihs g hgs
      obtain ⟨F₂, hF₂⟩ := iht g hgt
      refine ⟨F₁ ∪ F₂, fun h hh => ⟨hF₁ h fun n hn => hh n ?_, hF₂ h fun n hn => hh n ?_⟩⟩
      · exact Finset.mem_union_left _ hn
      · exact Finset.mem_union_right _ hn
    | sUnion T _ ih =>
      rintro g ⟨t, htT, hgt⟩
      obtain ⟨F, hF⟩ := ih t htT g hgt
      exact ⟨F, fun h hh => ⟨t, htT, hF h hh⟩⟩
  · intro hS
    refine isOpen_iff_forall_mem_open.2 fun g hg => ?_
    obtain ⟨F, hF⟩ := hS g hg
    refine ⟨{h | ∀ n ∈ F, h n = g n}, fun h hh => hF h hh, ?_, fun n _ => rfl⟩
    have : {h : Perm ℕ | ∀ n ∈ F, h n = g n} = ⋂ n ∈ F, {h : Perm ℕ | h n = g n} := by
      ext h
      simp only [mem_ofPred_eq, mem_iInter]
    rw [this]
    exact isOpen_biInter_finset fun n _ => Perm.isOpen_pointwiseTopology_setOf_apply_eq n (g n)

/-! ### The group generated by translation, doubling and a parity swap -/

/-- The translation `x ↦ x + 1` of `ℚ`. -/
def shift : Perm ℚ := Equiv.addRight 1

/-- The doubling `x ↦ 2x` of `ℚ`. -/
def double : Perm ℚ := Equiv.mulLeft₀ 2 two_ne_zero

/-- The parity swap on `ℚ`: it exchanges `2j` and `2j + 1` for every integer `j` and fixes every
non-integer. -/
noncomputable def parityFun (x : ℚ) : ℚ :=
  if (⌊x⌋ : ℚ) = x then (if Even ⌊x⌋ then x + 1 else x - 1) else x

/-- The parity swap is an involution. -/
theorem parityFun_involutive : Function.Involutive parityFun := by
  intro x
  by_cases hx : (⌊x⌋ : ℚ) = x
  · by_cases he : Even ⌊x⌋
    · have h1 : ((⌊x + 1⌋ : ℤ) : ℚ) = x + 1 := by
        rw [Int.floor_add_one]; push_cast; rw [hx]
      have h2 : ¬ Even ⌊x + 1⌋ := by
        rw [Int.floor_add_one, Int.even_add_one]; exact not_not.2 he
      simp only [parityFun, hx, he, h1, h2, ↓reduceIte, add_sub_cancel_right]
    · have h1 : ((⌊x - 1⌋ : ℤ) : ℚ) = x - 1 := by
        rw [Int.floor_sub_one]; push_cast; rw [hx]
      have h2 : Even ⌊x - 1⌋ := by
        rw [Int.floor_sub_one, Int.even_sub_one]; exact he
      simp only [parityFun, hx, he, h1, h2, ↓reduceIte, sub_add_cancel]
  · simp only [parityFun, hx, ↓reduceIte]

/-- The parity swap as a permutation of `ℚ`. -/
noncomputable def parity : Perm ℚ := parityFun_involutive.toPerm _

/-- The parity swap commutes with the translation by two. -/
theorem parityFun_add_two (x : ℚ) : parityFun (x + 2) = parityFun x + 2 := by
  have hfl : ⌊x + 2⌋ = ⌊x⌋ + 2 := by exact_mod_cast Int.floor_add_intCast x 2
  have hiff : ((⌊x + 2⌋ : ℤ) : ℚ) = x + 2 ↔ (⌊x⌋ : ℚ) = x := by
    rw [hfl]; push_cast; constructor <;> intro h <;> linarith
  have heven : Even ⌊x + 2⌋ ↔ Even ⌊x⌋ := by
    rw [hfl]; exact Int.even_add.trans (by simp only [even_two, iff_true])
  unfold parityFun
  by_cases hx : (⌊x⌋ : ℚ) = x
  · by_cases he : Even ⌊x⌋
    · simp only [hiff.2 hx, hx, heven.2 he, he, ↓reduceIte]; ring
    · simp only [hiff.2 hx, hx, show ¬ Even ⌊x + 2⌋ from fun h => he (heven.1 h), he,
        ↓reduceIte]; ring
  · simp only [show ¬ ((⌊x + 2⌋ : ℤ) : ℚ) = x + 2 from fun h => hx (hiff.1 h), hx, ↓reduceIte]

/-- Doubling conjugates the translation by one to the translation by two. -/
theorem double_mul_shift_mul_double_inv : double * shift * double⁻¹ = shift ^ 2 := by
  ext x
  simp only [double, shift, Perm.coe_mul, Function.comp_apply, pow_two, Equiv.Perm.inv_def,
    Equiv.mulLeft₀_symm_apply, Equiv.mulLeft₀_apply, Equiv.coe_addRight]
  field_simp
  ring

/-- The parity swap commutes with the translation by two. -/
theorem parity_mul_shift_sq : parity * shift ^ 2 = shift ^ 2 * parity := by
  ext x
  simp only [parity, shift, Perm.coe_mul, Function.comp_apply, pow_two,
    Function.Involutive.coe_toPerm, Equiv.coe_addRight, add_assoc, one_add_one_eq_two]
  exact parityFun_add_two x

/-- The parity swap does not commute with the translation by one. -/
theorem parity_mul_shift_ne : parity * shift ≠ shift * parity := by
  intro h
  have h0 := congrArg (fun p : Perm ℚ => p 0) h
  simp only [parity, shift, Perm.coe_mul, Function.comp_apply, Function.Involutive.coe_toPerm,
    Equiv.coe_addRight, zero_add, parityFun] at h0
  norm_num at h0

/-- The three generators `x ↦ x + 1`, `x ↦ 2x` and the parity swap. -/
noncomputable def generators : Fin 3 → Perm ℚ := ![shift, double, parity]

/-- The group of permutations of `ℚ` generated by `x ↦ x + 1`, `x ↦ 2x` and the parity swap. -/
noncomputable def paritySwapGroup : Subgroup (Perm ℚ) := (FreeGroup.lift generators).range

instance : Countable paritySwapGroup := by
  have : Countable (FreeGroup (Fin 3)) := inferInstanceAs <| Countable (Quot _)
  have : (paritySwapGroup : Set (Perm ℚ)).Countable := by
    rw [paritySwapGroup, MonoidHom.coe_range]
    exact countable_range _
  exact this.to_subtype

/-- The generator `x ↦ x + 1` of `paritySwapGroup`. -/
noncomputable def ga : paritySwapGroup := ⟨shift, ⟨FreeGroup.of 0, by simp [generators]⟩⟩

/-- The generator `x ↦ 2x` of `paritySwapGroup`. -/
noncomputable def gb : paritySwapGroup := ⟨double, ⟨FreeGroup.of 1, by simp [generators]⟩⟩

/-- The parity swap, as a generator of `paritySwapGroup`. -/
noncomputable def gc : paritySwapGroup := ⟨parity, ⟨FreeGroup.of 2, by simp [generators]⟩⟩

/-- The `k`-th power of the translation by one sends `0` to `k`. -/
theorem shift_pow_apply_zero (k : ℕ) : (shift ^ k) 0 = k := by
  induction k with
  | zero => simp only [pow_zero, Perm.coe_one, id_eq, CharP.cast_eq_zero]
  | succ k ih => rw [pow_succ', Perm.coe_mul, Function.comp_apply, ih]; simp only [shift,
      coe_addRight, Nat.cast_add, Nat.cast_one]

instance : Infinite paritySwapGroup := by
  refine Infinite.of_injective (fun k : ℕ => ga ^ k) fun k l hkl => ?_
  have := congrArg (fun g : paritySwapGroup => (g : Perm ℚ) 0) hkl
  simpa only [ga, SubmonoidClass.coe_pow, shift_pow_apply_zero, Nat.cast_inj] using this

/-- The relation `b a b⁻¹ = a²` in `paritySwapGroup`. -/
theorem gb_mul_ga_mul_gb_inv : gb * ga * gb⁻¹ * (ga ^ 2)⁻¹ = 1 := by
  rw [mul_inv_eq_one]
  exact Subtype.ext double_mul_shift_mul_double_inv

/-- The relation `c a² = a² c` in `paritySwapGroup`. -/
theorem gc_mul_ga_sq_mul_gc_inv : gc * ga ^ 2 * gc⁻¹ * (ga ^ 2)⁻¹ = 1 := by
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  exact Subtype.ext parity_mul_shift_sq

/-- The commutator of `c` and `a` in `paritySwapGroup` is nontrivial. -/
theorem gc_mul_ga_mul_gc_inv_ne : gc * ga * gc⁻¹ * ga⁻¹ ≠ 1 := by
  rw [Ne, mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  exact fun h => parity_mul_shift_ne (congrArg Subtype.val h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1978

end

end _Consolidated_006

-- Source: TbeOp3157/Space.lean
section _Consolidated_007

/-!
# A crowded countably compact space with scattered countable subspaces

Inside the natural-number remainder take the points outside every closure of a countable
dense-in-itself subset of the compactification. Weak P-limits of discrete sequences
in the larger set of such points stay in that set. This is a version of the argument of
Juhász and van Mill.

Support for TBE-OP-3157.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open TopologyByExample.SpecialPoints
open TopologyByExample.OpenProblems.Solutions.HomogeneousED

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private abbrev B := Ultrafilter ℕ

/-- A point outside the closure of every countable dense-in-itself set. -/
def Avoids (x : Ultrafilter ℕ) : Prop :=
  ∀ D : Set (Ultrafilter ℕ), D.Countable → Preperfect D → x ∉ closure D

/-- The free ultrafilters outside every closure of a countable dense-in-itself set. -/
abbrev Space := {x : Ultrafilter ℕ // x ∉ range (pure : ℕ → Ultrafilter ℕ) ∧ Avoids x}

private theorem sep_countable {A D : Set B} (ha : A.Countable) (hd : D.Countable)
    (h₁ : ∀ x ∈ A, x ∉ closure D) (h₂ : ∀ y ∈ D, y ∉ closure A) :
    Disjoint (closure A) (closure D) := by
  let := extremallyDisconnected_ultrafilter ℕ
  rcases A.eq_empty_or_nonempty with rfl | hA
  · simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, empty_disjoint]
  rcases D.eq_empty_or_nonempty with rfl | hD
  · simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, disjoint_empty]
  obtain ⟨a, h⟩ := ha.exists_eq_range hA
  obtain ⟨d, h'⟩ := hd.exists_eq_range hD
  subst A
  subst D
  simpa only [image_univ] using disjoint_closure_image_of_separated
    (a := a) (b := d) (S := univ) (T := univ)
    (fun n _ => by simpa only [image_univ] using h₁ _ (mem_range_self n))
    (fun n _ => by simpa only [image_univ] using h₂ _ (mem_range_self n))

private theorem ext_inj {d : ℕ → B} (hd : IsDiscreteSeq d) : Injective (Ultrafilter.extend d) := by
  let := extremallyDisconnected_ultrafilter ℕ
  have ht (p : B) : Tendsto d p (𝓝 (Ultrafilter.extend d p)) :=
    ultrafilter_extend_eq_iff.mp rfl
  intro p q he
  apply Ultrafilter.ext
  intro S
  constructor
  · intro hp
    apply mem_of_mem_closure_image hd (ht q)
    rw [← he]
    exact mem_closure_image_of_tendsto (ht p) hp
  · intro hq
    apply mem_of_mem_closure_image hd (ht p)
    rw [he]
    exact mem_closure_image_of_tendsto (ht q) hq

private theorem puncture {D : Set B} (hD : Preperfect D) {x : B} (hx : x ∈ closure D) :
    x ∈ closure (D \ {x}) := by
  by_cases h : x ∈ D
  · apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨y, ⟨hyU, hyD⟩, hne⟩ := preperfect_iff_nhds.mp hD x h U hU
    exact ⟨y, hyU, hyD, hne⟩
  · simpa only [sdiff_singleton_eq_self h] using hx

private theorem avoids_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n))
    (p : StoneCechRemainder) (hp : IsWeakPPoint p) : Avoids (Ultrafilter.extend d p.val) := by
  let e := Ultrafilter.extend d
  have he : IsClosedEmbedding e := (continuous_ultrafilter_extend d).isClosedEmbedding (ext_inj hd)
  let f (q : StoneCechRemainder) := e q.val
  have hf : IsEmbedding f := he.isEmbedding.comp IsEmbedding.subtypeVal
  intro D hD hperf hcl
  let S := D \ {f p}
  have hs : S.Countable := hD.mono sdiff_subset
  have hlim : f p ∈ closure S := puncture hperf hcl
  let T := S \ range e
  have hsep : Disjoint (closure (range d)) (closure T) := by
    apply sep_countable (countable_range d) (hs.mono sdiff_subset)
    · rintro _ ⟨n, rfl⟩ hm
      exact ha n D hD hperf (closure_mono (sdiff_subset.trans sdiff_subset) hm)
    · intro y hy hc
      exact hy.2 (closure_minimal (by
        rintro _ ⟨n, rfl⟩
        exact ⟨pure n, ultrafilter_extend_pure d n⟩) he.isClosed_range hc)
  have hin : f p ∈ closure (range d) := by
    simpa using mem_closure_image_of_tendsto
      (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
      (show (univ : Set ℕ) ∈ p.val from univ_mem)
  have hout : f p ∉ closure T := fun hm => Set.disjoint_left.mp hsep hin hm
  have hspl : S ⊆ T ∪ (f '' (f ⁻¹' S)) := by
    intro y hy
    by_cases h : y ∈ range e
    · obtain ⟨q, rfl⟩ := h
      have hfree : q ∉ range (pure : ℕ → B) := by
        rintro ⟨n, rfl⟩
        have hmem : d n ∈ D := by simpa [e] using hy.1
        exact ha n D hD hperf (subset_closure hmem)
      exact Or.inr ⟨⟨q, hfree⟩, hy, rfl⟩
    · exact Or.inl ⟨hy, h⟩
  have hc := closure_mono hspl hlim
  rw [closure_union] at hc
  have hmem : p ∈ closure (f ⁻¹' S) := by
    rw [hf.closure_eq_preimage_closure_image]
    exact hc.resolve_left hout
  exact hp _ (hs.preimage hf.injective) (fun hm => hm.2 rfl) hmem

private theorem singleton_pure (n : ℕ) : IsOpen ({pure n} : Set B) := by
  convert ultrafilter_isOpen_basic ({n} : Set ℕ) using 1
  ext p
  change p = pure n ↔ {n} ∈ p
  constructor
  · rintro rfl
    simp only [Ultrafilter.mem_pure, mem_singleton_iff]
  · intro h
    obtain ⟨_, rfl, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
    exact he

private theorem avoids_pure (n : ℕ) : Avoids (pure n) := by
  intro D _ hD hcl
  obtain ⟨y, hy, h⟩ := (mem_closure_iff.mp (puncture hD hcl)) _ (singleton_pure n) rfl
  exact h.2 hy

private theorem free_extend {d : ℕ → B} (hd : IsDiscreteSeq d) (p : StoneCechRemainder) :
    Ultrafilter.extend d p.val ∉ range (pure : ℕ → B) := by
  rintro ⟨n, he⟩
  have h := (ultrafilter_extend_eq_iff.mp (rfl : Ultrafilter.extend d p.val = _))
    ((singleton_pure n).mem_nhds he.symm)
  exact StoneCechRemainder.notMem_of_finite p
    ((finite_singleton (pure n)).preimage hd.injective.injOn) h

private def limitPoint {d : ℕ → B} (hd : IsDiscreteSeq d) (ha : ∀ n, Avoids (d n)) : Space :=
  ⟨_, free_extend hd weakNonPPoint, avoids_extend hd ha _ weakNonPPoint_isWeakPPoint⟩

/-- Each infinite basic clopen of the compactification contains a point of the chosen space. -/
theorem point_in_basic {A : Set ℕ} (hA : A.Infinite) : ∃ x : Space, A ∈ x.val := by
  let s : ℕ ↪ ℕ := (hA.natEmbedding A).trans (Function.Embedding.subtype _)
  let d (n : ℕ) : B := pure (s n)
  have hd : IsDiscreteSeq d := by
    intro n
    refine ⟨{d n}, (singleton_pure _).mem_nhds rfl, fun m hm => s.injective ?_⟩
    exact Ultrafilter.pure_injective hm
  let x := limitPoint hd (fun n => avoids_pure (s n))
  refine ⟨x, ?_⟩
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_minimal (t := {u : B | A ∈ u}) _ (ultrafilter_isClosed_basic A) hc
  rintro _ ⟨n, rfl⟩
  exact Ultrafilter.mem_pure.mpr (hA.natEmbedding A n).property

instance : Nonempty Space := (point_in_basic (infinite_univ : (univ : Set ℕ).Infinite)).elim
  fun x _ => ⟨x⟩

/-- A basic clopen neighborhood in the chosen space always contains another point. -/
theorem crowded (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro ho
  let u : StoneCechRemainder := ⟨x.val, x.property.1⟩
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : Space → B)
  obtain ⟨_, ⟨_, ⟨A, rfl⟩, rfl⟩, hA, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds (mem_singleton x))
  obtain ⟨v, hv, hne⟩ := StoneCechRemainder.exists_ne_mem_basic u hA
  obtain ⟨T, hTv, hTx⟩ : ∃ T : Set ℕ, T ∈ v.val ∧ T ∉ x.val := by
    by_contra! h
    exact hne (Subtype.ext (Ultrafilter.eq_of_le h).symm)
  have hAT : A ∩ T ∈ v.val := inter_mem hv hTv
  obtain ⟨y, hy⟩ := point_in_basic (fun hf => StoneCechRemainder.notMem_of_finite v hf hAT)
  have hyx : y = x := hs (mem_of_superset hy inter_subset_left)
  exact hTx (hyx ▸ mem_of_superset hy inter_subset_right)

instance : CountablyCompactSpace Space := by
  constructor
  apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
  intro D _ hD
  have hi := hD.image (f := (Subtype.val : Space → B)) Subtype.val_injective.injOn
  obtain ⟨d, hd, hmem⟩ := IsDiscreteSeq.exists_of_infinite hi
  have ha (n : ℕ) : Avoids (d n) := by
    obtain ⟨y, _, he⟩ := hmem n
    exact he ▸ y.property.2
  let x := limitPoint hd ha
  refine ⟨x, mem_univ _, ?_⟩
  rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt,
    IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have hc : x.val ∈ closure (range d) := by
    apply mem_closure_of_tendsto (ultrafilter_extend_eq_iff.mp rfl)
    exact univ_mem' (fun n => mem_range_self n)
  apply closure_mono _ hc
  rintro _ ⟨n, rfl⟩
  obtain ⟨y, hy, he⟩ := hmem n
  refine ⟨y, ⟨hy, ?_⟩, he⟩
  rintro rfl
  exact weakNonPPoint.property ⟨n, ext_inj hd ((ultrafilter_extend_pure d n).trans he.symm)⟩

/-- Countable subspaces of the chosen space are scattered. -/
theorem scattered_countable {D : Set Space} (hD : D.Countable) : TbeOp0635.IsScatteredSet D := by
  intro S hS hne
  by_contra h
  obtain ⟨x, hx⟩ := hne
  let T := (Subtype.val : Space → B) '' S
  apply x.property.2 T ((hD.mono hS).image _) _ (subset_closure ⟨x, hx, rfl⟩)
  apply preperfect_iff_nhds.mpr
  rintro _ ⟨y, hy, rfl⟩ V hV
  obtain ⟨W, hWV, hWo, hyW⟩ := mem_nhds_iff.mp hV
  by_contra! hn
  apply h
  refine ⟨y, hy, Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, ?_⟩
  refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hyW, hy⟩)
  intro z hz
  apply Subtype.ext
  exact hn z.val ⟨hWV hz.1, ⟨z, hz.2, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3157

end

end _Consolidated_007

-- Source: TbeOp3190/Stage.lean
section _Consolidated_008

/-!
# One stage of the construction

Given a code `c` and a dense set `A ⊆ ℝ` (the part of the space built so far), `stage` produces a
`G_δ` set `G ⊇ A` and a countable set `T` disjoint from `A` such that `c` is not good for any
`X ⊋ A` with `X ⊆ G`, `X` disjoint from `T` and `ℚ ⊆ range c.d ⊆ X`. There are four cases:
a point of `range c.d` outside `A` is put into `T`; a trace of `A` encoded outside the target set,
or two traces of `A` with the same code, survive in `X` after extending the functions to a
`G_δ` set; and if the encoding is injective on the traces of `A`, the trace of
`t ↦ 1 / (t - x)` for a point `x ∈ X \ A` is a trace of `A` but not of `X`.

In the last case Krupski's proof cites a proposition of Marciszewski for the existence of such a
trace; here it is obtained directly from the pole of `t ↦ 1 / (t - x)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- A function continuous on a dense subset of `ℝ` agrees there with a function continuous on a
`G_δ` superset. -/
theorem exists_gdelta_extension {A : Set ℝ} (hA : Dense A) {h : ℝ → ℝ}
    (hh : ContinuousOn h A) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∃ g : ℝ → ℝ, ContinuousOn g G ∧ EqOn g h A := by
  classical
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := TbeOp4000.extend_dense_to_gdelta hA (A.domRestrict h)
    (continuousOn_iff_continuous_domRestrict.mp hh)
  refine ⟨G, hG, hAG, fun t ↦ if ht : t ∈ G then g ⟨t, ht⟩ else 0, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert hg using 1
    funext t
    simp only [domRestrict_apply, t.property, ↓reduceDIte, Subtype.coe_eta]
  · intro t ht
    simp only [hAG ht, dite_true]
    exact hgh ⟨t, ht⟩

/-- No function continuous on a set containing `x` and the rationals equals `1 / (q - x)` at
every rational `q`. -/
theorem not_continuousOn_pole {X : Set ℝ} {x : ℝ} (hx : x ∈ X)
    (hQ : range ((↑) : ℚ → ℝ) ⊆ X) {h : ℝ → ℝ} (hh : ContinuousOn h X)
    (hq : ∀ q : ℚ, h q = 1 / ((q : ℝ) - x)) : False := by
  obtain ⟨δ, hδ, H⟩ := Metric.continuousWithinAt_iff.mp (hh x hx) 1 one_pos
  set r : ℝ := min δ (1 / (|h x| + 1)) with hr
  have hr0 : 0 < r := lt_min hδ (by positivity)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right x hr0)
  have hpos : 0 < (q : ℝ) - x := sub_pos.mpr hq1
  have hlt : (q : ℝ) - x < r := by linarith
  have hdist : dist (q : ℝ) x < δ := by
    rw [Real.dist_eq, abs_of_pos hpos]; exact hlt.trans_le (min_le_left _ _)
  have h1 := H (hQ ⟨q, rfl⟩) hdist
  rw [Real.dist_eq, hq q] at h1
  have hsmall : (q : ℝ) - x < 1 / (|h x| + 1) := hlt.trans_le (min_le_right _ _)
  have hbig : |h x| + 1 < 1 / ((q : ℝ) - x) := by
    rw [lt_div_iff₀ hpos]
    rw [lt_div_iff₀ (by positivity)] at hsmall
    linarith
  have := (abs_lt.mp h1).2
  linarith [le_abs_self (h x)]

/-- A function continuous on `X` gives a trace of `X`. -/
theorem mem_traces {X : Set ℝ} {h : ℝ → ℝ} (hh : ContinuousOn h X) (d : ℕ → ℝ) :
    h ∘ d ∈ traces X d := ⟨h, hh, rfl⟩

/-- A trace of a dense set `A` with all its points in `A` remains a trace of every `X` inside a
suitable `G_δ` superset of `A`. -/
theorem exists_gdelta_trace {A : Set ℝ} (hA : Dense A) {d : ℕ → ℝ} (hd : range d ⊆ A)
    {z : ℕ → ℝ} (hz : z ∈ traces A d) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∀ X, X ⊆ G → z ∈ traces X d := by
  obtain ⟨h, hh, rfl⟩ := hz
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := exists_gdelta_extension hA hh
  refine ⟨G, hG, hAG, fun X hX ↦ ⟨g, hg.mono hX, ?_⟩⟩
  funext n
  exact hgh (hd ⟨n, rfl⟩)

/-- One stage of the construction: a `G_δ` set and a countable forbidden set defeating a code
for every proper enlargement of a dense set. -/
theorem stage (c : Code) {A : Set ℝ} (hA : Dense A) :
    ∃ G T : Set ℝ, IsGδ G ∧ A ⊆ G ∧ T.Countable ∧ Disjoint A T ∧
      ∀ X : Set ℝ, A ⊆ X → X ⊆ G → Disjoint X T → (∃ x ∈ X, x ∉ A) →
        range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  by_cases hd : range c.d ⊆ A
  swap
  · -- A point of `range c.d` outside `A` is forbidden.
    obtain ⟨y, hy, hyA⟩ := not_subset.mp hd
    refine ⟨univ, {y}, IsGδ.univ, subset_univ _, countable_singleton y,
      disjoint_singleton_right.mpr hyA, fun X _ _ hXT _ hdX _ _ ↦ ?_⟩
    exact disjoint_singleton_right.mp hXT (hdX hy)
  by_cases hB : ∃ z ∈ traces A c.d, c.enc z ∉ c.S
  · -- A trace encoded outside the target set survives.
    obtain ⟨z, hz, hzS⟩ := hB
    obtain ⟨G, hG, hAG, hzG⟩ := exists_gdelta_trace hA hd hz
    refine ⟨G, ∅, hG, hAG, countable_empty, disjoint_empty _,
      fun X _ hXG _ _ _ _ hgood ↦ hzS ?_⟩
    rw [← hgood.2]
    exact ⟨z, hzG X hXG, rfl⟩
  push Not at hB
  by_cases hC : InjOn c.enc (traces A c.d)
  · -- The encoding is injective: use a function with a pole at a new point.
    refine ⟨univ, ∅, IsGδ.univ, subset_univ _, countable_empty, disjoint_empty _,
      fun X hAX _ _ hnew hdX hQ hgood ↦ ?_⟩
    obtain ⟨x, hxX, hxA⟩ := hnew
    let p : ℝ → ℝ := fun t ↦ 1 / (t - x)
    have hp : ContinuousOn p A := by
      refine continuousOn_const.div (continuousOn_id.sub continuousOn_const) ?_
      intro t ht
      exact sub_ne_zero.mpr fun he ↦ hxA (he ▸ ht)
    have hg : p ∘ c.d ∈ traces A c.d := mem_traces hp c.d
    have hgS := hB _ hg
    rw [← hgood.2] at hgS
    obtain ⟨z, hz, hze⟩ := hgS
    have hzA : z ∈ traces A c.d := traces_anti hAX c.d hz
    have hzg : z = p ∘ c.d := hC hzA hg hze
    obtain ⟨h, hh, hhz⟩ := hz
    refine not_continuousOn_pole hxX (hQ.trans hdX) hh fun q ↦ ?_
    obtain ⟨n, hn⟩ := hQ ⟨q, rfl⟩
    have := congrFun (hhz.trans hzg) n
    simp only [Function.comp_apply, hn] at this
    exact this
  · -- Two traces with the same code survive.
    simp only [InjOn, not_forall] at hC
    obtain ⟨z₁, hz₁, z₂, hz₂, he, hne⟩ := hC
    obtain ⟨G₁, hG₁, hAG₁, hz₁G⟩ := exists_gdelta_trace hA hd hz₁
    obtain ⟨G₂, hG₂, hAG₂, hz₂G⟩ := exists_gdelta_trace hA hd hz₂
    refine ⟨G₁ ∩ G₂, ∅, hG₁.inter hG₂, subset_inter hAG₁ hAG₂, countable_empty,
      disjoint_empty _, fun X _ hXG _ _ _ _ hgood ↦ hne ?_⟩
    exact hgood.1 (hz₁G X (hXG.trans inter_subset_left))
      (hz₂G X (hXG.trans inter_subset_right)) he

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end

end _Consolidated_008

-- Source: TbeOp4715/DenseWitness.lean
section _Consolidated_009

/-!
# Dense sets of large density from non-small sequences

Let `X` be a compact Hausdorff space and let `(κ i, p i)`, for `i` in a linearly ordered index
type, be regular uncountable cardinals with `κ i`-sequences of nonempty open sets whose index sets
are not small, such that fewer than `κ i` pairs `(j, α)` have `j < i`. Then the set `Y` of points
`x` for which every set `{α | x ∈ p i α}` is small is dense, and no subset of `Y` of size less than
some `κ i` is dense (`exists_dense_forall_not_dense`).

Density uses compactness: for a nonempty open `b` with closure inside a given open set, the sets
`b \ closure (p i α)` with `α` outside the generators of the finite combinations of `b` with earlier
terms form a centred family, and a point in the intersection of their closures lies in `Y`. This
follows the construction in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*, Topology Appl. 32
(1989).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- If `c` is nonempty and no member of the finite set `F` lies in the generator of `c`, then
`c \ closure (⋃ α ∈ F, q α)` is nonempty. -/
theorem nonempty_sdiff_closure_of_forall_notMem_genSet {W : Type v} [LinearOrder W]
    (q : W → Set X) {c : Set X} (hc : c.Nonempty) (F : Finset W)
    (hF : ∀ α ∈ F, α ∉ genSet q c) : (c \ closure (⋃ α ∈ F, q α)).Nonempty := by
  classical
  induction F using Finset.induction_on_max with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, isClosed_empty,
      IsClosed.closure_eq, sdiff_empty] using hc
  | insert a F hlt ih =>
    have ih := ih fun α hα ↦ hF α (Finset.mem_insert_of_mem hα)
    have ha := hF a (Finset.mem_insert_self a F)
    simp only [genSet, mem_ofPred_eq, not_exists, not_and] at ha
    obtain ⟨y, hy, hya⟩ := not_subset.1 (ha F hlt ih)
    refine ⟨y, hy.1, ?_⟩
    rw [Finset.set_biUnion_insert, closure_union]
    exact fun h ↦ h.elim hya hy.2

/-- **Dense witness** (Juhász–Shelah). In a compact Hausdorff space, a family of non-small
sequences at regular uncountable cardinals `κ i`, with fewer than `κ i` terms at smaller indices,
yields a dense set no subset of which of size less than some `κ i` is dense. -/
theorem exists_dense_forall_not_dense [CompactSpace X] [T2Space X] {ι : Type u} [LinearOrder ι]
    (κ : ι → Cardinal.{u}) (hunc : ∀ i, ℵ₀ < κ i) (hreg : ∀ i, (κ i).IsRegular)
    (p : ∀ i, (κ i).ord.ToType → Set X) (hp : ∀ i α, p i α ∈ openNonempty X)
    (hprop : ∀ i, ¬ IsSmall (κ i) (p i) univ)
    (hsum : ∀ i, #{x : Σ j, (κ j).ord.ToType // x.fst < i} < κ i) :
    ∃ Y : Set X, Dense Y ∧ ∀ Z ⊆ Y, ∀ i, #Z < κ i → ¬ Dense Z := by
  classical
  refine ⟨{x | ∀ i, IsSmall (κ i) (p i) {α | x ∈ p i α}}, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨x, hx⟩
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    have hb : (interior t).Nonempty := ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
    have hbU : closure (interior t) ⊆ U := (closure_minimal interior_subset htc).trans htU
    let P : Finset (Σ j, (κ j).ord.ToType) → Set X := fun G ↦ ⋃ x ∈ G, p x.fst x.snd
    let S : ι → Set (Set X) := fun i ↦
      range fun G : Finset {x : Σ j, (κ j).ord.ToType // x.fst < i} ↦
        interior t \ closure (⋃ x ∈ G, p x.val.fst x.val.snd)
    have hSopen : ∀ i, ∀ s ∈ S i, IsOpen s := by
      rintro i _ ⟨G, rfl⟩
      exact isOpen_interior.sdiff isClosed_closure
    have hScard : ∀ i, #(S i) < κ i := fun i ↦
      mk_range_le.trans_lt (mk_finset_lt (hunc i) (hsum i))
    let A : ∀ i, Set (κ i).ord.ToType := fun i ↦ ⋃ s ∈ S i, genSet (p i) s
    let K : Set (Σ j, (κ j).ord.ToType) := {x | x.snd ∉ A x.fst}
    have hcent : ∀ G : Finset (Σ j, (κ j).ord.ToType), (∀ x ∈ G, x ∈ K) →
        (interior t \ closure (P G)).Nonempty := by
      intro G
      induction G using Finset.strongInduction with
      | H G IHG =>
        intro hGK
        rcases G.eq_empty_or_nonempty with rfl | hGne
        · simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, finite_empty,
            Finite.isClosed, IsClosed.closure_eq, sdiff_empty, P] using hb
        obtain ⟨i, hiG, himax⟩ : ∃ i ∈ G.image Sigma.fst, ∀ j ∈ G.image Sigma.fst, j ≤ i :=
          ⟨_, Finset.max'_mem _ (hGne.image _), fun j hj ↦ Finset.le_max' _ j hj⟩
        have hi : ∀ x ∈ G, x.fst ≤ i := fun x hx ↦ himax _ (Finset.mem_image_of_mem _ hx)
        obtain ⟨x₀, hx₀, hx₀i⟩ := Finset.mem_image.1 hiG
        let Glow := G.filter fun x ↦ x.fst < i
        have hlow : Glow ⊂ G := Finset.filter_ssubset.2 ⟨x₀, hx₀, by simp [hx₀i]⟩
        have hc := IHG Glow hlow fun x hx ↦ hGK x (Finset.mem_of_mem_filter x hx)
        have hcS : interior t \ closure (P Glow) ∈ S i := by
          refine ⟨Glow.subtype fun x ↦ x.fst < i, ?_⟩
          simp only [P]
          congr 2
          ext y
          simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
          constructor
          · rintro ⟨x, hx, hy⟩
            exact ⟨x.val, hx, hy⟩
          · rintro ⟨x, hx, hy⟩
            exact ⟨⟨x, (Finset.mem_filter.1 hx).2⟩, hx, hy⟩
        let F : Finset (κ i).ord.ToType :=
          G.preimage (Sigma.mk (β := fun j ↦ (κ j).ord.ToType) i) sigma_mk_injective.injOn
        have hF : ∀ α ∈ F, α ∉ genSet (p i) (interior t \ closure (P Glow)) :=
          fun α hα h ↦ hGK _ (Finset.mem_preimage.1 hα) (mem_biUnion hcS h)
        have key := nonempty_sdiff_closure_of_forall_notMem_genSet (p i) hc F hF
        have hPG : P G = P Glow ∪ ⋃ α ∈ F, p i α := by
          ext y
          simp only [P, Glow, F, mem_union, mem_iUnion, Finset.mem_filter, Finset.mem_preimage,
            exists_prop]
          constructor
          · rintro ⟨⟨j, α⟩, hx, hy⟩
            rcases (hi _ hx).lt_or_eq with h | h
            · exact Or.inl ⟨⟨j, α⟩, ⟨hx, h⟩, hy⟩
            · simp only at h
              subst h
              exact Or.inr ⟨α, hx, hy⟩
          · rintro (⟨x, ⟨hx, -⟩, hy⟩ | ⟨α, hα, hy⟩)
            · exact ⟨x, hx, hy⟩
            · exact ⟨⟨i, α⟩, hα, hy⟩
        rw [hPG, closure_union, ← sdiff_sdiff]
        exact key
    let T : {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} → Set X :=
      fun G ↦ closure (interior t \ closure (P G.val))
    have hTmono : ∀ G₁ G₂ : Finset (Σ j, (κ j).ord.ToType), G₁ ⊆ G₂ →
        closure (interior t \ closure (P G₂)) ⊆ closure (interior t \ closure (P G₁)) := by
      intro G₁ G₂ h
      refine closure_mono (sdiff_subset_sdiff_right (closure_mono fun y hy ↦ ?_))
      simp only [P, mem_iUnion, exists_prop] at hy ⊢
      obtain ⟨x, hx, hy⟩ := hy
      exact ⟨x, h hx, hy⟩
    have : Nonempty {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} :=
      ⟨⟨∅, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
      (fun G₁ G₂ ↦ ⟨⟨G₁.val ∪ G₂.val, fun x hx ↦ (Finset.mem_union.1 hx).elim
          (G₁.property x) (G₂.property x)⟩,
        hTmono _ _ Finset.subset_union_left, hTmono _ _ Finset.subset_union_right⟩)
      (fun G ↦ (hcent G.val G.property).closure) (fun _ ↦ isClosed_closure.isCompact)
      (fun _ ↦ isClosed_closure)
    refine ⟨y, hbU (closure_mono sdiff_subset (mem_iInter.1 hy ⟨∅, by simp⟩)), fun i ↦ ?_⟩
    refine ⟨S i, hSopen i, hScard i, fun α hα ↦ ?_⟩
    by_contra hαA
    have hK : (⟨i, α⟩ : Σ j, (κ j).ord.ToType) ∈ K := hαA
    have hyT := mem_iInter.1 hy ⟨{⟨i, α⟩}, by simpa only [Finset.mem_singleton, forall_eq] using hK⟩
    have hsub : closure (interior t \ closure (p i α)) ⊆ (p i α)ᶜ :=
      closure_minimal (fun z hz hz' ↦ hz.2 (subset_closure hz')) (hp i α).1.isClosed_compl
    exact hsub (by simpa [T, P] using hyT) hα
  · intro Z hZ i hZi hZd
    choose S hSopen hScard hScover using fun z : Z ↦ hZ z.property i
    have hcard : #(⋃ z, S z) < κ i :=
      (card_iUnion_lt_iff_forall_of_isRegular (hreg i) hZi).2 hScard
    have hnot : ¬ Set.univ ⊆ ⋃ s ∈ ⋃ z, S z, genSet (p i) s := fun h ↦
      hprop i ⟨⋃ z, S z, fun s hs ↦ (mem_iUnion.1 hs).elim fun z hz ↦ hSopen z s hz, hcard, h⟩
    obtain ⟨α, -, hα⟩ := not_subset.1 hnot
    obtain ⟨z, hzp, hzZ⟩ := hZd.inter_open_nonempty _ (hp i α).1 (hp i α).2
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover ⟨z, hzZ⟩ hzp)
    exact hα (mem_biUnion (mem_iUnion.2 ⟨_, hs⟩) hαs)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end

end _Consolidated_009
