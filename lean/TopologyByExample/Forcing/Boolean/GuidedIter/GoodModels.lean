/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Skolem
public import TopologyByExample.Forcing.Boolean.GuidedIter.MasterMarked
public import TopologyByExample.Forcing.Boolean.GuidedIter.ThreadGeneric
public import TopologyByExample.Forcing.CapturePatterns.Restriction
import TopologyByExample.Forcing.Boolean.Elementary.CardHelpers
import TopologyByExample.Forcing.Boolean.Elementary.SkolemHull

/-!
# Good countable elementary submodels with a generic pattern trace

For a `CapturePatterns.prep hD true` extension `W := M[G]` of `M`:
1. `GoodModel` packages `K₀ ≺ H(θ)^M`, `K = K₀[G] ≺ H(θ)^W` with `K ∩ M = K₀`,
   and `t ∈ (threads hG).P` with `dom t = D ∩ K₀` inducing `IsElemGeneric (threads hG) K`.
2. `exists_goodModel` builds a `GoodModel` containing any countable `X ⊆ H(θ)^M`.
3. `GoodModel.tail_generic` restricts `t` to any `E ∈ K₀` with `E ⊆ D`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel Elementary CapturePatterns CaptureWide

/-- A countable elementary submodel `K₀ ≺ H(θ)^M`, its lift `K = K₀[G] ≺ H(θ)^W`,
and a pattern `t` on `D ∩ K₀` generic over `K` for `CaptureWide.threads hG`. -/
structure GoodModel (M : CTM.{u}) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (prep hD true) G) (θ : ZFSet.{u}) where
  /-- Ground countable elementary submodel. -/
  K₀ : ZFSet.{u}
  /-- Ground elementarity and countability. -/
  hK₀ : CountableElemModel M.carrier θ K₀
  /-- Lifted countable elementary submodel in `W := M[G]`. -/
  K : ZFSet.{u}
  /-- Lifted elementarity and countability. -/
  hK : CountableElemModel (M.extend (prep hD true) hG).carrier θ K
  /-- `K` is the generic submodel `K₀[G]`. -/
  eq_submodel : K = genericSubmodel (prep hD true) K₀ G
  /-- Ground intersection: `K ∩ M = K₀`. -/
  inter_ground : ∀ x, x ∈ K ∧ x ∈ M.carrier ↔ x ∈ K₀
  /-- `D` belongs to `K₀`. -/
  D_mem : D ∈ K₀
  /-- `(threads hG).P` belongs to `K`. -/
  threads_mem : (threads hG).P ∈ K
  /-- The pattern trace on `D ∩ K₀`. -/
  t : ZFSet.{u}
  /-- `t` is a valid pattern in `threads hG`. -/
  ht_mem : t ∈ (threads hG).P
  /-- Domain of `t` is precisely `D ∩ K₀`. -/
  ht_dom : dom t = D ∩ K₀
  /-- `patternFilter t K` is `(K, threads hG)`-generic. -/
  ht_gen : IsElemGeneric (threads hG) K (patternFilter t K)

/-- `sUnion A ∈ K` for any `ElemModel V θ K` and `A ∈ K`. -/
private theorem sUnion_mem_elemModel {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A : ZFSet.{u}}
    (hK : ElemModel V θ K) (hAK : A ∈ K) : ZFSet.sUnion A ∈ K := by
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, x ∈ y) ∧ ∀ y ∈ ρ 1, ∀ x ∈ y, x ∈ ρ 0 := by pure_delta0
  exact hK.unique hD0 [A] (by simp [hAK]) (hK.toHThetaSize.sUnion (hK.member hAK)) fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sUnion.mpr (h1 x hx),
        fun hx ↦ let ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx; h2 y hy x hxy⟩,
      fun he ↦ he ▸ ⟨fun x hx ↦ ZFSet.mem_sUnion.mp hx,
        fun y hy x hxy ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hxy⟩⟩⟩

/-- Existence of a `GoodModel` containing any countable `X ⊆ H(θ)^M`. -/
theorem exists_goodModel (M : CTM.{u}) {D θ X : ZFSet.{u}} (hD : D ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (prep hD true) G) (hθ : HThetaSize M.carrier θ)
    (hPow : TransitiveModel.powersetIn M.carrier (prep hD true).P ∈ HThetaSpace M.carrier θ)
    (hDH : D ∈ HThetaSpace M.carrier θ)
    (hLH : (prep hD true).le ∈ HThetaSpace M.carrier θ)
    (h1H : (prep hD true).one ∈ HThetaSpace M.carrier θ)
    (hMH : (distinguished hD).P ∈ HThetaSpace M.carrier θ)
    (hMLH : (distinguished hD).le ∈ HThetaSpace M.carrier θ)
    (hAH : assignments M.carrier D true ∈ HThetaSpace M.carrier θ)
    (hgdH : gDot (prep hD true).P (prep hD true).one ∈ HThetaSpace M.carrier θ)
    (hXM : X ∈ M.carrier) (hXH : X ⊆ heredCardLtIn M.carrier θ)
    (hXC : IsCountableIn M.carrier X) :
    ∃ gm : GoodModel M hD hG θ, X ⊆ gm.K₀ := by
  let P := prep hD true; let Q := distinguished hD; let A := assignments M.carrier D true
  let H := heredCardLtIn M.carrier θ; let gd := gDot P.P P.one
  have : TransitiveModel M.carrier := M.model
  have hPH := hθ.down hPow ((mem_powersetIn P.P_mem).mpr ⟨P.P_mem, fun _ h ↦ h⟩)
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hθ.space_mem
  let baseList : List ZFSet.{u} := [∅, D, P.P, P.le, P.one, Q.P, Q.le, A, gd]
  let Bset : ZFSet.{u} := baseList.foldr insert ∅
  have hBM : Bset ∈ M.carrier := Elementary.list_foldr_insert_mem _ fun z hz ↦ by
    simp only [baseList, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      first | exact empty_mem M.carrier | exact hD | exact P.P_mem | exact P.le_mem
            | exact Q.P_mem | exact Q.le_mem | exact assignments_mem hD
            | exact gDot_mem P
  have hBH : Bset ⊆ heredCardLtIn M.carrier θ := fun z hz ↦ by
    have hm := (Elementary.mem_list_foldr_insert baseList z).mp hz
    simp only [baseList, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      first | exact hθ.empty | exact hDH | exact hPH | exact hLH
            | exact hMH | exact hMLH | exact hAH | exact hgdH
  have hBC : IsCountableIn M.carrier Bset := by
    classical
    exact Elementary.finite_isCountableIn hBM (baseList.toFinset.finite_toSet.subset fun z hz ↦
      List.mem_toFinset.mpr ((Elementary.mem_list_foldr_insert baseList z).mp hz))
  let X₀ := X ∪ Bset
  have hX₀M : X₀ ∈ M.carrier := union_mem hXM hBM
  have hX₀H : X₀ ⊆ heredCardLtIn M.carrier θ := fun _ hz ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ hXH h) (fun h ↦ hBH h)
  have hX₀C : IsCountableIn M.carrier X₀ := isCountableIn_union hXM hBM hXC hBC
  let Met (a K₀ t : ZFSet.{u}) : Prop :=
    ∀ E ∈ K₀, Q.IsDense E → ∃ p ∈ E, p ∈ K₀ ∧ Q.Le (ZFSet.pair a t) p
  let Dg := ZFSet.sep (fun a ↦ ∃ a₀ ∈ P.P, ∃ K₀ ∈ M.carrier, ∃ t ∈ a,
    K₀ = skolemHull H R (insert a₀ X₀) ∧
    ZFSet.pair a t ∈ Q.P ∧ dom t = D ∩ K₀ ∧ IsNGenericIn M.carrier P K₀ a ∧ Met a K₀ t) P.P
  have hDgM : Dg ∈ M.carrier := by
    have hSk := Elementary.definable2_skolemHull hθ.space_mem hRM
    have hIns : Definable2 M.carrier (fun a₀ y ↦ y = insert a₀ X₀) := by
      have hd : Definable2 M.carrier (fun a₀ y ↦
          ∀ z ∈ M.carrier, z ∈ y ↔ z = a₀ ∨ z ∈ X₀) := by zfdef
      exact hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ M.carrier
          · exact (h z hz).trans ZFSet.mem_insert_iff.symm
          · exact ⟨fun h' ↦ (hz (trans (hρ 1) h')).elim,
              fun h' ↦ (hz (trans (insert_mem (hρ 0) hX₀M) h')).elim⟩,
        fun he z _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩
    have hDom : Definable2 M.carrier (fun t K₀ ↦ dom t = D ∩ K₀) := by
      have hd : Definable2 M.carrier (fun t K₀ ↦
          ∀ z ∈ M.carrier, z ∈ dom t ↔ z ∈ D ∧ z ∈ K₀) := by zfdef
      exact hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ M.carrier
          · exact (h z hz).trans ZFSet.mem_inter.symm
          · exact ⟨fun h' ↦ (hz (trans (dom_mem (hρ 0)) h')).elim,
              fun h' ↦ (hz (trans (inter_mem hD (hρ 1)) h')).elim⟩,
        fun he z _ ↦ by rw [he, ZFSet.mem_inter]⟩
    have hGen : Definable2 M.carrier (fun a K₀ ↦ IsNGenericIn M.carrier P K₀ a) := by
      have hPM := P.P_mem; have hLM := P.le_mem
      have hd : Definable2 M.carrier (fun a K₀ ↦ a ∈ P.P ∧
          ∀ E ∈ K₀, E ⊆ P.P → (∀ r ∈ P.P, ∃ q ∈ E, ZFSet.pair q r ∈ P.le) →
          ∀ r ∈ M.carrier, ZFSet.pair r a ∈ P.le →
            ∃ b ∈ E, b ∈ K₀ ∧ ∃ u ∈ P.P, ZFSet.pair u r ∈ P.le ∧ ZFSet.pair u b ∈ P.le) := by
        zfdef
      exact hd.of_iff fun ρ _ ↦
        and_congr_right fun _ ↦ forall_congr' fun E ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          ⟨fun h r hra ↦
              let ⟨b, hbE, hbK, u, hu, hur, hub⟩ := h r (trans P.P_mem hra.mem_left) hra
              ⟨b, ZFSet.mem_inter.mpr ⟨hbE, hbK⟩, u, hu, hur, hub⟩,
           fun h r _ hra ↦
              let ⟨b, hb, u, hu, hur, hub⟩ := h r hra
              let ⟨hbE, hbK⟩ := ZFSet.mem_inter.mp hb
              ⟨b, hbE, hbK, u, hu, hur, hub⟩⟩
    have hMet : Definable3 M.carrier Met := by
      have hQM := Q.P_mem; have hQLM := Q.le_mem
      have hd : Definable3 M.carrier (fun a K₀ t ↦
          ∀ E ∈ K₀, (∀ r ∈ Q.P, ∃ q ∈ E, ZFSet.pair q r ∈ Q.le) →
            ∃ p ∈ E, p ∈ K₀ ∧ ZFSet.pair (ZFSet.pair a t) p ∈ Q.le) := by zfdef
      exact hd.of_iff fun _ _ ↦ Iff.rfl
    have hBody : Definable1 M.carrier (fun a ↦ ∃ a₀ ∈ P.P, ∃ K₀ ∈ M.carrier, ∃ t ∈ a,
        (∃ s ∈ M.carrier, s = insert a₀ X₀ ∧ K₀ = skolemHull H R s) ∧
        ZFSet.pair a t ∈ Q.P ∧ dom t = D ∩ K₀ ∧ IsNGenericIn M.carrier P K₀ a ∧ Met a K₀ t) := by
      have hQM := Q.P_mem; have hPM := P.P_mem
      have hPair : Definable2 M.carrier (fun a t ↦ ZFSet.pair a t ∈ Q.P) := by zfdef
      have hSkI : Definable2 M.carrier (fun a₀ K₀ ↦
          ∃ s ∈ M.carrier, s = insert a₀ X₀ ∧ K₀ = skolemHull H R s) := by zfdef [hIns, hSk]
      zfdef [hSkI, hPair, hDom, hGen, hMet]
    refine sep_mem_of_definable (hBody.of_iff fun _ _ ↦
      exists_congr fun a₀ ↦ and_congr_right fun ha₀ ↦ exists_congr fun K₀ ↦
      and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
      and_congr ⟨fun ⟨_, _, hs, hK⟩ ↦ hs ▸ hK,
        fun hK ↦ ⟨insert a₀ X₀, insert_mem (trans P.P_mem ha₀) hX₀M, rfl, hK⟩⟩
        Iff.rfl) P.P_mem
  have mkModel (a₀ : ZFSet.{u}) (ha₀P : a₀ ∈ P.P) :
      CountableElemModel M.carrier θ (skolemHull H R (insert a₀ X₀)) := by
    have hYM : insert a₀ X₀ ∈ M.carrier := insert_mem (trans P.P_mem ha₀P) hX₀M
    have hYH : insert a₀ X₀ ⊆ heredCardLtIn M.carrier θ := fun _ hz ↦
      (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hθ.down hPH ha₀P) (fun h ↦ hX₀H h)
    have hYC : IsCountableIn M.carrier (insert a₀ X₀) := by
      have heq : insert a₀ X₀ = {a₀} ∪ X₀ := by ext z; simp [ZFSet.mem_insert_iff, ZFSet.mem_union]
      rw [heq]; exact isCountableIn_union (singleton_mem (trans P.P_mem ha₀P)) hX₀M
        (isCountableIn_singleton (trans P.P_mem ha₀P)) hX₀C
    exact CountableElemModel.ofIsCountableElemSubmodel hθ
      ⟨skolemHull_mem_general hθ.space_mem hRM hYM,
       isCountableIn_skolemHull hθ.space_mem hRM hYM hYH hWO hYC,
       skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
      ⟨a₀, skolemHull_subset_base hYH (ZFSet.mem_insert _ _)⟩
  have hBsub (a₀ : ZFSet.{u}) (ha₀P : a₀ ∈ P.P) {z : ZFSet.{u}} (hz : z ∈ baseList) :
      z ∈ skolemHull H R (insert a₀ X₀) :=
    skolemHull_subset_base (fun _ hw ↦ (ZFSet.mem_insert_iff.mp hw).elim
      (fun h ↦ h ▸ hθ.down hPH ha₀P) (fun h ↦ hX₀H h))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr
        (.inr ((Elementary.mem_list_foldr_insert baseList z).mpr hz))))
  have hDgD : P.IsDense Dg := fun a₀ ha₀P ↦ by
    have hK₀ := mkModel a₀ ha₀P
    have ha₀K : a₀ ∈ skolemHull H R (insert a₀ X₀) :=
      skolemHull_subset_base (fun _ hw ↦ (ZFSet.mem_insert_iff.mp hw).elim
        (fun h ↦ h ▸ hθ.down hPH ha₀P) (fun h ↦ hX₀H h)) (ZFSet.mem_insert _ _)
    obtain ⟨a, t, hma, hta, haa₀, hdomt, hgen, hmeet⟩ := exists_master_marked hD hK₀
      (hBsub a₀ ha₀P (by simp [baseList, Q])) (hBsub a₀ ha₀P (by simp [baseList, Q])) ha₀P ha₀K
    exact ⟨a, ZFSet.mem_sep.mpr ⟨hma.family, a₀, ha₀P, _, hK₀.internal, t, hta, rfl,
      mem_marked.mpr hma, hdomt, hgen, hmeet⟩, haa₀⟩
  obtain ⟨a, haG, haDg⟩ := hG.meets_dense Dg hDgM hDgD
  obtain ⟨a₀, ha₀P, K₀, -, t, hta, hK₀Eq, hmat, hdomt, hgen, hmeet⟩ := (ZFSet.mem_sep.mp haDg).2
  subst hK₀Eq
  have hK₀ := mkModel a₀ ha₀P
  have hDK : D ∈ _ := hBsub a₀ ha₀P (by simp [baseList])
  have hPK : P.P ∈ _ := hBsub a₀ ha₀P (by simp [baseList, P])
  have hLK : P.le ∈ _ := hBsub a₀ ha₀P (by simp [baseList, P])
  have h1K : P.one ∈ _ := hBsub a₀ ha₀P (by simp [baseList, P])
  have hMK : Q.P ∈ _ := hBsub a₀ ha₀P (by simp [baseList, Q])
  have hMLK : Q.le ∈ _ := hBsub a₀ ha₀P (by simp [baseList, Q])
  have hAK : A ∈ _ := hBsub a₀ ha₀P (by simp [baseList, A])
  have hgdK : gd ∈ _ := hBsub a₀ ha₀P (by simp [baseList, gd])
  have hSizeW : HThetaSize (M.extend P hG).carrier θ :=
    ⟨subset_genericExtension P hG.one_mem hθ.mem,
     isRegularCardinalIn_of_mem_heredCardLtIn M P hθ.mem hθ.regular hθ.omega hPH hG,
     (fixed_closed (chain_prep hD) hG).aleph1.symm ▸ hθ.large⟩
  let K := genericSubmodel P (skolemHull H R (insert a₀ X₀)) G
  have hK : CountableElemModel (M.extend P hG).carrier θ K :=
    (genericSubmodel_elem M P hK₀.toElemModel hPow hPK hLK hgen hG haG hSizeW).toCountable
      (genericSubmodel_isCountableIn P hK₀.internal hK₀.countable hG)
  have hGKK := isElemGeneric_of_isNGenericIn hK₀.toElemModel hPK hLK h1K hgen hG haG
  have hthreadsK : (threads hG).P ∈ K := by
    have hgK : genericSet P G ∈ K := (mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨gd, hgdK, isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
    rw [show (threads hG).P = ZFSet.sUnion (genericSet P G) by rw [threads_P]; rfl]
    exact sUnion_mem_elemModel hK.toElemModel hgK
  have htP : t ∈ (threads hG).P := by rw [threads_P]; exact mem_anchors.mpr ⟨a, haG, hta⟩
  refine ⟨⟨_, hK₀, K, hK, rfl,
      fun x ↦ genericSubmodel_inter_ground M P hK₀.toElemModel hPow hPK hLK h1K hG hGKK,
      hDK, hthreadsK, t, htP, hdomt,
      ⟨fun _ hp ↦ ⟨sub_threads_mem (hK.inside hp.1) htP hp.2, hp.1⟩,
       ⟨hK.empty, ZFSet.empty_subset _⟩,
       fun hp _ hqK hl ↦ ⟨hqK, fun _ hz ↦ hp.2 ((System.le_iff.mp hl).2.2 hz)⟩,
       fun hp hq ↦
         let huK := hK.union hp.1 hq.1
         let hus := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hp.2 h) (fun h ↦ hq.2 h)
         let huP := sub_threads_mem (hK.inside huK) htP hus
         ⟨_, ⟨huK, hus⟩,
           System.le_iff.mpr ⟨huP, sub_threads_mem (hK.inside hp.1) htP hp.2,
             fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
           System.le_iff.mpr ⟨huP, sub_threads_mem (hK.inside hq.1) htP hq.2,
             fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩,
       fun _ hUK hUD ↦ meets_dense_threads M hD hG hK₀ hPow hPK hLK h1K hMK hMLK hAK
         hmeet (mem_marked.mp hmat) haG htP hUK hUD⟩⟩,
    fun _ hz ↦ skolemHull_subset_base (fun _ hw ↦ (ZFSet.mem_insert_iff.mp hw).elim
      (fun h ↦ h ▸ hθ.down hPH ha₀P) (fun h ↦ hX₀H h))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hz)))⟩

/-- Restricting a `GoodModel`'s pattern trace to `E ∈ K₀` (`E ⊆ D`) gives a
`(K, T_E)`-generic filter. -/
theorem GoodModel.tail_generic {M : CTM.{u}} {D : ZFSet.{u}} {hD : D ∈ M.carrier}
    {G : Set ZFSet.{u}} {hG : IsGeneric (prep hD true) G} {θ : ZFSet.{u}}
    (gm : GoodModel M hD hG θ) {E : ZFSet.{u}} (hEK : E ∈ gm.K₀) (hED : E ⊆ D) :
    let hEW : E ∈ (M.extend (prep hD true) hG).carrier :=
      subset_genericExtension _ hG.one_mem (gm.hK₀.inside hEK)
    IsElemGeneric ((generic_system hG).poset hEW) gm.K
      (patternFilter (restrict gm.t E) gm.K) := by
  intro hEW
  have hEKW : E ∈ gm.K := (gm.inter_ground E).mpr hEK |>.1
  have hmem_TE {p : ZFSet.{u}} (hpK : p ∈ gm.K) (hp : p ⊆ restrict gm.t E) :
      p ∈ ((generic_system hG).poset hEW).P :=
    System.mem_poset.mpr ⟨(System.mem_poset.mp
      (sub_threads_mem (gm.hK.inside hpK) gm.ht_mem
        (fun _ hz ↦ (mem_restrict.mp (hp hz)).1))).1, fun _ hi ↦ by
      obtain ⟨_, hj⟩ := mem_dom.mp hi
      obtain ⟨_, a, haE, b, he⟩ := mem_restrict.mp (hp hj)
      exact (ZFSet.pair_inj.mp he).1 ▸ haE⟩
  have hPWK : ((generic_system hG).poset hEW).P ∈ gm.K := by
    have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ pr ∈ ρ 0, ∃ u ∈ pr, ∃ a ∈ u, ∃ v ∈ pr, ∃ b ∈ v,
          pr = ZFSet.pair a b ∧ a ∈ ρ 1 := by pure_delta0
    have heq : ((generic_system hG).poset hEW).P =
        ZFSet.sep (fun s ↦ ∀ pr ∈ s, ∃ u ∈ pr, ∃ a ∈ u, ∃ v ∈ pr, ∃ b ∈ v,
          pr = ZFSet.pair a b ∧ a ∈ E) (threads hG).P := ZFSet.ext fun s ↦ by
      rw [System.mem_poset, ZFSet.mem_sep, System.mem_poset]
      constructor
      · rintro ⟨hsp, hsd⟩
        refine ⟨⟨hsp, fun _ hi ↦ hED (hsd hi)⟩, fun pr hpr ↦ ?_⟩
        obtain ⟨a, b, rfl⟩ := ((generic_system hG).function hsp).1 pr hpr
        exact ⟨{a}, ZFSet.mem_pair.mpr (.inl rfl), a, ZFSet.mem_singleton.mpr rfl,
          {a, b}, ZFSet.mem_pair.mpr (.inr rfl), b, ZFSet.mem_pair.mpr (.inr rfl),
          rfl, hsd (mem_dom.mpr ⟨b, hpr⟩)⟩
      · rintro ⟨⟨hsp, _⟩, h⟩
        refine ⟨hsp, fun _ hi ↦ ?_⟩
        obtain ⟨_, hj⟩ := mem_dom.mp hi
        obtain ⟨_, _, _, _, _, _, _, _, he, haE⟩ := h _ hj
        exact (ZFSet.pair_inj.mp he).1 ▸ haE
    rw [heq]
    exact gm.hK.sep hD0 [E] (by simp [hEKW]) gm.threads_mem fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  refine ⟨fun _ hp ↦ ⟨hmem_TE hp.1 hp.2, hp.1⟩,
    ⟨gm.hK.empty, ZFSet.empty_subset _⟩,
    fun hp _ hqK hl ↦ ⟨hqK, fun _ hz ↦ hp.2 ((System.le_iff.mp hl).2.2 hz)⟩,
    fun hp hq ↦
      let huK := gm.hK.union hp.1 hq.1
      let hus := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hp.2 h) (fun h ↦ hq.2 h)
      let huP := hmem_TE huK hus
      ⟨_, ⟨huK, hus⟩,
        System.le_iff.mpr ⟨huP, hmem_TE hp.1 hp.2, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
        System.le_iff.mpr ⟨huP, hmem_TE hq.1 hq.2, fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩,
    fun U hUK hUD ↦ ?_⟩
  let Vset := ZFSet.sep (fun p ↦ ∃ q ∈ U, q ∈ ((generic_system hG).poset hEW).P ∧
    ∀ z ∈ q, z ∈ p) (threads hG).P
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ q ∈ ρ 1, q ∈ ρ 2 ∧ ∀ z ∈ q, z ∈ ρ 0 := by pure_delta0
  have hVK : Vset ∈ gm.K := gm.hK.sep hD0 [U, ((generic_system hG).poset hEW).P]
    (by simp [hUK, hPWK]) gm.threads_mem fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
  have hVD : (threads hG).IsDense Vset := fun p hp ↦ by
    obtain ⟨q, hqU, hqp⟩ := hUD (restrict p E) (System.restriction hEW hp)
    obtain ⟨w, hwP, hwq, hwp⟩ := System.restriction_compat hED hp hqp.mem_left hqp
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, q, hqU, hqp.mem_left, (System.le_iff.mp hwq).2.2⟩, hwp⟩
  obtain ⟨p, hp, hpV⟩ := gm.ht_gen.meets_dense Vset hVK hVD
  obtain ⟨q₀, hq₀U, hq₀P, hq₀p⟩ := (ZFSet.mem_sep.mp hpV).2
  have hD1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ∈ ρ 1 ∧ ρ 0 ∈ ρ 2 ∧ ∀ z ∈ ρ 0, z ∈ ρ 3 := by pure_delta0
  obtain ⟨q, hqK, hqU, hqP, hqp⟩ := gm.hK.find hD1 [U, ((generic_system hG).poset hEW).P, p]
    (by simp [hUK, hPWK, hp.1]) (P := fun q ↦ q ∈ U ∧ q ∈ ((generic_system hG).poset hEW).P ∧
      ∀ z ∈ q, z ∈ p)
    (fun _ _ ↦ by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ])
    ⟨q₀, gm.hK.down (gm.hK.member hUK) hq₀U, hq₀U, hq₀P, hq₀p⟩
  exact ⟨q, ⟨hqK, fun z hz ↦ by
    obtain ⟨_, j, rfl⟩ :=
      ((generic_system hG).function (System.mem_poset.mp gm.ht_mem).1).1 z (hp.2 (hqp z hz))
    exact pair_mem_restrict.mpr ⟨hp.2 (hqp _ hz),
      (System.mem_poset.mp hqP).2 (mem_dom.mpr ⟨j, hz⟩)⟩⟩, hqU⟩

end TopologyByExample.Forcing.GuidedIter
