/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Runs
public import TopologyByExample.Forcing.UniformisingRows.ProductMartin
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.GenericLSpace.MixedBook
import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.UniformisingRows.CodedCatch
import TopologyByExample.Forcing.UniformisingRows.NamedBook
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# An iteration of coded posets and posets of sequences that avoid narrow sets

Let `V` be a model of the generalised continuum hypothesis and let `T` be a ccc poset of `V`. We add
`ω₁` Cohen reals to `V`, and then we iterate, with finite supports, posets of sequences that avoid
narrow sets and all posets on `ω₁` whose compatibility relation is coded in `V` and whose product
with `T` is ccc. The product of the iteration with `T` is ccc. In the last model `non(ℳ)` and
`cov(ℳ)` are larger than `ℵ₁`, and the Cohen reals show that `𝔟 = 𝔰 = ℵ₁`.

* `exists_product_iteration`: the model. The parameter `s` says whether Souslin trees are used, too.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree Hechler Narrow

/-- The full relation on `ω₁` belongs to the class if `T` is ccc. -/
private theorem productNice_full {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V) {T : ForcingPoset N} (hT : HasCCC N T)
    (I : ZFSet.{u}) (s : Prop) :
    ProductNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) T.P T.le I s N (aleph1In V)
      (ZFSet.prod (aleph1In V) (aleph1In V)) (ZFSet.prod (aleph1In V) {∅}) := by
  have hW := aleph1In_mem (M := V)
  have h11 := prod_mem hW hW
  have hω1 : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have h0 : ∅ ∈ aleph1In V := hω1 ZFSet.omega_zero
  have hp {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V) :=
    ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
  have h := codedNice_full (H := powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) (Fn := ∅)
    (I := I) False N h0 (fun A hA ↦ (ZFSet.notMem_empty _ hA).elim)
    ((mem_powersetIn h11).mpr ⟨h11, fun _ h ↦ h⟩) ((mem_powersetIn h11).mpr
      ⟨prod_mem hW omega_mem, fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hω1 hb⟩⟩)
  obtain ⟨hbd, h⟩ := h
  have h := h.resolve_right fun h ↦ h.1
  refine ⟨hbd, ?_, .inl ⟨h.func, h.compat⟩⟩
  let L : ForcingPoset N :=
    { P := aleph1In V, le := ZFSet.prod (aleph1In V) (aleph1In V), one := ∅, P_mem := hVN hW
      le_mem := hVN h11, one_mem := empty_mem N, one_mem_P := h0, le_subset := fun _ h ↦ h
      le_refl := fun ξ hξ ↦ hp hξ hξ
      le_trans := fun {_ _ _} h h' ↦ hp (ZFSet.pair_mem_prod.mp h).1 (ZFSet.pair_mem_prod.mp h').2
      le_one := fun ξ hξ ↦ hp hξ h0 }
  have h := (productThin_iff (Q := L) (T := T) h1.symm).mpr ?_
  · rwa [h1] at h
  have hR : Definable2 N (fun x a ↦ ∃ ξ ∈ aleph1In V, x = ZFSet.pair ξ a) :=
    ((PureDelta0.bex 2 (PureDelta0.isPair 0 2 1)).toDefinable2 (M := N) [aleph1In V]
      (by simp [hVN hW])).of_iff fun _ _ ↦ Iff.rfl
  refine hasCCC_of_reflects hT hR (fun x hx ↦ ?_) ?_
  · obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨a, ha, ξ, hξ, rfl⟩
  · rintro x - x' - a ha b hb ⟨ξ, hξ, rfl⟩ ⟨η, hη, rfl⟩ hc
    exact (b3ProdPoset_compat_iff (P := L) hξ ha hη hb).mpr ⟨⟨ξ, hξ, hp hξ hξ, hp hξ hη⟩, hc⟩

/-- The iteration over a model of the generalised continuum hypothesis. All stages have a ccc
product with `T`. The iterands are in the class `ProductNice`, or they are copies of the poset of
sequences which avoid narrow sets, and these are used at late stages. The iteration uses all names
which are in the class at late stages. -/
private theorem exists_product_book (s : Prop) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {V : Set ZFSet.{u}} [TransitiveModel V] (h1M : aleph1In M.carrier = aleph1In V)
    (T : ForcingPoset M.carrier) (hT : HasCCC M.carrier T) {I : ZFSet.{u}}
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p : ZFSet.{u}}
    (hp : p ∈ M.carrier)
    (hΨi : ∀ (R e : ZFSet.{u}) (N : Set ZFSet.{u}), Ψ N (envCons e (FSBook.env R (aleph1In V) p)) ↔
      ProductNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) T.P T.le I s N (aleph1In V)
        R e) :
    ∃ B : Book M,
      (∀ α, ∀ hα : B.Index α, HasCCC M.carrier (b3ProdPoset (B.poset hα) T)) ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        (∃ c ∈ (M.extend _ hK).carrier,
          Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
        ∃ e ∈ (M.extend _ hK).carrier,
          ProductNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) T.P T.le I s
            (M.extend _ hK).carrier (aleph1In V) (B.rel hβ K) e) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M B.mem B.func (FSBook.Witnessed Ψ) p F hα) →
            ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨Θ, hΘ, hspec⟩ := Narrow.exists_property.{u}
  obtain ⟨B, hB, hhit, hlate⟩ := Book.exists_mixed M hGCH (Ψ := FSBook.Witnessed Ψ) (.ex hΨ) hΘ
    hp (q := ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J)))
    (pair_mem omega_mem (pair_mem FS_mem hL)) (fun N ⟨e, _, h⟩ ↦ by
      rw [h1M] at h
      exact ZFSet.notMem_empty _ (((hΨi _ _ _).mp h).1.refl _ (omega_subset_aleph1In
        ZFSet.omega_zero))) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK] at hRs h
      exact ⟨R, hR, hRs, (hspec _ _ _ _ (hMK hL)).mpr h⟩
  have hcopy {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : FSBook.Always M B.mem B.func Θ (ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J)))
        (apply B.f β) hβ) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels J)
        (B.rel hβ K) (aleph1In M.carrier) e :=
    (hspec (M.extend _ hK).carrier _ _ _ (subset_genericExtension _ hK.one_mem hL)).mp (h K hK)
  have hnice {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : FSBook.Always M B.mem B.func (FSBook.Witnessed Ψ) p (apply B.f β) hβ) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      ∃ e ∈ (M.extend _ hK).carrier,
        ProductNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) T.P T.le I s
          (M.extend _ hK).carrier (aleph1In V) (B.rel hβ K) e := by
    obtain ⟨e, he, h⟩ := h K hK
    rw [h1M] at h
    exact ⟨e, he, (hΨi _ _ _).mp h⟩
  refine ⟨B, fsIter_prod_hasCCC_of_step B.mem B.func hT fun β hβ hP K hK Q hQP hQl ↦ ?_,
    fun β hβ K hK ↦ ?_, hhit, fun G hG ↦ ?_⟩
  · have hccc : HasCCC M.carrier (FSBook.before M B.mem B.func hβ) :=
      fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
    rcases hB β hβ with h | h
    · obtain ⟨e, -, -, h, -⟩ := hnice hβ h K hK
      refine (productThin_iff (hQP.trans h1.symm)).mp ?_
      rw [h1, h1M, hQl]
      exact h
    · obtain ⟨c, hc, hcl, hcc⟩ := (good_of_isCopy hCH hL hβ (hcopy hβ h)).2 K hK
      refine b3_prod_hasCCC_of_sigmaCentred Q _ (isSigmaCentredIn_of_colours (M := M.carrier) Q
        (hQP ▸ hW) hc (hQP ▸ hcl.func) fun n _ A hA hAn ↦ ?_) (lift_hasCCC_of_prod hccc hP hK)
      rw [hQP] at hA ⊢
      rw [hQl]
      exact hcc {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff hW).mp hA).2 n hAn
  · rcases hB β hβ with h | h
    · exact .inr (hnice hβ h K hK)
    · obtain ⟨c, hc, hcl, -⟩ := (good_of_isCopy hCH hL hβ (hcopy hβ h)).2 K hK
      exact .inl ⟨c, hc, hcl⟩
  · refine not_meagreUniformity_and_not_meagreCovering hCH hJ hJi hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hlate γ hγ
    exact ⟨α, hα, hγα, hcopy hα h⟩

/-- **The iteration.** Let `V` be a model of the generalised continuum hypothesis and let `T` be a
ccc poset of `V`. There is a larger model `N` with the same `ω₁` in which `T` is ccc, which
satisfies the forcing axiom for coded posets whose product with `T` is ccc, and in which
`𝔟 = 𝔰 = ℵ₁`, `non(ℳ), cov(ℳ) > ℵ₁` and `2^ℵ₁ ≤ ℵ₂`. -/
theorem exists_product_iteration (s : Prop) (V : CTM.{u}) (hGCH₀ : GCHIn V.carrier)
    (T : ForcingPoset V.carrier) (hT : HasCCC V.carrier T) :
    ∃ N : CTM.{u}, ∃ I ∈ N.carrier, IsCountableIn N.carrier I ∧
      ProductMartin V.carrier N.carrier T I s ∧
      (∀ C ∈ N.carrier, IsClubIn N.carrier C → ∃ C₀ ∈ V.carrier, IsClubIn V.carrier C₀ ∧ C₀ ⊆ C) ∧
      (∀ F ∈ N.carrier, ∀ Z ∈ V.carrier, F ⊆ Z → HasInjectionIn N.carrier F (aleph1In N.carrier) →
        ∃ C ∈ V.carrier, HasInjectionIn V.carrier C (aleph1In V.carrier) ∧ C ⊆ Z ∧ F ⊆ C) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) (aleph2In N.carrier) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
  -- Add `ω₁` Cohen reals.
  obtain ⟨G₀, hG₀, -⟩ := exists_generic V (addOne V) (addOne V).one_mem_P
  have hVM : V.carrier ⊆ (V.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC V.carrier (addOne V) := cohenPoset_hasCCC aleph1In_mem
  have h1M : aleph1In (V.extend _ hG₀).carrier = aleph1In V.carrier :=
    ccc_aleph1In_eq V _ hccc₀ hG₀
  have hGCH := ccc_small_preserves_gchIn V (addOne V) hccc₀
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)) hGCH₀ hG₀
  have hclub₀ := fun C ↦ ccc_club_contains_ground_club V _ hccc₀ hG₀ (C := C)
  have hcover₀ := fun F Z ↦ ccc_exists_ground_cover V _ hccc₀ hG₀ (F := F) (Z := Z)
  have hd := cohenData_in hG₀
  have hesc := cohenData_escapes hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  have hdW := cohenData_W hG₀
  have hdL := cohenData_L hG₀
  have hdZ := cohenData_Z hG₀
  have hdF := cohenData_F hG₀
  have hTM : HasCCC (V.extend _ hG₀).carrier (T.lift hVM) :=
    cohenPoset_preserves_hasCCC V aleph1In_mem hG₀ T hT
  generalize cohenData hG₀ = d at *
  generalize V.extend _ hG₀ = M at *
  have hω : ZFSet.omega.{u} ∈ V.carrier := omega_mem
  have hωω := prod_mem hω hω
  have hFc : IsCountableIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    rw [hdF]
    exact (isCountableIn_prod hωω (b3FinSubsetsIn_mem hω)
      (hasInjectionIn_card_prod_self hω (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
      (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        isCountableIn_omega)).in_larger_model hVM
  have hW : d.W = aleph1In M.carrier := hdW.trans h1M.symm
  have hI := prod_mem (hVM hωω) hd.F
  have h1 := aleph1In_mem (M := V.carrier)
  have h11 := prod_mem h1 h1
  -- The iteration.
  obtain ⟨Ψ, hΨ, hΨi⟩ := exists_productNice_formula.{u} s
  have hp := productParam_mem (hVM (powersetIn_mem h11)) (hVM T.P_mem) (hVM T.le_mem) hI (hVM h1)
  replace hΨi := hΨi (powersetIn V.carrier (ZFSet.prod (aleph1In V.carrier) (aleph1In V.carrier)))
    T.P T.le (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) (aleph1In V.carrier)
  generalize productParam (powersetIn V.carrier (ZFSet.prod (aleph1In V.carrier)
    (aleph1In V.carrier))) T.P T.le (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F)
      (aleph1In V.carrier) = p at hp hΨi
  obtain ⟨B, hBT, hB, hhit, hm⟩ :=
    exists_product_book s M hGCH h1M (T.lift hVM) hTM hΨ hp hΨi
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hccc : HasCCC M.carrier (B.poset B.index_top) :=
    fsIter_hasCCC M B.mem B.func _ B.index_top
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hVN := hVM.trans hMN
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hdN := hd.mono hMN
  obtain ⟨hc, hp1⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hccc hasInjectionIn_fsDomain_aleph2
    (hGCH (aleph1In M.carrier) aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hG
  obtain ⟨hnon, hcov⟩ := hm G hG
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have h := Book.catchesLabelled_extend_coded (B := B) hVM h1M hd hW hdZ hdF (hVM hj) hJ
        (fun O hO ↦ ?_) (fun y hy k hk ↦ ?_) (powersetIn_mem h11) (hVM hωω) hFc
        (fun β hβ _ K hK ↦ (hB β hβ K hK).imp_right fun ⟨e, he, _, _, h⟩ ↦ ?_)
        (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ spined_runs (N := M.carrier) (W := d.W))
        (hW ▸ hesc.catchesLabelled_runs hd hk hb) _ B.index_top G hG
      · rw [h1N, ← hW] at *
        refine h.catches ?_ ?_
        · rw [hdZ]
          exact (mem_powersetIn hω).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
        · rw [hdF]
          exact empty_mem_finSubsetsIn hω
      · rw [hdF, mem_finSubsetsIn_iff hω] at hO
        obtain ⟨hOω, hOf⟩ := hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · rw [hdF, mem_finSubsetsIn_iff hω]
        refine ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
        have hi := (ZFSet.mem_sdiff.mp hi).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩
      · rw [h1M]
        exact h.imp (fun h ↦ ⟨e, he, h⟩) fun h ↦ h.2
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    rw [hdL] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  refine ⟨M.extend _ hG, _, hMN hI, hFc.in_larger_model hMN,
    ⟨hVN, h1N.trans h1M, lift_hasCCC_of_prod hccc (hBT _ B.index_top) hG,
      fun Q hQ hQc hQr J hJN hJi Δ hΔ hdense ↦ ?_⟩, fun C hC hCc ↦ ?_, fun F hF Z hZ hFZ hFi ↦ ?_,
      hc, hp1, hnon, hcov, hruns.boundingNumberEqAleph1In (hMN hd.l) hlf,
      hruns.splittingNumberEqAleph1In (hMN hd.l) hlf⟩
  · rw [h1N] at hQ hJi
    refine FSBook.exists_filter_witness (M := M) B.mem B.func hΨ hp hhit
      (fun N N' hNN X Y h ↦ ?_) (fun α hα K hK ↦ ?_) (fun N R hR ↦ ?_) hG Q hQ
        (fun π hπ l hlN hπf hπ0 hπs hls hl ↦ ?_) hJN hJi hΔ hdense
    · rw [h1M] at h ⊢
      exact (hΨi _ _ _).mpr (((hΨi _ _ _).mp h).anti hNN)
    · have hcα := fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)
      have hs : M.carrier ⊆ (M.extend (FSBook.before M B.mem B.func hα) hK).carrier :=
        subset_genericExtension _ hK.one_mem
      have h0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
      refine ⟨ZFSet.prod (aleph1In V.carrier) {∅}, hs (prod_mem (hVM h1) h0), ?_⟩
      rw [h1M]
      exact (hΨi _ _ _).mpr (productNice_full (hVM.trans hs)
        ((ccc_aleph1In_eq M _ hcα hK).trans h1M)
          (lift_hasCCC_of_prod hcα (hBT _ (B.index_lt hα)) hK) _ s)
    · obtain ⟨e, -, h⟩ := hR
      rw [h1M] at h ⊢
      exact ((hΨi _ _ _).mp h).1
    · rw [h1M] at hπf hπs hls hl ⊢
      obtain ⟨Y, hY, hYs, h⟩ := exists_productNice hVN hdN (h1N.trans h1M) (hW.trans h1N.symm)
        (hMN hI) (T.lift hVN) Q hQc hQr hπ hπf hπ0 hπs hlN hls hl
      exact ⟨Y, hY, hYs, (hΨi _ _ _).mpr h⟩
  · obtain ⟨C₁, hC₁, hC₁c, h⟩ := ccc_club_contains_ground_club M _ hccc hG hC hCc
    obtain ⟨C₀, hC₀, hC₀c, h'⟩ := hclub₀ C₁ hC₁ hC₁c
    exact ⟨C₀, hC₀, hC₀c, h'.trans h⟩
  · obtain ⟨C₁, hC₁, hC₁i, hC₁Z, h⟩ := ccc_exists_ground_cover M _ hccc hG hF (hVM hZ) hFZ hFi
    obtain ⟨C₀, hC₀, hC₀i, hC₀Z, h'⟩ := hcover₀ C₁ Z hC₁ hZ hC₁Z hC₁i
    exact ⟨C₀, hC₀, hC₀i, hC₀Z, h.trans h'⟩

end TopologyByExample.Forcing
