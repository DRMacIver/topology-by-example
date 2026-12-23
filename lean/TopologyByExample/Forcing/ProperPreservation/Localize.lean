/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
import Mathlib.Data.Set.Finite.Powerset

/-!
# The Laver property between transitive models

Let `M ⊆ V ⊆ W` be transitive models. The extension `W` of `V` has the Laver property when every
function of `W` on the natural numbers whose values lie in given finite sets of `V` is captured by
a slalom of `V`, whose widths form a sequence tending to infinity given in advance. Here the
widths and the set containing all values are taken from `M`. The property is transitive, and it
extends from functions to sequences of small finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {X F U f : ZFSet.{u}}

/-- Functions of `W` with values in the finite sections of a relation of `V` are captured by
slaloms of `V` of any width in `M` tending to infinity. -/
@[expose] def Localizes (M V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → (∀ n, (slice F n).Finite) →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S

omit [TransitiveModel M] [TransitiveModel V] in
/-- An extension without new functions on the natural numbers has the Laver property. -/
theorem Localizes.of_no_new (h : ∀ X ∈ M, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ∈ V) :
    Localizes M V W := by
  intro c γ _ _ h1 X hX _ _ _ _ f hf hfun _
  refine ⟨f, ⟨h X hX f hf hfun, hfun.1, fun n ↦ ?_⟩, fun _ h ↦ h⟩
  have : slice f n ⊆ {apply f (zfNat n)} := fun x hx ↦
    (apply_eq_of_mem (isFunction_of_isFunc hfun) hx).symm
  refine (Set.encard_le_encard this).trans ?_
  rw [Set.encard_singleton]
  exact_mod_cast h1 n

omit [TransitiveModel M] [TransitiveModel V] in
theorem Localizes.refl : Localizes M V V := .of_no_new fun _ _ _ hf _ ↦ hf

/-- Under the Laver property a sequence of small sets below finite sets of `V` is covered by a
slalom of `V`. -/
theorem Localizes.cover [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W) (hs : Localizes M V W)
    {d e : ℕ → ℕ} {δ ε : ZFSet.{u}} (hd : Width M d δ) (he : Width M e ε) (heg : Grows e)
    (he1 : ∀ n, 1 ≤ e n) (hX : X ∈ M) (hF : F ∈ V) (hFin : ∀ n, (slice F n).Finite)
    (hU : Slim W X d U) (hUF : U ⊆ F) :
    ∃ T, Slim V X (fun n ↦ d n * e n) T ∧ U ⊆ T := by
  have hUm := hU.mem
  have hδ := hMV hd.mem
  have hXV := hMV hX
  have hXW := hVW hXV
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  let Y := TransitiveModel.powersetIn M X
  have hY : Y ∈ M := powersetIn_mem hX
  have hYV := hMV hY
  have hYW := hVW hYV
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ U) X
  have hsl (n : ℕ) : sl (zfNat n) ∈ Y := by
    have hf : {x | x ∈ sl (zfNat n)}.Finite := by
      rw [← slice_eq_sep hU.sub]
      exact Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hU.bound n))
    obtain ⟨A, hA, h⟩ := finite_mem (V := M) hf
      (fun x hx ↦ trans hX (ZFSet.mem_sep.mp hx).1)
    obtain rfl : A = sl (zfNat n) := ZFSet.ext h
    exact (mem_powersetIn hX).mpr ⟨hA, ZFSet.sep_subset⟩
  let f := ZFSet.pairSep (fun n y ↦ ∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ U) ZFSet.omega Y
  have hfm : f ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  have hmem {n y} : ZFSet.pair n y ∈ f ↔ n ∈ ZFSet.omega ∧ y ∈ Y ∧ y = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hn, hy, ZFSet.ext fun x ↦ ?_⟩
      have hyX := ((mem_powersetIn hX).mp hy).2
      exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hyX hx, (h x (hyX hx)).mp hx⟩,
        fun hx ↦ (h x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
    · rintro ⟨hn, hy, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hy, rfl, fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
  have hff : ZFSet.IsFunc ZFSet.omega Y f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, hmem.mpr ⟨hn, hsl n, rfl⟩, fun y hy ↦ (hmem.mp hy).2.2⟩
  let F' := ZFSet.pairSep (fun n y ↦ ∀ x ∈ y, ZFSet.pair n x ∈ F) ZFSet.omega Y
  have hF' : F' ∈ V := pairSep_mem (by zfdef) omega_mem hYV
  have hF'i {n y} : ZFSet.pair n y ∈ F' ↔
      n ∈ ZFSet.omega ∧ y ∈ Y ∧ ∀ x ∈ y, ZFSet.pair n x ∈ F := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hy, h⟩
    · exact fun ⟨hn, hy, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hy, rfl, h⟩
  have hF's : F' ⊆ ZFSet.prod ZFSet.omega Y := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hF'n (n : ℕ) : (slice F' n).Finite :=
    (Set.Finite.powerset (hFin n)).of_injOn (f := fun y ↦ {x | x ∈ y})
      (fun y hy ↦ Set.mem_powerset fun x hx ↦ (hF'i.mp hy).2.2 x hx)
      fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  have hfF : f ⊆ F' := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨-, -, rfl⟩ := hmem.mp hz
    exact hF'i.mpr ⟨hn, hy, fun x hx ↦ hUF (ZFSet.mem_sep.mp hx).2⟩
  obtain ⟨S, hS, hfS⟩ := hs e ε he heg he1 Y hY F' hF' hF's hF'n f hfm hff hfF
  have hSm := hS.mem
  let R := fun n x ↦ ∃ y ∈ Y, ZFSet.pair n y ∈ S ∧ x ∈ y ∧
    ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ ∧ HasInjectionIn V y a
  let T := ZFSet.pairSep R ZFSet.omega X
  have hTm : T ∈ V := pairSep_mem (by unfold R; zfdef [hi]) omega_mem hXV
  have hT {n x} : ZFSet.pair n x ∈ T ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ R n x := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hy, h⟩
    · rintro ⟨hn, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hx, rfl, h⟩
  have hsz {y : ZFSet.{u}} (hy : y ∈ Y) (k : ℕ) :
      HasInjectionIn V y (zfNat k) ↔ size y ≤ k := by
    rw [hasInjectionIn_iff_size (trans hYV hy) (hV k) (size_zfNat k ▸ ENat.natCast_ne_top k),
      size_zfNat]
  refine ⟨T, ⟨hTm, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have hfin : (slice S n).Finite :=
      Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hS.bound n))
    classical
    let K := hfin.toFinset.filter fun y ↦ y ∈ Y ∧ size y ≤ d n
    have hsub : slice T n ⊆ ⋃ y ∈ K, {x | x ∈ y} := by
      intro x hx
      obtain ⟨-, -, y, hy, hyS, hxy, a, -, ha, hya⟩ := hT.mp hx
      obtain rfl := hd.eq ha
      exact Set.mem_biUnion (x := y) (by
        simp only [K, Finset.coe_filter, Set.Finite.mem_toFinset]
        exact ⟨hyS, hy, (hsz hy _).mp hya⟩) hxy
    have hcard : (K.card : ℕ∞) ≤ e n := by
      refine le_trans ?_ (hS.bound n)
      rw [← Set.encard_coe_eq_coe_finsetCard]
      exact Set.encard_le_encard fun y hy ↦ by
        exact hfin.mem_toFinset.mp (Finset.mem_filter.mp hy).1
    refine (Set.encard_le_encard hsub).trans ?_
    have hbd : (⋃ y ∈ K, {x | x ∈ y}).encard ≤ K.card * d n :=
      encard_biUnion_le K _ fun y hy ↦ (Finset.mem_filter.mp hy).2.2
    refine hbd.trans ?_
    rw [Nat.cast_mul, mul_comm]
    exact mul_le_mul_right hcard _
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hU.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine hT.mpr ⟨hn, hx, _, hsl n, hfS (hmem.mpr ⟨hn, hsl n, rfl⟩),
      ZFSet.mem_sep.mpr ⟨hx, hz⟩, _, zfNat_mem_omega _, hd.val n, (hsz (hsl n) _).mpr ?_⟩
    rw [size, ← slice_eq_sep hU.sub]
    exact hU.bound n

/-- The Laver property is transitive. -/
theorem Localizes.trans {W' : Set ZFSet.{u}} [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W)
    (h₁ : Localizes M V W) (h₂ : Localizes M W W') : Localizes M V W' := by
  intro c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  obtain ⟨r, ρ, hr, hrg, hr1, hrc⟩ := hc.exists_root hg h1
  obtain ⟨U, hU, hfU⟩ := h₂ r ρ hr hrg hr1 X hX F (hVW hF) hFX hFin f hf hfun hfF
  have hUF : Slim W X r (U ∩ F) := ⟨inter_mem hU.mem (hVW hF),
    fun z hz ↦ hU.sub (ZFSet.mem_inter.mp hz).1, fun n ↦
      (Set.encard_le_encard (slice_mono (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) n)).trans
        (hU.bound n)⟩
  obtain ⟨T, hT, hUT⟩ := h₁.cover hMV hVW hr hr hrg hr1 hX hF hFin hUF
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨T, hT.mono fun n ↦ (Nat.le_trans ?_ (hrc n)), fun _ h ↦
    hUT (ZFSet.mem_inter.mpr ⟨hfU h, hfF h⟩)⟩
  rw [← pow_two]
  exact Nat.pow_le_pow_right (hr1 n) (by decide)

end TopologyByExample.Forcing.ProperPreservation
