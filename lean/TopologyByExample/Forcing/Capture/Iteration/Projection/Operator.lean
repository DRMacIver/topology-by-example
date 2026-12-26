/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Later

/-!
# Projecting a countable family of prefix names

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureLocate CaptureRecurrence
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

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

/-- A projected event ignoring the unused patterns at its upper cut. -/
def projected (K : C.Iter f δ) (i T E : ZFSet.{u}) :=
  C.rho f i δ T (plain K.poset (C.sys.tail K.mem) T E)

/-- Projected events are uniformly definable. -/
theorem def_lower (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    Definable3 M.carrier fun Y j F ↦ Y = projected K j T F := by
  have hδ := K.mem
  unfold Definable3 projected
  refine Def5.app (C.rho_def K.book) (.var 0) (.var 1) ?_ ?_ ?_ <;>
    zfdef [plain_def K.poset (C.sys.tail K.mem) ht, plain_mem K.poset (C.sys.tail K.mem) ht]

/-- Projected events are internal. -/
theorem projected_mem (K : C.Iter f δ) (ht : T ∈ M.carrier) :
    ∀ j ∈ M.carrier, ∀ F ∈ M.carrier, projected K j T F ∈ M.carrier :=
  fun _ hj _ hf ↦ C.rho_mem K.book hj K.mem ht (plain_mem _ _ ht _ hf)

/-- The immediate answers at a cut. -/
def start (K : C.Iter f δ) (T D j : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ∃ F ∈ D, z ∈ projected K j T F) (ZFSet.prod (C.augmentedP j) T)

/-- The immediate answers belong to the model. -/
theorem start_mem (K : C.Iter f δ) (ht : T ∈ M.carrier) (hd : D ∈ M.carrier) :
    ∀ j ∈ M.carrier, start K T D j ∈ M.carrier := by
  have hr := projected_mem K ht
  exact fun _ hj ↦ sep_mem_of_definable (by zfdef [def_lower K ht, hr])
    (prod_mem (C.augmentedP_internal _ hj) ht)

/-- The immediate answers have a uniform definition. -/
theorem def_start (K : C.Iter f δ) (ht : T ∈ M.carrier) (hd : D ∈ M.carrier) :
    Definable2 M.carrier fun Y j ↦ Y = start K T D j := by
  have hr := projected_mem K ht
  refine definable_op₁ _ (start_mem K ht hd) ?_
  have h : Definable2 M.carrier fun z j ↦ (∃ p ∈ C.augmentedP j, ∃ t ∈ T,
      z = ZFSet.pair p t) ∧ ∃ F ∈ D, z ∈ projected K j T F := by
    zfdef [def_lower K ht, hr, C.augmentedP_def, C.augmentedP_internal]
  exact h.of_iff fun _ _ ↦ by simp only [start, ZFSet.mem_sep, ZFSet.mem_prod]

/-- Membership in the initial event. -/
theorem mem_start : z ∈ start K T D i ↔ ∃ F ∈ D, z ∈ projected K i T F :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
    ZFSet.mem_sep.mpr ⟨Filling.pairSep_subset h.choose_spec.2, h⟩⟩

/-- The initial event is interpreted as an ordinary disjunction. -/
theorem happens_start :
    Happens (start K T D i) G t ↔ ∃ F ∈ D, Happens (projected K i T F) G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨F, hf, ha⟩ := mem_start.mp h
    exact ⟨F, hf, p, hp, ha⟩
  rintro ⟨F, hf, p, hp, h⟩
  exact ⟨p, hp, mem_start.mpr ⟨F, hf, h⟩⟩

/-- Immediate answers are Borel whenever each projected member is. -/
theorem start_borel (K : C.Iter f δ) (I : C.Iter f i)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M.carrier) (hc : IsCountableIn M.carrier D)
    (h : ∀ F ∈ D, Borel I.augmented X m (projected K i (tuples M.carrier X m) F)) :
    Borel I.augmented X m (start K (tuples M.carrier X m) D i) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hi := I.mem
  have hr : Definable2 M.carrier fun F Y ↦ Y = projected K i (tuples M.carrier X m) F := by
    zfdef [def_lower K ht]
  have hv := prod_mem I.augmented.P_mem ht
  obtain ⟨g, hg, hg', he⟩ := exists_selector_of_definable hd (powersetIn_mem hv) hr
    fun _ hf ↦ ⟨_, (mem_powersetIn hv).mpr ⟨(h _ hf).mem, (h _ hf).sub⟩, rfl⟩
  have eq : start K (tuples M.carrier X m) D i = ZFSet.sUnion (ran g) := by
    ext z
    rw [mem_start, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨F, hf, hz⟩
      exact ⟨_, (CohenSymmetry.range_iff hg').mpr ⟨_, hf, rfl⟩, by rw [he _ hf]; exact hz⟩
    rintro ⟨E, hE, hz⟩
    obtain ⟨F, hf, rfl⟩ := (CohenSymmetry.range_iff hg').mp hE
    exact ⟨_, hf, by rw [← he _ hf]; exact hz⟩
  rw [eq]
  apply Borel.union hx hm (ran_mem hg) (CaptureVertices.countable_range hd hc hg hg')
  intro E hE
  obtain ⟨F, hf, rfl⟩ := (CohenSymmetry.range_iff hg').mp hE
  rw [he _ hf]
  exact h F hf

end TopologyByExample.Forcing.CaptureProjection
