/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.KappaCCCardinals
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Larger models with the same countable sequences

A model `N` which contains `M` *covers* `M` if both have the same `ω₁`, every sequence of length
`ω` in `N` of elements of a member of `M` belongs to `M`, and every set of `N` of size at most `ℵ₁`
which is contained in a member of `M` is contained in a set of `M` of size at most `ℵ₁`.

* `OmegaCovers.of_aleph2CC`: a forcing with the `ℵ₂`-chain condition, which preserves `ω₁` and adds
  no sequences of length `ω` of old elements, gives such a pair of models. In particular this holds
  for countably closed forcings (`OmegaCovers.of_countablyClosed`).
* `OmegaCovers.extend`: if `N` covers `M`, then forcing over both models with a ccc poset of `M`
  gives such a pair again, provided that the poset is still ccc in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The model `N` contains `M`, with the same `ω₁` and the same countable sequences of elements of
members of `M`, and its sets of size at most `ℵ₁` are covered by such sets of `M`. -/
structure OmegaCovers (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] : Prop where
  subset : M ⊆ N
  aleph1 : aleph1In N = aleph1In M
  sequence_mem : ∀ Z ∈ M, ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega Z f → f ∈ M
  exists_cover : ∀ Z ∈ M, ∀ F ∈ N, F ⊆ Z → HasInjectionIn N F (aleph1In N) →
    ∃ C ∈ M, F ⊆ C ∧ C ⊆ Z ∧ HasInjectionIn M C (aleph1In M)

namespace OmegaCovers

section Basic

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {S Z : ZFSet.{u}}

/-- Countable subsets of members of the smaller model belong to it, and are countable there. -/
theorem countable_mem (h : OmegaCovers M N) (hZ : Z ∈ M) (hS : S ∈ N) (hSZ : S ⊆ Z)
    (hc : IsCountableIn N S) : S ∈ M ∧ IsCountableIn M S := by
  by_cases hne : ∃ x, x ∈ S
  swap
  · have : S = ∅ := (ZFSet.eq_empty S).mpr fun x hx ↦ hne ⟨x, hx⟩
    exact this ▸ ⟨empty_mem _, hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hS omega_mem hx hc
  have hfZ : ZFSet.IsFunc ZFSet.omega Z f := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hSZ hb⟩, hff.2⟩
  have hfM := h.sequence_mem Z hZ f hf hfZ
  have hr : S = ran f := by
    ext y
    refine ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · obtain ⟨n, -, hn⟩ := hfs y hy
      exact mem_ran.mpr ⟨n, hn⟩
    · obtain ⟨n, hn⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hff.1 hn)).2
  have hSM : S ∈ M := hr ▸ ran_mem hfM
  exact ⟨hSM, isCountableIn_of_hasSurjectionIn hSM omega_mem ⟨f, hfM, hff, hfs⟩
    (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)⟩

/-- Both models have the same subsets of a countable set. -/
theorem powersetIn_eq (h : OmegaCovers M N) (hZ : Z ∈ M) (hc : IsCountableIn M Z) :
    powersetIn N Z = powersetIn M Z := by
  obtain ⟨e, he, hei⟩ := hc
  have hZN := h.subset hZ
  ext x
  rw [mem_powersetIn hZN, mem_powersetIn hZ]
  refine ⟨fun ⟨hx, hxZ⟩ ↦ ⟨(h.countable_mem hZ hx hxZ ?_).1, hxZ⟩,
    fun ⟨hx, hxZ⟩ ↦ ⟨h.subset hx, hxZ⟩⟩
  exact hasInjectionIn_trans hx hZN omega_mem (hasInjectionIn_of_subset hx hxZ)
    ⟨e, h.subset he, hei⟩

/-- Both models have the same sequences of elements of a member of the smaller one. -/
theorem funsIn_eq (h : OmegaCovers M N) (hZ : Z ∈ M) :
    funsIn N ZFSet.omega Z = funsIn M ZFSet.omega Z := by
  ext f
  rw [mem_funsIn omega_mem (h.subset hZ), mem_funsIn omega_mem hZ]
  exact ⟨fun ⟨hf, hff⟩ ↦ ⟨h.sequence_mem Z hZ f hf hff, hff⟩, fun ⟨hf, hff⟩ ↦ ⟨h.subset hf, hff⟩⟩

end Basic

/-- Forcing with the `ℵ₂`-chain condition which preserves `ω₁` and adds no sequences of length `ω`
of old elements. -/
theorem of_aleph2CC (M : CTM.{u}) {Q : ForcingPoset M.carrier} (hcc : HasAleph2CC M.carrier Q)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (h₁ : aleph1In (M.extend Q hH).carrier = aleph1In M.carrier)
    (hseq : ∀ Z ∈ M.carrier, ∀ f ∈ (M.extend Q hH).carrier,
      ZFSet.IsFunc ZFSet.omega Z f → f ∈ M.carrier) :
    OmegaCovers M.carrier (M.extend Q hH).carrier where
  subset := subset_genericExtension Q hH.one_mem
  aleph1 := h₁
  sequence_mem := hseq
  exists_cover Z hZ F hF hFZ h1 := by
    have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hs : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
    by_cases hne : ∃ f, f ∈ F
    swap
    · exact ⟨∅, empty_mem _, fun f hf ↦ (hne ⟨f, hf⟩).elim, ZFSet.empty_subset _,
        hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
    obtain ⟨f₀, hf₀⟩ := hne
    rw [h₁] at h1
    obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hF (hs h1M) hf₀ h1
    have hφZ : ZFSet.IsFunc (aleph1In M.carrier) Z φ := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hFZ hb⟩, hφf.2⟩
    obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := hasKappaCC_approx M Q aleph2In_mem
      (fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩) hH h1M hZ hφ hφZ
    refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ), fun f hf ↦ ?_, fun c hc ↦ ?_,
      hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In omega_subset_aleph1In h1M
        (hasInjectionIn_of_subset h1M fun _ h ↦ h) hΦ hΦf hΦd fun x hx ↦ ?_⟩
    · obtain ⟨ξ, hξ, hξf⟩ := hφs f hf
      exact ZFSet.mem_sUnion.mpr ⟨apply Φ ξ, mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ)⟩,
        apply_eq_of_mem (isFunction_of_isFunc hφf) hξf ▸ hΦm ξ hξ⟩
    · obtain ⟨B, hB, hcB⟩ := ZFSet.mem_sUnion.mp hc
      obtain ⟨x, hx⟩ := mem_ran.mp hB
      have hxd : x ∈ aleph1In M.carrier := hΦd ▸ mem_dom.mpr ⟨B, hx⟩
      exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcB)
    · obtain ⟨δ, hδ, hi⟩ := (hΦc x hx).2
      have hδM := trans aleph2In_mem hδ
      have hxM : apply Φ x ∈ M.carrier :=
        trans (ran_mem hΦ) (mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩)
      exact hasInjectionIn_trans hxM hδM h1M hi (hasInjectionIn_of_mem_cardSuccIn h1M hδ)

/-- Countably closed forcing with the `ℵ₂`-chain condition. -/
theorem of_countablyClosed (M : CTM.{u}) {Q : ForcingPoset M.carrier}
    (hQ : IsCountablyClosedIn M.carrier Q) (hcc : HasAleph2CC M.carrier Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : OmegaCovers M.carrier (M.extend Q hH).carrier :=
  .of_aleph2CC M hcc hH (countablyClosed_aleph1In_eq M Q hQ hH) fun _ hZ f hf hff ↦
    countablyClosed_no_new_funs_omega M Q hQ hH hZ f
      ((mem_funsIn (M := (M.extend Q hH).carrier) omega_mem
        (subset_genericExtension Q hH.one_mem hZ)).mpr ⟨hf, hff⟩)

section Extend

variable {M N : CTM.{u}} (h : OmegaCovers M.carrier N.carrier) {R : ForcingPoset M.carrier}
  (hRN : HasCCC N.carrier (R.lift h.subset)) {G : Set ZFSet.{u}}
  (hG : IsGeneric (R.lift h.subset) G)

include hRN in
/-- In the larger extension there are no new subsets of countable sets of the smaller model. -/
private theorem mem_of_subset {W Y : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWc : IsCountableIn M.carrier W) (hY : Y ∈ (N.extend _ hG).carrier) (hYW : Y ⊆ W) :
    Y ∈ (M.extend R hG.of_lift).carrier := by
  have hWN := h.subset hW
  have hRP := R.P_mem
  have hWcN : IsCountableIn N.carrier W := by
    obtain ⟨e, he, hei⟩ := hWc
    exact ⟨e, h.subset he, hei⟩
  obtain ⟨τ, hτ, hτn, rfl⟩ := hY
  obtain ⟨F, hF, -, hFs⟩ := ccc_nice_antichain_map N (R.lift h.subset) hWN hτ hτn
  obtain ⟨hFN, hFf⟩ := (mem_funsIn hWN (antichainsIn_mem _)).mp hF
  have hFi := isFunction_of_isFunc hFf
  have hFa {x : ZFSet.{u}} (hx : x ∈ W) : apply F x ∈ N.carrier ∧
      (R.lift h.subset).IsAntichain (apply F x) :=
    (mem_antichainsIn _).mp (apply_mem_codomain hFf hx)
  -- the countably many conditions which occur
  let D := ZFSet.sUnion (ran F)
  have hD : D ∈ N.carrier := sUnion_mem (ran_mem hFN)
  have hDc : IsCountableIn N.carrier D :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hFN)
      (isCountableIn_of_hasInjectionIn (ran_mem hFN) hWN (hasInjectionIn_ran_of_func hWN hFN hFf)
        hWcN) fun s hs ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hs
      have hxW := (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1
      rw [← apply_eq_of_mem hFi hx]
      exact hRN _ (hFa hxW).1 (hFa hxW).2
  have hDP : D ⊆ R.P := fun q hq ↦ by
    obtain ⟨s, hs, hqs⟩ := ZFSet.mem_sUnion.mp hq
    obtain ⟨x, hx⟩ := mem_ran.mp hs
    have hxW := (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1
    exact (hFa hxW).2.1 ((apply_eq_of_mem hFi hx).symm ▸ hqs)
  let S := ZFSet.pairSep (fun x q ↦ ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ q ∈ s) W D
  have hrF := ran_mem hFN
  have hS : S ∈ N.carrier := pairSep_mem (P := fun x q ↦ ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ q ∈ s)
    (by zfdef) hWN hD
  have hSs : S ⊆ ZFSet.prod W D := fun z hz ↦ by
    obtain ⟨x, hx, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hq⟩
  have hSM : S ∈ M.carrier := (h.countable_mem (prod_mem hW hRP) hS (fun z hz ↦ by
      obtain ⟨x, hx, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hDP hq⟩)
    (hasInjectionIn_trans hS (prod_mem hWN hD) omega_mem (hasInjectionIn_of_subset hS hSs)
      (isCountableIn_prod hWN hD hWcN hDc))).1
  have hG' := hG.of_lift
  have hs : M.carrier ⊆ (M.extend R hG').carrier := subset_genericExtension R hG'.one_mem
  have hg : genericSet R G ∈ (M.extend R hG').carrier :=
    genericSet_mem_genericExtension R hG'.toIsFilter
  have hSE := hs hSM
  have he : val G τ = ZFSet.sep (fun x ↦ ∃ q ∈ genericSet R G, ZFSet.pair x q ∈ S) W := by
    ext x
    rw [ZFSet.mem_sep]
    refine ⟨fun hx ↦ ⟨hYW hx, ?_⟩, fun ⟨hxW, q, hq, hqS⟩ ↦ ?_⟩
    · obtain ⟨q, hq, hqG⟩ := (hFs x (hYW hx) G hG).mp hx
      have hp := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hYW hx)
      have hr := mem_ran.mpr ⟨x, hp⟩
      exact ⟨q, (mem_genericSet hG'.subset).mpr hqG, ZFSet.mem_pairSep.mpr
        ⟨x, hYW hx, q, ZFSet.mem_sUnion.mpr ⟨_, hr, hq⟩, rfl, _, hr, hp, hq⟩⟩
    · obtain ⟨x', -, q', -, he, s, -, hxs, hqs⟩ := ZFSet.mem_pairSep.mp hqS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (hFs x hxW G hG).mpr
        ⟨q, (apply_eq_of_mem hFi hxs).symm ▸ hqs, (mem_genericSet hG'.subset).mp hq⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hs hW)

include hRN in
/-- **Forcing with a ccc poset of the smaller model keeps the relation.** -/
theorem extend : OmegaCovers (M.extend R hG.of_lift).carrier (N.extend _ hG).carrier := by
  have hG' := hG.of_lift
  have hRM : HasCCC M.carrier R := fun A hA ha ↦
    (h.countable_mem R.P_mem (h.subset hA) ha.1 (hRN A (h.subset hA) ha)).2
  have hs : M.carrier ⊆ (M.extend R hG').carrier := subset_genericExtension R hG'.one_mem
  have hsN : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hsub : (M.extend R hG').carrier ⊆ (N.extend _ hG).carrier :=
    fun x ⟨τ, hτ, hn, hx⟩ ↦ ⟨τ, h.subset hτ, hn, hx⟩
  have h1 : aleph1In (M.extend R hG').carrier = aleph1In M.carrier := ccc_aleph1In_eq M R hRM hG'
  have h1' : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier :=
    ccc_aleph1In_eq N _ hRN hG
  -- replace a member of the smaller extension by an ordinal
  have hord (Z : ZFSet.{u}) (hZ : Z ∈ (M.extend R hG').carrier) : ∃ θ ∈ M.carrier,
      ∃ e ∈ (M.extend R hG').carrier, IsBijection θ Z e := by
    obtain ⟨θ, hθ, ho, e, he, heb⟩ := exists_hasBijectionIn_ordinal hZ
    exact ⟨θ, (isOrdinal_mem_genericExtension_iff hG' ho).mp hθ, e, he, heb⟩
  refine ⟨hsub, h1'.trans (h.aleph1.trans h1.symm), fun Z hZ f hf hff ↦ ?_,
    fun Z hZ F hF hFZ hF1 ↦ ?_⟩
  · obtain ⟨θ, hθ, e, he, ⟨hef, hei⟩, -, hes⟩ := hord Z hZ
    have hθN := h.subset hθ
    have hθE := hsN hθN
    have heE := hsub he
    have hZE := hsub hZ
    have hfi := isFunction_of_isFunc hff
    have hefi := isFunction_of_isFunc hef
    -- the sequence of ordinals
    let f' := ZFSet.pairSep (fun n ξ ↦ ∃ y ∈ Z, ZFSet.pair n y ∈ f ∧ ZFSet.pair ξ y ∈ e)
      ZFSet.omega θ
    have hf' : f' ∈ (N.extend _ hG).carrier :=
      pairSep_mem (P := fun n ξ ↦ ∃ y ∈ Z, ZFSet.pair n y ∈ f ∧ ZFSet.pair ξ y ∈ e)
        (by zfdef) omega_mem hθE
    have hmem {n ξ : ZFSet.{u}} : ZFSet.pair n ξ ∈ f' ↔ n ∈ ZFSet.omega ∧ ξ ∈ θ ∧
        ∃ y ∈ Z, ZFSet.pair n y ∈ f ∧ ZFSet.pair ξ y ∈ e := by
      rw [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨a, ha, b, hb, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨ha, hb, h⟩
      · rintro ⟨ha, hb, h⟩
        exact ⟨n, ha, ξ, hb, rfl, h⟩
    have hff' : ZFSet.IsFunc ZFSet.omega θ f' := by
      refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨y, hy, hyu⟩ := hff.2 n hn
        have hyZ := (ZFSet.pair_mem_prod.mp (hff.1 hy)).2
        obtain ⟨ξ, hξ, hξy⟩ := hes y hyZ
        refine ⟨ξ, hmem.mpr ⟨hn, hξ, y, hyZ, hy, hξy⟩, fun η hη ↦ ?_⟩
        obtain ⟨-, hηθ, y', -, hy', hηy⟩ := hmem.mp hη
        obtain rfl := hyu y' hy'
        exact hei η hηθ ξ hξ y' hyZ hηy hξy
    obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ :=
      ccc_countable_approx N _ hRN hG omega_mem hθN hf' hff'
    let B := ZFSet.sUnion (ran Φ)
    have hBN : B ∈ N.carrier := sUnion_mem (ran_mem hΦ)
    have hBc : IsCountableIn N.carrier B := hasInjectionIn_sUnion_of_indexed_countable omega_mem
      hasInjectionIn_omega_prod_omega hΦ hΦf hΦd fun x hx ↦ (hΦc x hx).2
    obtain ⟨hB, hBcM⟩ := h.countable_mem hθ hBN (fun c hc ↦ by
      obtain ⟨b, hb, hcb⟩ := ZFSet.mem_sUnion.mp hc
      obtain ⟨x, hx⟩ := mem_ran.mp hb
      have hxd : x ∈ ZFSet.omega.{u} := hΦd ▸ mem_dom.mpr ⟨b, hx⟩
      exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcb)) hBc
    have hf'M := mem_of_subset h hRN hG (prod_mem omega_mem hB)
      (isCountableIn_prod omega_mem hB (hasInjectionIn_of_subset omega_mem fun _ h ↦ h) hBcM) hf'
      fun z hz ↦ by
        obtain ⟨n, hn, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        refine ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_sUnion.mpr ⟨apply Φ n,
          mem_ran.mpr ⟨n, pair_apply_mem hΦf (hΦd.symm ▸ hn)⟩, ?_⟩⟩
        exact apply_eq_of_mem (isFunction_of_isFunc hff') hz ▸ hΦm n hn
    have hθM := hs hθ
    have hfe : f = ZFSet.pairSep (fun n y ↦ ∃ ξ ∈ θ, ZFSet.pair n ξ ∈ f' ∧ ZFSet.pair ξ y ∈ e)
        ZFSet.omega Z := by
      ext z
      rw [ZFSet.mem_pairSep]
      constructor
      · intro hz
        obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        obtain ⟨ξ, hξ, hξy⟩ := hes y hy
        exact ⟨n, hn, y, hy, rfl, ξ, hξ, hmem.mpr ⟨hn, hξ, y, hy, hz, hξy⟩, hξy⟩
      · rintro ⟨n, hn, y, hy, rfl, ξ, hξ, h1, h2⟩
        obtain ⟨-, -, y', -, h3, h4⟩ := hmem.mp h1
        exact hefi.2 ξ _ _ h4 h2 ▸ h3
    rw [hfe]
    exact pairSep_mem (P := fun n y ↦ ∃ ξ ∈ θ, ZFSet.pair n ξ ∈ f' ∧ ZFSet.pair ξ y ∈ e)
      (by zfdef) omega_mem hZ
  · obtain ⟨θ, hθ, e, he, ⟨hef, hei⟩, -, hes⟩ := hord Z hZ
    have hθN := h.subset hθ
    have hθE := hsN hθN
    have heE := hsub he
    have hefi := isFunction_of_isFunc hef
    let F' := ZFSet.sep (fun ξ ↦ ∃ y ∈ F, ZFSet.pair ξ y ∈ e) θ
    have hF' : F' ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hθE
    have hF'i : HasInjectionIn (N.extend _ hG).carrier F' F := by
      refine ⟨ZFSet.pairSep (fun ξ y ↦ ZFSet.pair ξ y ∈ e) F' F,
        pairSep_mem (P := fun ξ y ↦ ZFSet.pair ξ y ∈ e) (by zfdef) hF' hF, ⟨fun z hz ↦ ?_,
          fun ξ hξ ↦ ?_⟩, fun ξ hξ η hη y hy h2 h3 ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨hξθ, y, hy, hξy⟩ := ZFSet.mem_sep.mp hξ
        refine ⟨y, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, y, hy, rfl, hξy⟩, fun y' hy' ↦ ?_⟩
        obtain ⟨a, -, b, -, hab, h2⟩ := ZFSet.mem_pairSep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        exact hefi.2 _ _ _ h2 hξy
      · obtain ⟨a, -, b, -, hab, h2⟩ := ZFSet.mem_pairSep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        obtain ⟨a', -, b', -, hab, h3⟩ := ZFSet.mem_pairSep.mp h3
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        exact hei _ (ZFSet.mem_sep.mp hξ).1 _ (ZFSet.mem_sep.mp hη).1 _ (hFZ hy) h2 h3
    obtain ⟨C₁, hC₁, hC₁1, hC₁θ, hFC₁⟩ := ccc_exists_ground_cover N _ hRN hG hF' hθN
      ZFSet.sep_subset (hasInjectionIn_trans hF' hF aleph1In_mem hF'i hF1)
    obtain ⟨C₂, hC₂, hC₁₂, hC₂θ, hC₂1⟩ := h.exists_cover θ hθ C₁ hC₁ hC₁θ hC₁1
    have hC₂M := hs hC₂
    let C := ZFSet.sep (fun y ↦ ∃ ξ ∈ C₂, ZFSet.pair ξ y ∈ e) Z
    have hC : C ∈ (M.extend R hG').carrier := sep_mem_of_definable (by zfdef) hZ
    refine ⟨C, hC, fun y hy ↦ ?_, ZFSet.sep_subset, ?_⟩
    · obtain ⟨ξ, hξ, hξy⟩ := hes y (hFZ hy)
      exact ZFSet.mem_sep.mpr ⟨hFZ hy, ξ, hC₁₂ (hFC₁ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, hξy⟩)), hξy⟩
    · have hC₂1' : HasInjectionIn (M.extend R hG').carrier C₂
          (aleph1In (M.extend R hG').carrier) := by
        obtain ⟨j, hj, hji⟩ := hC₂1
        exact ⟨j, hs hj, h1.symm ▸ hji⟩
      refine hasInjectionIn_trans hC hC₂M aleph1In_mem ?_ hC₂1'
      refine ⟨ZFSet.pairSep (fun y ξ ↦ ZFSet.pair ξ y ∈ e) C C₂,
        pairSep_mem (P := fun y ξ ↦ ZFSet.pair ξ y ∈ e) (by zfdef) hC hC₂M, ⟨fun z hz ↦ ?_,
          fun y hy ↦ ?_⟩, fun y hy y' hy' ξ hξ h2 h3 ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨hyZ, ξ, hξ, hξy⟩ := ZFSet.mem_sep.mp hy
        refine ⟨ξ, ZFSet.mem_pairSep.mpr ⟨y, hy, ξ, hξ, rfl, hξy⟩, fun η hη ↦ ?_⟩
        obtain ⟨a, -, b, hb, hab, h2⟩ := ZFSet.mem_pairSep.mp hη
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        exact hei _ (hC₂θ hb) _ (hC₂θ hξ) _ hyZ h2 hξy
      · obtain ⟨a, -, b, -, hab, h2⟩ := ZFSet.mem_pairSep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        obtain ⟨a', -, b', -, hab, h3⟩ := ZFSet.mem_pairSep.mp h3
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hab
        exact hefi.2 _ _ _ h2 h3

end Extend

end OmegaCovers

end TopologyByExample.Forcing
