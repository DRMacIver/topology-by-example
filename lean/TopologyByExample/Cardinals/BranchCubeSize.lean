/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube

/-!
# Cardinality, spread and cellularity of the labelled branch cube

Each level is bounded in size by its node set. The points supported on individual
branches form a discrete subspace. Together these yield the exact cardinality.
The whole space is dense in the ambient cube, hence has countable cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- A finite-support binary function is determined by its finite support. -/
theorem mk_finSupp_le (J : Type) [Infinite J] : #(finSupp J) ≤ #J := by
  classical
  let S : finSupp J → Finset J := fun f ↦ f.property.toFinset
  refine le_trans ?_ (mk_finset_of_infinite J).le
  apply mk_le_of_injective (f := S)
  intro f g h
  apply Subtype.ext
  funext i
  have he : i ∈ S f ↔ i ∈ S g := by rw [h]
  apply Bool.eq_iff_iff.mpr
  exact f.property.mem_toFinset.symm.trans (he.trans g.property.mem_toFinset)

/-- A level has at most as many points as nodes, for an infinite label set. -/
theorem mk_level_le (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) (hk : ℵ₀ ≤ #K) :
    #(level K a) ≤ #(Node K a) := by
  have : Infinite K := aleph0_le_mk_iff.mp hk
  exact mk_image_le.trans (mk_finSupp_le (Node K a))

/-- Every node lies on a full branch. -/
theorem proj_surjective (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) :
    Function.Surjective (proj (K := K) a) := by
  rintro ⟨k, f⟩
  refine ⟨(k, fun i ↦ if h : (i : WithTop I) < a then f ⟨i, h⟩ else false), ?_⟩
  exact Prod.ext rfl (funext fun i ↦ dite_eq_left i.property)

/-- The label does not increase the cardinality of the branch set. -/
theorem mk_branch (K I : Type) (hk : ℵ₀ ≤ #K) (hbig : #K < 2 ^ #I) :
    #(Branch K I) = 2 ^ #I := by
  rw [Branch, mk_prod, mk_arrow, mk_bool, lift_id, lift_id, lift_id, lift_id,
    mul_eq_max hk (hk.trans hbig.le), max_eq_right hbig.le]

/-- A point supported on a single full branch. -/
noncomputable def single {K I : Type} [LinearOrder I] (x : Branch K I) : carrier K I := by
  classical
  refine ⟨fun y ↦ decide (y = x), finSupp_subset ?_⟩
  simp [finSupp]

/-- Single-branch supports distinguish all branches. -/
theorem single_injective {K I : Type} [LinearOrder I] :
    Function.Injective (single (K := K) (I := I)) := by
  intro x y h
  simpa [single] using congrFun (congrArg Subtype.val h) x

/-- Counting the levels gives an upper bound attained by the singleton supports. -/
theorem mk_carrier (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    #(carrier K I) = 2 ^ #I := by
  have hb := mk_branch K I hk hbig
  have hcuts : #(WithTop I) ≤ #K := by
    change #(Option I) ≤ #K
    rw [mk_option]
    exact (add_le_add hi (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk)
  have hlevel (a : WithTop I) : #(level K a) ≤ 2 ^ #I :=
    (mk_level_le K a hk).trans ((mk_le_of_surjective (proj_surjective K a)).trans_eq hb)
  refine le_antisymm ?_ (hb.ge.trans (mk_le_of_injective single_injective))
  exact (mk_iUnion_le (level K)).trans
    ((mul_le_mul' (hcuts.trans hbig.le) (ciSup_le' hlevel)).trans_eq
      (mul_eq_self (hk.trans hbig.le)))

/-- The branch cube has as many points as the set of binary branches. -/
theorem card_eq (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    card (carrier K I) = 2 ^ #I := by
  rw [card, mk_carrier K I hk hi hbig, max_eq_right (hk.trans hbig.le)]

/-- The points supported on individual branches are separated by coordinate cylinders,
giving a discrete family of full cardinality. -/
noncomputable def discreteWitness (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    DiscreteWitness (carrier K I) where
  idx := Branch K I
  pt := single
  openSet x := {f : carrier K I | f.val x = true}
  isOpen_openSet x :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply x : Continuous fun f : Branch K I → Bool ↦ f x).comp
        (continuous_subtypeVal : Continuous fun f : carrier K I ↦ f.val))
  mem_openSet_iff x y := by
    change (single x).val y = true ↔ x = y
    simp only [single, decide_eq_true_eq]
    exact eq_comm
  mk_idx_eq := (mk_branch K I hk hbig).trans (mk_carrier K I hk hi hbig).symm
  infinite := aleph0_le_mk_iff.mp ((hk.trans hbig.le).trans_eq (mk_carrier K I hk hi hbig).symm)

/-- Restrict a point of a cylinder to its finitely many specified coordinates. -/
theorem dense_finSupp (J : Type) : Dense (finSupp J) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨f, hf⟩
  obtain ⟨s, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
  refine ⟨fun i ↦ if i ∈ s then f i else false, hsub ?_, ?_⟩
  · intro i hi
    simpa only [ite_eq_left (show i ∈ s from hi)] using (ht i hi).2
  · refine s.finite_toSet.subset fun i hi ↦ ?_
    by_contra h
    simp [show i ∉ s from h] at hi

/-- The carrier contains the dense finite-support subspace. -/
theorem dense_carrier (K I : Type) [LinearOrder I] : Dense (carrier K I) :=
  (dense_finSupp _).mono finSupp_subset

/-- Every branch cube inherits countable cellularity from the full Cantor cube. -/
theorem cellularity_eq (K I : Type) [LinearOrder I] : cellularity (carrier K I) = ℵ₀ := by
  let B := Branch K I
  have e : (B → Bool) ≃ₜ CantorCube (#B) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) (Cardinal.outMkEquiv (α := B)).symm
  rw [cellularity_dense_subtype (dense_carrier K I)]
  exact (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)

end TopologyByExample.Cardinals.BranchCube
