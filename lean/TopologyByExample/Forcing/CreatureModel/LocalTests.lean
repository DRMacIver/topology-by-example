/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperPreservation.Intervals
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Bounds.Basic
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.HechlerIteration.Step

/-!
# Proper bounding posets and intervals

Consider a relation `e` on the natural numbers and the sets which are closed under a relation `r`.
A name for a set meeting all rows of `e` has local tests if each condition can be extended so that,
for some set `B` in the model which meets all rows of `e`, every member of `B` is related by `r` to
a member of the named set. A proper poset with local tests preserves the closed sets. The rows of
intervals have local tests in every poset which adds no unbounded functions, as each member of a
sequence of intervals of the extension lies in an interval given by a sequence of the model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel RowHitting ProperPreservation PartitionForcing.Different Hechler
open LaverHitting (choices)

/-- The set `B` meets all rows of `e`, and below `d` each member of `B` is related by `r` to a
member of the set named by `D`. -/
def Good (w P le D e r d B : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ i ∈ B, ZFSet.pair m i ∈ e) ∧ ∀ i ∈ B, ∀ s ∈ P, ZFSet.pair s d ∈ le →
    ∃ t ∈ P, ZFSet.pair t s ∈ le ∧ ∃ a ∈ P, ZFSet.pair t a ∈ le ∧
      ∃ j ∈ w, ZFSet.pair i j ∈ r ∧ ZFSet.pair a j ∈ D

/-- Every condition has an extension with a test for the given name. -/
def LocalTests (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (e r : ZFSet.{u}) :
    Prop :=
  ∀ D ∈ V, SetTable Q e D → ∀ d ∈ Q.P, ∃ d' ∈ Q.P, Q.Le d' d ∧
    ∃ B ∈ V, B ⊆ ZFSet.omega ∧ Good ZFSet.omega Q.P Q.le D e r d' B

/-- The set `C` consists of the conditions with a test. -/
private def Tested (T : Set ZFSet.{u}) (w P le D e r C : ZFSet.{u}) : Prop :=
  (∀ d ∈ C, d ∈ P ∧ ∃ B ∈ T, B ⊆ w ∧ Good w P le D e r d B) ∧
    ∀ d ∈ P, ∀ B ∈ T, B ⊆ w → Good w P le D e r d B → d ∈ C

private theorem pure_tested : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    Tested T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
  unfold Tested Good
  open CanjarIteration in pure_terms

private theorem pure_good : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦
    ρ 0 ⊆ ρ 1 ∧ Good (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 0) := by
  unfold Good
  open CanjarIteration in pure_terms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {e r : ZFSet.{u}}

/-- **Preservation from local tests.** A proper poset with local tests preserves the closed sets. -/
theorem LocalTests.rowPreservingOn (hQ : IsProperIn V Q) (h : LocalTests V Q e r) (he' : e ∈ V)
    (hr' : r ∈ V) : RowPreservingOn V Q e r := by
  intro H hH hHc θ N T hθ hreg h1 hpow hN hP hle he hrN _ hit hT hTP
  have hω := hreg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hwN := elemSubmodel_omega_mem hθ hreg hω hN.2.2 ⟨_, hP⟩
  have htr := heredCardLtIn_isTransitive hθ hreg.1
  have hHV {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) : x ∈ V :=
    ((mem_heredCardLtIn hθ hreg.1).mp hx).1
  obtain ⟨S, -, hST, hgen⟩ := hQ θ hθ hreg h1 hpow N hN hP hle T hTP hT
  refine ⟨S, hST, hgen, fun D hD ht ξ hξ ↦ ?_⟩
  have hDV := hHV (hN.2.2.1 hD)
  have hPV := Q.P_mem
  have hleV := Q.le_mem
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hBθ {B : ZFSet.{u}} (hB : B ∈ V) (hBs : B ⊆ ZFSet.omega) : B ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hθ hreg.1 hB (hN.2.2.1 hwN) hBs
  -- By elementarity the set of the conditions with a test belongs to the submodel.
  let X := ZFSet.sep (fun d ↦ ∃ B ∈ powersetIn V ZFSet.omega,
    Good ZFSet.omega Q.P Q.le D e r d B) Q.P
  have hX : X ∈ V := by
    have := powersetIn_mem hωV
    exact sep_mem_of_definable (by unfold Good; zfdef) hPV
  have hXθ : X ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hθ hreg.1 hX (hN.2.2.1 hP) ZFSet.sep_subset
  have hXt : Tested {z | z ∈ heredCardLtIn V θ} ZFSet.omega Q.P Q.le D e r X := by
    refine ⟨fun d hd ↦ ?_, fun d hd B hB hBs hg ↦ ?_⟩
    · obtain ⟨hd, B, hB, hg⟩ := ZFSet.mem_sep.mp hd
      obtain ⟨hB, hBs⟩ := (mem_powersetIn hωV).mp hB
      exact ⟨hd, B, hBθ hB hBs, hBs, hg⟩
    · exact ZFSet.mem_sep.mpr ⟨hd, B, (mem_powersetIn hωV).mpr ⟨hHV hB, hBs⟩, hg⟩
  obtain ⟨φ, hφ⟩ := pure_tested.{u}
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => e | _ => r
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ | _ | _ | i <;> assumption
  have hφ' {X : ZFSet.{u}} (hX : X ∈ heredCardLtIn V θ) :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons X ρ)
      fun i ↦ by cases i <;> [exact hX; exact hN.2.2.1 (hρ _)]
  obtain ⟨C, hC, hCt⟩ := elemSubmodel_witness hN.2.2 hρ ⟨X, hXθ, (hφ' hXθ).mpr hXt⟩
  have hCt : Tested {z | z ∈ heredCardLtIn V θ} ZFSet.omega Q.P Q.le D e r C :=
    (hφ' (hN.2.2.1 hC)).mp hCt
  obtain ⟨d, hdC, t, ht', htξ, htd⟩ := hgen.2 C hC (fun d hd ↦ (hCt.1 d hd).1) (fun p hp ↦ by
    obtain ⟨d, hd, hdp, B, hB, hBs, hg⟩ := h D hDV ht p hp
    exact ⟨d, hCt.2 d hd B (hBθ hB hBs) hBs hg, hdp⟩) ξ hξ
  obtain ⟨hdC, hdN⟩ := ZFSet.mem_inter.mp hdC
  -- The test of a condition in the submodel can be found in the submodel.
  obtain ⟨ψ, hψ⟩ := pure_good.{u}
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => e | 5 => r | _ => d
  have hσ (i) : σ i ∈ N := by rcases i with _ | _ | _ | _ | _ | _ | i <;> assumption
  have hψ' {X : ZFSet.{u}} (hX : X ∈ heredCardLtIn V θ) :=
    hψ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons X σ)
      fun i ↦ by cases i <;> [exact hX; exact hN.2.2.1 (hσ _)]
  obtain ⟨-, B₀, hB₀, hB₀'⟩ := hCt.1 d hdC
  obtain ⟨B, hB, hBg⟩ := elemSubmodel_witness hN.2.2 hσ ⟨B₀, hB₀, (hψ' hB₀).mpr hB₀'⟩
  obtain ⟨hBs, hBm, hBg⟩ : B ⊆ ZFSet.omega ∧ Good ZFSet.omega Q.P Q.le D e r d B :=
    (hψ' (hN.2.2.1 hB)).mp hBg
  obtain ⟨i, hi, hiH⟩ := hit B hB ⟨hBs, hBm⟩
  obtain ⟨t', ht'P, htt, a, ha, hta, j, hj, hij, haj⟩ := hBg i hi t ht' htd
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hHc i (hBs hi) j hj hij hiH, haj⟩, t', ht'P,
    ForcingPoset.Le.trans htt htξ, hta⟩

/-- To get local tests it suffices to find a ground model test in each generic extension
for every set meeting the rows. -/
theorem LocalTests.of_generic {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (he : e ∈ N.carrier) (hr : r ∈ N.carrier)
    (h : ∀ G (hG : IsGeneric Q G), ∀ X ∈ (N.extend _ hG).carrier, MeetsSet e X →
      ∃ B ∈ N.carrier, MeetsSet e B ∧ ∀ i ∈ B, ∃ j ∈ X, ZFSet.pair i j ∈ r) :
    LocalTests N.carrier Q e r := by
  intro D hD ht d hd
  obtain ⟨G, hG, hdG⟩ := exists_generic N Q hd
  let W := (N.extend Q hG).carrier
  have hsub : N.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hP := Q.P_mem
  have hle := definable_le Q
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  let g := genericSet Q G
  have hg : g ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgi {q} : q ∈ g ↔ q ∈ G := mem_genericSet hG.subset
  let X := ZFSet.sep (fun i ↦ ∃ a ∈ g, ZFSet.pair a i ∈ D) ZFSet.omega
  have hDW := hsub hD
  have hX : X ∈ W := sep_mem_of_definable (by zfdef) hωW
  have hmX : MeetsSet e X := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    have hmN := trans hω hm
    obtain ⟨a, ha, ⟨i, hi, hmi, hai⟩, -⟩ := hG.meets_definable_denseBelow hdG
      (Q := fun a ↦ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ e ∧ ZFSet.pair a i ∈ D)
      (by zfdef) fun q hq _ ↦ by
        obtain ⟨i, hi, hmi, a, ha, haq, hai⟩ := ht q hq m hm
        exact ⟨a, ha, haq, i, hi, hmi, hai⟩
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, a, hgi.mpr ha, hai⟩, hmi⟩
  obtain ⟨B, hB, hBm, hBX⟩ := h G hG X hX hmX
  let Bad (q : ZFSet.{u}) := ∃ i ∈ B, ∀ t ∈ Q.P, Q.Le t q → ∀ a ∈ Q.P, Q.Le t a →
    ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair i j ∈ r → ZFSet.pair a j ∉ D
  have hBad : Definable1 N.carrier Bad := by unfold Bad; zfdef [hle]
  obtain ⟨q, hq, h, hqd⟩ := hG.meets_definable_denseBelow hdG
    (Q := fun q ↦ Bad q ∨ ∀ q' ∈ Q.P, Q.Le q' q → ¬ Bad q') (by zfdef [hle, hBad])
    fun q hq _ ↦ by
      by_cases h : ∃ q' ∈ Q.P, Q.Le q' q ∧ Bad q'
      · obtain ⟨q', hq', hle, h⟩ := h
        exact ⟨q', hq', hle, .inl h⟩
      · exact ⟨q, hq, .refl hq, .inr fun q' hq' hle hb ↦ h ⟨q', hq', hle, hb⟩⟩
  have h : ∀ q' ∈ Q.P, Q.Le q' q → ¬ Bad q' := by
    refine h.resolve_left ?_
    rintro ⟨i, hi, hbad⟩
    obtain ⟨j, hj, hij⟩ := hBX i hi
    obtain ⟨hjω, a, ha, hai⟩ := ZFSet.mem_sep.mp hj
    have ha := hgi.mp ha
    obtain ⟨t, ht, htq, hta⟩ := hG.directed hq ha
    exact hbad t (hG.subset ht) htq a (hG.subset ha) hta j hjω hij hai
  refine ⟨q, hG.subset hq, hqd, B, hB, hBm.1, hBm.2, fun i hi s hs hsq ↦ ?_⟩
  by_contra hno
  refine h s hs hsq ⟨i, hi, fun t ht hts a ha hta j hj hij haj ↦ hno ?_⟩
  exact ⟨t, ht, hts, a, ha, hta, j, hj, hij, haj⟩

/-- **Intervals in bounding extensions.** A sequence of larger intervals with a constant
value can be chosen in the ground model. -/
theorem localTests_intervals {N : CTM.{u}} {Q : ForcingPoset N.carrier} (hb : GivesBounding N Q)
    {p : ZFSet.{u}} (hpN : p ∈ N.carrier) (hp : IsTripleCode p) :
    LocalTests N.carrier Q (intervalRows p) (shrinking p) := by
  refine LocalTests.of_generic (intervalRows_mem hpN) (shrinking_mem hpN) fun G hG X hX hmX ↦ ?_
  let W := (N.extend Q hG).carrier
  have hsub : N.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have h2 : zfNat.{u} 2 ∈ N.carrier := trans hω (zfNat_mem_omega 2)
  -- One of the two values occurs arbitrarily late.
  obtain ⟨c, hc, hcr⟩ : ∃ c ∈ zfNat.{u} 2, ∀ m ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
      ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ∈ l ∧ Codes p l k c i ∧
        i ∈ X := by
    by_contra hno
    push Not at hno
    choose! m hm hno using hno
    obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ c ∈ zfNat.{u} 2, m c ⊆ zfNat n := by
      have h (j : ℕ) (hj : j < 2) : ∃ n : ℕ, m (zfNat j) = zfNat n :=
        mem_omega_iff.mp (hm _ (zfNat_mem_iff.mpr hj))
      obtain ⟨a, ha⟩ := h 0 (by decide)
      obtain ⟨b, hb⟩ := h 1 (by decide)
      refine ⟨max a b, fun c hc ↦ ?_⟩
      obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hc
      obtain rfl | rfl : j = 0 ∨ j = 1 := by omega
      · exact ha ▸ zfNat_subset_iff.mpr (le_max_left _ _)
      · exact hb ▸ zfNat_subset_iff.mpr (le_max_right _ _)
    obtain ⟨i, hi, hni⟩ := hmX.2 _ (zfNat_mem_omega n)
    obtain ⟨-, hiω, l, hl, k, hk, c, hc, hml, h⟩ := mem_intervalRows.mp hni
    refine hno c hc i hiω l hl k hk ?_ h hi
    exact mem_of_subset_of_mem (hm c hc) hl (hn c hc) hml
  have hpW := hsub hpN
  have hcN : c ∈ N.carrier := trans h2 hc
  have hcW := hsub hcN
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun m i ↦
    ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ∈ l ∧ Codes p l k c i ∧
      i ∈ X) hωW hωW (by unfold Codes; zfdef) hcr
  obtain ⟨S, hS, hfS⟩ := hb G hG _ hω f hf hff
  have hSN := hS.mem
  let R (i : ZFSet.{u}) := ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    Codes p (insert m m) k c i ∧ ∀ i' ∈ ZFSet.omega.{u}, ZFSet.pair m i' ∈ S →
      ∀ l ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u}, Codes p l k' c i' → k' ⊆ k
  let B := ZFSet.sep R ZFSet.omega
  have hB : B ∈ N.carrier := sep_mem_of_definable (by unfold R Codes; zfdef) hω
  have hBm : ∀ m ∈ ZFSet.omega.{u}, ∃ i ∈ B, ZFSet.pair m i ∈ intervalRows p := by
    intro m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hK (i' : ZFSet.{u}) : ∃ K : ℕ, ∀ l ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
        Codes p l k' c i' → k' ⊆ zfNat K := by
      by_cases h : ∃ l k', Codes p l k' c i'
      · obtain ⟨l, k', h⟩ := h
        obtain ⟨K, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp
          (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1).1).2
        exact ⟨K, fun l₁ _ k₁ _ h₁ ↦ (hp.inj h₁ h).2.1.subset⟩
      · exact ⟨0, fun l _ k' _ h' ↦ (h ⟨l, k', h'⟩).elim⟩
    choose K hK using hK
    obtain ⟨n, hn⟩ := ((hS.fin m).image K).bddAbove
    have hm' := ZFSet.omega_succ hm
    obtain ⟨i, hi, h⟩ := hp.exists_code hm' (zfNat_mem_omega n) hc
    refine ⟨i, ZFSet.mem_sep.mpr ⟨hi, _, hm, _, zfNat_mem_omega n, h, fun i' _ hi' l hl k' hk h' ↦
      (hK i' l hl k' hk h').trans (zfNat_subset_iff.mpr (hn ⟨i', hi', rfl⟩))⟩,
      mem_intervalRows.mpr ⟨hm, hi, _, hm', _, zfNat_mem_omega n, c, hc, ZFSet.mem_insert _ _, h⟩⟩
  refine ⟨B, hB, ⟨ZFSet.sep_subset, hBm⟩, fun i hi ↦ ?_⟩
  obtain ⟨hiω, m, hm, k, hk, hci, hkS⟩ := ZFSet.mem_sep.mp hi
  have hmf := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hm)
  obtain ⟨l, hl, k', hk', hml, hci', hj⟩ := hfs m hm
  have hjω := apply_mem_codomain hff hm
  refine ⟨_, hj, mem_shrinking.mpr ⟨hiω, hjω, _, ZFSet.omega_succ hm, k, hk, l, hl, k', hk', c, hc,
    fun x hx ↦ ?_, hkS _ hjω (hfS hmf) l hl k' hk' hci', hci, hci'⟩⟩
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  exacts [hml, (isOrdinal_omega.mem hl).isTransitive _ hml hx]

/-- Proper posets which give bounding extensions preserve the sets of intervals which are closed
under shrinking. -/
theorem rowPreservingOn_intervals {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : IsProperIn N.carrier Q) (hb : GivesBounding N Q) {p : ZFSet.{u}} (hpN : p ∈ N.carrier)
    (hp : IsTripleCode p) :
    RowPreservingOn N.carrier Q (intervalRows p) (shrinking p) :=
  (localTests_intervals hb hpN hp).rowPreservingOn hQ (intervalRows_mem hpN) (shrinking_mem hpN)

end TopologyByExample.Forcing.CreatureModel
