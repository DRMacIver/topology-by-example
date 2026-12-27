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
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably closed forcing keeps posets of the ground model ccc

Let `Q` be countably closed and let `P` be ccc, both in the ground model. Suppose that a condition
of `Q` forces a function from `ω₁` to `P` to have pairwise incompatible values. In the ground model
there is a decreasing sequence of conditions of length `ω₁` which decide the values one by one: at
each step the conditions chosen so far form a countable sequence, which has a lower bound. The
decided values are pairwise incompatible, which contradicts the ccc of `P`.

* `IsCountablyClosedIn.exists_lower_bound`: decreasing sequences of countable length have lower
  bounds.
* `IsCountablyClosedIn.hasCCC_lift`: a ccc poset of the ground model is ccc in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Bound

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {δ c q₀ : ZFSet.{u}}

/-- A decreasing sequence of conditions indexed by a countable ordinal, below a condition `q₀`,
has a lower bound below `q₀`. -/
theorem IsCountablyClosedIn.exists_lower_bound (hQ : IsCountablyClosedIn M Q) (hδ : δ ∈ aleph1In M)
    (hc : c ∈ M) (hcf : ZFSet.IsFunc δ Q.P c) (hq₀ : q₀ ∈ Q.P)
    (h0 : ∀ η ∈ δ, Q.Le (apply c η) q₀)
    (hd : ∀ ζ ∈ δ, ∀ η ∈ ζ, Q.Le (apply c ζ) (apply c η)) :
    ∃ q, Q.Le q q₀ ∧ ∀ η ∈ δ, Q.Le q (apply c η) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hδM : δ ∈ M := trans aleph1In_mem hδ
  have hδo : ZFSet.IsOrdinal δ := isOrdinal_aleph1In.mem hδ
  have hQP := Q.P_mem
  by_cases hne : ∃ η, η ∈ δ
  swap
  · exact ⟨q₀, Q.le_refl _ hq₀, fun η hη ↦ (hne ⟨η, hη⟩).elim⟩
  obtain ⟨η₀, hη₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hδM hω hη₀
    (isCountableIn_of_mem_aleph1In hδ)
  have hci := isFunction_of_isFunc hcf
  have hei := isFunction_of_isFunc hef
  -- `q` is the value of `c` at the largest of the first `n + 1` terms of the enumeration `e`
  let R (n q : ZFSet.{u}) := ∃ ζ ∈ δ, ZFSet.pair ζ q ∈ c ∧ (∃ i ∈ insert n n, ZFSet.pair i ζ ∈ e) ∧
    ∀ i ∈ insert n n, ∀ η ∈ δ, ZFSet.pair i η ∈ e → η ∈ ζ ∨ η = ζ
  have hR : Definable2 M R := by zfdef
  have hex (n : ℕ) : ∃ q ∈ Q.P, R (zfNat n) q := by
    have key : ∃ ζ ∈ δ, (∃ i ∈ insert (zfNat n) (zfNat.{u} n), ZFSet.pair i ζ ∈ e) ∧
        ∀ i ∈ insert (zfNat n) (zfNat.{u} n), ∀ η ∈ δ, ZFSet.pair i η ∈ e → η ∈ ζ ∨ η = ζ := by
      have hp (k : ℕ) : ZFSet.pair (zfNat k) (apply e (zfNat k)) ∈ e :=
        pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega k)
      have hm (k : ℕ) := apply_mem_codomain hef (zfNat_mem_omega k)
      induction n with
      | zero =>
        refine ⟨_, hm 0, ⟨_, ZFSet.mem_insert _ _, hp 0⟩, fun i hi η _ hiη ↦ .inr ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · exact hei.2 _ _ _ hiη (hp 0)
        · exact (ZFSet.notMem_empty _ hi).elim
      | succ n ih =>
        obtain ⟨ζ, hζ, ⟨i, hi, hiζ⟩, h⟩ := ih
        have hs (j : ZFSet.{u}) (hj : j ∈ insert (zfNat (n + 1)) (zfNat.{u} (n + 1))) :
            j = zfNat (n + 1) ∨ j ∈ insert (zfNat n) (zfNat.{u} n) :=
          ZFSet.mem_insert_iff.mp hj
        have hs' : ∀ j ∈ insert (zfNat n) (zfNat.{u} n),
            j ∈ insert (zfNat (n + 1)) (zfNat.{u} (n + 1)) :=
          fun j hj ↦ ZFSet.mem_insert_of_mem _ hj
        rcases (hδo.mem hζ).mem_trichotomous (hδo.mem (hm (n + 1))) with h1 | h1 | h1
        · refine ⟨_, hm (n + 1), ⟨_, ZFSet.mem_insert _ _, hp _⟩, fun j hj η hη hjη ↦ ?_⟩
          rcases hs j hj with rfl | hj
          · exact .inr (hei.2 _ _ _ hjη (hp _))
          · rcases h j hj η hη hjη with h2 | rfl
            · exact .inl ((hδo.mem (hm (n + 1))).isTransitive _ h1 h2)
            · exact .inl h1
        all_goals
          refine ⟨ζ, hζ, ⟨i, hs' i hi, hiζ⟩, fun j hj η hη hjη ↦ ?_⟩
          rcases hs j hj with rfl | hj
          · have := hei.2 _ _ _ hjη (hp _)
            subst this
            first
              | exact .inr h1.symm
              | exact .inl h1
          · exact h j hj η hη hjη
    obtain ⟨ζ, hζ, h1, h2⟩ := key
    exact ⟨_, apply_mem_codomain hcf hζ, ζ, hζ,
      pair_apply_mem hci ((dom_eq_of_isFunc hcf).symm ▸ hζ), h1, h2⟩
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hω hQP hR fun n hn ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact hex k
  have hle {ζ η : ZFSet.{u}} (hζ : ζ ∈ δ) (h : η ∈ ζ ∨ η = ζ) :
      Q.Le (apply c ζ) (apply c η) := by
    rcases h with h | rfl
    · exact hd ζ hζ η h
    · exact Q.le_refl _ (apply_mem_codomain hcf hζ)
  obtain ⟨q, hq, hqF⟩ := hQ F ((mem_funsIn hω hQP).mpr ⟨hF, hFf⟩) fun n hn ↦ by
    have hn' : insert n n ∈ ZFSet.omega.{u} := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_omega (k + 1)
    obtain ⟨ζ, hζ, h1, -, h2⟩ := hFs _ hn'
    obtain ⟨η, hη, h3, ⟨i, hi, hiη⟩, -⟩ := hFs n hn
    rw [← apply_eq_of_mem hci h1, ← apply_eq_of_mem hci h3]
    exact hle hζ (h2 i (ZFSet.mem_insert_of_mem _ hi) η hη hiη)
  have hall (η : ZFSet.{u}) (hη : η ∈ δ) : Q.Le q (apply c η) := by
    obtain ⟨n, hn, hnη⟩ := hes η hη
    obtain ⟨ζ, hζ, h1, -, h2⟩ := hFs n hn
    exact Q.le_trans (apply_eq_of_mem hci h1 ▸ hqF n hn)
      (hle hζ (h2 n (ZFSet.mem_insert _ _) η hη hnη))
  exact ⟨q, Q.le_trans (hall η₀ hη₀) (h0 η₀ hη₀), hall⟩

end Bound

/-- **Countably closed forcing keeps ccc posets of the ground model ccc.** -/
theorem IsCountablyClosedIn.hasCCC_lift {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (hQ : IsCountablyClosedIn M.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    {P : ForcingPoset M.carrier} (hP : HasCCC M.carrier P) :
    HasCCC (M.extend Q hH).carrier (P.lift (subset_genericExtension Q hH.one_mem)) := by
  intro A hA hanti
  by_contra hunc
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  rw [countablyClosed_aleph1In_eq M Q hQ hH] at hff hfi
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := P.P_mem
  have hQM := Q.P_mem
  have hAP : A ⊆ P.P := hanti.1
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M Q hH hf (prod_mem h1 hPM)
  have hfE' {ξ a : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (ha : a ∈ P.P) :
      ZFSet.pair ξ a ∈ f ↔ ∃ p ∈ H, ZFSet.pair p (ZFSet.pair ξ a) ∈ E :=
    hfE _ (ZFSet.pair_mem_prod.mpr ⟨hξ, ha⟩)
  have hleQ := definable_le Q
  have hleP := definable_le P
  -- a condition below which every value can be decided
  obtain ⟨q₁, hq₁, h⟩ := hH.exists_or_forall_not (Q := fun q ↦ ∃ ξ ∈ aleph1In M.carrier,
    ∀ r ∈ Q.P, Q.Le r q → ∀ a ∈ P.P, ZFSet.pair r (ZFSet.pair ξ a) ∉ E) (by zfdef [hleQ])
  have hdec : ∀ r, Q.Le r q₁ → ∀ ξ ∈ aleph1In M.carrier, ∃ r', Q.Le r' r ∧
      ∃ a ∈ P.P, ZFSet.pair r' (ZFSet.pair ξ a) ∈ E := by
    rcases h with ⟨ξ, hξ, h⟩ | h
    · have hv := apply_mem_codomain hff hξ
      obtain ⟨p, hp, hpE⟩ := (hfE' hξ (hAP hv)).mp
        (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hξ))
      obtain ⟨r, hr, hrq, hrp⟩ := hH.directed hq₁ hp
      exact (h r (hH.subset hr) hrq _ (hAP hv) (hmono _ _ _ hrp hpE)).elim
    · intro r hr ξ hξ
      have := h r hr
      push Not at this
      obtain ⟨r', -, hr', a, ha, h⟩ := this ξ hξ
      exact ⟨r', hr', a, ha, h⟩
  -- a condition which forces the values to be incompatible
  obtain ⟨q₂, hq₂, h⟩ := hH.exists_or_forall_not (Q := fun q ↦ ∃ ξ ∈ aleph1In M.carrier,
    ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧ ∃ a ∈ P.P, ∃ b ∈ P.P, ZFSet.pair q (ZFSet.pair ξ a) ∈ E ∧
      ZFSet.pair q (ZFSet.pair η b) ∈ E ∧ ∃ d ∈ P.P, P.Le d a ∧ P.Le d b) (by zfdef [hleP])
  have hinc : ∀ r, Q.Le r q₂ → ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ a ∈ P.P, ∀ b ∈ P.P, ZFSet.pair r (ZFSet.pair ξ a) ∈ E →
        ZFSet.pair r (ZFSet.pair η b) ∈ E → ¬ P.Compat a b := by
    rcases h with ⟨ξ, hξ, η, hη, hne, a, ha, b, hb, h2, h3, hd⟩ | h
    · have ha' := (hfE' hξ ha).mpr ⟨_, hq₂, h2⟩
      have hb' := (hfE' hη hb).mpr ⟨_, hq₂, h3⟩
      have haA := (ZFSet.pair_mem_prod.mp (hff.1 ha')).2
      have hbA := (ZFSet.pair_mem_prod.mp (hff.1 hb')).2
      exact (hanti.2 a haA b hbA (fun hab ↦ hne (hfi ξ hξ η hη b hbA (hab ▸ ha') hb')) hd).elim
    · exact fun r hr ξ hξ η hη hne a ha b hb h2 h3 hd ↦
        h r hr ⟨ξ, hξ, η, hη, hne, a, ha, b, hb, h2, h3, hd⟩
  obtain ⟨q₀, hq₀, hq₀₁, hq₀₂⟩ := hH.directed hq₁ hq₂
  have hq₀P := hH.subset hq₀
  -- the decreasing sequence of conditions and the decided values
  let R (α r y : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ a ∈ P.P, y = ZFSet.pair q a ∧ Q.Le q q₀ ∧
    (∀ β ∈ aleph1In M.carrier, ∀ c ∈ Q.P, ∀ d ∈ P.P,
      ZFSet.pair β (ZFSet.pair c d) ∈ r → Q.Le q c) ∧ ZFSet.pair q (ZFSet.pair α a) ∈ E
  have hq₀M := trans hQM hq₀P
  have hR : Definable3 M.carrier R := by zfdef [hleQ]
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In
    (prod_mem hQM hPM) (ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, P.one_mem_P⟩) hR
  have hTi := isFunction_of_isFunc hTf
  have hTp {α : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) : ZFSet.pair α (apply T α) ∈ T :=
    pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
  have key (α : ZFSet.{u}) (hα : α ∈ aleph1In M.carrier) : R α (restrict T α) (apply T α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
    refine hTs α hα ?_
    have hαs : ∀ β ∈ α, β ∈ aleph1In M.carrier := fun β hβ ↦
      isOrdinal_aleph1In.isTransitive _ hα hβ
    -- the conditions chosen so far
    obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := M.carrier) (I := α)
      (P := fun β q ↦ ∃ a ∈ P.P, ZFSet.pair β (ZFSet.pair q a) ∈ T)
      (trans h1 hα) hQM (by zfdef) fun β hβ ↦ by
        obtain ⟨q, hq, a, ha, h, -⟩ := ih β hβ (hαs β hβ)
        exact ⟨q, hq, a, ha, h ▸ hTp (hαs β hβ)⟩
    have hcv {β q a : ZFSet.{u}} (hβ : β ∈ α) (h : apply T β = ZFSet.pair q a) :
        apply c β = q := by
      obtain ⟨a', -, h'⟩ := hcs β hβ
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h').symm.trans h)).1
    obtain ⟨q, hq, hqc⟩ := hQ.exists_lower_bound hα hc hcf hq₀P (fun β hβ ↦ by
        obtain ⟨q, hq, a, ha, h, h2, -⟩ := ih β hβ (hαs β hβ)
        exact hcv hβ h ▸ h2) fun β hβ γ hγ ↦ by
        obtain ⟨q, hq, a, ha, h, -, h3, -⟩ := ih β hβ (hαs β hβ)
        have hγα := (isOrdinal_aleph1In.mem hα).isTransitive _ hβ hγ
        obtain ⟨d, hd, h4⟩ := hcs γ hγα
        rw [hcv hβ h]
        exact h3 γ (hαs γ hγα) _ (apply_mem_codomain hcf hγα) d hd
          (pair_mem_restrict.mpr ⟨h4, hγ⟩)
    obtain ⟨r, hr, a, ha, hra⟩ := hdec q (Q.le_trans hq hq₀₁) α hα
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr.mem_left, ha⟩, r, hr.mem_left, a, ha, rfl,
      Q.le_trans hr hq, fun β _ c' _ d _ h ↦ ?_, hra⟩
    obtain ⟨h4, hβ⟩ := pair_mem_restrict.mp h
    exact Q.le_trans hr (hcv hβ (apply_eq_of_mem hTi h4) ▸ hqc β hβ)
  -- the decided values
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun α a ↦ ∃ q ∈ Q.P, ZFSet.pair α (ZFSet.pair q a) ∈ T) h1 hPM (by zfdef)
    fun α hα ↦ by
      obtain ⟨q, hq, a, ha, h, -⟩ := key α hα
      exact ⟨a, ha, q, hq, h ▸ hTp hα⟩
  have hgi := isFunction_of_isFunc hgf
  have hgp {α : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) : ZFSet.pair α (apply g α) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hα)
  have hlt {α β : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ α) :
      ¬ P.Compat (apply g α) (apply g β) := by
    have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
    obtain ⟨q, hq, a, ha, h, h2, h3, h4⟩ := key α hα
    obtain ⟨q', hq', b, hb, h', -, -, h4'⟩ := key β hβ1
    obtain ⟨c, -, h5⟩ := hgs α hα
    obtain ⟨c', -, h5'⟩ := hgs β hβ1
    rw [← (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h5).symm.trans h)).2.symm,
      ← (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h5').symm.trans h')).2.symm]
    have hle : Q.Le q q' :=
      h3 β hβ1 q' hq' b hb (pair_mem_restrict.mpr ⟨h' ▸ hTp hβ1, hβ⟩)
    exact hinc q (Q.le_trans h2 hq₀₂) α hα β hβ1 (fun he ↦ ZFSet.mem_irrefl _ (he ▸ hβ)) a ha b hb
      h4 (hmono _ _ _ hle h4')
  have hne {α β : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) (hβ : β ∈ aleph1In M.carrier)
      (h : α ≠ β) : ¬ P.Compat (apply g α) (apply g β) := by
    have ho := isOrdinal_aleph1In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h' | h' | h'
    · exact fun hc ↦ hlt hβ h' hc.symm
    · exact (h h').elim
    · exact hlt hα h'
  have hran : P.IsAntichain (ran g) := by
    refine ⟨fun a ha ↦ ?_, fun a ha b hb hab hc ↦ ?_⟩
    · obtain ⟨α, hα⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (hgf.1 hα)).2
    · obtain ⟨α, hα⟩ := mem_ran.mp ha
      obtain ⟨β, hβ⟩ := mem_ran.mp hb
      have hα1 := (ZFSet.pair_mem_prod.mp (hgf.1 hα)).1
      have hβ1 := (ZFSet.pair_mem_prod.mp (hgf.1 hβ)).1
      rw [← apply_eq_of_mem hgi hα, ← apply_eq_of_mem hgi hβ] at hab hc
      exact hne hα1 hβ1 (fun h ↦ hab (h ▸ rfl)) hc
  refine not_isCountableIn_aleph1In (M := M.carrier)
    (isCountableIn_of_hasInjectionIn h1 (ran_mem hg) ⟨g, hg, ⟨?_, hgf.2⟩, ?_⟩
      (hP _ (ran_mem hg) hran))
  · intro z hz
    obtain ⟨α, hα, b, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩
  · intro α hα β hβ b hb h h'
    by_contra hab
    refine hne hα hβ hab ?_
    rw [apply_eq_of_mem hgi h, apply_eq_of_mem hgi h']
    exact ForcingPoset.Compat.refl (ZFSet.pair_mem_prod.mp (hgf.1 h)).2

end TopologyByExample.Forcing
