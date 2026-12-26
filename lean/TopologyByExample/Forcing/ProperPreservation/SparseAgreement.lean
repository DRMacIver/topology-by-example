/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Mathias.Slalom
import TopologyByExample.Forcing.Laver.AgreementSlalom
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# Borel's conjecture in alternating iterations

Consider a countable support iteration of length `ω₂` in which all iterands have the Laver
property, and Laver or Mathias forcing is used cofinally often. A family of `ℵ₁` functions belongs
to the model of a stage at which a Laver or Mathias real is added. By the Laver property of the
rest of the iteration, every function of the last model below this real is captured by a slalom of
the next stage. All but countably many members of the family, reindexed by the real, avoid this
slalom from some point on. So the last model has the sparse agreement property, which implies
Borel's conjecture.

The argument adapts that for the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing ProperIteration

/-- The poset adds a function such that, for a uniformly separated family of the ground model
reindexed by it, all but countably many members eventually avoid any slalom of ground-model width
below the function. -/
@[expose] def AddsAvoiding (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ r ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ X ∈ N.carrier, X ⊆ omegaFunsIn N.carrier → (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
      (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
        apply t k = apply x k → apply u k = apply y k →
        ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) →
      ∀ A ∈ (N.extend Q hH).carrier, IsFunction A → dom A = ZFSet.omega →
        ∀ w ∈ omegaFunsIn N.carrier,
        (∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply r n) (apply r n) ∧
          HasInjectionIn (N.extend Q hH).carrier (apply A n) (apply w n)) →
        ∃ C ∈ N.carrier, HasInjectionIn N.carrier C ZFSet.omega ∧
          ∀ x ∈ X, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
            apply x (apply r n) ∉ apply A n

/-- Laver forcing adds an avoiding real. -/
theorem addsAvoiding_laver (N : CTM.{u}) : AddsAvoiding N (laverPoset N.carrier) := fun _ hH ↦
  ⟨_, laverReal_mem_omegaFunsIn N hH, fun _ hX hs hbd hsep _ hA ha hd _ hw hsl ↦
    let ⟨C, hC, _, hi, h⟩ := AgreementSlalom.avoid N hH hX hs hbd hsep hA ha hd hw hsl
    ⟨C, hC, hi, h⟩⟩

/-- Mathias forcing adds an avoiding real. -/
theorem addsAvoiding_mathias (N : CTM.{u}) : AddsAvoiding N (mathiasPoset N.carrier) :=
  fun _ hH ↦ ⟨_, Mathias.real_mem_omegaFunsIn N hH, fun _ hX hs hbd hsep _ hA ha hd _ hw hsl ↦
    let ⟨C, hC, _, hi, h⟩ := Mathias.avoid N hH hX hs hbd hsep hA ha hd hw hsl
    ⟨C, hC, hi, h⟩⟩

section Slalom

variable {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V] [TransitiveModel W]

/-- The Laver property in terms of functions whose values are finite sets. -/
theorem Localizes.exists_slalom (hVW : V ⊆ W) (h : Localizes L V W) :
    ∃ w ∈ omegaFunsIn L, ∀ r ∈ omegaFunsIn V, ∀ g ∈ omegaFunsIn W,
      ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
        apply A n ⊆ insert (apply r n) (apply r n) ∧ HasInjectionIn V (apply A n) (apply w n) ∧
          (apply g n ⊆ apply r n → apply g n ∈ apply A n) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  obtain ⟨γ, hγ⟩ : ∃ γ, Width L (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩, fun r hr g hg ↦ ?_⟩
  obtain ⟨hrV, hrf⟩ := mem_omegaFunsIn.mp hr
  obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
  have hri := isFunction_of_isFunc hrf
  have hgi := isFunction_of_isFunc hgf
  let F := ZFSet.pairSep (fun n k ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ r ∧ k ⊆ m)
    ZFSet.omega ZFSet.omega
  have hF : F ∈ V := pairSep_mem (by zfdef) hω hω
  have hFW := hVW hF
  have hFs : F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hrn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply r n) ∈ r :=
    pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)
  have hgn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
  have hFi {n k} : ZFSet.pair n k ∈ F ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧ k ⊆ apply r n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hk, heq, m, -, hm, hkm⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hk, apply_eq_of_mem hri hm ▸ hkm⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hk, rfl, _,
        apply_mem_codomain hrf hn, hrn hn, h⟩
  let f := ZFSet.pairSep (fun n k ↦ (ZFSet.pair n k ∈ g ∧ ZFSet.pair n k ∈ F) ∨
    (k = ∅ ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g → ZFSet.pair n y ∉ F))
    ZFSet.omega ZFSet.omega
  have hf : f ∈ W := by
    have he := empty_mem W
    exact pairSep_mem (by zfdef) hωW hωW
  have hfi {n k} : ZFSet.pair n k ∈ f ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      ((ZFSet.pair n k ∈ g ∧ ZFSet.pair n k ∈ F) ∨
        (k = ∅ ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g → ZFSet.pair n y ∉ F)) := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hk, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hk, h⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hk, rfl, h⟩
  have hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    by_cases hc : ZFSet.pair n (apply g n) ∈ F
    · refine ⟨_, hfi.mpr ⟨hn, apply_mem_codomain hgf hn, .inl ⟨hgn hn, hc⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨-, -, h | h⟩ := hfi.mp hy
      · exact (apply_eq_of_mem hgi h.1).symm
      · exact (h.2 _ (apply_mem_codomain hgf hn) (hgn hn) hc).elim
    · refine ⟨∅, hfi.mpr ⟨hn, ZFSet.omega_zero, .inr ⟨rfl, fun y _ hy ↦ ?_⟩⟩, fun y hy ↦ ?_⟩
      · exact apply_eq_of_mem hgi hy ▸ hc
      obtain ⟨-, -, h | h⟩ := hfi.mp hy
      · exact (hc (apply_eq_of_mem hgi h.1 ▸ h.2)).elim
      · exact h.1
  have hfF : f ⊆ F := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨-, -, h | ⟨rfl, -⟩⟩ := hfi.mp hz
    exacts [h.2, hFi.mpr ⟨hn, hy, ZFSet.empty_subset _⟩]
  obtain ⟨S, hS, hfS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _
    omega_mem F hF hFs (fun n ↦ by
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
      refine ((Set.finite_le_nat m).image zfNat).subset fun k hk ↦ ?_
      obtain ⟨-, hk, hkm⟩ := hFi.mp hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, zfNat_subset_iff.mp (hm ▸ hkm), rfl⟩) f hf hff hfF
  have hSm := hS.mem
  have hPw : TransitiveModel.powersetIn V ZFSet.omega.{u} ∈ V := powersetIn_mem hω
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun k ↦ ZFSet.pair n k ∈ S ∧ ZFSet.pair n k ∈ F) ZFSet.omega
  have hsl {n} (hn : n ∈ ZFSet.omega.{u}) : sl n ∈ TransitiveModel.powersetIn V ZFSet.omega := by
    have hnV := TransitiveModel.trans hω hn
    exact (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩
  let A := ZFSet.pairSep (fun n y ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ y ↔
    (ZFSet.pair n k ∈ S ∧ ZFSet.pair n k ∈ F)) ZFSet.omega
    (TransitiveModel.powersetIn V ZFSet.omega)
  have hAi {n y} : ZFSet.pair n y ∈ A ↔ n ∈ ZFSet.omega ∧ y = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hyω := ((mem_powersetIn hω).mp hy).2
      exact ⟨hn, ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_sep.mpr ⟨hyω hk, (h k (hyω hk)).mp hk⟩,
        fun hk ↦ (h k (ZFSet.mem_sep.mp hk).1).mpr (ZFSet.mem_sep.mp hk).2⟩⟩
    · rintro ⟨hn, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hsl hn, rfl, fun k hk ↦
        ZFSet.mem_sep.trans (and_iff_right hk)⟩
  have hAf : ZFSet.IsFunc ZFSet.omega (TransitiveModel.powersetIn V ZFSet.omega) A := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, hAi.mpr ⟨hn, rfl⟩, fun y hy ↦ (hAi.mp hy).2⟩⟩
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  refine ⟨A, pairSep_mem (by zfdef) hω hPw, isFunction_of_isFunc hAf, dom_eq_of_isFunc hAf,
    fun n hn ↦ ?_⟩
  have hAn : apply A n = sl n := apply_eq_of_mem (isFunction_of_isFunc hAf) (hAi.mpr ⟨hn, rfl⟩)
  rw [hAn]
  refine ⟨fun k hk ↦ ?_, ?_, fun h ↦ ?_⟩
  · obtain ⟨-, hk, hkr⟩ := hFi.mp (ZFSet.mem_sep.mp hk).2.2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf hn)
    rw [hm] at hkr ⊢
    exact (zfNat_mem_iff (n := m + 1)).mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hkr))
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val n)]
    refine (hasInjectionIn_iff_size (TransitiveModel.trans hPw (hsl hn))
      (TransitiveModel.trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
    rw [size_zfNat]
    exact (Set.encard_le_encard fun k hk ↦ (ZFSet.mem_sep.mp hk).2.1).trans (hS.bound n)
  · have hF' := hFi.mpr ⟨hn, apply_mem_codomain hgf hn, h⟩
    exact ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hn, hfS (hfi.mpr ⟨hn,
      apply_mem_codomain hgf hn, .inl ⟨hgn hn, hF'⟩⟩), hF'⟩

end Slalom

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A family of at most `ℵ₁` subsets of a small set of the ground model belongs to the models of
all late enough stages. -/
theorem _root_.TopologyByExample.Forcing.ProperIteration.CHStages.exists_stage_family
    (hAll : CHStages S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {a F : ZFSet.{u}}
    (ha : a ∈ M.carrier) (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hs : ∀ X ∈ F, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨f₀, hf₀⟩
  · exact ⟨_, aleph1In_mem_aleph2In, fun β hβ _ ↦ empty_mem _⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hF (hsub h1) hf₀
    (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG ▸ hi)
  have hei := isFunction_of_isFunc hef
  have hp := prod_mem h1 ha
  have haG := hsub ha
  have h1G := hsub h1
  let X := ZFSet.pairSep (fun ξ n ↦ ∃ x ∈ F, ZFSet.pair ξ x ∈ e ∧ n ∈ x) (aleph1In M.carrier) a
  have hX : X ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) h1G haG
  have hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) a := fun z hz ↦ by
    obtain ⟨ξ, hξ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC) hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 ha h1 h1 (hasInjectionIn_refl h1) ha1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX hXs
  refine ⟨α, hα, fun β hβ hαβ ↦ ?_⟩
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hXK := hαX β hβ hαβ
  have haK := hMK ha
  have h1K := hMK h1
  have hsec {ξ f} (hξ : ZFSet.pair ξ f ∈ e) : ∀ n ∈ a, n ∈ f ↔ ZFSet.pair ξ n ∈ X := by
    obtain ⟨hξ1, hfF⟩ := ZFSet.pair_mem_prod.mp (hef.1 hξ)
    refine fun n hn ↦ ⟨fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hξ1, _, hn, rfl, f, hfF, hξ, h⟩,
      fun h ↦ ?_⟩
    obtain ⟨_, -, _, -, heq, y, -, hy, hny⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hei.2 _ _ _ hy hξ ▸ hny
  let F' := ZFSet.sep (fun f ↦ ∃ ξ ∈ aleph1In M.carrier, ∀ n ∈ a, n ∈ f ↔ ZFSet.pair ξ n ∈ X)
    (TransitiveModel.powersetIn (M.extend _ hK).carrier a)
  have hF' : F' ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) (powersetIn_mem haK)
  suffices F = F' from this ▸ hF'
  ext f
  constructor
  · intro hf
    obtain ⟨ξ, hξ, hξf⟩ := hes f hf
    have hξK := trans h1K hξ
    have hfe : f = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) a := ZFSet.ext fun n ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun hn ↦ ⟨hs f hf hn, (hsec hξf n (hs f hf hn)).mp hn⟩,
        fun hn ↦ (hsec hξf n hn.1).mpr hn.2⟩
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn haK).mpr
      ⟨hfe ▸ sep_mem_of_definable (by zfdef) haK, hs f hf⟩, ξ, hξ, hsec hξf⟩
  · intro hf
    obtain ⟨hf, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hf
    have hfa := ((mem_powersetIn haK).mp hf).2
    obtain ⟨f', hf', -⟩ := hef.2 ξ hξ
    have hfF := (ZFSet.pair_mem_prod.mp (hef.1 hf')).2
    have : f = f' := ZFSet.ext fun n ↦
      ⟨fun hn ↦ (hsec hf' n (hfa hn)).mpr ((h n (hfa hn)).mp hn),
        fun hn ↦ (h n (hs f' hfF hn)).mpr ((hsec hf' n (hs f' hfF hn)).mp hn)⟩
    exact this ▸ hfF

/-- **Sparse agreement.** If all iterands have the Laver property and avoiding reals are added
cofinally often, then the last model has the sparse agreement property. -/
theorem AllLaver.sparseAgreementIn (hS : AllLaver S) (hAll : CHStages S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SparseAgreementIn (M.extend _ hG).carrier := by
  intro X hX hs hi hbd hsep
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨α, hα, hαX⟩ := hAll.exists_stage_family hG hww
    (hasInjectionIn_trans hww hw aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))) hX
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  obtain ⟨β, hβ, hαβ, hΦ⟩ := hav α hα
  have hsβ : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsβ
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict (S := S) hβ hd hJ
  have hXK := hαX β hβ hαβ
  rw [extend_congr (generic_upTo hG hβ) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
    csIterP_mono S (trans aleph2In_mem hβ) (trans aleph2In_mem hsβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)] at hXK
  have hloc := laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  obtain ⟨r, hr, hr'⟩ := hΦ hβ _ hK H hH
  obtain ⟨w, hw', hsl⟩ := Localizes.exists_slalom (L := M.carrier)
    (V := ((M.extend _ hK).extend _ hH).carrier) (W := (M.extend _ hG).carrier) hle hloc
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw'
  obtain ⟨hrN, hrf⟩ := mem_omegaFunsIn.mp hr
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hH.one_mem).trans hle
  refine ⟨r, mem_omegaFunsIn.mpr ⟨hle hrN, hrf⟩, fun g hg ↦ ?_⟩
  obtain ⟨A, hA, hAf, hAd, hsl⟩ := hsl r hr g hg
  obtain ⟨C, hC, ⟨i, hi, hi'⟩, h⟩ := hr' X hXK
    (fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hXK hx, (mem_omegaFunsIn.mp (hs hx)).2⟩) hbd hsep
    A hA hAf hAd w (mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hK.one_mem hwM, hwf⟩)
    fun n hn ↦ ⟨(hsl n hn).1, (hsl n hn).2.1⟩
  refine ⟨C, hin hC, ⟨i, hin hi, hi'⟩, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := h x hx hxC
  refine ⟨m, hm, fun n hn hmn he ↦ h n hn hmn ?_⟩
  rw [he]
  exact (hsl n hn).2.2 (he ▸ hbd x hx _ (apply_mem_codomain hrf hn))

/-- **Borel's conjecture.** Let a countable support iteration of length `ω₂` have proper iterands
with the Laver property, the `ℵ₂`-chain condition and CH at every stage before the last. If avoiding
reals are added cofinally often, then Borel's conjecture holds in the last model. -/
theorem AllLaver.borelIn_of_chStages (hS : AllLaver S) (hAll : CHStages S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  BorelIn.of_sparseAgreement (hS.sparseAgreementIn hAll hav hG)

/-- **Borel's conjecture.** Over a model of CH, let the iterands of a countable support iteration
of length `ω₂` satisfy the isomorphism condition and have the Laver property. If avoiding reals
are added cofinally often, then Borel's conjecture holds in the last model. -/
theorem AllLaver.borelIn (hS : AllLaver S) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  hS.borelIn_of_chStages (hAll.chStages hCH) hav hG

/-- The Laver iterand adds an avoiding real. -/
theorem supplies_laver_addsAvoiding : Supplies (laverIterSpec M) AddsAvoiding :=
  supplies_laver.mono fun _ _ h ↦ h ▸ addsAvoiding_laver _

/-- The Mathias iterand adds an avoiding real. -/
theorem supplies_mathias_addsAvoiding : Supplies (mathiasIterSpec M) AddsAvoiding :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ addsAvoiding_mathias _

/-- Alternating Laver or Mathias forcing with the tree poset gives Borel's conjecture. -/
theorem borelIn_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAL : Supplies A fun _ Q ↦ HasLaverProperty Q) (hAv : Supplies A AddsAvoiding)
    (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  (allLaver_alternate hAL (supplies_treePoset_hasLaverProperty hκ ho)).borelIn
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)) hCH hAv.cofinally_left hG

end TopologyByExample.Forcing.ProperPreservation
