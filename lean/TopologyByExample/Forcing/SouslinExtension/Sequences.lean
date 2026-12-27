/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Cardinal characteristics after forcing with a Souslin tree

Forcing with a Souslin tree adds no countable sequences of ground-model elements. As it is ccc,
a family of `ℵ₁` reals in the extension is contained in a ground-model family of size `ℵ₁`. So
the forcing does not change whether each of `𝔠`, `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` is `ℵ₁`.
It does not change whether `2^ℵ₁ = 𝔠` either.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- In a ccc extension, a set of size at most `ℵ₁` whose elements belong to a ground-model set is
contained in a ground-model set of size at most `ℵ₁`. -/
theorem ccc_exists_ground_cover (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {F Z : ZFSet.{u}}
    (hF : F ∈ (M.extend P hG).carrier) (hZ : Z ∈ M.carrier) (hFZ : F ⊆ Z)
    (h1 : HasInjectionIn (M.extend P hG).carrier F (aleph1In (M.extend P hG).carrier)) :
    ∃ C ∈ M.carrier, HasInjectionIn M.carrier C (aleph1In M.carrier) ∧ C ⊆ Z ∧ F ⊆ C := by
  let N := (M.extend P hG).carrier
  have he : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hc hG
  have hw1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw1N : aleph1In M.carrier ∈ N := subset_genericExtension P hG.one_mem hw1
  have hZN : Z ∈ N := subset_genericExtension P hG.one_mem hZ
  by_cases hne : ∃ f, f ∈ F
  swap
  · exact ⟨∅, empty_mem _, ⟨∅, empty_mem _, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun f hf ↦ (hne ⟨f, hf⟩).elim⟩
  obtain ⟨f₀, hf₀⟩ := hne
  change HasInjectionIn N F (aleph1In N) at h1
  rw [he] at h1
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hF hw1N hf₀ h1
  have hφZ : ZFSet.IsFunc (aleph1In M.carrier) Z φ := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hFZ hb⟩, hφf.2⟩
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := ccc_countable_approx M P hc hG hw1 hZ hφ hφZ
  refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ),
    hasInjectionIn_sUnion_of_indexed_countable hw1
      (hasInjectionIn_infinite_ord_prod_omega hw1 isOrdinal_aleph1In omega_subset_aleph1In)
      hΦ hΦf hΦd fun x hx ↦ (hΦc x hx).2, fun c hc ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨B, hB, hcB⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨x, hx⟩ := mem_ran.mp hB
    have hxd : x ∈ aleph1In M.carrier := hΦd ▸ mem_dom.mpr ⟨B, hx⟩
    exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcB)
  · obtain ⟨ξ, hξ, hξf⟩ := hφs f hf
    exact ZFSet.mem_sUnion.mpr ⟨apply Φ ξ, mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ)⟩,
      apply_eq_of_mem (isFunction_of_isFunc hφf) hξf ▸ hΦm ξ hξ⟩

/-- A ccc extension adds no injections from one infinite ground-model cardinality into a
smaller one. -/
theorem ccc_hasInjectionIn_iff (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {a b : ZFSet.{u}}
    (ha : a ∈ M.carrier) (hb : b ∈ M.carrier) :
    HasInjectionIn (M.extend P hG).carrier a b ↔ HasInjectionIn M.carrier a b := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hup {x y : ZFSet.{u}} : HasInjectionIn M.carrier x y →
      HasInjectionIn (M.extend P hG).carrier x y := fun ⟨e, he, h⟩ ↦ ⟨e, hs he, h⟩
  refine ⟨fun h ↦ ?_, hup⟩
  by_contra hno
  have hκ := cardSuccIn_mem hb
  obtain ⟨θ, hθ, hθo, hbθ⟩ := exists_hasBijectionIn_ordinal hb
  obtain ⟨k, hk, hkb⟩ := hasBijectionIn_symm hθ hb hbθ
  have hθκ : θ ∈ cardSuccIn M.carrier b := by
    rcases hθo.mem_trichotomous (isOrdinal_cardSuccIn hb) with h' | h' | h'
    · exact h'
    · obtain ⟨j, hj, hjb⟩ := hbθ
      exact (not_hasInjectionIn_cardSuccIn hb (h' ▸ ⟨j, hj, hjb.1⟩)).elim
    · obtain ⟨j, hj, hjb⟩ := hbθ
      exact (not_hasInjectionIn_cardSuccIn hb (hasInjectionIn_trans hκ hθ hb
        (hasInjectionIn_of_subset hκ (hθo.isTransitive _ h')) ⟨j, hj, hjb.1⟩)).elim
  exact (ccc_preserves_cardinals M P hc hG hκ (isCardinalIn_cardSuccIn hb)).2 θ hθκ
    (hasInjectionIn_trans (hs hκ) (hs ha) (hs hθ)
      (hup (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn ha hb hno))
      (hasInjectionIn_trans (hs ha) (hs hb) (hs hθ) h (hup ⟨k, hk, hkb.1⟩)))

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (souslinTreePoset S hS hT) G)

include hT in
/-- Forcing with a Souslin tree adds no sequence of ground-model elements. -/
theorem souslinTree_sequence_mem {Z f : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hf : f ∈ (M.extend (souslinTreePoset S hS hT) hG).carrier)
    (hfZ : ZFSet.IsFunc ZFSet.omega Z f) : f ∈ M.carrier := by
  let W := ZFSet.prod ZFSet.omega.{u} Z
  have hW : W ∈ M.carrier := prod_mem omega_mem hZ
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M _ hG hf hW
  have hle := @souslinTreePoset_le_iff _ _ S hS hT
  let R (n t : ZFSet.{u}) := ∃ x ∈ Z, ∃ z ∈ W, z = ZFSet.pair n x ∧ ZFSet.pair t z ∈ E
  have hR : Definable2 M.carrier R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 0) x ∧ ZFSet.pair (ρ 1) z ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 3 0 6)))
    exact (h.toDefinable2 (M := M.carrier) [Z, W, E] (by simp [hZ, hW, hE])).of_iff
      fun _ _ ↦ Iff.rfl
  have hQ : Definable1 M.carrier (fun t ↦ ∀ n ∈ ZFSet.omega, R n t ∨
      ∀ y ∈ S, t ⊆ y → ¬ R n y) :=
    (DefinablePred.ball_const trans omega_mem ((hR.of_iff fun _ _ ↦ Iff.rfl).or
      (DefinablePred.ball_const trans hS ((PureDelta0.subset 2 0).toDefinablePred.imp
        (hR.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    obtain ⟨x, hx, hqx, h⟩ := hT.exists_settling hS omega_mem isCountableIn_omega hR
      (fun n _ y hy z hz hyz ⟨x, hx, w, hw, he, h⟩ ↦
        ⟨x, hx, w, hw, he, hmono y z w (hle.mpr ⟨hz, hy, hyz⟩) h⟩) hq
    exact ⟨x, hx, hle.mpr ⟨hx, hq, hqx⟩, h⟩
  have he : f = ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ E) W := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ⟨hfZ.1 hz, ?_⟩, fun ⟨hz, h⟩ ↦ (hfE z hz).mpr ⟨t, htG, h⟩⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfZ.1 hz)
    obtain ⟨x', hx', _, hw, rfl, h⟩ := (ht n hn).resolve_right fun h ↦ by
      obtain ⟨p, hpG, hp⟩ := (hfE _ (hfZ.1 hz)).mp hz
      obtain ⟨r, -, hrt, hrp⟩ := hG.directed htG hpG
      exact h r (hle.mp hrt).1 (hle.mp hrt).2.2 ⟨x, hx, _, hfZ.1 hz, rfl, hmono p r _ hrp hp⟩
    obtain rfl := (isFunction_of_isFunc hfZ).2 n x x' hz ((hfE _ hw).mpr ⟨t, htG, h⟩)
    exact h
  rw [he]
  exact sep_mem_of_definable ((Delta0Pred.pair_mem_const trans nonempty hE 0 1).toDefinable.spec
    (M.model.trans hS (hG.subset htG)) |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) hW

include hT in
/-- Forcing with a Souslin tree adds no countable set of ground-model elements. -/
theorem souslinTree_countable_mem {Y Z : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hY : Y ∈ (M.extend (souslinTreePoset S hS hT) hG).carrier)
    (hc : IsCountableIn (M.extend (souslinTreePoset S hS hT) hG).carrier Y) (hYZ : Y ⊆ Z) :
    Y ∈ M.carrier ∧ IsCountableIn M.carrier Y := by
  by_cases hne : ∃ y, y ∈ Y
  swap
  · obtain rfl : Y = ∅ := ZFSet.ext fun y ↦
      ⟨fun hy ↦ (hne ⟨y, hy⟩).elim, fun hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
    exact ⟨empty_mem _, isCountableIn_of_subset (empty_mem _) omega_mem (ZFSet.empty_subset _)
      isCountableIn_omega⟩
  obtain ⟨y₀, hy₀⟩ := hne
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hY omega_mem hy₀ hc
  have hgM := souslinTree_sequence_mem M hS hT hG hZ hg ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hYZ hb⟩, hgf.2⟩
  have he : Y = ran g := by
    ext y
    rw [mem_ran]
    exact ⟨fun hy ↦ let ⟨n, _, h⟩ := hgs y hy
      ⟨n, h⟩, fun ⟨n, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2⟩
  have hYM : Y ∈ M.carrier := he ▸ ran_mem hgM
  exact ⟨hYM, hasInjectionIn_of_hasSurjectionIn hYM omega_mem ⟨g, hgM, hgf, hgs⟩⟩

end TopologyByExample.Forcing
