/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Pool
public import TopologyByExample.Forcing.Capture.Signs.Small.Catalog
public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily

/-!
# The countable alphabet of sign assignments

A letter specifies a place and a finite set of columns. The latter are exactly
the columns which give the answer true. We number these letters once in the
initial model. The numbering remains valid in subsequent extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open CreatureQSet

variable {L x Y α a l : ZFSet.{u}} {q j : ℕ}

/-- A fixed numbering of the letters by natural numbers. -/
structure Letters (V : Set ZFSet.{u}) (L : ZFSet.{u}) : Prop where
  /-- The numbering belongs to the model. -/
  mem : L ∈ V
  /-- The index of a letter determines the place and the assignment. -/
  inj : IsInjection (ZFSet.prod ZFSet.omega (pool ZFSet.omega)) ZFSet.omega L

theorem exists_letters (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ L, Letters V L := by
  have h := omega_mem (M := V)
  have he := hasInjectionIn_prod_map h (pool_mem h) h h isCountableIn_omega
    (pool_countable h isCountableIn_omega)
  obtain ⟨L, hL, hi⟩ := hasInjectionIn_trans (prod_mem h (pool_mem h)) (prod_mem h h) h he
    hasInjectionIn_omega_prod_omega
  exact ⟨L, hL, hi⟩

omit [TransitiveModel V] in
theorem Letters.lift {W : Set ZFSet.{u}} (h : Letters V L) (hw : V ⊆ W) : Letters W L :=
  ⟨hw h.mem, h.inj⟩

/-- The parameters used for coding a given subset in the current model. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] (L x Y : ZFSet.{u}) : Prop where
  /-- Numbering of the alphabet. -/
  letters : Letters V L
  /-- The ground family of column sequences. -/
  family : IsFamily V Num.P x
  /-- Avoidance at the current stage. -/
  avoiding : Avoiding V Num.s' x
  /-- Membership in this set is to be encoded. -/
  target : Y ∈ V

/-- A coded row of the sign table at place `j`. -/
def letter (L : ZFSet.{u}) (j : ℕ) (A : Finset (Col j)) :=
  apply L (ZFSet.pair (zfNat j) (pack pos A))

/-- The column sequence with index `α` reads the desired sign at this letter. -/
def Right (L x Y α l : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ A ∈ pool ZFSet.omega, ZFSet.pair (ZFSet.pair i A) l ∈ L ∧
    ∃ p ∈ ZFSet.omega, ZFSet.pair α (ZFSet.pair i p) ∈ x ∧ (p ∈ A ↔ α ∈ Y)

/-- Satisfy finitely many requests for signs. -/
def Mask (L x Y a l : ZFSet.{u}) : Prop := ∀ α ∈ a, Right L x Y α l

theorem pack_pool {n : ℕ} (s : Finset (Fin n)) : pack pos.{u} s ∈ pool ZFSet.omega := by
  refine mem_pool.mpr ⟨pack_finite _ _, fun a ha ↦ ?_⟩
  obtain ⟨i, -, rfl⟩ := mem_pack.mp ha
  exact pos_omega i

namespace Letters

omit [TransitiveModel V]

variable (h : Letters V L) (A : Finset (Col j))

include h in
theorem pair : ZFSet.pair (ZFSet.pair (zfNat j) (pack pos A)) (letter L j A) ∈ L :=
  pair_apply_mem (isFunction_of_isFunc h.inj.1) ((dom_eq_of_isFunc h.inj.1).symm ▸
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, pack_pool A⟩)

include h in
theorem nat : letter L j A ∈ ZFSet.omega :=
  (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.pair A))).2

include h in
theorem eq {i W : ZFSet.{u}} (hl : ZFSet.pair (ZFSet.pair i W) (letter L j A) ∈ L) :
    i = zfNat j ∧ W = pack pos A :=
  ZFSet.pair_inj.mp (h.inj.2 _ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hl)).1 _
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, pack_pool A⟩) _ (h.nat A) hl (h.pair A))

include h in
theorem inj_letter {j' : ℕ} {A' : Finset (Col j')} (he : letter L j A = letter L j' A') :
    j = j' := by
  have hh := h.pair A
  rw [he] at hh
  exact PartitionForcing.zfNat_injective (h.eq A' hh).1

end Letters

namespace Data

variable (h : Data V L x Y)

include h in
theorem read {p : Col j}
    (hp : ∀ a, ZFSet.pair α (ZFSet.pair (zfNat j) a) ∈ x ↔ a = pos p)
    (A : Finset (Col j)) : Right L x Y α (letter L j A) ↔ (p ∈ A ↔ α ∈ Y) := by
  constructor
  · rintro ⟨i, _, W, _, hl, a, _, ha, he⟩
    obtain ⟨rfl, rfl⟩ := h.letters.eq A hl
    obtain rfl := (hp a).mp ha
    rwa [mem_pack_iff pos_inj] at he
  · intro he
    exact ⟨_, zfNat_mem_omega j, _, pack_pool A, h.letters.pair A, _, pos_omega p,
      (hp _).mpr rfl, (mem_pack_iff pos_inj).trans he⟩

include h in
theorem mask_def : Definable2 V (Mask L x Y) := by
  have hL := h.letters.mem
  have hx := h.family.mem
  have hY := h.target
  have hω := omega_mem (M := V)
  have hp := pool_mem hω
  unfold Mask Right
  zfdef

end Data

end TopologyByExample.Forcing.CaptureSmall
