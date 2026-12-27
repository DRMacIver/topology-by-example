/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.ProperIteration.ReflectReals
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting columns after countable forcing

Let `F` be a free filter and `K` a dense family of infinite sets, both in a model `N`, and let `A`
and `B` be sets of naturals in the extension of `N` by a generic filter on a countable partial
order. If every set in `N` containing `A` belongs to `F`, and the same holds for `B`, then some
member of `K` meets both `A` and `B` in infinite sets. Below some condition in the generic filter
the sets of possible members of `A` and of `B` all belong to `F`. There are countably many of them,
and a member of `K` almost contained in all of them is as required.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

section Filters

variable {M N : Set ZFSet.{u}} {F K : ZFSet.{u}}

theorem FreeFilterIn.sub (hF : FreeFilterIn M F) {E : ZFSet.{u}} (hE : E ∈ F) :
    E ⊆ ZFSet.omega := (hF.2.1 E hE).1

theorem FreeFilterIn.superset (hF : FreeFilterIn M F) {E X : ZFSet.{u}} (hE : E ∈ F) (hX : X ∈ M)
    (hXω : X ⊆ ZFSet.omega) (h : E ⊆ X) : X ∈ F :=
  hF.2.2.2 X hX hXω E hE _ (zfNat_mem_omega 0) fun _ hn _ ↦ h hn

variable [TransitiveModel M] [TransitiveModel N]

theorem FreeFilterIn.inter (hF : FreeFilterIn M F) (hFM : F ∈ M) {E E' : ZFSet.{u}} (hE : E ∈ F)
    (hE' : E' ∈ F) : E ∩ E' ∈ F := by
  obtain ⟨X, hX, h⟩ := hF.2.2.1 E hE E' hE'
  exact hF.superset hX (inter_mem (trans hFM hE) (trans hFM hE'))
    (fun x hx ↦ hF.sub hE (ZFSet.mem_inter.mp hx).1) fun x hx ↦ ZFSet.mem_inter.mpr (h x hx)

/-- The trace of a free filter on a submodel is a free filter of the submodel. -/
theorem FreeFilterIn.trace (hF : FreeFilterIn M F) (hFM : F ∈ M) (hN : N ⊆ M) {F' : ZFSet.{u}}
    (hF' : ∀ x, x ∈ F' ↔ x ∈ F ∧ x ∈ N) : FreeFilterIn N F' := by
  refine ⟨(hF' _).mpr ⟨hF.1, omega_mem⟩, fun E hE ↦ hF.2.1 E ((hF' E).mp hE).1,
    fun E hE E' hE' ↦ ?_, fun X hX hXω E hE m hm h ↦ (hF' X).mpr
      ⟨hF.2.2.2 X (hN hX) hXω E ((hF' E).mp hE).1 m hm h, hX⟩⟩
  obtain ⟨hE, hEN⟩ := (hF' E).mp hE
  obtain ⟨hE', hEN'⟩ := (hF' E').mp hE'
  exact ⟨E ∩ E', (hF' _).mpr ⟨hF.inter hFM hE hE', inter_mem hEN hEN'⟩,
    fun n hn ↦ ZFSet.mem_inter.mp hn⟩

/-- Countably many members of a free filter have an infinite pseudointersection. -/
theorem FreeFilterIn.exists_pseudointersection (hF : FreeFilterIn N F) (hFN : F ∈ N)
    {D : ZFSet.{u}} (hD : D ∈ N) (hDF : D ⊆ F) (hDc : IsCountableIn N D) :
    ∃ S ∈ N, IsInfiniteSubOmega S ∧
      ∀ E ∈ D, ∃ m ∈ ZFSet.omega, ∀ n ∈ S, m ∈ n → n ∈ E := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨e, he, hei⟩ := hDc
  have hef := isFunction_of_isFunc hei.1
  let R (k x y : ZFSet.{u}) : Prop := x ∈ y ∧ ∀ E ∈ D, ∀ j ∈ k, ZFSet.pair E j ∈ e → y ∈ E
  have hR : Definable3 N R := by
    unfold R
    zfdef
  -- Finitely many members of the filter contain a common member.
  have hfin (k : ℕ) : ∃ X ∈ F, ∀ E ∈ D, ∀ j ∈ zfNat.{u} k, ZFSet.pair E j ∈ e → X ⊆ E := by
    induction k with
    | zero => exact ⟨_, hF.1, fun E _ j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
    | succ k ih =>
      obtain ⟨X, hX, h⟩ := ih
      by_cases hk : ∃ E ∈ D, ZFSet.pair E (zfNat k) ∈ e
      · obtain ⟨E, hE, hEk⟩ := hk
        refine ⟨X ∩ E, hF.inter hFN hX (hDF hE), fun E' hE' j hj hj' x hx ↦ ?_⟩
        obtain ⟨hx, hxE⟩ := ZFSet.mem_inter.mp hx
        rcases ZFSet.mem_insert_iff.mp (show j ∈ insert (zfNat k) (zfNat k) from hj) with rfl | hj
        · exact hei.apply_inj hE hE' ((apply_eq_of_mem hef hEk).trans
            (apply_eq_of_mem hef hj').symm) ▸ hxE
        · exact h E' hE' j hj hj' hx
      · refine ⟨X, hX, fun E' hE' j hj hj' ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp (show j ∈ insert (zfNat k) (zfNat k) from hj) with rfl | hj
        · exact (hk ⟨E', hE', hj'⟩).elim
        · exact h E' hE' j hj hj'
  obtain ⟨g, hg, hgf, -, hgR⟩ := exists_sequence_of_definable hω (zfNat_mem_omega 0) hR (by
    intro k hk x hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨X, hX, h⟩ := hfin k
    obtain ⟨y, hy, hxy⟩ := (hF.2.1 X hX).2 x hx
    exact ⟨y, hF.sub hX hy, hxy, fun E hE j hj hj' ↦ h E hE j hj hj' hy⟩)
  have hgm (k : ℕ) : ∃ n : ℕ, apply g (zfNat k) = zfNat n :=
    mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega k))
  choose f hfg using hgm
  have hstep (k : ℕ) : f k < f (k + 1) := by
    have := (hgR _ (zfNat_mem_omega k)).1
    rw [show insert (zfNat k) (zfNat k) = zfNat.{u} (k + 1) from rfl, hfg, hfg] at this
    exact zfNat_mem_iff.mp this
  have hmono : StrictMono f := strictMono_nat_of_lt_succ hstep
  have hran {x : ZFSet.{u}} : x ∈ ran g ↔ ∃ k, x = zfNat (f k) := by
    rw [mem_ran]
    constructor
    · rintro ⟨k, hk⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
      exact ⟨k, (apply_eq_of_mem (isFunction_of_isFunc hgf) hk).symm.trans (hfg k)⟩
    · rintro ⟨k, rfl⟩
      exact ⟨zfNat k, hfg k ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega k)⟩
  refine ⟨ran g, ran_mem hg, ⟨fun x hx ↦ ?_, fun m hm ↦ ?_⟩, fun E hE ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := hran.mp hx
    exact zfNat_mem_omega _
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hran.mpr ⟨m + 1, rfl⟩,
      zfNat_mem_iff.mpr ((hmono.id_le (m + 1)).trans_lt' m.lt_succ_self)⟩
  · obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain hei.1 hE)
    have hEj : ZFSet.pair E (zfNat j) ∈ e :=
      hj ▸ pair_apply_mem hef ((dom_eq_of_isFunc hei.1).symm ▸ hE)
    refine ⟨zfNat (f (j + 1)), zfNat_mem_omega _, fun n hn hjn ↦ ?_⟩
    obtain ⟨k, rfl⟩ := hran.mp hn
    have hk : j + 1 < k := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hjn)
    obtain ⟨k, rfl⟩ : ∃ l, k = l + 1 := ⟨k - 1, by omega⟩
    have := (hgR _ (zfNat_mem_omega k)).2 E hE _ (zfNat_mem_iff.mpr (by omega)) hEj
    rwa [show insert (zfNat k) (zfNat k) = zfNat.{u} (k + 1) from rfl, hfg] at this

end Filters

section Step

open MillerReflect

variable {N : CTM.{u}} (Q : ForcingPoset N.carrier) {H : Set ZFSet.{u}} {F K A B : ZFSet.{u}}

/-- The set of naturals which some condition compatible with `q` puts into the set named by `c`. -/
private def hull (c q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ p ∈ Q.P, ZFSet.pair (check Q.one n) p ∈ c ∧ Q.Compat p q) ZFSet.omega

variable {Q}

private theorem check_term {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N.carrier t) :
    DefTerm N.carrier (fun ρ ↦ check Q.one (t ρ)) :=
  .app1 (F := check Q.one) (((definable2_check Q.one_mem).reindex (fun | 0 => 1 | _ => 0)).of_iff
    fun _ _ ↦ Iff.rfl) (fun _ hx ↦ check_mem Q.one_mem hx) ht

private theorem compat_def : Definable2 N.carrier Q.Compat := by
  have hP := Q.P_mem
  have : Definable2 N.carrier (fun p q ↦ ∃ r ∈ Q.P, Q.Le r p ∧ Q.Le r q) := by
    zfdef [definable_le Q]
  exact this.of_iff fun _ _ ↦ Iff.rfl

private theorem hull_mem {c q : ZFSet.{u}} (hc : c ∈ N.carrier) (hq : q ∈ N.carrier) :
    hull Q c q ∈ N.carrier := by
  have hP := Q.P_mem
  exact sep_mem_of_definable (by zfdef [check_term (.var _), compat_def (Q := Q)]) omega_mem

private theorem mem_hull {c q n : ZFSet.{u}} : n ∈ hull Q c q ↔
    n ∈ ZFSet.omega ∧ ∃ p ∈ Q.P, ZFSet.pair (check Q.one n) p ∈ c ∧ Q.Compat p q := ZFSet.mem_sep

private theorem hull_def {c : ZFSet.{u}} (hc : c ∈ N.carrier) :
    Definable2 N.carrier (fun y q ↦ y = hull Q c q) := by
  have hP := Q.P_mem
  have : Definable2 N.carrier (fun y q ↦ y ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega, (n ∈ y ↔
      ∃ p ∈ Q.P, ZFSet.pair (check Q.one n) p ∈ c ∧ Q.Compat p q)) := by
    zfdef [check_term (.var _), compat_def (Q := Q)]
  refine this.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · ext n
    rw [mem_hull]
    exact ⟨fun hn ↦ ⟨h.1 hn, (h.2 n (h.1 hn)).mp hn⟩, fun hn ↦ (h.2 n hn.1).mpr hn.2⟩
  · rw [h]
    exact ⟨ZFSet.sep_subset, fun n hn ↦ mem_hull.trans (and_iff_right hn)⟩

private theorem hull_term {c : ZFSet.{u}} (hc : c ∈ N.carrier)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N.carrier t) :
    DefTerm N.carrier (fun ρ ↦ hull Q c (t ρ)) :=
  .app1 (F := hull Q c) (hull_def hc) (fun _ hx ↦ hull_mem hc hx) ht

private theorem val_sub_hull (hH : IsGeneric Q H) {c q : ZFSet.{u}}
    (hc : c ∈ codes Q ZFSet.omega) (hω : val H c ⊆ ZFSet.omega) (hq : q ∈ H) :
    val H c ⊆ hull Q c q := fun n hn ↦ by
  obtain ⟨p, hp, h⟩ := (bit Q hH.one_mem omega_mem hc).mp hn
  exact mem_hull.mpr ⟨hω hn, p, hH.subset hp, h, hH.compat hp hq⟩

/-- **Splitting columns after countable forcing.** Let `F` be a free filter and `K` a dense family
of the model `N`. If all sets of `N` containing the sets `A` and `B` of a generic extension by a
countable partial order belong to `F`, then some member of `K` meets both in infinite sets. -/
theorem exists_meetsBoth (hQ : IsCountableIn N.carrier Q.P) (hH : IsGeneric Q H)
    (hFN : F ∈ N.carrier) (hF : FreeFilterIn N.carrier F) (hK : DenseFamilyIn N.carrier K)
    (hKN : K ∈ N.carrier) (hA : A ∈ (N.extend Q hH).carrier) (hAω : A ⊆ ZFSet.omega)
    (hAF : ∀ E ∈ N.carrier, E ⊆ ZFSet.omega → A ⊆ E → E ∈ F)
    (hB : B ∈ (N.extend Q hH).carrier) (hBω : B ⊆ ZFSet.omega)
    (hBF : ∀ E ∈ N.carrier, E ⊆ ZFSet.omega → B ⊆ E → E ∈ F) : ∃ T ∈ K, MeetsBoth T A B := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hP := Q.P_mem
  obtain ⟨a, ha, rfl⟩ := exists_code Q hH hω hA hAω
  obtain ⟨b, hb, rfl⟩ := exists_code Q hH hω hB hBω
  have haN := trans (codes_mem Q hω) ha
  have hbN := trans (codes_mem Q hω) hb
  have hle := definable_le Q
  -- Below some condition of the filter all hulls belong to `F`.
  let Bad (q : ZFSet.{u}) : Prop := ¬ (hull Q a q ∈ F ∧ hull Q b q ∈ F)
  have hBad : Definable1 N.carrier Bad := by
    unfold Bad
    zfdef [hull_term haN (.var _), hull_term hbN (.var _)]
  obtain ⟨q₀, hq₀, hgood⟩ : ∃ q₀ ∈ H, ∀ r ∈ Q.P, Q.Le r q₀ → ¬ Bad r := by
    obtain ⟨q, hq, h, -⟩ := hH.meets_definable_denseBelow hH.one_mem
      (Q := fun q ↦ Bad q ∨ ∀ r ∈ Q.P, Q.Le r q → ¬ Bad r) (by zfdef [hle, hBad]) (by
        intro q hq _
        by_cases h : ∃ r ∈ Q.P, Q.Le r q ∧ Bad r
        · obtain ⟨r, hr, hrq, h⟩ := h
          exact ⟨r, hr, hrq, .inl h⟩
        · exact ⟨q, hq, Q.le_refl q hq, .inr fun r hr hrq hb ↦ h ⟨r, hr, hrq, hb⟩⟩)
    refine ⟨q, hq, h.resolve_left fun hb' ↦ hb' ⟨?_, ?_⟩⟩
    · exact hAF _ (hull_mem haN (trans hP (hH.subset hq))) ZFSet.sep_subset
        (val_sub_hull hH ha hAω hq)
    · exact hBF _ (hull_mem hbN (trans hP (hH.subset hq))) ZFSet.sep_subset
        (val_sub_hull hH hb hBω hq)
  -- A member of `K` almost contained in all these hulls.
  let D := ZFSet.sep (fun E ↦ ∃ r ∈ Q.P, Q.Le r q₀ ∧ (E = hull Q a r ∨ E = hull Q b r)) F
  have hq₀N := trans hP (hH.subset hq₀)
  have hD : D ∈ N.carrier := sep_mem_of_definable
    (by zfdef [hle, hull_term haN (.var _), hull_term hbN (.var _)]) hFN
  have hDc : IsCountableIn N.carrier D := by
    have h2 : zfNat.{u} 2 ∈ N.carrier := trans hω (zfNat_mem_omega 2)
    have h2ω : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
    have hQ2 : IsCountableIn N.carrier (ZFSet.prod Q.P (zfNat 2)) :=
      hasInjectionIn_trans (prod_mem hP h2) (prod_mem hω hω) hω
        (hasInjectionIn_prod_map hP h2 hω hω hQ
          (hasInjectionIn_of_subset h2 h2ω))
        hasInjectionIn_omega_prod_omega
    have h0 : zfNat.{u} 0 ∈ N.carrier := trans hω (zfNat_mem_omega 0)
    have h1 : zfNat.{u} 1 ∈ N.carrier := trans hω (zfNat_mem_omega 1)
    obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable
      (P := fun E z ↦ ∃ r ∈ Q.P, (z = ZFSet.pair r (zfNat 0) ∧ E = hull Q a r) ∨
        (z = ZFSet.pair r (zfNat 1) ∧ E = hull Q b r)) hD (prod_mem hP h2)
      (by zfdef [hull_term haN (.var _), hull_term hbN (.var _)]) (by
        intro E hE
        obtain ⟨-, r, hr, -, rfl | rfl⟩ := ZFSet.mem_sep.mp hE
        · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, zfNat_mem_iff.mpr (by omega)⟩, r, hr,
            .inl ⟨rfl, rfl⟩⟩
        · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, zfNat_mem_iff.mpr (by omega)⟩, r, hr,
            .inr ⟨rfl, rfl⟩⟩)
    refine isCountableIn_of_hasInjectionIn hD (prod_mem hP h2) ⟨f, hf, hff, ?_⟩ hQ2
    intro E hE E' hE' z hz h h'
    have h := (apply_eq_of_mem (isFunction_of_isFunc hff) h) ▸ hfR E hE
    have h' := (apply_eq_of_mem (isFunction_of_isFunc hff) h') ▸ hfR E' hE'
    obtain ⟨r, -, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := h <;>
      obtain ⟨r', -, ⟨h, rfl⟩ | ⟨h, rfl⟩⟩ := h' <;> obtain ⟨rfl, h₀⟩ := ZFSet.pair_inj.mp h
    · rfl
    · exact absurd (zfNat_injective h₀) (by omega)
    · exact absurd (zfNat_injective h₀) (by omega)
    · rfl
  obtain ⟨S, hS, hSi, hSD⟩ := hF.exists_pseudointersection hFN hD ZFSet.sep_subset hDc
  obtain ⟨T, hT, hTS, hTi⟩ := hK S hS hSi
  have hTN := trans hKN hT
  have key {c : ZFSet.{u}} (hc : c ∈ codes Q ZFSet.omega) (hcN : c ∈ N.carrier)
      (hcF : ∀ r ∈ Q.P, Q.Le r q₀ → hull Q c r ∈ D) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) :
      ∃ n ∈ T, m ∈ n ∧ n ∈ val H c := by
    have hmN := trans hω hm
    obtain ⟨s, hs, n, hn, hmn, p, hp, hpc, hsp⟩ := CohenSymmetry.meets_of_cofinal hH
      (Q := fun s ↦ ∃ n ∈ T, m ∈ n ∧ ∃ p ∈ Q.P, ZFSet.pair (check Q.one n) p ∈ c ∧ Q.Le s p)
      (by zfdef [hle, check_term (.var _)]) (by
        intro p hp
        obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq₀
        obtain ⟨m', hm', h⟩ := hSD _ (hcF r (hH.subset hr) hrq)
        obtain ⟨n, hn, hmn, hmn'⟩ : ∃ n ∈ T, m ∈ n ∧ m' ∈ n := by
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
          obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
          obtain ⟨n, hn, h⟩ := hTi.2 _ (zfNat_mem_omega (max m m'))
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hTi.1 hn)
          rw [zfNat_mem_iff] at h
          exact ⟨_, hn, zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega)⟩
        obtain ⟨-, p', hp', hpc, s, hs, hsp, hsr⟩ := mem_hull.mp (h n (hTS hn) hmn')
        exact ⟨s, hs, Q.le_trans hsr hrp, n, hn, hmn, p', hp', hpc, hsp⟩)
    exact ⟨n, hn, hmn, (bit Q hH.one_mem hω hc).mpr
      ⟨p, hH.upward hs hp hsp, hpc⟩⟩
  exact ⟨T, hT, key ha haN fun r hr hrq ↦ ZFSet.mem_sep.mpr
      ⟨(not_not.mp (hgood r hr hrq)).1, r, hr, hrq, .inl rfl⟩,
    key hb hbN fun r hr hrq ↦ ZFSet.mem_sep.mpr
      ⟨(not_not.mp (hgood r hr hrq)).2, r, hr, hrq, .inr rfl⟩⟩

end Step

end TopologyByExample.Forcing.SplittingColumns
