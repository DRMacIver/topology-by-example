/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Bound
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.Square.Density

/-!
# Reflection of the failure of homogeneity to a closed stage

The conditions used in a name are bounded below `ω₂`, and there are at most `ℵ₁` names for tree
codes with supports in a given `β < ω₂`. So the bound `b` for the failure of tree codes has
cofinally many closure points. At a countably bounded closure point `α` each tree code of the
extension by the first `α` steps has a name supported below `α`, hence fails to cover a real of
the sequence with index below `α`.

* `OCAClosed`: the closure test, with `closed_cofinal` and `closed_mono`.
* `not_sigmaK1HomIn_stage`: the reals with index below `α` are not `σ`-`K₁`-homogeneous.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel MillerReflect PartitionForcing CaptureVertices

section Supports

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- All conditions used in the name `τ` have domain contained in `γ`. -/
def SuppIn (M : Set ZFSet.{u}) (τ γ : ZFSet.{u}) : Prop :=
  ∀ k ∈ M, ∀ v ∈ M, ZFSet.pair k v ∈ τ → ∀ t ∈ v, dom t ⊆ γ

omit [TransitiveModel M] in
theorem SuppIn.mono {τ γ δ : ZFSet.{u}} (h : SuppIn M τ γ) (hs : γ ⊆ δ) : SuppIn M τ δ :=
  fun k hk v hv hp t ht _ hx ↦ hs (h k hk v hv hp t ht hx)

/-- The conditions used in a name supported in `γ` belong to the stage `γ`. -/
theorem SuppIn.mem_fsDomain {D τ γ : ZFSet.{u}} (h : SuppIn M τ γ) (hD : D ∈ M)
    (hτ : τ ∈ ocaNames M D) (hγ : γ ∈ aleph2In M) {k t : ZFSet.{u}} (hk : k ∈ D)
    (ht : t ∈ apply τ k) : t ∈ fsDomain M γ := by
  have hK := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M)))
  obtain ⟨-, hτf⟩ := (mem_ocaNames hD).mp hτ
  have hv := apply_mem_codomain hτf hk
  exact (mem_fsDomain_iff_dom_subset (TransitiveModel.trans aleph2In_mem hγ) aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ hγ)).mpr
    ⟨((mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mp hv).2.1 ht,
      h k (TransitiveModel.trans hD hk) _ (TransitiveModel.trans hK hv)
        ((pair_mem_iff_eq_apply hτf hk).mpr rfl) t ht⟩

/-- A name with at most `ℵ₁` coordinates is supported below `ω₂`. -/
theorem exists_suppIn {D τ : ZFSet.{u}} (hDM : D ∈ M)
    (hDi : HasInjectionIn M D (aleph1In M)) (hτ : τ ∈ ocaNames M D) :
    ∃ β ∈ aleph2In M, SuppIn M τ β := by
  have h2 := aleph2In_mem (M := M)
  have hP := fsDomain_mem h2
  have h12 := aleph1In_mem_aleph2In (M := M)
  have h02 := isOrdinal_aleph2In.isTransitive _ h12 (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨hτM, hτf⟩ := (mem_ocaNames hDM).mp hτ
  have hdom {t : ZFSet.{u}} (ht : t ∈ fsDomain M (aleph2In M)) :
      ∃ γ ∈ aleph2In M, dom t ⊆ γ := by
    obtain ⟨htM, hts, -, htf⟩ := (mem_fsDomain h2).mp ht
    obtain ⟨γ, hγ, h⟩ := exists_bound_finite isOrdinal_aleph2In h02
      (fun δ hδ ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 δ hδ, ZFSet.mem_insert _ _⟩)
      (IsFiniteIn.finite htf) fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hts hy)).1
    exact ⟨γ, hγ, h⟩
  have hv (v) (hv : v ∈ cntSubsetsIn M (fsDomain M (aleph2In M))) :
      ∃ γ ∈ aleph2In M, ∀ t ∈ v, dom t ⊆ γ := by
    obtain ⟨hvM, hvs, hvc⟩ := (mem_cntSubsetsIn hP).mp hv
    obtain ⟨γ, hγ, h⟩ := regular_bound h2 aleph2_regular omega_mem_aleph2 hvM hvc
      (P := fun t γ ↦ dom t ⊆ γ) (by zfdef) fun t ht ↦ hdom (hvs ht)
    exact ⟨γ, hγ, fun t ht ↦ let ⟨δ, hδ, h'⟩ := h t ht
      fun x hx ↦ (isOrdinal_aleph2In.mem hγ).isTransitive _ hδ (h' hx)⟩
  obtain ⟨β, hβ, h⟩ := regular_bound h2 aleph2_regular h12 hDM hDi
    (P := fun k γ ↦ ∀ t ∈ apply τ k, dom t ⊆ γ) (by zfdef)
      fun k hk ↦ hv _ (apply_mem_codomain hτf hk)
  refine ⟨β, hβ, fun k _ v _ hp t ht x hx ↦ ?_⟩
  have hk := (ZFSet.pair_mem_prod.mp (hτf.1 hp)).1
  obtain rfl := (pair_mem_iff_eq_apply hτf hk).mp hp
  obtain ⟨γ, hγ, h'⟩ := h k hk
  exact (isOrdinal_aleph2In.mem hβ).isTransitive _ hγ (h' t ht hx)

theorem isCountableIn_codeIndex : IsCountableIn M codeIndex.{u} := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hFS := finSeqs_mem_of_mem hW
  exact hasInjectionIn_trans codeIndex_mem (prod_mem hW hW) hW
    (hasInjectionIn_prod_map hW hFS hW hW (hasInjectionIn_refl hW)
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hFS))
    hasInjectionIn_omega_prod_omega

/-- A nice name on a countable domain is a countable set. -/
theorem isCountableIn_ocaNames {D r : ZFSet.{u}} (hc : D ∈ M) (hD : IsCountableIn M D)
    (hr : r ∈ ocaNames M D) : IsCountableIn M r := by
  obtain ⟨hrM, hrf⟩ := (mem_ocaNames hc).mp hr
  have hd : Definable2 M (fun k y ↦ ∃ v ∈ M, y = ZFSet.pair k v) := by zfdef
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hc hrM hd fun k hk ↦
    ⟨_, (pair_mem_iff_eq_apply hrf hk).mpr rfl, _, oca_snd_mem_of_pair_mem
      (TransitiveModel.trans hrM ((pair_mem_iff_eq_apply hrf hk).mpr rfl)), rfl⟩
  refine hasInjectionIn_trans hrM hc omega_mem
    (hasInjectionIn_of_hasSurjectionIn hrM hc ⟨F, hF, hFf, fun y hy ↦ ?_⟩)
    hD
  obtain ⟨k, hk, v, -, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hy)
  obtain ⟨v', -, he⟩ := hFs k hk
  have hm := apply_mem_codomain hFf hk
  rw [he] at hm
  refine ⟨k, hk, (pair_mem_iff_eq_apply hFf hk).mpr ?_⟩
  rw [he, hrf.2 k hk |>.unique hy hm]

/-- A name for a tree code is a countable set. -/
theorem isCountableIn_ocaNamesT {r : ZFSet.{u}} (hr : r ∈ ocaNamesT M) : IsCountableIn M r :=
  isCountableIn_ocaNames codeIndex_mem isCountableIn_codeIndex hr

/-- The names for tree codes supported in `β`. -/
def namesBelow (M : Set ZFSet.{u}) [TransitiveModel M] (β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun r ↦ SuppIn M r β) (ocaNamesT M)

/-- There are at most `ℵ₁` names for tree codes supported in a given stage. -/
theorem namesBelow_small (hCH : CHIn M) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) :
    namesBelow M β ∈ M ∧ HasInjectionIn M (namesBelow M β) (aleph1In M) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have hβM := TransitiveModel.trans h2 hβ
  have hc := codeIndex_mem (M := M)
  have hD := fsDomain_mem hβM
  have hK := cntSubsetsIn_mem hD
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable1 M (fun r ↦ SuppIn M r β) := by
    unfold SuppIn
    zfdef
  have hA : namesBelow M β ∈ M := sep_mem_of_definable hd ocaNamesT_mem
  have hKi : HasInjectionIn M (cntSubsetsIn M (fsDomain M β)) (aleph1In M) :=
    oca_ch_cntSubsets_inj hCH hD (hasInjectionIn_fsDomain_aleph1 hβ)
  have hPi : HasInjectionIn M (ZFSet.prod codeIndex (cntSubsetsIn M (fsDomain M β)))
      (aleph1In M) :=
    hasInjectionIn_trans (prod_mem hc hK) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hc hK h1 h1 (hasInjectionIn_trans hc hW h1
        isCountableIn_codeIndex (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hKi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  refine ⟨hA, hasInjectionIn_trans hA (cntSubsetsIn_mem (prod_mem hc hK)) h1
    (hasInjectionIn_of_subset hA fun r hr ↦ ?_) (oca_ch_cntSubsets_inj hCH (prod_mem hc hK) hPi)⟩
  obtain ⟨hrT, hrs⟩ := ZFSet.mem_sep.mp hr
  obtain ⟨hrM, hrf⟩ := (mem_ocaNames hc).mp hrT
  refine (mem_cntSubsetsIn (prod_mem hc hK)).mpr ⟨hrM, fun p hp ↦ ?_, isCountableIn_ocaNamesT hrT⟩
  obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hp)
  obtain ⟨hvM, -, hvc⟩ := (mem_cntSubsetsIn (fsDomain_mem h2)).mp hv
  refine ZFSet.pair_mem_prod.mpr ⟨hk, (mem_cntSubsetsIn hD).mpr ⟨hvM, fun t ht ↦ ?_, hvc⟩⟩
  exact hrs.mem_fsDomain hc hrT hβ hk ((pair_mem_iff_eq_apply hrf hk).mp hp ▸ ht)

/-- A nice name on a countable domain over a countably bounded stage is supported
below that stage. -/
theorem exists_suppIn_countable {α D r : ZFSet.{u}} (hα : α ∈ aleph2In M)
    (hb : CountablyBounded M α) (hc : D ∈ M) (hD : IsCountableIn M D)
    (hr : r ∈ ocaNames M D) (hrα : ∀ k ∈ D, ∀ t ∈ apply r k, t ∈ fsDomain M α) :
    ∃ β ∈ α, SuppIn M r β := by
  have h2 := aleph2In_mem (M := M)
  have hαM := TransitiveModel.trans h2 hα
  have hαo := isOrdinal_aleph2In.mem hα
  obtain ⟨hrM, hrf⟩ := (mem_ocaNames hc).mp hr
  have hd₁ : Definable2 M (fun t y ↦ dom t ⊆ y) := by zfdef
  have hd₂ : Definable2 M (fun p y ↦ ∀ k ∈ M, ∀ v ∈ M, p = ZFSet.pair k v →
      ∀ t ∈ v, dom t ⊆ y) := by zfdef
  obtain ⟨β, hβ, h⟩ := hb.bound hαM hrM (isCountableIn_ocaNames hc hD hr) hd₂ fun p hp ↦ by
    obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hp)
    obtain ⟨hvM, -, hvc⟩ := (mem_cntSubsetsIn (fsDomain_mem h2)).mp hv
    obtain ⟨β, hβ, h⟩ := hb.bound hαM hvM hvc hd₁ fun t ht ↦ by
      obtain ⟨htM, hts, -, hfin⟩ := (Forcing.mem_fsDomain hαM).mp
        (hrα k hk t ((pair_mem_iff_eq_apply hrf hk).mp hp ▸ ht))
      refine hb _ (dom_mem htM) (fun γ hγ ↦ ?_) (isCountableIn_of_isFiniteIn (dom_mem htM) hfin)
      obtain ⟨ζ, hζ⟩ := mem_dom.mp hγ
      exact (ZFSet.pair_mem_prod.mp (hts hζ)).1
    refine ⟨β, hβ, fun k' _ v' _ he t ht x hx ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨y, hy, hty⟩ := h t ht
    exact (hαo.mem hβ).isTransitive _ hy (hty hx)
  refine ⟨β, hβ, fun k hk v hv hp t ht x hx ↦ ?_⟩
  obtain ⟨y, hy, hty⟩ := h _ hp
  exact (hαo.mem hβ).isTransitive _ hy (hty k hk v hv rfl t ht hx)

/-- A name for a tree code over a countably bounded stage is supported below that stage. -/
theorem exists_suppIn_of_countablyBounded {α r : ZFSet.{u}} (hα : α ∈ aleph2In M)
    (hb : CountablyBounded M α) (hr : r ∈ ocaNamesT M)
    (hrα : ∀ k ∈ codeIndex, ∀ t ∈ apply r k, t ∈ fsDomain M α) :
    ∃ β ∈ α, SuppIn M r β :=
  exists_suppIn_countable hα hb codeIndex_mem isCountableIn_codeIndex hr hrα

/-- The closure test: `α` bounds the data `b`, `τ`, `p₁`, `τB` for names supported in `β` and
indices below `β`. -/
def OCAClosed (M : Set ZFSet.{u}) [TransitiveModel M] (b τ p₁ τB β α : ZFSet.{u}) : Prop :=
  (∀ r ∈ ocaNamesT M, SuppIn M r β → ∃ y ∈ α, ZFSet.pair r y ∈ b) ∧
  (∀ i ∈ β, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∀ v ∈ M,
    ZFSet.pair (ZFSet.pair i k) v ∈ τ → ∀ t ∈ v, dom t ⊆ α) ∧
  dom p₁ ⊆ α ∧ SuppIn M τB α

theorem definable2_ocaClosed {b τ p₁ τB : ZFSet.{u}} (hb : b ∈ M) (hτ : τ ∈ M) (hp : p₁ ∈ M)
    (hB : τB ∈ M) : Definable2 M (OCAClosed M b τ p₁ τB) := by
  have hT := ocaNamesT_mem (M := M)
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  have hd := dom_mem hp
  unfold OCAClosed SuppIn
  zfdef

theorem closed_mono {b τ p₁ τB x y z : ZFSet.{u}} (hz : z ∈ aleph2In M) (hyz : y ∈ z)
    (h : OCAClosed M b τ p₁ τB x y) : OCAClosed M b τ p₁ τB x z := by
  have hs : y ⊆ z := (isOrdinal_aleph2In.mem hz).isTransitive _ hyz
  exact ⟨fun r hr hrs ↦ let ⟨v, hv, h⟩ := h.1 r hr hrs; ⟨v, hs hv, h⟩,
    fun i hi k hk v hv hp t ht _ hx ↦ hs (h.2.1 i hi k hk v hv hp t ht hx),
    fun _ hx ↦ hs (h.2.2.1 hx), h.2.2.2.mono hs⟩

theorem closed_cofinal (hCH : CHIn M) {b τ p₁ τB : ZFSet.{u}} (hb : b ∈ M)
    (hbf : ZFSet.IsFunc (ocaNamesT M) (aleph2In M) b) (hτ : τ ∈ ocaNamesSeq M)
    (hp : p₁ ∈ fsDomain M (aleph2In M)) (hB : τB ∈ ocaNamesB M) :
    ∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ OCAClosed M b τ p₁ τB x y := by
  intro x hx
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have h2o := isOrdinal_aleph2In (M := M)
  have hxM := TransitiveModel.trans h2 hx
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := prod_mem hW hW
  have hFS := finSeqs_mem_of_mem hW
  have hW1 := hasInjectionIn_of_subset hW (omega_subset_aleph1In (M := M))
  -- the bound on names
  obtain ⟨hAM, hAi⟩ := namesBelow_small hCH hx
  have hd : Definable2 M (fun r y ↦ ZFSet.pair r y ∈ b) := by zfdef
  obtain ⟨β₁, hβ₁, h₁⟩ := regular_bound h2 aleph2_regular aleph1In_mem_aleph2In hAM hAi hd
    fun r hr ↦ ⟨_, apply_mem_codomain hbf (ZFSet.mem_sep.mp hr).1,
      (pair_mem_iff_eq_apply hbf (ZFSet.mem_sep.mp hr).1).mpr rfl⟩
  -- the entries of the sequence with index below `x`
  have hxs : x ⊆ aleph2In M := h2o.isTransitive _ hx
  have hD₂ := prod_mem h2 hWW
  obtain ⟨hτM, hτf⟩ := (mem_ocaNames hD₂).mp hτ
  let D := ZFSet.prod x (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDM : D ∈ M := prod_mem hxM hWW
  have hDs : D ⊆ ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    fun p hp ↦ by
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hxs hi, hk⟩
  have hDi : HasInjectionIn M D (aleph1In M) :=
    hasInjectionIn_trans hDM (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hxM hWW h1 h1 (hasInjectionIn_of_mem_cardSuccIn h1 hx)
        (hasInjectionIn_trans hWW hW h1 hasInjectionIn_omega_prod_omega hW1))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  have hτD : restrict τ D ∈ ocaNames M D := (mem_ocaNames hDM).mpr ⟨restrict_mem hτM hDM,
    fun p hp ↦ by
      have hpτ := (mem_restrict.mp hp).1
      obtain ⟨a, ha, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hτf.1 hpτ)
      exact ZFSet.pair_mem_prod.mpr ⟨(pair_mem_restrict.mp hp).2, hv⟩,
    fun a ha ↦ ⟨apply τ a, pair_mem_restrict.mpr ⟨(pair_mem_iff_eq_apply hτf (hDs ha)).mpr rfl, ha⟩,
      fun y hy ↦ (pair_mem_iff_eq_apply hτf (hDs ha)).mp (pair_mem_restrict.mp hy).1⟩⟩
  obtain ⟨β₂, hβ₂, h₂⟩ := exists_suppIn hDM hDi hτD
  -- the condition
  obtain ⟨hpM, hps, -, hpf⟩ := (Forcing.mem_fsDomain h2).mp hp
  obtain ⟨β₃, hβ₃, h₃⟩ := countablyBounded_of_regular h2 aleph2_regular omega_mem_aleph2 _
    (dom_mem hpM) (fun γ hγ ↦ let ⟨_, h⟩ := mem_dom.mp hγ; (ZFSet.pair_mem_prod.mp (hps h)).1)
    (isCountableIn_of_isFiniteIn (dom_mem hpM) hpf)
  -- the basis
  have hFi := hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hFS
  obtain ⟨β₄, hβ₄, h₄⟩ := exists_suppIn (prod_mem hFS hFS) (hasInjectionIn_trans
    (prod_mem hFS hFS) hWW h1 (hasInjectionIn_prod_map hFS hFS hW hW hFi hFi)
    (hasInjectionIn_trans hWW hW h1 hasInjectionIn_omega_prod_omega hW1)) hB
  have hu := union_mem_of_isOrdinal h2o (union_mem_of_isOrdinal h2o hβ₁ hβ₂)
    (union_mem_of_isOrdinal h2o (union_mem_of_isOrdinal h2o hβ₃ hβ₄) hx)
  have hs := isLimitOrdinal_aleph2In.2.2 _ hu
  have hle (z) (h : z ∈ (β₁ ∪ β₂) ∪ ((β₃ ∪ β₄) ∪ x)) := ZFSet.mem_insert_of_mem
    ((β₁ ∪ β₂) ∪ ((β₃ ∪ β₄) ∪ x)) h
  simp only [ZFSet.mem_union] at hle
  refine ⟨_, hs, ord_mem_zfSucc_of_subset (h2o.mem hx) (h2o.mem hu)
    fun _ h ↦ by simp only [ZFSet.mem_union]; tauto, fun r hr hrs ↦ ?_,
    fun i hi k hk v hv hp t ht z hz ↦ ?_, fun z hz ↦ ?_, h₄.mono fun z hz ↦ ?_⟩
  · obtain ⟨y, hy, h⟩ := h₁ r (ZFSet.mem_sep.mpr ⟨hr, hrs⟩)
    exact ⟨y, hle y (by tauto), h⟩
  · have hik : ZFSet.pair i k ∈ D := ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩
    have := h₂ _ (TransitiveModel.trans hDM hik) v hv (pair_mem_restrict.mpr ⟨hp, hik⟩) t ht hz
    exact hle z (by tauto)
  · have := h₃ hz
    exact hle z (by tauto)
  · exact hle z (by tauto)

end Supports

section Stage

variable {M : CTM.{u}} {book : ZFSet.{u}} {hBookM : book ∈ M.carrier}
  {hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book}
  {α b τ p₁ τB e τX : ZFSet.{u}}

/-- At a closure point the names listed for the stage use conditions of the stage only. -/
theorem stage_supports (hα : α ∈ aleph2In M.carrier) (hb : CountablyBounded M.carrier α)
    (hcl : ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ OCAClosed M.carrier b τ p₁ τB γ α)
    (hτ : τ ∈ ocaNamesSeq M.carrier) (hB : τB ∈ ocaNamesB M.carrier)
    (hp : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hef : ZFSet.IsFunc (aleph1In M.carrier) α e)
    (hXs : ∀ ξ ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k)) :
    p₁ ∈ fsDomain M.carrier α ∧
    (∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ t ∈ apply τX k, t ∈ fsDomain M.carrier α) ∧
    ∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
      ∀ t ∈ apply τB k, t ∈ fsDomain M.carrier α := by
  have h2 := aleph2In_mem (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem hW hW
  have hFS := finSeqs_mem_of_mem hW
  have hαs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  have hiff := @mem_fsDomain_iff_dom_subset M.carrier _ α (aleph2In M.carrier)
  obtain ⟨β₀, hβ₀⟩ := countablyBounded_nonempty hb
  obtain ⟨γ₀, -, -, hc₀⟩ := hcl β₀ hβ₀
  have hαM := TransitiveModel.trans h2 hα
  refine ⟨(hiff hαM h2 hαs).mpr ⟨hp, hc₀.2.2.1⟩, fun x hx t ht ↦ ?_,
    fun k hk t ht ↦ hc₀.2.2.2.mem_fsDomain (prod_mem hFS hFS) hB hα hk ht⟩
  obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp hx
  rw [hXs ξ hξ k hk] at ht
  have hi := apply_mem_codomain hef hξ
  obtain ⟨γ, hγ, hiγ, hc⟩ := hcl _ hi
  have hD₂ := prod_mem h2 hWW
  obtain ⟨-, hτf⟩ := (mem_ocaNames hD₂).mp hτ
  have hik := ZFSet.pair_mem_prod.mpr ⟨hαs hi, hk⟩
  have hv := apply_mem_codomain hτf hik
  have hvM := TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem h2)) hv
  exact (hiff hαM h2 hαs).mpr ⟨((mem_cntSubsetsIn (fsDomain_mem h2)).mp hv).2.1 ht,
    hc.2.1 _ hiγ k hk _ hvM ((pair_mem_iff_eq_apply hτf hik).mpr rfl) t ht⟩

/-- **Reflection.** In the extension by a countably bounded closed stage, the reals with index
below the stage are not `σ`-`K₁`-homogeneous. -/
theorem not_sigmaK1HomIn_stage (hα : α ∈ aleph2In M.carrier)
    (hb : CountablyBounded M.carrier α)
    (hcl : ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ OCAClosed M.carrier b τ p₁ τB γ α)
    (hbf : ZFSet.IsFunc (ocaNamesT M.carrier) (aleph2In M.carrier) b)
    (hp : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hforce : ∀ K, IsGeneric (iter₂ M hBookM hBookFunc) K → p₁ ∈ K →
      OCABounded M.carrier
        (nameValue (ZFSet.prod (aleph2In M.carrier)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τ
          (genericSet (iter₂ M hBookM hBookFunc) K))
        (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
          (genericSet (iter₂ M hBookM hBookFunc) K))
        (genericSet (iter₂ M hBookM hBookFunc) K) b)
    (hef : ZFSet.IsFunc (aleph1In M.carrier) α e)
    (hes : ∀ i ∈ α, ∃ ξ ∈ aleph1In M.carrier, apply e ξ = i)
    (hX : τX ∈ ocaNamesX M.carrier)
    (hXs : ∀ ξ ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k))
    (hp₁α : p₁ ∈ fsDomain M.carrier α)
    (hXα : ∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ t ∈ apply τX k, t ∈ fsDomain M.carrier α)
    (hBα : ∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
      ∀ t ∈ apply τB k, t ∈ fsDomain M.carrier α)
    (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα)) K) (hpK : p₁ ∈ K) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα)
    let MK := (M.extend Pα hK).carrier
    let EX := nameValue (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet Pα K)
    let B := nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
      τB (genericSet Pα K)
    ∃ xEnum ∈ MK, ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xEnum ∧
      (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
      OCABasisSymm B ∧ ¬ OCASigmaK1HomIn MK (ran xEnum) B := by
  intro Pα MK EX B
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem hW hW
  have hFS := finSeqs_mem_of_mem hW
  have hc := codeIndex_mem (M := M.carrier)
  have hαs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  have hαM := TransitiveModel.trans h2 hα
  have hαI : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα
  have h2I : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := iter₂ M hBookM hBookFunc
  have hres : restrict p₁ α = p₁ := by
    refine ZFSet.ext fun z ↦ ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ ?_⟩
    obtain ⟨γ, hγ, y, -, rfl⟩ :=
      ZFSet.mem_prod.mp (((Forcing.mem_fsDomain hαM).mp hp₁α).2.1 h)
    exact pair_mem_restrict.mpr ⟨h, hγ⟩
  obtain ⟨G, hG, hpG, hint⟩ :=
    fsIter_generic_extend M hBookM hBookFunc h2I hαI hαs hK hp (hres.symm ▸ hpK)
  have h1K : aleph1In MK = aleph1In M.carrier :=
    ccc_aleph1In_eq M Pα (fsIter_hasCCC M hBookM hBookFunc α hαI) hK
  -- names over the stage have the same value for the two filters
  have hsame {t : ZFSet.{u}} (ht : t ∈ fsDomain M.carrier α) :
      t ∈ genericSet Pα K ↔ t ∈ genericSet P₂ G := by
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset, ← hint]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, ht⟩⟩
  have hvals {D σ : ZFSet.{u}} (h : ∀ k ∈ D, ∀ t ∈ apply σ k, t ∈ fsDomain M.carrier α) :
      nameValue D σ (genericSet Pα K) = nameValue D σ (genericSet P₂ G) := by
    ext k
    rw [mem_ocaVal, mem_ocaVal]
    exact and_congr_right fun hk ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      hsame (h k hk t ht)
  obtain ⟨htot, hsymm, hbd⟩ := hforce G hG hpG
  have hBeq : B = _ := hvals hBα
  let EG := nameValue (ZFSet.prod (aleph2In M.carrier)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τ (genericSet P₂ G)
  have hEX (ξ) (hξ : ξ ∈ aleph1In M.carrier) (k)
      (hk : k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :
      ZFSet.pair ξ k ∈ EX ↔ ZFSet.pair (apply e ξ) k ∈ EG := by
    change _ ∈ nameValue _ _ (genericSet Pα K) ↔ _
    rw [hvals hXα, mem_ocaVal, mem_ocaVal, hXs ξ hξ k hk,
      and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩),
      and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hαs (apply_mem_codomain hef hξ), hk⟩)]
  have hEXM : EX ∈ MK := ocaVal_mem_extend hK (prod_mem h1 hWW)
    ((mem_ocaNames (prod_mem h1 hWW)).mp hX).1
  have hWK : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ MK := prod_mem omega_mem omega_mem
  -- the sections of `EX` are functions
  obtain ⟨xE, hx, hxf, hxs⟩ := exists_selector_of_definable (aleph1In_mem (M := MK))
    (funsIn_mem (omega_mem (M := MK)) omega_mem) (P := fun a f ↦ ∀ p ∈ MK,
      p ∈ f ↔ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ZFSet.pair a p ∈ EX) (by zfdef) fun a ha ↦ by
        have ha' := h1K ▸ ha
        have haK : a ∈ MK := trans aleph1In_mem ha
        have hf : ZFSet.sep (fun p ↦ ZFSet.pair a p ∈ EX) (ZFSet.prod ZFSet.omega ZFSet.omega) ∈
            MK := sep_mem_of_definable (by zfdef) hWK
        refine ⟨_, (mem_funsIn omega_mem omega_mem).mpr ⟨hf, ZFSet.sep_subset, fun n hn ↦ ?_⟩,
          fun p _ ↦ ZFSet.mem_sep⟩
        obtain ⟨m, hm, hin, hu⟩ := htot _ (hαs (apply_mem_codomain hef ha')) n hn
        have hp := ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
        refine ⟨m, ZFSet.mem_sep.mpr ⟨hp, (hEX a ha' _ hp).mpr hin⟩, fun m' hm' ↦ ?_⟩
        obtain ⟨hp', h⟩ := ZFSet.mem_sep.mp hm'
        exact hu m' (ZFSet.pair_mem_prod.mp hp').2 ((hEX a ha' _ hp').mp h)
  have hxi (a) (ha : a ∈ aleph1In MK) (n) (hn : n ∈ ZFSet.omega) (m) (hm : m ∈ ZFSet.omega) :
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xE a := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
    rw [hxs a ha _ (trans hWK hp), and_iff_right hp]
  refine ⟨xE, hx, hxf, fun a ha ↦ hxi a (h1K.symm ▸ ha), fun s t hst ↦ ?_, fun hσ ↦ ?_⟩
  · obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp (mem_ocaVal.mp hst).1
    rw [hBeq] at hst ⊢
    exact hsymm s hs t ht hst
  -- a tree code in the stage, its name and a real it misses
  obtain ⟨T, hT, hTs, hT₁, hcov⟩ := exists_treeCode_of_sigmaK1HomIn (ran_mem hx)
    (fun x hxr ↦ (ZFSet.pair_mem_prod.mp (hxf.1 (mem_ran.mp hxr).choose_spec)).2) hσ
  obtain ⟨r, hr, hrα, hrv⟩ := exists_ocaNames_stage hαI hαs hK hc hT hTs
  obtain ⟨β, hβ, hrβ⟩ := exists_suppIn_of_countablyBounded hα hb hr hrα
  obtain ⟨γ, hγ, hβγ, hcγ⟩ := hcl β hβ
  have hαo := isOrdinal_aleph2In.mem hα
  obtain ⟨y, hy, hry⟩ := hcγ.1 r hr (hrβ.mono ((hαo.mem hγ).isTransitive _ hβγ))
  have hTG : nameValue codeIndex r (genericSet P₂ G) = T := (hvals hrα).symm.trans hrv
  rw [hBeq] at hT₁
  obtain ⟨i, -, hib, hnc⟩ := hbd r hr (by rw [hTG]; exact hT₁)
  rw [hTG] at hnc
  have hiα : i ∈ α := hαo.isTransitive _ hy ((pair_mem_iff_eq_apply hbf hr).mp hry ▸ hib)
  obtain ⟨ξ, hξ, rfl⟩ := hes i hiα
  have hξK := h1K.symm ▸ hξ
  obtain ⟨n, hn, h⟩ := hcov (apply xE ξ)
    (mem_ran.mpr ⟨ξ, (pair_mem_iff_eq_apply hxf hξK).mpr rfl⟩)
  refine hnc ⟨n, hn, fun s hs hsE ↦ h s hs fun p hps ↦ ?_⟩
  have hpE := hsE p hps
  have hpW := (ZFSet.pair_mem_prod.mp (mem_ocaVal.mp hpE).1).2
  obtain ⟨a, ha, m, hm, rfl⟩ := ZFSet.mem_prod.mp hpW
  exact (hxi ξ hξK a ha m hm).mp ((hEX ξ hξ _ hpW).mpr hpE)

end Stage

end TopologyByExample.Forcing.OCAZFC
