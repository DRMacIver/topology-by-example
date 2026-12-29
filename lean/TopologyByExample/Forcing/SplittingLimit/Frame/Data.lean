/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Family
public import TopologyByExample.Forcing.SplittingLimit.Absoluteness
public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.NoNewReals.Complete

/-!
# The parameters for local tests

It suffices to know the register and its incidences with finite cylinders. In particular
the full set of branches need not belong to the submodel. All the parameters can be put
into the ground model, even when a test must later be made in an intermediate extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows PPointLimit PartitionTight

/-- Finite relations on indices for choosing a specified number of rows. -/
def choices (V : Set ZFSet.{u}) [TransitiveModel V] :=
  finSubsetsIn V (ZFSet.prod ZFSet.omega (aleph1In V))

/-- The parameters of the clopen tests. -/
def parameters (V : Set ZFSet.{u}) [TransitiveModel V] (H J : ZFSet.{u}) : List ZFSet.{u} :=
  [H, J, contacts V H J, basic V (aleph1In V), finSubsetsIn V (basic V (aleph1In V)),
    finSubsetsIn V (aleph1In V), choices V]

/-- The submodel contains the parameters. -/
structure HasData (V : Set ZFSet.{u}) [TransitiveModel V] (H J K : ZFSet.{u}) : Prop where
  levels : H ∈ K
  plates : J ∈ K
  contact : contacts V H J ∈ K
  opens : basic V (aleph1In V) ∈ K
  lists : finSubsetsIn V (basic V (aleph1In V)) ∈ K
  domains : finSubsetsIn V (aleph1In V) ∈ K
  finite : choices V ∈ K

/-- A test on one matrix of names in the submodel. -/
structure Frame {V : Set ZFSet.{u}} [TransitiveModel V] (H J : ZFSet.{u}) (P : ForcingPoset V)
    (R θ K : ZFSet.{u}) : Prop extends HasData V H J K where
  system : System V H J
  model : Model V θ K
  conditions : P.P ∈ K
  order : P.le ∈ K
  matrix : R ∈ K

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {P : ForcingPoset V} {H J K N θ R a x y U D : ZFSet.{u}}

theorem choices_mem : choices V ∈ V := finSubsetsIn_mem (prod_mem omega_mem aleph1In_mem)

theorem parameters_mem (h : System V H J) : ∀ x ∈ parameters V H J, x ∈ V := by
  simp only [parameters, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true,
    and_true]
  exact ⟨h.mem, h.reg, contacts_mem h.mem h.reg, basic_mem aleph1In_mem,
    finSubsetsIn_mem (basic_mem aleph1In_mem), finSubsetsIn_mem aleph1In_mem, choices_mem⟩

theorem data_of_parameters (h : ∀ x ∈ parameters V H J, x ∈ K) : HasData V H J K := by
  simp only [parameters, List.forall_mem_cons] at h
  obtain ⟨hh, hj, hc, ho, hl, hd, hf, -⟩ := h
  exact ⟨hh, hj, hc, ho, hl, hd, hf⟩

theorem HasData.extend (d : HasData V H J K) (h : System V H J)
    (e : Extension V W) (hs : K ⊆ N) : HasData W H J N := by
  refine ⟨hs d.levels, hs d.plates, e.contacts_eq h ▸ hs d.contact, ?_, ?_, ?_, ?_⟩
  · rw [e.one, e.basic_eq aleph1In_mem]
    exact hs d.opens
  · rw [e.one, e.basic_eq aleph1In_mem, e.finite (basic_mem aleph1In_mem)]
    exact hs d.lists
  · rw [e.one, e.finite aleph1In_mem]
    exact hs d.domains
  · rw [choices, e.one, e.finite (prod_mem omega_mem aleph1In_mem)]
    exact hs d.finite

/-- The old order interpreted in the extension. -/
def Extension.oldPoset (e : Extension V W) (P : ForcingPoset V) : ForcingPoset W :=
  ⟨P.P, P.le, P.one, e.sub P.P_mem, e.sub P.le_mem, e.sub P.one_mem, P.one_mem_P,
    P.le_subset, P.le_refl, P.le_trans, P.le_one⟩

theorem Frame.extend (h : Frame H J P R θ K) (e : Extension V W) (hs : K ⊆ N)
    (hm : Model W θ N) : Frame H J (e.oldPoset P) R θ N :=
  ⟨h.toHasData.extend h.system e hs, e.system h.system, hm, hs h.conditions, hs h.order,
    hs h.matrix⟩

/-- The cylinders belonging to the model are supported below its height. -/
theorem basic_at_height (h : Model V θ K) (hU : U ∈ basic V (aleph1In V)) (hk : U ∈ K) :
    U ∈ basic V (Model.height V K) := by
  obtain ⟨he, hf, hs⟩ := mem_basic hU
  have hk' := (h.unpair (show ZFSet.pair (fst U) (snd U) ∈ K from he ▸ hk)).1
  have ht := finite_of_mem_finSubsetsIn aleph1In_mem hf
  have hh := trans aleph1In_mem h.height_mem
  have hm := mem_finSubsetsIn_of_finite hh ht fun _ hi ↦ ZFSet.mem_inter.mpr
    ⟨h.countable_subset hk' (isCountableIn_of_finite (h.trans hk') ht) hi,
      subset_of_mem_finSubsetsIn aleph1In_mem hf hi⟩
  exact he.symm ▸ pair_mem_basic.mpr ⟨hm, mem_finSubsetsIn_of_subset hh hm hs, hs⟩

/-- Nonemptiness of a cylinder is read from the incidence table. -/
theorem System.possible_iff (h : System V H J) (hu : U ∈ basic V (aleph1In V)) :
    (∃ j ∈ J, ZFSet.pair j U ∈ contacts V H J) ↔ ∃ x ∈ branches V H, Hits x U := by
  constructor
  · rintro ⟨j, _, hj⟩
    obtain ⟨x, hx, hh⟩ := (mem_contacts.mp hj).2.2
    exact ⟨x, (mem_plate.mp hx).1, hh⟩
  rintro ⟨x, hx, hh⟩
  obtain ⟨a, ha, _, hu'⟩ := exists_basic_level hu (omega_mem_aleph1In (M := V))
  obtain ⟨j, hj, hs⟩ := h.plate_in_fibre ha (branch_at hx ha)
  obtain ⟨y, hy⟩ := (h.perfect_plate hj).2.1
  have he := (mem_fibre.mp (hs hy)).2
  have hi := basic_support (trans aleph1In_mem ha) hu'
  exact ⟨j, hj, mem_contacts.mpr ⟨hj, hu, y, hy, (inter_hits hi).mp (he ▸ (inter_hits hi).mpr hh)⟩⟩

theorem bounded_pick (h : Model V θ K) (hd : D ∈ K) {A : ZFSet.{u} → Prop}
    (hb : BDef K fun ρ ↦ A (ρ 0)) (he : ∃ x ∈ D, A x) : ∃ x ∈ K, x ∈ D ∧ A x := by
  obtain ⟨x, hx, hA⟩ := he
  obtain ⟨y, hy, hy'⟩ := h.pick (sep_mem_model h hd hb) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hA⟩⟩
  exact ⟨y, hy, ZFSet.mem_sep.mp hy'⟩

theorem bdef_definable (h : Model V θ K) {A : (ℕ → ZFSet.{u}) → Prop} (hb : BDef K A) :
    DefinablePred V A := by
  obtain ⟨A', ν, ⟨φ, _, hφ⟩, hν, he⟩ := hb
  refine ⟨φ, ν, fun i ↦ h.trans (hν i), fun ρ hρ ↦ ?_⟩
  rw [hφ V TransitiveModel.trans _ (interleave_mem hρ fun i ↦ h.trans (hν i)), ← he]

end TopologyByExample.Forcing.SplittingLimit
