/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.CohenSymmetry.Matrix
public import TopologyByExample.OpenProblems.Resolved.FanModel

/-!
# Matching small families of functions in a Cohen extension

Let `κ` be a regular limit cardinal of the ground model, closed under cardinal successors. After
adding `κ` Cohen reals, for every family of fewer than `κ` functions on the natural numbers there
is one function which agrees with each of them at some place: the coordinates used by names for the
family are bounded in `κ`, and later coordinates give the function.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.CohenMatch

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry
open TopologyByExample.Forcing (isOrdinal_omega zfNat_mem_iff)

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The second coordinate of a pair in the model lies in the model. -/
theorem snd_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M) : b ∈ M :=
  trans (M := M) (trans (M := M) h (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))

/-- The domain of a set of pairs is not larger than the set. -/
theorem hasInjectionIn_dom {E : ZFSet.{u}} (hE : E ∈ M)
    (hp : ∀ e ∈ E, ∃ x y, e = ZFSet.pair x y) : HasInjectionIn M (dom E) E := by
  have hd : dom E ∈ M := dom_mem hE
  refine hasInjectionIn_of_hasSurjectionIn hd hE ⟨ZFSet.pairSep (fun e x ↦ ∃ y ∈ M,
    e = ZFSet.pair x y) E (dom E), pairSep_mem ?_ hE hd, ⟨fun p hp ↦ ?_, fun e he ↦ ?_⟩,
    fun x hx ↦ ?_⟩
  · exact DefinablePred.ex (P := fun ρ ↦ ρ 1 = ZFSet.pair (ρ 2) (ρ 0))
      (Delta0Pred.isPair trans nonempty 2 0 1).toDefinable
  · obtain ⟨e, he, x, hx, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨he, hx⟩
  · obtain ⟨x, y, rfl⟩ := hp e he
    refine ⟨x, ZFSet.mem_pairSep.mpr ⟨_, he, x, mem_dom.mpr ⟨y, he⟩, rfl, y,
      snd_mem (trans hE he), rfl⟩, fun x' hx' ↦ ?_⟩
    obtain ⟨_, _, _, _, h, _, _, h'⟩ := ZFSet.mem_pairSep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact (ZFSet.pair_inj.mp h').1.symm
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨_, hy, ZFSet.mem_pairSep.mpr ⟨_, hy, x, hx, rfl, y,
      snd_mem (trans hE hy), rfl⟩⟩

/-- Above every element of a regular uncountable cardinal there are infinitely many elements. -/
theorem exists_columns {κ γ : ZFSet.{u}} (hκ : κ ∈ M) (hreg : IsRegularCardinalIn M κ)
    (hω : ZFSet.omega ∈ κ) (hγ : γ ∈ κ) :
    ∃ j ∈ M, IsInjection ZFSet.omega κ j ∧ ∀ m ∈ ZFSet.omega, apply j m ∉ γ := by
  have hX : κ \ γ ∈ M := sdiff_mem hκ (trans hκ hγ)
  have hW : ZFSet.omega ∈ M := omega_mem
  have hno : ¬ HasInjectionIn M (κ \ γ) ZFSet.omega := by
    intro hi
    obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hκ hreg hω hX
      (fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1) ⟨_, hω, hi⟩
    have hκo := hreg.1.1
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hβ) (hκo.mem hγ) with h | h | h
    · exact ZFSet.mem_asymm h (hb γ (ZFSet.mem_sdiff.mpr ⟨hγ, ZFSet.mem_irrefl _⟩))
    · exact ZFSet.mem_irrefl _ (hb β (ZFSet.mem_sdiff.mpr ⟨hβ, h ▸ ZFSet.mem_irrefl _⟩))
    · exact ZFSet.mem_irrefl _ (hb β (ZFSet.mem_sdiff.mpr ⟨hβ, ZFSet.mem_asymm h⟩))
  have hs := cardSuccIn_mem hW
  obtain ⟨j, hj, hji⟩ := hasInjectionIn_trans hW hs hX
    (hasInjectionIn_of_subset hW ((isOrdinal_cardSuccIn hW).isTransitive _
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)))
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hX hW hno)
  refine ⟨j, hj, ⟨⟨fun p hp ↦ ?_, hji.1.2⟩, fun x hx y hy z hz h1 h2 ↦ hji.2 x hx y hy z
    (ZFSet.pair_mem_prod.mp (hji.1.1 h1)).2 h1 h2⟩, fun m hm ↦
      (ZFSet.mem_sdiff.mp (apply_mem_codomain hji.1 hm)).2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hji.1.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).1⟩

variable {κ : ZFSet.{u}} (hκ : κ ∈ M)

/-- The condition which makes the `m`-th column the first one with a one at the place `n`. -/
theorem exists_condition {j n : ZFSet.{u}} (hj : IsInjection ZFSet.omega κ j)
    (hn : n ∈ ZFSet.omega) (m : ℕ) : ∃ e ∈ (cohenPoset M κ hκ).P,
      Bit e (apply j (zfNat m)) n (zfNat 1) ∧
      (∀ k < m, Bit e (apply j (zfNat k)) n (zfNat 0)) ∧
      ∀ i l b, Bit e i l b → l = n ∧ ∃ k ∈ ZFSet.omega, i = apply j k := by
  let F (k : ℕ) : ZFSet.{u} :=
    ZFSet.pair (ZFSet.pair (apply j (zfNat k)) n) (zfNat (if k = m then 1 else 0))
  have hF (k : ℕ) : F k ∈ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) := by
    refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨apply_mem_codomain hj.1 (zfNat_mem_omega k), hn⟩, zfNat_mem_iff.mpr ?_⟩
    split_ifs <;> decide
  have hprod : ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) ∈ M :=
    prod_mem (prod_mem hκ omega_mem) (trans omega_mem (zfNat_mem_omega 2))
  have hfin : (F '' {k | k ≤ m}).Finite := (Set.finite_le_nat m).image F
  obtain ⟨e, he, _, hmem⟩ := exists_isFiniteIn_of_finite (M := M) hfin (by
    rintro _ ⟨k, _, rfl⟩
    exact trans hprod (hF k))
  have hjinj {k l : ℕ} (h : apply j (zfNat k) = apply j (zfNat l)) : k = l :=
    zfNat_injective (hj.2 _ (zfNat_mem_omega k) _ (zfNat_mem_omega l) _
      (apply_mem_codomain hj.1 (zfNat_mem_omega k)) (graph hj.1 (zfNat_mem_omega k))
      (h ▸ graph hj.1 (zfNat_mem_omega l)))
  refine ⟨e, (mem_cohenPoset_P hκ).mpr ⟨he, fun x hx ↦ ?_, ⟨fun x hx ↦ ?_, fun x y z hy hz ↦ ?_⟩,
    isFiniteIn_of_finite (dom_mem he) (finite_dom (hfin.subset fun x hx ↦ (hmem x).mp hx))⟩,
    ?_, ?_, ?_⟩
  · obtain ⟨k, _, rfl⟩ := (hmem x).mp hx
    exact hF k
  · obtain ⟨k, _, rfl⟩ := (hmem x).mp hx
    exact ⟨_, _, rfl⟩
  · obtain ⟨k, _, hk⟩ := (hmem _).mp hy
    obtain ⟨l, _, hl⟩ := (hmem _).mp hz
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hk
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp hl
    rw [hjinj (ZFSet.pair_inj.mp (h1.trans h2.symm)).1]
  · exact (hmem _).mpr ⟨m, le_refl m, by simp only [F, ↓reduceIte]⟩
  · exact fun k hk ↦ (hmem _).mpr ⟨k, hk.le, by simp only [F, hk.ne, ↓reduceIte]⟩
  · intro i l b h
    obtain ⟨k, _, hk⟩ := (hmem _).mp h
    obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp hk
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
    exact ⟨h3.symm, _, zfNat_mem_omega k, h2.symm⟩

end Ground

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
  (hreg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)

include hreg hω in
/-- Membership of the elements of a small set of the ground model in a set of the extension is
decided by conditions with bounded support. -/
theorem exists_bounded_hits {W X μ : ZFSet.{u}} (hW : W ∈ M.carrier) (hμ : μ ∈ κ)
    (hμc : IsCardinalIn M.carrier μ) (hωμ : ZFSet.omega ⊆ μ) (hWμ : HasInjectionIn M.carrier W μ)
    (hX : X ∈ (M.extend _ hG).carrier) : ∃ H ∈ M.carrier, ∃ γ ∈ κ,
      (∀ d a, ZFSet.pair d a ∈ H → ∀ i n b, Bit a i n b → i ∈ γ) ∧
      ∀ d ∈ W, (d ∈ X ↔ ∃ a ∈ G, ZFSet.pair d a ∈ H) := by
  let P := cohenPoset M.carrier κ hκ
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hμM := trans hκ hμ
  obtain ⟨τ, hτ, hname, rfl⟩ := hX
  obtain ⟨F, hF, _, he⟩ := ccc_nice_antichain_map M P hW hτ hname
  obtain ⟨hFM, hf⟩ := (mem_funsIn hW (antichainsIn_mem P)).mp hF
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  let Y := ZFSet.sUnion (ran F)
  have hY : Y ∈ M.carrier := sUnion_mem (ran_mem hFM)
  have hYP : Y ⊆ P.P := fun a ha ↦ by
    obtain ⟨s, hs, has⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨d, hd, rfl⟩ := (range_iff hf).mp hs
    exact ((mem_antichainsIn P).mp (apply_mem_codomain hf hd)).2.1 has
  have hcount {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : IsCountableIn M.carrier s) :
      HasInjectionIn M.carrier s μ :=
    hasInjectionIn_trans hs omega_mem hμM h (hasInjectionIn_of_subset omega_mem hωμ)
  have hYμ : HasInjectionIn M.carrier Y μ :=
    hasInjectionIn_sUnion_of_indexed_card hμM hμc hωμ hW hWμ hFM (isFunction_of_isFunc hf)
      (dom_eq_of_isFunc hf) fun d hd ↦ by
        obtain ⟨hs, ha⟩ := (mem_antichainsIn P).mp (apply_mem_codomain hf hd)
        exact hcount hs (hccc _ hs ha)
  have hEμ : HasInjectionIn M.carrier (dom (ZFSet.sUnion Y)) μ :=
    hasInjectionIn_dom_sUnion hμM hμc hωμ hY hYμ fun a ha ↦
      hcount (dom_mem (ht hY ha)) (isCountableIn_of_isFiniteIn (dom_mem (ht hY ha))
        ((mem_cohenPoset_P hκ).mp (hYP ha)).2.2.2)
  have hEM := dom_mem (sUnion_mem hY)
  have hEsub : dom (ZFSet.sUnion Y) ⊆ ZFSet.prod κ ZFSet.omega := fun x hx ↦ by
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    obtain ⟨a, ha, hab⟩ := ZFSet.mem_sUnion.mp hb
    exact (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκ).mp (hYP ha)).2.1 hab)).1
  obtain ⟨γ, hγ, hb⟩ := exists_bound_lt_of_regular hκ hreg hω (dom_mem hEM)
    (fun i hi ↦ by
      obtain ⟨n, hn⟩ := mem_dom.mp hi
      exact (ZFSet.pair_mem_prod.mp (hEsub hn)).1)
    ⟨μ, hμ, hasInjectionIn_trans (dom_mem hEM) hEM hμM (hasInjectionIn_dom hEM fun e he ↦ by
      obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hEsub he)
      exact ⟨x, y, rfl⟩) hEμ⟩
  have hd : Definable2 M.carrier (fun d a ↦ ∃ s ∈ M.carrier, ZFSet.pair d s ∈ F ∧ a ∈ s) :=
    DefinablePred.ex ((Delta0Pred.pair_mem_const ht hn hFM 1 0).toDefinable.and
      (DefinablePred.mem hn 2 0))
  refine ⟨_, pairSep_mem hd hW P.P_mem, γ, hγ, fun d a h i n b hbit ↦ hb i ?_, fun d hd ↦ ?_⟩
  · obtain ⟨_, _, _, _, hp, s, _, hs, has⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact mem_dom.mpr ⟨n, mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨a,
      ZFSet.mem_sUnion.mpr ⟨s, mem_ran.mpr ⟨_, hs⟩, has⟩, hbit⟩⟩⟩
  · rw [he d hd G hG]
    constructor
    · rintro ⟨a, ha, haG⟩
      exact ⟨a, haG, ZFSet.mem_pairSep.mpr ⟨d, hd, a, hG.subset haG, rfl, _,
        apply_mem hFM (ht hW hd), graph hf hd, ha⟩⟩
    · rintro ⟨a, haG, ha⟩
      obtain ⟨d', _, a', _, hp, s, _, hs, has⟩ := ZFSet.mem_pairSep.mp ha
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨a, apply_eq_of_mem (isFunction_of_isFunc hf) hs ▸ has, haG⟩

/-- The first column `j m` with a one at the place `n` in the set of bits `c`. -/
def First (c j o z n m : ZFSet.{u}) : Prop :=
  (∃ i, ZFSet.pair m i ∈ j ∧ Bit c i n o) ∧ ∀ k ∈ m, ∃ i, ZFSet.pair k i ∈ j ∧ Bit c i n z

/-- The first column with a one is definable. -/
theorem first_def {E : Set ZFSet.{u}} [TransitiveModel E] {j o z : ZFSet.{u}}
    (hj : j ∈ E) (ho : o ∈ E) (hz : z ∈ E) (c n m : ℕ) :
    DefinablePred E (fun ρ ↦ First (ρ c) j o z (ρ n) (ρ m)) := by
  have ht := trans (M := E)
  have hn := nonempty (M := E)
  have h1 : DefinablePred E (fun ρ ↦ ∃ i ∈ E, ZFSet.pair (ρ m) i ∈ j ∧
      Bit (ρ c) i (ρ n) o) :=
    DefinablePred.ex ((Delta0Pred.pair_mem_const ht hn hj (m + 1) 0).toDefinable.and
      ((bit_def (c + 2) 1 (n + 2) 0).spec ho))
  have h2 : DefinablePred E (fun ρ ↦ ∀ k ∈ ρ m, ∃ i ∈ E, ZFSet.pair k i ∈ j ∧
      Bit (ρ c) i (ρ n) z) :=
    DefinablePred.ball ht m (DefinablePred.ex
      ((Delta0Pred.pair_mem_const ht hn hj 1 0).toDefinable.and
        ((bit_def (c + 3) 1 (n + 3) 0).spec hz)))
  refine (h1.and h2).of_iff fun ρ _ ↦ ?_
  have hm {k i : ZFSet.{u}} (h : ZFSet.pair k i ∈ j) : i ∈ E := snd_mem (ht hj h)
  exact and_congr ⟨fun ⟨i, _, h⟩ ↦ ⟨i, h⟩, fun ⟨i, h⟩ ↦ ⟨i, hm h.1, h⟩⟩
    (forall₂_congr fun k _ ↦ ⟨fun ⟨i, _, h⟩ ↦ ⟨i, h⟩, fun ⟨i, h⟩ ↦ ⟨i, hm h.1, h⟩⟩)

/-- The conditions which decide one value of the row `ξ` and give the same first column. -/
def Decides (P : ForcingPoset M.carrier) (H j ξ r : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
    (∃ a ∈ P.P, ZFSet.pair (ZFSet.pair (ZFSet.pair ξ n) m) a ∈ H ∧ P.Le r a) ∧
      First r j (zfNat 1) (zfNat 0) n m

/-- Deciding a value is definable. -/
theorem decides_def (P : ForcingPoset M.carrier) {H j ξ : ZFSet.{u}} (hH : H ∈ M.carrier)
    (hj : j ∈ M.carrier) (hξ : ξ ∈ M.carrier) : Definable1 M.carrier (Decides M P H j ξ) := by
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have hq : DefinablePred M.carrier (fun ρ ↦
      ZFSet.pair (ZFSet.pair (ZFSet.pair ξ (ρ 2)) (ρ 1)) (ρ 0) ∈ H) := by
    have h : DefinablePred M.carrier (fun ρ ↦ ∃ t ∈ M.carrier, t = ZFSet.pair ξ (ρ 2) ∧
        Bit H t (ρ 1) (ρ 0)) :=
      DefinablePred.ex (((Delta0Pred.isPair ht hn 0 4 1).toDefinable.spec hξ).and
        ((bit_def 0 1 3 2).spec hH))
    exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h, hb⟩ ↦ h ▸ hb,
      fun hb ↦ ⟨_, pair_mem hξ (hρ 2), rfl, hb⟩⟩
  exact DefinablePred.bex_const ht ho (DefinablePred.bex_const ht ho
    ((DefinablePred.bex_const ht P.P_mem (hq.and (P.delta0_le 3 0).toDefinable)).and
      (first_def hj (ht ho (zfNat_mem_omega 1)) (ht ho (zfNat_mem_omega 0)) 2 1 0)))

include hG in
/-- Every element of the filter has an extension which decides a value. -/
theorem exists_decides {H j γ α F ξ p : ZFSet.{u}} (hj : IsInjection ZFSet.omega κ j)
    (hjγ : ∀ m ∈ ZFSet.omega, apply j m ∉ γ)
    (hb : ∀ d a, ZFSet.pair d a ∈ H → ∀ i n b, Bit a i n b → i ∈ γ)
    (hhit : ∀ d ∈ ZFSet.prod (ZFSet.prod α ZFSet.omega) ZFSet.omega,
      (d ∈ F ↔ ∃ a ∈ G, ZFSet.pair d a ∈ H))
    (hF : ZFSet.IsFunc (ZFSet.prod α ZFSet.omega) ZFSet.omega F) (hξ : ξ ∈ α)
    (hp : p ∈ G) : ∃ r ∈ (cohenPoset M.carrier κ hκ).P, (cohenPoset M.carrier κ hκ).Le r p ∧
      Decides M (cohenPoset M.carrier κ hκ) H j ξ r := by
  have hpP := hG.subset hp
  obtain ⟨k, hk⟩ : ∃ k : ℕ, ∀ i b, ¬ Bit p i (zfNat k) b := by
    by_contra hc
    push Not at hc
    choose i b hib using hc
    refine Set.infinite_range_of_injective (f := fun k ↦
      ZFSet.pair (ZFSet.pair (i k) (zfNat.{u} k)) (b k)) (fun k l h ↦ ?_)
      ((finite_bits hκ hpP).subset ?_)
    · exact zfNat_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).2
    · rintro _ ⟨k, rfl⟩
      exact hib k
  have hkω := zfNat_mem_omega.{u} k
  have hd := ZFSet.pair_mem_prod.mpr ⟨hξ, hkω⟩
  have hm := apply_mem_codomain hF hd
  obtain ⟨l, hl⟩ := mem_omega_iff.mp hm
  obtain ⟨a, ha, haH⟩ := (hhit _ (ZFSet.pair_mem_prod.mpr ⟨hd, hm⟩)).mp (graph hF hd)
  obtain ⟨s, hs, hsp, hsa⟩ := hG.directed hp ha
  have hpa := compatible_union hκ ⟨s, hG.subset hs, hsp, hsa⟩
  obtain ⟨e, he, h1, h0, hsupp⟩ := exists_condition hκ hj hkω l
  have hc : (cohenPoset M.carrier κ hκ).Compat (p ∪ a) e := by
    refine compatible_of_bits hκ hpa he fun i n u v hu hv ↦ ?_
    obtain ⟨rfl, k', hk', rfl⟩ := hsupp _ _ _ hv
    rcases ZFSet.mem_union.mp hu with h | h
    · exact absurd h (hk _ _)
    · exact absurd (hb _ _ haH _ _ _ h) (hjγ _ hk')
  have hr := compatible_union hκ hc
  have hle {q : ZFSet.{u}} (hq : q ∈ (cohenPoset M.carrier κ hκ).P) (h : q ⊆ p ∪ a ∪ e) :
      (cohenPoset M.carrier κ hκ).Le (p ∪ a ∪ e) q := (cohenPoset_le_iff hκ).mpr ⟨hr, hq, h⟩
  have her {x : ZFSet.{u}} (hx : x ∈ e) : x ∈ p ∪ a ∪ e := ZFSet.mem_union.mpr (.inr hx)
  refine ⟨_, hr, hle hpP fun x hx ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx))),
    _, hkω, _, hm, ⟨a, hG.subset ha, haH, hle (hG.subset ha) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hx)))⟩, ?_⟩
  rw [hl]
  refine ⟨⟨_, graph hj.1 (zfNat_mem_omega l), her h1⟩, fun k' hk' ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hk')
  exact ⟨_, graph hj.1 (zfNat_mem_omega i), her (h0 i (zfNat_mem_iff.mp hk'))⟩

include hreg hω in
/-- In the extension some function agrees at some place with each member of a small family. -/
theorem exists_match (hlim : ∀ β ∈ κ, cardSuccIn M.carrier β ∈ κ) {α F : ZFSet.{u}} (hα : α ∈ κ)
    (hF : F ∈ (M.extend _ hG).carrier)
    (hFf : ZFSet.IsFunc (ZFSet.prod α ZFSet.omega) ZFSet.omega F) :
    ∃ g ∈ (M.extend _ hG).carrier,
      (∀ n m m', ZFSet.pair n m ∈ g → ZFSet.pair n m' ∈ g → m = m') ∧
      ∀ ξ ∈ α, ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair ξ n) m ∈ F ∧ ZFSet.pair n m ∈ g := by
  let P := cohenPoset M.carrier κ hκ
  have hκo := hreg.1.1
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  obtain ⟨β, hβ, hαβ, hωβ⟩ : ∃ β ∈ κ, α ⊆ β ∧ ZFSet.omega ⊆ β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hα) (hκo.mem hω) with h | h | h
    · exact ⟨_, hω, isOrdinal_omega.isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, hω, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hα, fun _ h ↦ h, (hκo.mem hα).isTransitive _ h⟩
  have hβM := trans hκ hβ
  have hαM := trans hκ hα
  have hμ := hlim β hβ
  have hμM := trans hκ hμ
  have hμc := isCardinalIn_cardSuccIn hβM
  have hβμ : β ⊆ cardSuccIn M.carrier β :=
    hμc.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hβM (hκo.mem hβ))
  have hωμ : ZFSet.omega ⊆ cardSuccIn M.carrier β := fun x hx ↦ hβμ (hωβ hx)
  have hiω := hasInjectionIn_of_subset ho hωμ
  have hiα := hasInjectionIn_of_subset hαM fun x hx ↦ hβμ (hαβ hx)
  obtain ⟨H, hH, γ, hγ, hb, hhit⟩ := exists_bounded_hits M hκ hreg hω hG
    (prod_mem (prod_mem hαM ho) ho) hμ hμc hωμ
    (hasInjectionIn_prod_of_bounds hμM hμc hωμ (prod_mem hαM ho) ho
      (hasInjectionIn_prod_of_bounds hμM hμc hωμ hαM ho hiα hiω) hiω) hF
  obtain ⟨j, hj, hji, hjγ⟩ := exists_columns hκ hreg hω hγ
  let E := (M.extend P hG).carrier
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ E := subset_genericExtension P hG.one_mem hx
  let c := ZFSet.sUnion (genericSet P G)
  have hc : c ∈ E := sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter)
  have hcm {x : ZFSet.{u}} : x ∈ c ↔ ∃ p ∈ G, x ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hG.subset)
  have hcf {i n b b' : ZFSet.{u}} (h : Bit c i n b) (h' : Bit c i n b') : b = b' := by
    obtain ⟨p, hp, h⟩ := hcm.mp h
    obtain ⟨q, hq, h'⟩ := hcm.mp h'
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ((mem_cohenPoset_P hκ).mp (hG.subset hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hκ).mp hrp).2.2 h) (((cohenPoset_le_iff hκ).mp hrq).2.2 h')
  have h01 : zfNat.{u} 1 ≠ zfNat 0 := zfNat_ne_of_ne one_ne_zero
  have hd : Definable2 E (First c j (zfNat 1) (zfNat 0)) :=
    (first_def (up hj) (up (trans ho (zfNat_mem_omega 1)))
      (up (trans ho (zfNat_mem_omega 0))) 0 1 2).spec hc
  refine ⟨_, pairSep_mem hd (up ho) (up ho), fun n m m' h h' ↦ ?_, fun ξ hξ ↦ ?_⟩
  · obtain ⟨_, _, _, hm, he, ⟨i, hi, h1⟩, h0⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, _, _, hm', he, ⟨i', hi', h1'⟩, h0'⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hm) (isOrdinal_omega.mem hm')
      with h | h | h
    · obtain ⟨i₂, hi₂, h⟩ := h0' _ h
      exact absurd (hcf h1 ((isFunction_of_isFunc hji.1).2 _ _ _ hi₂ hi ▸ h)) h01
    · exact h
    · obtain ⟨i₂, hi₂, h⟩ := h0 _ h
      exact absurd (hcf h1' ((isFunction_of_isFunc hji.1).2 _ _ _ hi₂ hi' ▸ h)) h01
  · obtain ⟨r, hr, n, hn, m, hm, ⟨a, haP, haH, hra⟩, ⟨i, hi, h1⟩, h0⟩ :=
      hG.meets_of_refinements (decides_def M P hH hj (trans hαM hξ)) fun p hp ↦
        exists_decides M hκ hG hji hjγ hb hhit hFf hξ hp
    refine ⟨n, hn, m, hm, (hhit _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩, hm⟩)).mpr ⟨a, hG.upward hr haP hra, haH⟩,
      ZFSet.mem_pairSep.mpr ⟨_, hn, _, hm, rfl, ⟨i, hi, hcm.mpr ⟨r, hr, h1⟩⟩, fun k hk ↦ ?_⟩⟩
    obtain ⟨i, hi, h⟩ := h0 k hk
    exact ⟨i, hi, hcm.mpr ⟨r, hr, h⟩⟩

end TopologyByExample.OpenProblems.Resolved.CohenMatch
