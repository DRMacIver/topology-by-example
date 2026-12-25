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
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transfer and cut-equivalence across `CaptureSymmetry.SourceData`

Connects `CaptureSymmetry.SourceData` to `CaptureFinal.Models` natively on
`Elementary.PaneBridge`:
- `hasAleph2CC_of_kappaCC`, `hasAleph2CC_of_hasCCC`, `hasAleph2CC_of_cut`, `noNew_of_quiet`,
- `source_small`, `layout_order_aleph2CC`, `aleph2In_eq_of_aleph2CC`,
- `world_eq_of_hor_eq`, `lift_bridge_cut_agree`, `bridge_fix_order_record`,
  `bridge_fix_hor_pat`, `bridgeCastRight`,
- `pane_old_values`, `pane_earlier`, `short_cofinal_in_pane`,
- `equiv_of_same_at_cut`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- Convert `HasKappaCC W Q (aleph2In W)` to `HasAleph2CC W Q`. -/
theorem hasAleph2CC_of_kappaCC {W : Set ZFSet.{u}} [TransitiveModel W]
    {Q : ForcingPoset W} (h : HasKappaCC W Q (aleph2In W)) : HasAleph2CC W Q := by
  intro A hA ha
  obtain ⟨δ, hδ, hi⟩ := h A hA ha
  exact hasInjectionIn_trans hA (TransitiveModel.trans aleph2In_mem hδ) aleph1In_mem hi
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)

/-- `HasCCC` implies `HasAleph2CC`. -/
theorem hasAleph2CC_of_hasCCC {W : Set ZFSet.{u}} [TransitiveModel W]
    {Q : ForcingPoset W} (h : HasCCC W Q) : HasAleph2CC W Q := fun A hA ha ↦
  hasInjectionIn_trans hA omega_mem aleph1In_mem (h A hA ha)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A complete suborder of an `ℵ₂`-cc forcing is `ℵ₂`-cc. -/
theorem hasAleph2CC_of_cut {W : Set ZFSet.{u}} [TransitiveModel W]
    {P Q : ForcingPoset W} (c : Cut Q P) (h : HasAleph2CC W P) : HasAleph2CC W Q :=
  fun A hA ⟨hsub, hanti⟩ ↦ h A hA ⟨fun _ hx ↦ c.sub (hsub hx),
    fun _ hx y hy hne hc ↦ hanti _ hx y hy hne ((c.compat (hsub hx) (hsub hy)).mp hc)⟩

/-- Convert `CaptureMarks.Quiet Q` to `NoNewReals.NoNew Q`. -/
theorem noNew_of_quiet {W : CTM.{u}} {Q : ForcingPoset W.carrier} (h : Quiet Q) :
    NoNewReals.NoNew Q :=
  fun _ hG _ hA _ hX hs hc ↦ (h _ hG).old _ hA _ hX hs hc

/-- `aleph2In` preservation under an `ℵ₂`-cc forcing that preserves `aleph1In`. -/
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

/-- Every proper horizontal cut of `sd.toSource.layout hg` has size at most `ℵ₁`. -/
theorem source_small {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    CapturePairing.Small (sd.toSource.layout hg) := by
  let N := M.extend _ hg
  have h1 : aleph1In N.carrier = aleph1In M.carrier := sd.toSource.first hg
  have h2 : aleph2In N.carrier = aleph2In M.carrier := sd.toSource.second hg
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  intro i hi hδ; rw [h2] at hi
  obtain ⟨U, hUM, hUsz, hUp⟩ := exists_ground_hor_pool hP.ch aleph2In_mem hi
  have hPsub : ((sd.toSource.layout hg).hor hδ).P ⊆ U := hUp G hg (sd.chainAt hg) hδ
  refine ⟨((sd.toSource.layout hg).hor hδ).P, ((sd.toSource.layout hg).hor hδ).P_mem,
    subset_rfl, fun p hp ↦ ⟨p, hp, ((sd.toSource.layout hg).hor hδ).le_refl p hp⟩, ?_⟩
  rw [h1]
  exact hasInjectionIn_trans ((sd.toSource.layout hg).hor hδ).P_mem (hsub hUM)
    (hsub aleph1In_mem) (hasInjectionIn_of_subset ((sd.toSource.layout hg).hor hδ).P_mem hPsub)
    (let ⟨f, hf, hinj⟩ := hUsz; ⟨f, hsub hf, hinj⟩)

/-- `Layout.order` at a cut `i` is `ℵ₂`-cc. -/
theorem layout_order_aleph2CC {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hG : (sd.toSource.layout hg).Guided X₁)
    {i : ZFSet.{u}} (hi : i ∈ (sd.toSource.layout hg).δ)
    (hia : i ⊆ aleph2In (M.extend _ hg).carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric ((sd.toSource.layout hg).hor hi) H) :
    HasAleph2CC ((sd.toSource.layout hg).world hH).carrier ((sd.toSource.layout hg).order hH) := by
  let N := M.extend _ hg
  have hκδ : aleph2In N.carrier ∈ (sd.toSource.layout hg).δ := by
    rw [sd.toSource.second hg]; exact sd.toSource.last hg
  have hcc := CaptureAlignLimit.chain_at hG (symPrep_ch hP.ch aleph2In_mem hg) hκδ
    (source_small sd hg) (fun _ hj _ ↦ hG.preserved hj) hia hH
  have hhor_ccc := (sd.chainAt hg).hor_ccc hi
  have h2_eq := aleph2In_eq_of_aleph2CC ((sd.toSource.layout hg).hor hi)
    (hasAleph2CC_of_hasCCC hhor_ccc) hH (ccc_preserves_aleph1 _ hhor_ccc hH)
  exact hasAleph2CC_of_kappaCC (h2_eq.symm ▸ hcc)

/-- `L₁.world hH₁ = L₂.world hH₂` when `N₁ = N₂` and `L₁.hor hi₁ = L₂.hor hi₂`. -/
theorem world_eq_of_hor_eq {N₁ N₂ : CTM.{u}} (hN : N₁ = N₂)
    {L₁ : Layout N₁} {L₂ : Layout N₂} {i : ZFSet.{u}}
    (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ) (hhor : record (L₁.hor hi₁) = record (L₂.hor hi₂))
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H) :
    (L₁.world hH₁).carrier = (L₂.world hH₂).carrier := by
  subst hN
  change genericExtension N₁.carrier (L₁.hor hi₁).P H =
    genericExtension N₁.carrier (L₂.hor hi₂).P H
  rw [record_inj hhor]

/-- Transport a `PaneBridge` along equal right-hand carrier sets without changing `map`. -/
def bridgeCastRight {V W W' : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] [TransitiveModel W'] {θ K : ZFSet.{u}}
    (h : W = W') (b : PaneBridge V W θ K) : PaneBridge V W' θ K where
  toElemBridge := {
    source := b.source
    target := h ▸ b.target
    map := b.map
    image := fun hx ↦ by subst h; exact b.image hx
    transfer := fun φ ρ hρ ↦ by subst h; exact b.transfer φ ρ hρ
  }
  pane := b.pane
  fixed := b.fixed
  first_fix := b.first_fix

/-- A lifted bridge along cut `hi` agrees with one lifted along an earlier cut `hj` on
`genericSubmodel (L.hor hj) K₁ (part (L.hor hj) H)`. -/
theorem lift_bridge_cut_agree {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂} (b₁ : PaneBridge N₁.carrier N₂.carrier θ K₁)
    {j i : ZFSet.{u}} (hj₁ : j ∈ L₁.δ) (hi₁ : i ∈ L₁.δ) (hs : j ⊆ i)
    (hj₂ : j ∈ L₂.δ) (hi₂ : i ∈ L₂.δ)
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    (hjP : (L₁.hor hj₁).P ∈ K₁) (hmap_jP : b₁.map (L₁.hor hj₁).P = (L₂.hor hj₂).P)
    {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    {b_i : PaneBridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
      (genericSubmodel (L₁.hor hi₁) K₁ H)}
    {b_j : PaneBridge W₁ W₂ θ (genericSubmodel (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H))}
    (hb_i : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hb_j : ∀ τ ∈ K₁, IsName (L₁.hor hj₁).P τ →
      b_j.map (val (part (L₁.hor hj₁) H) τ) = val (part (L₂.hor hj₂) H) (b₁.map τ))
    {x : ZFSet.{u}} (hx : x ∈ genericSubmodel (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H)) :
    x ∈ genericSubmodel (L₁.hor hi₁) K₁ H ∧ b_i.map x = b_j.map x := by
  have hj_gen := (L₁.cut hj₁ hi₁ hs).generic hH₁
  obtain ⟨τ, hτK, hτN, rfl⟩ := (mem_genericSubmodel_iff (L₁.hor hj₁) hj_gen.one_mem).mp hx
  obtain ⟨hτNi, hτv⟩ := CaptureStages.lift (L₁.cut hj₁ hi₁ hs) hτN (G := H)
  have hbτN : IsName (L₂.hor hj₂).P (b₁.map τ) := hmap_jP ▸ b₁.name hjP hτK hτN
  have hbτv : val (part (L₂.hor hj₂) H) (b₁.map τ) = val H (b₁.map τ) :=
    (CaptureStages.lift (L₂.cut hj₂ hi₂ hs) hbτN (G := H)).2
  exact ⟨(mem_genericSubmodel_iff (L₁.hor hi₁) hH₁.one_mem).mpr ⟨τ, hτK, hτNi, hτv.symm⟩, by
    rw [hτv, hb_i τ hτK hτNi, ← hbτv, ← hb_j τ hτK hτN, hτv]⟩

/-- `b_i` fixes `record (L₁.order hH₁)` once `b₁.map (L₁.code i) = L₂.code i` and
`record (L₁.order hH₁) = record (L₂.order hH₂)`. -/
theorem bridge_fix_order_record {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂} (b₁ : PaneBridge N₁.carrier N₂.carrier θ K₁)
    {i : ZFSet.{u}} (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    {H : Set ZFSet.{u}} (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H)
    {b_i : PaneBridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
      (genericSubmodel (L₁.hor hi₁) K₁ H)}
    (hb_i : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ))
    (hcodeK : L₁.code i ∈ K₁) (hmap_code : b₁.map (L₁.code i) = L₂.code i)
    (hord_eq : record (L₁.order hH₁) = record (L₂.order hH₂)) :
    record (L₁.order hH₁) ∈ genericSubmodel (L₁.hor hi₁) K₁ H ∧
      b_i.map (record (L₁.order hH₁)) = record (L₁.order hH₁) := by
  have hcodeN : IsName (L₁.hor hi₁).P (L₁.code i) := (L₁.name hi₁).isName
  have hv₁ : val H (L₁.code i) = record (L₁.order hH₁) := (L₁.live hH₁).code
  have hv₂ : val H (L₂.code i) = record (L₂.order hH₂) := (L₂.live hH₂).code
  exact ⟨(mem_genericSubmodel_iff (L₁.hor hi₁) hH₁.one_mem).mpr ⟨L₁.code i, hcodeK, hcodeN, hv₁⟩,
    by rw [← hv₁, hb_i _ hcodeK hcodeN, hmap_code, hv₂, ← hord_eq, hv₁]⟩

/-- A `PaneBridge` mapping `L₁.E, L₁.T` to `L₂.E, L₂.T` maps the horizontal and pattern
records and parts at every `i ∈ a ∩ K₁` and fixes all simple horizontal conditions. -/
theorem bridge_fix_hp_below {N₁ : CTM.{u}} {L₁ L₂ : Layout N₁} {θ K₁ a : ZFSet.{u}}
    (ha : a ∈ aleph2In N₁.carrier)
    (hrec_eq : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧ record (L₁.pat hi₁) = record (L₂.pat hi₂))
    (hreal₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ p ∈ (L₁.hor hi).P, Simple N₁.carrier p)
    (b₁ : PaneBridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    {i : ZFSet.{u}} (hia : i ∈ a) (hiK : i ∈ K₁) (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ) :
    record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧ record (L₁.pat hi₁) = record (L₂.pat hi₂) ∧
    (L₁.hor hi₁).P ∈ K₁ ∧ (L₁.hor hi₁).le ∈ K₁ ∧ (L₁.hor hi₁).one ∈ K₁ ∧
    b₁.map (L₁.hor hi₁).P = (L₂.hor hi₂).P ∧ b₁.map (L₁.hor hi₁).le = (L₂.hor hi₂).le ∧
    b₁.map (L₁.hor hi₁).one = (L₂.hor hi₂).one ∧
    (L₁.pat hi₁).P ∈ K₁ ∧ (L₁.pat hi₁).le ∈ K₁ ∧ (L₁.pat hi₁).one ∈ K₁ ∧
    b₁.map (L₁.pat hi₁).P = (L₂.pat hi₂).P ∧ b₁.map (L₁.pat hi₁).le = (L₂.pat hi₂).le ∧
    b₁.map (L₁.pat hi₁).one = (L₂.pat hi₂).one ∧
    (∀ p ∈ (L₁.hor hi₁).P, p ∈ K₁ → b₁.map p = p) := by
  have hmapi : b₁.map i = i := b₁.ordinal hiK (isOrdinal_aleph2In.mem_trans hia ha)
  obtain ⟨hhr, hpr⟩ := hrec_eq i ((isOrdinal_aleph2In.mem ha).subset_of_mem hia) hi₁ hi₂
  have hhrK : record (L₁.hor hi₁) ∈ K₁ := L₁.read hi₁ ▸ b₁.source.lookup hEK hiK
  have hprK : record (L₁.pat hi₁) ∈ K₁ := L₁.tail hi₁ ▸ b₁.source.lookup hTK hiK
  have hmhr : b₁.map (record (L₁.hor hi₁)) = record (L₂.hor hi₂) := by
    rw [← L₁.read hi₁, ← L₂.read hi₂, b₁.lookup hEK hiK, hmapE, hmapi]
  have hmpr : b₁.map (record (L₁.pat hi₁)) = record (L₂.pat hi₂) := by
    rw [← L₁.tail hi₁, ← L₂.tail hi₂, b₁.lookup hTK hiK, hmapT, hmapi]
  obtain ⟨hHP, hHL⟩ := b₁.source.unpair hhrK; obtain ⟨hHLe, hH1⟩ := b₁.source.unpair hHL
  rw [record, triple, b₁.pair hHP hHL, b₁.pair hHLe hH1] at hmhr
  simp only [record, triple, ZFSet.pair_inj] at hmhr
  obtain ⟨hPP, hPL⟩ := b₁.source.unpair hprK; obtain ⟨hPLe, hP1⟩ := b₁.source.unpair hPL
  rw [record, triple, b₁.pair hPP hPL, b₁.pair hPLe hP1] at hmpr
  simp only [record, triple, ZFSet.pair_inj] at hmpr
  exact ⟨hhr, hpr, hHP, hHLe, hH1, hmhr.1, hmhr.2.1, hmhr.2.2,
    hPP, hPLe, hP1, hmpr.1, hmpr.2.1, hmpr.2.2,
    fun p hp hpK ↦ bridge_simple b₁ hpK (hreal₁ i hia hi₁ p hp)⟩

/-- An `ℵ₂`-cc extension adds no new elements of any set in the earlier generic submodel. -/
theorem pane_old_values {N : CTM.{u}} {P Q : ForcingPoset N.carrier} {θ K : ZFSet.{u}}
    (c : Cut P Q) (h₀ : Pane N.carrier θ K) (hQ : Fits Q θ)
    (hQP : Q.P ∈ K) (hQL : Q.le ∈ K) (_hQ1 : Q.one ∈ K)
    (hQcc : HasAleph2CC N.carrier Q) {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    {A x : ZFSet.{u}}
    (hA : A ∈ genericSubmodel P K (part P G)) (hx : x ∈ genericSubmodel Q K G) (hxa : x ∈ A) :
    x ∈ genericSubmodel P K (part P G) := by
  have hpG := c.generic hG
  obtain ⟨a, haK, haN, rfl⟩ := (mem_genericSubmodel_iff P hpG.one_mem).mp hA
  obtain ⟨haNQ, haV⟩ := CaptureStages.lift c haN (G := G)
  obtain ⟨τ, hτK, hτN, rfl⟩ := (mem_genericSubmodel_iff Q hG.one_mem).mp hx
  have hmem : val G τ ∈ val G a := haV ▸ hxa
  have hdomK : dom a ∈ K := by
    have hs {y : ZFSet.{u}} (hy : y ∈ HThetaSpace N.carrier θ) :=
      sUnion_mem_heredCardLtIn h₀.mem h₀.regular h₀.omega hy
    have hdm : dom a ∈ HThetaSpace N.carrier θ :=
      h₀.subset (dom_mem (h₀.inside haK)) (hs (hs (h₀.member haK))) fun z hz ↦ by
        obtain ⟨p, hp⟩ := mem_dom.mp hz
        exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hp,
          ZFSet.mem_pair.mpr (.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
    have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ZFSet.pair z p ∈ ρ 2) ∧
        (∀ pr ∈ ρ 2, ∃ z p, pr = ZFSet.pair z p ∧ z ∈ ρ 0) :=
      ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 4))).and
        (PureDelta0.ball 2 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 3)))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
    obtain ⟨d, hdK, hde⟩ := h₀.find hpd [Q.P, a] (by simp [hQP, haK]) (P := fun d ↦ d = dom a)
      (fun d _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ by
          rw [mem_dom]; constructor
          · intro hz; obtain ⟨p, _, hp⟩ := h1 z hz; exact ⟨p, hp⟩
          · rintro ⟨p, hp⟩
            obtain ⟨z', p', he, hzd⟩ := h2 (ZFSet.pair z p) hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hzd,
        fun he ↦ by
          subst he; exact ⟨fun z hz ↦ by
              obtain ⟨p, hp⟩ := mem_dom.mp hz
              obtain ⟨_, _, he', hpQ, -⟩ := isName_iff.mp haNQ _ hp
              exact ⟨p, (ZFSet.pair_inj.mp he').2 ▸ hpQ, hp⟩,
            fun pr hpr ↦ by
              obtain ⟨z, p, rfl, -, -⟩ := isName_iff.mp haNQ _ hpr
              exact ⟨z, p, rfl, mem_dom.mpr ⟨p, hpr⟩⟩⟩⟩) ⟨dom a, hdm, rfl⟩
    exact hde ▸ hdK
  obtain ⟨ψEq, hψEq⟩ := Elementary.formula.{u} (.eq 0 1)
  obtain ⟨ψNM, hψNM⟩ := Elementary.formula.{u} (.not (.mem 0 1))
  let shNM : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 3 | _ => 5
  let shW : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0
  have hD₀_def {q : ZFSet.{u}} (hqH : q ∈ HThetaSpace N.carrier θ) :
      ((∃ σ ∈ dom a, ForcesEq Q q τ σ) ∨
        ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a)) ↔
      Realize (HThetaSpace N.carrier θ)
        ((ZFFormula.ex ((ZFFormula.mem 0 5).and (ψEq.reindex
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | _ => 0)))).or (ψNM.reindex shNM))
        (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) := by
    simp only [realize_or, realize_ex, realize_and, realize_mem, realize_reindex,
      envCons_zero, envCons_succ, envOfList]
    refine or_congr (exists_congr fun σ ↦ ⟨fun ⟨hσ, hF⟩ ↦ ?_, fun ⟨hσH, hσ, hR⟩ ↦ ⟨hσ, ?_⟩⟩) ?_
    · have hσH := h₀.down (h₀.member hdomK) hσ
      refine ⟨hσH, hσ, ?_⟩
      have h1 := (hψEq Q hQ hqH (ρ := fun | 0 => τ | _ => σ)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact hσH])).mpr hF
      have he : envCons σ (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) ∘
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | _ => 0) =
          args Q q (fun | 0 => τ | _ => σ) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [args, envCons]
      rwa [he]
    · have he : envCons σ (envCons q (envOfList [Q.P, Q.le, τ, dom a, a])) ∘
          (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | _ => 0) =
          args Q q (fun | 0 => τ | _ => σ) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [args, envCons]
      rw [he] at hR
      exact (hψEq Q hQ hqH (ρ := fun | 0 => τ | _ => σ)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact hσH])).mp hR
    · have he : envCons q (envOfList [Q.P, Q.le, τ, dom a, a]) ∘ shNM =
          args Q q (fun | 0 => τ | _ => a) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [args, envCons, shNM]
      rw [he]
      exact (hψNM Q hQ hqH (ρ := fun | 0 => τ | _ => a)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])).symm
  let D₀ := ZFSet.sep (fun q ↦
    (∃ σ ∈ dom a, ForcesEq Q q τ σ) ∨
    ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a)) Q.P
  have hD₀m : D₀ ∈ N.carrier := by
    have h1 : Definable1 N.carrier fun q ↦ ∃ σ ∈ dom a, ForcesEq Q q τ σ := by
      have hdomM := h₀.inside hdomK
      have hτM := h₀.inside hτK
      have hF : DefinablePred N.carrier fun ρ : ℕ → ZFSet.{u} ↦
          ForcesEq Q (ρ 1) τ (ρ 0) :=
        (((definable3_forcesEq Q).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hτM).of_iff
          fun _ _ ↦ by simp [envCons]
      have hmemD : DefinablePred N.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ dom a :=
        (((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hdomM).of_iff
          fun _ _ ↦ by simp [envCons])
      exact (DefinablePred.ex (hmemD.and hF)).of_iff fun ρ _ ↦
        ⟨fun ⟨σ, _, hσd, hσF⟩ ↦ ⟨σ, hσd, hσF⟩,
         fun ⟨σ, hσd, hσF⟩ ↦ ⟨σ, TransitiveModel.trans hdomM hσd, hσd, hσF⟩⟩
    have h2 : Definable1 N.carrier fun q ↦
        ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a) :=
      definable1_forcesInHTheta Q hQ.mem (.not (.mem 0 1))
        (ρ := fun | 0 => τ | _ => a)
        (fun i ↦ by cases i <;> [exact h₀.inside hτK; exact h₀.inside haK])
    exact sep_mem_of_definable (P := fun q ↦
      (∃ σ ∈ dom a, ForcesEq Q q τ σ) ∨
      ForcesInHTheta Q θ (.not (.mem 0 1)) q (fun | 0 => τ | _ => a))
      (DefinablePred.or h1 h2) Q.P_mem
  have hD₀K : D₀ ∈ K :=
    elemSubmodel_sep_mem h₀.elem (heredCardLtIn_isTransitive hQ.mem hQ.regular.1)
      (h₀.listed (l := [Q.P, Q.le, τ, dom a, a]) fun y hy ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl | rfl | rfl
        exacts [hQP, hQL, hτK, hdomK, haK]) hQP
      (h₀.subset hD₀m (h₀.member hQP) ZFSet.sep_subset) ZFSet.sep_subset fun q hqP ↦
        ZFSet.mem_sep.trans ((and_iff_right hqP).trans (hD₀_def (h₀.down (h₀.member hQP) hqP)))
  have hD₀d : Q.IsDense D₀ := fun u huP ↦ by
    obtain ⟨G', hG', huG'⟩ := exists_generic N Q huP
    by_cases hm : val G' τ ∈ val G' a
    · obtain ⟨σ, q, hσa, -, hval⟩ := mem_val.mp hm
      have hσd : σ ∈ dom a := mem_dom.mpr ⟨q, hσa⟩
      have hσN := (CaptureStages.lift c (CaptureMixed.component haN σ hσd) (G := G')).1
      obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG' (.eq 0 1) (ρ := fun | 0 => τ | _ => σ)
        (fun i ↦ by cases i <;> [exact h₀.inside hτK;
          exact TransitiveModel.trans (dom_mem (h₀.inside haK)) hσd])
        (fun i ↦ by cases i <;> [exact hτN; exact hσN])).mp (hval.symm : val G' τ = val G' σ)
      obtain ⟨w, hwG', hwr, hwu⟩ := hG'.directed hrG' huG'
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hG'.subset hwG', .inl ⟨σ, hσd, hrF.mono hwr⟩⟩, hwu⟩
    · obtain ⟨r, hrG', hrF⟩ := (truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power
        hG' (.not (.mem 0 1)) (ρ := fun | 0 => τ | _ => a)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])
        (fun i ↦ by cases i <;> [exact hτN; exact haNQ])).mp hm
      obtain ⟨w, hwG', hwr, hwu⟩ := hG'.directed hrG' huG'
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hG'.subset hwG', .inr (hrF.mono hwr)⟩, hwu⟩
  have hgen := isNGenericIn_one_of_aleph2CC h₀ hQP hQL hQcc
  obtain ⟨q, hqG, hqDK⟩ :=
    generic_meets_dense_inter_submodel Q h₀.internal hD₀m hD₀K ZFSet.sep_subset hD₀d hgen hG
      hG.one_mem
  obtain ⟨hqD₀, hqK⟩ := ZFSet.mem_inter.mp hqDK
  rcases (ZFSet.mem_sep.mp hqD₀).2 with ⟨σ₀, hσ₀d, hF₀⟩ | hnot
  · have hσ₀H := h₀.down (h₀.member hdomK) hσ₀d
    have hsat : ∃ σ ∈ HThetaSpace N.carrier θ,
        Realize (HThetaSpace N.carrier θ) ((ZFFormula.mem 0 5).and (ψEq.reindex shW))
          (envCons σ (envOfList [Q.P, Q.le, q, τ, dom a])) := by
      refine ⟨σ₀, hσ₀H, hσ₀d, (realize_reindex _ _ _ _).mpr ?_⟩
      have he : envCons σ₀ (envOfList [Q.P, Q.le, q, τ, dom a]) ∘ shW =
          args Q q (fun | 0 => τ | _ => σ₀) := by
        funext i; rcases i with _ | _ | _ | _ | _ <;> simp [args, envCons, shW]
      rw [he]
      exact (hψEq Q hQ (h₀.member hqK) (ρ := fun | 0 => τ | _ => σ₀)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact hσ₀H])).mpr hF₀
    obtain ⟨σ, hσK, hσd, hσR⟩ := elemSubmodel_witness h₀.elem
      (h₀.listed (by simp [hQP, hQL, hqK, hτK, hdomK])) hsat
    have he : envCons σ (envOfList [Q.P, Q.le, q, τ, dom a]) ∘ shW =
        args Q q (fun | 0 => τ | _ => σ) := by
      funext i; rcases i with _ | _ | _ | _ | _ <;> simp [args, envCons, shW]
    have hσF : ForcesEq Q q τ σ :=
      (hψEq Q hQ (h₀.member hqK) (ρ := fun | 0 => τ | _ => σ)
        (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member hσK])).mp
          (by rw [← he]; exact (realize_reindex _ _ _ _).mp hσR)
    have hσN : IsName P.P σ := CaptureMixed.component haN σ hσd
    have hσL := CaptureStages.lift c hσN (G := G)
    have heq := (truth_lemma hG (.eq 0 1) (ρ := fun | 0 => τ | _ => σ)
      (fun i ↦ by cases i <;> [exact h₀.inside hτK; exact h₀.inside hσK])
      (fun i ↦ by cases i <;> [exact hτN; exact hσL.1])).mpr ⟨q, hqG, hσF⟩
    exact (mem_genericSubmodel_iff P hpG.one_mem).mpr ⟨σ, hσK, hσN, hσL.2.trans heq.symm⟩
  · exact (((truth_lemma_heredCardLtIn N Q hQ.mem hQ.regular hQ.omega hQ.power hG (.not (.mem 0 1))
      (ρ := fun | 0 => τ | _ => a)
      (fun i ↦ by cases i <;> [exact h₀.member hτK; exact h₀.member haK])
      (fun i ↦ by cases i <;> [exact hτN; exact haNQ])).mpr ⟨q, hqG, hnot⟩) hmem).elim

/-- At a long limit `i`, every condition in `(L.order hH).P ∩ K` belongs to `(L.old hH hj).P`
for some `j ∈ i ∩ K`. -/
theorem pane_earlier {N : CTM.{u}} {L : Layout N} {θ K i p : ZFSet.{u}}
    {hi : i ∈ L.δ} {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hi) H)
    (h₀ : Pane (L.world hH).carrier θ K)
    (hl : Limit i) (hn : ¬ Short (L.world hH).carrier i)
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
  have hfn : IsFunction (val H (L.previousNames i)) :=
    ⟨fun z hz ↦ by obtain ⟨k, -, rfl⟩ := (mem_values (L.empty hH)).mp hz; exact ⟨k, _, rfl⟩,
     fun a b₁ b₂ h₁ h₂ ↦ by
       obtain ⟨k₁, -, e₁⟩ := (mem_values (L.empty hH)).mp h₁
       obtain ⟨k₂, -, e₂⟩ := (mem_values (L.empty hH)).mp h₂
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
       obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp e₂; rw [he]⟩
  have hprev_eq {j : ZFSet.{u}} (hj : j ∈ i) :
      ZFSet.pair j (record (L.old hH (L.ord.mem_trans hj hi)
        ((L.ord.mem hi).subset_of_mem hj))) ∈ val H (L.previousNames i) := by
    have h2 : apply (val H (L.previousNames i)) j =
        record (L.old hH (L.ord.mem_trans hj hi) ((L.ord.mem hi).subset_of_mem hj)) :=
      (L.previous_value (L.empty hH) hj).trans (L.old_live hH _ _).code
    have hdom : j ∈ dom (val H (L.previousNames i)) :=
      mem_dom.mpr ⟨val H (L.code j), (mem_values (L.empty hH)).mpr
        ⟨j, hj, by rw [table_apply _ _ _ hj]⟩⟩
    rw [← h2]; exact pair_apply_mem hfn hdom
  obtain ⟨j, hjK, hj, r, -, hjr, P', L', o', rfl, hpP'⟩ :=
    h₀.find hpd [i, val H (L.previousNames i), p]
      (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl; exacts [hiK, hprevK, hpK])
      (P := fun j ↦ j ∈ i ∧ ∃ r ∈ ran (val H (L.previousNames i)),
        ZFSet.pair j r ∈ val H (L.previousNames i) ∧
        ∃ P' L' o', r = ZFSet.pair P' (ZFSet.pair L' o') ∧ p ∈ P')
      (fun _ _ ↦ Iff.rfl)
      ⟨j₀, h₀.down (h₀.member hiK) hj₀, hj₀, _, mem_ran.mpr ⟨j₀, hprev_eq hj₀⟩,
        hprev_eq hj₀, _, _, _, rfl, hmem₀⟩
  exact ⟨j, hjK, hj, (ZFSet.pair_inj.mp (hfn.2 j _ _ hjr (hprev_eq hj))).1 ▸ hpP'⟩

/-- If `Short W i` and `i ∈ K`, there is a cofinal sequence `f : ℕ → i ∩ K`. -/
theorem short_cofinal_in_pane {W : Set ZFSet.{u}} [TransitiveModel W] {θ K i : ZFSet.{u}}
    (h₀ : Pane W θ K) (_hio : i.IsOrdinal) (hi0 : ∅ ∈ i)
    (hs : Short W i) (hiK : i ∈ K) :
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
  have hφH : φ ∈ HThetaSpace W θ := h₀.subset hφW
    (h₀.toHThetaSize.prod (h₀.member h₀.omega_in) (h₀.member hiK)) hφ_sub
  have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
      ∀ j ∈ ρ 2, ∃ m ∈ ρ 1, ∃ x ∈ ρ 2, ZFSet.pair m x ∈ ρ 0 ∧ j ∈ x := by pure_delta0
  obtain ⟨g, hgK, hgfn, hgcof⟩ := h₀.find hpd [ZFSet.omega, i] (by simp [h₀.omega_in, hiK])
    (P := fun g ↦ ZFSet.IsFunc ZFSet.omega i g ∧
      ∀ j ∈ i, ∃ m ∈ ZFSet.omega, ∃ x ∈ i, ZFSet.pair m x ∈ g ∧ j ∈ x)
    (fun _ _ ↦ Iff.rfl)
    ⟨φ, hφH, ⟨hφ_sub, hφs.1.2⟩, fun j hj ↦ by
      obtain ⟨x, hxX, hjx⟩ := ZFSet.mem_sUnion.mp (hiU ▸ hj)
      obtain ⟨m, hm, hmx⟩ := hφs.2 x hxX
      exact ⟨m, hm, x, hXi hxX, hmx, hjx⟩⟩
  refine ⟨fun n ↦ apply g (zfNat n), fun n ↦
    ⟨apply_mem_codomain hgfn (zfNat_mem_omega n),
     h₀.lookup hgK (h₀.omega_sub (zfNat_mem_omega n))⟩, fun j hj ↦ ?_⟩
  obtain ⟨m, hm, x, -, hmx, hjx⟩ := hgcof j hj
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  have hx : apply g (zfNat n) = x := apply_eq_of_mem (isFunction_of_isFunc hgfn) hmx
  exact ⟨n, by change j ∈ apply g (zfNat n); rwa [hx]⟩

/-- Shared hypothesis bundle for `equiv_of_same_at_cut` and its step lemmas. -/
structure SameAtCutData (N₁ : CTM.{u}) (L₁ L₂ : Layout N₁)
    (X₁ θ K₁ a : ZFSet.{u}) where
  /-- Guiding set for `L₁`. -/
  hX₁ : L₁.Guided X₁
  /-- Cut bound `a ∈ ω₂`. -/
  ha : a ∈ aleph2In N₁.carrier
  /-- Horizontal and pattern record equality up to `a`. -/
  hrec_eq : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
    record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧ record (L₁.pat hi₁) = record (L₂.pat hi₂)
  /-- `L₁` uses `markAll`. -/
  hrecipe₁ : L₁.recipe = markAll
  /-- Vertical order record equality up to `a`. -/
  hord_same : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
    ∀ H (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H),
      record (L₁.order hH₁) = record (L₂.order hH₂)
  /-- Horizontal posets of `L₁` are ccc. -/
  hhor_cc₁ : ∀ {i} (hi : i ∈ L₁.δ), HasCCC N₁.carrier (L₁.hor hi)
  /-- Horizontal posets of `L₂` are ccc. -/
  hhor_cc₂ : ∀ {i} (hi : i ∈ L₂.δ), HasCCC N₁.carrier (L₂.hor hi)
  /-- Vertical posets of `L₁` below `a` are `ℵ₂`-cc. -/
  hord_cc₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ) H (hH : IsGeneric (L₁.hor hi) H),
    HasAleph2CC (L₁.world hH).carrier (L₁.order hH)
  /-- Horizontal conditions of `L₁` below `a` are simple. -/
  hreal₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ p ∈ (L₁.hor hi).P, Simple N₁.carrier p
  /-- Pattern conditions of `L₁` below `a` are simple. -/
  hpat₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ t ∈ (L₁.pat hi).P, Simple N₁.carrier t
  /-- Ground `PaneBridge` mapping `L₁.{E,T}` to `L₂.{E,T}`. -/
  b₁ : PaneBridge N₁.carrier N₁.carrier θ K₁
  /-- `L₁.E ∈ K₁`. -/
  hEK : L₁.E ∈ K₁
  /-- `L₁.T ∈ K₁`. -/
  hTK : L₁.T ∈ K₁
  /-- `b₁.map L₁.E = L₂.E`. -/
  hmapE : b₁.map L₁.E = L₂.E
  /-- `b₁.map L₁.T = L₂.T`. -/
  hmapT : b₁.map L₁.T = L₂.T
  /-- `b₁` maps `L₁.code i` to `L₂.code i` on `a ∩ K₁`. -/
  hcode_map : ∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i
  /-- `b₁` maps `L₁.previousNames i` to `L₂.previousNames i` on `a ∩ K₁`. -/
  hprev_map : ∀ i ∈ a, i ∈ K₁ →
    L₁.previousNames i ∈ K₁ ∧ b₁.map (L₁.previousNames i) = L₂.previousNames i
  /-- `L₁.hor hi` fits in `H(θ)`. -/
  hhor_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ, Fits (L₁.hor hi) θ
  /-- `L₂.hor hi` fits in `H(θ)`. -/
  hhor_fits' : ∀ i ∈ a, ∀ hi : i ∈ L₂.δ, Fits (L₂.hor hi) θ
  /-- `L₁.order hH` fits in `H(θ)`. -/
  hord_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ, ∀ H (hH : IsGeneric (L₁.hor hi) H), Fits (L₁.order hH) θ
  /-- `binPairs` powersets lie in `H(θ)` at every cut below `a`. -/
  hfins_ok : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ, ∀ H (hH : IsGeneric (L₁.hor hi) H),
    ∀ J (hJ : IsGeneric (L₁.order hH) J),
      let U := (L₁.world hH).extend _ hJ
      letI : TransitiveModel U.carrier := U.model
      powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
      powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ HThetaSpace U.carrier θ

set_option maxHeartbeats 400000 in
-- Short-limit case unfolds `Layout.earlier` / `s₁.code` across several cut bridges.
/-- Extracted short-limit case of `equiv_of_same_at_cut` to keep elaboration fast. -/
private theorem equiv_of_same_short_case {N₁ : CTM.{u}} {L₁ L₂ : Layout N₁}
    {X₁ θ K₁ a i : ZFSet.{u}} (d : SameAtCutData N₁ L₁ L₂ X₁ θ K₁ a)
    (hfix_hp : ∀ {x : ZFSet.{u}}, x ∈ a → x ∈ K₁ → ∀ (hx₁ : x ∈ L₁.δ) (hx₂ : x ∈ L₂.δ),
      record (L₁.hor hx₁) = record (L₂.hor hx₂) ∧ record (L₁.pat hx₁) = record (L₂.pat hx₂) ∧
      (L₁.hor hx₁).P ∈ K₁ ∧ (L₁.hor hx₁).le ∈ K₁ ∧ (L₁.hor hx₁).one ∈ K₁ ∧
      d.b₁.map (L₁.hor hx₁).P = (L₂.hor hx₂).P ∧ d.b₁.map (L₁.hor hx₁).le = (L₂.hor hx₂).le ∧
      d.b₁.map (L₁.hor hx₁).one = (L₂.hor hx₂).one ∧
      (L₁.pat hx₁).P ∈ K₁ ∧ (L₁.pat hx₁).le ∈ K₁ ∧ (L₁.pat hx₁).one ∈ K₁ ∧
      d.b₁.map (L₁.pat hx₁).P = (L₂.pat hx₂).P ∧ d.b₁.map (L₁.pat hx₁).le = (L₂.pat hx₂).le ∧
      d.b₁.map (L₁.pat hx₁).one = (L₂.pat hx₂).one ∧
      ∀ q ∈ (L₁.hor hx₁).P, q ∈ K₁ → d.b₁.map q = q)
    (hpres2_i : ∀ (H : Set ZFSet.{u}) (hi₁ : i ∈ L₁.δ) (hH₁ : IsGeneric (L₁.hor hi₁) H),
      aleph2In (N₁.extend (L₁.hor hi₁) hH₁).carrier = aleph2In N₁.carrier)
    (h2_sz : ∀ {x : ZFSet.{u}}, x ∈ aleph2In N₁.carrier →
      HasInjectionIn N₁.carrier x (aleph1In N₁.carrier))
    (ih : ∀ y ∈ i, y ∈ a → y ∈ K₁ → ∀ (hy₁ : y ∈ L₁.δ) (hy₂ : y ∈ L₂.δ)
      (H : Set ZFSet.{u}) (hH₁ : IsGeneric (L₁.hor hy₁) H) (hH₂ : IsGeneric (L₂.hor hy₂) H),
      ∃ b_y : PaneBridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
        (genericSubmodel (L₁.hor hy₁) K₁ H),
        (∀ τ ∈ K₁, IsName (L₁.hor hy₁).P τ → b_y.map (val H τ) = val H (d.b₁.map τ)) ∧
        (∀ x ∈ K₁, b_y.map x = d.b₁.map x) ∧
        ∀ q ∈ (L₁.order hH₁).P, q ∈ genericSubmodel (L₁.hor hy₁) K₁ H →
          b_y.map q ∈ (L₁.order hH₁).P ∧
          ∀ J, IsGeneric (L₁.order hH₁) J → (q ∈ J ↔ b_y.map q ∈ J))
    {hi₁ : i ∈ L₁.δ} {hi₂ : i ∈ L₂.δ} {H : Set ZFSet.{u}}
    {hH₁ : IsGeneric (L₁.hor hi₁) H} {hH₂ : IsGeneric (L₂.hor hi₂) H}
    (hia : i ∈ a) (hiK : i ∈ K₁) (hiκ : i ∈ aleph2In N₁.carrier)
    (hHP : (L₁.hor hi₁).P ∈ K₁) (hHL : (L₁.hor hi₁).le ∈ K₁) (hH1 : (L₁.hor hi₁).one ∈ K₁)
    (hhor_cc : HasAleph2CC N₁.carrier (L₁.hor hi₁))
    {b_i : PaneBridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
      (genericSubmodel (L₁.hor hi₁) K₁ H)}
    (hb_i_val : ∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (d.b₁.map τ))
    {b_i' : PaneBridge (L₁.world hH₁).carrier (L₁.world hH₁).carrier θ
      (genericSubmodel (L₁.hor hi₁) K₁ H)}
    (hb_i'_map : ∀ x, b_i'.map x = b_i.map x)
    (hOP : (L₁.order hH₁).P ∈ genericSubmodel (L₁.hor hi₁) K₁ H)
    (hOL : (L₁.order hH₁).le ∈ genericSubmodel (L₁.hor hi₁) K₁ H)
    (hmOP : b_i'.map (L₁.order hH₁).P = (L₁.order hH₁).P)
    (hmOL : b_i'.map (L₁.order hH₁).le = (L₁.order hH₁).le)
    (hl : Limit i)
    (hprev_K : val H (L₁.previousNames i) ∈ genericSubmodel (L₁.hor hi₁) K₁ H)
    (hmprev_val : b_i'.map (val H (L₁.previousNames i)) = val H (L₂.previousNames i))
    (hiK_i : i ∈ genericSubmodel (L₁.hor hi₁) K₁ H)
    (hsh : Short (L₁.world hH₁).carrier i)
    {p : ZFSet.{u}} (hp : p ∈ (L₁.order hH₁).P)
    (hpK : p ∈ genericSubmodel (L₁.hor hi₁) K₁ H)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (L₁.order hH₁) J) :
    p ∈ J ↔ b_i.map p ∈ J := by
  let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
  have he₁ : L₁.order hH₁ = s₁.result hl.1 (L₁.cut_mem hH₁) :=
    record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code)
  obtain ⟨f, hf_mem, hf_cof⟩ := short_cofinal_in_pane b_i'.pane (L₁.ord.mem hi₁) hl.1 hsh hiK_i
  let Q (n : ℕ) := s₁.order (hf_mem n).1
  have hQ_old (n : ℕ) : Q n = L₁.old hH₁ (L₁.ord.mem_trans (hf_mem n).1 hi₁)
      ((L₁.ord.mem hi₁).subset_of_mem (hf_mem n).1) :=
    record_inj (((s₁.code (hf_mem n).1).symm.trans
      (L₁.previous_value (L₁.empty hH₁) (hf_mem n).1)).trans (L₁.old_live hH₁ _ _).code)
  have hstep := equiv_step_short b_i' hOP hOL hmOP hmOL
    (he₁ ▸ (s₁.inverse hl.1 (L₁.cut_mem hH₁) hsh).toDetected) (Q := Q)
    (fun n _ hq ↦ (s₁.toDirect hl.1 (hf_mem n).1).sub hq)
    (fun q hq ↦ by
      obtain ⟨R, hR, hqR⟩ := (s₁.system hl.1).bounded q hq
      obtain ⟨b, hb⟩ := mem_dom.mp hR.index
      obtain ⟨j, hjb⟩ := mem_ran.mp hb
      have hj : j ∈ i := s₁.dom_eq ▸ mem_dom.mpr ⟨ZFSet.pair R.P b, hjb⟩
      have hR_eq := (ZFSet.pair_inj.mp ((apply_eq_of_mem s₁.fn hjb).symm.trans
        (s₁.code hj))).1
      obtain ⟨n, hjn⟩ := hf_cof j hj
      exact ⟨n, (s₁.chain hj (hf_mem n).1
        (((L₁.ord.mem hi₁).mem (hf_mem n).1).subset_of_mem hjn)
        (s₁.order hj) (Q n) (s₁.code hj) (s₁.code (hf_mem n).1)).sub (hR_eq ▸ hqR)⟩)
    (fun n ↦ by
      have hc := s₁.toResult hl.1 (L₁.cut_mem hH₁) (hf_mem n).1; rwa [← he₁] at hc)
    (fun n ↦ by
      have hj := (hf_mem n).1; have hjk := (hf_mem n).2
      have hja := (isOrdinal_aleph2In.mem d.ha).mem_trans hj hia
      have hj₁ := L₁.ord.mem_trans hj hi₁; have hj₂ := L₂.ord.mem_trans hj hi₂
      have hsub_n := (L₁.ord.mem hi₁).subset_of_mem hj
      have hhr_n := (d.hrec_eq (f n) ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja)
        hj₁ hj₂).1
      have hpart_n : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
        congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_n)
      have hHj₁ := (L₁.cut hj₁ hi₁ hsub_n).generic hH₁
      have hHn₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
        rw [hpart_n]; exact (L₂.cut hj₂ hi₂ hsub_n).generic hH₂
      have hQeq : record (Q n) = apply (val H (L₁.previousNames i)) (f n) :=
        (s₁.code hj).symm
      have hrK : record (Q n) ∈ genericSubmodel (L₁.hor hi₁) K₁ H :=
        hQeq ▸ b_i'.source.lookup hprev_K hjk
      have hmap_fn := b_i'.ordinal hjk (by
        rw [hpres2_i H hi₁ hH₁]; exact isOrdinal_aleph2In.mem_trans hja d.ha)
      have hQ_eq₂ : record (L₂.old hH₂ hj₂ hsub_n) = record (Q n) := by
        have hrec_later {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
            (hU : U₁ ⊆ U₂) (P : ForcingPoset U₁) : record (later P hU) = record P := rfl
        have h1 : record (L₁.old hH₁ hj₁ hsub_n) = record (L₁.order hHj₁) :=
          (congrArg record (L₁.old_eq hH₁ hj₁ hsub_n)).trans (hrec_later _ _)
        have h2 : record (L₂.old hH₂ hj₂ hsub_n) = record (L₂.order hHn₂) := by
          rw [(congrArg record (L₂.old_eq hH₂ hj₂ hsub_n)).trans (hrec_later _ _)]
          have he_ord : ∀ (S₁ S₂ : Set ZFSet.{u}) (hS : S₁ = S₂)
              (g₁ : IsGeneric (L₂.hor hj₂) S₁) (g₂ : IsGeneric (L₂.hor hj₂) S₂),
              record (L₂.order g₁) = record (L₂.order g₂) := by intro _ _ hS _ _; subst hS; rfl
          exact he_ord _ _ hpart_n.symm _ _
        rw [hQ_old n, h1, h2]
        exact (d.hord_same (f n) ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja) hj₁ hj₂
          _ hHj₁ hHn₂).symm
      have hmr : b_i'.map (record (Q n)) = record (Q n) := by
        rw [hQeq, b_i'.lookup hprev_K hjk, hmprev_val, hmap_fn,
          (L₂.previous_value (L₂.empty hH₂) hj).trans (L₂.old_live hH₂ hj₂ hsub_n).code,
          hQ_eq₂, hQeq]
      obtain ⟨hQP, hQL, _, hmQP, hmQL, _⟩ := bridge_fix_record_parts b_i' hrK hmr
      exact ⟨hQP, hQL, hmQP, hmQL⟩)
    (fun n ↦ by
      have hc := s₁.toResult hl.1 (L₁.cut_mem hH₁) (hf_mem n).1; rw [← he₁] at hc
      exact hasAleph2CC_of_cut hc (d.hord_cc₁ i hia hi₁ H hH₁))
    (fun n q hq hqK J' hJ' ↦ by
      have hj := (hf_mem n).1
      have hja := (isOrdinal_aleph2In.mem d.ha).mem_trans hj hia
      have hjK₁ := d.b₁.pane.small hiK (h2_sz hiκ) hj
      have hj₁ := L₁.ord.mem_trans hj hi₁; have hj₂ := L₂.ord.mem_trans hj hi₂
      have hsub_n := (L₁.ord.mem hi₁).subset_of_mem hj
      have hhr_n := (d.hrec_eq (f n) ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja)
        hj₁ hj₂).1
      have hpart_n : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
        congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_n)
      have hHj₁ := (L₁.cut hj₁ hi₁ hsub_n).generic hH₁
      have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
        rw [hpart_n]; exact (L₂.cut hj₂ hi₂ hsub_n).generic hH₂
      obtain ⟨b_n, hb_n_val, -, hb_n_eq⟩ := ih (f n) hj hja hjK₁ hj₁ hj₂ _ hHj₁ hHj₂
      have hhq : q ∈ (L₁.order hHj₁).P := by
        have hq' := hQ_old n ▸ hq; rwa [L₁.old_eq hH₁ hj₁ hsub_n] at hq'
      have hPK_n := (b_n.source.unpair ((mem_genericSubmodel_iff (L₁.hor hj₁)
        hHj₁.one_mem).mpr ⟨L₁.code (f n), (d.hcode_map (f n) hja hjK₁).1,
          (L₁.name hj₁).isName, (L₁.live hHj₁).code⟩)).1
      have hq_K_n := pane_old_values (L₁.cut hj₁ hi₁ hsub_n) d.b₁.pane
        (d.hhor_fits i hia hi₁) hHP hHL hH1 hhor_cc hH₁ hPK_n hqK hhq
      have hfp := hfix_hp hja hjK₁ hj₁ hj₂
      have hqag : b_i.map q = b_n.map q := (lift_bridge_cut_agree d.b₁ hj₁ hi₁ hsub_n
        hj₂ hi₂ hH₁ hH₂ hfp.2.2.1 hfp.2.2.2.2.2.1 (b_i := b_i) (b_j := b_n) hb_i_val
        (fun τ hτK hτN ↦ by rw [← hpart_n]; exact hb_n_val τ hτK hτN) hq_K_n).2
      rw [hb_i'_map, hqag]
      exact (hb_n_eq q hhq hq_K_n).2 J'
        (CaptureMixed.generic_down _ (L₁.old_eq hH₁ hj₁ hsub_n ▸ (hQ_old n ▸ hJ'))))
    hp hpK
  rw [← hb_i'_map]
  exact hstep.2 J hJ

/-- Transfinite induction over cuts `i ⊆ a`: a lifted `PaneBridge` along layouts agreeing
through `a` preserves generic membership in `order_i`. -/
theorem equiv_of_same_at_cut {N₁ : CTM.{u}} {L₁ L₂ : Layout N₁} {X₁ θ K₁ a : ZFSet.{u}}
    (d : SameAtCutData N₁ L₁ L₂ X₁ θ K₁ a) :
    ∀ i ∈ a, i ∈ K₁ → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
    ∀ H (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H),
      ∃ b_i : PaneBridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
        (genericSubmodel (L₁.hor hi₁) K₁ H),
        (∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (d.b₁.map τ)) ∧
        (∀ x ∈ K₁, b_i.map x = d.b₁.map x) ∧
        (∀ p ∈ (L₁.order hH₁).P, p ∈ genericSubmodel (L₁.hor hi₁) K₁ H →
          b_i.map p ∈ (L₁.order hH₁).P ∧
          ∀ J, IsGeneric (L₁.order hH₁) J → (p ∈ J ↔ b_i.map p ∈ J)) := by
  have hfix_hp {i : ZFSet.{u}} (hia : i ∈ a) (hiK : i ∈ K₁) (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ) :=
    bridge_fix_hp_below d.ha d.hrec_eq d.hreal₁ d.b₁ d.hEK d.hTK d.hmapE d.hmapT hia hiK hi₁ hi₂
  have hpres1 (i : ZFSet.{u}) (hi : i ∈ L₁.δ) (H) (hH : IsGeneric (L₁.hor hi) H) :=
    ccc_preserves_aleph1 (L₁.hor hi) (d.hhor_cc₁ hi) hH
  have hpres1' (i : ZFSet.{u}) (hi : i ∈ L₂.δ) (H) (hH : IsGeneric (L₂.hor hi) H) :=
    ccc_preserves_aleph1 (L₂.hor hi) (d.hhor_cc₂ hi) hH
  have hpres2 (i : ZFSet.{u}) (hi : i ∈ L₁.δ) (H) (hH : IsGeneric (L₁.hor hi) H) :=
    aleph2In_eq_of_aleph2CC (L₁.hor hi) (hasAleph2CC_of_hasCCC (d.hhor_cc₁ hi)) hH
      (hpres1 i hi H hH)
  have h2_sz {x : ZFSet.{u}} (hx : x ∈ aleph2In N₁.carrier) :=
    hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hx
  intro i
  induction i using ZFSet.inductionOn with
  | h i ih =>
    intro hia hiK hi₁ hi₂ H hH₁ hH₂
    have hiκ : i ∈ aleph2In N₁.carrier := isOrdinal_aleph2In.mem_trans hia d.ha
    have hmapi : d.b₁.map i = i := d.b₁.ordinal hiK hiκ
    obtain ⟨hhr, _, hHP, hHL, hH1, hmHP, hmHL, hmH1, _, _, _, _, _, _, hfixH⟩ :=
      hfix_hp hia hiK hi₁ hi₂
    have hhor_cc := hasAleph2CC_of_hasCCC (d.hhor_cc₁ hi₁)
    obtain ⟨b_i, hb_i_val, hb_i_base⟩ := lift_bridge d.b₁ (d.hhor_fits i hia hi₁) hHP hHL hH1
      hhor_cc (d.hhor_fits' i hia hi₂) hmHP hmHL hmH1 hH₁ hH₂
      (fun p hp hpK ↦ by rw [hfixH p hp hpK]) (hpres1 i hi₁ H hH₁) (hpres1' i hi₂ H hH₂)
    have hord_eq := d.hord_same i ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hia)
      hi₁ hi₂ H hH₁ hH₂
    obtain ⟨hcodeK, hmcode⟩ := d.hcode_map i hia hiK
    obtain ⟨hordK, hmord⟩ := bridge_fix_order_record d.b₁ hi₁ hi₂ hH₁ hH₂ hb_i_val hcodeK hmcode
      hord_eq
    have hW_eq := (world_eq_of_hor_eq rfl hi₁ hi₂ hhr hH₁ hH₂).symm
    let b_i' := bridgeCastRight hW_eq b_i
    refine ⟨b_i, hb_i_val, hb_i_base, fun p hp hpK ↦ ?_⟩
    obtain ⟨hOP, hOL, _, hmOP, hmOL, _⟩ := bridge_fix_record_parts b_i' hordK hmord
    have hmp : b_i.map p ∈ (L₁.order hH₁).P := hmOP ▸ (b_i'.mem hpK hOP).mp hp
    refine ⟨hmp, fun J hJ ↦ ?_⟩
    rcases split (L₁.ord.mem hi₁) with rfl | ⟨j, rfl, hjo⟩ | hl
    · have hst : L₁.order hH₁ = start (L₁.world hH₁).carrier :=
        record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_zero (L₁.empty hH₁)).code)
      have hp0 : p = ∅ := by rw [hst] at hp; exact ZFSet.mem_singleton.mp hp
      subst hp0; rw [b_i.empty]
    · have hji : j ∈ insert j j := ZFSet.mem_insert j j
      have hja := (isOrdinal_aleph2In.mem d.ha).mem_trans hji hia
      have hjK := d.b₁.pane.small hiK (h2_sz hiκ) hji
      have hj₁ := L₁.ord.mem_trans hji hi₁; have hj₂ := L₂.ord.mem_trans hji hi₂
      have hsub := (L₁.ord.mem hi₁).subset_of_mem hji
      have hhr_j := (d.hrec_eq j ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja) hj₁ hj₂).1
      have hpart_j : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
        congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_j)
      have hHj₁ := (L₁.cut hj₁ hi₁ hsub).generic hH₁
      have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
        rw [hpart_j]; exact (L₂.cut hj₂ hi₂ hsub).generic hH₂
      obtain ⟨_, hpr_j, hHP_j, _, hH1_j, hmHP_j, _, _,
        hPP_j, hPL_j, hP1_j, hmPP_j, hmPL_j, hmP1_j, _⟩ := hfix_hp hja hjK hj₁ hj₂
      obtain ⟨b_j, hb_j_val, hb_j_base, hb_j_eq⟩ := ih j hji hja hjK hj₁ hj₂ _ hHj₁ hHj₂
      let b_j' := bridgeCastRight (world_eq_of_hor_eq rfl hj₁ hj₂ hhr_j hHj₁ hHj₂).symm b_j
      obtain ⟨R₁, hr₁⟩ := L₁.total.uses (P := L₁.order hHj₁) (L₁.live hHj₁).top (L₁.patternsAt hHj₁)
      have hnext_eq := CaptureNoNew.next_eq hH₁ hj₁ hsub hHj₁ hr₁
      have hrec_K_j : record (L₁.presentAt (L₁.live hHj₁) R₁).poset ∈
          genericSubmodel (L₁.hor hj₁) K₁ (part (L₁.hor hj₁) H) :=
        (mem_genericSubmodel_iff (L₁.hor hj₁) hHj₁.one_mem).mpr
          ⟨L₁.code (insert j j), hcodeK, (L₁.next_code hj₁).name (L₁.code_mem hi₁),
            ((L₁.valid hj₁).successor (L₁.live hHj₁) hr₁).code⟩
      obtain ⟨_, hrec_ag⟩ := lift_bridge_cut_agree d.b₁ hj₁ hi₁ hsub hj₂ hi₂ hH₁ hH₂
        hHP_j hmHP_j (b_i := b_i) (b_j := b_j) hb_i_val
        (fun τ hτK hτN ↦ by rw [← hpart_j]; exact hb_j_val τ hτK hτN) hrec_K_j
      have hm_rec_j : b_j'.map (record (L₁.presentAt (L₁.live hHj₁) R₁).poset) =
          record (L₁.presentAt (L₁.live hHj₁) R₁).poset := by
        change b_j.map _ = _; rw [← hrec_ag, show record _ = record (L₁.order hH₁) by
          rw [hnext_eq]; rfl]; exact hmord
      obtain ⟨hord_j_K, hm_ord_j⟩ := bridge_fix_order_record d.b₁ hj₁ hj₂ hHj₁ hHj₂ hb_j_val
        (d.hcode_map j hja hjK).1 (d.hcode_map j hja hjK).2
        (d.hord_same j ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja) hj₁ hj₂ _ hHj₁ hHj₂)
      obtain ⟨hPjP, hPjL, hPj1, hmPjP, hmPjL, hmPj1⟩ :=
        bridge_fix_record_parts b_j' hord_j_K hm_ord_j
      have hp_pres : p ∈ (L₁.presentAt (L₁.live hHj₁) R₁).poset.P := by
        rw [hnext_eq] at hp; exact hp
      have hp_K_j := pane_old_values (L₁.cut hj₁ hi₁ hsub) d.b₁.pane (d.hhor_fits _ hia hi₁)
        hHP hHL hH1 hhor_cc hH₁ (b_j'.source.unpair hrec_K_j).1 hpK hp_pres
      have hpag : b_i.map p = b_j.map p := (lift_bridge_cut_agree d.b₁ hj₁ hi₁ hsub hj₂ hi₂ hH₁ hH₂
        hHP_j hmHP_j (b_i := b_i) (b_j := b_j) hb_i_val
        (fun τ hτK hτN ↦ by rw [← hpart_j]; exact hb_j_val τ hτK hτN) hp_K_j).2
      have hcc_j := d.hord_cc₁ j hja hj₁ _ hHj₁
      have hpat_eq_j : L₁.pat hj₁ = L₂.pat hj₂ := record_inj hpr_j
      have hck {y : ZFSet.{u}} (hy : y ∈ K₁) : y ∈ genericSubmodel (L₁.hor hj₁) K₁ _ :=
        (mem_genericSubmodel_iff (L₁.hor hj₁) hHj₁.one_mem).mpr
          ⟨check (L₁.hor hj₁).one y, check_mem_model d.b₁.source hH1_j hy,
            isName_check (L₁.hor hj₁).one_mem_P _, val_check hHj₁.one_mem _⟩
      have hstep := equiv_step_present (W := L₁.world hHj₁) (L₁.succ_mem hHj₁)
        ((L₁.live hHj₁).fresh (ZFSet.isOrdinal_succ hjo) hji) b_j'
        (d.hord_fits j hja hj₁ _ hHj₁) hcc_j hPjP hPjL hPj1 hmPjP hmPjL hmPj1
        (fun J' hJ' ↦ ((d.hX₁.preserved hj₁).quiet hHj₁ J' hJ').aleph1)
        (fun J' hJ' ↦ aleph2In_eq_of_aleph2CC _ hcc_j hJ'
          (((d.hX₁.preserved hj₁).quiet hHj₁ J' hJ').aleph1))
        (hck hiK) (by change b_j.map _ = _; rw [hb_j_base _ hiK, hmapi]) hrec_K_j hm_rec_j
        (hck hPP_j) (hck hPL_j) (hck hP1_j)
        (by dsimp only [Layout.patternsAt, later]; change b_j.map _ = _
            rw [hb_j_base _ hPP_j, hmPP_j]; exact congrArg ForcingPoset.P hpat_eq_j.symm)
        (by dsimp only [Layout.patternsAt, later]; change b_j.map _ = _
            rw [hb_j_base _ hPL_j, hmPL_j]; exact congrArg ForcingPoset.le hpat_eq_j.symm)
        (by dsimp only [Layout.patternsAt, later]; change b_j.map _ = _
            rw [hb_j_base _ hP1_j, hmP1_j]; exact congrArg ForcingPoset.one hpat_eq_j.symm)
        (fun J' hJ' ↦ eval_marking (d.hrecipe₁ ▸ hr₁) (L₁.live hHj₁).top hJ')
        (fun J' hJ' ↦ (d.hX₁.preserved hj₁).keeps hHj₁ J' hJ')
        (fun t ht ↦ @simple_up N₁.carrier (L₁.world hHj₁).carrier N₁.model (L₁.world hHj₁).model
          (subset_genericExtension _ hHj₁.one_mem)
          (hpres1 j hj₁ _ hHj₁) (hpres2 j hj₁ _ hHj₁) _ (d.hpat₁ j hja hj₁ t ht))
        (d.hfins_ok j hja hj₁ _ hHj₁) (fun c hc hcK J' hJ' ↦ (hb_j_eq c hc hcK).2 J' hJ')
        hp_pres hp_K_j
      rw [hpag]
      have : TransitiveModel (L₁.world hHj₁).carrier := (L₁.world hHj₁).model
      exact hstep.2 J (CaptureMixed.generic_down _ (hnext_eq ▸ hJ))
    · let s₁ := L₁.earlier hH₁ fun _ _ ↦ L₁.valid _
      have he₁ : L₁.order hH₁ = s₁.result hl.1 (L₁.cut_mem hH₁) :=
        record_inj ((L₁.live hH₁).code.symm.trans (L₁.at_limit hH₁ hl fun _ _ ↦ L₁.valid _).code)
      obtain ⟨hprevK₁, hmprev₁⟩ := d.hprev_map i hia hiK
      have hprev_K : val H (L₁.previousNames i) ∈ genericSubmodel (L₁.hor hi₁) K₁ H :=
        (mem_genericSubmodel_iff (L₁.hor hi₁) hH₁.one_mem).mpr
          ⟨L₁.previousNames i, hprevK₁, (L₁.previous_name hi₁).isName, rfl⟩
      have hmprev_val : b_i'.map (val H (L₁.previousNames i)) = val H (L₂.previousNames i) := by
        change b_i.map _ = _; rw [hb_i_val _ hprevK₁ (L₁.previous_name hi₁).isName, hmprev₁]
      have hiK_i : i ∈ genericSubmodel (L₁.hor hi₁) K₁ H :=
        (mem_genericSubmodel_iff (L₁.hor hi₁) hH₁.one_mem).mpr
          ⟨check (L₁.hor hi₁).one i, check_mem_model d.b₁.source hH1 hiK,
            isName_check (L₁.hor hi₁).one_mem_P _, val_check hH₁.one_mem _⟩
      by_cases hsh : Short (L₁.world hH₁).carrier i
      · exact equiv_of_same_short_case d hfix_hp
          (fun H hi₁ hH₁ ↦ hpres2 i hi₁ H hH₁) h2_sz ih hia hiK hiκ hHP hHL hH1 hhor_cc
          hb_i_val (fun _ ↦ rfl) hOP hOL hmOP hmOL hl hprev_K hmprev_val hiK_i hsh hp hpK hJ
      · obtain ⟨j, _, hj, hpj⟩ := pane_earlier hH₁ b_i'.pane hl hsh hiK_i hprev_K hp hpK
        have hja := (isOrdinal_aleph2In.mem d.ha).mem_trans hj hia
        have hjK₁ := d.b₁.pane.small hiK (h2_sz hiκ) hj
        have hj₁ := L₁.ord.mem_trans hj hi₁; have hj₂ := L₂.ord.mem_trans hj hi₂
        have hsub_j := (L₁.ord.mem hi₁).subset_of_mem hj
        have hhr_j := (d.hrec_eq j ((isOrdinal_aleph2In.mem d.ha).subset_of_mem hja) hj₁ hj₂).1
        have hpart_j : part (L₁.hor hj₁) H = part (L₂.hor hj₂) H :=
          congrArg (fun P : ForcingPoset _ ↦ part P H) (record_inj hhr_j)
        have hHj₁ := (L₁.cut hj₁ hi₁ hsub_j).generic hH₁
        have hHj₂ : IsGeneric (L₂.hor hj₂) (part (L₁.hor hj₁) H) := by
          rw [hpart_j]; exact (L₂.cut hj₂ hi₂ hsub_j).generic hH₂
        obtain ⟨b_j, hb_j_val, -, hb_j_eq⟩ := ih j hj hja hjK₁ hj₁ hj₂ _ hHj₁ hHj₂
        have hhpj : p ∈ (L₁.order hHj₁).P := by rw [L₁.old_eq hH₁ hj₁ hsub_j] at hpj; exact hpj
        have hPK_j := (b_j.source.unpair ((mem_genericSubmodel_iff (L₁.hor hj₁) hHj₁.one_mem).mpr
          ⟨L₁.code j, (d.hcode_map j hja hjK₁).1, (L₁.name hj₁).isName, (L₁.live hHj₁).code⟩)).1
        have hp_K_j := pane_old_values (L₁.cut hj₁ hi₁ hsub_j) d.b₁.pane (d.hhor_fits i hia hi₁)
          hHP hHL hH1 hhor_cc hH₁ hPK_j hpK hhpj
        have hfp := hfix_hp hja hjK₁ hj₁ hj₂
        have hpag : b_i.map p = b_j.map p := (lift_bridge_cut_agree d.b₁ hj₁ hi₁ hsub_j hj₂ hi₂
          hH₁ hH₂ hfp.2.2.1 hfp.2.2.2.2.2.1 (b_i := b_i) (b_j := b_j) hb_i_val
          (fun τ hτK hτN ↦ by rw [← hpart_j]; exact hb_j_val τ hτK hτN) hp_K_j).2
        have ⟨hmp_j, hiff_j⟩ := hb_j_eq p hhpj hp_K_j
        have hcut_j : Cut (later (W := (L₁.world hH₁).carrier) (L₁.order hHj₁)
            ((L₁.cut hj₁ hi₁ hsub_j).extension H)) (L₁.order hH₁) := by
          have h1 : s₁.order hj = L₁.old hH₁ hj₁ hsub_j :=
            record_inj (((s₁.code hj).symm.trans (L₁.previous_value (L₁.empty hH₁) hj)).trans
              (L₁.old_live hH₁ _ _).code)
          have hc : Cut (L₁.old hH₁ hj₁ hsub_j) (L₁.order hH₁) := by
            rw [← h1, he₁]; exact s₁.toResult hl.1 (L₁.cut_mem hH₁) hj
          rwa [L₁.old_eq hH₁ hj₁ hsub_j] at hc
        exact equiv_step_long b_i' hcut_j hhpj (hpag ▸ hmp_j) (fun J' hJ' ↦ by
          change p ∈ J' ↔ b_i.map p ∈ J'; rw [hpag]
          exact hiff_j J' (CaptureMixed.generic_down _ hJ')) J hJ

end TopologyByExample.Forcing.CaptureFinal
