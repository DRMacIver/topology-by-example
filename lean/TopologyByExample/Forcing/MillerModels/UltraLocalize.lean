/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Localize
public import TopologyByExample.Forcing.PPoint.Basic
import Mathlib.Data.Set.Finite.Powerset

/-!
# The Laver property modulo an ultrafilter

Let `M ⊆ V ⊆ W` be models and let `U` be an ultrafilter of `M`. The extension `W` has the Laver
property over `V` modulo `U` if every function of `W` below a relation of `V` with finite sections
is contained in a relation of `V` whose sections are as small as a given width of `M` allows, for
all numbers in some member of `U`. This property is transitive.

The proofs adapt those for the Laver property in
`TopologyByExample.Forcing.ProperPreservation.Localize`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {U X F T A : ZFSet.{u}}

/-- The relation `S` in `V` has at most `c n` elements in the section at each `n` in a member
of `U`. -/
structure SlimMod (U : ZFSet.{u}) (V : Set ZFSet.{u}) (X : ZFSet.{u}) (c : ℕ → ℕ)
    (S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  sub : S ⊆ ZFSet.prod ZFSet.omega X
  bound : ∃ A ∈ U, ∀ n, zfNat n ∈ A → (slice S n).encard ≤ c n

omit [TransitiveModel V] in
theorem SlimMod.mono {c d : ℕ → ℕ} (h : SlimMod U V X c T) (hcd : ∀ n, c n ≤ d n) :
    SlimMod U V X d T :=
  ⟨h.mem, h.sub, h.bound.imp fun _ h ↦
    ⟨h.1, fun n hn ↦ (h.2 n hn).trans (Nat.cast_le.mpr (hcd n))⟩⟩

/-- The Laver property of `W` over `V` modulo `U`, for widths in `M`. -/
@[expose] def LocalizesMod (U : ZFSet.{u}) (M V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → (∀ n, (slice F n).Finite) →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, SlimMod U V X c S ∧ f ⊆ S

omit [TransitiveModel M] [TransitiveModel V] in
/-- An extension without new functions on the natural numbers has the property. -/
theorem LocalizesMod.of_no_new (hU : ∃ A, A ∈ U)
    (h : ∀ X ∈ M, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ∈ V) : LocalizesMod U M V W := by
  intro c γ _ _ h1 X hX _ _ _ _ f hf hfun _
  obtain ⟨A, hA⟩ := hU
  refine ⟨f, ⟨h X hX f hf hfun, hfun.1, A, hA, fun n _ ↦ ?_⟩, fun _ h ↦ h⟩
  have : slice f n ⊆ {apply f (zfNat n)} := fun x hx ↦
    (apply_eq_of_mem (isFunction_of_isFunc hfun) hx).symm
  refine (Set.encard_le_encard this).trans ?_
  rw [Set.encard_singleton]
  exact_mod_cast h1 n

omit [TransitiveModel M] [TransitiveModel V] in
theorem LocalizesMod.refl (hU : ∃ A, A ∈ U) : LocalizesMod U M V V :=
  .of_no_new hU fun _ _ _ hf _ ↦ hf

/-- A sequence of sets below finite sets of `V`, which are small on a member of `U`, is covered by
a relation of `V` which is small on a member of `U`. -/
theorem LocalizesMod.cover [TransitiveModel W] (hu : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) (hUM : U ∈ M)
    (hMV : M ⊆ V) (hVW : V ⊆ W) (hs : LocalizesMod U M V W)
    {d e : ℕ → ℕ} {δ ε : ZFSet.{u}} (hd : Width M d δ) (he : Width M e ε) (heg : Grows e)
    (he1 : ∀ n, 1 ≤ e n) (hX : X ∈ M) (hF : F ∈ V) (hFin : ∀ n, (slice F n).Finite)
    (hT : SlimMod U W X d T) (hTF : T ⊆ F) :
    ∃ S, SlimMod U V X (fun n ↦ d n * e n) S ∧ T ⊆ S := by
  have hTm := hT.mem
  obtain ⟨A, hA, hTA⟩ := hT.bound
  have hAV : A ∈ V := hMV (trans hUM hA)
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
  have hTfin (n : ℕ) : (slice T n).Finite := (hFin n).subset (slice_mono hTF n)
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ T) X
  have hsl (n : ℕ) : sl (zfNat n) ∈ Y := by
    have hf : {x | x ∈ sl (zfNat n)}.Finite := by
      rw [← slice_eq_sep hT.sub]
      exact hTfin n
    obtain ⟨A, hA, h⟩ := finite_mem (V := M) hf
      (fun x hx ↦ trans hX (ZFSet.mem_sep.mp hx).1)
    obtain rfl : A = sl (zfNat n) := ZFSet.ext h
    exact (mem_powersetIn hX).mpr ⟨hA, ZFSet.sep_subset⟩
  let f := ZFSet.pairSep (fun n y ↦ ∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ T) ZFSet.omega Y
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
    exact hF'i.mpr ⟨hn, hy, fun x hx ↦ hTF (ZFSet.mem_sep.mp hx).2⟩
  obtain ⟨S, hS, hfS⟩ := hs e ε he heg he1 Y hY F' hF' hF's hF'n f hfm hff hfF
  have hSm := hS.mem
  obtain ⟨B, hB, hSB⟩ := hS.bound
  let R := fun n x ↦ n ∉ A ∨ ∃ y ∈ Y, ZFSet.pair n y ∈ S ∧ x ∈ y ∧
    ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ ∧ HasInjectionIn V y a
  let S' := ZFSet.pairSep R ZFSet.omega X
  have hS'm : S' ∈ V := pairSep_mem (by unfold R; zfdef [hi]) omega_mem hXV
  have hS' {n x} : ZFSet.pair n x ∈ S' ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ R n x := by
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
  refine ⟨S', ⟨hS'm, fun z hz ↦ ?_, A ∩ B, hu A hA B hB, fun n hn ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨hnA, hnB⟩ := ZFSet.mem_inter.mp hn
    have hfin : (slice S n).Finite :=
      Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hSB n hnB))
    classical
    let K := hfin.toFinset.filter fun y ↦ y ∈ Y ∧ size y ≤ d n
    have hsub : slice S' n ⊆ ⋃ y ∈ K, {x | x ∈ y} := by
      intro x hx
      obtain ⟨-, -, h⟩ := hS'.mp hx
      obtain ⟨y, hy, hyS, hxy, a, -, ha, hya⟩ := h.resolve_left fun h ↦ h hnA
      obtain rfl := hd.eq ha
      exact Set.mem_biUnion (x := y) (by
        simp only [K, Finset.coe_filter, Set.Finite.mem_toFinset]
        exact ⟨hyS, hy, (hsz hy _).mp hya⟩) hxy
    have hcard : (K.card : ℕ∞) ≤ e n := by
      refine le_trans ?_ (hSB n hnB)
      rw [← Set.encard_coe_eq_coe_finsetCard]
      exact Set.encard_le_encard fun y hy ↦ by
        exact hfin.mem_toFinset.mp (Finset.mem_filter.mp hy).1
    refine (Set.encard_le_encard hsub).trans ?_
    have hbd : (⋃ y ∈ K, {x | x ∈ y}).encard ≤ K.card * d n :=
      encard_biUnion_le K _ fun y hy ↦ (Finset.mem_filter.mp hy).2.2
    refine hbd.trans ?_
    rw [Nat.cast_mul, mul_comm]
    exact mul_le_mul_right hcard _
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hT.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine hS'.mpr ⟨hn, hx, or_iff_not_imp_left.mpr fun hnA ↦ ?_⟩
    refine ⟨_, hsl n, hfS (hmem.mpr ⟨hn, hsl n, rfl⟩),
      ZFSet.mem_sep.mpr ⟨hx, hz⟩, _, zfNat_mem_omega _, hd.val n, (hsz (hsl n) _).mpr ?_⟩
    rw [size, ← slice_eq_sep hT.sub]
    exact hTA n (not_not.mp hnA)

/-- The Laver property modulo an ultrafilter is transitive. -/
theorem LocalizesMod.trans {W' : Set ZFSet.{u}} [TransitiveModel W]
    (hu : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) (hUM : U ∈ M) (hMV : M ⊆ V) (hVW : V ⊆ W)
    (h₁ : LocalizesMod U M V W) (h₂ : LocalizesMod U M W W') : LocalizesMod U M V W' := by
  intro c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  obtain ⟨r, ρ, hr, hrg, hr1, hrc⟩ := hc.exists_root hg h1
  obtain ⟨T, hT, hfT⟩ := h₂ r ρ hr hrg hr1 X hX F (hVW hF) hFX hFin f hf hfun hfF
  have hTF : SlimMod U W X r (T ∩ F) := ⟨inter_mem hT.mem (hVW hF),
    fun z hz ↦ hT.sub (ZFSet.mem_inter.mp hz).1, hT.bound.imp fun A h ↦ ⟨h.1, fun n hn ↦
      (Set.encard_le_encard (slice_mono (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) n)).trans
        (h.2 n hn)⟩⟩
  obtain ⟨S, hS, hTS⟩ := h₁.cover hu hUM hMV hVW hr hr hrg hr1 hX hF hFin hTF
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨S, hS.mono fun n ↦ (Nat.le_trans ?_ (hrc n)), fun _ h ↦
    hTS (ZFSet.mem_inter.mpr ⟨hfT h, hfF h⟩)⟩
  rw [← pow_two]
  exact Nat.pow_le_pow_right (hr1 n) (by decide)

end TopologyByExample.Forcing.UltraLaver
