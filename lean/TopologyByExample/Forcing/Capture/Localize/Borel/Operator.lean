/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Cuts
public import TopologyByExample.Forcing.Capture.Localize.Borel.Later
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Orders
public import TopologyByExample.Forcing.CohenSymmetry.Rows

/-!
# The operator for a countable join

At a cut one can either see a projected member of the family or
project the approximation at the next cut. Iterating this rule takes
place in the original model, with all unused patterns retained. The
members are names `e F` given by a definable operation `e`: the identity
for names on the augmented order, and the extension by unused patterns
for names on the iteration itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces
open CohenSymmetry (Internal)

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i} {e : ZFSet.{u} → ZFSet.{u}}

/-- The countable list of augmented orders. -/
def orders (K : C.Iter f δ) (h : Cuts M.carrier i δ x) : Orders M.carrier where
  poset := fun _ hn ↦ (K.stage _ (h.inside _ hn)).augmented
  pool := fun n ↦ C.augmentedP (apply x n)
  mem := fun _ hn ↦ C.augmentedP_internal _ (apply_mem h.mem hn)
  def_pool := by
    have hx := h.mem
    zfdef [C.augmentedP_def, C.augmentedP_internal, apply_def (V := M.carrier),
      apply_internal (V := M.carrier)]
  eq := fun _ _ ↦ rfl
  le := fun n ↦ C.AugLe f (apply x n)
  def_le := by
    have hx := h.mem
    zfdef [C.augLe_def K.book, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  iff := fun _ hn _ _ ↦ (K.stage _ (h.inside _ hn)).augLe_iff

/-- The identity is an operation of the model. -/
theorem internal_id : Internal M.carrier id :=
  ⟨fun _ h ↦ h, show Definable2 M.carrier fun x y ↦ y = x by zfdef⟩

/-- The projection operation with the upper cut and the domain fixed. -/
theorem def_lower (K : C.Iter f δ) (he : Internal M.carrier e) (ht : T ∈ M.carrier) :
    Definable3 M.carrier fun Y j F ↦ Y = C.rho f j δ T (e F) := by
  have hδ := K.mem
  have hd : Definable2 M.carrier fun Y F ↦ Y = e F :=
    he.definable.reindex fun | 0 => 1 | _ => 0
  unfold Definable3
  refine Def5.app (C.rho_def K.book) (.var 0) (.var 1) ?_ ?_ ?_ <;> zfdef [hd, he.mem]

/-- The projections belong to the model. -/
theorem lower_mem (K : C.Iter f δ) (he : Internal M.carrier e) (ht : T ∈ M.carrier) :
    ∀ j ∈ M.carrier, ∀ F ∈ M.carrier, C.rho f j δ T (e F) ∈ M.carrier :=
  fun _ hj _ hf ↦ C.rho_mem K.book hj K.mem ht (he.mem _ hf)

/-- The immediate answers at a cut. -/
def start (_K : C.Iter f δ) (e : ZFSet.{u} → ZFSet.{u}) (T D j : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ∃ F ∈ D, z ∈ C.rho f j δ T (e F)) (ZFSet.prod (C.augmentedP j) T)

/-- The immediate answers belong to the model. -/
theorem start_mem (K : C.Iter f δ) (he : Internal M.carrier e) (ht : T ∈ M.carrier)
    (hd : D ∈ M.carrier) :
    ∀ j ∈ M.carrier, start K e T D j ∈ M.carrier := by
  have hr := lower_mem K he ht
  exact fun _ hj ↦ sep_mem_of_definable (by zfdef [def_lower K he ht, hr])
    (prod_mem (C.augmentedP_internal _ hj) ht)

/-- The immediate answers have a uniform definition. -/
theorem def_start (K : C.Iter f δ) (he : Internal M.carrier e) (ht : T ∈ M.carrier)
    (hd : D ∈ M.carrier) :
    Definable2 M.carrier fun Y j ↦ Y = start K e T D j := by
  have hr := lower_mem K he ht
  refine definable_op₁ _ (start_mem K he ht hd) ?_
  have h : Definable2 M.carrier fun z j ↦ (∃ p ∈ C.augmentedP j, ∃ t ∈ T,
      z = ZFSet.pair p t) ∧ ∃ F ∈ D, z ∈ C.rho f j δ T (e F) := by
    zfdef [def_lower K he ht, hr, C.augmentedP_def, C.augmentedP_internal]
  exact h.of_iff fun _ _ ↦ by simp only [start, ZFSet.mem_sep, ZFSet.mem_prod]

/-- Membership in the initial event. -/
theorem mem_start : z ∈ start K e T D i ↔ ∃ F ∈ D, z ∈ C.rho f i δ T (e F) :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
    ZFSet.mem_sep.mpr ⟨Filling.pairSep_subset h.choose_spec.2, h⟩⟩

/-- The initial event is interpreted as an ordinary disjunction. -/
theorem happens_start :
    Happens (start K e T D i) G t ↔ ∃ F ∈ D, Happens (C.rho f i δ T (e F)) G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨F, hf, ha⟩ := mem_start.mp h
    exact ⟨F, hf, p, hp, ha⟩
  rintro ⟨F, hf, p, hp, h⟩
  exact ⟨p, hp, mem_start.mpr ⟨F, hf, h⟩⟩

/-- Immediate answers are Borel whenever each projected member is. -/
theorem start_borel (K : C.Iter f δ) (I : C.Iter f i) (he : Internal M.carrier e)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M.carrier) (hc : IsCountableIn M.carrier D)
    (h : ∀ F ∈ D, Borel I.augmented X m (C.rho f i δ (tuples M.carrier X m) (e F))) :
    Borel I.augmented X m (start K e (tuples M.carrier X m) D i) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hi := I.mem
  have hr : Definable2 M.carrier fun F Y ↦ Y = C.rho f i δ (tuples M.carrier X m) (e F) := by
    zfdef [def_lower K he ht]
  have hv := prod_mem I.augmented.P_mem ht
  obtain ⟨g, hg, hg', heq⟩ := exists_selector_of_definable hd (powersetIn_mem hv) hr
    fun _ hf ↦ ⟨_, (mem_powersetIn hv).mpr ⟨(h _ hf).mem, (h _ hf).sub⟩, rfl⟩
  have eq : start K e (tuples M.carrier X m) D i = ZFSet.sUnion (ran g) := by
    ext z
    rw [mem_start, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨F, hf, hz⟩
      exact ⟨_, (CohenSymmetry.range_iff hg').mpr ⟨_, hf, rfl⟩, by rw [heq _ hf]; exact hz⟩
    rintro ⟨E, hE, hz⟩
    obtain ⟨F, hf, rfl⟩ := (CohenSymmetry.range_iff hg').mp hE
    exact ⟨_, hf, by rw [← heq _ hf]; exact hz⟩
  rw [eq]
  apply Borel.union hx hm (ran_mem hg) (CaptureVertices.countable_range hd hc hg hg')
  intro E hE
  obtain ⟨F, hf, rfl⟩ := (CohenSymmetry.range_iff hg').mp hE
  rw [heq _ hf]
  exact h F hf

end TopologyByExample.Forcing.CaptureBorel
