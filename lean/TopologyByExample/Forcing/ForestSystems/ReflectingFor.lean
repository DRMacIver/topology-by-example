/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperModels.TraceReflect
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.Submodels.BoundedSeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Proper.ClubWitness
import all TopologyByExample.Forcing.PartitionForcing.Approx

/-!
# Reflecting posets with a parameter

A poset is reflecting for a parameter `c` if countably many open dense sets belonging to a countable
elementary submodel which contains `c` are met below some condition by finite subsets of this
submodel. Such posets are proper, since the parameter can be removed, and they give bounding
extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It was adapted by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {c p N X D θ : ZFSet.{u}}

/-- Countably many open dense sets belonging to a countable elementary submodel `N` which contains
`c` are met below some condition by finite subsets of `N`. -/
@[expose] def ReflectingFor (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (c : ZFSet.{u}) : Prop :=
  ∀ θ N, Model V θ N → c ∈ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V, (∀ n : ℕ, sectionOf D (zfNat n) ∈ N) →
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ Q.P) →
    (∀ n a b, ZFSet.pair n a ∈ D → Q.Le b a → ZFSet.pair n b ∈ D) →
    (∀ (n : ℕ), ∀ r ∈ Q.P, ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ (∀ n a, ZFSet.pair n a ∈ A → a ∈ N) ∧
      ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
        ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

/-- At each reflection step the chosen condition also satisfies `F` for the submodel. -/
@[expose] def ReflectingForWith (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (c : ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ θ N, Model V θ N → c ∈ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V, (∀ n : ℕ, sectionOf D (zfNat n) ∈ N) →
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ Q.P) →
    (∀ n a b, ZFSet.pair n a ∈ D → Q.Le b a → ZFSet.pair n b ∈ D) →
    (∀ (n : ℕ), ∀ r ∈ Q.P, ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ F N q ∧ ∃ A ∈ V, A ⊆ D ∧
        (∀ n a, ZFSet.pair n a ∈ A → a ∈ N) ∧
      ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧
        ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

/-- Forget the additional property of the chosen conditions. -/
theorem ReflectingForWith.toReflectingFor {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : ReflectingForWith V Q c F) : ReflectingFor V Q c := by
  intro θ N hm hcN hP hL D hD hDN hsub hopen hdense p hpN hp
  obtain ⟨q, hle, _, h⟩ := hQ θ N hm hcN hP hL D hD hDN hsub hopen hdense p hpN hp
  exact ⟨q, hle, h⟩

/-- The submodels containing the parameter have generic conditions satisfying `F`. -/
theorem ReflectingForWith.exists_generic {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : ReflectingForWith V Q c F) (hm : Model V θ N) (hcN : c ∈ N)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (hpN : p ∈ N) (hp : p ∈ Q.P) :
    ∃ q ∈ Q.P, Q.Le q p ∧ IsNGenericIn V Q N q ∧ F N q := by
  have hel := hm.elem
  have hNV := hel.1
  have hPV := Q.P_mem
  have hle := definable_le Q
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpN hel.2.1
  let Dense d := d ⊆ Q.P ∧ ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x
  let D := ZFSet.pairSep (fun n a ↦ ∀ d ∈ N, ZFSet.pair n d ∈ e → Dense d → ∃ x ∈ d, Q.Le a x)
    ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by unfold Dense; zfdef [hle]) omega_mem hPV
  have hDi {n a} : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧
      ∀ d ∈ N, ZFSet.pair n d ∈ e → Dense d → ∃ x ∈ d, Q.Le a x := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hent (n : ℕ) : ∃ d ∈ N, ZFSet.pair (zfNat n) d ∈ e ∧
      ∀ d', ZFSet.pair (zfNat n) d' ∈ e → d' = d := by
    obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega n)
    exact ⟨d, (ZFSet.pair_mem_prod.mp (hen.1.1 hd)).2, hd,
      fun d' h ↦ (isFunction_of_isFunc hen.1).2 _ _ _ h hd⟩
  obtain ⟨q, hqp, hF, A, -, hAD, hAN, hA⟩ := hQ θ N hm hcN hP hL D hD (fun n ↦ by
      obtain ⟨d, hdN, hd, huniq⟩ := hent n
      by_cases hden : Dense d
      · have : sectionOf D (zfNat n) = ZFSet.sep (fun a ↦ ∃ x ∈ d, Q.Le a x) Q.P := by
          ext a
          rw [mem_sectionOf, hDi, ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨h.2.1, h.2.2 d hdN hd hden⟩, fun h ↦ ⟨zfNat_mem_omega n, h.1,
            fun d' _ h' _ ↦ huniq d' h' ▸ h.2⟩⟩
        rw [this]
        exact elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hel hP
          (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)) [d, Q.le] (by simp [hdN, hL])
          fun _ _ ↦ Iff.rfl
      · have : sectionOf D (zfNat n) = Q.P := by
          ext a
          rw [mem_sectionOf, hDi]
          exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨zfNat_mem_omega n, h,
            fun d' _ h' h'' ↦ (hden (huniq d' h' ▸ h'')).elim⟩⟩
        exact this ▸ hP)
    (fun n a h ↦ (hDi.mp h).2.1) (fun n a b h hb ↦ by
      obtain ⟨hn, -, h⟩ := hDi.mp h
      refine hDi.mpr ⟨hn, hb.mem_left, fun d hd hnd hden ↦ ?_⟩
      obtain ⟨x, hx, hax⟩ := h d hd hnd hden
      exact ⟨x, hx, hb.trans hax⟩) (fun n r hr ↦ by
      obtain ⟨d, hdN, hd, huniq⟩ := hent n
      by_cases hden : Dense d
      · obtain ⟨a, ha, har⟩ := hden.2 r hr
        exact ⟨a, hDi.mpr ⟨zfNat_mem_omega n, har.mem_left, fun d' _ h' _ ↦
          ⟨a, huniq d' h' ▸ ha, .refl har.mem_left⟩⟩, har⟩
      · exact ⟨r, hDi.mpr ⟨zfNat_mem_omega n, hr,
          fun d' _ h' h'' ↦ (hden (huniq d' h' ▸ h'')).elim⟩, .refl hr⟩) p hpN hp
  refine ⟨q, hqp.mem_left, hqp, ⟨hqp.mem_left, fun d hdN hds hdd v hv ↦ ?_⟩, hF⟩
  obtain ⟨n, hn, hnd⟩ := hen.2 d hdN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, w, hw, hwv, hwa⟩ := (hA n).2 v hv
  obtain ⟨x, hx, hax⟩ := (hDi.mp (hAD ha)).2.2 d hdN hnd ⟨hds, hdd⟩
  obtain ⟨x, hxN, hx⟩ := hm.pick (hm.section_mem hdN hL (hAN _ _ ha))
    ⟨x, ZFSet.mem_sep.mpr ⟨hx, hax⟩⟩
  obtain ⟨hx, hax⟩ := ZFSet.mem_sep.mp hx
  exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, hxN⟩, w, hw, hwv, hwa.trans hax⟩

/-- The submodels which contain the parameter have generic conditions. -/
theorem ReflectingFor.exists_generic (hQ : ReflectingFor V Q c) (hm : Model V θ N) (hcN : c ∈ N)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (hpN : p ∈ N) (hp : p ∈ Q.P) :
    ∃ q ∈ Q.P, Q.Le q p ∧ IsNGenericIn V Q N q := by
  have hQ' : ReflectingForWith V Q c (fun _ _ ↦ True) := by
    intro θ N hm hcN hP hL D hD hDN hsub hopen hdense p hpN hp
    obtain ⟨q, hle, h⟩ := hQ θ N hm hcN hP hL D hD hDN hsub hopen hdense p hpN hp
    exact ⟨q, hle, trivial, h⟩
  obtain ⟨q, hq, hle, hg, _⟩ := hQ'.exists_generic hm hcN hP hL hpN hp
  exact ⟨q, hq, hle, hg⟩

/-- A trace has generic conditions satisfying `F`, which can refer to the trace itself. -/
private def GenericsWith (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (X P le : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, p ∈ X → ∃ q ∈ P, ZFSet.pair q p ∈ le ∧ F X P q ∧
    ∀ E ∈ X, E ⊆ P → (∀ x ∈ P, ∃ y ∈ E, ZFSet.pair y x ∈ le) → ∀ r ∈ P, ZFSet.pair r q ∈ le →
      ∃ a ∈ E, a ∈ X ∧ ∃ z ∈ P, ZFSet.pair z r ∈ le ∧ ZFSet.pair z a ∈ le

private theorem pure_genericsWith {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : PureDelta0 fun ρ ↦ F (ρ 0) (ρ 1) (ρ 2)) :
    PureFormula fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      GenericsWith F (ρ 0) (ρ 1) (ρ 2) := by
  unfold GenericsWith
  open CanjarIteration in pure_terms
  exact (hF.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).toPureFormula

/-- Remove the parameter from generic conditions while retaining a bounded property of the
condition and the trace of the submodel on the poset and its powerset. -/
theorem exists_generic_of_param_with {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hc : c ∈ V) (hF : PureDelta0 fun ρ ↦ F (ρ 0) (ρ 1) (ρ 2))
    (hm : Model V θ N) (hpow : powersetIn V Q.P ∈ heredCardLtIn V θ)
    (hP : Q.P ∈ N) (hle : Q.le ∈ N) (hpN : p ∈ N) (hp : p ∈ Q.P)
    (h : ∀ θ N, Model V θ N → c ∈ N → Q.P ∈ N → Q.le ∈ N →
      ∀ p ∈ N, p ∈ Q.P → ∃ q ∈ Q.P, Q.Le q p ∧ IsNGenericIn V Q N q ∧
        F (N ∩ (Q.P ∪ powersetIn V Q.P)) Q.P q) :
    ∃ q ∈ Q.P, Q.Le q p ∧ IsNGenericIn V Q N q ∧ F (N ∩ (Q.P ∪ powersetIn V Q.P)) Q.P q := by
  have hPV := Q.P_mem
  let A := Q.P ∪ powersetIn V Q.P
  have hA : A ∈ N := elemSubmodel_union_mem hm.mem hm.regular hm.omega hm.elem.2.2 hP
    (elemSubmodel_powersetIn_mem hm.mem hm.regular hm.elem.2.2 hPV hP hpow)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | _ => Q.le
  have hρ (i) : ρ i ∈ N := by rcases i with _ | i <;> assumption
  have hz := pair_mem hc (pair_mem hPV Q.le_mem)
  have key : GenericsWith F (N ∩ A) Q.P Q.le := by
    refine trace_of_param (ρ := ρ) (pure_genericsWith hF) hm hA hρ (fun Y _ h ↦ h) hz
      fun θ' N' hm' hz' p hp hpN ↦ ?_
    obtain ⟨hc', hz'⟩ := hm'.unpair hz'
    obtain ⟨hP', hle'⟩ := hm'.unpair hz'
    obtain ⟨q, hq, hqp, ⟨_, hg⟩, hqF⟩ := h θ' N' hm' hc' hP' hle' p (ZFSet.mem_inter.mp hpN).1 hp
    refine ⟨q, hq, hqp, hqF, fun E hE hEP hEd r _ hr ↦ ?_⟩
    obtain ⟨a, ha, h⟩ := hg E (ZFSet.mem_inter.mp hE).1 hEP hEd r hr
    obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
    exact ⟨a, ha, ZFSet.mem_inter.mpr ⟨haN, ZFSet.mem_union.mpr (.inl (hEP ha))⟩, h⟩
  obtain ⟨q, hq, hqp, hqF, hg⟩ := key p hp
    (ZFSet.mem_inter.mpr ⟨hpN, ZFSet.mem_union.mpr (.inl hp)⟩)
  refine ⟨q, hq, hqp, ⟨hq, fun E hE hEP hEd r hr ↦ ?_⟩, hqF⟩
  obtain ⟨a, ha, haN, h⟩ := hg E (ZFSet.mem_inter.mpr ⟨hE, ZFSet.mem_union.mpr (.inr
    ((mem_powersetIn hPV).mpr ⟨hm.trans hE, hEP⟩))⟩) hEP hEd r hr.mem_left hr
  exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, (ZFSet.mem_inter.mp haN).1⟩, h⟩

/-- **Properness with a parameter.** If the submodels which contain a given parameter have generic
conditions, then the poset is proper. -/
theorem isProperIn_of_param (hc : c ∈ V) (h : ∀ θ N, Model V θ N → c ∈ N → Q.P ∈ N → Q.le ∈ N →
    ∀ p ∈ N, p ∈ Q.P → ∃ q ∈ Q.P, Q.Le q p ∧ IsNGenericIn V Q N q) : IsProperIn V Q := by
  intro θ hθ hreg h1 hpow N hN hP hle p hp hpN
  have hm : Model V θ N := ⟨hθ, hreg, h1, hN⟩
  have hTrue : PureDelta0 fun _ : ℕ → ZFSet.{u} ↦ True :=
    (PureDelta0.eq 0 0).of_iff fun _ ↦ by simp
  obtain ⟨q, hq, hqp, hg, _⟩ := exists_generic_of_param_with (F := fun _ _ _ ↦ True)
    hc hTrue hm hpow hP hle hpN hp fun θ N hm hcN hP hL p hpN hp ↦ by
      obtain ⟨q, hq, hqp, hg⟩ := h θ N hm hcN hP hL p hpN hp
      exact ⟨q, hq, hqp, hg, trivial⟩
  exact ⟨q, hq, hqp, hg⟩

/-- Reflecting posets with a parameter are proper. -/
theorem ReflectingFor.isProperIn (hc : c ∈ V) (hQ : ReflectingFor V Q c) : IsProperIn V Q :=
  isProperIn_of_param hc fun _ _ hm hcN hP hL _ hpN hp ↦ hQ.exists_generic hm hcN hP hL hpN hp

/-- Tables of reflecting posets hit sequences of finite sets. -/
theorem ReflectingFor.exists_hit (hc : c ∈ V) (hQ : ReflectingFor V Q c) (hD : Table Q p X D)
    (hp : p ∈ Q.P) : ∃ q, Q.Le q p ∧ ∃ S, Fat V X S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n := by
  have hDm := hD.mem
  have hX := hD.set
  have hP := Q.P_mem
  have hpV := trans hP hp
  have hle := definable_le Q
  let R j s := (¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨ ∃ x ∈ X, ZFSet.pair s (ZFSet.pair j x) ∈ D
  have hR : Definable2 V R := by unfold R; zfdef [hle]
  let E := ZFSet.pairSep R ZFSet.omega Q.P
  have hE : E ∈ V := pairSep_mem hR omega_mem hP
  have hEi {j s} : ZFSet.pair j s ∈ E ↔ j ∈ ZFSet.omega ∧ s ∈ Q.P ∧ R j s := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [c, Q.P, Q.le, E, p]) (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl | rfl)
    exacts [hc, hP, Q.le_mem, hE, hpV])
  have hPN := hN Q.P (by simp)
  obtain ⟨q, hqp, A, hA, hAE, -, hAs⟩ := hQ θ N hm (hN c (by simp)) hPN (hN Q.le (by simp)) E hE
    (fun n ↦ by
      have hn := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
        (zfNat_mem_omega n)
      have h := hm.section_mem hPN (hN E (by simp)) hn
      have : sectionOf E (zfNat n) = ZFSet.sep (fun s ↦ ZFSet.pair (zfNat n) s ∈ E) Q.P := by
        ext s
        rw [mem_sectionOf, ZFSet.mem_sep]
        exact ⟨fun h ↦ ⟨(hEi.mp h).2.1, h⟩, And.right⟩
      exact this ▸ h)
    (fun _ _ h ↦ (hEi.mp h).2.1) (fun j a b h hb ↦ by
      obtain ⟨hj, -, h | ⟨x, hx, h⟩⟩ := hEi.mp h
      · exact hEi.mpr ⟨hj, hb.mem_left, .inl fun ⟨t, ht, htb, htp⟩ ↦ h ⟨t, ht, htb.trans hb, htp⟩⟩
      · exact hEi.mpr ⟨hj, hb.mem_left, .inr ⟨x, hx, hD.down _ _ _ _ h hb⟩⟩)
    (fun n r hr ↦ by
      by_cases h : ∃ t ∈ Q.P, Q.Le t r ∧ Q.Le t p
      · obtain ⟨t, ht, htr, htp⟩ := h
        obtain ⟨a, hat, x, hx⟩ := hD.dense _ (zfNat_mem_omega n) t htp
        exact ⟨a, hEi.mpr ⟨zfNat_mem_omega n, hat.mem_left, .inr ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩⟩,
          hat.trans htr⟩
      · exact ⟨r, hEi.mpr ⟨zfNat_mem_omega n, hr, .inl h⟩, .refl hr⟩) p (hN p (by simp)) hp
  let S := ZFSet.pairSep (fun i x ↦ ∃ s ∈ Q.P, ZFSet.pair i s ∈ A ∧
    ZFSet.pair s (ZFSet.pair i x) ∈ D) ZFSet.omega X
  have hS : S ∈ V := pairSep_mem (by zfdef) omega_mem hX
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ X ∧ ∃ s ∈ Q.P, ZFSet.pair i s ∈ A ∧
      ZFSet.pair s (ZFSet.pair i x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  refine ⟨q, hqp, S, ⟨hS, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun i hi s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · refine ((hAs i).1.biUnion (t := fun s ↦ {x | ZFSet.pair s (ZFSet.pair (zfNat i) x) ∈ D})
      fun s _ ↦ Set.Subsingleton.finite fun x hx y hy ↦ hD.uniq _ _ _ _ hx hy).subset fun x hx ↦ ?_
    obtain ⟨-, -, s, -, ha, h⟩ := hSi.mp hx
    exact Set.mem_biUnion (x := s) ha h
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨a, ha, v, hv, hvs, hva⟩ := (hAs i).2 s hs
    obtain ⟨-, haP, h | ⟨x, hx, hxD⟩⟩ := hEi.mp (hAE ha)
    · exact (h ⟨v, hv, hva, hvs.trans (hs.trans hqp)⟩).elim
    · exact ⟨v, hvs, x, hD.down _ _ _ _ hxD hva, hSi.mpr ⟨hi, hx, a, haP, ha, hxD⟩⟩

/-- Reflecting posets with a parameter give bounding extensions. -/
theorem ReflectingFor.bounding (hc : c ∈ V) (hQ : ReflectingFor V Q c) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) : Bounding V (genericExtension V Q.P G) :=
  bounding_of_hit hG fun _ _ _ hD hp ↦ hQ.exists_hit hc hD hp

end TopologyByExample.Forcing.CompactLSpaces
