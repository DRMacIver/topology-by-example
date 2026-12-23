/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart
public import TopologyByExample.Forcing.SplittingCompacta.Extension
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.RandomExtension.Splitting
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018

/-!
# Random reals split with supports

Random reals are indexed by `κ`, the real `i` having its digits at the coordinates `π (i, n)`. The
support of a condition is the countable set of the indices of the reals whose digits it mentions.
Let `D` be an infinite set of integers in the submodel given by a set `W` of indices, and let `i` be
outside `W`. The sequences which are eventually constant on `D` lie in two null sets with codes in
the submodel. The real `i` avoids both, so it splits `D`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

section NullCode

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The sequences eventually equal to `b` on an infinite set lie in one internal null set. The
sequences need not belong to the model. -/
private theorem exists_nullCode_const {A b : ZFSet.{u}} (hA : A ∈ M)
    (hi : IsInfiniteSubOmega A) (hb : b ∈ zfNat.{u} 2) :
    ∃ c ∈ M, IsNullCodeIn M c ∧ ∀ x, ZFSet.IsFunc ZFSet.omega (zfNat.{u} 2) x →
      (∃ N ∈ ZFSet.omega, ∀ n ∈ A, N ∈ n → ZFSet.pair n b ∈ x) → InNullCode x c := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hWW := prod_mem hW hW
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_trans hWW hW hA hasInjectionIn_omega_prod_omega
    (hasInjectionIn_omega_of_infinite hA hi)
  have hπω : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π := by
    refine ⟨⟨fun p hp ↦ ?_, hπi.1.2⟩, fun x hx y hy z _ h1 h2 ↦
      hπi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hπi.1.1 h1)).2 h1 h2⟩
    obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hπi.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hi.1 hc⟩
  have hbM : b ∈ M :=
    TransitiveModel.trans (TransitiveModel.trans hW (zfNat_mem_omega 2)) hb
  let y := ZFSet.prod ZFSet.omega.{u} ({b} : ZFSet.{u})
  have hy : y ∈ M := prod_mem hW (singleton_mem hbM)
  have hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y := by
    refine ⟨fun p hp ↦ ?_, fun n hn ↦ ⟨b, ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun d hd ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hd).2⟩⟩
    obtain ⟨a, ha, d, hd, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hd ▸ hb⟩
  obtain ⟨c, hc, -, hnull, happ⟩ := exists_xorRothCode hπ hπω hy hyF
  refine ⟨c, hc, hnull, fun x hxF ⟨N, hN, hN'⟩ k hbody ↦ ?_⟩
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  have hval (m j : ℕ) : ∃ a : ℕ, zfNat.{u} a ∈ A ∧
      ZFSet.pair (ZFSet.pair (zfNat.{u} m) (zfNat.{u} j)) (zfNat.{u} a) ∈ π := by
    obtain ⟨a, ha, -⟩ := hπi.1.2 _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩)
    have haA := (ZFSet.pair_mem_prod.mp (hπi.1.1 ha)).2
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hi.1 haA)
    exact ⟨a, haA, ha⟩
  choose p hpA hp using hval
  have hpinj (m j m' j') (h : p m j = p m' j') : m = m' ∧ j = j' := by
    have he := hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, zfNat_mem_omega j⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m', zfNat_mem_omega j'⟩) _ (hpA m j) (hp m j)
      (h ▸ hp m' j')
    exact ⟨zfNat_injective (ZFSet.pair_inj.mp he).1, zfNat_injective (ZFSet.pair_inj.mp he).2⟩
  obtain ⟨m, hkm, hlate⟩ := exists_late_block hpinj k N
  let n := (Finset.range (m + 2)).sup (p m) + 1
  have hlt (j : ℕ) (hj : j < m + 2) : p m j < n :=
    Nat.lt_succ_of_le (Finset.le_sup (f := p m) (Finset.mem_range.mpr hj))
  rw [happ, inTreeBody_iff_restrict hxF] at hbody
  have hdom : dom (restrict x (zfNat.{u} n)) = zfNat.{u} n := by
    ext a
    rw [mem_dom]
    constructor
    · rintro ⟨d, hd⟩
      obtain ⟨-, a', ha', d', he⟩ := mem_restrict.mp hd
      exact (ZFSet.pair_inj.mp he).1 ▸ ha'
    · intro ha
      obtain ⟨d, hd, -⟩ := hxF.2 a (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
      exact ⟨d, mem_restrict.mpr ⟨hd, a, ha, d, rfl⟩⟩
  have hsucc : insert (insert (zfNat.{u} m) (zfNat.{u} m)) (insert (zfNat.{u} m) (zfNat.{u} m)) =
      zfNat.{u} (m + 2) := rfl
  obtain ⟨j, hj, a, -, hja, hdiff⟩ := (ZFSet.mem_sep.mp (hbody n)).2 _ (zfNat_mem_omega m)
    (zfNat_subset_iff.mpr hkm) (by
      intro j hj
      rw [hsucc] at hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
      exact ⟨_, hdom.symm.subset (zfNat_mem_iff.mpr (hlt j (zfNat_mem_iff.mp hj))), hp m j⟩)
  rw [hsucc] at hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
  obtain rfl := (isFunction_of_isFunc hπi.1).2 _ _ _ hja (hp m j)
  have hxb := hN' _ (hpA m j) (zfNat_mem_iff.mpr (hlate j))
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := zfNat_zero_ne_one
  rcases hdiff with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
  · have e1 := (isFunction_of_isFunc hxF).2 _ _ _ (mem_restrict.mp h1).1 hxb
    have e2 := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h2).2
    first
      | exact h01 (e2.trans e1.symm)
      | exact h01 (e1.trans e2.symm)

end NullCode

private theorem isNullCodeIn_mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {c : ZFSet.{u}} (hc : IsNullCodeIn M c) : IsNullCodeIn N c := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB := rndBinSeqs_mem (M := M)
  obtain ⟨hcM, hf⟩ := (mem_funsIn hω (powersetIn_mem hB)).mp hc.1
  refine ⟨(mem_funsIn (h hω) (powersetIn_mem (h hB))).mpr ⟨h hcM, fun z hz ↦ ?_, hf.2⟩, hc.2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨hy, hyB⟩ := (mem_powersetIn hB).mp hy
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_powersetIn (h hB)).mpr ⟨h hy, hyB⟩⟩

variable (M : CTM.{u}) {κ π : ZFSet.{u}}

/-- The relation between null codes and names. -/
private theorem exists_code_name {Q : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) {c : ZFSet.{u}} (hc : c ∈ (M.extend Q hG).carrier)
    (hn : IsNullCodeIn (M.extend Q hG).carrier c) :
    ∃ Φ ∈ funsIn M.carrier (ZFSet.prod ZFSet.omega rndBinSeqs) (antichainsIn M.carrier Q),
      ∀ k ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs,
        s ∈ apply c k ↔ ∃ u ∈ apply Φ (ZFSet.pair k s), u ∈ G := by
  have hs : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hω' := hs hω
  have hB' := hs hB
  have hD := prod_mem hω hB
  have hD' := hs hD
  have hP' := powersetIn_mem hB'
  have hf := ((mem_funsIn hω' hP').mp hn.1).2
  let R := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs, z = ZFSet.pair k s ∧
    ∃ T ∈ powersetIn (M.extend Q hG).carrier rndBinSeqs, ZFSet.pair k T ∈ c ∧ s ∈ T)
    (ZFSet.prod ZFSet.omega rndBinSeqs)
  have hR : R ∈ (M.extend Q hG).carrier := sep_mem_of_definable (by zfdef) hD'
  obtain ⟨τ, hτ, hτn, hRe⟩ := hR
  obtain ⟨Φ, hΦ, -, h⟩ := ccc_nice_antichain_map M Q hD hτ hτn
  refine ⟨Φ, hΦ, fun k hk s hs' ↦ ?_⟩
  have hks := ZFSet.pair_mem_prod.mpr ⟨hk, hs'⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk)
  rw [← h _ hks G hG, hRe, ZFSet.mem_sep]
  constructor
  · intro h
    exact ⟨hks, k, hk, s, hs', rfl, _, apply_mem_codomain hf hk, hp, h⟩
  · rintro ⟨-, k', -, s', -, he, T, -, hT, hsT⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact apply_eq_of_mem (isFunction_of_isFunc hf) hT ▸ hsT

/-- A null set with a code in the submodel given by `W` does not contain a random real with digits
outside `W`. -/
private theorem avoids_nullCode (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) {i : ZFSet.{u}} (hi : i ∈ κ)
    (hiW : ∀ n ∈ ZFSet.omega, apply π (ZFSet.pair i n) ∉ W) {c : ZFSet.{u}}
    (hc : c ∈ (M.extend (randomPoset M.carrier W hW hωW)
      ((randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG)).carrier)
    (hn : IsNullCodeIn (M.extend (randomPoset M.carrier W hW hωW)
      ((randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG)).carrier c) :
    ¬ InNullCode (rndReal M hκ hωκ π G i) c := by
  let P := randomPoset M.carrier κ hκ hωκ
  let Q := randomPoset M.carrier W hW hωW
  let i₀ := randomInclusion hκ hωκ hW hωW hWκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hD := prod_mem hω hB
  have hAP := antichainsIn_mem P
  have hAQ := antichainsIn_mem Q
  have hsub : (M.extend Q (i₀.preimage_isGeneric hG)).carrier ⊆ (M.extend P hG).carrier :=
    i₀.genericExtension_subset G
  obtain ⟨Φ, hΦ, h⟩ := exists_code_name M _ hc hn
  obtain ⟨hΦM, hΦf⟩ := (mem_funsIn hD hAQ).mp hΦ
  have hQP {p : ZFSet.{u}} (hp : p ∈ Q.P) : p ∈ P.P := ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hp).1
  have hanti : antichainsIn M.carrier Q ⊆ antichainsIn M.carrier P := fun A hA ↦ by
    obtain ⟨hA, hAQ, hAi⟩ := (mem_antichainsIn Q).mp hA
    exact (mem_antichainsIn P).mpr ⟨hA, fun x hx ↦ hQP (hAQ hx), fun x hx y hy hne hc ↦
      hAi x hx y hy hne ((randomPoset_compat_sub hκ hωκ hW hωW hWκ (hAQ hx) (hAQ hy)).mpr hc)⟩
  have hΦ' : Φ ∈ funsIn M.carrier (ZFSet.prod ZFSet.omega rndBinSeqs)
      (antichainsIn M.carrier P) := (mem_funsIn hD hAP).mpr ⟨hΦM, fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hΦf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hanti hy⟩, hΦf.2⟩
  have hDc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega rndBinSeqs) :=
    hasInjectionIn_trans hD (prod_mem hω hω) hω
      (hasInjectionIn_prod_map hω hB hω hω (hasInjectionIn_refl hω) isCountableIn_rndBinSeqs)
      hasInjectionIn_omega_prod_omega
  obtain ⟨hIM, hIc⟩ := randomPoset_support_card_le hW hωW hD hω isOrdinal_omega (fun _ h ↦ h)
    hDc hΦ
  obtain ⟨e, he, hei, her⟩ := rnd_exists_enum_of_isCountableIn hκ (union_mem hIM hω)
    (fun x hx ↦ ZFSet.mem_union.mpr (.inr hx))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hWκ (ZFSet.sep_subset h)) (hωκ ·))
    (isCountableIn_union hIM hω hIc isCountableIn_omega)
  have heW : ran e ⊆ W := her ▸ fun x hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ ZFSet.sep_subset h) (hωW ·)
  refine rndReal_avoids_nullCode M hκ hωκ hπ hπi hi he hei
    (her ▸ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (fun n hn h ↦ hiW n hn (heW h)) hΦ'
    (fun x hx p hp ↦ ?_) hG (isNullCodeIn_mono hsub hn) fun k hk s hs ↦ ?_
  · have hpQ := ((mem_antichainsIn Q).mp (apply_mem_codomain hΦf hx)).2.1 hp
    obtain ⟨e', he', T, hT, rfl, hi', -⟩ := (mem_randomPoset_P hW hωW).mp hpQ
    refine ⟨e', T, rfl, fun y hy ↦ her ▸ ZFSet.mem_union.mpr (.inl ?_)⟩
    obtain ⟨j, hj⟩ := mem_ran.mp hy
    obtain ⟨hjω, hyW⟩ := ZFSet.pair_mem_prod.mp (hi'.1.1 hj)
    exact ZFSet.mem_sep.mpr ⟨hyW, x, hx, _, hp, e', he', T, hT, rfl, j, hjω, hj⟩
  · rw [h k hk s hs]
    have hks := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
    have hpQ := ((mem_antichainsIn Q).mp (apply_mem_codomain hΦf hks)).2.1 hp
    rw [mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset]
    exact and_iff_left ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hpQ).2

/-- The support function of the poset adding random reals. -/
private theorem exists_support (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hπ : π ∈ M.carrier)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) :
    ∃ s ∈ M.carrier, ZFSet.IsFunc (randomPoset M.carrier κ hκ hωκ).P
        (cntSubsetsIn M.carrier κ) s ∧
      ∀ e T, ZFSet.pair e T ∈ (randomPoset M.carrier κ hκ hωκ).P → ∀ i,
        i ∈ apply s (ZFSet.pair e T) ↔ i ∈ κ ∧ ∃ n ∈ ZFSet.omega, ∃ x ∈ ran e,
          ZFSet.pair (ZFSet.pair i n) x ∈ π := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := (randomPoset M.carrier κ hκ hωκ).P_mem
  have hE := funsIn_mem hω hκ
  have hT := powersetIn_mem (rndBinSeqs_mem (M := M.carrier))
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable
    (P := fun p c ↦ ∀ e ∈ funsIn M.carrier ZFSet.omega κ, ∀ T ∈ powersetIn M.carrier rndBinSeqs,
      p = ZFSet.pair e T → ∀ i ∈ κ, (i ∈ c ↔ ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
        (∃ j ∈ ZFSet.omega, ZFSet.pair j x ∈ e) ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π)) hP
    (cntSubsetsIn_mem hκ) (by zfdef) (by
      intro p hp
      obtain ⟨e, he, T, -, rfl, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp hp
      obtain ⟨hBM, hBc⟩ := rnd_bad_coords_inj hκ hπ hπi hκ
        (ran_mem ((mem_funsIn hω hκ).mp he).1) hω (countable_ran hκ he)
      refine ⟨_, (mem_cntSubsetsIn hκ).mpr ⟨hBM, ZFSet.sep_subset, hBc⟩, ?_⟩
      intro e' _ T' _ heq i hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, n, hn, _, -, rfl, x, hx, h⟩
        obtain ⟨j, hj⟩ := mem_ran.mp hx
        obtain ⟨hjω, hxκ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hj)
        exact ⟨n, hn, x, hxκ, ⟨j, hjω, hj⟩, h⟩
      · rintro ⟨n, hn, x, -, ⟨j, -, hj⟩, h⟩
        exact ⟨hi, n, hn, _, ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, rfl, x, mem_ran.mpr ⟨j, hj⟩, h⟩)
  refine ⟨s, hs, hsf, fun e T hp i ↦ ?_⟩
  obtain ⟨e', he, T', hT', heq, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  have hc := ((mem_cntSubsetsIn hκ).mp (apply_mem_codomain hsf hp)).2.1
  constructor
  · intro hi
    obtain ⟨n, hn, x, -, ⟨j, -, hj⟩, h'⟩ := (h _ hp e he T hT' rfl i (hc hi)).mp hi
    exact ⟨hc hi, n, hn, x, mem_ran.mpr ⟨j, hj⟩, h'⟩
  · rintro ⟨hi, n, hn, x, hx, h'⟩
    obtain ⟨j, hj⟩ := mem_ran.mp hx
    obtain ⟨hjω, hxκ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hj)
    exact (h _ hp e he T hT' rfl i hi).mpr ⟨n, hn, x, hxκ, ⟨j, hjω, hj⟩, h'⟩

private theorem pair_one_mem_rndReal (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    {G : Set ZFSet.{u}} {i n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i ↔
      ∃ p ∈ genericSet (randomPoset M.carrier κ hκ hωκ) G, ∃ e ∈ funsIn M.carrier ZFSet.omega κ,
        ∃ T ∈ powersetIn M.carrier rndBinSeqs, p = ZFSet.pair e T ∧ ∃ j ∈ ZFSet.omega,
          ∃ a ∈ ZFSet.prod κ ZFSet.omega, a = ZFSet.pair i n ∧ ∃ x ∈ κ, ZFSet.pair a x ∈ π ∧
            ZFSet.pair j x ∈ e ∧ ∀ s ∈ T, ZFSet.pair j (zfNat 0) ∉ s := by
  unfold rndReal
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, n', _, ⟨h, h'⟩ | ⟨h, _⟩⟩
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h
      exact (ZFSet.mem_sep.mp h').2
    · exact (zfNat_zero_ne_one (ZFSet.pair_inj.mp h).2.symm).elim
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_iff.mpr (by omega)⟩, n, hn,
      .inl ⟨rfl, ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩

/-- **Random reals.** After adding `κ` random reals the assumption on supports holds if the
continuum is at most `κ`. The digits of the reals have to avoid the coordinates in `ω`, which belong
to the support of every condition. -/
theorem randomPoset_supportedSplittingIn (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hπ : π ∈ M.carrier) (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π)
    (hπω : ∀ z x, ZFSet.pair z x ∈ π → x ∉ ZFSet.omega) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    SupportedSplittingIn (M.extend _ hG).carrier := by
  let P := randomPoset M.carrier κ hκ hωκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := randomPoset_hasCCC hκ hωκ
  obtain ⟨s, hs, hsf, hsa⟩ := exists_support M hκ hωκ hπ hπi
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hPM := P.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO := prod_mem ho ho
  have hAnt := antichainsIn_mem P
  have H : Supports M.carrier V P.P κ s (genericSet P G) :=
    { sub := hsub
      aleph := ccc_aleph1In_eq M P hccc hG
      P_mem := hPM
      κ_mem := hκ
      s_mem := hs
      s_func := hsf
      g_mem := hg
      names := by
        rintro _ ⟨τ, hτ, hτn, rfl⟩ -
        obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hO hτ hτn
        obtain ⟨hFM, hFf⟩ := (mem_funsIn hO hAnt).mp hF
        refine ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩, fun e he ↦ ?_⟩
        · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
          obtain ⟨hA, hA'⟩ := (mem_antichainsIn P).mp hA
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hPM).mpr
            ⟨hA, hA'.1, hccc A hA hA'⟩⟩
        · simp only [hgm]
          exact h e he G hG }
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hκω := prod_mem hκ hωM
  have hωV := hsub hωM
  have hκV := hsub hκ
  have hκωV := hsub hκω
  have hπV := hsub hπ
  have hEV := hsub (funsIn_mem hωM hκ)
  have hTV := hsub (powersetIn_mem (rndBinSeqs_mem (M := M.carrier)))
  have h0V : zfNat.{u} 0 ∈ V := trans hωV (zfNat_mem_omega 0)
  let r := ZFSet.sep (fun z ↦ ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ p ∈ genericSet P G, ∃ e ∈ funsIn M.carrier ZFSet.omega κ,
      ∃ T ∈ powersetIn M.carrier rndBinSeqs, p = ZFSet.pair e T ∧ ∃ j ∈ ZFSet.omega,
        ∃ a ∈ ZFSet.prod κ ZFSet.omega, a = ZFSet.pair i n ∧ ∃ x ∈ κ, ZFSet.pair a x ∈ π ∧
          ZFSet.pair j x ∈ e ∧ ∀ s ∈ T, ZFSet.pair j (zfNat 0) ∉ s) (ZFSet.prod κ ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) hκωV
  have hrm {i n : ZFSet.{u}} (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ r ↔ ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i := by
    rw [pair_one_mem_rndReal M hκ hωκ hn, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, i', -, n', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, i, hi, n, hn, rfl, h⟩
  refine H.supportedSplittingIn hr hc fun W₀ hW₀ ↦ ?_
  have hW₀M := ((mem_cntSubsetsIn hκ).mp hW₀).1
  let W := ZFSet.sep (fun x ↦ ∀ i ∈ κ, ∀ n ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair i n) x ∈ π → i ∈ W₀) κ
  have hW : W ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
  have hωW : ZFSet.omega ⊆ W := fun x hx ↦
    ZFSet.mem_sep.mpr ⟨hωκ hx, fun i _ n _ h ↦ (hπω _ _ h hx).elim⟩
  have hWκ : W ⊆ κ := ZFSet.sep_subset
  let Q := randomPoset M.carrier W hW hωW
  let i₀ := randomInclusion hκ hωκ hW hωW hWκ
  have hGW : IsGeneric Q (i₀.preimage G) := i₀.preimage_isGeneric hG
  refine ⟨(M.extend Q hGW).carrier, inferInstance, subset_genericExtension Q hGW.one_mem,
    ⟨_, genericSet_mem_genericExtension Q hGW.toIsFilter, fun p ↦ ?_⟩, ?_⟩
  · rw [mem_genericSet hGW.subset, mem_preimage_randomInclusion hκ hωκ hW hωW hWκ hG.subset, hgm]
    refine and_congr_right fun hp ↦ ?_
    have hpP := hG.subset hp
    obtain ⟨e, -, T, -, rfl, hei, -⟩ := (mem_randomPoset_P hκ hωκ).mp hpP
    refine Iff.trans ?_ (and_iff_right hpP).symm
    constructor
    · rintro ⟨e', T', he, h⟩ i hi
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hi, n, hn, x, hx, hπx⟩ := (hsa _ _ hpP i).mp hi
      exact (ZFSet.mem_sep.mp (h hx)).2 i hi n hn hπx
    · refine fun h ↦ ⟨e, T, rfl, fun x hx ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_ran.mp hx
      exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hei.1.1 hj)).2, fun i hi n hn hπx ↦
        h ((hsa _ _ hpP i).mpr ⟨hi, n, hn, x, hx, hπx⟩)⟩
  intro D hD hDω hinf i hi hiW m hm
  have hDi : IsInfiniteSubOmega D := ⟨hDω, hinf⟩
  have hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) (rndReal M hκ hωκ π G i) :=
    ((mem_cantorRealsIn (M := V)).mp (rndReal_mem_cantorRealsIn M hκ hωκ hπ hπi hi hG).1).2
  have key (b : ZFSet.{u}) (hb : b ∈ zfNat.{u} 2) :
      ∃ n ∈ D, m ∈ n ∧ ZFSet.pair n b ∉ rndReal M hκ hωκ π G i := by
    obtain ⟨c, hc, hcn, h⟩ := exists_nullCode_const hD hDi hb
    by_contra! hcon
    refine avoids_nullCode M hκ hωκ hπ hπi hG hW hωW hWκ hi (fun n hn hW' ↦ ?_) hc hcn
      (h _ hx ⟨m, hm, hcon⟩)
    have hin := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
    exact hiW ((ZFSet.mem_sep.mp hW').2 i hi n hn (pair_apply_mem (isFunction_of_isFunc hπi.1)
      ((dom_eq_of_isFunc hπi.1).symm ▸ hin)))
  constructor
  · obtain ⟨n, hn, hmn, h⟩ := key (zfNat 0) (zfNat_mem_iff.mpr (by omega))
    refine ⟨n, hn, hmn, (hrm hi (hDω hn)).mpr ?_⟩
    obtain ⟨b, hb, -⟩ := hx.2 n (hDω hn)
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hx.1 hb)).2 with rfl | rfl
    · exact (h hb).elim
    · exact hb
  · obtain ⟨n, hn, hmn, h⟩ := key (zfNat 1) (zfNat_mem_iff.mpr (by omega))
    exact ⟨n, hn, hmn, fun h' ↦ h ((hrm hi (hDω hn)).mp h')⟩

/-- For an uncountable cardinal `κ` there are coordinates for the digits which avoid `ω`. -/
private theorem exists_digits {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}} (hκ : κ ∈ M)
    (hcard : IsCardinalIn M κ) (h2 : aleph2In M ⊆ κ) : ∃ π ∈ M,
      IsInjection (ZFSet.prod κ ZFSet.omega) κ π ∧ ∀ z x, ZFSet.pair z x ∈ π → x ∉ ZFSet.omega := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hωκ : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  have hκω := prod_mem hκ hω
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_card_prod_self hκ hcard hωκ
  obtain ⟨g, hg, hgi⟩ := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hωκ
  -- only countably many rows of `f` meet `ω`
  obtain ⟨α, hα, hαf⟩ : ∃ α ∈ κ, ∀ x ∈ κ, ∀ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α x) n ∉ f := by
    by_contra! hcon
    obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable
      (P := fun α n ↦ ∃ x ∈ κ, ZFSet.pair (ZFSet.pair α x) n ∈ f) hκ hω (by zfdef)
      fun α hα ↦ let ⟨x, hx, n, hn, h⟩ := hcon α hα; ⟨n, hn, x, hx, h⟩
    have hc : HasInjectionIn M κ ZFSet.omega := ⟨s, hs, hsf, fun a ha b hb y hy h₁ h₂ ↦ by
      obtain ⟨x, hx, hax⟩ := h a ha
      obtain ⟨x', hx', hbx⟩ := h b hb
      rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₁] at hax
      rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₂] at hbx
      exact (ZFSet.pair_inj.mp (hfi.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hb, hx'⟩) y (hωκ hy) hax hbx)).1⟩
    have h1 : aleph1In M ∈ M := aleph1In_mem
    have h2M : aleph2In M ∈ M := aleph2In_mem
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M) (hasInjectionIn_trans h2M hκ h1
      (hasInjectionIn_of_subset h2M h2) (hasInjectionIn_trans hκ hω h1 hc
        (hasInjectionIn_of_subset hω omega_subset_aleph1In)))
  have hαM := TransitiveModel.trans hκ hα
  let π := ZFSet.sep (fun w ↦ ∃ z ∈ ZFSet.prod κ ZFSet.omega, ∃ y ∈ κ, w = ZFSet.pair z y ∧
    ∃ x ∈ κ, ZFSet.pair z x ∈ g ∧ ZFSet.pair (ZFSet.pair α x) y ∈ f)
    (ZFSet.prod (ZFSet.prod κ ZFSet.omega) κ)
  have hπ : π ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hκω hκ)
  have hm {z y : ZFSet.{u}} : ZFSet.pair z y ∈ π ↔ ∃ x ∈ κ, ZFSet.pair z x ∈ g ∧
      ZFSet.pair (ZFSet.pair α x) y ∈ f := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, z', -, y', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · rintro ⟨x, hx, h, h'⟩
      have hz := (ZFSet.pair_mem_prod.mp (hgi.1.1 h)).1
      have hy := (ZFSet.pair_mem_prod.mp (hfi.1.1 h')).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hy⟩, z, hz, y, hy, rfl, x, hx, h, h'⟩
  refine ⟨π, hπ, ⟨⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩, fun a ha b hb y hy h₁ h₂ ↦ ?_⟩,
    fun z y h hy ↦ ?_⟩
  · obtain ⟨x, hx, hxu⟩ := hgi.1.2 z hz
    have hxκ := (ZFSet.pair_mem_prod.mp (hgi.1.1 hx)).2
    obtain ⟨y, hy, hyu⟩ := hfi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα, hxκ⟩)
    refine ⟨y, hm.mpr ⟨x, hxκ, hx, hy⟩, fun y' hy' ↦ ?_⟩
    obtain ⟨x', -, h, h'⟩ := hm.mp hy'
    exact hyu _ (hxu _ h ▸ h')
  · obtain ⟨x, hx, h, h'⟩ := hm.mp h₁
    obtain ⟨x', hx', k, k'⟩ := hm.mp h₂
    obtain rfl := (ZFSet.pair_inj.mp (hfi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hα, hx'⟩) y hy h' k')).2
    exact hgi.2 a ha b hb x hx h k
  · obtain ⟨x, hx, -, h'⟩ := hm.mp h
    exact hαf x hx y hy h'

/-- Adding `κ` random reals gives the assumption on supports, for a cardinal `κ ≥ ω₂` with
`κ^ω ≤ κ` and `2^ω ≤ κ`. -/
theorem randomPoset_cardinal_supportedSplittingIn (hκ : κ ∈ M.carrier)
    (hcard : IsCardinalIn M.carrier κ) (h2 : aleph2In M.carrier ⊆ κ) (hω : ZFSet.omega ⊆ κ)
    (hF : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ)
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    SupportedSplittingIn (M.extend _ hG).carrier := by
  let P := randomPoset M.carrier κ hκ hω
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hT := powersetIn_mem hB
  have hE := funsIn_mem omega_mem hκ
  have hP : HasInjectionIn M.carrier P.P κ := by
    have hsub : P.P ⊆ ZFSet.prod (funsIn M.carrier ZFSet.omega κ)
        (powersetIn M.carrier rndBinSeqs.{u}) := by
      change rndPosetP M.carrier κ ⊆ _
      unfold rndPosetP
      exact ZFSet.sep_subset
    exact hasInjectionIn_trans P.P_mem (prod_mem hE hT) hκ
      (hasInjectionIn_of_subset P.P_mem hsub)
      (hasInjectionIn_trans (prod_mem hE hT) (prod_mem hκ hκ) hκ
        (hasInjectionIn_prod_map hE hT hκ hκ hF (hasInjectionIn_trans hT (powersetIn_mem omega_mem)
          hκ (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
          hc))
        (hasInjectionIn_card_prod_self hκ hcard hω))
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits hκ hcard h2
  exact randomPoset_supportedSplittingIn M hκ hω hπ hπi hπω hG
    (b3_ch_ccc_powerset_omega_bound M P (randomPoset_hasCCC hκ hω) hκ hω hF hP hG)

/-- Adding `ℵ₂` random reals gives the assumption on supports if the continuum of the extension
is at most `ℵ₂`. -/
theorem randomPoset_aleph2_supportedSplittingIn {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SupportedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  refine randomPoset_supportedSplittingIn M aleph2In_mem _ hπ hπi hπω hG ?_
  have h := hc.2
  rwa [ccc_aleph2In_eq M _ (randomPoset_hasCCC _ _) hG] at h

end TopologyByExample.Forcing.SplittingCompacta
