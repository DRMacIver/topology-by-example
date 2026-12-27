/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Combinatorics.ClubIntersections
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Increasing dominating sequences of functions

* `Scale.exists_above`: countably many functions from `ω` to `ω` have a function eventually strictly
  above all of them.
* `Scale.exists_scale`: under the continuum hypothesis there is a sequence of functions of length
  `ω₁` which increases modulo finite sets and dominates every function.
* `EventuallyLe.trans_of`: eventual domination is transitive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Eventual domination is transitive on functions from `ω` to `ω`. -/
theorem EventuallyLe.trans_of {f g h : ZFSet.{u}} (h1 : EventuallyLe f g)
    (h2 : EventuallyLe g h) : EventuallyLe f h := by
  obtain ⟨a, ha, ha'⟩ := h1
  obtain ⟨b, hb, hb'⟩ := h2
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨_, zfNat_mem_omega (max a b), fun n hn hle x hx ↦
    hb' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_right a b) h))
      (ha' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_left a b) h)) hx)⟩

namespace Scale

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A function eventually strictly above countably many functions. -/
theorem exists_above {I W : ZFSet.{u}} (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N)
    (h : ∀ i ∈ I, ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      ZFSet.pair i (ZFSet.pair n b) ∈ W → b = a) :
    ∃ g ∈ omegaFunsIn N, ∀ i ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
      ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair n a) ∈ W → ∀ b ∈ ZFSet.omega.{u},
        ZFSet.pair n b ∈ g → a ∈ b := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨e, he, hei⟩ := hc
  have hb (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) (j : ℕ) : ∃ v ∈ ZFSet.omega.{u},
      ∀ k ∈ zfNat j, ∀ i ∈ I, ZFSet.pair i k ∈ e → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair n a) ∈ W → a ∈ v := by
    induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun k hk ↦ (ZFSet.notMem_empty k hk).elim⟩
    | succ j ih =>
      obtain ⟨v, hv, hvs⟩ := ih
      by_cases hj : ∃ i ∈ I, ZFSet.pair i (zfNat j) ∈ e
      · obtain ⟨i, hi, hij⟩ := hj
        obtain ⟨a, ha, haW⟩ := h i hi n hn
        obtain ⟨x, rfl⟩ := mem_omega_iff.mp hv
        obtain ⟨y, rfl⟩ := mem_omega_iff.mp ha
        refine ⟨zfNat (max x (y + 1)), zfNat_mem_omega _, fun k hk i' hi' hik b hb hbW ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · obtain rfl := hei.2 i hi i' hi' _ (zfNat_mem_omega j) hij hik
          rw [haW b hb hbW]
          exact zfNat_mem_iff.mpr (by omega)
        · exact zfNat_subset_iff.mpr (le_max_left _ _) (hvs k hk i' hi' hik b hb hbW)
      · refine ⟨v, hv, fun k hk i' hi' hik ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · exact (hj ⟨i', hi', hik⟩).elim
        · exact hvs k hk i' hi' hik
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n v ↦ ∀ k ∈ n, ∀ i ∈ I, ZFSet.pair i k ∈ e → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair n a) ∈ W → a ∈ v) hω hω (by
      unfold Definable2
      zfdef) fun n hn ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
        exact hb _ hn j
  refine ⟨g, (mem_funsIn hω hω).mpr ⟨hg, hgf⟩, fun i hi ↦ ?_⟩
  obtain ⟨k, hk, -⟩ := hei.1.2 i hi
  have hkω := (ZFSet.pair_mem_prod.mp (hei.1.1 hk)).2
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkω
  refine ⟨zfNat (j + 1), zfNat_mem_omega _, fun n hn hjn a ha haW b _ hnb ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hnb]
  exact hgs n hn _ (hjn (zfNat_mem_iff.mpr (Nat.lt_succ_self j))) i hi hk a ha haW

/-- `h` is eventually strictly above `g`. -/
@[expose] def Below (g h : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ g → ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ h → a ∈ b

/-- The relation used in the recursion. -/
@[expose] def Step (F f η r h : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ η, ∀ g ∈ F, ZFSet.pair ξ g ∈ r → Below g h) ∧ ∀ g ∈ F, ZFSet.pair η g ∈ f → Below g h

theorem definable_step {F f : ZFSet.{u}} (hF : F ∈ N) (hf : f ∈ N) :
    Definable3 N (Step F f) := by
  have hb (i j : ℕ) : DefinablePred N (fun ρ ↦ Below (ρ i) (ρ j)) := by
    unfold Below
    zfdef
  unfold Definable3 Step
  refine DefinablePred.and (.ball' (DefTerm.var _) (.ball' (DefTerm.const hF) (.imp ?_
    (hb 0 4)))) (DefinablePred.ball' (DefTerm.const hF) (DefinablePred.imp ?_ (hb 0 3)))
  all_goals zfdef

/-- The step of the recursion. -/
theorem exists_next {η T f : ZFSet.{u}} (hη : η ∈ aleph1In N) (hT : T ∈ N)
    (hTf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T) (hf : f ∈ N)
    (hff : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) f) : ∃ h ∈ omegaFunsIn N,
      (∀ ξ ∈ η, ∀ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T → Below g h) ∧
      ∀ g ∈ omegaFunsIn N, ZFSet.pair η g ∈ f → Below g h := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have hfun {g n a b : ZFSet.{u}} (hg : g ∈ omegaFunsIn N) (ha : ZFSet.pair n a ∈ g)
      (hb : ZFSet.pair n b ∈ g) : a = b :=
    (isFunction_of_isFunc ((mem_funsIn hω hω).mp hg).2).2 _ _ _ ha hb
  have hηN := trans aleph1In_mem hη
  let W := ZFSet.sep (fun x ↦ ∃ ξ ∈ insert η η, ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n a) ∧ ∃ g ∈ omegaFunsIn N,
      ((ξ ∈ η ∧ ZFSet.pair ξ g ∈ T) ∨ (ξ = η ∧ ZFSet.pair ξ g ∈ f)) ∧ ZFSet.pair n a ∈ g)
    (ZFSet.prod (insert η η) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hiN := insert_mem hηN hηN
  have hW : W ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hiN (prod_mem hω hω))
  have hWm {ξ n a : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n a) ∈ W ↔ ξ ∈ insert η η ∧
      n ∈ ZFSet.omega.{u} ∧ a ∈ ZFSet.omega.{u} ∧ ∃ g ∈ omegaFunsIn N,
        ((ξ ∈ η ∧ ZFSet.pair ξ g ∈ T) ∨ (ξ = η ∧ ZFSet.pair ξ g ∈ f)) ∧ ZFSet.pair n a ∈ g := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hξ, hn, ha, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩⟩, ξ, hξ, n, hn, a, ha, rfl, h⟩⟩
    rintro ⟨-, ξ', hξ, n', hn, a', ha, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    subst h1 h2 h3
    exact ⟨hξ, hn, ha, h⟩
  have hηc := isCountableIn_of_mem_aleph1In (succ_mem_aleph1 hη)
  obtain ⟨h, hh, hhW⟩ := exists_above hiN hηc hW fun ξ hξ n hn ↦ by
    by_cases ha : ∃ a, ZFSet.pair ξ (ZFSet.pair n a) ∈ W
    · obtain ⟨a, ha⟩ := ha
      obtain ⟨-, -, haω, g, hg, hgξ, hna⟩ := hWm.mp ha
      refine ⟨a, haω, fun b _ hb ↦ ?_⟩
      obtain ⟨-, -, -, g', hg', hgξ', hnb⟩ := hWm.mp hb
      have : g = g' := by
        rcases hgξ with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases hgξ' with ⟨h3, h4⟩ | ⟨h3, h4⟩
        · exact (isFunction_of_isFunc hTf).2 _ _ _ h2 h4
        · exact (ZFSet.mem_irrefl _ (h3 ▸ h1)).elim
        · exact (ZFSet.mem_irrefl _ (h1 ▸ h3)).elim
        · exact (isFunction_of_isFunc hff).2 _ _ _ h2 h4
      subst this
      exact hfun hg hnb hna
    · exact ⟨∅, ZFSet.omega_zero, fun b _ hb ↦ (ha ⟨b, hb⟩).elim⟩
  refine ⟨h, hh, fun ξ hξ g hg hξg ↦ ?_, fun g hg hηg ↦ ?_⟩
  · obtain ⟨m, hm, hmW⟩ := hhW ξ (ZFSet.mem_insert_of_mem _ hξ)
    exact ⟨m, hm, fun n hn hmn a ha hna ↦ hmW n hn hmn a ha (hWm.mpr
      ⟨ZFSet.mem_insert_of_mem _ hξ, hn, ha, g, hg, .inl ⟨hξ, hξg⟩, hna⟩)⟩
  · obtain ⟨m, hm, hmW⟩ := hhW η (ZFSet.mem_insert _ _)
    exact ⟨m, hm, fun n hn hmn a ha hna ↦ hmW n hn hmn a ha (hWm.mpr
      ⟨ZFSet.mem_insert _ _, hn, ha, g, hg, .inr ⟨rfl, hηg⟩, hna⟩)⟩

/-- The continuum hypothesis gives an increasing dominating sequence. -/
theorem exists_scale (hCH : CHIn N) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph1In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ g ∈ omegaFunsIn N, ∃ η ∈ aleph1In N, Below g (apply T η) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have h0 : (∅ : ZFSet.{u}) ∈ N := empty_mem N
  have hc : IsCountableIn N ∅ :=
    isCountableIn_of_subset h0 hω (ZFSet.empty_subset _) isCountableIn_omega
  obtain ⟨z, hz, -⟩ := exists_above h0 hc h0 fun i hi ↦ (ZFSet.notMem_empty i hi).elim
  have hi : HasInjectionIn N (omegaFunsIn N) (aleph1In N) :=
    hasInjectionIn_funsIn_omega_omega_of_ch hCH
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hF h1 hz hi
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hF hz
    (definable_step hF hf)
  have hval {F ξ : ZFSet.{u}} (hFf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) F)
      (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply F ξ) ∈ F := by
    obtain ⟨y, hy, -⟩ := hFf.2 ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hy]
  have key (η : ZFSet.{u}) (hη : η ∈ aleph1In N) : Step (omegaFunsIn N) f η (restrict T η)
      (apply T η) := by
    obtain ⟨h, hh, h2, h3⟩ := exists_next hη hT hTf hf hff
    exact hTs η hη ⟨h, hh, fun ξ hξ g hg hξg ↦ h2 ξ hξ g hg (mem_restrict.mp hξg).1, h3⟩
  refine ⟨T, hT, hTf, fun η hη ξ hξ ↦ ?_, fun g hg ↦ ?_⟩
  · have hξ1 : ξ ∈ aleph1In N := isOrdinal_aleph1In.isTransitive _ hη hξ
    exact (key η hη).1 ξ hξ _ (apply_mem_codomain hTf hξ1)
      (mem_restrict.mpr ⟨hval hTf hξ1, ξ, hξ, _, rfl⟩)
  · obtain ⟨η, hη, hηg⟩ := hfs g hg
    exact ⟨η, hη, (key η hη).2 g hg hηg⟩

/-- A function eventually strictly below another is eventually below it. -/
theorem Below.eventuallyLe {g h : ZFSet.{u}} (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hb : Below g h) : EventuallyLe g h := by
  obtain ⟨m, hm, hb⟩ := hb
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  have h1 := apply_mem_codomain hh hn
  exact (isOrdinal_omega.mem h1).isTransitive _ (hb n hn hmn _ (apply_mem_codomain hg hn)
    (pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hn)) _ h1
      (pair_apply_mem (isFunction_of_isFunc hh) ((dom_eq_of_isFunc hh).symm ▸ hn)))

end Scale

end TopologyByExample.Forcing
