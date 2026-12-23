/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.Equiv
public import TopologyByExample.Forcing.CaptureSymmetry.Symmetry
public import TopologyByExample.Forcing.CaptureSingle.Preservation
public import TopologyByExample.Forcing.CaptureAlignLimit.Last

/-!
# Eliminating binary Souslin trees at the final cut

Provides the assembly lemmas connecting `CaptureSymmetry.SourceData` to
`CaptureFinal.Models`:

1. `source_small`: `CapturePairing.Small (sd.toSource.layout hg)` from
   `CaptureSymmetry.exists_ground_hor_pool`.
2. `hasAleph2CC_of_kappaCC` and `noNew_of_quiet`: thin adapters from
   `CaptureAlignLimit.chain_at` and `CaptureSingle.Preservation`.
3. `bridge_maps_code_eq`: `b₁` carries `L₁.code i` to `L₂.code i` via `Reflect.bridge_maps_atCut`.
4. `equiv_of_same_at_cut`: transfinite induction over cuts `i ⊆ a` proving that a lifted
   bridge along `s.Same hg hg' a` preserves generic membership in `order_i`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset

variable {M : CTM.{u}}

/-- Convert `HasKappaCC W Q (aleph2In W)` to `HasAleph2CC W Q`. -/
theorem hasAleph2CC_of_kappaCC {W : Set ZFSet.{u}} [TransitiveModel W]
    {Q : ForcingPoset W} (h : HasKappaCC W Q (aleph2In W)) : HasAleph2CC W Q := by
  intro A hA ha
  obtain ⟨δ, hδ, hi⟩ := h A hA ha
  exact hasInjectionIn_trans hA (TransitiveModel.trans aleph2In_mem hδ) aleph1In_mem hi
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)

/-- Convert `CaptureMarks.Quiet Q` to `NoNewReals.NoNew Q`. -/
theorem noNew_of_quiet {W : CTM.{u}} {Q : ForcingPoset W.carrier}
    (h : Quiet Q) : NoNewReals.NoNew Q :=
  fun _ hG _ hA _ hX hs hc ↦ (h _ hG).old _ hA _ hX hs hc

/-- Every proper horizontal cut of `sd.toSource.layout hg` has size at most `ℵ₁`,
establishing `CapturePairing.Small`. -/
theorem source_small {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    CapturePairing.Small (sd.toSource.layout hg) := by
  let N := M.extend _ hg
  have h1 : aleph1In N.carrier = aleph1In M.carrier := sd.toSource.first hg
  have h2 : aleph2In N.carrier = aleph2In M.carrier := sd.toSource.second hg
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  intro i hi hδ
  rw [h2] at hi
  obtain ⟨U, hUM, hUsz, hUp⟩ := exists_ground_hor_pool hP.ch aleph2In_mem hi
  have hPsub : ((sd.toSource.layout hg).hor hδ).P ⊆ U := hUp G hg (sd.chainAt hg) hδ
  refine ⟨((sd.toSource.layout hg).hor hδ).P, ((sd.toSource.layout hg).hor hδ).P_mem,
    subset_rfl, fun p hp ↦ ⟨p, hp, ((sd.toSource.layout hg).hor hδ).le_refl p hp⟩, ?_⟩
  rw [h1]
  exact hasInjectionIn_trans ((sd.toSource.layout hg).hor hδ).P_mem (hsub hUM)
    (hsub aleph1In_mem)
    (hasInjectionIn_of_subset ((sd.toSource.layout hg).hor hδ).P_mem hPsub)
    (let ⟨f, hf, hinj⟩ := hUsz; ⟨f, hsub hf, hinj⟩)

/-- A complete suborder of an `ℵ₂`-cc forcing is `ℵ₂`-cc. -/
theorem hasAleph2CC_of_cut {W : Set ZFSet.{u}} [TransitiveModel W]
    {P Q : ForcingPoset W} (c : Cut Q P) (h : HasAleph2CC W P) : HasAleph2CC W Q :=
  fun A hA ⟨hsub, hanti⟩ ↦ h A hA ⟨fun _ hx ↦ c.sub (hsub hx),
    fun _ hx y hy hne hc ↦ hanti _ hx y hy hne ((c.compat (hsub hx) (hsub hy)).mp hc)⟩

/-- Helper: `L₁.world hH₁ = L₂.world hH₂` when `N₁ = N₂` and `L₁.hor hi₁ = L₂.hor hi₂`. -/
theorem world_eq_of_hor_eq {N₁ N₂ : CTM.{u}} (hN : N₁ = N₂)
    {L₁ : Layout N₁} {L₂ : Layout N₂} {i : ZFSet.{u}}
    (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    (hhor : record (L₁.hor hi₁) = record (L₂.hor hi₂))
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H) :
    (L₁.world hH₁).carrier = (L₂.world hH₂).carrier := by
  subst hN
  have he : L₁.hor hi₁ = L₂.hor hi₂ := record_inj hhor
  change genericExtension N₁.carrier (L₁.hor hi₁).P H =
    genericExtension N₁.carrier (L₂.hor hi₂).P H
  rw [he]

/-- Helper: a `Bridge` lifted along a cut `hi` agrees with the bridge lifted along any
earlier cut `hj` on `hullGen (L.hor hj) K₁ (part (L.hor hj) H)`. -/
theorem lift_bridge_cut_agree {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂}
    (b₁ : Bridge N₁.carrier N₂.carrier θ K₁)
    {j i : ZFSet.{u}} (hj₁ : j ∈ L₁.δ) (hi₁ : i ∈ L₁.δ) (hs : j ⊆ i)
    (hj₂ : j ∈ L₂.δ) (hi₂ : i ∈ L₂.δ)
    (hhor_j : record (L₁.hor hj₁) = record (L₂.hor hj₂))
    (hhor_i : record (L₁.hor hi₁) = record (L₂.hor hi₂))
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    (hjP : (L₁.hor hj₁).P ∈ K₁) (hmap_jP : b₁.map (L₁.hor hj₁).P = (L₂.hor hj₂).P)
    {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ (hullGen (L₁.hor hi₁) K₁ H)}
    {b_j : Bridge W₁ W₂ θ (hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H))}
    (hb_i : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hb_j : ∀ τ ∈ K₁, IsName (L₁.hor hj₁).P τ →
      b_j.map (val (part (L₁.hor hj₁) H) τ) = val (part (L₂.hor hj₂) H) (b₁.map τ))
    {x : ZFSet.{u}} (hx : x ∈ hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H)) :
    x ∈ hullGen (L₁.hor hi₁) K₁ H ∧ b_i.map x = b_j.map x := by
  obtain ⟨τ, hτK, hτN, rfl⟩ := mem_hullGen.mp hx
  have h1 := CaptureStages.lift (L₁.cut hj₁ hi₁ hs) hτN (G := H)
  have hτNi : IsName (L₁.hor hi₁).P τ := h1.1
  have hτv : val (part (L₁.hor hj₁) H) τ = val H τ := h1.2
  have hbτN : IsName (L₂.hor hj₂).P (b₁.map τ) := hmap_jP ▸ b₁.name hjP hτK hτN
  have hbτv : val (part (L₂.hor hj₂) H) (b₁.map τ) = val H (b₁.map τ) :=
    (CaptureStages.lift (L₂.cut hj₂ hi₂ hs) hbτN (G := H)).2
  have _ := hhor_j; have _ := hhor_i
  exact ⟨mem_hullGen.mpr ⟨τ, hτK, hτNi, hτv.symm⟩, by
    rw [hτv, hb_i τ hτK hτNi, ← hbτv, ← hb_j τ hτK hτN, hτv]⟩

/-- Helper: `L.hor hi` has `Fits (L.hor hi) θ` once `(L.hor hi).P`, `(L.hor hi).le`, and
`powersetIn N (L.hor hi).P` lie in `space N θ`. -/
theorem fits_of_mem_space {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    (hθ : Size V θ) (P : ForcingPoset V)
    (hPP : P.P ∈ space V θ) (hPL : P.le ∈ space V θ)
    (hPpow : powersetIn V P.P ∈ space V θ) : Fits P θ :=
  ⟨hθ, hPP, hPL, hPpow⟩

/-- Helper: `val H (L.code i)` is fixed in `K_i` once `b₁.map (L₁.code i) = L₂.code i`
and `record (L₁.order hH₁) = record (L₂.order hH₂)`. -/
theorem bridge_fix_order_record {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂}
    (b₁ : Bridge N₁.carrier N₂.carrier θ K₁)
    {i : ZFSet.{u}} (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    {b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ (hullGen (L₁.hor hi₁) K₁ H)}
    (hb_i : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hcodeK : L₁.code i ∈ K₁)
    (hmap_code : b₁.map (L₁.code i) = L₂.code i)
    (hord_eq : record (L₁.order hH₁) = record (L₂.order hH₂)) :
    record (L₁.order hH₁) ∈ hullGen (L₁.hor hi₁) K₁ H ∧
      b_i.map (record (L₁.order hH₁)) = record (L₁.order hH₁) := by
  have hcodeN : IsName (L₁.hor hi₁).P (L₁.code i) := (L₁.name hi₁).isName
  have hv₁ : val H (L₁.code i) = record (L₁.order hH₁) := (L₁.live hH₁).code
  have hv₂ : val H (L₂.code i) = record (L₂.order hH₂) := (L₂.live hH₂).code
  refine ⟨mem_hullGen.mpr ⟨L₁.code i, hcodeK, hcodeN, hv₁⟩, ?_⟩
  rw [← hv₁, hb_i (L₁.code i) hcodeK hcodeN, hmap_code, hv₂, ← hord_eq, hv₁]

/-- Helper: under `s.Same hg hg' a`, for every `i ∈ a` in `K₁`, `b₁` fixes `record (L₁.hor hi)`
and `record (L₁.pat hi)`, and hence fixes their components and all `Simple` members in `K₁`. -/
theorem bridge_fix_hor_pat {R : ForcingPoset M.carrier} (s : Source M R)
    {G G' : Set ZFSet.{u}} (hg : IsGeneric R G) (hg' : IsGeneric R G')
    {θ K₁ a : ZFSet.{u}} (hsame : s.Same hg hg' a)
    (b₁ : Bridge (M.extend R hg).carrier (M.extend R hg').carrier θ K₁)
    (hEK : (s.layout hg).E ∈ K₁) (hTK : (s.layout hg).T ∈ K₁)
    (hmapE : b₁.map (s.layout hg).E = (s.layout hg').E)
    (hmapT : b₁.map (s.layout hg).T = (s.layout hg').T)
    {i : ZFSet.{u}} (hia : i ∈ a) (ha : a ∈ aleph2In M.carrier)
    (hiK : i ∈ K₁) :
    let hi₁ := s.index hg (isOrdinal_aleph2In.mem_trans hia ha)
    let hi₂ := s.index hg' (isOrdinal_aleph2In.mem_trans hia ha)
    let L₁ := s.layout hg
    let L₂ := s.layout hg'
    record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧
    record (L₁.pat hi₁) = record (L₂.pat hi₂) ∧
    (L₁.hor hi₁).P ∈ K₁ ∧ (L₁.hor hi₁).le ∈ K₁ ∧ (L₁.hor hi₁).one ∈ K₁ ∧
    b₁.map (L₁.hor hi₁).P = (L₂.hor hi₂).P ∧
    b₁.map (L₁.hor hi₁).le = (L₂.hor hi₂).le ∧
    b₁.map (L₁.hor hi₁).one = (L₂.hor hi₂).one ∧
    (L₁.pat hi₁).P ∈ K₁ ∧ (L₁.pat hi₁).le ∈ K₁ ∧ (L₁.pat hi₁).one ∈ K₁ ∧
    b₁.map (L₁.pat hi₁).P = (L₂.pat hi₂).P ∧
    b₁.map (L₁.pat hi₁).le = (L₂.pat hi₂).le ∧
    b₁.map (L₁.pat hi₁).one = (L₂.pat hi₂).one ∧
    (∀ p ∈ (L₁.hor hi₁).P, p ∈ K₁ → b₁.map p = p) ∧
    (∀ t ∈ (L₁.pat hi₁).P, t ∈ K₁ → b₁.map t = t) := by
  intro hi₁ hi₂ L₁ L₂
  have hiκ : i ∈ aleph2In M.carrier := isOrdinal_aleph2In.mem_trans hia ha
  have hmapi : b₁.map i = i := b₁.ordinal hiK (s.second hg ▸ hiκ)
  have ⟨hhr, hpr⟩ := hsame.records i ((isOrdinal_aleph2In.mem ha).subset_of_mem hia) hi₁ hi₂
  have hhrK : record (L₁.hor hi₁) ∈ K₁ := by
    rw [← L₁.read hi₁]; exact b₁.source.lookup hEK hiK
  have hprK : record (L₁.pat hi₁) ∈ K₁ := by
    rw [← L₁.tail hi₁]; exact b₁.source.lookup hTK hiK
  have hmhr : b₁.map (record (L₁.hor hi₁)) = record (L₂.hor hi₂) := by
    rw [← L₁.read hi₁, ← L₂.read hi₂, b₁.lookup hEK hiK, hmapE, hmapi]
  have hmpr : b₁.map (record (L₁.pat hi₁)) = record (L₂.pat hi₂) := by
    rw [← L₁.tail hi₁, ← L₂.tail hi₂, b₁.lookup hTK hiK, hmapT, hmapi]
  obtain ⟨hHP, hHL⟩ := b₁.source.unpair hhrK
  obtain ⟨hHLe, hH1⟩ := b₁.source.unpair hHL
  have hmh := hmhr
  rw [record, triple, b₁.pair hHP hHL, b₁.pair hHLe hH1] at hmh
  simp only [record, triple, ZFSet.pair_inj] at hmh
  obtain ⟨hPP, hPL⟩ := b₁.source.unpair hprK
  obtain ⟨hPLe, hP1⟩ := b₁.source.unpair hPL
  have hmp := hmpr
  rw [record, triple, b₁.pair hPP hPL, b₁.pair hPLe hP1] at hmp
  simp only [record, triple, ZFSet.pair_inj] at hmp
  exact ⟨hhr, hpr, hHP, hHLe, hH1, hmh.1, hmh.2.1, hmh.2.2,
    hPP, hPLe, hP1, hmp.1, hmp.2.1, hmp.2.2,
    fun p hp hpK ↦ b₁.simple hpK (s.real hg i hiκ hi₁ p hp),
    fun t ht htK ↦ b₁.simple htK (s.pattern hg i hiκ hi₁ t ht)⟩

/-- `hullGen P K G` equals `CaptureMixed.genericSubmodel P K G`. -/
theorem hullGen_eq_genericSubmodel {V : CTM.{u}} (P : ForcingPoset V.carrier)
    (K : ZFSet.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    hullGen P K G = genericSubmodel P K G := by
  ext x
  rw [mem_hullGen, mem_genericSubmodel_iff P hG.one_mem]

/-- Helper: `b₁.map` preserves `Fits` on a forcing poset when `P.P, P.le ∈ K` and `b₁` maps
`P.P` to `Q.P`, `P.le` to `Q.le`. -/
private theorem bridge_lift_hor {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂}
    (b₁ : Bridge N₁.carrier N₂.carrier θ K₁)
    {i : ZFSet.{u}} (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    (hhor_eq : record (L₁.hor hi₁) = record (L₂.hor hi₂))
    (hP_cc : HasAleph2CC N₁.carrier (L₁.hor hi₁))
    (hP_pres1 : ∀ H (hH : IsGeneric (L₁.hor hi₁) H),
      aleph1In (L₁.world hH).carrier = aleph1In N₁.carrier)
    (hP_pres1' : ∀ H (hH : IsGeneric (L₂.hor hi₂) H),
      aleph1In (L₂.world hH).carrier = aleph1In N₂.carrier)
    (hfits₁ : Fits (L₁.hor hi₁) θ) (hfits₂ : Fits (L₂.hor hi₂) θ)
    (hHP : (L₁.hor hi₁).P ∈ K₁) (hHL : (L₁.hor hi₁).le ∈ K₁) (hH1 : (L₁.hor hi₁).one ∈ K₁)
    (hmHP : b₁.map (L₁.hor hi₁).P = (L₂.hor hi₂).P)
    (hmHL : b₁.map (L₁.hor hi₁).le = (L₂.hor hi₂).le)
    (hmH1 : b₁.map (L₁.hor hi₁).one = (L₂.hor hi₂).one)
    (hfix : ∀ p ∈ (L₁.hor hi₁).P, p ∈ K₁ → b₁.map p = p)
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H) :
    ∃ b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
        (hullGen (L₁.hor hi₁) K₁ H),
      (∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ)) ∧
      (∀ x ∈ K₁, b_i.map x = b₁.map x) := by
  have _ := hhor_eq
  exact lift_bridge b₁ hfits₁ hHP hHL hH1 hP_cc hfits₂ hmHP hmHL hmH1 hH₁ hH₂
    (fun p hp hpK ↦ by rw [hfix p hp hpK])
    (hP_pres1 H hH₁) (hP_pres1' H hH₂)

/-- Helper: `HasCCC` implies `HasAleph2CC`. -/
private theorem hasAleph2CC_of_hasCCC {W : Set ZFSet.{u}} [TransitiveModel W]
    {Q : ForcingPoset W} (h : HasCCC W Q) : HasAleph2CC W Q := fun A hA ha ↦
  hasInjectionIn_trans hA omega_mem aleph1In_mem (h A hA ha)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- Helper: `Layout.order` at a cut `i` is `ℵ₂`-cc. -/
theorem layout_order_aleph2CC {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hG : (sd.toSource.layout hg).Guided X₁)
    {i : ZFSet.{u}} (hi : i ∈ (sd.toSource.layout hg).δ)
    (hia : i ⊆ aleph2In (M.extend _ hg).carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric ((sd.toSource.layout hg).hor hi) H) :
    HasAleph2CC ((sd.toSource.layout hg).world hH).carrier
      ((sd.toSource.layout hg).order hH) := by
  let N := M.extend _ hg
  have hchN : CHIn N.carrier := symPrep_ch hP.ch aleph2In_mem hg
  have hκδ : aleph2In N.carrier ∈ (sd.toSource.layout hg).δ := by
    rw [sd.toSource.second hg]; exact sd.toSource.last hg
  have hcc := CaptureAlignLimit.chain_at hG hchN hκδ (source_small sd hg)
    (fun _ hj _ ↦ hG.preserved hj) hia hH
  have hhor_ccc : HasCCC N.carrier ((sd.toSource.layout hg).hor hi) :=
    (sd.chainAt hg).hor_ccc hi
  have h1 := ccc_preserves_aleph1 ((sd.toSource.layout hg).hor hi) hhor_ccc hH
  have hKcc : HasKappaCC N.carrier ((sd.toSource.layout hg).hor hi) (aleph2In N.carrier) :=
    fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hasAleph2CC_of_hasCCC hhor_ccc A hA ha⟩
  obtain ⟨h2reg, hW2⟩ := isRegularCardinalIn_cardSuccIn (M := N.carrier)
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h2card : IsCardinalIn ((sd.toSource.layout hg).world hH).carrier (aleph2In N.carrier) :=
    hasKappaCC_preserves_cardinals_ge N ((sd.toSource.layout hg).hor hi) aleph2In_mem
      h2reg hW2 hKcc hH aleph2In_mem isCardinalIn_aleph2In (fun _ h ↦ h)
  have h2_eq : aleph2In ((sd.toSource.layout hg).world hH).carrier = aleph2In N.carrier := by
    have hsub := subset_genericExtension ((sd.toSource.layout hg).hor hi) hH.one_mem
    change cardSuccIn _ _ = cardSuccIn _ _
    rw [h1]
    rcases h2card.1.mem_trichotomous
        (isCardinalIn_cardSuccIn (M := ((sd.toSource.layout hg).world hH).carrier)
          (hsub aleph1In_mem)).1 with hlt | heq | hgt
    · exact (h2card.2 _ (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In)
        (hasInjectionIn_of_mem_cardSuccIn (hsub aleph1In_mem) hlt)).elim
    · exact heq.symm
    · obtain ⟨f, hf, hi'⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hgt
      exact (not_hasInjectionIn_cardSuccIn (M := ((sd.toSource.layout hg).world hH).carrier)
        (hsub aleph1In_mem) ⟨f, hsub hf, hi'⟩).elim
  exact hasAleph2CC_of_kappaCC (h2_eq.symm ▸ hcc)

/-- `Pane` analogue of `CaptureMixed.old_values`: an `ℵ₂`-cc extension adds no new elements
of any set in the earlier generic hull. -/
theorem pane_old_values {N : CTM.{u}} {P Q : ForcingPoset N.carrier} {θ K : ZFSet.{u}}
    (c : Cut P Q) (h₀ : Pane N.carrier θ K) (hQ : Fits Q θ)
    (hQP : Q.P ∈ K) (hQL : Q.le ∈ K) (_hQ1 : Q.one ∈ K)
    (hQcc : HasAleph2CC N.carrier Q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    {A x : ZFSet.{u}}
    (hA : A ∈ hullGen P K (part P G)) (hx : x ∈ hullGen Q K G) (hxa : x ∈ A) :
    x ∈ hullGen P K (part P G) := by
  obtain ⟨a, haK, haN, rfl⟩ := mem_hullGen.mp hA
  obtain ⟨haNQ, haV⟩ := CaptureStages.lift c haN (G := G)
  obtain ⟨τ, hτK, hτN, rfl⟩ := mem_hullGen.mp hx
  have hmem : val G τ ∈ val G a := haV ▸ hxa
  have hdomK : dom a ∈ K := by
    have hdm : dom a ∈ space N.carrier θ := by
      have hs {x : ZFSet.{u}} (hx : x ∈ space N.carrier θ) :=
        sUnion_mem_heredCardLtIn h₀.mem h₀.regular h₀.omega hx
      have haH := h₀.member haK
      exact h₀.subset (dom_mem (h₀.inside haK)) (hs (hs haH)) fun z hz ↦ by
        obtain ⟨p, hp⟩ := mem_dom.mp hz
        exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hp,
          ZFSet.mem_pair.mpr (.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
    have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ZFSet.pair z p ∈ ρ 2) ∧
        (∀ pr ∈ ρ 2, ∃ z p, pr = ZFSet.pair z p ∧ z ∈ ρ 0) :=
      ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 4))).and
        (PureDelta0.ball 2 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 3)))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
    obtain ⟨d, hdK, hde⟩ := h₀.find hpd [Q.P, a] (by simp [hQP, haK])
      (P := fun d ↦ d = dom a)
      (fun d _ ↦ by
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [mem_dom]; constructor
          · intro hz; obtain ⟨p, _, hp⟩ := h1 z hz; exact ⟨p, hp⟩
          · rintro ⟨p, hp⟩
            obtain ⟨z', p', he, hzd⟩ := h2 (ZFSet.pair z p) hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hzd
        · rintro rfl
          exact ⟨fun z hz ↦ by
              obtain ⟨p, hp⟩ := mem_dom.mp hz
              obtain ⟨z', p', he, hpQ, -⟩ := isName_iff.mp haNQ _ hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              exact ⟨p, hpQ, hp⟩,
            fun pr hpr ↦ by
              obtain ⟨z, p, rfl, -, -⟩ := isName_iff.mp haNQ _ hpr
              exact ⟨z, p, rfl, mem_dom.mpr ⟨p, hpr⟩⟩⟩)
      ⟨dom a, hdm, rfl⟩
    exact hde ▸ hdK
  -- Express `∃ σ ∈ dom a, ForcesEq Q q τ σ` via `CaptureHull.equality`.
  obtain ⟨ψEq, hψEq⟩ := CaptureHull.equality.{u}
  obtain ⟨ψNMem, hψNMem⟩ := CaptureHull.formula (.not (.mem 0 1))
  let shEq : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | _ => 0
  let shNM : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 3 | _ => 5
  have hD₀_def {q : ZFSet.{u}} (hqH : q ∈ space N.carrier θ) :
      ((∃ σ ∈ dom a, ForcesEq Q q τ σ) ∨
        ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a)) ↔
      Realize (space N.carrier θ)
        ((ZFFormula.ex ((ZFFormula.mem 0 5).and (ψEq.reindex shEq))).or
          (ψNMem.reindex shNM))
        (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) := by
    simp only [realize_or, realize_ex, realize_and, realize_mem, realize_reindex,
      envCons_zero, envCons_succ, envOfList]
    refine or_congr ?_ ?_
    · refine exists_congr fun σ ↦ ?_
      constructor
      · rintro ⟨hσ, hF⟩
        have hσH := h₀.down (h₀.member hdomK) hσ
        refine ⟨hσH, hσ, ?_⟩
        exact (hψEq Q hQ (envCons σ (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) ∘ shEq)
          (fun i ↦ by
            rcases i with _ | _ | _ | _ | _
            exacts [hQ.points, hQ.order, hqH, h₀.member hτK, hσH]) rfl rfl).mpr hF
      · rintro ⟨hσH, hσ, hR⟩
        refine ⟨hσ, ?_⟩
        exact (hψEq Q hQ (envCons σ (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) ∘ shEq)
          (fun i ↦ by
            rcases i with _ | _ | _ | _ | _
            exacts [hQ.points, hQ.order, hqH, h₀.member hτK, hσH]) rfl rfl).mp hR
    · have h1 := hψNMem Q hQ hqH (ρ := fun | 0 => τ | _ => a)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])
      have hcomp : envCons q (envOfList [Q.P, Q.le, τ, dom a, a]) ∘ shNM =
          args Q q (fun | 0 => τ | _ => a) := funext fun i ↦ by
        rcases i with _ | _ | _ | _ | _ <;> rfl
      rw [hcomp]; exact h1.symm
  let D₀ := ZFSet.sep (fun q ↦
    (∃ σ ∈ dom a, ForcesEq Q q τ σ) ∨
    ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a)) Q.P
  have hD₀m : D₀ ∈ N.carrier := by
    have h1 : Definable1 N.carrier fun q ↦ ∃ σ ∈ dom a, ForcesEq Q q τ σ := by
      have hfm := definable3_forcesEq Q
      have hτM := h₀.inside hτK; have hdM := h₀.inside hdomK
      zfdef [hfm]
    have h2 : Definable1 N.carrier fun q ↦
        ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a) :=
      definable1_forcesInHTheta Q hQ.mem (.not (.mem 0 1))
        (fun i ↦ by cases i <;> [exact h₀.inside hτK; exact h₀.inside haK])
    exact sep_mem_of_definable ((h1.or h2).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  have hD₀K : D₀ ∈ K :=
    elemSubmodel_sep_mem h₀.elem (heredCardLtIn_isTransitive hQ.mem hQ.regular.1)
      (h₀.listed (l := [Q.P, Q.le, τ, dom a, a]) fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl
        exacts [hQP, hQL, hτK, hdomK, haK]) hQP
      (h₀.subset hD₀m (h₀.member hQP) ZFSet.sep_subset) ZFSet.sep_subset fun q hqP ↦
        ZFSet.mem_sep.trans ((and_iff_right hqP).trans (hD₀_def (h₀.down (h₀.member hQP) hqP)))
  have hD₀d : Q.IsDense D₀ := fun u huP ↦ by
    obtain ⟨G', hG', huG'⟩ := exists_generic N Q huP
    by_cases hm : val G' τ ∈ val G' a
    · obtain ⟨σ, q, hσa, -, hval⟩ := mem_val.mp hm
      have hσd : σ ∈ dom a := mem_dom.mpr ⟨q, hσa⟩
      have hσN : IsName Q.P σ :=
        (CaptureStages.lift c (CaptureMixed.component haN σ hσd) (G := G')).1
      obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG' (.eq 0 1) (ρ := fun | 0 => τ | _ => σ)
        (fun i ↦ by cases i <;> [exact h₀.inside hτK; exact memT' (dom_mem (h₀.inside haK)) hσd])
        (fun i ↦ by cases i <;> [exact hτN; exact hσN])).mp
          (show val G' τ = val G' σ from hval.symm)
      obtain ⟨w, hwG', hwr, hwu⟩ := hG'.directed hrG' huG'
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hG'.subset hwG', .inl ⟨σ, hσd, hrF.mono hwr⟩⟩, hwu⟩
    · obtain ⟨r, hrG', hrF⟩ := (truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power
        hG' (.not (.mem 0 1)) (ρ := fun | 0 => τ | _ => a)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])
        (fun i ↦ by cases i <;> [exact hτN; exact haNQ])).mp hm
      obtain ⟨w, hwG', hwr, hwu⟩ := hG'.directed hrG' huG'
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hG'.subset hwG', .inr (hrF.mono hwr)⟩, hwu⟩
  obtain ⟨q, hqG, hqD₀, hqK⟩ := meets_dense_in_pane h₀ hQP hQL hQcc hG hD₀K ZFSet.sep_subset hD₀d
  rcases (ZFSet.mem_sep.mp hqD₀).2 with hwit | hnot
  · let shW : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0
    have hsat : ∃ σ ∈ space N.carrier θ,
        Realize (space N.carrier θ) ((ZFFormula.mem 0 5).and (ψEq.reindex shW))
          (envCons σ (envOfList [Q.P, Q.le, q, τ, dom a])) := by
      obtain ⟨σ, hσd, hF⟩ := hwit
      have hσH := h₀.down (h₀.member hdomK) hσd
      refine ⟨σ, hσH, hσd, ?_⟩
      exact (realize_reindex _ _ _ _).mpr ((hψEq Q hQ
        (envCons σ (envOfList [Q.P, Q.le, q, τ, dom a]) ∘ shW)
        (fun i ↦ by
          rcases i with _ | _ | _ | _ | _
          exacts [hQ.points, hQ.order, h₀.member hqK, h₀.member hτK, hσH]) rfl rfl).mpr hF)
    obtain ⟨σ, hσK, hσd, hσR⟩ := elemSubmodel_witness h₀.elem
      (h₀.listed (by simp [hQP, hQL, hqK, hτK, hdomK])) hsat
    have hσF : ForcesEq Q q τ σ :=
      (hψEq Q hQ (envCons σ (envOfList [Q.P, Q.le, q, τ, dom a]) ∘ shW)
        (fun i ↦ by
          rcases i with _ | _ | _ | _ | _
          exacts [hQ.points, hQ.order, h₀.member hqK, h₀.member hτK,
            h₀.member hσK]) rfl rfl).mp ((realize_reindex _ _ _ _).mp hσR)
    have hσN : IsName P.P σ := CaptureMixed.component haN σ hσd
    have hσL := CaptureStages.lift c hσN (G := G)
    have heq := (truth_lemma hG (.eq 0 1) (ρ := fun | 0 => τ | _ => σ)
      (fun i ↦ by cases i <;> [exact h₀.inside hτK; exact h₀.inside hσK])
      (fun i ↦ by cases i <;> [exact hτN; exact hσL.1])).mpr ⟨q, hqG, hσF⟩
    exact mem_hullGen.mpr ⟨σ, hσK, hσN, hσL.2.trans heq.symm⟩
  · exfalso
    exact ((truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power hG (.not (.mem 0 1))
      (ρ := fun | 0 => τ | _ => a)
      (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])
      (fun i ↦ by cases i <;> [exact hτN; exact haNQ])).mpr ⟨q, hqG, hnot⟩) hmem

/-- Transport a `Bridge` along equal right-hand carrier sets without changing `map`. -/
def bridgeCastRight {V W W' : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] [TransitiveModel W'] {θ K : ZFSet.{u}}
    (h : W = W') (b : Bridge V W θ K) : Bridge V W' θ K where
  source := b.source
  target := h ▸ b.target
  map := b.map
  image := fun hx ↦ by subst h; exact b.image hx
  transfer := fun φ ρ hρ ↦ by subst h; exact b.transfer φ ρ hρ
  first := by subst h; exact b.first
  first_fix := b.first_fix
  fixed := b.fixed

/-- `Pane` analogue of `Layout.Context.earlier`: at a long limit, every condition in
`(L.order hH).P ∩ K` belongs to `(L.old hH hj).P` for some `j ∈ i ∩ K`. -/
theorem pane_earlier {N : CTM.{u}} {L : Layout N} {θ K i p : ZFSet.{u}}
    {hi : i ∈ L.δ} {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hi) H)
    (h₀ : Pane (L.world hH).carrier θ K)
    (hl : CaptureStages.Limit i) (hn : ¬ CaptureStages.Short (L.world hH).carrier i)
    (hiK : i ∈ K) (hprevK : val H (L.previousNames i) ∈ K)
    (hp : p ∈ (L.order hH).P) (hpK : p ∈ K) :
    ∃ j ∈ K, ∃ hj : j ∈ i,
      p ∈ (L.old hH (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)).P := by
  obtain ⟨j₀, hj₀, hmem₀⟩ := L.direct hH hl hn hp
  have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ∈ ρ 1 ∧ ∃ r ∈ ran (ρ 2), ZFSet.pair (ρ 0) r ∈ ρ 2 ∧
        ∃ P' L' o', r = ZFSet.pair P' (ZFSet.pair L' o') ∧ ρ 3 ∈ P' :=
    (PureDelta0.mem 0 1).and
      ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 8 3))))).of_iff fun ρ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨P', y, h1, L', o', h2, hm⟩ ↦ ⟨P', L', o', h2 ▸ h1, hm⟩,
             fun ⟨P', L', o', h, hm⟩ ↦ ⟨P', ZFSet.pair L' o', h, L', o', rfl, hm⟩⟩)
  have hprev_eq {j : ZFSet.{u}} (hj : j ∈ i) :
      ZFSet.pair j (record (L.old hH (L.ord.mem_trans hj hi)
        ((L.ord.mem hi).subset_of_mem hj))) ∈ val H (L.previousNames i) := by
    have h1 := (L.previous_value (L.empty hH) hj).trans
      (L.old_live hH (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)).code
    have h2 : apply (val H (L.previousNames i)) j =
        record (L.old hH (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)) := h1
    have hdom : j ∈ dom (val H (L.previousNames i)) := by
      rw [Layout.previousNames, mem_dom]
      refine ⟨val H (L.code j), ?_⟩
      exact (mem_values (L.empty hH)).mpr ⟨j, hj, by rw [table_apply _ _ _ hj]⟩
    have hfn : IsFunction (val H (L.previousNames i)) := by
      refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
      · obtain ⟨k, -, rfl⟩ := (mem_values (L.empty hH)).mp hz; exact ⟨k, _, rfl⟩
      · obtain ⟨k₁, -, e₁⟩ := (mem_values (L.empty hH)).mp h₁
        obtain ⟨k₂, -, e₂⟩ := (mem_values (L.empty hH)).mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
        obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp e₂
        rw [he]
    rw [← h2]
    exact pair_apply_mem hfn hdom
  have hmem_wit : ∃ j ∈ space (L.world hH).carrier θ,
      j ∈ i ∧ ∃ r ∈ ran (val H (L.previousNames i)),
        ZFSet.pair j r ∈ val H (L.previousNames i) ∧
        ∃ P' L' o', r = ZFSet.pair P' (ZFSet.pair L' o') ∧ p ∈ P' :=
    ⟨j₀, h₀.down (h₀.member hiK) hj₀, hj₀,
      record (L.old hH (L.ord.mem_trans hj₀ hi) ((L.ord.mem hi).subset_of_mem hj₀)),
      mem_ran.mpr ⟨j₀, hprev_eq hj₀⟩, hprev_eq hj₀, _, _, _, rfl, hmem₀⟩
  obtain ⟨j, hjK, hj, r, -, hjr, P', L', o', rfl, hpP'⟩ :=
    h₀.find hpd [i, val H (L.previousNames i), p]
      (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl
        exacts [hiK, hprevK, hpK])
      (P := fun j ↦ j ∈ i ∧ ∃ r ∈ ran (val H (L.previousNames i)),
        ZFSet.pair j r ∈ val H (L.previousNames i) ∧
        ∃ P' L' o', r = ZFSet.pair P' (ZFSet.pair L' o') ∧ p ∈ P')
      (fun _ _ ↦ Iff.rfl) hmem_wit
  have hfn : IsFunction (val H (L.previousNames i)) :=
    ⟨fun z hz ↦ by obtain ⟨k, -, rfl⟩ := (mem_values (L.empty hH)).mp hz; exact ⟨k, _, rfl⟩,
     fun a b₁ b₂ h₁ h₂ ↦ by
       obtain ⟨k₁, -, e₁⟩ := (mem_values (L.empty hH)).mp h₁
       obtain ⟨k₂, -, e₂⟩ := (mem_values (L.empty hH)).mp h₂
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
       obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp e₂; rw [he]⟩
  have heq_r : ZFSet.pair P' (ZFSet.pair L' o') =
      record (L.old hH (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)) :=
    hfn.2 j _ _ hjr (hprev_eq hj)
  exact ⟨j, hjK, hj, (ZFSet.pair_inj.mp heq_r).1 ▸ hpP'⟩

/-- If `Short W i` and `i ∈ K`, there is a cofinal sequence `f : ℕ → i ∩ K`. -/
theorem short_cofinal_in_pane {W : Set ZFSet.{u}} [TransitiveModel W] {θ K i : ZFSet.{u}}
    (h₀ : Pane W θ K) (_hio : i.IsOrdinal) (hi0 : ∅ ∈ i)
    (hs : CaptureStages.Short W i) (hiK : i ∈ K) :
    ∃ f : ℕ → ZFSet.{u}, (∀ n, f n ∈ i ∧ f n ∈ K) ∧ ∀ j ∈ i, ∃ n, j ∈ f n := by
  obtain ⟨X, hXW, hXi, hXcnt, hiU⟩ := hs
  obtain ⟨x₀, hx₀⟩ : ∃ x, x ∈ X := by
    rcases ZFSet.eq_empty_or_nonempty X with rfl | hne
    · rw [show (∅ : ZFSet.{u}).sUnion = ∅ by ext x; simp] at hiU
      exact (ZFSet.notMem_empty ∅ (hiU ▸ hi0)).elim
    · exact hne
  obtain ⟨φ, hφW, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hXW omega_mem hx₀ hXcnt
  have hφ_sub : φ ⊆ ZFSet.prod ZFSet.omega i := fun z hz ↦ by
    obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hφs.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hXi hx⟩
  have hφH : φ ∈ space W θ := h₀.subset hφW
    (h₀.toSize.prod (h₀.member (h₀.all omega_mem_aleph1In)) (h₀.member hiK)) hφ_sub
  have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
      ∀ j ∈ ρ 2, ∃ m ∈ ρ 1, ∃ x ∈ ρ 2, ZFSet.pair m x ∈ ρ 0 ∧ j ∈ x :=
    (PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.bex 4
      ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 2 0)))))
  have hωK : ZFSet.omega.{u} ∈ K := h₀.all omega_mem_aleph1In
  obtain ⟨g, hgK, hgfn, hgcof⟩ := h₀.find hpd [ZFSet.omega, i] (by simp [hωK, hiK])
    (P := fun g ↦ ZFSet.IsFunc ZFSet.omega i g ∧
      ∀ j ∈ i, ∃ m ∈ ZFSet.omega, ∃ x ∈ i, ZFSet.pair m x ∈ g ∧ j ∈ x)
    (fun _ _ ↦ Iff.rfl)
    ⟨φ, hφH,
      ⟨hφ_sub, hφs.1.2⟩,
      fun j hj ↦ by
        obtain ⟨x, hxX, hjx⟩ := ZFSet.mem_sUnion.mp (hiU ▸ hj)
        obtain ⟨m, hm, hmx⟩ := hφs.2 x hxX
        exact ⟨m, hm, x, hXi hxX, hmx, hjx⟩⟩
  refine ⟨fun n ↦ apply g (zfNat n), fun n ↦
    ⟨apply_mem_codomain hgfn (zfNat_mem_omega n),
     h₀.lookup hgK (h₀.all (omega_subset_aleph1In (zfNat_mem_omega n)))⟩,
    fun j hj ↦ ?_⟩
  obtain ⟨m, hm, x, -, hmx, hjx⟩ := hgcof j hj
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  have hx : apply g (zfNat n) = x := apply_eq_of_mem (isFunction_of_isFunc hgfn) hmx
  exact ⟨n, by change j ∈ apply g (zfNat n); rwa [hx]⟩

/-- Helper: `aleph2In` preservation under an `ℵ₂`-cc forcing that preserves `aleph1In`. -/
theorem aleph2In_eq_of_aleph2CC {W : CTM.{u}} (Q : ForcingPoset W.carrier)
    (hcc : HasAleph2CC W.carrier Q) {J : Set ZFSet.{u}} (hJ : IsGeneric Q J)
    (h1 : aleph1In (W.extend Q hJ).carrier = aleph1In W.carrier) :
    aleph2In (W.extend Q hJ).carrier = aleph2In W.carrier := by
  let : TransitiveModel (W.extend Q hJ).carrier := (W.extend Q hJ).model
  have hsub := subset_genericExtension Q hJ.one_mem
  have hKcc : HasKappaCC W.carrier Q (aleph2In W.carrier) :=
    fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩
  obtain ⟨h2reg, hW2⟩ := isRegularCardinalIn_cardSuccIn (M := W.carrier)
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h2card := hasKappaCC_preserves_cardinals_ge W Q aleph2In_mem
    h2reg hW2 hKcc hJ aleph2In_mem isCardinalIn_aleph2In (fun _ h ↦ h)
  change cardSuccIn _ _ = cardSuccIn _ _
  rw [h1]
  rcases h2card.1.mem_trichotomous
      (isCardinalIn_cardSuccIn (M := (W.extend Q hJ).carrier) (hsub aleph1In_mem)).1 with
    hlt | heq | hgt
  · exact (h2card.2 _ (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In)
      (hasInjectionIn_of_mem_cardSuccIn (hsub aleph1In_mem) hlt)).elim
  · exact heq.symm
  · obtain ⟨f, hf, hi'⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hgt
    exact (not_hasInjectionIn_cardSuccIn (M := (W.extend Q hJ).carrier)
      (hsub aleph1In_mem) ⟨f, hsub hf, hi'⟩).elim

/-- Helper: `hfix_hp` part of `equiv_of_same_at_cut` — `b₁` fixes the horizontal and pattern
posets and all simple horizontal conditions below `a`. -/
private theorem bridge_fix_hp_below {N₁ : CTM.{u}} {L₁ L₂ : Layout N₁}
    {θ K₁ a : ZFSet.{u}}
    (ha : a ∈ aleph2In N₁.carrier)
    (hrec_eq : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧
      record (L₁.pat hi₁) = record (L₂.pat hi₂))
    (hreal₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ p ∈ (L₁.hor hi).P, Simple N₁.carrier p)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    {i : ZFSet.{u}} (hia : i ∈ a) (hiK : i ∈ K₁) (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ) :
    record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧
    record (L₁.pat hi₁) = record (L₂.pat hi₂) ∧
    (L₁.hor hi₁).P ∈ K₁ ∧ (L₁.hor hi₁).le ∈ K₁ ∧ (L₁.hor hi₁).one ∈ K₁ ∧
    b₁.map (L₁.hor hi₁).P = (L₂.hor hi₂).P ∧
    b₁.map (L₁.hor hi₁).le = (L₂.hor hi₂).le ∧
    b₁.map (L₁.hor hi₁).one = (L₂.hor hi₂).one ∧
    (L₁.pat hi₁).P ∈ K₁ ∧ (L₁.pat hi₁).le ∈ K₁ ∧ (L₁.pat hi₁).one ∈ K₁ ∧
    b₁.map (L₁.pat hi₁).P = (L₂.pat hi₂).P ∧
    b₁.map (L₁.pat hi₁).le = (L₂.pat hi₂).le ∧
    b₁.map (L₁.pat hi₁).one = (L₂.pat hi₂).one ∧
    (∀ p ∈ (L₁.hor hi₁).P, p ∈ K₁ → b₁.map p = p) := by
  have hiκ : i ∈ aleph2In N₁.carrier := isOrdinal_aleph2In.mem_trans hia ha
  have hmapi : b₁.map i = i := b₁.ordinal hiK hiκ
  have ⟨hhr, hpr⟩ := hrec_eq i ((isOrdinal_aleph2In.mem ha).subset_of_mem hia) hi₁ hi₂
  have hhrK : record (L₁.hor hi₁) ∈ K₁ := L₁.read hi₁ ▸ b₁.source.lookup hEK hiK
  have hprK : record (L₁.pat hi₁) ∈ K₁ := L₁.tail hi₁ ▸ b₁.source.lookup hTK hiK
  have hmhr : b₁.map (record (L₁.hor hi₁)) = record (L₂.hor hi₂) := by
    rw [← L₁.read hi₁, ← L₂.read hi₂, b₁.lookup hEK hiK, hmapE, hmapi]
  have hmpr : b₁.map (record (L₁.pat hi₁)) = record (L₂.pat hi₂) := by
    rw [← L₁.tail hi₁, ← L₂.tail hi₂, b₁.lookup hTK hiK, hmapT, hmapi]
  obtain ⟨hHP, hHL⟩ := b₁.source.unpair hhrK
  obtain ⟨hHLe, hH1⟩ := b₁.source.unpair hHL
  have hmh := hmhr
  rw [record, triple, b₁.pair hHP hHL, b₁.pair hHLe hH1] at hmh
  simp only [record, triple, ZFSet.pair_inj] at hmh
  obtain ⟨hPP, hPL⟩ := b₁.source.unpair hprK
  obtain ⟨hPLe, hP1⟩ := b₁.source.unpair hPL
  have hmp := hmpr
  rw [record, triple, b₁.pair hPP hPL, b₁.pair hPLe hP1] at hmp
  simp only [record, triple, ZFSet.pair_inj] at hmp
  exact ⟨hhr, hpr, hHP, hHLe, hH1, hmh.1, hmh.2.1, hmh.2.2,
    hPP, hPLe, hP1, hmp.1, hmp.2.1, hmp.2.2,
    fun p hp hpK ↦ b₁.simple hpK (hreal₁ i hia hi₁ p hp)⟩

/-- Helper: short-limit step inside `equiv_of_same_at_cut`. -/
private theorem equiv_short_limit_step {N₁ : CTM.{u}}
    {L₁ L₂ : Layout N₁} {θ K₁ a i p : ZFSet.{u}}
    (ha : a ∈ aleph2In N₁.carrier)
    (hrec_eq : ∀ j, j ⊆ a → ∀ hj₁ : j ∈ L₁.δ, ∀ hj₂ : j ∈ L₂.δ,
      record (L₁.hor hj₁) = record (L₂.hor hj₂) ∧ record (L₁.pat hj₁) = record (L₂.pat hj₂))
    (hord_same : ∀ j, j ⊆ a → ∀ hj₁ : j ∈ L₁.δ, ∀ hj₂ : j ∈ L₂.δ,
      ∀ H (hH₁ : IsGeneric (L₁.hor hj₁) H) (hH₂ : IsGeneric (L₂.hor hj₂) H),
        record (L₁.order hH₁) = record (L₂.order hH₂))
    (hhor_cc₁ : ∀ {j} (hj : j ∈ L₁.δ), HasCCC N₁.carrier (L₁.hor hj))
    (hhor_cc₂ : ∀ {j} (hj : j ∈ L₂.δ), HasCCC N₁.carrier (L₂.hor hj))
    (hord_cc₁ : ∀ j ∈ a, ∀ (hj : j ∈ L₁.δ) H (hH : IsGeneric (L₁.hor hj) H),
      HasAleph2CC (L₁.world hH).carrier (L₁.order hH))
    (hreal₁ : ∀ j ∈ a, ∀ (hj : j ∈ L₁.δ), ∀ q ∈ (L₁.hor hj).P, Simple N₁.carrier q)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    (hcode_map : ∀ j ∈ a, j ∈ K₁ → L₁.code j ∈ K₁ ∧ b₁.map (L₁.code j) = L₂.code j)
    (hhor_fits : ∀ j ∈ a, ∀ hj : j ∈ L₁.δ, Fits (L₁.hor hj) θ)
    (hia : i ∈ a) (hiK : i ∈ K₁) (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    (H : Set ZFSet.{u}) (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    (b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
      (hullGen (L₁.hor hi₁) K₁ H))
    (hb_i_val : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hW_eq : (L₂.world hH₂).carrier = (L₁.world hH₁).carrier)
    (hl : Limit i) (hsh : CaptureStages.Short (L₁.world hH₁).carrier i)
    (hprev_K : val H (L₁.previousNames i) ∈ hullGen (L₁.hor hi₁) K₁ H)
    (hmprev_val : (bridgeCastRight hW_eq b_i).map (val H (L₁.previousNames i)) =
      val H (L₂.previousNames i))
    (hOP : (L₁.order hH₁).P ∈ hullGen (L₁.hor hi₁) K₁ H)
    (hOL : (L₁.order hH₁).le ∈ hullGen (L₁.hor hi₁) K₁ H)
    (hmOP : (bridgeCastRight hW_eq b_i).map (L₁.order hH₁).P = (L₁.order hH₁).P)
    (hmOL : (bridgeCastRight hW_eq b_i).map (L₁.order hH₁).le = (L₁.order hH₁).le)
    (ih : ∀ j ∈ i, j ∈ a → j ∈ K₁ → ∀ hj₁ : j ∈ L₁.δ, ∀ hj₂ : j ∈ L₂.δ,
      ∀ H' (hHj₁ : IsGeneric (L₁.hor hj₁) H') (hHj₂ : IsGeneric (L₂.hor hj₂) H'),
      ∃ b_j : Bridge (L₁.world hHj₁).carrier (L₂.world hHj₂).carrier θ
                     (hullGen (L₁.hor hj₁) K₁ H'),
        (∀ τ ∈ K₁, IsName (L₁.hor hj₁).P τ → b_j.map (val H' τ) = val H' (b₁.map τ)) ∧
        (∀ x ∈ K₁, b_j.map x = b₁.map x) ∧
        (∀ q ∈ (L₁.order hHj₁).P, q ∈ hullGen (L₁.hor hj₁) K₁ H' →
          b_j.map q ∈ (L₁.order hHj₁).P ∧
          ∀ J, IsGeneric (L₁.order hHj₁) J → (q ∈ J ↔ b_j.map q ∈ J)))
    (hp : p ∈ (L₁.order hH₁).P) (hpK : p ∈ hullGen (L₁.hor hi₁) K₁ H)
    (J : Set ZFSet.{u}) (hJ : IsGeneric (L₁.order hH₁) J) :
    p ∈ J ↔ b_i.map p ∈ J := by
  have hiκ : i ∈ aleph2In N₁.carrier := isOrdinal_aleph2In.mem_trans hia ha
  have h2_sz := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hiκ
  have hpres2_hor : aleph2In (L₁.world hH₁).carrier = aleph2In N₁.carrier :=
    aleph2In_eq_of_aleph2CC (L₁.hor hi₁) (hasAleph2CC_of_hasCCC (hhor_cc₁ hi₁)) hH₁
      (ccc_preserves_aleph1 (L₁.hor hi₁) (hhor_cc₁ hi₁) hH₁)
  obtain ⟨hhr, -, hHP, hHL, hH1, -, -, -, -, -, -, -, -, -, -⟩ :=
    bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hia hiK hi₁ hi₂
  have hhor_cc : HasAleph2CC N₁.carrier (L₁.hor hi₁) := hasAleph2CC_of_hasCCC (hhor_cc₁ hi₁)
  let b_i' := bridgeCastRight hW_eq b_i
  let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
  have he₁ : L₁.order hH₁ = s₁.result hl.1 (L₁.cut_mem hH₁) :=
    record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code)
  obtain ⟨f, hf_mem, hf_cof⟩ := short_cofinal_in_pane b_i'.source (L₁.ord.mem hi₁) hl.1 hsh
    (mem_hullGen.mpr ⟨check (L₁.hor hi₁).one i, b₁.source.check_mem hH1 hiK,
      isName_check (L₁.hor hi₁).one_mem_P _, val_check hH₁.one_mem _⟩)
  let Q (n : ℕ) := s₁.order (hf_mem n).1
  have hQ_old (n : ℕ) :
      Q n = L₁.old hH₁ (L₁.ord.mem_trans (hf_mem n).1 hi₁)
        ((L₁.ord.mem hi₁).subset_of_mem (hf_mem n).1) :=
    record_inj (((s₁.code (hf_mem n).1).symm.trans
      (L₁.previous_value (L₁.empty hH₁) (hf_mem n).1)).trans (L₁.old_live hH₁ _ _).code)
  have _ := hhor_cc₂ hi₂
  have hstep := equiv_step_short b_i' hOP hOL hmOP hmOL
    (he₁ ▸ (s₁.inverse hl.1 (L₁.cut_mem hH₁) hsh).toDetected)
    (Q := Q)
    (fun n q hq ↦ (s₁.toDirect hl.1 (hf_mem n).1).sub hq)
    (fun q hq ↦ by
      obtain ⟨R, hR, hqR⟩ := (s₁.system hl.1).bounded q hq
      obtain ⟨b, hb⟩ := mem_dom.mp hR.index
      obtain ⟨j, hjb⟩ := mem_ran.mp hb
      have hj : j ∈ i := s₁.dom_eq ▸ mem_dom.mpr ⟨ZFSet.pair R.P b, hjb⟩
      have hR_eq : R.P = (s₁.order hj).P :=
        (ZFSet.pair_inj.mp ((apply_eq_of_mem s₁.fn hjb).symm.trans (s₁.code hj))).1
      obtain ⟨n, hjn⟩ := hf_cof j hj
      exact ⟨n, (s₁.chain hj (hf_mem n).1 (((L₁.ord.mem hi₁).mem (hf_mem n).1).subset_of_mem hjn)
        (s₁.order hj) (s₁.order (hf_mem n).1) (s₁.code hj) (s₁.code (hf_mem n).1)).sub
        (hR_eq ▸ hqR)⟩)
    (fun n ↦ by
      have hc := s₁.toResult hl.1 (L₁.cut_mem hH₁) (hf_mem n).1; rwa [← he₁] at hc)
    (fun n ↦ by
      have hj := (hf_mem n).1; have hjk := (hf_mem n).2
      have hja := (isOrdinal_aleph2In.mem ha).mem_trans hj hia
      have hsub_n := (L₁.ord.mem hi₁).subset_of_mem hj
      have hj₁ := L₁.ord.mem_trans hj hi₁; have hj₂ := L₂.ord.mem_trans hj hi₂
      have hQeq : record (Q n) = apply (val H (L₁.previousNames i)) (f n) := (s₁.code hj).symm
      have hrK : record (Q n) ∈ hullGen (L₁.hor hi₁) K₁ H := hQeq ▸ b_i'.source.lookup hprev_K hjk
      have hmap_fn : b_i'.map (f n) = f n :=
        b_i'.ordinal hjk (by rw [hpres2_hor]; exact isOrdinal_aleph2In.mem_trans hja ha)
      have hQ_eq₂ : record (L₂.old hH₂ hj₂ hsub_n) = record (Q n) := by
        have hhr_n := (hrec_eq (f n) ((isOrdinal_aleph2In.mem ha).subset_of_mem hja) hj₁ hj₂).1
        have hpart_n : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
          congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_n)
        have hHn₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
          rw [hpart_n]; exact (L₂.cut hj₂ hi₂ hsub_n).generic hH₂
        have hrec_later {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
            (hU : U₁ ⊆ U₂) (P : ForcingPoset U₁) : record (later P hU) = record P := rfl
        have h1 : record (L₁.old hH₁ hj₁ hsub_n) =
            record (L₁.order ((L₁.cut hj₁ hi₁ hsub_n).generic hH₁)) :=
          (congrArg record (L₁.old_eq hH₁ hj₁ hsub_n)).trans (hrec_later _ _)
        have h2 : record (L₂.old hH₂ hj₂ hsub_n) = record (L₂.order hHn₂) := by
          rw [(congrArg record (L₂.old_eq hH₂ hj₂ hsub_n)).trans (hrec_later _ _)]
          have he_ord : ∀ (S₁ S₂ : Set ZFSet.{u}) (hS : S₁ = S₂)
              (g₁ : IsGeneric (L₂.hor hj₂) S₁) (g₂ : IsGeneric (L₂.hor hj₂) S₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by intro _ _ hS _ _; subst hS; rfl
          exact he_ord _ _ hpart_n.symm _ _
        rw [hQ_old n, h1, h2]
        exact (hord_same (f n) ((isOrdinal_aleph2In.mem ha).subset_of_mem hja) hj₁ hj₂
          _ ((L₁.cut hj₁ hi₁ hsub_n).generic hH₁) hHn₂).symm
      have hmr : b_i'.map (record (Q n)) = record (Q n) := by
        rw [hQeq, b_i'.lookup hprev_K hjk, hmprev_val, hmap_fn,
          (L₂.previous_value (L₂.empty hH₂) hj).trans (L₂.old_live hH₂ hj₂ hsub_n).code,
          hQ_eq₂, hQeq]
      obtain ⟨hQP, hQL, -, hmQP, hmQL, -⟩ := bridge_fix_record_parts b_i' hrK hmr
      exact ⟨hQP, hQL, hmQP, hmQL⟩)
    (fun n ↦ by
      have hc := s₁.toResult hl.1 (L₁.cut_mem hH₁) (hf_mem n).1; rw [← he₁] at hc
      exact hasAleph2CC_of_cut hc (hord_cc₁ i hia hi₁ H hH₁))
    (fun n q hq hqK J' hJ' ↦ by
      have hj := (hf_mem n).1; have hsub_n := (L₁.ord.mem hi₁).subset_of_mem hj
      have hj₁ := L₁.ord.mem_trans hj hi₁; have hj₂ := L₂.ord.mem_trans hj hi₂
      have hja := (isOrdinal_aleph2In.mem ha).mem_trans hj hia
      have hjK₁ : f n ∈ K₁ := b₁.source.small hiK h2_sz hj
      have hhr_n := (hrec_eq (f n) ((isOrdinal_aleph2In.mem ha).subset_of_mem hja) hj₁ hj₂).1
      have hpart_n : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
        congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_n)
      have hHj₁ := (L₁.cut hj₁ hi₁ hsub_n).generic hH₁
      have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
        rw [hpart_n]; exact (L₂.cut hj₂ hi₂ hsub_n).generic hH₂
      obtain ⟨b_n, hb_n_val, -, hb_n_eq⟩ := ih (f n) hj hja hjK₁ hj₁ hj₂
        (part (L₁.hor hj₁) H) hHj₁ hHj₂
      have hhq : q ∈ (L₁.order hHj₁).P := by
        have hq' := hQ_old n ▸ hq; rw [L₁.old_eq hH₁ hj₁ hsub_n] at hq'; exact hq'
      have hPK_n : (L₁.order hHj₁).P ∈ hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
        (b_n.source.unpair (mem_hullGen.mpr ⟨L₁.code (f n), (hcode_map (f n) hja hjK₁).1,
          (L₁.name hj₁).isName, (L₁.live hHj₁).code⟩)).1
      have hq_K_n := pane_old_values (L₁.cut hj₁ hi₁ hsub_n) b₁.source (hhor_fits i hia hi₁)
        hHP hHL hH1 hhor_cc hH₁ hPK_n hqK hhq
      have hfp := bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hja hjK₁ hj₁ hj₂
      have hqag : b_i.map q = b_n.map q := (lift_bridge_cut_agree b₁ hj₁ hi₁ hsub_n hj₂ hi₂
        hhr_n hhr hH₁ hH₂ hfp.2.2.1 hfp.2.2.2.2.2.1 (b_i := b_i) (b_j := b_n) hb_i_val
        (fun τ hτK hτN ↦ by rw [← hpart_n]; exact hb_n_val τ hτK hτN) hq_K_n).2
      have hJ_d : IsGeneric (L₁.order hHj₁) J' :=
        CaptureMixed.generic_down _ (L₁.old_eq hH₁ hj₁ hsub_n ▸ (hQ_old n ▸ hJ'))
      change q ∈ J' ↔ b_i.map q ∈ J'; rw [hqag]; exact (hb_n_eq q hhq hq_K_n).2 J' hJ_d)
    hp hpK
  exact hstep.2 J hJ

/-- Helper: successor step inside `equiv_of_same_at_cut`. -/
private theorem equiv_succ_step {N₁ : CTM.{u}}
    {L₁ L₂ : Layout N₁} {X₁ θ K₁ a j p : ZFSet.{u}}
    (hX₁ : L₁.Guided X₁) (ha : a ∈ aleph2In N₁.carrier)
    (hrec_eq : ∀ k, k ⊆ a → ∀ hk₁ : k ∈ L₁.δ, ∀ hk₂ : k ∈ L₂.δ,
      record (L₁.hor hk₁) = record (L₂.hor hk₂) ∧ record (L₁.pat hk₁) = record (L₂.pat hk₂))
    (hrecipe₁ : L₁.recipe = markAll)
    (hord_same : ∀ k, k ⊆ a → ∀ hk₁ : k ∈ L₁.δ, ∀ hk₂ : k ∈ L₂.δ,
      ∀ H (hH₁ : IsGeneric (L₁.hor hk₁) H) (hH₂ : IsGeneric (L₂.hor hk₂) H),
        record (L₁.order hH₁) = record (L₂.order hH₂))
    (hhor_cc₁ : ∀ {k} (hk : k ∈ L₁.δ), HasCCC N₁.carrier (L₁.hor hk))
    (hord_cc₁ : ∀ k ∈ a, ∀ (hk : k ∈ L₁.δ) H (hH : IsGeneric (L₁.hor hk) H),
      HasAleph2CC (L₁.world hH).carrier (L₁.order hH))
    (hreal₁ : ∀ k ∈ a, ∀ (hk : k ∈ L₁.δ), ∀ q ∈ (L₁.hor hk).P, Simple N₁.carrier q)
    (hpat₁ : ∀ k ∈ a, ∀ (hk : k ∈ L₁.δ), ∀ t ∈ (L₁.pat hk).P, Simple N₁.carrier t)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    (hcode_map : ∀ k ∈ a, k ∈ K₁ → L₁.code k ∈ K₁ ∧ b₁.map (L₁.code k) = L₂.code k)
    (hhor_fits : ∀ k ∈ a, ∀ hk : k ∈ L₁.δ, Fits (L₁.hor hk) θ)
    (hord_fits : ∀ k ∈ a, ∀ hk : k ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hk) H), Fits (L₁.order hH) θ)
    (hfins_ok : ∀ k ∈ a, ∀ hk : k ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hk) H), ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := (L₁.world hH).extend _ hJ
        letI : TransitiveModel U.carrier := U.model
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ)
    (hjo : j.IsOrdinal) (hia : insert j j ∈ a) (hiK : insert j j ∈ K₁)
    (hi₁ : insert j j ∈ L₁.δ) (hi₂ : insert j j ∈ L₂.δ)
    (H : Set ZFSet.{u}) (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    (b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
      (hullGen (L₁.hor hi₁) K₁ H))
    (hb_i_val : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hmord : (bridgeCastRight (world_eq_of_hor_eq rfl hi₁ hi₂
      (bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hia hiK hi₁ hi₂).1
      hH₁ hH₂).symm b_i).map (record (L₁.order hH₁)) = record (L₁.order hH₁))
    (ih : ∀ k ∈ insert j j, k ∈ a → k ∈ K₁ → ∀ hk₁ : k ∈ L₁.δ, ∀ hk₂ : k ∈ L₂.δ,
      ∀ H' (hHk₁ : IsGeneric (L₁.hor hk₁) H') (hHk₂ : IsGeneric (L₂.hor hk₂) H'),
      ∃ b_k : Bridge (L₁.world hHk₁).carrier (L₂.world hHk₂).carrier θ
                     (hullGen (L₁.hor hk₁) K₁ H'),
        (∀ τ ∈ K₁, IsName (L₁.hor hk₁).P τ → b_k.map (val H' τ) = val H' (b₁.map τ)) ∧
        (∀ x ∈ K₁, b_k.map x = b₁.map x) ∧
        (∀ q ∈ (L₁.order hHk₁).P, q ∈ hullGen (L₁.hor hk₁) K₁ H' →
          b_k.map q ∈ (L₁.order hHk₁).P ∧
          ∀ J, IsGeneric (L₁.order hHk₁) J → (q ∈ J ↔ b_k.map q ∈ J)))
    (hp : p ∈ (L₁.order hH₁).P) (hpK : p ∈ hullGen (L₁.hor hi₁) K₁ H)
    (J : Set ZFSet.{u}) (hJ : IsGeneric (L₁.order hH₁) J) :
    p ∈ J ↔ b_i.map p ∈ J := by
  have hiκ : insert j j ∈ aleph2In N₁.carrier := isOrdinal_aleph2In.mem_trans hia ha
  have hmapi : b₁.map (insert j j) = insert j j := b₁.ordinal hiK hiκ
  have hji : j ∈ insert j j := ZFSet.mem_insert j j
  have hja : j ∈ a := (isOrdinal_aleph2In.mem ha).mem_trans hji hia
  have hjK : j ∈ K₁ := b₁.source.small hiK (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hiκ) hji
  have hsub : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hj₁ : j ∈ L₁.δ := L₁.ord.mem_trans hji hi₁
  have hj₂ : j ∈ L₂.δ := L₂.ord.mem_trans hji hi₂
  obtain ⟨hhr, -, hHP, hHL, hH1, -, -, -, -, -, -, -, -, -, -⟩ :=
    bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hia hiK hi₁ hi₂
  obtain ⟨hhr_j, hpr_j, hHP_j, -, hH1_j, hmHP_j, -, -,
    hPP_j, hPL_j, hP1_j, hmPP_j, hmPL_j, hmP1_j, -⟩ :=
    bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hja hjK hj₁ hj₂
  have hhor_cc : HasAleph2CC N₁.carrier (L₁.hor hi₁) := hasAleph2CC_of_hasCCC (hhor_cc₁ hi₁)
  let hHj₁ := (L₁.cut hj₁ hi₁ hsub).generic hH₁
  have hpart_eq : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
    congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_j)
  have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
    rw [hpart_eq]; exact (L₂.cut hj₂ hi₂ hsub).generic hH₂
  obtain ⟨b_j, hb_j_val, hb_j_base, hb_j_eq⟩ := ih j hji hja hjK hj₁ hj₂
    (part (L₁.hor hj₁) H) hHj₁ hHj₂
  let b_j' : Bridge (L₁.world hHj₁).carrier (L₁.world hHj₁).carrier θ
      (hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H)) :=
    bridgeCastRight (world_eq_of_hor_eq rfl hj₁ hj₂ hhr_j hHj₁ hHj₂).symm b_j
  obtain ⟨R₁, hr₁⟩ := L₁.total.uses (P := L₁.order hHj₁) (L₁.live hHj₁).top (L₁.patternsAt hHj₁)
  have hnext_eq := CaptureNoNew.next_eq hH₁ hj₁ hsub hHj₁ hr₁
  have hrec_K_j : record (L₁.presentAt (L₁.live hHj₁) R₁).poset ∈
      hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
    mem_hullGen.mpr ⟨L₁.code (insert j j), (hcode_map _ hia hiK).1,
      (L₁.next_code hj₁).name (L₁.code_mem hi₁),
      ((L₁.valid hj₁).successor (L₁.live hHj₁) hr₁).code⟩
  obtain ⟨-, hrec_ag⟩ := lift_bridge_cut_agree b₁ hj₁ hi₁ hsub hj₂ hi₂ hhr_j hhr
    hH₁ hH₂ hHP_j hmHP_j (b_i := b_i) (b_j := b_j) hb_i_val
    (fun τ hτK hτN ↦ (hb_j_val τ hτK hτN).trans
      (congrArg (fun S ↦ val S (b₁.map τ)) hpart_eq)) hrec_K_j
  have hrec_eq_i : record (L₁.presentAt (L₁.live hHj₁) R₁).poset = record (L₁.order hH₁) := by
    rw [hnext_eq]; rfl
  have hm_rec_j : b_j'.map (record (L₁.presentAt (L₁.live hHj₁) R₁).poset) =
      record (L₁.presentAt (L₁.live hHj₁) R₁).poset := by
    change b_j.map _ = _; rw [← hrec_ag, hrec_eq_i]; exact hmord
  have hord_j_K : record (L₁.order hHj₁) ∈ hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
    mem_hullGen.mpr ⟨L₁.code j, (hcode_map j hja hjK).1, (L₁.name hj₁).isName, (L₁.live hHj₁).code⟩
  obtain ⟨-, hm_ord_j⟩ := bridge_fix_order_record b₁ hj₁ hj₂ hHj₁ hHj₂ hb_j_val
    (hcode_map j hja hjK).1 (hcode_map j hja hjK).2
    (hord_same j ((isOrdinal_aleph2In.mem ha).subset_of_mem hja) hj₁ hj₂ _ hHj₁ hHj₂)
  obtain ⟨hPjP, hPjL, hPj1, hmPjP, hmPjL, hmPj1⟩ := bridge_fix_record_parts b_j' hord_j_K hm_ord_j
  have hp_pres : p ∈ (L₁.presentAt (L₁.live hHj₁) R₁).poset.P := by
    rw [hnext_eq] at hp; exact hp
  have hp_K_j : p ∈ hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
    pane_old_values (L₁.cut hj₁ hi₁ hsub) b₁.source (hhor_fits _ hia hi₁)
      hHP hHL hH1 hhor_cc hH₁ (b_j'.source.unpair hrec_K_j).1 hpK hp_pres
  have hpag : b_i.map p = b_j.map p := (lift_bridge_cut_agree b₁ hj₁ hi₁ hsub hj₂ hi₂ hhr_j hhr
    hH₁ hH₂ hHP_j hmHP_j (b_i := b_i) (b_j := b_j) hb_i_val
    (fun τ hτK hτN ↦ by rw [← hpart_eq]; exact hb_j_val τ hτK hτN) hp_K_j).2
  have hcc_j := hord_cc₁ j hja hj₁ (part (L₁.hor hj₁) H) hHj₁
  have hpres1_hor_j := ccc_preserves_aleph1 (L₁.hor hj₁) (hhor_cc₁ hj₁) hHj₁
  have hpres2_hor_j :=
    aleph2In_eq_of_aleph2CC (L₁.hor hj₁) (hasAleph2CC_of_hasCCC (hhor_cc₁ hj₁)) hHj₁ hpres1_hor_j
  have hpres1_ord : ∀ J' (hJ' : IsGeneric (L₁.order hHj₁) J'),
      aleph1In ((L₁.world hHj₁).extend _ hJ').carrier = aleph1In (L₁.world hHj₁).carrier :=
    fun J' hJ' ↦ ((hX₁.preserved hj₁).quiet hHj₁ J' hJ').aleph1
  have hpres2_ord : ∀ J' (hJ' : IsGeneric (L₁.order hHj₁) J'),
      aleph2In ((L₁.world hHj₁).extend _ hJ').carrier = aleph2In (L₁.world hHj₁).carrier :=
    fun J' hJ' ↦ aleph2In_eq_of_aleph2CC (L₁.order hHj₁) hcc_j hJ' (hpres1_ord J' hJ')
  have hpat_eq_j : L₁.pat hj₁ = L₂.pat hj₂ := record_inj hpr_j
  have hstep := equiv_step_present (L₁.succ_mem hHj₁)
    ((L₁.live hHj₁).fresh (ZFSet.isOrdinal_succ hjo) hji) b_j'
    (hord_fits j hja hj₁ (part (L₁.hor hj₁) H) hHj₁) hcc_j
    hPjP hPjL hPj1 hmPjP hmPjL hmPj1 hpres1_ord hpres2_ord
    (mem_hullGen.mpr ⟨check (L₁.hor hj₁).one (insert j j),
      b₁.source.check_mem hH1_j hiK, isName_check (L₁.hor hj₁).one_mem_P _,
      val_check hHj₁.one_mem _⟩)
    (by change b_j.map _ = _; rw [hb_j_base _ hiK, hmapi])
    hrec_K_j hm_rec_j
    (mem_hullGen.mpr ⟨check (L₁.hor hj₁).one (L₁.pat hj₁).P,
      b₁.source.check_mem hH1_j hPP_j, isName_check (L₁.hor hj₁).one_mem_P _,
      val_check hHj₁.one_mem _⟩)
    (mem_hullGen.mpr ⟨check (L₁.hor hj₁).one (L₁.pat hj₁).le,
      b₁.source.check_mem hH1_j hPL_j, isName_check (L₁.hor hj₁).one_mem_P _,
      val_check hHj₁.one_mem _⟩)
    (mem_hullGen.mpr ⟨check (L₁.hor hj₁).one (L₁.pat hj₁).one,
      b₁.source.check_mem hH1_j hP1_j, isName_check (L₁.hor hj₁).one_mem_P _,
      val_check hHj₁.one_mem _⟩)
    (by change b_j.map (L₁.pat hj₁).P = (L₁.pat hj₁).P
        rw [hb_j_base _ hPP_j]; exact hmPP_j.trans (congrArg ForcingPoset.P hpat_eq_j.symm))
    (by change b_j.map (L₁.pat hj₁).le = (L₁.pat hj₁).le
        rw [hb_j_base _ hPL_j]; exact hmPL_j.trans (congrArg ForcingPoset.le hpat_eq_j.symm))
    (by change b_j.map (L₁.pat hj₁).one = (L₁.pat hj₁).one
        rw [hb_j_base _ hP1_j]; exact hmP1_j.trans (congrArg ForcingPoset.one hpat_eq_j.symm))
    (fun J' hJ' ↦ eval_marking (hrecipe₁ ▸ hr₁) (L₁.live hHj₁).top hJ')
    (fun J' hJ' ↦ (hX₁.preserved hj₁).keeps hHj₁ J' hJ')
    (fun t ht ↦ simple_up (W := (L₁.world hHj₁).carrier)
      (subset_genericExtension (L₁.hor hj₁) hHj₁.one_mem) hpres1_hor_j hpres2_hor_j
      (hpat₁ j hja hj₁ t ht))
    (hfins_ok j hja hj₁ (part (L₁.hor hj₁) H) hHj₁)
    (fun c hc hcK J' hJ' ↦ (hb_j_eq c hc hcK).2 J' hJ')
    hp_pres hp_K_j
  rw [hpag]
  exact hstep.2 J (CaptureMixed.generic_down _ (hnext_eq ▸ hJ))

/-- Transfinite induction over cuts `i ⊆ a` for abstract layouts `L₁ : Layout N₁` and
`L₂ : Layout N₂` whose horizontal and pattern orders agree through `a`: a lifted
`CaptureHull.Bridge` at any cut `i ∈ a` preserves generic membership in `order_i`. -/
theorem equiv_of_same_at_cut {N₁ : CTM.{u}}
    {L₁ L₂ : Layout N₁}
    {X₁ θ K₁ a : ZFSet.{u}}
    (hX₁ : L₁.Guided X₁)
    (ha : a ∈ aleph2In N₁.carrier)
    (hδ₁ : ∀ i ∈ a, i ∈ L₁.δ) (hδ₂ : ∀ i ∈ a, i ∈ L₂.δ)
    (hrec_eq : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧
      record (L₁.pat hi₁) = record (L₂.pat hi₂))
    (hrecipe₁ : L₁.recipe = markAll) (_hrecipe₂ : L₂.recipe = markAll)
    (hord_same : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      ∀ H (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H),
        record (L₁.order hH₁) = record (L₂.order hH₂))
    (hhor_cc₁ : ∀ {i} (hi : i ∈ L₁.δ), HasCCC N₁.carrier (L₁.hor hi))
    (hhor_cc₂ : ∀ {i} (hi : i ∈ L₂.δ), HasCCC N₁.carrier (L₂.hor hi))
    (hord_cc₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ) H (hH : IsGeneric (L₁.hor hi) H),
      HasAleph2CC (L₁.world hH).carrier (L₁.order hH))
    (hreal₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ p ∈ (L₁.hor hi).P, Simple N₁.carrier p)
    (hpat₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ t ∈ (L₁.pat hi).P, Simple N₁.carrier t)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    (hcode_map : ∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i)
    (hprev_map : ∀ i ∈ a, i ∈ K₁ →
      L₁.previousNames i ∈ K₁ ∧ b₁.map (L₁.previousNames i) = L₂.previousNames i)
    (hhor_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ, Fits (L₁.hor hi) θ)
    (hhor_fits' : ∀ i ∈ a, ∀ hi : i ∈ L₂.δ, Fits (L₂.hor hi) θ)
    (hord_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hi) H), Fits (L₁.order hH) θ)
    (hfins_ok : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hi) H),
      ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := (L₁.world hH).extend _ hJ
        letI : TransitiveModel U.carrier := U.model
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ) :
    ∀ i ∈ a, i ∈ K₁ →
    ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
    ∀ H (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H),
      ∃ b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
                     (hullGen (L₁.hor hi₁) K₁ H),
        (∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ)) ∧
        (∀ x ∈ K₁, b_i.map x = b₁.map x) ∧
        (∀ p ∈ (L₁.order hH₁).P, p ∈ hullGen (L₁.hor hi₁) K₁ H →
          b_i.map p ∈ (L₁.order hH₁).P ∧
          ∀ J, IsGeneric (L₁.order hH₁) J → (p ∈ J ↔ b_i.map p ∈ J)) := by
  have _ := hδ₁; have _ := hδ₂
  have hfix_hp {i : ZFSet.{u}} (hia : i ∈ a) (hiK : i ∈ K₁)
      (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ) :=
    bridge_fix_hp_below ha hrec_eq hreal₁ b₁ hEK hTK hmapE hmapT hia hiK hi₁ hi₂
  have hpres1_hor (i : ZFSet.{u}) (hi : i ∈ L₁.δ) (H : Set ZFSet.{u})
      (hH : IsGeneric (L₁.hor hi) H) :
      aleph1In (L₁.world hH).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 (L₁.hor hi) (hhor_cc₁ hi) hH
  have hpres1_hor' (i : ZFSet.{u}) (hi : i ∈ L₂.δ) (H : Set ZFSet.{u})
      (hH : IsGeneric (L₂.hor hi) H) :
      aleph1In (L₂.world hH).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 (L₂.hor hi) (hhor_cc₂ hi) hH
  have hpres2_hor (i : ZFSet.{u}) (hi : i ∈ L₁.δ) (H : Set ZFSet.{u})
      (hH : IsGeneric (L₁.hor hi) H) :
      aleph2In (L₁.world hH).carrier = aleph2In N₁.carrier :=
    aleph2In_eq_of_aleph2CC (L₁.hor hi) (hasAleph2CC_of_hasCCC (hhor_cc₁ hi)) hH
      (hpres1_hor i hi H hH)
  have h2_mem_sz {x : ZFSet.{u}} (hx : x ∈ aleph2In N₁.carrier) :
      HasInjectionIn N₁.carrier x (aleph1In N₁.carrier) :=
    hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hx
  intro i
  induction i using ZFSet.inductionOn with
  | h i ih =>
    intro hia hiK hi₁ hi₂ H hH₁ hH₂
    have hiκ : i ∈ aleph2In N₁.carrier := isOrdinal_aleph2In.mem_trans hia ha
    have hmapi : b₁.map i = i := b₁.ordinal hiK hiκ
    obtain ⟨hhr, hpr, hHP, hHL, hH1, hmHP, hmHL, hmH1,
      hPP, hPL, hP1, hmPP, hmPL, hmP1, hfixH⟩ := hfix_hp hia hiK hi₁ hi₂
    have hhor_cc : HasAleph2CC N₁.carrier (L₁.hor hi₁) :=
      hasAleph2CC_of_hasCCC (hhor_cc₁ hi₁)
    obtain ⟨b_i, hb_i_val, hb_i_base⟩ := bridge_lift_hor b₁ hi₁ hi₂ hhr hhor_cc
      (hpres1_hor i hi₁) (hpres1_hor' i hi₂) (hhor_fits i hia hi₁) (hhor_fits' i hia hi₂)
      hHP hHL hH1 hmHP hmHL hmH1 hfixH hH₁ hH₂
    have hord_eq : record (L₁.order hH₁) = record (L₂.order hH₂) :=
      hord_same i ((isOrdinal_aleph2In.mem ha).subset_of_mem hia) hi₁ hi₂ H hH₁ hH₂
    obtain ⟨hcodeK, hmcode⟩ := hcode_map i hia hiK
    obtain ⟨hordK, hmord⟩ := bridge_fix_order_record b₁ hi₁ hi₂ hH₁ hH₂ hb_i_val hcodeK hmcode
      hord_eq
    have hW_eq : (L₂.world hH₂).carrier = (L₁.world hH₁).carrier :=
      (world_eq_of_hor_eq rfl hi₁ hi₂ hhr hH₁ hH₂).symm
    let b_i' : Bridge (L₁.world hH₁).carrier (L₁.world hH₁).carrier θ
        (hullGen (L₁.hor hi₁) K₁ H) := bridgeCastRight hW_eq b_i
    refine ⟨b_i, hb_i_val, hb_i_base, fun p hp hpK ↦ ?_⟩
    obtain ⟨hOP, hOL, hO1, hmOP, hmOL, hmO1⟩ :=
      bridge_fix_record_parts b_i' hordK hmord
    have hmp : b_i.map p ∈ (L₁.order hH₁).P := hmOP ▸ (b_i'.mem hpK hOP).mp hp
    refine ⟨hmp, fun J hJ ↦ ?_⟩
    rcases CaptureStages.split (L₁.ord.mem hi₁) with rfl | ⟨j, rfl, hjo⟩ | hl
    · -- Zero cut: `(start _).P = {∅}`.
      have hst : L₁.order hH₁ = start (L₁.world hH₁).carrier :=
        record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_zero (L₁.empty hH₁)).code)
      have hp0 : p = ∅ := by rw [hst] at hp; exact ZFSet.mem_singleton.mp hp
      subst hp0; rw [b_i.empty]
    · -- Successor cut `i = insert j j`.
      exact equiv_succ_step hX₁ ha hrec_eq hrecipe₁ hord_same hhor_cc₁ hord_cc₁ hreal₁ hpat₁
        b₁ hEK hTK hmapE hmapT hcode_map hhor_fits hord_fits hfins_ok hjo hia hiK hi₁ hi₂
        H hH₁ hH₂ b_i hb_i_val hmord ih hp hpK J hJ
    · -- Limit cut `i`.
      let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
      have he₁ : L₁.order hH₁ = s₁.result hl.1 (L₁.cut_mem hH₁) :=
        record_inj ((L₁.live hH₁).code.symm.trans
          (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code)
      obtain ⟨hprevK₁, hmprev₁⟩ := hprev_map i hia hiK
      have hprev_K : val H (L₁.previousNames i) ∈ hullGen (L₁.hor hi₁) K₁ H :=
        mem_hullGen.mpr ⟨L₁.previousNames i, hprevK₁, (L₁.previous_name hi₁).isName, rfl⟩
      have hmprev_val : b_i'.map (val H (L₁.previousNames i)) = val H (L₂.previousNames i) := by
        change b_i.map _ = _
        rw [hb_i_val _ hprevK₁ (L₁.previous_name hi₁).isName, hmprev₁]
      by_cases hsh : CaptureStages.Short (L₁.world hH₁).carrier i
      · exact equiv_short_limit_step ha hrec_eq hord_same hhor_cc₁ hhor_cc₂ hord_cc₁ hreal₁
          b₁ hEK hTK hmapE hmapT hcode_map hhor_fits hia hiK hi₁ hi₂ H hH₁ hH₂
          b_i hb_i_val hW_eq hl hsh hprev_K hmprev_val hOP hOL hmOP hmOL ih hp hpK J hJ
      · obtain ⟨j, hjK, hj, hpj⟩ := pane_earlier hH₁ b_i'.source hl hsh
          (mem_hullGen.mpr ⟨check (L₁.hor hi₁).one i, b₁.source.check_mem hH1 hiK,
            isName_check (L₁.hor hi₁).one_mem_P _, val_check hH₁.one_mem _⟩)
          hprev_K hp hpK
        have hsub_j := (L₁.ord.mem hi₁).subset_of_mem hj
        have hj₁ := L₁.ord.mem_trans hj hi₁
        have hj₂ := L₂.ord.mem_trans hj hi₂
        have hja := (isOrdinal_aleph2In.mem ha).mem_trans hj hia
        have hjK₁ : j ∈ K₁ := b₁.source.small hiK (h2_mem_sz hiκ) hj
        have hhr_j := (hrec_eq j ((isOrdinal_aleph2In.mem ha).subset_of_mem hja) hj₁ hj₂).1
        have hpart_j : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
          congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_j)
        have hHj₁ := (L₁.cut hj₁ hi₁ hsub_j).generic hH₁
        have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
          rw [hpart_j]; exact (L₂.cut hj₂ hi₂ hsub_j).generic hH₂
        obtain ⟨b_j, hb_j_val, -, hb_j_eq⟩ := ih j hj hja hjK₁ hj₁ hj₂
          (part (L₁.hor hj₁) H) hHj₁ hHj₂
        have hhpj : p ∈ (L₁.order hHj₁).P := by
          rw [L₁.old_eq hH₁ hj₁ hsub_j] at hpj; exact hpj
        have hPK_j : (L₁.order hHj₁).P ∈ hullGen (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
          (b_j.source.unpair (mem_hullGen.mpr ⟨L₁.code j, (hcode_map j hja hjK₁).1,
            (L₁.name hj₁).isName, (L₁.live hHj₁).code⟩)).1
        have hp_K_j := pane_old_values (L₁.cut hj₁ hi₁ hsub_j) b₁.source (hhor_fits i hia hi₁)
          hHP hHL hH1 hhor_cc hH₁ hPK_j hpK hhpj
        have hHP_j := (hfix_hp hja hjK₁ hj₁ hj₂).2.2.1
        have hmHP_j := (hfix_hp hja hjK₁ hj₁ hj₂).2.2.2.2.2.1
        have hpag : b_i.map p = b_j.map p := (lift_bridge_cut_agree b₁ hj₁ hi₁ hsub_j hj₂ hi₂
          hhr_j hhr hH₁ hH₂ hHP_j hmHP_j (b_i := b_i) (b_j := b_j) hb_i_val
          (fun τ hτK hτN ↦ by rw [← hpart_j]; exact hb_j_val τ hτK hτN) hp_K_j).2
        have ⟨hmp_j, hiff_j⟩ := hb_j_eq p hhpj hp_K_j
        have hcut_j : Cut (later (W := (L₁.world hH₁).carrier) (L₁.order hHj₁)
            ((L₁.cut hj₁ hi₁ hsub_j).extension H)) (L₁.order hH₁) := by
          have h1 : s₁.order hj = L₁.old hH₁ hj₁ hsub_j :=
            record_inj (((s₁.code hj).symm.trans (L₁.previous_value (L₁.empty hH₁) hj)).trans
              (L₁.old_live hH₁ _ _).code)
          have hc : Cut (L₁.old hH₁ hj₁ hsub_j) (L₁.order hH₁) := by
            rw [← h1, he₁]; exact s₁.toResult hl.1 (L₁.cut_mem hH₁) hj
          rw [L₁.old_eq hH₁ hj₁ hsub_j] at hc
          exact hc
        exact equiv_step_long b_i' hcut_j hhpj (hpag ▸ hmp_j)
          (fun J' hJ' ↦ by
            have hiff := hiff_j J' (CaptureMixed.generic_down _ hJ')
            change p ∈ J' ↔ b_i.map p ∈ J'
            rwa [hpag]) J hJ

end TopologyByExample.Forcing.CaptureFinal
