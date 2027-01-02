/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SupplyRecover
public import TopologyByExample.Forcing.Boolean.Maximum
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Names.Relation
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Sequence.Finite
public meta import TopologyByExample.Forcing.FormulaMeta.Attr
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A real which is changed freely is not computed from fixed reals

Suppose that for each set of natural numbers in the ground model there is a generic filter which
gives the same values to two names, and changes the value of a third one exactly at this set. In a
poset with the countable chain condition the third value is then not computed from the first two.
Otherwise a name for the difference of the computed set and the third value would have
uncountably many possible values in the ground model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame Forcing.FilterMiller
open Forcing.TreePoset (Uniform)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {X : ZFSet.{u}}

/-- In a poset with the countable chain condition, a uniform property which holds in each
generic extension for at most one member of a ground set holds for only countably many members. -/
theorem countable_values (hc : HasCCC M.carrier P) (hX : X ∈ M.carrier) (ρ : ℕ → P.Name)
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (hR : Uniform fun V _ e ↦ R V (e 0) (fun i ↦ e (i + 1)))
    (huniq : ∀ K, ∀ hK : IsGeneric P K, ∀ v ∈ (M.extend P hK).carrier,
      ∀ w ∈ (M.extend P hK).carrier, R (M.extend P hK).carrier v (fun i ↦ (ρ i).eval hK) →
      R (M.extend P hK).carrier w (fun i ↦ (ρ i).eval hK) → v = w)
    (hall : ∀ w ∈ X, ∃ K, ∃ hK : IsGeneric P K,
      R (M.extend P hK).carrier w (fun i ↦ (ρ i).eval hK)) : IsCountableIn M.carrier X := by
  obtain ⟨τ, hτ⟩ := P.maximum ρ R hR
  have hF := definable3_forcesEq P
  have hck := definable2_check (M := M.carrier) P.one_mem
  have hτM := τ.mem
  have hsel : ∀ w ∈ X, ∃ p ∈ P.P, ForcesEq P p τ.code (check P.one w) := by
    intro w hw
    obtain ⟨K, hK, h⟩ := hall w hw
    have hwM := trans hX hw
    have hwK : w ∈ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem hwM
    have he : τ.eval hK = w :=
      huniq K hK _ (τ.mem_extend hK) _ hwK ((hτ K hK).2 ⟨w, hwK, h⟩) h
    obtain ⟨p, hp, hpf⟩ := (truth_eq hK τ.mem (check_mem P.one_mem hwM) τ.isName
      (isName_check P.one_mem_P w)).1 (by rw [val_check hK.one_mem]; exact he)
    exact ⟨p, hK.subset hp, hpf⟩
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable hX P.P_mem
    (P := fun w p ↦ ForcesEq P p τ.code (check P.one w))
    (by have h1 := DefTerm.check P.one_mem (DefTerm.var (V := M.carrier) 0); zfdef [hF, h1]) hsel
  have hval {K} (hK : IsGeneric P K) {w} (hw : w ∈ X) (hp : apply f w ∈ K) : τ.eval hK = w := by
    have h := (truth_eq hK τ.mem (check_mem P.one_mem (trans hX hw)) τ.isName
      (isName_check P.one_mem_P w)).2 ⟨_, hp, hs w hw⟩
    rwa [val_check hK.one_mem] at h
  have hfn := isFunction_of_isFunc hff
  have hdom := dom_eq_of_isFunc hff
  have hsame {v w} (hv : v ∈ X) (hw : w ∈ X) (h : P.Compat (apply f v) (apply f w)) : v = w := by
    obtain ⟨r, hr, h1, h2⟩ := h
    obtain ⟨K, hK, hrK⟩ := exists_generic M P hr
    exact (hval hK hv (hK.upward hrK h1.mem_right h1)).symm.trans
      (hval hK hw (hK.upward hrK h2.mem_right h2))
  have hanti : P.IsAntichain (ran f) := by
    refine ⟨ran_subset_of_isFunc hff, fun p hp q hq hne h ↦ hne ?_⟩
    obtain ⟨v, hv, rfl⟩ := (mem_ran_iff hfn).1 hp
    obtain ⟨w, hw, rfl⟩ := (mem_ran_iff hfn).1 hq
    rw [hsame (hdom ▸ hv) (hdom ▸ hw) h]
  refine isCountableIn_of_injective hX (ran_mem hf) (hc _ (ran_mem hf) hanti)
    (R := fun p w ↦ p = apply f w) (by zfdef) (fun w hw ↦ ⟨_, (mem_ran_iff hfn).2
      ⟨w, hdom.symm ▸ hw, rfl⟩, rfl⟩) fun p _ v hv w hw h h' ↦ hsame hv hw ?_
  have hp := apply_mem_codomain hff hw
  rw [← h, h']
  exact ⟨_, hp, P.le_refl _ hp, P.le_refl _ hp⟩

/-- The set is the second one changed at the members of w, and it is computed from two reals. -/
def Shifted (V : Set ZFSet.{u}) (w : ZFSet.{u}) (e : ℕ → ZFSet.{u}) : Prop :=
  w ∈ e 16 ∧ ∃ x ∈ V, Formula.CompF V (e 0) (e 1) (e 2) (e 3) (e 4) (e 5) (e 6) (e 7) (e 8) (e 9)
    (e 10) (e 11) (e 12) (e 13) (e 14) x ∧ ∀ n ∈ e 0, n ∈ x ↔ (n ∈ e 15 ↔ n ∉ w)

theorem uniform_shifted : Uniform.{u} fun V _ e ↦ Shifted V (e 0) fun i ↦ e (i + 1) := by
  unfold Shifted
  uform_auto [Formula.uniform_comp]

/-- **A freely changed set is not computed from fixed sets.** -/
theorem not_recovers (hc : HasCCC M.carrier P) (hG : IsGeneric P G) (ζ η γ : P.Name)
    (hK : ∀ w ∈ M.carrier, w ⊆ ZFSet.omega → ∃ K, ∃ hK : IsGeneric P K, ζ.eval hK = ζ.eval hG ∧
      η.eval hK = η.eval hG ∧
        ∀ n ∈ ZFSet.omega, n ∈ γ.eval hK ↔ (n ∈ γ.eval hG ↔ n ∉ w)) :
    ¬ Recovers (ζ.eval hG) (η.eval hG) (rd ℕ (γ.eval hG)) := by
  rintro ⟨j, k, a, F, h⟩
  have hw := omega_mem (M := M.carrier)
  have hn (n : ℕ) : zfNat.{u} n ∈ M.carrier := trans hw (zfNat_mem_omega n)
  have hX : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem hw
  have hF : st.{u} (F : Set ℕ) ∈ M.carrier :=
    STerm.real (.setOf (Term.finMem (.ofDef (.var 0)) (.const F)))
  let ρ := ForcingPoset.Name.env [P.checkName hw, P.checkName (hn 2), P.checkName (hn 0),
    P.checkName (hn 1), P.checkName (hn 2), P.checkName (hn 3), P.checkName Formula.pairLe_mem,
    P.checkName (hn Formula.junk.1), P.checkName (hn Formula.junk.2), P.checkName hF,
    P.checkName (hn k), P.checkName (hn a), P.checkName (hn j), ζ, η, γ, P.checkName hX]
  have hR {K} (hK : IsGeneric P K) (w : ZFSet.{u}) :
      Shifted (M.extend P hK).carrier w (fun i ↦ (ρ i).eval hK) ↔
        w ∈ powersetIn M.carrier ZFSet.omega ∧ ∃ x ∈ (M.extend P hK).carrier,
          Formula.Comp (M.extend P hK).carrier j k a F (ζ.eval hK) (η.eval hK) x ∧
            ∀ n ∈ ZFSet.omega, n ∈ x ↔ (n ∈ γ.eval hK ↔ n ∉ w) := by
    simp only [ρ, Shifted, Formula.Comp, forcing_simps]
  refine not_isCountableIn_powersetIn_omega (countable_values hc hX ρ (fun V _ ↦ Shifted V)
    uniform_shifted (fun K hK v _ w _ h1 h2 ↦ ?_) fun w hwX ↦ ?_)
  · rw [hR] at h1 h2
    obtain ⟨hv, x, -, hx, hxv⟩ := h1
    obtain ⟨hw', x', -, hx', hxw⟩ := h2
    have hvs := ((mem_powersetIn hw).1 hv).2
    have hws := ((mem_powersetIn hw).1 hw').2
    have key (n) (hn : n ∈ ZFSet.omega) : n ∈ v ↔ n ∈ w := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.1 hn
      have h1 := hxv _ hn
      rw [hx.unique hx' m, hxw _ hn] at h1
      tauto
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (key n (hvs h)).1 h, fun h ↦ (key n (hws h)).2 h⟩
  obtain ⟨hwM, hws⟩ := (mem_powersetIn hw).1 hwX
  obtain ⟨K, hK, hz, hy, hx⟩ := hK w hwM hws
  refine ⟨K, hK, (hR hK w).2 ⟨hwX, ZFSet.sep (fun n ↦ n ∈ γ.eval hK ↔ n ∉ w) ZFSet.omega, ?_,
    ?_, fun n hn ↦ by rw [ZFSet.mem_sep, and_iff_right hn]⟩⟩
  · have h1 := γ.mem_extend hK
    have h2 : w ∈ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem hwM
    exact sep_mem_of_definable (by zfdef) omega_mem
  refine Formula.comp_of_recover (ζ.mem_extend hK) (η.mem_extend hK) ?_
  rw [hz, hy, h]
  ext n
  change zfNat n ∈ γ.eval hG ↔ zfNat n ∈ ZFSet.sep (fun n ↦ n ∈ γ.eval hK ↔ n ∉ w) ZFSet.omega
  have h1 := hx _ (zfNat_mem_omega n)
  rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega n), h1]
  tauto

assert_standard_axioms not_recovers

/-- The same statement for sets which are read from tables of conditions. -/
theorem not_recovers_read (hc : HasCCC M.carrier P) (hG : IsGeneric P G) {X Y R S T : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier) (hR : R ∈ M.carrier) (hS : S ∈ M.carrier)
    (hT : T ∈ M.carrier)
    (hK : ∀ w ∈ M.carrier, w ⊆ ZFSet.omega → ∃ K, IsGeneric P K ∧
      P.readRelation K X R = P.readRelation G X R ∧ P.readRelation K Y S = P.readRelation G Y S ∧
        ∀ n ∈ ZFSet.omega, n ∈ P.readRelation K ZFSet.omega T ↔
          (n ∈ P.readRelation G ZFSet.omega T ↔ n ∉ w)) :
    ¬ Recovers (P.readRelation G X R) (P.readRelation G Y S)
      (rd ℕ (P.readRelation G ZFSet.omega T)) := by
  have hname {X R : ZFSet.{u}} (hX : X ∈ M.carrier) (hR : R ∈ M.carrier) : ∃ σ : P.Name,
      ∀ K, ∀ hK : IsGeneric P K, σ.eval hK = P.readRelation K X R := by
    obtain ⟨σ, hσ, hn, hv⟩ := exists_name_of_relation (Q := P) hX
      (R := fun z p ↦ ZFSet.pair p z ∈ R) (by zfdef)
    exact ⟨⟨σ, hσ, hn⟩, fun K hK ↦ ZFSet.ext fun z ↦
      (hv K hK z).trans (P.mem_readRelation hK.subset).symm⟩
  obtain ⟨ζ, hζ⟩ := hname hX hR
  obtain ⟨η, hη⟩ := hname hY hS
  obtain ⟨γ, hγ⟩ := hname omega_mem hT
  have h := not_recovers hc hG ζ η γ fun w hw hws ↦ by
    obtain ⟨K, hK, h⟩ := hK w hw hws
    exact ⟨K, hK, by simpa only [hζ, hη, hγ] using h⟩
  rwa [hζ, hη, hγ] at h

assert_standard_axioms not_recovers_read

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
