/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Covering.Iterate
import Mathlib.Data.Set.Finite.Powerset

/-!
# Size systems and classes of bounds

The slaloms whose widths belong to a class of functions closed under fourth roots form a size
system, and so do the sequences of finite sets. As bounds we consider all relations, and all
relations with finite sections.

## Main result

* `catches_iteration`: catching functions over the ground model passes to iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PartitionForcing

section Systems

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] {X S γ : ZFSet.{u}} {c : ℕ → ℕ}

omit [TransitiveModel M] in
/-- A width allows the numbers up to its value. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Width.allows (h : Width M c γ) {n a : ℕ} :
    Allows γ n a ↔ a ≤ c n :=
  ⟨fun ⟨_, hab, hb⟩ ↦ hab.trans_eq (zfNat_injective (h.eq hb)), fun h' ↦ ⟨_, h', h.val n⟩⟩

omit [TransitiveModel M] in
/-- The relations with sections of sizes allowed by a width are the slaloms of this width. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Width.sized (h : Width M c γ) :
    Sized V γ X S ↔ Slim V X c S :=
  ⟨fun h' ↦ ⟨h'.mem, h'.sub, fun n ↦ (h'.bound n).elim fun _ hb ↦
    hb.2.trans (by exact_mod_cast h.allows.mp hb.1)⟩,
    fun h' ↦ ⟨h'.mem, h'.sub, fun n ↦ ⟨c n, h.allows.mpr le_rfl, h'.bound n⟩⟩⟩

/-- Slaloms whose widths belong to a class of functions closed under fourth roots. -/
@[expose] def SizeSystem.ofWidths (𝒲 : (ℕ → ℕ) → Prop) (hroot : ∀ {c : ℕ → ℕ} {γ : ZFSet.{u}},
    Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲 c → ∃ r ρ, Width M r ρ ∧ Grows r ∧
      (∀ n, 1 ≤ r n) ∧ 𝒲 r ∧ ∀ n, r n ^ 4 ≤ c n) : SizeSystem M where
  Wide γ := ∃ c, Width M c γ ∧ Grows c ∧ (∀ n, 1 ≤ c n) ∧ 𝒲 c
  mem := fun ⟨_, h, _⟩ ↦ h.mem
  one := fun ⟨_, h, _, h1, _⟩ n ↦ h.allows.mpr (h1 n)
  root := fun ⟨c, h, hg, h1, hw⟩ ↦ by
    obtain ⟨r, ρ, hr, hrg, hr1, hrw, hrc⟩ := hroot h hg h1 hw
    obtain ⟨δ, hδ⟩ := hr.mul hr
    obtain ⟨σ, hσ⟩ := hδ.mul hr
    refine ⟨r, ρ, ρ, δ, σ, hr, hrg, ⟨r, hr, hrg, hr1, hrw⟩, hδ.mem, hσ.mem, ?_⟩
    simp only [h.allows, hr.allows, hδ.allows, hσ.allows]
    refine ⟨fun n b hb ↦ Nat.mul_le_mul_left _ hb, fun n a b ha hb ↦
      (Nat.mul_le_mul ha hb).trans_eq (Nat.mul_comm _ _), fun n a b ha hb ↦ ?_,
        fun n a b ha hb ↦ ?_⟩
    · refine (Nat.add_le_add ha (Nat.mul_le_mul_left _ hb)).trans (le_trans ?_ (hrc n))
      obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hr1 n)
      rw [hm, Nat.add_sub_cancel]
      nlinarith [Nat.zero_le m, Nat.zero_le (m*m), Nat.zero_le (m*m*m)]
    · exact (Nat.mul_le_mul ha hb).trans ((pow_two (r n)).symm.trans_le
        ((Nat.pow_le_pow_right (hr1 n) (by decide)).trans (hrc n)))

/-- Catching functions by slaloms whose widths belong to a class. -/
theorem catches_ofWidths {𝒲 : (ℕ → ℕ) → Prop} {hroot} {𝓕 : ZFSet.{u} → Prop} :
    Catches (.ofWidths (M := M) 𝒲 hroot) 𝓕 V W ↔
    ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲 c →
      ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → 𝓕 F →
        ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S := by
  constructor
  · intro h c γ hc hg h1 hw X hX F hF hFX hFb f hf hfun hfF
    obtain ⟨S, hS, hfS⟩ := h γ ⟨c, hc, hg, h1, hw⟩ X hX F hF hFX hFb f hf hfun hfF
    exact ⟨S, hc.sized.mp hS, hfS⟩
  · rintro h γ ⟨c, hc, hg, h1, hw⟩ X hX F hF hFX hFb f hf hfun hfF
    obtain ⟨S, hS, hfS⟩ := h c γ hc hg h1 hw X hX F hF hFX hFb f hf hfun hfF
    exact ⟨S, hc.sized.mpr hS, hfS⟩

/-- Slaloms of all widths. -/
@[expose] def allWidths (M : Set ZFSet.{u}) [TransitiveModel M] : SizeSystem M :=
  .ofWidths (fun _ ↦ True) fun h hg h1 _ ↦ by
    obtain ⟨r, ρ, hr, hrg, hr1, hrc⟩ := h.exists_root hg h1
    exact ⟨r, ρ, hr, hrg, hr1, trivial, hrc⟩

/-- Sequences of finite sets. -/
@[expose] def finiteSets (M : Set ZFSet.{u}) [TransitiveModel M] : SizeSystem M where
  Wide γ := γ = ZFSet.prod ZFSet.omega ZFSet.omega
  mem h := h ▸ prod_mem omega_mem omega_mem
  one h n := h ▸ ⟨1, le_rfl, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩
  root h := by
    obtain ⟨ε, hε⟩ : ∃ ε, Width M (fun n ↦ n + 1) ε :=
      exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
        ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
    have hp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M := prod_mem omega_mem omega_mem
    have ha (n a) : Allows (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) n a :=
      ⟨a, le_rfl, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩
    exact ⟨_, ε, _, _, _, hε, fun k ↦ ⟨k, fun n hn ↦ show k ≤ n + 1 by omega⟩, rfl, hp, hp,
      fun _ _ _ ↦ ha _ _, fun _ _ _ _ _ ↦ ha _ _, fun _ _ _ _ _ ↦ h ▸ ha _ _,
      fun _ _ _ _ _ ↦ h ▸ ha _ _⟩

/-- A section of `subsections M X F` consists of subsets of a section of `F`. -/
theorem slice_subsections (F : ZFSet.{u}) (n : ℕ) :
    Set.InjOn (fun y : ZFSet.{u} ↦ {x | x ∈ y}) (slice (subsections M X F) n) ∧
      (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' slice (subsections M X F) n ⊆ 𝒫 slice F n := by
  refine ⟨fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he), ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact Set.mem_powerset fun x hx ↦ (mem_subsections.mp hy).2.2 x hx

/-- The relation `subsections M X F` has finite sections if `F` has. -/
theorem finite_subsections {F : ZFSet.{u}} (h : ∀ n, (slice F n).Finite) (n : ℕ) :
    (slice (subsections M X F) n).Finite :=
  .of_finite_image ((h n).powerset.subset (slice_subsections F n).2) (slice_subsections F n).1

end Systems

variable {M : CTM.{u}}

/-- No restriction on the bounding relations. -/
@[expose] def noBound (R : ForcingPoset M.carrier) : BoundSystem R where
  Bound _ _ := True
  subsections _ _ := trivial
  name {G X F} hG hX hF hFX _ := by
    have h1 := R.one_mem
    refine ⟨ZFSet.prod ZFSet.omega (ZFSet.prod {R.one} X), prod_mem omega_mem
      (prod_mem (singleton_mem h1) hX), fun z hz ↦ ?_, fun n x hx ↦ ?_, fun _ _ ↦ trivial⟩
    · obtain ⟨n, hn, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨r, hr, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain rfl := ZFSet.mem_singleton.mp hr
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨R.one_mem_P, hx⟩⟩
    · obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (hFX hx)
      exact ⟨_, hG.one_mem, ZFSet.pair_mem_prod.mpr ⟨hn,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hx⟩⟩⟩

/-- Relations with finite sections. -/
@[expose] def finiteBound (R : ForcingPoset M.carrier) : BoundSystem R where
  Bound _ F := ∀ n, (slice F n).Finite
  subsections _ := finite_subsections
  name hG hX hF hFX h := by
    obtain ⟨B, hB, hBF⟩ := exists_fin hX hG hF hFX h
    exact ⟨B, hB.mem, hB.sub, fun n x ↦ (hBF n x).mpr, fun H hH ↦ hB.finite hX hH⟩

variable {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Catching over the ground model.** If each iterand of a proper countable support iteration
catches functions over the preceding model, the iteration catches functions over the ground
model. -/
theorem catches_iteration {𝒲 : SizeSystem M.carrier} {𝓕 : ZFSet.{u} → Prop}
    (𝓑 : BoundSystem (P S (zero_stage S))) (h𝓑 : ∀ G, 𝓑.Bound G = 𝓕)
    (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Catches 𝒲 𝓕 (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    Catches 𝒲 𝓕 M.carrier (M.extend _ hG).carrier := by
  have h := between_iteration (𝒲 := 𝒲) hprop β hβ ∅ (zero_stage S) 𝓑
    (fun γ hγ _ K hK H hH ↦ by rw [h𝓑]; exact hS γ hγ K hK H hH) (ZFSet.empty_subset _) G hG
  simp only [h𝓑] at h
  rwa [extend_zero (zero_stage S)] at h

end TopologyByExample.Forcing.ProperPreservation.Covering
