/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.CantorSpace.Category
import TopologyByExample.Forcing.CantorSpace.CountableForcing
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reals added by the stages of a finite support iteration

* `FSFrame.cccPreorders_exists_name_of_mem`: a relation of the ground model has a name which has
  this value at all stages.
* `FSFrame.hasInjectionIn_powersetIn`: if the relation `R` of the ground model is used at the stages
  in `S`, and each element has incompatible extensions in a set `T`, then the final model has an
  injection of `S` into the power set of `T`.
* `exists_enumeration_binSeqs`: the finite binary sequences are enumerated by countable ordinals.
* `FSFrame.cccPreorders_exists_cohenName`: there is a name for the poset of finite binary sequences.
* `FSFrame.cccPreorders_hasInjectionIn_powersetIn_omega`: the reals added at the stages which use
  this name are distinct.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- There is an enumeration of the finite binary sequences by the countable ordinals. The empty
sequence is the first one, and the finite ordinals suffice. -/
theorem exists_enumeration_binSeqs {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ dec ∈ M, ZFSet.IsFunc (aleph1In M) rndBinSeqs.{u} dec ∧ apply dec ∅ = ∅ ∧
      ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ ZFSet.omega, apply dec ξ = s := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hw : aleph1In M ∈ M := aleph1In_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    ⟨ZFSet.empty_subset _, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩
  have h0M := empty_mem M
  obtain ⟨d, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn hB hW h0 isCountableIn_rndBinSeqs
  have hdi := isFunction_of_isFunc hdf
  -- the value at `n + 1` is the value of `d` at `n`
  obtain ⟨dec, hdec, hf, h⟩ := exists_selector_of_definable hw hB (M := M)
    (P := fun ξ s ↦ (∃ n ∈ ZFSet.omega, ξ = insert n n ∧ s = apply d n) ∨
      ((∀ n ∈ ZFSet.omega, ξ ≠ insert n n) ∧ s = ∅)) (by zfdef) fun ξ _ ↦ by
      by_cases h : ∃ n ∈ ZFSet.omega, ξ = insert n n
      · obtain ⟨n, hn, rfl⟩ := h
        exact ⟨_, apply_mem_codomain hdf hn, .inl ⟨n, hn, rfl, rfl⟩⟩
      · exact ⟨∅, h0, .inr ⟨fun n hn he ↦ h ⟨n, hn, he⟩, rfl⟩⟩
  have hs : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_aleph1In
  refine ⟨dec, hdec, hf, ?_, fun s hs' ↦ ?_⟩
  · obtain ⟨n, -, he, -⟩ | ⟨-, h⟩ := h ∅ (hs ZFSet.omega_zero)
    · exact (ZFSet.notMem_empty n (he ▸ ZFSet.mem_insert n n)).elim
    · exact h
  · obtain ⟨n, hn, hns⟩ := hds s hs'
    have hn' : insert n n ∈ ZFSet.omega.{u} := ZFSet.omega_succ hn
    refine ⟨_, hn', ?_⟩
    obtain ⟨m, hm, he, h⟩ | ⟨h, -⟩ := h _ (hs hn')
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
      have hij : i + 1 = j + 1 := zfNat_injective he
      rw [h, ← Nat.succ.inj hij, apply_eq_of_mem hdi hns]
    · exact (h n hn rfl).elim

namespace FSFrame

section Reals

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β δ : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- Suppose that the relation `R` of the ground model is the order at the stages in `S`, and that
each element of the underlying set has incompatible extensions in `T`. Then the traces on `T` of the
filters which are added at the stages in `S` are distinct. -/
theorem hasInjectionIn_powersetIn {S T R : ZFSet.{u}} (hS : S ∈ M.carrier) (hSL : S ⊆ I.L)
    (hT : T ∈ M.carrier) (hTW : T ⊆ I.W)
    (hR : ∀ ξ ∈ I.W, ∃ η ∈ T, ∃ ζ ∈ T, ZFSet.pair η ξ ∈ R ∧ ZFSet.pair ζ ξ ∈ R ∧
      ∀ ρ, ZFSet.pair ρ η ∈ R → ZFSet.pair ρ ζ ∉ R)
    (hgood : ∀ β ∈ S, I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (hv : ∀ β (hβ : β ∈ I.L), β ∈ S → ∀ K, IsGeneric (I.before hb hbf hβ) K →
      I.eval (apply book β) (genericSet (I.before hb hbf hβ) K) = R) :
    HasInjectionIn (M.extend _ hG).carrier S (powersetIn (M.extend _ hG).carrier T) := by
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  let g := genericSet P G
  have hLo := I.L_ord
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hg : g ∈ (M.extend P hG).carrier := genericSet_mem_genericExtension P hG.toIsFilter
  have hSG := hs hS
  have hTG := hs hT
  have hp := powersetIn_mem (M := (M.extend P hG).carrier) hTG
  have hm {β n : ZFSet.{u}} (hn : n ∈ T) : n ∈ I.coord g β ↔ ∃ p ∈ g, ZFSet.pair β n ∈ p :=
    ZFSet.mem_sep.trans (and_iff_right (hTW hn))
  -- the traces at different stages differ
  have key {α β : ZFSet.{u}} (hα : α ∈ S) (hβ : β ∈ S) (h : α ∈ β)
      (he : ∀ n ∈ T, n ∈ I.coord g α ↔ n ∈ I.coord g β) : False := by
    have hβL := hSL hβ
    have hK : IsGeneric (I.before hb hbf hβL) (I.res G β) := I.iter_generic_restrict hb hbf
      (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβL) (hLo.isTransitive _ hβL) hG
    obtain ⟨-, -, -, -, hd, hD⟩ := I.stage_filter (hb := hb) (hbf := hbf) hβL (ZFSet.mem_insert _ _)
      hβL (hgood β hβ) hG hK
    rw [hv β hβL hβ _ hK] at hd hD
    have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hTK := hsK hT
    have hX := I.coord_mem (hsK I.W_mem) (genericSet_mem_genericExtension _ hK.toIsFilter)
      (hsK (trans hS hα)) (N := (M.extend _ hK).carrier)
    rw [I.coord_res (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβL)
      (hLo.isTransitive _ hβL) h hG] at hX
    obtain ⟨ξ, hξ, hξD⟩ := hD _ (sdiff_mem hTK hX) fun ξ hξ ↦ by
      obtain ⟨η, hη, ζ, hζ, h1, h2, hno⟩ := hR ξ hξ
      by_cases h : η ∈ I.coord g β
      · refine ⟨ζ, ZFSet.mem_sdiff.mpr ⟨hζ, fun h' ↦ ?_⟩, hTW hζ, h2⟩
        obtain ⟨ρ, -, h3, h4⟩ := hd η h ζ ((he ζ hζ).mp h')
        exact hno ρ h3 h4
      · exact ⟨η, ZFSet.mem_sdiff.mpr ⟨hη, fun h' ↦ h ((he η hη).mp h')⟩, hTW hη, h1⟩
    obtain ⟨hξT, hξα⟩ := ZFSet.mem_sdiff.mp hξD
    exact hξα ((he ξ hξT).mpr hξ)
  refine ⟨ZFSet.pairSep (fun β X ↦ ∀ n ∈ T, n ∈ X ↔ ∃ p ∈ g, ZFSet.pair β n ∈ p) S _,
    pairSep_mem (P := fun β X ↦ ∀ n ∈ T, n ∈ X ↔ ∃ p ∈ g, ZFSet.pair β n ∈ p) (by zfdef) hSG hp,
    ⟨fun z hz ↦ ?_, fun β hβ ↦ ⟨T ∩ I.coord g β, ?_, fun X hX ↦ ?_⟩⟩, fun α hα β hβ X _ h1 h2 ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · refine ZFSet.mem_pairSep.mpr ⟨β, hβ, _, (mem_powersetIn hTG).mpr ⟨inter_mem hTG (I.coord_mem
      (N := (M.extend P hG).carrier) (hs I.W_mem) hg (trans hSG hβ)), fun _ h ↦
        (ZFSet.mem_inter.mp h).1⟩, rfl, fun n hn ↦ ?_⟩
    rw [ZFSet.mem_inter, and_iff_right hn, hm hn]
  · obtain ⟨a, -, b, hb, he, h⟩ := ZFSet.mem_pairSep.mp hX
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    ext n
    rw [ZFSet.mem_inter]
    exact ⟨fun hn ↦ have hnT := ((mem_powersetIn hTG).mp hb).2 hn; ⟨hnT, (hm hnT).mpr
      ((h n hnT).mp hn)⟩, fun ⟨hn, h'⟩ ↦ (h n hn).mpr ((hm hn).mp h')⟩
  · obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨a, -, b, -, he, h'⟩ := ZFSet.mem_pairSep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have he (n : ZFSet.{u}) (hn : n ∈ T) : n ∈ I.coord g α ↔ n ∈ I.coord g β := by
      rw [hm hn, hm hn, ← h n hn, ← h' n hn]
    rcases (hLo.mem (hSL hα)).mem_trichotomous (hLo.mem (hSL hβ)) with h | h | h
    exacts [(key hα hβ h he).elim, h, (key hβ hα h fun n hn ↦ (he n hn).symm).elim]

end Reals

section Names

variable {M : CTM.{u}} {book L : ZFSet.{u}} (hb : book ∈ M.carrier) (hLM : L ∈ M.carrier)
  (ho : ZFSet.IsOrdinal L) (hbf : ZFSet.IsFunc L (cccPreorders hLM ho).names book)

/-- A relation of the ground model has a name which has this value at all stages. -/
theorem cccPreorders_exists_name_of_mem {R : ZFSet.{u}} (hR : R ∈ M.carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ (cccPreorders hLM ho).names, ∀ (α : ZFSet.{u}) (hα : α ∈ insert L L)
      (K : Set ZFSet.{u}), IsGeneric ((cccPreorders hLM ho).poset book hb hbf α hα) K →
        (cccPreorders hLM ho).eval F (genericSet ((cccPreorders hLM ho).poset book hb hbf α hα) K) =
          R := by
  let I : FSFrame M.carrier := cccPreorders hLM ho
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hww := prod_mem hw hw
  have hP := I.conds_mem hLM
  have hC := cntSubsetsIn_mem hP
  have h0 := empty_mem M.carrier
  have h01 := singleton_mem h0
  have h0P : ∅ ∈ I.conds L := I.empty_mem_conds hLM
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hww hC
    (P := fun z A ↦ (∀ t ∈ A, t = ∅ ∧ z ∈ R) ∧ (z ∈ R → ∅ ∈ A)) (by zfdef) fun z _ ↦ by
      by_cases hz : z ∈ R
      · exact ⟨{∅}, (mem_cntSubsetsIn hP).mpr ⟨h01, fun t ht ↦ ZFSet.mem_singleton.mp ht ▸ h0P,
          isCountableIn_singleton h0⟩, by simp [hz]⟩
      · exact ⟨∅, (mem_cntSubsetsIn hP).mpr ⟨h0, ZFSet.empty_subset _, isCountableIn_empty⟩,
          by simp [hz]⟩
  refine ⟨F, (mem_funsIn hww hC).mpr ⟨hF, hFf⟩, fun α hα K hK ↦ ZFSet.ext fun z ↦ ?_⟩
  refine (mem_nameValue_genericSet (P := I.poset book hb hbf α hα) hK).trans
    ⟨fun ⟨hz, t, ht, _⟩ ↦ ((h z hz).1 t ht).2, fun hz ↦ ⟨hRs hz, ∅, (h z (hRs hz)).2 hz,
      hK.one_mem⟩⟩

/-- There is a name for the poset of finite binary sequences, and it is used at all stages at which
it occurs. -/
theorem cccPreorders_exists_cohenName {dec : ZFSet.{u}} (hdec : dec ∈ M.carrier)
    (hdf : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec) (hd0 : apply dec ∅ = ∅) :
    ∃ F ∈ (cccPreorders hLM ho).names, (∀ (α : ZFSet.{u}) (hα : α ∈ insert L L)
      (K : Set ZFSet.{u}), IsGeneric ((cccPreorders hLM ho).poset book hb hbf α hα) K → ∀ ξ η,
        ZFSet.pair ξ η ∈ (cccPreorders hLM ho).eval F (genericSet ((cccPreorders hLM ho).poset book
          hb hbf α hα) K) ↔ ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧
            apply dec η ⊆ apply dec ξ) ∧
      ∀ α ∈ L, (cccPreorders hLM ho).Good α ((cccPreorders hLM ho).le book α) F := by
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := ZFSet.pairSep (fun ξ η ↦ apply dec η ⊆ apply dec ξ) (aleph1In M.carrier)
    (aleph1In M.carrier)
  have hR {ξ η : ZFSet.{u}} : ZFSet.pair ξ η ∈ R ↔ ξ ∈ aleph1In M.carrier ∧
      η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, η, hb, rfl, h⟩⟩
  obtain ⟨F, hF, hFv⟩ := cccPreorders_exists_name_of_mem hb hLM ho hbf (R := R)
    (pairSep_mem (by zfdef) hw hw) fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hc := cccPreorders_hasCCC hb hLM ho hbf
  refine ⟨F, hF, fun α hα K hK ξ η ↦ by rw [hFv α hα K hK]; exact hR, fun α hα ↦
    cccPreorders_good hb hLM ho hbf hα hF fun K hK ↦ ?_⟩
  have hα' := ZFSet.mem_insert_of_mem L hα
  rw [hFv α hα' K hK, ← ccc_aleph1In_eq M _ (hc α hα') hK]
  rw [← ccc_aleph1In_eq M _ (hc α hα') hK] at hR hdf
  have hdK : dec ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hdec
  have h0 : ∅ ∈ aleph1In (M.extend _ hK).carrier := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun ξ hξ ↦ hR.mpr ⟨hξ, hξ, subset_rfl⟩, fun ξ hξ ↦ hR.mpr ⟨hξ, h0, by
    rw [hd0]; exact ZFSet.empty_subset _⟩, fun ξ hξ η _ ζ hζ h1 h2 ↦ hR.mpr ⟨hξ, hζ,
      (hR.mp h2).2.2.trans
      (hR.mp h1).2.2⟩, fun A hA hanti ↦ ?_⟩
  -- an antichain injects into the set of finite binary sequences
  have hB : rndBinSeqs.{u} ∈ (M.extend _ hK).carrier := rndBinSeqs_mem
  have hAc : IsCountableIn (M.extend _ hK).carrier A := by
    refine hasInjectionIn_trans hA hB omega_mem ⟨_, pairSep_mem (P := fun ξ s ↦ s = apply dec ξ)
      (by zfdef) hA hB, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨apply dec ξ, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, _,
        apply_mem_codomain hdf (hanti ξ hξ).1, rfl, rfl⟩, fun y hy ↦ ?_⟩⟩,
          fun ξ hξ η hη s _ h1 h2 ↦ ?_⟩ isCountableIn_rndBinSeqs
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      by_contra hne
      have hξ' := (hanti ξ hξ).1
      exact (hanti ξ hξ).2 η hη hne ⟨ξ, hξ', hR.mpr ⟨hξ', hξ', subset_rfl⟩,
        hR.mpr ⟨hξ', (hanti η hη).1, h ▸ subset_rfl⟩⟩
  obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 hA (fun ξ hξ ↦ (hanti ξ hξ).1) hAc
  exact ⟨β, hβ, fun ξ hξ hβξ ↦ ZFSet.mem_irrefl β
    ((isOrdinal_aleph1In.mem hβ).isTransitive _ (h ξ hξ) hβξ)⟩

/-- **Cohen reals.** If a name for the poset of finite binary sequences is used at the stages in
`S`, then the final model has at least `S` reals. -/
theorem cccPreorders_hasInjectionIn_powersetIn_omega {dec F S : ZFSet.{u}}
    (hdf : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec)
    (hds : ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ ZFSet.omega, apply dec ξ = s)
    (hFv : ∀ (α : ZFSet.{u}) (hα : α ∈ insert L L) (K : Set ZFSet.{u}),
      IsGeneric ((cccPreorders hLM ho).poset book hb hbf α hα) K → ∀ ξ η,
        ZFSet.pair ξ η ∈ (cccPreorders hLM ho).eval F (genericSet ((cccPreorders hLM ho).poset book
          hb hbf α hα) K) ↔ ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧
            apply dec η ⊆ apply dec ξ)
    (hgood : ∀ α ∈ L, (cccPreorders hLM ho).Good α ((cccPreorders hLM ho).le book α) F)
    (hS : S ∈ M.carrier) (hSL : ∀ β ∈ S, β ∈ L ∧ apply book β = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric ((cccPreorders hLM ho).poset book hb hbf L (ZFSet.mem_insert _ _)) G) :
    HasInjectionIn (M.extend _ hG).carrier S (powersetIn (M.extend _ hG).carrier ZFSet.omega) := by
  let R := ZFSet.pairSep (fun ξ η ↦ apply dec η ⊆ apply dec ξ) (aleph1In M.carrier)
    (aleph1In M.carrier)
  have hR {ξ η : ZFSet.{u}} : ZFSet.pair ξ η ∈ R ↔ ξ ∈ aleph1In M.carrier ∧
      η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, η, hb, rfl, h⟩⟩
  have hω : ZFSet.omega.{u} ⊆ aleph1In M.carrier := omega_subset_aleph1In
  refine hasInjectionIn_powersetIn (cccPreorders hLM ho) (hb := hb) (hbf := hbf) hS
    (fun β h ↦ (hSL β h).1) omega_mem hω (R := R) (fun ξ hξ ↦ ?_)
    (fun β hβ ↦ (hSL β hβ).2.symm ▸ hgood β (hSL β hβ).1) hG
    fun β hβ hβS K hK ↦ ?_
  · -- the two sequences which are longer by one
    have hs := apply_mem_codomain hdf hξ
    have hb2 (i : ℕ) (hi : i < 2) := extend_mem_rndBinSeqs hs (zfNat_mem_iff.mpr hi)
    obtain ⟨η, hη, he⟩ := hds _ (hb2 0 (by decide))
    obtain ⟨ζ, hζ, he'⟩ := hds _ (hb2 1 (by decide))
    refine ⟨η, hη, ζ, hζ, hR.mpr ⟨hω hη, hξ, fun x hx ↦ ?_⟩, hR.mpr ⟨hω hζ, hξ, fun x hx ↦ ?_⟩,
      fun ρ h h' ↦ ?_⟩
    · exact he ▸ ZFSet.mem_insert_iff.mpr (.inr hx)
    · exact he' ▸ ZFSet.mem_insert_iff.mpr (.inr hx)
    · obtain ⟨hρ, -, h⟩ := hR.mp h
      obtain ⟨-, -, h'⟩ := hR.mp h'
      obtain ⟨n, -, hf⟩ := mem_finSeqs.mp (apply_mem_codomain hdf hρ)
      exact absurd (zfNat_injective ((isFunction_of_isFunc hf).2 _ _ _
        (h (he ▸ ZFSet.mem_insert _ _)) (h' (he' ▸ ZFSet.mem_insert _ _)))) (by decide)
  · rw [(hSL β hβS).2]
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp (nameValue_subset hz)
      exact hR.mpr ((hFv β _ K hK a b).mp hz)
    · obtain ⟨a, ha, b, hb', rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact (hFv β _ K hK a b).mpr (hR.mp hz)

end Names

end FSFrame

end TopologyByExample.Forcing
