/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Common
public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Hechler forcing keeps systems which are hit by single points

Let the conditions of Hechler forcing force a set of countable ordinals to be unbounded for a dense
and countably compact system of neighbourhoods on `ω₁`. A point is a limit at a stem if no condition
with this stem prevents that members of any given neighbourhood of the point are put into the set.
By countable compactness, a stem has limits outside a given finite union of sets of the system if
infinitely many of its successors have them. So if a stem has no such limits, then some condition
with this stem allows only stems without such limits. This is impossible, since it has an extension
which puts a point outside the union into the set. Hence the limits at each stem are unbounded.
There are only countably many stems, so every late point has limits at all stems in all its
neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {T A D e c s x p : ZFSet.{u}}

/-- The point `x` is a limit at the stem `s`. -/
private def StemLim (Q : ForcingPoset V) (T A D e s x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ φ ∈ funsIn V FS.{u} ZFSet.omega.{u}, ∀ p ∈ Q.P,
    ZFSet.pair p (ZFSet.pair s φ) ∈ e → ∃ q ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧
      ∃ F ∈ A, Near T x n F ∧ ZFSet.pair q F ∈ D

private theorem definable_stemLim (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) (he : e ∈ V) :
    Definable2 V (StemLim Q T A D e) := by
  have hnr := definable_near hT
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hf : funsIn V FS.{u} ZFSet.omega.{u} ∈ V := funsIn_mem FS_mem omega_mem
  unfold StemLim
  zfdef [hnr]

/-- **Successors.** If infinitely many successors of a stem have limits outside a finite union of
sets of the system, then so does the stem. -/
private theorem exists_stemLim_of_succ (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hD : IsFamily Q A D) (he : e ∈ V) (hC : IsCopy V Q.le Q.P e)
    (hs : s ∈ FS.{u}) (hc : c ∈ codes V)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧
      ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ StemLim Q T A D e (snoc s k) x) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ StemLim Q T A D e s x := by
  have hF : FS.{u} ∈ V := FS_mem
  have hsV := trans hF hs
  have hl := definable_stemLim (Q := Q) hT hA hD.mem he
  have hsn : Definable2 V fun k v ↦ v = snoc s k :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [s] (by simpa using hsV)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hcp hT hc
    (R := fun k x ↦ ∃ v ∈ FS.{u}, v = snoc s k ∧ StemLim Q T A D e v x)
    (by zfdef [hsn, hl]) fun i hi' ↦ by
      obtain ⟨k, hk, hik, x, hx, hcx, hl⟩ := hi i hi'
      exact ⟨k, hk, hik, x, hx, hcx, _, snoc_mem_finSeqs hs hk, rfl, hl⟩
  refine ⟨x, hx, hcx, fun n hn φ hφ p hp hpe ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hφs := apply_mem_codomain ((mem_funsIn hF omega_mem).mp hφ).2 hs
  obtain ⟨k, hk, hik, b, -, ⟨_, hv, rfl, hl⟩, m, hm⟩ := hlim n _ hφs
  obtain ⟨r, hr, hre⟩ := hC.surj _ hv φ hφ
  have hrp : ZFSet.pair r p ∈ Q.le := (hC.le_iff r hr p hp _ hv _ hs _ hφ _ hφ hre hpe).mpr
    (.step hs hk ((isOrdinal_omega.mem hk).isTransitive _ hik))
  obtain ⟨q, hq, hqr, F, hF, hbF, hqF⟩ := hl _ (zfNat_mem_omega m) φ hφ r hr hre
  exact ⟨q, hq, ForcingPoset.Le.trans (poset := Q) hqr hrp, F, hF,
    fun y hy ↦ hm y (hbF y hy), hqF⟩

/-- **Stems.** If the family is unbounded below all conditions, then each stem has limits outside
any given finite union of sets of the system. -/
private theorem exists_stemLim (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily Q A D) (he : e ∈ V) (hC : IsCopy V Q.le Q.P e)
    (hl : ∀ q ∈ Q.P, LateFam T Q A D q) (hs : s ∈ FS.{u}) (hc : c ∈ codes V) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ StemLim Q T A D e s x := by
  by_contra hno
  have hF : FS.{u} ∈ V := FS_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hcV := trans codes_mem hc
  have hsl := definable_stemLim (Q := Q) hT hA hD.mem he
  have hcov := definable_cov hT
  have hsn : Definable3 V fun u k v ↦ v = snoc u k :=
    ((PureDelta0.isSnoc 0 1 2).toDefinable3 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  let Good (u : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ StemLim Q T A D e u x
  have hG : Definable1 V Good := by unfold Good; zfdef [hcov, hsl]
  -- the values of `φ` exclude the good successors of bad stems
  let R (u m : ZFSet.{u}) : Prop := ¬ Good u → ∀ k ∈ ZFSet.omega.{u}, ∀ v ∈ FS.{u},
    v = snoc u k → Good v → k ∈ m
  obtain ⟨φ, hφ, hφf, hφR⟩ := exists_selector_of_definable hF hw (P := R)
    (by unfold R; zfdef [hG, hsn]) fun u hu ↦ by
      by_cases hg : Good u
      · exact ⟨_, zfNat_mem_omega 0, fun h ↦ (h hg).elim⟩
      by_contra! hN
      refine hg (exists_stemLim_of_succ h hcp hT hA hD he hC hu hc fun i hi ↦ ?_)
      have h' := hN _ (ZFSet.omega_succ hi)
      simp only [R, not_forall] at h'
      obtain ⟨-, k, hk, v, -, rfl, ⟨x, hx, hcx, hv⟩, hki⟩ := h'
      refine ⟨k, hk, ?_, x, hx, hcx, hv⟩
      rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hi) with h' | rfl | h'
      · exact (hki (ZFSet.mem_insert_of_mem _ h')).elim
      · exact (hki (ZFSet.mem_insert _ _)).elim
      · exact h'
  have hφF : φ ∈ funsIn V FS.{u} ZFSet.omega.{u} := (mem_funsIn hF omega_mem).mpr ⟨hφ, hφf⟩
  -- the condition `(s, φ)` allows only bad stems
  have hbad {t : ZFSet.{u}} (ht : t ∈ FS.{u}) : s ⊆ t → (∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u},
      s ⊆ u → snoc u k ⊆ t → apply φ u ⊆ k) → ¬ Good t := by
    induction ht using finSeqs_induction with
    | h0 =>
      intro hst _
      rwa [← ZFSet.ext fun x ↦ ⟨fun hx ↦ hst hx, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩]
    | hs r hr k hk ih =>
      intro hst hv hg
      rcases (subset_snoc_iff hs hr hk).mp hst with rfl | hsr
      · exact hno hg
      · refine ZFSet.mem_irrefl k (hv r hr k hk hsr (fun _ h ↦ h) (hφR r hr (ih hsr
          fun u hu j hj hsu hur ↦ hv u hu j hj hsu (hur.trans (subset_snoc _ _))) k hk _
            (snoc_mem_finSeqs hr hk) rfl hg))
  obtain ⟨p, hp, hpe⟩ := hC.surj s hs φ hφF
  obtain ⟨r, hr, hrp, F, hF', hcF, hrF⟩ := hl p hp p hp (.refl hp) c hc
  obtain ⟨t, ht, χ, hχ, hre⟩ := hC.total r hr
  have hle := (hC.le_iff r hr p hp t ht s hs χ hχ φ hφF hre hpe).mp hrp
  obtain ⟨x, hx, hcx, hFx⟩ := h.exists_point (hAs hF') (hA1 F hF') hc hcF
  refine hbad ht hle.1 hle.2.2 ⟨x, hx, hcx, fun n hn ψ hψ p' hp' hpe' ↦ ?_⟩
  obtain ⟨ω, hω, hle'⟩ := exists_upper hχ hψ
  obtain ⟨q, hq, hqe⟩ := hC.surj t ht ω hω
  exact ⟨q, hq, (hC.le_iff q hq p' hp' t ht t ht ω hω ψ hψ hqe hpe').mpr
    (.of_values fun u hu ↦ (hle' u hu).2), F, hF', fun y hy ↦ hFx y hy ▸ h.2.1 x hx n hn,
    hD.down hrF ((hC.le_iff q hq r hr t ht t ht ω hω χ hχ hqe hre).mpr
      (.of_values fun u hu ↦ (hle' u hu).1))⟩

/-- **Preservation.** Hechler forcing keeps systems which are hit by single points. -/
theorem isHitIn_hechler {M : CTM.{u}} {Q : ForcingPoset M.carrier} (he : e ∈ M.carrier)
    (hC : IsCopy M.carrier Q.le Q.P e) (hQ : HasCCC M.carrier Q) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) : IsHitIn 1 (M.extend _ hG).carrier T := by
  refine isHitIn_extend_of_late hG
    (proper_preserves_aleph1 M _ (isProperIn_of_hasCCC _ hQ) hG) hT
    fun A hA hAs hA1 D hD hl p hp ↦ ?_
  have hcp := h.isCompactIn_of_hit le_rfl hf
  have hFS : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW := aleph1In_mem (M := M.carrier)
  have hsl := definable_stemLim (Q := Q) hT hA hD.mem he
  have hnb : Definable3 M.carrier (Nb T) := definable_nb hT
  let R (s β : ZFSet.{u}) : Prop := ∀ a ∈ aleph1In M.carrier, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ x ∈ aleph1In M.carrier, StemLim Q T A D e s x ∧ Nb T a n x
  obtain ⟨β, hβ, hβs⟩ := exists_countable_bound hFS isCountableIn_finSeqs_omega (R := R)
    (by unfold R; zfdef [hsl, hnb]) fun s hs ↦ hf.exists_bound (P := StemLim Q T A D e s)
      (by have := trans hFS hs; zfdef [hsl]) fun c hc ↦
        exists_stemLim h hcp hT hA hAs hA1 hD he hC hl hs hc
  refine ⟨p, .refl hp, β, hβ, fun a ha hβa n hn r hr _ ↦ ?_⟩
  obtain ⟨s, hs, φ, hφ, hre⟩ := hC.total r hr
  obtain ⟨γ, hγ, hR⟩ := hβs s hs
  obtain ⟨x, -, hx, hax⟩ :=
    hR a ha ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hγ hβa) n hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hax
  obtain ⟨q, hq, hqr, F, hF, hxF, hqF⟩ := hx _ (zfNat_mem_omega m) φ hφ r hr hre
  exact ⟨q, hq, hqr, F, hF, fun y hy ↦ hm y (hxF y hy), hqF⟩

end TopologyByExample.Forcing.SubOstaszewski
