/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Skolem
public import TopologyByExample.Forcing.Boolean.Elementary.StationaryHeight
public import TopologyByExample.Forcing.Boolean.GuidedIter.MasterMarked
public import TopologyByExample.Forcing.Boolean.GuidedIter.ThreadGeneric
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
import TopologyByExample.Forcing.Boolean.Elementary.Relations
import TopologyByExample.Forcing.Boolean.Elementary.CardHelpers
import TopologyByExample.Forcing.Boolean.Elementary.SkolemHull
import TopologyByExample.Forcing.Examples.PFADefs

/-!
# Good countable elementary submodels with a generic pattern trace

For a `CapturePatterns.prep hD true` extension `W := M[G]` of `M`:
1. `GoodModel` packages `K₀ ≺ H(θ)^M`, `K = K₀[G] ≺ H(θ)^W` with `K ∩ M = K₀`,
   and `t ∈ (threads hG).P` with `dom t = D ∩ K₀` inducing `IsElemGeneric (threads hG) K`.
2. `exists_goodModel` builds a `GoodModel` containing any countable `X ⊆ H(θ)^M`.
3. `GoodModel.tail_generic` restricts `t` to any `E ∈ K₀` with `E ⊆ D`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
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

/-- Find a good model whose height is in a prescribed stationary set. -/
theorem exists_goodModel_at (M : CTM.{u}) {D θ X S : ZFSet.{u}} (hD : D ∈ M.carrier)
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
    (hXC : IsCountableIn M.carrier X) (hs : S ∈ M.carrier) (hS : IsStationaryIn M.carrier S) :
    ∃ gm : GoodModel M hD hG θ, X ⊆ gm.K₀ ∧ gm.K₀ ∩ aleph1In M.carrier ∈ S := by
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
  let Candidate (a₀ K₀ : ZFSet.{u}) := ∃ δ ∈ S, ∃ Y ∈ M.carrier,
    (∀ z ∈ M.carrier, z ∈ Y ↔ (z = a₀ ∨ z ∈ X₀) ∨ z ∈ δ) ∧ K₀ = skolemHull H R Y ∧
      ∀ z ∈ M.carrier, z ∈ K₀ ∧ z ∈ aleph1In M.carrier ↔ z ∈ δ
  let Dg := ZFSet.sep (fun a ↦ ∃ a₀ ∈ P.P, ∃ K₀ ∈ M.carrier, ∃ t ∈ a, Candidate a₀ K₀ ∧
    ZFSet.pair a t ∈ Q.P ∧ dom t = D ∩ K₀ ∧ IsNGenericIn M.carrier P K₀ a ∧ Met a K₀ t) P.P
  have hDgM : Dg ∈ M.carrier := by
    have hSk := definable2_skolemHull hθ.space_mem hRM
    have hCand : Definable2 M.carrier Candidate := by
      have hω := aleph1In_mem (M := M.carrier)
      unfold Candidate
      zfdef [hSk]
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
    have hQM := Q.P_mem
    have hPM := P.P_mem
    have hPair : Definable2 M.carrier (fun a t ↦ ZFSet.pair a t ∈ Q.P) := by zfdef
    exact sep_mem_of_definable (by zfdef [hCand, hPair, hDom, hGen, hMet]) P.P_mem
  have hZ (a₀ : ZFSet.{u}) (ha₀P : a₀ ∈ P.P) :
      insert a₀ X₀ ⊆ heredCardLtIn M.carrier θ :=
    fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hθ.down hPH ha₀P)
      (fun h ↦ hX₀H h)
  have hne (a₀ : ZFSet.{u}) : ∅ ∈ insert a₀ X₀ :=
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr
      ((Elementary.mem_list_foldr_insert baseList ∅).mpr (by simp [baseList]))))
  have hDgD : P.IsDense Dg := fun a₀ ha₀P ↦ by
    have hm := insert_mem (trans P.P_mem ha₀P) hX₀M
    have hc := isCountableIn_insert (trans P.P_mem ha₀P) hX₀M hX₀C
    obtain ⟨C, hC, hcl, hfix⟩ := hθ.hull_heights hRM hWO hm (hZ _ ha₀P) hc (hne _)
    obtain ⟨δ, hδ, he⟩ := hS.2 C hC hcl
    have hd := hS.1 hδ
    have hK₀ := hθ.hull_model hRM hWO hm (hZ _ ha₀P) hc (hne _) hd
    have hsub : insert a₀ X₀ ⊆ skolemHull H R (insert a₀ X₀ ∪ δ) :=
      fun _ hz ↦ skolemHull_subset_base (hθ.union_sub (hZ _ ha₀P) hd)
        (ZFSet.mem_union.mpr (.inl hz))
    have hB {z} (hz : z ∈ baseList) : z ∈ skolemHull H R (insert a₀ X₀ ∪ δ) :=
      hsub (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr
        ((Elementary.mem_list_foldr_insert baseList z).mpr hz))))
    obtain ⟨a, t, hma, hta, haa₀, hdomt, hgen, hmeet⟩ := exists_master_marked hD hK₀
      (hB (by simp [baseList, Q])) (hB (by simp [baseList, Q])) ha₀P (hsub (ZFSet.mem_insert _ _))
    refine ⟨a, ZFSet.mem_sep.mpr ⟨hma.family, a₀, ha₀P, _, hK₀.internal, t, hta,
      ⟨δ, hδ, _, union_mem hm (trans hs hδ), ?_, rfl, ?_⟩,
      mem_marked.mpr hma, hdomt, hgen, hmeet⟩, haa₀⟩
    · intro z _
      rw [ZFSet.mem_union, ZFSet.mem_insert_iff]
    intro z _
    exact ZFSet.mem_inter.symm.trans (by rw [hfix δ he])
  obtain ⟨a, haG, haDg⟩ := hG.meets_dense Dg hDgM hDgD
  obtain ⟨a₀, ha₀P, K₀, hM, t, hta, ⟨δ, hδ, Y, hy, he, rfl, hEq⟩, hmat, hdomt, hgen, hmeet⟩ :=
    (ZFSet.mem_sep.mp haDg).2
  have hm := insert_mem (trans P.P_mem ha₀P) hX₀M
  have heq : Y = insert a₀ X₀ ∪ δ := by
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_insert_iff]
    exact ⟨fun hz ↦ (he _ (trans hy hz)).mp hz, fun hz ↦
      (he _ (hz.elim (fun h ↦ trans hm (ZFSet.mem_insert_iff.mpr h)) (trans (trans hs hδ)))).mpr hz⟩
  subst Y
  have hd := hS.1 hδ
  have hc := isCountableIn_insert (trans P.P_mem ha₀P) hX₀M hX₀C
  have hK₀ := hθ.hull_model hRM hWO hm (hZ _ ha₀P) hc (hne _) hd
  have hsub : X₀ ⊆ skolemHull H R (insert a₀ X₀ ∪ δ) := fun _ hz ↦
    skolemHull_subset_base (hθ.union_sub (hZ _ ha₀P) hd)
      (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ hz)))
  have hBsub {z} (hz : z ∈ baseList) : z ∈ skolemHull H R (insert a₀ X₀ ∪ δ) :=
    hsub (ZFSet.mem_union.mpr (.inr ((Elementary.mem_list_foldr_insert baseList z).mpr hz)))
  have hDK : D ∈ _ := hBsub (by simp [baseList])
  have hPK : P.P ∈ _ := hBsub (by simp [baseList, P])
  have hLK : P.le ∈ _ := hBsub (by simp [baseList, P])
  have h1K : P.one ∈ _ := hBsub (by simp [baseList, P])
  have hMK : Q.P ∈ _ := hBsub (by simp [baseList, Q])
  have hMLK : Q.le ∈ _ := hBsub (by simp [baseList, Q])
  have hAK : A ∈ _ := hBsub (by simp [baseList, A])
  have hgdK : gd ∈ _ := hBsub (by simp [baseList, gd])
  have hSizeW : HThetaSize (M.extend P hG).carrier θ :=
    ⟨subset_genericExtension P hG.one_mem hθ.mem,
     isRegularCardinalIn_of_mem_heredCardLtIn M P hθ.mem hθ.regular hθ.omega hPH hG,
     (fixed_closed (chain_prep hD) hG).aleph1.symm ▸ hθ.large⟩
  let K := genericSubmodel P (skolemHull H R (insert a₀ X₀ ∪ δ)) G
  have hK : CountableElemModel (M.extend P hG).carrier θ K :=
    (genericSubmodel_elem M P hK₀.toElemModel hPow hPK hLK hgen hG haG hSizeW).toCountable
      (genericSubmodel_isCountableIn P hK₀.internal hK₀.countable hG)
  have hGKK := isElemGeneric_of_isNGenericIn hK₀.toElemModel hPK hLK h1K hgen hG haG
  have hthreadsK : (threads hG).P ∈ K := by
    have hgK : genericSet P G ∈ K := (mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨gd, hgdK, isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
    rw [show (threads hG).P = ZFSet.sUnion (genericSet P G) by rw [threads_P]; rfl]
    exact hK.sUnion_mem hgK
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
    fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz)), ?_⟩
  suffices skolemHull H R (insert a₀ X₀ ∪ δ) ∩ aleph1In M.carrier = δ by
    rw [this]
    exact hδ
  ext z
  rw [ZFSet.mem_inter]
  exact ⟨fun hz ↦ (hEq _ (trans hM hz.1)).mp hz,
    fun hz ↦ (hEq _ (trans (trans hs hδ) hz)).mpr hz⟩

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
  have hw : IsStationaryIn M.carrier (aleph1In M.carrier) := by
    refine ⟨fun _ h ↦ h, fun C _ hc ↦ ?_⟩
    obtain ⟨δ, hd, -⟩ := hc.2.1 _ (omega_subset_aleph1In ZFSet.omega_zero)
    exact ⟨δ, hc.1 hd, hd⟩
  obtain ⟨a, ha, -⟩ := exists_goodModel_at M hD hG hθ hPow hDH hLH h1H hMH hMLH hAH hgdH
    hXM hXH hXC aleph1In_mem hw
  exact ⟨a, ha⟩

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
  let S := generic_system hG
  have hPW : (S.poset hEW).P ∈ gm.K := by
    have he : (S.poset hEW).P = ZFSet.sep (fun p ↦ dom p ⊆ E) (threads hG).P := by
      ext p
      rw [System.mem_poset, ZFSet.mem_sep, System.mem_poset]
      exact ⟨fun ⟨hp, hd⟩ ↦ ⟨⟨hp, fun _ h ↦ hED (hd h)⟩, hd⟩,
        fun ⟨⟨hp, _⟩, hd⟩ ↦ ⟨hp, hd⟩⟩
    rw [he]
    exact gm.hK.sep_dom gm.threads_mem hEKW
  have eq : patternFilter (restrict gm.t E) gm.K =
      {p | p ∈ (S.poset hEW).P ∧ p ∈ patternFilter gm.t gm.K} := by
    ext p
    change p ∈ gm.K ∧ p ⊆ restrict gm.t E ↔ p ∈ (S.poset hEW).P ∧ p ∈ gm.K ∧ p ⊆ gm.t
    constructor
    · exact fun ⟨hk, ht⟩ ↦ ⟨hmem_TE hk ht, hk, fun _ h ↦ (mem_restrict.mp (ht h)).1⟩
    rintro ⟨hp, hk, ht⟩
    refine ⟨hk, fun z hz ↦ ?_⟩
    obtain ⟨_, j, rfl⟩ := (S.function (System.mem_poset.mp hp).1).1 z hz
    exact pair_mem_restrict.mpr ⟨ht hz, (System.mem_poset.mp hp).2 (mem_dom.mpr ⟨j, hz⟩)⟩
  rw [eq]
  exact gm.ht_gen.restrict_extension gm.hK.toElemModel hPW gm.threads_mem
    (S.inclusion hEW S.coords hED) rfl

end TopologyByExample.Forcing.GuidedIter
