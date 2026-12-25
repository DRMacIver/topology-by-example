/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.ProblemSyntax
public import TopologyByExample.Forcing.Cichon.Reflection.Charts
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal sequences with prescribed sets of values

An internal table enumerating the possible values at each position
gives a chart for arbitrary sequences of such values. Use an internal
selector first to decode a sequence, then in the reverse direction to
encode one. All dependence on the chosen enumeration is confined to
the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- A graph on ω whose value at each coordinate n belongs to the class D n. -/
def Sequence (N : Set ZFSet.{u}) (D : ZFSet.{u} → ZFSet.{u} → Prop) (g : ZFSet.{u}) :
    Prop :=
  (∃ Y ∈ N, IsFunc omega Y g) ∧
    ∀ n ∈ omega, ∀ z ∈ N, pair n z ∈ g → D n z

namespace Expresses

theorem graph_omega (i j : ℕ) :
    Expresses.{u} (fun _ ρ => IsFunc omega (ρ j) (ρ i)) := by
  have h : PureFormula (fun N (ρ : ℕ → ZFSet.{u}) =>
      ∃ w ∈ N, w = omega ∧ IsFunc w (ρ j) (ρ i)) :=
    ((PureDelta0.isOmega 0).and (PureDelta0.isFunc 0 (j + 1) (i + 1))).toPureFormula.ex
  refine (of_pure (H := fun _ => True) h).of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, hf⟩
    exact hf
  · exact fun hf => ⟨_, TransitiveModel.omega_mem, rfl, hf⟩

theorem sequence {D : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i j : ℕ, Expresses (fun N ρ => D N (ρ i) (ρ j))) (g : ℕ) :
    Expresses (fun N ρ => Sequence N (D N) (ρ g)) :=
  (graph_omega (g + 1) 0).exists_set.and
    (((of_delta (PureDelta0.pair_mem 1 0 (g + 2))).imp (h 1 0)).forall_set.forall_nat)

theorem triple (i j k t : ℕ) :
    Expresses.{u} (fun _ ρ => pair (pair (ρ i) (ρ j)) (ρ k) ∈ ρ t) := by
  have hp : Expresses.{u} (fun N ρ => ∃ x ∈ N, x = pair (ρ i) (ρ j) ∧ pair x (ρ k) ∈ ρ t) :=
    (of_delta ((PureDelta0.isPair (i + 1) (j + 1) 0).and
      (PureDelta0.pair_mem 0 (k + 1) (t + 1)))).exists_set
  refine hp.of_iff fun N _ ρ hρ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, h⟩
    exact h
  · exact fun h => ⟨_, TransitiveModel.pair_mem (hρ i) (hρ j), rfl, h⟩

end Expresses

namespace Sequence

/-- A table of the actual sets used to interpret each natural number at coordinate n. -/
def table (e : ℕ → ℕ → ZFSet.{u}) : ZFSet.{u} :=
  range fun p : ℕ × ℕ => pair (pair (zfNat p.1) (zfNat p.2)) (e p.1 p.2)

variable {e : ℕ → ℕ → ZFSet.{u}}

theorem table_fixed (h : ∀ n k, Fixed (e n k)) : Fixed (table e) :=
  Fixed.range fun _ => ((Fixed.nat _).pair (Fixed.nat _)).pair (h _ _)

theorem lookup (n k : ℕ) (z : ZFSet.{u}) :
    pair (pair (zfNat n) (zfNat k)) z ∈ table e ↔ e n k = z := by
  constructor
  · intro h
    obtain ⟨⟨a, b⟩, hm⟩ := mem_range.mp h
    obtain ⟨hp, he⟩ := pair_inj.mp hm
    obtain ⟨ha, hb⟩ := pair_inj.mp hp
    rw [← zfNat_injective ha, ← zfNat_injective hb]
    exact he
  · rintro rfl
    exact mem_range.mpr ⟨(n, k), rfl⟩

/-- The graph g decodes the Baire function f according to T. -/
def Decodes (N : Set ZFSet.{u}) (T f g : ZFSet.{u}) : Prop :=
  (∃ Y ∈ N, IsFunc omega Y g) ∧
    ∀ n ∈ omega, ∀ k ∈ omega, pair n k ∈ f →
      ∃ z ∈ N, pair n z ∈ g ∧ pair (pair n k) z ∈ T

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

theorem decodes_definable (h : T ∈ N) : Definable2 N (Decodes N T) := by
  have hd : Expresses (fun N (ρ : ℕ → ZFSet.{u}) => Decodes N (ρ 0) (ρ 1) (ρ 2)) :=
    (Expresses.graph_omega 3 0).exists_set.and
      (((Expresses.of_delta (PureDelta0.pair_mem 1 0 3)).imp
        ((Expresses.of_delta (PureDelta0.pair_mem 2 0 5)).and
          (Expresses.triple 2 1 0 3)).exists_set).forall_nat.forall_nat)
  exact (hd.definable N).spec h

omit [TransitiveModel N] in
theorem Decodes.at_index {f g : ZFSet.{u}} {x : ℕ → ℕ}
    (h : Decodes N (table e) f g) (hx : ReadsReal f x) (n : ℕ) :
    pair (zfNat n) (e n (x n)) ∈ g := by
  obtain ⟨z, _, hz, ht⟩ := h.2 _ (zfNat_mem_omega n) _ (zfNat_mem_omega (x n))
    ((hx n _).mpr rfl)
  rwa [(lookup _ _ _).mp ht]

end Sequence

namespace Sequence

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : ℕ → ℕ → ZFSet.{u}}
variable {D : ZFSet.{u} → ZFSet.{u} → Prop}

theorem total (ht : table e ∈ N) {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) :
    ∃ g ∈ N, Decodes N (table e) f g := by
  let Q (n z : ZFSet.{u}) :=
    ∃ k ∈ omega, pair n k ∈ f ∧ pair (pair n k) z ∈ table e
  have hd : Definable2 N Q := by
    have hp : Expresses.{u} (fun _ ρ => ∃ k ∈ omega,
        pair (ρ 2) k ∈ ρ 1 ∧ pair (pair (ρ 2) k) (ρ 3) ∈ ρ 0) :=
      ((Expresses.of_delta (PureDelta0.pair_mem 3 0 2)).and
        (Expresses.triple 3 0 4 1)).exists_nat
    exact ((hp.definable N).spec ht).spec (mem_omegaFunsIn.mp hf).1
  have hF := (mem_omegaFunsIn.mp hf).2
  obtain ⟨x, hx⟩ := readsReal_of_func hF
  have hs (n) (hn : n ∈ omega) : ∃ z ∈ ran (table e), Q n z := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hm := (lookup (e := e) n (x n) _).mpr rfl
    exact ⟨_, mem_ran.mpr ⟨_, hm⟩, _, zfNat_mem_omega _, (hx n _).mpr rfl, hm⟩
  obtain ⟨g, hg, hG, he⟩ := exists_selector_of_definable TransitiveModel.omega_mem
    (ran_mem ht) hd hs
  refine ⟨g, hg, ⟨_, ran_mem ht, hG⟩, fun n hn k _ hk => ?_⟩
  obtain ⟨l, _, hl, hm⟩ := he n hn
  obtain rfl := (hF.2 _ hn).unique hk hl
  have hv := pair_apply_mem (isFunction_of_isFunc hG) ((dom_eq_of_isFunc hG).symm ▸ hn)
  exact ⟨_, TransitiveModel.trans (ran_mem ht) (apply_mem_codomain hG hn), hv, hm⟩

theorem onto (ht : table e ∈ N)
    (ho : ∀ n, ∀ z ∈ N, D (zfNat n) z → ∃ k, e n k = z)
    {g : ZFSet.{u}} (hg : g ∈ N) (h : Sequence N D g) :
    ∃ f ∈ omegaFunsIn N, Decodes N (table e) f g := by
  let Q (n k : ZFSet.{u}) :=
    ∃ z ∈ N, pair n z ∈ g ∧ pair (pair n k) z ∈ table e
  have hd : Definable2 N Q := by
    have hp : Expresses.{u} (fun N ρ => ∃ z ∈ N,
        pair (ρ 2) z ∈ ρ 1 ∧ pair (pair (ρ 2) (ρ 3)) z ∈ ρ 0) :=
      ((Expresses.of_delta (PureDelta0.pair_mem 3 0 2)).and
        (Expresses.triple 3 4 0 1)).exists_set
    exact ((hp.definable N).spec ht).spec hg
  have hs (n) (hn : n ∈ omega) : ∃ k ∈ omega, Q n k := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨Y, hY, hG⟩ := h.1
    have hv := pair_apply_mem (isFunction_of_isFunc hG)
      ((dom_eq_of_isFunc hG).symm ▸ zfNat_mem_omega n)
    have hm := TransitiveModel.trans hY (apply_mem_codomain hG (zfNat_mem_omega n))
    obtain ⟨k, hk⟩ := ho n _ hm (h.2 _ (zfNat_mem_omega n) _ hm hv)
    exact ⟨_, zfNat_mem_omega k, _, hm, hv, (lookup _ _ _).mpr hk⟩
  obtain ⟨f, hf, hF, he⟩ := exists_selector_of_definable TransitiveModel.omega_mem
    TransitiveModel.omega_mem hd hs
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hF⟩, h.1, fun n hn k _ hk => ?_⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hF) hk ▸ he n hn

/-- Any enumeration by natural numbers of the allowed values gives a chart
in each model which contains the table. -/
theorem coordinates (ht : table e ∈ N)
    (hs : ∀ n k, D (zfNat n) (e n k))
    (ho : ∀ n, ∀ z ∈ N, D (zfNat n) z → ∃ k, e n k = z) :
    Coordinates N (Sequence N D) (Decodes N (table e)) := by
  refine ⟨decodes_definable ht, ?_, fun _ hf => total ht hf, fun _ hg h => onto ht ho hg h⟩
  intro f hf g _ h
  refine ⟨h.1, fun n hn z _ hz => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨x, hx⟩ := readsReal_of_func (mem_omegaFunsIn.mp hf).2
  obtain ⟨_, _, hG⟩ := h.1
  have ha := (hG.2 _ (zfNat_mem_omega n)).unique (h.at_index hx n) hz
  exact ha ▸ hs n (x n)

end Sequence

end TopologyByExample.Forcing.Reflection
