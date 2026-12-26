/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.HittingRows.AvoidRows
import TopologyByExample.Forcing.HitSystems.Common
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Nodes
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Avoiding posets keep systems which are hit by single points

The proof for Hechler forcing also works for the posets of finite sequences which avoid small sets.
Here a set of natural numbers is small if each of its infinite subsets has infinite intersection
with a member of a given family. In place of finite sets we use the following fact. If the set of
the good successors of a stem is not small, then it has an infinite subset which meets each small
set in a finite set. So a cluster point of the limits along this subset is a limit at the stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {T A D B S E e c s x p : ZFSet.{u}}

/-- The point `x` is a limit at the stem `s`. -/
private def AvoidLim (Q : ForcingPoset V) (T A D F e s x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ φ ∈ F, ∀ p ∈ Q.P,
    ZFSet.pair p (ZFSet.pair s φ) ∈ e → ∃ q ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧
      ∃ F ∈ A, Near T x n F ∧ ZFSet.pair q F ∈ D

private theorem definable_avoidLim {F : ZFSet.{u}} (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V)
    (hF : F ∈ V) (he : e ∈ V) : Definable2 V (AvoidLim Q T A D F e) := by
  have hnr := definable_near hT
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  unfold AvoidLim
  zfdef [hnr]

/-- **Successors.** Let `E` be an infinite set which is almost disjoint from all members of the
family. If the successors of a stem in `E` have limits outside a finite union of sets of the system,
then so does the stem. -/
private theorem exists_avoidLim_of_succ (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hD : IsFamily Q A D) (hB : B ∈ V) (hS : S ∈ V) (he : e ∈ V)
    (hC : IsCopy (small V B S) Q.le Q.P e) (hs : s ∈ FS.{u}) (hc : c ∈ codes V)
    (hE : E ∈ V) (hEo : Often (· ∈ E)) (hEc : ¬ Caught B S E)
    (hi : ∀ k ∈ ZFSet.omega.{u}, k ∈ E →
      ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ AvoidLim Q T A D (small V B S) e (snoc s k) x) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ AvoidLim Q T A D (small V B S) e s x := by
  have hF : FS.{u} ∈ V := FS_mem
  have hsV := trans hF hs
  have hl := definable_avoidLim (Q := Q) hT hA hD.mem (small_mem hB hS) he
  have hsn : Definable2 V fun k v ↦ v = snoc s k :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [s] (by simpa using hsV)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hcp hT hc
    (R := fun k x ↦ k ∈ E ∧ ∃ v ∈ FS.{u}, v = snoc s k ∧ AvoidLim Q T A D (small V B S) e v x)
    (by zfdef [hsn, hl]) fun i hi' ↦ by
      obtain ⟨k, hk, hik, hkE⟩ := hEo i hi'
      obtain ⟨x, hx, hcx, hl⟩ := hi k hk hkE
      exact ⟨k, hk, hik, x, hx, hcx, hkE, _, snoc_mem_finSeqs hs hk, rfl, hl⟩
  refine ⟨x, hx, hcx, fun n hn φ hφ p hp hpe ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hφV, -, hφs⟩ := mem_small.mp hφ
  -- only finitely many members of `E` are to be avoided at the stem
  let E' := ZFSet.sep (fun k ↦ ZFSet.pair s k ∈ φ) (E ∩ ZFSet.omega)
  have hE' : E' ∈ V := sep_mem_of_definable (by zfdef) (inter_mem hE omega_mem)
  have hm {k : ZFSet.{u}} : k ∈ E' ↔ (k ∈ E ∧ k ∈ ZFSet.omega.{u}) ∧ ZFSet.pair s k ∈ φ :=
    ZFSet.mem_sep.trans (and_congr_left' ZFSet.mem_inter)
  obtain ⟨a, ha, haE⟩ := not_often fun ho ↦ hEc ((hφs s hs E' hE' (fun _ h ↦ (hm.mp h).1.2) ho
    fun _ h ↦ (hm.mp h).2).mono fun _ h ↦ (hm.mp h).1.1)
  obtain ⟨k, hk, hak, b, -, ⟨hkE, _, hv, rfl, hl⟩, m, hmb⟩ := hlim n a ha
  have hkφ : ZFSet.pair s k ∉ φ := fun h ↦ ZFSet.mem_asymm hak (haE k hk (hm.mpr ⟨⟨hkE, hk⟩, h⟩))
  obtain ⟨r, hr, hre⟩ := hC.surj _ hv φ hφ
  have hrp : ZFSet.pair r p ∈ Q.le :=
    (hC.le_iff r hr p hp _ hv _ hs _ hφ _ hφ hre hpe).mpr (.step hs hk hkφ)
  obtain ⟨q, hq, hqr, F, hF, hbF, hqF⟩ := hl _ (zfNat_mem_omega m) φ hφ r hr hre
  exact ⟨q, hq, ForcingPoset.Le.trans (poset := Q) hqr hrp, F, hF,
    fun y hy ↦ hmb y (hbF y hy), hqF⟩

/-- **Stems.** If the family is unbounded below all conditions, then each stem has limits outside
any given finite union of sets of the system. -/
private theorem exists_avoidLim (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily Q A D) (hB : B ∈ V) (hS : S ∈ V) (he : e ∈ V)
    (hC : IsCopy (small V B S) Q.le Q.P e)
    (hl : ∀ q ∈ Q.P, LateFam T Q A D q) (hs : s ∈ FS.{u}) (hc : c ∈ codes V) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ AvoidLim Q T A D (small V B S) e s x := by
  by_contra hno
  have hF : FS.{u} ∈ V := FS_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hcV := trans codes_mem hc
  have hsl := definable_avoidLim (Q := Q) hT hA hD.mem (small_mem hB hS) he
  have hcov := definable_cov hT
  have hsn : Definable3 V fun u k v ↦ v = snoc u k :=
    ((PureDelta0.isSnoc 0 1 2).toDefinable3 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  let Good (u : ZFSet.{u}) : Prop :=
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ AvoidLim Q T A D (small V B S) e u x
  have hG : Definable1 V Good := by unfold Good; zfdef [hcov, hsl]
  -- the good successors of bad stems are to be avoided
  let R (u k : ZFSet.{u}) : Prop := ¬ Good u ∧ ∃ v ∈ FS.{u}, v = snoc u k ∧ Good v
  have hR : Definable2 V R := by unfold R; zfdef [hG, hsn]
  let φ := ZFSet.pairSep R FS.{u} ZFSet.omega.{u}
  have hφF : φ ∈ small V B S := by
    refine mem_small.mpr ⟨pairSep_mem hR hF hw, fun z hz ↦ ?_, fun u hu E hE _ hEo hEφ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    by_contra hEc
    obtain ⟨k, -, -, hk⟩ := hEo ∅ ZFSet.omega_zero
    refine (TreePoset.pair_mem_sep.mp (hEφ k hk)).2.2.1 (exists_avoidLim_of_succ h hcp hT hA hD
      hB hS he hC hu hc hE hEo hEc fun k _ hk ↦ ?_)
    obtain ⟨-, -, -, _, -, rfl, hg⟩ := TreePoset.pair_mem_sep.mp (hEφ k hk)
    exact hg
  -- the condition `(s, φ)` allows only bad stems
  have hbad {t : ZFSet.{u}} (ht : t ∈ FS.{u}) : s ⊆ t → (∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u},
      s ⊆ u → snoc u k ⊆ t → ZFSet.pair u k ∉ φ) → ¬ Good t := by
    induction ht using finSeqs_induction with
    | h0 =>
      intro hst _
      rwa [← ZFSet.ext fun x ↦ ⟨fun hx ↦ hst hx, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩]
    | hs r hr k hk ih =>
      intro hst hv hg
      rcases (subset_snoc_iff hs hr hk).mp hst with rfl | hsr
      · exact hno hg
      · exact hv r hr k hk hsr (fun _ h ↦ h) (TreePoset.pair_mem_sep.mpr ⟨hr, hk, ih hsr
          fun u hu j hj hsu hur ↦ hv u hu j hj hsu (hur.trans (subset_snoc _ _)), _,
            snoc_mem_finSeqs hr hk, rfl, hg⟩)
  obtain ⟨p, hp, hpe⟩ := hC.surj s hs φ hφF
  obtain ⟨r, hr, hrp, F, hF', hcF, hrF⟩ := hl p hp p hp (.refl hp) c hc
  obtain ⟨t, ht, χ, hχ, hre⟩ := hC.total r hr
  have hle := (hC.le_iff r hr p hp t ht s hs χ hχ φ hφF hre hpe).mp hrp
  obtain ⟨x, hx, hcx, hFx⟩ := h.exists_point (hAs hF') (hA1 F hF') hc hcF
  refine hbad ht hle.1 hle.2.2 ⟨x, hx, hcx, fun n hn ψ hψ p' hp' hpe' ↦ ?_⟩
  have hω := union_small hχ hψ
  obtain ⟨q, hq, hqe⟩ := hC.surj t ht _ hω
  exact ⟨q, hq, (hC.le_iff q hq p' hp' t ht t ht _ hω ψ hψ hqe hpe').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)), F, hF',
    fun y hy ↦ hFx y hy ▸ h.2.1 x hx n hn,
    hD.down hrF ((hC.le_iff q hq r hr t ht t ht _ hω χ hχ hqe hre).mpr
      (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)))⟩

/-- **Preservation.** A copy of an avoiding poset keeps systems which are hit by single points. -/
theorem isHitIn_avoid {M : CTM.{u}} {Q : ForcingPoset M.carrier} (hB : B ∈ M.carrier)
    (hS : S ∈ M.carrier) (he : e ∈ M.carrier) (hC : IsCopy (small M.carrier B S) Q.le Q.P e)
    (hQ : HasCCC M.carrier Q) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) : IsHitIn 1 (M.extend _ hG).carrier T := by
  refine isHitIn_extend_of_late hG
    (proper_preserves_aleph1 M _ (isProperIn_of_hasCCC _ hQ) hG) hT
    fun A hA hAs hA1 D hD hl p hp ↦ ?_
  have hcp := h.isCompactIn_of_hit le_rfl hf
  have hFS : FS.{u} ∈ M.carrier := FS_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW := aleph1In_mem (M := M.carrier)
  have hsl := definable_avoidLim (Q := Q) hT hA hD.mem (small_mem hB hS) he
  have hnb : Definable3 M.carrier (Nb T) := definable_nb hT
  let R (s β : ZFSet.{u}) : Prop := ∀ a ∈ aleph1In M.carrier, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ x ∈ aleph1In M.carrier, AvoidLim Q T A D (small M.carrier B S) e s x ∧ Nb T a n x
  obtain ⟨β, hβ, hβs⟩ := exists_countable_bound hFS isCountableIn_finSeqs_omega (R := R)
    (by unfold R; zfdef [hsl, hnb]) fun s hs ↦ hf.exists_bound
      (P := AvoidLim Q T A D (small M.carrier B S) e s)
      (by have := trans hFS hs; zfdef [hsl]) fun c hc ↦
        exists_avoidLim h hcp hT hA hAs hA1 hD hB hS he hC hl hs hc
  refine ⟨p, .refl hp, β, hβ, fun a ha hβa n hn r hr _ ↦ ?_⟩
  obtain ⟨s, hs, φ, hφ, hre⟩ := hC.total r hr
  obtain ⟨γ, hγ, hR⟩ := hβs s hs
  obtain ⟨x, -, hx, hax⟩ :=
    hR a ha ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hγ hβa) n hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hax
  obtain ⟨q, hq, hqr, F, hF, hxF, hqF⟩ := hx _ (zfNat_mem_omega m) φ hφ r hr hre
  exact ⟨q, hq, hqr, F, hF, fun y hy ↦ hm y (hxF y hy), hqF⟩

/-- The avoiding iterands keep systems which are hit by single points. -/
theorem supplies_avoid_keepsHit {M : CTM.{u}} {b : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hb : b ∈ M.carrier) : ProperIteration.Supplies (AvoidCoding.avoidSpec hB hb) (KeepsHit 1) :=
  (AvoidCoding.avoidData hB).supplies_spec hb fun N hN _ _ hc hg T hT hd hf H hH ↦ by
    have hW := hN (aleph1In_mem (M := M.carrier))
    obtain ⟨e, he, h⟩ := AvoidCoding.exists_isCopy (hW := hW) (hB := hN hB) (hc := hc) (hg := hg)
    exact isHitIn_avoid (hN hB) (AvoidCoding.rel_mem hW hc hg) he h
      (AvoidCoding.hasCCC_poset hW (hN hB) hc hg) hT hd hf hH

end TopologyByExample.Forcing.SubOstaszewski
