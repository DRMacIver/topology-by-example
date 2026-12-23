/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.Quotient
public import TopologyByExample.Forcing.Boolean.Projection

/-!
# The chain condition for forcing quotients

We prove the reusable quotient-ccc bridge needed by the extra-vertex
orders `Θ_{i, n}` of `notes/forcing/eight-models/extensions.md`:

1. `HasProjection P Q g`: a forcing projection from `Q` onto `P` given by
   an internal function graph `g : Q.P → P.P` (preserving `one`, monotone,
   surjective, and lifting strengthenings).
2. `quotientPoset P Q g hπ hG`: the quotient poset
   `{ q ∈ Q.P | apply g q ∈ G }` inside `M[G]`, ordered by `Q.le`.
3. `hasCCC_of_projection`: if `Q` is ccc and `HasProjection P Q g`, then `P`
   is ccc.
4. `quotientPoset_ccc`: if `Q` is ccc and `HasProjection P Q g`, then for
   every `P`-generic `G`, `quotientPoset P Q g hπ hG` is ccc in `M[G]`.
5. `traceCCC_of_quotient`: if for every arity `m ∈ ω`, `positives M[G] X m`
   maps into a ccc quotient `quotientPoset P (Θ m) (g m) (hπ m) hG` in a
   way that reflects incompatibility, then `TraceCCC M[G] X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
  {P Q : ForcingPoset M.carrier} {g : ZFSet.{u}}
  {X m p q r A B : ZFSet.{u}}

/-- A forcing projection from `Q` onto `P` inside `M.carrier`, represented
by its internal function graph `g : Q.P → P.P`. -/
structure HasProjection (P Q : ForcingPoset M.carrier) (g : ZFSet.{u}) : Prop where
  /-- The graph belongs to `M.carrier`. -/
  mem : g ∈ M.carrier
  /-- `g` is a total function from `Q.P` to `P.P`. -/
  func : ZFSet.IsFunc Q.P P.P g
  /-- `g` preserves the top condition. -/
  map_one : apply g Q.one = P.one
  /-- `g` is monotone. -/
  mono : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ → P.Le (apply g q₁) (apply g q₂)
  /-- `g` is surjective onto `P.P`. -/
  onto : ∀ p ∈ P.P, ∃ q ∈ Q.P, apply g q = p
  /-- Any strengthening of `apply g q` lifts to a strengthening of `q`. -/
  lift : ∀ q ∈ Q.P, ∀ p ∈ P.P, P.Le p (apply g q) →
    ∃ q' ∈ Q.P, Q.Le q' q ∧ P.Le (apply g q') p

/-- A forcing projection transfers ccc from the larger order `Q` to `P`. -/
theorem hasCCC_of_projection (hπ : HasProjection P Q g) (hQ : HasCCC M.carrier Q) :
    HasCCC M.carrier P := by
  intro A hA hanti
  have hgm := hπ.mem
  have hfun := isFunction_of_isFunc hπ.func
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable hA Q.P_mem
    (P := fun p q ↦ ZFSet.pair q p ∈ g) (by zfdef)
    fun p hp ↦ by
      obtain ⟨q, hqQ, hqp⟩ := hπ.onto p (hanti.1 hp)
      exact ⟨q, hqQ, hqp ▸ graph hπ.func hqQ⟩
  have hffun := isFunction_of_isFunc hff
  let S := ran f
  have hSm : S ∈ M.carrier := ran_mem hf
  have hS_anti : Q.IsAntichain S := by
    refine ⟨fun q hq ↦ ?_, fun q₁ hq₁ q₂ hq₂ hne hcompat ↦ ?_⟩
    · obtain ⟨p, hp⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
    · obtain ⟨p₁, hp₁⟩ := mem_ran.mp hq₁
      obtain ⟨p₂, hp₂⟩ := mem_ran.mp hq₂
      have hp₁A := (ZFSet.pair_mem_prod.mp (hff.1 hp₁)).1
      have hp₂A := (ZFSet.pair_mem_prod.mp (hff.1 hp₂)).1
      have hq₁Q := (ZFSet.pair_mem_prod.mp (hff.1 hp₁)).2
      have hq₂Q := (ZFSet.pair_mem_prod.mp (hff.1 hp₂)).2
      have he₁ : apply g q₁ = p₁ := apply_eq_of_mem hfun (by
        rw [← apply_eq_of_mem hffun hp₁]; exact hfr p₁ hp₁A)
      have he₂ : apply g q₂ = p₂ := apply_eq_of_mem hfun (by
        rw [← apply_eq_of_mem hffun hp₂]; exact hfr p₂ hp₂A)
      have hpne : p₁ ≠ p₂ := by
        rintro rfl
        exact hne (hffun.2 p₁ q₁ q₂ hp₁ hp₂)
      obtain ⟨r, hrQ, hr₁, hr₂⟩ := hcompat
      exact hanti.2 p₁ hp₁A p₂ hp₂A hpne
        ⟨apply g r, apply_mem_codomain hπ.func hrQ,
          he₁ ▸ hπ.mono r hrQ q₁ hq₁Q hr₁, he₂ ▸ hπ.mono r hrQ q₂ hq₂Q hr₂⟩
  have hSc : IsCountableIn M.carrier S := hQ S hSm hS_anti
  exact SouslinPair.countable_of_relation hA hSm hSc
    (R := fun p q ↦ ZFSet.pair p q ∈ f) (by zfdef)
    (fun p hp ↦ by
      obtain ⟨q, hq, _⟩ := hff.2 p hp
      exact ⟨q, mem_ran.mpr ⟨p, hq⟩, hq⟩)
    (fun p₁ hp₁ p₂ hp₂ q _ h₁ h₂ ↦ by
      have hg₁ : ZFSet.pair q p₁ ∈ g := by
        rw [← apply_eq_of_mem hffun h₁]; exact hfr p₁ hp₁
      have hg₂ : ZFSet.pair q p₂ ∈ g := by
        rw [← apply_eq_of_mem hffun h₂]; exact hfr p₂ hp₂
      exact hfun.2 q p₁ p₂ hg₁ hg₂)

/-- Carrier of the quotient poset `Q / G := { q ∈ Q.P | apply g q ∈ G }`. -/
def quotientCarrier (P Q : ForcingPoset M.carrier) (g : ZFSet.{u}) (G : Set ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ p ∈ genericSet P G, ZFSet.pair q p ∈ g) Q.P

/-- Membership in `quotientCarrier`. -/
theorem mem_quotientCarrier {hπ : HasProjection P Q g} (hG : IsGeneric P G) :
    q ∈ quotientCarrier P Q g G ↔ q ∈ Q.P ∧ apply g q ∈ G := by
  rw [quotientCarrier, ZFSet.mem_sep]
  refine and_congr_right fun hq ↦ ?_
  have hfun := isFunction_of_isFunc hπ.func
  constructor
  · rintro ⟨p, hp, hgp⟩
    rw [apply_eq_of_mem hfun hgp]
    exact (mem_genericSet hG.subset).mp hp
  · intro hg
    exact ⟨apply g q, (mem_genericSet hG.subset).mpr hg, graph hπ.func hq⟩

/-- `quotientCarrier` belongs to `M[G]`. -/
theorem quotientCarrier_mem (P Q : ForcingPoset M.carrier) (g : ZFSet.{u})
    (hπ : HasProjection P Q g) (hG : IsGeneric P G) :
    quotientCarrier P Q g G ∈ (M.extend P hG).carrier := by
  have hMW : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hGm : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hgm : g ∈ (M.extend P hG).carrier := hMW hπ.mem
  exact sep_mem_of_definable (by zfdef) (hMW Q.P_mem)

/-- The quotient poset `Q / G` inside `M[G]`, inheriting the order of `Q`. -/
def quotientPoset (P Q : ForcingPoset M.carrier) (g : ZFSet.{u})
    (hπ : HasProjection P Q g) (hG : IsGeneric P G) :
    ForcingPoset (M.extend P hG).carrier where
  P := quotientCarrier P Q g G
  le := ZFSet.sep (fun pr ↦ ∃ q₁ ∈ quotientCarrier P Q g G,
    ∃ q₂ ∈ quotientCarrier P Q g G, pr = ZFSet.pair q₁ q₂) Q.le
  one := Q.one
  P_mem := quotientCarrier_mem P Q g hπ hG
  le_mem := by
    have hMW := subset_genericExtension P hG.one_mem
    have hPm := quotientCarrier_mem P Q g hπ hG
    exact sep_mem_of_definable (by zfdef) (hMW Q.le_mem)
  one_mem := subset_genericExtension P hG.one_mem Q.one_mem
  one_mem_P := (mem_quotientCarrier (hπ := hπ) hG).mpr
    ⟨Q.one_mem_P, hπ.map_one.symm ▸ hG.one_mem⟩
  le_subset := by
    intro pr hpr
    obtain ⟨_, q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hq₁, hq₂⟩
  le_refl := fun q hq ↦
    ZFSet.mem_sep.mpr ⟨Q.le_refl q (ZFSet.mem_sep.mp hq).1, q, hq, q, hq, rfl⟩
  le_trans := fun q₁ q₂ q₃ h₁₂ h₂₃ ↦ by
    obtain ⟨hl12, a₁, ha₁, a₂, -, he1⟩ := ZFSet.mem_sep.mp h₁₂
    obtain ⟨hl23, b₁, -, b₂, hb₂, he2⟩ := ZFSet.mem_sep.mp h₂₃
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    exact ZFSet.mem_sep.mpr ⟨ForcingPoset.Le.trans hl12 hl23, q₁, ha₁, q₃, hb₂, rfl⟩
  le_one := fun q hq ↦ ZFSet.mem_sep.mpr
    ⟨Q.le_one q (ZFSet.mem_sep.mp hq).1, q, hq, Q.one,
      (mem_quotientCarrier (hπ := hπ) hG).mpr
        ⟨Q.one_mem_P, hπ.map_one.symm ▸ hG.one_mem⟩, rfl⟩

/-- Ordering in `quotientPoset` matches `Q.Le` on elements of `quotientCarrier`. -/
theorem quotientPoset_le {hπ : HasProjection P Q g} (hG : IsGeneric P G) {q₁ q₂ : ZFSet.{u}} :
    (quotientPoset P Q g hπ hG).Le q₁ q₂ ↔
      Q.Le q₁ q₂ ∧ q₁ ∈ quotientCarrier P Q g G ∧ q₂ ∈ quotientCarrier P Q g G := by
  rw [ForcingPoset.Le, quotientPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨hl, a₁, ha₁, a₂, ha₂, heq⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hl, ha₁, ha₂⟩
  · rintro ⟨hl, h1, h2⟩
    exact ⟨hl, q₁, h1, q₂, h2, rfl⟩

/-- If `Q` is ccc and projects onto `P`, then for every `P`-generic `G`, the
quotient `quotientPoset P Q g hπ hG` is ccc in `M[G]`. -/
theorem quotientPoset_ccc (hπ : HasProjection P Q g) (hQ : HasCCC M.carrier Q)
    (hG : IsGeneric P G) :
    HasCCC (M.extend P hG).carrier (quotientPoset P Q g hπ hG) := by
  have hPccc : HasCCC M.carrier P := hasCCC_of_projection hπ hQ
  have h1eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M P hPccc hG
  intro A hA hanti
  by_contra hunc
  obtain ⟨f, hfm, hfinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  rw [h1eq] at hfinj
  obtain ⟨σ, hσM, hσN, rfl⟩ := hfm
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => check P.one (aleph1In M.carrier)
    | 2 => check P.one Q.P
    | 3 => check P.one Q.le
    | 4 => check P.one g
    | _ => gDot P.P P.one
  have hv (i) : ρ i ∈ M.carrier := by
    match i with
    | 0 => exact hσM
    | 1 => exact check_mem P.one_mem aleph1In_mem
    | 2 => exact check_mem P.one_mem Q.P_mem
    | 3 => exact check_mem P.one_mem Q.le_mem
    | 4 => exact check_mem P.one_mem hπ.mem
    | _ + 5 => exact gDot_mem P
  have hn (i) : IsName P.P (ρ i) := by
    match i with
    | 0 => exact hσN
    | 1 => exact isName_check P.one_mem_P _
    | 2 => exact isName_check P.one_mem_P _
    | 3 => exact isName_check P.one_mem_P _
    | 4 => exact isName_check P.one_mem_P _
    | _ + 5 => exact isName_gDot P.one_mem_P
  -- Formula stating that ρ 0 maps distinct elements of ρ 1 to elements of Q/G
  -- with no common lower bound in Q/G.
  have hform : TreePoset.Uniform.{u} fun V _ τ ↦
      ∀ α ∈ τ 1, ∀ β ∈ τ 1, ∀ x ∈ τ 2, ∀ y ∈ τ 2,
        ZFSet.pair α x ∈ τ 0 → ZFSet.pair β y ∈ τ 0 →
        α ≠ β →
          (∃ p ∈ τ 5, ZFSet.pair x p ∈ τ 4) ∧
          (∃ p ∈ τ 5, ZFSet.pair y p ∈ τ 4) ∧
          ¬ ∃ r ∈ τ 2, (∃ p ∈ τ 5, ZFSet.pair r p ∈ τ 4) ∧
            ZFSet.pair r x ∈ τ 3 ∧ ZFSet.pair r y ∈ τ 3 := by
    uform
  obtain ⟨φ, hφ⟩ := hform
  have hr {H} (hH : IsGeneric P H) :
      Realize (genericExtension M.carrier P.P H) φ (val H ∘ ρ) ↔
        ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ x ∈ Q.P, ∀ y ∈ Q.P,
          ZFSet.pair α x ∈ val H σ → ZFSet.pair β y ∈ val H σ →
          α ≠ β →
            apply g x ∈ H ∧ apply g y ∈ H ∧
            ¬ ∃ r ∈ Q.P, apply g r ∈ H ∧ Q.Le r x ∧ Q.Le r y := by
    refine (hφ (M.extend P hH).carrier _ fun i ↦ ⟨_, hv i, hn i, rfl⟩).trans ?_
    have hfun := isFunction_of_isFunc hπ.func
    simp only [ρ, val_check hH.one_mem, val_gDot hH.toIsFilter,
      ForcingPoset.Le]
    refine forall_congr' fun α ↦ forall_congr' fun _ ↦
      forall_congr' fun β ↦ forall_congr' fun _ ↦
      forall_congr' fun x ↦ forall_congr' fun hx ↦
      forall_congr' fun y ↦ forall_congr' fun hy ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
    have hgx : (∃ p ∈ genericSet P H, ZFSet.pair x p ∈ g) ↔ apply g x ∈ H := by
      constructor
      · rintro ⟨p, hp, hxp⟩
        rw [apply_eq_of_mem hfun hxp]; exact (mem_genericSet hH.subset).mp hp
      · intro h; exact ⟨apply g x, (mem_genericSet hH.subset).mpr h, graph hπ.func hx⟩
    have hgy : (∃ p ∈ genericSet P H, ZFSet.pair y p ∈ g) ↔ apply g y ∈ H := by
      constructor
      · rintro ⟨p, hp, hyp⟩
        rw [apply_eq_of_mem hfun hyp]; exact (mem_genericSet hH.subset).mp hp
      · intro h; exact ⟨apply g y, (mem_genericSet hH.subset).mpr h, graph hπ.func hy⟩
    refine and_congr hgx (and_congr hgy (not_congr (exists_congr fun r ↦
      and_congr_right fun hr ↦ and_congr_left fun _ ↦ ?_)))
    constructor
    · rintro ⟨p, hp, hrp⟩
      rw [apply_eq_of_mem hfun hrp]; exact (mem_genericSet hH.subset).mp hp
    · intro h; exact ⟨apply g r, (mem_genericSet hH.subset).mpr h, graph hπ.func hr⟩
  have htrue_G : Realize (genericExtension M.carrier P.P G) φ (val G ∘ ρ) := by
    refine (hr hG).mpr fun α hα β hβ x _ y _ hax hby hne ↦ ?_
    have hxA : x ∈ A := (ZFSet.pair_mem_prod.mp (hfinj.1.1 hax)).2
    have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hfinj.1.1 hby)).2
    have hxne : x ≠ y := by
      rintro rfl
      exact hne (hfinj.2 α hα β hβ x hxA hax hby)
    refine ⟨((mem_quotientCarrier (hπ := hπ) hG).mp (hanti.1 hxA)).2,
      ((mem_quotientCarrier (hπ := hπ) hG).mp (hanti.1 hyA)).2, ?_⟩
    rintro ⟨r, hrQ, hrG, hrx, hry⟩
    have hrC : r ∈ quotientCarrier P Q g G :=
      (mem_quotientCarrier (hπ := hπ) hG).mpr ⟨hrQ, hrG⟩
    exact hanti.2 x hxA y hyA hxne
      ⟨r, hrC, (quotientPoset_le hG).mpr ⟨hrx, hrC, hanti.1 hxA⟩,
        (quotientPoset_le hG).mpr ⟨hry, hrC, hanti.1 hyA⟩⟩
  obtain ⟨p₀, hp₀G, hp₀force⟩ := (truth_lemma hG φ hv hn).mp htrue_G
  -- For each α ∈ aleph1In M, choose (p_α ≤ p₀, x_α ∈ Q.P) with
  -- p_α ⊩ (α, x_α) ∈ σ
  -- and p_α ≤ apply g x_α, then lift to q_α ≤ x_α with apply g q_α ≤ p_α.
  have hR_choice : ∀ α ∈ aleph1In M.carrier, ∃ q ∈ Q.P, ∃ p ∈ P.P, ∃ x ∈ Q.P,
      P.Le p p₀ ∧ P.Le p (apply g x) ∧ Q.Le q x ∧ P.Le (apply g q) p ∧
      ForcesMem P p (check P.one (ZFSet.pair α x)) σ := by
    intro α hα
    have hα_dom : α ∈ dom (val G σ) := (dom_eq_of_isFunc hfinj.1).symm ▸ hα
    obtain ⟨x, hax⟩ := mem_dom.mp hα_dom
    have hxA : x ∈ A := (ZFSet.pair_mem_prod.mp (hfinj.1.1 hax)).2
    have ⟨hxQ, hgxG⟩ := (mem_quotientCarrier (hπ := hπ) hG).mp (hanti.1 hxA)
    have hpair_mem : ZFSet.pair α x ∈ val G σ := hax
    have hchk_m : check P.one (ZFSet.pair α x) ∈ M.carrier :=
      check_mem P.one_mem (pair_mem (trans aleph1In_mem hα) (trans Q.P_mem hxQ))
    have hchk_n : IsName P.P (check P.one (ZFSet.pair α x)) := isName_check P.one_mem_P _
    rw [← val_check hG.one_mem (x := ZFSet.pair α x)] at hpair_mem
    obtain ⟨p₁, hp₁G, hp₁f⟩ := (truth_mem hG hchk_m hσM hchk_n hσN).mp hpair_mem
    obtain ⟨p₂, hp₂G, hp₂0, hp₂1⟩ := hG.directed hp₀G hp₁G
    obtain ⟨p, hpG, hpp₂, hpgx⟩ := hG.directed hp₂G hgxG
    have hpP : p ∈ P.P := hG.subset hpG
    have hpp₀ : P.Le p p₀ := hpp₂.trans hp₂0
    have hp₁ : P.Le p p₁ := hpp₂.trans hp₂1
    obtain ⟨q, hqQ, hqx, hqp⟩ := hπ.lift x hxQ p hpP hpgx
    exact ⟨q, hqQ, p, hpP, x, hxQ, hpp₀, hpgx, hqx, hqp, ForcesMem.mono hp₁f hp₁⟩
  -- Build a choice function α ↦ q_α in M.carrier and show its range is an uncountable
  -- antichain in Q.
  have hQ_mem := Q.P_mem
  have hP_mem := P.P_mem
  have hgm := hπ.mem
  have hp₀m := trans P.P_mem (hG.subset hp₀G)
  have hdef_q : Definable2 M.carrier fun α q ↦
      q ∈ Q.P ∧ ∃ p ∈ P.P, ∃ x ∈ Q.P,
        P.Le p p₀ ∧ P.Le p (apply g x) ∧ Q.Le q x ∧ P.Le (apply g q) p ∧
        ForcesMem P p (check P.one (ZFSet.pair α x)) σ := by
    have hfm : Definable3 M.carrier fun p α x ↦
        ForcesMem P p (check P.one (ZFSet.pair α x)) σ := by
      have hfc := CapturePatterns.forces_check_def P hσM
      have h1 : Definable3 M.carrier fun p α x ↦
          ∃ y ∈ M.carrier, y = ZFSet.pair α x ∧ ForcesMem P p (check P.one y) σ := by
        zfdef [hfc]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hf⟩ ↦ by dsimp only at he hf ⊢; rwa [← he],
         fun hf ↦ ⟨ZFSet.pair (ρ 1) (ρ 2), pair_mem (hρ 1) (hρ 2), rfl, hf⟩⟩
    zfdef [CapturePatterns.le_def P, CapturePatterns.le_def Q, def_app, app_mem, hfm]
  obtain ⟨c, hcM, hcf, hcr⟩ := exists_selector_of_definable aleph1In_mem Q.P_mem hdef_q
    fun α hα ↦ by
      obtain ⟨q, hq, hrest⟩ := hR_choice α hα
      exact ⟨q, hq, hq, hrest⟩
  have hcfun := isFunction_of_isFunc hcf
  have hpair_incompat : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, α ≠ β →
      Q.Incompat (apply c α) (apply c β) := by
    intro α hα β hβ hne ⟨r, hrQ, hrα, hrβ⟩
    obtain ⟨_, p₁, hp₁P, x₁, hx₁Q, hp₁0, _, hq₁x, hq₁p, hf₁⟩ := hcr α hα
    obtain ⟨_, p₂, hp₂P, x₂, hx₂Q, hp₂0, _, hq₂x, hq₂p, hf₂⟩ := hcr β hβ
    obtain ⟨H, hH, hgrH⟩ := exists_generic M P (apply_mem_codomain hπ.func hrQ)
    have hq₁H : apply g (apply c α) ∈ H := hH.upward hgrH
      (apply_mem_codomain hπ.func (apply_mem_codomain hcf hα))
      (hπ.mono r hrQ _ (apply_mem_codomain hcf hα) hrα)
    have hq₂H : apply g (apply c β) ∈ H := hH.upward hgrH
      (apply_mem_codomain hπ.func (apply_mem_codomain hcf hβ))
      (hπ.mono r hrQ _ (apply_mem_codomain hcf hβ) hrβ)
    have hp₁H : p₁ ∈ H := hH.upward hq₁H hp₁P hq₁p
    have hp₂H : p₂ ∈ H := hH.upward hq₂H hp₂P hq₂p
    have hp₀H : p₀ ∈ H := hH.upward hp₁H (hG.subset hp₀G) hp₁0
    have htrue_H := (hr hH).mp ((truth_lemma hH φ hv hn).mpr ⟨p₀, hp₀H, hp₀force⟩)
    have hax₁ : ZFSet.pair α x₁ ∈ val H σ := by
      have := (truth_mem hH (check_mem P.one_mem (pair_mem (trans aleph1In_mem hα)
        (trans Q.P_mem hx₁Q))) hσM (isName_check P.one_mem_P _) hσN).mpr
        ⟨p₁, hp₁H, hf₁⟩
      rwa [val_check hH.one_mem] at this
    have hax₂ : ZFSet.pair β x₂ ∈ val H σ := by
      have := (truth_mem hH (check_mem P.one_mem (pair_mem (trans aleph1In_mem hβ)
        (trans Q.P_mem hx₂Q))) hσM (isName_check P.one_mem_P _) hσN).mpr
        ⟨p₂, hp₂H, hf₂⟩
      rwa [val_check hH.one_mem] at this
    exact (htrue_H α hα β hβ x₁ hx₁Q x₂ hx₂Q hax₁ hax₂ hne).2.2
      ⟨r, hrQ, hgrH, hrα.trans hq₁x, hrβ.trans hq₂x⟩
  have hrc_anti : Q.IsAntichain (ran c) := by
    refine ⟨fun q hq ↦ ?_, fun q₁ hq₁ q₂ hq₂ hne hcompat ↦ ?_⟩
    · obtain ⟨α, hα⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hcf.1 hα)).2
    · obtain ⟨α, hα⟩ := mem_ran.mp hq₁
      obtain ⟨β, hβ⟩ := mem_ran.mp hq₂
      have hα1 := (ZFSet.pair_mem_prod.mp (hcf.1 hα)).1
      have hβ1 := (ZFSet.pair_mem_prod.mp (hcf.1 hβ)).1
      have hne' : α ≠ β := by
        rintro rfl
        exact hne (hcfun.2 α q₁ q₂ hα hβ)
      rw [← apply_eq_of_mem hcfun hα, ← apply_eq_of_mem hcfun hβ] at hcompat
      exact hpair_incompat α hα1 β hβ1 hne' hcompat
  have hrc_cnt := hQ (ran c) (ran_mem hcM) hrc_anti
  have hinj : IsInjection (aleph1In M.carrier) (ran c) c := by
    refine ⟨CaptureVertices.codomain hcf (fun _ hα ↦ mem_ran.mpr ⟨_, graph hcf hα⟩), ?_⟩
    intro α hα β hβ q _ h1 h2
    by_contra hne
    have hqQ := apply_mem_codomain hcf hα
    have he1 : apply c α = q := apply_eq_of_mem hcfun h1
    have he2 : apply c β = q := apply_eq_of_mem hcfun h2
    exact hpair_incompat α hα β hβ hne
      ⟨apply c α, hqQ, Q.le_refl _ hqQ, by rw [he2, ← he1]; exact Q.le_refl _ hqQ⟩
  exact not_isCountableIn_aleph1In
    (hasInjectionIn_trans aleph1In_mem (ran_mem hcM) omega_mem ⟨c, hcM, hinj⟩ hrc_cnt)

/-- Transfer `TraceCCC` from ccc forcing quotients: if for every arity `m ∈ ω`
the positive traces `positives M[G] X m` embed into a ccc quotient
`quotientPoset P (Θ m) (g m) (hπ m) hG` reflecting incompatibility, then
`TraceCCC M[G] X` holds. -/
theorem traceCCC_of_quotient (hG : IsGeneric P G)
    (hQ : ∀ m ∈ ZFSet.omega.{u}, ∃ Q : ForcingPoset M.carrier, ∃ g : ZFSet.{u},
      ∃ hπ : HasProjection P Q g, HasCCC M.carrier Q ∧
      ∃ e ∈ (M.extend P hG).carrier,
        ZFSet.IsFunc (positives (M.extend P hG).carrier X m) (quotientCarrier P Q g G) e ∧
        ∀ A ∈ positives (M.extend P hG).carrier X m,
          ∀ B ∈ positives (M.extend P hG).carrier X m,
          (quotientPoset P Q g hπ hG).Compat (apply e A) (apply e B) →
          Positive (M.extend P hG).carrier X m (A ∩ B)) :
    TraceCCC (M.extend P hG).carrier X := by
  intro m hm C hC hCb hCp hCd
  obtain ⟨Q, g, hπ, hQccc, e, hem, hefunc, hrefl⟩ := hQ m hm
  have hfun := isFunction_of_isFunc hefunc
  have hqccc := quotientPoset_ccc hπ hQccc hG
  have hCP : C ⊆ positives (M.extend P hG).carrier X m :=
    fun A hA ↦ mem_positives.mpr ⟨hCb hA, hCp A hA⟩
  let S := ZFSet.sep (fun q ↦ ∃ A ∈ C, ZFSet.pair A q ∈ e) (quotientCarrier P Q g G)
  have hSm : S ∈ (M.extend P hG).carrier :=
    sep_mem_of_definable (by zfdef) (quotientCarrier_mem P Q g hπ hG)
  have hS_anti : (quotientPoset P Q g hπ hG).IsAntichain S := by
    refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne hcompat ↦ ?_⟩
    obtain ⟨-, A₁, hA₁, h1⟩ := ZFSet.mem_sep.mp hq₁
    obtain ⟨-, A₂, hA₂, h2⟩ := ZFSet.mem_sep.mp hq₂
    have hAne : A₁ ≠ A₂ := by
      rintro rfl
      exact hne (hfun.2 A₁ q₁ q₂ h1 h2)
    rw [← apply_eq_of_mem hfun h1, ← apply_eq_of_mem hfun h2] at hcompat
    exact hCd A₁ hA₁ A₂ hA₂ hAne (hrefl A₁ (hCP hA₁) A₂ (hCP hA₂) hcompat)
  have hSc := hqccc S hSm hS_anti
  refine SouslinPair.countable_of_relation hC hSm hSc
    (R := fun A q ↦ ZFSet.pair A q ∈ e) (by zfdef)
    (fun A hA ↦ by
      obtain ⟨q, hq, _⟩ := hefunc.2 A (hCP hA)
      exact ⟨q, ZFSet.mem_sep.mpr
        ⟨(ZFSet.pair_mem_prod.mp (hefunc.1 hq)).2, A, hA, hq⟩, hq⟩)
    (fun A₁ hA₁ A₂ hA₂ q _ h1 h2 ↦ by
      by_contra hAne
      have hq1 : q = apply e A₁ := (apply_eq_of_mem hfun h1).symm
      have hq2 : q = apply e A₂ := (apply_eq_of_mem hfun h2).symm
      have hqM : q ∈ quotientCarrier P Q g G := (ZFSet.pair_mem_prod.mp (hefunc.1 h1)).2
      have hcompat : (quotientPoset P Q g hπ hG).Compat (apply e A₁) (apply e A₂) :=
        ⟨q, hqM, hq1 ▸ (quotientPoset P Q g hπ hG).le_refl q hqM,
          hq2 ▸ (quotientPoset P Q g hπ hG).le_refl q hqM⟩
      exact hCd A₁ hA₁ A₂ hA₂ hAne (hrefl A₁ (hCP hA₁) A₂ (hCP hA₂) hcompat))

end TopologyByExample.Forcing.CaptureTheta
