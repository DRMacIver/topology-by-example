/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.Levels
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Iterations of length `ω₁` with a large continuum

* `FSFrame.short`: iterations of length `ω₁` of posets on `ω₂`.
* `FSFrame.isLevels`: in a ccc iteration of length `ω₁` each subset of a countable set of the ground
  model belongs to an earlier extension, and the earlier extensions are uniformly definable.

The count of finite partial functions is adapted from
`TopologyByExample.Forcing.Iteration.FiniteSupport`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CompactnessFails

private theorem level_mem {N : Set ZFSet.{u}} [TransitiveModel N] {A L Q F g : ZFSet.{u}}
    (hA : A ∈ N) (hL : L ∈ N) (hQ : Q ∈ N) (hF : F ∈ N) (hg : g ∈ N)
    (hP : powersetIn N A ∈ N) : ZFSet.sep (fun p ↦ ∃ β ∈ L, ∃ x ∈ powersetIn N A,
      p = ZFSet.pair β x ∧ ∃ f ∈ F, ∀ a ∈ A, a ∈ x ↔ ∃ B ∈ Q, ZFSet.pair a B ∈ f ∧
        ∃ t ∈ B, t ∈ g ∧ dom t ⊆ β) (ZFSet.prod L (powersetIn N A)) ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem hL hP)

private theorem section_mem {N : Set ZFSet.{u}} [TransitiveModel N] {A Q f g : ZFSet.{u}}
    (hA : A ∈ N) (hQ : Q ∈ N) (hf : f ∈ N) (hg : g ∈ N) :
    ZFSet.sep (fun a ↦ ∃ B ∈ Q, ZFSet.pair a B ∈ f ∧ ∃ t ∈ B, t ∈ g) A ∈ N :=
  sep_mem_of_definable (by zfdef) hA

namespace FSFrame

/-- The frame of an iteration of length `ω₁` whose iterands are posets on `ω₂`. -/
def short (M : Set ZFSet.{u}) [TransitiveModel M] : FSFrame M :=
  .allPreorders (W := aleph2In M) (L := aleph1In M) aleph2In_mem aleph1In_mem isOrdinal_aleph1In
    (omega_subset_alephNatIn 2 ZFSet.omega_zero)

instance (N : Set ZFSet.{u}) [TransitiveModel N] : (short N).AllPreorders :=
  ⟨id⟩

/-- The stages have size at most `ℵ₂`. -/
theorem hasInjectionIn_conds_short {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}}
    (hα : α ∈ insert (short M).L (short M).L) :
    HasInjectionIn M ((short M).conds α) (aleph2In M) := by
  have hs : α ⊆ aleph2In M := ((short M).stage_subset hα).trans
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hαM := (short M).stage_mem hα
  exact hasInjectionIn_finPartialFunsIn hαM aleph2In_mem aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (hasInjectionIn_of_subset hαM hs) (hasInjectionIn_refl aleph2In_mem)

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The extension by the part of the generic filter below `β`. -/
def level (G : Set ZFSet.{u}) (β : ZFSet.{u}) : Set ZFSet.{u} :=
  genericExtension M.carrier (I.conds β) (I.res G β)

theorem extend_res {G : Set ZFSet.{u}} {β : ZFSet.{u}} (hβ : β ∈ insert I.L I.L)
    (hK : IsGeneric (I.poset book hb hbf β hβ) (I.res G β)) :
    (M.extend _ hK).carrier = I.level G β := rfl

/-- The subsets of a set of the ground model which belong to the earlier extensions form a set in
the extension. -/
theorem exists_level {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) : ∃ S ∈ (M.extend _ hG).carrier, ∀ β ∈ I.L, ∀ x, x ⊆ A →
      (ZFSet.pair β x ∈ S ↔ x ∈ I.level G β) := by
  have hLi := ZFSet.mem_insert I.L I.L
  have hLM := I.L_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hi {β : ZFSet.{u}} (hβ : β ∈ I.L) := ZFSet.mem_insert_of_mem I.L hβ
  have hK {β : ZFSet.{u}} (hβ : β ∈ I.L) :
      IsGeneric (I.poset book hb hbf β (hi hβ)) (I.res G β) :=
    I.iter_generic_restrict hb hbf hLi (hi hβ) (I.stage_subset (hi hβ)) hG
  have hAN := hsub hA
  have hLN := hsub hLM
  have hPM := I.conds_mem hLM
  have hQ := powersetIn_mem hPM
  have hQN := hsub hQ
  have hNN := hsub (funsIn_mem hA hQ)
  have hgN := genericSet_mem_genericExtension _ hG.toIsFilter
  have hPA := powersetIn_mem hAN
  refine ⟨_, level_mem hAN hLN hQN hNN hgN hPA, fun β hβ x hx ↦ ?_⟩
  have hβM := trans hLM hβ
  have hmem {t : ZFSet.{u}} : t ∈ genericSet (I.poset book hb hbf I.L hLi) G ∧ dom t ⊆ β ↔
      t ∈ I.res G β := by
    rw [mem_genericSet hG.subset]
    exact ⟨fun h ↦ ⟨h.1, (I.mem_conds_iff hβM hLM (I.stage_subset (hi hβ))).mpr
      ⟨hG.subset h.1, h.2⟩⟩, fun h ↦ ⟨h.1, ((I.mem_conds_iff hβM hLM
        (I.stage_subset (hi hβ))).mp h.2).2⟩⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, β', -, x', -, he, F, hF, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hsβ : M.carrier ⊆ (M.extend _ (hK hβ)).carrier :=
      subset_genericExtension _ (hK hβ).one_mem
    have hx' : x = ZFSet.sep (fun a ↦ ∃ B ∈ powersetIn M.carrier (I.conds I.L),
        ZFSet.pair a B ∈ F ∧ ∃ t ∈ B, t ∈ genericSet (I.poset book hb hbf β (hi hβ))
          (I.res G β)) A := by
      ext a
      rw [ZFSet.mem_sep]
      refine ⟨fun ha ↦ ⟨hx ha, ?_⟩, fun ⟨ha, h'⟩ ↦ (h a ha).mpr ?_⟩
      · obtain ⟨B, hB, haB, t, ht, h1, h2⟩ := (h a (hx ha)).mp ha
        exact ⟨B, hB, haB, t, ht, (mem_genericSet (hK hβ).subset).mpr (hmem.mp ⟨h1, h2⟩)⟩
      · obtain ⟨B, hB, haB, t, ht, h1⟩ := h'
        exact ⟨B, hB, haB, t, ht, hmem.mpr ((mem_genericSet (hK hβ).subset).mp h1)⟩
    rw [hx', ← I.extend_res hb hbf (hi hβ) (hK hβ)]
    exact section_mem (hsβ hA) (hsβ hQ) (hsβ (trans (funsIn_mem hA hQ) hF))
      (genericSet_mem_genericExtension _ (hK hβ).toIsFilter)
  · intro hxβ
    have hxN : x ∈ (M.extend _ hG).carrier :=
      I.extend_subset hb hbf hLi (hi hβ) (I.stage_subset (hi hβ)) (hK hβ) hG rfl hxβ
    have hxP := (mem_powersetIn hAN).mpr ⟨hxN, hx⟩
    obtain ⟨τ, hτ, hn, rfl⟩ := hxβ
    obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (I.poset book hb hbf β (hi hβ)) hA hτ hn
    obtain ⟨hFM, hFf⟩ := (mem_funsIn hA (antichainsIn_mem _)).mp hF
    have hFn := isFunction_of_isFunc hFf
    have hFa {a : ZFSet.{u}} (ha : a ∈ A) := pair_apply_mem hFn (dom_eq_of_isFunc hFf ▸ ha)
    have hac {B : ZFSet.{u}} (hB : B ∈ antichainsIn M.carrier
        (I.poset book hb hbf β (hi hβ))) : B ∈ powersetIn M.carrier (I.conds I.L) := by
      obtain ⟨hBM, hB, -⟩ := (mem_antichainsIn _).mp hB
      exact (mem_powersetIn hPM).mpr ⟨hBM, hB.trans
        (I.conds_mono hβM hLM (I.stage_subset (hi hβ)))⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hxP⟩, β, hβ, _, hxP, rfl, F,
      (mem_funsIn hA hQ).mpr ⟨hFM, fun z hz ↦ ?_, hFf.2⟩, fun a ha ↦ (hFτ a ha _ (hK hβ)).trans
        ⟨fun ⟨t, ht, htG⟩ ↦ ⟨_, hac (apply_mem_codomain hFf ha), hFa ha, t, ht, hmem.mpr htG⟩,
          fun ⟨B, _, haB, t, ht, htG⟩ ↦ ⟨t, hFn.2 _ _ _ haB (hFa ha) ▸ ht, hmem.mp htG⟩⟩⟩
    obtain ⟨a, ha, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hac hB⟩

/-- **The earlier extensions in an iteration of length `ω₁`.** -/
theorem isLevels (hL : I.L = aleph1In M.carrier)
    (hccc : ∀ α hα, HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    IsLevels M.carrier (M.extend _ hG).carrier (I.level G) := by
  have hLi := ZFSet.mem_insert I.L I.L
  have h1 : aleph1In (M.extend _ hG).carrier = I.L :=
    (ccc_aleph1In_eq M _ (hccc _ hLi) hG).trans hL.symm
  have hLM := I.L_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hi {β : ZFSet.{u}} (hβ : β ∈ I.L) := ZFSet.mem_insert_of_mem I.L hβ
  have hK {β : ZFSet.{u}} (hβ : β ∈ I.L) :
      IsGeneric (I.poset book hb hbf β (hi hβ)) (I.res G β) :=
    I.iter_generic_restrict hb hbf hLi (hi hβ) (I.stage_subset (hi hβ)) hG
  have hres {β α : ZFSet.{u}} (hβ : β ∈ I.L) (hα : α ∈ β) :
      {p | p ∈ I.res G β ∧ p ∈ I.conds α} = I.res G α := by
    have hα' := I.L_ord.isTransitive _ hβ hα
    have hs := (I.L_ord.mem hβ).isTransitive _ hα
    ext p
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦
      ⟨⟨h.1, I.conds_mono (trans hLM hα') (trans hLM hβ) hs h.2⟩, h.2⟩⟩
  constructor <;> rw [h1]
  · exact fun β hβ ↦ (M.extend _ (hK hβ)).model
  · exact fun β hβ ↦ subset_genericExtension _ (hK hβ).one_mem
  · exact fun β hβ ↦ I.extend_subset hb hbf hLi (hi hβ) (I.stage_subset (hi hβ)) (hK hβ) hG rfl
  · intro β hβ α hα
    have hα' := I.L_ord.isTransitive _ hβ hα
    exact I.extend_subset hb hbf (hi hβ) (hi hα') ((I.L_ord.mem hβ).isTransitive _ hα) (hK hα')
      (hK hβ) (hres hβ hα)
  · intro A hA _
    obtain ⟨S, hS, h⟩ := I.exists_level hb hbf hG hA
    exact ⟨S, hS, h⟩
  · intro A hA hAc x hxN hx
    have hlim := isLimitOrdinal_aleph1In (M := M.carrier)
    have h0 : I.L ≠ ∅ := fun h ↦ ZFSet.notMem_empty ZFSet.omega (h ▸ hL ▸ omega_mem_aleph1In)
    obtain ⟨β, hβ, hK', h⟩ := I.no_new_limit (hb := hb) (hbf := hbf) hLi (hccc _ hLi) h0
      (hL ▸ hlim.2.2) omega_mem (fun _ h ↦ h) (fun K hKM hKc hKs ↦ by
        obtain ⟨γ, hγ, h⟩ := exists_bound_of_isCountableIn_aleph1 hKM (hL ▸ hKs) hKc
        exact ⟨γ, hL ▸ hγ, h⟩) hG hA hAc hxN hx
    exact ⟨β, hβ, h⟩

end FSFrame

end TopologyByExample.Forcing
