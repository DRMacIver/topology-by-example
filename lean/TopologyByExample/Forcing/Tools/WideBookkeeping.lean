/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.RoNorm
public import TopologyByExample.Forcing.Tools.BoundedForcing
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.Proper.CountableCover
public import TopologyByExample.Forcing.Layer018
public import TopologyByExample.Forcing.Layer023
public import TopologyByExample.Forcing.Layer028
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Product-ccc dichotomy and `ω₂` wide calendar bookkeeping

Provides a self-contained, zero-`Capture*`-dependency API for:

1. **Product-ccc dichotomy** (`b3ProdPoset`):
   - `b3ProdPoset_le_iff` and `b3ProdSwapIso` (symmetry isomorphism `P × Q ≃ Q × P`).
   - `possible_of_ccc`: under `HasCCC M.carrier P`, the set of ground-model elements
     possibly satisfying a downward-closed definable relation in some `P`-generic is
     covered by a countable set whenever each generic realization is countable.
   - `b3ProdPoset_ccc_of_all_generic`: if `P` is ccc and every `P`-generic preserves
     `HasCCC` of `Q`, then `b3ProdPoset P Q` is ccc.
   - `exists_cond_forcing_not_ccc`: if `P` is ccc and `b3ProdPoset P Q` fails ccc,
     some `B ∈ P.P` forces `¬ HasCCC` of `Q` in every `P`-generic containing `B`.
   - `exists_cond_forcing_not_ccc_of_prod`: symmetric form — if `Q` is ccc and
     `b3ProdPoset P Q` fails ccc, some `B ∈ Q.P` forces `¬ HasCCC` of `P` in every
     `Q`-generic containing `B`.
2. **`ω₂` wide catalog and cofinal calendar bookkeeping**:
   - `wideCatalog V pool T` (`funsIn V T (ctbl V pool)`), `wideCatalog_mem`,
     `wideCatalog_size` (under `CHIn V` and `2^ℵ₁ = ℵ₂`).
   - `wideDecoded T a G`, `mem_wideDecoded`, `wide_catalog_read`,
     `wideCatalog_support_small`.
   - `late_index`, `repetitions`, `WideCalendar`, and `wide_calendar`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-! ### 1. Product-poset helpers and ccc dichotomy -/

/-- Exact unfolding of the ordering relation on `b3ProdPoset P Q`. -/
theorem b3ProdPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset P Q).le ↔ _
  rw [b3ProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a₁, ha₁, b₁, hb₁, a₂, ha₂, b₂, hb₂, heq, h1, h2⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hb₁, ha₂, hb₂, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, hl1, hl2⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩⟩,
      p₁, h1, q₁, h2, p₂, h3, q₂, h4, rfl, hl1, hl2⟩

/-- Coordinate-swap forcing isomorphism between `b3ProdPoset P Q` and
`b3ProdPoset Q P`. -/
def b3ProdSwapIso {M : CTM.{u}} (P Q : ForcingPoset M.carrier) :
    ForcingOrderIso (b3ProdPoset P Q) (b3ProdPoset Q P) := by
  have hPm : P.P ∈ M.carrier := P.P_mem
  have hQm : Q.P ∈ M.carrier := Q.P_mem
  let swap (a b : ZFSet.{u}) :=
    ∃ p ∈ P.P, ∃ q ∈ Q.P, a = ZFSet.pair p q ∧ b = ZFSet.pair q p
  have hdef : Definable2 M.carrier swap := by unfold swap; zfdef_auto
  let f := ZFSet.pairSep swap (b3ProdPoset P Q).P (b3ProdPoset Q P).P
  let g := ZFSet.pairSep (fun b a ↦ swap a b) (b3ProdPoset Q P).P (b3ProdPoset P Q).P
  have hf_mem : f ∈ M.carrier := pairSep_mem hdef (b3ProdPoset P Q).P_mem (b3ProdPoset Q P).P_mem
  have hdef_swap : Definable2 M.carrier (fun b a ↦ swap a b) := by unfold swap; zfdef_auto
  have hg_mem : g ∈ M.carrier :=
    pairSep_mem hdef_swap (b3ProdPoset Q P).P_mem (b3ProdPoset P Q).P_mem
  have hf_func : ZFSet.IsFunc (b3ProdPoset P Q).P (b3ProdPoset Q P).P f := by
    refine ⟨pairSep_subset_prod, fun a ha ↦ ?_⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ha
    refine ⟨ZFSet.pair q p, pair_mem_pairSep_iff.mpr
      ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, p, hp, q, hq, rfl, rfl⟩, fun b hb ↦ ?_⟩
    obtain ⟨-, -, p', -, q', -, he1, he2⟩ := pair_mem_pairSep_iff.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    exact he2
  have hg_func : ZFSet.IsFunc (b3ProdPoset Q P).P (b3ProdPoset P Q).P g := by
    refine ⟨pairSep_subset_prod, fun b hb ↦ ?_⟩
    obtain ⟨q, hq, p, hp, rfl⟩ := ZFSet.mem_prod.mp hb
    refine ⟨ZFSet.pair p q, pair_mem_pairSep_iff.mpr
      ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, rfl⟩, fun a ha ↦ ?_⟩
    obtain ⟨-, -, p', -, q', -, he1, he2⟩ := pair_mem_pairSep_iff.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    exact he1
  have hf_app : ∀ {p q}, p ∈ P.P → q ∈ Q.P → apply f (ZFSet.pair p q) = ZFSet.pair q p :=
    fun {p q} hp hq ↦ apply_eq_of_mem (isFunction_of_isFunc hf_func)
      (pair_mem_pairSep_iff.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩,
        ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, p, hp, q, hq, rfl, rfl⟩)
  have hg_app : ∀ {p q}, p ∈ P.P → q ∈ Q.P → apply g (ZFSet.pair q p) = ZFSet.pair p q :=
    fun {p q} hp hq ↦ apply_eq_of_mem (isFunction_of_isFunc hg_func)
      (pair_mem_pairSep_iff.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩,
        ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, rfl⟩)
  exact ForcingOrderIso.ofMutual hf_mem hg_mem hf_func hg_func
    (hf_app P.one_mem_P Q.one_mem_P)
    (hg_app P.one_mem_P Q.one_mem_P)
    (by
      intro a₁ ha₁ a₂ ha₂
      obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := ZFSet.mem_prod.mp ha₁
      obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp ha₂
      rw [hf_app hp₁ hq₁, hf_app hp₂ hq₂, b3ProdPoset_le_iff, b3ProdPoset_le_iff]
      tauto)
    (by
      intro b₁ hb₁ b₂ hb₂
      obtain ⟨q₁, hq₁, p₁, hp₁, rfl⟩ := ZFSet.mem_prod.mp hb₁
      obtain ⟨q₂, hq₂, p₂, hp₂, rfl⟩ := ZFSet.mem_prod.mp hb₂
      rw [hg_app hp₁ hq₁, hg_app hp₂ hq₂, b3ProdPoset_le_iff, b3ProdPoset_le_iff]
      tauto)
    (by
      intro a ha
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ha
      rw [hf_app hp hq, hg_app hp hq])
    (by
      intro b hb
      obtain ⟨q, hq, p, hp, rfl⟩ := ZFSet.mem_prod.mp hb
      rw [hg_app hp hq, hf_app hp hq])

/-- Uniformity of `HasCCC` for a forcing poset `(P, le)` as a first-order property. -/
private theorem hasCCC_uniform : TreePoset.Uniform.{u} fun V _ ρ ↦
    ∀ A ∈ V, A ⊆ ρ 0 →
      (∀ x ∈ A, ∀ y ∈ A, x ≠ y →
        ¬ ∃ r ∈ ρ 0, ZFSet.pair r x ∈ ρ 1 ∧ ZFSet.pair r y ∈ ρ 1) →
      IsCountableIn V A := by
  have h1 : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ρ 0 ⊆ ρ 1 ∧
      ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
        ¬ ∃ r ∈ ρ 1, ZFSet.pair r x ∈ ρ 2 ∧ ZFSet.pair r y ∈ ρ 2 := by
    uform_auto
  have h2 : TreePoset.Uniform.{u} fun V _ ρ ↦ HasInjectionIn V (ρ 0) ZFSet.omega.{u} :=
    CaptureFormula.app₂ CaptureFormula.has_injection (.var 0) CaptureFormula.Term.omega
  exact CaptureFormula.all (by
    obtain ⟨φ₁, h₁⟩ := h1
    obtain ⟨φ₂, h₂⟩ := h2
    exact ⟨φ₁.imp φ₂, fun V _ ρ hρ ↦ by
      rw [realize_imp, h₁ V ρ hρ, h₂ V ρ hρ]; exact and_imp⟩)

/-- Thin a dense family of downward-closed local witnesses in a ccc forcing to
a countable antichain in the ground model. -/
theorem pieces_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {R : ZFSet.{u} → Prop} (hc : HasCCC M.carrier P)
    (hd : Definable1 M.carrier R)
    (hdown : ∀ p q, P.Le q p → R p → R q)
    (h : ∀ G, IsGeneric P G → ∃ p ∈ G, R p) :
    ∃ D ∈ M.carrier, D ⊆ P.P ∧ IsCountableIn M.carrier D ∧
      (∀ p ∈ D, R p) ∧ ∀ G, IsGeneric P G → ∃ p ∈ D, p ∈ G := by
  have hv := sep_mem_of_definable hd P.P_mem
  obtain ⟨D, hdD, hs, hh⟩ := exists_max_antichain_in_subset P hv ZFSet.sep_subset
  obtain ⟨hdv, ha⟩ := (mem_antichainsIn P).mp hdD
  refine ⟨D, hdv, ha.1, hc _ hdv ha, fun _ hp ↦ (ZFSet.mem_sep.mp (hs hp)).2, fun G hG ↦ ?_⟩
  have hlem := P.le_mem
  have he : Definable1 M.carrier fun q ↦ ∃ p ∈ D, P.Le q p := by
    unfold ForcingPoset.Le; zfdef_auto
  obtain ⟨q, hq, ⟨p, hp, hqp⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem he
    fun u hu _ ↦ by
      obtain ⟨H, hH, hu'⟩ := exists_generic M P hu
      obtain ⟨v, hvG, hr⟩ := h H hH
      obtain ⟨w, hw, hwu, hwv⟩ := hH.directed hu' hvG
      obtain ⟨d, hd', r, hrP, hrw, hrd⟩ := hh w
        (ZFSet.mem_sep.mpr ⟨hH.subset hw, hdown _ _ hwv hr⟩)
      exact ⟨r, hrP, hrw.trans hwu, d, hd', hrd⟩
  exact ⟨p, hp, hG.upward hq (ha.1 hp) hqp⟩

/-- Under `HasCCC M.carrier P`, a countable subset of a ground set `X` in `M[G]`
is covered by a countable subset of `X` in `M`. -/
theorem countable_cover_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X A : ZFSet.{u}} (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier)
    (hAX : A ⊆ X) (hAc : IsCountableIn (M.extend P hG).carrier A) :
    ∃ B ∈ M.carrier, B ⊆ X ∧ IsCountableIn M.carrier B ∧ A ⊆ B := by
  obtain ⟨I, hIm, hIc, hAI⟩ :=
    proper_countable_cover M P (isProperIn_of_hasCCC P hc) hG hX hA hAX hAc
  have hB := inter_mem hIm hX
  exact ⟨I ∩ X, hB, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hB hIm (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hIc,
    fun _ h ↦ ZFSet.mem_inter.mpr ⟨hAI h, hAX h⟩⟩

/-- Uniformity of a definable 1-place predicate on a forcing extension: if `R`
holds for all `p ∈ G`, some `p ∈ G` forces `R q` for all `q ≤ p`. -/
private theorem eventually_below_of_gen {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {R : ZFSet.{u} → Prop}
    (hR : Definable1 M.carrier R) (h : ∀ p ∈ G, R p) :
    ∃ p ∈ G, ∀ q ∈ P.P, P.Le q p → R q := by
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hdef : Definable1 M.carrier fun q ↦ (∀ r ∈ P.P, P.Le r q → R r) ∨ ¬ R q := by
    unfold ForcingPoset.Le; zfdef_auto [hR]
  obtain ⟨q, hq, hcase, -⟩ := hG.meets_definable_denseBelow hG.one_mem hdef fun u hu _ ↦ by
    by_cases hall : ∀ r ∈ P.P, P.Le r u → R r
    · exact ⟨u, hu, P.le_refl u hu, .inl hall⟩
    · push Not at hall
      obtain ⟨r, hr, hru, hnr⟩ := hall
      exact ⟨r, hr, hru, .inr hnr⟩
  exact ⟨q, hq, hcase.resolve_right (not_not.mpr (h q hq))⟩

/-- Under `HasCCC M.carrier P`, if a downward-closed definable relation `R ⊆ P.P × X`
is covered by a countable set in every `P`-generic extension, then the set of all
`x ∈ X` possibly satisfying `R` is itself countable in `M.carrier`. -/
theorem possible_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hd : ∀ p q, P.Le q p → ∀ x, R p x → R q x)
    (hcnt : ∀ G, ∀ hG : IsGeneric P G,
      ∃ A ∈ (M.extend P hG).carrier, A ⊆ X ∧
        IsCountableIn (M.extend P hG).carrier A ∧
        ∀ p ∈ G, ∀ x ∈ X, R p x → x ∈ A) :
    ∃ E ∈ M.carrier, E ⊆ X ∧ IsCountableIn M.carrier E ∧
      ∀ p ∈ P.P, ∀ x ∈ X, R p x → x ∈ E := by
  let Bound (p B : ZFSet.{u}) := ∀ q ∈ P.P, P.Le q p → ∀ x ∈ X, R q x → x ∈ B
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hBm := ctbl_mem hX
  have hD : Definable2 M.carrier Bound := by unfold Bound ForcingPoset.Le; zfdef_auto [hR]
  have hQ : Definable1 M.carrier fun p ↦ ∃ B ∈ ctbl M.carrier X, Bound p B := by
    zfdef_auto [hD]
  obtain ⟨D, hDm, -, hDc, hs, hh⟩ := pieces_of_ccc hc hQ
    (fun _ _ h ⟨B, hB, ht⟩ ↦ ⟨B, hB, fun r hr hl ↦ ht r hr (hl.trans h)⟩)
    (fun G hG ↦ by
      obtain ⟨A, hAm, hAX, hAc, he⟩ := hcnt G hG
      obtain ⟨B, hB, hBX, hBc, hAB⟩ := countable_cover_of_ccc hc hG hX hAm hAX hAc
      have hRB : Definable1 M.carrier fun p ↦ ∀ x ∈ X, R p x → x ∈ B := by zfdef_auto [hR]
      obtain ⟨p, hp, hpb⟩ := eventually_below_of_gen hG hRB
        (fun p hp x hx hr ↦ hAB (he p hp x hx hr))
      exact ⟨p, hp, B, (mem_ctbl hX).mpr ⟨hB, hBX, hBc⟩, hpb⟩)
  obtain ⟨f, hfm, hff, he⟩ := exists_selector_of_definable hDm hBm hD hs
  have hm {B : ZFSet.{u}} (hB : B ∈ ran f) : B ∈ ctbl M.carrier X :=
    (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp hB).choose_spec)).2
  have hrc : IsCountableIn M.carrier (ran f) := by
    obtain ⟨g, hgm, hgi⟩ := hDc
    refine hasInjectionIn_trans (ran_mem hfm) hDm omega_mem ?_ ⟨g, hgm, hgi⟩
    have hdef : Definable2 M.carrier fun B p ↦ p ∈ D ∧ ZFSet.pair p B ∈ f := by zfdef_auto
    obtain ⟨s, hsm, hsf, hsR⟩ := exists_selector_of_definable (ran_mem hfm) hDm hdef
      fun B hB ↦ by
        obtain ⟨p, hp⟩ := mem_ran.mp hB
        exact ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1,
          (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩
    refine ⟨s, hsm, isInjection_of_apply_inj hsf fun B₁ hB₁ B₂ hB₂ heq ↦ ?_⟩
    have h1 := (hsR B₁ hB₁).2
    have h2 := (hsR B₂ hB₂).2
    rw [heq] at h1
    exact (apply_eq_of_mem (isFunction_of_isFunc hff) h1).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hff) h2)
  have hc' := isCountableIn_sUnion_of_isCountableIn (ran_mem hfm) hrc
    fun _ hB ↦ ((mem_ctbl hX).mp (hm hB)).2.2
  refine ⟨ZFSet.sUnion (ran f), sUnion_mem (ran_mem hfm), ?_, hc', ?_⟩
  · intro x hx
    obtain ⟨B, hB, hxB⟩ := ZFSet.mem_sUnion.mp hx
    exact ((mem_ctbl hX).mp (hm hB)).2.1 hxB
  · intro p hp x hx hr
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    obtain ⟨q, hqD, hqG⟩ := hh G hG
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    exact ZFSet.mem_sUnion.mpr ⟨apply f q, mem_ran.mpr ⟨q, graph_of_isFunc hff hqD⟩,
      he q hqD r (hG.subset hrG) hrq x hx (hd p r hrp x hr)⟩

/-- If every `P`-generic preserves `HasCCC` of `Q`, then `b3ProdPoset P Q` is ccc. -/
theorem b3ProdPoset_ccc_of_all_generic {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (hall : ∀ G, ∀ hG : IsGeneric P G,
      HasCCC (M.extend P hG).carrier
        (forcingPoset_ofSub Q (subset_genericExtension P hG.one_mem Q.P_mem)
          (subset_genericExtension P hG.one_mem Q.le_mem)
          (subset_genericExtension P hG.one_mem Q.one_mem))) :
    HasCCC M.carrier (b3ProdPoset P Q) := by
  intro A hA hanti
  let R (p q : ZFSet.{u}) := ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ P.Le p a
  have hPm : P.P ∈ M.carrier := P.P_mem
  have hlem : P.le ∈ M.carrier := P.le_mem
  have hR_def : Definable2 M.carrier R := by unfold R ForcingPoset.Le; zfdef_auto
  have hR_down : ∀ p q, P.Le q p → ∀ x, R p x → R q x := by
    rintro p q hqp x ⟨a, ha, hax, hpa⟩
    exact ⟨a, ha, hax, hqp.trans hpa⟩
  obtain ⟨E, hEm, hEQ, hEc, hEsub⟩ :=
    possible_of_ccc hP Q.P_mem hR_def hR_down fun G hG ↦ by
      let W := M.extend P hG
      have hMW : M.carrier ⊆ W.carrier := subset_genericExtension P hG.one_mem
      have hGm : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension P hG.toIsFilter
      let AG := ZFSet.sep (fun q ↦ ∃ a ∈ genericSet P G, ZFSet.pair a q ∈ A) Q.P
      have hAW : A ∈ W.carrier := hMW hA
      have hAGm : AG ∈ W.carrier := sep_mem_of_definable (by zfdef_auto) (hMW Q.P_mem)
      have hAG_anti :
          (forcingPoset_ofSub Q (hMW Q.P_mem) (hMW Q.le_mem) (hMW Q.one_mem)).IsAntichain AG := by
        refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne hcomp ↦ ?_⟩
        obtain ⟨hq₁Q, a₁, ha₁, ha₁A⟩ := ZFSet.mem_sep.mp hq₁
        obtain ⟨hq₂Q, a₂, ha₂, ha₂A⟩ := ZFSet.mem_sep.mp hq₂
        have ha₁G := (mem_genericSet hG.subset).mp ha₁
        have ha₂G := (mem_genericSet hG.subset).mp ha₂
        obtain ⟨a, ha, ha₁', ha₂'⟩ := hG.directed ha₁G ha₂G
        obtain ⟨r, hr, hr₁, hr₂⟩ := hcomp
        have hne' : ZFSet.pair a₁ q₁ ≠ ZFSet.pair a₂ q₂ :=
          fun h ↦ hne (ZFSet.pair_inj.mp h).2
        exact hanti.2 _ ha₁A _ ha₂A hne'
          ⟨ZFSet.pair a r, ZFSet.pair_mem_prod.mpr ⟨hG.subset ha, hr⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₁G, hq₁Q, ha₁', hr₁⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₂G, hq₂Q, ha₂', hr₂⟩⟩
      refine ⟨AG, hAGm, ZFSet.sep_subset, hall G hG AG hAGm hAG_anti, ?_⟩
      rintro p hp q hq ⟨a, ha, hax, hpa⟩
      exact ZFSet.mem_sep.mpr
        ⟨hq, a, (mem_genericSet hG.subset).mpr (hG.upward hp ha hpa), hax⟩
  have hfiber_ccc : ∀ q ∈ E,
      IsCountableIn M.carrier (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) := by
    intro q hq
    have hqM : q ∈ M.carrier := trans Q.P_mem (hEQ hq)
    let Fq := ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P
    have hFq : Fq ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) P.P_mem
    refine hP Fq hFq ⟨ZFSet.sep_subset, fun a₁ ha₁ a₂ ha₂ hne hcomp ↦ ?_⟩
    obtain ⟨ha₁P, ha₁A⟩ := ZFSet.mem_sep.mp ha₁
    obtain ⟨ha₂P, ha₂A⟩ := ZFSet.mem_sep.mp ha₂
    obtain ⟨r, hr, hr₁, hr₂⟩ := hcomp
    have hqQ := hEQ hq
    have hne' : ZFSet.pair a₁ q ≠ ZFSet.pair a₂ q := fun h ↦ hne (ZFSet.pair_inj.mp h).1
    exact hanti.2 _ ha₁A _ ha₂A hne'
      ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hqQ⟩,
        b3ProdPoset_le_iff.mpr ⟨hr, hqQ, ha₁P, hqQ, hr₁, Q.le_refl q hqQ⟩,
        b3ProdPoset_le_iff.mpr ⟨hr, hqQ, ha₂P, hqQ, hr₂, Q.le_refl q hqQ⟩⟩
  let S := ZFSet.sep (fun T ↦ ∃ q ∈ E,
    T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q}) (powersetIn M.carrier A)
  have hS_def : Definable2 M.carrier fun T q ↦
      T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q} := by
    have hT' := TransitiveModel.trans (M := M.carrier)
    have hN' := TransitiveModel.nonempty (M := M.carrier)
    have hmem_pair : DefinablePred M.carrier fun ρ ↦
        ∃ a ∈ P.P, ZFSet.pair a (ρ 2) ∈ A ∧ ρ 0 = ZFSet.pair a (ρ 2) :=
      (Delta0Pred.bex_const hT' hPm
        ((Delta0Pred.pair_mem_const hT' hN' hA 0 3).and
          (Delta0Pred.isPair hT' hN' 0 3 1))).toDefinable
    have hd : Definable2 M.carrier fun T q ↦
        ∀ z ∈ M.carrier, z ∈ T ↔ ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ z = ZFSet.pair a q :=
      DefinablePred.all
        ((Delta0Pred.mem hN' 0 1).toDefinable.iff hmem_pair)
    refine hd.of_iff fun ρ hρ ↦ ?_
    have hsub_def : Definable1 M.carrier fun a ↦ ZFSet.pair a (ρ 1) ∈ A :=
      (Delta0Pred.pair_mem_const hT' hN' hA 1 0).spec (hρ 1) |>.toDefinable.of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    have hTm : ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a (ρ 1) ∈ A) P.P) {ρ 1} ∈ M.carrier :=
      prod_mem (sep_mem_of_definable hsub_def hPm) (singleton_mem (hρ 1))
    constructor
    · intro h
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · obtain ⟨a, ha, hA', heq⟩ := (h z (trans (hρ 0) hz)).mp hz
        rw [heq]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hA'⟩, ZFSet.mem_singleton.mpr rfl⟩
      · obtain ⟨a, ha, b, hb, heq⟩ := ZFSet.mem_prod.mp hz
        obtain rfl := ZFSet.mem_singleton.mp hb
        obtain ⟨haP, haA⟩ := ZFSet.mem_sep.mp ha
        exact (h z (trans hTm hz)).mpr ⟨a, haP, haA, heq⟩
    · intro he z _
      rw [he]
      constructor
      · intro hz
        obtain ⟨a, ha, b, hb, heq⟩ := ZFSet.mem_prod.mp hz
        obtain rfl := ZFSet.mem_singleton.mp hb
        obtain ⟨haP, haA⟩ := ZFSet.mem_sep.mp ha
        exact ⟨a, haP, haA, heq⟩
      · rintro ⟨a, ha, hA', heq⟩
        rw [heq]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hA'⟩, ZFSet.mem_singleton.mpr rfl⟩
  have hSM : S ∈ M.carrier := sep_mem_of_definable (by zfdef_auto [hS_def]) (powersetIn_mem hA)
  have hS_sub : A ⊆ ZFSet.sUnion S := by
    intro z hz
    obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
    have hqE : q ∈ E := hEsub a ha q hq ⟨a, ha, hz, P.le_refl a ha⟩
    have hqM : q ∈ M.carrier := trans Q.P_mem hq
    let Tq := ZFSet.sep (fun x ↦ ZFSet.pair x q ∈ A) P.P
    have hTqM : Tq ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) P.P_mem
    refine ZFSet.mem_sUnion.mpr ⟨ZFSet.prod Tq {q}, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hA).mpr ⟨prod_mem hTqM (singleton_mem hqM), fun w hw ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hw
        obtain rfl := ZFSet.mem_singleton.mp hy
        exact (ZFSet.mem_sep.mp hx).2⟩, q, hqE, rfl⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hz⟩, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hSc : IsCountableIn M.carrier S := by
    obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hSM hEm hS_def
      fun _ hT ↦ (ZFSet.mem_sep.mp hT).2
    have hfinj : IsInjection S E f :=
      isInjection_of_apply_inj hff fun T₁ hT₁ T₂ hT₂ heq ↦
        (hfR T₁ hT₁).trans (heq ▸ (hfR T₂ hT₂).symm)
    exact hasInjectionIn_trans hSM hEm omega_mem ⟨f, hfm, hfinj⟩ hEc
  have hS_cnt : ∀ T ∈ S, IsCountableIn M.carrier T := by
    intro T hT
    obtain ⟨-, q, hqE, rfl⟩ := ZFSet.mem_sep.mp hT
    have hqM : q ∈ M.carrier := trans Q.P_mem (hEQ hqE)
    exact isCountableIn_prod (sep_mem_of_definable (by zfdef_auto) P.P_mem) (singleton_mem hqM)
      (hfiber_ccc q hqE) (isCountableIn_singleton hqM)
  exact isCountableIn_of_subset hA (sUnion_mem hSM) hS_sub
    (isCountableIn_sUnion_of_isCountableIn hSM hSc hS_cnt)

/-- If `P` is ccc in `M` and `b3ProdPoset P Q` fails ccc in `M`, then some condition
`B ∈ P.P` forces `¬ HasCCC` of `Q` in every `P`-generic containing `B`. -/
theorem exists_cond_forcing_not_ccc {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ P.P, ∀ G, ∀ hG : IsGeneric P G, B ∈ G →
      ¬ HasCCC (M.extend P hG).carrier
        (forcingPoset_ofSub Q (subset_genericExtension P hG.one_mem Q.P_mem)
          (subset_genericExtension P hG.one_mem Q.le_mem)
          (subset_genericExtension P hG.one_mem Q.one_mem)) := by
  have hex : ∃ G, ∃ hG : IsGeneric P G,
      ¬ HasCCC (M.extend P hG).carrier
        (forcingPoset_ofSub Q (subset_genericExtension P hG.one_mem Q.P_mem)
          (subset_genericExtension P hG.one_mem Q.le_mem)
          (subset_genericExtension P hG.one_mem Q.one_mem)) := by
    by_contra! hall
    exact hnot (b3ProdPoset_ccc_of_all_generic hP hall)
  obtain ⟨G, hG, hbad⟩ := hex
  let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one Q.P else check P.one Q.le
  have hv (i) : ρ i ∈ M.carrier := by
    unfold ρ; split <;> exact check_mem P.one_mem (by first | exact Q.P_mem | exact Q.le_mem)
  have hn (i) : IsName P.P (ρ i) := by
    unfold ρ; split <;> exact isName_check P.one_mem_P _
  obtain ⟨φ, hφ⟩ := hasCCC_uniform.{u}
  have hr {H} (hH : IsGeneric P H) :
      Realize (genericExtension M.carrier P.P H) φ (val H ∘ ρ) ↔
        HasCCC (M.extend P hH).carrier
          (forcingPoset_ofSub Q (subset_genericExtension P hH.one_mem Q.P_mem)
            (subset_genericExtension P hH.one_mem Q.le_mem)
            (subset_genericExtension P hH.one_mem Q.one_mem)) := by
    refine (hφ (M.extend P hH).carrier _ fun i ↦ ⟨_, hv i, hn i, rfl⟩).trans ?_
    simp only [ρ, ite_true, Nat.one_ne_zero, ite_false, val_check hH.one_mem,
      HasCCC, ForcingPoset.IsAntichain, ForcingPoset.Incompat,
      ForcingPoset.Compat, ForcingPoset.Le, forcingPoset_ofSub, and_imp]
  obtain ⟨B, hBG, hBforce⟩ := (truth_lemma hG (ZFFormula.not φ) hv hn).mp (by
    change ¬ Realize _ φ _
    exact mt (hr hG).mp hbad)
  exact ⟨B, hG.subset hBG, fun H hH hBH hccc ↦
    ((truth_lemma hH (ZFFormula.not φ) hv hn).mpr ⟨B, hBH, hBforce⟩) ((hr hH).mpr hccc)⟩

/-- Symmetric product-ccc dichotomy: if `Q` is ccc in `M` and `b3ProdPoset P Q`
fails ccc in `M`, then some condition `B ∈ Q.P` forces `¬ HasCCC` of `P` in every
`Q`-generic extension containing `B`. -/
theorem exists_cond_forcing_not_ccc_of_prod {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hQ : HasCCC M.carrier Q) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ Q.P, ∀ G, ∀ hG : IsGeneric Q G, B ∈ G →
      ¬ HasCCC (M.extend Q hG).carrier
        (forcingPoset_ofSub P (subset_genericExtension Q hG.one_mem P.P_mem)
          (subset_genericExtension Q hG.one_mem P.le_mem)
          (subset_genericExtension Q hG.one_mem P.one_mem)) := by
  have hnot_swap : ¬ HasCCC M.carrier (b3ProdPoset Q P) := by
    intro hccc
    let e := b3ProdSwapIso P Q
    exact hnot fun A hA hanti ↦ by
      let B := ZFSet.sep (fun y ↦ apply e.invEmb.fn y ∈ A) (b3ProdPoset Q P).P
      have hBm : B ∈ M.carrier := by
        have hEq := def_apply_fn_eq e.invEmb.fn_mem (isFunction_of_isFunc e.invEmb.isFunc)
        have hd : Definable1 M.carrier fun y ↦ apply e.invEmb.fn y ∈ A :=
          (DefinablePred.ex ((hEq.reindex fun | 0 => 0 | _ => 1).and
            (Delta0Pred.mem_const hA 0).toDefinable)).of_iff fun _ hρ ↦ by
              dsimp only [Function.comp_def, envCons_zero, envCons_succ]
              exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
               fun hm ↦ ⟨_, apply_mem e.invEmb.fn_mem (hρ 0), rfl, hm⟩⟩
        exact sep_mem_of_definable hd (b3ProdPoset Q P).P_mem
      have hBanti : (b3ProdPoset Q P).IsAntichain B := by
        refine ⟨ZFSet.sep_subset, fun y₁ hy₁ y₂ hy₂ hne ⟨r, hr, hr₁, hr₂⟩ ↦ ?_⟩
        obtain ⟨hy₁P, h1⟩ := ZFSet.mem_sep.mp hy₁
        obtain ⟨hy₂P, h2⟩ := ZFSet.mem_sep.mp hy₂
        have hne' : apply e.invEmb.fn y₁ ≠ apply e.invEmb.fn y₂ := fun h ↦ by
          have := congrArg (apply e.toEmb.fn) h
          rw [e.right_inv y₁ hy₁P, e.right_inv y₂ hy₂P] at this
          exact hne this
        exact hanti.2 _ h1 _ h2 hne'
          ⟨apply e.invEmb.fn r, apply_mem_codomain e.invEmb.isFunc hr,
            e.invEmb.mono r hr y₁ hy₁P hr₁, e.invEmb.mono r hr y₂ hy₂P hr₂⟩
      have hBc := hccc B hBm hBanti
      have hdef_to : Definable2 M.carrier fun x y ↦ y = apply e.toEmb.fn x :=
        ((def_apply_fn_eq e.toEmb.fn_mem (isFunction_of_isFunc e.toEmb.isFunc)).reindex
          fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hA hBm hdef_to fun x hx ↦ by
        have hxP := hanti.1 hx
        have hyP := apply_mem_codomain e.toEmb.isFunc hxP
        exact ⟨apply e.toEmb.fn x, ZFSet.mem_sep.mpr ⟨hyP, by rwa [e.left_inv x hxP]⟩, rfl⟩
      have hfinj : IsInjection A B f :=
        isInjection_of_apply_inj hff fun x₁ hx₁ x₂ hx₂ heq ↦ by
          have h1 := (hfR x₁ hx₁).symm.trans (heq.trans (hfR x₂ hx₂))
          have := congrArg (apply e.invEmb.fn) h1
          rwa [e.left_inv x₁ (hanti.1 hx₁), e.left_inv x₂ (hanti.1 hx₂)] at this
      exact hasInjectionIn_trans hA hBm omega_mem ⟨f, hfm, hfinj⟩ hBc
  exact exists_cond_forcing_not_ccc hQ hnot_swap

/-! ### 2. Wide `ω₂` catalog and cofinal calendar bookkeeping -/

/-- All functions assigning to each element of `T` a countable subset of `pool`. -/
def wideCatalog (V : Set ZFSet.{u}) [TransitiveModel V] (pool T : ZFSet.{u}) : ZFSet.{u} :=
  funsIn V T (ctbl V pool)

/-- `wideCatalog` belongs to `V`. -/
theorem wideCatalog_mem {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hpool : pool ∈ V) (hT : T ∈ V) : wideCatalog V pool T ∈ V :=
  funsIn_mem hT (ctbl_mem hpool)

/-- Under `CHIn V`, `ctbl V X` injects into `alephNatIn V (n + 1)` whenever `X` does. -/
theorem size_countable_subsets_tools {V : Set ZFSet.{u}} [TransitiveModel V]
    (n : ℕ) (hCH : CHIn V) {X : ZFSet.{u}} (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (ctbl V X) (alephNatIn V (n + 1)) := by
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have hw := omega_subset_alephNatIn (M := V) (n + 1)
  have hF := funsIn_mem omega_mem hX
  have hFκ := hasInjectionIn_trans hF (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_funsIn_of_codomain omega_mem hX hκ hx)
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n)
  have hdef_ran : Definable2 V fun f S ↦ S = ran f := by
    have fst_mem {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V :=
      TransitiveModel.trans (TransitiveModel.trans hp
        (by unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
    have h : Definable2 V fun f S ↦ ∀ y ∈ V, y ∈ S ↔ ∃ x ∈ V, ZFSet.pair x y ∈ f := by
      zfdef_auto
    exact h.of_iff fun ρ hρ ↦ by
      dsimp only
      have hrm := ran_mem (hρ 0)
      have heq : ρ 1 = ran (ρ 0) ↔ ∀ y ∈ V, y ∈ ρ 1 ↔ y ∈ ran (ρ 0) :=
        ⟨fun e _ _ ↦ by rw [e], fun e ↦ ZFSet.ext fun y ↦
          ⟨fun hy ↦ (e y (TransitiveModel.trans (hρ 1) hy)).mp hy,
           fun hy ↦ (e y (TransitiveModel.trans hrm hy)).mpr hy⟩⟩
      rw [heq]
      refine forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ?_
      rw [mem_ran]
      exact ⟨fun ⟨x, _, hx⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦
        ⟨x, fst_mem (TransitiveModel.trans (hρ 0) hx), hx⟩⟩
  obtain ⟨R, hm, hf, hd, he⟩ := mkFuncIn_mem hF
    (fun _ h ↦ ran_mem (trans hF h)) hdef_ran
  have hr := ran_mem hm
  have hR := hasInjectionIn_trans hr hF hκ
    (hd ▸ hasInjectionIn_ran_of_func (dom_mem hm) hm hf.isFunc_dom_ran) hFκ
  have h0 := singleton_mem (empty_mem V)
  have h0' : HasInjectionIn V ({∅} : ZFSet.{u}) (alephNatIn V (n + 1)) :=
    hasInjectionIn_of_subset h0 fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hw ZFSet.omega_zero
  refine hasInjectionIn_trans (ctbl_mem hX) (union_mem h0 hr) hκ
    (hasInjectionIn_of_subset (ctbl_mem hX) ?_)
    (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn (n + 1)) hw h0 hr h0' hR)
  intro A ha
  obtain ⟨ham, hs, hc⟩ := (mem_ctbl hX).mp ha
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨f, hf', hrf⟩ := exists_funsIn_ran_eq_of_isCountableIn ham hX hs hc ha
  refine ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨f, ?_⟩))
  rw [← hrf, ← he f hf']
  exact pair_apply_mem hf (by rw [hd]; exact hf')

/-- Under CH and `2^ℵ₁ = ℵ₂`, any `wideCatalog` over an `ℵ₁`-sized domain and
an `ℵ₂`-sized pool injects into `ℵ₂`. -/
theorem wideCatalog_size {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    HasInjectionIn V (wideCatalog V pool T) (aleph2In V) := by
  have hc := size_countable_subsets_tools 1 hCH hpool hpsize
  exact hasInjectionIn_trans (wideCatalog_mem hpool hT) (funsIn_mem hT aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hT (ctbl_mem hpool) aleph2In_mem hc)
    (hasInjectionIn_trans (funsIn_mem hT aleph2In_mem) (funsIn_mem aleph1In_mem aleph2In_mem)
      aleph2In_mem (hasInjectionIn_funsIn_of_domain_inj hT aleph1In_mem aleph2In_mem
        (omega_subset_alephNatIn 2 ZFSet.omega_zero) hTsize)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp))

/-- Evaluate a `wideCatalog` code against a generic filter `G`. -/
def wideDecoded (T a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ p ∈ G, p ∈ apply a t) T

/-- Membership in `wideDecoded`. -/
theorem mem_wideDecoded {T a : ZFSet.{u}} {G : Set ZFSet.{u}} {t : ZFSet.{u}} :
    t ∈ wideDecoded T a G ↔ t ∈ T ∧ ∃ p ∈ G, p ∈ apply a t :=
  ZFSet.mem_sep

/-- Every subset `A ⊆ T` in a ccc generic extension is decoded from a code
in `wideCatalog M.carrier P.P T`. -/
theorem wide_catalog_read {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {T A : ZFSet.{u}} (hT : T ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hs : A ⊆ T) :
    ∃ a ∈ wideCatalog M.carrier P.P T, A = wideDecoded T a G := by
  obtain ⟨R, hRm, hReq⟩ := ForcingPoset.exists_readRelation hG hT hA
  have hPm := P.P_mem
  have hlem := P.le_mem
  let At (p t : ZFSet.{u}) := p ∈ P.P ∧ ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair q t ∈ R
  have hAt_def : Definable2 M.carrier At := by
    have hT' := TransitiveModel.trans (M := M.carrier)
    have hN' := TransitiveModel.nonempty (M := M.carrier)
    have hd1 : Definable2 M.carrier fun p t ↦
        ∃ q ∈ P.P, ZFSet.pair p q ∈ P.le ∧ ZFSet.pair q t ∈ R :=
      (Delta0Pred.bex_const hT' hPm
        ((Delta0Pred.pair_mem_const hT' hN' hlem 1 0).and
          (Delta0Pred.pair_mem_const hT' hN' hRm 0 2))).toDefinable
    exact ((Delta0Pred.mem_const hPm 0).toDefinable.and hd1).of_iff fun _ _ ↦ Iff.rfl
  have hAt_down : ∀ {p q t}, P.Le q p → At p t → At q t := by
    rintro p q t hqp ⟨_, r, hr, hpr, hrt⟩
    exact ⟨hqp.mem_left, r, hr, hqp.trans hpr, hrt⟩
  let Good (t C : ZFSet.{u}) := (∀ p ∈ C, At p t) ∧
    ∀ p ∈ P.P, At p t → ∃ q ∈ C, P.Compat p q
  have hcompat : Definable2 M.carrier P.Compat := def_compat_tools P
  have hT' := TransitiveModel.trans (M := M.carrier)
  have hd : Definable2 M.carrier Good := by
    have h1 : Definable2 M.carrier fun t C ↦ ∀ p ∈ C, At p t :=
      (DefinablePred.ball hT' 1 (hAt_def.reindex fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    have h2 : Definable2 M.carrier fun t C ↦ ∀ p ∈ P.P, At p t → ∃ q ∈ C, P.Compat p q :=
      (DefinablePred.ball_const hT' hPm
        ((hAt_def.reindex fun | 0 => 0 | _ => 1).imp
          (DefinablePred.bex hT' 2 (hcompat.reindex fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    exact h1.and h2
  have hex : ∀ t ∈ T, ∃ C ∈ ctbl M.carrier P.P, Good t C := by
    intro t ht
    have ht' := trans hT ht
    have hAt_t : Definable1 M.carrier (fun p ↦ At p t) :=
      ((hAt_def.reindex fun | 0 => 1 | _ => 0).spec ht').of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    have hD : ZFSet.sep (fun p ↦ At p t) P.P ∈ M.carrier :=
      sep_mem_of_definable hAt_t hPm
    obtain ⟨C, hCa, hCs, hCm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
    obtain ⟨hCmem, hant⟩ := (mem_antichainsIn P).mp hCa
    exact ⟨C, (mem_ctbl hPm).mpr ⟨hCmem, hant.1, hc _ hCmem hant⟩,
      fun _ h ↦ (ZFSet.mem_sep.mp (hCs h)).2,
      fun p hp hAt ↦ hCm p (ZFSet.mem_sep.mpr ⟨hp, hAt⟩)⟩
  obtain ⟨a, ha, hf, hh⟩ := exists_selector_of_definable hT (ctbl_mem hPm) hd hex
  refine ⟨a, (mem_funsIn hT (ctbl_mem hPm)).mpr ⟨ha, hf⟩, ?_⟩
  ext t
  rw [mem_wideDecoded]
  constructor
  · intro htA
    have htT : t ∈ T := hs htA
    have htR : t ∈ P.readRelation G T R := by
      rw [hReq]; exact ZFSet.mem_inter.mpr ⟨htT, htA⟩
    obtain ⟨-, p, hpG, hpR⟩ := (ForcingPoset.mem_readRelation hG.subset).mp htR
    have hpm : p ∈ P.P := hG.subset hpG
    have hAt : At p t := ⟨hpm, p, hpm, P.le_refl p hpm, hpR⟩
    have ham := apply_mem ha (trans hT htT)
    have hd' : Definable1 M.carrier (fun r ↦ ∃ q ∈ apply a t, P.Le r q) := by
      unfold ForcingPoset.Le; zfdef_auto
    obtain ⟨r, hr, ⟨q, hq, hl⟩, -⟩ := hG.meets_definable_denseBelow hpG hd' (by
      intro v hv hvp
      obtain ⟨q, hq, r, hr, h₁, h₂⟩ := (hh t htT).2 v hv (hAt_down hvp hAt)
      exact ⟨r, hr, h₁, q, hq, h₂⟩)
    exact ⟨htT, q, hG.upward hr hl.mem_right hl, hq⟩
  · rintro ⟨htT, p, hpG, hpa⟩
    obtain ⟨-, q, hqP, hpq, hqR⟩ := (hh t htT).1 p hpa
    have hqG : q ∈ G := hG.upward hpG hqP hpq
    have hmem : t ∈ T ∩ A := by
      rw [← hReq]
      exact (ForcingPoset.mem_readRelation hG.subset).mpr ⟨htT, q, hqG, hqR⟩
    exact (ZFSet.mem_inter.mp hmem).2

/-- Every code in `wideCatalog V pool T` has an `ℵ₁`-sized support of conditions
in `pool`. -/
theorem wideCatalog_support_small {V : Set ZFSet.{u}} [TransitiveModel V]
    {pool T a : ZFSet.{u}} (hpool : pool ∈ V) (hT : T ∈ V)
    (hTsize : HasInjectionIn V T (aleph1In V)) (ha : a ∈ wideCatalog V pool T) :
    HasInjectionIn V (ZFSet.sUnion (ran a)) (aleph1In V) := by
  obtain ⟨ham, hf⟩ := (mem_funsIn hT (ctbl_mem hpool)).mp ha
  have he : ∀ C ∈ ran a, C ∈ ctbl V pool := fun C hC ↦
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hC).choose_spec)).2
  have hc := hasInjectionIn_trans (ran_mem ham) hT aleph1In_mem
    (hasInjectionIn_ran_of_func hT ham hf) hTsize
  exact hasInjectionIn_sUnion_of_aleph1 (ran_mem ham) hc fun C hC ↦
    hasInjectionIn_trans (trans (ctbl_mem hpool) (he C hC)) omega_mem aleph1In_mem
      ((mem_ctbl hpool).mp (he C hC)).2.2
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- Every vertical slice of an injection `A × ω₂ ↪ ω₂` is unbounded in `ω₂`. -/
theorem late_index {V : Set ZFSet.{u}} [TransitiveModel V] {A e a i : ZFSet.{u}}
    (hA : A ∈ V) (he : e ∈ V)
    (hin : IsInjection (ZFSet.prod A (aleph2In V)) (aleph2In V) e)
    (ha : a ∈ A) (hi : i ∈ aleph2In V) :
    ∃ k ∈ aleph2In V, i ⊆ apply e (ZFSet.pair a k) := by
  by_contra! h
  have hi' := trans aleph2In_mem hi
  have ha' := trans hA ha
  have hd : Definable2 V (fun k j ↦ j = apply e (ZFSet.pair a k)) := by
    zfdef_auto
  obtain ⟨d, hd, hf, hu⟩ := exists_selector_of_definable aleph2In_mem hi' hd fun k hk ↦ by
    have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    exact ⟨_, ((isOrdinal_aleph2In.mem hj).mem_or_subset
      (isOrdinal_aleph2In.mem hi)).resolve_right (h k hk), rfl⟩
  apply not_hasInjectionIn_aleph2In_aleph1In (M := V)
  refine hasInjectionIn_trans aleph2In_mem hi' aleph1In_mem
    ⟨d, hd, isInjection_of_apply_inj hf ?_⟩
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)
  intro k hk l hl heq
  rw [hu k hk, hu l hl] at heq
  exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    (ZFSet.pair_mem_prod.mpr ⟨ha, hl⟩) heq)).2

/-- A cofinal `ω₂`-timetable hitting every element of an `ℵ₂`-sized set `A`. -/
theorem repetitions {V : Set ZFSet.{u}} [TransitiveModel V] {A : ZFSet.{u}}
    (hA : A ∈ V) (hsize : HasInjectionIn V A (aleph2In V)) :
    ∃ b ∈ V, ∀ a ∈ A, ∀ i ∈ aleph2In V, ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a := by
  have h₂ := aleph2In_mem (M := V)
  have hprod : HasInjectionIn V (ZFSet.prod A (aleph2In V)) (aleph2In V) :=
    hasInjectionIn_trans (prod_mem hA h₂) (prod_mem h₂ h₂) h₂
      (hasInjectionIn_prod_map hA h₂ h₂ h₂ hsize (hasInjectionIn_of_subset h₂ fun _ h ↦ h))
      (hasInjectionIn_card_prod_self h₂ (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2))
  obtain ⟨e, he, hin⟩ := hprod
  let R (j a : ZFSet.{u}) := ∃ k ∈ aleph2In V, apply e (ZFSet.pair a k) = j
  have hd : Definable2 V R := by unfold R; zfdef_auto
  let b := ZFSet.pairSep R (aleph2In V) A
  have hb : IsFunction b := by
    constructor
    · intro z hz
      obtain ⟨j, _, a, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨j, a, rfl⟩
    intro j a c ha hc
    obtain ⟨-, ha, k, hk, h₁⟩ := pair_mem_pairSep_iff.mp ha
    obtain ⟨-, hc, l, hl, h₂⟩ := pair_mem_pairSep_iff.mp hc
    exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hc, hl⟩) (h₁.trans h₂.symm))).1
  refine ⟨b, pairSep_mem hd h₂ hA, fun a ha i hi ↦ ?_⟩
  obtain ⟨k, hk, hij⟩ := late_index hA he hin ha hi
  have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
  exact ⟨_, hj, hij, apply_eq_of_mem hb (pair_mem_pairSep_iff.mpr ⟨hj, ha, k, hk, rfl⟩)⟩

/-- A cofinal timetable of length `ω₂` hitting every code in `wideCatalog V pool T`. -/
structure WideCalendar (V : Set ZFSet.{u}) [TransitiveModel V] (pool T b : ZFSet.{u}) : Prop where
  /-- The domain belongs to `V`. -/
  domain_mem : T ∈ V
  /-- The domain injects into `ℵ₁`. -/
  domain_small : HasInjectionIn V T (aleph1In V)
  /-- The timetable function belongs to `V`. -/
  book_mem : b ∈ V
  /-- Every code in `wideCatalog V pool T` recurs cofinally below `ω₂`. -/
  hits : ∀ a ∈ wideCatalog V pool T, ∀ i ∈ aleph2In V,
    ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a

/-- Existence of a cofinal `WideCalendar` for any `ℵ₁`-sized domain and `ℵ₂`-sized pool
under CH and `2^ℵ₁ = ℵ₂`. -/
theorem wide_calendar {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    ∃ b, WideCalendar V pool T b := by
  obtain ⟨b, hb, hh⟩ := repetitions (wideCatalog_mem hpool hT)
    (wideCatalog_size hCH hp hpool hpsize hT hTsize)
  exact ⟨b, hT, hTsize, hb, hh⟩

end TopologyByExample.Forcing.Tools
