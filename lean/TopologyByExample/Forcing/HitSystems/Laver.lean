/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Forcing.Laver.AgreementNodeChoice
import TopologyByExample.Forcing.LaverHitting.Elementary
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Laver forcing keeps systems which are hit by single points

Let a condition of Laver forcing force a set of countable ordinals to be unbounded for a dense and
countably compact system of neighbourhoods on `ω₁`. A point is a pure limit at a node if for each
of its neighbourhoods some condition with this node as its stem forces that members of the
neighbourhood can always be put into the set. By countable compactness, a node has pure limits
outside a given finite union of sets of the system if infinitely many of its successors have them.
Pruning gives such limits at every stem. So the pure limits at a stem are unbounded, and they reach
all neighbourhoods of all late points. A fusion over a countable elementary submodel, which treats
countably many neighbourhoods of points beyond the submodel, settles the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset LaverHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D K S U a c n p r s t x z θ : ZFSet.{u}}

/-- Below each condition stronger than `S` a member contained in the neighbourhood of `x` with index
`n` can be put into the family. -/
private def Put (V : Set ZFSet.{u}) [TransitiveModel V] (T A D x n S : ZFSet.{u}) : Prop :=
  ∀ r ∈ laverP V, ZFSet.pair r S ∈ laverLe V → ∃ s ∈ laverP V, ZFSet.pair s r ∈ laverLe V ∧
    ∃ F ∈ A, Near T x n F ∧ ZFSet.pair s F ∈ D

/-- The point `x` is a pure limit at the node `t` of `U`. -/
private def PureLim (V : Set ZFSet.{u}) [TransitiveModel V] (T A D U t x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∃ S ∈ laverP V, (ZFSet.pair S U ∈ laverLe V ∧ IsLaverStem S t) ∧
    Put V T A D x n S

/-- The conditions which put a member contained in the neighbourhood of `x` with index `n` into the
family. -/
private noncomputable def putters (V : Set ZFSet.{u}) [TransitiveModel V] (T A D x n : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ F ∈ A, Near T x n F ∧ ZFSet.pair s F ∈ D) (laverP V)

private theorem putters_mem (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) (hx : x ∈ V) (hn : n ∈ V) :
    putters V T A D x n ∈ V := by
  have hnr := definable_near hT
  exact sep_mem_of_definable (by zfdef [hnr]) laverP_mem

private theorem Put.predense (h : Put V T A D x n S) :
    IsPredenseBelow (laverPoset V) (putters V T A D x n) S := fun r hr ↦ by
  obtain ⟨s, hs, hsr, h⟩ := h r hr.mem_left hr
  exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩, s, hs, hsr, .refl hs⟩

private theorem Put.of_predense (hD : IsFamily (laverPoset V) A D)
    (h : IsPredenseBelow (laverPoset V) (putters V T A D x n) S) : Put V T A D x n S :=
  fun r _ hr ↦ by
    obtain ⟨a, ha, s, hs, hsr, hsa⟩ := h r hr
    obtain ⟨-, F, hF, hxF, haF⟩ := ZFSet.mem_sep.mp ha
    exact ⟨s, hs, hsr, F, hF, hxF, hD.down haF hsa⟩

private theorem definable_put (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) :
    Definable3 V (Put V T A D) := by
  have hnr := definable_near hT
  have hP := laverP_mem (M := V)
  have hL := laverLe_mem (M := V)
  unfold Put
  zfdef [hnr]

private theorem definable_pureLim (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) (hU : IsLaverTree V U) :
    Definable2 V (PureLim V T A D U) := by
  have hpu := definable_put hT hA hD
  have hP := laverP_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hst : Definable2 V fun t S ↦ ZFSet.pair S U ∈ laverLe V ∧ IsLaverStem S t :=
    definable2_laver_le_stem hU
  unfold PureLim
  zfdef [hpu, hst]

/-- **Successors.** If infinitely many successors of a node have pure limits outside a finite union
of sets of the system, then so does the node. -/
private theorem exists_pureLim_of_succ (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hD : IsFamily (laverPoset V) A D) (hU : IsLaverTree V U)
    (ht : t ∈ U) (hcc : c ∈ codes V)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧ snoc t k ∈ U ∧
      ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U (snoc t k) x) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U t x := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcV := trans codes_mem hcc
  have hUV := hU.1
  let Next (k u : ZFSet.{u}) : Prop := u = snoc t k
  have hnx : Definable2 V Next :=
    (AgreementNode.delta0_snoc (trans hUV ht) 0 1).toDefinable
  have hpl := definable_pureLim hT hA hD.mem hU
  have hcov : Definable2 V (Cov V T) := ((delta0_cov 3 2 0 1 4).toDefinable2 (M := V)
    [T, aleph1In V, ZFSet.omega] (by simp [hT, hW, hw])).of_iff fun _ _ ↦ Iff.rfl
  let R (i x : ZFSet.{u}) : Prop := ¬ Cov V T c x ∧ ∃ k ∈ ZFSet.omega.{u}, i ∈ k ∧
    ∃ u ∈ U, Next k u ∧ PureLim V T A D U u x
  obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable hw hW (P := R)
    (by unfold R; zfdef [hcov, hnx, hpl]) fun i hi' ↦ by
      obtain ⟨k, hk, hik, hu, x, hx, hcx, hl⟩ := hi i hi'
      exact ⟨x, hx, hcx, k, hk, hik, _, hu, rfl, hl⟩
  obtain ⟨x, hx, hlim⟩ := hc f hf hff
  have hap {i b : ZFSet.{u}} (hb : ZFSet.pair i b ∈ f) : R i b := by
    have := hfR i (ZFSet.pair_mem_prod.mp (hff.1 hb)).1
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hb] at this
  refine ⟨x, hx, fun ⟨a, ha, m, hm, ham, hxa⟩ ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨l, hl⟩ := h.exists_nb_subset hxa
    obtain ⟨i, -, -, b, hb, hxb⟩ := hlim _ (zfNat_mem_omega l) _ (zfNat_mem_omega 0)
    exact (hap hb).1 ⟨a, ha, _, hm, ham, hl b hxb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hxV := trans hW hx
    obtain ⟨S, hS, hst, hp⟩ := LaverHasColor.of_succ (D := putters V T A D x (zfNat n)) hU
      (putters_mem hT hA hD.mem hxV (trans hw hn)) ht fun j hj ↦ by
        obtain ⟨i, -, hji, b, hb, hxb⟩ := hlim _ hn j hj
        obtain ⟨-, k, hk, hik, u, hu, rfl, hl⟩ := hap hb
        obtain ⟨m, hm⟩ := h.exists_nb_subset hxb
        obtain ⟨S, hS, ⟨hSU, hst⟩, hp⟩ := hl _ (zfNat_mem_omega m)
        refine ⟨k, hk, (isOrdinal_omega.mem hk).isTransitive.mem_trans hji hik, hu, S, hSU, hst,
          Put.predense fun r hr hrS ↦ ?_⟩
        obtain ⟨s, hs, hsr, F, hF, hbF, hsF⟩ := hp r hr hrS
        exact ⟨s, hs, hsr, F, hF, fun y hy ↦ hm y (hbF y hy), hsF⟩
    exact ⟨S, hS.mem_left, ⟨hS, hst⟩, .of_predense hD hp⟩

/-- **Stems.** If the family is unbounded below all conditions, then each stem has pure limits
outside any given finite union of sets of the system. -/
private theorem exists_pureLim (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (laverPoset V) A D) (hl : ∀ q ∈ laverP V, LateFam T (laverPoset V) A D q)
    (hU : IsLaverTree V U) (hs : IsLaverStem U s) (hcc : c ∈ codes V) :
    ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U s x := by
  by_contra hno
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hcV := trans codes_mem hcc
  have hpl := definable_pureLim hT hA hD.mem hU
  have hcov : Definable2 V (Cov V T) := ((delta0_cov 3 2 0 1 4).toDefinable2 (M := V)
    [T, aleph1In V, ZFSet.omega] (by simp [hT, hW, hw])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨R, hR, -, hbad⟩ := laver_prune hU hs
    (P := fun t ↦ ¬ ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U t x)
    (by zfdef [hcov, hpl]) hno fun t ht hst hb N hN ↦ by
      by_contra! hN'
      refine hb (exists_pureLim_of_succ h hc hT hA hD hU ht hcc fun i hi ↦ ?_)
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨k, hk, hik, hu⟩ := hs.2.2 t ht hst _ (zfNat_mem_omega (max N i))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have hik := zfNat_mem_iff.mp hik
      have hNk := zfNat_mem_iff.{u}.mpr ((le_max_left N i).trans_lt hik)
      have hik := zfNat_mem_iff.{u}.mpr ((le_max_right N i).trans_lt hik)
      exact ⟨_, hk, hik, hu, hN' _ hk hNk hu⟩
  obtain ⟨r, hr, hrR, F, hF, hcF, hrF⟩ := hl R hR.mem_left R hR.mem_left (.refl hR.mem_left) c hcc
  obtain ⟨hrt, -, hsub⟩ := laverPoset_le_iff.mp hrR
  obtain ⟨t, ht⟩ := hrt.2.2.2
  have hrU := hrR.trans hR
  refine hbad t (hsub ht.1)
    (ht.subset_of_tree_subset hU.2.1 (laverPoset_le_iff.mp hrU).2.2 hs) ?_
  obtain ⟨x, hx, hcx, hFx⟩ : ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ ∀ y ∈ F, y = x := by
    by_cases hF0 : ∃ x, x ∈ F
    · obtain ⟨x, hx⟩ := hF0
      exact ⟨x, (mem_finSets.mp (hAs hF)).1 hx, hcF x hx, fun y hy ↦
        Set.encard_le_one_iff.mp (hA1 F hF) y x hy hx⟩
    · obtain ⟨β, hβ, hb⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hcc
      exact ⟨β, hβ, fun hcβ ↦ ZFSet.mem_irrefl _ (hb β hcβ), fun y hy ↦ (hF0 ⟨y, hy⟩).elim⟩
  exact ⟨x, hx, hcx, fun n hn ↦ ⟨r, hr, ⟨hrU, ht⟩, fun q hq hqr ↦ ⟨q, hq,
    ForcingPoset.Le.refl (poset := laverPoset V) hq, F, hF,
      fun y hy ↦ hFx y hy ▸ h.2.1 _ hx _ hn, hD.down hrF hqr⟩⟩⟩

/-- **Reflection.** Below each tree of a countable elementary submodel there is one in the submodel
with the same stem which always allows a given neighbourhood of a point beyond the submodel. -/
private theorem exists_put_laver (hK : Model V θ K) (hP : laverP V ∈ K) (hL : laverLe V ∈ K)
    (h : IsDenseSystemIn V T) (hf : IsHitIn 1 V T) (hT : T ∈ K) {B C E : ZFSet.{u}}
    (hB : B ∈ K) (hBm : ∀ U t G, ZFSet.pair (ZFSet.pair U t) G ∈ B ↔ IsLaverTree V U ∧ t ∈ U ∧
      G ∈ finSets V ∧ ∃ x ∈ aleph1In V, (∀ y, y ∈ G ↔ y = x) ∧ PureLim V T A D U t x)
    (hC : C ∈ K) (hCm : ∀ S x n, ZFSet.pair S (ZFSet.pair x n) ∈ C ↔ S ∈ laverP V ∧
      x ∈ aleph1In V ∧ n ∈ ZFSet.omega.{u} ∧ Put V T A D x n S)
    (hE : E ∈ K) (hEm : ∀ S t, ZFSet.pair S t ∈ E ↔ S ∈ laverP V ∧ IsLaverStem S t)
    (hF : finSets V ∈ K) (hU : IsLaverTree V U) (hUK : U ∈ K) (hs : IsLaverStem U s)
    (hlim : ∀ c ∈ codes V, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ PureLim V T A D U s x)
    (ha : a ∈ aleph1In V) (haK : a ∉ Model.height V K) {m : ℕ} :
    ∃ S ∈ K, S ∈ laverP V ∧ (ZFSet.pair S U ∈ laverLe V ∧ IsLaverStem S s) ∧
      Put V T A D a (zfNat m) S := by
  have hUs : U ⊆ K := fun x hx ↦ hK.countable_subset hUK (isCountableIn_of_subset hU.1
    (finSeqs_mem_of_mem omega_mem) hU.2.1 isCountableIn_finSeqs_omega) hx
  have hsK := hUs hs.1
  have hp : ZFSet.pair U s ∈ K :=
    elemSubmodel_pair_mem hK.mem hK.regular hK.omega hK.elem.2.2 hUK hsK
  let Y := ZFSet.sep (fun G ↦ ZFSet.pair (ZFSet.pair U s) G ∈ B) (finSets V)
  have hY : Y ∈ K := hK.sep hF (PureDelta0.pair_mem 1 0 2) [ZFSet.pair U s, B]
    (by simp [hp, hB]) fun _ _ ↦ Iff.rfl
  obtain ⟨G, hG, hGK, haG⟩ := h.reflect_family hK hT hY (hf Y (hK.trans hY) ZFSet.sep_subset
    (.inr ⟨1, by simp, fun G hG ↦ by
      obtain ⟨-, -, -, x, -, hx, -⟩ := (hBm _ _ _).mp (ZFSet.mem_sep.mp hG).2
      exact_mod_cast Set.encard_le_one_iff.mpr fun a b ha hb ↦
        ((hx a).mp ha).trans ((hx b).mp hb).symm⟩) fun c hc ↦ by
      obtain ⟨x, hx, hcx, hl⟩ := hlim c hc
      have hG : {x} ∈ finSets V :=
        mem_finSets.mpr ⟨fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx, by simp⟩
      exact ⟨{x}, ZFSet.mem_sep.mpr ⟨hG, (hBm _ _ _).mpr ⟨hU, hs.1, hG, x, hx,
        fun _ ↦ ZFSet.mem_singleton, hl⟩⟩, fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hcx⟩)
    ha haK (zfNat_mem_omega m)
  obtain ⟨-, -, -, x, hx, hGx, hl⟩ := (hBm _ _ _).mp (ZFSet.mem_sep.mp hG).2
  obtain ⟨k, hk⟩ := h.exists_nb_subset (haG x ((hGx x).mpr rfl))
  have hxK : x ∈ K := by
    obtain ⟨y, hyK, hy, -⟩ := hK.witness hGK (P := fun y ↦ y = y) (PureDelta0.eq 0 0) []
      (by simp) (fun _ _ ↦ Iff.rfl) ⟨x, (hGx x).mpr rfl, rfl⟩
    exact (hGx y).mp hy ▸ hyK
  have hkK : zfNat k ∈ K :=
    hK.countable_subset (hK.omega_mem hP) isCountableIn_omega (zfNat_mem_omega k)
  have hxk : ZFSet.pair x (zfNat k) ∈ K :=
    elemSubmodel_pair_mem hK.mem hK.regular hK.omega hK.elem.2.2 hxK hkK
  obtain ⟨S₀, hS₀, ⟨hS₀U, hS₀s⟩, hS₀p⟩ := hl _ (zfNat_mem_omega k)
  obtain ⟨S, hSK, hS, hSU, hSs, hSC⟩ := hK.witness hP (P := fun S ↦
      ZFSet.pair S U ∈ laverLe V ∧ ZFSet.pair S s ∈ E ∧ ZFSet.pair S (ZFSet.pair x (zfNat k)) ∈ C)
    ((PureDelta0.pair_mem 0 1 2).and ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 5 6)))
    [U, laverLe V, s, E, ZFSet.pair x (zfNat k), C]
    (by simp [hUK, hL, hsK, hE, hxk, hC]) (fun _ _ ↦ Iff.rfl)
    ⟨S₀, hS₀, hS₀U, (hEm _ _).mpr ⟨hS₀, hS₀s⟩,
      (hCm _ _ _).mpr ⟨hS₀, hx, zfNat_mem_omega k, hS₀p⟩⟩
  refine ⟨S, hSK, hS, ⟨hSU, ((hEm _ _).mp hSs).2⟩, fun r hr hrS ↦ ?_⟩
  obtain ⟨t, ht, htr, F, hF, hxF, htF⟩ := ((hCm _ _ _).mp hSC).2.2.2 r hr hrS
  exact ⟨t, ht, htr, F, hF, fun y hy ↦ hk y (hxF y hy), htF⟩

/-- A family which is unbounded below all conditions can be settled below each condition. -/
private theorem exists_settled_of_late (h : IsDenseSystemIn V T) (hf : IsHitIn 1 V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (laverPoset V) A D) (hl : ∀ q ∈ laverP V, LateFam T (laverPoset V) A D q)
    (hp : p ∈ laverP V) :
    ∃ q, (laverPoset V).Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T (laverPoset V) A D q β := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := laverP_mem (M := V)
  have hL := laverLe_mem (M := V)
  have hDV := hD.mem
  have hnr := definable_near hT
  have hfs := finSets_mem (N := V)
  have hsq : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hpu := definable_put hT hA hDV
  have hst : Definable2 V fun t S ↦ ZFSet.pair S (finSeqs ZFSet.omega) ∈ laverLe V ∧
    IsLaverStem S t := definable2_laver_le_stem finSeqs_omega_isLaverTree
  have hle1 {S : ZFSet.{u}} (hS : S ∈ laverP V) :
      ZFSet.pair S (finSeqs ZFSet.omega) ∈ laverLe V := (laverPoset V).le_one _ hS
  -- the tables of pure limits, of the conditions allowing a neighbourhood and of stems
  let E := ZFSet.pairSep (fun S t ↦ ZFSet.pair S (finSeqs ZFSet.omega) ∈ laverLe V ∧
    IsLaverStem S t) (laverP V) (finSeqs ZFSet.omega)
  have hE : E ∈ V := pairSep_mem (by zfdef [hst]) hP hsq
  have hEm (S t) : ZFSet.pair S t ∈ E ↔ S ∈ laverP V ∧ IsLaverStem S t := by
    refine pair_mem_sep.trans ⟨fun h ↦ ⟨h.1, h.2.2.2⟩, fun h ↦ ⟨h.1, ?_, hle1 h.1, h.2⟩⟩
    exact (mem_laverP.mp h.1).2.1 h.2.1
  let C := ZFSet.pairSep (fun S z ↦ ∃ x ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u},
    z = ZFSet.pair x n ∧ Put V T A D x n S) (laverP V) (ZFSet.prod (aleph1In V) ZFSet.omega)
  have hC : C ∈ V := pairSep_mem (by zfdef [hpu]) hP (prod_mem hW hw)
  have hCm (S x n) : ZFSet.pair S (ZFSet.pair x n) ∈ C ↔ S ∈ laverP V ∧ x ∈ aleph1In V ∧
      n ∈ ZFSet.omega.{u} ∧ Put V T A D x n S := by
    refine pair_mem_sep.trans ⟨fun ⟨hS, _, x', hx, n', hn, he, h⟩ ↦ ?_,
      fun ⟨hS, hx, hn, h⟩ ↦ ⟨hS, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hS, hx, hn, h⟩
  let Lim (z G : ZFSet.{u}) : Prop := ∃ U ∈ laverP V, ∃ t ∈ U, z = ZFSet.pair U t ∧
    ∃ x ∈ aleph1In V, (x ∈ G ∧ ∀ y ∈ G, y = x) ∧ ∀ n ∈ ZFSet.omega.{u}, ∃ S ∈ laverP V,
      ZFSet.pair S U ∈ laverLe V ∧ ZFSet.pair S t ∈ E ∧ Put V T A D x n S
  let B := ZFSet.pairSep Lim (ZFSet.prod (laverP V) (finSeqs ZFSet.omega)) (finSets V)
  have hB : B ∈ V := pairSep_mem (by unfold Lim; zfdef [hpu]) (prod_mem hP hsq) hfs
  have hBm (U t G) : ZFSet.pair (ZFSet.pair U t) G ∈ B ↔ IsLaverTree V U ∧ t ∈ U ∧
      G ∈ finSets V ∧ ∃ x ∈ aleph1In V, (∀ y, y ∈ G ↔ y = x) ∧ PureLim V T A D U t x := by
    refine pair_mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, hG, U', hU, t', ht, he, x, hx, ⟨hxG, hGx⟩, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨mem_laverP.mp hU, ht, hG, x, hx, fun y ↦ ⟨hGx y, fun h ↦ h ▸ hxG⟩, fun n hn ↦ ?_⟩
      obtain ⟨S, hS, hSU, hSt, h⟩ := h n hn
      exact ⟨S, hS, ⟨hSU, ((hEm _ _).mp hSt).2⟩, h⟩
    · rintro ⟨hU, ht, hG, x, hx, hxG, h⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨mem_laverP.mpr hU, hU.2.1 ht⟩, hG, U, mem_laverP.mpr hU, t,
        ht, rfl, x, hx, ⟨(hxG x).mpr rfl, fun y ↦ (hxG y).mp⟩, fun n hn ↦ ?_⟩
      obtain ⟨S, hS, ⟨hSU, hSt⟩, h⟩ := h n hn
      exact ⟨S, hS, hSU, (hEm _ _).mpr ⟨hS, hSt⟩, h⟩
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [laverP V, laverLe V, T, B, C, E,
    finSets V, p] (by simp [hP, hL, hT, hB, hC, hE, hfs, trans hP hp])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hLK, hTK, hBK, hCK, hEK, hFK, hpK⟩ := hk
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  have hc := h.isCompactIn_of_hit le_rfl hf
  have hCx : Context V θ K := ⟨hK.mem, hK.regular, hK.omega, hK.elem, hPK, hLK⟩
  -- the requirements
  let N := ZFSet.pairSep (fun j X ↦ ∀ s ∈ laverP V, s ∈ X ↔ ∃ y ∈ aleph1In V,
    ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair y n) ∈ e ∧ ∃ F ∈ A, Near T y n F ∧
      ZFSet.pair s F ∈ D) ZFSet.omega (powersetIn V (laverP V))
  have hN : N ∈ V := pairSep_mem (by zfdef [hnr]) hw (powersetIn_mem hP)
  have hNm (j : ℕ) (X) : ZFSet.pair (zfNat j) X ∈ N ↔
      X = putters V T A D (x j) (zfNat (m j)) := by
    have hiff (s) : (∃ y ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair (zfNat j) (ZFSet.pair y n) ∈ e ∧ ∃ F ∈ A, Near T y n F ∧ ZFSet.pair s F ∈ D) ↔
        ∃ F ∈ A, Near T (x j) (zfNat (m j)) F ∧ ZFSet.pair s F ∈ D := by
      refine ⟨fun ⟨y, _, n, _, hj, h⟩ ↦ ?_, fun h ↦
        ⟨_, (hx j).1, _, zfNat_mem_omega _, (hxe j _).mpr rfl, h⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hj)
      exact h
    refine pair_mem_sep.trans ⟨fun ⟨_, hX, h⟩ ↦ ZFSet.ext fun s ↦ ?_, ?_⟩
    · refine ⟨fun hs ↦ ?_, fun hs ↦ ?_⟩
      · have hs' := ((mem_powersetIn hP).mp hX).2 hs
        exact ZFSet.mem_sep.mpr ⟨hs', (hiff s).mp ((h s hs').mp hs)⟩
      · obtain ⟨hs', hs⟩ := ZFSet.mem_sep.mp hs
        exact (h s hs').mpr ((hiff s).mpr hs)
    · rintro rfl
      exact ⟨zfNat_mem_omega j, (mem_powersetIn hP).mpr ⟨putters_mem hT hA hDV
        (trans hW (hx j).1) (trans hw (zfNat_mem_omega _)), ZFSet.sep_subset⟩, fun s hs ↦
          ZFSet.mem_sep.trans ((and_iff_right hs).trans (hiff s).symm)⟩
  have hNf : ZFSet.IsFunc ZFSet.omega (ran N) N := by
    refine ⟨fun z hz ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨j, hj, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hz⟩⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨_, (hNm j _).mpr rfl, fun X hX ↦ (hNm j X).mp hX⟩
  have hR : ran N ∈ V := ran_mem hN
  have hRc : IsCountableIn V (ran N) := (isCountableIn_iff_empty_or_surj hR).mpr
    (.inr ⟨N, hN, hNf, fun X hX ↦ by
      obtain ⟨j, hj⟩ := mem_ran.mp hX
      exact ⟨j, (ZFSet.pair_mem_prod.mp (hNf.1 hj)).1, hj⟩⟩)
  obtain ⟨q, hqp, hq⟩ := fusion (mem_laverP.mp hp) hpK hK.elem.1 hCx.cones hR hRc
    fun X hX U hUK hU s hs ↦ by
      obtain ⟨j, hj⟩ := mem_ran.mp hX
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hNf.1 hj)).1
      obtain rfl := (hNm j X).mp hj
      obtain ⟨S, hSK, hS, ⟨hSU, hSs⟩, hSp⟩ := exists_put_laver hK hPK hLK h hf hTK hBK hBm hCK hCm
        hEK hEm hFK hU hUK hs (fun c hcc ↦ exists_pureLim h hc hT hA hAs hA1 hD hl hU hs hcc)
        (hx j).1 (hx j).2 (m := m j)
      exact ⟨S, hSU, hSs, .of_mem (ZFSet.mem_sep.mpr ⟨hSK, hSp.predense⟩)⟩
  refine ⟨q, hqp, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨s, hs, hsr, F, hF, hxF, hsF⟩ :=
    Put.of_predense hD (hq _ (mem_ran.mpr ⟨_, (hNm j _).mpr rfl⟩)) r hr hrq
  exact ⟨s, hs, hsr, F, hF, fun b hb ↦ hj b (hxF b hb), hsF⟩

/-- Below a condition which forces the family given by a table to be unbounded the family can be
settled. -/
private theorem exists_settledFam_laver (h : IsDenseSystemIn V T) (hf : IsHitIn 1 V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (laverPoset V) A D) (hp : p ∈ laverP V)
    (hl : LateFam T (laverPoset V) A D p) :
    ∃ q, (laverPoset V).Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T (laverPoset V) A D q β := by
  have hP := laverP_mem (M := V)
  have hL := laverLe_mem (M := V)
  have hDV := hD.mem
  have hpV := trans hP hp
  -- conditions incompatible with `p` put all members into the family
  let D' := ZFSet.pairSep (fun s F ↦ ZFSet.pair s F ∈ D ∨ ∀ r ∈ laverP V,
    ZFSet.pair r s ∈ laverLe V → ¬ ZFSet.pair r p ∈ laverLe V) (laverP V) A
  have hD' : IsFamily (laverPoset V) A D' := by
    refine ⟨pairSep_mem (by zfdef) hP hA, fun z hz ↦ ?_, fun {s t F} hs hts ↦ ?_⟩
    · obtain ⟨s, hs, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩
    · obtain ⟨-, hF, h⟩ := pair_mem_sep.mp hs
      exact pair_mem_sep.mpr ⟨hts.mem_left, hF, h.imp (hD.down · hts)
        fun h r hr hrt ↦ h r hr (ForcingPoset.Le.trans (poset := laverPoset V) hrt hts)⟩
  obtain ⟨q, hqp, β, hβ, hq⟩ := exists_settled_of_late h hf hT hA hAs hA1 hD'
    (fun _ _ r hr _ c hc ↦ by
      by_cases hrp : ∃ s ∈ laverP V, ZFSet.pair s r ∈ laverLe V ∧ ZFSet.pair s p ∈ laverLe V
      · obtain ⟨s, hs, hsr, hsp⟩ := hrp
        obtain ⟨t, ht, hts, F, hF, hcF, htF⟩ := hl s hs hsp c hc
        exact ⟨t, ht, hts.trans hsr, F, hF, hcF, pair_mem_sep.mpr ⟨ht, hF, .inl htF⟩⟩
      · push Not at hrp
        obtain ⟨-, -, -, F, hF, hcF, -⟩ := hl p hp (.refl hp) c hc
        exact ⟨r, hr, .refl hr, F, hF, hcF, pair_mem_sep.mpr ⟨hr, hF, .inr hrp⟩⟩) hp
  refine ⟨q, hqp, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨s, hs, hsr, F, hF, haF, hsF⟩ := hq a ha hβa n hn r hr hrq
  exact ⟨s, hs, hsr, F, hF, haF, (pair_mem_sep.mp hsF).2.2.resolve_right fun h ↦
    h s hs ((laverPoset V).le_refl s hs) (hsr.trans (hrq.trans hqp))⟩

/-- **Preservation.** Laver forcing keeps systems which are hit by single points. -/
theorem isHitIn_laver {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G) :
    IsHitIn 1 (M.extend _ hG).carrier T := by
  refine isHitIn_extend hG (proper_preserves_aleph1 M _ laverPoset_isProper hG) hT
    fun A hA hAs hAn D hD p hp hl ↦ exists_settledFam_laver h hf hT hA hAs ?_ hD hp hl
  rcases hAn with ⟨h1, -⟩ | ⟨k, hk, hAk⟩
  · exact (ENat.one_ne_top h1).elim
  · exact fun F hF ↦ (hAk F hF).trans hk

end TopologyByExample.Forcing.SubOstaszewski
