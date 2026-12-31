/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.CohenStage
public import TopologyByExample.Forcing.IndependentSplitting.NewData
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The covering property along a branch of unbounded level

Let `(s, r)` be a pair of subsets of `ω₁` in the stage `V_α` of a finite support iteration, where
`α < ω₂` is a limit, and suppose that the levels of the pairs `(s ∩ δ, r ∩ δ)` are smaller than `α`
and unbounded in `α`. Then the covering property holds in `V_α` for the data along `(s, r)`.

For stationarily many `δ` in a given stationary set `S` a condition `p_δ` forces `δ` into `S`, and
the level `μ_δ` of `(s ∩ δ, r ∩ δ)` is the supremum of the ordinals below `α` with small numbers.
Pressing down gives one bound for the parts of the supports of the `p_δ` below `μ_δ`, and one
finite set `F` of the predecessors whose bits at `μ_δ` are decided by `p_δ`. The other bits can be
chosen freely, so that the least number of an element of a trace is caught by `δ`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α a b p q s r d c e h i δ n w j ξ F v ζ E : ZFSet.{u}}

theorem natural_mem_slot (hn : n ∈ ZFSet.omega.{u}) :
    n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn

/-- A condition of the filter decides the bits which it mentions. -/
theorem bitAt_iff_of_mem (hG : IsGeneric (B.poset B.index_top) G) (hd : IsBlocks M.carrier d)
    (ha : a ∈ aleph2In M.carrier) (hg : B.Good a)
    (hc : IsCohenCode M c U.frame.W) (hC : CohenAt B c ha)
    (hδ : δ ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega.{u}) (hp : p ∈ G)
    (hw : ZFSet.pair a w ∈ p) (hq : q ∈ cohen M.carrier) (hwq : ZFSet.pair w q ∈ c)
    (hj : ZFSet.pair (place d δ n) j ∈ q) :
    BitAt M d c (gs (G := G) B.index_top) a δ n ↔ j = {∅} := by
  have ht := B.index_top
  have hw1 {p w : ZFSet.{u}} (hp : p ∈ G) (hw : ZFSet.pair a w ∈ p) : w ∈ U.frame.W :=
    (ZFSet.pair_mem_prod.mp (((U.frame.mem_conds (B.index_mem ht)).mp (hG.subset hp)).2.1 hw)).2
  have hpl := (hd.pair_iff hδ (natural_mem_slot hn) (ξ := place d δ n)).mpr rfl
  constructor
  · rintro ⟨p', hp', w', -, q', hq', h1, h2, ξ, -, h3, h4⟩
    have hp' := ((mem_gs hG ht).mp hp').1
    obtain rfl := (hd.pair_iff hδ (natural_mem_slot hn)).mp h3
    obtain ⟨t, htG, h5, h6⟩ := hG.directed hp hp'
    have hrt := restrict_mem_res ht (B.index_lt ha) (B.index_subset (B.index_lt ha)) hG htG
    have hK := res_gen hG (B.index_lt ha)
    have h7 {p w : ZFSet.{u}} (hp : p ∈ G) (hw : ZFSet.pair a w ∈ p)
        (h : (B.poset ht).Le t p) : a ∈ dom t ∧
          ZFSet.pair (apply t a) w ∈ B.rel ha (B.res G a) := by
      have had := mem_dom.mpr ⟨w, hw⟩
      have hle := (le_iff ht).mp h
      refine ⟨hle.2.2.1 had, ?_⟩
      have := hle.2.2.2 a had hg
      rw [apply_eq ht (hG.subset hp) hw] at this
      rw [rel_eq]
      exact (U.frame.nameMem_iff_forall_generic B.mem B.func (B.index_lt ha)
        (B.name_mem_label ha) hrt.2 (dom_apply_label ht (hG.subset htG) (hle.2.2.1 had)).1
        (hw1 hp hw)).mp this _ hK hrt
    obtain ⟨h8, h9⟩ := h7 hp hw h5
    obtain ⟨-, h10⟩ := h7 hp' h1 h6
    have h11 := (dom_apply_label ht (hG.subset htG) h8).1
    obtain ⟨q'', hq'', h12⟩ := hc.total _ h11
    exact cohen_unique hq'' ((hC _ hK _ h11 _ (hw1 hp hw) _ hq'' _ hq h12 hwq).mp h9 hj)
      ((hC _ hK _ h11 _ (hw1 hp' h1) _ hq'' _ hq' h12 h2).mp h10 h4)
  · rintro rfl
    exact ⟨p, (mem_gs hG ht).mpr ⟨hp, hG.subset hp⟩, w, U.upper (hw1 hp hw), q, hq, hw, hwq, _,
      hd.place_mem hδ (natural_mem_slot hn), hpl, hj⟩

/-- The condition `p` forces `δ` into the set with table `E`, its support does not meet the interval
between `ζ` and the level at `δ`, and its coordinate at this level mentions only bits of
predecessors in `F`. -/
def Ready (M : CTM.{u}) (α i E e d c ζ F p δ : ZFSet.{u}) : Prop :=
  ZFSet.pair p δ ∈ E ∧ ∃ a ∈ α, IsLim a ∧ IsSup α i a δ ∧ (∀ b ∈ a, ∀ w ∈ aleph2In M.carrier,
    ZFSet.pair b w ∈ p → b ∈ ζ) ∧ ∃ w ∈ aleph2In M.carrier, ZFSet.pair a w ∈ p ∧
      ∃ q ∈ cohen M.carrier, ZFSet.pair w q ∈ c ∧ ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair δ η) n ∈ e → ∀ ξ ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair δ n) ξ ∈ d → ∀ j ∈ two, ZFSet.pair ξ j ∈ q → η ∈ F

/-- The condition `q` forces some `δ` above `β` into the set with table `E` and catches the
predecessors of `δ` whose numbers are at most the number of `β`, except for those in `F`. -/
def Catches (M : CTM.{u}) (α i E e d c F v q β : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph1In M.carrier, β ∈ δ ∧ ZFSet.pair q δ ∈ E ∧ ∃ a ∈ α, IsSup α i a δ ∧
    ∃ w ∈ aleph2In M.carrier, ZFSet.pair a w ∈ q ∧ ∃ k ∈ cohen M.carrier, ZFSet.pair w k ∈ c ∧
      ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ η) n ∈ e →
        (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ β) m ∈ e → m ∉ n) → η ∈ F ∨
          ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d → ZFSet.pair ξ v ∈ k

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem definable_isSup (hα : α ∈ N) (hi : i ∈ N) : Definable2 N (IsSup α i) := by
  unfold IsSup
  tvdef

theorem definable_ready (hN : M.carrier ⊆ N) (hα : α ∈ N) (hi : i ∈ N) (hE : E ∈ N) (he : e ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) (hζ : ζ ∈ N) (hF : F ∈ N) :
    Definable2 N (Ready M α i E e d c ζ F) := by
  have h1 := definable_isSup hα hi
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (cohen_mem (N := M.carrier))
  have hA := hN (aleph2In_mem (M := M.carrier))
  have h4 := omega_mem (M := N)
  have h5 := two_mem N
  have h6 := definable_isLim (N := N)
  unfold Ready
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1, h6]

theorem definable_exists_ready (hN : M.carrier ⊆ N) (hα : α ∈ N) (hi : i ∈ N) (hE : E ∈ N)
    (he : e ∈ N) (hd : d ∈ N) (hc : c ∈ N) (hζ : ζ ∈ N) {g : ZFSet.{u}} (hg : g ∈ N) :
    Definable2 N (fun F δ ↦ ∃ p ∈ g, Ready M α i E e d c ζ F p δ) := by
  have h1 := definable_isSup hα hi
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (cohen_mem (N := M.carrier))
  have hA := hN (aleph2In_mem (M := M.carrier))
  have h4 := omega_mem (M := N)
  have h5 := two_mem N
  have h6 := definable_isLim (N := N)
  unfold Ready
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1, h6]

theorem definable_catches (hN : M.carrier ⊆ N) (hα : α ∈ N) (hi : i ∈ N) (hE : E ∈ N) (he : e ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) (hF : F ∈ N) (hv : v ∈ N) :
    Definable2 N (Catches M α i E e d c F v) := by
  have h1 := definable_isSup hα hi
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (cohen_mem (N := M.carrier))
  have hA := hN (aleph2In_mem (M := M.carrier))
  have h4 := omega_mem (M := N)
  unfold Catches
  generalize aleph1In M.carrier = O, aleph2In M.carrier = A, cohen M.carrier = Q at *
  tvdef [h1]

end Definable

/-- A ready condition and a condition with small support have a common extension which catches all
predecessors outside `F` with small numbers. -/
theorem Ready.exists_catches (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W)
    (hα : B.Index α) (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      B.Good a ∧ CohenAt B c (B.index_subset hα ha)) (hξ : ξ ∈ α) (hζ : ζ ⊆ ξ)
    (hE : ∀ p ∈ U.frame.conds α, ∀ q ∈ U.frame.conds α, ∀ δ, (B.poset hα).Le q p →
      ZFSet.pair p δ ∈ E → ZFSet.pair q δ ∈ E) (hv : v ∈ two)
    (hq : q ∈ quot G (B.index_of_mem hα hξ) α) (hp : p ∈ quot G (B.index_of_mem hα hξ) α)
    (hδ : δ ∈ aleph1In M.carrier) (hr : Ready M α i E e d c ζ F p δ) {β : ZFSet.{u}} (hβ : β ∈ δ)
    (hqi : ∀ b ∈ dom q, ∃ η ∈ δ, ZFSet.pair b η ∈ i) (hξi : ∃ η ∈ δ, ZFSet.pair ξ η ∈ i) :
    ∃ q' ∈ quot G (B.index_of_mem hα hξ) α, (B.poset hα).Le q' q ∧
      Catches M α i E e d c F v q' β := by
  have hξ' := B.index_of_mem hα hξ
  have hsub := B.subset_of_mem hα hξ
  have hm {p : ZFSet.{u}} := mem_quot (p := p) hG hξ' hα hsub
  obtain ⟨hpE, a, ha, hal, hsup, hb, w, -, hpw, k, hk, hwk, hF⟩ := hr
  obtain ⟨hpd, hpG⟩ := hm.mp hp
  obtain ⟨hqd, hqG⟩ := hm.mp hq
  obtain ⟨hgood, hCa⟩ := hC a ha hal
  have ha' := B.index_of_mem hα ha
  obtain ⟨η₀, hη₀, hξη⟩ := hξi
  have hξa : ξ ∈ a := hsup.1 ξ hξ η₀ hη₀ hξη
  have haξ : a ∉ ξ := ZFSet.mem_asymm hξa
  have hqa {b : ZFSet.{u}} (hbq : b ∈ dom q) : b ∈ a :=
    let ⟨η, hη, h⟩ := hqi b hbq; hsup.1 b (dom_subset hα hqd hbq) η hη h
  obtain ⟨t, ht, htp, htq⟩ := (res_gen hG hξ').directed
    (⟨hpG, restrict_mem_domain hα hξ' hsub hpd⟩ : restrict p ξ ∈ B.res G ξ)
    ⟨hqG, restrict_mem_domain hα hξ' hsub hqd⟩
  obtain ⟨u, hu, hup, huq, hut, hum⟩ := exists_amalgam hα hξ' hsub hpd hqd (fun b h1 h2 ↦
    hζ (hb b (hqa h2) _ (U.upper (dom_apply_label hα hpd h1).1) (dom_apply_label hα hpd h1).2))
      ht.2 htp htq
  have hw : w ∈ U.frame.W :=
    (ZFSet.pair_mem_prod.mp (((U.frame.mem_conds (B.index_mem hα)).mp hpd).2.1 hpw)).2
  have huw : ZFSet.pair a w ∈ u := (hum a w haξ).mpr (.inl hpw)
  -- strengthen the coordinate `a`
  let A := {ξ | (∀ j, ZFSet.pair ξ j ∉ k) ∧ ∃ η, (η ∈ δ ∧ idx e δ η < idx e δ β + 1) ∧
    place d δ (zfNat (idx e δ η)) = ξ}
  obtain ⟨k', hk', hkk, hkA⟩ := exists_cohen_extend hk hv (A := A)
    (((hi.finite_lt hδ _).image fun η ↦ place d δ (zfNat (idx e δ η))).subset fun ξ hξ ↦ hξ.2)
      (fun ξ ⟨_, η, _, h⟩ ↦ h ▸ hd.place_mem hδ (natural_mem_slot (zfNat_mem_omega _)))
        fun ξ hξ ↦ hξ.1
  obtain ⟨w', hw', hwk'⟩ := hc.surj k' hk'
  obtain ⟨u', hu', hle, huw', hres⟩ := exists_change hα ha hu huw hw'
    (hCa.nameMem (restrict_mem_domain hα ha' (B.subset_of_mem hα ha) hu) hw' hw hk' hk hwk' hwk hkk)
  have hξs := B.subset_of_mem ha' hξa
  refine ⟨u', hm.mpr ⟨hu', ?_⟩, (B.poset hα).le_trans hle huq, δ, hδ, hβ,
    hE p hpd u' hu' δ ((B.poset hα).le_trans hle hup) hpE, a, ha, hsup, w',
      U.upper hw', huw', k', hk', hwk', fun η hη n hn h4 h5 ↦ ?_⟩
  · rw [← restrict_restrict_of_subset hξs, hres, restrict_restrict_of_subset hξs, hut]
    exact ht.1
  · by_cases h6 : ∃ j, ZFSet.pair (place d δ n) j ∈ k
    · obtain ⟨j, h6⟩ := h6
      exact .inl (hF η hη n hn h4 _ (hd.place_mem hδ (natural_mem_slot hn))
        ((hd.pair_iff hδ (natural_mem_slot hn)).mpr rfl) j
          (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hk).2.1 h6)).2 h6)
    · refine .inr fun ξ _ h7 ↦ ?_
      obtain rfl := (hd.pair_iff hδ (natural_mem_slot hn)).mp h7
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      have hm := (hi.pair_mem_iff hδ hη).mp h4
      have h8 := h5 _ (zfNat_mem_omega _) ((hi.pair_mem_iff hδ hβ).mpr rfl)
      exact hkA (place d δ (zfNat m)) ⟨fun j hj ↦ h6 ⟨j, hj⟩, η, ⟨hη, by
        have := mt zfNat_mem_iff.mpr h8
        lia⟩, by rw [hm]⟩

/-- The members of a stationary set at which membership in `s` is given by one bit. -/
theorem exists_stationary_side {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}
    (hS : S ∈ N) (hSs : IsStationaryIn N S) (hs : s ∈ N) : ∃ v ∈ two.{u}, ∃ T ∈ N,
      IsStationaryIn N T ∧ T ⊆ S ∧ ∀ δ ∈ T, (v = {∅} ↔ δ ∉ s) := by
  have h0 := empty_mem N
  have h1 := one_mem N
  have h2 := two_mem N
  have hR : Definable2 N (fun v δ : ZFSet.{u} ↦ (v = ∅ ∧ δ ∈ s) ∨ (v = {∅} ∧ δ ∉ s)) := by
    tvdef
  obtain ⟨v, hv, h⟩ := hSs.press_countable hS h2 (isCountableIn_of_mem_aleph1In (by
    rw [show two.{u} = zfNat 2 by ext; simp [two, zfNat, or_comm]]
    exact omega_subset_aleph1In (zfNat_mem_omega 2))) hR fun δ _ ↦ by
      by_cases h : δ ∈ s
      · exact ⟨∅, mem_two.mpr (.inl rfl), .inl ⟨rfl, h⟩⟩
      · exact ⟨{∅}, mem_two.mpr (.inr rfl), .inr ⟨rfl, h⟩⟩
  have hvN := trans h2 hv
  refine ⟨v, hv, _, sep_mem_of_definable (by tvdef [hR]) hS, h, ZFSet.sep_subset, fun δ hδ ↦ ?_⟩
  rcases (ZFSet.mem_sep.mp hδ).2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨fun h' ↦ (zero_ne_one (h1.symm.trans h')).elim, fun h' ↦ (h' h2).elim⟩
  · exact ⟨fun _ ↦ h2, fun _ ↦ h1⟩

/-- Finitely many ordinals below a supremum have a common bound. -/
theorem IsSup.exists_bound (hα : B.Index α) (ha : IsSup α i a δ) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ δ)
    (hξ : ξ ∈ α) (hi : ZFSet.pair ξ η₀ ∈ i) {A : Set ZFSet.{u}} (hA : A.Finite)
    (h : ∀ b ∈ A, b ∈ a) : ∃ ζ ∈ α, ∃ η ∈ δ, ZFSet.pair ζ η ∈ i ∧ ∀ b ∈ A, b ∈ ζ := by
  have ho := B.index_ordinal hα
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨ξ, hξ, η₀, hη₀, hi, fun _ h ↦ h.elim⟩
  | @insert x A _ _ ih =>
    obtain ⟨ζ, hζ, η, hη, h1, h2⟩ := ih fun b hb ↦ h b (.inr hb)
    obtain ⟨ζ', hζ', η', hη', h3, h4⟩ := ha.2 x (h x (.inl rfl))
    rcases (ho.mem hζ).mem_trichotomous (ho.mem hζ') with h5 | rfl | h5
    · exact ⟨ζ', hζ', η', hη', h3, fun b hb ↦ hb.elim (· ▸ h4) fun hb ↦
        (ho.mem hζ').isTransitive.mem_trans (h2 b hb) h5⟩
    · exact ⟨ζ, hζ, η, hη, h1, fun b hb ↦ hb.elim (· ▸ h4) (h2 b)⟩
    · exact ⟨ζ, hζ, η, hη, h1, fun b hb ↦ hb.elim
        (· ▸ (ho.mem hζ).isTransitive.mem_trans h4 h5) (h2 b)⟩

theorem sep_mem_of_definable2 {N : Set ZFSet.{u}} [TransitiveModel N]
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R) {S : ZFSet.{u}} (hx : ξ ∈ N)
    (hS : S ∈ N) : ZFSet.sep (R ξ) S ∈ N :=
  sep_mem_of_definable (by tvdef [hR]) hS

/-- For stationarily many `δ` there are ready conditions with one bound and one finite set. -/
theorem exists_ready [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W) (hα : B.Index α) (hi' : i ∈ M.carrier)
    (hif : ZFSet.IsFunc α (aleph1In M.carrier) i) (h0 : ∅ ∈ α)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ)
    {T : ZFSet.{u}} (hT : T ∈ St hG hα)
    (hTs : IsStationaryIn (St hG hα) T) (hE : E ∈ M.carrier)
    (hTE : ∀ δ ∈ T, ∃ p ∈ B.res G α, ZFSet.pair p δ ∈ E)
    (hEm : ∀ p ∈ U.frame.conds α, ∀ q ∈ U.frame.conds α, ∀ δ, (B.poset hα).Le q p →
      ZFSet.pair p δ ∈ E → ZFSet.pair q δ ∈ E)
    (hTa : ∀ δ ∈ T, ∃ a ∈ α, IsLim a ∧ IsSup α i a δ) :
    ∃ ζ ∈ α, ∃ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∃ T' ∈ St hG hα, T' ⊆ T ∧
      IsStationaryIn (St hG hα) T' ∧ ∀ δ ∈ T', ∃ p ∈ B.res G α, Ready M α i E e d c ζ F p δ := by
  have hN := ground_subset hG hα
  have hg := gs_mem hG hα
  have hgα := res_gen hG hα
  have h1 := aleph1_st hG hα
  have hiN := hN hi'
  have hαN := hN (B.index_mem hα)
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hA := hN (aleph2In_mem (M := M.carrier))
  have hW := hN U.frame.W_mem
  have hEN := hN hE
  have hsupd := definable_isSup hαN hiN
  have hlimd := definable_isLim (N := St hG hα)
  have hiF := isFunction_of_isFunc hif
  have hi0 := pair_apply_mem hiF ((dom_eq_of_isFunc hif).symm ▸ h0)
  have hi01 := (ZFSet.pair_mem_prod.mp (hif.1 hi0)).2
  have hi01' := hN (trans aleph1In_mem hi01)
  have hT0 : ZFSet.sep (fun δ ↦ apply i ∅ ∈ δ) T ∈ St hG hα := sep_mem_of_definable (by tvdef) hT
  have hR : Definable2 (St hG hα) (fun η δ ↦ ∃ ζ ∈ α, ZFSet.pair ζ η ∈ i ∧
      ∃ p ∈ gs (G := G) hα, ZFSet.pair p δ ∈ E ∧ ∃ a ∈ α, IsLim a ∧ IsSup α i a δ ∧
        (∀ b ∈ a, ∀ w ∈ aleph2In M.carrier, ZFSet.pair b w ∈ p → b ∈ ζ) ∧
          ∃ w ∈ U.frame.W, ZFSet.pair a w ∈ p) := by
    tvdef [hsupd, hlimd]
  obtain ⟨η, hη, hs⟩ := (hTs.above (h1.symm ▸ hi01)).press hT0 hR fun δ hδ ↦ by
    obtain ⟨hδT, hδ0⟩ := ZFSet.mem_sep.mp hδ
    obtain ⟨p₁, hp₁, hpE⟩ := hTE δ hδT
    obtain ⟨a, ha, hal, hsup⟩ := hTa δ hδT
    have ha2 := B.index_subset hα ha
    have hai := B.index_succ ha2
    have hs : insert a a ⊆ α := fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [ha, B.subset_of_mem hα ha hz]
    obtain ⟨p₂, hp₂, had, -⟩ := exists_top ha2 (res_gen hG hai) (res_gen hG hai).one_mem
    obtain ⟨p, hp, h2, h3⟩ := hgα.directed hp₁
      (⟨hp₂.1, domain_mono_label hα hai hs hp₂.2⟩ : p₂ ∈ B.res G α)
    have hap := dom_apply_label hα hp.2 (((le_iff hα).mp h3).2.2.1 had)
    obtain ⟨ζ, hζ, η, hη, h4, h5⟩ := hsup.exists_bound hα hδ0 h0 hi0
      (A := {b | b ∈ dom p ∧ b ∈ a}) ((dom_finite hα hp.2).subset fun _ h ↦ h.1) fun b h ↦ h.2
    exact ⟨η, hη, ζ, hζ, h4, p, (mem_gs hG hα).mpr hp, hEm p₁ hp₁.2 p hp.2 δ h2 hpE, a, ha, hal,
      hsup, fun b hb w _ h ↦ h5 b ⟨mem_dom.mpr ⟨w, h⟩, hb⟩, _, hap⟩
  obtain ⟨δ₀, hδ₀⟩ : ∃ δ₀, δ₀ ∈ _ :=
    let ⟨δ, h, _⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
    ⟨δ, h⟩
  obtain ⟨-, ζ, hζ, hζη, -⟩ := ZFSet.mem_sep.mp hδ₀
  have hζN := trans hαN hζ
  have hηN := trans aleph1In_mem hη
  have hT1 := sep_mem_of_definable2 hR hηN hT0
  have hrd := definable_exists_ready hN hαN hiN hEN (hN he) (hN hd.mem) (hN hc.mem) hζN hg
  obtain ⟨F, hF, hs'⟩ := hs.press_finite hT1 hrd fun δ hδ ↦ by
    have hδ1 := h1 ▸ hs.1 hδ
    obtain ⟨-, ζ', -, h2, p, hp, hpE, a, ha, hal, hsup, h3, w, hw, hpw⟩ := ZFSet.mem_sep.mp hδ
    obtain rfl := hii _ _ _ hζη h2
    obtain ⟨q, hq, hwq⟩ := hc.total w hw
    have hfin : {η | η ∈ δ ∧ ∃ j, ZFSet.pair (place d δ (zfNat (idx e δ η))) j ∈ q}.Finite := by
      refine Set.Finite.of_finite_image (f := fun η ↦ place d δ (zfNat (idx e δ η)))
        ((finite_dom_cohen hq).subset ?_) fun a ha b hb hab ↦ ?_
      · rintro _ ⟨η, ⟨-, h⟩, rfl⟩
        exact h
      · exact hi.idx_injective hδ1 ha.1 hb.1 (zfNat_injective (hd.place_inj hδ1 hδ1
          (natural_mem_slot (zfNat_mem_omega _)) (natural_mem_slot (zfNat_mem_omega _)) hab).2)
    obtain ⟨F, hF, hFm⟩ := exists_mem_finSubsetsIn (M := St hG hα) aleph1In_mem hfin fun η hη ↦
      h1.symm ▸ mem_aleph1_trans hη.1 hδ1
    refine ⟨F, hF, fun η hη ↦ ((hFm η).mp hη).1, p, hp, hpE, a, ha, hal, hsup, h3, w,
      U.upper hw, hpw, q, hq, hwq, fun η hη n hn h4 ξ _ h5 j _ h6 ↦ (hFm η).mpr ⟨hη, j, ?_⟩⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    rw [(hi.pair_mem_iff hδ1 hη).mp h4]
    rwa [(hd.pair_iff hδ1 (natural_mem_slot hn)).mp h5] at h6
  have hFN := mem_of_mem_finSubsetsIn aleph1In_mem hF
  refine ⟨ζ, hζ, F, fin_down hN aleph1In_mem (h1 ▸ hF), _,
    sep_mem_of_definable2 hrd hFN hT1, fun δ hδ ↦
      (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hδ).1).1).1, hs', fun δ hδ ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := (ZFSet.mem_sep.mp hδ).2
  exact ⟨p, (mem_gs hG hα).mp hp, h⟩

theorem IsSup.unique (hα : B.Index α) (ha : a ∈ α) (hb : b ∈ α) (h1 : IsSup α i a δ)
    (h2 : IsSup α i b δ) : a = b := by
  have h {a b : ZFSet.{u}} (hb : b ∈ α) (h1 : IsSup α i a δ) (h2 : IsSup α i b δ) : a ⊆ b :=
    fun ξ hξ ↦ let ⟨ξ', hξ', η, hη, h3, h4⟩ := h1.2 ξ hξ
      ((B.index_ordinal hα).mem hb).isTransitive.mem_trans h4 (h2.1 ξ' hξ' η hη h3)
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ h hb h1 h2 hz, fun hz ↦ h ha h2 h1 hz⟩

/-- The covering property holds for the data along a branch whose levels are smaller than the
limit `α` and unbounded in `α`. -/
theorem newBranch_stationaryCoveringIn [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c U.frame.W) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α → IsLim a →
      B.Good a ∧ CohenAt B c ha)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hdata : IsDataSet M d c (gs (G := G) B.index_top) s r h)
    (hsmall : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ))
    (hlarge : ∀ ξ ∈ α, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ) → ξ ∈ a) : StationaryCoveringIn (St hG (B.index_lt hα)) e h := by
  intro S hS hSs
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  have hiF := isFunction_of_isFunc hif
  have hip {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : ZFSet.pair ξ (apply i ξ) ∈ i :=
    pair_apply_mem hiF ((dom_eq_of_isFunc hif).symm ▸ hξ)
  have h0 : ∅ ∈ α := by
    obtain ⟨a, ha, -⟩ := hsmall ∅ zero_mem_aleph1
    rcases mem_or_eq_of_transitive (B := B) (b := ∅) hα' (fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim with h | h
    · exact h
    · exact (ZFSet.notMem_empty a (h ▸ ha)).elim
  obtain ⟨v, hv, T₀, hT₀, hT₀s, hT₀S, hvs⟩ := exists_stationary_side hS hSs hsα
  obtain ⟨C, hCN, hCc, hCa⟩ := exists_level_club hG hα hl hiM hif hii hs hr hsα hrα hsmall hlarge
  have hT := inter_mem hT₀ hCN
  obtain ⟨E, hE, hTE⟩ := exists_ground_table hG hα' hT
  have hTs := hT₀s.inter_club hCN hCc
  have hEm : ∀ p ∈ U.frame.conds α, ∀ q ∈ U.frame.conds α, ∀ δ,
      (B.poset hα').Le q p → ZFSet.pair p δ ∈ E → ZFSet.pair q δ ∈ E :=
    (hTE (U.frame.conds α)).mono
  have hlev {δ : ZFSet.{u}} (hδ : δ ∈ T₀ ∩ C) := hCa δ (ZFSet.mem_inter.mp hδ).2
  obtain ⟨ζ, hζ, F, hF, T', hT', -, hT's, hT'r⟩ := exists_ready hG hi he hd hc hα' hiM hif h0 hii
    hT hTs hE (fun δ hδ ↦ ((hTE ∅).mem_iff δ (h1 ▸ hTs.1 hδ)).mp hδ) hEm fun δ hδ ↦
      let ⟨a, ha, h2, h3⟩ := hlev hδ; ⟨a, ha, h2.1, h3⟩
  obtain ⟨ξ, hξ, hζξ, hst⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (definable_ready hN (hN (B.index_mem hα')) (hN hiM) (hN hE) (hN he) (hN hd.mem) (hN hc.mem)
      (trans (hN (B.index_mem hα')) hζ) (hN (mem_of_mem_finSubsetsIn aleph1In_mem hF))) hT' hT's
      hT'r
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have hNξ := ground_subset hG hξ'
  have h2 := aleph1_st hG hξ'
  have hX := isGenExt_quot hG hξ' hα' hsub
  obtain ⟨p₀, hp₀⟩ := hX.nonempty
  refine ⟨F, h1.symm ▸ fin_up hN aleph1In_mem hF, (works_iff (h1.symm ▸ hi)).mp
    (hX.works_of_dense (h2.symm ▸ hi) (definable_catches hNξ (hNξ (B.index_mem hα')) (hNξ hiM)
      (hNξ hE) (hNξ he) (hNξ hd.mem) (hNξ hc.mem) (hNξ (mem_of_mem_finSubsetsIn aleph1In_mem hF))
        (hNξ (trans (two_mem M.carrier) hv))) hp₀ (fun β hβ q hq _ ↦ ?_)
          fun β hβ q hq hcat ↦ ?_)⟩
  · have hqd := ((mem_quot hG hξ' hα' hsub).mp hq).1
    obtain ⟨γ, hγ, hb⟩ := exists_aleph1In_above_finite (M := St hG hξ')
      ((((dom_finite hα' hqd).image (apply i)).insert (apply i ξ)).insert β) fun x hx ↦ by
        rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
        exacts [hβ, h2.symm ▸ apply_mem_codomain hif hξ,
          h2.symm ▸ apply_mem_codomain hif (dom_subset hα' hqd hb)]
    obtain ⟨δ, hδ, hγδ⟩ := hst.2 _ (isClubIn_above hγ).1 (isClubIn_above hγ).2
    have hδ1 := hst.1 hδ
    have hγδ := (ZFSet.mem_sep.mp hγδ).2
    obtain ⟨-, p, hp, hpr, -⟩ := ZFSet.mem_sep.mp hδ
    have hbδ {x : ZFSet.{u}} (hx : x ∈ insert β (insert (apply i ξ) (apply i '' {b | b ∈ dom q}))) :
        x ∈ δ := mem_aleph1In_trans hδ1 (hb x hx) hγδ
    obtain ⟨q', hq', h3, h4⟩ := hpr.exists_catches hG hi hd hc hα' (fun a ha hal ↦
      hC a (B.index_subset hα' ha) ha hal) hξ ((B.index_ordinal hξ').isTransitive _ hζξ) hEm hv
        hq hp (h2 ▸ hδ1) (hbδ (.inl rfl)) (fun b hbq ↦ ⟨_, hbδ (.inr (.inr ⟨b, hbq, rfl⟩)),
          hip (dom_subset hα' hqd hbq)⟩) ⟨_, hbδ (.inr (.inl rfl)), hip hξ⟩
    exact ⟨q', hq', h3, h4⟩
  · obtain ⟨δ, hδ, hβδ, hqE, a, ha, hsup, w, hw, haw, k, hk, hwk, hcat⟩ := hcat
    have hδT := ((hTE ∅).mem_iff δ hδ).mpr ⟨q, hq, hqE⟩
    obtain ⟨a', ha', hla, hsup'⟩ := hlev hδT
    obtain rfl := hsup.unique hα' ha ha' hsup'
    have ha2 := B.index_subset hα' ha
    obtain ⟨hg, hCa⟩ := hC a ha2 ha hla.1
    have hδ₀ := (ZFSet.mem_inter.mp hδT).1
    refine ⟨{δ}, singleton_mem_finSubsetsIn aleph1In_mem (h2.symm ▸ hδ), fun x hx ↦
      ZFSet.mem_singleton.mp hx ▸ hT₀S hδ₀, coversBy_singleton hβδ fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hcat η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h3 ↦ (hdata δ hδ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · have h4 := h3 _ (hd.place_mem hδ (natural_mem_slot hn))
        ((hd.pair_iff hδ (natural_mem_slot hn)).mpr rfl)
      rw [dataAt_iff hG B.index_top ha2 hla, bitAt_iff_of_mem hG hd ha2 hg hc hCa hδ hn hq.1 haw hk
        hwk h4, hvs δ hδ₀]
      tauto

end TopologyByExample.IndependentSplitting
