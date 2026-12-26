/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.CutEquiv
public import TopologyByExample.Forcing.TreePoset.Definable
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.GchRegularBounds
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Internal.InfiniteSets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sizes of the orders and of power sets in the three extensions

Facts about sizes for the elimination of Souslin trees.

* `mem_space_of_larger_space`, `space_mono`: membership in `H(θ)` between two models.
* `fits_of_cut`, `exists_generic_extending_cut`: complete suborders inherit the size bounds, and
  a generic filter for a complete suborder extends to one for the whole order.
* `Tower`: a set with bounds for two iterated power sets. The bounds survive extensions by
  small posets, and they show that these posets fit in `H(θ)`.
* `three_step_bounds`: the preparation, the horizontal order and the vertical order fit in
  `H(θ)` for every regular `θ` above two iterated power sets of a set bounding their sizes.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- Every nonempty predicate on an ordinal has an `∈`-least witness. -/
theorem exists_mem_min_ord {κ : ZFSet.{u}} (hκ : κ.IsOrdinal)
    {P : ZFSet.{u} → Prop} (hne : ∃ α ∈ κ, P α) :
    ∃ α ∈ κ, P α ∧ ∀ β ∈ α, ¬ P β :=
  have ⟨α, ⟨hα, hp⟩, h⟩ := ZFSet.mem_wf.has_min {α | α ∈ κ ∧ P α} hne
  ⟨α, hα, hp, fun β hβ hb ↦ h β ⟨hκ.mem_trans hβ hα, hb⟩ hβ⟩

/-- Ordinal induction principle for `ZFSet.IsOrdinal`. -/
theorem ord_ind {P : ZFSet.{u} → Prop} (ih : ∀ α, α.IsOrdinal → (∀ β ∈ α, P β) → P α) (α) :
    α.IsOrdinal → P α := by
  induction α using ZFSet.inductionOn with
  | h α h => exact fun hα ↦ ih α hα fun β hβ ↦ h β hβ (hα.mem hβ)

/-- `α.IsOrdinal` is definable in any transitive model `V`. -/
theorem definable1_isOrdinal {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable1 V ZFSet.IsOrdinal := by
  have hd : Definable1 V fun α ↦
      (∀ x ∈ α, ∀ y ∈ x, y ∈ α) ∧ ∀ x ∈ α, ∀ y ∈ x, ∀ z ∈ y, z ∈ x := by zfdef
  exact hd.of_iff fun _ _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm

/-- Transitivity of `tc`. -/
theorem tc_mem_trans {x y z : ZFSet.{u}} (hy : y ∈ tc x) (hz : z ∈ tc y) : z ∈ tc x :=
  tc_subset_of_isTransitive ((isTransitive_tc x).subset_of_mem hy) (isTransitive_tc x) hz

/-- Downward absoluteness of `HThetaSpace · θ` between transitive models with `HThetaSize · θ`. -/
theorem mem_space_of_larger_space {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ x : ZFSet.{u}} (hVW : V ⊆ W) (hθV : HThetaSize V θ) (hθW : HThetaSize W θ)
    (hxV : x ∈ V) (hxW : x ∈ HThetaSpace W θ) : x ∈ HThetaSpace V θ := by
  have htcV := tc_mem hxV; have hcV := cardIn_mem htcV; have hcO := isOrdinal_cardIn htcV
  refine (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr ⟨hxV, cardIn V (tc x), ?_,
    hasInjectionIn_cardIn htcV⟩
  by_contra hnot
  have hθ_sub : θ ⊆ cardIn V (tc x) := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθV.regular.1.1 hcO with h | rfl | h
    · exact hcO.subset_of_mem h
    · exact subset_rfl
    · exact (hnot h).elim
  have hθ_inj_W := HasInjectionIn.in_larger_model
    (hasInjectionIn_trans hθV.mem hcV htcV (hasInjectionIn_of_subset hθV.mem hθ_sub)
      (hasInjectionIn_cardIn_rev htcV)) hVW
  obtain ⟨_, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθW.mem hθW.regular.1).mp hxW
  exact hθW.regular.1.2 μ hμθ
    (hasInjectionIn_trans hθW.mem (hVW htcV) (TransitiveModel.trans hθW.mem hμθ) hθ_inj_W hμi)

/-- A `Cut` subposet inherits `Fits` from its ambient poset. -/
theorem fits_of_cut {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    {P Q : ForcingPoset V} (c : Cut P Q) (hQ : Fits Q θ) : Fits P θ :=
  ⟨hQ.toHThetaSize, hQ.subset P.P_mem hQ.points (fun _ h ↦ c.sub h),
    hQ.subset P.le_mem (hQ.prod (hQ.subset P.P_mem hQ.points fun _ h ↦ c.sub h)
      (hQ.subset P.P_mem hQ.points fun _ h ↦ c.sub h)) P.le_subset,
    hQ.subset (powersetIn_mem P.P_mem) hQ.power fun _ hS ↦
      let ⟨hSV, hSP⟩ := (mem_powersetIn P.P_mem).mp hS
      (mem_powersetIn Q.P_mem).mpr ⟨hSV, fun _ hx ↦ c.sub (hSP hx)⟩⟩

/-- Extend a generic filter `G` on a complete suborder `c : Cut P Q` to a generic filter `H` on `Q`
with `part P H = G`. -/
theorem exists_generic_extending_cut (V : CTM.{u}) {P Q : ForcingPoset V.carrier}
    (c : Cut P Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ H, ∃ _ : IsGeneric Q H, part P H = G := by
  obtain ⟨H, hH, -⟩ := exists_generic (V.extend P hG) (quotient c hG) (quotient c hG).one_mem_P
  exact ⟨H, generic_of_quotient c hG hH⟩

/-- If the order fits in `H(θ)` and `ω₁` is preserved, then `θ` is large in the extension. -/
theorem size_extension {V : CTM.{u}} {P : ForcingPoset V.carrier} {θ : ZFSet.{u}} (h : Fits P θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (V.extend P hG).carrier = aleph1In V.carrier) :
    HThetaSize (V.extend P hG).carrier θ :=
  ⟨subset_genericExtension P hG.one_mem h.mem,
    isRegularCardinalIn_of_mem_heredCardLtIn V P h.mem h.regular h.omega h.points hG,
    h1 ▸ h.large⟩

/-- Membership in `H(θ)` passes to a larger model. -/
theorem space_mono {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ x : ZFSet.{u}} (hVW : V ⊆ W) (s : HThetaSize V θ) (t : HThetaSize W θ)
    (hx : x ∈ HThetaSpace V θ) : x ∈ HThetaSpace W θ :=
  have ⟨hx, κ, hκ, hi⟩ := (mem_heredCardLtIn s.mem s.regular.1).mp hx
  (mem_heredCardLtIn t.mem t.regular.1).mpr ⟨hVW hx, κ, hκ, hi.in_larger_model hVW⟩

/-- A set which injects into a member of `H(θ)` has size less than `θ`. -/
theorem size_lt_of_injection {V : Set ZFSet.{u}} [TransitiveModel V] {θ C x : ZFSet.{u}}
    (s : HThetaSize V θ) (hC : C ∈ HThetaSpace V θ) (hx : x ∈ V) (hi : HasInjectionIn V x C) :
    ∃ κ ∈ θ, HasInjectionIn V x κ :=
  have ⟨κ, hκ, h⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn s.mem s.regular.1 hC
  ⟨κ, hκ, hasInjectionIn_trans hx (s.mem_V hC) (TransitiveModel.trans s.mem hκ) hi h⟩

/-- Three infinite sets such that the power set, computed in `V`, of a set which injects into
one of the first two injects into the next. In the ground model these are a set and its first
two iterated power sets; small extensions keep the property (`Tower.extension`). -/
structure Tower (V : Set ZFSet.{u}) [TransitiveModel V] (B B₁ B₂ : ZFSet.{u}) : Prop where
  /-- The first set. -/
  mem : B ∈ V
  /-- The second set. -/
  mem₁ : B₁ ∈ V
  /-- The third set. -/
  mem₂ : B₂ ∈ V
  /-- The first set is infinite. -/
  infinite : HasInjectionIn V ZFSet.omega B
  /-- Power sets of sets which inject into the first set. -/
  power : ∀ X ∈ V, HasInjectionIn V X B → HasInjectionIn V (powersetIn V X) B₁
  /-- Power sets of sets which inject into the second set. -/
  power₁ : ∀ X ∈ V, HasInjectionIn V X B₁ → HasInjectionIn V (powersetIn V X) B₂

namespace Tower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ B B₁ B₂ : ZFSet.{u}}

/-- An infinite set and its first two iterated power sets. -/
theorem powersets (hB : B ∈ V) (hω : HasInjectionIn V ZFSet.omega B) :
    Tower V B (powersetIn V B) (powersetIn V (powersetIn V B)) :=
  ⟨hB, powersetIn_mem hB, powersetIn_mem (powersetIn_mem hB), hω,
    fun _ hX ↦ hasInjectionIn_powersetIn_of_hasInjectionIn hX hB,
    fun _ hX ↦ hasInjectionIn_powersetIn_of_hasInjectionIn hX (powersetIn_mem hB)⟩

/-- The first set injects into the second. -/
theorem step (t : Tower V B B₁ B₂) : HasInjectionIn V B B₁ :=
  hasInjectionIn_trans t.mem (powersetIn_mem t.mem) t.mem₁ (hasInjectionIn_self_powersetIn t.mem)
    (t.power B t.mem (hasInjectionIn_refl t.mem))

/-- The second set injects into the third. -/
theorem step₁ (t : Tower V B B₁ B₂) : HasInjectionIn V B₁ B₂ :=
  hasInjectionIn_trans t.mem₁ (powersetIn_mem t.mem₁) t.mem₂
    (hasInjectionIn_self_powersetIn t.mem₁) (t.power₁ B₁ t.mem₁ (hasInjectionIn_refl t.mem₁))

/-- The second set is infinite. -/
theorem infinite₁ (t : Tower V B B₁ B₂) : HasInjectionIn V ZFSet.omega B₁ :=
  hasInjectionIn_trans omega_mem t.mem t.mem₁ t.infinite t.step

/-- If a poset injects into an infinite set, then the bound for the power sets of its subsets
holds in the extension: a subset of `X` has a name which is a subset of `P × X`. -/
private theorem power_extension {V : CTM.{u}} {P : ForcingPoset V.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {B C : ZFSet.{u}} (hB : B ∈ V.carrier) (hC : C ∈ V.carrier)
    (hω : HasInjectionIn V.carrier ZFSet.omega B) (hP : HasInjectionIn V.carrier P.P B)
    (h : ∀ X ∈ V.carrier, HasInjectionIn V.carrier X B →
      HasInjectionIn V.carrier (powersetIn V.carrier X) C) (X : ZFSet.{u})
    (hX : X ∈ (V.extend P hG).carrier) (hi : HasInjectionIn (V.extend P hG).carrier X B) :
    HasInjectionIn (V.extend P hG).carrier (powersetIn (V.extend P hG).carrier X) C := by
  have up : V.carrier ⊆ (V.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hPB := prod_mem P.P_mem hB
  exact hasInjectionIn_trans (powersetIn_mem hX) (powersetIn_mem (up hB)) (up hC)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hX (up hB) hi)
    (hasInjectionIn_trans (powersetIn_mem (up hB)) (up (powersetIn_mem hPB)) (up hC)
      (forcing_powersetIn_bound V P hG hB)
      ((h _ hPB (hasInjectionIn_prod_of_infinite hB hω P.P_mem hB hP
        (hasInjectionIn_refl hB))).in_larger_model up))

/-- The property is kept by an extension by a poset which injects into the first set. -/
theorem extension {V : CTM.{u}} (t : Tower V.carrier B B₁ B₂) {P : ForcingPoset V.carrier}
    (hP : HasInjectionIn V.carrier P.P B) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    Tower (V.extend P hG).carrier B B₁ B₂ :=
  have up : V.carrier ⊆ (V.extend P hG).carrier := subset_genericExtension P hG.one_mem
  ⟨up t.mem, up t.mem₁, up t.mem₂, t.infinite.in_larger_model up,
    power_extension hG t.mem t.mem₁ t.infinite hP t.power,
    power_extension hG t.mem₁ t.mem₂ t.infinite₁
      (hasInjectionIn_trans P.P_mem t.mem t.mem₁ hP t.step) t.power₁⟩

/-- A poset with transitive closure of size at most that of the first set fits in `H(θ)`. -/
theorem fits (t : Tower V B B₁ B₂) (s : HThetaSize V θ) (h : B₂ ∈ HThetaSpace V θ)
    {P : ForcingPoset V} (hP : HasInjectionIn V (tc P.P) B) :
    HasInjectionIn V P.P B ∧ Fits P θ := by
  have hi := hasInjectionIn_trans P.P_mem (tc_mem P.P_mem) t.mem
    (hasInjectionIn_of_subset P.P_mem (subset_tc _)) hP
  have hPH := (mem_heredCardLtIn s.mem s.regular.1).mpr ⟨P.P_mem, size_lt_of_injection s h
    (tc_mem P.P_mem) (hasInjectionIn_trans (tc_mem P.P_mem) t.mem₁ t.mem₂
      (hasInjectionIn_trans (tc_mem P.P_mem) t.mem t.mem₁ hP t.step) t.step₁)⟩
  exact ⟨hi, s, hPH, s.subset P.le_mem (s.prod hPH hPH) P.le_subset, s.powerset_of_card hPH
    (size_lt_of_injection s h (powersetIn_mem P.P_mem)
      (hasInjectionIn_trans (powersetIn_mem P.P_mem) t.mem₁ t.mem₂ (t.power _ P.P_mem hi) t.step₁))⟩

/-- The power sets of the binary relations on `ω₁` and of their product with `ω` are in
`H(θ)`. -/
theorem pairs (t : Tower V B B₁ B₂) (s : HThetaSize V θ) (h : B₂ ∈ HThetaSpace V θ)
    (h₁ : aleph1In V ⊆ B) :
    powersetIn V (binPairs V) ∈ HThetaSpace V θ ∧
      powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ HThetaSpace V θ := by
  have h2 := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hp := prod_mem (aleph1In_mem (M := V)) h2
  have hi := t.power _ hp (hasInjectionIn_prod_of_infinite t.mem t.infinite aleph1In_mem h2
    (hasInjectionIn_of_subset aleph1In_mem h₁) (hasInjectionIn_of_subset h2 fun _ h ↦
      h₁ (omega_subset_aleph1In (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) h))))
  have small {X : ZFSet.{u}} (hX : X ∈ V) (hi : HasInjectionIn V X B₁) :=
    size_lt_of_injection s h (powersetIn_mem hX) (t.power₁ X hX hi)
  have hb := s.powerset_of_card (s.prod s.aleph1_mem (s.down s.omega_mem (zfNat_mem_omega 2)))
    (size_lt_of_injection s h (powersetIn_mem hp)
      (hasInjectionIn_trans (powersetIn_mem hp) t.mem₁ t.mem₂ hi t.step₁))
  exact ⟨s.powerset_of_card hb (small binPairs_mem hi), s.powerset_of_card (s.prod hb s.omega_mem)
    (small (prod_mem binPairs_mem omega_mem) (hasInjectionIn_prod_of_infinite t.mem₁ t.infinite₁
      binPairs_mem omega_mem hi t.infinite₁))⟩

end Tower

/-- Let `B` contain `ω₂` and bound the sizes of the preparation, of the horizontal order and of
the vertical order. If the second iterated power set of `B` is in `H(θ)`, then the three orders
fit in `H(θ)`, in the ground model and the first two extensions respectively, and the power sets
of the binary relations on `ω₁` in the last extension are in `H(θ)`. -/
theorem three_step_bounds {hP : PowerBase M} (sd : SourceData hP)
    {B γ_hor γ_ord θ : ZFSet.{u}} (hB : B ∈ M.carrier) (h2 : aleph2In M.carrier ⊆ B)
    (hR : HasInjectionIn M.carrier (tc (symPrep M.carrier (aleph2In M.carrier)
      aleph2In_mem).P) B)
    (hγ_horM : γ_hor ∈ M.carrier) (hγ_ordM : γ_ord ∈ M.carrier)
    (hγ_hor_O : γ_hor.IsOrdinal) (hγ_ord_O : γ_ord.IsOrdinal)
    (hγ_hor_B : HasInjectionIn M.carrier γ_hor B) (hγ_ord_B : HasInjectionIn M.carrier γ_ord B)
    (hγ_hor : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      cardIn (M.extend _ hg).carrier (tc ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) ∈
        γ_hor)
    (hγ_ord : ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
        cardIn ((sd.toSource.layout hg).world hH).carrier
          (tc ((sd.toSource.layout hg).order hH).P) ∈ γ_ord)
    (hθM : HThetaSize M.carrier θ)
    (hs : powersetIn M.carrier (powersetIn M.carrier B) ∈ HThetaSpace M.carrier θ) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    Fits R θ ∧ ∀ G (hg : IsGeneric R G),
      let N := M.extend R hg; let L := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
      HThetaSize N.carrier θ ∧ Fits (L.hor hκδ) θ ∧ ∀ H (hH : IsGeneric (L.hor hκδ) H),
        let W := L.world hH
        HThetaSize W.carrier θ ∧ Fits (L.order hH) θ ∧ ∀ J (hJ : IsGeneric (L.order hH) J),
          let U := W.extend (L.order hH) hJ
          letI : TransitiveModel U.carrier := U.model
          HThetaSize U.carrier θ ∧
          powersetIn U.carrier (binPairs U.carrier) ∈ HThetaSpace U.carrier θ ∧
          powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
            HThetaSpace U.carrier θ := by
  have h1 : aleph1In M.carrier ⊆ B := fun _ hx ↦
    h2 (isOrdinal_aleph2In.mem_trans hx aleph1In_mem_aleph2In)
  have t := Tower.powersets hB
    (hasInjectionIn_of_subset omega_mem fun _ hx ↦ h1 (omega_subset_aleph1In hx))
  -- a set of size less than an ordinal which injects into `B` injects into `B`
  have bound {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {γ x : ZFSet.{u}}
      (hγ : γ ∈ M.carrier) (hγO : γ.IsOrdinal) (hγB : HasInjectionIn M.carrier γ B)
      (hx : x ∈ V) (hc : cardIn V x ∈ γ) : HasInjectionIn V x B :=
    hasInjectionIn_trans hx (cardIn_mem hx) (hV hB) (hasInjectionIn_cardIn hx)
      (hasInjectionIn_trans (cardIn_mem hx) (hV hγ) (hV hB)
        (hasInjectionIn_of_subset (cardIn_mem hx) (hγO.isTransitive _ hc))
        (hγB.in_larger_model hV))
  obtain ⟨hR, hRf⟩ := t.fits hθM hs hR
  refine ⟨hRf, fun G hg ↦ ?_⟩
  let N := M.extend _ hg; let L := sd.toSource.layout hg; let hκδ := sd.toSource.last hg
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have h1N := sd.toSource.first hg
  have hθN : HThetaSize N.carrier θ := size_extension hRf hg h1N
  have tN := t.extension hR hg
  obtain ⟨hL, hLf⟩ := tN.fits hθN (space_mono hMN hθM hθN hs)
    (bound hMN hγ_horM hγ_hor_O hγ_hor_B (tc_mem (L.hor hκδ).P_mem) (hγ_hor G hg))
  refine ⟨hθN, hLf, fun H hH ↦ ?_⟩
  let W := L.world hH
  have hMW : M.carrier ⊆ W.carrier := hMN.trans (subset_genericExtension _ hH.one_mem)
  have h1W := ccc_aleph1In_eq N _ ((sd.chainAt hg).hor_ccc hκδ) hH
  have hθW : HThetaSize W.carrier θ := size_extension hLf hH h1W
  have tW : Tower W.carrier B _ _ := tN.extension hL hH
  obtain ⟨hO, hOf⟩ := tW.fits hθW (space_mono hMW hθM hθW hs)
    (bound hMW hγ_ordM hγ_ord_O hγ_ord_B (tc_mem (L.order hH).P_mem) (hγ_ord G hg H hH))
  refine ⟨hθW, hOf, fun J hJ ↦ ?_⟩
  let U := W.extend (L.order hH) hJ
  have hMU : M.carrier ⊆ U.carrier := hMW.trans (subset_genericExtension _ hJ.one_mem)
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  have h1U := (omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH))
    (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH) hJ).aleph1
  have hθU : HThetaSize U.carrier θ := size_extension hOf hJ h1U
  exact ⟨hθU, (tW.extension hO hJ).pairs hθU (space_mono hMU hθM hθU hs)
    ((h1U.trans (h1W.trans h1N)).symm ▸ h1)⟩

end TopologyByExample.Forcing.CaptureFinal
