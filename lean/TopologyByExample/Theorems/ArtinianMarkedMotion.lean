/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitMotion
public import TopologyByExample.Theorems.ArtinianMarkedBounded
public import TopologyByExample.Theorems.ArtinianMarkedLayers
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import Mathlib.Tactic.NormNum

/-!
# Moving singleton fibres over an infinite Artinian space

The points retained as singleton fibres may be infinite. A single
homeomorphism moving them all suffices to ensure that the total
space fails the homeomorphism fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


/-- Information about a subset of marked points of a quotient. -/
structure Marks (P : X → Prop) (A B H D C : Prop) : Prop where
  /-- At least one nonsingleton fibre. -/
  omitted : ∃ x, ¬ P x
  /-- A nonidentity motion of the marked points with no marked fixed point. -/
  move : ∃ e : X ≃ₜ X, e ≠ Homeomorph.refl X ∧
    (∀ x, P (e x) ↔ P x) ∧ ∀ x, P x → e x ≠ x
  /-- If a marked isolated point exists we can choose a nonclosed one. -/
  high : ∃ x : X, IsOpen ({x} : Set X) ∧ ¬ IsClosed ({x} : Set X) ∧ (A → P x)
  /-- Isolated point test. -/
  opens : ∀ x : X, IsOpen ({x} : Set X) → P x → A
  /-- Closed point test. -/
  closed : (∃ x : X, IsClosed ({x} : Set X) ∧ P x) ↔ B
  /-- Separation of marked closed points. -/
  cwh : (∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → P y →
    IsClosed ({z} : Set X) → P z → y = z) ↔ H
  /-- Whether all closed points are marked. -/
  kernel : (∀ x : X, IsClosed ({x} : Set X) → P x) ↔ D
  /-- Existence of a marked cut point. -/
  cuts : (PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ P x) ↔ C

/-- Every point has an unmarked specialisation. -/
@[expose] def Escapes (P : X → Prop) : Prop := ∀ x, ∃ y, x ⤳ y ∧ ¬ P y

/-- A countable cone of marked points that cannot be separated from a
disjoint cone by open sets. -/
@[expose] def Conflict (P : X → Prop) : Prop :=
  ∃ x y z : X, x ⤳ y ∧ x ⤳ z ∧ (closure {y}).Countable ∧
    (∀ a, y ⤳ a → P a) ∧ ¬∃ w, y ⤳ w ∧ z ⤳ w

/-- An infinite order symmetry preserving the marking. -/
@[expose] def Nonperiodic (P : X → Prop) : Prop :=
  ∃ e : X ≃ₜ X, (∀ x, P (e x) ↔ P x) ∧ ¬∃ n : ℕ, 0 < n ∧ (e : X → X)^[n] = id

/-- Properties of the space with a uniform size away from the marks. -/
structure Outcome (P : X → Prop) (Y : Type u) [TopologicalSpace Y]
    (κ : Cardinal.{u}) (A B H D C : Prop) : Prop where
  /-- Prescribed quotient. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- Failure of T₀. -/
  not_t0 : ¬ T0Space Y
  /-- Exact size. -/
  size : #Y = max #X κ
  /-- Infinitely many opens. -/
  opens : ¬Finite (Opens Y)
  /-- Countable basis. -/
  second : SecondCountableTopology Y ↔ Countable X
  /-- Weight bounded by the continuum. -/
  weight : WeightAtMostContinuum Y ↔ #X ≤ 𝔠
  /-- Local finiteness. -/
  locallyFinite : LocallyFiniteSpace Y ↔ LocallyFiniteSpace X ∧ κ < ℵ₀
  /-- Local countability. -/
  locallyCountable : LocallyCountableSpace Y ↔ LocallyCountableSpace X ∧ κ ≤ ℵ₀
  /-- Isolated point. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- Closed point. -/
  closed : HasClosedPoint Y ↔ B
  /-- Collectionwise Hausdorffness. -/
  cwh : CollectionwiseHausdorffSpace Y ↔ H
  /-- D-space. -/
  kernel : VanDouwenDSpace Y ↔ D ∧ VanDouwenDSpace X
  /-- Existence of a cut point. -/
  cuts : HasCutPoint Y ↔ C
  /-- Local injective path connectedness. -/
  paths : LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬A
  /-- Countable fibres preserve pseudonormality. -/
  pseudo : κ ≤ ℵ₀ → (PseudonormalSpace Y ↔ PseudonormalSpace X)
  /-- Pseudonormality is inherited. -/
  inherited : PseudonormalSpace X → PseudonormalSpace Y
  /-- No nonempty countable closed sets survive. -/
  escape : ℵ₀ < κ → Escapes P → PseudonormalSpace Y
  /-- A countable marked cone witnessing failure. -/
  conflict : Conflict P → ¬PseudonormalSpace Y
  /-- No trivial point stabiliser. -/
  stabilizers : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y
  /-- A fixed-point-free homeomorphism. -/
  moving : ¬HomeomorphismFixedPointProperty Y
  /-- Commutativity for controlled doubletons. -/
  abelian : AbelianHomeomorphismGroup Y ↔ κ = 2
  /-- When there are only finitely many unmarked points. -/
  finite : κ < ℵ₀ → {x | ¬ P x}.Finite → FiniteHomeomorphismGroup X →
    FiniteHomeomorphismGroup Y
  /-- When infinitely many points are unmarked. -/
  uncountable : {x | ¬ P x}.Infinite → ¬ CountableHomeomorphismGroup Y
  /-- Periodicity with bounded finite fibres. -/
  torsion : κ < ℵ₀ → TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y
  /-- Nonperiodicity from an infinite fibre or an infinite order symmetry. -/
  nontorsion : ℵ₀ ≤ κ ∨ Nonperiodic P → ¬ TorsionHomeomorphismGroup Y

variable [T0Space X] [ArtinianSpace X] [Infinite X]

/-- Give all omitted points a common fibre size while keeping the motion. -/
theorem Marks.realize (f : Marks P A B H D C) {κ : Cardinal.{u}} (hk : 1 < κ)
    (hc : κ = 2 → MarkedFibres.Controlled P) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Outcome P Y κ A B H D C := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨Y, t, p, m, h, hs, hr, hb⟩ := with_marks P hk
  obtain ⟨u, hu⟩ := f.omitted
  have hn := mt (hs u).mp hu
  have hu' := hr u hn
  have ht : ¬T0Space Y := fun hy ↦ hn (h.t0_iff.mp hy u)
  have keep (e : X ≃ₜ X) (he : ∀ x, m x = m (e x)) (x : X) : P (e x) ↔ P x := by
    rw [← hs, ← hs, ← he]
  have lift (e : X ≃ₜ X) (he : ∀ x, P (e x) ↔ P x) (x : X) : m x = m (e x) := by
    have k := ((hs _).trans (he x)).trans (hs x).symm
    by_cases hx : m x = 1
    · exact hx.trans (k.mpr hx).symm
    exact (hr _ hx).trans (hr _ (mt k.mp hx)).symm
  have omit_eq : {x | m x ≠ 1} = {x | ¬ P x} := by ext; simp [hs]
  obtain ⟨a, ha, hna, hA⟩ := f.high
  obtain ⟨e, he, hp, hm⟩ := f.move
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, ht, ?_, ?_, h.second_iff, h.weight_iff,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, fun hl ↦ pseudo_countable h (fun x ↦ (hb x).trans hl),
    pseudo_of_quotient h, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact le_antisymm ((h.cardinality_le ((aleph0_le_mk X).trans (le_max_left _ _))).mpr
      ⟨le_max_left _ _, fun x ↦ (hb x).trans (le_max_right _ _)⟩)
      (max_le (mk_le_of_surjective h.surjective) (hu'.symm.trans_le (h.fibre_le u)))
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · rw [h.locallyFinite_iff]
    exact and_congr_right fun _ ↦ ⟨fun hh ↦ hu'.symm.trans_lt (hh u),
      fun hh x ↦ (hb x).trans_lt hh⟩
  · rw [h.locallyCountable_iff]
    exact and_congr_right fun _ ↦ ⟨fun hh ↦ hu'.symm.trans_le (hh u),
      fun hh x ↦ (hb x).trans hh⟩
  · rw [h.endpoints.1]
    exact ⟨fun ⟨z, hz, k⟩ ↦ f.opens z hz ((hs z).mp k),
      fun h' ↦ ⟨a, ha, (hs _).mpr (hA h')⟩⟩
  · simpa only [h.endpoints.2, hs] using f.closed
  · simpa only [h.collectionwiseHausdorff_iff, hs] using f.cwh
  · have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
      ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
    rw [h.dSpace_iff, i.dSpace_iff, ← f.kernel]
    constructor
    · intro hd
      refine ⟨fun x hx ↦ ?_, fun y ↦ ?_⟩
      · obtain ⟨z, hxz, _, hz⟩ := hd x
        obtain rfl : z = x := hxz.mem_closed hx (mem_singleton _)
        exact (hs _).mp hz
      obtain ⟨z, hyz, hz, -⟩ := hd y
      exact ⟨z, hyz, hz, rfl⟩
    rintro ⟨hD, hd⟩ x
    obtain ⟨z, hxz, hz, -⟩ := hd x
    exact ⟨z, hxz, hz, (hs _).mpr (hD z hz)⟩
  · simpa only [h.cut_iff, hs] using f.cuts
  · exact InfiniteBase.paths h ha hna
      (fun hA' ↦ ((hs _).mpr (hA hA')).trans_le Cardinal.one_lt_two.le) (hb a)
      fun hA' x hx ↦ hr _ (fun k ↦ hA' (f.opens x hx ((hs x).mp k)))
  · intro hl hf
    apply h.pseudonormal_iff.mpr
    intro x y z _ _ _ hy
    obtain ⟨w, hyw, hw⟩ := hf y
    exact False.elim (hl.not_ge ((hr _ (mt (hs w).mp hw)).symm.trans_le (hy w hyw)))
  · rintro ⟨x, y, z, hxy, hxz, hy, hw, hne⟩ hps
    exact hne (h.pseudonormal_iff.mp hps x y z hxy hxz hy
      fun w hyw ↦ ((hs w).mpr (hw w hyw)).trans_le one_le_aleph0)
  · by_contra hn'
    exact he (((h.trivial_stabilizer_iff ht).mp hn').1 e (lift e hp))
  · intro hf
    obtain ⟨x, hx, hx'⟩ := h.hfpp_iff.mp hf e (lift e hp)
    exact hm x ((hs x).mp hx') hx
  · rw [h.abelian_iff]
    constructor
    · exact fun h' ↦ hu'.symm.trans (h'.2 u hn).1
    intro hk'
    exact ⟨fun e d he hd ↦ (hc hk').1 e d (keep e he) (keep d hd),
      fun x hx ↦ ⟨(hr x hx).trans hk', fun e he ↦
        (hc hk').2 e (keep e he) x (mt (hs x).mpr hx)⟩⟩
  · intro hl hf _
    exact group_finite h (omit_eq.symm ▸ hf) fun x ↦ (hb x).trans_lt hl
  · intro hin _
    exact hin (omit_eq ▸ finite_exceptions h)
  · intro hl _
    exact bounded_torsion h fun x ↦ (hb x).trans_eq (cast_toNat_of_lt_aleph0 hl).symm
  rintro (hl | ⟨d, hd, hd'⟩) hy
  · exact (h.infinite_actions (hl.trans_eq hu'.symm)).2 hy
  obtain ⟨g, hg, -⟩ := h.lift d (lift d hd)
  have sem : Semiconj p (g : Y → Y) (d : X → X) := hg
  obtain ⟨n, hn, hid⟩ := hy.out g
  refine hd' ⟨n, hn, funext fun x ↦ ?_⟩
  obtain ⟨y, rfl⟩ := h.surjective x
  rw [← sem.iterate_right, hid]
  rfl

end TopologyByExample.MarkedFibres.Moving
