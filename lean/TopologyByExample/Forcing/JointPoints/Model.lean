/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Extensions
public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Submodels containing the joint order

An elementary submodel containing the order and one condition has access to
the shared parameters, each component of its conditions and all their entries.
Bounded formulas suffice to select witnesses from these sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit ProperIteration PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L A B T P U W i x y v p q θ α : ZFSet.{u}}

theorem def_of_bdef (h : Model V θ K) {R : (ℕ → ZFSet.{u}) → Prop} (hr : BDef K R) :
    DefinablePred V R := by
  obtain ⟨R', ν, hd, hν, e⟩ := hr
  obtain ⟨φ, _, hφ⟩ := hd
  refine ⟨φ, ν, fun i ↦ h.trans (hν i), fun ρ hρ ↦ ?_⟩
  rw [hφ V TransitiveModel.trans _ (interleave_mem hρ fun i ↦ h.trans (hν i)), ← e]

theorem witness (h : Model V θ K) (ha : A ∈ K) {R : ZFSet.{u} → Prop}
    (hr : BDef K fun ρ ↦ R (ρ 0)) (hx : ∃ x ∈ A, R x) : ∃ x ∈ K, x ∈ A ∧ R x := by
  obtain ⟨x, hx, hr⟩ := h.pick (sep_mem_model h ha hr)
    (let ⟨x, hx, h⟩ := hx; ⟨x, ZFSet.mem_sep.mpr ⟨hx, h⟩⟩)
  exact ⟨x, hx, ZFSet.mem_sep.mp hr⟩

theorem inter_model (h : Model V θ K) (ha : A ∈ K) (hb : B ∈ K) : A ∩ B ∈ K := by
  have he : A ∩ B = ZFSet.sep (fun x ↦ x ∈ B) A := ZFSet.ext fun _ ↦
    ZFSet.mem_inter.trans ZFSet.mem_sep.symm
  rw [he]
  exact sep_mem_model h ha (.mem (.var ⟨_, ha⟩ 0) (.const hb))

theorem union_model (h : Model V θ K) (ha : A ∈ K) (hb : B ∈ K) : A ∪ B ∈ K := by
  have he : A ∪ B = ZFSet.sUnion {A, B} := ZFSet.ext fun _ ↦ by simp
  rw [he]
  exact h.sUnion_mem (h.finite_mem ha
    ((Set.toFinite ({A, B} : Set ZFSet)).subset fun _ h ↦ ZFSet.mem_pair.mp h)
    fun _ h ↦ (ZFSet.mem_pair.mp h).elim (· ▸ ha) (· ▸ hb))

theorem apply_model (h : Model V θ K) {f : ZFSet.{u}} (hf : f ∈ K) (ha : A ∈ K)
    (hi : i ∈ K) (hm : ZFSet.pair i x ∈ f) (hx : x ∈ A) (hff : IsFunction f) : x ∈ K := by
  obtain ⟨y, hy, -, he⟩ := witness h ha (R := fun y ↦ ZFSet.pair i y ∈ f)
    (.pairMem (.const hi) (.var ⟨_, ha⟩ 0) (.const hf)) ⟨x, hx, hm⟩
  rwa [(apply_eq_of_mem hff hm).symm.trans (apply_eq_of_mem hff he)]

/-- A countable elementary submodel with the parameters of the joint order. -/
structure Context (V : Set ZFSet.{u}) [TransitiveModel V] (I J θ K : ZFSet.{u}) : Prop
    extends Model V θ K where
  /-- The set of indices. -/
  indices : I ∈ K
  /-- The ideal. -/
  ideal : J ∈ K
  /-- The set of full tuples. -/
  points : tuples V I ∈ K
  /-- All the topologies on finite sets of coordinates. -/
  topology : topologies V I ∈ K
  /-- All finite sets of coordinates. -/
  finite : finSubsetsIn V I ∈ K
  /-- The ambient set of maps used in requests. -/
  functions : maps V I J ∈ K
  /-- The countable parts of the ideal. -/
  parts : ctbl V J ∈ K
  /-- The countable families of finite-coordinate open sets. -/
  families : ctbl V (basis V I) ∈ K
  /-- The set of conditions. -/
  conditions : conds V I J ∈ K
  /-- The order relation. -/
  order : ZFSet.pairSep Below (conds V I J) (conds V I J) ∈ K

theorem components (h : Model V θ K) (hp : Cond V I J p) (hK : p ∈ K) :
    active p ∈ K ∧ len p ∈ K ∧ seq p ∈ K ∧ commits p ∈ K ∧ keep p ∈ K ∧ pars V I J ∈ K := by
  have h' := hK
  rw [hp.eq] at h'
  obtain ⟨h₁, h₂⟩ := h.unpair h'
  obtain ⟨h₃, h₄⟩ := h.unpair h₁
  obtain ⟨h₅, h₆⟩ := h.unpair h₃
  obtain ⟨h₇, h₈⟩ := h.unpair h₆
  obtain ⟨h₉, h₁₀⟩ := h.unpair h₄
  exact ⟨h₅, h₇, h₈, h₉, h₁₀, h₂⟩

theorem Ideal.context (H : Ideal V I J) (h : Model V θ K)
    (hP : H.poset.P ∈ K) (hle : H.poset.le ∈ K) (hp : p ∈ H.poset.P) (hK : p ∈ K) :
    Context V I J θ K := by
  have hc := (components h (H.cond_iff.mp hp) hK).2.2.2.2.2
  obtain ⟨a, b⟩ := h.unpair hc
  obtain ⟨c, d⟩ := h.unpair a
  obtain ⟨e, f⟩ := h.unpair b
  exact ⟨h, (h.unpair c).1, (h.unpair c).2, (h.unpair d).1, (h.unpair d).2,
    (h.unpair e).1, (h.unpair e).2, (h.unpair f).1, (h.unpair f).2, hP, hle⟩

namespace Context

variable (M : Context V I J θ K)
include M

theorem nonempty : ∃ x, x ∈ K := ⟨_, M.indices⟩

theorem basis_model : basis V I ∈ K := by
  have hb := basis_mem (M.trans M.indices)
  suffices ZFSet.sUnion (ctbl V (basis V I)) = basis V I from
    this ▸ M.sUnion_mem M.families
  refine ZFSet.ext fun W ↦ ZFSet.mem_sUnion.trans ⟨fun h ↦ ?_, fun hw ↦ ?_⟩
  · obtain ⟨C, hc, hw⟩ := h
    exact ((mem_ctbl hb).mp hc).2.1 hw
  · exact ⟨_, ctbl_singleton hb hw, ZFSet.mem_singleton.mpr rfl⟩

theorem finite_sub (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) : v ⊆ K := by
  have hi := M.trans M.indices
  exact M.countable_subset hk ((mem_ctbl hi).mp (ctbl_finite hi hv)).2.2

theorem opens_model (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) : opens V I v ∈ K := by
  have hi := M.trans M.indices
  have h := (mem_topologies hi).mpr (And.intro hv (Eq.refl (opens V I v)))
  have he := M.sUnion_mem (M.sUnion_mem M.topology)
  have hu : opens V I v ∈ ZFSet.sUnion (ZFSet.sUnion (topologies V I)) :=
    ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, h, ZFSet.mem_pair.mpr (.inr rfl)⟩,
      ZFSet.mem_pair.mpr (.inr rfl)⟩
  obtain ⟨W, hw, -, h'⟩ := witness M.toModel he
    (R := fun W ↦ ZFSet.pair v W ∈ topologies V I)
    (.pairMem (.const hk) (.var M.nonempty 0) (.const M.topology)) ⟨_, hu, h⟩
  exact (mem_topologies hi).mp h' |>.2 ▸ hw

theorem point (hp : Cond V I J p) (hk : p ∈ K) (hα : α ∈ len p) :
    apply (seq p) α ∈ K := by
  obtain ⟨-, hl, hs, -⟩ := components M.toModel hp hk
  exact apply_model M.toModel hs M.points
    (M.countable_subset hl (isCountableIn_of_mem_aleph1In hp.ord) hα)
    (pair_apply_mem (isFunction_of_isFunc hp.func) ((dom_eq_of_isFunc hp.func).symm ▸ hα))
    (hp.point hα) (isFunction_of_isFunc hp.func)

theorem promise (hp : Cond V I J p) (hk : p ∈ K) (hP : P ∈ keep p) : P ∈ K :=
  M.countable_subset (components M.toModel hp hk).2.2.2.2.1
    ((mem_ctbl (promises_mem (M.trans M.indices) (M.trans M.ideal))).mp hp.pro).2.2 hP

theorem support (hp : P ∈ promises V I J) (hk : P ∈ K) :
    ∃ v ∈ K, Promises V I J v P := by
  have hi := M.trans M.indices
  obtain ⟨v, hv, hp, hs, hn⟩ := (mem_promises hi).mp hp
  have hh := M.sUnion_mem (M.sUnion_mem M.topology)
  have ht := M.topology
  have hne := M.nonempty
  have h := (mem_topologies hi).mpr (And.intro hv (Eq.refl (opens V I v)))
  obtain ⟨w, hw, hw', O, -, hO, hs⟩ := witness M.toModel M.finite
    (R := fun w ↦ ∃ O ∈ ZFSet.sUnion (ZFSet.sUnion (topologies V I)),
      ZFSet.pair w O ∈ topologies V I ∧ ∀ U ∈ P, U ∈ O)
    (by bdef hne) ⟨v, hv, _, ZFSet.mem_sUnion.mpr
      ⟨_, ZFSet.mem_sUnion.mpr ⟨_, h, ZFSet.mem_pair.mpr (.inr rfl)⟩,
        ZFSet.mem_pair.mpr (.inr rfl)⟩, h, fun _ hw ↦ hs hw⟩
  rw [(mem_topologies hi).mp hO |>.2] at hs
  exact ⟨w, hw, hw', hp, fun _ h ↦ hs _ h, hn⟩

end Context

end TopologyByExample.Forcing.CompactPoints.Joint
