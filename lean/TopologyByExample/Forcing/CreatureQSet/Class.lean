/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Localize
import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Finite.Powerset

/-!
# Localization for a class of widths

An extension has the Laver property if all functions below a given bound are captured by slaloms
of each width tending to infinity. Forcings with finitely branching trees often have this property
only for bounds which grow slowly in comparison with the widths. So we consider a class of bounds,
closed under exponentiation, and a class of widths, closed under fourth roots. As for the Laver
property, the corresponding localization property is transitive, and it extends from functions to
sequences of small sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {X F U f : ZFSet.{u}}

/-- A class of widths, closed under fourth roots. -/
structure WidthClass (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The function is a width. -/
  Wide : (ℕ → ℕ) → Prop
  root : ∀ {e : ℕ → ℕ} {γ : ZFSet.{u}}, Width M e γ → Grows e → (∀ n, 1 ≤ e n) → Wide e →
    ∃ r ρ, Width M r ρ ∧ Grows r ∧ (∀ n, 1 ≤ r n) ∧ Wide r ∧ ∀ n, r n ^ 4 ≤ e n

variable {𝒲 : WidthClass M} {𝓑 : (ℕ → ℕ) → Prop}

/-- The numbers of elements of the sections of `F` are bounded by a function in the class. -/
@[expose] def BoundedIn (𝓑 : (ℕ → ℕ) → Prop) (F : ZFSet.{u}) : Prop :=
  ∃ b, 𝓑 b ∧ ∀ n, (slice F n).encard ≤ b n

/-- Functions of `W` with values in the sections of a relation of `V` bounded in the class `𝓑` are
captured by slaloms of `V` of every width of `M` in the class `𝒲`. -/
@[expose] def LocalizesIn (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) (V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲.Wide c →
    ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → BoundedIn 𝓑 F →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S

omit [TransitiveModel V] in
/-- The Laver property gives localization for all classes. -/
theorem _root_.TopologyByExample.Forcing.ProperPreservation.Localizes.localizesIn
    (h : Localizes M V W) (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) : LocalizesIn 𝒲 𝓑 V W := by
  intro c γ hc hg h1 _ X hX F hF hFX hFb f hf hfun hfF
  obtain ⟨b, -, hb⟩ := hFb
  exact h c γ hc hg h1 X hX F hF hFX (fun n ↦ Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb n))) f hf hfun hfF

omit [TransitiveModel V] in
/-- A model localizes its own functions. -/
theorem LocalizesIn.refl : LocalizesIn 𝒲 𝓑 V V := Localizes.refl.localizesIn 𝒲 𝓑

omit [TransitiveModel V] in
/-- Localization for a class of bounds gives it for every smaller class. -/
theorem LocalizesIn.mono {𝓑' : (ℕ → ℕ) → Prop} (h : LocalizesIn 𝒲 𝓑 V W) (hb : ∀ b, 𝓑' b → 𝓑 b) :
    LocalizesIn 𝒲 𝓑' V W := fun c γ hc hg h1 hw X hX F hF hFX ⟨b, hb', hFb⟩ ↦
  h c γ hc hg h1 hw X hX F hF hFX ⟨b, hb b hb', hFb⟩

/-- A sequence of small sets below a bounded relation of `V` is covered by a slalom of `V`. -/
theorem LocalizesIn.cover [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W) (hs : LocalizesIn 𝒲 𝓑 V W)
    {d e : ℕ → ℕ} {δ ε : ZFSet.{u}} (hd : Width M d δ) (he : Width M e ε) (heg : Grows e)
    (he1 : ∀ n, 1 ≤ e n) (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n)
    (hew : 𝒲.Wide e) (hX : X ∈ M) (hF : F ∈ V) (hFb : BoundedIn 𝓑 F)
    (hU : Slim W X d U) (hUF : U ⊆ F) :
    ∃ T, Slim V X (fun n ↦ d n * e n) T ∧ U ⊆ T := by
  have hUm := hU.mem
  obtain ⟨b, hb, hFn⟩ := hFb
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
  have hF'n (n : ℕ) : (slice F' n).encard ≤ (2 ^ b n : ℕ) := by
    have hi : Set.InjOn (fun y : ZFSet.{u} ↦ {x | x ∈ y}) (slice F' n) :=
      fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
    have hs : (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' slice F' n ⊆ 𝒫 slice F n := by
      rintro _ ⟨y, hy, rfl⟩
      exact Set.mem_powerset fun x hx ↦ (hF'i.mp hy).2.2 x hx
    rw [← hi.encard_image]
    refine (Set.encard_le_encard hs).trans ?_
    have hfin : (slice F n).Finite :=
      Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hFn n))
    have hle : (slice F n).ncard ≤ b n := by
      have h := hFn n
      rw [← hfin.cast_ncard_eq] at h
      exact_mod_cast h
    rw [← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
    exact_mod_cast Nat.pow_le_pow_right (by decide) hle
  have hfF : f ⊆ F' := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨-, -, rfl⟩ := hmem.mp hz
    exact hF'i.mpr ⟨hn, hy, fun x hx ↦ hUF (ZFSet.mem_sep.mp hx).2⟩
  obtain ⟨S, hS, hfS⟩ := hs e ε he heg he1 hew Y hY F' hF' hF's
    ⟨_, hpow b hb, hF'n⟩ f hfm hff hfF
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

/-- The localization property for a class is transitive. -/
theorem LocalizesIn.trans {W' : Set ZFSet.{u}} [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W)
    (hpow : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n)
    (h₁ : LocalizesIn 𝒲 𝓑 V W) (h₂ : LocalizesIn 𝒲 𝓑 W W') : LocalizesIn 𝒲 𝓑 V W' := by
  intro c γ hc hg h1 hcw X hX F hF hFX hFin f hf hfun hfF
  obtain ⟨r, ρ, hr, hrg, hr1, hrw, hrc⟩ := 𝒲.root hc hg h1 hcw
  obtain ⟨U, hU, hfU⟩ := h₂ r ρ hr hrg hr1 hrw X hX F (hVW hF) hFX hFin f hf hfun hfF
  have hUF : Slim W X r (U ∩ F) := ⟨inter_mem hU.mem (hVW hF),
    fun z hz ↦ hU.sub (ZFSet.mem_inter.mp hz).1, fun n ↦
      (Set.encard_le_encard (slice_mono (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) n)).trans
        (hU.bound n)⟩
  obtain ⟨T, hT, hUT⟩ := h₁.cover hMV hVW hr hr hrg hr1 hpow hrw hX hF hFin hUF
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨T, hT.mono fun n ↦ (Nat.le_trans ?_ (hrc n)), fun _ h ↦
    hUT (ZFSet.mem_inter.mpr ⟨hfU h, hfF h⟩)⟩
  rw [← pow_two]
  exact Nat.pow_le_pow_right (hr1 n) (by decide)

end TopologyByExample.Forcing.CreatureQSet
