/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BranchingTower.Reading
public import TopologyByExample.Forcing.BranchingTower.Fusion
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.BoundedQSet.Decide
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.BoundedQSet.Extend

/-!
# Coding along a separated tower keeps escapes

The coding forcing along a tower whose rows are separated by countably many sets preserves the
hitting property for each relation with finite rows. So after this forcing a sequence of digits
which escapes the ground model for some submodel still escapes.

No assumption is needed on the model in which the forcing is defined: if the rows are not a tower
there, then the forcing is trivial. So the statement applies in each intermediate model of an
iteration which preserves the first uncountable cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing PPointLimit BoundedQSet RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y P p E H θ N : ZFSet.{u}}

/-- Natural numbers inject into the coding conditions. -/
theorem omega_injects (S : Setting V B A e Y) :
    HasInjectionIn V ZFSet.omega (Cnd V B A e Y) := by
  have hω := omega_mem (M := V)
  have hf := definable_free S.meme
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  have hfree {k : ZFSet.{u}} : Free e rndBinSeqs.{u} k := fun _ _ ⟨_, hs, _, h⟩ ↦ h hs
  obtain ⟨f, hfV, hff, hsel⟩ := exists_selector_of_definable (M := V)
    (P := fun m r ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ m ↔ ¬Free e r k) hω S.memC (by zfdef [hf])
    fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨r, hr, -, h₁, h₂⟩ := S.exists_put (mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩)
        (trans hω hm) hE (m := m) (fun _ h ↦ h) fun _ _ ↦ hfree
      refine ⟨r, hr, fun k hk ↦ ⟨fun hkm ↦ not_free.mpr (.inl ((h₂ k hkm).2
        (ZFSet.notMem_empty k))), fun h ↦ by_contra fun hkm ↦ h (h₁ k hk hkm hfree)⟩⟩
  refine ⟨f, hfV, hff, fun m hm n hn r _ hmr hnr ↦ ZFSet.ext fun k ↦ ?_⟩
  have hap {m} (hm : m ∈ ZFSet.omega.{u}) (h : ZFSet.pair m r ∈ f) : apply f m = r :=
    (isFunction_of_isFunc hff).2 _ _ _ (pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hm)) h
  have h₁ := hsel m hm
  have h₂ := hsel n hn
  rw [hap hm hmr] at h₁
  rw [hap hn hnr] at h₂
  exact ⟨fun hk ↦ (h₂ k (isOrdinal_omega.isTransitive _ hm hk)).mpr
      ((h₁ k (isOrdinal_omega.isTransitive _ hm hk)).mp hk),
    fun hk ↦ (h₁ k (isOrdinal_omega.isTransitive _ hn hk)).mpr
      ((h₂ k (isOrdinal_omega.isTransitive _ hn hk)).mp hk)⟩

/-- For submodels containing the relevant parameters there are conditions meeting all tables of the
submodel with numbers in `H`. -/
private theorem exists_hitting (S : Setting V B A e Y) (hsep : Separated (aleph1In V) A P)
    (hP : P ∈ V) (hE : FiniteRows E) (hne : MeetsSet E ZFSet.omega) (hm : Model V θ N)
    (hcl : Closed V N (Cnd V B A e Y) A B e E) (hPN : P ∈ N) (hEN : E ∈ N)
    (hCN : Cnd V B A e Y ∈ N) (hH : H ∈ V)
    (hit : ∀ W ∈ N, MeetsSet E W → ∃ i ∈ W, i ∈ H) (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧
      ∀ D ∈ N, D ⊆ ZFSet.prod (Cnd V B A e Y) ZFSet.omega → Table (Cnd V B A e Y) E D →
        ∀ v ∈ Cnd V B A e Y, v ⊆ q → ∃ i ∈ H, ∃ a ∈ N, a ∈ Cnd V B A e Y ∧
          ZFSet.pair a i ∈ D ∧ ∃ s ∈ Cnd V B A e Y, s ⊆ v ∧ s ⊆ a := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hNV := hm.elem.1
  have hEV := hm.trans hEN
  have hCNV := TransitiveModel.inter_mem hC hNV
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hprN := ProperIteration.prod_mem_submodel hm hCN hωN
  have hprV := hm.trans hprN
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  let G D := D ⊆ ZFSet.prod (Cnd V B A e Y) ZFSet.omega ∧ Table (Cnd V B A e Y) E D
  let R := ZFSet.pairSep (fun n s ↦ ∀ D ∈ N, ZFSet.pair n D ∈ ν → G D →
    Hit (Cnd V B A e Y ∩ N) D H s) ZFSet.omega (Cnd V B A e Y)
  have hR : R ∈ V := pairSep_mem (by unfold G Table Hit; zfdef) hω hC
  have hRi {n s} : ZFSet.pair n s ∈ R ↔ n ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧
      ∀ D ∈ N, ZFSet.pair n D ∈ ν → G D → Hit (Cnd V B A e Y ∩ N) D H s := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have huniq {n D D'} (h : ZFSet.pair n D ∈ ν) (h' : ZFSet.pair n D' ∈ ν) : D = D' :=
    (isFunction_of_isFunc hν.1).2 _ _ _ h h'
  obtain ⟨q, hq, hqp, hfus⟩ := fusion S hm (fun r hrN hr ↦ eventually_free S hm hcl hr hrN) hP
    hsep hPN hR hp hpN fun n r hrN hr hrp F hF m hFm hf l hlN hl t htN ht ↦ by
      obtain ⟨D, hDN, hG, hD⟩ : ∃ D ∈ N, G D ∧ ∀ D' ∈ N, ZFSet.pair (zfNat n) D' ∈ ν → G D' →
          D' = D := by
        by_cases hex : ∃ D ∈ N, ZFSet.pair (zfNat n) D ∈ ν ∧ G D
        · obtain ⟨D, hDN, hD, hG⟩ := hex
          exact ⟨D, hDN, hG, fun D' _ hD' _ ↦ huniq hD' hD⟩
        · refine ⟨_, hprN, ⟨fun _ h ↦ h, fun r hr j hj ↦ ?_⟩,
            fun D' h₁ h₂ h₃ ↦ (hex ⟨D', h₁, h₂, h₃⟩).elim⟩
          obtain ⟨i, hi, hji⟩ := hne.2 j hj
          exact ⟨i, hi, hji, r, hr, fun _ h ↦ h, ZFSet.pair_mem_prod.mpr ⟨hr, hi⟩⟩
      obtain ⟨r', hr'N, hr', h₁, h₂, h₃, h₄, h₅⟩ := exists_readings S (H := H)
        { model := hm, closed := hcl, finite := hE, cond := hr, condN := hrN, values := ht,
          valuesN := htN, row := hl, rowN := hlN, sub := hG.1, tableN := hDN, table := hG.2 }
        hEV hit hF hFm hf
      exact ⟨r', hr'N, hr', h₁, h₂, fun s hs hsr hsF ↦ hRi.mpr ⟨zfNat_mem_omega n, hs,
        fun D' hD'N hD' hG' ↦ hD D' hD'N hD' hG' ▸ h₃ s hs hsr hsF⟩, h₄, h₅⟩
  refine ⟨q, hq, hqp, fun D hDN hDs hDt v hv hvq ↦ ?_⟩
  obtain ⟨n, hn, hnD⟩ := hν.2 D hDN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨F, hF, m, hFm, -, r, hrN, hr, hqr, hrF, hdec⟩ := hfus n
  obtain ⟨s, hs, hsv, hst⟩ := S.exists_total hv m
  obtain ⟨i, hi, a, ha, hai, hsa⟩ := (hRi.mp (hdec s hs (fun _ h ↦ hqr (hvq (hsv h)))
    fun k hk ↦ hst k (hFm hk))).2.2 D hDN hnD ⟨hDs, hDt⟩
  obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
  exact ⟨i, hi, a, haN, ha, hai, s, hs, hsv, hsa⟩

/-- **Coding along a separated tower preserves relations with finite rows.** -/
theorem codePoset_rowPreservingFor {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    (hP : P ∈ V) (hsep : Separated (aleph1In V) A P) (hE : FiniteRows E) :
    RowPreservingFor V (codePoset V aleph1In_mem hB hA he hY) E := by
  by_cases hT : IsCode e ∧ IsTower V (aleph1In V) B A
  swap
  · exact PartitionPromise.rowPreserving_of_finitelyDecisive (codePoset_single hT) E
  have S : Setting V B A e Y := ⟨hB, hA, he, hY, hT.1, hT.2⟩
  by_cases hne : MeetsSet E ZFSet.omega
  swap
  · intro _ _ _ _ _ _ _ _ h
    exact (hne h).elim
  by_cases hEV : E ∈ V
  swap
  · intro _ _ _ _ hN _ _ hEN
    exact (hEV (TransitiveModel.trans hN.1 hEN)).elim
  obtain ⟨c, hc, hcode⟩ := exists_closedCode S.memC hA hB he hEV
  refine ProperPreservation.RowPreservingOn.rowPreservingFor
    (ProperIteration.rowPreservingOn_of_param (omega_injects S) (pair_mem hc hP)
      fun θ N hm hcN hCN _ hEN _ H hH _ hit p hpN hp ↦ ?_)
  obtain ⟨hcN, hPN⟩ := hm.unpair hcN
  replace hCN : Cnd V B A e Y ∈ N := hCN
  replace hp : p ∈ Cnd V B A e Y := hp
  obtain ⟨q, hq, hqp, h⟩ := exists_hitting S hsep hP hE hne hm (hcode θ N hm hcN) hPN hEN hCN hH
    hit hp hpN
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hprN := ProperIteration.prod_mem_submodel hm hCN hωN
  refine ⟨q, codePoset_le.mpr ⟨hq, hp, hqp⟩, ⟨hq, fun D hDN hDC hDd v hv ↦ ?_⟩,
    fun D hDN hDt v hv ↦ ?_⟩
  · obtain ⟨hvP, -, hvq⟩ := codePoset_le.mp hv
    obtain ⟨i, -, a, haN, ha, hai, s, hs, hsv, hsa⟩ := h (ZFSet.prod D ZFSet.omega)
      (ProperIteration.prod_mem_submodel hm hDN hωN) (fun z hz ↦ by
        obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hDC ha, hi⟩) (fun r hr j hj ↦ by
        obtain ⟨i, hi, hji⟩ := hne.2 j hj
        obtain ⟨a, ha, har⟩ := hDd r hr
        exact ⟨i, hi, hji, a, hDC ha, (codePoset_le.mp har).2.2,
          ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩) v hvP hvq
    exact ⟨a, ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp hai).1, haN⟩, s, hs,
      codePoset_le.mpr ⟨hs, hvP, hsv⟩, codePoset_le.mpr ⟨hs, ha, hsa⟩⟩
  · obtain ⟨hvP, -, hvq⟩ := codePoset_le.mp hv
    have hD' : D ∩ ZFSet.prod (Cnd V B A e Y) ZFSet.omega ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hDN
        (PureDelta0.mem 0 1) [ZFSet.prod (Cnd V B A e Y) ZFSet.omega] (by simpa using hprN)
        fun _ _ ↦ Iff.rfl
    obtain ⟨i, hi, a, haN, ha, hai, s, hs, hsv, hsa⟩ := h _ hD'
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (fun r hr j hj ↦ by
        obtain ⟨i, hi, hji, a, ha, har, hai⟩ := hDt r hr j hj
        exact ⟨i, hi, hji, a, ha, (codePoset_le.mp har).2.2,
          ZFSet.mem_inter.mpr ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩) v hvP hvq
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hi, (ZFSet.mem_inter.mp hai).1⟩, s, hs,
      codePoset_le.mpr ⟨hs, hvP, hsv⟩, codePoset_le.mpr ⟨hs, ha, hsa⟩⟩

/-- The rows given by two injections are finite. -/
theorem finiteRows_of_digits {c₀ c₁ : ZFSet.{u}} (h : TrivialInPowerRows.Digits c₀ c₁) :
    FiniteRows (c₀ ∪ c₁) := by
  have key {c : ZFSet.{u}} (hc : IsInjection ZFSet.omega ZFSet.omega c) (j : ℕ) :
      ∃ n : ℕ, ∀ i : ℕ, ZFSet.pair (zfNat j) (zfNat i) ∈ c → i < n := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hc.1 (zfNat_mem_omega j))
    refine ⟨n + 1, fun i hi ↦ ?_⟩
    have hf := isFunction_of_isFunc hc.1
    have := hf.2 _ _ _ hi (pair_apply_mem hf ((dom_eq_of_isFunc hc.1).symm ▸ zfNat_mem_omega j))
    rw [hn] at this
    exact Nat.lt_succ_of_le (zfNat_injective this).le
  intro j
  obtain ⟨n₀, h₀⟩ := key h.zero j
  obtain ⟨n₁, h₁⟩ := key h.one j
  refine ⟨max n₀ n₁, fun i hi ↦ ?_⟩
  rcases ZFSet.mem_union.mp hi with hi | hi
  · exact (h₀ i hi).trans_le (le_max_left _ _)
  · exact (h₁ i hi).trans_le (le_max_right _ _)

/-- **Coding along a separated tower keeps escapes.** -/
theorem codePoset_keepsEscape {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    (hP : P ∈ V) (hsep : Separated (aleph1In V) A P) :
    TrivialInPowerRows.KeepsEscape V (codePoset V aleph1In_mem hB hA he hY) :=
  fun _ _ h ↦ codePoset_rowPreservingFor hP hsep (finiteRows_of_digits h)

/-- The coding forcing keeps escapes in every larger model with the same first uncountable cardinal,
for all sets `Y` of that model. -/
theorem codePoset_keepsEscape_of_extension {W : Set ZFSet.{u}} [TransitiveModel W] (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) {hB : B ∈ W} {hA : A ∈ W} {he : e ∈ W} {hY : Y ∈ W}
    (hP : P ∈ V) (hsep : Separated (aleph1In V) A P) :
    TrivialInPowerRows.KeepsEscape W (codePoset W aleph1In_mem hB hA he hY) :=
  codePoset_keepsEscape (hVW hP) (h1 ▸ hsep)

end TopologyByExample.Forcing.BranchingTower
