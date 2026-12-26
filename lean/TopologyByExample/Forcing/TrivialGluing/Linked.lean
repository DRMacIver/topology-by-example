/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Separable
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.RandomTreeIteration.Copy
import TopologyByExample.Forcing.Proper.Basic

/-!
# `σ`-linked posets preserve escaping pairs

A poset is `σ`-linked if it is a union of countably many sets of conditions any two members of which
are compatible. Such a poset preserves the rows used for escaping pairs. For, let the poset be the
union of the linked sets `L n`, and let a name for a set which meets all rows be given. Consider
the set `W` of all `i` such that each condition in `L n` is compatible with a condition which
forces `i` into the named set. If the two elements of a row were not in `W`, then two conditions in
`L n` would exclude them. These conditions have a common extension, which forces one of the two
elements into the named set, a contradiction. So `W` meets all rows, and it belongs to each
elementary submodel which contains the name.

* `SigmaLinkedIn`: the property.
* `SigmaLinkedIn.hasCCC`, `SigmaLinkedIn.keepsEscape`: the consequences.
* `Separable.sigmaLinkedIn`: separable posets are `σ`-linked.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.RowHitting
open Forcing.TrivialInPowerRows
open LaverHitting (choices)
open TopologyByExample.Forcing (isOrdinal_omega)

/-- The poset is a union of countably many linked sets, by a relation in the model between
conditions and natural numbers. -/
@[expose] def SigmaLinkedIn (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∃ L ∈ V, (∀ p ∈ Q.P, ∃ n ∈ ZFSet.omega, ZFSet.pair p n ∈ L) ∧
    ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair p n ∈ L → ZFSet.pair q n ∈ L →
      ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le

namespace SigmaLinkedIn

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- `σ`-linked posets satisfy the countable chain condition. -/
theorem hasCCC (h : SigmaLinkedIn V Q) : HasCCC V Q := by
  obtain ⟨L, hL, h1, h2⟩ := h
  have hP := Q.P_mem
  -- the least number of a linked set containing the condition
  let c := ZFSet.pairSep (fun p n ↦ ZFSet.pair p n ∈ L ∧ ∀ m ∈ n, ZFSet.pair p m ∉ L) Q.P
    ZFSet.omega
  have hcm {p n : ZFSet.{u}} (h : ZFSet.pair p n ∈ c) : p ∈ Q.P ∧ n ∈ ZFSet.omega ∧
      ZFSet.pair p n ∈ L ∧ ∀ m ∈ n, ZFSet.pair p m ∉ L := by
    obtain ⟨p', hp, n', hn, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hn, h⟩
  refine Narrow.hasCCC_of_colouring (c := c) (pairSep_mem (by zfdef) hP omega_mem)
    ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩ fun p hp q hq n hpn hqn ↦
      h2 n (hcm hpn).2.1 p hp q hq (hcm hpn).2.2.1 (hcm hqn).2.2.1
  · obtain ⟨p, hp, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩
  · classical
    have hex : ∃ n : ℕ, ZFSet.pair p (zfNat n) ∈ L := by
      obtain ⟨n, hn, h⟩ := h1 p hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, h⟩
    have hmin : ZFSet.pair p (zfNat (Nat.find hex)) ∈ c := by
      refine ZFSet.mem_pairSep.mpr ⟨p, hp, _, zfNat_mem_omega _, rfl, Nat.find_spec hex,
        fun m hm h ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
      exact Nat.find_min hex (zfNat_mem_iff.mp hm) h
    refine ⟨_, hmin, fun n hn ↦ ?_⟩
    obtain ⟨-, hnω, h3, h4⟩ := hcm hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnω
    congr 1
    refine le_antisymm (not_lt.mp fun hlt ↦ ?_) (Nat.find_min' hex h3)
    exact h4 _ (zfNat_mem_iff.mpr hlt) (Nat.find_spec hex)

private theorem linked_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ p ∈ ρ 1, ∃ n ∈ ρ 3, ZFSet.pair p n ∈ ρ 0) ∧
      ∀ n ∈ ρ 3, ∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ZFSet.pair p n ∈ ρ 0 → ZFSet.pair q n ∈ ρ 0 →
        ∃ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 ∧ ZFSet.pair r q ∈ ρ 2) :=
  (PureDelta0.ball 1 (.bex 4 (.pair_mem 1 0 2))).and (.ball 3 (.ball 2 (.ball 3
    ((PureDelta0.pair_mem 1 2 3).imp ((PureDelta0.pair_mem 0 2 3).imp
      (.bex 4 ((PureDelta0.pair_mem 0 2 6).and (.pair_mem 0 1 6))))))))

/-- Elementary submodels contain a relation as in the definition. -/
private theorem exists_mem (h : SigmaLinkedIn V Q) {θ N : ZFSet.{u}} (hθ : θ ∈ V)
    (hr : IsRegularCardinalIn V θ) (hw : ZFSet.omega ∈ θ)
    (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (hP : Q.P ∈ N) (hl : Q.le ∈ N) :
    ∃ L ∈ N, (∀ p ∈ Q.P, ∃ n ∈ ZFSet.omega, ZFSet.pair p n ∈ L) ∧
      ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair p n ∈ L → ZFSet.pair q n ∈ L →
        ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le := by
  obtain ⟨L, hL, h1, h2⟩ := h
  have he := hn.2.2
  have hwN := elemSubmodel_omega_mem hθ hr hw he ⟨_, hP⟩
  have hT : ∀ x y, x ∈ {z | z ∈ heredCardLtIn V θ} → y ∈ x → y ∈ {z | z ∈ heredCardLtIn V θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive hθ hr.1 _ hu hv
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | _ => ZFSet.omega
  have hρ (i : ℕ) : ρ i ∈ N := by
    rcases i with _ | _ | i
    exacts [hP, hl, hwN]
  have hLH : L ∩ ZFSet.prod Q.P ZFSet.omega ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hθ hr.1 (inter_mem hL (prod_mem Q.P_mem omega_mem))
      (prod_mem_heredCardLtIn hθ hr hw (he.1 hP) (he.1 hwN)) fun z hz ↦ (ZFSet.mem_inter.mp hz).2
  obtain ⟨φ, -, hφ⟩ := linked_def.{u}
  have hρ' {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) (i : ℕ) :
      envCons x ρ i ∈ {z | z ∈ heredCardLtIn V θ} := by
    rcases i with _ | i
    exacts [hx, he.1 (hρ i)]
  obtain ⟨L', hL', h3⟩ := elemSubmodel_witness he (φ := φ) hρ ⟨_, hLH,
    (hφ _ hT _ (hρ' hLH)).mpr ⟨fun p hp ↦ by
      obtain ⟨n, hn, h⟩ := h1 p hp
      exact ⟨n, hn, ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hp, hn⟩⟩⟩,
      fun n hn p hp q hq h h' ↦ h2 n hn p hp q hq (ZFSet.mem_inter.mp h).1
        (ZFSet.mem_inter.mp h').1⟩⟩
  exact ⟨L', hL', (hφ _ hT _ (hρ' (he.1 hL'))).mp h3⟩

/-- `σ`-linked posets are proper. -/
theorem isProperIn (h : SigmaLinkedIn V Q) : IsProperIn V Q := isProperIn_of_hasCCC Q h.hasCCC

/-- **`σ`-linked posets preserve the rows used for escaping pairs.** -/
theorem keepsEscape (h : SigmaLinkedIn V Q) : KeepsEscape V Q := by
  intro c₀ c₁ hc θ N H T hθ hr h1 hp hn hP hl _ _ _ hit hT hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hwN := elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hP⟩
  obtain ⟨S, -, hST, hS⟩ := h.isProperIn θ hθ hr h1 hp N hn hP hl T hTP hT
  obtain ⟨L, hL, h2, h3⟩ := h.exists_mem hθ hr hw hn hP hl
  refine ⟨S, hST, hS, fun D hD hDT R hR ↦ ?_⟩
  obtain ⟨n, hnω, hRn⟩ := h2 R hR.mem_left
  have hnN := elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hP⟩ hnω
  let W := ZFSet.sep (fun i ↦ ∀ R' ∈ Q.P, ZFSet.pair R' n ∈ L → ∃ a ∈ Q.P, ZFSet.pair a i ∈ D ∧
    ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r R' ∈ Q.le) ZFSet.omega
  have hW : W ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hwN
      (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 6 5).imp (.bex 2 ((PureDelta0.pair_mem 0 2 5).and
        (.bex 3 ((PureDelta0.pair_mem 0 1 5).and (.pair_mem 0 2 5)))))))
      [Q.P, Q.le, D, L, n] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl) <;> assumption
  obtain ⟨i, hi, hiH⟩ := hit W hW ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨i₀, hi₀, hu₀⟩ := hc.zero.1.2 m hm
    obtain ⟨i₁, hi₁, hu₁⟩ := hc.one.1.2 m hm
    have hω₀ := (ZFSet.pair_mem_prod.mp (hc.zero.1.1 hi₀)).2
    have hω₁ := (ZFSet.pair_mem_prod.mp (hc.one.1.1 hi₁)).2
    by_contra! hno
    have h4 : i₀ ∉ W := fun h ↦ hno i₀ h (ZFSet.mem_union.mpr (.inl hi₀))
    have h5 : i₁ ∉ W := fun h ↦ hno i₁ h (ZFSet.mem_union.mpr (.inr hi₁))
    simp only [W, ZFSet.mem_sep, hω₀, hω₁, true_and, not_forall] at h4 h5
    obtain ⟨R₀, hR₀, hL₀, h4⟩ := h4
    obtain ⟨R₁, hR₁, hL₁, h5⟩ := h5
    obtain ⟨r, hrP, hr₀, hr₁⟩ := h3 n hnω R₀ hR₀ R₁ hR₁ hL₀ hL₁
    obtain ⟨i, -, hie, a, ha, har, haD⟩ := hDT r hrP m hm
    rcases ZFSet.mem_union.mp hie with h | h
    · obtain rfl := hu₀ i h
      exact h4 ⟨a, ha, haD, a, ha, Q.le_refl a ha, Q.le_trans har hr₀⟩
    · obtain rfl := hu₁ i h
      exact h5 ⟨a, ha, haD, a, ha, Q.le_refl a ha, Q.le_trans har hr₁⟩⟩
  obtain ⟨a, ha, haD, r, hrP, hra, hrR⟩ := (ZFSet.mem_sep.mp hi).2 R hR.mem_left hRn
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hiH, haD⟩, r, hrP, hrR, hra⟩

end SigmaLinkedIn

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier}

/-- Separable posets are `σ`-linked. -/
theorem Separable.sigmaLinkedIn (h : Separable W Q) : letI := W.model
    SigmaLinkedIn W.carrier Q := by
  have := W.model
  obtain ⟨x, L, m, h⟩ := h
  have hL := h.mem
  have hP := Q.P_mem
  have hle := Q.le_mem
  let L' := ZFSet.pairSep (fun p n ↦ ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r n ∈ L) Q.P
    ZFSet.omega
  have hm {p n : ZFSet.{u}} : ZFSet.pair p n ∈ L' ↔ p ∈ Q.P ∧ n ∈ ZFSet.omega ∧
      ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r n ∈ L := by
    constructor
    · intro h
      obtain ⟨p', hp, n', hn, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hn, h⟩
    · exact fun ⟨hp, hn, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, n, hn, rfl, h⟩
  refine ⟨L', pairSep_mem (by zfdef) hP omega_mem, fun p hp ↦ ?_, fun n hn p hp q hq hpn hqn ↦ ?_⟩
  · obtain ⟨r, hr, hrp, n, hn⟩ := h.dense p hp
    exact ⟨_, en_mem_omega n, hm.mpr ⟨hp, en_mem_omega n, r, hr, hrp, hn⟩⟩
  · obtain ⟨-, -, r, hr, hrp, hrn⟩ := hm.mp hpn
    obtain ⟨-, -, s, hs, hsq, hsn⟩ := hm.mp hqn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨G, hG, hrG, hsG, -⟩ := h.split k r s hr hs hrn hsn (m k) (m k + 1) le_rfl
      (Nat.le_succ _) (Nat.succ_ne_self _).symm
    obtain ⟨t, ht, htr, hts⟩ := hG.directed hrG hsG
    exact ⟨t, hG.subset ht, Q.le_trans htr hrp, Q.le_trans hts hsq⟩

end TopologyByExample.TrivialGluing
