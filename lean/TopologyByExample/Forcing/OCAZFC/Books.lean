/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Stages

/-!
# Bookkeeping by guessing names for sequences of reals of length `ω₂`

A name `τ` for a sequence of `ω₂` reals, a condition `p₁` and a name `τB` for a basis are coded by
the function sending `i < ω₂` to an index of the triple formed by `p₁`, the `i`-th entry of `τ`
and `τB`. A guess for the restriction of this function to a stage `α` determines `p₁`, `τB` and
the first `α` entries of `τ`, and these are re-indexed along a surjection of `ω₁` onto `α`.

* `ocaNamesSeq`: nice names for sequences of `ω₂` reals.
* `HasGuesses`: the guessing principle at `ω₂` needed to build the lists.
* `exists_guessing_books`: the ground model data of the iteration.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel MillerReflect PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Nice names over the iteration of length `ω₂` for subsets of `D`: functions from `D` to
countable sets of conditions. -/
def ocaNames (M : Set ZFSet.{u}) [TransitiveModel M] (D : ZFSet.{u}) : ZFSet.{u} :=
  funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))

/-- Nice names for sequences of `ω₁` reals, coded as subsets of `ω₁ × (ω × ω)`. -/
def ocaNamesX (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ocaNames M (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))

/-- Nice names for sets of pairs of finite sequences. -/
def ocaNamesB (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ocaNames M (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))

/-- Nice names for sequences of `ω₂` reals, coded as subsets of `ω₂ × (ω × ω)`. -/
def ocaNamesSeq (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ocaNames M (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))

/-- Triples of a condition, a name for `ω₁` reals and a name for a basis. -/
def ocaInstances (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (fsDomain M (aleph2In M)) (ZFSet.prod (ocaNamesX M) (ocaNamesB M))

theorem ocaNames_mem {D : ZFSet.{u}} (hD : D ∈ M) : ocaNames M D ∈ M :=
  funsIn_mem hD (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

theorem mem_ocaNames {D τ : ZFSet.{u}} (hD : D ∈ M) : τ ∈ ocaNames M D ↔
    τ ∈ M ∧ ZFSet.IsFunc D (cntSubsetsIn M (fsDomain M (aleph2In M))) τ :=
  mem_funsIn hD (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

theorem ocaNamesX_mem : ocaNamesX M ∈ M :=
  ocaNames_mem (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem))

theorem ocaNamesB_mem : ocaNamesB M ∈ M :=
  ocaNames_mem (prod_mem (finSeqs_mem_of_mem omega_mem) (finSeqs_mem_of_mem omega_mem))

theorem ocaInstances_mem : ocaInstances M ∈ M :=
  prod_mem (fsDomain_mem aleph2In_mem) (prod_mem ocaNamesX_mem ocaNamesB_mem)

/-- Under `GCH`, there are at most `ℵ₂` nice names for subsets of a set of size at most `ℵ₁`. -/
theorem hasInjectionIn_ocaNames (hGCH : GCHIn M) {D : ZFSet.{u}} (hD : D ∈ M)
    (hDi : HasInjectionIn M D (aleph1In M)) : HasInjectionIn M (ocaNames M D) (aleph2In M) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hP := fsDomain_mem h2
  have hC := cntSubsetsIn_mem hP
  have hD2 := funsIn_mem hD h2
  exact hasInjectionIn_trans (ocaNames_mem hD) hD2 h2 (hasInjectionIn_funsIn_of_codomain hD hC h2
    (hasInjectionIn_cntSubsets_aleph2_of_gch hGCH hP (empty_mem_fsDomain h2)
      hasInjectionIn_fsDomain_aleph2)) (hasInjectionIn_trans hD2 (funsIn_mem h1 h2) h2
        (hasInjectionIn_funsIn_of_domain_inj hD h1 h2 (omega_subset_alephNatIn 2 ZFSet.omega_zero)
          hDi) (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH))

/-- Under `GCH`, there are at most `ℵ₂` triples. -/
theorem hasInjectionIn_ocaInstances (hGCH : GCHIn M) :
    HasInjectionIn M (ocaInstances M) (aleph2In M) := by
  have h0 := omega_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hc {κ X Y : ZFSet.{u}} (hκ : κ ∈ M) (hκc : IsCardinalIn M κ) (hκω : ZFSet.omega ⊆ κ)
      (hX : X ∈ M) (hY : Y ∈ M) (hXi : HasInjectionIn M X κ) (hYi : HasInjectionIn M Y κ) :
      HasInjectionIn M (ZFSet.prod X Y) κ :=
    hasInjectionIn_trans (prod_mem hX hY) (prod_mem hκ hκ) hκ
      (hasInjectionIn_prod_map hX hY hκ hκ hXi hYi) (hasInjectionIn_card_prod_self hκ hκc hκω)
  have hc1 {X Y : ZFSet.{u}} := hc (X := X) (Y := Y) h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  have hc2 {X Y : ZFSet.{u}} := hc (X := X) (Y := Y) h2 isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)
  have hω : HasInjectionIn M ZFSet.omega.{u} (aleph1In M) :=
    hasInjectionIn_of_subset h0 omega_subset_aleph1In
  have hF := finSeqs_mem_of_mem h0
  have hFi : HasInjectionIn M (finSeqs ZFSet.omega.{u}) (aleph1In M) :=
    hasInjectionIn_trans hF h0 h1
      (hasInjectionIn_finSeqs_card h0 (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hF) hω
  exact hc2 (fsDomain_mem h2) (prod_mem ocaNamesX_mem ocaNamesB_mem) hasInjectionIn_fsDomain_aleph2
    (hc2 ocaNamesX_mem ocaNamesB_mem
      (hasInjectionIn_ocaNames hGCH (prod_mem h1 (prod_mem h0 h0))
        (hc1 h1 (prod_mem h0 h0) (hasInjectionIn_refl h1) (hc1 h0 h0 hω hω)))
      (hasInjectionIn_ocaNames hGCH (prod_mem hF hF) (hc1 hF hF hFi hFi)))

/-- `f` lists the triples formed by `p₁`, the entries of `τ` and `τB`, in an enumeration `E`. -/
def OCAListed (M : Set ZFSet.{u}) (E p₁ τ τB i η : ZFSet.{u}) : Prop :=
  ∃ t ∈ M, ZFSet.pair η (ZFSet.pair p₁ (ZFSet.pair t τB)) ∈ E ∧
    ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∀ v ∈ M,
      ZFSet.pair (ZFSet.pair ∅ k) v ∈ t ↔ ZFSet.pair (ZFSet.pair i k) v ∈ τ

/-- `I` is the triple decoded from the guess `g` at the stage `α`. -/
def OCADecoded (M : Set ZFSet.{u}) [TransitiveModel M] (E g α I : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) α e ∧ (∀ i ∈ α, ∃ ξ ∈ aleph1In M, ZFSet.pair ξ i ∈ e) ∧
    ∃ h ∈ M, ZFSet.pair α h ∈ g ∧ ∃ p₁ ∈ M, ∃ τX ∈ M, ∃ τB ∈ M,
      I = ZFSet.pair p₁ (ZFSet.pair τX τB) ∧
      ∀ ξ ∈ aleph1In M, ∀ i ∈ α, ZFSet.pair ξ i ∈ e → ∃ η ∈ aleph2In M, ZFSet.pair i η ∈ h ∧
        ∃ t ∈ M, ZFSet.pair η (ZFSet.pair p₁ (ZFSet.pair t τB)) ∈ E ∧
          ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∀ v ∈ M,
            ZFSet.pair (ZFSet.pair ξ k) v ∈ τX ↔ ZFSet.pair (ZFSet.pair ∅ k) v ∈ t

/-- Re-indexing a name for a sequence of `ω₂` reals along a function on `ω₁`. -/
theorem exists_reindexed_name {τ c : ZFSet.{u}} (hτ : τ ∈ ocaNamesSeq M) (hc : c ∈ M)
    (hcf : ZFSet.IsFunc (aleph1In M) (aleph2In M) c) :
    ∃ τX ∈ ocaNamesX M, ∀ ξ ∈ aleph1In M, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply c ξ) k) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hW2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  obtain ⟨hτM, hτf⟩ := (mem_funsIn (prod_mem h2 hW2) hK).mp hτ
  have hd : Definable2 M (fun x v ↦ ∀ ξ ∈ aleph1In M, ∀ i ∈ aleph2In M,
      ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, x = ZFSet.pair ξ k → ZFSet.pair ξ i ∈ c →
        ZFSet.pair (ZFSet.pair i k) v ∈ τ) := by zfdef
  have hval (ξ) (hξ : ξ ∈ aleph1In M) (k)
      (hk : k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :
      ZFSet.pair (apply c ξ) k ∈ ZFSet.prod (aleph2In M)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hcf hξ, hk⟩
  obtain ⟨τX, hX, hXf, hXs⟩ := exists_selector_of_definable (prod_mem h1 hW2) hK hd
    (fun x hx ↦ by
      obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp hx
      refine ⟨_, apply_mem_codomain hτf (hval ξ hξ k hk), fun ξ' _ i _ k' _ he hi ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [← apply_eq_of_mem (isFunction_of_isFunc hcf) hi]
      exact pair_apply_mem (isFunction_of_isFunc hτf)
        ((dom_eq_of_isFunc hτf).symm ▸ hval ξ hξ k hk))
  refine ⟨τX, (mem_funsIn (prod_mem h1 hW2) hK).mpr ⟨hX, hXf⟩, fun ξ hξ k hk ↦ ?_⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc hτf) (hXs _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩)
    ξ hξ _ (apply_mem_codomain hcf hξ) k hk rfl (pair_apply_mem (isFunction_of_isFunc hcf)
      ((dom_eq_of_isFunc hcf).symm ▸ hξ)))).symm

/-- Every name for a sequence of reals, with a condition and a name for a basis, is listed by a
function in the model. -/
theorem exists_listing {E p₁ τ τB : ZFSet.{u}} (hE : E ∈ M)
    (hEf : ZFSet.IsFunc (aleph2In M) (ocaInstances M) E)
    (hEs : ∀ I ∈ ocaInstances M, ∃ β ∈ aleph2In M, apply E β = I)
    (hp : p₁ ∈ fsDomain M (aleph2In M)) (hτ : τ ∈ ocaNamesSeq M) (hB : τB ∈ ocaNamesB M) :
    ∃ f ∈ M, ZFSet.IsFunc (aleph2In M) (aleph2In M) f ∧
      ∀ i ∈ aleph2In M, OCAListed M E p₁ τ τB i (apply f i) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hW2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  obtain ⟨hτM, hτf⟩ := (mem_funsIn (prod_mem h2 hW2) hK).mp hτ
  have hpM := TransitiveModel.trans (fsDomain_mem h2) hp
  have hBM := TransitiveModel.trans ocaNamesB_mem hB
  have hd : Definable2 M (OCAListed M E p₁ τ τB) := by
    unfold OCAListed
    zfdef
  refine exists_selector_of_definable h2 h2 hd fun i hi ↦ ?_
  let c := ZFSet.prod (aleph1In M) {i}
  have hcf : ZFSet.IsFunc (aleph1In M) (aleph2In M) c := by
    refine ⟨fun p hp ↦ ?_, fun ξ hξ ↦ ⟨i, ZFSet.pair_mem_prod.mpr
      ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mp hy ▸ hi⟩
  obtain ⟨t, ht, hts⟩ := exists_reindexed_name hτ
    (prod_mem h1 (singleton_mem (TransitiveModel.trans h2 hi))) hcf
  obtain ⟨η, hη, he⟩ := hEs _ (ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ht, hB⟩⟩)
  refine ⟨η, hη, t, TransitiveModel.trans ocaNamesX_mem ht,
    (pair_mem_iff_eq_apply hEf hη).mpr he.symm,
    fun k hk v _ ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hcv : apply c ∅ = i := apply_eq_of_mem (isFunction_of_isFunc hcf)
    (ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.mem_singleton.mpr rfl⟩)
  rw [pair_mem_iff_eq_apply ((mem_funsIn (prod_mem h1 hW2) hK).mp ht).2
    (ZFSet.pair_mem_prod.mpr ⟨h0, hk⟩), pair_mem_iff_eq_apply hτf
      (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩), hts ∅ h0 k hk, hcv]

section Decode

variable {E g f p₁ τ τB α : ZFSet.{u}} (hEf : ZFSet.IsFunc (aleph2In M) (ocaInstances M) E)
  (hgf : ZFSet.IsFunc (aleph2In M) (powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M))) g)
  (hf : f ∈ M) (hff : ZFSet.IsFunc (aleph2In M) (aleph2In M) f)
  (hfl : ∀ i ∈ aleph2In M, OCAListed M E p₁ τ τB i (apply f i))
  (hτ : τ ∈ ocaNamesSeq M) (hα : α ∈ aleph2In M) (hne : ∃ i, i ∈ α)
  (hguess : apply g α = restrict f α)

include hgf hf hff hfl hτ hα hne hguess in
/-- A correct guess has a decoding. -/
theorem exists_decoded (hp : p₁ ∈ fsDomain M (aleph2In M)) (hB : τB ∈ ocaNamesB M) :
    ∃ I ∈ ocaInstances M, OCADecoded M E g α I := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hW2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  obtain ⟨hτM, hτf⟩ := (mem_funsIn (prod_mem h2 hW2) hK).mp hτ
  have hαM := TransitiveModel.trans h2 hα
  have hαs : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα
  obtain ⟨i₀, hi₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hαM h1 hi₀
    (hasInjectionIn_of_mem_cardSuccIn h1 hα)
  have hef' : ZFSet.IsFunc (aleph1In M) (aleph2In M) e := ⟨fun p hp ↦ by
    obtain ⟨ξ, hξ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hαs hi⟩, hef.2⟩
  obtain ⟨τX, hX, hXs⟩ := exists_reindexed_name hτ he hef'
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hX, hB⟩⟩, e, he, hef, hes,
    restrict f α, restrict_mem hf hαM, (pair_mem_iff_eq_apply hgf hα).mpr hguess.symm, p₁,
    TransitiveModel.trans (fsDomain_mem h2) hp, τX, TransitiveModel.trans ocaNamesX_mem hX, τB,
    TransitiveModel.trans ocaNamesB_mem hB, rfl,
    fun ξ hξ i hi hei ↦ ?_⟩
  obtain ⟨t, ht, htE, hts⟩ := hfl i (hαs hi)
  refine ⟨apply f i, apply_mem_codomain hff (hαs hi), pair_mem_restrict.mpr
    ⟨(pair_mem_iff_eq_apply hff (hαs hi)).mpr rfl, hi⟩, t, ht, htE, fun k hk v hv ↦ ?_⟩
  rw [hts k hk v hv, pair_mem_iff_eq_apply ((mem_funsIn (prod_mem h1 hW2) hK).mp hX).2
    (ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩), pair_mem_iff_eq_apply hτf
      (ZFSet.pair_mem_prod.mpr ⟨hαs hi, hk⟩), hXs ξ hξ k hk,
    apply_eq_of_mem (isFunction_of_isFunc hef) hei]

include hEf hgf hff hfl hτ hα hne hguess in
/-- Any decoding of a correct guess is the triple that was coded, re-indexed along a surjection
of `ω₁` onto the stage. -/
theorem decoded_eq {I : ZFSet.{u}} (hI : I ∈ ocaInstances M) (hdec : OCADecoded M E g α I) :
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) α e ∧ (∀ i ∈ α, ∃ ξ ∈ aleph1In M, apply e ξ = i) ∧
      ∃ τX ∈ ocaNamesX M, I = ZFSet.pair p₁ (ZFSet.pair τX τB) ∧
        ∀ ξ ∈ aleph1In M, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hW2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  have hK := cntSubsetsIn_mem (fsDomain_mem h2)
  obtain ⟨hτM, hτf⟩ := (mem_funsIn (prod_mem h2 hW2) hK).mp hτ
  have hαs : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα
  obtain ⟨e, he, hef, hes, h, hh, hgh, p, hp, τX, hX, τB', hB', rfl, hall⟩ := hdec
  have hhe : h = restrict f α := ((pair_mem_iff_eq_apply hgf hα).mp hgh).trans hguess
  subst hhe
  have key (ξ) (hξ : ξ ∈ aleph1In M) (i) (hi : i ∈ α) (hei : ZFSet.pair ξ i ∈ e) :
      p = p₁ ∧ τB' = τB ∧ ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∀ v ∈ M,
        ZFSet.pair (ZFSet.pair ξ k) v ∈ τX ↔ ZFSet.pair (ZFSet.pair i k) v ∈ τ := by
    obtain ⟨η, hη, hiη, t, ht, htE, hts⟩ := hall ξ hξ i hi hei
    obtain ⟨t', ht', htE', hts'⟩ := hfl i (hαs hi)
    have hηe := (pair_mem_iff_eq_apply hff (hαs hi)).mp (pair_mem_restrict.mp hiη).1
    subst hηe
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hEf).2 _ _ _ htE htE')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    exact ⟨rfl, rfl, fun k hk v hv ↦ (hts k hk v hv).trans (hts' k hk v hv)⟩
  obtain ⟨i₀, hi₀⟩ := hne
  obtain ⟨ξ₀, hξ₀, hei₀⟩ := hes i₀ hi₀
  obtain ⟨rfl, rfl, -⟩ := key ξ₀ hξ₀ i₀ hi₀ hei₀
  have hXN := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hI).2).1
  refine ⟨e, he, hef, fun i hi ↦ ?_, τX, hXN, rfl, fun ξ hξ k hk ↦ ?_⟩
  · obtain ⟨ξ, hξ, hei⟩ := hes i hi
    exact ⟨ξ, hξ, apply_eq_of_mem (isFunction_of_isFunc hef) hei⟩
  · have hei := (pair_mem_iff_eq_apply hef hξ).mpr rfl
    have hi := apply_mem_codomain hef hξ
    have hx := ZFSet.pair_mem_prod.mpr ⟨hαs hi, hk⟩
    have hv := apply_mem_codomain hτf hx
    exact apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn (prod_mem h1 hW2) hK).mp hXN).2)
      (((key ξ hξ _ hi hei).2.2 k hk _ (TransitiveModel.trans hK hv)).mpr
        ((pair_mem_iff_eq_apply hτf hx).mpr rfl))

end Decode

/-- A countably bounded ordinal is not a successor. -/
theorem not_countablyBounded_succ {β : ZFSet.{u}} (hβ : β ∈ M) :
    ¬ CountablyBounded M (insert β β) := by
  intro h
  obtain ⟨γ, hγ, hs⟩ := h {β} (singleton_mem hβ)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_insert _ _)
    (isCountableIn_singleton hβ)
  have hβγ := hs (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
  · exact ZFSet.mem_irrefl _ hβγ
  · exact ZFSet.mem_asymm h hβγ

/-- Guess restrictions of functions at countably bounded closure points in `ω₂`. -/
def HasGuesses (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ g ∈ M, ZFSet.IsFunc (aleph2In M) (powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M))) g ∧
    ∀ f ∈ M, ZFSet.IsFunc (aleph2In M) (aleph2In M) f →
      ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M P →
        (∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ P x y) →
        (∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ z ∈ aleph2In M, y ∈ z → P x y → P x z) →
        ∃ α ∈ aleph2In M, CountablyBounded M α ∧ (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) ∧
          apply g α = restrict f α

/-- Lists returning to all preorder names and guessing every name for a sequence of
`ω₂` reals at a countably bounded stage closed under any given definable monotone test. -/
abbrev GuessingBooks (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
    ∃ tag ∈ M, ZFSet.IsFunc (aleph2In M) (zfNat.{u} 2) tag ∧
      ∃ maBook ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) maBook ∧
      ∃ ocaBook ∈ M, ZFSet.IsFunc (aleph2In M) (ocaInstances M) ocaBook ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply tag α = zfNat 0 ∧ apply maBook α = F) ∧
      ∀ p₁ ∈ fsDomain M (aleph2In M), ∀ τ ∈ ocaNamesSeq M, ∀ τB ∈ ocaNamesB M,
        ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M P →
          (∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ P x y) →
          (∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ z ∈ aleph2In M, y ∈ z → P x y → P x z) →
          ∃ α ∈ aleph2In M, CountablyBounded M α ∧ (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) ∧
            apply tag α = zfNat 1 ∧
            ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) α e ∧
              (∀ i ∈ α, ∃ ξ ∈ aleph1In M, apply e ξ = i) ∧
              ∃ τX ∈ ocaNamesX M, apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) ∧
                ∀ ξ ∈ aleph1In M, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
                  apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k)

/-- The guessing principle at `ω₂` alone suffices for the bookkeeping under GCH. -/
theorem HasGuesses.books (hg : HasGuesses M) (hGCH : GCHIn M) : GuessingBooks M := by
  classical
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hW2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  obtain ⟨ma, hma, hmaf, hmah⟩ := exists_fsBookkeeping_of_gch hGCH
  have hI₀ : ∃ I₀, I₀ ∈ ocaInstances M := by
    have hn {D : ZFSet.{u}} (hD : D ∈ M) : ZFSet.prod D {∅} ∈ ocaNames M D :=
      (mem_ocaNames hD).mpr ⟨prod_mem hD (singleton_mem (empty_mem M)),
        fun z hz ↦ by
          obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [ZFSet.mem_singleton.mp hA]
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn (fsDomain_mem h2)).mpr
            ⟨empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩⟩,
        fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
          fun A hA ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩⟩
    have hF := finSeqs_mem_of_mem (omega_mem (M := M))
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨empty_mem_fsDomain h2, ZFSet.pair_mem_prod.mpr
      ⟨hn (prod_mem h1 hW2), hn (prod_mem hF hF)⟩⟩⟩
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn ocaInstances_mem h2 hI₀.choose_spec
    (hasInjectionIn_ocaInstances hGCH)
  replace hEs (I) (hI : I ∈ ocaInstances M) : ∃ β ∈ aleph2In M, apply E β = I :=
    let ⟨β, hβ, h⟩ := hEs I hI
    ⟨β, hβ, ((pair_mem_iff_eq_apply hEf hβ).mp h).symm⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hg
  have hn2 : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hn0 : zfNat.{u} 0 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have hn1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hS := boundedStages_mem (M := M)
  have hdt : Definable2 M (fun α b ↦ (α ∈ boundedStages M ∧ b = zfNat 1) ∨
      (α ∉ boundedStages M ∧ b = zfNat 0)) := by zfdef
  obtain ⟨tag, htag, htagf, htags⟩ := exists_selector_of_definable h2 hn2 hdt fun α _ ↦ by
    by_cases h : α ∈ boundedStages M
    · exact ⟨_, zfNat_mem_iff.mpr (by omega), Or.inl ⟨h, rfl⟩⟩
    · exact ⟨_, zfNat_mem_iff.mpr (by omega), Or.inr ⟨h, rfl⟩⟩
  have hdm : Definable2 M (fun α F ↦ ∀ β ∈ aleph2In M, α = insert β β → ZFSet.pair β F ∈ ma) := by
    zfdef
  obtain ⟨maBook, hmaB, hmaBf, hmaBs⟩ := exists_selector_of_definable h2 fsNicePreorders_mem hdm
    fun α hα ↦ by
      by_cases h : ∃ β ∈ aleph2In M, α = insert β β
      · obtain ⟨β, hβ, rfl⟩ := h
        refine ⟨_, apply_mem_codomain hmaf hβ, fun β' hβ' he ↦ ?_⟩
        have : β = β' := by
          have hm : β ∈ insert β' β' := he ▸ ZFSet.mem_insert _ _
          have hm' : β' ∈ insert β β := he ▸ ZFSet.mem_insert _ _
          rcases ZFSet.mem_insert_iff.mp hm with h | h
          · exact h
          · rcases ZFSet.mem_insert_iff.mp hm' with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        subst this
        exact (pair_mem_iff_eq_apply hmaf hβ).mpr rfl
      · exact ⟨_, apply_mem_codomain hmaf hα, fun β hβ he ↦ (h ⟨β, hβ, he⟩).elim⟩
  have hdo : Definable2 M (fun α I ↦ OCADecoded M E g α I ∨
      ∀ I' ∈ ocaInstances M, ¬ OCADecoded M E g α I') := by
    have hI := ocaInstances_mem (M := M)
    have hd : Definable2 M (OCADecoded M E g) := by
      unfold OCADecoded
      zfdef
    zfdef [hd]
  obtain ⟨ocaBook, hoB, hoBf, hoBs⟩ := exists_selector_of_definable h2 ocaInstances_mem hdo
    fun α hα ↦ by
      by_cases h : ∃ I ∈ ocaInstances M, OCADecoded M E g α I
      · obtain ⟨I, hI, h⟩ := h
        exact ⟨I, hI, Or.inl h⟩
      · push Not at h
        exact ⟨_, apply_mem_codomain hEf hα, Or.inr h⟩
  refine ⟨tag, htag, htagf, maBook, hmaB, hmaBf, ocaBook, hoB, hoBf, fun F hF α₀ hα₀ ↦ ?_,
    fun p₁ hp τ hτ τB hB P hP hcof hmono ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ, hβF⟩ := hmah F hF α₀ hα₀
    have hs := isLimitOrdinal_aleph2In.2.2 β hβ
    refine ⟨_, hs, ZFSet.mem_insert_of_mem _ hαβ, ?_, ?_⟩
    · rcases htags _ hs with ⟨h, -⟩ | ⟨-, h⟩
      · exact (not_countablyBounded_succ (TransitiveModel.trans h2 hβ) (ZFSet.mem_sep.mp h).2).elim
      · exact h
    · exact ((pair_mem_iff_eq_apply hmaf hβ).mp (hmaBs _ hs β hβ rfl)).trans hβF
  · obtain ⟨f, hf, hff, hfl⟩ := exists_listing hE hEf hEs hp hτ hB
    obtain ⟨α, hα, hb, hcl, hguess⟩ := hgs f hf hff P hP hcof hmono
    have hne := countablyBounded_nonempty hb
    refine ⟨α, hα, hb, hcl, ?_, ?_⟩
    · rcases htags α hα with ⟨-, h⟩ | ⟨h, -⟩
      · exact h
      · exact (h (ZFSet.mem_sep.mpr ⟨hα, hb⟩)).elim
    · obtain ⟨I, hI, hdec⟩ := exists_decoded hgf hf hff hfl hτ hα hne hguess hp hB
      rcases hoBs α hα with h | h
      · exact decoded_eq hEf hgf hff hfl hτ hα hne hguess (apply_mem_codomain hoBf hα) h
      · exact (h I hI hdec).elim

/-- **Ground model bookkeeping.** Diamond for stationary systems supplies the required lists. -/
theorem exists_guessing_books (hGCH : GCHIn M) (hD : DiamondStatIn M) : GuessingBooks M :=
  HasGuesses.books (exists_guessing_sequence hD) hGCH

end TopologyByExample.Forcing.OCAZFC
