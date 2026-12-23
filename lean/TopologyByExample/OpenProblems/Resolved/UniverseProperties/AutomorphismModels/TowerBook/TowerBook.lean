/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.StageRun
public import TopologyByExample.Forcing.FilledTowers.Book
import TopologyByExample.Forcing.Layer030
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An iteration with the towers of all guessed functions

Let the ground model satisfy GCH and the diamond principle for stationary systems. There is a finite
support iteration of length `ω₂` which uses the poset of a tower along earlier stages at each stage
of uncountable cofinality at which there is such a tower for the function given by the guess, and
Cohen forcing at the other stages which are not successors. The successor stages are used for all
iterands with a given definable property (`exists_towerBook`).

If the iterands at successor stages have no names for fillers, then

* each iterand has no names for fillers or is the poset of a tower along earlier stages
  (`IsTowerBook.keepsTowers`);
* Cohen forcing is used at arbitrarily late stages (`IsTowerBook.cohenStages`);
* each closure test is passed by a stage which uses Cohen forcing
  (`IsTowerBook.stationaryStages`): the guess is correct for the identity function at such a stage,
  and there is no tower for this function.

So the last model splits the unfilled towers of all stages whose iterands have no names for fillers
(`IsTowerBook.splitsStages`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  Forcing.MixedTower IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E g R₀ e α : ZFSet.{u}}

/-- The sequence `g` guesses all lifted automorphisms of the last models of all iterations, in terms
of the enumeration `E` of names for reals. -/
structure Guesses (M : CTM.{u}) (E g : ZFSet.{u}) : Prop where
  /-- The enumeration of names for reals. -/
  names : RealNames M.carrier E
  /-- The sequence belongs to the model. -/
  mem : g ∈ M.carrier
  /-- The sequence is a function. -/
  func : ZFSet.IsFunc (aleph2In M.carrier)
    (powersetIn M.carrier (ZFSet.prod (aleph2In M.carrier) (aleph2In M.carrier))) g
  /-- Correct guesses at closed stages. -/
  guess : ∀ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
    ∀ F ∈ St hG B.index_top,
      ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
        (powersetIn (St hG B.index_top) ZFSet.omega) F →
      LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F →
      ∀ P, ClosureTest M.carrier P →
        ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧
          ReflectsTo (St hG (B.index_lt hα)) F ∧
          below (St hG (B.index_lt hα)) F = decode (St hG (B.index_lt hα)) E
            (gs (G := G) (B.index_lt hα)) α (apply g α)

theorem exists_guesses (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ E g, Guesses M E g := by
  obtain ⟨E, g, hE, hg, hgf, h⟩ := exists_guess hGCH hD
  refine ⟨E, g, hE, hg, hgf, fun B G hG F hFm hF hL P hP ↦ ?_⟩
  obtain ⟨α, hα, h1, h2, h3, h4, -⟩ := h B G hG F hFm hF hL P hP
  exact ⟨α, hα, h1, h2, h3, h4⟩

/-- The iteration uses the iterands given by the formula at all stages which are not successors. -/
structure IsTowerBook (B : Book M) (E g R₀ e : ZFSet.{u}) : Prop where
  /-- The sequence of guesses. -/
  guesses : Guesses M E g
  /-- The default iterand is equivalent to Cohen forcing. -/
  cohen : CohenRel M.carrier (aleph1In M.carrier) R₀ e
  /-- The iterands are given by the formula. -/
  iterand : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
    ∀ α ∈ limitStages M.carrier, ∀ hα : α ∈ aleph2In M.carrier,
      Iterand (St hG (B.index_lt hα)) (params M.carrier E g R₀) (B.rel hα (B.res G α))
        (gs (G := G) (B.index_lt hα)) α
  /-- The iterands are used. -/
  good : ∀ α ∈ limitStages M.carrier, B.Good α

/-- Stages of uncountable cofinality are not successors. -/
theorem mem_limitStages (hα : α ∈ aleph2In M.carrier) (hb : CountablyBounded M.carrier α) :
    α ∈ limitStages M.carrier := by
  refine ZFSet.mem_sep.mpr ⟨hα, ?_⟩
  rintro ⟨β, hβ, he⟩
  have hβM : β ∈ M.carrier := trans (trans aleph2In_mem hα) hβ
  obtain ⟨γ, hγ, h⟩ := hb {β} (singleton_mem hβM)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβ) (isCountableIn_singleton hβM)
  have h1 := h (ZFSet.mem_singleton.mpr rfl)
  rw [he] at hγ
  rcases ZFSet.mem_insert_iff.mp hγ with rfl | h2
  exacts [ZFSet.mem_irrefl _ h1, ZFSet.mem_asymm h1 h2]

/-- A name of a relation on `ω₁` which is forced to be a preorder with the countable chain condition
gives a stage which uses its relation. -/
theorem good_of_bounded {F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset hα) K, BoundedPreorder (M.extend _ hK).carrier
      (aleph1In M.carrier) (fsEvalRel M.carrier F (genericSet (B.poset hα) K))) :
    FSStageGood M.carrier α (fsIterLe M.carrier B.f α) F := by
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) F := by
    refine (fsIter_isPreorder_iff M B.mem B.func hα hF).mpr fun K hK ↦ ?_
    have hb := h K hK
    refine ⟨fun ξ hξ ↦ hb.refl ξ hξ, fun ξ hξ ↦ hb.top ξ hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hb.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hccc := fsIter_hasCCC M B.mem B.func α hα
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hα hF hpre hccc).mpr fun K hK A hA hanti ↦ ?_⟩
  have hb := h K hK
  by_contra hc
  have hu := (unbounded_aleph1_iff_not_isCountableIn_ext M _ hccc hK hA hanti.1).mpr hc
  obtain ⟨γ, hγ, hγA⟩ := hb.bounded A hA fun p hp ↦ ⟨hanti.1 hp, fun q hq hpq ⟨ρ, hρ, h1, h2⟩ ↦
    hanti.2 p hp q hq hpq ⟨ρ, hρ, h1, h2⟩⟩
  obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
  exact hγA ξ hξ hγξ

/-- Generic filters for a stage extend to generic filters for the iteration. -/
theorem exists_top_filter (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) :
    ∃ G, IsGeneric (B.poset B.index_top) G ∧ B.res G α = K := by
  have h0 : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  have h1 : restrict (∅ : ZFSet.{u}) α = ∅ := by
    ext z
    exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨G, hG, -, h⟩ := exists_extend B.index_top hα (B.index_subset hα) hK
    (empty_mem_fsDomain aleph2In_mem) (h1.symm ▸ h0)
  exact ⟨G, hG, h⟩

/-- **Existence of the iteration.** At the successor stages the iteration uses only names with the
definable property `A`, and each name with this property at all late stages is used cofinally
often. -/
theorem exists_towerBook (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M.carrier fun α l F ↦
      α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧ A α l F) :
    ∃ (B : Book M) (E g R₀ e : ZFSet.{u}), IsTowerBook B E g R₀ e ∧
      (∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → B.Good β →
        A β (fsIterLe M.carrier B.f β) (apply B.f β)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ α ∈ aleph2In M.carrier, α₀ ∈ α → A α (fsIterLe M.carrier B.f α) F) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ α ∉ limitStages M.carrier ∧ apply B.f α = F := by
  obtain ⟨E, g, hg⟩ := exists_guesses hGCH hD
  obtain ⟨R₀, hR₀, e, hRs, hRt, hRc⟩ := exists_cohenRel (W := M.carrier)
  obtain ⟨Φ, hΦ, c, hc, h⟩ := exists_iterand_formula
    (params_in (M := M.carrier) hg.names.mem hg.mem hR₀)
  obtain ⟨B, hB, hB1, hB2⟩ := exists_book' M hGCH hΦ hc hA fun B α hα K hK ↦ by
    obtain ⟨G, hG, rfl⟩ := exists_top_filter (B.index_lt hα) hK
    have hN := ground_subset hG (B.index_lt hα)
    obtain ⟨R, hR, hRs', h1⟩ := exists_iterand (E := E) (g := g) hG hα hR₀ hRs
    exact ⟨R, hR, hRs', (h _ hN R hR _ (gs_mem hG _) _ (hN aleph1In_mem) α
      (hN (trans aleph2In_mem hα))).mpr h1⟩
  have hit (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G) (α : ZFSet.{u})
      (hα' : α ∈ limitStages M.carrier) (hα : α ∈ aleph2In M.carrier) :
      Iterand (St hG (B.index_lt hα)) (params M.carrier E g R₀) (B.rel hα (B.res G α))
        (gs (G := G) (B.index_lt hα)) α := by
    have hN := ground_subset hG (B.index_lt hα)
    exact (h _ hN _ (rel_mem hG hα) _ (gs_mem hG _) _ (hN aleph1In_mem) α
      (hN (trans aleph2In_mem hα))).mp (hB α hα' hα _ (res_gen hG (B.index_lt hα)))
  refine ⟨B, E, g, R₀, e, ⟨hg, hRc, hit, fun α hα' ↦ ?_⟩, hB1, hB2⟩
  have hα := limitStages_subset hα'
  refine good_of_bounded (B.index_lt hα) (name_mem hα) fun K hK ↦ ?_
  obtain ⟨G, hG, rfl⟩ := exists_top_filter (B.index_lt hα) hK
  exact (hit G hG α hα' hα).boundedPreorder hG hα hg.names hg.mem hg.func hR₀ hRc hRt

namespace IsTowerBook

variable (hB : IsTowerBook B E g R₀ e) (hG : IsGeneric (B.poset B.index_top) G)

include hB

/-- Stages which are not successors use the poset of a tower or Cohen forcing. -/
theorem cases (hα' : α ∈ limitStages M.carrier) (hα : α ∈ aleph2In M.carrier) :
    (∃ m F f v π, StageRun hG hα E g m F f v ∧ π ∈ St hG (B.index_lt hα) ∧
      RelData (aleph1In M.carrier) (B.rel hα (B.res G α)) v π) ∨
    CohenRel (St hG (B.index_lt hα)) (aleph1In M.carrier) (B.rel hα (B.res G α)) e := by
  refine ((hB.iterand G hG α hα' hα).cases hG hα hB.guesses.names hB.guesses.mem
    hB.guesses.func).imp id fun h ↦ ?_
  rw [h]
  exact hB.cohen.mono (ground_subset hG _)

omit hB in
theorem harmless_of_cohen (hα : α ∈ aleph2In M.carrier)
    (h : CohenRel (St hG (B.index_lt hα)) (aleph1In M.carrier) (B.rel hα (B.res G α)) e) :
    Harmless hG α := fun _ _ ↦
  h.noFill (ground_subset hG _ aleph1In_mem) (rel_mem hG hα)

/-- **Tower stages.** -/
theorem keepsTowers (hs : ∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → Harmless hG β) :
    KeepsTowers hG := by
  intro α hα
  by_cases hα' : α ∈ limitStages M.carrier
  · rcases hB.cases hG hα' hα with ⟨m, F, f, v, π, h1, hπ, h2⟩ | h
    · obtain ⟨T, hT⟩ := h1.run
      have he := aleph1_st hG (B.index_lt hα)
      rw [← he] at h2
      have h3 := h2.towerRel hπ
      rw [he] at h3
      exact .inr ⟨hα, h1.bounded, m, F, _, T, _, π, h1.seq, h1.fil, hT, h3⟩
    · exact .inl (harmless_of_cohen hG hα h)
  · exact .inl (hs α hα hα')

/-- **Closed stages with Cohen forcing.** The guess is correct for the identity function at some
closed stage, and there is no tower for this function. -/
theorem exists_cohen_stage {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ClosureTest M.carrier P)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
    ∃ ν, ∃ hν : ν ∈ aleph2In M.carrier, β ∈ ν ∧ CountablyBounded M.carrier ν ∧ ClosedFor P ν ∧
      CohenRel (St hG (B.index_lt hν)) (aleph1In M.carrier) (B.rel hν (B.res G ν)) e := by
  have hβM := trans aleph2In_mem hβ
  have hT : ClosureTest M.carrier (fun _ y ↦ β ∈ y) := by
    refine ⟨by zfdef, fun x hx ↦ ?_, fun x _ y _ z hz hyz h ↦
      (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
    obtain ⟨δ, hδ, h1, h2⟩ := exists_max hx hβ
    exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hδ,
      ord_mem_zfSucc_of_subset (isOrdinal_aleph2In.mem hx) (isOrdinal_aleph2In.mem hδ) h1,
      ord_mem_zfSucc_of_subset (isOrdinal_aleph2In.mem hβ) (isOrdinal_aleph2In.mem hδ) h2⟩
  let p := powersetIn (St hG B.index_top) ZFSet.omega
  have hp : p ∈ St hG B.index_top := powersetIn_mem omega_mem
  let I := ZFSet.sep (fun z ↦ ∃ x ∈ p, z = ZFSet.pair x x) (ZFSet.prod p p)
  have hI {x y : ZFSet.{u}} : ZFSet.pair x y ∈ I ↔ x ∈ p ∧ x = y := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨h, z, -, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨h.1, rfl⟩
    · rintro ⟨h, rfl⟩
      exact ⟨⟨h, h⟩, x, h, rfl⟩
  have hIm : I ∈ St hG B.index_top := sep_mem_of_definable (by zfdef) (prod_mem hp hp)
  have hIf : ZFSet.IsFunc p p I := ⟨ZFSet.sep_subset, fun x hx ↦
    ⟨x, hI.mpr ⟨hx, rfl⟩, fun y hy ↦ (hI.mp hy).2.symm⟩⟩
  have h0 : (∅ : ZFSet.{u}) ∈ (ZFSet.omega : ZFSet.{u}) := ZFSet.omega_zero
  have hL : LiftsAut p ZFSet.omega I := by
    refine ⟨fun x _ y _ z _ x' _ y' _ z' _ h1 h2 h3 ↦ ?_, fun x _ x' _ y _ y' _ h1 h2 h3 ↦ ?_,
      fun x _ x' _ h1 ↦ ?_, fun y hy ↦ ⟨y, hy, y, hy, hI.mpr ⟨hy, rfl⟩, ∅, h0,
        fun _ _ _ ↦ Iff.rfl⟩⟩
    · obtain ⟨-, rfl⟩ := hI.mp h1
      obtain ⟨-, rfl⟩ := hI.mp h2
      obtain ⟨-, rfl⟩ := hI.mp h3
      exact ⟨fun h ↦ ⟨∅, h0, fun n hn _ ↦ h n hn⟩, fun h ↦ ⟨∅, h0, fun n hn _ ↦ h n hn⟩⟩
    · obtain ⟨-, rfl⟩ := hI.mp h1
      obtain ⟨-, rfl⟩ := hI.mp h2
      exact ⟨∅, h0, fun n hn _ ↦ h3 n hn⟩
    · obtain ⟨-, rfl⟩ := hI.mp h1
      exact Iff.rfl
  obtain ⟨ν, hν, hb, hcl, hr, he⟩ := hB.guesses.guess B G hG I hIm hIf hL _ (hP.and hT)
  have hβν : β ∈ ν := by
    obtain ⟨γ, hγ, -⟩ := hb ∅ (empty_mem _) (ZFSet.empty_subset _)
      (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    obtain ⟨_, _, -, -, h⟩ := hcl γ hγ
    exact h
  refine ⟨ν, hν, hβν, hb, hcl.mono fun _ _ h ↦ h.1,
    (hB.cases hG (mem_limitStages hν hb) hν).resolve_left ?_⟩
  rintro ⟨m, F, f, v, -, h, -⟩
  obtain ⟨T, hT⟩ := h.run
  refine hT.large ∅ zero_mem_aleph1 ⟨{p | p.1 = p.2}, ?_, fun l ↦ ?_, fun Δ hΔ _ ↦ ?_⟩
  · have w := Term.ofDef (N := St hG (B.index_lt hν)) (.var 0) (α := ℕ × ℕ)
    exact STerm.real (.setOf (Term.eq w.fst w.snd))
  · exact (Set.finite_singleton l).subset fun j hj ↦ (Eq.symm hj : j = l)
  · have hx : st.{u} Δ ∈ powersetIn (St hG (B.index_lt hν)) ZFSet.omega :=
      (mem_powersetIn omega_mem).mpr ⟨hΔ, st_subset Δ⟩
    have hx' : st.{u} Δ ∈ p := (mem_powersetIn omega_mem).mpr
      ⟨st_mono hG B.index_top (B.index_lt hν) (B.index_subset (B.index_lt hν)) hΔ, st_subset Δ⟩
    have h1 : ZFSet.pair (st Δ) (st Δ) ∈ F := by
      rw [h.guess, ← he]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, hI.mpr ⟨hx', rfl⟩⟩
    rw [ofFun, ← (pair_mem_iff_apply h.func hx).mp h1, rd_st]
    have h2 : img {p : ℕ × ℕ | p.1 = p.2} Δ = Δ := by
      ext j
      rw [mem_img]
      exact ⟨fun ⟨l, hl, h⟩ ↦ (show l = j from h) ▸ hl, fun h ↦ ⟨j, h, rfl⟩⟩
    rw [h2]
    exact almostEq_iff_eventually.mpr (.of_forall fun _ ↦ Iff.rfl)

/-- **Cohen forcing at arbitrarily late stages.** -/
theorem cohenStages : CohenStages hG := by
  intro ν hν
  have hP : ClosureTest M.carrier (fun _ _ ↦ True) :=
    ⟨.prop' _, fun x hx ↦ ⟨insert x x, (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hx,
      ZFSet.mem_insert _ _, trivial⟩, fun _ _ _ _ _ _ _ _ ↦ trivial⟩
  obtain ⟨β, hβ, h1, h2, -, h3⟩ := hB.exists_cohen_stage hG hP hν
  exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ h1, hB.good β (mem_limitStages hβ h2),
    e, h3⟩

/-- **Closed stages with harmless iterands.** -/
theorem stationaryStages : StationaryStages M.carrier (Harmless hG) := by
  intro P hP β hβ
  obtain ⟨ν, hν, h1, h2, h3, h4⟩ := hB.exists_cohen_stage hG hP hβ
  exact ⟨ν, hν, h1, h2, h3, harmless_of_cohen hG hν h4⟩

/-- **Splitting of towers in the last model.** -/
theorem splitsStages (hs : ∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → Harmless hG β) :
    SplitsStages hG (Harmless hG) :=
  TrivialAutomorphisms.splitsStages hG (hB.keepsTowers hG hs) (hB.cohenStages hG)

end IsTowerBook

end TopologyByExample.TrivialAutomorphisms
