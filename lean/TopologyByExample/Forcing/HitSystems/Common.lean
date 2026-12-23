/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Late
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Systems which are hit by single points

We collect the parts common to the proofs that posets adding reals keep the systems of
neighbourhoods on `ω₁` which are hit by single points. If the points with a definable property are
unbounded, then they occur in all neighbourhoods of all late points. By countable compactness, a
sequence of points outside a finite union of sets of the system has a cluster point outside it. It
is enough to settle the families which are unbounded below all conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T A D c x p : ZFSet.{u}}

/-- The relation `Cov` is definable. -/
theorem definable_cov (hT : T ∈ V) : Definable2 V (Cov V T) :=
  ((delta0_cov 3 2 0 1 4).toDefinable2 (M := V) [T, aleph1In V, ZFSet.omega]
    (by simp [hT, aleph1In_mem, omega_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- A member of a family of sets with at most one element which misses finitely many sets of the
system is contained in the set of a point outside them. -/
theorem IsDenseSystemIn.exists_point {F : ZFSet.{u}} (h : IsDenseSystemIn V T)
    (hF : F ∈ finSets V) (hF1 : {x | x ∈ F}.encard ≤ 1) (hc : c ∈ codes V) (hm : Miss V T c F) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ ∀ y ∈ F, y = x := by
  by_cases hF0 : ∃ x, x ∈ F
  · obtain ⟨x, hx⟩ := hF0
    exact ⟨x, (mem_finSets.mp hF).1 hx, hm x hx, fun y hy ↦
      Set.encard_le_one_iff.mp hF1 y x hy hx⟩
  · obtain ⟨β, hβ, hb⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
    exact ⟨β, hβ, fun hcβ ↦ ZFSet.mem_irrefl _ (hb β hcβ), fun y hy ↦ (hF0 ⟨y, hy⟩).elim⟩

/-- **Cluster points.** Suppose that arbitrarily large natural numbers `i` have a point related to
them outside a finite union of sets of the system. Then there is a point outside this union each
neighbourhood of which contains a neighbourhood of a point related to arbitrarily large `i`. -/
theorem IsDenseSystemIn.exists_cluster (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hc : c ∈ codes V) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧
      ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ R k x) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ ∀ (n : ℕ), ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      i ∈ k ∧ ∃ b ∈ aleph1In V, R k b ∧ ∃ m : ℕ, ∀ y, Nb T b (zfNat m) y → Nb T x (zfNat n) y := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcV := trans codes_mem hc
  have hcov := definable_cov hT
  let S (i x : ZFSet.{u}) : Prop := ¬ Cov V T c x ∧ ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧ R k x
  obtain ⟨f, hf, hff, hfS⟩ := exists_selector_of_definable hw hW (P := S)
    (by unfold S; zfdef [hcov, hR]) fun i hi' ↦ by
      obtain ⟨k, hk, hik, x, hx, hcx, hl⟩ := hi i hi'
      exact ⟨x, hx, hcx, k, hk, hik, hl⟩
  obtain ⟨x, hx, hlim⟩ := hcp f hf hff
  have hap {i b : ZFSet.{u}} (hb : ZFSet.pair i b ∈ f) : S i b := by
    have := hfS i (ZFSet.pair_mem_prod.mp (hff.1 hb)).1
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hb] at this
  refine ⟨x, hx, fun ⟨a, ha, m, hm, ham, hxa⟩ ↦ ?_, fun n j hj ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨l, hl⟩ := h.exists_nb_subset hxa
    obtain ⟨i, -, -, b, hb, hxb⟩ := hlim _ (zfNat_mem_omega l) _ (zfNat_mem_omega 0)
    exact (hap hb).1 ⟨a, ha, _, hm, ham, hl b hxb⟩
  · obtain ⟨i, -, hji, b, hb, hxb⟩ := hlim _ (zfNat_mem_omega n) j hj
    obtain ⟨-, k, hk, hik, hl⟩ := hap hb
    exact ⟨k, hk, (isOrdinal_omega.mem hk).isTransitive.mem_trans hji hik, b,
      (ZFSet.pair_mem_prod.mp (hff.1 hb)).2, hl, h.exists_nb_subset hxb⟩

/-- The sets with one element whose element has the property `P`. -/
@[expose] noncomputable def singles (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop) :
    ZFSet.{u} :=
  ZFSet.sep (fun G ↦ ∃ x ∈ aleph1In V, (x ∈ G ∧ ∀ y ∈ G, y = x) ∧ P x) (finSets V)

/-- The sets with one element with a definable property form a set of the model. -/
theorem singles_mem {P : ZFSet.{u} → Prop} (hP : Definable1 V P) : singles V P ∈ V := by
  have hW := aleph1In_mem (M := V)
  exact sep_mem_of_definable (by zfdef [hP]) finSets_mem

/-- **Hits.** If the points with a property are unbounded, then the sets with one such element have
all late points as limits. -/
theorem IsHitIn.hasLimits_singles (hf : IsHitIn 1 V T) {P : ZFSet.{u} → Prop}
    (hPV : singles V P ∈ V) (hu : ∀ c ∈ codes V, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ P x) :
    HasLimits V T (singles V P) := by
  refine hf _ hPV ZFSet.sep_subset (.inr ⟨1, by simp, fun G hG ↦ ?_⟩) fun c hc ↦ ?_
  · obtain ⟨-, x, -, ⟨-, hx⟩, -⟩ := ZFSet.mem_sep.mp hG
    exact_mod_cast Set.encard_le_one_iff.mpr fun a b ha hb ↦ (hx a ha).trans (hx b hb).symm
  · obtain ⟨x, hx, hcx, hl⟩ := hu c hc
    have hG : {x} ∈ finSets V :=
      mem_finSets.mpr ⟨fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx, by simp⟩
    exact ⟨{x}, ZFSet.mem_sep.mpr ⟨hG, x, hx, ⟨ZFSet.mem_singleton.mpr rfl,
      fun _ ↦ ZFSet.mem_singleton.mp⟩, hl⟩, fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hcx⟩

/-- **Hits.** If the points with a definable property are unbounded, then they occur in all
neighbourhoods of all late points. -/
theorem IsHitIn.exists_bound (hf : IsHitIn 1 V T) {P : ZFSet.{u} → Prop} (hP : Definable1 V P)
    (hu : ∀ c ∈ codes V, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ P x) :
    ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ x ∈ aleph1In V,
      P x ∧ Nb T a n x := by
  obtain ⟨β, hβ, h⟩ := hf.hasLimits_singles (singles_mem hP) hu
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨G, hG, haG⟩ := h a ha hβa n hn
  obtain ⟨-, x, hx, ⟨hxG, -⟩, hP⟩ := ZFSet.mem_sep.mp hG
  exact ⟨x, hx, hP, haG x hxG⟩

variable {Q : ForcingPoset V}

/-- It is enough to settle families which are unbounded below all conditions. -/
theorem exists_settledFam_of_late (hA : A ∈ V) (hD : IsFamily Q A D) (hp : p ∈ Q.P)
    (hl : LateFam T Q A D p) (h : ∀ D, IsFamily Q A D → (∀ q ∈ Q.P, LateFam T Q A D q) →
      ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T Q A D q β) :
    ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T Q A D q β := by
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hDV := hD.mem
  have hpV := trans hP hp
  -- conditions incompatible with `p` put all members into the family
  let D' := ZFSet.pairSep (fun s F ↦ ZFSet.pair s F ∈ D ∨ ∀ r ∈ Q.P,
    ZFSet.pair r s ∈ Q.le → ¬ ZFSet.pair r p ∈ Q.le) Q.P A
  have hD' : IsFamily Q A D' := by
    refine ⟨pairSep_mem (by zfdef) hP hA, fun z hz ↦ ?_, fun {s t F} hs hts ↦ ?_⟩
    · obtain ⟨s, hs, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩
    · obtain ⟨-, hF, h⟩ := pair_mem_sep.mp hs
      exact pair_mem_sep.mpr ⟨hts.mem_left, hF, h.imp (hD.down · hts)
        fun h r hr hrt ↦ h r hr (ForcingPoset.Le.trans (poset := Q) hrt hts)⟩
  obtain ⟨q, hqp, β, hβ, hq⟩ := h D' hD' fun _ _ r hr _ c hc ↦ by
    by_cases hrp : ∃ s ∈ Q.P, ZFSet.pair s r ∈ Q.le ∧ ZFSet.pair s p ∈ Q.le
    · obtain ⟨s, hs, hsr, hsp⟩ := hrp
      obtain ⟨t, ht, hts, F, hF, hcF, htF⟩ := hl s hs hsp c hc
      exact ⟨t, ht, hts.trans hsr, F, hF, hcF, pair_mem_sep.mpr ⟨ht, hF, .inl htF⟩⟩
    · push Not at hrp
      obtain ⟨-, -, -, F, hF, hcF, -⟩ := hl p hp (.refl hp) c hc
      exact ⟨r, hr, .refl hr, F, hF, hcF, pair_mem_sep.mpr ⟨hr, hF, .inr hrp⟩⟩
  refine ⟨q, hqp, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨s, hs, hsr, F, hF, haF, hsF⟩ := hq a ha hβa n hn r hr hrq
  exact ⟨s, hs, hsr, F, hF, haF, (pair_mem_sep.mp hsF).2.2.resolve_right fun h ↦
    h s hs (Q.le_refl s hs) (hsr.trans (hrq.trans hqp))⟩

/-- **Criterion.** A system which is hit by single points stays so in the extension if families of
sets with at most one element which are unbounded below all conditions can be settled. -/
theorem isHitIn_extend_of_late {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) (h1 : aleph1In (M.extend Q hG).carrier = aleph1In M.carrier)
    (hT : T ∈ M.carrier) (h : ∀ A ∈ M.carrier, A ⊆ finSets M.carrier →
      (∀ F ∈ A, {x | x ∈ F}.encard ≤ 1) → ∀ D, IsFamily Q A D →
        (∀ q ∈ Q.P, LateFam T Q A D q) → ∀ p ∈ Q.P,
          ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T Q A D q β) :
    IsHitIn 1 (M.extend Q hG).carrier T := by
  refine isHitIn_extend hG h1 hT fun A hA hAs hAn D hD p hp hl ↦
    exists_settledFam_of_late hA hD hp hl fun D hD hl ↦ h A hA hAs ?_ D hD hl p hp
  rcases hAn with ⟨h1, -⟩ | ⟨k, hk, hAk⟩
  · exact (ENat.one_ne_top h1).elim
  · exact fun F hF ↦ (hAk F hF).trans hk

end TopologyByExample.Forcing.SubOstaszewski
