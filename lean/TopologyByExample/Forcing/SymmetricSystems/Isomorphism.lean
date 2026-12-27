/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SymmetricSystems.MainLemma

/-!
# The isomorphism condition for the forcing with symmetric systems

* `isPicIn_symPoset`: the forcing with symmetric systems has the properness isomorphism condition.

For an isomorphism `h : K₁ → K₂` the generic condition contains the models `K₁ ∩ H(ℵ₂)` and
`K₂ ∩ H(ℵ₂)` with the same point. It is generic by the main lemma. An extension of it, which is also
below a condition `a ∈ K₁`, is closed under the isomorphism of the two models, so it is below
`h a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel PPointLimit ProperIteration Sys

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E : Sys V} {θ K₁ K₂ h x y z : ZFSet.{u}}

/-- The forcing with symmetric systems. -/
noncomputable def symPoset (E : Sys V) : ForcingPoset V := E.poset E.param_mem

theorem model_left (H : IsoPair V θ K₁ K₂ h) : Model V θ K₁ := ⟨H.mem, H.regular, H.large, H.left⟩

theorem model_right (H : IsoPair V θ K₁ K₂ h) : Model V θ K₂ :=
  ⟨H.mem, H.regular, H.large, H.right⟩

theorem apply_pair (H : IsoPair V θ K₁ K₂ h) (hx : x ∈ K₁) (hy : y ∈ K₁) :
    apply h (ZFSet.pair x y) = ZFSet.pair (apply h x) (apply h y) :=
  (H.transfer (PureDelta0.isPair 0 1 2) (ρ := fun | 0 => x | 1 => y | _ => ZFSet.pair x y)
    (by rintro (_ | _ | _); exacts [hx, hy, (model_left H).pair hx hy])).mp rfl

theorem apply_ord (H : IsoPair V θ K₁ K₂ h) (hx : x ∈ K₁) (h1 : x ∈ aleph1In V) :
    apply h x = x :=
  H.fix hx (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In h1)

/-- If the isomorphism fixes a pair, then it fixes the components. -/
theorem apply_unpair (H : IsoPair V θ K₁ K₂ h) (hp : ZFSet.pair x y ∈ K₁)
    (he : apply h (ZFSet.pair x y) = ZFSet.pair x y) :
    (x ∈ K₁ ∧ apply h x = x) ∧ y ∈ K₁ ∧ apply h y = y := by
  obtain ⟨hx, hy⟩ := (model_left H).unpair hp
  rw [apply_pair H hx hy] at he
  exact ⟨⟨hx, (ZFSet.pair_inj.mp he).1⟩, hy, (ZFSet.pair_inj.mp he).2⟩

/-- An isomorphism of submodels, which fixes the parameter, restricts to an isomorphism of
models. -/
theorem same_of_isoPair (H : IsoPair V θ K₁ K₂ h) (hT : E.param ∈ K₁)
    (hhT : apply h E.param = E.param) :
    Iso E (K₁ ∩ hered V) (K₂ ∩ hered V) (apply h) ∧ Same E (K₁ ∩ hered V) (K₂ ∩ hered V) := by
  obtain ⟨⟨h1K, h1⟩, hT', hhT'⟩ := apply_unpair H hT hhT
  obtain ⟨⟨hHK, hH⟩, hT', hhT'⟩ := apply_unpair H hT' hhT'
  obtain ⟨⟨hΦK, hΦ⟩, -⟩ := apply_unpair H hT' hhT'
  have hG₁ := good_of_param (model_left H) hT
  have hG₂ := good_of_param (model_right H) (hhT ▸ H.image hT)
  have hM₁ := hG₁.isModel
  have hM₂ := hG₂.isModel
  have hm {x a} (hx : x ∈ K₁) (ha : a ∈ K₁) (he : apply h a = a) : x ∈ a ↔ apply h x ∈ a := by
    have := H.iso.2 x hx a ha
    rwa [he] at this
  have hi : Iso E (K₁ ∩ hered V) (K₂ ∩ hered V) (apply h) := by
    refine ⟨fun x hx ↦ ?_, fun y hy ↦ ?_, fun x hx y hy ↦ H.iso.2 x (ZFSet.mem_inter.mp hx).1 y
      (ZFSet.mem_inter.mp hy).1, fun n x hx y hy ↦ ?_,
      fun ξ hξ hx ↦ apply_ord H (ZFSet.mem_inter.mp hx).1 hξ, fun ξ hξ hy ↦ ?_⟩
    · obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
      exact ZFSet.mem_inter.mpr ⟨H.image hx, (hm hx hHK hH).mp hx'⟩
    · obtain ⟨hy, hy'⟩ := ZFSet.mem_inter.mp hy
      obtain ⟨x, hx, rfl⟩ := H.preimage hy
      exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, (hm hx hHK hH).mpr hy'⟩, rfl⟩
    · have hv := hM₁.closed n x hx y hy
      have hn := hM₁.nat n
      have hnh := apply_ord H (ZFSet.mem_inter.mp hn).1
        (omega_subset_aleph1In (zfNat_mem_omega n))
      obtain ⟨hv, -⟩ := ZFSet.mem_inter.mp hv
      obtain ⟨hn, -⟩ := ZFSet.mem_inter.mp hn
      obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hy, hy'⟩ := ZFSet.mem_inter.mp hy
      have hK := model_left H
      have hp := (hm (hK.pair (hK.pair (hK.pair hn hx) hy) hv) hΦK hΦ).mp
        ((pair_mem_Φ hx' hy').mpr rfl)
      rw [apply_pair H (hK.pair (hK.pair hn hx) hy) hv, apply_pair H (hK.pair hn hx) hy,
        apply_pair H hn hx, hnh] at hp
      exact ((pair_mem_Φ ((hm hx hHK hH).mp hx') ((hm hy hHK hH).mp hy')).mp hp).symm
    · obtain ⟨hy, hy'⟩ := ZFSet.mem_inter.mp hy
      obtain ⟨x, hx, rfl⟩ := H.preimage hy
      rw [apply_ord H hx ((hm hx h1K h1).mpr hξ)] at hy' ⊢
      exact ZFSet.mem_inter.mpr ⟨hx, hy'⟩
  have := H.map_mem
  exact ⟨hi, .of_definable (P := fun x y ↦ ZFSet.pair x y ∈ h) (by zfdef) hM₁ hM₂.mem hi
    fun x hx y _ ↦ pair_mem_iff_apply_eq H.iso.1.1.1 (ZFSet.mem_inter.mp hx).1⟩

theorem mem_symPoset : z ∈ (symPoset E).P ↔
    ∃ p : Finset (Elt E), IsCondition E.system p ∧ z = ZFSet.pair (codes p) E.param := mem_poset

theorem symPoset_le {q p : Finset (Elt E)} :
    (symPoset E).Le (ZFSet.pair (codes q) E.param) (ZFSet.pair (codes p) E.param) ↔
      IsCondition E.system q ∧ IsCondition E.system p ∧ Below E.system q p := le_iff

/-- A condition which contains the model of a submodel is generic. -/
theorem generic_of_mem {K : ZFSet.{u}} (hK : Good E θ K) (hT : E.param ∈ K)
    {q : Finset (Elt E)} (hq : IsCondition E.system q) {N : Elt E} (hN : N ∈ q)
    (hNK : N.carrier = K ∩ hered V) :
    IsNGenericIn V (symPoset E) K (ZFSet.pair (codes q) E.param) := by
  refine ⟨mem_symPoset.mpr ⟨q, hq, rfl⟩, fun D hD hDP hd r hr ↦ ?_⟩
  obtain ⟨d, hdD, hdr⟩ := hd r hr.mem_left
  obtain ⟨v, hv, rfl⟩ := mem_symPoset.mp (hDP hdD)
  have hvq := (symPoset_le.mp (hdr.trans hr)).2.2
  let Z := ZFSet.sep (fun z ↦ ∃ q ∈ E.conds, ∃ s ∈ E.S.P, z = ZFSet.pair q s ∧
    ZFSet.pair q E.param ∈ D) (ZFSet.prod E.conds E.S.P)
  have hZ : Z ∈ K := hK.sep hK.condsS (R := fun ρ ↦ ∃ q ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair q s ∧
      ZFSet.pair q (ρ 3) ∈ ρ 4) (.bex 1 (.bex 3 (.and (PureDelta0.isPair 1 0 2)
        (PureDelta0.pair_mem 1 5 6)))) [E.conds, E.S.P, E.param, D]
    (by simp [hK.conds, hK.S, hT, hD]) fun _ _ ↦ Iff.rfl
  have h1 := E.S.one_mem_P
  obtain ⟨p, hp, hpK, s, -, -, hpZ, -, w, hw, hwv, hwp⟩ :=
    main_lemma hK hZ hv (hvq.subset hN) hNK h1 (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨codes_mem_conds.mpr hv, h1⟩, _,
      codes_mem_conds.mpr hv, _, h1, rfl, hdD⟩)
  obtain ⟨-, p', -, s', -, he, hpD⟩ := ZFSet.mem_sep.mp hpZ
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  have hle := symPoset_le.mpr ⟨hw, hv, hwv⟩
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hpD, hK.pair hpK hT⟩, _, hle.mem_left, hle.trans hdr,
    symPoset_le.mpr ⟨hw, hp, hwp⟩⟩

/-- **The forcing with symmetric systems has the properness isomorphism condition.** -/
theorem isPicIn_symPoset (E : Sys V) : IsPicIn V (symPoset E) := by
  classical
  intro θ K₁ K₂ h H _ hP _ hhP _ p hp hpK
  have hK₁ := model_left H
  -- the isomorphism fixes the parameter
  have hPm {a} (ha : a ∈ K₁) (haP : a ∈ (symPoset E).P) : apply h a ∈ (symPoset E).P := by
    have := (H.iso.2 a ha _ hP).mp haP
    rwa [hhP] at this
  obtain ⟨p, hpc, rfl⟩ := mem_symPoset.mp hp
  obtain ⟨hpK', hT⟩ := hK₁.unpair hpK
  have hhT : apply h E.param = E.param := by
    obtain ⟨p', -, he⟩ := mem_symPoset.mp (hPm hpK hp)
    rw [apply_pair H hpK' hT] at he
    exact (ZFSet.pair_inj.mp he).2
  have hG₁ := good_of_param hK₁ hT
  have hG₂ := good_of_param (model_right H) (hhT ▸ H.image hT)
  obtain ⟨hi, hs⟩ := same_of_isoPair H hT hhT
  -- the two models with a common point
  obtain ⟨i, hi1, hok⟩ := E.ok_ex _ hG₁.isModel.height_mem
  let N₁ : Elt E := ⟨_, i, hG₁.isModel, hi1⟩
  let N₂ : Elt E := ⟨_, i, hG₂.isModel, hi1⟩
  have hN : E.system.same N₁ N₂ := ⟨hs, rfl⟩
  have hin {a : Finset (Elt E)} (ha : codes a ∈ K₁) (X) (hX : X ∈ a) : E.system.mem X N₁ :=
    hG₁.mem_of_codes ha hX
  obtain ⟨q, hq₁, hq₂, hq, hqp⟩ := hpc.exists_double hN hok (hin hpK')
  refine ⟨ZFSet.pair (codes q) E.param, symPoset_le.mpr ⟨hq, hpc, hqp⟩,
    generic_of_mem hG₁ hT hq hq₁ rfl, fun a ha haP v hvq hva ↦ ?_⟩
  have hhaP := hPm ha haP
  obtain ⟨a, hac, rfl⟩ := mem_symPoset.mp haP
  obtain ⟨v, hv, rfl⟩ := mem_symPoset.mp hvq.mem_left
  obtain ⟨haK, -⟩ := hK₁.unpair ha
  have hvq := (symPoset_le.mp hvq).2.2
  have hva := (symPoset_le.mp hva).2.2
  let a' := a.image (E.system.map N₁ N₂)
  have hcode (X) (hX : X ∈ a) : apply h X.code = (E.system.map N₁ N₂ X).code := by
    obtain ⟨h₁, h₂⟩ := hin haK X hX
    rw [Elt.code, apply_pair H (ZFSet.mem_inter.mp h₁).1 (ZFSet.mem_inter.mp h₂).1,
      apply_ord H (ZFSet.mem_inter.mp h₂).1 X.point_mem]
    exact congrArg₂ _ (Elt.map_fst hN ⟨h₁, h₂⟩ hi).symm (Elt.map_snd hN ⟨h₁, h₂⟩).symm
  have hcK (X) (hX : X ∈ a) : X.code ∈ K₁ := by
    obtain ⟨h₁, h₂⟩ := hin haK X hX
    exact hK₁.pair (ZFSet.mem_inter.mp h₁).1 (ZFSet.mem_inter.mp h₂).1
  have he : apply h (codes a) = codes a' := by
    have hc : IsCountableIn V (codes a) := isCountableIn_of_isFiniteIn (trans H.left.1 haK)
      ((mem_finSubsetsIn E.elts_mem).mp (codes_mem_fin a)).2.2
    ext z
    constructor
    · intro hz
      obtain ⟨x, hx, rfl⟩ := H.preimage ((model_right H).countable_subset (H.image haK)
        (H.countable_image haK hc) hz)
      obtain ⟨X, hX, rfl⟩ := mem_codes.mp ((H.iso.2 x hx _ haK).mpr hz)
      rw [hcode X hX]
      exact code_mem_codes.mpr (Finset.mem_image_of_mem _ hX)
    · intro hz
      obtain ⟨Y, hY, rfl⟩ := mem_codes.mp hz
      obtain ⟨X, hX, rfl⟩ := Finset.mem_image.mp hY
      rw [← hcode X hX]
      exact (H.iso.2 _ (hcK X hX) _ haK).mp (code_mem_codes.mpr hX)
  rw [apply_pair H haK hT, hhT, he] at hhaP ⊢
  obtain ⟨b, hb, he'⟩ := mem_symPoset.mp hhaP
  obtain rfl := codes_injective (ZFSet.pair_inj.mp he').1
  exact symPoset_le.mpr ⟨hv, hb, hva.map hv (hvq.subset hq₁) (hvq.subset hq₂) hN (hin haK)
    fun Y ↦ Finset.mem_image⟩

end TopologyByExample.SymmetricSystems
